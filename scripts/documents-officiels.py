"""Télécharge les documents officiels (PDF) cités dans les dossiers partage/
des plugins, en extrait le texte et vérifie qu'un sommaire ne recopie pas sa
source. Procédure complète : docs/procedure-documents-officiels.md.

Les PDF, leur texte et l'inventaire restent dans documents-officiels/,
ignorés par git. Les sommaires réécrits sont versionnés dans
plugins/<plugin>/partage/reperes/.

Usage (depuis la racine du dépôt) :
    python -I scripts/documents-officiels.py telecharger [--forcer] [--limite N]
    python -I scripts/documents-officiels.py extraire [--forcer]
    python -I scripts/documents-officiels.py etat
    python -I scripts/documents-officiels.py verifier <sommaire.md> [--mots N]

L'extraction demande le module pypdf :
    python -m pip install --user pypdf
"""

import argparse
import datetime
import hashlib
import json
import re
import sys
import time
import unicodedata
import urllib.request
from pathlib import Path

RACINE = Path(__file__).resolve().parent.parent
SORTIE = RACINE / "documents-officiels"
INVENTAIRE = SORTIE / "inventaire.json"
SUPPLEMENTS = SORTIE / "urls-supplementaires.md"
AGENT = "apprentissages-quebec-documents/1.0"
LIEN_PDF = re.compile(r"\[([^\]]+)\]\((https://[^)\s<>]+\.pdf)\)")
LIGNE_SUPPLEMENT = re.compile(
    r"\|\s*" + LIEN_PDF.pattern + r"\s*\|\s*`([a-z0-9-]+)`\s*\|",
    re.IGNORECASE,
)


def classer_type(url: str, libelle: str = "") -> str:
    """Type de document, déduit de l'adresse et du libellé du lien."""
    u = url.lower()
    if libelle.lower().startswith("document complémentaire") and "précision" not in libelle.lower():
        return "complementaire"
    nom = u.rsplit("/", 1)[-1]
    if "epreuve_uniforme" in u:
        return "epreuve-uniforme"
    if "profils-sortie" in nom:
        return "profil-sortie-langues"
    if "programmes-etudes-preuniversitaires" in u or "/cegeps/" in u:
        return "devis"
    if "guides-parents" in u:
        return "guide-parents"
    if "documents-information" in u:
        return "precisions-evaluation" if "precision" in nom else "document-information"
    if "precision-apprentissages" in nom:
        return "precision-apprentissages"
    if "progression-apprentissages" in nom:
        return "pda"
    if "cadres-evaluation" in u:
        return "cadre-evaluation"
    if "/programmes/" in u:
        if any(m in nom for m in ("feuillet", "synthese", "processus")):
            return "complementaire"
        return "programme"
    return "autre"


def classer_niveau(url: str, plugin: str) -> str:
    if "collegiaux" in plugin:
        return "collegial"
    u = url.lower()
    nom = u.rsplit("/", 1)[-1]
    if "/primaire/" in u or re.search(r"[-_]prim", nom):
        return "primaire"
    if "/secondaire/" in u or re.search(r"[-_]sec", nom):
        return "secondaire"
    return "scolaire"


def identifiant(url: str) -> str:
    nom = url.rsplit("/", 1)[-1][:-4]
    nom = unicodedata.normalize("NFKD", nom).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]+", "-", nom.lower()).strip("-")


def chemin_sommaire(plugin: str, niveau: str, type_doc: str, ident: str) -> str:
    return f"plugins/{plugin}/partage/reperes/{niveau}/{type_doc}/{ident}.md"


def collecter() -> dict:
    """Liens PDF des références éditoriales et du tableau de suppléments."""
    docs = {}
    for md in sorted(RACINE.glob("plugins/*/partage/**/*.md")):
        relatif = md.relative_to(RACINE)
        if relatif.parts[3] == "reperes":
            continue
        plugin = relatif.parts[1]
        discipline = md.stem if md.stem not in ("index", "ressources-quebecoises") else "general"
        for libelle, url in LIEN_PDF.findall(md.read_text(encoding="utf-8")):
            ajouter(docs, url, libelle, relatif.as_posix(), plugin, discipline)
    if SUPPLEMENTS.exists():
        for ligne in SUPPLEMENTS.read_text(encoding="utf-8").splitlines():
            entree = LIGNE_SUPPLEMENT.fullmatch(ligne.strip())
            if entree:
                libelle, url, plugin = entree.groups()
                ajouter(docs, url, libelle.strip(), SUPPLEMENTS.name, plugin, "general")
    return docs


def ajouter(docs, url, libelle, source, plugin, discipline):
    if url in docs:
        if source not in docs[url]["sources"]:
            docs[url]["sources"].append(source)
        return
    niveau, type_doc, ident = classer_niveau(url, plugin), classer_type(url, libelle), identifiant(url)
    rel = f"{niveau}/{type_doc}/{ident}"
    docs[url] = {
        "id": ident, "url": url, "libelle": libelle, "sources": [source],
        "plugin": plugin, "discipline": discipline, "niveau": niveau, "type": type_doc,
        "pdf": f"pdf/{rel}.pdf", "texte": f"texte/{rel}.txt",
        "sommaire": chemin_sommaire(plugin, niveau, type_doc, ident),
    }


def lire_inventaire() -> dict:
    if not INVENTAIRE.exists():
        sys.exit("Inventaire absent : lance d'abord la commande telecharger.")
    docs = json.loads(INVENTAIRE.read_text(encoding="utf-8"))
    for d in docs:
        if d["sommaire"].startswith("sommaires/"):
            d["sommaire"] = chemin_sommaire(d["plugin"], d["niveau"], d["type"], d["id"])
    return {d["url"]: d for d in docs}


def ecrire_inventaire(docs: dict):
    SORTIE.mkdir(exist_ok=True)
    liste = sorted(docs.values(), key=lambda d: (d["niveau"], d["type"], d["id"]))
    INVENTAIRE.write_text(json.dumps(liste, ensure_ascii=False, indent=2), encoding="utf-8")


def telecharger(args):
    anciens = lire_inventaire() if INVENTAIRE.exists() else {}
    docs = collecter()
    for url, d in docs.items():
        for cle in ("octets", "sha256", "telecharge_le", "erreur"):
            if cle in anciens.get(url, {}):
                d[cle] = anciens[url][cle]
    faits = 0
    for d in docs.values():
        cible = SORTIE / d["pdf"]
        if cible.exists() and not args.forcer:
            continue
        if args.limite is not None and faits >= args.limite:
            break
        faits += 1
        print(f"Téléchargement : {d['url']}")
        try:
            req = urllib.request.Request(d["url"], headers={"User-Agent": AGENT})
            with urllib.request.urlopen(req, timeout=120) as rep:
                contenu = rep.read()
            if not contenu.startswith(b"%PDF"):
                raise ValueError("la réponse n'est pas un PDF")
        except Exception as e:  # on note l'erreur et on continue
            d["erreur"] = str(e)
            print(f"  ERREUR : {e}")
            continue
        cible.parent.mkdir(parents=True, exist_ok=True)
        cible.write_bytes(contenu)
        d.pop("erreur", None)
        d["octets"] = len(contenu)
        d["sha256"] = hashlib.sha256(contenu).hexdigest()
        d["telecharge_le"] = datetime.date.today().isoformat()
        time.sleep(1)
    ecrire_inventaire(docs)
    erreurs = [d for d in docs.values() if "erreur" in d]
    print(f"{len(docs)} documents dans l'inventaire, {faits} téléchargés, {len(erreurs)} en erreur.")
    print(f"Inventaire : {INVENTAIRE}")
    return 1 if erreurs else 0


def extraire(args):
    try:
        from pypdf import PdfReader
    except ImportError:
        sys.exit("Module pypdf absent. Installe-le : python -m pip install --user pypdf")
    docs = lire_inventaire()
    for d in docs.values():
        pdf, txt = SORTIE / d["pdf"], SORTIE / d["texte"]
        if not pdf.exists() or (txt.exists() and not args.forcer):
            continue
        print(f"Extraction : {d['pdf']}")
        lecteur = PdfReader(str(pdf))
        pages = []
        for i, page in enumerate(lecteur.pages, start=1):
            pages.append(f"=== page {i} ===\n{page.extract_text() or ''}")
        txt.parent.mkdir(parents=True, exist_ok=True)
        txt.write_text("\n".join(pages), encoding="utf-8")
        d["pages"] = len(lecteur.pages)
    ecrire_inventaire(docs)
    return 0


def etat(_args):
    docs = lire_inventaire()
    print("| Niveau | Type | Document | PDF | Texte | Sommaire |")
    print("| --- | --- | --- | --- | --- | --- |")
    for d in sorted(docs.values(), key=lambda d: (d["niveau"], d["type"], d["id"])):
        pdf = "oui" if (SORTIE / d["pdf"]).is_file() else "non"
        texte = "oui" if (SORTIE / d["texte"]).is_file() else "non"
        sommaire = "oui" if (RACINE / d["sommaire"]).is_file() else "non"
        print(f"| {d['niveau']} | {d['type']} | {d['id']} | {pdf} | {texte} | {sommaire} |")
    return 0


def mots(texte: str) -> list:
    """Mots sans accents ni majuscules. Tout autre signe (apostrophe droite ou
    courbe, ponctuation) sépare deux mots."""
    texte = unicodedata.normalize("NFKD", texte.lower())
    texte = "".join(c for c in texte if not unicodedata.combining(c))
    return re.findall(r"[a-z0-9]+", texte)


def verifier(args):
    sommaire = Path(args.sommaire).resolve()
    rel = sommaire.relative_to(RACINE).as_posix() if sommaire.is_relative_to(RACINE) else None
    doc = next((d for d in lire_inventaire().values() if d["sommaire"] == rel), None)
    if doc is None:
        sys.exit("Ce sommaire ne correspond à aucun document de l'inventaire.")
    source = SORTIE / doc["texte"]
    if not source.exists():
        sys.exit(f"Texte source absent : {source}. Lance la commande extraire.")
    n = args.mots
    src = mots(source.read_text(encoding="utf-8"))
    sequences = {tuple(src[i:i + n]) for i in range(len(src) - n + 1)}
    som = mots(sommaire.read_text(encoding="utf-8"))
    communes, i = [], 0
    while i <= len(som) - n:
        if tuple(som[i:i + n]) in sequences:
            j = i + n
            while j < len(som) and tuple(som[j - n + 1:j + 1]) in sequences:
                j += 1
            communes.append(" ".join(som[i:j]))
            i = j
        else:
            i += 1
    if communes:
        print(f"{len(communes)} passage(s) de {n} mots ou plus repris de la source :")
        for c in communes:
            print(f"  - {c}")
        print("Reformule ces passages en tes mots, ou réduis-les à un titre officiel court.")
        return 1
    print(f"Aucun passage de {n} mots ou plus repris de la source.")
    return 0


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    s = p.add_subparsers(dest="commande", required=True)
    t = s.add_parser("telecharger", help="télécharge les PDF listés")
    t.add_argument("--forcer", action="store_true", help="télécharge de nouveau les fichiers déjà présents")
    t.add_argument("--limite", type=int, help="nombre maximal de téléchargements")
    e = s.add_parser("extraire", help="extrait le texte des PDF, page par page")
    e.add_argument("--forcer", action="store_true")
    s.add_parser("etat", help="tableau de ce qui est téléchargé, extrait et résumé")
    v = s.add_parser("verifier", help="cherche les passages recopiés dans un sommaire")
    v.add_argument("sommaire")
    v.add_argument("--mots", type=int, default=10, help="longueur minimale d'un passage (défaut : 10)")
    args = p.parse_args()
    fonctions = {"telecharger": telecharger, "extraire": extraire, "etat": etat, "verifier": verifier}
    sys.exit(fonctions[args.commande](args))


if __name__ == "__main__":
    main()

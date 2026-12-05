"""Génère l'index des documents du PFEQ publiés sur Québec.ca.

Le script parcourt les pages du Programme de formation de l'école québécoise
(primaire et secondaire), puis chaque page de discipline, et retient les
programmes d'études, les progressions des apprentissages et les cadres
d'évaluation. Il écrit un fichier Markdown qui ne contient que des titres et
des liens : aucun contenu des documents n'est reproduit (voir AGENTS.md,
section sur le droit d'auteur).

Usage :
    python scripts/inventaire_pfeq.py [chemin_de_sortie]

Dépendances : requests, beautifulsoup4 (voir scripts/requirements.txt).
"""

from __future__ import annotations

import re
import sys
import time
from pathlib import Path
from urllib.parse import urljoin

import requests
from bs4 import BeautifulSoup

BASE = "https://www.quebec.ca"
PFEQ = (
    "/education/prescolaire-primaire-et-secondaire/programmes-formations-evaluation/"
    "programme-formation-ecole-quebecoise"
)
NIVEAUX = {"primaire": "Primaire", "secondaire": "Secondaire"}

# Disciplines destinées aux écoles de langue anglaise ou à l'accueil, hors du
# public visé (élèves des écoles francophones).
EXCLUSIONS = {
    "anglais-langue-enseignement",
    "francais-langue-seconde",
    "integration-linguistique-scolaire-sociale",
}

TYPES = [
    ("/programmes/", "Programme d'études"),
    ("/progressions-apprentissages/", "Progression des apprentissages"),
    ("/cadres-evaluation/", "Cadre d'évaluation des apprentissages"),
]

SORTIE_DEFAUT = (
    Path(__file__).resolve().parent.parent
    / "plugins/apprentissages-scolaires-quebec/partage/pfeq-index.md"
)

session = requests.Session()
session.headers["User-Agent"] = "apprentissages-scolaires-quebec (inventaire PFEQ)"


def lire(url: str) -> BeautifulSoup:
    for essai in range(3):
        try:
            r = session.get(url, timeout=60)
            r.raise_for_status()
            return BeautifulSoup(r.text, "html.parser")
        except requests.RequestException:
            if essai == 2:
                raise
            time.sleep(5)
    raise RuntimeError(url)


def nettoyer(titre: str) -> str:
    titre = re.sub(r"\s*\(PDF[^)]*\)", "", titre)
    titre = re.sub(r"\((\d{2}-\d{4}-\d{2}[A-Z]?)\)", "", titre)
    titre = re.sub(r"\b(\d)\s+(er|e)\b", r"\1\2", titre)
    titre = titre.replace(chr(0x2013), ":").replace(chr(0x2014), ":")
    titre = titre.replace(chr(0x202F), " ").replace(chr(0xA0), " ")
    return re.sub(r"\s+", " ", titre).strip(" :")


def type_document(url: str) -> str | None:
    for motif, nom in TYPES:
        if motif in url:
            return nom
    return None


def inventaire() -> dict[str, list[tuple[str, list[tuple[str, str, str]]]]]:
    resultat = {}
    for niveau in NIVEAUX:
        page = lire(f"{BASE}{PFEQ}/{niveau}")
        disciplines = []
        vus = set()
        for a in page.find_all("a", href=True):
            m = re.search(rf"{PFEQ}/{niveau}/([a-z0-9-]+)$", a["href"])
            if not m or m.group(1) in vus or m.group(1) in EXCLUSIONS:
                continue
            vus.add(m.group(1))
            disciplines.append((m.group(1), a.get_text(" ", strip=True)))

        entrees = []
        for slug, nom in disciplines:
            url_page = f"{BASE}{PFEQ}/{niveau}/{slug}"
            docs = []
            liens = set()
            for a in lire(url_page).find_all("a", href=True):
                href = urljoin(url_page, a["href"])
                if not href.lower().endswith(".pdf") or href in liens:
                    continue
                genre = type_document(href)
                if genre is None:
                    continue
                liens.add(href)
                docs.append((genre, nettoyer(a.get_text(" ", strip=True)), href))
            ordre = {nom: i for i, (_, nom) in enumerate(TYPES)}
            docs.sort(key=lambda d: (ordre[d[0]], d[1]))
            entrees.append((nettoyer(nom), [(url_page, "", "")] + docs))
            time.sleep(0.5)
        entrees.sort(key=lambda e: e[0])
        resultat[niveau] = entrees
    return resultat


def ecrire(donnees, sortie: Path) -> int:
    entete = (Path(__file__).resolve().parent / "pfeq-index-entete.md").read_text(encoding="utf-8")
    lignes = entete.rstrip().splitlines() + [""]
    total = 0
    for niveau, entrees in donnees.items():
        lignes += [f"### {NIVEAUX[niveau]}", ""]
        for nom, docs in entrees:
            page = docs[0][0]
            lignes += [f"#### {nom}", "", f"Page de la discipline : {page}", ""]
            for genre, titre, url in docs[1:]:
                debut = titre.lower()
                if not titre or titre.lower() in genre.lower():
                    libelle = genre
                elif debut.startswith(("programme", "progression", "cadre")):
                    libelle = f"{genre} ({titre})"
                else:
                    libelle = f"Document complémentaire ({titre})"
                lignes.append(f"- {libelle} : {url}")
                total += 1
            if len(docs) == 1:
                lignes.append("- Aucun document trouvé : consulter la page de la discipline.")
            lignes.append("")
    sortie.parent.mkdir(parents=True, exist_ok=True)
    sortie.write_text("\n".join(lignes).rstrip("\n") + "\n", encoding="utf-8", newline="\n")
    return total


def main() -> None:
    sys.stdout.reconfigure(encoding="utf-8")
    sortie = Path(sys.argv[1]) if len(sys.argv) > 1 else SORTIE_DEFAUT
    total = ecrire(inventaire(), sortie)
    print(f"{total} documents indexés dans {sortie}")
    if total < 50:
        sys.exit("Trop peu de documents trouvés : la structure de Québec.ca a peut-être changé.")


if __name__ == "__main__":
    main()

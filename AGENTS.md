# AGENTS.md

Guide destiné aux agents (Claude, ChatGPT, Codex et autres) et aux personnes
qui travaillent dans ce dépôt. Il explique le contexte, le pourquoi et les
règles de travail : quoi mettre à jour, pour qui on écrit, avec quel ton.

Les procédures techniques (structure, construction, publication) sont dans
[CONTRIBUER.md](CONTRIBUER.md).

## 1. Contexte

Ce dépôt regroupe des outils d'apprentissage en français pour les élèves du
Québec, de la 1re année du primaire à la 5e secondaire, et pour leurs parents.
Chaque outil est un skill. Les skills accompagnent l'élève à partir de son
propre matériel (photos de pages, documents, liens publics) et enseignent
surtout en posant des questions.

Le contenu suit :

1. le Programme de formation de l'école québécoise (PFEQ);
2. la Progression des apprentissages (PDA);
3. les cadres d'évaluation du ministère de l'Éducation du Québec.

## 2. Pourquoi

1. Les outils de tutorat génériques ignorent les réalités québécoises :
   programmes, terminologie (grammaire actuelle), notation (3,5; 12,50 $),
   épreuves ministérielles, séquences CST, TS et SN.
2. L'élève apprend mieux à partir du matériel de son enseignant. Ce matériel
   fait foi.
3. Les élèves ont de 6 à 17 ans. Le contenu peut être exigeant, mais la langue
   doit rester simple.
4. Les familles utilisent des outils différents. Un même skill doit
   fonctionner dans Claude, ChatGPT et Microsoft 365 Copilot (le Copilot
   d'Office avec un compte scolaire ou de travail, pas GitHub Copilot).

## 3. Comment, en bref

1. Un skill est un dossier `plugins/<plugin>/skills/<skill>/` avec `SKILL.md`
   (instructions de l'agent) et `README.md` (guide pour les personnes).
2. Les références communes sont dans `plugins/<plugin>/partage/` et citées
   par `../../partage/<fichier>.md`.
3. `scripts/build.ps1` vérifie tout et produit les paquets pour chaque
   plateforme. GitHub Actions le lance à chaque changement.
4. Le dépôt est un marketplace Claude Code.

Détails : [CONTRIBUER.md](CONTRIBUER.md).

## 4. Publics et ton de chaque document

Chaque document a un public précis. Écris pour lui.

| Document | Public | Ton et style |
| --- | --- | --- |
| `README.md` | Grand public : élèves, parents, enseignants | Simple, sans jargon technique. Présente l'idée, le public, le but. Aucun détail technique sur les skills. |
| `plateformes/*.md` | Grand public non technique | Étapes numérotées, une action par étape, noms des menus en gras avec l'anglais entre parenthèses. Vouvoiement. |
| `skills/<skill>/README.md` | Élèves (tutoiement) ou parents et grand public (vouvoiement) | Très simple : à quoi ça sert, pour qui, phrases pour commencer, déroulement, limites, conseils. |
| `skills/<skill>/SKILL.md` | L'agent qui aide l'élève | Consignes claires et directes, à l'impératif. Phrases simples : l'agent imite le style de ses instructions. |
| `partage/*.md` | L'agent | Comme `SKILL.md`. |
| `CONTRIBUER.md`, `docs/*.md` | Contributeurs et agents de développement | Technique, précis, concis. |
| `AGENTS.md` | Agents et contributeurs | Règles et raisons, concis. |

Règles pour les documents destinés au grand public (`README.md`,
`plateformes/`, `README.md` des skills) :

1. Phrases courtes, une idée par phrase, mots courants.
2. Explique tout terme technique en une phrase (ex. « un skill : un ensemble
   d'instructions que l'assistant suit »), ou évite-le.
3. Pas de commande, de chemin de fichier ou de détail de construction, sauf le
   nom d'un fichier à télécharger.
4. Applique les repères « Parent ou adulte » de
   `partage/niveau-de-langage.md`.

## 5. Règles de rédaction (tous les documents)

1. Tout est en français québécois standard, y compris les commentaires de code
   et les messages des scripts. Exception : les noms de menus en anglais, entre
   parenthèses, dans les guides d'installation.
2. Pas de tiret cadratin ni demi-cadratin. Pas d'emoji. Le script de
   construction refuse les tirets.
3. Commence par l'essentiel. Ton professionnel et neutre.
4. Listes numérotées de façon hiérarchique (1, 1.1, 1.1.1) pour les options
   et les étapes.
5. Conventions québécoises : virgule décimale (3,5), espace pour les milliers
   (12 500), 12,50 $, heure en 24 h (14 h 30), grammaire actuelle, Culture et
   citoyenneté québécoise.
6. Noms de skills : minuscules, sans accents, mots séparés par des tirets, sans
   suffixe `-quebec`, sans « MEQ », « Ministère » ni « Alloprof ». Exception :
   `histoire-quebec-canada`, nom du cours.
7. Noms de fichiers : n'utilise jamais `claude.md`, même dans un sous-dossier.
   Sur Windows, la casse ne compte pas et Claude Code le chargerait comme un
   fichier d'instructions `CLAUDE.md`. Le guide Claude s'appelle
   `plateformes/anthropic-claude.md`.
8. Liens : utilise la syntaxe Markdown `[texte](adresse)`, jamais une adresse
   nue. Vérifie d'abord que l'adresse répond. Entre fichiers du dépôt, mets un
   lien relatif (ex. `[mathematique.md](mathematique.md)`). Un modèle
   d'adresse qui n'est pas une vraie page (ex. avec `<fichier>`) reste en code
   en ligne. Le script de construction refuse les adresses nues hors du code.

## 6. Quoi mettre à jour

Avant de terminer un changement, vérifie cette liste.

| Si tu changes... | Mets aussi à jour... |
| --- | --- |
| un skill (ajout, retrait, nom, rôle) | le catalogue de `skills/guide-demarrage/SKILL.md`, le `README.md` du skill, le tableau des outils de `README.md`, le tableau de la section 7 ci-dessous |
| les phrases qui déclenchent un skill (`description`) | la phrase pour commencer dans le catalogue de `guide-demarrage` et la section « Comment commencer » du `README.md` du skill |
| les commandes d'un skill (ex. « mon progrès ») | `guide-demarrage` (règles du jeu) et le `README.md` du skill |
| le déroulement d'un skill | la section « Comment ça se passe » de son `README.md` |
| `partage/niveau-de-langage.md` | relis tous les skills et leurs `README.md` : ils doivent rester cohérents |
| les documents du PFEQ | les fichiers de `partage/pfeq/`, la date « Liens vérifiés le » et le tableau de `partage/pfeq/index.md` (voir section 10) |
| les paquets produits ou leur nom | `plateformes/*.md` et `CONTRIBUER.md` |
| les menus d'une plateforme | le guide correspondant dans `plateformes/` |
| la structure du dépôt ou le script de construction | `CONTRIBUER.md` et, au besoin, ce fichier |
| la série de versions (ex. passer à 0.2) | le fichier `VERSION`. Chaque poussée sur `main` publie une version numérotée. N'ajoute pas de `version` dans `plugin.json` ni `marketplace.json` (voir `CONTRIBUER.md`) |

`scripts/build.ps1` vérifie automatiquement une partie de ces règles : skill
absent du catalogue de `guide-demarrage`, `README.md` de skill manquant, skill
absent du tableau de `README.md`, section du niveau scolaire manquante.

## 7. Skills du plugin Apprentissages Scolaires Québec

| Skill | Rôle |
| --- | --- |
| `guide-demarrage` | Accueille la personne et explique comment utiliser les autres skills. Porte d'entrée : son catalogue doit toujours être à jour. |
| `tuteur-socratique` | Tutorat socratique à partir du matériel de l'élève, toutes matières. |
| `francais-ecriture` | Révision d'un texte de l'élève selon le cadre d'évaluation, sans le réécrire. |
| `mathematique-situation-probleme` | Résolution guidée d'un problème, séquences CST, TS et SN. |
| `histoire-quebec-canada` | Analyse de documents et réponses construites, 3e et 4e secondaire. |
| `preparation-epreuves-ministerielles` | Plan de révision et examens de pratique originaux. |
| `aide-parents` | Aide aux parents pour comprendre l'école et soutenir leur enfant. |

La `description` d'un skill décide quand l'assistant le déclenche. D'autres
skills, hors de ce dépôt, peuvent être installés en même temps. Donc :

1. Dis ce que fait le skill, pour qui, et quand l'utiliser. Si un autre skill
   du plugin convient mieux dans un cas voisin, nomme ce cas.
2. Termine par « Déclencheurs : » et des phrases que l'élève ou le parent
   écrirait vraiment. Évite les mots trop généraux (« aide », « bonjour »).
3. Les déclencheurs de `guide-demarrage` contiennent le nom de la collection,
   « Apprentissages Scolaires Québec ». La phrase recommandée au public est
   « Comment utiliser Apprentissages Scolaires Québec? » (`README.md`,
   `plateformes/anthropic-claude.md`, `plateformes/chatgpt.md`).
4. Les phrases du catalogue de `guide-demarrage` et de la section « Comment
   commencer » de chaque `README.md` reprennent ces déclencheurs.

## 8. Règles de contenu des skills

Non négociables, dans chaque skill :

1. Le matériel de l'élève fait foi. Ne pas remplacer la terminologie ou la
   méthode de son enseignant.
2. Ne jamais faire un devoir ou un travail noté à la place de l'élève.
3. Ne jamais reproduire une épreuve ministérielle sécurisée, ni prétendre
   qu'un examen de pratique en est une, ni aider à en obtenir une.
4. Ne pas reproduire les cahiers des maisons d'édition ni de longs extraits
   des documents du gouvernement du Québec (section 10).
5. Ne pas répéter les renseignements personnels visibles sur les photos (nom,
   code permanent, nom de l'école).
6. Pour une page derrière une connexion (Classroom, Teams, Mozaïk), proposer
   de télécharger le document et de le joindre, ou d'envoyer une photo.
7. Ne jamais présenter un lien non vérifié comme existant.
8. Sources québécoises en priorité : Québec.ca, Alloprof, RECITUS, Usito,
   OQLF.
9. Ne jamais poser de diagnostic. Orienter vers l'école ou une ressource
   d'aide (Tel-jeunes, LigneParents, 811) en cas de difficulté ou de détresse.

## 9. Niveau scolaire et niveau de langage

`partage/niveau-de-langage.md` est la référence commune.

1. Chaque skill commence par la section « Avant de commencer : le niveau
   scolaire » et cite `../../partage/niveau-de-langage.md`. L'agent demande
   toujours le niveau, avec l'ordre (primaire ou secondaire) et l'année, et
   fait préciser une réponse ambiguë comme « première année ».
2. Langue : français, sauf en anglais, langue seconde, où les activités se
   font en anglais. Avec un parent qui ne comprend ni le français ni
   l'anglais, la langue de son choix. Les règles de niveau de langage
   s'appliquent dans toutes les langues.
3. Les exemples de questions d'un skill respectent les longueurs de phrase du
   niveau visé.
4. Toute modification de ce fichier touche tous les skills : relis-la avec des
   exemples de chaque niveau.

## 10. Documents du PFEQ et droit d'auteur

1. `partage/pfeq/index.md` explique à l'agent les types de documents (PDA,
   programme, cadre d'évaluation) et lequel consulter selon la situation. Un
   fichier par discipline donne les liens.
2. Ces fichiers sont maintenus à la main. L'organisation du site Québec.ca et
   la marche à suivre sont dans
   [docs/organisation-site-quebec-ca.md](docs/organisation-site-quebec-ca.md).
3. Le gouvernement du Québec détient les droits sur ces documents. Sa page
   « Droit d'auteur » interdit de les reproduire, adapter ou publier sans
   autorisation préalable. Le dépôt contient donc des liens, jamais le texte
   des documents. N'ajoute pas de PDF du Ministère ni leur conversion sans une
   autorisation écrite, consignée dans le dépôt.

## 11. Vérification des faits

1. Les repères sur les épreuves ministérielles (pondération de 20 % ou 50 %,
   sessions de janvier, juin et août) changent : les skills demandent de les
   vérifier sur Québec.ca.
2. Les pages de Québec.ca et les PDF de `cdn-contenu.quebec.ca` sont lisibles
   par un agent. La page de recherche d'Alloprof ne l'est pas : utiliser une
   recherche web limitée à `alloprof.qc.ca`.
3. Les menus de Claude, ChatGPT et Copilot changent souvent : vérifie les
   guides de `plateformes/` avec l'aide officielle de chaque plateforme.
4. À vérifier une à une : les adresses de RECITUS, Usito et de la Banque de
   dépannage linguistique, et les numéros de Tel-jeunes et de LigneParents.

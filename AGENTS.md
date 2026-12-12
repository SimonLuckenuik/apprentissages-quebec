# AGENTS.md

Guide destiné aux agents (Claude, ChatGPT, Codex et autres) et aux personnes
qui travaillent dans ce dépôt. Il explique le contexte, le pourquoi et les
règles de travail : quoi mettre à jour, pour qui on écrit, avec quel ton.

Les procédures techniques (structure, construction, publication) sont dans
[CONTRIBUER.md](CONTRIBUER.md).

## 1. Contexte

Le dépôt `apprentissages-quebec` (« Apprentissages Québec ») regroupe des
outils d'apprentissage en français pour le Québec. Il contient deux plugins.

1. `apprentissages-scolaires-quebec` (« Apprentissages Scolaires Québec ») :
   élèves de la 1re année du primaire à la 5e secondaire, et leurs parents;
2. `apprentissages-collegiaux-quebec` (« Apprentissages Collégiaux Québec ») :
   étudiants du cégep, pour la formation générale (français, philosophie,
   anglais) et Sciences de la nature.

Chaque outil est un skill. Les skills accompagnent la personne à partir de son
propre matériel (photos de pages, notes, plan de cours, liens publics) et
enseignent surtout en posant des questions.

Le contenu suit :

1. au primaire et au secondaire : le Programme de formation de l'école
   québécoise (PFEQ), la Progression des apprentissages (PDA) et les cadres
   d'évaluation du ministère de l'Éducation;
2. au collégial : les devis ministériels des programmes (objectifs et
   standards) et l'épreuve uniforme de français, du ministère de
   l'Enseignement supérieur.

## 2. Pourquoi

1. Les outils de tutorat génériques ignorent les réalités québécoises :
   programmes, terminologie (grammaire actuelle), notation (3,5; 12,50 $),
   épreuves ministérielles, séquences CST, TS et SN.
2. L'élève apprend mieux à partir du matériel de son enseignant. Ce matériel
   fait foi.
3. Les élèves ont de 6 à 17 ans, les étudiants du cégep 17 ans et plus. Le
   contenu peut être exigeant, mais la langue doit rester claire.
4. Les familles utilisent des outils différents. Un même skill doit
   fonctionner dans Claude, ChatGPT, Microsoft 365 Copilot (le Copilot
   d'Office avec un compte scolaire ou de travail, pas GitHub Copilot) et
   Google Gemini.

## 3. Comment, en bref

1. Un skill est un dossier `plugins/<plugin>/skills/<skill>/` avec `SKILL.md`
   (instructions de l'agent) et `README.md` (guide pour les personnes).
2. Les références communes sont dans `plugins/<plugin>/partage/` et citées
   par `../../partage/<fichier>.md`.
3. `scripts/build.ps1` vérifie tout et produit les paquets pour chaque
   plateforme. GitHub Actions le lance à chaque changement.
4. Le dépôt est un marketplace Claude Code nommé `apprentissages-quebec`.

Détails : [CONTRIBUER.md](CONTRIBUER.md).

## 4. Publics et ton de chaque document

Chaque document a un public précis. Écris pour lui.

| Document | Public | Ton et style |
| --- | --- | --- |
| `README.md` | Grand public : élèves, parents, enseignants | Simple, sans jargon technique. Présente l'idée, le public, le but. Aucun détail technique sur les skills. |
| `plateformes/*.md` | Grand public non technique | Étapes numérotées, une action par étape, noms des menus en gras avec l'anglais entre parenthèses. Vouvoiement. |
| `skills/<skill>/README.md` | Élèves (tutoiement) ou parents et grand public (vouvoiement) | Très simple : à quoi ça sert, pour qui, phrases pour commencer, déroulement, limites, conseils. |
| `skills/<skill>/SKILL.md` | L'agent qui aide l'élève ou l'étudiant | Consignes claires et directes, à l'impératif. Phrases simples : l'agent imite le style de ses instructions. |
| `partage/*.md` | L'agent | Comme `SKILL.md`. |
| `CONTRIBUER.md`, `docs/*.md` | Contributeurs et agents de développement | Technique, précis, concis. |
| `AGENTS.md` | Agents et contributeurs | Règles et raisons, concis. |

Règles pour les documents destinés au grand public (`README.md`,
`plateformes/`, `README.md` des skills) :

1. Phrases courtes, une idée par phrase, mots courants.
2. Explique tout terme technique en une phrase (ex. « un skill : un ensemble
   d'instructions que l'assistant suit »), ou évite-le.
3. Pas de commande, de chemin de fichier ou de détail de construction, sauf le
   nom d'un fichier à télécharger et la ligne `/plugin install` de Claude
   Code dans le `README.md` d'un plugin (le répertoire Claude la demande).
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
6. Noms des plugins et des skills : voir la section 7.
7. Noms de fichiers : n'utilise jamais `claude.md`, même dans un sous-dossier.
   Sur Windows, la casse ne compte pas et Claude Code le chargerait comme un
   fichier d'instructions `CLAUDE.md`. Le guide Claude s'appelle
   `plateformes/anthropic-claude.md`.
8. Liens : utilise la syntaxe Markdown `[texte](adresse)`, jamais une adresse
   nue. Vérifie d'abord que l'adresse répond. Entre fichiers du dépôt, mets un
   lien relatif (ex. `[mathematique.md](mathematique.md)`). Un modèle
   d'adresse qui n'est pas une vraie page (ex. avec `<fichier>`) reste en code
   en ligne. Le script de construction refuse les adresses nues hors du code.

### Formats dans les fichiers Markdown

Les skills consultent les exemples du guide dans leur propre plugin.
Garde les deux copies identiques lors d’une mise à jour.
[Guide scolaire](plugins/apprentissages-scolaires-quebec/partage/formats-de-communication.md) ·
[Guide collégial](plugins/apprentissages-collegiaux-quebec/partage/formats-de-communication.md)

1. Écris les formules et les symboles mathématiques en LaTeX pour le rendu
   KaTeX. Utilise
   `$...$` dans une phrase et `$$...$$` sur des lignes séparées pour une
   équation à mettre en évidence. Par exemple, écris
   `$E_k = \frac{1}{2}mv^2$` pour conserver l’indice et l’exposant.
2. Utilise un accent grave de chaque côté pour les codes, les identifiants et
   les notations littérales. Pour un bloc de plusieurs lignes, indique le
   format après les trois accents graves d’ouverture. Écris par exemple
   `text` pour du texte à conserver tel quel, `json` pour des données JSON,
   `powershell` pour une commande PowerShell ou `mermaid` pour un diagramme.
3. Choisis un tableau Markdown pour comparer des valeurs précises. Utilise
   du texte ASCII ou Unicode, dans un bloc `text` si l’alignement compte,
   pour une représentation simple.
4. Utilise Mermaid pour expliquer des étapes, des relations ou des parcours,
   ou Graphviz DOT pour un graphe dont les nœuds et les liens demandent une
   disposition plus précise. Nomme les relations importantes dans le texte
   pour que le fichier reste lisible si la plateforme affiche le bloc sans
   le rendre.
5. Utilise une figure SVG lorsqu’un diagramme standard ne rend pas bien la
   géométrie ou la disposition voulue. Joins-la au document par un chemin
   relatif et ajoute un texte de remplacement. Un bloc `svg` convient pour
   présenter le code source de la figure.
6. Pour les données, utilise les graphiques natifs ou Chart.js pour les
   graphiques courants, Vega ou Vega-Lite pour décrire le graphique sous
   forme de spécification, et D3 pour une visualisation personnalisée.
7. Utilise HTML et JavaScript pour une visualisation interactive lorsque la
   manipulation aide à comprendre le contenu. Choisis Three.js lorsque la
   représentation en trois dimensions est utile, par exemple pour examiner
   une figure sous plusieurs angles.

## 6. Quoi mettre à jour

Avant de terminer un changement, vérifie cette liste. `<préfixe>` vaut
`scolaire` ou `collegial` (section 7).

| Si tu changes... | Mets aussi à jour... |
| --- | --- |
| un skill (ajout, retrait, nom, rôle) | le catalogue de `<préfixe>-guide-demarrage/SKILL.md`, le `README.md` du skill, son `agents/openai.yaml`, le tableau des outils de `README.md`, le tableau de la section 7 ci-dessous |
| les phrases qui déclenchent un skill (`description`) | la phrase pour commencer dans le catalogue du guide de démarrage, le `default_prompt` de son `agents/openai.yaml` et la section « Comment commencer » du `README.md` du skill |
| les commandes d'un skill (ex. « mon progrès ») | le guide de démarrage du plugin (règles du jeu) et le `README.md` du skill |
| le déroulement d'un skill | la section « Comment ça se passe » de son `README.md` |
| `partage/niveau-de-langage.md` d'un plugin | relis tous les skills du plugin et leurs `README.md` : ils doivent rester cohérents |
| les documents du PFEQ | les fichiers de `partage/pfeq/`, la date « Liens vérifiés le » et le tableau de `partage/pfeq/index.md` (voir section 10) |
| les devis du collégial ou l'épreuve uniforme | les fichiers de `partage/programmes/` du plugin collégial et leur date « Liens vérifiés le » |
| un plugin (ajout, nom, préfixe) | le tableau `$PLUGINS` de `scripts/build.ps1`, `scripts/instructions-courtes/<préfixe>.md`, `marketplace.json`, `README.md`, `plateformes/*.md`, `CONTRIBUER.md` et ce fichier |
| les paquets produits ou leur nom | `plateformes/*.md` et `CONTRIBUER.md` |
| les menus d'une plateforme | le guide correspondant dans `plateformes/` |
| la structure du dépôt ou le script de construction | `CONTRIBUER.md` et, au besoin, ce fichier |
| un skill de dépôt (`.claude/skills/`, `.agents/skills/`) | les deux copies de son `SKILL.md`, identiques, et la section 12 |
| la procédure des documents officiels ou `scripts/documents-officiels.py` | `docs/procedure-documents-officiels.md` et le `SKILL.md` de `sommaires-documents-officiels` |
| l'ajout, le déplacement, le retrait ou le titre d'un sommaire dans `partage/reperes/` | les index des plugins, générés par `pwsh scripts/generer-reperes.ps1` |
| un élément de [todo.md](todo.md) (fait, ajouté ou abandonné) | la case de cet élément dans `todo.md` |
| une source d'examens ou d'exercices publics | [docs/sources-exemples-examens.md](docs/sources-exemples-examens.md), avec l'adresse vérifiée et la date |
| les exigences du répertoire Claude, une réponse du formulaire de soumission ou la revue du droit d'auteur | [docs/repertoire-claude.md](docs/repertoire-claude.md) |
| un changement qui demande un nouveau `X` ou `Y` (section 6.1) | `VERSION` : écris `X.Y.0` dans le même commit. Ne touche jamais `Z` ni le champ `version` des `plugin.json` : le hook pre-commit s'en charge (voir `CONTRIBUER.md`, section 9) |

`scripts/build.ps1` vérifie automatiquement une partie de ces règles : skill
absent du catalogue du guide de démarrage, `README.md` de skill manquant,
skill absent du tableau de `README.md`, section d'ouverture manquante, nom de
skill hors convention ou en double.

### 6.1 Numéro de version

Le numéro est `X.Y.Z`, dans `VERSION`. Le hook pre-commit incrémente `Z` à
chaque commit. Toi, change `X` ou `Y` selon cette règle :

1. `Y` (`0.1.Z` devient `0.2.0`) : une nouveauté visible par la personne
   qui utilise les outils.
   1.1. Ajout, retrait ou nouveau rôle d'un skill.
   1.2. Nouvelle commande (ex. « mon progrès ») ou nouveau mode.
   1.3. Déroulement d'un skill changé d'une façon qu'elle remarquera.
   1.4. Nouvelle discipline, nouveau niveau ou nouvelle plateforme couverts.
2. `X` (`0.4.Z` devient `1.0.0`) : un changement qui oblige la personne à
   réinstaller ou à changer ses habitudes.
   2.1. Ajout, retrait ou renommage d'un plugin.
   2.2. Renommage d'un skill ou changement de ses phrases de déclenchement
        principales.
   2.3. Changement du format ou du nom des paquets produits.
   2.4. Tant que `X` vaut 0, un changement de ce type fait monter `Y`. Le
        passage à `1.0.0` se fait seulement à la demande du responsable du
        dépôt.
3. Sinon, ne change rien : corrections, sommaires, fiches, liens et
   documentation ne font monter que `Z`.
4. Un seul changement de `X` ou de `Y` par série de commits poussés.

## 7. Plugins, skills et noms

### 7.1 Convention de nommage

1. Ordre d'enseignement : `scolaire` (primaire et secondaire) ou `collegial`.
   Un nouvel ordre (ex. `universitaire`) suit le même modèle.
2. Plugin : `apprentissages-<ordre au pluriel>-quebec`
   (`apprentissages-scolaires-quebec`, `apprentissages-collegiaux-quebec`).
   Son nom public est le même en mots (« Apprentissages Collégiaux Québec »).
3. Skill : `<préfixe>-<discipline ou fonction>[-<activité>]`, où le préfixe
   est l'ordre au singulier (`scolaire-`, `collegial-`). Le préfixe rend le
   nom unique dans Claude.ai, ChatGPT, Copilot et Gemini, où les skills ne
   sont pas regroupés par plugin, et dans les versions GitHub, où tous les
   ZIP sont côte à côte.
4. Minuscules, sans accents, mots séparés par des tirets, 64 caractères au
   plus. Disciplines au nom officiel (`francais`, `mathematique`,
   `philosophie`, `sciences-nature`, `histoire-quebec-canada`). Pas de
   « MEQ », « Ministère » ni « Alloprof ».
5. Fonctions communes au même nom dans chaque plugin : `guide-demarrage`,
   `tuteur-socratique`, `pratique`, `carnet`.
6. Marketplace : `apprentissages-quebec`.

### 7.2 Apprentissages Scolaires Québec

| Skill | Rôle |
| --- | --- |
| `scolaire-guide-demarrage` | Accueille la personne et explique comment utiliser les autres skills. Porte d'entrée : son catalogue doit toujours être à jour. |
| `scolaire-tuteur-socratique` | Tutorat socratique à partir du matériel de l'élève, toutes matières, en mode apprendre ou réviser. |
| `scolaire-pratique` | Exercices ciblés et examens de pratique originaux à partir du matériel fourni ou des notions décrites. Conserve un carnet de pratique et propose le tutorat au besoin. |
| `scolaire-carnet` | Sauvegarde les progrès et permet la reprise entre les séances. Suit le format commun de `partage/carnet.md`. |
| `scolaire-francais-ecriture` | Révision d'un texte de l'élève selon le cadre d'évaluation, sans le réécrire. |
| `scolaire-mathematique-situation-probleme` | Résolution guidée d'un problème, séquences CST, TS et SN. |
| `scolaire-histoire-quebec-canada` | Analyse de documents et réponses construites, 3e et 4e secondaire. |
| `scolaire-preparation-epreuves-ministerielles` | Plan de révision et examens de pratique originaux. |
| `scolaire-aide-parents` | Aide aux parents pour comprendre l'école et soutenir leur enfant. |

### 7.3 Apprentissages Collégiaux Québec

| Skill | Rôle |
| --- | --- |
| `collegial-guide-demarrage` | Porte d'entrée du plugin collégial. Son catalogue doit toujours être à jour. |
| `collegial-tuteur-socratique` | Tutorat socratique pour tout cours, à partir du plan de cours et des notes, en mode apprendre ou réviser. |
| `collegial-pratique` | Exercices ciblés et examens de pratique originaux à partir du matériel fourni ou des notions décrites. Conserve un carnet de pratique et propose le tutorat au besoin. |
| `collegial-carnet` | Sauvegarde les progrès et permet la reprise entre les séances. Suit le format commun de `partage/carnet.md`. |
| `collegial-francais-litterature` | Analyse littéraire et dissertation, révision sans réécriture. |
| `collegial-francais-epreuve-uniforme` | Préparation à l'épreuve uniforme de français, sujets de pratique originaux. |
| `collegial-philosophie` | Lecture de textes philosophiques et argumentation. |
| `collegial-anglais` | Anglais, langue seconde, activités en anglais selon le niveau. |
| `collegial-mathematique` | Calcul différentiel et intégral, algèbre linéaire, statistiques. |
| `collegial-sciences-nature` | Physique, chimie et biologie, profils santé et sciences pures; programmation en sciences (0F01); projet de fin d'études (0NTC). |
| `collegial-sciences-nature-laboratoire` | Révision d'un rapport de laboratoire, sans calcul ni rédaction à la place de l'étudiant. |

### 7.4 Descriptions et déclencheurs

La `description` d'un skill décide quand l'assistant le déclenche. D'autres
skills, hors de ce dépôt, peuvent être installés en même temps. Donc :

1. Dis ce que fait le skill, pour qui, et quand l'utiliser. Si un autre skill
   du plugin convient mieux dans un cas voisin, nomme ce cas.
2. Termine par « Déclencheurs : » et des phrases que l'élève, l'étudiant ou le
   parent écrirait vraiment. Évite les mots trop généraux (« aide »,
   « bonjour »).
3. Les déclencheurs d'un guide de démarrage contiennent le nom de sa
   collection. Phrases recommandées au public : « Comment utiliser
   Apprentissages Scolaires Québec? » et « Comment utiliser Apprentissages
   Collégiaux Québec? » (`README.md`, `plateformes/`).
4. Les phrases du catalogue du guide de démarrage et de la section « Comment
   commencer » de chaque `README.md` reprennent ces déclencheurs.

## 8. Règles de contenu des skills

Non négociables, dans chaque skill :

1. Le matériel de l'élève fait foi; au collégial, le plan de cours. Ne pas remplacer la terminologie ou la
   méthode de son enseignant.
2. Ne jamais faire un devoir ou un travail noté à la place de l'élève. Au
   collégial, demander ce que le plan de cours permet comme aide, y compris
   l'usage de l'IA.
3. Ne jamais reproduire une épreuve ministérielle sécurisée ou l'épreuve
   uniforme de français, ni prétendre qu'un examen de pratique en est une, ni
   aider à en obtenir une.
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

Chaque plugin a son `partage/niveau-de-langage.md`.

1. Plugin scolaire : chaque skill commence par la section « Avant de
   commencer : le niveau scolaire » et cite
   `../../partage/niveau-de-langage.md`. L'agent demande toujours le niveau,
   avec l'ordre (primaire ou secondaire) et l'année, et fait préciser une
   réponse ambiguë comme « première année ».
2. Plugin collégial : chaque skill commence par la section « Avant de
   commencer : le programme et le cours ». L'agent demande le programme (et le
   profil), la session et le cours.
3. Langue : français, sauf en anglais, langue seconde, où les activités se
   font en anglais. Avec un parent qui ne comprend ni le français ni
   l'anglais, la langue de son choix. Les règles de niveau de langage
   s'appliquent dans toutes les langues.
4. Les exemples de questions d'un skill respectent les longueurs de phrase du
   niveau visé.
5. Toute modification d'un de ces fichiers touche tous les skills du plugin :
   relis-la avec des exemples de chaque niveau.

## 10. Documents officiels et droit d'auteur

1. `partage/pfeq/index.md` explique à l'agent les types de documents (PDA,
   programme, cadre d'évaluation) et lequel consulter selon la situation. Un
   fichier par discipline donne les liens.
2. Ces fichiers sont maintenus à la main. L'organisation du site Québec.ca et
   la marche à suivre sont dans
   [docs/organisation-site-quebec-ca.md](docs/organisation-site-quebec-ca.md).
3. Au collégial, `partage/programmes/index.md` explique les devis, la
   formation générale, le plan de cours et l'épreuve uniforme de français.
4. Le gouvernement du Québec détient les droits sur ces documents. Sa page
   « Droit d'auteur » interdit de les reproduire, adapter ou publier sans
   autorisation préalable. Le dépôt contient donc des liens, jamais le texte
   des documents. N'ajoute pas de PDF du Ministère ni leur conversion sans une
   autorisation écrite, consignée dans le dépôt.
5. Pour lire ces documents et vérifier les fichiers `partage/`, suis
   [docs/procedure-documents-officiels.md](docs/procedure-documents-officiels.md).
   Les PDF et leur texte restent locaux, ignorés par git. Le dépôt reçoit
   seulement les sommaires réécrits en ses mots, assez complets pour ne pas
   avoir à lire l'original, avec une fiche détaillée par question ou sujet
   d'exemple pour en créer des équivalents originaux
   (`plugins/<plugin>/partage/reperes/`, vérifiés par
   `scripts/documents-officiels.py verifier`) et des faits courts dans
   `partage/`, toujours avec le lien vers la source.
6. Les sommaires de `partage/reperes/` sont les fiches internes des skills.
   Consulte d'abord la fiche Markdown pour choisir les notions, construire
   des exercices originaux et guider la rétroaction. Ouvre le PDF officiel
   si la fiche manque ou si une précision doit être confirmée.
   Le matériel et les consignes de l'enseignant restent prioritaires.
   Garde les références officielles et internes hors des réponses
   pédagogiques.

## 11. Vérification des faits

1. Les repères sur les épreuves ministérielles (pondération de 20 % ou 50 %,
   sessions de janvier, juin et août) changent : les skills demandent de les
   vérifier sur Québec.ca.
2. Les pages de Québec.ca et les PDF de `cdn-contenu.quebec.ca` sont lisibles
   par un agent. La page de recherche d'Alloprof ne l'est pas : utiliser une
   recherche web limitée à `alloprof.qc.ca`.
3. Les menus de Claude, ChatGPT, Copilot et Gemini changent souvent : vérifie les
   guides de `plateformes/` avec l'aide officielle de chaque plateforme.
4. À vérifier une à une : les adresses de RECITUS, Usito et de la Banque de
   dépannage linguistique, et les numéros de Tel-jeunes et de LigneParents.
5. Les conditions des plateformes changent aussi. Par exemple, les
   compétences de Gemini sont réservées aux 18 ans et plus (aide de Google,
   décembre 2026) : le guide `plateformes/google-gemini.md` en tient compte.

## 12. Skills de dépôt

Des skills servent aux agents qui travaillent dans ce dépôt, sans être
distribués. Claude Code les lit dans `.claude/skills/`, Codex dans
`.agents/skills/`. Les deux copies de chaque `SKILL.md` sont identiques et
renvoient à une procédure de `docs/`.

| Skill | Rôle |
| --- | --- |
| `sommaires-documents-officiels` | Télécharger les PDF officiels cités dans `partage/` et dans les [tableaux des sources supplémentaires](documents-officiels/urls-supplementaires.md), en faire un sommaire par type et corriger les fichiers du dépôt. Voir la [procédure](docs/procedure-documents-officiels.md). |

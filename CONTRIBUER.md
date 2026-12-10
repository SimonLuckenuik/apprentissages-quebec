# Contribuer

Guide technique pour modifier les outils d'Apprentissages Québec, en ajouter
ou publier une version.
Les règles de contenu, de ton et de mise à jour sont dans
[AGENTS.md](AGENTS.md) : lisez-les avant de commencer.

## 1. Principes techniques

1. Chaque outil est un **skill** au format ouvert Agent Skills : un dossier
   avec un fichier `SKILL.md` (en-tête YAML `name` et `description`, puis les
   instructions). Claude, ChatGPT, Microsoft 365 Copilot et Google Gemini
   lisent ce format.
2. Les skills sont regroupés dans un **plugin** par ordre d'enseignement :
   `apprentissages-scolaires-quebec` (primaire et secondaire) et
   `apprentissages-collegiaux-quebec` (collégial). Le dépôt est un
   **marketplace** Claude Code, `apprentissages-quebec`, qui liste les
   plugins.
3. Les **références communes** (niveau de langage, ressources québécoises,
   documents officiels) sont écrites une seule fois, au niveau du plugin, dans
   `partage/`. Un plugin ne lit pas le `partage/` d'un autre : Claude Code
   copie chaque plugin seul dans son cache. Les skills les citent par un chemin relatif
   (`../../partage/<fichier>.md`).
4. Le script `scripts/build.ps1` vérifie les skills et produit des
   **paquets autonomes** : un skill, avec une copie des références communes et
   des chemins réécrits.

## 2. Organisation du dépôt

```
README.md                  présentation pour le grand public
CONTRIBUER.md              ce guide
AGENTS.md                  contexte et règles de travail (agents et personnes)
CLAUDE.md                  renvoie à AGENTS.md pour Claude Code
VERSION                    début du numéro de version (X.Y)
todo.md                    ce qui reste à couvrir (pistes, à cocher)
.claude-plugin/
  marketplace.json         catalogue des plugins
.claude/skills/            skills de dépôt pour Claude Code (non distribués)
.agents/skills/            les mêmes skills, pour Codex
.github/workflows/
  construire.yml           vérifications, paquets et publication des versions
docs/
  organisation-site-quebec-ca.md   où trouver les documents du PFEQ
  procedure-documents-officiels.md téléchargement et sommaires des PDF officiels
  sources-exemples-examens.md      examens et exercices publics trouvés en ligne
plateformes/
  anthropic-claude.md      installation dans Claude (grand public)
  google-gemini.md         installation dans Google Gemini (grand public)
  microsoft-copilot.md     installation dans Microsoft Copilot (grand public)
  openai-chatgpt.md        installation dans ChatGPT (grand public)
plugins/
  apprentissages-scolaires-quebec/     primaire et secondaire, préfixe scolaire-
    .claude-plugin/
      plugin.json          manifeste pour Claude
    .codex-plugin/
      plugin.json          manifeste pour ChatGPT et Codex
    partage/               références communes à tous les skills du plugin
      niveau-de-langage.md
      ressources-quebecoises.md
      index-reperes.md      index généré des sommaires
      reperes/             sommaires éditables par niveau et type
      pfeq/
        index.md           mode d'emploi des documents du PFEQ
        <discipline>.md    liens par discipline
    skills/
      scolaire-<skill>/
        SKILL.md           instructions de l'agent
        README.md          guide d'utilisation (grand public)
        references/        fichiers propres au skill (facultatif)
  apprentissages-collegiaux-quebec/    collégial, préfixe collegial-
    .claude-plugin/plugin.json
    .codex-plugin/plugin.json
    partage/
      niveau-de-langage.md
      ressources-quebecoises.md
      index-reperes.md
      reperes/
      programmes/
        index.md           mode d'emploi des devis ministériels
        <programme>.md     liens par programme ou composante
    skills/
      collegial-<skill>/
scripts/
  build.ps1                vérifications et paquets
  documents-officiels.py   téléchargement, extraction et vérification des sommaires
  generer-reperes.ps1      index des sommaires et regroupements pour les paquets à plat
  instructions-courtes/
    scolaire.md            modèle d'instructions pour GPT et agents Copilot
    collegial.md
dist/                      paquets générés (ignorés par git)
documents-officiels/       liens supplémentaires versionnés, PDF et texte locaux ignorés
```

## 3. Construire les paquets

Prérequis : PowerShell 7 (`pwsh`).

```powershell
pwsh scripts/build.ps1
```

Le script refuse la construction si :

1. le champ `name` d'un skill ne correspond pas au nom de son dossier;
2. la `description` manque;
3. le corps de `SKILL.md` dépasse 20 000 caractères (limite de Microsoft
   Copilot);
4. un fichier cité (`../../partage/...` ou `references/...`) n'existe pas;
5. un skill ne cite pas `niveau-de-langage.md` ou n'a pas la section
   d'ouverture de son plugin (« Avant de commencer : le niveau scolaire » ou
   « Avant de commencer : le programme et le cours »);
6. un skill n'a pas de `README.md`, ou le `README.md` principal n'y renvoie
   pas;
7. le catalogue du guide de démarrage d'un plugin ne correspond pas à ses
   skills;
8. le nom d'un skill ne commence pas par le préfixe de son plugin, dépasse
   64 caractères ou existe déjà dans un autre plugin;
9. un plugin est absent du tableau `$PLUGINS` de `build.ps1`, ou son modèle
   `scripts/instructions-courtes/<préfixe>.md` manque;
10. un texte contient un tiret cadratin ou demi-cadratin;
11. un texte contient une adresse web nue, hors du code : utilise
    `[texte](adresse)`, et un lien relatif entre fichiers du dépôt;
12. les instructions courtes dépassent 8 000 caractères;
13. un sommaire de `partage/reperes/` contient un tiret
    cadratin ou demi-cadratin, ou une adresse nue;
14. un skill de dépôt n'a pas la même copie de `SKILL.md` dans
    `.claude/skills/` et dans `.agents/skills/`.

Il crée quatre paquets par skill dans `dist/` :

| Fichier | Contenu | Usage |
| --- | --- | --- |
| `<skill>.zip` | dossier du skill, références dans `references/` | Claude.ai, ChatGPT (Skills) |
| `<skill>-microsoft-copilot.zip` | même contenu, `SKILL.md` à la racine | Microsoft 365 Copilot (Agent Builder, Skills) |
| `<skill>-google-gemini.zip` | même contenu, `SKILL.md` à la racine | Google Gemini (page Compétences) |
| `<skill>-connaissances.zip` | Instructions à coller, références à plat (`pfeq.md` ou `programmes.md`) et repères internes regroupés par niveau. | GPT personnalisé, agent Copilot sans skills |

Le `README.md` d'un skill n'est pas inclus dans ces paquets : il s'adresse aux
personnes qui consultent le dépôt.

Il crée aussi un paquet par plugin :

| Fichier | Contenu | Usage |
| --- | --- | --- |
| `<plugin>.plugin` | archive ZIP du dossier `plugins/<plugin>/` (`.claude-plugin/plugin.json` à la racine, `skills/`, `partage/`), avec un champ `version` ajouté au `plugin.json` de l'archive | import manuel dans Claude (Personnaliser, Plugins), forfaits payants |

`pwsh scripts/build.ps1 -Version 0.1.12` fixe ce numéro. Sans `-Version`, le
script prend `VERSION` suivi de `.0-local` (ex. `0.1.0-local`).

Le guide public [plateformes/fichiers-des-versions.md](plateformes/fichiers-des-versions.md)
décrit chaque fichier d'une version. Mets-le à jour si les paquets changent.

## 4. Installer avec Claude Code

Depuis GitHub :

```
/plugin marketplace add SimonLuckenuik/apprentissages-quebec
/plugin install apprentissages-scolaires-quebec@apprentissages-quebec
/plugin install apprentissages-collegiaux-quebec@apprentissages-quebec
```

Pour tester une copie locale, remplace le dépôt GitHub par le chemin de
ton dossier de travail.

Validation :

```powershell
claude plugin validate .
```

```powershell
claude plugin validate plugins/apprentissages-scolaires-quebec
```

```powershell
claude plugin validate plugins/apprentissages-collegiaux-quebec
```

## 5. Ajouter ou modifier un skill

1. Créer `plugins/<plugin>/skills/<nom>/SKILL.md`, avec `name: <nom>`
   identique au nom du dossier. Le nom suit la convention de
   [AGENTS.md](AGENTS.md) : `<préfixe>-<discipline ou fonction>[-<activité>]`.
2. Écrire la `description` avec les phrases qui déclenchent le skill, en
   français.
3. Commencer le corps par la section d'ouverture du plugin (copier celle d'un
   autre skill du même plugin) et citer `../../partage/niveau-de-langage.md`.
4. Placer le contenu long propre au skill dans `references/`, et le contenu
   utile à plusieurs skills dans `partage/`.
5. Écrire le `README.md` du skill (modèle : un skill existant).
6. Faire les mises à jour liées : voir la liste de [AGENTS.md](AGENTS.md),
   section « Quoi mettre à jour ».
7. Lancer `pwsh scripts/build.ps1` et les validations de la section 4.

## 6. Ajouter un plugin au marketplace

1. Choisir le nom `apprentissages-<ordre>-quebec` et un préfixe de skill
   court (voir [AGENTS.md](AGENTS.md)).
2. Créer `plugins/<plugin>/.claude-plugin/plugin.json`, sans champ `version`.
   Créer aussi `plugins/<plugin>/.codex-plugin/plugin.json` avec le même
   nom, le chemin `./skills/` et l'adresse du site sous
   `interface.websiteURL`. Renseigner `homepage` dans les deux manifestes.
3. Ajouter le plugin au tableau `$PLUGINS` de `scripts/build.ps1`, avec son
   préfixe et le titre de sa section d'ouverture.
4. Créer `scripts/instructions-courtes/<préfixe>.md`.
5. Ajouter ses références communes dans `plugins/<plugin>/partage/`, dont
   `niveau-de-langage.md` et `ressources-quebecoises.md`.
6. Ajouter ses skills dans `plugins/<plugin>/skills/`, dont un
   `<préfixe>-guide-demarrage` avec un catalogue.
7. Ajouter une entrée dans `.claude-plugin/marketplace.json` avec
   `"source": "./plugins/<plugin>"`, sans champ `version` (section 9).
8. Ajouter ses skills au tableau des outils de `README.md` et les nouvelles
   phrases aux guides de `plateformes/`.

## 7. Mettre à jour les documents officiels

1. Primaire et secondaire : les fichiers de `partage/pfeq/` sont maintenus à
   la main. La marche à suivre et l'organisation du site Québec.ca sont
   décrites dans
   [docs/organisation-site-quebec-ca.md](docs/organisation-site-quebec-ca.md).
2. Collégial : les fichiers de `partage/programmes/` donnent les liens vers
   les devis du ministère de l'Enseignement supérieur et vers l'épreuve
   uniforme de français. Les devis sont listés sur la page
   [Programmes d'études préuniversitaires](https://www.quebec.ca/education/cegeps-colleges-prives/services/programmes/programmes-etudes-preuniversitaires).
   Vérifie la version du devis et change la date « Liens vérifiés le ».
3. Pour lire le contenu des documents et vérifier les fichiers `partage/`,
   suis [docs/procedure-documents-officiels.md](docs/procedure-documents-officiels.md) :
   téléchargement des PDF, extraction du texte, sommaire par type de
   document, vérification qu'aucun passage n'est recopié. Dans Claude Code et
   Codex, le skill de dépôt `sommaires-documents-officiels` lance cette
   procédure. Les PDF et leur texte restent locaux, ignorés par git.
   Modifie chaque sommaire directement dans le `partage/reperes/` du
   plugin concerné. Quand le titre ou le chemin d'un sommaire change,
   lance `pwsh scripts/generer-reperes.ps1` pour actualiser
   `index-reperes.md`. Le tri des fiches utilise leurs chemins sans extension
   dans un ordre indépendant de la langue et de la plateforme. Le marketplace
   et les paquets de skills fournissent
   une fiche par sommaire. La construction vérifie l'index et produit les
   regroupements par niveau dans `dist/` pour les paquets de connaissances
   à plat.

### 7.1 Skills de dépôt

Un skill de dépôt aide les contributeurs. Il n'est dans aucun plugin et n'est
pas distribué.

1. Claude Code lit `.claude/skills/<nom>/SKILL.md`; Codex lit
   `.agents/skills/<nom>/SKILL.md`. Mets la même copie aux deux endroits :
   `build.ps1` le vérifie.
2. Garde le `SKILL.md` court. Mets la procédure dans `docs/` et renvoie à
   elle.
3. Le nom ne prend pas de préfixe `scolaire-` ni `collegial-`.

## 8. Intégration continue

Le workflow `.github/workflows/construire.yml` s'exécute à chaque poussée sur
`main`, à chaque demande de tirage et à la demande :

1. valide le marketplace et chaque plugin avec `claude plugin validate`;
2. lance `scripts/build.ps1`;
3. conserve les paquets comme artefact « paquets » de l'exécution;
4. sur une poussée sur `main`, publie une version GitHub numérotée avec les
   paquets en pièces jointes (section 9).

Sur `main`, une construction en cours n'est jamais annulée : chaque poussée
produit sa version.

## 9. Versions

1. Chaque poussée sur `main` dont la construction réussit crée une version
   GitHub `vX.Y.N`, marquée « Latest », avec une étiquette du même nom.
   1.1. `X.Y` vient du fichier `VERSION` à la racine (ex. `0.1`).
   1.2. `N` part de 0 et augmente de 1 à chaque version de la série `X.Y`.
2. Pour changer de série (ex. de `0.1` à `0.2` ou `1.0`), modifie `VERSION`.
   La prochaine poussée crée `v0.2.0`.
3. Ne crée pas d'étiquette `v*` à la main : le workflow les numérote.
4. `plugin.json` et `marketplace.json` n'ont pas de champ `version`. Claude
   Code suit alors les commits : les installations voient chaque mise à jour,
   sans qu'on change un numéro. N'ajoute pas ce champ, sinon les utilisateurs
   restent sur l'ancienne copie tant que le numéro ne change pas.
5. Les fichiers `.plugin`, eux, sont importés à la main : leur `plugin.json`
   reçoit le numéro de la version (`X.Y.N`, sans le `v`) pour que la personne
   voie dans Claude quelle version elle a installée. Le workflow calcule le
   numéro avant la construction et le passe à `build.ps1 -Version`. Hors de
   `main`, il ajoute `-test` (paquet non publié).

Les guides d'installation du grand public renvoient à la page des versions et
demandent la version marquée « Latest ». Les notes de chaque version renvoient
à [plateformes/fichiers-des-versions.md](plateformes/fichiers-des-versions.md).

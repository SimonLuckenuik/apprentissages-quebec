# Contribuer

Guide technique pour modifier les outils d'Apprentissages Québec, en ajouter
ou publier une version.
Les règles de contenu, de ton et de mise à jour sont dans
[AGENTS.md](AGENTS.md) : lisez-les avant de commencer.

## 1. Principes techniques

1. Chaque outil est un **skill** au format ouvert Agent Skills : un dossier
   avec un fichier `SKILL.md` (en-tête YAML `name`, `description` et
   `license: MIT`, puis les instructions). Claude, ChatGPT, Microsoft 365 Copilot et Google Gemini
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
LICENSE                    licence MIT
SECURITY.md                signalement d'un problème de sécurité
CONTRIBUER.md              ce guide
AGENTS.md                  contexte et règles de travail (agents et personnes)
CLAUDE.md                  renvoie à AGENTS.md pour Claude Code
VERSION                    numéro de version X.Y.Z (Z incrémenté par le hook)
.githooks/pre-commit       incrémente Z et l'écrit dans les plugin.json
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
  repertoire-claude.md             soumission au répertoire Claude et revue du droit d'auteur
plateformes/
  anthropic-claude.md      installation dans Claude (grand public)
  google-gemini.md         installation dans Google Gemini (grand public)
  microsoft-copilot.md     installation dans Microsoft Copilot (grand public)
  openai-chatgpt.md        installation dans ChatGPT (grand public)
plugins/
  apprentissages-scolaires-quebec/     primaire et secondaire, préfixe scolaire-
    README.md              présentation du plugin (fiche du répertoire Claude)
    LICENSE                licence MIT, copie de celle de la racine
    logo.svg               logo de la fiche du répertoire (champ icon)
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
        agents/openai.yaml nom et description affichés dans Codex et ChatGPT
        references/        fichiers propres au skill (facultatif)
  apprentissages-collegiaux-quebec/    collégial, préfixe collegial-
    README.md
    LICENSE
    logo.svg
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
  incrementer-version.ps1  numéro de version, lancé par le hook pre-commit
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
2. la `description` manque ou dépasse 1 024 caractères (limite du format
   Agent Skills);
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
    `.claude/skills/` et dans `.agents/skills/`;
15. un plugin n'a pas de `LICENSE` ou de `README.md` dans son dossier, ou
    ce `README.md` compte moins de 40 mots hors du code, ou le champ `icon`
    de son `plugin.json` manque ou vise un fichier absent;
16. un skill n'a pas d'`agents/openai.yaml` avec un `display_name` de 64
    caractères au plus. Le répertoire Claude
    lit seulement le dossier du plugin et refuse une soumission sans ces
    fichiers.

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
| `<plugin>.plugin` | archive ZIP du dossier `plugins/<plugin>/` (`.claude-plugin/plugin.json` à la racine, `skills/`, `partage/`), avec le numéro de la version dans le `plugin.json` de l'archive | import manuel dans Claude (Personnaliser, Plugins), forfaits payants |

`pwsh scripts/build.ps1 -Version 0.1.12` fixe ce numéro. Sans `-Version`, le
script prend `VERSION` suivi de `-local` (ex. `0.1.28-local`).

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
5. Écrire le `README.md` du skill (modèle : un skill existant) et son
   `agents/openai.yaml` : `display_name` (nom du tableau des outils de
   `README.md`, 64 caractères au plus), `short_description`, `brand_color`
   (couleur du plugin) et `default_prompt` (phrase du catalogue du guide de
   démarrage). Les paquets Copilot et Gemini ne contiennent pas ce fichier.
6. Faire les mises à jour liées : voir la liste de [AGENTS.md](AGENTS.md),
   section « Quoi mettre à jour ».
7. Lancer `pwsh scripts/build.ps1` et les validations de la section 4.

## 6. Ajouter un plugin au marketplace

1. Choisir le nom `apprentissages-<ordre>-quebec` et un préfixe de skill
   court (voir [AGENTS.md](AGENTS.md)).
2. Créer `plugins/<plugin>/.claude-plugin/plugin.json`. Le hook pre-commit
   y ajoute le champ `version` (section 9).
   Créer aussi `plugins/<plugin>/.codex-plugin/plugin.json` avec le même
   nom, le chemin `./skills/` et l'adresse du site sous
   `interface.websiteURL`. Renseigner `homepage` dans les deux manifestes,
   et `"license": "MIT"` dans celui de Claude, ainsi que `repository`,
   `documentationUrl` (son `README.md` sur GitHub) et `supportUrl` (les
   problèmes du projet). Mettre le nom public, avec
   accents et majuscules, dans `displayName` (Claude) et
   `interface.displayName` (Codex) : sinon l'interface affiche `name`.
   Remplir aussi, dans `interface` du manifeste Codex : `shortDescription`,
   `longDescription`, `developerName`, `category`, `defaultPrompt` (3
   phrases au plus, 128 caractères chacune), `brandColor` (couleur du
   logo), `composerIcon` et `logo` (`./logo.svg`).
   Copier `LICENSE` de la racine dans le dossier du plugin et écrire son
   `README.md` (grand public, modèle : un plugin existant). Ajouter un
   `logo.svg` (modèle : un plugin existant, autre couleur de fond) et
   `"icon": "./logo.svg"` dans le manifeste de Claude.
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
4. sur une poussée sur `main`, publie la version GitHub `vX.Y.Z` de
   `VERSION` avec les paquets en pièces jointes, si son étiquette n'existe
   pas encore (section 9).

Sur `main`, une construction en cours n'est jamais annulée.

## 9. Versions

1. Le fichier `VERSION` contient le numéro `X.Y.Z` (ex. `0.1.28`). Le
   hook pre-commit le recopie dans le `plugin.json` de chaque plugin, pour
   Claude et pour Codex. `marketplace.json` n'a pas de champ `version`.
2. `Z` est incrémenté par le hook `.githooks/pre-commit`, à chaque commit.
   Ne le change jamais à la main.
   2.1. Active le hook une fois par copie du dépôt :
        `git config core.hooksPath .githooks` (PowerShell 7 requis).
        `build.ps1` affiche un avertissement s'il est inactif.
   2.2. Le hook part du numéro du dernier commit : relancer un commit qui a
        échoué donne le même numéro. Un `git commit --amend` incrémente
        encore une fois.
   2.3. Pour lancer le calcul sans commit :
        `pwsh scripts/incrementer-version.ps1`.
3. `X` et `Y` changent selon la règle d'[AGENTS.md](AGENTS.md), section 6.
   Écris `X.Y.0` dans `VERSION`, dans le commit du changement : le hook
   garde `Z` à 0.
4. `build.ps1` vérifie que chaque `plugin.json` porte le numéro de
   `VERSION`.
5. Chaque poussée sur `main` dont la construction réussit crée une version
   GitHub `vX.Y.Z`, marquée « Latest », avec une étiquette du même nom. Si
   l'étiquette existe déjà (hook inactif), le workflow construit sans
   publier et affiche un avertissement. Ne crée pas d'étiquette `v*` à la
   main.
6. Claude Code et le répertoire Claude installent une mise à jour quand le
   numéro de `plugin.json` change. Sans le hook, les utilisateurs restent
   sur l'ancienne copie.
7. Les fichiers `.plugin` sont importés à la main : leur `plugin.json` porte
   le numéro de la version, sans le `v`. Hors de `main`, le workflow ajoute
   `-test` (paquet non publié); en local, `build.ps1` ajoute `-local`.

Les guides d'installation du grand public renvoient à la page des versions et
demandent la version marquée « Latest ». Les notes de chaque version renvoient
à [plateformes/fichiers-des-versions.md](plateformes/fichiers-des-versions.md).

# Contribuer

Guide technique pour modifier les outils, en ajouter ou publier une version.
Les règles de contenu, de ton et de mise à jour sont dans
[AGENTS.md](AGENTS.md) : lisez-les avant de commencer.

## 1. Principes techniques

1. Chaque outil est un **skill** au format ouvert Agent Skills : un dossier
   avec un fichier `SKILL.md` (en-tête YAML `name` et `description`, puis les
   instructions). Claude, ChatGPT et Microsoft 365 Copilot lisent ce format.
2. Les skills sont regroupés dans un **plugin**. Le dépôt est un
   **marketplace** Claude Code qui liste les plugins.
3. Les **références communes** (niveau de langage, ressources québécoises,
   documents du PFEQ) sont écrites une seule fois, au niveau du plugin, dans
   `partage/`. Les skills les citent par un chemin relatif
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
.claude-plugin/
  marketplace.json         catalogue des plugins
.github/workflows/
  construire.yml           vérifications, paquets et publication des versions
docs/
  organisation-site-quebec-ca.md   où trouver les documents du PFEQ
plateformes/
  anthropic-claude.md      installation dans Claude (grand public)
  chatgpt.md               installation dans ChatGPT (grand public)
  microsoft-copilot.md     installation dans Microsoft Copilot (grand public)
plugins/
  apprentissages-scolaires-quebec/
    .claude-plugin/
      plugin.json          manifeste du plugin
    partage/               références communes à tous les skills
      niveau-de-langage.md
      ressources-quebecoises.md
      pfeq/
        index.md           mode d'emploi des documents du PFEQ
        <discipline>.md    liens par discipline
    skills/
      <skill>/
        SKILL.md           instructions de l'agent
        README.md          guide d'utilisation (grand public)
        references/        fichiers propres au skill (facultatif)
scripts/
  build.ps1                vérifications et paquets
  instructions-courtes.md  modèle d'instructions pour GPT et agents Copilot
dist/                      paquets générés (ignorés par git)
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
5. un skill ne cite pas `niveau-de-langage.md` ou n'a pas sa section « Avant
   de commencer : le niveau scolaire »;
6. un skill n'a pas de `README.md`;
7. le catalogue de `guide-demarrage` ne correspond pas aux skills présents;
8. un texte contient un tiret cadratin ou demi-cadratin;
9. un texte contient une adresse web nue, hors du code : utilise
   `[texte](adresse)`, et un lien relatif entre fichiers du dépôt;
10. les instructions courtes dépassent 8 000 caractères.

Il crée trois paquets par skill dans `dist/` :

| Fichier | Contenu | Usage |
| --- | --- | --- |
| `<skill>.zip` | dossier du skill, références dans `references/` | Claude.ai, ChatGPT (Skills) |
| `<skill>-microsoft-copilot.zip` | même contenu, `SKILL.md` à la racine | Microsoft 365 Copilot (Agent Builder, Skills) |
| `<skill>-connaissances.zip` | instructions à coller et fichiers à plat; documents du PFEQ réunis dans `pfeq.md` | GPT personnalisé, agent Copilot sans skills |

Le `README.md` d'un skill n'est pas inclus dans les paquets : il s'adresse aux
personnes qui consultent le dépôt.

## 4. Installer avec Claude Code

Depuis GitHub :

```
/plugin marketplace add SimonLuckenuik/apprentissages-scolaires-quebec
/plugin install apprentissages-scolaires-quebec@apprentissages-scolaires-quebec
```

Pour tester une copie locale, remplacer le dépôt GitHub par le chemin du
dossier (ex. `C:/dev/apprentissages-scolaires-quebec`).

Validation :

```powershell
claude plugin validate .
```

```powershell
claude plugin validate plugins/apprentissages-scolaires-quebec
```

## 5. Ajouter ou modifier un skill

1. Créer `plugins/<plugin>/skills/<nom>/SKILL.md`, avec `name: <nom>`
   identique au nom du dossier. Le nom est unique dans tout le dépôt.
2. Écrire la `description` avec les phrases qui déclenchent le skill, en
   français.
3. Commencer le corps par la section « Avant de commencer : le niveau
   scolaire » (copier celle d'un autre skill) et citer
   `../../partage/niveau-de-langage.md`.
4. Placer le contenu long propre au skill dans `references/`, et le contenu
   utile à plusieurs skills dans `partage/`.
5. Écrire le `README.md` du skill (modèle : un skill existant).
6. Faire les mises à jour liées : voir la liste de [AGENTS.md](AGENTS.md),
   section « Quoi mettre à jour ».
7. Lancer `pwsh scripts/build.ps1` et les validations de la section 4.

## 6. Ajouter un plugin au marketplace

1. Créer `plugins/<plugin>/.claude-plugin/plugin.json`.
2. Ajouter ses skills dans `plugins/<plugin>/skills/`, dont un
   `guide-demarrage` propre au plugin.
3. Ajouter ses références communes dans `plugins/<plugin>/partage/`.
4. Ajouter une entrée dans `.claude-plugin/marketplace.json` avec
   `"source": "./plugins/<plugin>"`, sans champ `version` (section 9).

## 7. Mettre à jour les documents du PFEQ

Les fichiers de `partage/pfeq/` sont maintenus à la main. La marche à suivre
et l'organisation du site Québec.ca sont décrites dans
[docs/organisation-site-quebec-ca.md](docs/organisation-site-quebec-ca.md).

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

Les guides d'installation du grand public renvoient à la page des versions et
demandent la version marquée « Latest ».

# Apprentissages Scolaires Québec

Skills d'apprentissage en français pour les élèves du primaire (1re année) à la
5e secondaire au Québec, et pour leurs parents. Ils fonctionnent dans Claude,
ChatGPT et Microsoft 365 Copilot. Le contenu suit le Programme de formation de
l'école québécoise (PFEQ), la Progression des apprentissages (PDA) et les
cadres d'évaluation du ministère de l'Éducation du Québec.

Chaque skill est écrit une seule fois, au format ouvert `SKILL.md` (Agent
Skills). Le dépôt est aussi un marketplace de plugins pour Claude Code.
Le contexte, les règles et l'organisation du dépôt sont décrits dans
[AGENTS.md](AGENTS.md).

## Skills

Plugin `apprentissages-scolaires-quebec` :

| Skill | Rôle | Pour qui |
| --- | --- | --- |
| `guide-demarrage` | Explique comment commencer et quel skill utiliser. | Tout le monde |
| `tuteur-socratique` | Étudier une notion à partir de ses propres pages, par questions. | Élèves, primaire et secondaire |
| `francais-ecriture` | Réviser son texte selon le cadre d'évaluation, sans qu'il soit réécrit. | Élèves, 3e année à secondaire 5 |
| `mathematique-situation-probleme` | Résoudre un problème étape par étape (CST, TS, SN). | Élèves, primaire et secondaire |
| `histoire-quebec-canada` | Analyser des documents et construire ses réponses. | Élèves, secondaire 3 et 4 |
| `preparation-epreuves-ministerielles` | Plan de révision et examens de pratique originaux. | Élèves des niveaux visés |
| `aide-parents` | Comprendre l'école québécoise et aider son enfant. | Parents |

Pour commencer, il suffit d'écrire « Comment ça marche? » : le skill
`guide-demarrage` présente les autres.

## Références communes

Tous les skills partagent trois références internes au plugin, dans
`plugins/apprentissages-scolaires-quebec/partage/`. Les paquets autonomes
(Claude.ai, ChatGPT, Copilot) en reçoivent une copie au moment de la
construction :

1. `niveau-de-langage.md` : longueur des phrases, vocabulaire et consignes
   selon le niveau scolaire, pour des messages simples et faciles à lire, en
   français (ou en anglais pour l'anglais, langue seconde).
2. `ressources-quebecoises.md` : Québec.ca, Alloprof, RECITUS, Usito, OQLF.
3. `pfeq-index.md` : liens vers les 134 programmes, progressions des
   apprentissages et cadres d'évaluation du primaire et du secondaire, générés
   à partir de Québec.ca. L'en-tête explique à l'agent quel document consulter
   selon la situation. Le texte des documents n'est pas distribué, pour
   respecter le droit d'auteur du gouvernement du Québec.

## Installation

### Claude Code (marketplace)

```
/plugin marketplace add SimonLuckenuik/apprentissages-scolaires-quebec
/plugin install apprentissages-scolaires-quebec@apprentissages-scolaires-quebec
```

### Claude.ai, ChatGPT et Microsoft 365 Copilot

Télécharger les paquets de la dernière version GitHub (section Releases), ou
les construire localement (section suivante).

| Fichier | Usage |
| --- | --- |
| `<skill>.zip` | Claude.ai (paramètres, section Skills) et ChatGPT (Skills) |
| `<skill>-microsoft-copilot.zip` | Microsoft 365 Copilot, Agent Builder (Skills) |
| `<skill>-connaissances.zip` | GPT personnalisé ou agent Copilot sans skills : instructions à coller et fichiers de connaissances |

Étapes détaillées : [plateformes/chatgpt.md](plateformes/chatgpt.md) et
[plateformes/microsoft-copilot.md](plateformes/microsoft-copilot.md).

## Construire localement

```powershell
pwsh scripts/build.ps1
```

Le script vérifie les noms, les limites de longueur, le catalogue de
`guide-demarrage` et l'absence de tirets cadratins, puis crée dans `dist/` des
paquets autonomes qui incluent les références communes.

Pour régénérer l'index du PFEQ :

```powershell
python scripts/inventaire_pfeq.py
```

## Intégration continue

GitHub Actions vérifie chaque changement et construit les paquets
(`.github/workflows/construire.yml`). Une étiquette `vX.Y.Z` publie une
version GitHub avec tous les paquets. Chaque mois, un second workflow
(`veille-pfeq.yml`) vérifie si les liens du PFEQ ont changé et propose une mise
à jour. Détails dans [AGENTS.md](AGENTS.md), section 10.

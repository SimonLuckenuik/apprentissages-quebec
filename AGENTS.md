# AGENTS.md

Guide destiné aux agents (Claude, ChatGPT, Codex et autres) et aux personnes
qui travaillent dans ce dépôt. Il explique le contexte, le pourquoi et le
comment du projet.

## 1. Contexte

Ce dépôt regroupe des skills d'apprentissage en français pour les élèves du
Québec, du primaire (1re année) à la 5e secondaire, et pour leurs parents. Les
skills accompagnent l'élève à partir de son propre matériel (photos de pages,
documents, liens publics) et enseignent surtout en posant des questions.

Le contenu enseigné suit :

1. le Programme de formation de l'école québécoise (PFEQ);
2. la Progression des apprentissages (PDA);
3. les cadres d'évaluation du ministère de l'Éducation du Québec (MEQ).

## 2. Pourquoi

1. Les outils de tutorat génériques ignorent les réalités québécoises :
   programmes, terminologie (grammaire actuelle), notation (virgule décimale,
   12,50 $), épreuves ministérielles, séquences CST, TS et SN.
2. L'élève apprend mieux à partir du matériel de son enseignant que d'un
   contenu générique. Ce matériel fait foi.
3. Les élèves ont de 6 à 17 ans. Le contenu peut être exigeant, mais la langue
   doit rester simple et adaptée à leur âge.
4. Les élèves et les familles utilisent des outils différents. Un même skill
   doit donc fonctionner dans trois environnements :
   1. Claude (Claude.ai, application Claude, Claude Code);
   2. ChatGPT;
   3. Microsoft 365 Copilot, le Copilot intégré à Office (Word, Outlook, Teams)
      et utilisé avec un compte scolaire ou de travail. Il ne s'agit pas de
      GitHub Copilot.

## 3. Comment

1. Chaque skill est écrit une seule fois au format ouvert Agent Skills
   (`SKILL.md` avec un en-tête YAML `name` et `description`). Les trois
   plateformes lisent ce format.
2. Les références communes à tous les skills sont des références internes au
   plugin, écrites une seule fois dans `plugins/<plugin>/partage/`. Les skills
   les citent par un chemin relatif : `../../partage/<fichier>.md`. Claude Code
   installe le plugin au complet, donc ce chemin fonctionne tel quel.
   Pour les paquets autonomes (Claude.ai, ChatGPT, Copilot), qui ne
   contiennent qu'un skill, `scripts/build.ps1` copie ces fichiers dans
   `references/` et réécrit les chemins de `SKILL.md`. Aucune copie n'est
   conservée dans le dépôt.
3. Le script `scripts/build.ps1` vérifie aussi les limites de chaque
   plateforme et produit les paquets à téléverser.
4. Pour les environnements qui n'acceptent pas les skills (GPT personnalisé,
   agent Copilot sans skills), on colle des instructions courtes et on ajoute
   les fichiers du skill comme connaissances.
5. Le dépôt est un marketplace de plugins pour Claude Code. Le fichier
   `.claude-plugin/marketplace.json` liste les plugins du dossier `plugins/` :

   ```
   /plugin marketplace add SimonLuckenuik/apprentissages-scolaires-quebec
   /plugin install apprentissages-scolaires-quebec@apprentissages-scolaires-quebec
   ```

6. GitHub Actions vérifie chaque changement, construit les paquets et publie
   une version GitHub à chaque étiquette `vX.Y.Z` (section 10).

## 4. Organisation du dépôt

```
AGENTS.md                  ce guide
CLAUDE.md                  renvoie à AGENTS.md pour Claude Code
README.md                  présentation et installation
.claude-plugin/
  marketplace.json         catalogue des plugins (marketplace Claude Code)
.github/workflows/
  construire.yml           vérification, paquets et publication des versions
  veille-pfeq.yml          mise à jour mensuelle de l'index du PFEQ
plugins/
  <nom-du-plugin>/
    .claude-plugin/
      plugin.json          manifeste du plugin
    partage/               références internes communes à tous les skills
      niveau-de-langage.md
      ressources-quebecoises.md
      pfeq-index.md        généré par scripts/inventaire_pfeq.py
    skills/
      <nom-du-skill>/
        SKILL.md           source unique du skill
        references/        fichiers propres au skill (facultatif)
plateformes/
  instructions/
    modele.md              instructions courtes génériques
    <nom-du-skill>.md      instructions propres à un skill (facultatif)
  chatgpt.md               installation dans ChatGPT
  microsoft-copilot.md     installation dans Microsoft 365 Copilot
scripts/
  build.ps1                vérifications et paquets autonomes dans dist/
  inventaire_pfeq.py       génère l'index des documents du PFEQ
  pfeq-index-entete.md     en-tête de l'index : types de documents et usage
  requirements.txt         dépendances Python
dist/                      paquets générés, ignorés par git
```

Ne modifie jamais à la main :

1. les fichiers de `dist/`;
2. `partage/pfeq-index.md` (modifier `scripts/pfeq-index-entete.md` pour son
   en-tête, ou `scripts/inventaire_pfeq.py` pour la liste).

Modifie la source, puis relance le script.

## 5. Skills du plugin Apprentissages Scolaires Québec

| Skill | Rôle |
| --- | --- |
| `guide-demarrage` | Accueille la personne et explique comment utiliser les autres skills. |
| `tuteur-socratique` | Tutorat socratique à partir du matériel de l'élève, toutes matières. |
| `francais-ecriture` | Révision d'un texte de l'élève selon le cadre d'évaluation, sans le réécrire. |
| `mathematique-situation-probleme` | Résolution guidée d'un problème, séquences CST, TS et SN. |
| `histoire-quebec-canada` | Analyse de documents et réponses construites, 3e et 4e secondaire. |
| `preparation-epreuves-ministerielles` | Plan de révision et examens de pratique originaux. |
| `aide-parents` | Aide aux parents pour comprendre l'école et soutenir leur enfant. |

## 6. Le skill guide-demarrage doit rester à jour

`guide-demarrage` est la porte d'entrée des élèves. Son « Catalogue des
skills » présente chaque skill avec son usage, son public et une phrase pour
commencer. Il doit toujours correspondre aux skills réellement présents.

À chaque ajout, retrait, changement de nom ou changement de rôle d'un skill :

1. Mettre à jour la ligne du skill dans le catalogue de
   `skills/guide-demarrage/SKILL.md` : usage, public, phrase pour commencer.
2. Vérifier que la phrase pour commencer déclenche bien le skill (elle doit
   ressembler aux déclencheurs de sa `description`).
3. Mettre à jour les commandes et les règles du jeu de `guide-demarrage` si le
   skill en ajoute.
4. Mettre à jour le tableau de la section 5 et celui de `README.md`.

`scripts/build.ps1` refuse la construction si un skill manque au catalogue ou
si le catalogue cite un skill qui n'existe pas.

## 7. Niveau de langage

`partage/niveau-de-langage.md` est la référence commune pour toutes les
personnes visées. Il fixe, pour chaque niveau scolaire, la longueur des
phrases et des messages, le vocabulaire et le nombre d'étapes par consigne.

1. Chaque skill cite `../../partage/niveau-de-langage.md` et demande de
   l'appliquer dès que le niveau scolaire est connu. Le script de
   construction refuse un skill qui ne le cite pas.
2. Niveau scolaire : chaque skill commence par la section « Avant de
   commencer : le niveau scolaire ». L'agent demande toujours le niveau avant
   de commencer, avec l'ordre (primaire ou secondaire) et l'année, et fait
   préciser une réponse ambiguë comme « première année ». Le script de
   construction refuse un skill sans cette section.
3. Langue : français québécois standard, sauf en anglais, langue seconde, où
   les activités se font en anglais. Avec un parent qui ne comprend ni le
   français ni l'anglais, la langue de son choix. Les règles de niveau de
   langage s'appliquent peu importe la langue.
4. Les phrases des skills eux-mêmes restent simples : un agent imite le style
   de ses instructions.
5. Les exemples de questions dans un skill respectent les longueurs du niveau
   visé.
6. Toute modification de ce fichier touche tous les skills : la relire avec
   des exemples de chaque niveau.

## 8. Règles de rédaction

1. Tout est en français, en français québécois standard : skills,
   documentation, commentaires de code, messages des scripts.
2. Pas de tiret cadratin ni de tiret demi-cadratin. Pas d'emoji. Le script de
   construction refuse les tirets dans les skills et les instructions.
3. Ton concis, professionnel et neutre. Commencer par l'essentiel.
4. Numéroter les listes de façon hiérarchique (1, 1.1, 1.1.1) quand elles
   présentent des options ou des étapes.
5. Conventions québécoises dans les exemples : virgule décimale (3,5), espace
   comme séparateur de milliers (12 500), 12,50 $, heure en 24 h (14 h 30),
   terminologie de la grammaire actuelle, Culture et citoyenneté québécoise
   (qui remplace Éthique et culture religieuse).
6. Noms de skills : minuscules, sans accents, mots séparés par des tirets
   (ex. `tuteur-socratique`). Pas de suffixe `-quebec` : le plugin porte déjà
   le nom Apprentissages Scolaires Québec. Pas de « MEQ », « Ministère » ni
   « Alloprof » dans les noms. Exception : `histoire-quebec-canada`, nom du
   cours.

## 9. Règles de contenu des skills

Ces règles sont non négociables et doivent se retrouver dans chaque skill :

1. Le matériel de l'élève fait foi. Ne pas remplacer la terminologie ou la
   méthode de son enseignant.
2. Ne jamais faire un devoir ou un travail noté à la place de l'élève.
3. Ne jamais reproduire une épreuve ministérielle sécurisée, ni prétendre
   qu'un examen de pratique en est une, ni aider à en obtenir une. Les examens
   de pratique sont originaux, au format officiel, et identifiés comme tels.
4. Ne pas reproduire les cahiers de pratique des maisons d'édition ni de longs
   extraits des documents du gouvernement du Québec (section 11).
5. Ne pas répéter les renseignements personnels visibles sur les photos (nom
   complet, code permanent, nom de l'école).
6. Ne jamais présenter un lien non vérifié comme existant.
7. Sources québécoises en priorité : Québec.ca (PFEQ, PDA, documents
   d'information, guides pour les parents), Alloprof, RECITUS, Usito, OQLF.
8. Ne jamais poser de diagnostic. Orienter vers l'école ou des ressources
   d'aide (Tel-jeunes, LigneParents, 811) en cas de difficulté ou de détresse.

## 10. Intégration et livraison continues

### 10.1 Workflow « Construire les paquets » (`construire.yml`)

Déclenché à chaque poussée sur `main`, à chaque demande de tirage, à chaque
étiquette `v*` et à la demande.

1. Valide le marketplace et chaque plugin avec `claude plugin validate`.
2. Lance `scripts/build.ps1` (vérifications et paquets autonomes).
3. Conserve les paquets comme artefact « paquets » de l'exécution.
4. Sur une étiquette `vX.Y.Z` : vérifie que `plugin.json` et
   `marketplace.json` portent la version `X.Y.Z`, puis crée une version GitHub
   avec tous les ZIP en pièces jointes.

### 10.2 Workflow « Veille des documents du PFEQ » (`veille-pfeq.yml`)

Le 1er de chaque mois, et à la demande : régénère `partage/pfeq-index.md`
depuis Québec.ca, vérifie les skills et ouvre une demande de tirage si des
liens ont changé. L'option « Allow GitHub Actions to create and approve pull
requests » est activée dans les paramètres du dépôt (Actions, General); elle
doit le rester.

### 10.3 Publier une version

1. Augmenter `version` dans `plugins/<plugin>/.claude-plugin/plugin.json` et
   dans l'entrée du plugin de `.claude-plugin/marketplace.json`. Sans ce
   changement, les installations existantes ne voient pas la mise à jour.
2. Valider les changements sur `main`.
3. Créer et pousser l'étiquette :

   ```powershell
   git tag v0.2.0
   ```

   ```powershell
   git push origin v0.2.0
   ```

## 11. Documents du PFEQ et droit d'auteur

Le gouvernement du Québec détient les droits sur les documents du PFEQ. Sa page
« Droit d'auteur » (quebec.ca/droit-auteur) interdit de reproduire, adapter ou
publier ses contenus sans autorisation préalable. Les PDF du PFEQ autorisent
seulement les établissements d'enseignement à les reproduire.

Par conséquent :

1. Le dépôt distribue un index de liens (`partage/pfeq-index.md`), pas le texte
   des documents. Les agents consultent les PDF directement sur
   `cdn-contenu.quebec.ca` au moment de la séance.
2. Ne pas ajouter au dépôt de PDF du Ministère ni leur conversion en Markdown
   sans une autorisation écrite du gouvernement du Québec, consignée dans le
   dépôt.
3. Les skills peuvent citer brièvement un document avec sa source, mais pas en
   reproduire de longs passages.

## 12. Ajouter ou modifier un skill

1. Créer `plugins/<plugin>/skills/<nom>/SKILL.md` avec `name: <nom>`,
   identique au nom du dossier. Les noms de skills doivent être uniques dans
   tout le dépôt, car les paquets de `dist/` portent le nom du skill.
2. Rédiger la `description` avec les déclencheurs en français (ex.
   « enseigne-moi », « aide-moi à étudier »).
3. Citer `../../partage/niveau-de-langage.md` et l'appliquer (section 7).
4. Garder le corps sous 20 000 caractères. Placer les listes longues propres
   au skill dans son dossier `references/` (cité `references/<fichier>.md`),
   et celles utiles à plusieurs skills dans `partage/` (cité
   `../../partage/<fichier>.md`).
5. Mettre à jour `guide-demarrage` (section 6).
6. Au besoin, créer `plateformes/instructions/<nom>.md` (moins de 8 000
   caractères). Sinon, le script utilise `modele.md`.
7. Lancer la vérification :

   ```powershell
   pwsh scripts/build.ps1
   ```

8. Pour Claude Code, valider le marketplace et le plugin :

   ```powershell
   claude plugin validate .
   ```

   ```powershell
   claude plugin validate plugins/<plugin>
   ```

9. Mettre à jour le tableau des skills dans `README.md`.

## 13. Ajouter un plugin au marketplace

1. Créer `plugins/<plugin>/.claude-plugin/plugin.json` (nom en minuscules,
   sans accents, mots séparés par des tirets).
2. Ajouter ses skills dans `plugins/<plugin>/skills/`, dont un
   `guide-demarrage` propre au plugin.
3. Ajouter ses références communes dans `plugins/<plugin>/partage/`.
4. Ajouter une entrée dans `.claude-plugin/marketplace.json` avec
   `"source": "./plugins/<plugin>"` et la même `version`.
5. Valider comme à la section 12.

## 14. Vérification des faits

1. Les repères sur les épreuves ministérielles (pondération de 20 % ou 50 %,
   sessions de janvier, juin et août) changent : les skills demandent de les
   vérifier sur Québec.ca plutôt que de s'y fier.
2. Les pages de Québec.ca et les PDF de `cdn-contenu.quebec.ca` sont lisibles
   par un agent. La page de recherche d'Alloprof ne l'est pas : utiliser une
   recherche web limitée à `alloprof.qc.ca`.
3. À vérifier une à une : les adresses de RECITUS, Usito et de la Banque de
   dépannage linguistique, et les numéros de Tel-jeunes et de LigneParents.

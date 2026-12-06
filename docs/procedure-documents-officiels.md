# Procédure : documents officiels et sommaires

Procédure commune à Claude Code et à Codex, appelée par le skill de dépôt
`sommaires-documents-officiels` (section 9). Elle explique comment télécharger
les PDF officiels cités par les plugins, puis comment en tirer un sommaire
détaillé qui sert à améliorer les skills, sans reproduire les documents.
Un sommaire doit être assez complet pour qu'on n'ait jamais besoin de lire
l'original.

## 1. But et limites

1. But : connaître le contenu exact des documents officiels pour que les
   fichiers `partage/` et les skills soient justes (codes, compétences,
   pondérations, structure des épreuves, notions attendues par année).
2. Un sommaire est un texte réécrit en tes mots. Ce n'est pas une copie,
   une traduction ni une adaptation du document. Les sommaires sont
   versionnés directement dans `plugins/<plugin>/partage/reperes/`.
3. Un sommaire est complet : une personne ou un agent qui le lit n'a pas
   besoin d'ouvrir le PDF pour travailler. Il contient toute l'information
   utile du document (chaque compétence, critère, notion, pondération, règle,
   date, condition), reformulée. Seuls changent la forme et les mots, pas la
   quantité d'information. Ce qui ne peut pas être recopié (questions et
   sujets d'exemple) est décrit en détail dans une fiche (section 5, règle
   8), jamais omis.
4. Le gouvernement du Québec détient les droits sur ces documents (AGENTS.md,
   section 10). Donc :
   1. les PDF, leur texte extrait et l'inventaire restent locaux :
      `documents-officiels/pdf/`, `documents-officiels/texte/` et
      `documents-officiels/inventaire.json` sont ignorés par git. Ne les
      ajoute jamais au dépôt;
   2. ce qui entre dans le dépôt : les sommaires réécrits, après la commande
      `verifier` (étape 6), et les faits courts tirés des sommaires pour les
      fichiers `partage/` (étape 7), toujours avec le lien vers la source;
   3. une citation est rare, de 15 mots au plus, entre guillemets, avec la
      page. Les noms officiels courts (titre d'une compétence, d'un critère,
      code d'objectif) ne comptent pas comme des citations.
5. Ne télécharge que des documents publics de `cdn-contenu.quebec.ca` ou de
   Québec.ca. Jamais une épreuve sécurisée.

## 2. Outils

1. Python 3.10 ou plus.
2. Le module pypdf, pour l'extraction : `python -m pip install --user pypdf`.
3. Le script `scripts/documents-officiels.py`. Lance-le depuis la racine du
   dépôt, avec `python -I` pour ne charger aucun module du dossier courant.

| Commande | Effet |
| --- | --- |
| `python -I scripts/documents-officiels.py telecharger` | Lit les liens PDF de `plugins/*/partage/` hors des sommaires de `reperes/`, ainsi que les tableaux de `documents-officiels/urls-supplementaires.md`. Télécharge les fichiers absents et écrit `documents-officiels/inventaire.json`. Options : `--forcer`, `--limite N`. |
| `python -I scripts/documents-officiels.py extraire` | Extrait le texte de chaque PDF, avec une ligne `=== page N ===` par page. |
| `python -I scripts/documents-officiels.py etat` | Tableau : PDF, texte et sommaire présents ou non, par document. |
| `python -I scripts/documents-officiels.py verifier <sommaire.md>` | Cherche les passages de 10 mots ou plus repris de la source. Code de sortie 1 s'il y en a. |

Organisation de `documents-officiels/` :

```
documents-officiels/
  inventaire.json            un objet par document : url, libellé, niveau, type,
                             discipline, chemins, taille, empreinte sha256, date
  urls-supplementaires.md    tableaux des sources supplémentaires (étape 3.3)
  pdf/<niveau>/<type>/<id>.pdf       ignoré par git
  texte/<niveau>/<type>/<id>.txt     ignoré par git
plugins/<plugin>/partage/
  index-reperes.md                   index généré
  reperes/<niveau>/<type>/<id>.md    sommaire éditable et versionné
```

L'inventaire indique le chemin du sommaire à partir de la racine du dépôt.
Il est aussi ignoré par git.

Niveaux : `primaire`, `secondaire`, `collegial`, `scolaire` (quand le niveau
ne se déduit pas de l'adresse). Types : section 5.

## 3. Télécharger

1. Lance `telecharger`. Le script attend une seconde entre deux fichiers et
   s'identifie comme `apprentissages-quebec-documents/1.0`.
2. Lis le bilan. Pour chaque erreur (champ `erreur` de l'inventaire) :
   1. ouvre la page de la discipline ou du programme citée dans le fichier
      `partage/` d'origine;
   2. trouve le nouveau lien et corrige le fichier `partage/`, avec la date
      « Liens vérifiés le » (voir
      [organisation-site-quebec-ca.md](organisation-site-quebec-ca.md));
   3. relance `telecharger`.
3. Guides à l'intention des parents et documents d'information des épreuves
   ministérielles : `ressources-quebecoises.md` ne donne que le modèle
   d'adresse et un exemple. Pour les obtenir tous :
   1. ouvre les pages « Guides à l'intention des parents » et « Documents
      préparatoires » citées dans
      `plugins/apprentissages-scolaires-quebec/partage/ressources-quebecoises.md`;
   2. ajoute une ligne par PDF au tableau de la section correspondante dans
      [urls-supplementaires.md](../documents-officiels/urls-supplementaires.md).
      Utilise un lien Markdown dans la colonne « Document » et le nom du
      plugin entre accents graves dans la colonne « Plugin »;
   3. relance `telecharger`.
4. Mise à jour : relance avec `--forcer`. Si l'empreinte `sha256` d'un
   document change, refais son sommaire (étape 6) et note la nouvelle version.

## 4. Extraire le texte

1. Lance `extraire`.
2. Ouvre le fichier texte et vérifie la première et la dernière page. Les
   tableaux sortent souvent dans le désordre : pour un tableau important (PDA,
   pondération, grille), regarde la page du PDF, si ton outil lit les PDF.
3. Si le texte est vide (PDF numérisé), note-le dans le sommaire et travaille
   à partir du PDF lui-même.

## 5. Types de documents et quoi extraire

Pour chaque type : quand l'utiliser, quoi extraire, comment le noter. Un
élément à extraire qui n'existe pas dans le document s'écrit « absent ».

Les listes de cette section sont des minimums. Tout autre contenu utile du
document entre aussi dans le sommaire.

Règles communes à tous les types :

1. Exhaustivité : chaque section du document a sa place dans le sommaire.
   Chaque élément d'une liste ou d'un tableau officiel (compétence,
   composante, critère, notion, objectif, élément, échelon, pondération) est
   présent, sans exception. Aucune limite de longueur.
2. Garde les noms officiels courts (compétences, critères, objectifs, codes,
   titres de notions) tels quels : les skills doivent employer le vocabulaire
   officiel.
3. Tout le reste en tes mots : explications, descriptions, définitions,
   conditions. Change la forme (phrases en listes, prose en tableau, autre
   ordre des idées) et les mots, jamais le sens ni la précision.
4. Les nombres sont exacts : pourcentages, durées, nombres de mots, de
   questions, de points, d'échelons, dates.
5. Donne la page source de chaque élément : « (p. 12) ».
6. Ajoute ce qui sert aux skills : à quelle question d'un élève ou d'un parent
   ce passage répond, et quel skill s'en sert.
7. Termine par la table de correspondance (section 6) : chaque section du
   document et l'endroit du sommaire qui la couvre.
8. Questions, tâches et sujets d'exemple : ils sont importants. Les skills
   s'en servent pour créer des exemples équivalents et originaux (examens de
   pratique, sujets de rédaction, situations problèmes). Ne recopie jamais
   leur texte, leurs documents, leurs nombres ni leurs extraits. Fais
   plutôt une fiche par question, tâche ou sujet, assez précise pour en
   créer un équivalent sans voir l'original :
   1. numéro, section et page;
   2. compétence, critère et notions de la PDA évalués (noms officiels);
   3. format : choix multiple (nombre de choix), réponse courte, réponse
      construite, production écrite, situation problème, autre;
   4. ce qui est fourni à l'élève : nombre et types de documents (texte,
      image, carte, graphique, tableau de données), genre et longueur d'un
      texte, époque ou thème, sans leur contenu;
   5. ce qui est demandé : l'opération attendue (ex. situer dans le temps,
      établir un lien de causalité, comparer, justifier, calculer, modéliser),
      en tes mots;
   6. forme et longueur de la réponse attendue : nombre d'éléments, de
      phrases ou de mots, unités, démarche exigée;
   7. points, échelons ou critères de correction, et ce qui donne tous les
      points ou une partie des points;
   8. difficulté et pièges : étapes, distracteurs, erreurs fréquentes si le
      document les donne;
   9. gabarit original : la structure de la question en tes mots, avec des
      champs à remplir (ex. « À partir de [deux documents sur un même
      événement], indique [un changement] et explique [sa cause] »).
   Une question, une tâche ou un sujet sans fiche rend le sommaire
   incomplet.

### 5.1 Primaire et secondaire

#### 5.1.1 Programme d'études (`programme`)

Organisé par cycle. Au 2e cycle du secondaire, parfois par séquence (CST, TS,
SN) ou par option (base, enrichi, ST, ATS).

1. Identification : discipline, ordre, cycles ou années, séquence, version ou
   année de publication, programme actualisé ou non.
2. Compétences disciplinaires : numéro et nom officiel; composantes, en une
   ligne chacune.
3. Critères d'évaluation : nom officiel, par compétence.
4. Attentes de fin de cycle : toute l'attente, en tes mots, par compétence
   et par cycle.
5. Contenu de formation : tous les savoirs essentiels, par thème; toutes les
   stratégies; les repères culturels (catégories et exemples donnés).
6. Vocabulaire officiel : termes que les skills doivent employer, avec une
   définition en tes mots (ex. grammaire actuelle, démarche
   d'investigation, situation-problème).
7. Particularités : différences entre séquences ou options, liens avec un
   autre programme, matériel ou démarche imposés.
8. Usage : skills concernés (ex. `scolaire-mathematique-situation-probleme`
   pour la compétence « Résoudre une situation-problème »).

Primaire : un bloc par cycle (1er : 1re et 2e année; 2e : 3e et 4e; 3e : 5e et
6e). Secondaire : un bloc pour le 1er cycle, puis un par séquence ou option
du 2e cycle.

#### 5.1.2 Progression des apprentissages (`pda`)

Document de référence pour savoir si une notion est attendue à une année.

1. Identification : discipline, ordre, années couvertes, séquences, date.
2. Légende : ce que signifient les symboles du document, en tes mots, et la
   notation choisie pour le sommaire :
   1. `I` : l'élève apprend avec l'intervention de l'enseignant;
   2. `M` : l'élève maîtrise seul à la fin de l'année;
   3. `R` : l'élève réutilise.
3. Par grand thème : un tableau avec chaque notion de la PDA (une ligne par
   notion, formulation courte en tes mots ou titre officiel court) et, par
   année, la lettre `I`, `M` ou `R`, ou rien. Exemple de ligne :
   « Lire et écrire une fraction | 3e I | 4e I | 5e M | 6e R (p. 8) ».
4. Seuils utiles : à quelle année chaque notion clé doit être maîtrisée, et
   ce qui est préalable à quoi.
5. Écarts avec le programme ou le matériel courant des élèves, s'il y en a.
6. Usage : `scolaire-tuteur-socratique` (étape 2, situer une notion), examens
   de pratique, `scolaire-aide-parents`.

Aucune notion ne manque : le sommaire remplace la PDA pour situer une notion.
Reformule les énoncés longs; garde les titres courts.

#### 5.1.3 Précision des apprentissages (`precision-apprentissages`)

1. Ce qu'elle précise ou remplace dans la PDA ou le programme.
2. Chaque notion ajoutée, retirée ou détaillée, avec la page.
3. Les années ou cours visés (ex. Monde contemporain à deux ou quatre
   unités).

#### 5.1.4 Cadre d'évaluation des apprentissages (`cadre-evaluation`)

1. Identification : discipline, ordre, cycle ou années, date d'entrée en
   vigueur.
2. Compétences évaluées au bulletin, et pondération de chacune dans le
   résultat de la discipline, par année (tableau court).
3. Critères d'évaluation retenus, par compétence (noms officiels).
4. Ce qui est évalué à chaque étape, si le cadre le précise.
5. Lien avec les épreuves ministérielles, s'il y en a (année, compétence,
   part du résultat final).
6. Usage : rétroaction de `scolaire-francais-ecriture`, examens de pratique,
   explication du bulletin par `scolaire-aide-parents`.

#### 5.1.5 Guide à l'intention des parents (`guide-parents`)

1. Épreuve : discipline, année, compétence évaluée, session.
2. Déroulement : nombre de jours ou de parties, durée, ordre des tâches.
3. Préparation : phase préparatoire, aide-mémoire, dossier préparatoire ou
   documentaire, ce qui est permis ou non.
4. Matériel permis : dictionnaire, calculatrice, aide-mémoire.
5. Types de tâches et de questions : une fiche par exemple (règle 8),
   jamais son texte.
6. Conseils aux parents, en tes mots.
7. Part de l'épreuve dans le résultat final et sessions, avec la mention « à
   vérifier sur Québec.ca chaque année ».
8. Usage : `scolaire-preparation-epreuves-ministerielles`,
   `scolaire-aide-parents`.

#### 5.1.6 Document d'information (`document-information`)

Comme le guide pour les parents (5.1.5), plus :

1. Structure détaillée : sections, nombre et types de questions, points par
   section ou par tâche.
2. Grille d'évaluation : critères (noms officiels), nombre d'échelons, ce qui
   décrit chaque échelon de chaque critère, en tes mots.
3. Contenu couvert : renvoi à la PDA (années, thèmes).
4. Règles de l'aide-mémoire ou du dossier : format, taille, contenu permis.
5. Année scolaire de validité du document.

6. Chaque question, tâche ou exemple de réponse commentée : une fiche
   (règle 8), jamais son texte. Pour une réponse commentée, décris aussi ce
   qui la place à son échelon.

#### 5.1.7 Précisions sur les outils d'évaluation (`precisions-evaluation`)

1. Discipline et épreuve visées, année de validité.
2. Changements par rapport à l'année précédente ou au document
   d'information.
3. Consignes de correction ou de passation qui touchent la préparation de
   l'élève.

#### 5.1.8 Document complémentaire (`complementaire`)

Feuillets pour les parents ou le personnel enseignant, synthèses, processus
d'élaboration, versions dans une autre langue.

1. Public visé et but, en une phrase.
2. Toutes les idées du document, en tes mots.
3. Une version dans une autre langue n'a pas besoin de sommaire : note
   seulement qu'elle existe.

### 5.2 Collégial

#### 5.2.1 Devis ministériel (`devis`)

Le devis d'un programme (ex. Sciences de la nature, 200.B1) contient la
formation spécifique et, en annexe ou dans un document voisin, la formation
générale. Fais un sommaire en deux parties.

1. Identification : programme, code, version, date, nombre d'unités
   (formation spécifique, formation générale, total).
2. Buts du programme et intentions éducatives : tous, en tes mots.
3. Pour chaque objectif de la formation spécifique (ex. 0B01, 0P02, 0F01,
   0NTC) :
   1. code et énoncé de la compétence (nom officiel court);
   2. chaque élément de la compétence;
   3. chaque critère de performance, par élément, en tes mots;
   4. contexte de réalisation : matériel, outils, conditions;
   5. discipline et heures ou unités, si le devis les donne;
   6. statut : commun, facultatif (ex. 0GNF, 0B0F, 0C0F) ou d'intégration.
4. Épreuve synthèse et objectif d'intégration : ce que l'étudiant doit
   démontrer, en tes mots.
5. Formation générale, pour chaque discipline (français, philosophie,
   anglais ou français langue seconde, éducation physique) :
   1. codes et énoncés (ex. 4EF0 à 4EFP, 4PH0 à 4PHP, 4SA0 à 4SAS);
   2. chaque élément et chaque critère, comme au point 3;
   3. activités d'apprentissage imposées : genres, époques, nombre d'œuvres,
      longueur des textes, si le devis les fixe;
   4. ensembles : formation générale commune, propre au programme,
      complémentaire.
6. Ce que le devis ne fixe pas et qui dépend du cégep (profils, titres et
   numéros des cours, ordre des sessions).
7. Usage : skills concernés et fichier `partage/programmes/` à vérifier.

#### 5.2.2 Épreuve uniforme de français (`epreuve-uniforme`)

1. Document : grille, compétences préparatoires, guide, ou autre; date.
2. Déroulement : durée, longueur minimale du texte, choix de sujets, type de
   texte demandé, ouvrages permis, si le document les donne.
3. Grille : critères et sous-critères (noms officiels), nombre d'aspects,
   seuils qui font échouer un critère (ex. nombre maximal de fautes), et
   comment les résultats se combinent pour la réussite.
4. Compétences préparatoires : chacune, en tes mots, et lien avec les cours de
   français de la formation générale (4EF0 à 4EF2).
5. Avec la mention « à vérifier sur Québec.ca avant chaque session ».
6. Usage : `collegial-francais-epreuve-uniforme`,
   `collegial-francais-litterature`.

7. Chaque sujet de rédaction ou exemple de copie commentée : une fiche
   (règle 8). Pour un sujet, décris en plus la forme de l'énoncé (thème,
   question posée, nombre d'extraits, genres, époques, longueur des
   extraits), sans recopier l'énoncé ni les extraits. Pour une copie
   commentée, décris ce qui lui vaut sa note à chaque critère.

#### 5.2.3 Profils de sortie des langues secondes (`profil-sortie-langues`)

1. Niveaux définis et leurs codes (ex. 4SA0 à 4SA3).
2. Pour chaque niveau : tout ce que l'étudiant peut faire à la sortie, par
   habileté (compréhension, production, interaction).
3. Comment le cégep classe l'étudiant dans un niveau, si le document le dit.
4. Usage : `collegial-anglais` (adapter les activités au niveau).

## 6. Rédiger un sommaire

1. Choisis un document dans le tableau de `etat`. Commence par ceux qui
   servent le plus aux skills : PDA et cadres d'évaluation des disciplines à
   épreuve ministérielle, documents d'information, devis 200.B1, épreuve
   uniforme.
2. Lis le texte extrait par parties : table des matières d'abord, puis les
   sections une à une, jusqu'à la dernière page. Ne saute aucune section :
   le sommaire doit tout couvrir.
3. Écris le sommaire dans le chemin indiqué par l'inventaire, sous
   `plugins/<plugin>/partage/reperes/<niveau>/<type>/<id>.md`, avec ce
   gabarit.

   ```markdown
   # Sommaire : <titre du document>

   | Champ | Valeur |
   | --- | --- |
   | Type | <type> |
   | Niveau | <primaire, secondaire ou collégial>, <années ou cycles> |
   | Discipline ou programme | <nom> |
   | Source | [<titre>](<url>) |
   | Version du document | <date ou année indiquée dans le document> |
   | Téléchargé le | <date de l'inventaire> |
   | Empreinte sha256 | <12 premiers caractères> |
   | Pages | <nombre> |
   | Rédigé le | <date>, par <Claude Code ou Codex> |

   ## Essentiel

   3 à 5 lignes : ce que contient le document et à quoi il sert pour les
   skills.

   ## <Sections de la section 5 pour ce type, dans l'ordre>

   ## Questions, tâches et sujets d'exemple

   ### <numéro ou titre> (p. N)

   <fiche de la règle 8 de la section 5>

   ## Usage dans les skills

   - <skill> : <question à laquelle ce document répond>

   ## Écarts avec le dépôt

   - <fichier partage/ ou SKILL.md> : <ce qui est inexact, manquant ou
     dépassé>, (p. N)

   ## Table de correspondance

   | Section du document | Pages | Section du sommaire |
   | --- | --- | --- |
   | <titre de la section> | <p. N à M> | <titre du sommaire> |
   ```

   La table liste toutes les sections du document, annexes comprises.
   Aucune section n'est exclue : les questions et sujets d'exemple renvoient
   à leurs fiches.

4. Lance `verifier` sur le sommaire. Reformule chaque passage signalé, puis
   relance jusqu'à zéro passage. Un nom officiel de plus de 10 mots peut
   rester s'il est entre guillemets avec la page.
5. Contrôle de complétude : prends 5 questions qu'un skill pourrait poser
   au document (ex. « Cette notion est-elle maîtrisée en 4e année? », « Quel
   est le poids de cette compétence? », « Combien de temps dure l'épreuve? »,
   « Puis-je créer une question équivalente à la question 3? »).
   Réponds avec le sommaire seul, puis vérifie dans le texte. Si une réponse
   manque ou diffère, complète le sommaire.
6. Relis : aucun texte de question, de sujet ou d'extrait recopié, aucun
   passage recopié, aucun
   renseignement personnel.

## 7. Faire passer les faits dans le dépôt

Les sommaires versionnés dans `partage/reperes/` sont les fiches internes
des plugins. L'index généré `index-reperes.md` permet de trouver la fiche
pertinente dans le marketplace et les paquets de skills. Les paquets de
connaissances présentent les mêmes fiches regroupées par niveau.
Le skill consulte d'abord le Markdown, puis
ouvre le PDF officiel si la fiche manque ou si une précision doit être
confirmée. Ces références servent à préparer l'aide, les exercices et la
rétroaction. Elles restent internes aux réponses pédagogiques.

1. Lis la section « Écarts avec le dépôt » du sommaire.
2. Corrige le fichier visé (`partage/pfeq/<discipline>.md`,
   `partage/programmes/*.md`, `ressources-quebecoises.md` ou un `SKILL.md`)
   en tes mots, court, avec le lien vers le document source. Exemples de
   faits à leur place dans le dépôt : un code d'objectif et son titre court,
   la pondération d'une compétence, la durée d'une épreuve, l'année où une
   notion doit être maîtrisée.
3. Respecte AGENTS.md : public du fichier, ton, numérotation, pas de tiret
   cadratin ni demi-cadratin, liens Markdown, date « Liens vérifiés le ».
4. Lance `pwsh scripts/generer-reperes.ps1` si un sommaire est ajouté,
   déplacé, retiré ou renommé, ou si son titre change. Versionne l'index
   si la commande l'a modifié. Lance ensuite
   `pwsh scripts/build.ps1`. Il vérifie les index et les textes
   (tirets interdits et adresses nues). Il ne peut pas lancer
   `verifier`, car le texte source n'est pas dans le dépôt : lance-le
   toi-même avant chaque commit d'un sommaire.
5. Dans le message de commit, cite les documents consultés (titre et
   version), jamais leur texte. Ne fais jamais de commit d'un PDF ni d'un
   fichier de `documents-officiels/texte/`.

## 8. Ordre de travail recommandé

1. `telecharger`, puis `extraire`, puis `etat`.
2. Collégial : devis 200.B1, documents de l'épreuve uniforme, profils de
   sortie des langues secondes.
3. Secondaire : PDA, cadres et documents d'information des disciplines à
   épreuve (français, mathématique, science, histoire du Québec et du Canada,
   anglais, langue seconde).
4. Primaire : PDA et cadres de français et de mathématique, puis guides pour
   les parents de 4e et 6e année.
5. Les autres disciplines, au besoin d'un skill.

Un document à la fois : un sommaire vérifié vaut mieux que dix ébauches.

## 9. Le skill de dépôt

Le skill `sommaires-documents-officiels` sert aux agents qui travaillent dans
ce dépôt. Il n'est dans aucun plugin et n'est pas distribué.

| Agent | Emplacement |
| --- | --- |
| Claude Code | `.claude/skills/sommaires-documents-officiels/SKILL.md` |
| Codex | `.agents/skills/sommaires-documents-officiels/SKILL.md` |

Les deux fichiers sont identiques et renvoient à cette procédure.
`scripts/build.ps1` vérifie qu'ils le restent. Pour changer la procédure,
modifie ce document; pour changer le déclenchement, modifie les deux
`SKILL.md` de la même façon.

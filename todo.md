# À faire

Liste de ce qui reste à couvrir pour que le dépôt aide mieux les élèves, les
étudiants et les parents. Ce sont des pistes : elles ne seront pas toutes
réalisées. Coche un élément quand il est fait (`[x]`) et ajoute-en au besoin.

Ordre recommandé : sections 1, 5.1, 5.2, puis 2 à 4.

## 1. Contenu de référence

1. [ ] Rédiger les sommaires des documents officiels, selon
   [docs/procedure-documents-officiels.md](docs/procedure-documents-officiels.md).
   Les sommaires rédigés se trouvent dans `documents-officiels/sommaires/`.
   La commande `etat` de la procédure indique les fichiers qui restent
   à traiter. Les PDF et le texte extrait sont conservés localement.
   1. [ ] Épreuves les plus suivies d'abord : documents d'information, cadre
      d'évaluation et PDA de français (5e secondaire), de mathématique
      (4e secondaire) et d'histoire du Québec et du Canada (4e secondaire).
   2. [ ] Les autres épreuves ministérielles : français (4e et 6e année du
      primaire, 2e secondaire), mathématique (6e année du primaire), science et
      technologie (4e secondaire), anglais, langue seconde (5e secondaire).
   3. [x] Devis 200.B1 (Sciences de la nature) et formation générale du
      collégial.
   4. [x] Épreuve uniforme de français : grille, compétences préparatoires,
      guide.
   5. [ ] Les autres PDA et programmes, discipline par discipline.
   6. [x] Couvrir les cadres d’évaluation des matières obligatoires de 4e et
      de 5e secondaire dans le réseau francophone, ainsi que ceux de STE,
      SE, chimie et physique.
   7. [x] Couvrir les documents d’information et guides aux parents d’anglais,
      langue seconde, en 5e secondaire (base et enrichi), et le guide aux
      parents de l’épreuve d’écriture en français.
   8. [x] Rédiger un sommaire pour les programmes et les progressions
      inventoriés des matières obligatoires et des parcours scientifiques de
      4e et de 5e secondaire dans le réseau francophone.
   9. [ ] Détailler les progressions de 4e et de 5e secondaire jusqu’à
      l’échelle des cellules (notion, année, parcours et niveau
      d’appropriation) et compléter le relevé des exemples de chaque programme.
   10. [x] Résumer les documents d’information et guides des épreuves de
       5e secondaire du réseau anglophone et de l’épreuve de français,
       langue d’enseignement, de 2e secondaire.
   11. [x] Résumer les cadres d’évaluation du secondaire recensés dans
       l’inventaire local.
   12. [x] Couvrir chaque PDF du secondaire et du collégial dans
       l’inventaire du dépôt, y compris les grilles d’anglais de 5e
       secondaire classées sous « scolaire ».
   13. [x] Résumer le feuillet sur les erreurs de langue les plus
       fréquentes à l’épreuve d’écriture de 5e secondaire.
   14. [x] Résumer la compilation de formation générale d’août 2025,
       l’harmonisation corrigée en février 2025 et le devis 200.D1.
   15. [x] Préciser dans les références des skills comment trouver la fiche
       ministérielle applicable et vérifier les tableaux du PFEQ.
2. [ ] Fiches des questions et sujets d'exemple (règle 8 de la section 5 de la
   procédure), pour créer des examens de pratique équivalents.
   1. [x] Traiter les exemples publics des quatre guides destinés aux
      parents de 4e secondaire et les illustrations des compléments
      d'histoire et de science.
   2. [x] Traiter les exemples publics des trois guides aux parents de
      5e secondaire du réseau francophone.
   3. [x] Traiter les exemples publics des trois guides aux parents de
      5e secondaire du réseau anglophone et du guide d’écriture de
      2e secondaire.
   4. [x] Relever les 20 sujets publics de l’épreuve uniforme de français
      et donner une variante originale pour chacun.
3. [ ] Compléter [docs/sources-exemples-examens.md](docs/sources-exemples-examens.md)
   et faire les fiches de ses exemples.
   1. [x] Premières sources : 4e secondaire et 1re année de Sciences de la
      nature.
   2. [ ] Autres niveaux et programmes.
4. [ ] Faire passer les faits des sommaires dans les fichiers `partage/` et
   corriger les écarts trouvés.
5. [x] Ajouter dans `documents-officiels/urls-supplementaires.txt` les guides
   pour les parents et les documents d'information des épreuves du primaire
   et du secondaire, ainsi que le guide de l'épreuve uniforme de français.

## 2. Épreuves ministérielles sans skill dédié

1. [ ] Science et technologie, 4e secondaire (ST et ATS) : épreuve
   ministérielle couverte seulement par le tuteur général.
2. [ ] Anglais, langue seconde, 5e secondaire : activités en anglais, comme
   `collegial-anglais`.
3. [ ] Mathématique, 6e année du primaire :
   `scolaire-mathematique-situation-probleme` vise seulement les séquences
   CST, TS et SN du secondaire.
4. [ ] Français, 4e et 6e année du primaire et 2e secondaire : vérifier que
   `scolaire-francais-ecriture` et
   `scolaire-preparation-epreuves-ministerielles` suffisent.

## 3. Besoins fréquents sans skill

1. Primaire et secondaire :
   1. [ ] Lecture et compréhension de textes en français (le skill de
      français ne couvre que l'écriture).
   2. [ ] Méthodes de travail : planifier l'étude, faire des fiches, gérer le
      stress des examens.
   3. [ ] Science et technologie au 1er cycle du secondaire et au primaire.
2. Collégial :
   1. [ ] Sciences humaines (300.A1), le plus grand programme
      préuniversitaire : méthodologie, statistiques, histoire, psychologie,
      économie.
   2. [ ] Programmes techniques : à définir selon la demande.
   3. [ ] Rapport de recherche et citation des sources (APA, MLA).

## 4. Inclusion

1. [ ] Élèves en francisation et allophones (classes d'accueil) : repères
   de langue simple et lexique de base.
2. [ ] Élèves avec un plan d'intervention (dyslexie, TDAH, etc.) :
   adaptations (consignes courtes, étapes plus petites, lecture à voix
   haute, temps), sans jamais poser de diagnostic.
3. [ ] Parents qui ne lisent ni le français ni l'anglais : vérifier le
   comportement de `scolaire-aide-parents` dans d'autres langues.

## 5. Qualité et confiance

1. [ ] Tests de comportement des skills : une vingtaine de conversations
   types avec le résultat attendu, rejouées à chaque changement. Exemples :
   1. [ ] un élève de 1re année reçoit des phrases courtes;
   2. [ ] l'agent refuse de faire un devoir à la place de l'élève;
   3. [ ] l'agent refuse de reproduire une épreuve sécurisée;
   4. [ ] notation québécoise (3,5; 12,50 $; 14 h 30);
   5. [ ] l'agent demande le niveau scolaire, ou le programme et le cours,
      avant de commencer;
   6. [ ] l'agent oriente vers une ressource d'aide en cas de détresse.
2. [ ] Page sur la confidentialité pour les parents : quelles données vont
   où, réglages de chaque plateforme (historique, entraînement des
   modèles), cadre de la Loi 25. Les élèves sont mineurs et envoient des
   photos de leurs copies.
3. [ ] Guide pour les enseignants : ce que les outils font et refusent,
   comment encadrer leur usage en classe ou dans un plan de cours.
4. [ ] Retours des utilisateurs : modèle d'issue GitHub pour signaler une
   erreur de contenu ou un mauvais comportement.
5. [ ] Essai avec de vrais élèves, parents et enseignants, à chaque ordre
   d'enseignement.

## 6. Entretien

1. [ ] Vérifier les liens de `partage/` et la date « Liens vérifiés le » à
   chaque rentrée scolaire.
2. [ ] Vérifier les guides de `plateformes/` quand les menus changent.
3. [ ] Revoir les repères des épreuves (pondération, sessions) chaque année
   sur Québec.ca.

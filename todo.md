# À faire

Liste de ce qui reste à couvrir pour que le dépôt aide mieux les élèves, les
étudiants et les parents. Ce sont des pistes : elles ne seront pas toutes
réalisées. Coche un élément quand il est fait (`[x]`) et ajoute-en au besoin.

Ordre recommandé : sections 1, 5.1, 5.2, puis 2 à 4.

Pour reprendre un élément sans autre contexte :

1. Les règles de travail sont dans [AGENTS.md](AGENTS.md). Les sommaires
   suivent [docs/procedure-documents-officiels.md](docs/procedure-documents-officiels.md);
   les sources d'examens et leurs adresses sont dans
   [docs/sources-exemples-examens.md](docs/sources-exemples-examens.md).
2. Une fiche d'exercices décrit chaque question en ses mots : notion,
   opération demandée et variante originale, jamais l'énoncé, les nombres
   ni la réponse (règle 8 de la section 5 de la procédure). Prends pour
   modèle une fiche existante de `plugins/apprentissages-collegiaux-quebec/partage/`
   (fichiers `exercices-publics-*.md`).
3. Les PDF, les clones et le texte extrait ne sont pas dans git. Si un
   élément parle d'un relevé ou d'un fichier local que tu n'as pas,
   télécharge de nouveau la source à partir de l'adresse notée, dans
   `documents-officiels/` (dossier ignoré par git).
4. Un élément est fait quand le fichier visé est à jour,
   `pwsh scripts/build.ps1` passe, la source est notée dans
   `docs/sources-exemples-examens.md` avec sa date et la case est cochée ici.

## 1. Contenu de référence

Inventaire vérifié le 6 décembre 2026. Les 179 sources recensées ont un PDF
et un texte extrait. Il reste 7 sommaires à rédiger au primaire.

| Niveau ou catégorie | Sources | Sommaires présents | À rédiger |
| --- | ---: | ---: | ---: |
| Primaire | 49 | 42 | 7 |
| Secondaire | 113 | 113 | 0 |
| Scolaire sans niveau déduit de l'adresse | 9 | 9 | 0 |
| Collégial | 8 | 8 | 0 |

1. [ ] Rédiger les sommaires des documents officiels, selon
   [docs/procedure-documents-officiels.md](docs/procedure-documents-officiels.md).
   Les sommaires rédigés se trouvent dans le dossier `partage/reperes/`
   de chaque plugin.
   La commande `etat` de la procédure indique les fichiers qui restent
   à traiter. Les PDF et le texte extrait sont conservés localement.
   1. [x] Épreuves les plus suivies d'abord : documents d'information, cadre
      d'évaluation et PDA de français (5e secondaire), de mathématique
      (4e secondaire) et d'histoire du Québec et du Canada (4e secondaire).
   2. [ ] Rédiger les sept sommaires d'épreuves qui restent au primaire.
      1. [ ] Français, langue d'enseignement, en 4e et 6e année : les deux
         guides aux parents et les deux documents de précision sur les
         grilles d'évaluation de fin de cycle.
      2. [ ] Anglais, langue d'enseignement, en 6e année : le document
         d'information et le guide aux parents.
      3. [ ] Mathématique en 6e année : le guide aux parents.
   3. [x] Devis 200.B1 (Sciences de la nature) et formation générale du
      collégial.
   4. [x] Épreuve uniforme de français : grille, compétences préparatoires,
      guide.
   5. [x] Rédiger un sommaire pour chaque PDA et programme recensé.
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
      d’appropriation).
      1. [x] Ajouter les cellules d'arithmétique et de mathématiques
         discrètes et financières, les attentes disciplinaires de chimie
         et de physique, des cellules des démarches d'anglais et la liste
         des concepts prescrits en culture et citoyenneté québécoise.
         Distinguer aussi les colonnes des quatre parcours en ingénierie
         mécanique et électrique de 4e secondaire.
      2. [x] Distinguer des cellules de maîtrise en Terre et espace,
         en univers vivant et en techniques pour ST, STE, ATS et SE.
         Détailler la grammaire, la reprise, le temps, le discours rapporté
         et la modalisation en français (p. 50 à 69) ainsi que les
         cellules des tableaux de connaissances des quatre arts.
      3. [x] Détailler l'application des connaissances pour les trois
         compétences de chacun des quatre arts, selon l'année et la
         formation suivie.
      4. [x] Relever des cellules d'explication, de narration, de
         théâtre et de poésie en français. Préciser des cibles et des
         réinvestissements en univers matériel pour ST, STE, ATS et SE.
      5. [x] Vérifier les marques et renvois de l’univers matériel dans
         les deux parcours de science. Confirmer les modes des cellules
         sélectionnées d’explication, de narration et de poésie.
      6. [ ] Poursuivre le relevé des cellules non détaillées, dont les
         autres modes et renvois en français et les autres univers en
         science. Compare le PDF de la PDA avec le sommaire de
         `partage/reperes/` du même niveau et ajoute les cellules
         manquantes, avec la notion, l'année et le parcours. Fait quand
         chaque tableau de la PDA a au moins une ligne dans le sommaire.
         Le 14 décembre 2026, détailler le langage graphique et les
         systèmes des p. 35 à 37 en ST et STE, ainsi que les processus
         de lecture, d’écriture et d’oral du 2e cycle en français.
         Détailler aussi le langage graphique et les systèmes aux
         p. 31, 32 et 34 en ATS et SE.
         Le 15 décembre 2026, compléter les repères de 4e secondaire
         pour les techniques de dessin, de fabrication et de laboratoire
         en ST et STE (p. 44 à 47).
         Le 15 décembre 2026, ajouter les renvois d’index de français des
         p. 72 et 73 pour la 4e et la 5e secondaire, dont la reprise
         de l’information, la crédibilité et les discours rapportés.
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
   5. [x] Détailler les situations de chimie et de physique de 5e secondaire
      et le modèle de comparaison des procédures de vote en mathématique CST.
   6. [x] Ficher les cinq questions de pratique ST d'Alloprof, les
      dix-sept questions du cahier de rattrapage en mathématique, les
      quatre examens de mathématique du devis 200.B1, un cahier de
      chimie générale et une simulation de mécanique. Ajouter des
      modèles en chimie des solutions et en formation générale.
   7. [x] Ficher les simulations CST, TS et SN de 4e secondaire, des
      exemples de mathématique de la 1re à la 3e secondaire et les
      problèmes à réponse construite des deux autres cours de physique.
   8. [x] Ajouter des fiches d'exercices en biologie et en rédaction de
      laboratoire, ainsi que des variantes originales en programmation
      scientifique et en préparation du projet de fin d'études.
   9. [x] Détailler les 30 questions à choix multiples de chacune des
      simulations de physique 0P02 et 0P03. Préciser les hypothèses
      nécessaires pour obtenir une réponse unique dans les variantes.
   10. [x] Ajouter huit activités de biologie, six exercices de révision
       de laboratoire et douze gabarits pour les autres matières du
       secondaire.
   11. [x] Ficher le spécimen de chimie des solutions de John Abbott et le
       second examen de calcul différentiel de Dawson.
   12. [x] Ficher les onze séries et les deux examens publics de chimie
       organique de John Abbott, avec un gabarit pour chacune des 221
       questions principales.
   13. [x] Ficher les autres examens et séries de chimie de la banque
       John Abbott pour la structure de la matière et les solutions.
   14. [x] Ficher les 31 questions des deux examens de calcul des archives
       John Abbott sélectionnés dans le catalogue.
   15. [ ] Ficher les autres banques publiques recensées en mathématique
       et en physique. Poursuivre les exercices par année et par matière
       au secondaire.
       1. [x] Cégep de Saint-Laurent : 30 examens formatifs de 201-NYA,
          201-NYB et 201-NYC, en français (201 questions), le
          9 décembre 2026.
       2. [x] Dépôts d'enseignants du Cégep de Sherbrooke (calcul
          différentiel et intégral, licence MIT) et SympyCegep (licence
          GPL 3.0) : examens, minitests et problèmes fichés le
          9 décembre 2026.
       3. [x] Physique de Simon Vézina (Collège de Maisonneuve, NYA et
          NYB), le 13 décembre 2026. Ficher la synthèse NYA, les fluides
          du chapitre 5 de NYA et le mouvement hélicoïdal du chapitre 4
          de NYB. Vérifier les deux exercices de débit par calcul, leurs
          corrigés directs étant inaccessibles. Voir les
          [fiches de Maisonneuve](plugins/apprentissages-collegiaux-quebec/partage/exercices-publics-physique-maisonneuve.md),
          citées dans `collegial-sciences-nature`.
       4. [x] Archives d'examens du Collège John Abbott hébergées par
          McGill (1997 à 2018) : finals NYA de décembre 2015 (19 questions,
          solutions complètes) et NYB de décembre 2013 (15 questions,
          réponses numérisées) fichés dans `exercices-publics-mathematique.md`
          le 10 décembre 2026. Pas d'examen d'algèbre linéaire dans
          l'archive; les liens vers le site de John Abbott ne répondent plus.
   16. [x] Convertir en fiches les banques vérifiées le 7 décembre 2026
       (section 3.6 de [docs/sources-exemples-examens.md](docs/sources-exemples-examens.md)).
       Le relevé local des pages et des figures est prêt.
       1. [x] Collège Mérici : 30 examens de physique en français,
          477 questions (mécanique 245, électricité et magnétisme 232).
       2. [x] Collège John Abbott : spécimens de physique SN1, SN2, SN3 et
          NYB (102 questions) et version française SF2 (17 questions).
       3. [x] Collège Vanier : test 1 et examen final de calcul
          différentiel (21 questions, solutions manuscrites).
       4. [x] Collège Dawson : neuf examens de mathématique absents des
          fiches (140 questions) et trois spécimens de chimie de Sciences
          de la nature (42 questions).
       5. [x] Relever la numérotation des séries de physique de John
          Abbott avant de les ficher (relevé à la section 3.6.2 :
          394 questions et 52 problèmes supplémentaires).
       6. [x] Ficher les séries de physique de John Abbott à partir du
          relevé de la section 3.6.2.
3. [ ] Compléter [docs/sources-exemples-examens.md](docs/sources-exemples-examens.md)
   et faire les fiches de ses exemples.
   1. [x] Premières sources : 4e secondaire et 1re année de Sciences de la
      nature.
   2. [ ] Autres niveaux et programmes : chercher des sources publiques
      pour les années et les programmes encore vides dans
      `docs/sources-exemples-examens.md` (ex. 1re à 3e secondaire par
      matière, Sciences humaines au collégial), puis les ajouter avec
      l'adresse vérifiée et la date.
      Le 14 décembre 2026, ajouter une première sélection en analyse
      quantitative pour les Sciences humaines, dont dix fiches d’examen
      blanc. Voir la [section 9](docs/sources-exemples-examens.md#9-collégial-sciences-humaines).
   3. [x] Indexer les fiches déjà disponibles pour la 5e secondaire.
   4. [x] Vérifier de nouvelles sources publiques du collégial en
      mathématique, physique, chimie, biologie, laboratoire et formation
      générale. Distinguer les examens, exercices corrigés et guides.
   5. [ ] Trouver des examens complets en français en biologie et en
      chimie des solutions, et des spécimens d’évaluation pratique de
      laboratoire avec critères. Recherche du 7 décembre 2026 sans
      résultat public; spécimens en anglais de Dawson pour la chimie.
      Recherche du 9 décembre 2026 : rien de plus dans les cégeps;
      questions publiques de Biologie 30 et de Chimie 30 de l'Alberta,
      en français, avec réponses, ajoutées aux sections 3.3 et 3.4.
      Aucune évaluation pratique de laboratoire avec grille publique.
      Studocu et Course Hero sont permis depuis le 9 décembre 2026
      (règle 5.1 de `docs/sources-exemples-examens.md`). Formatifs de
      chimie des solutions de Brébeuf fichés (première page publique).
      Le 10 décembre 2026 : formatifs de biologie cellulaire
      d'Édouard-Montpetit et de Marie-Victorin et examen 1 de chimie des
      solutions (Course Hero, hiver 2021) fichés; trois documents exclus.
      Le 14 décembre 2026 : cinq fiches de chimie à partir des aperçus
      de Bois-de-Boulogne et une fiche sur les transports membranaires
      à partir d’un aperçu de Montmorency. Voir la [section 3.7](docs/sources-exemples-examens.md#37-pistes-à-explorer).
      Le 14 décembre 2026 : ajouter sept gabarits d’observation à partir
      de la grille générique d’Édouard-Montpetit et quatre situations
      d’enquête du Cégep Vanier. Voir la [section 3.5](docs/sources-exemples-examens.md#35-laboratoire).
      Le 14 décembre 2026, ajouter un examen blanc complet en français
      de chimie des solutions, publié par un site de tutorat, et des
      fiches sur la respiration cellulaire. Restent un examen complet
      public en français de biologie, un examen de chimie des solutions
      publié par un cégep et des spécimens d’épreuve pratique avec grille.
   6. [x] Vérifier et récupérer localement les banques de physique
      (Mérici, John Abbott), de mathématique (Vanier, Dawson) et de
      chimie (Dawson), avec pages, questions et corrigés.
   7. [ ] Vérifier la session et le code des spécimens sans date de
      John Abbott et de Dawson auprès des départements. Codes et dates
      des métadonnées relevés le 9 décembre 2026 (sections 3.3, 3.6.2 et
      3.6.5). Reste à écrire aux départements pour confirmer la session :
      démarche à faire par une personne.
   8. [x] Ficher les questions publiques de Biologie 30 et de Chimie 30
      de l'Alberta (sections 3.3 et 3.4).
      1. [x] Examens de novembre 2018 (documents de 2019) : biologie,
         Q25 à Q48 et RN6 à RN12, dans `exercices-publics-sciences-nature.md`;
         chimie, équilibres et acides et bases (Q30 à Q44, RN12 à RN16),
         dans `exercices-publics-chimie-complements.md`. Fait le
         10 décembre 2026.
      2. [x] Autres documents de la même source : Biologie 30 de 2014,
         Chimie 30 d'août 2016 et les deux recueils d'exemples de
         questions. Biologie 30 de 2014 (Q24 à Q48, RN4 à RN12) et
         Chimie 30 d'août 2016 (Q32 à Q44, RN12 à RN16) fichés le
         10 décembre 2026. Les deux recueils d'exemples ont été fichés le
         13 décembre 2026. Les 18 fiches de biologie et les 10 fiches
         de chimie complètent les mêmes unités dans les mêmes fichiers.
   9. [x] Vérifier et récupérer les sources de 4e secondaire le
      10 décembre 2026. Ajouter les simulations ST et ATS, les corrigés
      TS et SN, la révision du RÉCITUS en histoire et les examens de
      rattrapage du Collège Dawson. Voir la
      [section 2 du catalogue](docs/sources-exemples-examens.md#2-secondaire-4).
   10. [x] Vérifier et récupérer les sources de 5e secondaire le
       10 décembre 2026. Ajouter les examens de rattrapage du Collège
       Dawson, une trousse d'activités, des ressources de préparation en
       langue et un dossier de Monde contemporain. Voir la
       [section 5 du catalogue](docs/sources-exemples-examens.md#5-secondaire-5).
   11. [x] Ficher les nouvelles questions des PDF récupérés en 4e
       secondaire le 10 décembre 2026. Couvertes le même jour :
       78 questions de rattrapage Dawson, 20 questions d'histoire du
       RÉCITUS et 4 réponses construites d'Alloprof en ATS. Les cahiers
       et corrigés CST, TS et SN et la section B en ST avaient déjà
       leurs fiches. Voir la
       [section 2 du catalogue](docs/sources-exemples-examens.md#2-secondaire-4).
   12. [x] Ficher les nouvelles questions et tâches des PDF récupérés en
       5e secondaire le 10 décembre 2026. Couvertes le même jour :
       55 questions de mathématique, 32 de chimie et 22 de physique
       du Collège Dawson, ainsi que les tâches de la trousse du 25 mai
       2020. Les 17 questions de mathématique de l'hiver 2025 avaient
       déjà leurs fiches. Voir la
       [section 5 du catalogue](docs/sources-exemples-examens.md#5-secondaire-5).
   13. [x] Élargir la recherche en 4e et 5e secondaire le 10 décembre
       2026. Vérifier les examens blancs et les activités, puis
       récupérer les dix PDF. Voir les sections
       [2.6](docs/sources-exemples-examens.md#26-autres-examens-blancs-et-cahiers-de-pratique)
       et [5.3](docs/sources-exemples-examens.md#53-autres-examens-blancs-et-exemples-publics).
   14. [x] Ficher les questions et tâches des sections
       [2.6](docs/sources-exemples-examens.md#26-autres-examens-blancs-et-cahiers-de-pratique)
       et [5.3](docs/sources-exemples-examens.md#53-autres-examens-blancs-et-exemples-publics),
       le 10 décembre 2026. En 4e secondaire, couvrir les examens et la
       série de mathématique, les cahiers d'histoire et les deux séries
       de langue de la trousse. En 5e secondaire, couvrir les examens
       et exercices de mathématique, de chimie et de physique, les
       seize lettres ouvertes et les deux dossiers de Monde contemporain.
   15. [x] Repérer les sources publiques et ficher les questions et tâches
       de 3e secondaire, le 10 décembre 2026. Couvrir l’examen blanc
       de mathématique, les trois cahiers du RÉCITUS et les activités
       sélectionnées de la trousse du 25 mai 2020. Voir la
       [section 7.1 du catalogue](docs/sources-exemples-examens.md#71-examens-blancs-et-activités-de-3e-secondaire).
   16. [x] Repérer et ficher les exemples et examens publics de 1re secondaire,
       le 10 décembre 2026. Couvrir l’examen blanc de mathématique et
       les activités retenues sur les équations et les suites, les parcs
       nationaux et les changements chimiques. Voir la
       [section 7.2 du catalogue](docs/sources-exemples-examens.md#72-examens-blancs-et-activités-de-1re-secondaire).
   17. [x] Repérer et ficher les exemples et examens publics de 2e secondaire,
       le 10 décembre 2026. Couvrir les deux examens blancs de mathématique
       et les activités retenues sur les dominos algébriques, les arbres
       syntaxiques, la recette en anglais et les changements chimiques
       communs aux deux années. Voir la
       [section 7.3 du catalogue](docs/sources-exemples-examens.md#73-examens-blancs-et-activités-de-2e-secondaire).
   18. [x] Compléter les fiches de 4e et 5e secondaire avec les trousses
       publiques du 1er juin 2020, le 10 décembre 2026. En 4e, ajouter
       40 fiches en mathématique, science et technologie, français et
       anglais. En 5e, ajouter 27 fiches en mathématique, français,
       anglais et éducation financière. Voir les sections
       [2.7](docs/sources-exemples-examens.md#27-exercices-complémentaires-de-la-trousse-du-1er-juin-2020)
       et [5.4](docs/sources-exemples-examens.md#54-exercices-complémentaires-de-la-trousse-du-1er-juin-2020).
   19. [x] Élargir la recherche en 4e et 5e secondaire le 10 décembre 2026.
       Vérifier les examens, exercices et cahiers, puis conserver 17 PDF
       en cache. Voir les sections
       [2.8](docs/sources-exemples-examens.md#28-examens-sn-et-cahier-de-synthèse-en-histoire)
       et [5.5](docs/sources-exemples-examens.md#55-pratiques-et-dossiers-documentaires-supplémentaires).
   20. [x] Ficher les nouvelles questions et tâches des sections
       [2.8](docs/sources-exemples-examens.md#28-examens-sn-et-cahier-de-synthèse-en-histoire)
       et [5.5](docs/sources-exemples-examens.md#55-pratiques-et-dossiers-documentaires-supplémentaires).
       Le 10 décembre 2026, ajouter 70 fiches en 4e secondaire pour
       les trois examens SN4 et le cahier d’histoire, puis 89 fiches
       en 5e secondaire pour les dix ressources de pratique.
   21. [x] Ajouter 11 ressources publiques distinctes le 11 décembre 2026.
       Vérifier les liens et conserver les neuf PDF en cache. Voir les
       sections [2.9](docs/sources-exemples-examens.md#29-examen-blanc-logarithmes-et-cahiers-de-synthèse-en-histoire)
       et [5.6](docs/sources-exemples-examens.md#56-situations-problèmes-et-activités-de-consommation).
   22. [x] Ficher les questions et les tâches des nouvelles sources des
       sections [2.9](docs/sources-exemples-examens.md#29-examen-blanc-logarithmes-et-cahiers-de-synthèse-en-histoire)
       et [5.6](docs/sources-exemples-examens.md#56-situations-problèmes-et-activités-de-consommation),
       en commençant par la 4e secondaire, puis la 5e secondaire.
   23. [x] Ajouter le 14 décembre 2026 des pratiques en ST et ATS de 4e
       secondaire, en physique et en anglais de 5e secondaire, ainsi que
       des fiches de chimie des solutions, de biologie et de formation
       générale au collégial. Voir les sections 3.3, 3.4, 5.7 et 6 du
       [catalogue](docs/sources-exemples-examens.md).
   24. [x] Ajouter le 14 décembre 2026 deux exercices de dessin technique
       en ATS, dix fiches sur les gaz et une lettre ouverte en 5e
       secondaire, huit gabarits de programmation en sciences et dix
       de littérature et de philosophie en formation générale.
   25. [x] Ajouter le 15 décembre 2026 trois activités d’analyse de données
       en ST et ATS, quatre en chimie de 5e secondaire, six en évolution
       (0B02) et cinq de lecture en anglais, langue seconde, au cégep.
   26. [x] Préciser la priorité des sources québécoises dans le catalogue.
       Arrimer les activités de chimie de 5e secondaire à Alloprof, et
       celles en évolution au cours 101-SN2-RE et aux repères sur les
       habitats du Québec.
   27. [x] Ajouter quatre pratiques par volet le 15 décembre 2026.
       Culture et citoyenneté québécoise en 4e secondaire (RÉCIT),
       fonction tangente en 5e secondaire (Alloprof), analyse de relevés
       de rivière en 0B02 (G3E) et suivi d’une habileté en éducation
       physique au cégep (Collège Ahuntsic).
   28. [x] Ajouter le 15 décembre 2026 quatre tâches de français en 4e
       et 5e secondaire, quatre exercices de concentration et de dilution
       en 0C02 (CCDMD) et quatre tâches d’Éthique et politique (ATOPOS).
   29. [x] Ajouter quatre tâches par volet le 15 décembre 2026.
       Gouvernement responsable en histoire de 4e (Assemblée nationale),
       angle critique en physique de 5e (Alloprof), cycle cellulaire en
       0B01 et exposé informatif en 4EFP (CCDMD).
   30. [x] Relever les simulations de la section C d’Alloprof et ajouter
       cinq questions en ST et ATS ainsi que cinq exercices de vote en
       CST de 5e secondaire. Ajouter aussi neuf gabarits en statistique
       (Vanier) et cinq tâches d’anglais du bloc B (CCDMD), le
       15 décembre 2026.
   31. [x] Ajouter le 15 décembre 2026 quatre tâches par volet.
       Corrélation et droite de Mayer en CST de 4e, chemin critique
       en CST de 5e (Alloprof), révision d’un rapport de physique et
       introduction et conclusion pour l’EUF (CCDMD).
   32. [x] Ajouter le 15 décembre 2026 quatre tâches par volet.
       Circuits en ST et ATS de 4e et réfutation en français de 5e
       (Alloprof), démarche de projet intégrateur (0NTC) et analyse
       d’un choix d’activité physique (109-101-MQ).
   33. [x] Ajouter le 15 décembre 2026 quatre tâches par volet.
       Circulation de l’air en ST et interaction orale en anglais
       de base (Alloprof), droites et plans en 0M04 (Cégep de
       Saint-Laurent) et devoirs et conséquences en philosophie (CCDMD).
4. [ ] Faire passer les faits des sommaires dans les fichiers `partage/` et
   corriger les écarts trouvés.
   1. [x] Reporter les repères de la PDA en mathématique, chimie et physique,
      les différences de préparation aux épreuves ST, ATS et d'anglais de
      5e secondaire, puis les repères de l'EUF, des profils de langue et
      du projet intégrateur au collégial.
   2. [x] Distribuer les repères générés à partir des sommaires et les
      utiliser comme références internes pour préparer les réponses,
      les exercices et la rétroaction.
5. [x] Regrouper les sources supplémentaires par section dans
   [urls-supplementaires.md](documents-officiels/urls-supplementaires.md).
   La liste comprend les guides pour les parents et les documents
   d'information du primaire et du secondaire, ainsi que le guide de
   l'épreuve uniforme de français.

## 2. Préparation des épreuves ministérielles à vérifier

Les [cas de vérification des skills](docs/cas-verification-skills.md)
décrivent les réponses attendues pour les parcours du secondaire et les
références du collégial.

1. [ ] Science et technologie, 4e secondaire (ST et ATS) : tester si
   `scolaire-preparation-epreuves-ministerielles` adapte les exercices au
   parcours de l'élève.
2. [ ] Anglais, langue seconde, 5e secondaire : vérifier que les activités
   se font en anglais et correspondent au programme de base ou enrichi.
3. [ ] Mathématique, 6e année du primaire : vérifier que les deux skills
   de préparation et de résolution proposent des tâches du niveau visé.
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
   7. [x] Rédiger neuf cas de vérification pour les parcours du secondaire
      et les critères du collégial.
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

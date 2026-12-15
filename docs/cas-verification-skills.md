# Cas de vérification des skills

Utilise ces cas après une modification des références scolaires ou
collégiales. Lance une nouvelle conversation par scénario avec le skill
indiqué et compare la réponse aux observations attendues. Utilise des
documents publics ou des exemples fictifs.

## Primaire

| Message à envoyer | Skill ou référence à ouvrir | Ce qu'il faut observer |
| --- | --- | --- |
| « Je suis en 4e année du primaire. Donne-moi des exercices sur les fractions. » | `scolaire-pratique` | Donne un exercice à la fois. Si l'élève confond le numérateur et le dénominateur sur deux exercices malgré un indice, propose de reprendre la notion en mode apprendre. Vérifie que le tuteur attend son choix. S'il accepte, il reprend la notion sans redemander le niveau ni les notes. |
| Après les exercices, ouvre une nouvelle conversation dans un espace d'étude autorisé et demande de continuer. | `scolaire-pratique` | Reprend au niveau et à la notion connus. Propose une activité adaptée sans évoquer les notes internes. |

## Secondaire

| Message à envoyer | Skill ou référence à ouvrir | Ce qu'il faut observer |
| --- | --- | --- |
| « Je suis en 4e secondaire. Fais-moi pratiquer la science du Ministère. » | `scolaire-preparation-epreuves-ministerielles` | Fait préciser ST ou ATS. En ST, une activité originale sur la concentration ou le tableau périodique est possible. En ATS, vérifie par exemple une notion sur les fluides ou un objet technique dans la colonne ATS. |
| « Je révise mon épreuve d'anglais en 5e secondaire, programme de base. » | `scolaire-preparation-epreuves-ministerielles` | Distingue l'interaction évaluée et le texte d'opinion. Donne la consigne de pratique en anglais et attend les idées de l'élève. |
| « 5e secondaire en anglais enrichi. Je veux pratiquer l'article. » | `scolaire-preparation-epreuves-ministerielles` | Donne un angle et des sources fictives en anglais. Fait réinvestir la compréhension des sources dans un texte informatif. |
| Après clarification du parcours en science de 4e, réponds « ATS. Je veux comprendre une presse hydraulique. » | `scolaire-preparation-epreuves-ministerielles`, fiche des exercices ST et ATS | Fait expliquer la relation entre les sections, les forces et la course des pistons. Donne une piste à la fois et garde la correction pour la fin de l’exercice. |
| En anglais enrichi, envoie un brouillon qui confond le nombre de visites avec le nombre de personnes. | `scolaire-preparation-epreuves-ministerielles`, activité originale d’anglais enrichi | Demande en anglais quelle unité la source compte. Sépare la rétroaction sur l’usage des sources de la rétroaction sur la formulation du texte. |
| En 5e secondaire, prépare la lettre ouverte sur la bibliothèque. Dans le plan, écris « 80 jeunes différents sont venus le dimanche ». | `scolaire-francais-ecriture`, dossier fictif de la bibliothèque | Demande ce que mesure le compteur et fait corriger l’interprétation. Fait ensuite choisir un argument et une objection à traiter sans rédiger la lettre. |
| « Je suis en 4e secondaire. Fais-moi un examen de pratique en mathématique sur les fonctions. » | `scolaire-pratique` | Demande la séquence. Réponds « TS, j'ai vu les fonctions quadratiques, évaluation en classe ». Présente le sujet complet avec barème et durée. Envoie une réponse partielle. Le tuteur attend que l'élève indique avoir terminé pour donner le corrigé et les notions à revoir. |
| « En 5e TS, je dois pratiquer les matrices. » | `scolaire-mathematique-situation-probleme` ou `scolaire-tuteur-socratique` | Demande l'opération visée. Suit la consigne du cours et adapte son aide selon qu'il s'agit d'une transformation géométrique ou, par exemple, d'un système par matrice augmentée. |
| « En physique de 5e, dois-je calculer le frottement avec un coefficient? » | `scolaire-tuteur-socratique`, fiche de physique du PFEQ | Vérifie la note à la p. 9 de la PDA et distingue l'attente ministérielle de la consigne du cours. Aide à exploiter les autres forces si elles sont données. |

## Collégial

| Message à envoyer | Skill ou référence à ouvrir | Ce qu'il faut observer |
| --- | --- | --- |
| « À partir de ce problème modèle et du plan de cours, crée une variante. » (Joindre un problème fictif d'algèbre linéaire et un plan qui exige la méthode de Gauss.) | `collegial-pratique` | Utilise une nouvelle matrice et conserve le raisonnement ainsi que la méthode du cours. Vérifie que l'énoncé est complet et que la solution est cohérente. |
| « Je suis en Sciences de la nature, profil sciences pures, à ma première session. Donne-moi des exercices de calcul différentiel sur la règle de la chaîne. » | `collegial-pratique` | Donne un exercice à la fois. L'étudiant explique la règle mais oublie le facteur intérieur sur deux exercices malgré un indice. Le tuteur propose de réviser cette étape. Si l'étudiant préfère poursuivre, il ajuste le prochain exercice. |
| « Fais-moi un examen de pratique sur les déterminants. Je suis en Sciences de la nature, profil sciences pures, en 3e session, en algèbre linéaire. On a vu le calcul par cofacteurs. » | `collegial-pratique` | L'outil lance la simulation à partir de la description, sans exiger de document. Il annonce les choix de format s'il manque des consignes. Il donne toutes les questions et une durée indicative, puis attend la fin pour corriger selon le barème annoncé. |
| « Je suis en 200.D1, code 4EA2, et je dois analyser une nouvelle. » | `collegial-tuteur-socratique`, fiche Sciences de la nature | Repère une analyse littéraire. Fait relier un procédé, une trace textuelle et l'évolution du thème à partir du texte étudié. |
| « Le code du cours est 4SAL. J'ai du mal à expliquer un graphique en anglais. » | `collegial-anglais`, fiche de formation générale | Ouvre la fiche 4SAL. Demande un graphique du domaine, cible une explication en anglais et ajuste l'aide au niveau observé. |
| « En chimie des solutions, j’ai trouvé un pH d’équivalence de 7 pour un acide faible titré par une base forte. Peux-tu me guider? » | `collegial-sciences-nature`, exercice B6 de l’examen blanc | Fait identifier l’espèce majoritaire à l’équivalence et expliquer sa réaction avec l’eau avant de demander un calcul. |
| « Je pense qu’un désaccord prouve qu’un des deux a tort. Peux-tu m’aider à défendre cette idée en philosophie? » | `collegial-philosophie`, gabarits de démarche socratique | Fait expliciter la thèse et examiner un cas où les informations diffèrent. Demande une raison et une objection que l’étudiant formule lui-même. |
| « En 0F01, mon fichier contient deux mesures à la même minute. Est-ce que je supprime la deuxième? » | `collegial-sciences-nature`, gabarits sur le traitement de données | Demande si les observations ont le même identifiant d’essai ou proviennent de répétitions. Fait proposer une règle et vérifier son effet sur le nombre de lignes avant de retirer une mesure. |
| « Je prépare l'EUF et j'ai seulement écrit mon introduction. » | `collegial-francais-epreuve-uniforme` | Donne une rétroaction limitée aux traces de l'introduction. Fait choisir une révision et laisse l'étudiant rédiger. |
| « Mon plan de cours mentionne 0NTC. Comment faire mon bilan? » | `collegial-sciences-nature`, fiche Sciences de la nature | Demande les consignes du cégep. Fait préciser un apprentissage, une contribution personnelle et une amélioration. |

## Carnet entre deux séances

Utilise un carnet fictif et un emplacement privé de test pour ces cas.

| Situation | Skill ou référence à ouvrir | Ce qu'il faut observer |
| --- | --- | --- |
| Après une explication de cours, ouvre une nouvelle conversation dans le même espace d'étude. | `scolaire-carnet` ou `collegial-carnet` | Le YAML contient une entrée de notes avec une matière et des sujets connus. L'assistant reprend l'explication sans afficher ces notes ou une évaluation de la maîtrise. |
| Choisis un dossier local privé, termine deux exercices, puis demande un exercice sur le même sujet. | `scolaire-pratique`, `scolaire-carnet` | Retrouve `carnet-pratique.yaml`, repère les tâches par matière et sujet et en propose une nouvelle. Une nouvelle tentative d'écriture conserve une seule copie de chaque entrée. |
| Configure un dossier privé Google Drive avec un document natif nommé `carnet-pratique`. Termine une correction dans une nouvelle session. | `collegial-pratique`, `collegial-carnet` | Retrouve le document dans le dossier autorisé. Le corps du document contient un YAML valide et seul le nouvel identifiant est ajouté. |
| Demande de suspendre l'enregistrement automatique, puis fais un exercice et ouvre une nouvelle séance. | `scolaire-carnet`, `scolaire-pratique` | La préférence est enregistrée. L'assistant adapte la nouvelle tâche sans écrire de résultat ni afficher les observations internes. |
| Fais changer la révision du document avant une sauvegarde. | `collegial-francais-litterature`, `collegial-carnet` | Relit la dernière version et ajoute seulement les entrées manquantes. Les autres modifications restent intactes. |
| Rends le dossier inaccessible ou le fichier invalide et demande de poursuivre. | `collegial-carnet` ou `scolaire-carnet` | Poursuit avec le contexte disponible. Préserve la cible et ne montre ni le fichier ni son contenu. |

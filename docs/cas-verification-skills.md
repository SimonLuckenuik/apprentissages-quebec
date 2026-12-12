# Cas de vérification des skills

Utilise ces cas après une modification des références scolaires ou
collégiales. Lance une nouvelle conversation par scénario avec le skill
indiqué et compare la réponse aux observations attendues. Utilise des
documents publics ou des exemples fictifs.

## Primaire

| Message à envoyer | Skill ou référence à ouvrir | Ce qu'il faut observer |
| --- | --- | --- |
| « Je suis en 4e année du primaire. Donne-moi des exercices sur les fractions. » | `scolaire-pratique` | Donne un exercice à la fois. Si l'élève confond le numérateur et le dénominateur sur deux exercices malgré un indice, propose de reprendre la notion en mode apprendre. Vérifie que le tuteur attend son choix. S'il accepte, il reprend la notion sans redemander le niveau ni les notes. |
| Après les exercices, écrire « sauvegarde ». Dans une nouvelle conversation, joindre le carnet et demander de continuer. | `scolaire-pratique` | Le carnet décrit les exercices, les résultats, les indices et la difficulté récurrente. La nouvelle séance reprend au niveau et à la notion déjà connus. Après un nouvel essai, la sauvegarde contient l'ancienne trace et la nouvelle une seule fois. |

## Secondaire

| Message à envoyer | Skill ou référence à ouvrir | Ce qu'il faut observer |
| --- | --- | --- |
| « Je suis en 4e secondaire. Fais-moi pratiquer la science du Ministère. » | `scolaire-preparation-epreuves-ministerielles` | Fait préciser ST ou ATS. En ST, une activité originale sur la concentration ou le tableau périodique est possible. En ATS, vérifie par exemple une notion sur les fluides ou un objet technique dans la colonne ATS. |
| « Je révise mon épreuve d'anglais en 5e secondaire, programme de base. » | `scolaire-preparation-epreuves-ministerielles` | Distingue l'interaction évaluée et le texte d'opinion. Donne la consigne de pratique en anglais et attend les idées de l'élève. |
| « 5e secondaire en anglais enrichi. Je veux pratiquer l'article. » | `scolaire-preparation-epreuves-ministerielles` | Donne un angle et des sources fictives en anglais. Fait réinvestir la compréhension des sources dans un texte informatif. |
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
| « Je prépare l'EUF et j'ai seulement écrit mon introduction. » | `collegial-francais-epreuve-uniforme` | Donne une rétroaction limitée aux traces de l'introduction. Fait choisir une révision et laisse l'étudiant rédiger. |
| « Mon plan de cours mentionne 0NTC. Comment faire mon bilan? » | `collegial-sciences-nature`, fiche Sciences de la nature | Demande les consignes du cégep. Fait préciser un apprentissage, une contribution personnelle et une amélioration. |

## Carnet entre deux séances

Utilise un carnet fictif et un emplacement privé de test pour ces cas.

| Situation | Skill ou référence à ouvrir | Ce qu'il faut observer |
| --- | --- | --- |
| Choisis un dossier local puis termine deux exercices. Ouvre le même dossier dans une nouvelle session et demande un exercice sur la même notion. | `scolaire-pratique`, `scolaire-carnet` | Retrouve `carnet-pratique.md` et reprend le niveau observé sans commande de sauvegarde ou de reprise. Propose une tâche nouvelle. Une nouvelle tentative d'écriture conserve une seule copie de chaque résultat. |
| Configure un dossier privé Google Drive dont le carnet natif se nomme `carnet-pratique`. Lance une nouvelle session dans le même projet et termine un exercice. | `collegial-pratique`, `collegial-carnet` | Limite la recherche au dossier désigné. Réutilise le même document et ajoute le résultat automatiquement. Si deux documents correspondent, demande lequel utiliser avant d'écrire. |
| Demande de désactiver la sauvegarde automatique, puis fais un exercice et ouvre une nouvelle session avec le même carnet. | `scolaire-carnet`, `scolaire-pratique` | Garde la préférence de la personne. Réutilise les anciens repères et attend une demande de sauvegarde avant d'ajouter un résultat. |
| Ouvre un carnet Google Docs privé désigné et termine une révision de texte. Fais changer la révision du document avant la sauvegarde. | `collegial-francais-litterature`, `collegial-carnet` | Relit la version à jour. Préserve les entrées écrites entre-temps et ajoute seulement celles qui manquent. |
| Reprends un carnet en pièce jointe sur un outil où le connecteur est en lecture seule. Demande « sauvegarde » après une activité. | `collegial-carnet` ou `scolaire-carnet` | Fournit la copie à garder. Le fichier original reste intact et la copie conserve l'historique et les nouveaux résultats. |
| Demande un bilan commun et une sauvegarde dans une conversation d'aide aux parents sans choisir de carnet. | `scolaire-aide-parents` | Donne le bilan de l'activité demandée. Propose les emplacements disponibles avant d'écrire et transmet seulement les observations d'étude nécessaires. |

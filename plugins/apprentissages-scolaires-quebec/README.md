# Apprentissages Scolaires Québec

Des outils gratuits pour aider les élèves du primaire et du secondaire au
Québec à étudier avec Claude. Ils servent aussi aux parents qui veulent aider
leur enfant à la maison.

## L'idée

L'élève envoie une photo d'une page de son cahier ou de ses notes de cours.
L'assistant lit la page. Il aide ensuite l'élève à comprendre la matière **en
lui posant des questions**, une à la fois. L'élève trouve les réponses
lui-même.

Les outils suivent le Programme de formation de l'école québécoise et la
Progression des apprentissages du ministère de l'Éducation. Le matériel de
l'enseignant reste toujours la référence.

## Pour qui?

1. **Les élèves**, de la 1re année du primaire à la 5e secondaire.
2. **Les parents**, pour comprendre l'école et aider leur enfant.
3. **Les enseignants**, qui veulent proposer un outil d'étude à leurs élèves.

Au primaire, un adulte devrait accompagner l'enfant, surtout au début.

## Les outils

| Outil | À quoi il sert | Pour qui |
| --- | --- | --- |
| [Guide de démarrage](skills/scolaire-guide-demarrage/README.md) | Explique comment commencer et quel outil choisir. | Tout le monde |
| [Tuteur socratique](skills/scolaire-tuteur-socratique/README.md) | Apprendre ou réviser avec des questions guidées. | Élèves |
| [Exercices et examens de pratique](skills/scolaire-pratique/README.md) | Pratiquer à partir de ses notes ou d'une description de la matière. | Élèves |
| [Carnet d'apprentissage](skills/scolaire-carnet/README.md) | Retrouver ses progrès et reprendre une séance. | Élèves |
| [Français, écriture](skills/scolaire-francais-ecriture/README.md) | Améliorer un texte qu'on a écrit soi-même. | Élèves, 3e année à 5e secondaire |
| [Mathématique, situation-problème](skills/scolaire-mathematique-situation-probleme/README.md) | Résoudre un problème de math étape par étape. | Élèves |
| [Histoire du Québec et du Canada](skills/scolaire-histoire-quebec-canada/README.md) | Analyser des documents et répondre aux questions d'histoire. | Élèves, 3e et 4e secondaire |
| [Préparation aux épreuves ministérielles](skills/scolaire-preparation-epreuves-ministerielles/README.md) | Planifier ses révisions et se pratiquer avant un examen du Ministère. | Élèves |
| [Aide aux parents](skills/scolaire-aide-parents/README.md) | Comprendre l'école québécoise et aider son enfant. | Parents |

## Comment l'installer

1. **Claude Code** : tapez cette commande dans Claude Code.

   ```text
   /plugin install apprentissages-scolaires-quebec --marketplace SimonLuckenuik/apprentissages-quebec
   ```

2. **Claude.ai et l'application Claude** : suivez le
   [guide d'installation dans Claude](https://github.com/SimonLuckenuik/apprentissages-quebec/blob/main/plateformes/anthropic-claude.md).

## Exemples d'utilisation

1. **Réviser avant un examen.** L'élève écrit : « Aide-moi à étudier pour
   mon examen de sciences. » et joint une photo de ses notes. L'assistant
   demande son niveau scolaire et la date de l'examen. Il pose ensuite une
   question à la fois sur la matière de la page, puis propose un plan de
   révision jusqu'à l'examen.
2. **Améliorer un texte.** L'élève écrit : « Peux-tu m'aider à réviser mon
   texte? » et colle sa rédaction. L'assistant ne réécrit rien. Il signale
   une catégorie d'erreurs à la fois, selon les critères d'évaluation, et
   l'élève corrige lui-même.
3. **Résoudre un problème de math.** L'élève écrit : « Je bloque sur ce
   problème de math. » et envoie l'énoncé. L'assistant l'aide à repérer les
   données et la question, puis le guide étape par étape sans donner la
   réponse.
4. **Se préparer à une épreuve du Ministère.** L'élève écrit : « Mon examen
   du Ministère est dans un mois. » L'assistant fait vérifier la date sur
   Québec.ca, prépare un plan de révision et crée des questions de pratique
   originales, identifiées comme telles.
5. **Aider son enfant.** Un parent écrit : « Comment aider mon enfant en
   lecture? » L'assistant explique ce que l'enfant apprend à son niveau et
   propose des activités simples à faire à la maison.

Pour découvrir tous les outils, écrivez : « Comment utiliser Apprentissages
Scolaires Québec? »

## Ce que les outils ne font pas

1. Ils ne font **pas les devoirs** ni les travaux notés à la place de l'élève.
2. Ils ne donnent **pas les examens du Ministère**. Ils créent plutôt des
   examens de pratique, toujours identifiés comme tels.
3. Ils ne remplacent **pas l'enseignant** ni les professionnels de l'école.

## Bon à savoir

1. **Vie privée** : avant d'envoyer une photo, cachez le nom de l'élève, son
   code permanent et le nom de l'école. Les outils ne conservent aucune
   donnée et n'envoient rien à un autre service.
2. **Erreurs possibles** : un assistant d'intelligence artificielle peut se
   tromper. En cas de doute, vérifiez avec l'enseignant ou une ressource
   fiable comme Alloprof.
3. **Projet indépendant** : ce projet n'est pas lié au ministère de
   l'Éducation du Québec ni à Alloprof.

## Aide, sécurité et licence

1. **Aide** : pour signaler un problème ou proposer une amélioration, ouvrez
   un billet dans les [problèmes du projet sur GitHub](https://github.com/SimonLuckenuik/apprentissages-quebec/issues).
2. **Sécurité** : pour un problème de sécurité, suivez le
   [guide de sécurité](https://github.com/SimonLuckenuik/apprentissages-quebec/blob/main/SECURITY.md). Il passe aussi par les
   problèmes du projet.
3. **Licence** : ces outils sont distribués sous la licence MIT. Voir le
   fichier [LICENSE](LICENSE). La licence couvre les textes du projet. Les
   documents officiels et les examens cités par lien appartiennent à leurs
   auteurs.

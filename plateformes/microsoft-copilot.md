# Installer les outils dans Microsoft Copilot

Ce guide explique comment ajouter les outils d'Apprentissages Scolaires Québec
(primaire et secondaire) et d'Apprentissages Collégiaux Québec (cégep)
à Microsoft 365 Copilot, le Copilot intégré à Word, Outlook et Teams. Aucune
connaissance technique n'est nécessaire.

## Avant de commencer

1. Il faut un compte Microsoft 365 **d'école ou de travail** avec Copilot.
   L'application Copilot gratuite (compte personnel) ne permet pas d'ajouter
   ces outils.
2. Dans Copilot, on crée un « agent » : une version de Copilot préparée pour
   un usage précis. On en crée un par outil. Commencez par le Tuteur
   socratique.
3. Votre organisation peut avoir bloqué la création d'agents. Si les menus
   ci-dessous n'apparaissent pas, demandez au service informatique.

## Étape 1 : télécharger les fichiers

1. Ouvrez la [page des versions du projet](https://github.com/SimonLuckenuik/apprentissages-scolaires-quebec/releases).
2. Choisissez la version la plus récente, marquée **Latest**. Dans sa
   section « Assets », téléchargez pour
   l'outil voulu :
   1. `<outil>-connaissances.zip` (toujours);
   2. `<outil>-microsoft-copilot.zip` (seulement pour l'option avec skill,
      plus bas).
3. Décompressez le fichier `<outil>-connaissances.zip`. Il contient cinq
   fichiers.

La liste des outils est dans le [README](../README.md). Les noms des fichiers
commencent par `scolaire-` pour le primaire et le secondaire, et par
`collegial-` pour le cégep.

## Étape 2 : créer l'agent

1. Ouvrez Microsoft 365 Copilot : l'application Copilot, ou le site
   [m365.cloud.microsoft](https://m365.cloud.microsoft).
2. Choisissez **Créer un agent** (Create agent), puis l'onglet
   **Configurer** (Configure).
3. **Nom** : par exemple « Tuteur socratique (Québec) ».
4. **Instructions** : ouvrez le fichier `INSTRUCTIONS-a-coller.md` avec le
   Bloc-notes, copiez tout le texte et collez-le.
5. **Connaissances** (Knowledge) : ajoutez les quatre autres fichiers
   (`SKILL.md`, `niveau-de-langage.md`, `ressources-quebecoises.md`, et
   `pfeq.md` ou `programmes.md`).
6. Activez la recherche web, si l'option est offerte. Elle permet de consulter
   les pages du Ministère et d'Alloprof.
7. Cliquez sur **Créer**.

### Option avec skill (si votre organisation y a accès)

Certaines organisations ont accès aux « skills » dans le créateur d'agents
(fonction en préversion). Si une section **Skills** apparaît dans l'onglet
**Configurer**, téléversez-y le fichier `<outil>-microsoft-copilot.zip`, sans
le décompresser. L'agent suivra alors la méthode complète de l'outil.

## Essayer

Ouvrez l'agent et écrivez une phrase pour commencer l'outil choisi. Pour le
Tuteur socratique, par exemple :

> Aide-moi à étudier.

L'agent demande le niveau scolaire de l'élève, puis propose de commencer. Les
phrases pour commencer chaque outil sont dans le [README](../README.md).

## En cas de problème

1. **Je ne vois pas « Créer un agent ».** Votre compte ou votre organisation
   ne le permet pas. Demandez au service informatique.
2. **Le fichier est refusé.** Vérifiez que vous avez téléversé les fichiers
   décompressés dans Connaissances, et le ZIP intact dans Skills.

Aide officielle de Microsoft :
[Skills in declarative agents](https://learn.microsoft.com/en-us/microsoft-365/copilot/extensibility/declarative-agent-skills).

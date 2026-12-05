# Installer les outils dans ChatGPT

Ce guide explique comment ajouter les outils d'Apprentissages Scolaires Québec
(primaire et secondaire) et d'Apprentissages Collégiaux Québec (cégep)
à ChatGPT. Aucune connaissance technique n'est nécessaire.

Il y a deux façons de faire. Choisissez selon votre forfait ChatGPT :

| Votre forfait | Façon de faire |
| --- | --- |
| Business, Enterprise, Edu (souvent un compte d'école ou de travail) | Option 1 : les Skills |
| Plus ou Pro (compte personnel payant) | Option 2 : un GPT personnalisé |
| Gratuit | Non disponible pour le moment |

## Étape commune : télécharger les fichiers

1. Ouvrez la [page des versions du projet](https://github.com/SimonLuckenuik/apprentissages-scolaires-quebec/releases).
2. Choisissez la version la plus récente, marquée **Latest**. Dans sa
   section « Assets », téléchargez les
   fichiers de l'outil voulu :
   1. pour l'option 1 : `<outil>.zip` (ex. `scolaire-tuteur-socratique.zip`);
   2. pour l'option 2 : `<outil>-connaissances.zip`
      (ex. `scolaire-tuteur-socratique-connaissances.zip`).

Les noms des fichiers commencent par `scolaire-` pour le primaire et le
secondaire, et par `collegial-` pour le cégep.

La liste des outils est dans le [README](../README.md).

## Option 1 : les Skills

Un « skill » est un ensemble d'instructions que ChatGPT suit pour aider votre
enfant.

1. Dans la barre de gauche, ouvrez **Plugins**, puis l'onglet **Skills**.
2. Cliquez sur **Ajouter**, puis **Téléverser depuis l'ordinateur** (Upload
   from your computer).
3. Choisissez le fichier ZIP, sans le décompresser.
4. Attendez la fin de la vérification automatique du fichier.
5. Recommencez pour chaque outil. Commencez par le guide de démarrage :
   `scolaire-guide-demarrage.zip` ou `collegial-guide-demarrage.zip`.

Avec un compte d'école ou de travail, l'administrateur doit avoir activé les
Skills. Si l'option n'apparaît pas, demandez-lui.

## Option 2 : un GPT personnalisé

Un GPT personnalisé est une version de ChatGPT préparée pour un usage précis.
On en crée un par outil. Commencez par le Tuteur socratique.

1. Décompressez le fichier `<outil>-connaissances.zip`. Il contient cinq
   fichiers.
2. Dans ChatGPT, ouvrez **Explorer les GPT**, puis **Créer**.
3. Choisissez l'onglet **Configurer**.
4. **Nom** : par exemple « Tuteur socratique (Québec) ».
5. **Instructions** : ouvrez le fichier `INSTRUCTIONS-a-coller.md` avec le
   Bloc-notes, copiez tout le texte et collez-le.
6. **Connaissances** : ajoutez les quatre autres fichiers (`SKILL.md`,
   `niveau-de-langage.md`, `ressources-quebecoises.md`, et `pfeq.md` ou
   `programmes.md`).
7. **Fonctionnalités** : cochez la recherche web. Elle permet de consulter les
   pages du Ministère et d'Alloprof.
8. Cliquez sur **Créer**, puis choisissez qui peut l'utiliser (vous seul, ou
   les personnes qui ont le lien).

## Essayer

1. Avec l'option 1, ouvrez une nouvelle conversation et écrivez :

   > Comment utiliser Apprentissages Scolaires Québec?

   Pour le cégep : « Comment utiliser Apprentissages Collégiaux Québec? ».

2. Avec l'option 2, ouvrez votre GPT et écrivez une phrase pour commencer
   l'outil choisi, par exemple :

   > Aide-moi à étudier.

ChatGPT demande le niveau scolaire de l'élève, puis propose de commencer. Les
phrases pour commencer chaque outil sont dans le [README](../README.md).

## En cas de problème

1. **Je ne vois pas Plugins ou Skills.** Votre forfait n'offre peut-être pas
   les Skills. Utilisez l'option 2.
2. **Je ne peux pas créer de GPT.** La création de GPT demande un forfait
   payant.

Les menus de ChatGPT changent souvent. Aide officielle d'OpenAI :
[Skills in ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt).

# Les fichiers des versions

Ce guide explique la page des versions du projet : ce qu'est une version,
ce que contient chaque fichier et lequel télécharger selon votre assistant.

## Qu'est-ce qu'une version?

1. Une version est une copie datée et numérotée de tous les outils, prête à
   installer. Elle porte un numéro comme `v0.1.12`.
2. Une nouvelle version est publiée chaque fois que les outils changent.
3. Prenez toujours la version la plus récente, marquée **Latest**, sur la
   [page des versions du projet](https://github.com/SimonLuckenuik/apprentissages-quebec/releases).
   Les fichiers sont dans sa section **Assets**.
4. Pour mettre vos outils à jour, téléchargez les fichiers de la nouvelle
   version et remplacez les anciens dans votre assistant.
5. Chaque fichier `.plugin` contient aussi le numéro de sa version, sans le
   « v » (par exemple 0.1.12). Si Claude affiche ce numéro dans la fiche du
   plugin, comparez-le avec la version la plus récente pour savoir s'il faut
   mettre à jour.

## Deux collections

Chaque fichier appartient à une des deux collections. Son nom commence par :

1. `scolaire` ou `apprentissages-scolaires-quebec` : primaire et secondaire;
2. `collegial` ou `apprentissages-collegiaux-quebec` : cégep.

## Les fichiers d'une version

Un « skill » est un ensemble d'instructions que l'assistant suit. Chaque outil
est un skill. Un « plugin » regroupe tous les skills d'une collection dans un
seul fichier.

| Fichier | Ce qu'il contient | Pour quel assistant |
| --- | --- | --- |
| `apprentissages-scolaires-quebec.plugin` et `apprentissages-collegiaux-quebec.plugin` | Toute la collection : tous ses skills et leurs références, en un seul fichier. | Claude, forfaits payants : la façon la plus simple. |
| `<outil>.zip` | Un seul skill, avec ses références. | Claude (tous les forfaits) et ChatGPT (skills). |
| `<outil>-microsoft-copilot.zip` | Le même skill, organisé comme Copilot le demande. | Microsoft 365 Copilot (compte d'école ou de travail). |
| `<outil>-google-gemini.zip` | Le même skill, organisé comme Gemini le demande. | Google Gemini (adultes seulement). |
| `<outil>-connaissances.zip` | Des instructions courtes à coller et des fichiers de connaissances à joindre. | ChatGPT (GPT personnalisé) ou agent Copilot, quand les skills ne sont pas offerts. |

Dans ce tableau, `<outil>` est le nom d'un outil, par exemple
`scolaire-tuteur-socratique` ou `collegial-guide-demarrage`. La liste des
outils est dans le [README](../README.md).

## Quel fichier choisir?

1. **Claude, avec un forfait payant** : téléchargez le fichier `.plugin` de
   votre collection. Un seul fichier installe tous les outils.
2. **Claude, forfait gratuit** : téléchargez les fichiers `<outil>.zip`, un
   par outil. Commencez par le guide de démarrage.
3. **ChatGPT** : `<outil>.zip` si vous avez les skills, sinon
   `<outil>-connaissances.zip`.
4. **Microsoft 365 Copilot** : `<outil>-connaissances.zip`, et
   `<outil>-microsoft-copilot.zip` si votre compte offre les skills.
5. **Google Gemini** : `<outil>-google-gemini.zip`.

Les étapes détaillées sont dans le guide de chaque assistant :

1. [Claude](anthropic-claude.md)
2. [ChatGPT](openai-chatgpt.md)
3. [Microsoft Copilot](microsoft-copilot.md)
4. [Google Gemini](google-gemini.md)

## Conseils

1. Ne décompressez pas les fichiers `.plugin` et `.zip` avant de les
   téléverser, sauf si le guide de votre assistant le demande (c'est le cas
   des fichiers `-connaissances.zip`).
2. Ne renommez pas les fichiers.
3. Installez les fichiers d'une seule version à la fois, pour que tous vos
   outils soient à jour ensemble.

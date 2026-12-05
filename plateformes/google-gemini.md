# Installer les outils dans Google Gemini

Ce guide explique comment ajouter les outils d'Apprentissages Scolaires Québec
et d'Apprentissages Collégiaux Québec à Gemini, l'assistant de Google. Aucune
connaissance technique n'est nécessaire. Comptez environ 10 minutes.

## Avant de commencer

1. Il faut un compte Google et **avoir 18 ans ou plus**. Google réserve les
   « compétences » (skills) aux adultes.
2. Pour un élève du primaire ou du secondaire, c'est donc un parent qui
   installe les outils dans son propre compte, puis qui accompagne l'enfant
   pendant qu'il étudie.
3. Chaque outil est une « compétence » : un ensemble d'instructions que Gemini
   suit pour aider l'élève. Il y a un fichier par outil.
4. L'installation se fait sur le site
   [gemini.google.com](https://gemini.google.com), à l'ordinateur. Les outils
   fonctionnent ensuite aussi dans l'application mobile Gemini.

## Étape 1 : télécharger les fichiers

1. Ouvrez la [page des versions du projet](https://github.com/SimonLuckenuik/apprentissages-scolaires-quebec/releases).
2. Choisissez la version la plus récente, marquée **Latest**. Dans sa
   section « Assets », téléchargez les fichiers qui finissent par
   `-google-gemini.zip`, par exemple :
   1. pour le primaire et le secondaire : `scolaire-guide-demarrage-google-gemini.zip`
      (à installer en premier), puis `scolaire-tuteur-socratique-google-gemini.zip`;
   2. pour le cégep : `collegial-guide-demarrage-google-gemini.zip`, puis les
      autres selon les cours.
3. Ne décompressez pas les fichiers.

La liste des outils est dans le [README](../README.md).

## Étape 2 : ajouter chaque compétence

1. Allez sur [gemini.google.com](https://gemini.google.com) et connectez-vous.
2. Dans la barre de gauche, cliquez sur **Personnaliser** (Customize). Si vous
   ne le voyez pas, cliquez d'abord sur **Plus** (More).
3. En haut de la page, cliquez sur **Compétences** (Skills).
4. Cliquez sur **Créer** (Create), puis **Importer** (Upload).
5. Sélectionnez un des fichiers ZIP téléchargés, puis cliquez sur **Ouvrir**
   (Open).
6. Vérifiez la compétence, puis cliquez sur **Créer** (Create) en haut de la
   page.
7. Recommencez pour chaque fichier.

## Étape 3 : essayer

Ouvrez une nouvelle discussion et écrivez :

> Comment utiliser Apprentissages Scolaires Québec?

Pour le cégep, écrivez plutôt :

> Comment utiliser Apprentissages Collégiaux Québec?

Gemini présente les outils et demande le niveau scolaire, ou le programme et
le cours.

## En cas de problème

1. **Je ne vois pas Compétences.** Votre compte n'y a peut-être pas encore
   accès, ou n'a pas 18 ans. Les comptes scolaires peuvent aussi être limités
   par l'administrateur.
2. **L'importation échoue.** Vérifiez que vous envoyez le fichier
   `-google-gemini.zip` tel quel, sans l'avoir décompressé ni renommé.
3. **Gemini ne semble pas utiliser l'outil.** Écrivez une phrase proche de
   celles du guide de chaque outil, ou demandez directement d'utiliser la
   compétence par son nom.

Les menus de Gemini changent souvent. Aide officielle de Google :
[Créer et gérer des compétences pour les applications Gemini](https://support.google.com/gemini/answer/17094296?hl=fr).

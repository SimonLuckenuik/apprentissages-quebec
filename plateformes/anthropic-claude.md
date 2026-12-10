# Installer les outils dans Claude

Ce guide explique comment ajouter les outils d'Apprentissages Québec à
Claude, l'assistant d'Anthropic. Les deux collections couvrent le primaire,
le secondaire et le cégep. Aucune connaissance technique n'est nécessaire.
Comptez environ 10 minutes.

## Avant de commencer

1. Il vous faut un compte Claude (claude.ai ou l'application Claude). Les
   outils fonctionnent avec les forfaits gratuits et payants.
2. Chaque outil est un « skill » : un ensemble d'instructions que Claude suit
   pour aider votre enfant. Il y a un fichier par skill.
3. Deux façons d'installer :
   1. **Avec un forfait payant** (Pro, Max, Team, Enterprise) : un seul
      fichier « plugin » installe toute la collection. Suivez la section
      « Option rapide : installer la collection entière ».
   2. **Avec tous les forfaits, y compris le gratuit** : un fichier par
      skill. Suivez les étapes 1 à 4.

Le guide [Les fichiers des versions](fichiers-des-versions.md) explique
chaque fichier.

## Option rapide : installer la collection entière

1. Ouvrez la [page des versions du projet](https://github.com/SimonLuckenuik/apprentissages-quebec/releases).
2. Choisissez la version marquée **Latest**. Dans sa section « Assets »,
   téléchargez :
   1. `apprentissages-scolaires-quebec.plugin` (primaire et secondaire);
   2. ou `apprentissages-collegiaux-quebec.plugin` (cégep).
3. Dans Claude, ouvrez **Personnaliser** (Customize), puis l'onglet
   **Plugins**.
4. Choisissez l'option pour téléverser un plugin et sélectionnez le fichier
   `.plugin`, sans le décompresser ni le renommer.
5. Passez à l'étape 4 pour essayer.

Les noms des menus peuvent changer un peu selon la version de Claude. Aide
officielle d'Anthropic : [Use plugins in Claude](https://support.claude.com/en/articles/13837440-use-plugins-in-claude).

## Étape 1 : télécharger les fichiers

1. Ouvrez la [page des versions du projet](https://github.com/SimonLuckenuik/apprentissages-quebec/releases).
2. Choisissez la version la plus récente, marquée **Latest**. Dans sa
   section « Assets », téléchargez les
   fichiers dont le nom n'a pas de suffixe, par exemple :
   1. le guide de démarrage, à installer en premier :
      `scolaire-guide-demarrage.zip` (primaire et secondaire) ou
      `collegial-guide-demarrage.zip` (cégep);
   2. `scolaire-tuteur-socratique.zip` ou `collegial-tuteur-socratique.zip`;
   3. les autres selon vos besoins (voir la liste dans le
      [README](../README.md)).
3. Ne décompressez pas les fichiers. Claude les veut en format ZIP.

Les fichiers qui finissent par `-microsoft-copilot.zip`,
`-google-gemini.zip` ou `-connaissances.zip` servent à d'autres plateformes.
Ignorez-les ici. Les fichiers `.plugin` servent à l'option rapide.

## Étape 2 : activer la création de fichiers

Les skills ont besoin de cette option.

1. Dans Claude, ouvrez les **Paramètres** (Settings).
2. Allez dans **Capacités** (Capabilities).
3. Activez l'option **Créer et modifier des fichiers** (Create and edit
   files). Elle s'appelle parfois **Exécution de code et création de
   fichiers** (Code execution and file creation).

Si vous utilisez un compte d'école ou d'entreprise (forfait Team ou
Enterprise), c'est l'administrateur qui active cette option. Demandez-lui.

## Étape 3 : ajouter chaque skill

1. Ouvrez **Personnaliser** (Customize), puis **Skills**.
2. Cliquez sur **+**, puis **Créer un skill** (Create skill).
3. Choisissez **Téléverser un skill** (Upload a skill).
4. Sélectionnez un des fichiers ZIP téléchargés.
5. Recommencez pour chaque fichier.

Les noms des menus peuvent changer un peu selon la version de Claude.

## Étape 4 : essayer

Ouvrez une nouvelle conversation et écrivez :

> Comment utiliser Apprentissages Scolaires Québec?

Pour le cégep, écrivez plutôt « Comment utiliser Apprentissages Collégiaux
Québec? ».

Claude présente les outils et demande le niveau scolaire de l'élève. Votre
enfant peut ensuite envoyer une photo de ses pages et commencer à étudier.

## En cas de problème

1. **Je ne vois pas la section Skills.** L'option de l'étape 2 n'est
   probablement pas activée.
2. **Le téléversement ne fonctionne pas.** Vérifiez que vous envoyez bien le
   fichier ZIP tel quel, sans l'avoir décompressé ni renommé.
3. **Claude ne semble pas utiliser l'outil.** Écrivez une phrase proche de
   celles du guide de chaque skill, par exemple « Aide-moi à étudier pour mon
   examen de sciences ».

Aide officielle d'Anthropic : [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

## Pour les personnes qui utilisent Claude Code

Claude Code peut installer tous les outils d'un coup. Voir
[CONTRIBUER.md](../CONTRIBUER.md), section « Installer avec Claude Code ».

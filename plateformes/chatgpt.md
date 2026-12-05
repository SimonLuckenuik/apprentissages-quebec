# Installer dans ChatGPT

Préparer les paquets : `pwsh scripts/build.ps1` (résultat dans `dist/`).

## Option 1 : Skills (forfaits Business, Enterprise, Edu, Healthcare)

Les Skills de ChatGPT suivent le même format ouvert `SKILL.md` que Claude.

1. Dans la barre latérale, ouvrir Plugins, puis l'onglet Skills.
2. Ajouter, puis Téléverser depuis l'ordinateur.
3. Choisir `dist/tuteur-socratique.zip` (le dossier complet, pour inclure
   `references/`).
4. Attendre la fin de l'analyse automatique du fichier.

Dans un espace de travail, un administrateur doit avoir activé les Skills et le
téléversement de Skills.

## Option 2 : GPT personnalisé (tous les forfaits payants)

1. Explorer les GPT, puis Créer, onglet Configurer.
2. Nom : Tuteur socratique (Québec).
3. Instructions : coller le contenu de
   `dist/tuteur-socratique-connaissances/INSTRUCTIONS-a-coller.md`
   (moins de 8 000 caractères).
4. Connaissances : téléverser `SKILL.md` et `ressources-quebecoises.md` du même
   dossier.
5. Fonctionnalités : activer la recherche web (pour Québec.ca et Alloprof).
   L'analyse d'images est incluse.

Les menus de ChatGPT changent souvent : vérifier l'article d'aide
« Skills in ChatGPT » (help.openai.com) en cas de doute.

# Installer dans Microsoft Copilot

Préparer les paquets : `pwsh scripts/build.ps1` (résultat dans `dist/`).

Les agents personnalisés exigent Microsoft 365 Copilot (compte scolaire ou de
travail). L'application Copilot grand public ne permet pas d'ajouter des
instructions ou des skills de cette façon.

## Option 1 : agent avec skill (Agent Builder, en préversion)

Les skills dans Agent Builder sont en préversion (programme Frontier) au moment
d'écrire ces lignes.

1. Dans Microsoft 365 Copilot, créer un agent avec Agent Builder.
2. Instructions de l'agent : coller
   `dist/tuteur-socratique-connaissances/INSTRUCTIONS-a-coller.md`
   (moins de 8 000 caractères).
3. Section Skills : téléverser `dist/tuteur-socratique-microsoft-copilot.zip`
   (`SKILL.md` à la racine du ZIP, corps de moins de 20 000 caractères).
4. Activer la recherche web pour Québec.ca et Alloprof.

## Option 2 : agent sans skill

1. Créer l'agent avec Agent Builder.
2. Instructions : coller `INSTRUCTIONS-a-coller.md`.
3. Connaissances : téléverser `SKILL.md` et `ressources-quebecoises.md` du
   dossier `dist/tuteur-socratique-connaissances/`.
4. Activer la recherche web.

Référence : « Skills in declarative agents » sur learn.microsoft.com.

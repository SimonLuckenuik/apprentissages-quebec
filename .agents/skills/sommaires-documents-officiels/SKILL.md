---
name: sommaires-documents-officiels
description: "Skill de dépôt pour les contributeurs d'Apprentissages Québec (Claude Code et Codex), non distribué. Télécharge les PDF officiels cités dans les dossiers partage/ des plugins (PFEQ, PDA, cadres d'évaluation, guides et documents d'information des épreuves ministérielles, devis du collégial, épreuve uniforme de français), en extrait le texte et rédige un sommaire détaillé en ses mots, par type de document et par niveau, sans reproduire les documents. Déclencheurs : « télécharge les documents officiels », « fais le sommaire de la PDA de mathématique », « résume le devis 200.B1 », « vérifie les fichiers partage avec les documents du Ministère », « mets à jour les sommaires des documents officiels »."
---

# Sommaires des documents officiels

Ce skill sert seulement dans ce dépôt. Il n'est dans aucun plugin.

1. Lis `docs/procedure-documents-officiels.md` en entier avant d'agir, et
   suis-le étape par étape.
   Pour les sources supplémentaires, utilise les tableaux de
   `documents-officiels/urls-supplementaires.md`.
2. Lis aussi `AGENTS.md`, sections 5 et 10 : règles de rédaction et droit
   d'auteur.
3. Règles qui ne changent jamais :
   1. les PDF et le texte extrait restent locaux (ignorés par git). Ne les
      ajoute jamais au dépôt. Écris les sommaires réécrits directement dans
      `plugins/<plugin>/partage/reperes/`;
   2. un sommaire est complet : il contient toute l'information utile du
      document, pour qu'on n'ait jamais à lire l'original. Il est écrit en
      tes mots; seuls les noms officiels courts restent tels quels. Citation
      rare, 15 mots au plus, avec la page;
   3. lance `python -I scripts/documents-officiels.py verifier <sommaire>`
      sur chaque sommaire et corrige tout passage signalé. Si le titre ou
      le chemin change, régénère l'index avec `pwsh scripts/generer-reperes.ps1`;
   4. ne recopie jamais une question, un sujet ou un extrait d'exemple. Ils
      sont importants : fais pour chacun une fiche détaillée (règle 8 de la
      section 5 de la procédure), assez précise pour créer un exemple
      équivalent et original sans voir l'original.
4. Un document à la fois. À la fin, donne à la personne :
   1. les sommaires rédigés et leur chemin;
   2. les écarts trouvés avec les fichiers du dépôt;
   3. les corrections proposées ou faites, et le résultat de
      `pwsh scripts/build.ps1`.
5. Ne fais pas de commit sans que la personne le demande.

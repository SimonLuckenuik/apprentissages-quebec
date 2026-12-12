# Répertoire Claude : soumission et revue du droit d'auteur

Ce document prépare la soumission des deux plugins au répertoire Claude
(portail [claude.ai/directory/manage](https://claude.ai/directory/manage)).
Règles de référence : [Publier dans le répertoire](https://claude.com/docs/directory/publish),
lues le 11 décembre 2026.

## 1. Conformité technique

1. Chaque plugin est soumis séparément : dépôt
   `SimonLuckenuik/apprentissages-quebec`, chemin `plugins/<plugin>`,
   branche `main`. Le répertoire lit seulement ce dossier.
2. Le dossier du plugin contient `README.md` (plus de 40 mots, fiche du
   répertoire), `LICENSE` (MIT) et `.claude-plugin/plugin.json` avec
   `version`, `displayName`, `license`, `icon`, `repository`,
   `documentationUrl`, `supportUrl` et `author` (nom et page GitHub). Le logo
   est `logo.svg` : bulle de question et livre ouvert, fond bleu pour le
   scolaire, vert pour le collégial. Pas de symbole officiel du Québec. `build.ps1` vérifie les deux
   fichiers et le numéro de version.
3. `claude plugin validate .` et `claude plugin validate plugins/<plugin>`
   passent sans avertissement.
4. Aucun hook, serveur MCP, script ni paquet : rien n'est exécuté, envoyé
   ou téléchargé. Aucune politique de confidentialité n'est donc exigée
   (politique, article 3.A).
5. Chaque version est publiée quand le numéro de `plugin.json` change
   (`CONTRIBUER.md`, section 9).

## 2. Réponses du formulaire

| Champ | Réponse |
| --- | --- |
| Lit ou conserve des données personnelles | Non. Le skill demande de ne pas répéter les renseignements visibles sur les photos. |
| Envoie des données à d'autres services | Non. |
| Durée de conservation | Aucune donnée conservée. |
| Destiné aux moins de 18 ans | `apprentissages-scolaires-quebec` : oui (6 à 17 ans, avec un adulte au primaire). `apprentissages-collegiaux-quebec` : non (17 ans et plus). |
| Courriel de contact | Celui du responsable, saisi seulement dans le formulaire. Ne le publie pas dans le dépôt. |
| Soutien et sécurité | [Problèmes du projet sur GitHub](https://github.com/SimonLuckenuik/apprentissages-quebec/issues), voir [SECURITY.md](../SECURITY.md) |
| Exemples d'utilisation (au moins trois) | Section « Exemples d'utilisation » du `README.md` de chaque plugin, cinq par plugin |
| Arrivée des nouvelles versions | Webhook de poussée GitHub |

Points d'attention pour la revue :

1. Public mineur : les skills refusent de faire les devoirs, ne posent aucun
   diagnostic et orientent vers Tel-jeunes, LigneParents ou le 811.
2. Domaine scolaire, hors des cas à haut risque de la politique (droit,
   santé, finance).

## 3. Revue du droit d'auteur, 11 décembre 2026

### 3.1 Méthode

1. Comparaison automatique, mot pour mot, des 264 fichiers Markdown de
   `plugins/` et de `docs/` avec les 447 textes sources extraits en local
   (`documents-officiels/texte/` : PFEQ, PDA, cadres d'évaluation, documents
   d'information, guides pour les parents, devis, épreuve uniforme,
   examens publics des cégeps et de l'Alberta, sources RÉCIT). Mesure : la
   plus longue suite de mots identiques, adresses web exclues, à partir de
   séquences de 10 mots.
2. Lecture des fiches d'examens et d'exercices publics.
3. Inventaire des fichiers des plugins : aucun PDF, image ni conversion de
   document officiel.

### 3.2 Résultats

1. Plus longue reprise : 44 mots, dans
   `reperes/secondaire/pda/pfeq-progression-apprentissages-culture-citoyennete-quebecoise-secondaire.md`.
   C'est la liste des noms de thèmes du programme de Culture et citoyenneté
   québécoise, une terminologie officielle.
2. Une seule autre reprise dépasse 20 mots (24 mots,
   `di-st-ats-4e-sec.md`) : un titre de concept répété du programme.
3. Toutes les autres reprises font 15 mots ou moins : noms de compétences,
   de critères, de cours ou d'articles de loi.
4. Fiches d'examens publics (John Abbott, Vanier, Dawson, Mérici,
   Saint-Laurent, Alberta) : au plus 15 mots repris. Chaque fiche décrit
   l'opération demandée et une variante originale, renvoie au PDF public et
   interdit de reprendre l'énoncé, les nombres ou les réponses.
5. Les licences connues des sources tierces sont notées dans
   [sources-exemples-examens.md](sources-exemples-examens.md).

### 3.3 Risques et décisions à prendre

1. **Sommaires des documents du gouvernement du Québec (risque principal).**
   La page « Droit d'auteur » du gouvernement interdit de reproduire ou
   d'adapter ses documents sans autorisation. Les sommaires de
   `partage/reperes/` ne reprennent pas le texte, mais ils sont « assez
   complets pour ne pas avoir à lire l'original » (AGENTS.md, section 10).
   Une revue du répertoire (politique, article 1.F) pourrait y voir une
   adaptation. Options :
   1.1. demander une autorisation écrite au Ministère et la consigner dans
        le dépôt (option la plus sûre);
   1.2. réduire les sommaires à des repères courts (notions, critères,
        structure) avec renvoi au document;
   1.3. soumettre tel quel et répondre à une éventuelle demande de
        modification.
2. **Fiches d'examens des cégeps et de l'Alberta.** Risque faible : elles
   décrivent la structure et proposent des variantes originales. Une
   description question par question reste une œuvre dérivée possible si
   l'auteur s'y oppose. Retirer une fiche sur demande de l'auteur.
3. **Portée de la licence MIT.** Elle couvre les textes du projet, pas les
   documents cités. Les `README.md` le précisent.
4. **Limite de la vérification.** La comparaison couvre seulement les
   sources dont le texte est extrait en local. Une fiche ajoutée sans
   extraction n'est pas vérifiée : relance la comparaison après chaque
   lot de fiches.

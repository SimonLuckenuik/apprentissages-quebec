# Organisation des documents du PFEQ sur Québec.ca

Guide pour l'agent ou la personne qui met à jour les fichiers
`plugins/apprentissages-scolaires-quebec/partage/pfeq/`. Ces fichiers sont
maintenus à la main : ce document explique où trouver l'information et comment
la reporter.

Observations faites le 5 décembre 2026. Le site change : vérifie toujours sur
place.

## 1. Pages du Programme de formation

Adresse de base, notée `<PFE>` :
[Programmes, formations et évaluation](https://www.quebec.ca/education/prescolaire-primaire-et-secondaire/programmes-formations-evaluation).

1. Page d'entrée du PFEQ : `<PFE>/programme-formation-ecole-quebecoise`
2. Page d'un ordre d'enseignement :
   1. `<PFE>/programme-formation-ecole-quebecoise/primaire`
   2. `<PFE>/programme-formation-ecole-quebecoise/secondaire`

   Chaque page liste les disciplines par domaine (langues; mathématique,
   science et technologie; univers social; arts; développement de la
   personne). Elle donne aussi des documents généraux (présentation du PFEQ,
   compétences transversales, domaines généraux de formation), qui ne sont
   pas repris dans nos fichiers.
3. Page d'une discipline :
   `<PFE>/programme-formation-ecole-quebecoise/<primaire|secondaire>/<discipline>`

   Le nom `<discipline>` est en minuscules, sans accents ni articles, avec des
   tirets (ex. `mathematique`, `histoire-quebec-canada`). C'est ce nom qui
   sert de nom de fichier dans `partage/pfeq/`.

## 2. Contenu d'une page de discipline

Une page de discipline regroupe des liens vers des PDF, en général dans cet
ordre : programme d'études, progression des apprentissages, cadre
d'évaluation, puis ressources pédagogiques et formations pour le personnel
enseignant.

Les PDF sont hébergés sur `https://cdn-contenu.quebec.ca/cdn-contenu/education/`.
Le dossier indique le type de document (`<niveau>` vaut `primaire` ou
`secondaire`) :

| Dossier sur `cdn-contenu.quebec.ca` | Type | Repris dans nos fichiers |
| --- | --- | --- |
| `pfeq/<niveau>/programmes/` | Programme d'études | Oui |
| `pfeq/<niveau>/progressions-apprentissages/` | Progression des apprentissages | Oui |
| `pfeq/cadres-evaluation/<niveau>/francais/` | Cadre d'évaluation (en français) | Oui |
| `pfeq/cadres-evaluation/<niveau>/anglais/` | Cadre d'évaluation (en anglais) | Non |
| `pfeq/formations/` | Formations et outils pour le personnel | Non |
| `pfeq/ressources-pedagogiques/` | Ressources pédagogiques générales | Non |
| `pfeq/primaire/` ou `pfeq/secondaire/` (racine) | Échelles de niveaux de compétence, documents divers | Non |

Particularités observées :

1. Certaines disciplines ont plusieurs programmes : par cycle (anglais,
   langue seconde, au primaire), par séquence (mathématique, 2e cycle du
   secondaire) ou par cycle du secondaire.
2. Des documents complémentaires se trouvent dans le dossier des programmes
   (feuillets pour les parents ou le personnel enseignant, précisions des
   apprentissages, versions en espagnol). Ils sont repris comme « Document
   complémentaire ».
3. Les noms de fichiers ne sont pas toujours réguliers (ex. une coquille dans
   `PFEQ-cadre-evaluatioon-arts-plastiques-primaire.pdf`). Copie toujours le
   lien exact de la page, ne le reconstruis pas.

## 3. Disciplines retenues

Toutes les disciplines du primaire et du secondaire, sauf celles qui ne
visent pas les élèves des écoles francophones :

1. Anglais, langue d'enseignement (English Language Arts);
2. Français, langue seconde;
3. Intégration linguistique, scolaire et sociale (classes d'accueil).

L'éducation préscolaire n'est pas retenue (le projet commence en 1re année).

## 4. Format d'un fichier de discipline

```
# <Nom de la discipline> : documents du PFEQ

<Paragraphe d'introduction, identique dans tous les fichiers>

## Primaire

[Page de la discipline](<adresse de la page>)

- [Programme d'études](<lien du PDF>)
- [Progression des apprentissages](<lien du PDF>)
- [Cadre d'évaluation des apprentissages](<lien du PDF>)

## Secondaire

(même structure)
```

1. Une section par ordre d'enseignement où la discipline existe.
2. Ordre des lignes : programme, progression, cadre, documents
   complémentaires.
3. Si un type a plusieurs documents, précise entre parenthèses (ex.
   « Programme d'études (Programme d'études du 2e cycle) »).
4. Chaque lien utilise la syntaxe Markdown `[texte](adresse)`, après avoir
   vérifié que l'adresse répond.
5. Pas de tiret cadratin ni demi-cadratin : remplace-les par un deux-points.
6. Après une mise à jour, change la date « Liens vérifiés le » dans
   `partage/pfeq/index.md`, et ajoute ou retire la ligne de la discipline
   dans son tableau, avec un lien relatif vers le fichier
   (ex. `[mathematique.md](mathematique.md)`).

## 5. Mettre à jour les fichiers

À faire au moins une fois par année, avant la rentrée, et quand le Ministère
annonce un nouveau programme (ex. Culture et citoyenneté québécoise, nouveau
programme de français).

1. Ouvre les pages primaire et secondaire et compare la liste des disciplines
   avec le tableau de `partage/pfeq/index.md`.
2. Pour chaque discipline, ouvre sa page et compare les liens des programmes,
   progressions et cadres avec son fichier.
3. Vérifie que chaque lien répond. Exemple en PowerShell, depuis la racine
   du dépôt :

   ```powershell
   Select-String -Path plugins/*/partage/pfeq/*.md -Pattern 'https://[^\s)]+' -AllMatches |
     ForEach-Object { $_.Matches.Value } | Sort-Object -Unique |
     ForEach-Object { try { $null = Invoke-WebRequest $_ -Method Head; "OK  $_" } catch { "ERR $_" } }
   ```

4. Lance `pwsh scripts/build.ps1`, puis valide les changements.

## 6. Autres pages utiles du Ministère

Les adresses détaillées sont dans `partage/ressources-quebecoises.md`.

1. Épreuves ministérielles : pages « À propos », « Horaire » et « Documents
   préparatoires », sous `<PFE>/epreuves-ministerielles-evaluation-apprentissages/`.
2. Guides à l'intention des parents et documents d'information des épreuves :
   PDF sous `cdn-contenu.quebec.ca/cdn-contenu/education/evaluation-epreuves-ministerielles/`.
3. [Droit d'auteur](https://www.quebec.ca/droit-auteur). La reproduction ou
   l'adaptation des contenus exige une autorisation préalable (voir
   AGENTS.md).
4. Anciennes versions des documents : BAnQ, `collections.banq.qc.ca`.

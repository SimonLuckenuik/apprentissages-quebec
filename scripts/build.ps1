# Vérifie chaque skill de chaque plugin et construit les paquets autonomes pour
# Claude.ai, ChatGPT, Microsoft 365 Copilot et Google Gemini, ainsi qu'un
# fichier .plugin par plugin pour l'import manuel dans Claude. Voir CONTRIBUER.md.
#
# Dans le dépôt (et dans Claude Code), les références communes restent au
# niveau du plugin, dans partage/, et les skills les citent par
# « ../../partage/<fichier>.md ». Un paquet autonome ne contient qu'un skill :
# le script y copie les références communes dans references/ et réécrit les
# chemins de SKILL.md en conséquence.
#
# Usage : pwsh scripts/build.ps1 [-Version X.Y.Z]
# Résultat : dossier dist/ (ignoré par git).
#
# -Version : numéro écrit dans le plugin.json des paquets .plugin. Le workflow
# passe celui de VERSION, avec « -test » hors de main. Sans -Version, le
# script lit VERSION et ajoute « -local ». Le plugin.json du dépôt porte le
# numéro de VERSION, écrit par le hook pre-commit (voir CONTRIBUER.md,
# section 9).

param([string]$Version)

$ErrorActionPreference = 'Stop'
$racine = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $racine 'dist'
$travail = Join-Path $dist '.travail'
$dossierModeles = Join-Path $PSScriptRoot 'instructions-courtes'
$readmePrincipal = Get-Content -Raw -Encoding utf8 (Join-Path $racine 'README.md')
$utf8 = [System.Text.UTF8Encoding]::new($false)

$LIMITE_SKILL = 20000        # Microsoft 365 Copilot : corps de SKILL.md
$LIMITE_INSTRUCTIONS = 8000  # GPT personnalisé et agent Copilot : instructions
$LIMITE_NOM = 64             # format Agent Skills : longueur du nom
$LIMITE_DESCRIPTION = 1024   # format Agent Skills : longueur de la description
$PREFIXE_PARTAGE = '../../partage/'

if (-not $Version) {
    $Version = (Get-Content -Raw (Join-Path $racine 'VERSION')).Trim() + '-local'
}
$Version = $Version.TrimStart('v')
if ($Version -notmatch '^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?$') {
    Write-Host "ERREUR : version « $Version » invalide (attendu X.Y.Z)" -ForegroundColor Red
    exit 1
}

# Les manifestes portent le numéro de VERSION. Hors de GitHub Actions, on
# rappelle d'activer le hook qui l'incrémente.
& (Join-Path $PSScriptRoot 'incrementer-version.ps1') -Verifier
if ($LASTEXITCODE -ne 0) { exit 1 }
if (-not $env:GITHUB_ACTIONS -and (git -C $racine config core.hooksPath) -ne '.githooks') {
    Write-Host "AVERTISSEMENT : hook pre-commit inactif. Lance : git config core.hooksPath .githooks" -ForegroundColor Yellow
}

# Un plugin par ordre d'enseignement. Préfixe : début obligatoire du nom de
# chaque skill (voir AGENTS.md). Section : titre obligatoire dans chaque SKILL.md.
# Le guide de démarrage s'appelle <préfixe>-guide-demarrage. Le modèle
# d'instructions courtes est scripts/instructions-courtes/<préfixe>.md.
$PLUGINS = @{
    'apprentissages-scolaires-quebec'  = @{ Prefixe = 'scolaire';  Section = '## Avant de commencer : le niveau scolaire' }
    'apprentissages-collegiaux-quebec' = @{ Prefixe = 'collegial'; Section = '## Avant de commencer : le programme et le cours' }
}
$nomsVus = @{}

# Tiret demi-cadratin (U+2013) et tiret cadratin (U+2014), interdits dans les textes
$tirets = '[' + [char]0x2013 + [char]0x2014 + ']'

$erreurs = @()

function Get-Corps([string]$texte) {
    $parties = $texte -split '(?m)^---\s*$', 3
    if ($parties.Count -lt 3) { return $null }
    return $parties[2]
}

function Get-Champ([string]$texte, [string]$champ) {
    if ($texte -match "(?m)^${champ}:\s*`"?(.*?)`"?\s*$") { return $Matches[1] }
    return ''
}

function Write-Texte([string]$chemin, [string]$contenu) {
    [System.IO.File]::WriteAllText($chemin, $contenu, $utf8)
}

function Test-Texte([string]$chemin, [string]$etiquette) {
    $contenu = Get-Content -Raw -Encoding utf8 $chemin
    if ($contenu -match $tirets) {
        $script:erreurs += "${etiquette} : contient un tiret demi-cadratin ou cadratin"
    }
    # Adresse web nue : hors blocs de code, code en ligne et syntaxe [texte](adresse)
    $sansCode = $contenu -replace '(?ms)^```.*?^```', '' -replace '`[^`]*`', '' -replace '\]\([^)]*\)', ']'
    if ($sansCode -match 'https?://\S+') {
        $script:erreurs += "${etiquette} : adresse sans syntaxe de lien ($($Matches[0]))"
    }
}

if (Test-Path $dist) { Remove-Item -Recurse -Force $dist -Confirm:$false }
New-Item -ItemType Directory -Force $travail | Out-Null
$reperesConnaissances = Join-Path $travail 'reperes-connaissances'
& (Join-Path $PSScriptRoot 'generer-reperes.ps1') -Verifier -Connaissances $reperesConnaissances

foreach ($f in Get-ChildItem -File $racine -Filter *.md) { Test-Texte $f.FullName $f.Name }
foreach ($dossierDoc in 'docs', 'plateformes') {
    $d = Join-Path $racine $dossierDoc
    if (Test-Path $d) {
        foreach ($f in Get-ChildItem -Recurse -File $d -Filter *.md) { Test-Texte $f.FullName "$dossierDoc/$($f.Name)" }
    }
}

# Skills de dépôt (non distribués) : la même copie pour Claude Code
# (.claude/skills) et pour Codex (.agents/skills). Voir AGENTS.md.
$skillsClaude = Join-Path $racine '.claude/skills'
$skillsCodex = Join-Path $racine '.agents/skills'
$nomsDepot = @(
    foreach ($d in $skillsClaude, $skillsCodex) {
        if (Test-Path $d) { Get-ChildItem -Directory $d | ForEach-Object Name }
    }
) | Sort-Object -Unique
foreach ($nom in $nomsDepot) {
    $copies = @($skillsClaude, $skillsCodex | ForEach-Object { Join-Path $_ "$nom/SKILL.md" })
    $absentes = @($copies | Where-Object { -not (Test-Path $_) })
    if ($absentes.Count -gt 0) {
        $erreurs += "skill de dépôt ${nom} : SKILL.md absent de $($absentes -join ', ')"
        continue
    }
    Test-Texte $copies[0] ".claude/skills/$nom/SKILL.md"
    if ((Get-Content -Raw -Encoding utf8 $copies[0]) -cne (Get-Content -Raw -Encoding utf8 $copies[1])) {
        $erreurs += "skill de dépôt ${nom} : les copies de .claude/skills et de .agents/skills diffèrent"
    }
}

foreach ($plugin in Get-ChildItem -Directory (Join-Path $racine 'plugins')) {
    $config = $PLUGINS[$plugin.Name]
    if (-not $config) {
        $erreurs += "$($plugin.Name) : plugin absent du tableau `$PLUGINS de build.ps1"
        continue
    }
    $prefixe = $config.Prefixe
    $GUIDE = "$prefixe-guide-demarrage"
    $modele = Join-Path $dossierModeles "$prefixe.md"
    if (-not (Test-Path $modele)) {
        $erreurs += "$($plugin.Name) : modèle scripts/instructions-courtes/$prefixe.md introuvable"
        continue
    }
    Test-Texte $modele "scripts/instructions-courtes/$prefixe.md"

    # Répertoire Claude : README.md d'au moins 40 mots hors du code, qui sert
    # de description de la fiche, et LICENSE dans le dossier du plugin.
    $readmePlugin = Join-Path $plugin.FullName 'README.md'
    if (Test-Path $readmePlugin) {
        Test-Texte $readmePlugin "$($plugin.Name)/README.md"
        $texteReadme = [regex]::Replace((Get-Content -Raw -Encoding utf8 $readmePlugin), '(?s)```.*?```', '')
        $mots = @($texteReadme -split '\s+' | Where-Object { $_ -match '\w' }).Count
        if ($mots -lt 40) {
            $erreurs += "$($plugin.Name) : README.md de $mots mots (minimum 40 hors du code)"
        }
    } else {
        $erreurs += "$($plugin.Name) : README.md manquant dans le dossier du plugin"
    }
    if (-not (Test-Path (Join-Path $plugin.FullName 'LICENSE'))) {
        $erreurs += "$($plugin.Name) : LICENSE manquant dans le dossier du plugin"
    }
    # Logo de la fiche du répertoire : champ icon, fichier dans le plugin.
    $icone = (Get-Content -Raw -Encoding utf8 (Join-Path $plugin.FullName '.claude-plugin/plugin.json') | ConvertFrom-Json).icon
    if (-not $icone -or -not (Test-Path (Join-Path $plugin.FullName $icone))) {
        $erreurs += "$($plugin.Name) : champ icon absent de plugin.json ou fichier « $icone » introuvable"
    }

    $skills =@(Get-ChildItem -Directory (Join-Path $plugin.FullName 'skills'))
    $partage = Join-Path $plugin.FullName 'partage'
    $aPartage = Test-Path $partage

    if ($aPartage) {
        foreach ($f in Get-ChildItem -Recurse -File $partage -Filter *.md) {
            Test-Texte $f.FullName "partage/$($f.Name)"
        }
    }

    # Documents officiels (pfeq/, programmes/) : chaque sous-dossier de partage/
    # qui a un index.md est réuni en un seul fichier <dossier>.md pour les
    # paquets de connaissances (les GPT personnalisés limitent le nombre de
    # fichiers).
    $reunis = @{}
    if ($aPartage) {
        foreach ($dossierDocs in Get-ChildItem -Directory $partage) {
            $index = Join-Path $dossierDocs.FullName 'index.md'
            if (-not (Test-Path $index)) { continue }
            $morceaux = @(Get-Content -Raw -Encoding utf8 $index)
            foreach ($f in Get-ChildItem -File $dossierDocs.FullName -Filter *.md | Where-Object Name -ne 'index.md' | Sort-Object Name) {
                $morceaux += (Get-Content -Raw -Encoding utf8 $f.FullName) -replace '(?m)^(#+) ', '#$1 '
            }
            # Dans le fichier réuni, les liens relatifs entre fichiers du dossier
            # n'existent plus : on les remplace par un renvoi dans le même fichier.
            # Ordre important : les fichiers de partage/ (../x.md) gardent leur
            # lien, car ils sont des fichiers distincts dans le paquet.
            $reuni = ($morceaux -join "`n").
                Replace("lis`nd'abord [index.md](index.md), dans le même dossier.", "lis`nd'abord le début de ce fichier.")
            $reuni = [regex]::Replace($reuni, '\[([a-z0-9-]+)\.md\]\(\1\.md\)', 'plus bas dans ce fichier')
            $reuni = [regex]::Replace($reuni, '\]\(\.\./([a-z0-9-]+\.md)\)', '](${1})')
            if ($reuni -match '\]\((?!https?://)(?![a-z0-9-]+\.md\))[^)]*\)') {
                $erreurs += "$($dossierDocs.Name).md réuni : lien relatif non converti ($($Matches[0]))"
            }
            $reunis[$dossierDocs.Name] = $reuni
        }
    }

    # 1. Le guide de démarrage doit présenter chaque skill du plugin
    $dossierGuide = $skills | Where-Object Name -eq $GUIDE
    if ($dossierGuide) {
        $texteGuide = Get-Content -Raw -Encoding utf8 (Join-Path $dossierGuide.FullName 'SKILL.md')
        foreach ($s in $skills) {
            if ($texteGuide -notmatch "\|\s*``$([regex]::Escape($s.Name))``\s*\|") {
                $erreurs += "${GUIDE} : le skill $($s.Name) manque au catalogue"
            }
        }
        foreach ($m in [regex]::Matches($texteGuide, '(?m)^\|\s*`([a-z0-9-]+)`\s*\|')) {
            if (-not ($skills | Where-Object Name -eq $m.Groups[1].Value)) {
                $erreurs += "${GUIDE} : le catalogue cite $($m.Groups[1].Value), qui n'existe pas"
            }
        }
    } else {
        $erreurs += "$($plugin.Name) : skill $GUIDE introuvable"
    }

    foreach ($dossier in $skills) {
        $nom = $dossier.Name
        $fichier = Join-Path $dossier.FullName 'SKILL.md'
        if (-not (Test-Path $fichier)) {
            $erreurs += "${nom} : SKILL.md introuvable"
            continue
        }
        $texte = Get-Content -Raw -Encoding utf8 $fichier

        # 2. Vérifications du skill
        if (-not $nom.StartsWith("$prefixe-")) {
            $erreurs += "${nom} : le nom doit commencer par « $prefixe- » (plugin $($plugin.Name))"
        }
        if ($nom.Length -gt $LIMITE_NOM -or $nom -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$') {
            $erreurs += "${nom} : nom invalide (minuscules, chiffres et tirets, $LIMITE_NOM caractères au plus)"
        }
        if ($nomsVus.ContainsKey($nom)) {
            # Pas de paquet : il écraserait celui de l'autre plugin dans dist/
            $erreurs += "${nom} : nom déjà utilisé dans le plugin $($nomsVus[$nom])"
            continue
        }
        $nomsVus[$nom] = $plugin.Name
        if ((Get-Champ $texte 'name') -ne $nom) {
            $erreurs += "${nom} : le champ name ne correspond pas au nom du dossier"
        }
        $description = Get-Champ $texte 'description'
        if (-not $description) { $erreurs += "${nom} : description manquante" }
        elseif ($description.Length -gt $LIMITE_DESCRIPTION) {
            $erreurs += "${nom} : description de $($description.Length) caractères (limite $LIMITE_DESCRIPTION)"
        }
        $corps = Get-Corps $texte
        if ($null -eq $corps) {
            $erreurs += "${nom} : en-tête YAML introuvable"
            continue
        }
        if ($corps.Length -ge $LIMITE_SKILL) {
            $erreurs += "${nom} : corps de $($corps.Length) caractères (limite $LIMITE_SKILL)"
        }
        foreach ($ref in [regex]::Matches($texte, '`((?:\.\./\.\./partage|references)/[^`]+)`')) {
            if (-not (Test-Path (Join-Path $dossier.FullName $ref.Groups[1].Value))) {
                $erreurs += "${nom} : $($ref.Groups[1].Value) cité mais introuvable"
            }
        }
        if (-not $texte.Contains("${PREFIXE_PARTAGE}niveau-de-langage.md")) {
            $erreurs += "${nom} : doit citer ${PREFIXE_PARTAGE}niveau-de-langage.md"
        }
        if (-not $texte.Contains($config.Section)) {
            $erreurs += "${nom} : section « $($config.Section.Substring(3)) » manquante"
        }
        if (-not (Test-Path (Join-Path $dossier.FullName 'README.md'))) {
            $erreurs += "${nom} : README.md manquant"
        }
        if (-not $readmePrincipal.Contains("skills/$nom/README.md")) {
            $erreurs += "${nom} : le README principal ne renvoie pas à skills/$nom/README.md"
        }
        foreach ($f in Get-ChildItem -Recurse -File $dossier.FullName -Filter *.md) {
            Test-Texte $f.FullName "${nom}/$($f.Name)"
        }
        # Affichage dans Codex et ChatGPT : agents/openai.yaml avec un nom affiché
        $openai = Join-Path $dossier.FullName 'agents/openai.yaml'
        if (-not (Test-Path $openai)) {
            $erreurs += "${nom} : agents/openai.yaml manquant"
        } else {
            Test-Texte $openai "${nom}/agents/openai.yaml"
            $texteOpenai = Get-Content -Raw -Encoding utf8 $openai
            if ($texteOpenai -notmatch '(?m)^  display_name: "([^"]{1,64})"\s*$') {
                $erreurs += "${nom} : agents/openai.yaml sans display_name de 64 caractères au plus"
            }
        }

        # 3. Skill autonome : sans README, références communes dans references/
        $autonome = Join-Path $travail $nom
        Copy-Item -Recurse $dossier.FullName $autonome
        Remove-Item -Force (Join-Path $autonome 'README.md') -ErrorAction SilentlyContinue
        $refsAutonome = Join-Path $autonome 'references'
        if ($aPartage) {
            New-Item -ItemType Directory -Force $refsAutonome | Out-Null
            Copy-Item -Recurse (Join-Path $partage '*') $refsAutonome
        }
        $texteAutonome = $texte.Replace($PREFIXE_PARTAGE, 'references/')
        Write-Texte (Join-Path $autonome 'SKILL.md') $texteAutonome

        # 4. Paquet Claude.ai et ChatGPT : un dossier de premier niveau dans le ZIP
        Compress-Archive -Path $autonome -DestinationPath (Join-Path $dist "$nom.zip")

        # agents/openai.yaml ne sert qu'à Codex et à ChatGPT : retiré ensuite
        Remove-Item -Recurse -Force (Join-Path $autonome 'agents') -ErrorAction SilentlyContinue

        # 5. Paquet Microsoft 365 Copilot (Agent Builder) : SKILL.md à la racine du ZIP
        Compress-Archive -Path (Join-Path $autonome '*') `
            -DestinationPath (Join-Path $dist "$nom-microsoft-copilot.zip")

        # 5.1 Paquet Google Gemini (page Compétences) : même structure, SKILL.md
        # à la racine du ZIP, nom distinct pour guider le grand public
        Compress-Archive -Path (Join-Path $autonome '*') `
            -DestinationPath (Join-Path $dist "$nom-google-gemini.zip")

        # 6. Paquet de connaissances : GPT personnalisé ou agent Copilot sans skills
        $texteInstr = (Get-Content -Raw -Encoding utf8 $modele).
            Replace('{{NOM}}', $nom).Replace('{{DESCRIPTION}}', $description)
        if ($texteInstr.Length -ge $LIMITE_INSTRUCTIONS) {
            $erreurs += "${nom} : instructions de $($texteInstr.Length) caractères (limite $LIMITE_INSTRUCTIONS)"
        }
        $connaissances = Join-Path $dist "$nom-connaissances"
        New-Item -ItemType Directory -Force $connaissances | Out-Null
        $texteConnaissances = $texteAutonome
        foreach ($d in $reunis.Keys) {
            $texteConnaissances = [regex]::Replace($texteConnaissances, "references/$d/[a-z0-9-]+\.md", "$d.md")
        }
        $texteConnaissances = $texteConnaissances.Replace('references/', '')
        Write-Texte (Join-Path $connaissances 'SKILL.md') $texteConnaissances
        if (Test-Path $refsAutonome) {
            Get-ChildItem -File $refsAutonome | Copy-Item -Destination $connaissances
            $refsPropres = Join-Path $dossier.FullName 'references'
            if (Test-Path $refsPropres) { Get-ChildItem -Recurse -File $refsPropres | Copy-Item -Destination $connaissances }
        }
        foreach ($d in $reunis.Keys) { Write-Texte (Join-Path $connaissances "$d.md") $reunis[$d] }
        Copy-Item -Path (Join-Path $reperesConnaissances "$($plugin.Name)/*.md") -Destination $connaissances -Force
        Write-Texte (Join-Path $connaissances 'INSTRUCTIONS-a-coller.md') $texteInstr
        Compress-Archive -Path (Join-Path $connaissances '*') `
            -DestinationPath (Join-Path $dist "$nom-connaissances.zip")

        Write-Host ("{0,-55} corps {1,6} / {2}   instructions {3,5} / {4}" -f `
            "$($plugin.Name)/$nom", $corps.Length, $LIMITE_SKILL, $texteInstr.Length, $LIMITE_INSTRUCTIONS)
    }

    # 7. Paquet du plugin complet pour l'import manuel dans Claude (.plugin) :
    # une archive ZIP d'une copie du dossier du plugin, .claude-plugin/plugin.json
    # à la racine, avec le numéro de version ajouté. ZipFile garde les dossiers
    # commençant par un point, que Compress-Archive peut omettre sous Linux, et
    # accepte l'extension .plugin.
    $copiePlugin = Join-Path $travail "plugin-$($plugin.Name)"
    Copy-Item -Recurse $plugin.FullName $copiePlugin
    $manifeste = Join-Path $copiePlugin '.claude-plugin/plugin.json'
    $json = Get-Content -Raw -Encoding utf8 $manifeste | ConvertFrom-Json
    $json | Add-Member -Force -NotePropertyName version -NotePropertyValue $Version
    Write-Texte $manifeste (($json | ConvertTo-Json -Depth 10) + "`n")
    [System.IO.Compression.ZipFile]::CreateFromDirectory(
        $copiePlugin, (Join-Path $dist "$($plugin.Name).plugin"),
        [System.IO.Compression.CompressionLevel]::Optimal, $false)
}

Remove-Item -Recurse -Force $travail -Confirm:$false

if ($erreurs.Count -gt 0) {
    $erreurs | ForEach-Object { Write-Host "ERREUR : $_" -ForegroundColor Red }
    exit 1
}
Write-Host "Paquets créés dans $dist (version des .plugin : $Version)" -ForegroundColor Green

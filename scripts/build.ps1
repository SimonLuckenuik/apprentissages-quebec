# Vérifie chaque skill de chaque plugin et construit les paquets autonomes pour
# Claude.ai, ChatGPT et Microsoft 365 Copilot.
#
# Dans le dépôt (et dans Claude Code), les références communes restent au
# niveau du plugin, dans partage/, et les skills les citent par
# « ../../partage/<fichier>.md ». Un paquet autonome ne contient qu'un skill :
# le script y copie les références communes dans references/ et réécrit les
# chemins de SKILL.md en conséquence.
#
# Usage : pwsh scripts/build.ps1
# Résultat : dossier dist/ (ignoré par git).

$ErrorActionPreference = 'Stop'
$racine = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $racine 'dist'
$travail = Join-Path $dist '.travail'
$dossierInstructions = Join-Path $racine 'plateformes/instructions'
$modele = Join-Path $dossierInstructions 'modele.md'
$utf8 = [System.Text.UTF8Encoding]::new($false)

$LIMITE_SKILL = 20000        # Microsoft 365 Copilot : corps de SKILL.md
$LIMITE_INSTRUCTIONS = 8000  # GPT personnalisé et agent Copilot : instructions
$GUIDE = 'guide-demarrage'   # skill qui présente tous les autres
$PREFIXE_PARTAGE = '../../partage/'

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

if (Test-Path $dist) { Remove-Item -Recurse -Force $dist -Confirm:$false }
New-Item -ItemType Directory -Force $travail | Out-Null

foreach ($plugin in Get-ChildItem -Directory (Join-Path $racine 'plugins')) {
    $skills = @(Get-ChildItem -Directory (Join-Path $plugin.FullName 'skills'))
    $partage = Join-Path $plugin.FullName 'partage'
    $fichiersPartages = @()
    if (Test-Path $partage) { $fichiersPartages = @(Get-ChildItem -File $partage -Filter *.md) }

    foreach ($f in $fichiersPartages) {
        if ((Get-Content -Raw -Encoding utf8 $f.FullName) -match $tirets) {
            $erreurs += "partage/$($f.Name) : contient un tiret demi-cadratin ou cadratin"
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
        if ((Get-Champ $texte 'name') -ne $nom) {
            $erreurs += "${nom} : le champ name ne correspond pas au nom du dossier"
        }
        $description = Get-Champ $texte 'description'
        if (-not $description) { $erreurs += "${nom} : description manquante" }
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
        if (-not $texte.Contains('## Avant de commencer : le niveau scolaire')) {
            $erreurs += "${nom} : section « Avant de commencer : le niveau scolaire » manquante"
        }
        foreach ($f in Get-ChildItem -Recurse -File $dossier.FullName -Filter *.md) {
            if ((Get-Content -Raw -Encoding utf8 $f.FullName) -match $tirets) {
                $erreurs += "${nom}/$($f.Name) : contient un tiret demi-cadratin ou cadratin"
            }
        }

        # 3. Skill autonome : références communes copiées dans references/
        $autonome = Join-Path $travail $nom
        Copy-Item -Recurse $dossier.FullName $autonome
        $refsAutonome = Join-Path $autonome 'references'
        if ($fichiersPartages.Count -gt 0) {
            New-Item -ItemType Directory -Force $refsAutonome | Out-Null
            $fichiersPartages | Copy-Item -Destination $refsAutonome
        }
        $texteAutonome = $texte.Replace($PREFIXE_PARTAGE, 'references/')
        Write-Texte (Join-Path $autonome 'SKILL.md') $texteAutonome

        # 4. Paquet Claude.ai et ChatGPT : un dossier de premier niveau dans le ZIP
        Compress-Archive -Path $autonome -DestinationPath (Join-Path $dist "$nom.zip")

        # 5. Paquet Microsoft 365 Copilot (Agent Builder) : SKILL.md à la racine du ZIP
        Compress-Archive -Path (Join-Path $autonome '*') `
            -DestinationPath (Join-Path $dist "$nom-microsoft-copilot.zip")

        # 6. Paquet de connaissances : GPT personnalisé ou agent Copilot sans skills
        $propre = Join-Path $dossierInstructions "$nom.md"
        if (Test-Path $propre) {
            $texteInstr = Get-Content -Raw -Encoding utf8 $propre
        } else {
            $texteInstr = (Get-Content -Raw -Encoding utf8 $modele).
                Replace('{{NOM}}', $nom).Replace('{{DESCRIPTION}}', $description)
        }
        if ($texteInstr.Length -ge $LIMITE_INSTRUCTIONS) {
            $erreurs += "${nom} : instructions de $($texteInstr.Length) caractères (limite $LIMITE_INSTRUCTIONS)"
        }
        if ($texteInstr -match $tirets) {
            $erreurs += "${nom} : instructions avec un tiret demi-cadratin ou cadratin"
        }
        $connaissances = Join-Path $dist "$nom-connaissances"
        New-Item -ItemType Directory -Force $connaissances | Out-Null
        Write-Texte (Join-Path $connaissances 'SKILL.md') $texteAutonome.Replace('references/', '')
        if (Test-Path $refsAutonome) {
            Get-ChildItem -Recurse -File $refsAutonome | Copy-Item -Destination $connaissances
        }
        Write-Texte (Join-Path $connaissances 'INSTRUCTIONS-a-coller.md') $texteInstr
        Compress-Archive -Path (Join-Path $connaissances '*') `
            -DestinationPath (Join-Path $dist "$nom-connaissances.zip")

        Write-Host ("{0,-55} corps {1,6} / {2}   instructions {3,5} / {4}" -f `
            "$($plugin.Name)/$nom", $corps.Length, $LIMITE_SKILL, $texteInstr.Length, $LIMITE_INSTRUCTIONS)
    }
}

Remove-Item -Recurse -Force $travail -Confirm:$false

if ($erreurs.Count -gt 0) {
    $erreurs | ForEach-Object { Write-Host "ERREUR : $_" -ForegroundColor Red }
    exit 1
}
Write-Host "Paquets créés dans $dist" -ForegroundColor Green

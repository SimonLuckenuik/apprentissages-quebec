# Lancé par le hook .githooks/pre-commit avant chaque commit. Voir
# CONTRIBUER.md, section 9, et AGENTS.md, section 6.
#
# Le fichier VERSION contient X.Y.Z.
# 1. X et Y changent à la main, selon la règle d'AGENTS.md : on écrit X.Y (ou
#    X.Y.0) dans VERSION, dans le même commit. Z repart alors de 0.
# 2. Sinon, Z vaut celui du dernier commit (HEAD) plus 1.
# Le calcul part toujours de HEAD : relancer le hook sur le même commit donne
# le même numéro. Le script écrit ensuite le numéro dans le plugin.json de
# chaque plugin (Claude et Codex) et ajoute ces fichiers au commit.
#
# Usage : pwsh scripts/incrementer-version.ps1 [-Verifier]
# -Verifier : ne change rien; échoue si les manifestes ne portent pas le
# numéro de VERSION (utilisé par build.ps1).

param([switch]$Verifier)

$ErrorActionPreference = 'Stop'
$racine = Split-Path -Parent $PSScriptRoot
$fichierVersion = Join-Path $racine 'VERSION'
$utf8 = [System.Text.UTF8Encoding]::new($false)
$manifestes = @(
    Get-ChildItem -Directory (Join-Path $racine 'plugins') | ForEach-Object {
        foreach ($d in '.claude-plugin', '.codex-plugin') {
            $f = Join-Path $_.FullName "$d/plugin.json"
            if (Test-Path $f) { $f }
        }
    }
)

function Read-Version([string]$texte) {
    $t = "$texte".Trim()
    if ($t -match '^(\d+)\.(\d+)(?:\.(\d+))?$') {
        return @{ X = [int]$Matches[1]; Y = [int]$Matches[2]; Z = if ($Matches[3]) { [int]$Matches[3] } else { $null } }
    }
    return $null
}

$actuelle = Read-Version (Get-Content -Raw $fichierVersion)
if (-not $actuelle) {
    Write-Host "ERREUR : VERSION doit contenir X.Y.Z (ou X.Y pour changer de série)" -ForegroundColor Red
    exit 1
}

if ($Verifier) {
    if ($null -eq $actuelle.Z) {
        Write-Host "ERREUR : VERSION doit contenir X.Y.Z" -ForegroundColor Red
        exit 1
    }
    $attendu = "$($actuelle.X).$($actuelle.Y).$($actuelle.Z)"
    $fautes = @(foreach ($f in $manifestes) {
        $v = (Get-Content -Raw -Encoding utf8 $f | ConvertFrom-Json).version
        if ($v -ne $attendu) { "$($f.Substring($racine.Length + 1)) : version « $v », attendu « $attendu »" }
    })
    $fautes | ForEach-Object { Write-Host "ERREUR : $_" -ForegroundColor Red }
    exit ([int]($fautes.Count -gt 0))
}

# Numéro du dernier commit, s'il existe.
$texteHead = git -C $racine show HEAD:VERSION 2>$null
$precedente = if ($LASTEXITCODE -eq 0) { Read-Version ($texteHead -join "`n") } else { $null }

if (-not $precedente -or $precedente.X -ne $actuelle.X -or $precedente.Y -ne $actuelle.Y) {
    $z = 0
} elseif ($null -ne $precedente.Z) {
    $z = $precedente.Z + 1
} else {
    # Passage de l'ancien format X.Y : on garde le Z écrit à la main.
    $z = if ($null -ne $actuelle.Z) { $actuelle.Z } else { 0 }
}
$nouvelle = "$($actuelle.X).$($actuelle.Y).$z"

[System.IO.File]::WriteAllText($fichierVersion, "$nouvelle`n", $utf8)
foreach ($f in $manifestes) {
    $texte = Get-Content -Raw -Encoding utf8 $f
    if ($texte -match '(?m)^  "version": "[^"]*"') {
        $texte = $texte -replace '(?m)^  "version": "[^"]*"', "  `"version`": `"$nouvelle`""
    } else {
        # Ajout juste après le champ name, à la racine de l'objet.
        $texte = $texte -replace '(?m)^(  "name": "[^"]*",)$', "`$1`n  `"version`": `"$nouvelle`","
    }
    [System.IO.File]::WriteAllText($f, $texte, $utf8)
}

git -C $racine add -- $fichierVersion @manifestes
if ($LASTEXITCODE -ne 0) { exit 1 }
Write-Host "Version $nouvelle"

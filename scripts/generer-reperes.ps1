param([switch]$Verifier, [string]$Connaissances)

$ErrorActionPreference = 'Stop'
$racine = Split-Path -Parent $PSScriptRoot
$plugins = Join-Path $racine 'plugins'
$utf8 = [System.Text.UTF8Encoding]::new($false)
$niveauxParOrdre = [ordered]@{
    scolaires  = [ordered]@{ primaire = 'Primaire'; secondaire = 'Secondaire'; scolaire = 'Plusieurs niveaux scolaires' }
    collegiaux = [ordered]@{ collegial = 'Collégial' }
}
$liensLocaux = '\[(?<texte>[^\]]+)\]\((?!https?://)[a-z0-9./-]*?(?<id>[a-z0-9-]+)\.md(?:#[^)]*)?\)'
$sectionEntretien = '(?ms)^## Écarts (?:avec le dépôt|avec les fichiers du dépôt)[^\n]*\n.*?(?=^## |\z)'

function Lire-Markdown([string]$chemin) {
    [System.IO.File]::ReadAllText($chemin).Replace("`r`n", "`n")
}

function Lire-FichesDansOrdre([string]$dossier) {
    $fichesParChemin = [System.Collections.Generic.SortedDictionary[string, System.IO.FileInfo]]::new(
        [System.StringComparer]::Ordinal
    )
    foreach ($fichier in Get-ChildItem -LiteralPath $dossier -Recurse -File -Filter '*.md') {
        $cheminSansExtension = Join-Path $fichier.DirectoryName $fichier.BaseName
        $fichesParChemin.Add($cheminSansExtension, $fichier)
    }
    $fichesParChemin.Values
}

function Enregistrer-Repere([string]$chemin, [string]$contenu) {
    if ($Verifier) {
        if (-not (Test-Path -LiteralPath $chemin -PathType Leaf) -or
            (Lire-Markdown $chemin) -cne $contenu) {
            throw "Repère absent ou périmé : $chemin. Lance pwsh scripts/generer-reperes.ps1."
        }
    } else {
        New-Item -ItemType Directory -Force (Split-Path -Parent $chemin) | Out-Null
        [System.IO.File]::WriteAllText($chemin, $contenu, $utf8)
    }
}

foreach ($ordre in $niveauxParOrdre.Keys) {
    $niveaux = $niveauxParOrdre[$ordre]
    $nomPlugin = "apprentissages-$ordre-quebec"
    $partage = Join-Path $plugins "$nomPlugin/partage"
    $dossierReperes = Join-Path $partage 'reperes'
    $index = @(
        "# Index des repères internes"
        ('Fichier généré par `scripts/generer-reperes.ps1`.')
        "Choisis le niveau et le type de document, puis ouvre la fiche Markdown pertinente. Consulte le PDF officiel au besoin."
        foreach ($niveau in $niveaux.Keys) {
            $dossier = Join-Path $dossierReperes $niveau
            $fichiers = @(Lire-FichesDansOrdre $dossier)
            if ($fichiers.Count -eq 0) { throw "Aucun sommaire pour le niveau $niveau." }
            "## $($niveaux[$niveau])"
            $sections = @(
                foreach ($type in ($fichiers | Group-Object { $_.Directory.Name })) {
                    "### $($type.Name)"
                    $liens = @(
                        foreach ($fichier in $type.Group) {
                            $relatif = "$niveau/$($type.Name)/$($fichier.Name)"
                            $texte = Lire-Markdown $fichier.FullName
                            $titre = [regex]::Match($texte, '(?m)^# (.+)$').Groups[1].Value
                            if (-not $titre) { throw "Titre de fiche absent : $($fichier.FullName)." }
                            "- [$titre](reperes/$relatif)"
                        }
                    )
                    $liens -join "`n"
                }
            )
            $sections -join "`n`n"
        }
    )
    Enregistrer-Repere (Join-Path $partage 'index-reperes.md') (($index -join "`n`n") + "`n")

    if (-not $Connaissances) { continue }
    $dossierPlat = Join-Path $Connaissances $nomPlugin
    New-Item -ItemType Directory -Force $dossierPlat | Out-Null
    $indexPlat = @(
        "# Index des repères internes"
        "Ouvre le fichier Markdown du niveau pertinent, puis cherche la discipline, le type de document ou le code. Consulte le PDF officiel au besoin."
        foreach ($niveau in $niveaux.Keys) {
            "- [$($niveaux[$niveau])](reperes-$niveau.md)"
            $dossier = Join-Path $dossierReperes $niveau
            $fiches = @(
                foreach ($fichier in Lire-FichesDansOrdre $dossier) {
                    $texte = Lire-Markdown $fichier.FullName
                    $texte = [regex]::Replace($texte, $sectionEntretien, '')
                    $texte = [regex]::Replace($texte, $liensLocaux, '${texte} (`${id}`)')
                    $texte = $texte -replace '(?m)^(#+) ', '#$1 '
                    $texte = $texte -replace '(?m)^(## [^\n]+)', ('$1' + "`n`n" + ('Identifiant interne : `{0}`.' -f $fichier.BaseName))
                    $texte.Trim()
                }
            )
            $entete = "# Repères internes - $($niveaux[$niveau])"
            $bloc = (@($entete) + $fiches) -join "`n`n"
            [System.IO.File]::WriteAllText((Join-Path $dossierPlat "reperes-$niveau.md"), "$bloc`n", $utf8)
        }
    )
    [System.IO.File]::WriteAllText((Join-Path $dossierPlat 'index-reperes.md'), (($indexPlat -join "`n`n") + "`n"), $utf8)
}

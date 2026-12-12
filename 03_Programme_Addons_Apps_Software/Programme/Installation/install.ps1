# © 2026 Digital - Creative - Impact. Alle Rechte vorbehalten.
param([string]$Root)
$ErrorActionPreference = 'Stop'
if (!$Root) {
    if ($env:OS -eq 'Windows_NT') { $Root = 'C:\Digital-Creative-Impact' }
    else { $Root = Join-Path $HOME 'Digital-Creative-Impact' }
}
$Root = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Root)
$sourceDir = Split-Path $PSScriptRoot -Parent
$category = '03_Programme_Addons_Apps_Software/Programme'
$target = Join-Path $Root $category
if ($Root -eq $sourceDir -or $Root.StartsWith($sourceDir + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw 'Ziel innerhalb der Quelle' }
function Copy-DciNewFile($From, $To) {
    [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($To))
    if (![IO.File]::Exists($To)) { [IO.File]::Copy($From, $To, $false) }
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Recurse -File | Where-Object { !$_.LinkType -and $_.FullName -notmatch '__pycache__' })
$notice = 'COPYRIGHT_URHEBERRECHT.txt'
foreach ($folder in @('.','01_Chatverlauf_und_Dokumentation','02_KI_Prompts','03_Programme_Addons_Apps_Software','03_Programme_Addons_Apps_Software/Addons','03_Programme_Addons_Apps_Software/Addons/Installation','03_Programme_Addons_Apps_Software/Addons/src','03_Programme_Addons_Apps_Software/Apps','03_Programme_Addons_Apps_Software/Apps/Installation','03_Programme_Addons_Apps_Software/Apps/src','03_Programme_Addons_Apps_Software/Programme','03_Programme_Addons_Apps_Software/Programme/Installation','03_Programme_Addons_Apps_Software/Programme/src','03_Programme_Addons_Apps_Software/Software','03_Programme_Addons_Apps_Software/Software/Installation','03_Programme_Addons_Apps_Software/Software/src','04_Grafiken','04_Grafiken/Installation','04_Grafiken/src','05_Audio','05_Audio/Installation','05_Audio/src','06_Webseiten','06_Webseiten/Installation','06_Webseiten/src','07_Backups','08_Exporte_ZIP','09_Temporäre_Dateien')) {
    Copy-DciNewFile (Join-Path $sourceDir $notice) (Join-Path (Join-Path $Root $folder) $notice)
}
foreach ($item in $files) {
    Copy-DciNewFile $item.FullName (Join-Path $target $item.FullName.Substring($sourceDir.Length + 1))
}
Write-Output "$category $target"

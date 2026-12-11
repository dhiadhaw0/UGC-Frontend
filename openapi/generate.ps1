# Génère le client Dio (packages/yougc_api) depuis le contrat du backend.
# Un seul script de référence : openapi/generate.sh (Git Bash fourni avec Git for Windows).
# Usage : .\openapi\generate.ps1 [chemin\vers\openapi.json]
# Prérequis : Java 17+, Node (npx), Flutter dans le PATH, Git Bash.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$bash = Join-Path ${env:ProgramFiles} 'Git\bin\bash.exe'
if (-not (Test-Path $bash)) { throw "Git Bash introuvable ($bash). Installez Git for Windows." }

$script = (Join-Path $root 'openapi/generate.sh') -replace '\\', '/'
& $bash $script @args
if ($LASTEXITCODE -ne 0) { throw 'La génération a échoué.' }

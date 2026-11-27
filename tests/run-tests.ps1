$ErrorActionPreference = 'Stop'
$testDir = $PSScriptRoot
$imgDir  = Join-Path $testDir 'img'
New-Item -ItemType Directory -Force -Path $imgDir | Out-Null
Set-Content -LiteralPath (Join-Path $imgDir 'screenshot.png') -Value 'fixture' -Encoding UTF8

$checker = Join-Path (Split-Path $PSScriptRoot -Parent) 'scripts\check-readme.ps1'

Write-Host '=== GOOD README (expect PASS) ==='
& $checker -Path (Join-Path $testDir 'README.md')
Write-Host "exit code: $LASTEXITCODE"

Write-Host ''
Write-Host '=== BAD README (expect FAIL) ==='
& $checker -Path (Join-Path $testDir 'bad.md')
Write-Host "exit code: $LASTEXITCODE"

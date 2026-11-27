$ErrorActionPreference = 'Stop'
$testDir = 'C:\Users\JalisaFranklin\AppData\Local\Temp\readme-builder-test'
$imgDir  = Join-Path $testDir 'img'
New-Item -ItemType Directory -Force -Path $imgDir | Out-Null
Set-Content -LiteralPath (Join-Path $imgDir 'screenshot.png') -Value 'fixture' -Encoding UTF8

$checker = 'C:\Users\JalisaFranklin\.claude\skills\readme-builder\scripts\check-readme.ps1'

Write-Host '=== GOOD README (expect PASS) ==='
& $checker -Path (Join-Path $testDir 'README.md')
Write-Host "exit code: $LASTEXITCODE"

Write-Host ''
Write-Host '=== BAD README (expect FAIL) ==='
& $checker -Path (Join-Path $testDir 'bad.md')
Write-Host "exit code: $LASTEXITCODE"

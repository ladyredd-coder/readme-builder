<#
.SYNOPSIS
    Checks a README for the problems that make it unusable or untrustworthy.

.DESCRIPTION
    Reports, without modifying anything:
      - required headings that are missing (Setup, Features by default)
      - headings with no content under them
      - relative links and image paths that do not exist on disk
      - in-page #anchor links whose target heading does not exist
      - unclosed or unbalanced code fences
      - leftover placeholders (TODO, TBD, your-username, example.com, <!-- replace ... -->)

.PARAMETER Path
    Path to the README file. Defaults to README.md in the current directory.

.PARAMETER RequireHeadings
    Section names that must appear as a ## heading. Case-insensitive.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File check-readme.ps1 -Path README.md
#>
[CmdletBinding()]
param(
    [string]$Path = 'README.md',
    [string[]]$RequireHeadings = @('Setup', 'Features')
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    Write-Host "FAIL  README not found: $Path"
    exit 2
}

$fullPath = (Resolve-Path -LiteralPath $Path).Path
$rootDir  = Split-Path -Parent $fullPath
$lines    = @(Get-Content -LiteralPath $fullPath -Encoding UTF8)
$findings = New-Object System.Collections.Generic.List[string]

function Get-AnchorSlug {
    param([string]$HeadingText)
    $slug = $HeadingText.ToLowerInvariant().Trim()
    $slug = $slug -replace '`', ''
    $slug = $slug -replace '[^\p{L}\p{Nd}\s-]', ''
    $slug = $slug -replace '\s+', '-'
    return $slug.Trim('-')
}

$placeholderPatterns = @(
    @{ Pattern = '\byour[-_]?(username|user|name|repo|org|project|domain)\b'; Label = 'placeholder like your-username' }
    @{ Pattern = '\bTODO\b';                                                   Label = 'leftover TODO' }
    @{ Pattern = '\bTBD\b';                                                    Label = 'leftover TBD' }
    @{ Pattern = '\bFIXME\b';                                                  Label = 'leftover FIXME' }
    @{ Pattern = '\[\.\.\.\]';                                                 Label = 'placeholder [...]' }
    @{ Pattern = 'example\.com';                                              Label = 'placeholder example.com' }
    @{ Pattern = 'lorem ipsum';                                               Label = 'placeholder lorem ipsum' }
    @{ Pattern = '<!--\s*replace';                                            Label = 'unfilled template note' }
)

# --- Pass 1: scan lines -------------------------------------------------------
$headings    = New-Object System.Collections.Generic.List[object]
$fenceCount  = 0
$fenceOpenAt = 0
$inFence     = $false

for ($i = 0; $i -lt $lines.Count; $i++) {
    $line    = $lines[$i]
    $lineNo  = $i + 1
    $trimmed = $line.Trim()

    if ($trimmed.StartsWith('```')) {
        $fenceCount++
        if (-not $inFence) { $inFence = $true; $fenceOpenAt = $lineNo }
        else { $inFence = $false }
        continue
    }

    if ($inFence) { continue }

    if ($trimmed -match '^(#{1,6})\s+(.+?)\s*$') {
        $headings.Add([pscustomobject]@{
            Line   = $lineNo
            Level  = $matches[1].Length
            Text   = $matches[2]
            Slug   = Get-AnchorSlug -HeadingText $matches[2]
        })
        continue
    }

    foreach ($p in $placeholderPatterns) {
        if ($line -imatch $p.Pattern) {
            $findings.Add("line ${lineNo}: $($p.Label) -> $trimmed")
        }
    }
}

if ($fenceCount % 2 -ne 0) {
    $findings.Add("unclosed code fence opened near line $fenceOpenAt")
}

# --- Required headings --------------------------------------------------------
foreach ($required in $RequireHeadings) {
    $found = $false
    foreach ($h in $headings) {
        if ($h.Level -ge 2 -and $h.Text.Trim() -ieq $required) { $found = $true; break }
    }
    if (-not $found) { $findings.Add("missing required section: ## $required") }
}

if ($headings.Count -eq 0) {
    $findings.Add('no headings found - the file has no structure')
}
elseif ($headings[0].Level -ne 1) {
    $findings.Add('the first heading should be the project title (# ...)')
}

# --- Empty sections -----------------------------------------------------------
for ($h = 0; $h -lt $headings.Count; $h++) {
    $current    = $headings[$h]
    $nextLine   = if ($h + 1 -lt $headings.Count) { $headings[$h + 1].Line } else { $lines.Count + 1 }
    $hasContent = $false
    for ($j = $current.Line; $j -lt $nextLine - 1; $j++) {
        $body = $lines[$j].Trim()
        if ($body -ne '' -and -not $body.StartsWith('<!--')) { $hasContent = $true; break }
    }
    if (-not $hasContent) {
        $findings.Add("empty section at line $($current.Line): #$('#' * ($current.Level - 1)) $($current.Text)")
    }
}

# --- Links and images ---------------------------------------------------------
$anchorSlugs = @{}
foreach ($h in $headings) { $anchorSlugs[$h.Slug] = $true }

for ($i = 0; $i -lt $lines.Count; $i++) {
    $lineNo = $i + 1
    $line   = $lines[$i]

    $targets = @()
    foreach ($m in [regex]::Matches($line, '\]\(\s*([^)\s]+)')) { $targets += $m.Groups[1].Value }
    foreach ($m in [regex]::Matches($line, '(?:src|href)\s*=\s*"([^"]+)"')) { $targets += $m.Groups[1].Value }

    foreach ($raw in $targets) {
        $target = $raw.Trim('<', '>', '"', "'")

        if ($target -match '^(https?:|mailto:|tel:|data:|//)') { continue }

        if ($target.StartsWith('#')) {
            $anchor = $target.Substring(1)
            if ($anchor -ne '' -and -not $anchorSlugs.ContainsKey($anchor.ToLowerInvariant())) {
                $findings.Add("line ${lineNo}: broken in-page anchor '$target' (no heading matches it)")
            }
            continue
        }

        if ($target -match '^[A-Za-z]:\\') {
            $findings.Add("line ${lineNo}: absolute local path '$target' - use a relative path")
            continue
        }

        $clean = ($target -split '#')[0]
        $clean = ($clean -split '\?')[0]
        if ($clean -eq '') { continue }
        $clean = [System.Uri]::UnescapeDataString($clean)
        $resolved = Join-Path $rootDir $clean

        if (-not (Test-Path -LiteralPath $resolved)) {
            $findings.Add("line ${lineNo}: path does not exist '$clean'")
        }
    }
}

# --- Report -------------------------------------------------------------------
Write-Host ''
Write-Host "Checked: $fullPath"
Write-Host "Lines:   $($lines.Count)   Headings: $($headings.Count)   Code fences: $fenceCount"
Write-Host ''

if ($findings.Count -eq 0) {
    Write-Host 'PASS - no problems found.'
    exit 0
}

Write-Host "FAIL - $($findings.Count) problem(s):" -ForegroundColor Red
foreach ($f in $findings) { Write-Host "  - $f" }
Write-Host ''
exit 1

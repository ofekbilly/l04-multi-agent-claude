#Requires -Version 5.1
<#
.SYNOPSIS
    Deterministic LuaLaTeX build of the Project Sentinel report (PRD s.10, gate G2).

.DESCRIPTION
    1. Regenerates every Python figure (figures/src/*.py -> figures/out/*.pdf).
    2. Copies report/ to an ASCII staging folder. biber (Perl/PAR) cannot run in a folder
       whose path contains Hebrew letters: "Cannot chdir back to E:/????/..." (finding
       F-001, milestone 9). Staging also guarantees a clean build every time.
    3. Runs lualatex -> biber -> lualatex -> lualatex (EX02 s.7, BOOK s.13.4) with a fixed
       SOURCE_DATE_EPOCH, so rebuilds are reproducible (gate G9).
    4. Copies the PDF, logs and a pdftotext extract back to report/build/.
    5. Parses the logs. Exit 0 = clean; 1 = blocking findings (G2); 2 = tool failure.

.PARAMETER Target
    main (the report, main.tex) or typography-test (tests/typography-test.tex, gate G1).

.EXAMPLE
    powershell -NoProfile -File tools/build.ps1 -Target typography-test
#>
param(
    [ValidateSet('main', 'typography-test')] [string] $Target = 'main',
    [switch] $SkipFigures
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$Report = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$Out    = Join-Path $Report 'build'
$fatal  = $false   # F-005: StrictMode refused the read of an unset $fatal at the end of a clean build
$Stage  = Join-Path ([IO.Path]::GetTempPath()) "sentinel-build\$Target-$PID"   # one folder per process: agents may build concurrently (F-004)
$Source = if ($Target -eq 'main') { 'main.tex' } else { 'tests/typography-test.tex' }
$Epoch  = '1795996800'   # 2026-11-30T00:00:00Z: fixed date, reproducible PDFs (G9)
$OverfullLimitPt = 5.0   # PRD gate G2

function Say([string] $t, [string] $c = 'Gray') { Write-Host $t -ForegroundColor $c }

# --- 1. Python figures ----------------------------------------------------------------
if (-not $SkipFigures) {
    $py = @(
        (Join-Path $Report '.venv\Scripts\python.exe'),
        (Join-Path $env:LOCALAPPDATA 'Programs\Python\Python312\python.exe')
    ) | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
    $scripts = @(Get-ChildItem -LiteralPath (Join-Path $Report 'figures\src') -Filter '*.py' |
        Where-Object { $_.Name -ne 'sentinel_style.py' } | Sort-Object Name)
    if (-not $py) {
        Say "WARNING: no Python found (.venv or Python312). Figures were NOT regenerated; committed figures/out is used." 'Yellow'
    } else {
        $env:PYTHONIOENCODING = 'utf-8'; $env:PYTHONHASHSEED = '0'
        foreach ($s in $scripts) {
            Push-Location -LiteralPath $s.DirectoryName
            try { & $py $s.Name | Out-Null; if ($LASTEXITCODE -ne 0) { Say "FIGURE FAILED: $($s.Name)" 'Red'; exit 2 } }
            finally { Pop-Location }
        }
        Say ("figures: {0} script(s) regenerated" -f $scripts.Count)
    }
}

# --- 2. Stage to an ASCII path ------------------------------------------------------
if (Test-Path -LiteralPath $Stage) { Remove-Item -LiteralPath $Stage -Recurse -Force }
New-Item -ItemType Directory -Force -Path $Stage | Out-Null
$exclude = @('.venv', 'build', 'pages')
Get-ChildItem -LiteralPath $Report -Force | Where-Object { $exclude -notcontains $_.Name } |
    ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $Stage -Recurse -Force }

# --- 3. Compile -------------------------------------------------------------------
$env:SOURCE_DATE_EPOCH = $Epoch; $env:FORCE_SOURCE_DATE = '1'
$job = $Target
function Invoke-Tool([string] $exe, [string[]] $toolArgs) {
    $p = Start-Process -FilePath $exe -ArgumentList $toolArgs -WorkingDirectory $Stage -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput (Join-Path $Stage "$exe.stdout.txt") -RedirectStandardError (Join-Path $Stage "$exe.stderr.txt")
    $p.ExitCode
}
$lua = @('--interaction=nonstopmode', '--file-line-error', '--enable-installer', "--jobname=$job", $Source)
$codes = @()
$codes += Invoke-Tool 'lualatex' $lua
$codes += Invoke-Tool 'biber' @($job)
$codes += Invoke-Tool 'lualatex' $lua
$codes += Invoke-Tool 'lualatex' $lua
$pdf = Join-Path $Stage "$job.pdf"
if (-not (Test-Path -LiteralPath $pdf)) { Say "BUILD FAILED: no PDF produced (exit codes $($codes -join ','))" 'Red'; $fatal = $true }

# --- 4. Copy results back -----------------------------------------------------------
New-Item -ItemType Directory -Force -Path $Out | Out-Null
foreach ($ext in 'pdf', 'log', 'blg') {
    $f = Join-Path $Stage "$job.$ext"
    if (Test-Path -LiteralPath $f) { Copy-Item -LiteralPath $f -Destination (Join-Path $Out "$job.$ext") -Force }
}
if (Test-Path -LiteralPath $pdf) { & pdftotext -enc UTF-8 $pdf (Join-Path $Out "$job.txt") 2>$null }

# --- 5. Parse the logs (G2) -------------------------------------------------------------
$log = Join-Path $Stage "$job.log"
$text = if (Test-Path -LiteralPath $log) { [IO.File]::ReadAllText($log, [Text.Encoding]::UTF8) } else { '' }
$lines = $text -split "`r?`n"
$errors   = @($lines | Where-Object { $_ -match '^! |^\S+:\d+: ' })
$undef    = @($lines | Where-Object { $_ -match "(Reference|Citation) .* undefined|There were undefined references" })
$missing  = @($lines | Where-Object { $_ -match 'Missing character: There is no' })
$overfull = @($lines | Where-Object { $_ -match 'Overfull \\[hv]box \(([\d.]+)pt too' -and [double]$Matches[1] -gt $OverfullLimitPt })
$rerun    = @($lines | Where-Object { $_ -match 'Rerun to get|rerun LaTeX' })
$blgFile  = Join-Path $Stage "$job.blg"
$blg      = @(if (Test-Path -LiteralPath $blgFile) { Get-Content -LiteralPath $blgFile | Where-Object { $_ -match '^(ERROR|WARN) ' -or $_ -match '\] (ERROR|WARN) ' } } else { 'biber: no .blg file' })
$pages = 0
if (Test-Path -LiteralPath $pdf) { $info = & pdfinfo $pdf 2>$null; foreach ($l in $info) { if ($l -match '^Pages:\s+(\d+)') { $pages = [int]$Matches[1] } } }

$summary = @(
    "BUILD $Target | pages: $pages | errors: $($errors.Count) | undefined refs/cites: $($undef.Count) | missing glyphs: $($missing.Count) | overfull>${OverfullLimitPt}pt: $($overfull.Count) | rerun: $($rerun.Count) | biber issues: $($blg.Count)"
)
foreach ($g in @(@('ERROR', $errors), @('UNDEFINED', $undef), @('MISSING-GLYPH', $missing), @('OVERFULL', $overfull), @('RERUN', $rerun), @('BIBER', $blg))) {
    foreach ($l in ($g[1] | Select-Object -Unique -First 12)) { $summary += "  $($g[0]): $l" }
}
$summary | Set-Content -LiteralPath (Join-Path $Out "$job.summary.txt") -Encoding UTF8
$summary | ForEach-Object { Write-Host $_ }

# F-028: the per-process staging folder is removed once results are copied and parsed
# (kept on a fatal failure, for diagnosis).
if (-not $fatal) { Remove-Item -LiteralPath $Stage -Recurse -Force -ErrorAction SilentlyContinue }
if ($fatal) { exit 2 }
$blocking = $errors.Count + $undef.Count + $missing.Count + $overfull.Count + $blg.Count
if ($blocking -gt 0) { Say "RESULT: BLOCKING FINDINGS ($blocking) - gate G2 fails" 'Red'; exit 1 }
Say "RESULT: CLEAN - gate G2 passes ($Out\$job.pdf)" 'Green'
exit 0

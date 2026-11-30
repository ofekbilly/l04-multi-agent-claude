#Requires -Version 5.1
<#
.SYNOPSIS
    Deterministic QA scan for the Detector (PRD s.14-15). Prints CANDIDATE lines only:
    the Detector confirms each candidate (page image, source) before recording a finding.

.PARAMETER Family
    all, typeset, bidi, img, table, code, infra, cls-version  (the EX02 Table 2 families)
.PARAMETER Target
    main or typography-test (which build output to scan; run tools/build.ps1 first)

.OUTPUTS
    CANDIDATE <family> | <where> | <evidence> | <rule>     one line per candidate
    SCAN <family> | candidates: <n>                        one summary line per family
    Exit 0 always (a scan reports; it does not judge).
#>
param(
    [ValidateSet('all', 'typeset', 'bidi', 'img', 'table', 'code', 'infra', 'cls-version')] [string] $Family = 'all',
    [ValidateSet('main', 'typography-test')] [string] $Target = 'main'
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
$Report = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$Build  = Join-Path $Report 'build'
$utf8   = New-Object System.Text.UTF8Encoding($false)
$script:count = 0
function Cand([string] $fam, [string] $where, [string] $ev, [string] $rule) {
    $script:count++; [Console]::Out.WriteLine("CANDIDATE $fam | $where | $ev | $rule")
}
function Read-Text([string] $p) { if (Test-Path -LiteralPath $p) { [IO.File]::ReadAllText($p, $utf8) } else { $null } }
function Sources {
    $list = @()
    if ($Target -eq 'main') {
        $list += Get-ChildItem -LiteralPath $Report -Filter 'main.tex' -ErrorAction SilentlyContinue
        foreach ($d in 'front', 'chapters') { $p = Join-Path $Report $d; if (Test-Path -LiteralPath $p) { $list += Get-ChildItem -LiteralPath $p -Filter '*.tex' } }
    } else { $list += Get-Item -LiteralPath (Join-Path $Report 'tests\typography-test.tex') }
    $list
}
function Rel([string] $full) { $full.Substring($Report.Length).TrimStart('\').Replace('\', '/') }
$fams = if ($Family -eq 'all') { @('infra', 'cls-version', 'typeset', 'bidi', 'img', 'table', 'code') } else { @($Family) }

foreach ($f in $fams) {
    $script:count = 0
    switch ($f) {
        'infra' {   # EX02 s.3.3 and s.6, PRD s.10
            foreach ($req in 'main.tex', 'sentinel.cls', 'references.bib', 'PRD.md', 'PLAN.md', 'TODO.md', 'README.md', 'SKILLS.md',
                     'tools\build.ps1', 'figures\src\sentinel_style.py', 'qa\README.md', 'qa\register.md') {
                if (-not (Test-Path -LiteralPath (Join-Path $Report $req))) { Cand 'qa-infra' "report/$($req.Replace('\','/'))" 'file missing' 'EX02 s.3.3 / PRD s.10' }
            }
            foreach ($n in 1..8) {
                if (-not (Get-ChildItem -LiteralPath (Join-Path $Report 'chapters') -Filter "ch$n-*.tex" -ErrorAction SilentlyContinue)) {
                    Cand 'qa-infra' "report/chapters/ch$n-*.tex" 'chapter file missing' 'EX02 s.3.3: one .tex per chapter' }
            }
            if (-not (Test-Path -LiteralPath (Join-Path (Split-Path $Report) 'README.md'))) { Cand 'qa-infra' 'README.md' 'root README missing' 'MOODLE: README at the repository root' }
        }
        'cls-version' {   # CLS version = \ProvidesClass = changelog top entry = version in the build log
            $cls = Read-Text (Join-Path $Report 'sentinel.cls')
            $m1 = [regex]::Match($cls, '\\ProvidesClass\{sentinel\}\[\S+ v([\d.]+)'); $m2 = [regex]::Match($cls, '\\newcommand\*\\SentinelClassVersion\{([\d.]+)\}')
            $ch = [regex]::Matches($cls, '(?m)^%\s+([\d]+\.[\d]+)\s+\d{4}-\d\d-\d\d'); $last = if ($ch.Count) { $ch[$ch.Count - 1].Groups[1].Value } else { '' }
            if (-not $m1.Success -or -not $m2.Success -or $m1.Groups[1].Value -ne $m2.Groups[1].Value -or $m1.Groups[1].Value -ne $last) {
                Cand 'qa-cls-version' 'report/sentinel.cls' "ProvidesClass v$($m1.Groups[1].Value), SentinelClassVersion $($m2.Groups[1].Value), last changelog $last" 'one version everywhere, changelog updated (BOOK s.15.3)' }
            $log = Read-Text (Join-Path $Build "$Target.log")
            if ($log -and $m1.Success) {
                $lm = [regex]::Match($log, 'Document Class: sentinel \S+ v([\d.]+)')
                if (-not $lm.Success -or $lm.Groups[1].Value -ne $m1.Groups[1].Value) { Cand 'qa-cls-version' "build/$Target.log" "log has class v$($lm.Groups[1].Value), file has v$($m1.Groups[1].Value)" 'the PDF must be built with the current CLS' }
            }
        }
        'typeset' {   # build summary (G2)
            $s = Read-Text (Join-Path $Build "$Target.summary.txt")
            if (-not $s) { Cand 'qa-typeset' "build/$Target.summary.txt" 'no build summary' 'run tools/build.ps1 first' }
            else { foreach ($l in ($s -split "`r?`n")) { if ($l -match '^\s+(ERROR|UNDEFINED|MISSING-GLYPH|OVERFULL|RERUN|BIBER): (.*)$') { Cand 'qa-typeset' "build/$Target.log" $Matches[2].Trim() "G2 ($($Matches[1]))" } } }
        }
        'bidi' {   # BOOK Prompt B2: Hebrew words starting with a final letter = reversed text
            $txt = Read-Text (Join-Path $Build "$Target.txt")
            if (-not $txt) { Cand 'qa-BiDi' "build/$Target.txt" 'no text extract' 'run tools/build.ps1 first' }
            else {
                $finals = "[$([char]0x05DA)$([char]0x05DD)$([char]0x05DF)$([char]0x05E3)$([char]0x05E5)]"
                $heb = "[$([char]0x05D0)-$([char]0x05EA)]"
                $page = 1
                foreach ($l in ($txt -split "`n")) {
                    $page += ([regex]::Matches($l, "`f")).Count
                    foreach ($m in [regex]::Matches($l, "(?<!$heb)$finals$heb+")) { Cand 'qa-BiDi' "page $page" "word '$($m.Value)' starts with a final letter" 'BOOK Prompt B2: reversed Hebrew' }
                    foreach ($m in [regex]::Matches($l, '\b(\d+)\.(\d+)\b(?=[^\d])')) { } # numbers are checked visually (direction is lost in extraction)
                }
            }
        }
        'img' {   # four figure rules (BOOK 16.6), references, sources
            foreach ($src in Sources) {
                $t = Read-Text $src.FullName; $r = Rel $src.FullName
                foreach ($m in [regex]::Matches($t, '\\begin\{figure\}(.*?)\\end\{figure\}', 'Singleline')) {
                    $b = $m.Groups[1].Value
                    $cap = $b.IndexOf('\caption'); $inc = [Math]::Max($b.IndexOf('\includegraphics'), $b.IndexOf('\input'))
                    if ($cap -lt 0) { Cand 'qa-img' $r 'figure without \caption' 'BOOK 16.6 rule 1' }
                    elseif ($inc -gt $cap) { Cand 'qa-img' $r 'figure caption placed above the figure' 'BOOK Table 11.1: caption below' }
                    $lab = [regex]::Match($b, '\\label\{([^}]+)\}')
                    if (-not $lab.Success) { Cand 'qa-img' $r 'figure without \label' 'BOOK 16.6 rule 2' }
                    else {
                        $key = [regex]::Escape($lab.Groups[1].Value); $used = $false
                        foreach ($s2 in Sources) { if ((Read-Text $s2.FullName) -match "\\(ref|autoref|cref)\{$key\}") { $used = $true } }
                        if (-not $used) { Cand 'qa-img' $r "figure $($lab.Groups[1].Value) is never referenced" 'BOOK 11.1 iron rule' }
                    }
                    foreach ($g in [regex]::Matches($b, '\\includegraphics(\[[^\]]*\])?\{([^}]+)\}')) {
                        $name = $g.Groups[2].Value; $stem = [IO.Path]::GetFileNameWithoutExtension($name)
                        if (-not (Test-Path -LiteralPath (Join-Path $Report "figures\out\$name"))) { Cand 'qa-img' $r "graphic $name not in figures/out" 'every figure is generated (G4)' }
                        if (-not (Get-ChildItem -LiteralPath (Join-Path $Report 'figures\src') -Filter '*.py' | Where-Object { (Read-Text $_.FullName) -match [regex]::Escape("`"$stem`"") })) {
                            Cand 'qa-img' $r "no figures/src script writes $stem" 'regenerate from source (G4, MOODLE: graphs in Python)' }
                    }
                }
            }
        }
        'table' {   # caption above, header style, zebra
            foreach ($src in Sources) {
                $t = Read-Text $src.FullName; $r = Rel $src.FullName
                foreach ($m in [regex]::Matches($t, '\\begin\{table\}(.*?)\\end\{table\}', 'Singleline')) {
                    $b = $m.Groups[1].Value; $cap = $b.IndexOf('\caption'); $tab = $b.IndexOf('\begin{tabular')
                    if ($cap -lt 0) { Cand 'qa-table' $r 'table without \caption' 'BOOK Table 11.1' }
                    elseif ($tab -ge 0 -and $cap -gt $tab) { Cand 'qa-table' $r 'table caption placed below the table' 'BOOK Table 11.1: caption above' }
                    if ($b -notmatch '\\SentinelTableHead') { Cand 'qa-table' $r 'table without \SentinelTableHead' 'CLS table style (PRD s.11)' }
                    $lab = [regex]::Match($b, '\\label\{([^}]+)\}')
                    if ($lab.Success) { $key = [regex]::Escape($lab.Groups[1].Value); $used = $false
                        foreach ($s2 in Sources) { if ((Read-Text $s2.FullName) -match "\\(ref|autoref|cref)\{$key\}") { $used = $true } }
                        if (-not $used) { Cand 'qa-table' $r "table $($lab.Groups[1].Value) is never referenced" 'BOOK 11.1 iron rule' } }
                }
            }
        }
        'code' {   # pythonbox overflow risk
            foreach ($src in Sources) {
                $t = Read-Text $src.FullName; $r = Rel $src.FullName
                foreach ($m in [regex]::Matches($t, '\\begin\{pythonbox\}(.*?)\\end\{pythonbox\}', 'Singleline')) {
                    foreach ($l in ($m.Groups[1].Value -split "`r?`n")) { if ($l.Length -gt 78) { Cand 'qa-code' $r "code line of $($l.Length) chars: $($l.Trim().Substring(0,[Math]::Min(40,$l.Trim().Length)))..." 'pythonbox width (qa-code): max 78 chars' } }
                }
            }
        }
    }
    [Console]::Out.WriteLine("SCAN $f | candidates: $($script:count)")
}
exit 0

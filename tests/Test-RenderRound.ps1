#Requires -Version 5.1
<#
.SYNOPSIS
    Regression tests for Render-Round.ps1 (milestone 5). No dependencies (no Pester).

.DESCRIPTION
    Renders the real rounds and a set of generated fixtures into a temporary folder and
    checks: byte-exact preservation of every specialist text (Hebrew and ASCII art),
    RTL/LTR markup, UTF-8 output, offline-only markup, HTML-injection escaping, status
    handling for pending/incomplete/inconsistent rounds, refusal of malformed records,
    and deterministic output. Exit code 0 = all passed.

    Saved as UTF-8 with BOM so Windows PowerShell 5.1 reads the Hebrew literals.

.EXAMPLE
    .\tests\Test-RenderRound.ps1
#>
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$Root     = Split-Path -Parent $PSScriptRoot
$Renderer = Join-Path $Root 'Render-Round.ps1'
$Tmp      = Join-Path ([System.IO.Path]::GetTempPath()) ('l04-render-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $Tmp | Out-Null
$Utf8     = New-Object System.Text.UTF8Encoding($false)
$Strict   = New-Object System.Text.UTF8Encoding($false, $true)

$script:Pass = 0; $script:Fail = 0
function Check([string] $Name, [bool] $Condition, [string] $Detail = '') {
    if ($Condition) { $script:Pass++; Write-Host "  [PASS] $Name" -ForegroundColor Green }
    else { $script:Fail++; Write-Host "  [FAIL] $Name $Detail" -ForegroundColor Red }
}

function Invoke-Renderer([hashtable] $RendererArgs) {
    $global:LASTEXITCODE = 0
    & $Renderer @RendererArgs *> $null
    $LASTEXITCODE
}

function Render-File([string] $In, [string] $Out) {
    Invoke-Renderer @{ Path = $In; OutFile = $Out }
}

function New-Fixture([string] $Name, [string] $Json) {
    $f = Join-Path $Tmp $Name
    [System.IO.File]::WriteAllText($f, $Json, $Utf8)
    $f
}

function Read-Html([string] $File) { [System.IO.File]::ReadAllText($File, $Strict) }

# Returns the decoded text the page shows for a role, or $null when there is none.
function Get-Shown([string] $Html, [string] $Role) {
    $re = if ($Role -eq 'painter') { '(?s)<pre[^>]*data-content="painter">\n(.*?)</pre>' }
          else { '(?s)<p[^>]*data-content="' + $Role + '">(.*?)</p>' }
    $m = [regex]::Match($Html, $re)
    if (-not $m.Success) { return $null }
    [System.Net.WebUtility]::HtmlDecode($m.Groups[1].Value)
}

function Get-RoundStatus([string] $Html) {
    ([regex]::Match($Html, '<body data-round="[^"]*" data-round-status="([a-z]+)"')).Groups[1].Value
}

function New-Record([string] $Id, [string] $Status, [string] $Topic, [string] $Painter, [string] $Poem, [string] $Joker,
                    [string] $PainterStatus = 'completed', [string] $PoemStatus = 'completed', [string] $JokerStatus = 'completed') {
    function Q($v) { if ($null -eq $v) { 'null' } else { ConvertTo-Json -InputObject $v -Compress } }
    '{"schema":1,"round":' + (Q $Id) + ',"topic":' + (Q $Topic) + ',"status":' + (Q $Status) + ',"results":{' +
    '"painter":{"status":' + (Q $PainterStatus) + ',"attempts":1,"content":' + (Q $Painter) + ',"note":""},' +
    '"poem":{"status":' + (Q $PoemStatus) + ',"attempts":1,"content":' + (Q $Poem) + ',"note":""},' +
    '"joker":{"status":' + (Q $JokerStatus) + ',"attempts":1,"content":' + (Q $Joker) + ',"note":""}},"rejected":[]}'
}

try {
    # --- 1. Real rounds: exact preservation ---------------------------------------------
    $realIds = @(Get-ChildItem -LiteralPath (Join-Path $Root 'rounds') -File | Where-Object { $_.Name -match '^C\d{3}\.json$' } | Sort-Object Name | ForEach-Object { $_.BaseName })
    Write-Host ('Real rounds (' + ($realIds -join ', ') + ')')
    Check 'at least the historical rounds C001 and C002 exist' ($realIds -contains 'C001' -and $realIds -contains 'C002')
    foreach ($id in $realIds) {
        $src  = Join-Path $Root "rounds\$id.json"
        $realOut = Join-Path $Tmp 'real-html'
        $out  = Join-Path $realOut "$id.html"
        $code = Invoke-Renderer @{ Round = $id; OutDir = $realOut }
        Check "$id renders (exit 0)" ($code -eq 0)
        $html = Read-Html $out
        $rec  = [System.IO.File]::ReadAllText($src, $Strict) | ConvertFrom-Json
        foreach ($role in 'painter', 'poem', 'joker') {
            $orig  = $rec.results.$role.content
            $shown = Get-Shown $html $role
            Check "$id $role text is byte-identical after decoding" ($shown -ceq $orig)
        }
        Check "$id round shown as completed" ((Get-RoundStatus $html) -eq 'completed')
        Check "$id topic appears as raw UTF-8 Hebrew" ($html.Contains('<h1 dir="auto">' + $rec.topic + '</h1>'))
        Check "$id charset/lang/dir declared" ($html.Contains('<meta charset="utf-8">') -and $html.Contains('<html lang="he" dir="rtl">'))
        Check "$id poem and joke are RTL Hebrew blocks" ($html -match '<p class="verse" dir="rtl" lang="he" data-content="poem">' -and
                                                         $html -match '<p class="joke" dir="rtl" lang="he" data-content="joker">')
        Check "$id art is an LTR <pre>" ($html -match '<pre dir="ltr" lang="en" translate="no"[^>]*data-content="painter">')
        Check "$id art lines keep their alignment" (((Get-Shown $html 'painter') -split "`n").Count -eq ($rec.results.painter.content -split "`n").Count)
        Check "$id offline: no scripts, links, external URLs" (-not ($html -match '(?i)<script|<link|<img|<iframe|\bsrc=|@import|url\(|https?://'))
        Check "$id ligatures disabled for the art" ($html.Contains('font-variant-ligatures:none'))
        Check "$id has a print stylesheet" ($html.Contains('@media print'))
        $bytes = [System.IO.File]::ReadAllBytes($out)
        Check "$id output uses LF line endings only (independent of the script's CRLF)" (-not $html.Contains("`r"))
        Check "$id output is UTF-8 without BOM" (-not ($bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB))
        $committed = Join-Path $Root "html\$id.html"
        if (Test-Path -LiteralPath $committed) {
            Check "$id committed html/$id.html is up to date (deterministic)" (
                [System.IO.File]::ReadAllText($committed, $Strict) -ceq $html)
        }
    }

    # --- 2. Injection and special characters --------------------------------------------
    Write-Host 'HTML injection and special characters'
    $evilTopic  = '<script>alert("t")</script> & "quotes" ''apos'''
    $evilArt    = "</pre><script>alert(1)</script>`n  <img src=x onerror=alert(2)> & &amp; `"q`" 'a'`n\\_/ <!-- -->"
    $evilPoem   = "שורה ראשונה <b>מודגשת</b>,`n</p><script>alert(3)</script> שנייה,`n&lt;לא ישות&gt; שלישית,`n{{ART}} ו-`$(rm) רביעית."
    $evilJoke   = "– `"מה?`"`n– '<iframe src=//x>'"
    $f = New-Fixture 'C900.json' (New-Record 'C900' 'completed' $evilTopic $evilArt $evilPoem $evilJoke)
    $out = Join-Path $Tmp 'C900.html'
    Check 'injection fixture renders' ((Render-File $f $out) -eq 0)
    $html = Read-Html $out
    $body = $html.Substring($html.IndexOf('</style>'))
    Check 'no live <script>, <img> or <iframe> tags' (-not ($body -match '(?i)<(script|img|iframe)[\s>]'))
    Check 'markup inside the poem is not interpreted' (-not $html.Contains('<b>מודגשת</b>'))
    Check 'no injected </pre> or </p> breaks out' (([regex]::Matches($html, '</pre>')).Count -eq 1)
    Check 'topic round-trips exactly in <h1>' ([System.Net.WebUtility]::HtmlDecode(([regex]::Match($html, '<h1 dir="auto">(.*?)</h1>')).Groups[1].Value) -ceq $evilTopic)
    Check 'topic is escaped in <title>' ($html -match '<title>[^<]*&lt;script&gt;')
    Check 'topic is escaped in the art aria-label' ($html -match 'aria-label="ASCII art by painter\. Topic: &lt;script&gt;alert\(&quot;t&quot;\)')
    Check 'art round-trips exactly' ((Get-Shown $html 'painter') -ceq $evilArt)
    Check 'poem round-trips exactly (no template substitution)' ((Get-Shown $html 'poem') -ceq $evilPoem)
    Check 'joke round-trips exactly' ((Get-Shown $html 'joker') -ceq $evilJoke)

    # Leading newline / leading spaces in the art must survive the HTML parser rule that
    # drops one newline right after <pre>.
    $art = "`n   /\`n  /  \`n /____\"
    $f = New-Fixture 'C901.json' (New-Record 'C901' 'completed' 'Leading newline' $art 'א' 'ב')
    $out = Join-Path $Tmp 'C901.html'
    $null = Render-File $f $out
    Check 'art with a leading newline keeps it' ((Get-Shown (Read-Html $out) 'painter') -ceq $art)

    # Control characters are not allowed in HTML; they become U+FFFD and nothing else changes.
    $ctl = "A" + [char]1 + "B" + [char]0x7F + "C`tD"
    $f = New-Fixture 'C902.json' (New-Record 'C902' 'completed' 'Control chars' $ctl 'א' 'ב')
    $out = Join-Path $Tmp 'C902.html'
    $null = Render-File $f $out
    $shown = Get-Shown (Read-Html $out) 'painter'
    Check 'control characters become U+FFFD, tab kept' ($shown -ceq ("A" + [char]0xFFFD + "B" + [char]0xFFFD + "C`tD"))

    # Mixed Hebrew/English/numbers stay in logical order (no reversal).
    $mixed = "ב-2026 ירד גשם ב-Tel Aviv, 3 ימים!`nשורה 2: ABC 123 אבג`nשורה שלישית (סוגריים)`nשורה רביעית - סוף."
    $f = New-Fixture 'C903.json' (New-Record 'C903' 'completed' 'Bidi' 'x' $mixed 'ב')
    $out = Join-Path $Tmp 'C903.html'
    $null = Render-File $f $out
    Check 'mixed Hebrew/English/digits kept in logical order' ((Get-Shown (Read-Html $out) 'poem') -ceq $mixed)

    # --- 3. Status handling --------------------------------------------------------------
    Write-Host 'Incomplete, pending and inconsistent rounds'
    $f = New-Fixture 'C910.json' (New-Record 'C910' 'incomplete' 'סבב חלקי' 'art' 'שיר' $null 'completed' 'completed' 'incomplete')
    $out = Join-Path $Tmp 'C910.html'
    Check 'incomplete round renders (exit 0)' ((Render-File $f $out) -eq 0)
    $html = Read-Html $out
    Check 'incomplete round is not shown as completed' ((Get-RoundStatus $html) -eq 'incomplete')
    Check 'incomplete round shows the not-completed banner' ($html.Contains('class="banner"'))
    Check 'title is prefixed with the status' ($html -match '<title>\[לא הושלם\]')
    Check 'missing joker result shows a placeholder' ($html -match 'data-role="joker" data-role-status="incomplete"' -and $html.Contains('class="void"'))

    $f = New-Fixture 'C911.json' (New-Record 'C911' 'pending' 'פתוח' $null $null $null 'pending' 'pending' 'pending')
    $out = Join-Path $Tmp 'C911.html'
    $null = Render-File $f $out
    $html = Read-Html $out
    Check 'pending round shown as pending' ((Get-RoundStatus $html) -eq 'pending')
    Check 'pending round has 3 placeholders' (([regex]::Matches($html, 'class="void"')).Count -eq 3)

    $f = New-Fixture 'C912.json' (New-Record 'C912' 'completed' 'לא עקבי' 'art' $null 'ב' 'completed' 'pending' 'completed')
    $out = Join-Path $Tmp 'C912.html'
    $null = Render-File $f $out
    Check 'record says completed but a role is pending -> inconsistent' ((Get-RoundStatus (Read-Html $out)) -eq 'inconsistent')

    $f = New-Fixture 'C913.json' (New-Record 'C913' 'completed' 'ריק' 'art' '   ' 'ב')
    $out = Join-Path $Tmp 'C913.html'
    $null = Render-File $f $out
    $html = Read-Html $out
    Check 'completed role with blank content -> missing, round inconsistent' (
        (Get-RoundStatus $html) -eq 'inconsistent' -and $html -match 'data-role="poem" data-role-status="missing"')

    $f = New-Fixture 'C914.json' '{"schema":1,"round":"C914","topic":"no joker","status":"completed","results":{"painter":{"status":"completed","content":"x"},"poem":{"status":"completed","content":"y"}},"rejected":[]}'
    $out = Join-Path $Tmp 'C914.html'
    $null = Render-File $f $out
    $html = Read-Html $out
    Check 'role absent from results -> missing, round not completed' (
        (Get-RoundStatus $html) -eq 'inconsistent' -and $html -match 'data-role="joker" data-role-status="missing"')

    $f = New-Fixture 'C915.json' (New-Record 'C915' 'incomplete' 'פסול' 'art' 'שיר לא תקין' 'ב' 'completed' 'invalid' 'completed')
    $out = Join-Path $Tmp 'C915.html'
    $null = Render-File $f $out
    $html = Read-Html $out
    Check 'invalid role is flagged, its text marked as not accepted' (
        $html -match 'data-role="poem" data-role-status="invalid"' -and $html.Contains('flag-label'))

    # --- 4. Malformed records are refused, nothing is written ---------------------------
    Write-Host 'Malformed records'
    $bad = [ordered]@{
        'truncated JSON'           = '{"schema":1,"round":"C920","topic":"x",'
        'not an object'            = '[1,2,3]'
        'empty file'               = ''
        'missing topic'            = '{"round":"C920","status":"completed","results":{}}'
        'round id with a path'     = '{"round":"../../evil","topic":"x","status":"completed","results":{}}'
        'results not an object'    = '{"round":"C920","topic":"x","status":"completed","results":"oops"}'
        'content is a number'      = '{"round":"C920","topic":"x","status":"completed","results":{"painter":{"status":"completed","content":42}}}'
        'role entry not an object' = '{"round":"C920","topic":"x","status":"completed","results":{"poem":"text"}}'
    }
    $i = 0
    foreach ($k in $bad.Keys) {
        $i++
        $f = New-Fixture "bad$i.json" $bad[$k]
        $out = Join-Path $Tmp "bad$i.html"
        $code = Render-File $f $out
        Check "refused: $k (exit 1, no page)" ($code -eq 1 -and -not (Test-Path -LiteralPath $out))
    }
    $f = Join-Path $Tmp 'bad-utf8.json'
    [System.IO.File]::WriteAllBytes($f, [byte[]](0x7B, 0x22, 0x72, 0x22, 0x3A, 0x22, 0xFF, 0xFE, 0x22, 0x7D))
    $out = Join-Path $Tmp 'bad-utf8.html'
    Check 'refused: invalid UTF-8 bytes' ((Render-File $f $out) -eq 1 -and -not (Test-Path -LiteralPath $out))
    $out = Join-Path $Tmp 'nofile.html'
    Check 'refused: file does not exist' ((Render-File (Join-Path $Tmp 'nope.json') $out) -eq 1)

    # --- 5. Batch mode, index, file-name check, determinism -----------------------------
    Write-Host 'Batch mode and index'
    $rd = Join-Path $Tmp 'rounds'; $od = Join-Path $Tmp 'html'
    New-Item -ItemType Directory -Path $rd | Out-Null
    Copy-Item (Join-Path $Root 'rounds\C001.json') $rd
    [System.IO.File]::WriteAllText((Join-Path $rd 'C002.json'), '{broken', $Utf8)
    [System.IO.File]::WriteAllText((Join-Path $rd 'C003.json'), (New-Record 'C004' 'completed' 'wrong id' 'a' 'b' 'c'), $Utf8)
    $code = Invoke-Renderer @{ RoundsDir = $rd; OutDir = $od }
    Check 'batch with a broken record exits 1' ($code -eq 1)
    Check 'batch still renders the good round' (Test-Path -LiteralPath (Join-Path $od 'C001.html'))
    Check 'broken record gets no page' (-not (Test-Path -LiteralPath (Join-Path $od 'C002.html')))
    Check 'file name / round id mismatch gets no page' (-not (Test-Path -LiteralPath (Join-Path $od 'C003.html')) -and
                                                        -not (Test-Path -LiteralPath (Join-Path $od 'C004.html')))
    $index = Read-Html (Join-Path $od 'index.html')
    Check 'index lists only renderable rounds' ($index.Contains('href="C001.html"') -and -not $index.Contains('C002.html') -and -not $index.Contains('C003.html'))
    $first = [System.IO.File]::ReadAllBytes((Join-Path $od 'C001.html'))
    $null = Invoke-Renderer @{ Round = 'C001'; RoundsDir = $rd; OutDir = $od }
    $second = [System.IO.File]::ReadAllBytes((Join-Path $od 'C001.html'))
    Check 'single-round mode is deterministic (identical bytes)' ([Convert]::ToBase64String($first) -eq [Convert]::ToBase64String($second))
    Check 'single-round mode refuses an unknown round' ((Invoke-Renderer @{ Round = 'C777'; RoundsDir = $rd; OutDir = $od }) -eq 1)

    # --- 6. Script encoding (Windows PowerShell 5.1 needs the BOM for Hebrew literals) --
    $rb = [System.IO.File]::ReadAllBytes($Renderer)
    Check 'Render-Round.ps1 is saved as UTF-8 with BOM' ($rb[0] -eq 0xEF -and $rb[1] -eq 0xBB -and $rb[2] -eq 0xBF)
}
finally {
    Remove-Item -LiteralPath $Tmp -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host ''
Write-Host ("{0} passed, {1} failed (PowerShell {2})" -f $script:Pass, $script:Fail, $PSVersionTable.PSVersion)
if ($script:Fail) { exit 1 }
exit 0

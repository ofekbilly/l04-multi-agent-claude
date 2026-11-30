#Requires -Version 5.1
<#
.SYNOPSIS
    Renders creative-round records (rounds/C###.json) as self-contained HTML pages.

.DESCRIPTION
    A small deterministic renderer for milestone 5. It reads the JSON that the
    /creative-round skill writes and produces one HTML page per round plus an index:

        html/C001.html, html/C002.html, ..., html/index.html

    - No LLM is involved and no specialist text is rewritten. Every text is HTML-escaped
      and placed in the page exactly as stored (newlines and spaces kept).
    - The pages are fully offline: inline CSS only, system fonts, no scripts, no
      external requests.
    - A round is shown as completed only when the record says "completed" AND all three
      roles are completed with non-empty content. Anything else is shown as pending,
      incomplete or inconsistent, with a visible banner.
    - Malformed records (invalid JSON, invalid UTF-8, missing round/topic/results, wrong
      types) are refused: no page is written for them and the exit code is 1.
    - Output is byte-for-byte reproducible (no timestamps), so re-rendering an unchanged
      round produces no Git diff.

    This file is saved as UTF-8 with BOM so Windows PowerShell 5.1 reads its Hebrew
    labels correctly. PowerShell 7 works too.

.PARAMETER Round
    Render one round, for example C003. Also refreshes html/index.html.

.PARAMETER Path
    Render an arbitrary round JSON file (used by the tests). No index is written.

.PARAMETER OutFile
    With -Path: the output file. Default: <OutDir>/<round>.html.

.PARAMETER RoundsDir
    Folder with the round records. Default: rounds/ next to this script.

.PARAMETER OutDir
    Output folder. Default: html/ next to this script.

.PARAMETER NoIndex
    Do not write index.html.

.EXAMPLE
    .\Render-Round.ps1               # every rounds/C###.json, plus html/index.html
.EXAMPLE
    .\Render-Round.ps1 -Round C003   # one round, plus html/index.html
#>
[CmdletBinding(DefaultParameterSetName = 'All')]
param(
    [Parameter(ParameterSetName = 'One', Mandatory, Position = 0)]
    [ValidatePattern('^C\d{3}$')]
    [string] $Round,

    [Parameter(ParameterSetName = 'File', Mandatory)]
    [string] $Path,

    [Parameter(ParameterSetName = 'File')]
    [string] $OutFile,

    [Parameter(ParameterSetName = 'All')]
    [Parameter(ParameterSetName = 'One')]
    [string] $RoundsDir,

    [string] $OutDir,

    [switch] $NoIndex
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not $RoundsDir) { $RoundsDir = Join-Path $PSScriptRoot 'rounds' }
if (-not $OutDir)    { $OutDir    = Join-Path $PSScriptRoot 'html' }

$Generator = 'Render-Round.ps1 (L04 milestone 5)'
$ObjType   = 'System.Management.Automation.PSCustomObject'

# Display data for the three specialists, in page order.
$RoleInfo = [ordered]@{
    painter = @{ Num = '01'; He = 'ציור ASCII';       En = 'ASCII art';      Who = 'סוכן הציור' }
    poem    = @{ Num = '02'; He = 'שיר בארבע שורות';  En = 'Four-line poem'; Who = 'סוכן השירה' }
    joker   = @{ Num = '03'; He = 'בדיחה';            En = 'Joke';           Who = 'סוכן ההומור' }
}

# status -> Hebrew label, English label, chip class
$StatusInfo = @{
    completed    = @{ He = 'הושלם';            En = 'completed';    Css = 'ok'   }
    pending      = @{ He = 'ממתין';            En = 'pending';      Css = 'wait' }
    incomplete   = @{ He = 'לא הושלם';         En = 'incomplete';   Css = 'bad'  }
    invalid      = @{ He = 'נפסל באימות';      En = 'invalid';      Css = 'bad'  }
    missing      = @{ He = 'חסר';              En = 'missing';      Css = 'bad'  }
    inconsistent = @{ He = 'רשומה לא עקבית';   En = 'inconsistent'; Css = 'bad'  }
    unknown      = @{ He = 'סטטוס לא מוכר';    En = 'unknown';      Css = 'bad'  }
}
$RoleStatuses = @('pending', 'completed', 'invalid', 'incomplete')

# --- Helpers ---------------------------------------------------------------------------

# Escapes text for HTML element content and quoted attribute values. Control characters
# that HTML does not allow (everything below U+0020 except tab, LF and CR, plus U+007F)
# are shown as U+FFFD. Nothing else is changed: Hebrew, spaces and newlines stay as-is.
function ConvertTo-HtmlText([AllowNull()][AllowEmptyString()][string] $Text) {
    if ([string]::IsNullOrEmpty($Text)) { return '' }
    $t = $Text.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;')
    $t = $t.Replace('"', '&quot;').Replace("'", '&#39;')
    $t -replace '[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]', [string][char]0xFFFD
}

function Get-Prop($Obj, [string] $Name) {
    if ($null -eq $Obj -or $Obj.GetType().FullName -ne $ObjType) { return $null }
    $p = $Obj.PSObject.Properties[$Name]
    if (-not $p) { return $null }
    $v = $p.Value
    if ($v -is [array]) { return , $v }
    $v
}

function Test-IsObject($Value) { ($null -ne $Value) -and $Value.GetType().FullName -eq $ObjType }

function Read-RoundRecord([string] $File) {
    $strictUtf8 = New-Object System.Text.UTF8Encoding($false, $true)
    try   { $text = [System.IO.File]::ReadAllText($File, $strictUtf8) }
    catch { throw "cannot read as UTF-8: $($_.Exception.Message)" }
    try   { $data = $text | ConvertFrom-Json }
    catch { throw "malformed JSON: $($_.Exception.Message)" }
    if (-not (Test-IsObject $data)) { throw 'the file is not a JSON object' }
    $data
}

# Builds a validated, display-ready model of one round. Throws on records that cannot be
# rendered safely; tolerates (and marks) missing or unfinished results.
function Get-RoundModel([string] $File) {
    $data = Read-RoundRecord $File

    $id = Get-Prop $data 'round'
    if (-not ($id -is [string]) -or $id -notmatch '^C\d{3}$') {
        throw "field 'round' must be a string like C001" }
    $topic = Get-Prop $data 'topic'
    if (-not ($topic -is [string]) -or $topic.Trim().Length -eq 0) {
        throw "field 'topic' must be a non-empty string" }
    $results = Get-Prop $data 'results'
    if (-not (Test-IsObject $results)) { throw "field 'results' must be an object" }

    $declared = Get-Prop $data 'status'
    if (-not ($declared -is [string])) { $declared = '' }

    $roles = [ordered]@{}
    $done = 0
    foreach ($name in $RoleInfo.Keys) {
        $entry = Get-Prop $results $name
        $status = 'missing'; $content = $null; $attempts = $null; $note = ''
        if ($null -ne $entry) {
            if (-not (Test-IsObject $entry)) { throw "results.$name must be an object" }
            $s = Get-Prop $entry 'status'
            $status = if ($s -is [string] -and $RoleStatuses -contains $s) { $s } else { 'unknown' }
            $content = Get-Prop $entry 'content'
            if ($null -ne $content -and -not ($content -is [string])) {
                throw "results.$name.content must be a string or null" }
            $a = Get-Prop $entry 'attempts'
            if ($a -is [int] -or $a -is [long]) { $attempts = [long]$a }
            $n = Get-Prop $entry 'note'
            if ($n -is [string]) { $note = $n }
        }
        $hasContent = ($content -is [string]) -and $content.Trim().Length -gt 0
        if ($status -eq 'completed' -and -not $hasContent) {
            $status = 'missing'; if (-not $note) { $note = 'Marked completed, but no content was stored.' } }
        if ($status -eq 'completed') { $done++ }
        $roles[$name] = @{ Status = $status; Content = $content; HasContent = $hasContent
                           Attempts = $attempts; Note = $note }
    }

    $status = switch ($declared) {
        'completed'  { if ($done -eq $RoleInfo.Count) { 'completed' } else { 'inconsistent' } }
        'pending'    { 'pending' }
        'incomplete' { 'incomplete' }
        default      { 'unknown' }
    }

    $rejected = Get-Prop $data 'rejected'
    $rejectedCount = if ($rejected -is [array]) { $rejected.Length } else { 0 }

    @{
        Id = $id; Topic = $topic; Status = $status; Declared = $declared
        Done = $done; Roles = $roles; Rejected = $rejectedCount
        Source = 'rounds/' + $id + '.json'
        Sha256 = (Get-FileHash -LiteralPath $File -Algorithm SHA256).Hash.ToLowerInvariant()
    }
}

# --- Page parts -------------------------------------------------------------------------

$Css = @'
:root{
  --paper:#e8ecee;--sheet:#f8f9f9;--ink:#1c2630;--ink-2:#4a5964;--rule:#c9d2d8;
  --rain:#8a9daa;--slate:#33485b;--citrus:#d97f26;--citrus-ink:#99500f;
  --anemone:#b12f39;--olive:#3c6a4c;--art-bg:#26333e;--art-ink:#e7ecef;
  --serif:"Frank Ruehl CLM","FrankRuehl","David CLM","David","Times New Roman",serif;
  --sans:"Segoe UI","Rubik","Assistant","Noto Sans Hebrew","Arial Hebrew",Arial,sans-serif;
  --mono:"Cascadia Mono","Consolas","DejaVu Sans Mono","Menlo","Courier New",monospace;
  color-scheme:light dark;
}
@media (prefers-color-scheme:dark){:root{
  --paper:#141b21;--sheet:#1b242c;--ink:#e3e8eb;--ink-2:#a9b6bf;--rule:#33414c;
  --rain:#5d7180;--slate:#9fb6c9;--citrus:#e9974a;--citrus-ink:#f0ad6b;
  --anemone:#ec6b74;--olive:#7fbf93;--art-bg:#0e1419;--art-ink:#dfe6ea;
}}
*,*::before,*::after{box-sizing:border-box}
html{-webkit-text-size-adjust:100%;text-size-adjust:100%}
body{margin:0;background:var(--paper);color:var(--ink);font-family:var(--sans);font-size:1.0625rem;line-height:1.6}
.rain{height:.8rem;background:repeating-linear-gradient(100deg,transparent 0 9px,var(--rain) 9px 10px);opacity:.55}
.wrap{max-width:64rem;margin:0 auto;padding:clamp(1.25rem,4vw,3rem) clamp(1rem,4vw,2.5rem) 3rem}
.skip{position:absolute;inset-inline-start:-999px}
.skip:focus{inset-inline-start:1rem;top:1rem;background:var(--sheet);padding:.4rem .8rem;z-index:1}
.masthead{border-bottom:3px double var(--rule);padding-bottom:1.5rem;margin-bottom:2rem}
.kicker{display:flex;flex-wrap:wrap;align-items:center;gap:.4rem 1rem;color:var(--ink-2);font-size:.92rem;margin:0}
.kicker .sun{width:.8rem;height:.8rem;border-radius:50%;background:var(--citrus);flex:none}
.en{font-family:var(--sans)}
.round-id{font-family:var(--mono);font-size:.85rem;letter-spacing:.06em;color:var(--slate);border:1px solid var(--rule);background:var(--sheet);padding:0 .5rem;border-radius:2px}
h1{font-family:var(--serif);font-weight:700;font-size:clamp(2.5rem,8vw,4.75rem);line-height:1.08;margin:.5rem 0 .5rem;overflow-wrap:anywhere}
.dek{max-width:46rem;color:var(--ink-2);margin:0}
.meta{display:flex;flex-wrap:wrap;gap:.35rem 1.4rem;margin:1rem 0 0;padding:0;list-style:none;font-size:.92rem;color:var(--ink-2)}
.meta b{color:var(--ink);font-weight:600}
.chip{display:inline-block;font-size:.8rem;font-weight:600;padding:0 .6rem;border-radius:999px;border:1.5px solid currentColor;line-height:1.6;white-space:nowrap;vertical-align:.08em}
.chip.ok{color:var(--olive)}.chip.wait{color:var(--slate)}.chip.bad{color:var(--anemone)}
.banner{margin:0 0 2rem;padding:1rem 1.25rem;border:1.5px solid var(--anemone);border-inline-start-width:.55rem;background:var(--sheet)}
.banner p{margin:0}.banner strong{color:var(--anemone)}
.piece{background:var(--sheet);border:1px solid var(--rule);border-top:4px solid var(--slate);padding:clamp(1rem,3vw,1.75rem);margin:0 0 1.5rem}
.piece.is-bad{border-top-color:var(--anemone)}
.piece-head{display:grid;grid-template-columns:auto 1fr;column-gap:.9rem;align-items:baseline;margin-bottom:1.1rem}
.num{grid-row:span 2;font-family:var(--serif);font-size:2.6rem;line-height:1;color:var(--citrus)}
h2{margin:0;font-family:var(--serif);font-size:1.6rem;line-height:1.25}
h2 .en{font-size:.85rem;font-weight:400;color:var(--ink-2);margin:0 .2rem}
.nowrap{white-space:nowrap}
.byline{margin:.2rem 0 0;font-size:.9rem;color:var(--ink-2)}
.agent{font-family:var(--mono);font-weight:700;color:var(--citrus-ink);background:var(--paper);padding:0 .35rem;border-radius:2px}
.art{margin:0}
.canvas{direction:ltr;background:var(--art-bg);color:var(--art-ink);border-radius:3px;padding:clamp(.75rem,3vw,1.5rem);overflow-x:auto}
.canvas pre{width:max-content;margin:0 auto;font-family:var(--mono);font-size:min(1rem,calc((100vw - 7rem) / (var(--cols) * .6)));line-height:1.22;white-space:pre;tab-size:8;direction:ltr;text-align:left;unicode-bidi:isolate;font-variant-ligatures:none;font-feature-settings:"liga" 0,"calt" 0,"dlig" 0;font-kerning:none}
figcaption{margin-top:.6rem;font-size:.82rem;color:var(--ink-2)}
.pair{display:grid;gap:1.5rem;grid-template-columns:minmax(0,1fr)}
.pair .piece{margin:0}
@media (min-width:56rem){.pair{grid-template-columns:minmax(0,1fr) minmax(0,1fr)}}
.verse{margin:0;font-family:var(--serif);font-size:clamp(1.2rem,2.2vw,1.42rem);line-height:1.95;white-space:pre-wrap;unicode-bidi:plaintext;text-align:start;padding-inline-start:1.1rem;border-inline-start:3px solid var(--citrus);overflow-wrap:anywhere}
.joke{margin:0;font-size:1.12rem;line-height:1.9;white-space:pre-wrap;unicode-bidi:plaintext;text-align:start;overflow-wrap:anywhere}
.void{margin:0;padding:1.1rem;border:1.5px dashed var(--anemone);color:var(--anemone)}
.flagged{opacity:.8;border-inline-start-color:var(--anemone)}
.flag-label{font-size:.85rem;color:var(--anemone);margin:0 0 .6rem}
.note{font-size:.88rem;color:var(--anemone);margin:.8rem 0 0}
.rounds{list-style:none;margin:0;padding:0;display:grid;gap:1rem}
.rounds li{background:var(--sheet);border:1px solid var(--rule);border-inline-start:4px solid var(--slate);padding:1rem 1.25rem;display:flex;flex-wrap:wrap;gap:.5rem 1rem;align-items:center}
.rounds .topic{font-family:var(--serif);font-size:1.55rem;flex:1 1 12rem}
.rounds .roles{font-size:.88rem;color:var(--ink-2)}
a{color:var(--slate);text-underline-offset:.18em}
a:focus-visible,[tabindex]:focus-visible{outline:3px solid var(--citrus);outline-offset:3px}
.foot{margin-top:2.5rem;padding-top:1rem;border-top:1px solid var(--rule);font-size:.82rem;color:var(--ink-2)}
.foot p{margin:.25rem 0}
.foot code{font-family:var(--mono);font-size:.78rem;overflow-wrap:anywhere}
@media print{
  :root{--paper:#fff;--sheet:#fff;--ink:#000;--ink-2:#333;--rule:#999;--art-bg:#fff;--art-ink:#000;--slate:#000;--rain:#8a9daa;--citrus:#d97f26;--citrus-ink:#99500f;--anemone:#b12f39;--olive:#3c6a4c}
  @page{margin:15mm}
  body{font-size:11pt}
  .rain,.skip,.backlink{display:none}
  .wrap{max-width:none;padding:0}
  .piece,.banner,.rounds li{break-inside:avoid}
  .canvas{border:1px solid #000;overflow:visible}
  .canvas pre{font-size:9pt}
  .pair{grid-template-columns:1fr}
  a{color:inherit;text-decoration:none}
}
'@
# The script is stored with CRLF line endings; pages always use LF.
$Css = $Css -replace "`r`n", "`n"

function Get-Chip([string] $Status) {
    $s = $StatusInfo[$Status]
    '<span class="chip ' + $s.Css + '">' + $s.He + ' · <span lang="en">' + $s.En + '</span></span>'
}

function Get-PageHead([string] $Title, [string] $Description) {
    @(
        '<!DOCTYPE html>'
        '<html lang="he" dir="rtl">'
        '<head>'
        '<meta charset="utf-8">'
        '<meta name="viewport" content="width=device-width, initial-scale=1">'
        '<meta name="color-scheme" content="light dark">'
        '<meta name="generator" content="' + (ConvertTo-HtmlText $Generator) + '">'
        '<meta name="description" content="' + (ConvertTo-HtmlText $Description) + '">'
        '<title>' + (ConvertTo-HtmlText $Title) + '</title>'
        '<style>'
        $Css.TrimEnd()
        '</style>'
        '</head>'
    ) -join "`n"
}

function Get-RoleSection([string] $Name, $M) {
    $info = $RoleInfo[$Name]
    $r = $M.Roles[$Name]
    $bad = $r.Status -ne 'completed'
    $attempt = if ($null -ne $r.Attempts) { ' · <span class="nowrap">ניסיון ' + $r.Attempts + '</span>' } else { '' }
    $out = New-Object System.Collections.Generic.List[string]
    $out.Add('<section class="piece' + $(if ($bad) { ' is-bad' } else { '' }) +
        '" id="' + $Name + '" aria-labelledby="h-' + $Name + '" data-role="' + $Name +
        '" data-role-status="' + $r.Status + '">')
    $out.Add('<header class="piece-head"><span class="num" aria-hidden="true">' + $info.Num + '</span>')
    $out.Add('<h2 id="h-' + $Name + '">' + $info.He + ' <span class="en" lang="en" dir="ltr">' + $info.En + '</span></h2>')
    $out.Add('<p class="byline">מאת <span class="agent" lang="en" dir="ltr">' + $Name + '</span> · ' +
        $info.Who + ' · ' + (Get-Chip $r.Status) + $attempt + '</p></header>')

    if (-not $r.HasContent) {
        $out.Add('<p class="void">לא התקבלה תוצאה מהסוכן <span lang="en" dir="ltr">' + $Name +
            '</span>. <span lang="en" dir="ltr">No result from this agent.</span></p>')
    }
    else {
        $flag = ''
        if ($bad) {
            $out.Add('<p class="flag-label">תוכן שלא אושר, מוצג לשקיפות בלבד. <span lang="en" dir="ltr">Not accepted; shown for transparency only.</span></p>')
            $flag = ' flagged'
        }
        if ($Name -eq 'painter') {
            $lines = $r.Content -split "`r?`n"
            $cols = 1
            foreach ($l in $lines) { if ($l.Length -gt $cols) { $cols = $l.Length } }
            $cols = [Math]::Min([Math]::Max($cols, 20), 160)
            $label = 'ASCII art by painter. Topic: ' + $M.Topic
            $out.Add('<figure class="art' + $flag + '"><div class="canvas" style="--cols:' + $cols + '">' +
                '<pre dir="ltr" lang="en" translate="no" role="img" tabindex="0" aria-label="' + (ConvertTo-HtmlText $label) +
                '" data-content="painter">' + "`n" + (ConvertTo-HtmlText $r.Content) + '</pre></div>')
            $out.Add('<figcaption>' + @($lines).Count + ' שורות × ' + $cols +
                ' עמודות, בגופן ברוחב קבוע ומשמאל לימין, בדיוק כפי שצויר. <span lang="en" dir="ltr">Monospace, left-to-right, unaltered.</span></figcaption></figure>')
        }
        else {
            $cls = if ($Name -eq 'poem') { 'verse' } else { 'joke' }
            $out.Add('<p class="' + $cls + $flag + '" dir="rtl" lang="he" data-content="' + $Name + '">' +
                (ConvertTo-HtmlText $r.Content) + '</p>')
        }
    }
    if ($r.Note) {
        $out.Add('<p class="note">הערת אימות: <span dir="auto">' + (ConvertTo-HtmlText $r.Note) + '</span></p>')
    }
    $out.Add('</section>')
    $out -join "`n"
}

function New-RoundPage($M, [bool] $IndexLink) {
    $s = $StatusInfo[$M.Status]
    $titlePrefix = if ($M.Status -eq 'completed') { '' } else { '[' + $s.He + '] ' }
    $title = $titlePrefix + $M.Id + ' · ' + $M.Topic + ' · סבב יצירה L04'
    $desc = 'Creative round ' + $M.Id + ' (' + $s.En + '): ASCII art by painter, a Hebrew poem by poem, a Hebrew joke by joker.'

    $p = New-Object System.Collections.Generic.List[string]
    $p.Add((Get-PageHead $title $desc))
    $p.Add('<body data-round="' + $M.Id + '" data-round-status="' + $M.Status + '">')
    $p.Add('<a class="skip" href="#painter">דלגו ליצירות</a>')
    $p.Add('<div class="rain" aria-hidden="true"></div>')
    $p.Add('<div class="wrap">')
    $p.Add('<header class="masthead">')
    $p.Add('<p class="kicker"><span class="sun" aria-hidden="true"></span><span>סבב יצירה · <span lang="en" dir="ltr">L04 creative round</span></span>' +
        '<span class="round-id" lang="en" dir="ltr">' + $M.Id + '</span>' + (Get-Chip $M.Status) +
        $(if ($IndexLink) { '<a class="backlink" href="index.html">כל הסבבים</a>' } else { '' }) + '</p>')
    $p.Add('<h1 dir="auto">' + (ConvertTo-HtmlText $M.Topic) + '</h1>')
    $p.Add('<p class="dek">הסוכן הראשי (<span lang="en" dir="ltr">master</span>) שלח את הנושא לשלושה סוכני ' +
        '<span lang="en" dir="ltr">Claude Code</span> עצמאיים, שעבדו במקביל. כל יצירה מוצגת כפי שנשלחה, בלי עריכה.</p>')
    $p.Add('<ul class="meta">')
    $p.Add('<li>סטטוס הסבב: <b>' + $s.He + '</b> <span lang="en" dir="ltr">(' + $s.En + ')</span></li>')
    $p.Add('<li>תוצרים מאושרים: <b>' + $M.Done + ' מתוך ' + $RoleInfo.Count + '</b></li>')
    $p.Add('<li>הודעות שנדחו: <b>' + $M.Rejected + '</b></li>')
    $p.Add('</ul>')
    $p.Add('</header>')

    if ($M.Status -ne 'completed') {
        $why = switch ($M.Status) {
            'pending'      { 'הסבב עדיין פתוח וממתין לתוצאות. <span lang="en" dir="ltr">This round is still in progress.</span>' }
            'incomplete'   { 'הסבב נסגר בלי כל התוצאות. <span lang="en" dir="ltr">This round was closed without all results.</span>' }
            'inconsistent' { 'הרשומה מסומנת כהושלמה, אבל חסרות בה תוצאות מאושרות. <span lang="en" dir="ltr">The record says completed, but approved results are missing.</span>' }
            default        { 'סטטוס הסבב ברשומה אינו מוכר. <span lang="en" dir="ltr">The record has an unknown round status.</span>' }
        }
        $p.Add('<div class="banner" role="status"><p><strong>הסבב לא הושלם.</strong> ' + $why + '</p></div>')
    }

    $p.Add('<main>')
    $p.Add((Get-RoleSection 'painter' $M))
    $p.Add('<div class="pair">')
    $p.Add((Get-RoleSection 'poem' $M))
    $p.Add((Get-RoleSection 'joker' $M))
    $p.Add('</div>')
    $p.Add('</main>')
    $p.Add('<footer class="foot">')
    $p.Add('<p>מקור: <code lang="en" dir="ltr">' + (ConvertTo-HtmlText $M.Source) + '</code> · <span lang="en" dir="ltr">SHA-256</span> <code lang="en" dir="ltr">' + $M.Sha256 + '</code></p>')
    $p.Add('<p>הדף נוצר באופן דטרמיניסטי על ידי <code lang="en" dir="ltr">Render-Round.ps1</code>. כל טקסט עבר קידוד <span lang="en" dir="ltr">HTML</span> ונשמר בדיוק כפי שהסוכן שלח אותו. הדף אינו טוען משאבים חיצוניים.</p>')
    $p.Add('</footer>')
    $p.Add('</div>')
    $p.Add('</body>')
    $p.Add('</html>')
    ($p -join "`n") + "`n"
}

function New-IndexPage($Models) {
    $p = New-Object System.Collections.Generic.List[string]
    $p.Add((Get-PageHead 'סבבי יצירה · L04' 'Index of L04 creative rounds rendered from rounds/*.json.'))
    $p.Add('<body data-page="index">')
    $p.Add('<div class="rain" aria-hidden="true"></div>')
    $p.Add('<div class="wrap">')
    $p.Add('<header class="masthead">')
    $p.Add('<p class="kicker"><span class="sun" aria-hidden="true"></span><span>ארכיון · <span lang="en" dir="ltr">L04 multi-agent project</span></span></p>')
    $p.Add('<h1>סבבי יצירה</h1>')
    $p.Add('<p class="dek">כל סבב: ציור <span lang="en" dir="ltr">ASCII</span> של <span lang="en" dir="ltr">painter</span>, שיר של <span lang="en" dir="ltr">poem</span> ובדיחה של <span lang="en" dir="ltr">joker</span>, שנאספו על ידי <span lang="en" dir="ltr">master</span>.</p>')
    $p.Add('</header>')
    $p.Add('<main>')
    if (@($Models).Count -eq 0) {
        $p.Add('<p>אין עדיין סבבים מוצגים.</p>')
    }
    else {
        $p.Add('<ol class="rounds">')
        foreach ($m in $Models) {
            $p.Add('<li data-round="' + $m.Id + '" data-round-status="' + $m.Status + '"><span class="round-id" lang="en" dir="ltr">' + $m.Id +
                '</span><a class="topic" dir="auto" href="' + $m.Id + '.html">' + (ConvertTo-HtmlText $m.Topic) + '</a>' +
                (Get-Chip $m.Status) + '<span class="roles">' + $m.Done + ' / ' + $RoleInfo.Count + ' תוצרים</span></li>')
        }
        $p.Add('</ol>')
    }
    $p.Add('</main>')
    $p.Add('<footer class="foot"><p>נוצר על ידי <code lang="en" dir="ltr">Render-Round.ps1</code> מתוך <code lang="en" dir="ltr">rounds/*.json</code>.</p></footer>')
    $p.Add('</div>')
    $p.Add('</body>')
    $p.Add('</html>')
    ($p -join "`n") + "`n"
}

function Write-Utf8File([string] $File, [string] $Text) {
    $dir = Split-Path -Parent $File
    if ($dir -and -not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
    [System.IO.File]::WriteAllText($File, $Text, (New-Object System.Text.UTF8Encoding($false)))
}

function Resolve-Out([string] $P) { $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($P) }

# --- Main -------------------------------------------------------------------------------
$failed = 0

function Invoke-Render([string] $File, [string] $Target, [string] $ExpectedId, [bool] $IndexLink) {
    try {
        if (-not (Test-Path -LiteralPath $File -PathType Leaf)) { throw 'file not found' }
        $m = Get-RoundModel $File
        if ($ExpectedId -and $m.Id -ne $ExpectedId) {
            throw "the file name says $ExpectedId but the record says $($m.Id)" }
        if (-not $Target) { $Target = Join-Path $OutDir ($m.Id + '.html') }
        Write-Utf8File (Resolve-Out $Target) (New-RoundPage $m $IndexLink)
        Write-Host ("{0}  {1,-12} {2}/3  -> {3}" -f $m.Id, $m.Status, $m.Done, $Target)
        $m
    }
    catch {
        [Console]::Error.WriteLine("ERROR  $(Split-Path -Leaf $File): $($_.Exception.Message). No page written.")
        $null
    }
}

if ($PSCmdlet.ParameterSetName -eq 'File') {
    $m = Invoke-Render (Resolve-Out $Path) $OutFile '' $false
    if ($null -eq $m) { exit 1 }
    exit 0
}

if (-not (Test-Path -LiteralPath $RoundsDir -PathType Container)) {
    [Console]::Error.WriteLine("ERROR  rounds folder not found: $RoundsDir")
    exit 1
}
$all = @(Get-ChildItem -LiteralPath $RoundsDir -File |
    Where-Object { $_.Name -match '^C\d{3}\.json$' } | Sort-Object Name)
$targets = @(if ($PSCmdlet.ParameterSetName -eq 'One') {
    @($all | Where-Object { $_.BaseName -eq $Round })
} else { $all })
if ($PSCmdlet.ParameterSetName -eq 'One' -and $targets.Count -eq 0) {
    [Console]::Error.WriteLine("ERROR  rounds/$Round.json not found")
    exit 1
}

foreach ($f in $targets) {
    $m = Invoke-Render $f.FullName '' $f.BaseName (-not $NoIndex)
    if ($null -eq $m) { $failed++ }
}

if (-not $NoIndex) {
    # The index lists every round that renders cleanly, not only the ones rendered now.
    $models = foreach ($f in $all) {
        try { $m = Get-RoundModel $f.FullName; if ($m.Id -eq $f.BaseName) { $m } } catch { }
    }
    $indexFile = Join-Path $OutDir 'index.html'
    Write-Utf8File (Resolve-Out $indexFile) (New-IndexPage @($models))
    Write-Host "index  $(@($models).Count) round(s)  -> $indexFile"
}

if ($failed) { exit 1 }
exit 0

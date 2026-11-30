#Requires -Version 5.1
<#
.SYNOPSIS
    Shared task board for the L04 agents (milestone 6): one JSON file per board, with
    OS-level locking so concurrent claims can never give one task two owners.

.DESCRIPTION
    Storage: boards/B###.json (UTF-8). It is the authoritative task state.

    Concurrency: every operation runs while holding boards/B###.json.lock open with
    FileShare.None. Windows grants that handle to one process at a time, so the
    read-check-write of a claim is atomic across processes. The lock is a handle, not
    the file's existence: if a process dies, Windows closes the handle and the board is
    free again. Writes go to a temporary file that atomically replaces the board.

    Identity: the acting agent is derived from the caller's working directory: the
    project root is "master", painter/ poem/ joker/ are the specialists of the creative demo,
    and team/<role>/ are the academic team (milestone 9): director (coordinator, same board rights
    as master), writer, publisher, detector, fixer, redteam. -Agent is only
    a cross-check: a different name is refused. This prevents accidental cross-agent
    actions; it is not a security boundary (a process started in another agent's folder
    acts as that agent). Development/operator sessions should only use status and show.

    Statuses: pending -> in_progress (claim) -> completed (complete) | failed (fail).
    failed or abandoned in_progress -> pending (recover, master only). completed is final.

    Each claim issues a lease. complete/fail need the owner AND the current lease, so a
    result from an older claim (before a recovery) is refused. A lease is a guard
    against stale or confused completions, not a secret.

    Results: -ResultStdin reads the result byte-exact from standard input (use a Bash
    heredoc: <<'EOF' ... EOF). This is the recommended form for multi-line text, ASCII art,
    quotes and backslashes. -Result is for short text; there "\n" means a line break and
    "\\" a backslash, and shells may add their own escaping. -ResultFile reads a UTF-8 file.

    This file is saved as UTF-8 with BOM so Windows PowerShell 5.1 reads its Hebrew labels.

    Exit codes: 0 done, 1 refused or error (nothing changed), 3 no task available.

.EXAMPLE
    .\Task-Board.ps1 create -Title "Four seasons"                               # master
.EXAMPLE
    .\Task-Board.ps1 add -Board B001 -Id T1 -Description "..." -Eligible poem,joker
.EXAMPLE
    powershell -NoProfile -File ../Task-Board.ps1 claim -Board B001             # specialist
.EXAMPLE
    powershell -NoProfile -File ../Task-Board.ps1 complete -Board B001 -Id T1 -Lease 1a2b3c4d -Result 'line 1\nline 2'
.EXAMPLE
    .\Task-Board.ps1 status -Board B001
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory, Position = 0)]
    [ValidateSet('create', 'add', 'claim', 'complete', 'fail', 'recover', 'status', 'show', 'render')]
    [string] $Action,

    [string] $Board,
    [string] $Id,
    [string] $Title,
    [string] $Description,
    [string[]] $Eligible,
    [string[]] $DependsOn,
    [string] $Lease,
    [string] $Result,
    [string] $ResultFile,
    [switch] $ResultStdin,
    [string] $Reason,
    [string] $Agent,
    [ValidateRange(1, 10)] [int] $MaxAttempts = 3,
    [ValidateRange(0, 100000)] [double] $StaleMinutes = 15,
    [switch] $Force,
    [string] $BoardDir,
    [string] $OutDir,
    [ValidateRange(0, 600)] [double] $LockTimeoutSeconds = 15
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# Agents capture stdout through a pipe; make Hebrew survive that on Windows PowerShell 5.1.
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }

$Root = $PSScriptRoot
if (-not $BoardDir) { $BoardDir = Join-Path $Root 'boards' }
if (-not $OutDir)   { $OutDir   = Join-Path $Root 'html' }
$Agents   = @('master', 'painter', 'poem', 'joker', 'director', 'writer', 'publisher', 'detector', 'fixer', 'redteam')
$Coordinators = @('master', 'director')                            # may create, add, recover, render
$TeamRoles = @('director', 'writer', 'publisher', 'detector', 'fixer', 'redteam')   # team/<role>/
$Statuses = @('pending', 'in_progress', 'completed', 'failed')
$TimeFmt  = "yyyy-MM-dd HH:mm:ss 'UTC'"   # deliberately not ISO 8601, so PS 7 keeps it a string
$Utf8     = New-Object System.Text.UTF8Encoding($false)
$Strict   = New-Object System.Text.UTF8Encoding($false, $true)
$ObjType  = 'System.Management.Automation.PSCustomObject'

$ResultGiven = $PSBoundParameters.ContainsKey('Result')
$RefusedTag = 'TASKBOARD-REFUSED::'
function Stop-Refused([string] $Message) { throw (New-Object System.InvalidOperationException ($RefusedTag + $Message)) }
function Get-Refusal($ErrorRecord) {
    $e = $ErrorRecord.Exception
    while ($e) { if ($e.Message.StartsWith($RefusedTag)) { return $e.Message.Substring($RefusedTag.Length) }; $e = $e.InnerException }
    $null
}
function Write-Line([string] $Text) { [Console]::Out.WriteLine($Text) }
function Get-Now { [DateTime]::UtcNow.ToString($TimeFmt, [Globalization.CultureInfo]::InvariantCulture) }

function Split-List([string[]] $Values) {
    @($Values | Where-Object { $_ } | ForEach-Object { $_ -split ',' } |
        ForEach-Object { $_.Trim() } | Where-Object { $_ })
}

# --- Identity -----------------------------------------------------------------------------
function Get-CallerAgent {
    $here = [IO.Path]::GetFullPath((Get-Location).ProviderPath).TrimEnd('\')
    $root = [IO.Path]::GetFullPath($Root).TrimEnd('\')
    if ($here -ieq $root) { return 'master' }
    foreach ($r in 'painter', 'poem', 'joker') {
        if ($here -ieq (Join-Path $root $r)) { return $r }
    }
    foreach ($r in $TeamRoles) {
        if ($here -ieq (Join-Path (Join-Path $root 'team') $r)) { return $r }
    }
    $null
}

function Get-Me([string] $Need) {
    $me = Get-CallerAgent
    if (-not $me) {
        Stop-Refused "'$Action' must be run from the project root (master), from painter/, poem/ or joker/, or from team/<role>/. The agent identity comes from the working directory." }
    if ($Agent -and $Agent -ne $me) {
        Stop-Refused "this process runs in the '$me' folder, so it cannot act as '$Agent'. Agents may only act for themselves." }
    if ($Need -eq 'master' -and $Coordinators -contains $me) { return $me }
    if ($Need -and $me -ne $Need) { Stop-Refused "'$Action' is reserved for $Need (you are $me)." }
    $me
}

# --- Storage and locking ------------------------------------------------------------------
function Get-BoardFile([string] $B) {
    if (-not $B) { Stop-Refused 'missing -Board (for example -Board B001).' }
    if ($B -notmatch '^B\d{3}$') { Stop-Refused "invalid board id '$B' (expected B001, B002, ...)." }
    Join-Path $BoardDir "$B.json"
}

function Enter-Lock([string] $LockFile) {
    $dir = Split-Path -Parent $LockFile
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    $sw = [Diagnostics.Stopwatch]::StartNew()
    while ($true) {
        try {
            return [IO.File]::Open($LockFile, [IO.FileMode]::OpenOrCreate, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
        }
        catch {
            $inner = $_.Exception
            while ($inner.InnerException) { $inner = $inner.InnerException }
            if (-not ($inner -is [IO.IOException] -or $inner -is [UnauthorizedAccessException])) { throw }
            if ($sw.Elapsed.TotalSeconds -ge $LockTimeoutSeconds) {
                Stop-Refused "the board is busy (another process holds its lock for more than $LockTimeoutSeconds s). Nothing was changed; try again." }
            Start-Sleep -Milliseconds (Get-Random -Minimum 5 -Maximum 30)
        }
    }
}

function Get-Prop($Obj, [string] $Name) {
    if ($null -eq $Obj -or $Obj.GetType().FullName -ne $ObjType) { return $null }
    $p = $Obj.PSObject.Properties[$Name]
    if (-not $p) { return $null }
    if ($p.Value -is [array]) { return , $p.Value }
    $p.Value
}
function Test-Obj($V) { ($null -ne $V) -and $V.GetType().FullName -eq $ObjType }
function As-Time($V, [string] $Field) {
    if ($null -eq $V) { return $null }
    if ($V -is [DateTime]) { return $V.ToUniversalTime().ToString($TimeFmt, [Globalization.CultureInfo]::InvariantCulture) }
    if ($V -is [string]) { return $V }
    Stop-Refused "malformed board: $Field must be a time string."
}
function As-StrList($V, [string] $Field) {
    if ($null -eq $V) { return , @() }
    if (-not ($V -is [array])) { Stop-Refused "malformed board: $Field must be a list." }
    foreach ($x in $V) { if (-not ($x -is [string])) { Stop-Refused "malformed board: $Field must contain strings." } }
    , @($V)
}

# Reads and validates a board. Refuses (and never rewrites) anything malformed.
function Read-Board([string] $File, [string] $BoardId) {
    if (-not (Test-Path -LiteralPath $File -PathType Leaf)) { Stop-Refused "board $BoardId does not exist." }
    try { $text = [IO.File]::ReadAllText($File, $Strict) }
    catch { Stop-Refused "board $BoardId is not valid UTF-8; nothing was changed." }
    try { $d = $text | ConvertFrom-Json } catch { Stop-Refused "board $BoardId is malformed JSON; nothing was changed." }
    if (-not (Test-Obj $d)) { Stop-Refused "board $BoardId is not a JSON object." }
    if ((Get-Prop $d 'schema') -ne 1) { Stop-Refused "board $BoardId has an unknown schema." }
    if ((Get-Prop $d 'board') -ne $BoardId) { Stop-Refused "board file $BoardId.json says it is board '$(Get-Prop $d 'board')'." }
    $title = Get-Prop $d 'title'
    if (-not ($title -is [string])) { Stop-Refused "board $BoardId has no title." }
    $tasksRaw = Get-Prop $d 'tasks'
    if (-not ($tasksRaw -is [array])) { Stop-Refused "board $BoardId has no task list." }
    $histRaw = Get-Prop $d 'history'
    if ($null -ne $histRaw -and -not ($histRaw -is [array])) { Stop-Refused "board $BoardId has a malformed history." }

    $tasks = New-Object System.Collections.Generic.List[object]
    $ids = @{}
    foreach ($t in $tasksRaw) {
        if (-not (Test-Obj $t)) { Stop-Refused "board $BoardId has a task that is not an object." }
        $tid = Get-Prop $t 'id'
        if (-not ($tid -is [string]) -or $tid -notmatch '^[A-Za-z][A-Za-z0-9_-]{0,31}$') { Stop-Refused "board $BoardId has a task with an invalid id." }
        if ($ids.ContainsKey($tid)) { Stop-Refused "board $BoardId has duplicate task id $tid." }
        $ids[$tid] = $true
        $status = Get-Prop $t 'status'
        if ($Statuses -notcontains $status) { Stop-Refused "task $tid has an invalid status '$status'." }
        $desc = Get-Prop $t 'description'
        if (-not ($desc -is [string]) -or -not $desc.Trim()) { Stop-Refused "task $tid has no description." }
        $elig = As-StrList (Get-Prop $t 'eligible') "task $tid eligible"
        if ($elig.Count -eq 0) { Stop-Refused "task $tid has no eligible agents." }
        foreach ($e in $elig) { if ($Agents -notcontains $e) { Stop-Refused "task $tid lists unknown agent '$e'." } }
        $deps = As-StrList (Get-Prop $t 'depends_on') "task $tid depends_on"
        $owner = Get-Prop $t 'owner'; $lease = Get-Prop $t 'lease'; $res = Get-Prop $t 'result'; $err = Get-Prop $t 'error'
        foreach ($pair in @(@('owner', $owner), @('lease', $lease), @('result', $res))) {
            if ($null -ne $pair[1] -and -not ($pair[1] -is [string])) { Stop-Refused "task $tid field $($pair[0]) must be a string or null." } }
        if ($null -eq $err) { $err = '' }
        $att = Get-Prop $t 'attempts'; $max = Get-Prop $t 'max_attempts'
        if (-not ($att -is [int] -or $att -is [long]) -or $att -lt 0) { Stop-Refused "task $tid has invalid attempts." }
        if (-not ($max -is [int] -or $max -is [long]) -or $max -lt 1) { Stop-Refused "task $tid has invalid max_attempts." }
        if ($status -eq 'in_progress' -and (-not $owner -or -not $lease)) { Stop-Refused "task $tid is in progress without an owner or lease." }
        if ($status -eq 'in_progress') {
            $claimedAt = As-Time (Get-Prop $t 'claimed') "task $tid claimed"
            $parsed = [DateTime]::MinValue
            if (-not $claimedAt -or -not [DateTime]::TryParseExact($claimedAt, $TimeFmt, [Globalization.CultureInfo]::InvariantCulture,
                    [Globalization.DateTimeStyles]::AssumeUniversal, [ref] $parsed)) {
                Stop-Refused "task $tid is in progress without a valid claim time." }
        }
        if ($status -eq 'completed' -and $null -eq $res) { Stop-Refused "task $tid is completed without a result." }
        $tasks.Add([ordered]@{
            id = $tid; description = $desc; eligible = $elig; depends_on = $deps; status = $status
            owner = $owner; lease = $lease; attempts = [int]$att; max_attempts = [int]$max
            result = $res; error = [string]$err
            created = (As-Time (Get-Prop $t 'created') "task $tid created")
            claimed = (As-Time (Get-Prop $t 'claimed') "task $tid claimed")
            finished = (As-Time (Get-Prop $t 'finished') "task $tid finished")
        })
    }
    foreach ($t in $tasks) { foreach ($dep in $t.depends_on) {
        if (-not $ids.ContainsKey($dep)) { Stop-Refused "task $($t.id) depends on unknown task $dep." } } }

    $history = New-Object System.Collections.Generic.List[object]
    foreach ($h in @($histRaw | Where-Object { $null -ne $_ })) {
        if (-not (Test-Obj $h)) { Stop-Refused "board $BoardId has a malformed history entry." }
        $history.Add([ordered]@{ at = (As-Time (Get-Prop $h 'at') 'history at'); agent = [string](Get-Prop $h 'agent')
            action = [string](Get-Prop $h 'action'); task = [string](Get-Prop $h 'task'); detail = [string](Get-Prop $h 'detail') })
    }
    [ordered]@{
        schema = 1; board = $BoardId; title = $title
        created = (As-Time (Get-Prop $d 'created') 'created'); updated = (As-Time (Get-Prop $d 'updated') 'updated')
        tasks = $tasks; history = $history
    }
}

function Save-Board([string] $File, $B) {
    $B.updated = Get-Now
    $doc = [ordered]@{
        schema = 1; board = $B.board; title = $B.title; created = $B.created; updated = $B.updated
        tasks = @($B.tasks | ForEach-Object { $_ }); history = @($B.history | ForEach-Object { $_ })
    }
    $json = ($doc | ConvertTo-Json -Depth 10) -replace "`r`n", "`n"
    $tmp = "$File.$PID.tmp"
    try {
        [IO.File]::WriteAllText($tmp, $json + "`n", $Utf8)
        # Another program (an editor, a sync client, a virus scanner, an agent reading the file)
        # may hold the board file open for a moment, which makes File.Replace fail. Retry
        # briefly; the original file stays intact until the replace succeeds.
        $sw = [Diagnostics.Stopwatch]::StartNew()
        while ($true) {
            try {
                if (Test-Path -LiteralPath $File) { [IO.File]::Replace($tmp, $File, [NullString]::Value) }
                else { [IO.File]::Move($tmp, $File) }
                break
            }
            catch {
                $inner = $_.Exception
                while ($inner.InnerException) { $inner = $inner.InnerException }
                if (-not ($inner -is [IO.IOException] -or $inner -is [UnauthorizedAccessException])) { throw }
                if ($sw.Elapsed.TotalSeconds -ge $LockTimeoutSeconds) {
                    Stop-Refused "another program kept the board file open for more than $LockTimeoutSeconds s, so the change could not be saved. Nothing was changed; close it and try again." }
                Start-Sleep -Milliseconds 50
            }
        }
    }
    finally {
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
    }
}

function Add-History($B, [string] $Who, [string] $What, [string] $TaskId, [string] $Detail = '') {
    $B.history.Add([ordered]@{ at = (Get-Now); agent = $Who; action = $What; task = $TaskId; detail = $Detail })
}

function Find-Task($B, [string] $TaskId) {
    if (-not $TaskId) { Stop-Refused 'missing -Id.' }
    foreach ($t in $B.tasks) { if ($t.id -eq $TaskId) { return $t } }
    Stop-Refused "board $($B.board) has no task $TaskId."
}

function Test-DepsDone($B, $T) {
    foreach ($dep in $T.depends_on) { if ((Find-Task $B $dep).status -ne 'completed') { return $false } }
    $true
}

function Get-Counts($B) {
    $c = [ordered]@{ pending = 0; in_progress = 0; completed = 0; failed = 0; total = $B.tasks.Count }
    foreach ($t in $B.tasks) { $c[$t.status]++ }
    $c
}

function Get-ScriptRef([string] $Me) {
    if ($Me -eq 'master') { 'powershell -NoProfile -File Task-Board.ps1' }
    elseif ($TeamRoles -contains $Me) { 'powershell -NoProfile -File ../../Task-Board.ps1' }   # team/<role>/ (F-024)
    else { 'powershell -NoProfile -File ../Task-Board.ps1' }
}

# Results come in as one argument. "\n" separates lines and "\\" is a literal backslash.
function ConvertFrom-ResultArg([string] $Text) {
    [regex]::Replace($Text, '\\(\\|n)', { param($m) if ($m.Groups[1].Value -eq 'n') { "`n" } else { '\' } })
}

# --- Text views ---------------------------------------------------------------------------
function Write-Status($B) {
    $c = Get-Counts $B
    Write-Line ("BOARD {0} | {1} | completed {2}/{3} | in progress {4} | pending {5} | failed {6}" -f
        $B.board, $B.title, $c.completed, $c.total, $c.in_progress, $c.pending, $c.failed)
    foreach ($t in $B.tasks) {
        $who = if ($t.owner) { $t.owner } else { '-' }
        $deps = if ($t.depends_on.Count) { ' | after ' + ($t.depends_on -join ',') } else { '' }
        Write-Line ("  {0,-4} {1,-11} owner {2,-7} attempt {3}/{4} | eligible {5}{6}" -f
            $t.id, $t.status, $who, $t.attempts, $t.max_attempts, ($t.eligible -join ','), $deps)
        Write-Line ("       task: " + $t.description)
        if ($t.status -eq 'completed') {
            Write-Line ("       result by {0} ({1}):" -f $t.owner, $t.finished)
            foreach ($line in ($t.result -split "`n")) { Write-Line ("         " + $line) }
        }
        if ($t.error) { Write-Line ("       error: " + $t.error) }
    }
}

# --- HTML view ----------------------------------------------------------------------------
function ConvertTo-HtmlText([AllowNull()][AllowEmptyString()][string] $Text) {
    if ([string]::IsNullOrEmpty($Text)) { return '' }
    $t = $Text.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;').Replace('"', '&quot;').Replace("'", '&#39;')
    $t -replace '[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]', [string][char]0xFFFD
}

$Css = @'
:root{--paper:#e8ecee;--sheet:#f8f9f9;--ink:#1c2630;--ink-2:#4a5964;--rule:#c9d2d8;--rain:#8a9daa;--slate:#33485b;--citrus:#d97f26;--citrus-ink:#99500f;--anemone:#b12f39;--olive:#3c6a4c;
--serif:"Frank Ruehl CLM","FrankRuehl","David CLM","David","Times New Roman",serif;--sans:"Segoe UI","Rubik","Assistant","Noto Sans Hebrew","Arial Hebrew",Arial,sans-serif;--mono:"Cascadia Mono","Consolas","DejaVu Sans Mono","Menlo","Courier New",monospace;color-scheme:light dark}
@media (prefers-color-scheme:dark){:root{--paper:#141b21;--sheet:#1b242c;--ink:#e3e8eb;--ink-2:#a9b6bf;--rule:#33414c;--rain:#5d7180;--slate:#9fb6c9;--citrus:#e9974a;--citrus-ink:#f0ad6b;--anemone:#ec6b74;--olive:#7fbf93}}
*,*::before,*::after{box-sizing:border-box}
body{margin:0;background:var(--paper);color:var(--ink);font-family:var(--sans);font-size:1.0625rem;line-height:1.6}
.rain{height:.8rem;background:repeating-linear-gradient(100deg,transparent 0 9px,var(--rain) 9px 10px);opacity:.55}
.wrap{max-width:64rem;margin:0 auto;padding:clamp(1.25rem,4vw,3rem) clamp(1rem,4vw,2.5rem) 3rem}
.masthead{border-bottom:3px double var(--rule);padding-bottom:1.25rem;margin-bottom:1.75rem}
.kicker{display:flex;flex-wrap:wrap;align-items:center;gap:.4rem 1rem;color:var(--ink-2);font-size:.92rem;margin:0}
.sun{width:.8rem;height:.8rem;border-radius:50%;background:var(--citrus);flex:none}
.mono{font-family:var(--mono)}
.id{font-family:var(--mono);font-size:.85rem;color:var(--slate);border:1px solid var(--rule);background:var(--sheet);padding:0 .5rem;border-radius:2px}
h1{font-family:var(--serif);font-size:clamp(2.2rem,7vw,4rem);line-height:1.1;margin:.5rem 0;overflow-wrap:anywhere}
h2{font-family:var(--serif);font-size:1.5rem;margin:2rem 0 .8rem}
.meta{display:flex;flex-wrap:wrap;gap:.35rem 1.4rem;margin:.6rem 0 0;padding:0;list-style:none;font-size:.92rem;color:var(--ink-2)}
.meta b{color:var(--ink)}
.chip{display:inline-block;font-size:.8rem;font-weight:600;padding:0 .6rem;border-radius:999px;border:1.5px solid currentColor;line-height:1.6;white-space:nowrap}
.chip.completed{color:var(--olive)}.chip.in_progress{color:var(--citrus-ink)}.chip.pending{color:var(--slate)}.chip.failed{color:var(--anemone)}
.banner{margin:0 0 1.5rem;padding:.9rem 1.2rem;border:1.5px solid var(--slate);border-inline-start-width:.55rem;background:var(--sheet)}
.banner.done{border-color:var(--olive)}
.tasks{display:grid;gap:1rem;grid-template-columns:repeat(auto-fit,minmax(min(100%,26rem),1fr))}
.task{background:var(--sheet);border:1px solid var(--rule);border-top:4px solid var(--slate);padding:1rem 1.25rem}
.task.completed{border-top-color:var(--olive)}.task.failed{border-top-color:var(--anemone)}.task.in_progress{border-top-color:var(--citrus)}
.task-head{display:flex;flex-wrap:wrap;gap:.4rem .8rem;align-items:center}
.desc{margin:.6rem 0;font-weight:600}
.facts{margin:0;padding:0;list-style:none;font-size:.85rem;color:var(--ink-2)}
.agent{font-family:var(--mono);font-weight:700;color:var(--citrus-ink)}
.result{margin:.8rem 0 0;padding-inline-start:1rem;border-inline-start:3px solid var(--citrus);font-family:var(--serif);font-size:1.3rem;line-height:1.9;white-space:pre-wrap;unicode-bidi:plaintext;text-align:start;overflow-wrap:anywhere}
.result.mono{font-family:var(--mono);font-size:.9rem;line-height:1.3;white-space:pre;overflow-x:auto;direction:ltr;text-align:left;unicode-bidi:isolate;font-variant-ligatures:none}
.err{color:var(--anemone);font-size:.9rem;margin:.6rem 0 0}
.log{width:100%;border-collapse:collapse;font-size:.85rem;background:var(--sheet)}
.log th,.log td{border-bottom:1px solid var(--rule);padding:.35rem .6rem;text-align:start;vertical-align:top}
.log td.t{font-family:var(--mono);white-space:nowrap;direction:ltr;unicode-bidi:isolate}
.scroll{overflow-x:auto}
.foot{margin-top:2rem;padding-top:1rem;border-top:1px solid var(--rule);font-size:.82rem;color:var(--ink-2)}
.skip{position:absolute;inset-inline-start:-999px}.skip:focus{inset-inline-start:1rem;top:1rem;background:var(--sheet);padding:.4rem .8rem;z-index:1}
.sub{font-size:.8rem;font-family:var(--sans);color:var(--ink-2);font-weight:400}
.log caption{text-align:start;font-size:.8rem;color:var(--ink-2);padding:.3rem 0}
a:focus-visible,[tabindex]:focus-visible{outline:3px solid var(--citrus);outline-offset:3px}
@media print{:root{--paper:#fff;--sheet:#fff;--ink:#000;--ink-2:#333;--rule:#999;--rain:#8a9daa;--slate:#000;--citrus:#d97f26;--citrus-ink:#99500f;--anemone:#b12f39;--olive:#3c6a4c}.rain,.skip{display:none}.task{break-inside:avoid}.scroll{overflow:visible}}
'@ -replace "`r`n", "`n"

$StatusHe = @{ pending = 'ממתינה'; in_progress = 'בביצוע'; completed = 'הושלמה'; failed = 'נכשלה' }

function New-BoardPage($B, [string] $SourceName) {
    $H = { param($s) ConvertTo-HtmlText $s }
    $c = Get-Counts $B
    $p = New-Object System.Collections.Generic.List[string]
    $p.Add('<!DOCTYPE html>'); $p.Add('<html lang="he" dir="rtl">'); $p.Add('<head>')
    $p.Add('<meta charset="utf-8">'); $p.Add('<meta name="viewport" content="width=device-width, initial-scale=1">')
    $p.Add('<meta name="color-scheme" content="light dark">')
    $p.Add('<meta name="description" content="' + (& $H ('Shared task board ' + $B.board + ': ' + $c.completed + ' of ' + $c.total + ' tasks completed.')) + '">')
    $p.Add('<title>' + (& $H ($B.board + ' · ' + $B.title + ' · לוח משימות L04')) + '</title>')
    $p.Add('<style>'); $p.Add($Css.TrimEnd()); $p.Add('</style>'); $p.Add('</head>')
    $p.Add('<body data-board="' + $B.board + '">'); $p.Add('<a class="skip" href="#tasks">דלגו למשימות</a>'); $p.Add('<div class="rain" aria-hidden="true"></div>'); $p.Add('<div class="wrap">')
    $p.Add('<header class="masthead">')
    $p.Add('<p class="kicker"><span class="sun" aria-hidden="true"></span><span>לוח משימות משותף · <span lang="en" dir="ltr">L04 shared task board</span></span><span class="id" lang="en" dir="ltr">' + $B.board + '</span></p>')
    $p.Add('<h1 dir="auto">' + (& $H $B.title) + '</h1>')
    $p.Add('<ul class="meta"><li>הושלמו: <b>' + $c.completed + ' מתוך ' + $c.total + '</b></li><li>בביצוע: <b>' + $c.in_progress +
        '</b></li><li>ממתינות: <b>' + $c.pending + '</b></li><li>נכשלו: <b>' + $c.failed + '</b></li><li>עודכן: <span class="mono" dir="ltr">' + (& $H $B.updated) + '</span></li></ul>')
    $p.Add('</header>')
    if ($c.total -gt 0 -and $c.completed -eq $c.total) {
        $p.Add('<p class="banner done" role="status"><strong>הלוח הושלם.</strong> כל משימה בוצעה פעם אחת בדיוק. <span lang="en" dir="ltr">Every task was completed exactly once.</span></p>')
    } else {
        $p.Add('<p class="banner" role="status"><strong>הלוח עדיין פתוח.</strong> <span lang="en" dir="ltr">The board is not complete yet.</span></p>')
    }
    $p.Add('<main>'); $p.Add('<h2>משימות</h2>'); $p.Add('<div class="tasks" id="tasks">')
    foreach ($t in $B.tasks) {
        $p.Add('<article class="task ' + $t.status + '" id="' + (& $H $t.id) + '" data-task="' + (& $H $t.id) + '" data-status="' + $t.status + '">')
        $p.Add('<div class="task-head"><span class="id" lang="en" dir="ltr">' + (& $H $t.id) + '</span><span class="chip ' + $t.status + '">' +
            $StatusHe[$t.status] + ' · <span lang="en">' + $t.status.Replace('_', ' ') + '</span></span></div>')
        $p.Add('<p class="desc" dir="auto">' + (& $H $t.description) + '</p>')
        $owner = if ($t.owner) { '<span class="agent" lang="en" dir="ltr">' + (& $H $t.owner) + '</span>' } else { '—' }
        $facts = '<li>בעלים: ' + $owner + '</li><li>זכאים: <span lang="en" dir="ltr">' + (& $H ($t.eligible -join ', ')) + '</span></li>' +
            '<li>ניסיון: ' + $t.attempts + ' / ' + $t.max_attempts + '</li>'
        if ($t.depends_on.Count) { $facts += '<li>תלויה ב: <span lang="en" dir="ltr">' + (& $H ($t.depends_on -join ', ')) + '</span></li>' }
        if ($t.claimed) { $facts += '<li>נלקחה: <span class="mono" dir="ltr">' + (& $H $t.claimed) + '</span></li>' }
        if ($t.finished) { $facts += '<li>הסתיימה: <span class="mono" dir="ltr">' + (& $H $t.finished) + '</span></li>' }
        $p.Add('<ul class="facts">' + $facts + '</ul>')
        if ($t.status -eq 'completed') {
            # Hebrew text: right-aligned serif; anything else (English, ASCII art): monospace, LTR.
            $cls = if ($t.result -match '[\u0590-\u05FF]') { 'result' } else { 'result mono' }
            $p.Add('<p class="' + $cls + '" dir="auto" data-result="' + (& $H $t.id) + '">' + (& $H $t.result) + '</p>')
        }
        if ($t.error) { $p.Add('<p class="err">שגיאה: <span dir="auto">' + (& $H $t.error) + '</span></p>') }
        $p.Add('</article>')
    }
    $p.Add('</div>')
    $p.Add('<h2 id="log-title">יומן אירועים <span class="sub" lang="en" dir="ltr">event log</span></h2>')
    $p.Add('<div class="scroll" tabindex="0" role="region" aria-labelledby="log-title"><table class="log"><caption>כל שינוי מצב בלוח, לפי סדר הזמן</caption>' +
        '<thead><tr><th scope="col">זמן</th><th scope="col">סוכן</th><th scope="col">פעולה</th><th scope="col">משימה</th><th scope="col">פרטים</th></tr></thead><tbody>')
    foreach ($ev in $B.history) {
        $p.Add('<tr><td class="t">' + (& $H $ev.at) + '</td><td><span class="agent" lang="en" dir="ltr">' + (& $H $ev.agent) + '</span></td><td lang="en" dir="ltr">' +
            (& $H $ev.action) + '</td><td lang="en" dir="ltr">' + (& $H $ev.task) + '</td><td dir="auto">' + (& $H $ev.detail) + '</td></tr>')
    }
    $p.Add('</tbody></table></div>'); $p.Add('</main>')
    $p.Add('<footer class="foot"><p>מקור: <code lang="en" dir="ltr">boards/' + (& $H $SourceName) + '</code> · נוצר על ידי <code lang="en" dir="ltr">Task-Board.ps1 render</code>. כל טקסט עבר קידוד HTML ומוצג כפי שנשמר.</p></footer>')
    $p.Add('</div>'); $p.Add('</body>'); $p.Add('</html>')
    ($p -join "`n") + "`n"
}

# --- Operations ---------------------------------------------------------------------------
function Invoke-Create {
    $coord = Get-Me 'master'
    if (-not $Title -or -not $Title.Trim()) { Stop-Refused 'create needs -Title.' }
    $lock = Enter-Lock (Join-Path $BoardDir '.create.lock')
    try {
        if ($Board) { $file = Get-BoardFile $Board; $id = $Board
            if (Test-Path -LiteralPath $file) { Stop-Refused "board $Board already exists." } }
        else {
            $n = 0
            foreach ($f in @(Get-ChildItem -LiteralPath $BoardDir -File)) {
                $m = [regex]::Match($f.Name, '^B(\d{3})\.json$')
                if ($m.Success) { $n = [Math]::Max($n, [int]$m.Groups[1].Value) }
            }
            $id = 'B{0:D3}' -f ($n + 1); $file = Get-BoardFile $id
        }
        $now = Get-Now
        $b = [ordered]@{ schema = 1; board = $id; title = $Title; created = $now; updated = $now
            tasks = (New-Object System.Collections.Generic.List[object]); history = (New-Object System.Collections.Generic.List[object]) }
        Add-History $b $coord 'create' '' $Title
        Save-Board $file $b
        Write-Line "CREATED $id | title: $Title"
    } finally { $lock.Dispose() }
}

function Invoke-Locked([string] $BoardId, [scriptblock] $Body) {
    $file = Get-BoardFile $BoardId
    $lock = Enter-Lock "$file.lock"
    try { & $Body (Read-Board $file $BoardId) $file } finally { $lock.Dispose() }
}

function Invoke-Add {
    $coord = Get-Me 'master'
    if (-not $Id -or $Id -notmatch '^[A-Za-z][A-Za-z0-9_-]{0,31}$') { Stop-Refused 'add needs a valid -Id (letters, digits, _ or -, starting with a letter).' }
    if (-not $Description -or -not $Description.Trim()) { Stop-Refused 'add needs -Description.' }
    $elig = @(Split-List $Eligible)
    if ($elig.Count -eq 0) { Stop-Refused 'add needs -Eligible (for example -Eligible poem,joker).' }
    foreach ($e in $elig) { if ($Agents -notcontains $e) { Stop-Refused "unknown agent '$e' in -Eligible." } }
    $deps = @(Split-List $DependsOn)
    Invoke-Locked $Board {
        param($b, $file)
        foreach ($t in $b.tasks) { if ($t.id -eq $Id) { Stop-Refused "task $Id already exists on $Board; duplicate tasks are refused." } }
        foreach ($dep in $deps) { Find-Task $b $dep | Out-Null }
        $b.tasks.Add([ordered]@{ id = $Id; description = $Description; eligible = @($elig); depends_on = @($deps); status = 'pending'
            owner = $null; lease = $null; attempts = 0; max_attempts = $MaxAttempts; result = $null; error = ''
            created = (Get-Now); claimed = $null; finished = $null })
        Add-History $b $coord 'add' $Id $Description
        Save-Board $file $b
        Write-Line ("ADDED {0} to {1} | eligible: {2} | depends on: {3}" -f $Id, $Board, ($elig -join ', '), $(if ($deps.Count) { $deps -join ', ' } else { 'none' }))
    }
}

function Invoke-Claim {
    $me = Get-Me ''
    Invoke-Locked $Board {
        param($b, $file)
        foreach ($t in $b.tasks) {
            if ($t.status -eq 'in_progress' -and $t.owner -eq $me) {
                Stop-Refused "you already own $($t.id) on $Board (lease $($t.lease)). Complete or fail it before claiming another task." } }
        $pick = $null
        if ($Id) {
            $t = Find-Task $b $Id
            if ($t.eligible -notcontains $me) { Stop-Refused "$me is not eligible for $Id (eligible: $($t.eligible -join ', '))." }
            if ($t.status -ne 'pending') {
                $by = if ($t.owner) { " by $($t.owner)" } else { '' }
                Stop-Refused "$Id is $($t.status)$by, not pending; it cannot be claimed again." }
            if (-not (Test-DepsDone $b $t)) { Stop-Refused "$Id waits for $($t.depends_on -join ', ') to be completed." }
            $pick = $t
        } else {
            foreach ($t in $b.tasks) {
                if ($t.status -eq 'pending' -and $t.eligible -contains $me -and (Test-DepsDone $b $t)) { $pick = $t; break } }
        }
        if (-not $pick) {
            $c = Get-Counts $b
            Write-Line ("NO-TASK {0} | agent: {1} | completed {2}/{3} | in progress {4} | pending {5} | failed {6}" -f
                $Board, $me, $c.completed, $c.total, $c.in_progress, $c.pending, $c.failed)
            return 3
        }
        $pick.status = 'in_progress'; $pick.owner = $me; $pick.attempts++
        $pick.lease = [guid]::NewGuid().ToString('N').Substring(0, 8)
        $pick.claimed = Get-Now; $pick.finished = $null; $pick.error = ''
        Add-History $b $me 'claim' $pick.id ("attempt $($pick.attempts), lease $($pick.lease)")
        Save-Board $file $b
        Write-Line ("CLAIMED {0} | board: {1} | agent: {2} | lease: {3} | attempt: {4}/{5}" -f $pick.id, $Board, $me, $pick.lease, $pick.attempts, $pick.max_attempts)
        Write-Line ("TASK: " + $pick.description)
        Write-Line ("NEXT: {0} complete -Board {1} -Id {2} -Lease {3} -ResultStdin <<'EOF'" -f (Get-ScriptRef $me), $Board, $pick.id, $pick.lease)
        Write-Line '<your text, exactly as it should be stored>'
        Write-Line 'EOF'
        return 0
    }
}

function Get-OwnedTask($b, [string] $Me, [string] $Verb) {
    $t = Find-Task $b $Id
    if ($t.status -eq 'completed') { Stop-Refused "$Id was already completed by $($t.owner); a second $Verb is refused." }
    if ($t.status -ne 'in_progress') { Stop-Refused "$Id is $($t.status), not in progress; '$Verb' is not a valid transition." }
    if ($t.owner -ne $Me) { Stop-Refused "$Id is owned by $($t.owner), not $Me. Agents may only finish their own tasks." }
    if (-not $Lease) { Stop-Refused "$Verb needs -Lease (printed by claim)." }
    if ($t.lease -ne $Lease) { Stop-Refused "lease $Lease does not match the current claim of $Id. It was recovered and claimed again; this result is stale." }
    $t
}

function Invoke-Complete {
    $me = Get-Me ''
    if (@(@($ResultGiven, [bool]$ResultFile, [bool]$ResultStdin) | Where-Object { $_ }).Count -gt 1) {
        Stop-Refused 'use only one of -Result, -ResultFile and -ResultStdin.' }
    $text = $null
    if ($ResultStdin) {
        if (-not [Console]::IsInputRedirected) { Stop-Refused '-ResultStdin needs the result on standard input (for example a Bash heredoc).' }
        try {
            $ms = New-Object IO.MemoryStream
            [Console]::OpenStandardInput().CopyTo($ms)
            $text = $Strict.GetString($ms.ToArray())
        } catch { Stop-Refused 'cannot read the result from standard input as UTF-8 text.' }
        if ($text.Length -gt 0 -and $text[0] -eq [char]0xFEFF) { $text = $text.Substring(1) }
        $text = $text -replace "`r`n", "`n"
        if ($text.EndsWith("`n")) { $text = $text.Substring(0, $text.Length - 1) }   # the heredoc's final newline
    } elseif ($ResultFile) {
        try { $text = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $ResultFile).ProviderPath, $Strict) }
        catch { Stop-Refused "cannot read -ResultFile as UTF-8 text." }
        $text = $text -replace "`r`n", "`n"
    } elseif ($null -ne $Result) { $text = ConvertFrom-ResultArg $Result }
    if ($null -eq $text -or -not $text.Trim()) { Stop-Refused 'complete needs a non-empty result (-ResultStdin, -Result or -ResultFile).' }
    Invoke-Locked $Board {
        param($b, $file)
        $t = Get-OwnedTask $b $me 'complete'
        $t.status = 'completed'; $t.result = $text; $t.finished = Get-Now; $t.lease = $null
        Add-History $b $me 'complete' $t.id ''
        Save-Board $file $b
        $c = Get-Counts $b
        Write-Line ("COMPLETED {0} | board: {1} | agent: {2} | board progress {3}/{4}" -f $t.id, $Board, $me, $c.completed, $c.total)
        Write-Line ("NEXT: claim again: {0} claim -Board {1}" -f (Get-ScriptRef $me), $Board)
    }
}

function Invoke-Fail {
    $me = Get-Me ''
    if (-not $Reason -or -not $Reason.Trim()) { Stop-Refused 'fail needs -Reason.' }
    Invoke-Locked $Board {
        param($b, $file)
        $t = Get-OwnedTask $b $me 'fail'
        $t.status = 'failed'; $t.error = $Reason; $t.finished = Get-Now; $t.lease = $null
        Add-History $b $me 'fail' $t.id $Reason
        Save-Board $file $b
        Write-Line ("FAILED {0} | board: {1} | agent: {2} | attempt {3}/{4} | master can recover it" -f $t.id, $Board, $me, $t.attempts, $t.max_attempts)
    }
}

function Invoke-Recover {
    $coord = Get-Me 'master'
    Invoke-Locked $Board {
        param($b, $file)
        $t = Find-Task $b $Id
        switch ($t.status) {
            'failed' {
                if ($t.attempts -ge $t.max_attempts -and -not $Force) {
                    Stop-Refused "$Id has used $($t.attempts)/$($t.max_attempts) attempts; use -Force to allow one more." }
                $why = "failed: $($t.error)"
            }
            'in_progress' {
                $since = [DateTime]::ParseExact($t.claimed, $TimeFmt, [Globalization.CultureInfo]::InvariantCulture,
                    [Globalization.DateTimeStyles]::AssumeUniversal -bor [Globalization.DateTimeStyles]::AdjustToUniversal)
                $age = ([DateTime]::UtcNow - $since).TotalMinutes
                if ($age -lt $StaleMinutes -and -not $Force) {
                    Stop-Refused ("{0} was claimed by {1} {2:N1} min ago; it is not abandoned yet (threshold {3} min, or use -Force)." -f $Id, $t.owner, $age, $StaleMinutes) }
                if ($t.attempts -ge $t.max_attempts -and -not $Force) {
                    Stop-Refused "$Id has used $($t.attempts)/$($t.max_attempts) attempts; use -Force to allow one more." }
                $why = "abandoned by $($t.owner)"
            }
            default { Stop-Refused "$Id is $($t.status); only failed or abandoned tasks can be recovered." }
        }
        $prev = $t.owner
        $t.status = 'pending'; $t.owner = $null; $t.lease = $null; $t.claimed = $null; $t.finished = $null
        $t.error = "recovered ($why)"
        Add-History $b $coord 'recover' $t.id ("$why; previous owner $prev" + $(if ($Reason) { "; $Reason" } else { '' }))
        Save-Board $file $b
        Write-Line ("RECOVERED {0} | board: {1} | back to pending | attempts used {2}/{3}" -f $t.id, $Board, $t.attempts, $t.max_attempts)
    }
}

function Invoke-Status {
    if (-not $Board) {
        if (-not (Test-Path -LiteralPath $BoardDir)) { Write-Line 'No boards yet.'; return }
        $files = @(Get-ChildItem -LiteralPath $BoardDir -File | Where-Object { $_.Name -match '^B\d{3}\.json$' } | Sort-Object Name)
        if ($files.Count -eq 0) { Write-Line 'No boards yet.'; return }
        foreach ($f in $files) {
            try { Invoke-Locked $f.BaseName { param($b, $file)
                    $c = Get-Counts $b
                    Write-Line ("{0} | {1} | completed {2}/{3} | in progress {4} | pending {5} | failed {6}" -f $b.board, $b.title, $c.completed, $c.total, $c.in_progress, $c.pending, $c.failed) } }
            catch { $r = Get-Refusal $_; if ($null -eq $r) { throw }; Write-Line ("{0} | REFUSED: {1}" -f $f.BaseName, $r) }
        }
        return
    }
    Invoke-Locked $Board { param($b, $file) Write-Status $b }
}

function Invoke-Show {
    Invoke-Locked $Board {
        param($b, $file)
        $t = Find-Task $b $Id
        $o = [ordered]@{ board = $b.board }
        foreach ($k in $t.Keys) { $o[$k] = $t[$k] }
        Write-Line (($o | ConvertTo-Json -Depth 5) -replace "`r`n", "`n")
    }
}

function Invoke-Render {
    Get-Me 'master' | Out-Null
    Invoke-Locked $Board {
        param($b, $file)
        $page = New-BoardPage $b (Split-Path -Leaf $file)
        if (-not (Test-Path -LiteralPath $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }
        $target = Join-Path $OutDir ("board-{0}.html" -f $b.board)
        [IO.File]::WriteAllText($target, $page, $Utf8)
        Write-Line ("RENDERED {0} -> html/board-{0}.html" -f $b.board)
    }
}

# --- Main ---------------------------------------------------------------------------------
$code = 0
try {
    switch ($Action) {
        'create'   { Invoke-Create }
        'add'      { Invoke-Add }
        'claim'    { $code = Invoke-Claim }
        'complete' { Invoke-Complete }
        'fail'     { Invoke-Fail }
        'recover'  { Invoke-Recover }
        'status'   { Invoke-Status }
        'show'     { Invoke-Show }
        'render'   { Invoke-Render }
    }
}
catch {
    $r = Get-Refusal $_
    if ($null -ne $r) { Write-Line ("REFUSED {0}: {1}" -f $Action, $r) }
    else { Write-Line ("ERROR {0}: {1}" -f $Action, $_.Exception.Message) }
    exit 1
}
exit ([int]$code)

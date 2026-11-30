#Requires -Version 5.1
<#
.SYNOPSIS
    Deterministic tests for Task-Board.ps1 (milestone 6). No dependencies (no Pester).

.DESCRIPTION
    Every operation runs as a separate powershell.exe process from the real agent folders
    (project root = master, painter/, poem/, joker/), as the agents run it. Boards live in a
    temporary folder (-BoardDir), so the real boards/ folder is never touched.

    The concurrency tests start up to 12 real OS processes, hold them at a barrier and
    release them together, then check that exactly one of them won.

    These are automated tests of the script. They are NOT evidence of agent behavior; the
    real multi-agent run is documented separately in docs/task-board-report.md.

    Saved as UTF-8 with BOM so Windows PowerShell 5.1 reads the Hebrew literals.

.EXAMPLE
    powershell -NoProfile -File tests\Test-TaskBoard.ps1
#>
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)   # decode child output as UTF-8

$Root   = Split-Path -Parent $PSScriptRoot
$Script = Join-Path $Root 'Task-Board.ps1'
$Tmp    = Join-Path ([IO.Path]::GetTempPath()) ('l04-board-tests-' + [guid]::NewGuid().ToString('N'))
$BD     = Join-Path $Tmp 'boards'
New-Item -ItemType Directory -Path $BD -Force | Out-Null
$Utf8   = New-Object System.Text.UTF8Encoding($false)
$Strict = New-Object System.Text.UTF8Encoding($false, $true)
$Ps     = (Get-Command powershell -CommandType Application | Select-Object -First 1).Source

$script:Pass = 0; $script:Fail = 0
function Check([string] $Name, [bool] $Cond, [string] $Detail = '') {
    if ($Cond) { $script:Pass++; Write-Host "  [PASS] $Name" -ForegroundColor Green }
    else { $script:Fail++; Write-Host "  [FAIL] $Name  $Detail" -ForegroundColor Red }
}

function Get-Dir([string] $As) {
    switch ($As) { 'master' { $Root } 'outside' { $Tmp } default { Join-Path $Root $As } }
}

# Runs one board operation as a new process in the agent's folder.
function TB([string] $As, [string[]] $A) {
    Push-Location (Get-Dir $As)
    try {
        $out = & $Ps -NoProfile -File $Script @A -BoardDir $BD 2>&1 | Out-String
        @{ Code = $LASTEXITCODE; Out = $out.Trim() }
    } finally { Pop-Location }
}

# Same, with $Text on standard input (as a Bash heredoc would send it).
function TB-Stdin([string] $As, [string[]] $A, [string] $Text) {
    Push-Location (Get-Dir $As)
    $prev = $OutputEncoding
    try {
        $script:OutputEncoding = New-Object System.Text.UTF8Encoding($false)
        $out = $Text | & $Ps -NoProfile -File $Script @A -BoardDir $BD 2>&1 | Out-String
        @{ Code = $LASTEXITCODE; Out = $out.Trim() }
    } finally { $script:OutputEncoding = $prev; Pop-Location }
}

function Get-Board([string] $B = 'B001') {
    [IO.File]::ReadAllText((Join-Path $BD "$B.json"), $Strict) | ConvertFrom-Json
}
function Get-Task([string] $TaskId, [string] $B = 'B001') { (Get-Board $B).tasks | Where-Object { $_.id -eq $TaskId } }
# .NET SHA-256 instead of Get-FileHash: that cmdlet is missing when PS 5.1 is started from an
# agent's Bash with an inherited PSModulePath (F-029).
function Get-Hash([string] $File) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { [BitConverter]::ToString($sha.ComputeHash([IO.File]::ReadAllBytes($File))).Replace('-', '') } finally { $sha.Dispose() }
}

# --- Concurrency harness: N real processes wait at a barrier, then act together ---------
$Helper = Join-Path $Tmp 'race-helper.ps1'
[IO.File]::WriteAllText($Helper, @'
param($Script, $BoardDir, $Ready, $Go, $Action, $Board, $Id, $Lease, $Result)
[IO.File]::WriteAllText($Ready, 'ready')
while (-not (Test-Path -LiteralPath $Go)) { Start-Sleep -Milliseconds 1 }
$a = @{ Board = $Board; BoardDir = $BoardDir }
if ($Id) { $a.Id = $Id }
if ($Lease) { $a.Lease = $Lease }
if ($Result) { $a.Result = $Result }
& $Script $Action @a
exit $LASTEXITCODE
'@, (New-Object System.Text.UTF8Encoding($true)))

function Invoke-Race([string] $Name, [object[]] $Racers) {
    $dir = Join-Path $Tmp ("race-" + $Name); New-Item -ItemType Directory -Path $dir | Out-Null
    $go = Join-Path $dir 'go'
    $procs = @()
    $i = 0
    foreach ($r in $Racers) {
        $i++
        $ready = Join-Path $dir "ready-$i"
        $argList = @('-NoProfile', '-File', "`"$Helper`"", '-Script', "`"$Script`"", '-BoardDir', "`"$BD`"",
            '-Ready', "`"$ready`"", '-Go', "`"$go`"", '-Action', $r.Action, '-Board', $r.Board)
        if ($r['Id']) { $argList += @('-Id', $r['Id']) }
        if ($r['Lease']) { $argList += @('-Lease', $r['Lease']) }
        if ($r['Result']) { $argList += @('-Result', $r['Result']) }
        $p = Start-Process -FilePath $Ps -ArgumentList $argList -WorkingDirectory (Get-Dir $r.As) -PassThru -WindowStyle Hidden `
            -RedirectStandardOutput (Join-Path $dir "out-$i.txt") -RedirectStandardError (Join-Path $dir "err-$i.txt")
        $null = $p.Handle   # cache the handle so ExitCode is available later
        $procs += @{ P = $p; As = $r.As; Out = (Join-Path $dir "out-$i.txt"); Ready = $ready }
    }
    $sw = [Diagnostics.Stopwatch]::StartNew()
    while (@($procs | Where-Object { -not (Test-Path -LiteralPath $_.Ready) }).Count -gt 0) {
        if ($sw.Elapsed.TotalSeconds -gt 60) { throw "race ${Name}: processes did not reach the barrier" }
        Start-Sleep -Milliseconds 20
    }
    [IO.File]::WriteAllText($go, 'go')                       # release all of them at once
    foreach ($x in $procs) { $x.P.WaitForExit() }
    foreach ($x in $procs) {
        $x.Code = $x.P.ExitCode
        $x.Text = [IO.File]::ReadAllText($x.Out, $Utf8)
    }
    , $procs
}

try {
    # --- 1. Board creation and role checks --------------------------------------------
    Write-Host 'Creating boards and tasks'
    $r = TB 'master' @('create', '-Title', 'ארבע עונות — בדיקה')
    Check 'master creates board B001' ($r.Code -eq 0 -and $r.Out -match '^CREATED B001')
    Check 'a specialist cannot create a board' ((TB 'poem' @('create', '-Title', 'x')).Code -eq 1)
    Check 'a process outside the agent folders cannot create a board' ((TB 'outside' @('create', '-Title', 'x')).Code -eq 1)

    $r = TB 'master' @('add', '-Board', 'B001', '-Id', 'T1', '-Description', 'הייקו על החורף', '-Eligible', 'poem,joker')
    Check 'master adds T1 with eligibility poem,joker' ($r.Code -eq 0 -and $r.Out -match 'eligible: poem, joker')
    $null = TB 'master' @('add', '-Board', 'B001', '-Id', 'T2', '-Description', 'הייקו על האביב', '-Eligible', 'poem,joker')
    $r = TB 'master' @('add', '-Board', 'B001', '-Id', 'T3', '-Description', 'סיכום שתלוי בשניים', '-Eligible', 'poem', '-DependsOn', 'T1,T2')
    Check 'a task can depend on other tasks' ($r.Code -eq 0 -and $r.Out -match 'depends on: T1, T2')
    Check 'duplicate task id is refused' ((TB 'master' @('add', '-Board', 'B001', '-Id', 'T1', '-Description', 'x', '-Eligible', 'poem')).Code -eq 1)
    Check 'dependency on an unknown task is refused' ((TB 'master' @('add', '-Board', 'B001', '-Id', 'T9', '-Description', 'x', '-Eligible', 'poem', '-DependsOn', 'T99')).Code -eq 1)
    Check 'unknown agent in eligibility is refused' ((TB 'master' @('add', '-Board', 'B001', '-Id', 'T9', '-Description', 'x', '-Eligible', 'poet')).Code -eq 1)
    Check 'a specialist cannot add tasks' ((TB 'joker' @('add', '-Board', 'B001', '-Id', 'T9', '-Description', 'x', '-Eligible', 'joker')).Code -eq 1)
    Check 'invalid board id is refused' ((TB 'master' @('status', '-Board', '..\x')).Code -eq 1)

    # --- 2. Claims, eligibility, identity, dependencies --------------------------------
    Write-Host 'Claims and ownership'
    Check 'painter is not eligible for T1' ((TB 'painter' @('claim', '-Board', 'B001', '-Id', 'T1')).Code -eq 1)
    $r = TB 'joker' @('claim', '-Board', 'B001', '-Agent', 'poem')
    Check 'joker cannot claim as poem (-Agent mismatch)' ($r.Code -eq 1 -and $r.Out -match "cannot act as 'poem'")
    Check 'a process outside the agent folders cannot claim' ((TB 'outside' @('claim', '-Board', 'B001')).Code -eq 1)
    Check 'a task with unmet dependencies cannot be claimed' ((TB 'poem' @('claim', '-Board', 'B001', '-Id', 'T3')).Code -eq 1)
    $r = TB 'poem' @('claim', '-Board', 'B001')
    Check 'poem claims the first eligible task (T1)' ($r.Code -eq 0 -and $r.Out -match '^CLAIMED T1' -and $r.Out -match 'TASK: הייקו על החורף')
    $lease1 = (Get-Task 'T1').lease
    Check 'claim sets owner, lease, attempt and time' ((Get-Task 'T1').owner -eq 'poem' -and $lease1 -match '^[0-9a-f]{8}$' -and (Get-Task 'T1').attempts -eq 1 -and (Get-Task 'T1').claimed)
    $r = TB 'poem' @('claim', '-Board', 'B001')
    Check 'an agent holds at most one task at a time' ($r.Code -eq 1 -and $r.Out -match 'already own T1')
    $r = TB 'joker' @('claim', '-Board', 'B001', '-Id', 'T1')
    Check 'duplicate claim of an in-progress task is refused' ($r.Code -eq 1 -and $r.Out -match 'in_progress by poem')
    $r = TB 'joker' @('claim', '-Board', 'B001')
    Check 'joker gets the next free task (T2)' ($r.Code -eq 0 -and $r.Out -match '^CLAIMED T2')
    $lease2 = (Get-Task 'T2').lease

    # --- 3. Completion rules and invalid transitions -----------------------------------
    Write-Host 'Completion and transitions'
    $r = TB 'joker' @('complete', '-Board', 'B001', '-Id', 'T1', '-Lease', $lease1, '-Result', 'x')
    Check 'joker cannot complete poem''s task' ($r.Code -eq 1 -and $r.Out -match 'owned by poem')
    Check 'complete with a wrong lease is refused' ((TB 'poem' @('complete', '-Board', 'B001', '-Id', 'T1', '-Lease', '00000000', '-Result', 'x')).Code -eq 1)
    Check 'complete without a result is refused' ((TB 'poem' @('complete', '-Board', 'B001', '-Id', 'T1', '-Lease', $lease1, '-Result', '  ')).Code -eq 1)
    Check 'completing a pending task is an invalid transition' ((TB 'poem' @('complete', '-Board', 'B001', '-Id', 'T3', '-Lease', 'x', '-Result', 'x')).Code -eq 1)
    $haiku = "שלג על חרמון`nג'ירפה בצעיף ארוך`nגשם בשכונה"
    $r = TB 'poem' @('complete', '-Board', 'B001', '-Id', 'T1', '-Lease', $lease1, '-Result', ($haiku -replace "`n", '\n'))
    Check 'owner completes T1' ($r.Code -eq 0 -and $r.Out -match '^COMPLETED T1')
    Check 'Hebrew result (newlines, geresh) stored exactly' ((Get-Task 'T1').result -ceq $haiku)
    Check 'completion clears the lease and records the time' ($null -eq (Get-Task 'T1').lease -and (Get-Task 'T1').finished)
    $r = TB 'poem' @('complete', '-Board', 'B001', '-Id', 'T1', '-Lease', $lease1, '-Result', 'שוב')
    Check 'duplicate completion is refused' ($r.Code -eq 1 -and $r.Out -match 'already completed by poem')
    Check 'result unchanged after the duplicate attempt' ((Get-Task 'T1').result -ceq $haiku)
    Check 'fail on a completed task is refused' ((TB 'poem' @('fail', '-Board', 'B001', '-Id', 'T1', '-Lease', $lease1, '-Reason', 'x')).Code -eq 1)
    Check 'recover on a completed task is refused' ((TB 'master' @('recover', '-Board', 'B001', '-Id', 'T1', '-Force')).Code -eq 1)
    Check 'recover on a pending task is refused' ((TB 'master' @('recover', '-Board', 'B001', '-Id', 'T3', '-Force')).Code -eq 1)

    # --- 4. Failure and recovery ---------------------------------------------------------
    Write-Host 'Failure and recovery'
    $r = TB 'joker' @('fail', '-Board', 'B001', '-Id', 'T2', '-Lease', $lease2, '-Reason', 'בדיקת כישלון')
    Check 'owner can fail its task with a reason' ($r.Code -eq 0 -and (Get-Task 'T2').status -eq 'failed' -and (Get-Task 'T2').error -eq 'בדיקת כישלון')
    Check 'a failed task cannot be claimed' ((TB 'poem' @('claim', '-Board', 'B001', '-Id', 'T2')).Code -eq 1)
    Check 'a specialist cannot recover tasks' ((TB 'joker' @('recover', '-Board', 'B001', '-Id', 'T2')).Code -eq 1)
    $r = TB 'master' @('recover', '-Board', 'B001', '-Id', 'T2')
    Check 'master recovers the failed task to pending' ($r.Code -eq 0 -and (Get-Task 'T2').status -eq 'pending' -and $null -eq (Get-Task 'T2').owner)
    $r = TB 'poem' @('claim', '-Board', 'B001', '-Id', 'T2')
    Check 'recovered task can be claimed again (attempt 2)' ($r.Code -eq 0 -and (Get-Task 'T2').attempts -eq 2 -and (Get-Task 'T2').owner -eq 'poem')
    $r = TB 'joker' @('complete', '-Board', 'B001', '-Id', 'T2', '-Lease', $lease2, '-Result', 'stale')
    Check 'the previous owner''s stale result is refused' ($r.Code -eq 1)
    $lease2b = (Get-Task 'T2').lease
    $r = TB 'master' @('recover', '-Board', 'B001', '-Id', 'T2')
    Check 'a fresh in-progress task is not treated as abandoned' ($r.Code -eq 1 -and $r.Out -match 'not abandoned')
    $r = TB 'master' @('recover', '-Board', 'B001', '-Id', 'T2', '-StaleMinutes', '0')
    Check 'master recovers an abandoned in-progress task' ($r.Code -eq 0 -and (Get-Task 'T2').status -eq 'pending')
    $r = TB 'poem' @('complete', '-Board', 'B001', '-Id', 'T2', '-Lease', $lease2b, '-Result', 'late')
    Check 'a result for a recovered (abandoned) claim is refused' ($r.Code -eq 1)
    $null = TB 'master' @('add', '-Board', 'B001', '-Id', 'T4', '-Description', 'one attempt only', '-Eligible', 'joker', '-MaxAttempts', '1')
    $null = TB 'joker' @('claim', '-Board', 'B001', '-Id', 'T4')
    $null = TB 'joker' @('fail', '-Board', 'B001', '-Id', 'T4', '-Lease', (Get-Task 'T4').lease, '-Reason', 'x')
    Check 'recovery is refused after max attempts' ((TB 'master' @('recover', '-Board', 'B001', '-Id', 'T4')).Code -eq 1)
    Check 'master can force one more attempt' ((TB 'master' @('recover', '-Board', 'B001', '-Id', 'T4', '-Force')).Code -eq 0)

    # --- 5. Dependencies, NO-TASK, persistence ----------------------------------------
    Write-Host 'Dependencies and persistence'
    $null = TB 'poem' @('claim', '-Board', 'B001', '-Id', 'T2')
    $null = TB 'poem' @('complete', '-Board', 'B001', '-Id', 'T2', '-Lease', (Get-Task 'T2').lease, '-Result', 'אביב')
    $r = TB 'poem' @('claim', '-Board', 'B001')
    Check 'dependent task becomes claimable when its dependencies complete' ($r.Code -eq 0 -and $r.Out -match '^CLAIMED T3')
    $r = TB 'joker' @('claim', '-Board', 'B001', '-Id', 'T3')
    Check 'claim with nothing eligible and free gives exit 3 (NO-TASK)' ((TB 'painter' @('claim', '-Board', 'B001')).Code -eq 3)
    $hist = @((Get-Board).history)
    Check 'history records every state change' (@($hist | Where-Object action -eq 'claim').Count -eq 6 -and @($hist | Where-Object action -eq 'recover').Count -eq 3)
    Check 'state survived 40+ separate script processes (persistence)' ((Get-Task 'T1').result -ceq $haiku -and (Get-Task 'T3').owner -eq 'poem')
    Check 'no temporary files are left behind' (@(Get-ChildItem -LiteralPath $BD -Filter '*.tmp').Count -eq 0)
    $r = TB 'outside' @('status', '-Board', 'B001')
    Check 'status is readable from anywhere and prints Hebrew' ($r.Code -eq 0 -and $r.Out -match 'ארבע עונות' -and $r.Out -match 'ג''ירפה בצעיף ארוך')

    # --- 6. Hebrew preservation, result files ------------------------------------------
    Write-Host 'Hebrew text preservation'
    $raw = [IO.File]::ReadAllText((Join-Path $BD 'B001.json'), $Strict)
    Check 'board JSON is UTF-8 with literal Hebrew (no BOM)' ($raw.Contains('הייקו על החורף') -and [IO.File]::ReadAllBytes((Join-Path $BD 'B001.json'))[0] -ne 0xEF)
    $null = TB 'master' @('add', '-Board', 'B001', '-Id', 'T5', '-Description', 'תוצאה מקובץ', '-Eligible', 'joker')
    $null = TB 'joker' @('claim', '-Board', 'B001', '-Id', 'T5')
    $rf = Join-Path $Tmp 'result.txt'
    $fileText = "שורה ראשונה עם ""מירכאות"" ו-English 2026`r`nשורה שנייה\ עם לוכסן הפוך`r`n– מקף ו־מקף עברי"
    [IO.File]::WriteAllText($rf, $fileText, $Utf8)
    $r = TB 'joker' @('complete', '-Board', 'B001', '-Id', 'T5', '-Lease', (Get-Task 'T5').lease, '-ResultFile', $rf)
    Check '-ResultFile keeps quotes, backslashes and Hebrew (CRLF -> LF)' ($r.Code -eq 0 -and (Get-Task 'T5').result -ceq ($fileText -replace "`r`n", "`n"))
    Check '"\\" in -Result is a literal backslash' ((& { $null = TB 'master' @('add', '-Board', 'B001', '-Id', 'T6', '-Description', 'x', '-Eligible', 'joker');
        $null = TB 'joker' @('claim', '-Board', 'B001', '-Id', 'T6');
        $null = TB 'joker' @('complete', '-Board', 'B001', '-Id', 'T6', '-Lease', (Get-Task 'T6').lease, '-Result', 'a\\nb\nc'); (Get-Task 'T6').result }) -ceq "a\nb`nc")

    # Milestone 7 regression (red-team C1): with -Result a line ending in a backslash lost
    # its backslash. -ResultStdin stores text byte-exact, whatever it contains.
    $art = " /\_/\`n( o.o ) ""q"" 'a' \n stays literal \\`n > ^ <  גשם"
    $null = TB 'master' @('add', '-Board', 'B001', '-Id', 'T10', '-Description', 'stdin art', '-Eligible', 'painter')
    $null = TB 'painter' @('claim', '-Board', 'B001', '-Id', 'T10')
    $r = TB-Stdin 'painter' @('complete', '-Board', 'B001', '-Id', 'T10', '-Lease', (Get-Task 'T10').lease, '-ResultStdin') $art
    Check '-ResultStdin stores art byte-exact (trailing backslashes, quotes, literal \n, Hebrew)' ($r.Code -eq 0 -and (Get-Task 'T10').result -ceq $art)
    $null = TB 'master' @('add', '-Board', 'B001', '-Id', 'T11', '-Description', 'x', '-Eligible', 'painter')
    $null = TB 'painter' @('claim', '-Board', 'B001', '-Id', 'T11')
    $r = TB-Stdin 'painter' @('complete', '-Board', 'B001', '-Id', 'T11', '-Lease', (Get-Task 'T11').lease, '-ResultStdin') ''
    Check 'an empty -ResultStdin is refused' ($r.Code -eq 1 -and (Get-Task 'T11').status -eq 'in_progress')
    $r = TB-Stdin 'painter' @('complete', '-Board', 'B001', '-Id', 'T11', '-Lease', (Get-Task 'T11').lease, '-ResultStdin', '-Result', 'x') 'y'
    Check 'two result sources at once are refused' ($r.Code -eq 1 -and $r.Out -match 'only one of')
    $null = TB-Stdin 'painter' @('complete', '-Board', 'B001', '-Id', 'T11', '-Lease', (Get-Task 'T11').lease, '-ResultStdin') 'done'

    # Milestone 7 regression (red-team C3): recovering an abandoned task ignored the attempt limit.
    $null = TB 'master' @('add', '-Board', 'B001', '-Id', 'T12', '-Description', 'one attempt', '-Eligible', 'painter', '-MaxAttempts', '1')
    $r = TB 'painter' @('claim', '-Board', 'B001', '-Id', 'T12')
    Check 'claim prints the -ResultStdin heredoc hint' ($r.Code -eq 0 -and $r.Out -match "-ResultStdin <<'EOF'")
    $r = TB 'master' @('recover', '-Board', 'B001', '-Id', 'T12', '-StaleMinutes', '0')
    Check 'abandoned recovery is refused at the attempt limit' ($r.Code -eq 1 -and $r.Out -match 'attempts' -and (Get-Task 'T12').status -eq 'in_progress')
    $r = TB 'master' @('recover', '-Board', 'B001', '-Id', 'T12', '-StaleMinutes', '0', '-Force')
    Check '-Force allows one more attempt for an abandoned task' ($r.Code -eq 0 -and (Get-Task 'T12').status -eq 'pending')

    # --- 7. Malformed or missing records -----------------------------------------------
    Write-Host 'Malformed and missing boards'
    Check 'missing board is refused' ((TB 'poem' @('claim', '-Board', 'B050')).Code -eq 1)
    $cases = [ordered]@{
        'truncated JSON'             = '{"schema":1,"board":"B060","title":"x","tasks":['
        'wrong schema'               = '{"schema":2,"board":"B060","title":"x","tasks":[]}'
        'board id mismatch'          = '{"schema":1,"board":"B061","title":"x","tasks":[]}'
        'invalid status'             = '{"schema":1,"board":"B060","title":"x","tasks":[{"id":"T1","description":"d","eligible":["poem"],"depends_on":[],"status":"done","owner":null,"lease":null,"attempts":0,"max_attempts":3,"result":null,"error":""}]}'
        'in progress without owner'  = '{"schema":1,"board":"B060","title":"x","tasks":[{"id":"T1","description":"d","eligible":["poem"],"depends_on":[],"status":"in_progress","owner":null,"lease":null,"attempts":1,"max_attempts":3,"result":null,"error":""}]}'
        'in progress, no claim time' = '{"schema":1,"board":"B060","title":"x","tasks":[{"id":"T1","description":"d","eligible":["poem"],"depends_on":[],"status":"in_progress","owner":"poem","lease":"abcd1234","attempts":1,"max_attempts":3,"result":null,"error":"","claimed":null}]}'
        'unknown eligible agent'     = '{"schema":1,"board":"B060","title":"x","tasks":[{"id":"T1","description":"d","eligible":["ghost"],"depends_on":[],"status":"pending","owner":null,"lease":null,"attempts":0,"max_attempts":3,"result":null,"error":""}]}'
        'duplicate task ids'         = '{"schema":1,"board":"B060","title":"x","tasks":[{"id":"T1","description":"d","eligible":["poem"],"depends_on":[],"status":"pending","owner":null,"lease":null,"attempts":0,"max_attempts":3,"result":null,"error":""},{"id":"T1","description":"d","eligible":["poem"],"depends_on":[],"status":"pending","owner":null,"lease":null,"attempts":0,"max_attempts":3,"result":null,"error":""}]}'
        'not an object'              = '[]'
    }
    foreach ($k in $cases.Keys) {
        $f = Join-Path $BD 'B060.json'
        [IO.File]::WriteAllText($f, $cases[$k], $Utf8)
        $before = Get-Hash $f
        $r = TB 'poem' @('claim', '-Board', 'B060')
        Check "refused and unchanged: $k" ($r.Code -eq 1 -and $r.Out -match '^REFUSED' -and (Get-Hash $f) -eq $before)
    }
    [IO.File]::WriteAllBytes((Join-Path $BD 'B060.json'), [byte[]](0x7B, 0xFF, 0xFE, 0x7D))
    Check 'refused: invalid UTF-8 board' ((TB 'master' @('add', '-Board', 'B060', '-Id', 'T1', '-Description', 'x', '-Eligible', 'poem')).Code -eq 1)
    Remove-Item -LiteralPath (Join-Path $BD 'B060.json')

    # --- 8. Lock behavior: held lock times out safely; crashed holder releases it -------
    Write-Host 'Locking'
    $lockFile = Join-Path $BD 'B001.json.lock'
    $holder = Start-Process -FilePath $Ps -PassThru -WindowStyle Hidden -ArgumentList @('-NoProfile', '-Command',
        "`$h=[IO.File]::Open('$lockFile','OpenOrCreate','ReadWrite','None'); Start-Sleep -Seconds 60")
    Start-Sleep -Seconds 2
    $before = Get-Hash (Join-Path $BD 'B001.json')
    $r = TB 'master' @('add', '-Board', 'B001', '-Id', 'T7', '-Description', 'x', '-Eligible', 'poem', '-LockTimeoutSeconds', '1')
    Check 'a held lock makes writers wait, then refuse without changes' ($r.Code -eq 1 -and $r.Out -match 'busy' -and (Get-Hash (Join-Path $BD 'B001.json')) -eq $before)
    Stop-Process -Id $holder.Id -Force; $holder.WaitForExit()
    $r = TB 'master' @('add', '-Board', 'B001', '-Id', 'T7', '-Description', 'x', '-Eligible', 'poem', '-LockTimeoutSeconds', '2')
    Check 'a killed lock holder releases the lock (no stale lock)' ($r.Code -eq 0)
    Check 'an existing but unheld lock file does not block' ((Test-Path -LiteralPath $lockFile) -and $r.Code -eq 0)

    # Milestone 7 regression: another program holding the BOARD file itself (not the lock)
    # used to make File.Replace fail, reporting ERROR and leaving an orphan .tmp file.
    $boardFile = Join-Path $BD 'B001.json'
    function Start-Reader([int] $Seconds) {
        Start-Process -FilePath $Ps -PassThru -WindowStyle Hidden -ArgumentList @('-NoProfile', '-Command',
            "`$h=[IO.File]::Open('$boardFile','Open','Read','Read'); Start-Sleep -Seconds $Seconds")
    }
    $reader = Start-Reader 3
    Start-Sleep -Seconds 1
    $r = TB 'master' @('add', '-Board', 'B001', '-Id', 'T8', '-Description', 'written while a reader holds the file', '-Eligible', 'poem', '-LockTimeoutSeconds', '10')
    $reader.WaitForExit()
    Check 'a short-lived reader of the board file: the write waits and succeeds' ($r.Code -eq 0 -and $null -ne (Get-Task 'T8'))
    Check 'no orphan temporary file after a delayed write' (@(Get-ChildItem -LiteralPath $BD -Filter '*.tmp').Count -eq 0)
    $reader = Start-Reader 60
    Start-Sleep -Seconds 1
    $before = Get-Hash $boardFile
    $r = TB 'master' @('add', '-Board', 'B001', '-Id', 'T9', '-Description', 'x', '-Eligible', 'poem', '-LockTimeoutSeconds', '1')
    Stop-Process -Id $reader.Id -Force; $reader.WaitForExit()
    Check 'a reader that never lets go: refused cleanly, board unchanged' ($r.Code -eq 1 -and $r.Out -match '^REFUSED' -and (Get-Hash $boardFile) -eq $before)
    Check 'no orphan temporary file after a refused write' (@(Get-ChildItem -LiteralPath $BD -Filter '*.tmp').Count -eq 0)

    # --- 9. Real concurrency ---------------------------------------------------------------
    Write-Host 'Concurrency (real processes released together)'
    $null = TB 'master' @('create', '-Title', 'race one task')          # B002
    $null = TB 'master' @('add', '-Board', 'B002', '-Id', 'T1', '-Description', 'contested', '-Eligible', 'poem,joker')
    $racers = @(1..6 | ForEach-Object { @{ As = 'poem'; Action = 'claim'; Board = 'B002'; Id = 'T1' } }) +
              @(1..6 | ForEach-Object { @{ As = 'joker'; Action = 'claim'; Board = 'B002'; Id = 'T1' } })
    $res = Invoke-Race 'one-task' $racers
    $wins = @($res | Where-Object { $_.Code -eq 0 })
    $t = Get-Task 'T1' 'B002'
    Check '12 simultaneous claims of one task: exactly one succeeds' ($wins.Count -eq 1) ("winners: $($wins.Count)")
    Check 'the other 11 are refused' (@($res | Where-Object { $_.Code -eq 1 -and $_.Text -match '^REFUSED' }).Count -eq 11)
    Check 'the board owner is the winning process''s agent' ($wins.Count -eq 1 -and $t.owner -eq $wins[0].As -and $t.attempts -eq 1)
    Check 'exactly one claim recorded in history' (@((Get-Board 'B002').history | Where-Object action -eq 'claim').Count -eq 1)

    $null = TB 'master' @('create', '-Title', 'race many tasks')        # B003
    foreach ($n in 1..6) { $null = TB 'master' @('add', '-Board', 'B003', '-Id', "T$n", '-Description', "task $n", '-Eligible', 'painter,poem,joker') }
    $racers = @()
    foreach ($ag in 'painter', 'poem', 'joker') { $racers += @(1..4 | ForEach-Object { @{ As = $ag; Action = 'claim'; Board = 'B003' } }) }
    $res = Invoke-Race 'many-tasks' $racers
    $wins = @($res | Where-Object { $_.Code -eq 0 })
    $owned = @((Get-Board 'B003').tasks | Where-Object { $_.status -eq 'in_progress' })
    Check '12 simultaneous claims over 6 tasks: one per agent (3 winners)' ($wins.Count -eq 3) ("winners: $($wins.Count)")
    Check 'the winners hold 3 different tasks, one owner each' ($owned.Count -eq 3 -and @($owned.owner | Sort-Object -Unique).Count -eq 3 -and @($owned.id | Sort-Object -Unique).Count -eq 3)
    Check 'each winner''s output names the task it owns on the board' (@($wins | Where-Object {
        $w = $_; $id = ([regex]::Match($w.Text, '^CLAIMED (T\d)')).Groups[1].Value; @($owned | Where-Object { $_.id -eq $id -and $_.owner -eq $w.As }).Count -eq 1 }).Count -eq 3)

    $lease = (Get-Task 'T1' 'B002').lease; $owner = (Get-Task 'T1' 'B002').owner
    $racers = @(1..8 | ForEach-Object { @{ As = $owner; Action = 'complete'; Board = 'B002'; Id = 'T1'; Lease = $lease; Result = "result-$_" } })
    $res = Invoke-Race 'complete' $racers
    $wins = @($res | Where-Object { $_.Code -eq 0 })
    $final = (Get-Task 'T1' 'B002').result
    Check '8 simultaneous completions by the owner: exactly one succeeds' ($wins.Count -eq 1) ("winners: $($wins.Count)")
    Check 'the stored result is the winner''s, never overwritten' ($wins.Count -eq 1 -and $final -match '^result-\d$' -and
        @((Get-Board 'B002').history | Where-Object action -eq 'complete').Count -eq 1)

    # --- 10. HTML view -------------------------------------------------------------------
    Write-Host 'HTML view'
    $null = TB 'master' @('create', '-Title', '<script>alert(1)</script> לוח')   # B004
    $null = TB 'master' @('add', '-Board', 'B004', '-Id', 'T1', '-Description', '</p><img src=x onerror=alert(2)>', '-Eligible', 'poem')
    $null = TB 'poem' @('claim', '-Board', 'B004')
    $null = TB 'poem' @('complete', '-Board', 'B004', '-Id', 'T1', '-Lease', (Get-Task 'T1' 'B004').lease, '-Result', "<b>bold</b>\nשורה")
    $od = Join-Path $Tmp 'html'
    Push-Location $Root
    try { $out = & $Ps -NoProfile -File $Script render -Board B004 -BoardDir $BD -OutDir $od 2>&1 | Out-String } finally { Pop-Location }
    if (-not (Test-Path -LiteralPath (Join-Path $od 'board-B004.html'))) { Write-Host "render output: $out" }
    $html = [IO.File]::ReadAllText((Join-Path $od 'board-B004.html'), $Strict)
    $body = $html.Substring($html.IndexOf('</style>'))
    Check 'render writes html/board-B004.html' ($out -match 'RENDERED B004')
    Check 'board HTML has no live injected markup' (-not ($body -match '(?i)<(script|img)[\s>]') -and -not $body.Contains('<b>bold'))
    Check 'board HTML shows the result exactly (decoded)' ([Net.WebUtility]::HtmlDecode(([regex]::Match($html, '(?s)data-result="T1">(.*?)</p>')).Groups[1].Value) -ceq "<b>bold</b>`nשורה")
    Check 'board HTML is offline and LF-only' (-not ($html -match '(?i)https?://|<link|<[a-z]+[^>]*\ssrc=') -and -not $html.Contains("`r"))
    Check 'only master can render' ((TB 'poem' @('render', '-Board', 'B004')).Code -eq 1)
    # Milestone 7 regression (red-team C4): results were always marked as Hebrew RTL serif.
    Check 'a Hebrew result uses the RTL serif style with dir=auto' ($html -match '<p class="result" dir="auto" data-result="T1">')
    $null = TB 'master' @('add', '-Board', 'B004', '-Id', 'T2', '-Description', 'art', '-Eligible', 'painter')
    $null = TB 'painter' @('claim', '-Board', 'B004', '-Id', 'T2')
    $null = TB-Stdin 'painter' @('complete', '-Board', 'B004', '-Id', 'T2', '-Lease', (Get-Task 'T2' 'B004').lease, '-ResultStdin') " /\_/\`n( o.o )"
    Push-Location $Root
    try { $null = & $Ps -NoProfile -File $Script render -Board B004 -BoardDir $BD -OutDir $od 2>&1 } finally { Pop-Location }
    $html = [IO.File]::ReadAllText((Join-Path $od 'board-B004.html'), $Strict)
    Check 'a non-Hebrew result (ASCII art) uses the monospace LTR style' ($html -match '<p class="result mono" dir="auto" data-result="T2">')
    Check 'the event log is a labelled, focusable region with column headers' ($html -match 'role="region"' -and $html -match '<th scope="col">' -and $html -match '<caption>')

    # The committed board pages must match a fresh render of the committed boards.
    foreach ($bf in @(Get-ChildItem -LiteralPath (Join-Path $Root 'boards') -Filter 'B*.json')) {
        $committed = Join-Path $Root ("html\board-{0}.html" -f $bf.BaseName)
        if (-not (Test-Path -LiteralPath $committed)) { continue }
        $fresh = Join-Path $Tmp 'fresh-html'
        $copy = Join-Path $Tmp 'board-copy'; New-Item -ItemType Directory -Path $copy -Force | Out-Null
        Copy-Item -LiteralPath $bf.FullName -Destination $copy
        Push-Location $Root
        try { $null = & $Ps -NoProfile -File $Script render -Board $bf.BaseName -BoardDir $copy -OutDir $fresh 2>&1 } finally { Pop-Location }
        Check ("committed html/board-{0}.html is up to date" -f $bf.BaseName) (
            [IO.File]::ReadAllText($committed, $Strict) -ceq [IO.File]::ReadAllText((Join-Path $fresh ("board-{0}.html" -f $bf.BaseName)), $Strict))
    }

    # --- Academic team identities (milestone 9): team/<role>/ folders, director = coordinator ---
    $r = TB 'team\writer' @('create', '-Title', 'writer may not create')
    Check 'writer (team/writer) cannot create a board' ($r.Code -eq 1 -and $r.Out -match 'reserved for master \(you are writer\)')
    $r = TB 'team\director' @('create', '-Title', 'academic board')
    Check 'director (team/director) creates a board like master' ($r.Code -eq 0 -and $r.Out -match '^CREATED (B\d{3})')
    $ab = [regex]::Match($r.Out, 'B\d{3}').Value
    $r = TB 'team\director' @('add', '-Board', $ab, '-Id', 'D1', '-Description', 'detect', '-Eligible', 'detector')
    Check 'director adds a task for detector' ($r.Code -eq 0)
    $r = TB 'team\director' @('add', '-Board', $ab, '-Id', 'F1', '-Description', 'fix', '-Eligible', 'fixer', '-DependsOn', 'D1')
    Check 'director adds a dependent fixer task' ($r.Code -eq 0)
    Check 'fixer gets NO-TASK while D1 is open' ((TB 'team\fixer' @('claim', '-Board', $ab)).Code -eq 3)
    Check 'writer is not eligible for D1' ((TB 'team\writer' @('claim', '-Board', $ab, '-Id', 'D1')).Code -eq 1)
    $r = TB 'team\detector' @('claim', '-Board', $ab)
    Check 'detector claims D1 from team/detector' ($r.Code -eq 0 -and $r.Out -match 'CLAIMED D1 .*agent: detector')
    $r = TB 'team\detector' @('claim', '-Board', $ab, '-Agent', 'fixer')
    Check 'detector cannot act as fixer' ($r.Code -eq 1 -and $r.Out -match "cannot act as 'fixer'")
    $r = TB-Stdin 'team\detector' @('complete', '-Board', $ab, '-Id', 'D1', '-Lease', (Get-Task 'D1' $ab).lease, '-ResultStdin') 'F-003 recorded'
    Check 'detector completes D1 through stdin' ($r.Code -eq 0 -and (Get-Task 'D1' $ab).owner -eq 'detector')
    $r = TB 'team\fixer' @('claim', '-Board', $ab)
    Check 'fixer claims F1 once D1 is completed' ($r.Code -eq 0 -and $r.Out -match 'CLAIMED F1 .*agent: fixer')
    Check 'director can recover a task (coordinator right)' ((TB 'team\director' @('recover', '-Board', $ab, '-Id', 'F1', '-Force')).Code -eq 0)
    Check 'redteam cannot recover (coordinator right only)' ((TB 'team\redteam' @('recover', '-Board', $ab, '-Id', 'F1', '-Force')).Code -eq 1)
    Check 'unknown agent in -Eligible is still refused' ((TB 'team\director' @('add', '-Board', $ab, '-Id', 'X1', '-Description', 'x', '-Eligible', 'reviewer')).Code -eq 1)
    Check 'demo master still creates boards' ((TB 'master' @('create', '-Title', 'demo still works')).Code -eq 0)
    # F-024: coordinator actions are logged under the real coordinator; team agents get ../../ in NEXT hints.
    $hist = @((Get-Board $ab).history)
    Check 'history records director (not master) for create, add and recover' (
        @($hist | Where-Object { $_.action -in 'create', 'add', 'recover' -and $_.agent -eq 'director' }).Count -eq 4 -and
        @($hist | Where-Object { $_.agent -eq 'master' }).Count -eq 0)
    $null = TB 'team\director' @('add', '-Board', $ab, '-Id', 'R9', '-Description', 'review', '-Eligible', 'redteam')
    $r = TB 'team\redteam' @('claim', '-Board', $ab, '-Id', 'R9')
    Check 'NEXT hint for a team agent uses ../../Task-Board.ps1' ($r.Out -match 'NEXT: powershell -NoProfile -File \.\./\.\./Task-Board\.ps1 complete')

    $sb = [IO.File]::ReadAllBytes($Script)
    Check 'Task-Board.ps1 is saved as UTF-8 with BOM' ($sb[0] -eq 0xEF -and $sb[1] -eq 0xBB -and $sb[2] -eq 0xBF)
}
finally {
    Remove-Item -LiteralPath $Tmp -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host ''
Write-Host ("{0} passed, {1} failed (PowerShell {2})" -f $script:Pass, $script:Fail, $PSVersionTable.PSVersion)
if ($script:Fail) { exit 1 }
exit 0

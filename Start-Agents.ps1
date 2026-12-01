#Requires -Version 5.1
<#
.SYNOPSIS
    Launches the four L04 agents (master, painter, poem, joker) as independent,
    interactive Claude Code CLI sessions.

.DESCRIPTION
    Opens one Windows Terminal tab per agent, or one PowerShell window per agent when
    Windows Terminal is not available. Each tab runs this script again with -Role. That
    sets the title, changes to the agent's directory, and starts:

        claude --name <role> --permission-mode <mode> "<startup prompt>"

    Claude Code loads the CLAUDE.md in that directory automatically. The --name value
    is the address other sessions use with SendMessage.

    All paths are resolved from the script's own location, so nothing is machine-specific.

.PARAMETER CheckOnly
    Run the preflight checks only. Nothing is launched.

.PARAMETER NoWindowsTerminal
    Use separate PowerShell windows even if Windows Terminal is installed.

.PARAMETER PermissionMode
    Permission mode for all four sessions. Every session gets the same mode, so
    cross-session messages are delivered and not held for approval. Bypass modes are
    deliberately not offered. The default is 'manual', which prompts as usual.

.PARAMETER Team
    demo (default): the L04 creative demo - master, painter, poem, joker.
    academic: the Project Sentinel report team (milestone 9) - director, writer, publisher,
    detector, fixer, redteam, each in team/<role>/.

.PARAMETER Resume
    Resume each agent's most recent local session (claude --continue in the agent's own
    directory) instead of starting a fresh one. The --name, directory and permission mode
    are unchanged, so messaging addresses stay the same. An agent with no local session
    history on this computer and account starts fresh. Sessions never move between
    computers or accounts. Duplicate names are still refused by the preflight.

.PARAMETER Role
    Internal. Used by the launcher to start one agent inside its own tab or window.

.EXAMPLE
    .\Start-Agents.ps1
.EXAMPLE
    .\Start-Agents.ps1 -CheckOnly
.EXAMPLE
    .\Start-Agents.ps1 -Team academic
.EXAMPLE
    .\Start-Agents.ps1 -Team academic -Resume
#>
[CmdletBinding(DefaultParameterSetName = 'Launch')]
param(
    [Parameter(ParameterSetName = 'Launch')]
    [switch] $CheckOnly,

    [Parameter(ParameterSetName = 'Launch')]
    [switch] $NoWindowsTerminal,

    [Parameter(ParameterSetName = 'Launch')]
    [ValidateSet('demo', 'academic')]
    [string] $Team = 'demo',

    [ValidateSet('manual', 'acceptEdits', 'auto', 'dontAsk')]
    [string] $PermissionMode = 'manual',

    [switch] $Resume,

    [Parameter(ParameterSetName = 'Agent', Mandatory)]
    [ValidateSet('master', 'painter', 'poem', 'joker', 'director', 'writer', 'publisher', 'detector', 'fixer', 'redteam')]
    [string] $Role
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Native Windows cross-session messaging requires this version
# (https://code.claude.com/docs/en/cross-session-messaging).
$MinClaudeVersion = [version]'2.1.234'
$Root   = $PSScriptRoot
$Teams = @{
    demo     = [ordered]@{ master = '.'; painter = 'painter'; poem = 'poem'; joker = 'joker' }
    academic = [ordered]@{ director = 'team/director'; writer = 'team/writer'; publisher = 'team/publisher';
                           detector = 'team/detector'; fixer = 'team/fixer'; redteam = 'team/redteam' }
}
if ($PSCmdlet.ParameterSetName -eq 'Agent') {
    $Team = if ($Teams.academic.Contains($Role)) { 'academic' } else { 'demo' }
}
$Agents = $Teams[$Team]
$Label  = if ($Team -eq 'academic') { 'Sentinel' } else { 'L04' }

function Get-AgentDir([string] $Name) {
    [System.IO.Path]::GetFullPath((Join-Path $Root $Agents[$Name]))
}

function Get-StartupPrompt([string] $Name) {
    if ($Team -eq 'academic') {
        return "Startup: you are the $Name agent of the Project Sentinel academic team, as defined in your CLAUDE.md. " +
               "Do not use any tools now. Reply with exactly one line: '$Name ready - ' followed by your " +
               "Responsibility exactly as written in the Identity section of your CLAUDE.md. Then wait for incoming messages."
    }
    if ($Name -eq 'master') {
        return "Startup: you are the master agent of the L04 team, as defined in CLAUDE.md. " +
               "Do not use any tools now. Reply with exactly one line: " +
               "'master ready - give me a request to delegate to painter, poem and joker.' " +
               "Then wait for the user."
    }
    "Startup: you are the $Name agent of the L04 team, as defined in your CLAUDE.md. " +
    "Do not use any tools now. Reply with exactly one line: " +
    "'$Name ready - waiting for TASK messages from master.' " +
    "Then wait for incoming messages."
}

# True when this computer's Claude Code has saved session history for the agent's directory.
# Claude Code stores sessions in <config>/projects/<cwd with non-alphanumerics as '-'>/*.jsonl.
function Test-AgentHistory([string] $Name) {
    $config = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
    $key = (Get-AgentDir $Name) -replace '[^A-Za-z0-9]', '-'
    $dir = Join-Path (Join-Path $config 'projects') $key
    [bool](Get-ChildItem -LiteralPath $dir -Filter '*.jsonl' -File -ErrorAction SilentlyContinue | Select-Object -First 1)
}

# Returns the role names that already have a running Claude Code CLI session with that
# --name on this machine. Session names are machine-wide addresses, so a second session
# with the same name would make SendMessage ambiguous.
function Get-RunningAgentNames([string] $ClaudePath) {
    $procs = @(Get-CimInstance Win32_Process -Filter "Name = 'claude.exe' OR Name = 'node.exe'" |
        Where-Object {
            $_.CommandLine -and (
                ($_.ExecutablePath -and $_.ExecutablePath -eq $ClaudePath) -or
                ($_.Name -eq 'node.exe' -and $_.CommandLine -match 'claude'))
        })
    foreach ($name in $Agents.Keys) {
        $pattern = '(?:^|\s)(?:-n|--name)(?:\s+|=)"?' + $name + '"?(?:\s|$)'
        if ($procs | Where-Object { $_.CommandLine -match $pattern }) { $name }
    }
}

function Test-Preflight {
    $ok = $true
    function Write-Check([bool] $Pass, [string] $Text) {
        if ($Pass) { Write-Host "  [ OK ] $Text" -ForegroundColor Green }
        else       { Write-Host "  [FAIL] $Text" -ForegroundColor Red }
        $Pass
    }

    Write-Host "Preflight checks ($Root)"

    # Sessions started from inside a Claude Code session inherit its environment
    # (CLAUDECODE, CLAUDE_CODE_CHILD_SESSION, ...). They then run as child sessions, which
    # do not register for cross-session messaging. Run the launcher from a normal terminal.
    $nested = [bool]($env:CLAUDECODE -or $env:CLAUDE_CODE_CHILD_SESSION)
    $ok = (Write-Check (-not $nested) $(if ($nested) {
        'Launcher is running inside a Claude Code session. Run it from a normal terminal.'
    } else { 'Running from a normal terminal (not inside a Claude session)' })) -and $ok

    $claude = Get-Command claude -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1
    if (-not (Write-Check ([bool]$claude) 'Claude Code CLI found on PATH')) { return $false }

    $versionText = (& $claude.Source --version 2>&1 | Out-String).Trim()
    $version = if ($versionText -match '(\d+\.\d+\.\d+)') { [version]$Matches[1] } else { $null }
    $ok = (Write-Check ($version -and $version -ge $MinClaudeVersion) `
        "Claude Code version $versionText (need >= $MinClaudeVersion)") -and $ok

    $help = & $claude.Source --help 2>&1 | Out-String
    foreach ($flag in '--name', '--permission-mode') {
        $ok = (Write-Check ($help -match "(?m)^\s+(-\w, )?$([regex]::Escape($flag))\b") `
            "CLI supports $flag") -and $ok
    }
    $ok = (Write-Check ($help -match "`"$PermissionMode`"") `
        "CLI accepts --permission-mode $PermissionMode") -and $ok

    foreach ($name in $Agents.Keys) {
        $md = Join-Path (Get-AgentDir $name) 'CLAUDE.md'
        $ok = (Write-Check (Test-Path -LiteralPath $md -PathType Leaf) `
            "$name directory has CLAUDE.md") -and $ok
    }

    $running = @(Get-RunningAgentNames $claude.Source)
    $ok = (Write-Check ($running.Count -eq 0) $(if ($running.Count) {
        "Sessions already running with these names: $($running -join ', '). Close them first."
    } else { "No session named $(($Agents.Keys) -join '/') is running" })) -and $ok

    $ok
}

# --- Agent mode: runs inside one tab/window and starts a single Claude session --------
if ($PSCmdlet.ParameterSetName -eq 'Agent') {
    $dir = Get-AgentDir $Role
    try { $Host.UI.RawUI.WindowTitle = "$Label - $Role" } catch { }
    Set-Location -LiteralPath $dir
    Write-Host "$Label agent '$Role' starting in $dir" -ForegroundColor Cyan
    if ($env:CLAUDECODE -or $env:CLAUDE_CODE_CHILD_SESSION) {
        Write-Warning 'This shell inherited a Claude session environment, so this agent will run as a child session that cannot be reached for messaging.'
    }
    # Restarting a single agent with -Role skips the launcher preflight, so check here that
    # the name is free: two sessions with one name make SendMessage addressing ambiguous.
    $claudeCmd = Get-Command claude -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($claudeCmd -and (@(Get-RunningAgentNames $claudeCmd.Source) -contains $Role)) {
        Write-Host "A session named '$Role' is already running. Close it first. Nothing was started." -ForegroundColor Red
        return
    }
    $resumeArgs = @()
    if ($Resume) {
        if (Test-AgentHistory $Role) {
            $resumeArgs = @('--continue')
            Write-Host "Resuming the most recent local session of '$Role'." -ForegroundColor Cyan
        } else {
            Write-Host "No local session history for '$Role' on this computer. Starting a fresh session." -ForegroundColor Yellow
        }
    }
    & claude @resumeArgs --name $Role --permission-mode $PermissionMode (Get-StartupPrompt $Role)
    Write-Host "Claude session '$Role' ended. You can close this tab." -ForegroundColor Yellow
    return
}

# --- Launch mode ------------------------------------------------------------------------
if (-not (Test-Preflight)) {
    Write-Host 'Preflight failed. Nothing was launched.' -ForegroundColor Red
    exit 1
}
if ($Resume) {
    foreach ($name in $Agents.Keys) {
        $mode = if (Test-AgentHistory $name) { 'resume latest local session' } else { 'fresh (no local history)' }
        Write-Host "  [INFO] $name`: $mode"
    }
}
if ($CheckOnly) {
    Write-Host 'Preflight passed (-CheckOnly: nothing launched).' -ForegroundColor Green
    return
}

$shellExe = if (Get-Command pwsh -CommandType Application -ErrorAction SilentlyContinue) {
    'pwsh' } else { 'powershell' }
$script = $PSCommandPath
$resumeFlag = if ($Resume) { ' -Resume' } else { '' }
$wt = if (-not $NoWindowsTerminal) {
    Get-Command wt -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
}

# Windows Terminal uses ';' to separate commands, so fall back if a path contains one.
if ($wt -and $Root -notmatch ';') {
    $tabs = foreach ($name in $Agents.Keys) {
        "new-tab --title `"$Label - $name`" --suppressApplicationTitle -d `"$(Get-AgentDir $name)`" " +
        "$shellExe -NoLogo -NoExit -File `"$script`" -Role $name -PermissionMode $PermissionMode$resumeFlag"
    }
    Start-Process -FilePath $wt.Source -ArgumentList ('-w new ' + ($tabs -join ' ; '))
    Write-Host "Opened a Windows Terminal window with tabs: $(($Agents.Keys) -join ', ')."
}
else {
    foreach ($name in $Agents.Keys) {
        Start-Process -FilePath $shellExe -WorkingDirectory (Get-AgentDir $name) -ArgumentList (@(
            '-NoLogo', '-NoExit', '-File', "`"$script`"", '-Role', $name, '-PermissionMode', $PermissionMode) + @(if ($Resume) { '-Resume' }))
    }
    Write-Host "Opened PowerShell windows: $(($Agents.Keys) -join ', ')."
}
Write-Host 'If a tab asks whether to trust the folder, confirm it once in that tab.'

# L04 – Multi-Agent Orchestration with Claude Code CLI

An academic project that shows real communication between **four independent Claude
Code CLI sessions**. Each runs in its own terminal and working directory and talks to
the others through Claude Code's native cross-session messaging (`ListAgents` and
`SendMessage`).

No hub, no agymesh, and no third-party messaging layer is used. Internal subagents and
Agent Teams are deliberately **not** used as a substitute for separate sessions.

## Architecture

```
                    ┌──────────────────────┐
     user  ───────► │  master  (repo root) │
                    └───┬───────┬───────┬──┘
           SendMessage  │       │       │  SendMessage
                ┌───────┘       │       └───────┐
                ▼               ▼               ▼
        ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
        │  painter    │ │  poem       │ │  joker      │
        │  painter/   │ │  poem/      │ │  joker/     │
        │  ASCII art  │ │  4-line     │ │  short      │
        │             │ │  Hebrew poem│ │  Hebrew joke│
        └─────────────┘ └─────────────┘ └─────────────┘
           RESULT messages flow back to master only
```

| Agent     | Working dir | Session name | Role                                       |
|-----------|-------------|--------------|--------------------------------------------|
| Master    | `.`         | `master`     | Splits work, delegates, collects, combines |
| Painter   | `painter/`  | `painter`    | ASCII art                                  |
| Poem      | `poem/`     | `poem`       | Four-line rhyming Hebrew poem              |
| Joker     | `joker/`    | `joker`      | Short Hebrew joke                          |

Each directory has a `CLAUDE.md` that defines the agent's role, communication rules and
boundaries. The message format (`TASK <id>` / `RESULT <id>`) is defined in the root
[`CLAUDE.md`](CLAUDE.md#message-protocol).

### How messaging works (per the official docs)
Source: <https://code.claude.com/docs/en/cross-session-messaging>

- Requires Claude Code **v2.1.234 or later on native Windows**. Nothing needs to be enabled.
- A session is addressed by its **name**. Start it with `claude -n <name>` (or
  `--name`), or set the name later with `/rename <name>`.
- `ListAgents` shows the live sessions on the same machine. `SendMessage` delivers plain
  text, which the receiver handles at its next tool round.
- **Permission-mode caveat:** a message sent to a session that bypasses permission prompts
  is held for approval, unless the sender is in that mode too. All four sessions should
  therefore run in the **same** permission mode (the default, prompting mode is the plan).
- The `crossSessionInbound` setting (`accept` / `hold` / `refuse`) can override this.
  Messages never count as user consent.
- Native Windows and WSL 2 sessions cannot reach each other, so all four agents must run
  in the same environment.

## Requirements
- Windows 10/11 with PowerShell 7+ (Windows PowerShell 5.1 also works)
- Git
- Claude Code CLI v2.1.234 or later, signed in
- Windows Terminal (optional; separate PowerShell windows are used without it)
- GitHub CLI (`gh`), for collaboration only

## Starting the agents
Open a **normal** terminal (not one running inside a Claude Code session) in the
project folder and run:

```powershell
.\Start-Agents.ps1
```

This opens one Windows Terminal window with four tabs: `L04 - master`, `L04 - painter`,
`L04 - poem` and `L04 - joker`. In each tab, the launcher:
- changes to the agent's directory, so Claude Code loads that directory's `CLAUDE.md`;
- runs `claude --name <role> --permission-mode manual "<startup prompt>"`.

Each agent then replies `<role> ready ...` and waits. The specialists wait for
`TASK` messages, and the master waits for your request in its tab.

The first time an agent runs in a folder, Claude Code may ask whether you trust it.
Confirm once in that tab.

| Option | Effect |
|--------|--------|
| `-CheckOnly` | Run the preflight checks only |
| `-NoWindowsTerminal` | Use four separate PowerShell windows instead |
| `-PermissionMode <mode>` | `manual` (default), `acceptEdits`, `auto` or `dontAsk`; bypass modes are not offered |

**Preflight checks** run before anything starts:
- The launcher is not running inside a Claude session.
- `claude` is on PATH and is v2.1.234 or later.
- The installed CLI supports `--name` and `--permission-mode`.
- Each of the four agent directories has a `CLAUDE.md`.
- No session named `master`, `painter`, `poem` or `joker` is already running. Names are
  machine-wide messaging addresses, so a duplicate would make them ambiguous.

To stop the agents, type `/exit` in each tab or close the window.

## Verifying connectivity
With all four agents running, type this in the **master** tab:

```
/mesh-check
```

The optional argument is a run ID; the default is `R<HHMM>`. The skill
(`.claude/skills/mesh-check/SKILL.md`) has the master:
- send `MESH-START` and a `PING` to each specialist;
- end its turn without polling.

Each specialist PINGs the other three, answers every PING with exactly one `PONG`, and then
sends a `MESH-REPORT` to the master. The master shows a 4×4 matrix; all 12 links ✅ means
the full mesh works. Loop protection: no one replies to a PONG or a report, and each run ID
is acted on once.

Last verified result: **12/12** in two runs. See
[`docs/connectivity-report.md`](docs/connectivity-report.md).

**On another computer:** clone the repo, run `.\Start-Agents.ps1` from a normal terminal,
wait for the four `ready` lines, then run `/mesh-check` in the master tab.

## Milestones

| # | Milestone | Status |
|---|-----------|--------|
| 1 | Repo structure, agent roles (`CLAUDE.md`), README, `.gitignore`, handoff | ✅ Done |
| 2 | Terminal launcher `Start-Agents.ps1`: four named, interactive sessions in their own directories, all in the same permission mode, with preflight checks | ✅ Done |
| 3 | Full-mesh PING/PONG with native `ListAgents`/`SendMessage`, the `/mesh-check` skill, and a verified report (12/12) | ✅ Done |
| 4 | Task orchestration: master delegates one combined request and collects all three results | ⏳ |
| 5 | HTML output: master combines the results into an HTML page | ⏳ |
| 6 | Shared task board for task status | ⏳ |
| 7 | Final review, documentation and submission | ⏳ |

## Portability rules
- No absolute paths, usernames, credentials or machine-specific settings in tracked files.
- Personal settings go in `.claude/settings.local.json` or `CLAUDE.local.md`, both
  git-ignored.
- Line endings are normalized by `.gitattributes`.

See [HANDOFF.md](HANDOFF.md) for the current state and next steps.

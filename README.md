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
  text. An **idle** receiver starts a new turn on its own, and a busy one reads the message
  between tool calls. Neither tool asks for permission. Replies go to the message's `from`
  attribute.
- `SendMessage` with `notify_when_idle: true` asks for one notice when the receiver next
  goes idle. If the asker is idle, the notice starts a new turn there. Notices are not
  guaranteed; see Known issues in HANDOFF.md.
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

## Creative rounds
In the **master** tab:

```
/creative-round חורף ישראלי
```

| Command | Effect |
|---|---|
| `/creative-round <topic>` | Start a round: check that all agents are listed, send 3 TASKs in one turn, collect the results |
| `/creative-round status` | Show the open round's state |
| `/creative-round resend <role>` | Send a silent specialist its TASK again |
| `/creative-round close` | End the open round; roles still `pending` become `incomplete` |

**Protocol.** IDs have the form `<round>.<role>`, for example `C001.poem`.
- `TASK C001.poem | to: poem | round: C001 | topic: ...`, followed by explicit
  requirements, from master to the specialist.
- `RESULT C001.poem | from: poem | status: ok`, followed by the work only, from the
  specialist to master.
- `REVISE C001.poem | to: poem | attempt: 2`, followed by the reason. The master asks for a
  fix and never edits the work itself. There are at most 3 attempts.

The master checks the sender (`from-name`), the round ID, duplicates and the content:
- painter: ASCII only, at most 40×60;
- poem: exactly 4 Hebrew rhyming lines;
- joker: Hebrew, at most 4 lines;
- all three: relevant to the topic.

Rejected messages are logged and never answered. TASKs are sent with
`notify_when_idle`. A specialist that goes idle without a result gets one automatic resend.
Idle notices are not guaranteed, so `status`, `resend` and `close` are the manual fallback.

**Output.** `rounds/<round>.json` (UTF-8) is the input for the milestone 5 HTML page:
```json
{ "schema": 1, "round": "C001", "topic": "…", "status": "pending|completed|incomplete",
  "results": { "painter|poem|joker": { "status": "pending|completed|invalid|incomplete",
                                       "attempts": 1, "content": "…", "note": "" } },
  "rejected": [ { "from": "…", "header": "…", "reason": "duplicate|stale|wrong-sender|unrelated" } ] }
```
In `manual` mode the master asks you to approve its writes to `rounds/`.

Results so far: [`docs/creative-rounds-report.md`](docs/creative-rounds-report.md).

## Permissions (what needs a human)
| When | What to do |
|---|---|
| First launch on a machine | Each tab may ask whether you trust the folder. Confirm once per folder |
| Master writes `rounds/*.json` | Approve the write in the master tab ("allow for this session" is fine) |
| Messaging, `ListAgents`, reading skills | Nothing; no prompt |

All agents run in `--permission-mode manual`. Bypass modes are deliberately not supported:
they would put incoming messages on hold, and they remove the safety prompts.

## Troubleshooting and recovery
| Symptom | Fix |
|---|---|
| Preflight: "running inside a Claude Code session" | Run the launcher from a normal terminal. Sessions launched from inside Claude become child sessions that are **not reachable** for messaging |
| Preflight: "Sessions already running with these names" | `/exit` the old agent tabs, or close any other session named master/painter/poem/joker |
| A tab shows the startup text but no `ready` line | It is waiting for the folder-trust prompt. Confirm it |
| `/mesh-check` or a round stalls | In the master tab, `/creative-round status`, then `resend <role>` or `close`. Check that the specialist's tab is still alive |
| `SendMessage` says `Not delivered: this session keeps answering other sessions` | Type any prompt in that session to resume sending (the docs' loop throttle) |
| You edited a `CLAUDE.md` | Relaunch the agents. Running sessions do not reload CLAUDE.md, although skills are reloaded live |
| The script is blocked by execution policy | `Unblock-File .\Start-Agents.ps1`, or run it from `pwsh`, which allows local scripts by default |

## Milestones

| # | Milestone | Status |
|---|-----------|--------|
| 1 | Repo structure, agent roles (`CLAUDE.md`), README, `.gitignore`, handoff | ✅ Done |
| 2 | Terminal launcher `Start-Agents.ps1`: four named, interactive sessions in their own directories, all in the same permission mode, with preflight checks | ✅ Done |
| 3 | Full-mesh PING/PONG with native `ListAgents`/`SendMessage`, the `/mesh-check` skill, and a verified report (12/12) | ✅ Done |
| 4 | `/creative-round`: parallel delegation, validation, round state in `rounds/<id>.json` | ✅ Done |
| 5 | HTML presentation generated from `rounds/*.json` | ⏳ Next |
| 6 | Shared task board showing task status across agents | ⏳ |
| 7 | Final review, demo run, documentation and submission | ⏳ |

Details and recommendations for milestones 5–7 are in [HANDOFF.md](HANDOFF.md#remaining-milestones).

## Prompt documentation
The course requires the original prompts. All of them are recorded verbatim in
[`prompts/`](prompts/README.md): 16 user prompts and answers in chronological order, plus
the exact task messages exchanged between the agents (`prompts/agent-communication/`).
**Every new development session must add its user prompts there.** See the rules at the
end of `prompts/README.md`.

## Portability rules
- No absolute paths, usernames, credentials or machine-specific settings in tracked files.
- Personal settings go in `.claude/settings.local.json` or `CLAUDE.local.md`, both
  git-ignored.
- Line endings are normalized by `.gitattributes`.

See [HANDOFF.md](HANDOFF.md) for the current state and next steps.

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
- Windows 10/11 with PowerShell 7+
- Git
- Claude Code CLI v2.1.234 or later, signed in
- GitHub CLI (`gh`), for collaboration only

## Milestones

| # | Milestone | Status |
|---|-----------|--------|
| 1 | Repo structure, agent roles (`CLAUDE.md`), README, `.gitignore`, handoff | ✅ Done |
| 2 | Terminal launcher: a PowerShell script that opens four Windows Terminal tabs, each running `claude -n <role>` in its own directory, all in the same permission mode | ⏳ |
| 3 | Messaging tests: discovery with `ListAgents`, then PING/PONG between master and each specialist, with real results recorded | ⏳ |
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

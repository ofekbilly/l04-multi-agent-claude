# Handoff

**Current milestone:** 2 of 7 is complete (automated session launch).

## Done
- **Milestone 1:** project structure, a `CLAUDE.md` per agent, the `TASK` / `RESULT`
  protocol, README, `.gitignore`, `.gitattributes`. The repo is the private GitHub repo
  `ofekbilly/l04-multi-agent-claude`, and the partner is a collaborator with write access.
- **Milestone 2:** `Start-Agents.ps1` launches master, painter, poem and joker as four
  independent interactive Claude Code CLI sessions. Each one:
  - runs in its own directory, so it loads that directory's `CLAUDE.md`;
  - is named with `--name <role>`, which is its messaging address;
  - uses the same `--permission-mode`, so messages are delivered and not held;
  - gets a startup prompt, so it announces its role and waits with no manual pasting.

  The launcher uses Windows Terminal tabs, falling back to PowerShell windows. All paths
  come from `$PSScriptRoot`, and preflight checks run before anything starts (see the
  README).
- CLI behavior was checked against `claude --help` for v2.1.332: `-n/--name`,
  `--permission-mode` (choices include `manual`), and the positional `[prompt]` that
  starts an interactive session with a first message.

## Test results (2026-11-30, this machine: Windows 11, pwsh 7.7, Claude Code 2.1.332)
| Test | Result |
|---|---|
| Script parses in pwsh 7 and Windows PowerShell 5.1 | ✅ |
| `-CheckOnly` preflight in pwsh 7 and 5.1 | ✅ all checks pass |
| Launch from a normal terminal (Windows Terminal path) | ✅ 4 tabs open |
| `ListAgents` from another session | ✅ `master`, `painter`, `poem`, `joker` listed as interactive and idle |
| Session registry: name and cwd | ✅ each `nameSource=user`, cwd = root / `painter` / `poem` / `joker` |
| Startup reply (read from each session's transcript) | ✅ each replied `<role> ready ...` with 0 tool calls |
| Second launch while the agents run | ✅ refused: "Sessions already running with these names" |
| Launch from inside a Claude Code session | ✅ refused by preflight (see below) |
| `-NoWindowsTerminal` fallback | ⚠️ not tested end to end (parses, same code path for the agent itself) |

**Finding:** the first test run launched from inside a Claude session. The new sessions
inherited `CLAUDECODE` and `CLAUDE_CODE_CHILD_SESSION`, ran as child sessions, and
**did not register for messaging**. The launcher now detects this and refuses to start.
Always run it from a normal terminal.

## Not done yet (do not assume these work)
- **No message has been sent between the agents yet.** PING/PONG is milestone 3.
- There is no task orchestration, no HTML output and no task board.
- It is not yet verified that specialists ignore the inherited root `CLAUDE.md`. Each
  announced its correct role, but its startup prompt also named that role.

## What the next collaborator needs to know
1. Start the team with `.\Start-Agents.ps1` from a normal terminal in the project folder.
   On a new machine, each folder may ask for trust once.
2. Duplicate detection matches running `claude` processes by `--name`, machine-wide.
   Close other sessions named master, painter, poem or joker first.
3. All four sessions must use the same permission mode. The default is `manual`. Bypass
   modes are intentionally not supported.
4. On a new machine: accept the GitHub invite, run
   `gh repo clone ofekbilly/l04-multi-agent-claude`, set your own `git config user.name`
   and `git config user.email`, and run `gh auth setup-git`.
5. Course PDFs and slides in the root are git-ignored (copyrighted).

## Next step
Milestone 3: from the `master` tab, use `ListAgents`, then PING each specialist with
`SendMessage` and record the real PONG replies. Also check that each specialist follows
its own `CLAUDE.md`.

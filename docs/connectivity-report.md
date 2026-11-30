# Connectivity Report — Milestone 3

**Verdict: ✅ FULL MESH. 12 / 12 directed links verified, in two independent runs.**

| | |
|---|---|
| Date | 2026-11-30 (times below are UTC) |
| Environment | Windows 11, PowerShell 7.7, Claude Code 2.1.332, native Windows (no WSL) |
| Sessions | 4 independent interactive CLI sessions started by `Start-Agents.ps1`, all in `--permission-mode manual` |
| Mechanism | Native `ListAgents` + `SendMessage` only. No subagents, Agent Teams, MCP or external hub |
| Procedure | Project skill `/mesh-check` (`.claude/skills/mesh-check/SKILL.md`) run by the `master` session |
| Runs | `R1407` (first version of the skill), `R1409` (after one rule was refined; see below) |

## How the result was verified
The run was requested from a separate operator session that is not one of the four
agents. That session sent one message to `master`. It then checked the agents'
self-reported result against **independent evidence**: each session's own local transcript,
which records every cross-session message it received and every `SendMessage` it made,
with its delivery result.

A directed link **A → B** counts as verified only when both of these hold:
1. B's transcript shows `PING <run>.A.B` received **from A**, and
2. A's transcript shows the matching `PONG <run>.A.B` received **from B**.

## Discovered agents (`ListAgents`)
| Session | Kind | Working directory (relative to repo) | Name source |
|---|---|---|---|
| `master`  | interactive | `.`        | `--name` (user) |
| `painter` | interactive | `painter/` | `--name` (user) |
| `poem`    | interactive | `poem/`    | `--name` (user) |
| `joker`   | interactive | `joker/`   | `--name` (user) |

## Verified roles (each agent's own PONG)
| Agent | Role it reported | cwd it reported |
|---|---|---|
| master  | coordinator, delegates to painter/poem/joker | `.` |
| painter | ASCII art specialist | `painter` |
| poem    | Hebrew four-line rhyming poem specialist | `poem` |
| joker   | Hebrew short-joke specialist | `joker` |

None of the specialists adopted the master role, even though each also loads the root
`CLAUDE.md`. In both runs they used only `ListAgents`, `SendMessage` and `ToolSearch`
(joker also read the skill file once). None sent `TASK` messages or coordinated other agents.

## 4×4 matrix (rows = sender, columns = recipient)
Identical for R1407 and R1409:

| from \ to | master | painter | poem | joker |
|-----------|:------:|:-------:|:----:|:-----:|
| **master**  | — | ✅ | ✅ | ✅ |
| **painter** | ✅ | — | ✅ | ✅ |
| **poem**    | ✅ | ✅ | — | ✅ |
| **joker**   | ✅ | ✅ | ✅ | — |

- Successful directed links: **12 / 12** in each run.
- Failed links: **none**.
- Messages per run: **31**, all with `SendMessage` reporting success: 3 MESH-START,
  12 PING, 12 PONG, 3 MESH-REPORT, 1 MESH-RESULT.
- Duplicates: **0**. Every message was received exactly once.
- Loops: **none**. No message was sent after MESH-RESULT. PONGs and reports were never
  answered.

## Evidence: R1409 timeline (receiver ← sender, first line of each message)
```
12:10:09  painter <- master   MESH-START R1409 | from: master
12:10:10  master  <- painter  PING R1409.painter.master
12:10:11  poem    <- painter  PING R1409.painter.poem
12:10:12  joker   <- painter  PING R1409.painter.joker
12:10:13  poem    <- master   MESH-START R1409 | from: master
12:10:14  painter <- poem     PONG R1409.painter.poem   | role: Hebrew four-line rhyming poem specialist | cwd: poem
12:10:14  painter <- joker    PONG R1409.painter.joker  | role: Hebrew short-joke specialist | cwd: joker
12:10:16  master  <- poem     PING R1409.poem.master
12:10:17  painter <- poem     PING R1409.poem.painter
12:10:17  joker   <- master   MESH-START R1409 | from: master
12:10:18  joker   <- poem     PING R1409.poem.joker
12:10:18  painter <- master   PING R1409.master.painter
12:10:19  poem    <- painter  PONG R1409.poem.painter   | role: ASCII art specialist | cwd: painter
12:10:19  master  <- joker    PING R1409.joker.master
12:10:19  poem    <- master   PING R1409.master.poem
12:10:20  joker   <- master   PING R1409.master.joker
12:10:20  master  <- painter  PONG R1409.master.painter | role: ASCII art specialist | cwd: painter
12:10:20  painter <- joker    PING R1409.joker.painter
12:10:21  master  <- poem     PONG R1409.master.poem    | role: Hebrew four-line rhyming poem specialist | cwd: poem
12:10:21  poem    <- joker    PING R1409.joker.poem
12:10:22  painter <- master   PONG R1409.painter.master | role: coordinator, delegates to painter/poem/joker | cwd: .
12:10:23  poem    <- master   PONG R1409.poem.master    | role: coordinator, delegates to painter/poem/joker | cwd: .
12:10:23  joker   <- painter  PONG R1409.joker.painter  | role: ASCII art specialist | cwd: painter
12:10:23  joker   <- poem     PONG R1409.joker.poem     | role: Hebrew four-line rhyming poem specialist | cwd: poem
12:10:23  poem    <- joker    PONG R1409.poem.joker     | role: Hebrew short-joke specialist | cwd: joker
12:10:24  joker   <- master   PONG R1409.joker.master   | role: coordinator, delegates to painter/poem/joker | cwd: .
12:10:24  master  <- joker    PONG R1409.master.joker   | role: Hebrew short-joke specialist | cwd: joker
12:10:25  master  <- painter  MESH-REPORT R1409 | pong-from: master, poem, joker | ping-from: master, poem, joker | missing: none
12:10:26  master  <- joker    MESH-REPORT R1409 | pong-from: master, painter, poem | ping-from: master, painter, poem | missing: none
12:10:27  master  <- poem     MESH-REPORT R1409 | pong-from: painter, master, joker | ping-from: painter, master, joker | missing: none
```
The full mesh completed in **about 18 seconds**. Idle sessions processed each incoming
message as a new turn, with no polling and no human input.

## Observations and limitations
- **R1407 found a reporting race.** painter and poem sent `MESH-REPORT` as soon as they
  had 3 PONGs, before joker's PINGs reached them. Their `ping-from` lists were therefore
  incomplete, although every link completed (joker's late PINGs were answered at 12:08:32
  and 12:08:34). Rule 5 of the skill now requires both all PONGs **and** all PINGs
  answered. R1409 confirmed the fix: all three reports were complete.
- **The matrix is based on agents' self-reports.** The master builds it from the
  specialists' MESH-REPORTs. This report also checked it against transcripts, but an
  ordinary `/mesh-check` run does not.
- **No timeout.** If an agent never answers, the master simply never receives that
  report. The master is told to name missing reports when asked and never to fill them in.
- **Same machine only.** Native Windows sessions cannot reach WSL 2 sessions. Reaching
  other computers would require Remote Control, which was not tested.
- **CLAUDE.md edits are not documented to reach running sessions.** The specialists'
  new PING/PONG exception therefore reached them through the MESH-START message and the
  skill, both of which are live.

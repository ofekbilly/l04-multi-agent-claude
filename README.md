# L04 – Multi-Agent Orchestration with Claude Code CLI

Four **independent Claude Code CLI sessions** (a master and three specialists) cooperate
through Claude Code's **native cross-session messaging** (`ListAgents` / `SendMessage`):
- the master delegates creative work and validates the results;
- the specialists produce it;
- results become polished HTML pages through deterministic scripts;
- a shared **task board** lets agents claim and complete work on their own, with OS-level
  protection against duplicate or conflicting ownership.

No hub, MCP relay or third-party messaging is used. Subagents and Agent Teams are
deliberately **not** used as a substitute for separate sessions.

> **Status: project production is complete — 14/14 milestones done. The final report is
> [`report/main.pdf`](report/main.pdf)** (60 pages, all eight chapters, a clean LuaLaTeX build).
> - **Team:** six independent academic agents and 15 Skills ([`report/SKILLS.md`](report/SKILLS.md)).
> - **QA:** 116 findings recorded (F-001 to F-116), all 116 **verified**; 0 open findings;
>   0 `TO-VERIFY` / `TO-FILL` placeholders; seven student-reported incident investigations
>   (INC-001 to INC-007), all verified.
> - **Gates:** G1–G4 and G7–G12 **PASS**; G5 and G6 are best-effort gates (PRD §15).
> - **Reproducibility (G9):** two fresh-clone builds of `a5ac240` give the same page count and the
>   same text SHA-256: content-identical PDFs, not byte-identical (only the trailer `/ID` differs).
> - **Repository:** [github.com/ofekbilly/project-sentinel-multi-agent](https://github.com/ofekbilly/project-sentinel-multi-agent)
>   (public, branch `main`).
> - **Remaining, students only (administrative, not yet done):** the Moodle submission — the
>   `<code>-ex02.pdf` form, the self-grade and the separate uploads.
>
> History by milestone:
> - **Milestone 14:** the students reviewed the M13 candidate
>   ([`report/qa/student-review/SR-M13.md`](report/qa/student-review/SR-M13.md), H01–H18,
>   student-discovered). Board B011 verified each item
>   ([`SR-M13-verification.md`](report/qa/findings/SR-M13-verification.md)) and fixed the confirmed
>   ones through the Skills, the CLS, the shared design data and the figure sources. F-102 to
>   F-116 are verified. Root-cause incidents are in [`INC-001` to `INC-007`](report/qa/incidents/).
>   The author names are on the title page. Gates G2, G3, G4, G7, G8, G9, G10, G11 and G12
>   **PASS** ([`gates.md`](report/qa/gates.md)). CLS v0.14.
> - **Milestone 13:** integration and a full QA round (board B010; F-090 to F-101).
> - **Milestone 12:** **ch5** Alternatives and architecture (8 pp.), **ch6** Work plan (5 pp.) and
>   **ch7** Risks (4 pp.); an early draft of ch8, the executive summary and the abbreviations.
>   All numbers come from one module, `sentinel_plan.py`, with assertions, independently
>   recomputed. Board B009 22/22; F-078 to F-089 verified; CLS v0.12; G2, G3, G4 and G11
>   (partial) **PASS**. The report has 53 pages. Account:
>   [`docs/chapter-wave-3-report.md`](docs/chapter-wave-3-report.md).
> - **Milestone 11** (run on the partner's computer and account):
>   - **ch3** Literature and flagship paper (10 pages; literature matrix, full-text analysis of
>     Du et al. 2024) and **ch4** Market (6 pages; vendor-documented survey, ILLUSTRATIVE
>     bottom-up TAM/SAM/SOM);
>   - 10 new verified sources, including the predictive-analytics gap; 24 sources verified in all;
>   - board B008 24/24, red team NOT ACCEPTED then resolved, **F-055 to F-077 all verified**,
>     `sentinel.cls` v0.11;
>   - gates G2, G3, G4 and G11 (partial) **PASS**; 39-page report builds CLEAN;
>   - the launcher option `-Resume`.
>
>   Intermediate PDF: [`report/intermediate/`](report/intermediate/README.md).
>   Account: [`docs/chapter-wave-2-report.md`](docs/chapter-wave-2-report.md).
> - **Milestone 10:**
>   - 14 verified sources (19 considered);
>   - **chapters 1 and 2 written** (about 7 pages of Hebrew prose, 3 original figures, 2 tables);
>   - an independent detector and red-team QA round;
>   - gates G2, G3 and G4 **PASS**.
>
>   Intermediate PDF: [`report/intermediate/`](report/intermediate/README.md).
>   Account: [`docs/chapter-wave-1-report.md`](docs/chapter-wave-1-report.md).
> - **Infrastructure (milestones 1–7):** complete, verified on two computers.
> - **Milestone 8:** requirements analysis, expert committee (B004) and the PRD for **Project
>   Sentinel**.
> - **Milestone 9:**
>   - a **professional academic team** of six independent sessions (director, writer,
>     publisher, detector, fixer, redteam) with **15 Skills**;
>   - the `report/` LuaLaTeX foundation with a custom class, `sentinel.cls` v0.4;
>   - Python 3.12 for the graphs;
>   - a real Detector → Fixer → verification workflow: **38 findings, 36 verified**;
>   - **gate G1 PASS** after three QA rounds.
> - **Automated tests:** 117 + 107 = 224 passing (milestone 11).
> - **Plan:** milestones 9–14 followed [`report/PLAN.md`](report/PLAN.md); all are complete.

## Academic production team (milestone 9)
| Session | Responsibility | Skills |
|---|---|---|
| `director` | Orchestration, project management, requirements enforcement, final acceptance | `sentinel-director`, `qa-super` |
| `writer` | Academic research, chapter planning, content production | `report-writer` |
| `publisher` | LaTeX architecture, typography, visual identity, figures | `report-publisher` |
| `detector` | Independent detection of factual, technical, structural and visual defects | `report-detector` + `qa-BiDi`, `qa-table`, `qa-code`, `qa-img`, `qa-typeset`, `qa-infra`, `qa-cls-version` |
| `fixer` | Correction of verified defects through Skills or the document class | `report-fixer` |
| `redteam` | Independent critical review | `report-redteam` |

- **Running it:** start the team with `.\Start-Agents.ps1 -Team academic`. Each session runs in
  `team/<role>/` with its own role file. After a restart on the **same** computer and account,
  `.\Start-Agents.ps1 -Team academic -Resume` resumes each agent's most recent local session
  (`claude --continue` in its own folder, same `--name`); an agent without local history starts
  fresh. Sessions never move between computers or accounts, and running names are still refused.
- **Coordination:** the shared task board, `director` being the coordinator.
- **Skills:** listed with their files in [`report/SKILLS.md`](report/SKILLS.md).
- **Registers:** defects in [`report/qa/`](report/qa/README.md), quality gates in
  [`report/qa/gates.md`](report/qa/gates.md).
- **Full milestone account:**
  [`docs/academic-team-report.md`](docs/academic-team-report.md). It includes the Claude
  usage-limit interruption and how the team recovered from it.
- **Demo team:** the creative demo (master, painter, poem, joker) is unchanged.

**Final report ([`report/main.pdf`](report/main.pdf), milestone 14). These are genuine page renders:**

| Title page with the author names | Python sensitivity graph (Figure 5.2) and the original TikZ architecture diagram (Figure 5.3) | Python Gantt with the critical path (Figure 6.2) | Python risk heat matrix, before and after mitigation (Figure 7.1) |
|---|---|---|---|
| ![Title page](docs/screenshots/report-final-title.png) | ![Sensitivity and architecture](docs/screenshots/report-final-sensitivity-architecture.png) | ![Gantt](docs/screenshots/report-final-gantt.png) | ![Risk heat matrix](docs/screenshots/report-final-risk-heatmap.png) |

Earlier snapshots from milestones 9 to 12 follow, for the record.

| Typography test (CLS v0.4): Hebrew with English terms, numbers, currency, a Slate assumption box and lists | Table (caption above, status cue) and a Python graph labelled SYNTHETIC |
|---|---|
| ![Mixed Hebrew-English page](docs/screenshots/typography-v04-mixed-text.png) | ![Table and graph page](docs/screenshots/typography-v04-table-graph.png) |

| Report, chapter 1 (milestone 10): concept figure 1.1 with Hebrew prose and IEEE citations | Report, chapter 2: objectives and requirements tables |
|---|---|
| ![Chapter 1 with figure 1.1](docs/screenshots/report-M10-fig1-1.png) | ![Requirements table](docs/screenshots/report-M10-requirements-table.png) |

| Report, chapter 3 (milestone 11): literature matrix (Table 3.1) | Report, chapter 4: capability radar (Figure 4.1, ILLUSTRATIVE) | Report, chapter 4: TAM/SAM/SOM (Figure 4.2, ILLUSTRATIVE) |
|---|---|---|
| ![Literature matrix](docs/screenshots/report-M11-literature-matrix.png) | ![Capability radar](docs/screenshots/report-M11-ch4-radar.png) | ![TAM SAM SOM](docs/screenshots/report-M11-tam-sam-som.png) |

| Report, chapter 5 (milestone 12): weighted decision matrix and sensitivity | Report, chapter 6: Gantt with critical path | Report, chapter 7: risk heat matrix before and after mitigation |
|---|---|---|
| ![Decision matrix](docs/screenshots/report-M12-decision-matrix.png) | ![Gantt](docs/screenshots/report-M12-gantt.png) | ![Risk heat matrix](docs/screenshots/report-M12-risk-heatmap.png) |

![Board B006: QA rounds Q2 and Q3 and the G1 decision, run by the academic team](docs/screenshots/board-B006-desktop.png)

## Assignment 02: Project Sentinel preliminary report
The agent team built here now produces the course's **preliminary report** (דוח מכין):
*Project Sentinel: a multi-agent AI system for predictive project risk management and
proactive failure prevention* (in Hebrew: מערכת מבוססת צוות סוכני בינה מלאכותית לחיזוי
סיכונים ומניעת כשלים בפרויקטים ארגוניים). The report **plans** the proposed system; the
system itself is not implemented.

**Two different things, kept apart:**
- **Implemented (this repository):** the report-production infrastructure. It has independent
  Claude Code sessions, native messaging, the task board, Skills, the `sentinel.cls` class, the
  build and QA tools, and the QA records. All of it ran for real, with logs.
- **Proposed only (the report's subject):** the enterprise Project Sentinel system. Its
  architecture, numbers, schedule and risks are design judgements or ILLUSTRATIVE values. Nothing
  in the report is an empirical result of Sentinel.

| Document | Content |
|---|---|
| [Requirements analysis](academic/planning/01-requirements-analysis.md) | Each requirement from the assignment PDF, the Moodle instructions, the preliminary-report booklet and the lesson summaries, with source and class (mandatory / recommended / own decision) |
| [Traceability matrix v2](academic/planning/02-requirements-traceability-matrix.md) | Requirement → artifact → quality gate → milestone → status |
| [Committee reports](academic/planning/03-committee-reports.md) · [Consolidation](academic/planning/04-committee-consolidation.md) | Verbatim reports of the expert committee, the cross red team, the chair's decisions and the operator's independent verification |
| [**PRD**](report/PRD.md) | Vision, problem, objectives and scope of Sentinel; the report's structure, standards, LaTeX and design specification, agent roles (Writer, Detector, Fixer, red team), quality gates, risks, definition of done |
| [Production plan](report/PLAN.md) | Milestones 9–14 under the 2026-12-01 deadline |

The expert committee on board B004:
1. Three agents worked independently: **poem** on the academic requirements, **joker** on
   project planning, and **painter** on publication and quality.
2. Each then red-teamed another's report.
3. The **master** consolidated the results with ACCEPT/MODIFY/REJECT decisions.

There was no human input during the run.

![Board B004: the Project Sentinel expert committee, rendered by the master](docs/screenshots/board-B004-desktop.png)

![Creative round C004 rendered by the master](docs/screenshots/C004-desktop.png)

## Contents
[Architecture](#architecture) · [Agents](#agents) · [Messaging](#how-native-messaging-works) ·
[Quick start](#quick-start) · [Skills and commands](#skills-and-commands) ·
[Creative rounds and HTML](#creative-rounds-and-html-pages) · [Task board](#shared-task-board) ·
[Verified results](#verified-results) · [Compatibility](#cross-machine-compatibility) ·
[Permissions](#permissions) · [Limitations and recovery](#known-limitations-and-recovery) ·
[Documentation](#documentation-and-prompt-history)

## Architecture
```
                         user / operator (a development session; sends ONE request message)
                                         │
                                         ▼
                     ┌──────────────────────────────────────┐
                     │  master  (project root)               │  skills: /mesh-check,
                     │  delegates · validates · coordinates  │  /creative-round, /task-board
                     └──┬──────────────┬──────────────┬─────┘
          SendMessage   │ TASK / REVISE │ BOARD-OPEN   │        ▲ RESULT / BOARD-REPORT
                        ▼               ▼              ▼        │ (SendMessage)
                 ┌───────────┐   ┌───────────┐   ┌───────────┐  │
                 │  painter  │   │   poem    │   │   joker   │──┘
                 │ ASCII art │   │ Hebrew    │   │ Hebrew    │   + PING/PONG full mesh
                 │ painter/  │   │ poems     │   │ jokes     │     (12 directed links)
                 └─────┬─────┘   └─────┬─────┘   └─────┬─────┘
                       │ claim / complete (Task-Board.ps1, OS file lock)
                       ▼               ▼               ▼
        boards/B###.json  ◄── authoritative task state ──►  html/board-B###.html
        rounds/C###.json  ──► Render-Round.ps1 (deterministic) ──►  html/C###.html
```
Each agent runs in its own terminal tab and working directory, which loads that
directory's `CLAUDE.md` role file. All four run in the same permission mode (`manual`).

## Agents
| Session | Directory | Responsibility | Talks to |
|---|---|---|---|
| `master` | `.` | Splits requests into tasks, delegates (`TASK`), validates (`REVISE`, at most 3 attempts), records round state, runs the renderers, coordinates task boards. **Never writes creative content itself** | Everyone |
| `painter` | `painter/` | ASCII art: printable ASCII, at most 40×60, English words only | master (plus PING/PONG) |
| `poem` | `poem/` | Four-line rhyming Hebrew poems (AABB/ABAB) | master (plus PING/PONG) |
| `joker` | `joker/` | Short, classroom-friendly Hebrew jokes (at most 4 lines) | master (plus PING/PONG) |
| operator | anywhere | A development session (not an agent). It sends **one request message** to `master` to run a test, and never impersonates an agent | master |

Specialists also take **task-board tasks** they are made eligible for, even outside their
usual genre (for example Hebrew haiku, or a red-team review).

## How native messaging works
Source: <https://code.claude.com/docs/en/cross-session-messaging>. Requires Claude Code
**v2.1.234 or later** on native Windows; nothing needs to be enabled.
- **Addressing.** A session is addressed by its **name**. The launcher starts each agent with
  `claude --name <role>`. `ListAgents` shows the live sessions on the machine.
- **Delivery.** `SendMessage` delivers plain text. An idle receiver starts a new turn by
  itself; a busy one reads the message between tool calls. Replies go to the message's
  `from` address.
- **Idle notices.** `notify_when_idle: true` asks for one notice when the receiver goes
  idle. It is used to detect a specialist that stopped without answering. Notices are not
  guaranteed.
- **Same permission mode.** All agents must run in the same mode, because a session that
  bypasses permissions holds incoming messages for approval.
- **Message formats.** Messages are self-contained text with a header line: `TASK`,
  `RESULT`, `REVISE`, `PING`/`PONG`, `MESH-START`/`MESH-REPORT`, `BOARD-OPEN`/`BOARD-REPORT`.
  They are defined in [`CLAUDE.md`](CLAUDE.md#message-protocol) and the skills. Running
  sessions don't reload `CLAUDE.md`, which is why each message carries its own rules.
- **Asynchronous.** Nobody polls. Agents send and end their turn, and replies arrive as new
  turns.

## Quick start
Requirements:
- Windows 10/11 with Windows PowerShell 5.1 or PowerShell 7;
- Git;
- Claude Code ≥ 2.1.234, signed in;
- optionally Windows Terminal (otherwise four PowerShell windows), and `gh` for
  collaborators.

```powershell
gh repo clone ofekbilly/project-sentinel-multi-agent; cd project-sentinel-multi-agent
.\Start-Agents.ps1 -CheckOnly     # preflight only
.\Start-Agents.ps1                # from a NORMAL terminal, not inside Claude Code
```
Confirm the folder-trust prompt once per tab, and wait for four `<role> ready …` lines. Then,
in the **master** tab:
```
/mesh-check                                   # expect 12/12
/creative-round חורף ישראלי                    # approve the rounds/ write and the renderer
/task-board create <request>                  # e.g. four haiku tasks for poem and joker
```
Open `html\index.html`, `html\C###.html` or `html\board-B###.html` in a browser. They are
self-contained and work offline.

| Launcher option | Effect |
|---|---|
| `-CheckOnly` | Preflight checks only: not nested in Claude, CLI version, `--name`/`--permission-mode` support, role files present, no session already using an agent name |
| `-NoWindowsTerminal` | Four PowerShell windows instead of tabs |
| `-PermissionMode <mode>` | `manual` (default), `acceptEdits`, `auto` or `dontAsk`. Bypass modes are not offered |
| `-Role <role>` | Restart **one** agent in its tab. It refuses if a session with that name is already running |

## Skills and commands
| Skill (run in the master tab) | Purpose |
|---|---|
| [`/mesh-check [run-id]`](.claude/skills/mesh-check/SKILL.md) | Full-mesh PING/PONG test of all 12 directed links, with a 4×4 matrix and each agent's reported role and cwd |
| [`/creative-round <topic> \| status \| resend <role> \| close \| render [<round>]`](.claude/skills/creative-round/SKILL.md) | One round: 3 parallel TASKs, validation, REVISE, `rounds/C###.json`, then the HTML page |
| [`/task-board status \| create \| start \| recover \| render`](.claude/skills/task-board/SKILL.md) | Shared task board: create tasks with eligibility and dependencies, notify agents, recover failed or abandoned tasks, show status, render HTML |

| Script | Purpose | Tests |
|---|---|---|
| [`Start-Agents.ps1`](Start-Agents.ps1) | Launcher with preflight checks (pure ASCII, PS 5.1/7) | Manual and live |
| [`Render-Round.ps1`](Render-Round.ps1) | `rounds/*.json` → `html/C###.html` and `index.html`, deterministic | [`tests/Test-RenderRound.ps1`](tests/Test-RenderRound.ps1), **107/107** |
| [`Task-Board.ps1`](Task-Board.ps1) | `create`, `add`, `claim`, `complete`, `fail`, `recover`, `status`, `show`, `render` | [`tests/Test-TaskBoard.ps1`](tests/Test-TaskBoard.ps1), **96/96** |

```powershell
powershell -NoProfile -File tests\Test-RenderRound.ps1    # 107 passed, 0 failed
powershell -NoProfile -File tests\Test-TaskBoard.ps1      #  96 passed, 0 failed (~1-2 min, real processes)
```

## Creative rounds and HTML pages
**Protocol.** IDs have the form `<round>.<role>`, for example `C004.poem`.
- **TASK.** The master sends `TASK C004.poem | to: poem | round: C004 | topic: …`, followed
  by the full requirements.
- **RESULT.** The specialist answers `RESULT C004.poem | from: poem | status: ok` with its
  work only.
- **Validation.** The master checks:
  - the sender (`from-name`), the round and duplicates;
  - the content: painter ASCII only within 40×60; poem exactly 4 rhyming Hebrew lines;
    joker Hebrew, at most 4 lines; all relevant to the topic.
- **Corrections.** Invalid work gets `REVISE`, at most 3 attempts. The master never edits
  creative text. Rejected messages are logged, never answered.
- **State.** Kept in `rounds/C###.json`; `status`, `resend` and `close` are the manual
  recovery commands.

When a round completes or is closed, the master runs
`powershell -NoProfile -File Render-Round.ps1 -Round C###`.

| Rule | How it's met |
|---|---|
| **Honest status** | Completed only if the record says so **and** all 3 roles have content. Otherwise a red "not completed" banner. Malformed records get no page (exit 1) |
| **Hebrew and RTL** | `lang="he" dir="rtl"`. Poem and joke are RTL blocks with per-line direction (`unicode-bidi: plaintext`). The art sits in an LTR `<pre>`, monospace, with ligatures off |
| **Safety** | Every text is HTML-escaped, with no scripts and no external requests. The output is byte-for-byte reproducible |
| **Design** | An Israeli-winter palette (blue-grey rain, clementine and anemone accents). Light and dark mode, print stylesheet, phone layout, skip link, focus styles |

| Round C003 "גשם ראשון" (made on computer 2) | Phone width (390 px) | Incomplete round (synthetic **test fixture**) |
|---|---|---|
| ![C003](docs/screenshots/C003-desktop.png) | ![C001 mobile](docs/screenshots/C001-mobile.png) | ![Fixture](docs/screenshots/fixture-incomplete.png) |

More: [C001](docs/screenshots/C001-desktop.png), [C002](docs/screenshots/C002-desktop.png),
[index](docs/screenshots/index-desktop.png).

## Shared task board
`boards/B###.json` is the authoritative task state, and it is changed **only** through
`Task-Board.ps1`. Messages (`BOARD-OPEN`, `BOARD-REPORT`) only announce work and report.

| Guarantee | How |
|---|---|
| **One owner per task, even under simultaneous claims** | Each operation holds an OS lock (`FileShare.None` on `B###.json.lock`) for read → check → write. A crashed holder releases it automatically. Writes are atomic: a temp file, then `File.Replace`, retried while another program briefly holds the file |
| **No accidental cross-agent actions** | The identity is the caller's working directory (root = master, `poem/` = poem). A different `-Agent` is refused. Only the owner holding the current **lease** can complete or fail. This prevents accidents; it is not a security boundary |
| **No duplicates** | A task cannot be claimed, completed or added twice. Each agent holds one task at a time |
| **Valid transitions only** | `pending → in_progress → completed / failed`. Master `recover` returns `failed` or abandoned `in_progress` tasks to `pending`, within the attempt limit (`-Force` overrides). Malformed boards are refused and never rewritten |
| **Dependencies** | `-DependsOn T1,T2`: the task becomes claimable only when T1 and T2 are completed |

**Worker loop.** The `BOARD-OPEN` message tells each agent to:
1. Claim: `powershell -NoProfile -File ../Task-Board.ps1 claim -Board B001`, then do the
   task.
2. Submit it byte-exact with a Bash heredoc:
   ```bash
   powershell -NoProfile -File ../Task-Board.ps1 complete -Board B001 -Id T1 -Lease <lease> -ResultStdin <<'EOF'
   your text, any characters, many lines
   EOF
   ```
   (`-Result 'line\nline'` is for short text only; `-ResultFile` reads a UTF-8 file.)
3. Claim again, and repeat until `NO-TASK` (exit 3).
4. Send one `BOARD-REPORT` to the master.

**By hand.** The project root acts as master; `status` works from anywhere.
```powershell
.\Task-Board.ps1 create -Title "ארבע עונות"
.\Task-Board.ps1 add -Board B001 -Id T1 -Description "הייקו על החורף" -Eligible poem,joker
.\Task-Board.ps1 status -Board B001
```
Exit codes: `0` done, `1` refused (nothing changed), `3` no task available.

| Board B003: 3 workers, planned failure and recovery, art in monospace | Board B001: four seasons (phone) |
|---|---|
| ![B003](docs/screenshots/board-B003-desktop.png) | ![B001 mobile](docs/screenshots/board-B001-mobile.png) |

Design, tests and limitations: [`docs/task-board-report.md`](docs/task-board-report.md).

## Verified results
All live results below were checked against the sessions' own local transcripts. The
transcripts are not committed; the exact messages are in
[`prompts/agent-communication/`](prompts/agent-communication/).

| Live run | Computer | Result |
|---|---|---|
| Mesh R1407, R1409 | 1 | 12/12 each ([report](docs/connectivity-report.md)) |
| Mesh R1452 | 2 | 12/12 ([report](docs/html-presentation-report.md)) |
| Mesh **M7A** (after the red-team fixes) | 2 | **12/12**, 32 messages, no prompts |
| Rounds C001 "חורף ישראלי", C002 "קפה של בוקר" | 1 | 3/3 each, first attempt ([report](docs/creative-rounds-report.md)) |
| Round C003 "גשם ראשון" | 2 | 3/3; the master ran the renderer |
| Round **C004** "נר חנוכה" (after the fixes) | 2 | **3/3**; stored texts byte-identical to the RESULT messages; HTML rendered by the master |
| Board B001: four seasons | 2 | 4/4; poem T1, T3 and joker T2, T4; each exactly once |
| Board B002: red-team review committee | 2 | 4/4; 3 independent reviews and the master's consolidation through a dependency |
| Board **B003**: failure and recovery (after the fixes) | 2 | **5/5**; joker **failed** T4 at attempt 1, the master **recovered** it, poem completed it at attempt 2; painter's ASCII art stored byte-exact via heredoc |
| Mesh **M8A** (milestone 8, after the partner's milestones 5–7 were pulled) | 1 | **12/12**, 32 messages, all delivered |
| Board **B004**: Project Sentinel expert committee | 1 | **7/7**; E1–E3 independent experts, X1–X3 cross red team, C1 chair consolidation through dependencies; every task on attempt 1 |
| Board **B005**: academic team check-in and QA round Q1 | 1 | 15/15 (one recovery after the Claude usage limit); 6 check-ins; detector found 20 defects; red team "NOT ACCEPTED"; fixer CLS v0.2; G1 **FAIL** (3 new CLS findings) |
| Board **B006**: QA rounds Q2 and Q3 | 1 | 8/8; CLS v0.3 then v0.4; **G1 PASS** with 2 carried findings; 36 of 38 findings verified |
| Board **B007**: research and chapter wave 1 | 1 | 12/12 (one recovery after a usage limit); 14 verified sources; ch1 and ch2; red team caught 2 PRD flaws (now PRD v1.2); 54 findings verified; G2, G3, G4 **PASS** |

**Automated: 223 passed, 0 failed** (milestone 10 re-run: task board 116, renderer 107. Milestone 9: task board 115, which adds 16 academic-identity and attribution tests and up-to-date checks for the new board pages; renderer 107).
- Race tests start 12 real processes released together.
- Negative controls show that the tests catch the defects they target.
- Tests are separate from live behavior; untested live paths are listed in the
  [review report](docs/infrastructure-review-report.md#4-live-end-to-end-regression-after-the-fixes-agents-restarted).

## Cross-machine compatibility
| Aspect | Status |
|---|---|
| Computer 1: Windows 11, PowerShell 7.7, Claude Code 2.1.332 | Milestones 1–4 verified |
| Computer 2: Windows 11, **Windows PowerShell 5.1 only**, Claude Code 2.1.330 | Milestones 5–7 verified, from a fresh clone |
| Encoding | Scripts with Hebrew are UTF-8 **with BOM** (required by PS 5.1); `Start-Agents.ps1` is pure ASCII. Data and HTML are UTF-8 without BOM, LF line endings (`.gitattributes`) |
| Arguments | Agents call scripts through **Bash**: a native call from the PowerShell tool on PS 5.1 drops embedded `"`. Results go through stdin heredocs, which need no escaping |
| Paths and identity | Nothing machine-specific is committed. Paths are resolved from each script's own location. Each collaborator commits with their own Git identity (a GitHub no-reply address works) |

## Permissions
| When | What to do |
|---|---|
| First launch on a machine | Confirm folder trust once per tab |
| Master writes `rounds/*.json` or runs `Render-Round.ps1` | Approve in the master tab |
| Agents run `Task-Board.ps1` | Approve in the tab, or pre-approve **only** that script (below) |
| A heredoc whose art contains `> < ( )` | One approval in that tab (Claude Code's own safety check) |
| A reviewer reads files outside its folder | Approve, or add the project folder as a read-only `additionalDirectories` entry (below) |

**Optional local rules.** These go in each folder's **git-ignored**
`.claude/settings.local.json`; restart the agents afterwards.
- Root:
  `{"permissions":{"allow":["Bash(powershell -NoProfile -File Task-Board.ps1:*)"]}}`
- `painter/`, `poem/` and `joker/`: the same rule with `../Task-Board.ps1`.
- For review tasks, add to the specialists' settings:
  `"additionalDirectories": ["<absolute project path>"]`.

Bypass modes are deliberately unsupported.

## Known limitations and recovery
| Symptom | Fix |
|---|---|
| Preflight: "running inside a Claude Code session" | Run the launcher from a normal terminal. Nested sessions are **not reachable** |
| Preflight: "Sessions already running with these names" | `/exit` the old tabs (session names are machine-wide) |
| A tab shows no `ready` line | It is waiting on the folder-trust prompt. Confirm it |
| One agent's session ended | In its tab: `..\Start-Agents.ps1 -Role <role>` (master: `.\Start-Agents.ps1 -Role master`). It refuses if the name is still in use |
| A round stalls | `/creative-round status`, then `resend <role>` or `close` |
| A board task stays `in_progress` | `/task-board status B00n`, then `/task-board recover B00n Tk` (add `-Force` if claimed under 15 min ago), then `/task-board start B00n` |
| `Task-Board.ps1` says `busy` or `another program kept the board file open` | Nothing changed. Close the program holding the file and retry |
| A dependent task can never start (its dependency failed at the maximum attempts) | `recover -Force` the failed task, or create a new board |
| `Not delivered: this session keeps answering other sessions` | Type any prompt in that session (the loop throttle) |
| You edited a `CLAUDE.md` | Restart the agents. Skills reload live; role files don't |
| A script is blocked by execution policy | `Unblock-File .\<script>.ps1`, or run it via `powershell -NoProfile -File` |

**Design limits:**
- identity is by working folder, not cryptographic;
- creative-round state is written by the master model;
- there are no timers, and idle notices are not guaranteed;
- everything runs on the same machine only.

All of these are explained in the [review report](docs/infrastructure-review-report.md#6-remaining-limitations-not-hidden).

## Documentation and prompt history
| Document | Content |
|---|---|
| [`HANDOFF.md`](HANDOFF.md) | Current state, decisions, recovery, and what the academic assignment still needs |
| [`docs/infrastructure-review-report.md`](docs/infrastructure-review-report.md) | Milestone 7: independent red-team findings, verdicts, root causes, fixes, final regression |
| [`docs/task-board-report.md`](docs/task-board-report.md) | Milestone 6: task-board design, live demo, tests, the Writer/Detector/Fixer/Red-Team mapping |
| [`docs/html-presentation-report.md`](docs/html-presentation-report.md) | Milestone 5: renderer, second-computer setup, tests |
| [`docs/creative-rounds-report.md`](docs/creative-rounds-report.md), [`docs/connectivity-report.md`](docs/connectivity-report.md) | Milestones 4 and 3 |
| [`academic/planning/`](academic/planning/README.md) | Milestone 8: requirements analysis, traceability matrix, committee reports and consolidation, PRD, production plan |
| [`docs/academic-team-report.md`](docs/academic-team-report.md) | Milestone 9: professional team, LaTeX foundation, QA rounds Q1–Q3, gate G1, the usage-limit interruption and recovery |
| [`report/`](report/README.md) | The LaTeX report project: PRD, PLAN, TODO, SKILLS, `sentinel.cls`, chapters, figures, tools, QA register |
| [`prompts/`](prompts/README.md) | **Every user prompt, verbatim** (01–42, in chronological order, both computers) and the exact inter-agent messages and board commands (`agent-communication/01–17`). Required by the course |

## Repository layout
```
Start-Agents.ps1  Render-Round.ps1  Task-Board.ps1      scripts (PowerShell 5.1/7, no dependencies)
CLAUDE.md  painter/ poem/ joker/ CLAUDE.md              role files
.claude/skills/{mesh-check,creative-round,task-board}  master skills
rounds/C###.json  boards/B###.json                      state (real runs)
html/                                                   generated pages (committed, reproducible)
tests/                                                  automated tests
docs/  docs/screenshots/                                reports and genuine screenshots
prompts/  prompts/agent-communication/                  prompt and message history
academic/planning/                                      Assignment 02 requirements, committee, PRD, plan
academic/sources/                                       course-material extracts (git-ignored, copyrighted)
team/<role>/  report/                                  academic team (M9) and the LaTeX report project
```

## Milestones
| # | Milestone | Status |
|---|---|---|
| 1 | Repo structure, agent roles, README, `.gitignore`, handoff | ✅ |
| 2 | Launcher: four named, interactive sessions with preflight checks | ✅ |
| 3 | Full-mesh PING/PONG with native messaging (`/mesh-check`), 12/12 | ✅ |
| 4 | `/creative-round`: parallel delegation, validation, round state | ✅ |
| 5 | HTML presentation (`Render-Round.ps1`), cross-machine verification | ✅ |
| 6 | Shared task board with OS-level concurrency control (`/task-board`) | ✅ |
| 7 | Independent red-team review, corrections, live regression, final documentation | ✅ |
| 8 | Assignment 02 requirements, expert committee (B004), Project Sentinel PRD, production plan | ✅ |
| 9 | Professional academic team, 15 Skills, `report/` foundation, `sentinel.cls` v0.4, Python, QA workflow, gate G1 PASS | ✅ |
| 10 | Research foundation (14 verified sources), ch1–ch2, figures 1.1, 2.1, 2.2, QA, gates G2–G4 PASS | ✅ |
| 11 | Literature and flagship paper (ch3), market (ch4), 24 verified sources, board B008, F-055–F-077 verified, CLS v0.11, gates G2–G4 and G11 (partial) PASS | ✅ |
| 12 | Alternatives and architecture (ch5), work plan (ch6), risks (ch7), Python graphs and TikZ figures, board B009, F-078–F-089 verified, CLS v0.12 | ✅ |
| 13 | Integration of all eight chapters, full QA and red-team round (board B010), F-090–F-101 verified, CLS v0.13 | ✅ |
| 14 | Student review (H01–H18), incidents INC-001–INC-007, F-102–F-116 verified (board B011), final 60-page PDF, two fresh-clone builds (G9), README evidence (G10); all gates except best-effort G5–G6 PASS | ✅ |

Project production is complete. The Moodle submission (form, self-grade, uploads) is a
remaining administrative action for the students and has not been recorded here as done.

Portability rules: no absolute paths, usernames, credentials or machine settings in tracked
files. Personal settings go in git-ignored `settings.local.json` / `CLAUDE.local.md`. Raw
session transcripts are never committed.

# Shared Task Board Report — Milestone 6

> **Updated in milestone 7.** The red-team review found that `-Result` could silently drop
> backslashes, for example in ASCII art.
> - **Workers now submit results with a Bash heredoc** (`-ResultStdin`), which stores them
>   byte-exact.
> - **Writes retry** while another program holds the board file.
> - **Abandoned recovery respects the attempt limit.**
> - **Results render by direction:** RTL serif for Hebrew, monospace LTR otherwise.
>
> The milestone 6 evidence below is unchanged. See
> [`infrastructure-review-report.md`](infrastructure-review-report.md).

**Verdict: ✅ Done.**
- **The board:** a persistent shared task board (`boards/B###.json`) with OS-level locking.
- **Real agents:** two independent specialist sessions, `poem` and `joker`, ran the
  lecturer's four-season exercise. Each claimed, executed and submitted tasks on its own, and
  each of the 4 tasks was completed exactly once.
- **Tested concurrency:** concurrency protection is enforced by the script, not by
  instructions, and is tested with real parallel processes.

| | |
|---|---|
| Date | 2026-11-30 (times UTC), second computer, Windows PowerShell 5.1, Claude Code 2.1.330 |
| Code | [`Task-Board.ps1`](../Task-Board.ps1), [`/task-board` skill](../.claude/skills/task-board/SKILL.md), tests in [`tests/Test-TaskBoard.ps1`](../tests/Test-TaskBoard.ps1) |
| Evidence | [`boards/B001.json`](../boards/B001.json), [`html/board-B001.html`](../html/board-B001.html), exact messages and commands in [`prompts/agent-communication/08-task-board-B001.md`](../prompts/agent-communication/08-task-board-B001.md) |

## 1. Architecture
```
 operator ──(1 request)──► master ──create/add──► Task-Board.ps1 ──► boards/B001.json  (authoritative)
                              │                         ▲   ▲            + .lock (OS handle)
                 BOARD-OPEN   │                         │   │
          (SendMessage, one   ├──────────► poem  ──claim/complete──┘   │
           model response)    └──────────► joker ──claim/complete──────┘
                              ◄── BOARD-REPORT (SendMessage) ──┘
```
- **Storage.** There is one UTF-8 JSON file per board. Each task holds:
  - its ID, description, eligible agents and dependencies;
  - its status (`pending` / `in_progress` / `completed` / `failed`), owner and lease;
  - its attempt counter and maximum, result, error, and the created, claimed and finished
    times.

  The board also keeps an append-only `history` of every state change.
- **Concurrency.** Every operation opens `B###.json.lock` with `FileShare.None`, and Windows
  hands that handle to one process at a time. The read → check → write of a claim therefore
  runs atomically across processes. The lock is an open handle, not the file's existence, so
  a crashed process cannot leave a stale lock. Writes go to a temporary file followed by
  `File.Replace`, so a crash never leaves a half-written board.
- **Identity and authorization.** The acting agent comes from the caller's working
  directory: the project root is `master`, and `poem/` is `poem`. `-Agent` is only a
  cross-check, and a different name is refused. Further rules:
  - Only `master` may create, add, recover and render.
  - Only an eligible agent may claim.
  - Only the owner holding the current lease may complete or fail.
  - An agent holds at most one task per board.
- **Leases.** Each claim issues a new lease. After a recovery, a late result from the old
  claim is refused. The lease guards against stale or confused completions; it is not a
  secret, because the board is readable by everyone.
- **Transitions.**
  ```
  pending → in_progress → completed | failed
  failed → pending                     (master, while attempts remain)
  abandoned in_progress → pending      (master, after -StaleMinutes or -Force)
  ```
  Every other transition is refused, and `completed` is final.
- **Malformed records** (bad JSON, bad UTF-8, wrong schema, unknown status or agent,
  duplicate IDs, an in-progress task without an owner, …) are refused, and the file is never
  rewritten.
- **Messaging.** Native `SendMessage` is used only for notifications: `BOARD-OPEN` from the
  master and `BOARD-REPORT` from the workers. Idle notices detect abandoned tasks. State
  lives only on the board.

### Why this design
- **Simplest reliable primitive.** A file plus an OS lock is the simplest thing that is truly
  atomic on Windows PowerShell 5.1. There is no database, service or module. It matches the
  project's existing conventions: a JSON state file per run, like `rounds/`, and a
  deterministic PowerShell script, like `Render-Round.ps1`.
- **Identity from the working directory** needs no credentials, and it matches how the
  launcher already separates the agents.
- **The worker rules travel in `BOARD-OPEN`,** because running sessions do not reload
  `CLAUDE.md`. Each agent's `CLAUDE.md` gained a short section that makes board tasks part
  of its role.

## 2. Real multi-agent demonstration: board B001 "ארבע עונות - הייקו"
**Setup**
- Four fresh sessions from `Start-Agents.ps1`, all `--permission-mode manual`.
- On the user's decision (prompt 25), the root, `poem/` and `joker/` each got a narrow,
  git-ignored `.claude/settings.local.json` rule that pre-approves only
  `powershell -NoProfile -File [../]Task-Board.ps1 …`. With it, the agents' race on the board
  did not depend on how fast a human clicked approvals.
- The operator sent the master one request message. Nothing else was typed into any tab.

| Time | Event (from the transcripts and `boards/B001.json` history) |
|---|---|
| 13:34:58 | Operator → master: the request (4 tasks, eligible `poem,joker`, no dependencies) |
| 13:35:04–19 | Master: `create` creates B001, then `add` T1–T4 (winter, spring, summer, autumn) in one command |
| 13:35:27 / 31 | Master → poem, joker: `BOARD-OPEN B001`, both in **one model response**, with `notify_when_idle` |
| 13:35:30 | **poem** `claim` gets T1 (winter), lease `6ba06a3c` |
| 13:35:34 | **joker** `claim` gets T2 (spring), lease `03b3eb73` |
| 13:35:38 | poem `complete` T1, board 1/4 |
| 13:35:40 | joker `complete` T2, board 2/4 |
| 13:35:41 | poem `claim` gets T3 (summer), on its own, with no new prompt |
| 13:35:43 | joker `claim` gets T4 (autumn) |
| 13:35:48 / 50 | poem `complete` T3; joker `complete` T4, board **4/4** |
| 13:35:50 / 52 | poem and joker `claim` get `NO-TASK` (exit 3), so each worker loop stops |
| 13:35:54 / 56 | `BOARD-REPORT B001` from poem (`completed: T1,T3`) and from joker (`completed: T2, T4`) |
| 13:35:56–59 | Master: `status` shows 4/4, then `render` writes `html/board-B001.html` |
| 13:36:06 | Master → operator: final summary |

**Results** (stored on the board exactly as submitted)

| Task | Season | Owner | Attempt | Haiku |
|---|---|---|---|---|
| T1 | חורף | poem | 1/3 | גשם בחלון / ענן כבד שוקע / תה חם בידיים |
| T2 | אביב | joker | 1/3 | פריחת שקדים / רוח חמה נושבת / ציפור שרה שוב |
| T3 | קיץ | poem | 1/3 | שמש מעל ים / חול חם בין האצבעות / גלידה נמסה |
| T4 | סתיו | joker | 1/3 | עלים נושרים / רוח לוחשת לעץ / גשם ראשון בא |

**Verification**
- **Both agents took part.** poem completed T1 and T3; joker completed T2 and T4.
- **Ownership.** For each task, the transcript of the agent that owns it on the board shows
  its own `claim` command printing `CLAIMED <task>`, and its own `complete` command printing
  `COMPLETED`.
- **Exactly once.** There was one successful `complete` per task, no `REFUSED` lines, no
  failures, no recoveries, and every task was finished on its first attempt.
- **Authorship.** The `-Result` text each agent passed in its own Bash command, decoded, is
  **byte-identical** to the stored result for all four tasks.
- **No human input mid-loop.** Each agent looped claim → complete → claim by itself until
  `NO-TASK`, and nothing was typed into the agent tabs during the run.

**What this run does not show:**
- The live claims were seconds apart, not truly simultaneous: poem got its `BOARD-OPEN`
  4 seconds earlier, so it claimed first.
- No refusal, lock wait, failure or recovery happened in the live run.

Those paths are covered by the automated tests below, which are tests of the script, not
evidence of agent behavior.

![Board B001](screenshots/board-B001-desktop.png)

## 3. Automated tests (deterministic, separate from the live run)
`powershell -NoProfile -File tests\Test-TaskBoard.ps1`: **79 passed, 0 failed** on Windows
PowerShell 5.1.26100. Every operation runs as its own `powershell.exe` process from the
real agent folders, against a temporary board folder.

| Area | What is checked |
|---|---|
| Simultaneous claims | 12 real processes (6 from `poem/`, 6 from `joker/`) are held at a file barrier and released together onto one task:<ul><li>**exactly 1 wins** and 11 are refused;</li><li>the owner equals the winner's agent;</li><li>exactly 1 claim is in the history</li></ul>12 processes (4 per specialist) over 6 tasks give **3 winners**: one task each, all different, matching the board |
| Duplicate claims / completions | Claiming an in-progress task is refused. A second task per agent is refused. A second `complete` is refused and the result is unchanged. **8 simultaneous completions → exactly 1 succeeds**, and the stored result is the winner's |
| Unauthorized ownership | Each of these is refused:<ul><li>joker completing poem's task;</li><li>`-Agent poem` run from `joker/`;</li><li>a process outside the agent folders;</li><li>a non-eligible agent;</li><li>specialists running `create`, `add`, `recover` or `render`</li></ul> |
| Invalid transitions | Each of these is refused: completing a pending task; failing or recovering a completed task; recovering a pending task; claiming a failed task; a wrong lease; an empty result |
| Recovery | fail → recover → re-claim (attempt 2). A late result from the old lease is refused. An abandoned in-progress task is refused while fresh and recovered once stale. The max-attempts limit holds, and `-Force` overrides it |
| Dependencies | A dependent task can't be claimed until its dependencies complete, then becomes claimable. Unknown dependencies are refused |
| Malformed or missing | Missing board, truncated JSON, wrong schema, board-ID mismatch, invalid status, in-progress without owner, unknown agent, duplicate IDs, not an object, invalid UTF-8: each is **refused, with the file byte-identical afterwards** |
| Persistence and locking | State survives 40+ separate processes. No temporary files are left. A held lock makes writers wait, then refuse with no change. **A killed lock holder releases the lock**, and an existing but unheld lock file does not block |
| Hebrew | Hebrew with newlines and geresh via `-Result`. `-ResultFile` with `"`, backslashes, CRLF→LF, and en dash/maqaf. JSON stores literal Hebrew. `status` prints Hebrew through a pipe |
| HTML view | Injection in the title, description and result is escaped. The result round-trips exactly. The page is offline and LF-only. Only master can render |

**Negative control** (run once, not committed): the same tests against a copy of the script
whose lock allowed sharing.

| Test | With the real lock | Lock allowing sharing |
|---|---|---|
| One-task race: processes that "won" | 1 of 12 | **11 of 12**, all overwriting each other |
| Completion race: processes that "succeeded" | 1 of 8 | **6 of 8** |

So the tests do detect lost updates, and the lock is what prevents them.

Existing regression: `tests\Test-RenderRound.ps1` → **91 passed, 0 failed**. The launcher,
mesh-check and creative-round skills are unchanged; the role files only gained a
task-board section.

## 4. Limitations
- **Identity is by working directory,** not cryptographic. An agent that deliberately ran the
  script from another folder could impersonate it. The rule is enforced by the script, and
  the role files forbid it, but there is no OS-level separation between agents. Leases are
  likewise not secrets.
- **Same machine only.** The lock is local, so a board in a cloud-synced folder shared
  across machines is not safe.
- **Recovery of abandoned tasks is triggered by the master,** from idle notices, which are
  not guaranteed. A task can stay `in_progress` until someone runs
  `/task-board recover <board> <task>`.
- **Windows PowerShell 5.1 drops embedded `"`** in arguments passed by a native call from
  the PowerShell tool. Agents therefore use the Bash tool (verified byte-exact), or
  `-ResultFile`.
- **The allow rule is local and not committed,** by design. On another machine, either add
  the same rule (see README) or approve the prompts in the tabs.
- **Eligibility is per-agent-name** (master, painter, poem, joker). New agent kinds need a
  folder, a role file, a launcher entry and the name added to `$Agents` in the script.

## 5. Extending it to academic report-writing agents
The board already provides what a Writer / Detector / Fixer / Red Team pipeline needs:
dependencies, single ownership, attempts and recovery. Nothing below is implemented in
this milestone.

| Role | Board usage |
|---|---|
| **Writer** | Tasks `W1…Wn`, "write section *k* from outline *X*", eligible `writer` (several writer sessions can share them). The result is the section text, or `-ResultFile` for long text |
| **Detector** | `D-k` depends on `W-k`: "check section *k* for factual errors, unsupported claims and AI-style phrasing; list findings". Eligible `detector`, which must not be the writer, so it gives an independent check |
| **Fixer** | `F-k` depends on `D-k`: "apply the findings to section *k*". Eligible `fixer`. Its result is the revised text |
| **Red Team** | `R-k` depends on `F-k`: an adversarial review. If it fails, the master `recover`s `F-k` with the objection as `-Reason`, or adds `F-k.2`. Attempt limits bound the loop |

- The master remains the only one who creates tasks and recovers them, and it assembles the
  final document only from `completed` results. The board's history is an audit trail of
  who wrote, checked and changed each section.
- Required additions: new agent folders and role files, the launcher entries, the names in
  `$Agents`, and probably result files for long text.

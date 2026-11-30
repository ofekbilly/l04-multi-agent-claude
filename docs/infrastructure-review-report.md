# Infrastructure Review Report — Milestone 7

**Verdict: ✅ The multi-agent infrastructure is ready for the academic assignment, with
the limitations listed in section 6.**
- **Review:** an independent red-team review by the project's own agents found 31 issues,
  consolidated by the master into 25 items; the operator found 4 more.
- **Fixes:** every confirmed defect that matters in practice was fixed and covered by a
  regression test. Each rejection or deferral is explained below.
- **Live re-run:** after the fixes, all workflows were repeated with freshly restarted
  agents: mesh 12/12, creative round 3/3, and a task board with a real failure and recovery.
  The automated suites pass **203/203**, also in a fresh clone.

| | |
|---|---|
| Date | 2026-11-30 (UTC), second computer: Windows 11, Windows PowerShell 5.1, Claude Code 2.1.330 |
| Committee | `painter`, `poem` and `joker`, each a separate CLI session, reviewing read-only. `master` coordinated and consolidated. The operator (development session) verified and fixed |
| Raw evidence | Board [`boards/B002.json`](../boards/B002.json) ([HTML](../html/board-B002.html)): the three reviews verbatim, plus the master's consolidation (task T4). Messages and commands: [`prompts/agent-communication/09-red-team-review-B002.md`](../prompts/agent-communication/09-red-team-review-B002.md) |

## 1. How the review was run
- **The board.** The operator sent one request to the master. The master created board
  B002 with four tasks:
  - R1, eligible painter: HTML, visual quality, accessibility, Hebrew typography;
  - R2, eligible poem: documentation, instructions, protocols, course alignment;
  - R3, eligible joker: concurrency, state, recovery, security, edge cases;
  - T4, eligible master only, depending on R1–R3: consolidation.
- **The reviewers.** Each received `BOARD-OPEN` and claimed its task. The brief required
  them to:
  - read the actual files, without editing anything or running other commands;
  - cite a file and line for every finding;
  - not manufacture criticism, and list what is correct.

  Each submitted its findings as its board result.
- **Consolidation.** The master claimed T4 only after R1–R3 were complete, which exercised
  the dependency mechanism live. It re-checked every finding against the cited file, merged
  duplicates, and gave each a verdict.
- **Read access.** On the user's decision (prompt 28), the reviewers had read-only access to
  the project folder through their git-ignored local settings.
- **Human input.** The user approved one master command, which did not match the
  pre-approved prefix because it used a shell variable (prompt 29). That is finding O3.

## 2. Findings per reviewer (as submitted)
| Reviewer | Findings | What it judged correct (summarized from its `CORRECT:` line) |
|---|---|---|
| **painter**: presentation | 10: 1 medium, 7 low, 2 notes. Board result markup, banner wording and states, board-page tests, print in dark mode, art size on phones, event-log accessibility, page parity, decorative contrast, dead code | HTML escaping in both scripts, including attributes and control characters. The `<pre>` leading-newline rule. An isolated LTR art `<pre>` with ligatures off and a labelled scroll area. `lang`/`dir` markup |
| **poem**: documentation | 10: 3 medium, 4 low, 2 notes, 1 marked medium-to-low. Identity wording, stale HANDOFF guidance, read-permission usability, html/ writer, step numbering, prompt-index text, missing workflow step, protocol listing, inheritance | The role limits agree across all role files, the skill and the README. The RESULT/REVISE formats and the 3-attempt limit match. The mesh exception is referenced the same way everywhere |
| **joker**: robustness | 11: 1 high, 3 medium, 4 low, 3 notes. Result encoding, identity claim, recovery cap, a malformed timestamp, a dependency deadlock, the temp-file edge case, model-written round state, sender check, test gaps | The OS lock is released when its handle closes. Read-validate-write happens inside the lock, and the write is an atomic replace. Leases refuse stale results. Duplicate refusal, one task per agent, dependency and ID validation |

## 3. Verified findings, decisions and fixes
For every item, the operator either reproduced it or checked the cited code. Severity is the
operator's own judgment of practical impact. "Why it was missed" explains why earlier tests
and milestones did not catch it.

| # | Finding | Sev. | Verdict | Root cause / why it was missed | Resolution |
|---|---|---|---|---|---|
| C1 | Task-board results lose backslashes | **High** | **Confirmed, reproduced worse than reported.** An art line ending in `\` before the `\n` separator was stored *without* its backslash, and the task still counted as completed | `-Result` mixes three escaping layers: the shell's, PowerShell's argument parsing, and the script's own `\n`/`\\`. A test asserted the escape *design* rather than real art, and every live demo used Hebrew haiku, which contain no backslashes | **Fixed.** New `-ResultStdin`, which reads a Bash heredoc byte-exact with no escaping. The worker template and role files now require it, and `-Result` is documented as short-text only. **Tests:** art with trailing backslashes, quotes, a literal `\n` and Hebrew round-trips exactly; empty input and multiple sources are refused. **Live:** painter's cat in B003 is stored byte-identical to its heredoc |
| C2 | "No agent can act for another" overstates identity-by-folder; an operator session in the root counts as master | Med. | Confirmed | The documentation overstated the guarantee. The tests checked `-Agent` mismatches, not a process started from another folder | **Fixed (wording and instructions).** The script header, README and HANDOFF now say it prevents *accidental* cross-agent actions and is not a security boundary. Root `CLAUDE.md`: operator sessions use only `status`/`show`. The underlying limitation remains (section 6) |
| C3 | Recovering an abandoned task ignored the attempt limit, so "attempt 4/3" was possible | Med. | Confirmed | Only the failed path checked the limit, and the abandoned-path tests used fresh tasks | **Fixed.** The same cap, with `-Force` to override. **Tests** added |
| C4 | Board results were always marked RTL Hebrew serif; English or art lost alignment | Med. | Confirmed | Built for the Hebrew-haiku demo, and no non-Hebrew result existed before B002 | **Fixed.** `dir="auto"`; text with no Hebrew letters uses a monospace LTR style. **Tests** added. **Live:** visible in [board B003](screenshots/board-B003-desktop.png) |
| C5 | Creative-round state is written by the master model, with no script and no lock | Med. | Confirmed as a known trade-off | Design accepted in milestone 4: a single writer (the master), and the renderer flags inconsistent records | **Deferred.** No defect was observed in 4 real rounds, and a rewrite would be a redesign without a demonstrated failure. Listed in section 6. `Task-Board.ps1` is the pattern to follow if it is ever needed |
| C6 | HANDOFF still recommended the pre-milestone-6 board design | Med. | Confirmed | A plan section was never removed after implementation | **Fixed:** HANDOFF rewritten |
| C7 | Review-type tasks stall on read prompts | Med. | Confirmed | Read access outside the agent folder is a per-session permission | **Fixed:** documented, with the optional read-only local setting |
| C8 | Dependents of an exhausted failed task stay pending forever | Low | Confirmed | No cancel transition, by design | **Deferred.** Recovery: `recover -Force` the failed task, or start a new board. Documented |
| C9 | An in-progress task with no claim time makes `recover` crash (`ERROR` instead of `REFUSED`) | Low | Confirmed; **also found by the operator independently** | Validation checked structure, not the timestamp's meaning | **Fixed:** `Read-Board` requires a valid claim time. **Test** added |
| C10 | A failed `File.Replace` left a `.tmp` file; a program holding the board open made writes fail | Low → Med. | Confirmed; **also reproduced by the operator** before the review returned | Tests only ever contended for the lock file, never held the board file itself open. During the live run, the operator's own wait loop briefly hit the board file mid-replace ("Device or resource busy"), so this happens for real | **Fixed:** the replace is retried up to the lock timeout, the temp file is always removed, and a clean `REFUSED` results if the file stays held. **Tests:** a brief reader is waited out; a permanent reader is refused with the board unchanged; no orphan files. The new tests **fail against the old script** (4 failures) and pass against the fix |
| C11 | Root `CLAUDE.md` said only `Render-Round.ps1` writes `html/` | Low | Confirmed | Not updated in milestone 6 | **Fixed** |
| C12 | HANDOFF quick-start steps numbered out of order | Low | Confirmed | Edit error | **Fixed** (rewritten) |
| C13 | Stale text in `prompts/README.md` | Low | Confirmed | Incremental edits | **Fixed** |
| C14 | The README workflow had no task-board step | Low | Confirmed | | **Fixed** |
| C15 | The creative-round sender check uses `from-name`, which each session chooses | Low | Confirmed | Names are only unique if launched by the launcher | **Partly mitigated:** `Start-Agents.ps1 -Role` now also refuses duplicate names (O1). Checking sender addresses is **deferred** (section 6) |
| C16 | Board test gaps | Low | Partly confirmed | Different reasons per item (see the rows above) | **Fixed:** tests for C1, C3, C4, C9, C10, and that the committed board pages equal a fresh render. **Not done:** a combined test for the two near-identical escapers (each is already tested with injection vectors) |
| C17 | Print colours stayed dark-mode values in dark mode | Low | Confirmed in code | Print CSS reset only some colour tokens | **Fixed** in both renderers |
| C18 | 60-column art is about 7.7 px on a 390 px phone | Low | Confirmed | Deliberate: the whole drawing stays visible | **Rejected** as a deliberate trade-off. Readers can zoom, and wider art falls back to horizontal scroll |
| C19 | The event-log table lacked a labelled region, a caption and `scope` | Low | Confirmed | | **Fixed. Test** added |
| C20 | Board page lacked a skip link and meta description, and had an inline style | Low | Confirmed | | **Fixed.** The CSS stays separate per script on purpose, so each script is independent |
| C21 | `.num` contrast is 2.8:1 | Note | Confirmed | Decorative and `aria-hidden` | No action |
| C22 | Unused `$rendered` variable | Note | Confirmed | | **Fixed** (removed) |
| C23 | Board messages missing from the protocol section | Note | Confirmed | | **Fixed** in root `CLAUDE.md` |
| C24 | Correct as built: inheritance, Render-Round validation, `.gitignore` | — | Confirmed correct | | — |
| X1 | "Completed exactly once" banner overclaims | — | **Rejected** (master and operator agree) | The state machine guarantees it: `completed` is final and needs owner + lease, and the 8-process race test proves it | — |
| **O1** | `Start-Agents.ps1 -Role <role>` (the documented single-agent restart) skipped the duplicate-name check | Med. | Operator finding | Agent mode bypasses the preflight, and it was only ever used manually | **Fixed.** **Verified live:** with painter running, `-Role painter` printed "A session named 'painter' is already running … Nothing was started" |
| **O2** | The master's command with a shell variable did not match the pre-approved prefix | Low | Operator finding, observed live | The allow rule matches only the plain command | **Fixed** in the skill: write commands in full |
| **O3** | A heredoc whose content contains shell-like characters (`> < ( )`) still asks for approval, even with the allow rule | Low | Operator finding, observed live (painter, B003) | Claude Code's permission parser inspects the whole command, including the heredoc | **Documented.** It costs one click per art submission; Hebrew text went through without a prompt. Widening the rule would weaken permissions, so it was not done |

**Totals.** 28 items: the 25 consolidated items (C1–C24 and X1) plus the 3 operator
findings (O1–O3).
- **19 fixed:** 17 review items (C2 and C7 through wording, instructions and documentation),
  plus O1 and O2.
- **2 partly addressed:** C15 and C16.
- **2 deferred, with reasons:** C5 and C8.
- **2 rejected:** C18 and X1.
- **2 needing no action:** C21 and C24.
- **1 documented as a platform limitation:** O3.

## 4. Live end-to-end regression (after the fixes, agents restarted)
All four sessions were restarted with the corrected role files. No subagents or Agent Teams
were used. Every result below was checked against the sessions' own transcripts.

| Test | Result | Evidence |
|---|---|---|
| Mesh **M7A** | **12/12**, 32 messages, all delivered, about 30 s, no prompts | [`10-mesh-check-M7A.md`](../prompts/agent-communication/10-mesh-check-M7A.md) |
| Creative round **C004** "נר חנוכה" | **3/3 on attempt 1.** The 3 TASKs came from one model response. Each stored text is byte-identical to its RESULT. The master ran `Render-Round.ps1`, which produced [`html/C004.html`](../html/C004.html) | [`11-creative-round-C004.md`](../prompts/agent-communication/11-creative-round-C004.md), [screenshot](screenshots/C004-desktop.png) |
| Task board **B003**: 3 workers, 5 tasks | **5/5.** poem completed T1, T3 and T4; joker completed T2; painter completed T5. Each task had exactly one successful completion, and every submitted text (all via heredoc) is byte-identical to the stored result | [`12-task-board-B003.md`](../prompts/agent-communication/12-task-board-B003.md), [screenshot](screenshots/board-B003-desktop.png) |
| **Real failure and recovery** (T4) | joker claimed at attempt 1 and **failed** it as instructed. The master **recovered** it, which returned it to pending and invalidated the old lease, then re-opened the board. **poem** claimed it at attempt 2 and completed it. History: `joker:claim → joker:fail → master:recover → poem:claim → poem:complete` | `boards/B003.json` history |
| Stuck vs abandoned | painter's T5 waited about 7 minutes on a permission prompt (O3). The master correctly did **not** recover it, because no idle notice came from its owner | Same log |
| Re-render | The master re-rendered B001 and B002 with the corrected renderer. The tests confirm that every committed board page equals a fresh render | Tests |

**Not exercised live** (covered only by automated tests): a truly simultaneous claim race,
lock timeouts, malformed boards, REVISE, creative-round `resend`/`close`, an incomplete
real round, and the `-NoWindowsTerminal` launcher fallback.

## 5. Automated regression results
| Suite | Result | Notes |
|---|---|---|
| `tests/Test-TaskBoard.ps1` | **96 passed, 0 failed** | Was 79. New: C1 stdin (4), C3 (2), C4/C19 markup (3), C9 (1), C10 board-file holders (4), committed board pages up to date (3) |
| `tests/Test-RenderRound.ps1` | **107 passed, 0 failed** | Covers C001–C004 automatically (16 checks per real round) |
| **Total** | **203 passed, 0 failed** | Windows PowerShell 5.1.26100 |
| Fresh clone into an isolated temp folder | **96/96 and 107/107** | Commit `9ce48d5`, which has the same code as the pushed commit (only this report line was added afterwards, by amending the unpushed commit). The working tree was unchanged after the tests, and the UTF-8 BOMs were preserved |
| Launcher preflight | Every check passes except the two expected ones: run inside Claude Code, and agents running | |

**Negative controls:**
- The milestone 6 race tests fail without the lock (11 of 12 processes "won").
- The new C10 tests fail against the pre-fix script (4 failures).

So these tests detect the defects they target.

## 6. Remaining limitations (not hidden)
1. **Identity is by working folder, and leases are not secrets.** The design prevents
   accidents, not a hostile agent. Every action is in the board history and the transcripts.
2. **Creative-round state is written by the master model (C5).** It worked in all 4 rounds.
   The renderer refuses to show inconsistent records as completed.
3. **Senders are checked by name (C15).** Names are unique only when agents are started by
   the launcher, which now refuses duplicates in both modes.
4. **Permission prompts in `manual` mode:**
   - the master's `rounds/` writes and renderer command;
   - heredocs whose art contains shell-like characters (O3);
   - reads outside an agent's folder, unless the optional local setting is present.

   The optional local rules are git-ignored, so each machine re-creates them.
5. **No timers.** Abandoned-task recovery and silent specialists rely on idle notices, which
   are not guaranteed, or on a manual `status` / `recover` / `resend`.
6. **Same machine only.** Native messaging and the file lock are local. PowerShell 7 and
   macOS/Linux were not tested; the project targets Windows.
7. **Exhausted dependencies (C8)** need `recover -Force` or a new board.
8. **Phone art size (C18)** is a deliberate trade-off.

## 7. How this infrastructure supports the academic assignment
The remaining assignment needs:
- a professional LaTeX preliminary report;
- an expert committee and a PRD;
- specialized writing and quality-control Skills;
- a Detector, a Fixer and an automated Red Team;
- an original visual design and the final PDF.

None of these is produced here. The infrastructure supplies the mechanisms:

| Requirement | Mechanism already proven live |
|---|---|
| Expert committee / Red Team | Board B002: independent sessions review read-only in parallel, the master consolidates through a dependent task, and the verdicts are recorded with evidence |
| PRD and section plan | Board tasks with descriptions, eligibility and **dependencies** (for example PRD → outline → sections) |
| Writer / Detector / Fixer pipeline | Per-section chains: `W-k → D-k → F-k → R-k` (see [`task-board-report.md` §5](task-board-report.md#5-extending-it-to-academic-report-writing-agents)). Results stay byte-exact with `-ResultStdin`, and failures are retried through `fail` / `recover` |
| Quality-control Skills | Project Skills (`.claude/skills/`) reload live, and the master runs them like `/creative-round` and `/task-board` |
| Deterministic production | The pattern of `Render-Round.ps1` and `Task-Board.ps1`: scripts, not models, turn records into documents. A LaTeX/PDF build step can follow the same pattern |
| Traceability | Every prompt (`prompts/`), message and board command is recorded verbatim. Board history gives per-task authorship |

**Needed next** (not started):
- new agent folders and role files (for example `writer/`, `detector/`, `fixer/`,
  `redteam/`), launcher entries, and the names added to `$Agents` in `Task-Board.ps1`;
- the writing and QC Skills;
- the LaTeX toolchain and the visual design.

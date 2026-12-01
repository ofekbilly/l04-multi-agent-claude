# Handoff

## ▶ Current state: milestone 14 done, the project is complete (prompt 48)
- **Final report:** `report/main.pdf`: 60 pages, a clean build, CLS v0.14, with the author names
  (Itamar Tal, Ofek Hamami) and no ID numbers. Board **B011 is 20/20**.
- **Student review:**
  - The review itself, H01–H18, is in `report/qa/student-review/SR-M13.md`; the students state
    they found every item themselves.
  - Verification is in `report/qa/findings/SR-M13-verification.md`.
  - F-102 to F-116 are verified. **INC-001 to INC-007** group the confirmed faults by root cause,
    and all are verified.
  - Recorded director decisions: REQ-05 is kept, restated independently of the solution, at 100%
    coverage; C0 fails a must-pass screen and needs change control; no rescoring.
  - The reading-scale rule in the report-publisher Skill was applied by the operator with the
    user's approval, after the publisher's edit was denied.
- **Gates:** G1–G4 and G7–G12 all **PASS** (`report/qa/gates.md`); G5 and G6 are best-effort
  (PRD §15). Findings: 116 recorded, all verified, 0 open; 0 `TO-VERIFY`/`TO-FILL` placeholders.
  - G9: two fresh clones of `a5ac240` give the same page count and the same text SHA-256 `d613979c…`.
    The PDFs differ only in the trailer `/ID`.
- **Repository:** `https://github.com/ofekbilly/project-sentinel-multi-agent`, **public** (verified on
  GitHub at prompt 51).
- **Students only (administrative, not yet done):** lecturer access to the repository, the eight-character group code, the
  `<code>-ex02.pdf` form from the Word template, the self-grade, and separate Moodle uploads.

## Milestone 13 state (prompts 46–47, first computer)
- **Repository.** The milestone 13 commit follows `f80c705`. Board **B010 is 10/10**; nothing is
  in progress. The six academic agents were launched fresh on this computer. `-Resume` was not
  used because the only local history was from M9–M10.
- **Report.** `report/main.tex` builds **57 pages, CLEAN** (0 errors, undefined, missing glyphs or
  overfull boxes; biber clean), CLS **v0.13**. ch1–ch8 are complete. The executive summary has
  290 words and 7 keywords, and the abbreviations are final. **0 TO-VERIFY** in the sources and the
  PDF: thresholds now have validation tasks T2.2, T4.1 and T4.2; GOV-08, MOD-16 and APR-18 are
  preliminary design estimates validated in T1.0; PRT-15's second partner is an open assumption.
  Candidate: `report/intermediate/Project-Sentinel-M13-submission-candidate.pdf`. It is **not**
  the final submission.
- **QA.** F-090 (the "לרוב מאוחר מדי" recurrence in the abstract, found by an external
  AI-assisted review of the M12 ZIP) to F-101 are all verified. Root cause of F-090: the X1 draft
  had no QA, B009 D1 was scoped to ch5–ch7, qa-scan has no claim-wording family, and the writer
  did not apply the existing F-049 rule. Prevention: the F-049 word list was extended, with a
  mandatory grep self-check (report-writer Skill). RT-B010-R1 was triaged into F-096 to F-101.
  Table 6.1 on p.42 was judged cosmetic, so no finding. PRD **v1.3** (§15 page target aligned with
  D-02; no criterion changed); RTM **v2.5**.
- **Gates** (`report/qa/gates.md`): G2, G3, G4, G7, G8, G11 (all 7 p.34 items) **PASS**. **G12 NOT
  PASSED**: `report/qa/incidents/` is empty, and no AI finding was relabelled as a student one.
- **Human dependencies.** (1) The author names in `report/front/metadata.tex` are still `TO-FILL`
  (the names arrived as placeholders in prompt 47). (2) G12 needs a genuine student review: each
  fault the students find gets an `INC-*.md` record through the existing procedure, saying why the
  Skill missed it and how recurrence is prevented.
- **Next: M14.** Fill in the names, record the student incidents, rebuild, then G9 (two
  fresh-clone builds), G10 (README screenshots of the final report), final `report/main.pdf`,
  push. Optional: a qa-scan claim-wording family (F-090 recommendation). Students: lecturer
  access, the `<code>-ex02.pdf` form, the self-grade, separate uploads.

## Milestone 12 state (prompt 45)
- **Repository.** The milestone 12 commit follows `ccb33f0`. Board **B009 is 22/22**; nothing is
  in progress.
- **Report.** `report/main.tex` builds **53 pages, CLEAN**, CLS **v0.12**. Page ranges in the PDF:
  ch5 pp. 33–40, ch6 41–45, ch7 46–49, ch8 50 (early draft). The executive summary and keywords
  are on p.2. Snapshot: `report/intermediate/Project-Sentinel-M12-intermediate.pdf`. Account:
  `docs/chapter-wave-3-report.md`.
- **Numbers.** All ch5–ch7 values come from `report/research/m12-design-data.md` through
  `report/figures/src/sentinel_plan.py`, which carries assertions. The operator recomputed them
  independently.
- **QA.** F-078 to F-089 are verified. Gates G2, G3, G4 and G11 (partial: items 4–7) PASS.
- **Next: M13.** QA of ch8, the executive summary and the abbreviations; a full `qa-super` round
  on `main`; the remaining `TO-VERIFY` markers (3); Table 6.1 placement on p.42; gates G7, G8,
  G11 and G12. Author names stay `TO-FILL` until the students decide. Then M14.

## Milestone 11 state (prompt 44)
- **Repository.** The milestone 11 commit follows `e20ee7a` (launcher `-Resume`). Board **B008 is
  24/24**; nothing is in progress.
- **Report.** ch1–ch4 written. `report/main.tex` builds **39 pages, CLEAN**. Page ranges in the
  PDF: ch3 Literature and flagship paper pp. 17–26 (10 pp.), ch4 Market pp. 27–32 (6 pp.). Snapshot:
  `report/intermediate/Project-Sentinel-M11-intermediate.pdf`. Account:
  `docs/chapter-wave-2-report.md`.
- **Sources.** 24 verified (S-20–S-29 added; S-30 rejected). The Du et al. 2024 full text has
  been read (`report/research/flagship-du2024.md`), and the flagship is kept with partial problem
  proximity (F-070). Market numbers are in `report/research/market-assumptions.md` and
  `figures/src/sentinel_assumptions.py`: one Eurostat count; the rest is ILLUSTRATIVE.
- **QA.** F-055 to F-077 are all verified. `sentinel.cls` is **v0.11**. Gates G2, G3, G4 and G11
  (partial: BOOK p.34 items 3, 6, 7) PASS.
- **Open, non-blocking.** CS-6 `TO-VERIFY` markers must close before submission (list in
  `report/TODO.md`, M11). F-077 follow-up: the p.23 foot gap, and a heading sweep in M12.
- **Second computer setup.** Python 3.13 venv (3.12 is not installed; the pinned wheels work).
  Role permission files were recreated from the list below. `academic/sources/` was copied
  locally and is git-ignored.
- **Next: M12.** ch5 Alternatives (about 8 pp.), ch6 Work plan (about 4 pp.), ch7 Risks (about
  2 pp.) on one new board via the director, as with B008. Then M13 (ch8, executive summary,
  front matter, full QA) and M14 (final PDF, fresh-clone builds, submission). After an agent
  restart on this computer, use `.\Start-Agents.ps1 -Team academic -Resume`.

## Previous handoff: milestone 10 done, transferred to the partner's computer (prompt 43)
- **Repository state.** The last milestone commit is `90aba8b` (milestone 10); this handoff
  commit comes after it.
- **Boards.** B004–B007 are all complete. Nothing is in progress, and no milestone 10 change is
  uncommitted.
- **Stopping point.** Academic production stopped before milestone 11 because the first
  account's usage quota was nearly exhausted.
- **Deadline.** 2026-12-01; the exact hour is unconfirmed.

**Done (milestones 8–10):**
- Requirements: `academic/planning/` and the RTM v2.2.
- PRD v1.2, PLAN v2.0 and TODO (`report/`).
- The six-agent academic team and its 15 Skills (`report/SKILLS.md`).
- `sentinel.cls` **v0.6** (gate G1 PASS on v0.4).
- The build, scan and render tools (`report/tools/`).
- **14 verified sources** in `report/research/sources.md` and `references.bib`.
- **ch1 and ch2 written** (about 7 pp.; Figures 1.1, 2.1, 2.2; Tables 2.1, 2.2). Gates G2, G3, G4
  PASS.
- The intermediate PDF in `report/intermediate/`.
- QA register `report/qa/` with 58 findings, 54 verified.

**Open findings (none blocking), from `report/TODO.md` "M11 – carried from M10":**
| ID | Owner | Item |
|---|---|---|
| F-055 | writer | Backfill the supporting-text column of `report/research/sources.md` |
| F-056 | writer | Add verified sources on limitations: automation bias, failure modes of multi-agent debate |
| F-057 | writer, via fixer (ONE-PLACE) | ch1 line 24: a conclusion goes beyond the Flyvbjerg 2006 abstract |
| F-058 | fixer (CLS) | A letter-spaced DOI in bibliography entry 2, a side effect of the CLS v0.6 note change |

**Research gaps and the flagship paper:**
- Every source was read at abstract level only.
- No verified source yet covers **predictive analytics in project management**; ch3 needs one.
- **Flagship candidate:** Du et al. 2024, *Improving Factuality and Reasoning in Language Models
  through Multiagent Debate* (ICML, `du2024debate`). It is accepted on condition that the
  **open-access full text is read** before ch3 analyses it.
- The problem-side anchor is Williams et al. 2012.
- `pmi2021pmbok` failed verification and must not be cited.

**Next steps.** Page targets come from `report/PLAN.md` §1. Keep using the director with one
board per wave, as in B007.
1. **M11:** fix the four carried findings. Read the flagship full text and add a verified
   predictive-analytics source. Write **ch3** Literature and flagship paper (about 9 pp.;
   literature matrix, TikZ three-criteria figure, one-sentence gap) and **ch4** Market (about
   6 pp.; TAM/SAM/SOM, comparison table, Python radar and scatter marked illustrative). Run a
   QA round and gates.
2. **M12:** **ch5** Alternatives (about 8 pp.; three alternatives, weighted matrix Sⱼ,
   sensitivity, architecture), **ch6** Work plan (about 4 pp.; WBS, RACI, Python Gantt) and
   **ch7** Risks (about 2 pp.; register from PRD §16A, Python heat matrix). QA round.
3. **M13:** **ch8** Summary, the executive summary (250–350 words) with 5–7 keywords, the
   abbreviations, and the title-page author names (no ID numbers, PRD D-10). Then a full
   `qa-super` round on `main`, incident records for faults humans find, zero `TO-VERIFY`, and
   gates G7, G8, G11, G12.
4. **M14:** two fresh-clone builds (G9), the final `report/main.pdf` committed, README
   screenshots (G10), push. **Students:** lecturer access to the repository (it is private
   now), the `<group-code>-ex02.pdf` form from the Word template, the self-grade, and separate
   Moodle uploads.

**Launching the six academic agents on another Windows computer:**
1. Run `git pull`, then `.\Start-Agents.ps1 -Team academic -CheckOnly` from a **normal**
   terminal (not inside Claude Code).
2. Run `.\Start-Agents.ps1 -Team academic`. Six tabs open: director, writer, publisher, detector,
   fixer, redteam. Confirm folder trust once per tab. Each tab answers "`<role>` ready -
   `<its responsibility>`".
3. Close the old demo window (master, painter, poem, joker) if it is open. It is not needed.
4. From a development session, send **one request** to `director` (operator pattern, examples in
   `prompts/agent-communication/15`–`17`). Never message the workers directly.

**Local prerequisites not tracked by Git:**
- **Permissions:** each `team/<role>/.claude/settings.local.json` is git-ignored. Recreate them
  with these contents:
  - `additionalDirectories`: the project folder;
  - `allow`: `Bash(powershell -NoProfile -File ../../Task-Board.ps1:*)` and the same rule for
    `../../report/tools/build.ps1`, `render-pages.ps1` and `qa-scan.ps1`;
  - `Edit(//<drive>/<posix path of the project>/<scope>)` rules for each role's write scope, as
    listed in `team/<role>/CLAUDE.md` (for example the writer gets `report/chapters/**`,
    `report/front/**`, `report/references.bib`, `report/research/**`). Windows paths are written
    in POSIX form: `E:\x\y` becomes `//e/x/y`. Only `Edit(...)` rules are needed, not `Write(...)`;
  - `WebSearch` and `WebFetch` for writer and detector only.

  The rules are hot-reloaded, so no restart is needed. Without them every action prompts in the
  tabs.
- **Python:** Python 3.12, then in `report/` run `py -3.12 -m venv .venv` and
  `.venv\Scripts\python -m pip install -r figures\requirements.txt` (matplotlib 3.9.2, numpy 2.1.3).
  Without Python, the build uses the committed `figures/out/*.pdf`.
- **LaTeX:** MiKTeX with LuaLaTeX and biber (`biblatex-ieee`, `culmus` fonts, `libertinus-fonts`,
  `tcolorbox`, `fancyhdr` and others; MiKTeX installs them on demand). Arial is a Windows font. The
  build stages files to `%TEMP%`, because biber fails on non-ASCII paths (F-001). Check with
  `cd report; powershell -NoProfile -File tools\build.ps1 -Target main`, which should give 23
  pages and `RESULT: CLEAN`.
- **Course materials:** the git-ignored `academic/sources/` extracts exist only on the first
  computer. Copy them if needed; they are copyrighted and must never be committed.

**Launcher `-Resume` (added in milestone 11):** `.\Start-Agents.ps1 -Team academic -Resume` resumes
each agent's most recent local session with `claude --continue` in its own folder and the same
`--name` and permission mode, so the messaging addresses are unchanged. An agent with no local
history on this computer and account starts fresh (`-CheckOnly` prints which). Sessions never move
between computers. The duplicate-name refusal and the default behaviour without `-Resume` are
unchanged, and the demo team supports it as well.

---

## Earlier status (before this handoff)

**Status:**
- **The multi-agent infrastructure is complete:** milestones 1–7, verified live on **two
  computers**, with an independent red-team review and 203/203 automated tests.
- **Milestone 8 (report phase 1 of 7) is complete.**
  - **Requirements:** analyzed from the official sources.
  - **Mesh:** M8A 12/12.
  - **Committee:** board B004 (7/7) produced the **PRD** for **Project Sentinel**.
  - **Plan:** a production plan covers milestones 9–14.

  Start with [`academic/planning/README.md`](academic/planning/README.md).
- **Milestone 9 (report phase 2 of 7) is complete.** See [`docs/academic-team-report.md`](docs/academic-team-report.md).
  - **Team:** a professional academic team of six sessions in `team/<role>/`, started with `.\Start-Agents.ps1 -Team academic`.
  - **Skills:** 15 in `.claude/skills/`, listed in `report/SKILLS.md`.
  - **Report foundation:** `report/` with `sentinel.cls` v0.4, a staged LuaLaTeX build, and Python 3.12 + `.venv`.
  - **QA:** the register in `report/qa/` holds 38 findings, 36 verified. **Gate G1 PASS.**
- **Milestone 12 (report phase 5 of 7) is complete:** ch5–ch7, board B009. See [`docs/chapter-wave-3-report.md`](docs/chapter-wave-3-report.md).
- **Milestone 11 (report phase 4 of 7) is complete** on the partner's computer: ch3 and ch4, board B008, gates G2, G3, G4 and G11-partial PASS. See [`docs/chapter-wave-2-report.md`](docs/chapter-wave-2-report.md).
- **Milestone 10 (report phase 3 of 7) is complete.** See [`docs/chapter-wave-1-report.md`](docs/chapter-wave-1-report.md).
  - **Research:** 14 verified sources (register `report/research/sources.md`).
  - **Chapters:** ch1 and ch2 written.
  - **Gates:** G2, G3 and G4 PASS.
  - **PRD:** v1.2 (red-team fixes F-046 and F-047).
  - **Snapshot:** `report/intermediate/Project-Sentinel-M10-intermediate.pdf`.
- **Deadline:** **2026-12-01**; the exact time is unconfirmed. Next is **milestone 11**: ch3 (literature and the flagship paper; read the Du et al. 2024 full text first) and ch4 (market); see `report/TODO.md`.

This file is self-contained: you do not need any earlier conversation or session history.

Repo: `https://github.com/ofekbilly/project-sentinel-multi-agent` (public, branch `main`).

---

## 1. Quick start on a new computer
1. Accept the GitHub invitation, then:
   ```powershell
   gh repo clone ofekbilly/project-sentinel-multi-agent
   cd project-sentinel-multi-agent
   git config user.name "<your name>"; git config user.email "<your email>"
   gh auth setup-git          # lets plain git push/pull use your gh login
   ```
2. Requirements: Windows 10/11, PowerShell 7 or Windows PowerShell 5.1 (the second
   computer has 5.1 only, and everything works on it), Claude Code **≥ 2.1.234**, signed
   in, and optionally Windows Terminal. Check with `.\Start-Agents.ps1 -CheckOnly`.
3. **From a normal terminal** (not inside Claude Code), run `.\Start-Agents.ps1`. Four tabs
   open. Confirm the folder-trust prompt in each tab the first time, then wait for the four
   `<role> ready ...` lines.
4. Smoke test: type `/mesh-check` in the master tab. Expect 12/12.
5. Demo: type `/creative-round חורף ישראלי` in the master tab. Approve its write to
   `rounds/` and its `Render-Round.ps1` command, then open `html\index.html`.
6. Task board: in the master tab, run `/task-board create <request>`, then
   `/task-board status B00n`. The README describes the optional local allow rule, and the
   read-only `additionalDirectories` setting for review tasks.
7. Tests:
   - `powershell -NoProfile -File tests\Test-RenderRound.ps1`: expect 107 passed (grows
     by 16 per real round);
   - `powershell -NoProfile -File tests\Test-TaskBoard.ps1`: expect 116 passed (one more per committed board page), takes 1–2
     minutes.
8. If one agent's tab says its session ended, run `..\Start-Agents.ps1 -Role <role>` in that
   tab. It refuses if the name is still in use.

The course PDFs and slides are git-ignored (copyrighted). Get them from the course site.

## 2. What exists
| Path | Purpose |
|---|---|
| `Start-Agents.ps1` | Launcher: preflight checks, then four named interactive sessions (Windows Terminal tabs, or PowerShell windows as fallback) |
| `CLAUDE.md` | The master's role, plus the "which session are you" rule for development sessions |
| `painter/` `poem/` `joker/` `CLAUDE.md` | Specialist roles, the RESULT format, the PING/PONG exception, REVISE, and the **shared-task-board section** (BOARD-OPEN work loop, heredoc submission) |
| `.claude/skills/mesh-check/SKILL.md` | `/mesh-check [run-id]`: full-mesh PING/PONG test, run in master |
| `.claude/skills/creative-round/SKILL.md` | `/creative-round <topic> \| status \| resend <role> \| close \| render [<round>]`, run in master |
| `rounds/C001.json` … `C004.json` | Real round results (UTF-8). C001/C002 come from computer 1, C003/C004 from computer 2 |
| `Render-Round.ps1` | Milestone 5: deterministic renderer, `rounds/*.json` → `html/<id>.html` + `html/index.html`. UTF-8 **with BOM** (needed by PS 5.1) |
| `html/` | Generated pages (committed; regenerating them is byte-identical) |
| `tests/Test-RenderRound.ps1` | 107 dependency-free regression tests for the renderer |
| `Task-Board.ps1` | Milestone 6: the shared task board (create/add/claim/complete/fail/recover/status/show/render), with OS-level locking. UTF-8 **with BOM** |
| `.claude/skills/task-board/SKILL.md` | `/task-board`: the master's procedure plus the `BOARD-OPEN` worker loop |
| `boards/B001.json` … `B004.json` | Real boards: four seasons; the red-team review committee; failure and recovery; the Project Sentinel expert committee (milestone 8). `*.lock` files are runtime-only and git-ignored |
| `html/board-B00n.html` | Rendered board views (rendered by the master) |
| `tests/Test-TaskBoard.ps1` | 97 tests with real concurrent processes (they include one up-to-date check per committed board page) |
| `academic/planning/` | **Milestone 8:** requirements analysis, RTM v2, committee reports (B004), consolidation, **PRD**, production plan. Course-text extracts live in the git-ignored `academic/sources/` |
| `team/<role>/CLAUDE.md` | **Milestone 9:** role files of the academic team: director, writer, publisher, detector, fixer, redteam |
| `report/` | The LaTeX report project: `PRD.md` v1.1, `PLAN.md` v2.0, `TODO.md`, `SKILLS.md`, `sentinel.cls`, chapters, figures, `tools/`, and the `qa/` register and gates |
| `docs/academic-team-report.md` | Milestone 9 account: team, foundation, QA rounds, G1, the usage-limit interruption |
| `docs/infrastructure-review-report.md` | Milestone 7: reviewer findings, verdicts, root causes, fixes, final live and automated regression, limitations, mapping to the academic assignment |
| `docs/task-board-report.md` | Milestone 6 design, live-run evidence, tests, limitations, and the academic-agent extension |
| `docs/html-presentation-report.md`, `docs/screenshots/` | Milestone 5 evidence: second-computer setup, mesh R1452, round C003, tests, real screenshots |
| `docs/connectivity-report.md` | Milestone 3 evidence: 12/12 in two runs |
| `docs/creative-rounds-report.md` | Milestone 4 evidence: outputs, concurrency, authorship |
| `prompts/` | **Required course documentation:** every user prompt (verbatim, numbered 01–38) and all inter-agent messages. See `prompts/README.md` |

## 3. Milestones done and their actual results
| # | Result |
|---|---|
| 1 | Structure, roles, protocol, `.gitignore`/`.gitattributes`, private repo + collaborator |
| 2 | Launcher tested on Windows 11 / pwsh 7.7 / Claude Code 2.1.332. All four sessions registered with the correct names and cwd; startup replies were read from their transcripts; a duplicate launch is refused; launching from inside Claude is refused |
| 3 | `/mesh-check`: **12/12** directed links in runs R1407 and R1409. 31 messages per run, 0 failed, 0 duplicates, no loops. The R1407 report race was fixed in the skill and confirmed in R1409 |
| 4 | `/creative-round`: **C001 "חורף ישראלי"** and **C002 "קפה של בוקר"**, both completed 3/3 on the first attempt. The three TASKs went out in one model response and the specialists worked in parallel. Stored texts are byte-identical to what each specialist sent. C001 was unchanged by C002 |
| 5 | **Second computer** (Windows 11, PS 5.1 only, Claude Code 2.1.330): fresh clone at `797fe74`, launcher preflight OK.<ul><li>`/mesh-check` **R1452: 12/12** (32 messages, all delivered).</li><li>New round **C003 "גשם ראשון"**: 3/3 on attempt 1, TASKs in one model response, stored texts byte-identical to what each specialist sent. The master itself ran `Render-Round.ps1`, which produced `html/C003.html`.</li><li>Pages for C001–C003 and an index; 91/91 renderer tests; screenshots inspected visually.</li></ul>Details: `docs/html-presentation-report.md` |
| 6 | **Shared task board,** on the second computer.<ul><li>Board B001 "ארבע עונות - הייקו": 4 tasks, eligible `poem,joker`. poem completed T1 and T3; joker completed T2 and T4. Each task was completed once, on attempt 1.</li><li>Each agent looped claim → complete until `NO-TASK`, then reported. There was one operator request and no human input in the tabs.</li><li>Ownership and authorship were checked in all transcripts.</li><li>79/79 board tests, including real 12-process races; a negative control showed the tests catch races. Renderer 91/91.</li></ul>Details: `docs/task-board-report.md` |
| 7 | **Red-team review and final regression,** on the second computer.<ul><li>painter, poem and joker reviewed the code and docs read-only as board tasks (B002), and the master consolidated them through a dependent task: 31 findings became 25 items.</li><li>The operator verified every item and found 3 more. 19 were fixed, including a **high** one: `-Result` lost backslashes in art, fixed with `-ResultStdin`.</li><li>After restarting the agents: mesh **M7A 12/12**; round **C004 3/3**, rendered by the master; board **B003 5/5** with a **real failure and recovery** (joker failed T4, the master recovered it, poem completed it).</li><li>**203/203 automated tests.**</li></ul>Details: `docs/infrastructure-review-report.md` |

| 8 | **Back on the first computer: synchronization, requirements, committee, PRD.**<ul><li>Fast-forward pull to `b1bfde8`; 203/203 tests passed locally (PowerShell 5.1 runner). No stale agent sessions.</li><li>Course materials were located, and the missing ones were provided by the user. The assignment PDF has a broken Hebrew text layer, so it was transcribed from page images. Text extracts are in the git-ignored `academic/sources/`.</li><li>Local, git-ignored permission rules (prompt 37, option A): read-only `additionalDirectories` for the specialists, and an allow rule for `Task-Board.ps1` only.</li><li>Mesh **M8A 12/12**.</li><li>Board **B004**, the expert committee: 7/7, every task on attempt 1. The operator verified the committee's citations against the booklet and found 6 issues (OV-1 to OV-6), all applied in the PRD.</li></ul>Details: `academic/planning/` |
| 9 | **Professional academic team and LaTeX foundation** (prompts 39–41).<ul><li>**Team:** six sessions in `team/<role>/`; launcher `-Team academic`. `Task-Board.ps1` identities, with `director` as coordinator. 15 Skills. Role-scoped, git-ignored local `Edit` rules, tested before launch.</li><li>**Report foundation:** `report/` (PRD and PLAN moved with `git mv`), `sentinel.cls`, `tools/build.ps1` (staged ASCII build, because biber fails on Hebrew paths, F-001), `render-pages.ps1`, `qa-scan.ps1`; Python 3.12.10 user install via winget, with matplotlib 3.9.2 and numpy 2.1.3.</li><li>**Board B005**, 15/15: check-ins, D1 (20 findings), R1 (red team NOT ACCEPTED), F1 (CLS v0.2), V1/V2, **G1 FAIL**. A **Claude usage limit** interrupted F1 from 17:22 to 18:21 UTC; the director recovered it and the fixer finished on attempt 2.</li><li>**Board B006**, 8/8: CLS v0.3, a new latent glyph defect, then v0.4; **G1 PASS** with 2 carried findings.</li><li>**Tests:** 115 + 107.</li></ul>Details: `docs/academic-team-report.md` |
| 10 | **Research foundation and chapter wave 1** (prompt 42).<ul><li>**Board B007**, 12/12. **Research:** 19 sources considered, 14 verified at abstract level, 5 rejected; flagship candidate Du et al. 2024.</li><li>**Chapters:** ch1 (about 3.2 pp.) and ch2 (about 3.7 pp.). **Figures:** 1.1, 2.1, 2.2. **Tables:** 2.1 and 2.2.</li><li>**Red team:** found 2 PRD flaws, now fixed in PRD v1.2.</li><li>**Fixes and gates:** 54 findings verified; CLS v0.6; G2, G3, G4 PASS.</li><li>**Interruption:** a second usage limit interrupted W2, which the director recovered.</li></ul>Details: `docs/chapter-wave-1-report.md` |
| 11 | **Literature, flagship paper and market: chapter wave 2** (prompt 44, partner's computer).<ul><li>**Setup:** sync, Python 3.13 venv, recreated role permissions, launcher `-Resume`.</li><li>**Board B008**, 24/24. **Research:** 10 sources added; Du et al. 2024 read in full; predictive-analytics gap closed.</li><li>**Chapters:** ch3 (10 pp.; Tables 3.1, 3.2; Figure 3.1) and ch4 (6 pp.; Tables 4.1, 4.2; Figures 4.1, 4.2, ILLUSTRATIVE).</li><li>**QA:** red team NOT ACCEPTED, then resolved; F-055 to F-077 verified (F-077 found by the operator's page check); CLS v0.11; G2, G3, G4, G11-partial PASS.</li><li>**Interruption:** a usage limit interrupted V1 and W5, which the director reopened.</li></ul>Details: `docs/chapter-wave-2-report.md` |
| 12 | **Alternatives, work plan and risks: chapter wave 3** (prompt 45).<ul><li>**Board B009**, 22/22, with workers notified only when their tasks became claimable.</li><li>**Chapters:** ch5 (8 pp.), ch6 (5 pp.) and ch7 (4 pp.); an early ch8, executive summary and abbreviations draft.</li><li>**Numbers:** `sentinel_plan.py` with assertions, independently recomputed by the operator.</li><li>**QA:** red team NOT ACCEPTED, then resolved; F-078 to F-089 verified; CLS v0.12; G2, G3, G4, G11-partial PASS.</li></ul>Details: `docs/chapter-wave-3-report.md` |

## 4. Implementation decisions (and why)
- **Separate CLI sessions, native messaging only.** This is a course requirement. No
  subagents, Agent Teams, agymesh, MCP or hub.
- **Session name = address.** The launcher passes `--name <role>`. Duplicate names make
  messages ambiguous, so the launcher refuses to start if a `claude` process already has
  `--name master|painter|poem|joker`.
- **Same permission mode (`manual`) for all agents.** A message sent to a session that
  bypasses permission prompts is held for approval, so mixed modes break delivery. Bypass
  modes are not offered.
- **Startup prompt as a positional argument** (`claude --name x "<prompt>"`). Each agent
  announces its role and waits, with no manual pasting.
- **Self-contained messages.** Running sessions do not reload `CLAUDE.md`, so every
  `MESH-START`, `TASK` and `REVISE` carries its full rules. Skills *are* reloaded live,
  which is why the procedures live in skills.
- **Asynchronous by design.** Nothing polls or waits in a loop. Agents send and end
  their turn. An idle session starts a new turn when a message or idle notice arrives.
- **Specialists talk only to the master,** except for the PING/PONG connectivity
  exception.
- **Validation without rewriting.** The master never edits creative content; it sends
  `REVISE`, at most 3 attempts. Rejected messages are logged in the JSON and never
  answered, which prevents loops.
- **The state file is the round record.** `rounds/<round>.json` holds the round's state
  and results, with no database. Only one round may be open at a time. IDs are `C001`,
  `C002`, …
- **Deterministic HTML renderer (milestone 5).** HTML comes from a PowerShell script, not
  from the master model:
  - **No rewriting.** Texts can't be rewritten or "fixed" by a model.
  - **Reproducible.** Output is byte for byte the same, so re-renders don't make Git diffs.
  - **Testable.** The renderer has its own test suite.
  - **No new dependencies.** PowerShell already runs the launcher.

  The master's part of "combining the results" is running the script at the end of the
  skill. Further rules:
  - **Escaping and errors.** Every text is HTML-escaped. Bad records are refused (exit 1, no
    page). A round is shown as completed only if the record and all three roles agree.
  - **Self-contained pages.** No JS, no web fonts and no network. A system serif is used
    for Hebrew, monospace with ligatures off for the art, `unicode-bidi: plaintext` per
    line, and the art in an LTR `<pre>`.
  - **Committed output.** `html/` is committed, so the pages can be viewed straight from the
    repo. A test fails if a committed page is out of date.
  - **Script encoding.** The scripts contain Hebrew and are saved as UTF-8 with BOM, which
    Windows PowerShell 5.1 needs. `Start-Agents.ps1` stays pure ASCII.
- **Shared task board (milestone 6).**
  - **Storage and locking.** One JSON file per board, changed only by `Task-Board.ps1`
    while holding an OS lock (`FileShare.None` on `B###.json.lock`). That gives atomic
    claims across processes with no database or service, and a crashed holder releases the
    lock automatically. Writes are atomic: a temporary file, then `File.Replace`.
  - **Identity and leases.** Identity comes from the working directory. Each claim issues a
    new lease, so stale results after a recovery are refused. One task per agent at a time.
  - **Recovery** is the master's job (`recover`), on a failure or on an idle notice from an
    agent that still owns a task.
  - **Messaging.** `BOARD-OPEN` and `BOARD-REPORT` are notifications only; the board is the
    authority. `BOARD-OPEN` carries the full worker loop, because running agents don't
    reload `CLAUDE.md`.
  - **Bash, not PowerShell.** Agents call the script through the **Bash** tool. A native call
    from the PowerShell tool on PS 5.1 drops embedded `"` (verified).
  - **Permissions.** The narrow allow rule for the script is local and git-ignored, a
    decision the user made (prompt 25). It is not committed, so each machine decides.
- **Red-team fixes (milestone 7).**
  - **Results via stdin.** Results go to the board through a Bash heredoc (`-ResultStdin`):
    the bytes are stored exactly, with no shell or argument escaping.
  - **Robust writes.** A held board file is retried, and the temporary file is always
    cleaned up.
  - **Attempt cap.** Abandoned recovery respects the attempt limit.
  - **Result display.** Results take their direction from the text, and non-Hebrew results
    are shown in monospace.
  - **Single-agent restart.** `Start-Agents.ps1 -Role` refuses a duplicate name.
  - **Kept as is, with reasons:** the creative-round JSON written by the model, and the
    phone art size. See the report.
- **Review committee pattern.** The project's own agents review read-only as board tasks,
  and the master consolidates them through a task that depends on all reviews. This is the
  template for the academic red team.
- **Operator pattern.** A development session (not one of the four agents) can drive
  tests by sending **one request message to `master`**, for example "please run
  /creative-round <topic> and send me the summary". The master did this reliably and
  replies to the requester's `from` address. The operator must never message specialists
  as if it were the master, and never impersonate an agent.

## 5. Known issues and limitations
| # | Issue | Impact / workaround |
|---|---|---|
| 1 | **Idle notices are not guaranteed.** In C002, painter's notice never arrived (5 of 6 did) | A silent specialist can leave a round `pending`. Fix with `/creative-round status`, then `resend <role>` or `close` |
| 2 | **No timers.** Claude Code has no verified timer or callback apart from idle notices | Recovery is manual (see above) |
| 3 | **The master's file writes and its `Render-Round.ps1` command need approval** in `manual` mode (seen again in C004) | Approve in the master tab. A project allow rule `{"permissions":{"allow":["Edit(/rounds/**)"]}}` in `.claude/settings.json` would remove the prompt. Adding it automatically was blocked as a change to permission settings, so a human must decide to add it |
| 4 | **Launching from inside a Claude session** makes the agents child sessions, which are not reachable for messaging | The preflight check blocks it. Always launch from a normal terminal |
| 5 | **Untested live paths:** `REVISE`, rejection of duplicate/stale/wrong-sender messages, `resend`, `close`, a real incomplete round, and the launcher's `-NoWindowsTerminal` fallback. A board **failure and recovery was verified live** in B003 | The code and instructions exist, and fixtures cover the renderer side. Test them deliberately if they matter |
| 6 | **CLAUDE.md edits don't reach running agents** | Relaunch after pulling changes to any `CLAUDE.md` |
| 7 | **Duplicate detection is machine-wide and name-based** | Another project's session named `master` also blocks the launch |
| 8 | **Same machine only.** WSL 2 and native Windows sessions can't reach each other; cross-machine messaging needs Remote Control (untested) | Run all four agents in one environment |
| 9 | **Relevance and rhyme are judged by the master model,** not by deterministic code | Acceptable for the course; note it in the final report |
| 10 | **Loop throttle.** After long exchanges, `SendMessage` may return `Not delivered: this session keeps answering other sessions` | Type a prompt in that session |
| 11 | **An agent can exit on its first launch.** On computer 2, painter's session ended before it registered (no transcript, cause unknown) | Run `..\Start-Agents.ps1 -Role painter` in its tab. Since milestone 7 it refuses if `painter` is still running |
| 12 | **Specialists may ask to read files outside their folder.** In R1452, joker wanted to Read `../.claude/skills/mesh-check/SKILL.md` and waited on the prompt, which stalled the run for about 4 minutes | Approve or deny (MESH-START already carries the rules). For review tasks, give the specialists read-only `additionalDirectories` access (README, Permissions). Watch the tabs during runs |
| 13 | **Stale pages.** If a record becomes malformed, re-rendering it reports an error but leaves the old page (the script never deletes) | The index drops the round. Delete the page by hand if needed |
| 14 | **Fonts.** The Hebrew serif (FrankRuehl/David) is a Windows font; other systems fall back to their own serif | Cosmetic only; the text is unchanged |
| 15 | **GitHub email privacy.** The second collaborator's account blocks pushes whose commits contain the private email (`push declined due to email privacy restrictions`) | That clone uses the account's `…@users.noreply.github.com` address as a **repo-local** `user.email`. Each collaborator sets their own identity; never use the partner's |
| 16 | **Board identity is by working directory,** not cryptographic. It prevents accidental cross-agent actions, not a hostile one. An operator session in the root would count as master | Role files forbid it, and operator sessions use only `status`/`show`. All actions are in the board history and the transcripts |
| 17 | **Abandoned board tasks need the master.** Recovery depends on idle notices, which are not guaranteed, or a manual `recover` | `/task-board status`, then `/task-board recover <board> <task> -Force`, then `/task-board start` |
| 18 | **Board commands prompt in `manual` mode** unless the optional local rule exists. Local settings are not in Git | Recreate the rule from the README on a new machine, or approve the prompts |
| 19 | **In the live runs the claims were seconds apart.** Lock contention was exercised only by the automated race tests | That is expected. The tests start 12 processes at a barrier |
| 20 | **A heredoc whose art contains `> < ( )` asks for approval** even with the allow rule (Claude Code's parser). painter's T5 in B003 waited about 7 minutes | One approval in that tab. The master correctly did not treat the task as abandoned |
| 21 | **Creative-round state is written by the master model** (review C5), with no script and no lock | It worked in 4 rounds, and the renderer refuses inconsistent records. If it ever fails, write a transition script like `Task-Board.ps1` |
| 22 | **The round sender check uses `from-name`** (review C15) | Names are unique only via the launcher, which now refuses duplicates in both modes |
| 23 | **Dependents of an exhausted failed task stay pending** (review C8) | `recover -Force` the failed task, or start a new board |

## 6. How results were verified (reproducible without this history)
Each Claude Code session writes a local transcript at
`%USERPROFILE%\.claude\projects\<mangled project path>\<session-id>.jsonl`. **These are
private; never commit them.**
- **Incoming messages** are `{"type":"queue-operation","operation":"enqueue"}` records.
  Their `content` holds `<cross-session-message from="…" from-name="<sender>">` followed by
  the text.
- **Outgoing messages** are assistant `tool_use` blocks with `"name":"SendMessage"`, whose
  `input.to` and `input.message` hold the recipient and text. The matching `tool_result`
  says whether it was delivered.
- **Concurrency:** all `TASK` sends share one assistant `message.id`, which means one
  model response.
- **Authorship:** compare `rounds/<id>.json` content with the specialist's own
  `SendMessage` text.

Put only sanitized summaries in `docs/`: headers, times and roles. Leave out pipe
addresses, session IDs and absolute paths.

## 7. Completed infrastructure vs the remaining academic assignment
### Completed (milestones 1–7): the multi-agent infrastructure
- Four independent, named CLI sessions, launched and checked by `Start-Agents.ps1`, using
  native `ListAgents`/`SendMessage` only. Mesh 12/12 in four runs on two computers.
- Delegation with validation and revision (`/creative-round`). Rounds C001–C004, each 3/3.
- Deterministic, tested HTML presentation (`Render-Round.ps1`, `Task-Board.ps1 render`).
- A concurrency-safe shared task board (`/task-board`) with claims, leases, dependencies,
  failure recovery and a full history. Boards B001–B003, including a real failure and
  recovery and a review committee.
- An independent red-team review with corrective engineering, 203/203 automated tests, and
  a complete prompt and message history.

### Academic assignment: status after milestone 9
*Milestone 9 superseded the M8 table below: the PRD and plan are now `report/PRD.md` v1.1 and `report/PLAN.md` v2.0, the LaTeX project exists, and the Writer, Detector, Fixer, red-team and QA Skills exist. The roles run as a **dedicated academic team** (`team/<role>/`), not on the demo agents.*

**Carried into milestone 10:**
- F-037 (sample diagram colours) and F-038 (code continuation indent).
- Missing fixer sections in F-035 and F-036.
- Local-time stamps in register rows F-035 to F-038.

#### Milestone 8 table (historical)
| Requirement | Status | Where / next |
|---|---|---|
| Requirements analysis and traceability | ✅ v1.2 / RTM v2 | `academic/planning/01`, `02` |
| Expert committee | ✅ Board B004: E1–E3, X1–X3, C1 | `academic/planning/03`, `04`; `prompts/agent-communication/14` |
| PRD | ✅ v1.0 (Project Sentinel) | `academic/planning/PRD.md`; it moves to `report/PRD.md` in M9 |
| Production plan | ✅ M9–M14 | `academic/planning/05-production-plan.md`; it becomes `report/PLAN.md` and `TODO.md` |
| LaTeX project, custom CLS, build, PDF | ⬜ M9 | PRD §10–§11 |
| Writer, Detector, Fixer, red team, QA Skills | ⬜ M10 | PRD §13–§14. **The committee decided not to add agent folders**: the roles map onto painter, poem, joker and master, as Skills plus board chains |
| Chapters, Python graphs, TikZ | ⬜ M11–M12 | PRD §8, §12 |
| QA, red team, incident investigations | ⬜ M13 | PRD §14–§15 |
| README evidence, reproducibility, push | ⬜ M14 | PRD §15 (G9, G10) |

**Blockers and notes written for milestone 9** (historical. Python was installed in M9, and the fonts load by file name, so items 1 and 2 are resolved):
1. **Python is not installed on computer 1.** Only the Microsoft Store stub is present, and
   the graphs must be generated with Python. Install it, or generate the graphs on computer 2.
2. **Fonts.** MiKTeX LuaLaTeX and latexmk are installed, and Windows David, Arial and
   Calibri are present. `luaotfload-tool --find` resolved neither "David CLM" nor
   "Libertinus Serif" by name, so check the fonts at gate G1.
3. **Students' decisions** (not blockers for M9):
   - the exact deadline hour;
   - repository access for the lecturer (deferred, prompt 37);
   - whether this repository counts as the "new repository";
   - the group code, report form and self-grade.
4. **Local permission rules on computer 1** were created per prompt 37 and are git-ignored.
   They do not exist on computer 2 unless they are recreated there.

## 8. Rules for whoever continues
- **Record your prompts (course requirement).** Save every user prompt you give a
  development session, including follow-ups, corrections, mid-turn messages and answers to
  Claude's questions. Keep each one verbatim as the next numbered file in `prompts/` (next:
  `44-...md`), and add it to the index in `prompts/README.md`. Put new inter-agent task
  messages in `prompts/agent-communication/`. Follow the format and redaction rules in
  `prompts/README.md`.
- Commit only project files. Never commit transcripts, `.claude/settings.local.json`,
  credentials or absolute personal paths (`.gitignore` covers the common cases).
- Don't fabricate results. Record failures as failures.
- Preserve the launcher, `/mesh-check`, `/creative-round` and `/task-board` behavior, or re-verify
  them after changes (run both test suites; restart the agents after any `CLAUDE.md` change).

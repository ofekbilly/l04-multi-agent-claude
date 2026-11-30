# Milestone 9: professional academic team and LaTeX publication foundation

Prompts: [39](../prompts/39-milestone9-academic-team-latex.md) (specification),
[40](../prompts/40-answer-academic-agents-ready.md) (agents launched),
[41](../prompts/41-recovery-after-usage-limit.md) (recovery after the usage limit).
Agent messages: [`agent-communication/15`](../prompts/agent-communication/15-academic-team-B005.md)
(board B005) and [`16`](../prompts/agent-communication/16-academic-team-B006.md) (board B006).

## 1. The professional team
The demo agents (master, painter, poem, joker) were **not renamed**. They keep their folders, role
files, Skills, boards, tests and evidence, and still start with `.\Start-Agents.ps1`. The report is
produced by a separate team of six independent Claude Code sessions, each in its own folder with
its own role file:

| Session | Folder | Responsibility (verbatim from its CLAUDE.md) | Skills |
|---|---|---|---|
| `director` | `team/director/` | orchestration, project management, requirements enforcement and final acceptance | `sentinel-director`, `qa-super`, `sentinel-board` |
| `writer` | `team/writer/` | academic research, chapter planning and content production | `report-writer`, `sentinel-board` |
| `publisher` | `team/publisher/` | LaTeX architecture, typography, visual identity, figures and publication quality | `report-publisher`, `sentinel-board` |
| `detector` | `team/detector/` | independent detection of factual, technical, structural and visual defects | `report-detector`, `qa-BiDi`, `qa-table`, `qa-code`, `qa-img`, `qa-typeset`, `qa-infra`, `qa-cls-version`, `sentinel-board` |
| `fixer` | `team/fixer/` | correction of verified defects through the appropriate Skills or document class | `report-fixer`, `report-writer`, `sentinel-board` |
| `redteam` | `team/redteam/` | independent critical review of assumptions, claims, methodology and overall quality | `report-redteam`, `sentinel-board` |

**Changes to existing infrastructure, kept minimal:**
- **Launcher:** `Start-Agents.ps1 -Team academic`. The default stays the demo team, and the
  duplicate-name check covers the selected team.
- **Board identities:** `Task-Board.ps1` resolves `team/<role>/` folders. `director` has the
  coordinator rights of `master` (create, add, recover, render); every other right is unchanged.
- **Root `CLAUDE.md`:** the "which session are you" note now tells academic sessions to ignore it.

**Why six sessions:** all six ran simultaneously on this computer next to the operator, with no
resource problems. A smaller configuration was not needed.

**Each agent loaded the correct role file.** Each startup line repeats its Responsibility exactly
as written in its own `CLAUDE.md`, checked in all six transcripts. Example: "detector ready -
independent detection of factual, technical, structural and visual defects". In check-in tasks
K1–K6, every agent reported reading its Skill files, stated that the Skill tool lists them by
name, and restated its write scope.

**Permissions** are local and git-ignored, following prompt 37 option A:
- read-only `additionalDirectories` for the project;
- Bash allowed only for `Task-Board.ps1` and the three report tools;
- `Edit` rules limited to each role's write scope. For example, the red team may write only
  `report/qa/redteam/**`.

The rules were tested before launch with a one-shot session: the write inside the scope
succeeded, and the write to `chapters/` was denied.

## 2. LaTeX foundation (`report/`)
| Item | Result |
|---|---|
| Layout | `main.tex`; `chapters/ch1…ch8` (headings and content plan only, no prose); `front/`; `sentinel.cls`; `references.bib` (IEEE, biber); `figures/{src,out,tikz}`; `tests/typography-test.tex`; `tools/`; `qa/`; `PRD.md`, `PLAN.md`, `TODO.md`, `README.md`, `SKILLS.md` |
| Class | `sentinel.cls`, the only design file. Binding layout from BOOK Table 11.1: David CLM 12 pt, 1.5 spacing, justified, 2.5 cm margins + 0.5 cm gutter, figure captions below and table captions above. Palette: navy, teal, restrained amber, plus red and violet for risk and AI forecast. It also provides the BiDi commands of BOOK Prompt B1 (`\en`, `\num`, `\pct`, `\range`, `\nis`, `\usd`, `\unit`, `\heb`), boxes, table style, `pythonbox`, `sentineldiagram`, title page, banner and footer. Versioned with a changelog: v0.1 (operator), v0.2 (fixer, Q1), v0.3 (fixer, Q2) |
| Build | `tools/build.ps1`: figures, then staging to an ASCII temp folder per process, then `lualatex → biber → lualatex → lualatex` with a fixed `SOURCE_DATE_EPOCH`, then log parsing. Exit code 0 = clean, 1 = blocking findings, 2 = tool failure |
| Python | Not installed at the start (Microsoft Store stub only). Installed: **Python 3.12.10, user level, via winget**, with the `py` launcher. `report/.venv` holds matplotlib 3.9.2 and numpy 2.1.3 (`figures/requirements.txt`). The sample figure is labelled SYNTHETIC, and two runs gave byte-identical PDFs (md5 `9dad6e16…`) |
| Reproducibility | P2 (publisher): two sequential builds both exited 0 with 9 pages and identical text SHA-256 `4b6c8caf…`. This is evidence for gate G9 in milestone 14 |

## 3. Quality-control workflow and register
- **Workflow:** Writer → Detector → Red Team → Fixer → Detector verification → Director gate,
  run as dependent board tasks. The Detector and the Fixer are always different sessions.
- **Register:** `report/qa/register.md` plus one file per finding, `findings/F-###.md`, with these
  fields:
  - ID, severity, affected file or requirement, evidence;
  - root cause, and why earlier checks did not detect it;
  - corrective action and preventive action;
  - verification.
- **Locus rule:** every fix goes through the CLS, a Skill, a figure source or a tool, never into
  the text directly (the EX02 iron rule). `ONE-PLACE` fixes are possible only by re-running the
  writer Skill.
- **Incidents** (faults found by a human) get `incidents/INC-###.md`. None occurred in
  milestone 9.

## 4. Coordination test and QA round Q1 (board B005)
| Time (UTC) | Event |
|---|---|
| 17:09 | Operator request to `director` |
| 17:10 | **`director` found F-003:** its first `create` was refused, because the identity loop for `team/<role>/` had never been inserted (an operator scripted-edit defect). It reported the cause and the missing code, and touched nothing |
| 17:11–17:13 | Operator fixed `Task-Board.ps1` and added 14 identity tests (111/111). The director created B005 (13 tasks) and opened it to five workers |
| 17:13–17:16 | Check-ins K1–K6 completed. The publisher's P1 reproducibility pre-check failed on run 1 because of a staging collision with the detector's build (F-004 symptom), and it also found F-005 |
| 17:13–17:20 | **D1, detector:** 20 findings, F-004 to F-023, from the build summary, the scan and **every page image**. **R1, red team:** "NOT ACCEPTED", 5 blocking points with line numbers and quotes |
| 17:21 | T1, detector triage of the red-team points |
| 17:21–18:21 | **Claude usage limit.** The fixer had claimed F1 (17:21:44) and stopped. Nothing ran for an hour |
| 18:21 | After the reset: `director` recovered F1 with the reason "fixer went idle holding F1, likely usage limit interruption". The fixer re-claimed it at attempt 2 |
| 18:21–18:28 | **F1, fixer:** F-006 to F-023 fixed through CLS v0.2 and the figure sources, with root cause and prevention recorded. It left TOOL findings F-004 and F-005 open as outside its scope, and flagged a possible header-alignment defect without recording it itself |
| 18:28 | Operator found **F-024** while inspecting the recovery (history attributed the director's actions to `master`; wrong `NEXT` path). Fixed, with 2 tests (113/113). It asked the director to hold V1; V1 had already started, so the director scoped V1 and added V2 for the operator's TOOL findings without discarding work |
| 18:28–18:35 | **V1/V2, detector:** 24 findings verified. **New:** F-025 (mirrored header and footer), F-026 (mirrored gutter), F-027 (bibliography in the margin, a v0.2 regression), F-028, F-029 |
| 18:36–18:38 | P2: reproducible. **G1: FAIL**, correctly, because PRD §15 requires zero BiDi findings, and F-025 to F-027 were open |

**Independence check.** Before the agents ran, the operator recorded its own visual observations
of v0.1 privately (9 items, V1–V9, not shared with any agent). The detector independently found
**all nine** and 11 more, including two defects in the operator's own build script.

## 5. QA rounds Q2 and Q3 (board B006) and gate G1
| Time (UTC) | Event |
|---|---|
| 18:45 | Operator fixed the TOOL findings F-028 (staging folders never removed) and F-029 (`Get-FileHash` missing under PS 5.1 from Bash). Board tests: 114/114 |
| 18:41–18:52 | **F2, fixer:** F-025 to F-027 fixed (CLS v0.3, mirrored header/footer, gutter, bibliography indent). **V3, detector:** verified F-025 to F-029 and re-checked F-006 to F-023 for regressions; measured margins of 2.49 cm and 3.02 cm with the gutter on the right. **R2, red team:** all 5 blocking R1 points resolved |
| 18:52 | **G1 re-decision 1: FAIL.** V3 found F-030, a blocking latent defect: the Hebrew list bullet U+2022 is a missing glyph, which the stress page did not exercise |
| 18:5x | Operator decision on red-team point R1-7: the students' design direction (prompt 39) reserves amber for risks and warnings only; PRD §11 updated |
| 18:55–19:05 | **T2, detector:** red-team points N1 (stress test lacks regression cases) and R1-7 recorded as F-031 and F-032; R1-8 rejected with a reason. **F3, fixer:** CLS v0.4 (F-030, F-031, F-032, plus two latent faults the detector then recorded as F-035 and F-036). **V4, detector:** all verified; new F-037 and F-038, both carried. **G3, director** |
| 19:05 | **G1 final: PASS, with carried items** (`report/qa/gates.md`) |

**Final state of the template:**
- `sentinel.cls` **v0.4**.
- The typography test has **12 pages, 0 errors, 0 undefined references, 0 missing glyphs,
  0 overfull boxes**, and the build exits 0.
- **38 findings: 36 verified, 2 open** (F-037 major, FIGURE-SRC; F-038 minor, CLS), both carried
  to milestone 10.
- **Red team:** 2 reviews, `RT-B005-R1` ("NOT ACCEPTED", 5 blocking) and `RT-B006-R2` (all
  resolved).
- **Skills:** in Q1 the fixer added prevention rules naming their finding IDs to four Skills:
  `report-publisher`, `report-writer`, `qa-img` and `qa-table`.

**Honest process notes:**
- **Q3 sequence:** in F3 the fixer corrected two latent faults *before* the detector recorded
  them. The detector then recorded and verified them as F-035 and F-036, but their fixer sections
  (root cause, corrective and preventive action) are still empty. This is a follow-up for the
  fixer in milestone 10.
- **Dependencies:** `Task-Board.ps1` cannot change an existing task's dependencies, so the
  director kept G1 waiting for V2 and P2 by its own rule and documented it.
- **Timestamps:** register rows F-035 to F-038 record local time (21:00) in a column labelled
  UTC. They are kept as written and listed as a carried documentation item.
- **No incidents:** no fault was found by a human in this milestone, so `qa/incidents/` is empty.
  None were invented.

## 6. Defects found in milestone 9, by source
| Found by | Findings |
|---|---|
| operator (development) | F-001 biber Hebrew path, F-002 Python console encoding, F-024 history author |
| director | F-003 board identity |
| detector | F-004 to F-023, F-025 to F-038 (F-031 and F-032 from red-team points) |
| red team | 5 blocking and 4 major points in RT-B005-R1. The detector confirmed and recorded them, or merged them with its own findings (T1) |
| fixer | The header/footer observation (recorded by the detector as F-025, partly confirmed). F-035 and F-036 were fixed first and recorded after (§5) |

## 7. Tests
- `tests/Test-TaskBoard.ps1`: **115 passed** (final run). The original 97, plus 14 academic-identity tests
  (F-003), 2 attribution and path tests (F-024), and up-to-date checks for the new board pages.
  The helper is now .NET-based (F-029).
- `tests/Test-RenderRound.ps1`: **107 passed.**
- The creative demo is unchanged. Its regression tests pass, and its boards and pages are
  byte-identical.

## 8. Page budget
The target changed from 24 to **35–40 meaningful pages**, following the BOOK Table 1.1 budget of
37 body pages plus 4 front pages. The hard floor stays at 15 pages. A "minimum viable" budget of
26 pages is used if time runs short. See `report/PLAN.md` §1 and §3 for the chapter-level
parallel schedule (milestones 10–14).

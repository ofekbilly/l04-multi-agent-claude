# PLAN – Project Sentinel report production (milestones 9–14)

**Version 2.0** (milestone 9).
- **v1.0** was written in milestone 8 as `academic/planning/05-production-plan.md` and moved
  here with `git mv`, so its history is kept.
- **v2.0** changes two things:
  - the page target goes from 24 to **35–40 pages**, at the students' request (prompt 39);
  - work is assigned to the **professional academic team** of milestone 9.
- The task list is in [`TODO.md`](TODO.md), and the requirements are in [`PRD.md`](PRD.md).

**Deadline:** 2026-12-01; the exact hour is unconfirmed, so plan as if it were 08:00.
**Rule:** push a compiling PDF at the end of every milestone, so a usable submission always exists.

## 1. Page budget (BOOK Table 1.1, p.4)
The **target is 35–40 meaningful pages**, which is close to the course recommendation. The
**hard floor is 15 pages** (EX02). Padding is forbidden: if time runs short, completeness and
rigor come before length (cut list, §4).

| Part | Content | Target pp. | Minimum viable pp. |
|---|---|---|---|
| Front (i–iv) | Title page, executive summary + keywords, TOC, lists, abbreviations | 4 (separately numbered) | 4 |
| ch1 Introduction | Trend → context → motivation → report map | 3 | 2 |
| ch2 Problem and objectives | Quantified gap, SMART objectives, requirements specification | 4 | 3 |
| ch3 Literature and flagship paper | Themes, literature matrix, flagship analysis, gap | 9 | 6 |
| ch4 Market | TAM/SAM/SOM, technical survey, comparison, 2 graphs | 6 | 4 |
| ch5 Alternatives and architecture | 3 alternatives, weighted matrix, sensitivity check, architecture, innovation | 8 | 5 |
| ch6 Work plan | WBS, RACI, Gantt with critical path | 4 | 3 |
| ch7 Risks | Register, P×I matrix, mitigation | 2 | 2 |
| ch8 Summary | Readiness, 3 immediate actions | 1 | 1 |
| **Body total** | | **37** | **26** |

## 2. Team and responsibilities (milestone 9)
| Agent | Main work in M10–M14 |
|---|---|
| `director` | Opens one board per production wave; enforces the PRD; runs `qa-super`; decides gates in `qa/gates.md` |
| `writer` | Chapters and front matter with `report-writer`, including source verification (three-step check) |
| `publisher` | Python graphs, TikZ diagrams and tables for each chapter, in parallel with the writer; new CLS features; builds |
| `detector` | QA families after each chapter group; verifies fixes |
| `fixer` | Fixes verified findings through the CLS, a Skill or a figure source; incident records |
| `redteam` | Independent review of each chapter group and of the overall argument |

## 3. Schedule (parallel pipeline)
The writer is the critical path. Everyone else works one step behind or in parallel, so no agent
waits idle.

| Milestone | Slot | writer | publisher | detector / fixer | redteam | director |
|---|---|---|---|---|---|---|
| **M9** Foundation (this milestone) | – | – | CLS v0.x, build, typography test | QA round on the typography test | – | Board coordination test, gate G1 |
| **M10** Wave 1 | about 2 h | Verify sources for ch3; write ch1, ch2 | ch2 lead-time graph; ch1 funnel; ch2 chain (TikZ) | Detect/fix ch1–2 | Review ch1–2 | Gate G2/G3 on ch1–2 |
| **M11** Wave 2 | about 2.5 h | ch3 (9 pp.), ch4 | Literature-matrix table; market radar + scatter; TAM/SAM/SOM layers | Detect/fix ch3–4 | Review ch3–4 | Gates |
| **M12** Wave 3 | about 2.5 h | ch5, ch6, ch7 | Score bar + sensitivity; architecture/data flow; WBS tree; Gantt; risk heat matrix | Detect/fix ch5–7 | Review ch5–7 | Gates |
| **M13** Integration and full QA | about 1.5 h | ch8, front matter (summary, keywords, abbreviations) | Final layout pass | Full `qa-super` round on `main`; incident records for human-found faults | Whole-report review | G7, G8, G11, G12 |
| **M14** Publish | about 1 h | – | Final PDF; screenshots | Reproducibility check (G9) | – | G9, G10; push. **Done 2026-12-01**: the student review SR-M13 was corrected on board B011, and all gates G1–G4 and G7–G12 PASS |

The waves can overlap. The writer starts the next wave as soon as it has submitted the previous
chapters, while QA runs on them.

## 4. Cut list (first cut first)
1. Decorative graphics.
2. Byte-identical rebuild (G9 still requires the same page count and text hash).
3. Separate `qa-infra` and `qa-cls-version` runs (merged into a single Detector run).
4. Per-page QA record.
5. Sensitivity plot.
6. Body pages from 37 toward 26 ("minimum viable" column), never below 15.
7. Literature down to 6–8 verified papers.
8. Minimal README visuals.

**Never cut:** PRD §7, Table 11.1, the public-copy ID rule, and the students' separate uploads.

## 5. Resource rules (MOODLE, L04 §12.1)
- One board per wave.
- Red team once per chapter group.
- QA rounds only on changed chapters.
- No extra committee rounds.
- At most two heavy jobs (LaTeX builds) at the same time.

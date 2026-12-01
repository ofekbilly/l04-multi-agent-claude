# Requirements traceability matrix (RTM)

| Field | Value |
|---|---|
| Version | **v2.6** (milestone 14: student review, incidents, G9, G10, final PDF, board B011). v2.5 was milestone 13: integration and full QA, board B010. v2.4 was milestone 12: ch5–ch7, early ch8, board B009. v2.3 was milestone 11: ch3 literature and flagship, ch4 market, board B008). v2.2 was milestone 10 (research and ch1–ch2). v2.1 updated the statuses after gate G1 (M9); v2.0 was milestone 8. v1.1 was the operator draft. v2 applies the expert committee (board B004: E1 additions, C1 decisions) and the operator findings OV-1 to OV-6 ([04](04-committee-consolidation.md)) |
| Gates | G1–G12 are defined in [PRD.md §15](../../report/PRD.md). Milestones follow [report/PLAN.md](../../report/PLAN.md) |
| Classes | M mandatory · R recommended · D our design decision · U unconfirmed |
| Status values | ✅ met · 🟡 partly met / infrastructure ready · ⬜ not started · ❓ blocked on an open item |

**Milestones:** 9 = report skeleton, CLS and build; 10 = Skills (Writer, Detector, Fixer,
red team, QA); 11 = ch1–3, ch8 and front matter; 12 = ch4–7 and figures; 13 = full QA, red
team and incident investigations; 14 = README, evidence, reproducibility and push.

## A. Producing the report
| ID | Class | Requirement (short) | Deliverable / artifact | Verification | Milestone | Status |
|---|---|---|---|---|---|---|
| A1.1 | M | LuaLaTeX PDF | `report/main.pdf` via `build.ps1` | G2; `pdfinfo` shows a LuaTeX producer | 9, 14 | ✅ LuaTeX producer, clean build (B010 G2, M13) |
| A1.2 | M | ≥ 15 pp. (Hebrew + English) | PDF | G7; page count | 14 | ✅ 60 pp. (B011 G7) |
| A1.3 | R | About 40 + 4 pp. (course). **The committee's target is 24, up to 30** (C1 D1, OV-2) | Page budget, PRD §8 | Pages per chapter vs. PRD §8 | 11–14 | 🟡 known deviation: target revised to 35–40 (PRD D-02, v1.1); the M13 candidate has 57 pp. in total, accepted by the director in B010 G7 |
| A1.4 | M | Images, graphs, summaries, texts, tables | Chapters | G7 | 11–13 | ✅ B010 G7 |
| A1.5 | R | ≥ 1 image, ≥ 1 table, ≥ 1 formula | Chapters (formulas Sⱼ and R) | G7 | 12 | ✅ figures, tables, equations Sⱼ and R (B010 G7) |
| A1.6 | M | Chapters, TOC, IEEE bibliography | `main.tex`, `references.bib` | G2 (biber clean), G11 | 9, 13 | ✅ TOC, IEEE bibliography, biber clean (B010 G2, G11) |
| A1.7 | R | Footer and banner | `sentinel.cls` | G1, visual check | 9 | ✅ CLS banner and footer (G1; B010 page inspection) |
| A1.8 | M | Custom `.cls` | `sentinel.cls` (versioned) | G1 | 9 | ✅ `sentinel.cls` v0.4, G1 PASS |
| A1.9 | M* | Full BiDi, Hebrew and English | CLS wrappers plus markup | G1 stress page, G3 | 9–13 | ✅ full report: B010 G3 PASS |
| A1.10 | M | Book design, heading levels | `sentinel.cls` | G1; TOC to level 3 | 9 | ✅ G1 |
| A1.11 | M | Reproducible: rebuild gives an identical PDF | All sources committed; `check-repro.ps1` | **G9, blocking (OV-1):** same page count and `pdftotext` hash on two fresh-clone builds | 9, 14 | ✅ G9 PASS (M14): two fresh-clone builds, same pages and text hash; byte difference only in the PDF /ID trailer |
| A1.12 | R | lualatex/biber sequence | `build.ps1` | Script | 9 | ✅ |
| A1.13 | R | Minimal compiling project first | M9 skeleton | Compiles before content | 9 | ✅ |
| A2.1 | M | `main.tex` plus one `.tex` per chapter | `report/chapters/ch1–ch8` | G10 | 9 | ✅ M9 |
| A2.2 | M | `.cls` in the project | `report/sentinel.cls` | G10 | 9 | ✅ M9 |
| A2.3 | M | `PRD.md`, `PLAN.md`, `TODO.md` | `report/` (O4 closed by C1) | G10 | 8 → 9 | ✅ `report/PRD.md`, `PLAN.md`, `TODO.md` |
| A2.4 | M | `README.md` at the repository root (and at the project root, E1 E-2) | `README.md`, `report/README.md` | G10 | 8, 14 | ✅ G10 PASS (M14) |
| A2.5 | M | Organized folders | `report/` tree (PRD §10) | G10 | 9 | ✅ M9 |
| A2.6 | M | `.bib` file | `report/references.bib` | G2 | 11 | ✅ |
| A3.1 | M | Graphs from Python | `figures/src/*.py` → `figures/out/*.pdf` | G4 | 12 | ✅ all graphs from figures/src (B010 G4) |
| A3.2 | M | No copyrighted web images | Generated figures only | G4 | 12–13 | ✅ 0 external images (B010 G4) |
| A3.3 | R | Code-generated illustrations (TikZ) | `figures/tikz/` | G4 inventory | 12 | ✅ Figures 1.1, 2.1, 3.1, 5.3 architecture, 5.4 data flow, 6.1 WBS |
| A3.4 | M | Every figure and table referenced **and explained** | Chapters | G4 plus a semantic red-team check (CS-2) | 13 | ✅ every float referenced and explained (B010 G4) |
| A3.5 | R | Four figure rules | Figures; palette in the CLS and in `sentinel_style.py` | G4 | 12–13 | ✅ palette identical in CLS and Python (B010 G4) |
| A3.6 | M | Python code committed | `figures/src/` | G10 | 12, 14 | ✅ committed; regenerated identically in G9 |
| A4.1 | M | Working agent team, verified | `Start-Agents.ps1`, `/mesh-check` | Mesh 12/12 | 8 | ✅ M8A 12/12 on this computer |
| A4.2 | R | Expert committee → PRD | Board B004, `PRD.md` | `prompts/agent-communication/14-committee-B004.md` | 8 | ✅ B004 7/7 |
| A4.3 | M | Role agents built as Skills | `.claude/skills/` (PRD §13) | Skill files plus logged runs | 10 | ✅ M9 (Skills and logged runs, B005/B006) |
| A4.4 | M | Detector and Fixer | `qa-detector` (joker), `cls-fixer` (painter) | G12 | 10, 13 | ✅ M9 (Skills and logged runs, B005/B006) |
| A4.5 | M | Automatic red team between agents | `report-redteam` board tasks | G8 | 10, 13 | ✅ RT-B005-R1, RT-B006-R2 |
| A4.6 | M | Incident investigation per human-found fault | `report/qa/incidents/INC-*.md` | G12 | 13 | ✅ INC-001–INC-007 for the student-discovered SR-M13 faults, grouped by root cause and verified (B011; G12 PASS) |
| A4.7 | M | Iron rule: fix via Skill or CLS (locus rule) | Git history, `qa/findings/` | `qa-super` git-log check (PRD §14) | 10–14 | ✅ locus rule applied: 36 findings fixed through CLS, Skill, figure or tool |
| A4.8 | M | `qa-super`, `qa-BiDi`, `qa-table`, `qa-code`, `qa-img` | Named families (OV-4) | Run log per family | 10, 13 | ✅ M9 (Skills and logged runs, B005/B006) |
| A4.9 | R | `qa-typeset`, `qa-infra`, `qa-cls-version` | As above (cut item 3) | Run log | 10, 13 | ✅ M9 (Skills and logged runs, B005/B006) |
| A4.10 | R | Page-by-page PDF check | `qa/` page record | G6 (best effort) | 13 | ✅ changed pages rendered at reading scale (B011 V1–V3); full read in B010 D1 |
| A4.11 | M | Precise agent instructions | Skills plus prompts | Prompt logs | 8–14 | 🟡 ongoing |
| A4.12 | R | Resource management | Production plan, resource rules | No unnecessary rounds | 8–14 | 🟡 |
| A4.13 | D | Native Claude Code messaging | Existing infrastructure | Mesh checks | 8 | ✅ |
| A5.1 | M | Prompts folder plus Skill files | `prompts/`, `.claude/skills/` | Index complete, verbatim | every milestone | ✅ prompts 01–48 recorded |
| A5.2 | M | Skills used, list with files | `report/SKILLS.md` | G10 | 10, 14 | ✅ `report/SKILLS.md` (18 Skills with files) |
| A5.3 | M | New repository, not Assignment 01's | This repository | Students (O3) | – | ❓ open for the students |
| A5.4 | M | Full LaTeX project and the PDF in the repository | Git tree | G10, G9 | 14 | ✅ report/main.pdf and the full LaTeX project (G10) |
| A5.5 | M | README with genuine visuals | `README.md`, `docs/screenshots/` | G10 | 14 | ✅ final-report renders, Python graphs, TikZ diagram, agent boards (G10) |
| A5.6 | R | Save good prompts | `prompts/` | – | every milestone | ✅ |
| A6.1 | M | Pair submission | – | – | 14 | 🟡 |
| A6.2 | M | Lecturer access or public repository | GitHub settings | Students; check while logged out | before the deadline | ❓ deferred by the students (prompt 37) |
| A6.3 | M | Each student submits on Moodle | – | Students | 14 | ⬜ |
| A6.4 | M | The group code, exactly as in Assignment 01 | Report form | Students | 14 | ⬜ |
| A6.5 | M | `xxxxxxxx-ex02.pdf` from the Word template, as PDF | Report form | Students | 14 | 🟡 the students hold the template (prompt 37) |
| A6.6 | M | Self-grade | Report form | Students (OV-2 note) | 14 | ⬜ |
| A6.7 | M | Deadline; −5 per 24 h | – | – | – | 🟡 2026-12-01, hour unconfirmed |
| A6.8 | M | Delay approvals only from official university bodies | – | – | – | n/a |
| A6.9 | M | Report form: only the defined fields, no free text (E1) | Report form | Students | 14 | ⬜ |
| A7.1 | M | Original design, not the model default | Watchtower identity (PRD §11) | Red team compares against the default, the booklets and SAMPLE | 9, 13 | ⬜ |
| A7.2 | M | Critical thinking, personal voice | Content (CS-8) | G8 | 11–13 | ✅ red-team rounds for every chapter group (B010 G8) |
| A7.3 | R | "Think big" | Enterprise-scale vision (PRD §1) | Red team | 8 | ✅ |

## B. Report content (the proposed project)
| ID | Class | Requirement | Report location | Verification | Milestone | Status |
|---|---|---|---|---|---|---|
| B0 | M | Report as a contract | Whole report | CS-7; red team | 11–13 | ✅ B010 G8, G11 |
| B1 | M | Front matter (summary of 250–350 words, 5–7 keywords beside it, TOC to level 3, lists; no page number on the title page) | `front/` | G11 item 1 | 9, 11 | ✅ complete with the author names; summary 316 words (B011) |
| B2 | M | Introduction (2 pp.) | ch1 | PRD §8 | 11 | ✅ ch1, about 3.2 pp., G2–G4 PASS (B007) |
| B3 | M | Problem, objectives, requirements specification (3 pp.) | ch2 | CS-7; G11 item 2 | 11 | ✅ ch2, about 3.7 pp., Tables 2.1 and 2.2 (B007) |
| B4 | M | Literature, flagship paper, one-sentence gap (5 pp.) | ch3 | CS-4; G11 item 3 | 11 | ✅ ch3 (10 pp.): themes, literature matrix (Table 3.1), Du et al. 2024 full-text flagship analysis (Table 3.2), Figure 3.1 criteria, one-sentence gap; G11 item 3 PASS (B008) |
| B5 | M | Market TAM/SAM/SOM, comparison, two graphs (4 pp.) | ch4 | CS-5 labels; G4 | 11 | ✅ ch4 (6 pp.): segments, vendor-documented survey, comparison Table 4.1, ILLUSTRATIVE bottom-up TAM/SAM/SOM with formulas and sensitivity (Table 4.2), Figures 4.1–4.2; G4 PASS (B008). Scatter dropped by the red-team triage |
| B6 | M | Alternatives, weighted matrix (Σw = 1.0), sensitivity check, architecture (5 pp.) | ch5 | G11 item 4 | 12 | ✅ ch5 (8 pp.): four alternatives incl. C0 control, weights fixed before scoring (Σw = 1.00), totals C 3.70, C0 3.60, A+G 3.40, B 2.90, one-at-a-time sensitivity with switch thresholds, architecture and data flow, use case; G11 item 4 PASS (B009) |
| B7 | M | WBS, RACI, Gantt with critical path and milestones (2.5 pp.) | ch6 | G11; X3-F4 | 12 | ✅ ch6 (5 pp.): WBS 5 WPs, RACI (Student A/B proposed, supervisor approves), CPM: 14 semester weeks + 4 pre-semester, critical path, Gantt; G4 PASS (B009) |
| B8 | M | Risks P × I, matrix, mitigation and contingency (1.5 pp.) | ch7 | G11 item 5 | 12 | ✅ ch7 (4 pp.): 18 risks, R = P × I, 11 critical before and 3 after mitigation, mitigation and contingency for every R ≥ 12, heat matrix; G11 item 5 PASS (B009) |
| B9 | M | Summary and three actions (1 p.) | ch8 | PRD §8 | 13 | ✅ ch8 finalized (B010 W1, D1, R1, V1) |
| B10 | M | Third person; terms in both languages | All | G7 | 11–13 | ✅ B010 G7 |
| B11 | M | Two-way references, verified sources | `.bib` plus text | G2; G11 item 7 | 11–13 | ✅ B010 G2, G11 item 7 |
| B12 | M | Measurable commitments | ch2, ch5, ch6 | CS-7 | 11–13 | ✅ B010 G11 item 2 |
| B13 | M/R | Topic: applied; approved if non-standard | Topic decision (prompt 37) | OV-6 | 8 | ✅ Project Sentinel |
| B14 | M | Binding layout, BOOK Table 11.1 (E1) | `sentinel.cls` | G7; `pdffonts`, CLS settings, caption positions | 9 | ✅ CLS v0.4 (F-026: gutter on the binding side, verified) |
| B15 | M | No ID numbers in a public copy, BOOK p.6 (E1) | Title page | Red-team PDF check; D-10 | 11, 14 | ✅ no ID numbers in report/main.pdf (title page checked, M14) |
| B16 | M | Every number has a source, BOOK p.8, p.18 (E1) | Chapters | CS-3, CS-5, G7 | 11–13 | ✅ cited, or labelled SYNTHETIC / ILLUSTRATIVE / design estimate (B010 G7, G11) |
| B17 | M | Every source opened and verified, BOOK p.14, §17.3 (E1) | `references.bib` | CS-4 log | 11 | ✅ verified sources in research/sources.md; flagship full text read (M11) |
| B18 | M | RACI matrix, BOOK §8.2 (E1) | ch6 | G11 | 12 | ✅ Table 6.2 RACI (B009) |
| B19 | R → M via G11 | Pre-submission checklist, BOOK p.34 (E1, C1 X3-F7) | Whole report | **G11** | 13 | ✅ all 7 items PASS (B010 G11) |

\* A1.9: EX02 lists it under excellence; MOODLE makes correct Hebrew–English typesetting a grading emphasis.

# TODO – atomic tasks (EX02 §4 step 4)

The Director keeps this list current. `[x]` means done with evidence; board IDs are given where a
board was used.

## M9 – foundation
- [x] `report/` layout per PRD §10: `main.tex`, `chapters/ch1–ch8`, `front/`, `sentinel.cls`, `references.bib`, `figures/{src,out,tikz}`, `tests/`, `tools/`, `qa/`
- [x] `tools/build.ps1`: staged LuaLaTeX + biber build with a log gate (G2); `tools/render-pages.ps1`; `tools/qa-scan.ps1`
- [x] Python 3.12 (user level) + `.venv` (matplotlib 3.9.2, numpy 2.1.3); reproducible sample figure
- [x] Typography test document (BOOK Prompt B4) compiled
- [x] Professional team: `team/<role>/CLAUDE.md`, Skills in `.claude/skills/`, launcher `-Team academic`, board identities
- [x] QA rounds on the typography test: Detector → Red Team → Fixer → Detector verification → Director gate. B005 (G1 FAIL), then B006 (Q2 FAIL on F-030, Q3 **G1 PASS** at 19:05 UTC, CLS v0.4)
- [x] Board coordination test with all six academic agents (B005 check-ins K1–K6; usage-limit recovery of F1)

## M10 – wave 1 (board B007, done)
- [x] Carried M9 items: F-035, F-036 sections; F-037, F-038 fixed and verified; UTC labels in F-035 to F-038 corrected
- [x] writer: 19 sources considered, 14 verified (`research/sources.md`), IEEE entries in `references.bib`; flagship candidate Du et al. 2024
- [x] writer: ch1 Introduction (about 3.2 pp.), ch2 Problem and objectives (about 3.7 pp.)
- [x] publisher: `sentinel_assumptions.py`, Figure 1.1 concept, Figure 2.1 reactive to proactive, Figure 2.2 lead-time gap (Python, SYNTHETIC)
- [x] QA: D1, R1, T1, F1, V1; gates G2, G3, G4 PASS for ch1–ch2; PRD v1.2 (F-046, F-047)

## M11 – carried from M10
- [x] F-055 writer: backfill the supporting-text column of `research/sources.md` (verified, B008 Z2)
- [x] F-056 writer: sources on limitations (automation bias, debate failure modes) (verified, B008 Z2)
- [x] F-057 ONE-PLACE: ch1 line 24 claim beyond the Flyvbjerg 2006 abstract (verified, B008 Z1)
- [x] F-058 CLS: letter-spaced DOI in a bibliography entry (CLS v0.7, verified, B008 Z1)
- [x] writer: read the Du et al. 2024 full text (open access) before the flagship analysis; find a verified source on predictive analytics in project management (B008 S1: flagship-du2024.md; S-23, S-24)

## M11 – wave 2 (board B008)
- [x] writer: ch3 Literature (10 pp., main pp. 17–26), ch4 Market (6 pp., main pp. 27–32)
- [x] publisher: literature-matrix table style (CLS v0.8), radar (needs × evidence, illustrative), TAM/SAM/SOM layers; scatter dropped (F-066)
- [x] QA round and red team on ch3–4: D1, R1 (NOT ACCEPTED), T1, F1, W5, P3/P4, V1, V2; F-055 to F-076 all verified; G2, G3, G4, G11-partial PASS
- [x] Operator page inspection: F-077 stranded section headings, TOC links and bookmarks (CLS v0.11, B008 D2/F2/V3, G2 re-decided PASS); 39 pp. CLEAN; intermediate PDF `report/intermediate/Project-Sentinel-M11-intermediate.pdf`
- [x] Launcher `Start-Agents.ps1 -Team academic -Resume` (operator, checked with `-CheckOnly`)
- [x] F-077 follow-up: p.23 foot gap closed as not a defect; heading-keep sweep 0 faults (B009 D1)
- [x] Open TO-VERIFY before submission (CS-6): handled in B009 K1, each decision recorded in sources.md

## M12 – wave 3 (board B009)
- [x] writer: ch5 Alternatives (8 pp., main pp. 33–40), ch6 Work plan (5 pp., 41–45), ch7 Risks (4 pp., 46–49); design data in research/m12-design-data.md
- [x] publisher: architecture and data-flow diagrams, score bar, sensitivity plot, WBS tree, Gantt, risk heat matrix; sentinel_plan.py with assertions
- [x] QA round and red team on ch5–7: D1, R1, T1, F1, W8, W9, P2, W10, V1, V2, F2, P3, W11, V3; F-078 to F-089 all verified; G2, G3, G4, G11-partial PASS; main 53 pp. CLEAN, CLS v0.12
- [x] Early M13 draft: ch8 summary (1 p.) and abbreviations (X1, not yet QA-checked)

## M13 – open from wave 3
- [x] Operator independent recomputation of `sentinel_plan.py` (totals, interior sensitivity ties, CPM forward/backward pass, all 18 R and residual R): all match; intermediate PDF `report/intermediate/Project-Sentinel-M12-intermediate.pdf` (53 pp.)
- [x] Layout: Table 6.1 on p.42 judged cosmetic in B010 D1 (float-page centring); no finding
- [x] TO-VERIFY markers closed in B010 W1: 0 in the sources and 0 in the PDF [V1]
- [x] QA of the ch8 summary, abbreviations and abstract (BOOK p.34 item 1) [B010 D1, R1, V1]

## M13 – integration (board B010)
- [x] writer: ch8, executive summary (290 words in V1), 7 keywords, abbreviations [W1, W2]
- [x] Full `qa-super` round on `main`: F-090 to F-101 all verified; zero TO-VERIFY; 57 pages, build clean
- [x] Gates G2, G3, G4, G7, G8, G11: PASS [gates.md, 2026-12-01 M13]
- [x] G12: superseded in M14. INC-001 to INC-007 record the student-found faults; G12 PASS [gates.md, M14]
- [x] Author names set in metadata.tex, with no ID numbers [B011 N0]; 0 TO-FILL [V2]
- [ ] qa-scan has no content or claim-wording family [F-090 preventive action recommended]; report/tools is outside the fixer's scope, so assign it in M14 if wanted
- [ ] The page count of 57 is above the PLAN target of 35–40 pages; accepted in M13. Review only if the course requires it.
- [x] Operator: PRD v1.3 (§15 page target aligned with D-02), RTM v2.5 statuses, candidate PDF `report/intermediate/Project-Sentinel-M13-submission-candidate.pdf`, B010 communications in `prompts/agent-communication/20-academic-team-B010.md`

## M14 – student review and corrections (board B011)
- [x] SR-M13 H01-H18 verified [report/qa/findings/SR-M13-verification.md]; F-102 to F-116, all verified; INC-001 to INC-007; 60 pages, build clean; G2, G3, G4, G7, G8, G11, G12 PASS
- [x] Reading-scale rule added to report-publisher SKILL.md by the operator with user approval; F-107 and INC-006 verified [B011 V3, F5]
- [ ] The page count of 60 is above the PLAN target of 35–40 pages; accepted. Review only if the course requires it

## M14 – publish
- [x] Fresh-clone rebuild ×2: G9 PASS, content-identical, with the byte difference only in the PDF /ID trailer; README with screenshots of the final report: G10 PASS; `report/main.pdf` committed; pushed
- [ ] Students: repository access, `<code>-ex02.pdf` form, self-grade, separate uploads

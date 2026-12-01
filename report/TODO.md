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
- [ ] F-077 follow-up: cause of the p.23 foot gap (TO-VERIFY); re-run the heading-keep sweep and typography-test in the M12 QA round
- [ ] Open TO-VERIFY before submission (CS-6): LLM forecasting limit source (F-076); public-sector firm count; vendors to add to the ch4 survey; Du code link status and Table A3 value; W5 Crossref title-only candidates

## M12 – wave 3
- [ ] writer: ch5 Alternatives (8 pp.), ch6 Work plan (4 pp.), ch7 Risks (2 pp.)
- [ ] publisher: score bar, sensitivity plot, architecture and data-flow diagrams, WBS tree, Gantt, risk heat matrix
- [ ] QA round and red team on ch5–7

## M13 – integration
- [ ] writer: ch8, executive summary (250–350 words), keywords, abbreviations
- [ ] Full `qa-super` round on `main`; incident record for every human-found fault; zero TO-VERIFY
- [ ] Gates G7, G8, G11, G12

## M14 – publish
- [ ] Fresh-clone rebuild ×2 (G9); README with real screenshots (G10); final PDF committed; push
- [ ] Students: repository access, `<code>-ex02.pdf` form, self-grade, separate uploads

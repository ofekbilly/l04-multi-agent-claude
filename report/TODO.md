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

## M10 – wave 1
- [ ] fixer: fill the root-cause and action sections of F-035 and F-036 (fixed before they were recorded, Q3)
- [ ] fixer: F-037 (sample diagram colours, FIGURE-SRC) and F-038 (code continuation indent, CLS); detector verifies
- [ ] detector: register rows F-035 to F-038 record local time in the UTC column; correct them through the register
- [ ] writer: three-step verification of candidate sources for ch1–ch3; record `verified:` notes in `references.bib`
- [ ] writer: ch1 Introduction (3 pp.), ch2 Problem and objectives (4 pp.)
- [ ] publisher: `fig_leadtime` (Python, SYNTHETIC), ch1 funnel and ch2 chain (TikZ), ch2 requirements table support
- [ ] detector/fixer: QA round on ch1–2; redteam: RT on ch1–2; director: gates

## M11 – wave 2
- [ ] writer: ch3 Literature (9 pp.), ch4 Market (6 pp.)
- [ ] publisher: literature-matrix table style, radar + scatter (illustrative), TAM/SAM/SOM layers
- [ ] QA round and red team on ch3–4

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

# Production plan – milestones 9–14

Version 1.0 (milestone 8). It is based on E2 §5 and C1 (cut list, role mapping), with
operator amendments OV-1 and OV-3. In M9 it becomes `report/PLAN.md`, and its task lines
become `report/TODO.md`.

**Time frame:** the deadline is 2026-12-01, exact hour unconfirmed. Plan for **08:00**
(risk P1). Hours count from the start of M9; the plan runs about 18 hours with a 4-hour
reserve. Independent work runs in parallel on board tasks.

| Milestone | Hours | Deliverables | Agents (parallel) | Exit gate |
|---|---|---|---|---|
| **M9** Report skeleton and CLS | 0–3 | Install Python (or confirm the partner's PC, P2). `git mv` PRD into `report/` and create `PLAN.md`/`TODO.md`. `report/` tree; `sentinel.cls` v0.1 (Table 11.1 layout, palette, fonts, BiDi wrappers, title page, banner, footer, boxes); `main.tex` with 8 empty chapter files; `references.bib` (IEEE/biber); `build.ps1`; `tests/stress-page.tex`; first PDF build | painter: CLS and build. master: board. operator: repository and Python check | **G1**, G2 on the skeleton |
| **M10** Skills | 1–4 (overlaps M9) | `.claude/skills/`: `report-writer`, `report-figures`, `cls-fixer`, `qa-detector` (named families qa-BiDi/table/code/img/typeset), `report-redteam`, `qa-super`; `SKILLS.md`; finding and incident templates | The operator drafts the Skills, master reviews them. Skills reload live, and the agents restart only if a `CLAUDE.md` changes | Each Skill tried once on the skeleton |
| **M11** Chapters 1–3, 8 and front matter | 3–10 | Verified literature (5–6+ papers, CS-4); ch1, ch2 (requirements table), ch3 (literature matrix), ch8; executive summary, keywords, abbreviations | poem writes. painter red-teams. joker runs the Detector after each chapter. **Checkpoint at hour 7:** if painter is behind on ch4–ch5, poem takes ch6–ch7 (OV-3) | G2, G3 per chapter |
| **M12** Chapters 4–7 and figures | 3–11 (parallel with M11) | ch4 (TAM/SAM/SOM, comparison), ch5 (alternatives, matrix, Sⱼ, architecture), ch6 (WBS, RACI, Gantt), ch7 (risk register, heat matrix); about 7 Python graphs via `sentinel_style.py`; about 8 TikZ diagrams | painter writes and draws. joker red-teams and detects | **G4**, G2, G3 |
| **M13** Full QA | 11–15 | `qa-super` run; Detector → Fixer → recheck chains on the board; a red-team round per chapter group; the students' own review pass, with an **incident record for every fault they find**; zero open TO-VERIFY | master (`qa-super`), joker (Detector), painter (Fixer). The students review | **G7, G8, G11, G12** |
| **M14** Publish | 15–18 | Final PDF in `report/`; README with genuine screenshots (pages, figures, agents at work); `SKILLS.md`; prompts and agent logs; `check-repro.ps1` fresh-clone test; commit and push; verify `origin/main` | Operator. The students handle access, the report form and the self-grade | **G9, G10**; push verified |

**Critical path:** M9 CLS → chapters (M11 and M12) → M13 QA → M14 push. Two side blockers
must be cleared in hour 0: Python (P2) and the deadline hour (P1).

**Checkpoint rule:** push a compiling PDF at the end of every milestone, so a usable
submission always exists.

**Cut list (first cut first, C1):**
1. Decorative graphics.
2. Byte identity (G9 still requires page count and text hash).
3. `qa-infra` and `qa-cls-version` as separate Skills.
4. Per-page QA record.
5. Sensitivity plot.
6. Body pages from 24 toward 18, never below 15.
7. Literature down to 5–6 verified papers.
8. Minimal README visuals.

**Never cut:** everything in PRD §7, Table 11.1, the public-copy ID rule, and the students'
separate uploads.

**Resource rules (MOODLE, L04 §12.1):**
- one committee round per milestone at most;
- red team once per chapter group;
- QA rounds only on changed chapters;
- lighter models for detection tasks where the agent allows it.

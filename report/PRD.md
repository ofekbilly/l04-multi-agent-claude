# PRD – Project Sentinel preliminary report

**Product Requirements Document for Assignment 02.** Version **1.3** (milestone 13). v1.0 was approved in milestone 8; v1.1 (M9) revised the page target (§8) and the team (§13); v1.2 (M10) applies red-team findings F-046 and F-047 to §2 and §4. v1.3 (M13, prompt 46) aligns the §15 page-target wording with the v1.1 decision D-02; no pass criterion changed.

| Field | Value |
|---|---|
| Product | A professional **preliminary report** (דוח מכין) in Hebrew, produced with LuaLaTeX by an AI agent team. It plans the proposed system *Project Sentinel* |
| Topic (approved by the students, prompt 37) | **Project Sentinel: A Multi-Agent AI System for Predictive Project Risk Management and Proactive Failure Prevention.** Hebrew: מערכת מבוססת צוות סוכני בינה מלאכותית לחיזוי סיכונים ומניעת כשלים בפרויקטים ארגוניים |
| Authority | This PRD is the committee's document (MOODLE: "מסמך הוועדה הוא ה-PRD שלכם") |
| Committee | Board B004: E1 poem (academic requirements), E2 joker (project planning), E3 painter (publication and quality), X1–X3 cross red team, C1 master (chair). Reports in [03](../academic/planning/03-committee-reports.md); decisions in [04](../academic/planning/04-committee-consolidation.md) |
| Assembly | The operator session assembled the PRD from E1–E3 as amended by C1, plus operator findings OV-1 to OV-6 (marked **[OV-n]**). Section sources are given as [E1], [E2], [E3], [C1] |
| Location | `report/PRD.md`, as EX02 §3.3 requires (moved from `academic/planning/` with `git mv` in M9) |
| Deadline | 2026-12-01; **exact time unconfirmed** (prompt 37). Plan as if the deadline were 08:00 [E2 P1] |

> **Two kinds of requirements.** Part I describes the *proposed system*: what the report will
> propose and argue. Nothing in Part I is built; Assignment 02 produces only the report
> (L04 §9.1). Part II gives the requirements for *producing the report* itself.

---

# Part I – The proposed project (the report's subject)

## 1. Vision and purpose [E2]
The proposed platform is an enterprise system in which a team of specialized AI agents monitors
hundreds of organizational projects. It warns human project managers early enough to act,
and recommends preventive actions that a human approves. The report argues for this system,
designs it and plans it. It does not build it.

## 2. Problem definition [E2, C1 X1-F1, X1-F6]
- **Problem:** project failure signals in budget, schedule, procurement, resources and
  milestones are **detected late**, after a threshold has already been breached. This is the
  **design premise**: no verified source supports how often it happens, so the report hedges it or
  states it in an assumption box (v1.2, director decision on F-046, board B007).
  The problem is late detection. It is *not* "the organization has no AI agent"; the BOOK
  forbids a solution dressed up as a problem (BOOK p.11).
- **Quantified gap (BOOK §4.1 p.9):** current state versus target state.
  - Industry overrun statistics (for example PMI *Pulse of the Profession* or the Standish
    *CHAOS* report) may be quoted **only after the source is opened and verified**. Until then
    the gap is stated qualitatively in an **assumption box** [C1 X1-F1].
  - SYNTHETIC figures are used **only** for the objectives, illustration and a method dry run,
    never as evidence or validation (v1.2, F-047). They
    are labelled SYNTHETIC in every caption. Example values from E2: a portfolio of 120
    projects, a 1-week median detection lead time today, and a target of at least 4 weeks.
- **Opening claim of the introduction:** carries a verified source or an assumption box
  (BOOK p.8) [C1 X1-F6].

## 3. Audience and stakeholders [E2]
Project managers; the PMO; the CFO and finance controllers; procurement; the CIO and IT
security; executive sponsors. The report's own reader is the evaluation committee (the course
lecturer).

## 4. Objectives of the proposed system [E2]
Design-project objectives in the SMART form of BOOK Table 4.1 (p.10). **All target values are
SYNTHETIC design targets, not measured results.** Each becomes a REQ-ID with a target value
and a verification method (BOOK §4.3).

| ID | Objective | Target | Verification (proposed) |
|---|---|---|---|
| O1 | Early warning | Lead time ≥ 4 weeks before a threshold breach | Backtest on **anonymised historical project data** in implementation (v1.2, F-047; the synthetic portfolio is only a method dry run, because validating on the data that defined the target would be circular) |
| O2 | Detection quality | Overrun recall ≥ 80%, precision ≥ 60% | Same historical backtest |
| O3 | Budget forecast | MAPE ≤ 10% at 50% completion | Same historical backtest |
| O4 | Challenge | 100% of recommendations carry a red-team verdict and a logged rationale | Audit log |
| O5 | Human control | 100% of interventions require human approval | Workflow audit |
| O6 | Efficiency | Weekly portfolio review time reduced from 6 h to 2 h | Pilot time study |

## 5. Scope and exclusions of the proposed system [E2]
- **In scope:** monitoring of budget, schedule, procurement, resources, milestones and
  operational risk; forecasting of overruns and delays; evaluation of intervention scenarios;
  an independent red-team agent; recommendations to human managers.
- **Excluded:** autonomous execution of actions; use of real customer data in the report;
  building the system; payroll and HR decisions; **any claim of measured accuracy or
  proven novelty**.

## 6. Research direction for the report's content [E2; all TO-VERIFY]
- **Existing-solution categories**, with no product features claimed until their
  documentation is checked:
  - PPM suites with analytics;
  - schedule-risk / Monte Carlo add-ons;
  - earned-value dashboards;
  - BI over ERP data;
  - AI assistants inside PM tools;
  - the spreadsheet and manual risk register, which is the real competitor (BOOK p.17–18).
- **Literature themes:**
  - ML prediction of cost and schedule overrun;
  - EVM-based forecasting;
  - reference class forecasting and Monte Carlo schedule risk;
  - LLM multi-agent systems;
  - LLM self-critique, debate and red-teaming;
  - human-in-the-loop decision support and explainability;
  - AI governance (candidates: NIST AI RMF, ISO/IEC 42001).
- **Flagship paper:** chosen by the three criteria of BOOK §5.2. None is named yet.
- **Differentiation hypotheses, to be confirmed or dropped after the review:**
  - H1: one forecast across budget, schedule, procurement and resources;
  - H2: evaluation of intervention scenarios, not only alerts;
  - H3: an independent red-team agent challenges every recommendation;
  - H4: a human approval gate with an audit trail.
- **Design alternatives (ch.5):**
  - A: classic ML on ERP/PPM data;
  - B: a single LLM copilot;
  - C: a multi-agent team with a red team and a human gate.

  The weights are fixed before scoring, and a sensitivity check follows.

---

# Part II – Producing the report

## 7. Mandatory academic requirements (summary)
The full list, with sources, is in [01-requirements-analysis.md](../academic/planning/01-requirements-analysis.md),
and its traceability in [02-requirements-traceability-matrix.md](../academic/planning/02-requirements-traceability-matrix.md).
The committee's final checklist is E1 §2. The non-negotiable core [E2 never-cut list, C1]:
- **Document:**
  - LuaLaTeX;
  - our own custom `.cls`;
  - `main.tex` plus one `.tex` per chapter;
  - TOC;
  - IEEE bibliography through biber;
  - at least 15 pages;
  - at least one image, one table and one formula.
- **Figures:** graphs generated with Python; no copyrighted images.
- **Files:** `PRD.md`, `PLAN.md`, `TODO.md` and `README.md`.
- **Process:**
  - role agents built as Skills;
  - a Detector and a Fixer;
  - an automatic red team;
  - an incident investigation for every fault a human finds;
  - the iron rule (fixes only through a Skill or the CLS);
  - QA Skills (`qa-super`, `qa-BiDi`, `qa-table`, `qa-code`, `qa-img`).
- **Repository:**
  - a prompts and Skills folder;
  - the final PDF in the repository;
  - a README with genuine visuals.
- **Binding BOOK rules:**
  - the layout rules of Table 11.1 (B14);
  - no ID numbers in a public copy (B15);
  - every number has a source (B16);
  - every source is opened and verified (B17);
  - a RACI matrix (B18).
- **Submission (students):**
  - repository access for the lecturer;
  - separate Moodle uploads by each student;
  - the `<code>-ex02.pdf` form saved as PDF, with no free text;
  - the self-grade.

## 8. Report structure, page budget and chapter owners [C1 D1, role mapping; BOOK Part A]
**Length decision (revised in v1.1, prompt 39):**
- the target is **35–40 meaningful body pages**, following the BOOK Table 1.1 budget of 37;
- the hard floor is 15 (EX02);
- front matter is numbered separately;
- if time runs short, a complete and rigorous report comes before length. The "minimum viable"
  budget of [`PLAN.md`](PLAN.md) §1 is 26 pages. Padding is never allowed.

v1.0 had set 24 pages (committee decision C1 D1, operator note OV-2). The students raised the
target to stay close to the course recommendation of about 40 pages (L04 Table 9, BOOK §1.2).
**The page figures in the table below are the v1.0 budget; [`PLAN.md`](PLAN.md) §1 is
authoritative.**

| Part | Content (BOOK reference) | Pages | Writer | Red team | Required elements |
|---|---|---|---|---|---|
| Front | Title page without a page number (Hebrew and English titles, authors in both languages, affiliation, date, copyright, **no ID numbers [OV-5]**); executive summary of 250–350 words with 5–7 keywords beside it; TOC to level 3; lists of figures, tables and abbreviations (BOOK ch.2, §12.2) | 4 (i–iv) | poem | painter | – |
| ch1 | Introduction: a funnel from macro trend to application context, motivation and report map (ch.3) | 2 | poem | painter | TikZ funnel |
| ch2 | Problem, research question and objectives: quantified gap, SMART objectives, requirements specification (ch.4) | 3 | poem | painter | Requirements table (REQ-ID, target, verification); Python lead-time chart (SYNTHETIC); TikZ chain from current state to specification |
| ch3 | Literature and flagship paper: thematic critical review, flagship analysis, one-sentence gap (ch.5) | 5 | poem | painter | Literature matrix; TikZ three-criteria intersection; 5–6+ **verified** papers |
| ch4 | Market: TAM/SAM/SOM, technical category survey, the spreadsheet as competitor (ch.6) | 4 | painter | joker | Comparison table; Python radar + scatter (marked illustrative); TikZ market layers |
| ch5 | Alternatives, weighted decision matrix and sensitivity check, architecture, innovation (ch.7) | 5 | painter | joker | Matrix table; formula Sⱼ; Python stacked score bar (+ sensitivity plot, cut item 5); TikZ agent architecture and data flow |
| ch6 | Work plan: WBS (5 packages), RACI, Gantt with critical path and milestones (ch.8) | 2.5 | painter → poem if behind **[OV-3]** | joker | WBS tree (TikZ); RACI table; Python Gantt with critical path |
| ch7 | Risks: P × I = R, critical when R ≥ 12, mitigation, contingency, residual score (ch.9) | 1.5 | painter → poem if behind **[OV-3]** | joker | Register table (from E2 §4A); Python risk heat matrix |
| ch8 | Summary: readiness and 3 immediate actions (ch.10) | 1 | poem | painter | TikZ three-step strip |
| Back | References (IEEE) | – | – | – | `references.bib` |

**Model formulas the report will use:** the weighted score Sⱼ = Σᵢ wᵢ·sᵢⱼ with Σ wᵢ = 1.0
(BOOK eq. 7.1), and the risk score R = P × I (BOOK eq. 9.1).

## 9. Content and research standards
| ID | Standard | Source |
|---|---|---|
| CS-1 | Third person only; professional, measured, fact-based; on first use, the Hebrew term is followed by the English term in parentheses | BOOK §11.2 |
| CS-2 | Every figure and table is referenced **and explained** in the text. A semantic check by the red team, not just a matching `\ref` | BOOK §11.1; E3 critique |
| CS-3 | Every number has a source. LLM-supplied numbers are never accepted unchecked | BOOK p.8, p.18 |
| CS-4 | Every bibliography entry is opened and passes the three-step check: exact title found, authors/year/DOI match, abstract read | BOOK p.14, §17.3 |
| CS-5 | **Data labelling:** each figure or number is either *verified* (cited), *SYNTHETIC* (generated by our script; caption says so), or *illustrative* (qualitative assessment; caption says so) | C1 D4, X1-F1; E2 critique |
| CS-6 | Zero open `TO-VERIFY` markers in the submitted PDF: each one is verified, relabelled per CS-5, or removed | C1 D4 |
| CS-7 | Each commitment in ch.2, ch.5 and ch.6 has an ID, a target value and a verification method | E1 B0/B12; BOOK p.34 item 2 |
| CS-8 | No unsupported novelty or effectiveness claims; differentiation is stated as a hypothesis unless evidenced | Prompt 37; E2 §3 |

## 10. Technical LaTeX requirements [E3 §1, C1]
- **Layout:** a `report/` folder in this repository, ready to become a repository root. It
  contains:
  - `main.tex`, which holds only the class, the bibliography resource, the front matter, one
    `\input` per chapter and `\printbibliography`;
  - `sentinel.cls`, the only design file, with a version number and changelog;
  - `front/` and `chapters/ch1-…ch8-….tex`;
  - `references.bib`;
  - `figures/src/*.py` together with `sentinel_style.py`;
  - `figures/out/`, holding vector PDFs regenerated by the build;
  - `figures/tikz/`;
  - `tests/stress-page.tex`;
  - `qa/findings/`, `qa/incidents/` and `qa/gates.md`;
  - `PRD.md`, `PLAN.md`, `TODO.md`, `README.md` and `SKILLS.md`;
  - `build.ps1` and `check-repro.ps1`.

  The repository-root `README.md` links to `report/`. This closes open item O4.
- **Build (`build.ps1`):**
  1. Run every `figures/src` script.
  2. Run `lualatex`, `biber`, `lualatex`, `lualatex` with `-interaction=nonstopmode`.
  3. Exit non-zero on any `!` line, an undefined reference or citation, an overfull box over
     5 pt, or a biber warning.
  4. While Python is missing, skip absent figure outputs with a warning [C1 X2-F2].
- **BiDi:**
  - babel with `bidi=basic`, Hebrew as the main language and English as secondary;
  - the CLS provides `english`, `\texthebrew` and the wrappers `\en`, `\num`, `\pct`,
    `\money`, `\range`;
  - babel versus polyglossia is decided on the stress page in M9 and then frozen [C1 X2-F7].
- **Reproducibility [OV-1, C1 D5]:** pin `SOURCE_DATE_EPOCH`/`FORCE_SOURCE_DATE` and strip
  the matplotlib creation date. Gate G9 is **blocking**: two fresh-clone builds must produce
  the same page count and the same `pdftotext` hash. Byte identity is optional.

## 11. Visual identity and typography [E3 §2, C1 X2-F1, X2-F6, D2]
- **Concept:** "the watchtower". Pages read like a risk-intelligence briefing. The look must
  visibly differ from the LaTeX default, from the course booklets (David CLM + Times) and
  from SAMPLE.
- **Binding layout (BOOK Table 11.1):** 11–12 pt; 1.5 line spacing; justified; 2.5 cm
  margins + 0.5 cm gutter; figure captions below and table captions above, numbered by
  chapter; numbered equations with italic variables; SI units. Originality has to fit inside
  these rules.
- **Fonts:**
  - Hebrew body: **David CLM** (MiKTeX culmus), with Windows David as the fallback;
  - Hebrew headings: **Arial bold**;
  - English: Libertinus, TO-VERIFY install, with a MiKTeX fallback;
  - the copyright sign is set in the English font;
  - each font is verified with `luaotfload-tool` in M9 [D2, operator §2.1].
- **Palette:** defined once in the CLS and mirrored in `sentinel_style.py`.
  - Functional body colors, each with one fixed meaning:
    - SentinelNavy `#12263A`: structure;
    - SignalAmber `#D98E04`: warning and risk **only**, used sparingly (never decorative; prompt 39);
    - BreachRed `#B3261E`: critical, R ≥ 12;
    - ClearTeal `#1F7A6D`: on track or recommended.
  - **ForecastViolet `#5B4B8A`** is reserved for AI-forecast output. It is the signature
    element.
  - Neutrals: Slate `#5F6B76` and Paper `#F6F4EE`.
  - Every status color also carries a second cue (an icon, a word or a hatch).
- **Title page:** a vertical navy band on the start (right) edge with a TikZ radar-arc motif.
  It has no page number.
- **Banner:** a navy rule with the chapter name, a small-caps SENTINEL, and a five-segment
  "watch strip".
- **Footer:** "page N of M", document ID `SNT-PR-01`, the CLS version and the copyright line.
- **Boxes, never split across pages:** `sentinelinsight` (teal), `riskalert` (red),
  `assumption` (Slate, used for every assumption; it was amber until v1.1, changed by the decision on red-team point R1-7, F-032), `aiforecast` (violet) and `definition`
  (navy).
- **Tables:** a navy header, Paper zebra rows, the first column on the right, width at most
  12.4 cm.
- **Headings:** a chapter numeral in an outlined square, in navy or teal, **never amber** (v1.1, decision on red-team point R1-7: the students' design direction in prompt 39 reserves restrained amber for risks and warnings only); navy sections; slate
  subsections; TOC down to level 3.

## 12. Graphs and illustrations [E3 §3, C1 D3]
- **Python (matplotlib):** every data graph, including the Gantt and the risk matrix, since
  MOODLE requires graphs in Python.
  - Output is vector PDF with embedded fonts, at most 12.5 cm wide.
  - Labels inside the graph are in English; the Hebrew explanation is in the LaTeX caption.
- **TikZ:** architecture, data flow, WBS tree, funnel, three-criteria intersection and the
  title motif.
- **The four figure rules (BOOK §16.6):**
  1. a Hebrew caption that says what is shown;
  2. a number referenced in the text;
  3. legible in print with no overlapping labels;
  4. consistent colors.
- **Sources and data:** no external images. Every figure has a committed source file. Any
  number shown inside an image is repeated in a table or the text. Data is labelled per CS-5.
- **Minimum set:** about 7 Python graphs and about 7 TikZ diagrams, as listed in §8.

## 13. Agent responsibilities and workflow [C1 role mapping, E3 §4, OV-3, OV-4; revised in v1.1]
No new orchestration system is built. The roles are **Skills** in `.claude/skills/` and run as
board tasks (the B004 pattern) over native messaging.

**v1.1 (milestone 9, prompt 39): a dedicated professional team replaces the demo agents.**
Six independent sessions in `team/<role>/` are started with `Start-Agents.ps1 -Team academic`.
Each has its own role file and Skills.

| Agent | Responsibility | Skills |
|---|---|---|
| `director` | Orchestration, project management, requirements enforcement, final acceptance; board coordinator | `sentinel-director`, `qa-super`, `sentinel-board` |
| `writer` | Academic research, chapter planning, content production | `report-writer` |
| `publisher` | LaTeX architecture, typography, visual identity, figures, publication quality | `report-publisher` |
| `detector` | Independent detection of factual, technical, structural and visual defects | `report-detector` + `qa-BiDi`, `qa-table`, `qa-code`, `qa-img`, `qa-typeset`, `qa-infra`, `qa-cls-version` |
| `fixer` | Correction of verified defects through Skills, the CLS or figure sources | `report-fixer` (+ `report-writer` for ONE-PLACE fixes) |
| `redteam` | Independent critical review of assumptions, claims, methodology, quality | `report-redteam` |

All of them also use `sentinel-board`. The register and workflow are defined in
[`qa/README.md`](qa/README.md).

*The v1.0 mapping onto the demo agents, kept for history:*

| Agent | Roles | Skills (M10) |
|---|---|---|
| master | Orchestrator; `qa-super`; issues a gate report per milestone. Writes no content | `qa-super` |
| poem | Writer of the front matter and ch1, ch2, ch3 and ch8 (and of ch6–ch7 if painter is behind) | `report-writer` |
| painter | CLS owner; **Fixer** for the CLS and FIGURE-SRC loci; Python and TikZ figures; Writer of ch4–ch7; red team of poem's chapters | `cls-fixer`, `report-figures`, `report-writer` (shared), `report-redteam` |
| joker | **Detector**, with named families `qa-BiDi`, `qa-table`, `qa-code`, `qa-img` and `qa-typeset` (+ `qa-infra`, `qa-cls-version` if time allows); red team of painter's chapters. Never writes or fixes | `qa-detector` (named sections, each with its own run log) |

- **Board chain per QA round:** Detector task → Fixer task (depends on it) → Detector recheck
  (depends on the fix). The Detector and the Fixer are never the same agent.
- **Red team:** for each chapter group, a reviewer who is not that chapter's writer lists the
  10 weakest points, with page and quoted sentence (BOOK Prompt 9). Every point is closed or
  answered in writing (G8).

## 14. Detector, Fixer, red team and the iron rule [E3 §4, C1 X3-F1]
- **Finding record:** `qa/findings/F-###.md` gives the page, the exact text, the rule broken
  and a **locus**: `CLS`, `SKILL`, `FIGURE-SRC` or `ONE-PLACE`.
- **Iron rule (EX02 §4):**
  - Problems are fixed only through the Skill or the CLS.
  - A `ONE-PLACE` fault (BOOK §14.6) is fixed **only by re-running the Writer Skill** on that
    sentence, and the fix is logged.
  - If the fault exposes a missing rule, the Skill is updated first.
  - A repeated fault is never fixed in the text.
  - Each fix commit message carries the fix ID and its locus. `qa-super` checks the Git log,
    and the gate fails if `chapters/` changed without the `ONE-PLACE` locus.
- **Incident investigation (MOODLE):** every fault a *human* finds gets
  `qa/incidents/INC-###.md`. The record states:
  - what was seen, and on which page;
  - why it happened;
  - why it was not detected, and which QA Skill missed it;
  - which Skill or CLS changed, with the commit;
  - the new detection rule, plus a new case on the stress page.

## 15. Quality gates and acceptance criteria [C1, E1 §3, E3 §5, OV-1]
**Blocking gates:**

| Gate | Pass criterion |
|---|---|
| G1 CLS | The stress page shows 0 BiDi findings; the BOOK §15.11 template checklist is all yes; the CLS has a version and a changelog; fonts verified |
| G2 Build | 0 `!` lines, 0 undefined references or citations, overfull boxes under 5 pt, biber clean |
| G3 BiDi | `pdftotext` check: 0 words starting with a final-form letter, 0 reversed or split numbers, 0 mirrored headers (BOOK §14.5) |
| G4 Figures | 100% have a caption, a reference and an explaining sentence, and regenerate from source; 0 external images; palette hex values identical in the CLS and Python |
| G7 Content | ≥ 15 pages (target 35–40 per §8 and D-02; v1.0–v1.2 still said 24 here); ≥ 1 image, 1 table and 1 formula; Table 11.1 met; third person throughout; 0 open TO-VERIFY |
| G8 Red team | At least one logged round per chapter group; all points closed or answered |
| G9 Reproducibility **[OV-1]** | Two fresh-clone builds give the same page count and the same `pdftotext` hash |
| G10 Repository | Every EX02 §3.3 and §6 file is present; `SKILLS.md` matches `.claude/skills/`; the README has genuine screenshots (report pages, figures, agents at work) |
| G11 Sign-off | The BOOK p.34 seven-item checklist is all yes |
| G12 Process | ≥ 1 incident record; logged runs of both the Detector and the Fixer |

**Best-effort gates:** G5 tables (width at most 12.4 cm, first column on the right); G6
page-by-page layout record (BOOK §19.4).

**Acceptance criteria per requirement group:** E1 §3 is adopted in full, as amended by C1:
- A1 length: target 35–40 (D-02, v1.1; v1.0 had 24), floor 15 unchanged;
- A6: adds the exact group code, separate uploads, no free text, PDF only;
- B7: the work-package count and the 14 weeks are examples (recommended); WBS, RACI and a
  Gantt with critical path and milestones are mandatory;
- B14: measured with `pdffonts`, the CLS settings and the caption positions.

## 16. Risk registers [E2 §4]
**A. Risks of the proposed project (content for report ch.7). Scores use P × I on a 1–5 scale.**

| ID | Risk | P×I=R | Mitigation | Contingency |
|---|---|---|---|---|
| AI-02 | Hallucinated or ungrounded recommendation | 4×5=20 | Grounding in source records, red team, human gate | Advisory-only mode |
| DAT-01 | Missing or poor PM/ERP data | 4×4=16 | Data contract and a sample at kick-off | Synthetic sandbox |
| SEC-03 | Leakage of financial or contract data | 3×5=15 | On-premise or masked data, least privilege | Local model |
| OPS-04 | False alarms causing alert fatigue | 3×4=12 | Precision target O2, tunable thresholds | Digest mode |
| ADO-05 | Managers distrust the agents | 3×4=12 | Explanations, a pilot with one PMO | Shadow mode |
| INT-06 | API integration effort | 3×3=9 | Start with export files | – |
| COST-07 | Token cost at the scale of hundreds of projects | 3×3=9 | Model tiering, caching | – |
| GOV-08 | AI regulation changes (TO-VERIFY) | 2×4=8 | Governance chapter, logs | – |

**B. Risks of producing the report by the deadline**

| ID | Risk | P×I=R | Mitigation |
|---|---|---|---|
| P1 | The deadline hour is unknown and may be early | 4×5=20 | Plan for 08:00; push a compiling baseline PDF tonight |
| P2 | Python not installed, yet Python graphs are mandatory | 4×4=16 | Install it in hour 0, or run the scripts on the partner's PC and commit the outputs |
| P3 | BiDi defects found late | 4×4=16 | `qa-BiDi` from the first chapter; fixes in the CLS |
| P4 | Invented sources | 3×5=15 | Fewer, verified entries only (CS-4) |
| P5 | Repository inaccessible at the deadline (grade 0) | 3×5=15 | The students grant access before submission (prompt 37) and check it while logged out |
| P6 | Agent usage limits or a crash | 3×4=12 | Split models; checkpoint commits |
| P7 | Report-form template | 3×4=12 | The students hold it (prompt 37) |
| P8 | The build breaks at the end | 2×5=10 | Compile after every chapter |
| P9 **[OV-3]** | painter becomes the bottleneck | 3×3=9 | Rebalance ch6–ch7 to poem at the M11 checkpoint |

## 17. Requirements traceability
[02-requirements-traceability-matrix.md](../academic/planning/02-requirements-traceability-matrix.md) **v2** maps
every requirement, including the committee additions A6.9 and B14–B19, to its artifact, its
verification (gate), its milestone and its status.

## 18. Definition of done
The submission is done when:
1. all blocking gates G1–G4 and G7–G12 pass and are recorded in `report/qa/gates.md`;
2. the final PDF, all sources, `PRD.md`, `PLAN.md`, `TODO.md`, `README.md`, `SKILLS.md`, the
   Skill files and the prompt logs are pushed, and `origin/main` equals the local `HEAD`;
3. a fresh clone rebuilds the PDF (G9);
4. the students have completed the submission steps that only they can take (A6.2–A6.6,
   A6.9).

## 19. Decisions taken and open questions
**Decisions taken (committee and operator):**
- D-01: the `report/` layout.
- D-02: page target **35–40** (v1.1, prompt 39; v1.0 had 24, OV-2).
- D-03: the fonts (David CLM / Arial).
- D-04: the watchtower identity and palette.
- D-05: Gantt and risk matrix in Python.
- D-06: zero TO-VERIFY markers at submission.
- D-07: G9 is blocking.
- D-08: the role mapping.
- D-09: the locus rule.
- D-10: no ID numbers in the repository PDF.

**Open, for the students only:**
1. The exact deadline hour.
2. Repository access, and whether this repository is acceptable as "new" (prompt 37
   deferred it).
3. Where Python runs tonight.
4. Verified industry figures for ch.1, ch.2 and ch.4 (or keep them qualitative).
5. Supervisor and RACI names.
6. The self-grade.
7. Optional personal design changes, made through the CLS.

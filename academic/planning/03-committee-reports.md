# Expert committee reports - board B004

These are the **verbatim results** of the six expert tasks on shared task board `boards/B004.json`. Each was written by the named agent in its own Claude Code session and submitted with `Task-Board.ps1 complete -ResultStdin`. They were exported from the board with `Task-Board.ps1 show` and not edited. Every task description is in the board file. Each description ended with a common brief: read-only, cite sources, no invented sources or figures, `TO-VERIFY` for unverified claims, and no `< > ( ) ` $` characters (to avoid heredoc permission prompts; hence the square brackets in the texts).

Source keys used by the experts: EX02 = assignment definition, MOODLE = Moodle instructions, BOOK = preparation-report booklet (printed pages), L04 = lesson 4 summary. The course texts themselves are git-ignored.

- Phase 1, independent: E1 poem, E2 joker, E3 painter, in parallel, 16:23-16:26 UTC.
- Phase 2, cross red team: X1 poem on E2, X2 joker on E3, X3 painter on E1, 16:26-16:27 UTC.
- Phase 3: the chair's consolidation C1 is in [04-committee-consolidation.md](04-committee-consolidation.md).

## E1 - Academic requirements expert

| Field | Value |
|---|---|
| Agent | `poem` (independent Claude Code session) |
| Brief | Verify the operator draft against the official sources; final checklist; acceptance criteria; requirements at risk |
| Depends on | - |
| Claimed / completed (UTC) | 2026-11-30 16:23:12 UTC / 2026-11-30 16:24:36 UTC |
| Attempts | 1 |

~~~~text
E1 ACADEMIC REQUIREMENTS EXPERT - poem
Keys: EX02 = ex02-assignment.transcribed.txt, MOODLE = moodle-ex02-instructions.txt, BOOK = preparation-report-book.full.txt printed pages, L04 = EXCERPTS-assignment.txt L04 p.29-30.

1. VERIFICATION OF THE OPERATOR DRAFT
WHAT IS CORRECT
- A1 to A7 are traced accurately to MOODLE and EX02. I spot-checked A1.1, A1.2, A1.5 optional, A1.8, A1.11 p.5 box, A2.1, A2.3, A3.1, A3.2, A4.3 to A4.7, A5.1, A5.3, A5.5, A6.1 to A6.8 and A7.1 word by word, and all are right.
- Floor 15 pp vs target 40 pp is the right resolution: EX02 Table 1 p.2 vs L04 Table 9 p.29 and BOOK 1.2 p.3.
- A4.2 committee is R: MOODLE "מומלץ"; L04 9.4 "לא חובה" p.30.
- A1.9 BiDi upgraded to M is defensible: MOODLE names Hebrew-English accuracy as a grading emphasis.
- B0 and B12, report as contract: L04 9.1 p.29.
- B2 to B9 chapter map and page budget match BOOK Table 1.1 p.4.
- No rubric is invented. Section 5 is faithful.
ERRORS AND WRONG CLASSIFICATIONS
E-1 A4.8. EX02 §5 heading "רשימת SKILLS חובה" makes only ATTACHING the list and files of the Skills you used mandatory. Table 2 itself is titled "recommended" and §4 step 5 says "especially". Keep M as the safer reading, but relabel it as an interpretation, TO-VERIFY.
E-2 A2.4. EX02 §3.3 says README at the PROJECT root and MOODLE says at the REPOSITORY root. Both are satisfied only if a README sits at the repo root and, if the report lives in a subfolder, the project folder has one too, or if the project folder is the repo root. This affects O4.
E-3 A6.5 omits a MOODLE condition: fill only the defined fields and add NO free text.
E-4 O1 and A6.7 are outdated. Per the task brief, the deadline is 2026-12-01, exact time TO-VERIFY on Moodle.
E-5 O9 and B13 are outdated. The topic Project Sentinel is approved by the students. A preliminary report for a proposed project is the form L04 9.1 p.29 and MOODLE prescribe, so prior lecturer approval is likely not needed under EX02 p.2 box. TO-VERIFY only if the students doubt it.
E-6 B1 is under-specified. BOOK ch.2 p.5-6 sets an executive summary of 250 to 350 words, 5 to 7 keywords placed beside the summary and not on the title page [BOOK 12.2 p.36], a TOC to level 3, figures and tables numbered by chapter, and an alphabetical abbreviation list.
E-7 B3 to B9 omit measurable rules that BOOK states as requirements; see the new IDs below.
E-8 B13 class M/R is fine, but its "approval" half is now resolved.
MISSING REQUIREMENTS
B14 M. Binding layout rules, BOOK Table 11.1 p.32 titled "כללי העיצוב המחייבים": Hebrew font David, Calibri or Arial at 11 to 12 pt; 1.5 line spacing; justified; margins 2.5 cm plus 0.5 cm gutter; numbered equations with italic variables; SI units; figure caption BELOW, table caption ABOVE, both numbered by chapter. This conflicts with A7.1 originality, so originality must live inside these rules.
B15 M. Personal data: ID numbers and e-mails go only in the copy given to the lecturer, never in a public copy [BOOK p.6 box]. This collides with A6.2 if the repo is public, so the public PDF must omit IDs.
B16 M. Every intro claim and every market number has a number or a source; never accept an LLM number unchecked [BOOK p.8, p.18].
B17 M. Every source is opened and verified to exist, because "a language model will invent papers" [BOOK p.14]; three-step source check [BOOK 17.3 p.68].
B18 M for this team. RACI is "חובה" for teams of two or more [BOOK 8.2 p.25].
B19 R. Pre-submission checklist of 7 items [BOOK p.34]; adopt it as the content definition of done.
A6.9 M. Report-form PDF has no free text and keeps the layout [MOODLE].

2. FINAL CHECKLIST - M MANDATORY, R RECOMMENDED
M: A1.1 A1.2 A1.4 A1.6 A1.8 A1.9 A1.10 A1.11 | A2.1-A2.6 | A3.1 A3.2 A3.4 A3.6 | A4.1 A4.3-A4.8 A4.11 | A5.1-A5.5 | A6.1-A6.9 | A7.1 A7.2 | B0-B12 B13-approval-resolved B14-B18
R: A1.3 A1.5 A1.7 A1.12 A1.13 | A3.3 A3.5 | A4.2 A4.9 A4.10 A4.12 | A5.6 | A7.3 | B13-applied-topic B19
D: A4.13

3. ACCEPTANCE CRITERIA - DEFINITION OF DONE
A1: A clean rebuild with lualatex, biber, lualatex, lualatex from a fresh clone gives the same page count and text. The PDF producer is LuaTeX. At least 15 pp, target 30 to 44. At least 1 image, 1 table, 1 numbered equation. TOC and IEEE bibliography present. The documentclass is our own .cls. Zero BiDi faults in a page-by-page check.
A2: main.tex plus one .tex per chapter; .cls, .bib, PRD.md, PLAN.md, TODO.md in the project folder; README.md at the repo root and at the project root if different; folders for chapters, figures, figure sources and sources.
A3: Every graph has a committed .py that regenerates it. Every figure is code-made: Python or TikZ. A figure-source inventory lists zero web images. Every float has a ref plus an explaining sentence.
A4: Mesh check passes. At least 3 role Skills exist and are used. A Detector Skill and a Fixer Skill each have at least one logged run. At least one logged red-team round between agents. One incident record per human-found fault: why it happened and why it went undetected. Every fix commit touches a Skill or the .cls. qa-super, qa-BiDi, qa-table, qa-code and qa-img each have a run log.
A5: The prompts folder contains every prompt verbatim plus all Skill files. The README lists Skills used with links, and shows real screenshots: report pages, a graph, agents running. The repo contains the final PDF.
A6: Repo access verified from a logged-out browser or the collaborator list BEFORE the deadline. Each student uploads code-ex02.pdf as PDF made from the Word template. Self-grade chosen.
A7: The .cls colour, banner and title page differ visibly from the LaTeX default and from SAMPLE. Red-team sign-off on originality and personal voice.
B0, B12: Every promise in ch.2, 5, 6 has an ID, a target value and a verification method.
B1: The title page has no page number; Hebrew and English titles; authors; affiliation; date; copyright. Summary 250 to 350 words; 5 to 7 keywords; lists of figures, tables and abbreviations.
B2: Intro funnel: trend, context, motivation, report map. No generic opening; each claim sourced.
B3: Quantified gap stated without naming the tool. SMART objectives. Requirement table of functional and non-functional requirements, each with ID, target and verification.
B4: Literature matrix of papers vs themes. Flagship paper meets 3 criteria. The gap is one sentence. All sources peer-reviewed and verified.
B5: TAM, SAM and SOM each with a cited source. At least 3 to 4 products in a multi-parameter table including the flagship and ours. A radar chart and a performance-vs-cost scatter plot.
B6: 2 to 3 fundamentally different alternatives. Weights sum to 1.0, scores 1 to 5, equation S_j. A sensitivity check is shown. Architecture plus data-flow diagram. Innovation stated.
B7: 5 work packages with deliverables, RACI, a 14-week Gantt with critical path, 2 milestones and reserve weeks.
B8: P and I on 1 to 5, R = P times I. Every R of 12 or more has mitigation, contingency and a residual score. A risk matrix figure.
B9: Readiness statement plus 3 immediate actions.
B10: Zero first-person sentences. The English term follows the Hebrew term at first use.
B11: biber reports zero missing or unused keys. Two-way consistency.
B14: The .cls enforces Table 11.1. A Detector checks fonts, spacing, margins and caption positions.
B15: The public PDF has no ID numbers or private e-mails.

4. REQUIREMENTS AT RISK WITH THE DEADLINE TOMORROW
CRITICAL
- A6.2: the repo is private. Grade 0 if it is inaccessible. Students must fix this today.
- A3.1 and A3.6: Python is not installed here [draft O8]. Install it now or generate the graphs on the partner's PC.
- A6.5 and A6.9: the Word template is not in the materials. Download it today.
- A4.3 to A4.8: no report Skills, Detector, Fixer or QA Skills exist yet. These need build plus logged runs.
- B4 and B17: verified peer-reviewed literature is the slowest item and carries the highest hallucination risk; 9 pp is unrealistic. Aim for fewer, verified sources.
HIGH
- A1.3: 40 pp will not fit in one day. Plan 20 to 30 pp above the 15-page floor and say so honestly; the self-grade should reflect it.
- A4.6: an incident investigation needs a fault the STUDENTS find; schedule one review pass.
- A1.11: a fresh-clone rebuild must be tested before the push.
- A5.5: README screenshots of the final PDF can only be taken at the end.
- A5.3: whether this pre-existing repo counts as "new" is TO-VERIFY.
- B15 vs A6.2: a public repo plus ID numbers is a privacy breach.
MEDIUM
- A7.1 originality inside B14 rules; A1.9 BiDi in a heavy-English technical topic.
~~~~

## E2 - Project planning expert

| Field | Value |
|---|---|
| Agent | `joker` (independent Claude Code session) |
| Brief | Sentinel vision, problem, objectives, scope; mapping to BOOK Part A; existing solutions; two risk registers; production plan M9-M14 |
| Depends on | - |
| Claimed / completed (UTC) | 2026-11-30 16:23:17 UTC / 2026-11-30 16:26:13 UTC |
| Attempts | 1 |

~~~~text
E2 PROJECT PLANNING EXPERT - PROJECT SENTINEL

SOURCES
EX02 = ex02-assignment.transcribed.txt; MOODLE = moodle-ex02-instructions.txt; BOOK = preparation-report-book.full.txt, printed page numbers. Page budget = BOOK Table 1.1, p.4.

1. VISION, PROBLEM, AUDIENCE, OBJECTIVES, SCOPE
Vision: an enterprise platform where a team of AI agents watches hundreds of projects and warns human project managers early enough to act. The report proposes it; nothing is implemented.
Problem framing: BOOK §4.1 p.9 requires a current-state versus target-state gap, and BOOK p.11 warns against a solution disguised as a problem. So the problem is late detection of overruns, not "no AI agent".
Quantified gap, all SYNTHETIC, to be produced by our own Python generator and labelled so in captions:
- synthetic portfolio of 120 projects; 35% end more than 10% over budget; mean schedule slip 6 weeks;
- current detection lead time: a median of 1 week before a threshold breach; target: at least 4 weeks.
Industry overrun statistics, for example PMI Pulse of the Profession or Standish CHAOS: TO-VERIFY, quote no figure until the report is opened.
Audience: project managers, PMO, CFO or finance controllers, procurement, CIO and IT security, executive sponsors; the evaluation committee as reader.
SMART objectives, design-project type per BOOK Table 4.1 p.10:
- O1 lead time at least 4 weeks on a synthetic backtest by week 12 of implementation;
- O2 overrun recall at least 80% and precision at least 60% on the same backtest;
- O3 budget forecast error MAPE at most 10% at 50% completion;
- O4 100% of recommendations carry a red-team verdict and a logged rationale;
- O5 100% of interventions need human approval;
- O6 weekly portfolio review time cut from 6 to 2 hours.
Every target is SYNTHETIC. Each becomes a REQ-ID with a target value and a verification method, BOOK §4.3 p.10.
In scope: monitoring of budget, schedule, procurement, resources, milestones and operational risk; forecasting; intervention scenarios; red team; recommendations.
Excluded: autonomous execution of actions, real customer data, building the system, payroll and HR decisions, and any claim of measured accuracy.

2. MAPPING TO BOOK PART A, 8 CHAPTERS
Budget in pages: BOOK target, then a compressed target fitted to tomorrow. The compressed total is 24 body pages, above the EX02 floor of 15.
CH1 INTRO, BOOK ch.3 p.7-8, 3 or 2 pages. Funnel: AI agents enter enterprise PMO, application context, motivation, report map. Table: none. Figure: TikZ funnel. No generic opening line, BOOK p.8.
CH2 PROBLEM, BOOK ch.4 p.9-11, 4 or 3 pages. Quantified gap, SMART objectives, requirements spec. Tables: requirements with REQ-ID, target and verification. Python: synthetic bar chart of current versus target lead time. TikZ: chain from current state to spec, BOOK fig 4.1.
CH3 LITERATURE, BOOK ch.5 p.12-14, 9 or 5 pages. Thematic critical review, flagship paper, knowledge gap. Table: literature matrix, papers by themes. Figure: TikZ three-criteria intersection. Every paper verified; BOOK p.14 says never trust a model-found paper.
CH4 MARKET, BOOK ch.6 p.15-18, 6 or 4 pages. TAM/SAM/SOM, technical product-category survey, spreadsheet as the real competitor, BOOK p.17-18. Table: multi-parameter comparison. Python: radar and scatter, BOOK figs 6.2 and 6.3, values marked illustrative. TikZ: market layers.
CH5 ALTERNATIVES, BOOK ch.7 p.19-22, 8 or 5 pages. Three principled alternatives: A classic ML on ERP/PPM data; B single LLM copilot; C multi-agent team with red team and human gate. Weighted matrix, BOOK eq 7.1 p.20, weights fixed first, plus a sensitivity check, BOOK p.22. Architecture and innovation. Tables: alternatives, matrix. Python: stacked weighted-score bar, BOOK fig 7.1, and a sensitivity plot. TikZ: agent architecture and data flow. Formula: Sj.
CH6 WORK PLAN, BOOK ch.8 p.23-27, 4 or 2.5 pages. WBS with five packages; RACI with two students and the supervisor; Gantt of 14 weeks with a reserve week before each milestone, BOOK p.27. Tables: WBS, RACI, tasks and dependencies. Python: Gantt with the critical path. TikZ: WBS tree.
CH7 RISKS, BOOK ch.9 p.28-30, 2 or 1.5 pages. Register below, R = P x I, BOOK eq 9.1 p.29, critical at R of 12 or more, mitigation, contingency, residual. Tables 9.1 and 9.2 pattern. Python: risk heat matrix.
CH8 SUMMARY, BOOK ch.10 p.31, 1 page. Readiness and three immediate actions: data and permission request, Git environment, kick-off. TikZ: three-step strip.
Front matter, BOOK ch.2 p.5-6: summary of 250-350 words, 5-7 keywords, lists, abbreviations such as PMO, EVM, LLM, RACI. References: IEEE, EX02 Table 1.

3. EXISTING SOLUTIONS AND LITERATURE THEMES - ALL TO-VERIFY
Solution categories, with no product features claimed:
- project portfolio management suites with analytics modules;
- scheduling tools with schedule-risk or Monte Carlo add-ons;
- earned-value dashboards;
- BI dashboards over ERP data;
- AI assistants embedded in PM tools;
- spreadsheet plus manual risk register: the baseline.
Name products only after checking their documentation.
Literature themes:
- ML prediction of cost and schedule overrun;
- EVM-based forecasting;
- reference class forecasting and Monte Carlo schedule risk;
- LLM multi-agent systems;
- LLM self-critique, debate and red-teaming;
- human-in-the-loop decision support and explainability;
- AI governance frameworks, candidates NIST AI RMF and ISO/IEC 42001, TO-VERIFY.
Flagship paper: choose by the three criteria of BOOK §5.2 p.13. None is named here.
Differentiation hypotheses:
- H1 one forecast across budget, schedule, procurement and resources rather than silos;
- H2 scenario evaluation of interventions, not only alerts;
- H3 an independent red-team agent challenging every recommendation;
- H4 an approval gate with an audit trail.
Each hypothesis is to be confirmed or dropped after the review.

4A. RISK REGISTER - PROPOSED PROJECT, CHAPTER 7, P x I = R
- DAT-01 missing or poor PM/ERP data: 4x4=16. Mitigation: data contract and a sample at kick-off. Contingency: synthetic sandbox.
- AI-02 hallucinated or ungrounded recommendation: 4x5=20. Mitigation: grounding in source records, red team, human gate. Contingency: advisory-only mode.
- SEC-03 leakage of financial or contract data: 3x5=15. Mitigation: on-premise or masked data, least privilege. Contingency: local model.
- OPS-04 false alarms causing alert fatigue: 3x4=12. Mitigation: precision target O2, tunable thresholds. Contingency: digest mode.
- ADO-05 managers distrust the agents: 3x4=12. Mitigation: explanations, pilot with one PMO. Contingency: shadow mode.
- INT-06 API integration effort: 3x3=9. Mitigation: start with export files.
- COST-07 token cost at hundreds of projects: 3x3=9. Mitigation: model tiering, caching.
- GOV-08 AI regulation changes: 2x4=8. Mitigation: governance chapter, logs. TO-VERIFY.

4B. RISK REGISTER - PRODUCING THE REPORT BY TOMORROW
- P1 deadline hour unknown, may be early: 4x5=20. Mitigation: treat the deadline as 08:00; push a compiling baseline PDF tonight.
- P2 Python not installed, draft O8; graphs from Python are mandatory, MOODLE: 4x4=16. Mitigation: install now or run on the partner PC. Contingency: same scripts run elsewhere, outputs committed.
- P3 BiDi defects late: 4x4=16. Mitigation: qa-BiDi from the first chapter; fixes in the CLS.
- P4 invented sources: 3x5=15. Mitigation: fewer, verified bib entries only; everything else TO-VERIFY.
- P5 repo private at the deadline means grade 0, MOODLE: 3x5=15. Mitigation: grant access now and check logged out.
- P6 agent usage limits or crash: 3x4=12. Mitigation: split models, checkpoint commits.
- P7 Word form template missing: 3x4=12. Mitigation: download today.
- P8 build breaks at the end: 2x5=10. Mitigation: compile after every chapter.

5. PRODUCTION PLAN, MILESTONES 9-14, ABOUT 18 HOURS PLUS A 4-HOUR RESERVE
Hours count from the start of milestone 9.
- M9, hours 0-3: report folder, main.tex, chapter files, custom CLS with BiDi, IEEE biber, PRD/PLAN/TODO, Python check, first build.
- M10, hours 1-4, parallel with M9: Writer, Detector, Fixer, red-team and the five QA Skills.
- M11, hours 3-10: ch.1-4, one writer per chapter in parallel; literature needs verification time.
- M12, hours 3-11, parallel with M11: ch.5-8, Python graphs, TikZ.
- M13, hours 11-15: qa-super run, red team, Fixer via Skill or CLS only, an incident record per human-found fault.
- M14, hours 15-18: README with real screenshots, Skills list, prompts, fresh-clone rebuild, access check, push, report form PDF, self-grade.
Critical path: M9 CLS, then chapters, then QA, then push. Python and repo access are side blockers to clear in hour 0.
Cut list, first cut first:
1 HyperFrames and decorative graphics;
2 byte-identical rebuild, keep text and page identity;
3 qa-typeset, qa-infra, qa-cls-version;
4 per-page QA record, keep a page-by-page review;
5 sensitivity plot;
6 shrink from 40 to 24 body pages, BOOK proportions kept;
7 trim the literature to 5 or 6 verified papers;
8 reduce README visuals to the minimum set.
Never cut, mandatory: LuaLaTeX, custom CLS, per-chapter files, TOC, IEEE bibliography, at least 15 pages, Python graphs, PRD/PLAN/TODO/README, Detector, Fixer, red team, incident investigation, the five named QA Skills, prompts and Skills folder, repo access, PDF form.

CRITIQUE OF THE OPERATOR DRAFT
Correct:
- the split into production requirements A and content requirements B;
- the authority order;
- 15 pages as the floor and 40 as the target;
- BiDi treated as mandatory;
- Detector, Fixer and red team made mandatory from MOODLE;
- B2-B9 page sizes match BOOK Table 1.1;
- no rubric invented;
- the iron rule recorded as A4.7.
To fix:
- O1 and O9 are stale: the topic is chosen and the deadline is 2026-12-01.
- A1.3: a 40-page target is not feasible by tomorrow; adopt the compressed budget above.
- B5 assumes sourced market figures, but no rule says how SYNTHETIC versus TO-VERIFY data is labelled in captions; add one.
- B13: Sentinel looks like a professional report, an approved type in the EX02 box p.2; the need for lecturer approval is TO-VERIFY.
- O8 Python should be raised from an open item to a critical blocker.
- The RTM has no time-of-day plan, and milestone 11 overloads the literature chapter.
~~~~

## E3 - Publication and quality expert

| Field | Value |
|---|---|
| Agent | `painter` (independent Claude Code session) |
| Brief | LaTeX architecture, CLS identity, BiDi, figure standards, agent and QA roles, quality gates |
| Depends on | - |
| Claimed / completed (UTC) | 2026-11-30 16:23:07 UTC / 2026-11-30 16:26:08 UTC |
| Attempts | 1 |

~~~~text
E3 PUBLICATION AND QUALITY EXPERT - PROJECT SENTINEL

SOURCES USED
EX02 = ex02-assignment.transcribed.txt; MOODLE = moodle-ex02-instructions.txt; BOOK = preparation-report-book.full.txt, printed pages; DRAFT = 01-requirements-analysis.md and 02-requirements-traceability-matrix.md.

1. LATEX ARCHITECTURE AND DECISION ON O4
Decision: a self-contained report/ folder whose layout is already repository-root-ready. EX02 3.3 lists main.tex, chapter .tex files, the .cls, PRD.md, PLAN.md and TODO.md in "the project folder", and README.md at the project root. MOODLE wants a root README.md and a new repository. So report/ holds all of the EX02 3.3 files plus its own README.md. The repository-root README.md links to it. If O3 ends with a new repository, report/ becomes its root unchanged. TO-VERIFY with the students: whether one repository for infrastructure plus report is acceptable.
Layout, following BOOK 13.1 fig 13.1:
report/main.tex - only documentclass, addbibresource, front matter, input per chapter, printbibliography, per BOOK 13.3
report/sentinel.cls - the only design file; version number and CHANGELOG section from day one, per BOOK 15.3 Prompt C0
report/front/cover.tex, abstract.tex - keywords beside the abstract, not on the cover, per BOOK 12.2
report/chapters/ch1-intro.tex to ch8-summary.tex - one file per chapter, per EX02 3.3 and BOOK 18.3 Prompt 1
report/references.bib - IEEE through biber, per EX02 Table 1 and BOOK 17.3
report/figures/src/*.py and sentinel_style.py - Python sources; figures/out/*.pdf - vector outputs, regenerated, per MOODLE
report/figures/tikz/*.tex - code diagrams, per MOODLE and BOOK 16.2
report/tests/stress-page.tex - BOOK 14.7 Prompt B4 page, compiled on every CLS change
report/qa/findings/, qa/incidents/, qa/gates.md - QA evidence
report/PRD.md, PLAN.md, TODO.md, README.md, SKILLS.md - the last one is the EX02 5 list, linking to .claude/skills/
report/build.ps1 - runs every figures/src script, then lualatex, biber, lualatex, lualatex with -interaction=nonstopmode, per EX02 7 and BOOK 13.4. It parses report.log and exits nonzero on any line starting with "!", undefined references, or overfull boxes over 5pt, per BOOK 18.8 Prompt 7.
report/check-repro.ps1 - fresh-clone rebuild twice and compare, see gate G9.
Reproducibility, per EX02 6 Important box: pin SOURCE_DATE_EPOCH and FORCE_SOURCE_DATE so LuaTeX dates and IDs are fixed, and strip matplotlib CreationDate metadata. TO-VERIFY that MiKTeX LuaTeX then gives byte-identical output; the fallback proof is an identical page count plus an identical pdftotext hash.

2. CLS SPECIFICATION - SENTINEL IDENTITY
Concept: "the watchtower". The page reads like a risk-intelligence briefing, not a textbook. It must differ from the course booklets' look, which BOOK 12.5 Table 12.1 records as David CLM plus Times New Roman. MOODLE grades difference from other groups and says not to accept the model default.
Named palette, defined once in the CLS, each with one fixed meaning per BOOK 16.6 rule 4:
SentinelNavy #12263A - structure: headings, banner, table header rows
SignalAmber #D98E04 - warning, at-risk forecast, chapter numerals
BreachRed #B3261E - critical risk, score R ≥ 12 per BOOK 20 item 8, failure
ClearTeal #1F7A6D - on track, mitigated, recommended action
ForecastViolet #5B4B8A - output of an AI model or prediction, as opposed to measured data
Slate #5F6B76 - secondary text, captions, footer
Paper #F6F4EE - box and zebra-row background
Rule: status colors always come with a second cue - an icon, a label word or a hatch - so the meaning survives grayscale print and color-blind readers.
Fonts - TO-VERIFY each with luaotfload-tool --find before the stage 1 commit:
Hebrew body: Frank Ruehl CLM, culmus in MiKTeX; fallback Windows Narkisim.
Hebrew headings: Simple CLM; fallback Windows Gisha.
English body: Libertinus Serif; English headings and table numbers: Libertinus Sans; code: a MiKTeX monospace such as DejaVu Sans Mono.
The copyright sign is always set in the English font, per BOOK 15.9 Prompt C5 and Table 15.8.
Title page, no page number per BOOK 12.2: a vertical navy band on the right, RTL start edge, carrying a TikZ radar-arc motif with three concentric arcs and one amber blip. Hebrew title, subtitle, English title, authors in both languages, affiliation, date, and copyright with the year taken from the compile date.
Banner on body pages: a thin navy rule with chapter name on the right and SENTINEL in small caps on the left, plus a 5-segment "watch strip" in palette colors under the rule. Every header and footer slot sets its own direction, per BOOK 14.4 Table 14.3.
Footer: Hebrew "page N of M" read RTL with N and M as LTR units; document ID SNT-PR-01 and CLS version on the left; the copyright line.
Boxes - LTR frame and RTL content, never split across pages, per BOOK 14.7 Prompt B1 rule 6 and 15.7 Prompt C3: sentinelinsight in teal for the key message, riskalert in red, assumption in amber for every TO-VERIFY or assumption, aiforecast in violet, definition in navy. Fixed inner padding, per Table 15.5.
Tables: navy header with white text, Paper zebra rows, first column on the right, total width ≤ 12.4 cm per BOOK 19.3 Table 19.2 and 18.7 Prompt 6, numbers in Libertinus Sans as LTR units, caption above.
Headings: chapter = an amber numeral in an outlined square plus a navy title and a rule, starting a new page per BOOK 19.4; section = navy, numbered; subsection = slate; paragraph = bold run-in. Only levels 1 to 3 appear in the TOC. needspace guards stop orphan headings.
BiDi approach for LuaLaTeX, per BOOK 14 and 15: babel with bidi=basic, Hebrew main and English secondary. The CLS exposes the commands the BOOK prompts expect - an english environment, texthebrew, and en, num, pct, money, range wrappers - so rules B1 1 to 8 are implemented once in the template. The BOOK 14.6 and 15.6 rule: repeated faults are fixed in the CLS, single faults in the text. Gate: the stress page compiles with zero BiDi findings before any chapter is written. If babel fails the stress page, fall back to polyglossia - TO-VERIFY.

3. FIGURE STANDARDS
Python, per MOODLE: matplotlib with one shared sentinel_style.py that mirrors the CLS palette hex codes. Vector PDF output, fonts embedded, width ≤ 12.5 cm per BOOK 18.7 Prompt 5. Labels inside graphs are in English, because matplotlib has no reliable RTL support; the Hebrew explanation goes in the LaTeX caption. Data is either real and cited, or the graph is marked "for illustration" in the caption, per BOOK 16.3. Python is not installed here - DRAFT O8 - which blocks this; install it before milestone 12.
TikZ: architecture, agent flow, WBS, Gantt, risk matrix. Every picture sits in the english environment with Hebrew labels in texthebrew, per BOOK 18.7 Prompt 5.
The four rules of BOOK 16.6, all mandatory here: a Hebrew caption saying what is shown; a number referenced in the text; labels legible in print with no overlap; consistent colors.
Copyright: no image from the web; every figure has a source file in the repository, per MOODLE. Screenshots of our own agents for the README are allowed, being our own work. Any number shown inside an image is repeated in a table or the text, per BOOK 16.4.

4. AGENT AND QA ROLES FOR MILESTONES 9 TO 14
No new infrastructure. Roles become Skills in .claude/skills/, as MOODLE and EX02 5 require, and run as B004-style board tasks with eligibility and dependencies.
master - orchestrator and qa-super. Input: board state. Output: a gate report per milestone. Check: runs the family order of BOOK 19.2 with the template first. Never writes content.
poem - Writer, skill report-writer. Input: outline, page budget per BOOK 18.4, the bib. Output: one chapter .tex. Check: compiles; every claim has a cite or a TO-VERIFY box; only CLS commands, per Prompt C1.
painter - Illustrator plus CLS Fixer, skills report-figures and cls-fixer. Input: finding records with locus CLS or FIGURE. Output: CLS version bump plus changelog entry, or a changed figure source. Check: the stress page and the affected pages are recompiled.
joker - Detector, skills qa-BiDi, qa-table, qa-code, qa-img, qa-typeset, qa-infra, qa-cls-version. Input: the PDF, pdftotext output, page images, the log. Output: qa/findings/F-###.md with page, exact text, rule broken, and locus. Check: reports only and fixes nothing, per Prompt B2.
Red Team, skill report-redteam: for each chapter, eligible for any agent except that chapter's Writer; ideally a different model, per BOOK 18.10. Output: the 10 weakest points with page and sentence quoted, per Prompt 9.
Recommended extras: qa-sources for the three-step source check of BOOK 17.3 and two-way references, and qa-layout for BOOK 19.4 and a page-by-page record.
Chain on the board: Detector task, then a Fixer task depending on it, then a recheck task by the Detector depending on the fix. Detector and Fixer are never the same agent.
Iron rule, per EX02 4 box: every finding carries locus = CLS, SKILL, FIGURE-SRC or ONE-PLACE. Only ONE-PLACE may touch chapter text, by re-running the Writer Skill on that sentence. The commit message carries the fix ID and locus. A qa-super git-log check fails the gate if a fix commit touches chapters/ without locus ONE-PLACE.
Incident investigation, per MOODLE: every fault a human finds gets qa/incidents/INC-###.md recording what was seen and on which page; why it happened; why it was not detected and which QA Skill missed it; which Skill or CLS changed, with commit; and the new detection rule plus a stress-page case added, so the same fault is caught next time.

5. QUALITY GATES - PASS CRITERIA
G1 CLS, milestone 9: stress page 0 findings; BOOK 15.11 six-item template checklist all yes; version and changelog present.
G2 build: 0 "!" lines, 0 undefined references or citations, 0 overfull boxes over 5pt, biber 0 warnings.
G3 BiDi: on pdftotext output, 0 words starting with a final letter, 0 reversed or split numbers, 0 mirrored headers, per BOOK 14.5 and Prompt B2.
G4 figures: 100 percent have caption, label, an in-text reference and an explaining sentence; 100 percent regenerate from source; 0 external images; palette hex identical in CLS and Python.
G5 tables: 100 percent ≤ 12.4 cm, first column on the right.
G6 layout per BOOK 19.4: 0 split boxes, tables or figures; 0 orphan headings; 0 near-empty pages; a page-by-page record covering every page.
G7 content: at least 15 pages as the floor, target 40 plus 4 within 20 percent; at least 1 image, table and formula; open TO-VERIFY count = 0 at submission.
G8 red team: every one of the 10 points closed or answered in writing.
G9 reproducibility: two fresh-clone builds give the same page count and pdftotext hash.
G10 repository: qa-infra finds every EX02 3.3 and 6 file; SKILLS.md matches .claude/skills/; the README has real screenshots.
G11 sign-off: BOOK 19.5 six-item list, with the page review done by a human eye.

CRITIQUE OF THE DRAFT
Correct: A4.4 to A4.7 are mandatory per MOODLE; A1.9 is treated as mandatory; A3.5 matches BOOK 16.6; O4 was rightly left open; A1.11 is honest that byte identity may not be feasible.
Gaps: the source README says Part B is chapters 12 to 18, but the BOOK table of contents shows chapter 19, quality control with nine check families and the 19.5 sign-off, which the draft never cites. Also missing: the BOOK 15.11 template checklist, the 12.4 cm table width, the 5pt overfull threshold, the font decision, and the locus field. In RTM A3.4, "label has ref" is not enough: the explaining sentence needs a semantic check by the red team.
~~~~

## X1 - Cross red team of E2

| Field | Value |
|---|---|
| Agent | `poem` (independent Claude Code session) |
| Brief | Red-team the planning report against the official requirements and the deadline |
| Depends on | E1, E2, E3 |
| Claimed / completed (UTC) | 2026-11-30 16:26:30 UTC / 2026-11-30 16:27:03 UTC |
| Attempts | 1 |

~~~~text
X1 CROSS RED TEAM OF E2 - poem

FINDINGS
FINDING 1 - high. Claim: the quantified gap can rest on SYNTHETIC figures only. Evidence: BOOK ch.1 p.2 says the report proves the problem is real; BOOK p.8 says every intro claim is backed by a number or a source. Correction: keep the synthetic backtest for the objectives, but the problem statement needs at least one verified external figure. If none is verified by tonight, state the gap qualitatively and mark it TO-VERIFY.
FINDING 2 - high. Claim: the plan is complete. Evidence: BOOK p.6 box says ID numbers and e-mails go only in a non-public copy, and MOODLE requires lecturer access or a public repo. Correction: add a rule that the public PDF carries no ID numbers.
FINDING 3 - high. Claim: the CH1-CH8 mapping is the full content spec. Evidence: BOOK Table 11.1 p.32 lists binding layout rules: font, 1.5 spacing, margins, table caption above, figure caption below, SI units. Correction: add them to M9 and to the never-cut list.
FINDING 4 - medium. Claim: the five named QA Skills are never-cut mandatory. Evidence: EX02 §5 p.4 makes only attaching the list and files of used Skills mandatory; Table 2 is titled recommended. Correction: keep them, but label the requirement as an interpretation, TO-VERIFY.
FINDING 5 - medium. Claim: M14 covers submission. Evidence: MOODLE says each student submits separately and relying on the partner is not accepted. Correction: add two separate uploads of code-ex02.pdf, and fill the form with no free text, per MOODLE.
FINDING 6 - medium. Claim: CH1 opens with AI agents entering the enterprise PMO. Evidence: BOOK p.8 trap: a generic opening plus an unsourced trend. Correction: the trend sentence needs a verified source or a TO-VERIFY box.
FINDING 7 - low. Claim: the Skills are built in M10, hours 1-4, while writing starts at hour 3. Evidence: MOODLE requires role agents as Skills. Correction: the Writer Skill must exist before the first chapter, or chapters written before it violate the Skill-driven process; move it to hour 1.
FINDING 8 - low. Claim: CH6 RACI has two students and the supervisor. Evidence: BOOK 8.2 p.25 sets the supervisor as Accountable. Correction: state that role assignment explicitly.

CONTRADICTIONS BETWEEN E1, E2 AND E3
C1 Length: E1 says 20 to 30 pp, E2 says 24 body pp, E3 G7 says a target of 40 plus 4 within 20 percent. Resolve to E2 24 pp; amend G7.
C2 Hebrew font: E3 picks Frank Ruehl CLM; E1 cites BOOK Table 11.1 binding fonts David, Calibri or Arial. Resolve with a committee decision; David CLM satisfies both but matches the booklet look E3 avoids. TO-VERIFY with the students.
C3 Gantt and risk matrix: E2 generates them in Python, E3 in TikZ. Python satisfies MOODLE graphs-in-Python; pick one per figure.
C4 TO-VERIFY at submission: E3 G7 requires 0 open; E2 leaves industry statistics TO-VERIFY. Unverified items must be removed or reworded before the push.
C5 QA Skills: E2 and E3 treat all five as mandatory; E1 flags it as an interpretation.

AGREE
I endorse E2's problem framed as late detection rather than missing AI, the SMART objectives with REQ-IDs, three principled alternatives with weights fixed first plus a sensitivity check, both risk registers, the critical path, the cut list order, and the never-cut list. I also endorse that B13 needs no prior approval, since a professional report is a listed type in the EX02 p.2 box; and that Python is a blocker to clear in hour 0, as is repo access.
~~~~

## X2 - Cross red team of E3

| Field | Value |
|---|---|
| Agent | `joker` (independent Claude Code session) |
| Brief | Red-team the publication report: feasibility by tomorrow and originality |
| Depends on | E1, E2, E3 |
| Claimed / completed (UTC) | 2026-11-30 16:26:15 UTC / 2026-11-30 16:26:59 UTC |
| Attempts | 1 |

~~~~text
X2 CROSS RED TEAM OF E3 - joker

FINDINGS
FINDING 1, high. Claim: Hebrew body font Frank Ruehl CLM and headings Simple CLM, chosen to differ from the booklets' David CLM.
Evidence: BOOK Table 11.1 p.32 is titled as binding and sets a standard Hebrew font, David, Calibri or Arial, at 11 to 12 pt. It also sets 1.5 line spacing, justified text and 2.5 cm margins plus a 0.5 cm gutter. E1 lists this as B14.
Correction: Hebrew body in David CLM or a Windows David/Arial at 11-12 pt. Express originality through palette, banner, title page, boxes and headings, not the body font. Encode the Table 11.1 rules in the CLS.

FINDING 2, high. Claim: build.ps1 first runs every figures/src script, and Python only needs installing before milestone 12.
Evidence: E3 section 1 makes Python part of the milestone 9 build. Draft O8 says no Python is installed. MOODLE makes Python graphs mandatory.
Correction: install Python in hour 0, as E2 says. Until then, build.ps1 skips missing outputs with a warning, so the skeleton still compiles.

FINDING 3, high, feasibility. The scope exceeds about 18 hours: 7 Detector Skills plus qa-sources and qa-layout, 11 gates, a stress page, a CHANGELOG, a git-log locus check, check-repro, and SOURCE_DATE_EPOCH work. E3 gives no priority and no cut order.
Evidence: deadline 2026-12-01. EX02 section 4 step 5 names only five QA Skills; Table 2 p.4 is titled recommended.
Correction: one Detector Skill with rule families inside it, covering the five named QA Skills as sections. Make gates G2, G3, G4, G7 and G10 blocking and the rest best effort. Byte identity is optional.

FINDING 4, medium. Claim: the stress page must pass with zero findings before any chapter is written.
Evidence: this serializes the plan. E2 runs milestones 11 and 12 in parallel from hour 3.
Correction: writers draft against CLS command names from hour 3. The stress-page gate blocks the first full compile, not the writing.

FINDING 5, medium. Claim: poem is the sole Writer of 8 chapters, and joker runs every Detector Skill.
Evidence: E2 plans one writer per chapter in parallel. One writer is the critical-path bottleneck.
Correction: poem and painter both write, by chapter split. joker detects. master runs qa-super. The Red Team is anyone except the chapter's own writer.

FINDING 6, medium, originality. The watchtower radar motif and the semantic palette are original and good. But 7 meaning-bound colors plus 5 box types risk visual noise. Navy and amber is also a common corporate scheme.
Evidence: MOODLE asks for difference from other groups. BOOK 16.6 rule 4 asks for consistent colors.
Correction: limit the body to 4 functional colors. Make the radar arc, the watch strip and the AI-forecast violet the signature elements, and use them consistently in the Python graphs.

FINDING 7, low. Claim: babel bidi=basic, with a polyglossia fallback.
Evidence: E3 itself marks the fallback TO-VERIFY. A late engine switch is costly.
Correction: decide on the stress page in milestone 9 and freeze the choice.

FINDING 8, low. Claim: the first-person reading rule and Table 11.1 are absent from the gates.
Evidence: E3 G1 to G11 have no check for fonts, spacing or margins, or for BOOK 11.2 third person.
Correction: add both to G7.

CONTRADICTIONS BETWEEN E1, E2 AND E3
- Fonts: E3 versus BOOK Table 11.1 and E1 B14.
- Python timing: E3 says milestone 12; E2 and E1 say now.
- Page target: E3 G7 keeps 40 plus 4 within 20 percent. E2 says 24 body pages; E1 says 20 to 30. Adopt 24 to 30.
- Writer staffing: E3 has one writer; E2 has parallel writers.
- Reproducibility: E3 wants byte identity via SOURCE_DATE_EPOCH. E1 and E2 accept the same page count and text. Adopt the latter as the gate.

AGREE
- The report/ folder with its own README plus a root README resolves O4, consistent with E1 E-2.
- The locus field and the Detector-to-Fixer-to-recheck chain enforce the iron rule of EX02 section 4.
- The incident template.
- English labels inside matplotlib, with Hebrew captions in LaTeX.
- The 12.4 cm table width and the 5pt overfull threshold; both are verified in BOOK.
- R of 12 or more is critical, BOOK p.29.
- Code-only figures.
~~~~

## X3 - Cross red team of E1

| Field | Value |
|---|---|
| Agent | `painter` (independent Claude Code session) |
| Brief | Red-team the requirements report: measurability and missing requirements |
| Depends on | E1, E2, E3 |
| Claimed / completed (UTC) | 2026-11-30 16:26:36 UTC / 2026-11-30 16:27:25 UTC |
| Attempts | 1 |

~~~~text
X3 CROSS RED TEAM OF E1 - painter
Keys as in E1. BOOK = preparation-report-book.full.txt, printed pages.

FINDINGS
FINDING 1, high. Claim: A4 says "every fix commit touches a Skill or the .cls". Evidence: EX02 4 box p.3-4 forbids direct text fixes, but BOOK 14.6 p.49 and Prompt B3 p.51 fix a one-place fault in the sentence itself. Correction: every finding records a locus of CLS, SKILL, FIGURE-SRC or ONE-PLACE. A ONE-PLACE fix is made by re-running the Writer Skill and is logged. A repeated fault must never be fixed in the text.
FINDING 2, high. Claim: B15 is listed only as a risk against A6.2. Evidence: BOOK p.5 puts ID numbers and e-mails on the title page, BOOK p.6 box bars them from any published copy, and MOODLE and EX02 6 require the final PDF in the repository. Correction: decide now. Either share the repository privately with the lecturer, so the PDF keeps the IDs, or keep the repository public with a PDF that has no IDs. The choice belongs to the students.
FINDING 3, medium. Claim: A1 target is "30 to 44 pp", while section 4 says 20 to 30 and E2 says 24. Evidence: E1 contradicts itself. Correction: one number. Floor 15 per EX02 Table 1; the deadline target follows E2's compressed budget.
FINDING 4, medium. Claim: B7 requires "5 work packages" and "a 14-week Gantt"; B5 requires "radar and scatter". Evidence: these are the BOOK worked example, fig 8.2 p.27 and figs 6.2-6.3 p.17, not rules. Correction: B7 = WBS, RACI per BOOK 8.2 p.25, Gantt with critical path and milestones. B5 = two graphs that tell the story; the radar and scatter types are R.
FINDING 5, medium. Claim: B14 acceptance is "a Detector checks fonts, spacing, margins". Evidence: this is not measurable. Correction: pdffonts lists only the David family for Hebrew; the CLS sets 1.5 spacing and 2.5 cm margins plus a 0.5 cm gutter; figure captions sit below and table captions above, numbered by chapter, per BOOK Table 11.1 p.32. Verified in the source: E1's B14 is correct.
FINDING 6, low. Claim: A6 acceptance criteria. Evidence: MOODLE. Correction: add the exact 8-character code, pair submission, no free text in the form, and the PDF-only format.
FINDING 7, low. Claim: B19 is R. Evidence: BOOK p.34 checklist items 2, 4, 5, 6, 7 restate M rules B3, B6, B8, A3.4, B11. Correction: adopt it as a single M gate.

CONTRADICTIONS BETWEEN E1, E2 AND E3
- Fonts: E3 proposed Frank Ruehl CLM and Libertinus. E1 B14 and BOOK Table 11.1 require David, Calibri or Arial. E3 is wrong on this point. Hebrew body = David CLM or Windows David, TO-VERIFY installed. Originality comes from palette, banner, cover and boxes, not the font.
- Page target: E1 says 30-44, E2 says 24, E3 G7 says 40 plus 4 within 20 percent. Use E2's figure and fix E3 G7.
- Folder: E1 E-2 allows a README in both places; E3 decided report/ with its own README; E2 is silent. They are compatible: adopt E3.
- Graph types: E1 fixes radar and scatter, E2 marks them illustrative. Use E2's wording.
- Iron rule: E1 says Skill or CLS only; E3 adds ONE-PLACE. Adopt E3, see Finding 1.

AGREE
- E-1: the A4.8 reading is correct.
- E-2 README, E-3 form, E-6 front matter at 250-350 words and 5-7 keywords, B16 and B17 source verification, B18 RACI.
- B14 found and correctly cited.
- The risk ranking with A6.2, Python and the Word template critical, and the advice to cut literature to fewer verified sources.
- Operator draft sections A1-A7 traced correctly.
~~~~

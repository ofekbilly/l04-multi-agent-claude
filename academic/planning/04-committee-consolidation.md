# Committee consolidation and critical review - board B004

The expert committee met in three phases on shared task board `boards/B004.json`: three
independent expert reports, three cross red-team reviews, and the chair's consolidation.
The reports and red-team reviews are in [03-committee-reports.md](03-committee-reports.md).

- **Section 1** is the committee chair's (`master`) consolidation, task C1, verbatim from the
  board.
- **Section 2** is the operator's independent verification of the committee's
  recommendations against the original course materials. This was a separate role, required
  by prompt 33.

| Run fact | Value |
|---|---|
| Board | B004 "Expert committee - Project Sentinel PRD": 7/7 completed, 0 failed, 0 recovered, every task on attempt 1 |
| Duration | 16:22:36 (board created) to 16:29:35 UTC (C1 completed) |
| Re-opens | poem and painter each stopped once with `NO-TASK` while X1/X3 waited on dependencies. The master re-opened the board for them, as `/task-board` prescribes |
| Human input during the run | none |
| Rendered view | [`html/board-B004.html`](../../html/board-B004.html) |
| Message log | [`prompts/agent-communication/14-committee-B004.md`](../../prompts/agent-communication/14-committee-B004.md) |

## 1. Chair's consolidation (C1, verbatim)

## C1 - Consolidation by the committee chair

| Field | Value |
|---|---|
| Agent | `master` (independent Claude Code session) |
| Brief | ACCEPT / MODIFY / REJECT for every finding; final committee decisions |
| Depends on | X1, X2, X3 |
| Claimed / completed (UTC) | 2026-11-30 16:27:32 UTC / 2026-11-30 16:29:35 UTC |
| Attempts | 1 |

~~~~text
C1 CONSOLIDATION BY THE COMMITTEE CHAIR - master
Keys as in E1 to E3. The chair checked these sources directly: BOOK Table 11.1 p.32, EX02 section 4 steps 5 and 7 plus the iron-rule box, EX02 section 5 and Table 2, BOOK 14.6 and 20 item 9 on one-place fixes, BOOK p.5-6 on ID numbers, and the MOODLE lines on Detector, Fixer, red team, incident investigation, Python graphs, new repository and lecturer access.

DECISIONS ON X1 - RED TEAM OF E2
X1-F1 MODIFY. SYNTHETIC data drives the objectives and the backtest only. The problem statement uses a verified external figure if one is opened tonight; otherwise the gap is stated qualitatively in an assumption box. BOOK p.8 requires a number or a source.
X1-F2 ACCEPT. Merged with X3-F2. Verified BOOK p.5-6: ID numbers appear only in the copy for the supervisor and committee.
X1-F3 ACCEPT. Verified: Table 11.1 is titled binding. It goes into M9 and the never-cut list.
X1-F4 MODIFY. Verified: Table 2 is titled recommended, but step 5 names the five Skills with the word especially. Keep all five, built as rule families inside one Detector Skill, each family with its own run log.
X1-F5 ACCEPT. Each student uploads separately; the form has no free text.
X1-F6 ACCEPT. The opening trend sentence needs a verified source or an assumption box.
X1-F7 ACCEPT. The Writer Skill exists before the first chapter line, by hour 1.
X1-F8 ACCEPT as cited. The supervisor is Accountable in the RACI table; low impact.

DECISIONS ON X2 - RED TEAM OF E3
X2-F1 ACCEPT. Verified: David, Calibri or Arial at 11 to 12 pt is binding. Frank Ruehl CLM is rejected.
X2-F2 ACCEPT. Python is installed in hour 0. Until then build.ps1 skips missing figure outputs with a warning.
X2-F3 ACCEPT. One Detector Skill with families inside; blocking gates are listed below; byte identity is optional.
X2-F4 ACCEPT. The stress page blocks the first full compile, not the drafting.
X2-F5 MODIFY. Two writers, split as shown in the role mapping, instead of one Writer per chapter.
X2-F6 MODIFY. The body uses four functional colors: navy, amber, red and teal. Slate and Paper are neutrals. Violet is reserved for AI-forecast output as the signature element, shared by the CLS and the Python style.
X2-F7 ACCEPT. Babel versus polyglossia is decided on the stress page in M9 and then frozen.
X2-F8 ACCEPT. Table 11.1 and third-person writing are added to gate G7.

DECISIONS ON X3 - RED TEAM OF E1
X3-F1 MODIFY. Verified: EX02 forbids fixing directly in the text, while BOOK 14.6 allows a single-place fault to be fixed in its sentence.
- Committee rule: every finding gets a locus of CLS, SKILL, FIGURE-SRC or ONE-PLACE.
- A ONE-PLACE fix is made only by re-running the Writer Skill, and it is logged.
- If the fault exposes a missing rule, the Writer Skill is updated first.
- A repeated fault is never fixed in the text.
X3-F2 ACCEPT. A student decision, listed below.
X3-F3 ACCEPT. One page number, see the structure below.
X3-F4 ACCEPT. The work-package count, the 14 weeks, and the radar and scatter charts are BOOK examples, so R; WBS, RACI, Gantt with critical path and milestones are M.
X3-F5 ACCEPT. B14 is measured with pdffonts plus the CLS settings and caption positions.
X3-F6 ACCEPT. The A6 criteria add: the code exactly as MOODLE gives it, separate uploads, no free text, PDF only.
X3-F7 ACCEPT. The BOOK p.34 checklist becomes one M gate, G11.

DISAGREEMENTS BETWEEN THE EXPERTS
D1 Length. 24 body pages is the target, 15 is the hard floor, and up to 30 if time allows. E1 30 to 44 and E3 40 are rejected for this deadline. G7 is amended.
D2 Hebrew font. David CLM for body and Arial bold for headings, both inside Table 11.1. English: Libertinus. Installation is TO-VERIFY with luaotfload-tool, with Windows David as fallback.
D3 Gantt and risk matrix. Python, because MOODLE requires graphs in Python. TikZ is used for the architecture, data flow, WBS tree and funnel.
D4 TO-VERIFY at submission. Zero open TO-VERIFY markers in the PDF. Every unverified claim is removed, or reworded as SYNTHETIC or illustrative with a caption label.
D5 Reproducibility. The gate is the same page count plus the same pdftotext hash on two fresh-clone builds. Byte identity is optional.
D6 Writers. Parallel, per the role mapping.
D7 Iron rule. As in X3-F1.

FINAL COMMITTEE DECISIONS
REPORT FOLDER LAYOUT - adopt E3:
- Folder: report/ with main.tex, sentinel.cls carrying a version and changelog, front/, chapters/ch1 to ch8, references.bib for IEEE via biber, figures/src with py and sentinel_style.py, figures/out, figures/tikz, tests/stress-page.tex, qa/findings, qa/incidents, qa/gates.md.
- Files: PRD.md, PLAN.md, TODO.md, README.md, SKILLS.md, build.ps1, check-repro.ps1.
- A root README.md links to report/.
- Open item O4 is closed this way, subject to the new-repository question below.

CHAPTER STRUCTURE AND PAGE BUDGET - BOOK Part A order:
- ch1 intro: 2 pages
- ch2 problem, objectives and requirements: 3
- ch3 literature: 5
- ch4 market: 4
- ch5 alternatives and architecture: 5
- ch6 work plan: 2.5
- ch7 risks: 1.5
- ch8 summary: 1
Total 24 body pages, plus front matter: summary of 250 to 350 words, 5 to 7 keywords, TOC, figure, table and abbreviation lists.

ROLE-TO-AGENT MAPPING - on B004-style boards with Skills in .claude/skills:
- master: orchestrator and qa-super. Writes no content and issues the gate report.
- poem: Writer of ch1, ch2, ch3 and ch8.
- painter: CLS owner, Fixer for the CLS and FIGURE-SRC loci, Python and TikZ figures, Writer of ch4 to ch7.
- joker: Detector Skill covering qa-BiDi, qa-table, qa-code, qa-img and qa-typeset, plus red team of the painter chapters.
- Red team of the poem chapters: painter.
- Detector and Fixer are never the same agent.
- Board chain per round: detect, then fix, then recheck.
- Every human-found fault gets qa/incidents/INC-nnn.md in the E3 template.

QUALITY GATES
Blocking:
- G1: CLS stress page shows 0 BiDi findings.
- G2 build: 0 error lines, 0 undefined references, overfull boxes under 5pt, biber clean.
- G3 BiDi: 0 defects on the pdftotext check.
- G4 figures: 100 percent have a caption, a reference and an explaining sentence, and regenerate from source; 0 external images.
- G7 content: at least 15 pages with a 24-page target; at least 1 image, 1 table and 1 formula; Table 11.1 met; third person throughout; 0 open TO-VERIFY markers.
- G8: at least one logged red-team round per chapter group.
- G10 repository: every EX02 section 6 file present, SKILLS.md matching, real screenshots in the README.
- G11: the BOOK p.34 checklist.
- G12: at least one incident record, plus logged runs of both the Detector and the Fixer.
Best effort: G5 table width, G6 page-by-page layout, G9 reproducibility hash.

CUT LIST IF TIME RUNS SHORT - first cut first:
1. decorative graphics
2. byte identity
3. qa-infra and qa-cls-version as separate Skills
4. per-page QA record
5. sensitivity plot
6. body from 24 down toward 18 pages, never below 15
7. literature down to 5 or 6 verified papers
8. minimal README visuals
Never cut: everything on the E2 never-cut list, plus Table 11.1, the public-copy ID rule, and two separate uploads.

QUESTIONS ONLY THE STUDENTS CAN ANSWER
Q1 What is the exact deadline hour on Moodle?
Q2 Public repository with ID numbers removed from the PDF, or a private repository shared with the lecturer with the IDs kept?
Q3 MOODLE asks for a new repository for this assignment. Is this existing repository acceptable, or should report/ become the root of a new one?
Q4 Where will Python be installed and run tonight?
Q5 Who downloads the Word report-form template, and when?
Q6 Is David CLM or Windows David available on the build machine?
Q7 Which industry overrun figures can you open and verify tonight?
Q8 What are the supervisor name and the RACI roles?
Q9 Which self-grade will you choose, given the compressed length?
Q10 Which personal design preferences should the CLS reflect for originality?

AGREEMENTS ENDORSED
- E1: tracing and risk ranking.
- E2: late-detection framing, SMART objectives with REQ-IDs, three alternatives with weights fixed first, both risk registers, plan and critical path.
- E3: watchtower identity, locus field, incident template, English labels in matplotlib with Hebrew captions.
- Operator draft: correct in sections A1 to A7. O1, O8 and O9 must be updated as E1 and E2 state.
~~~~

## 2. Operator's independent verification

The operator re-checked the committee's load-bearing claims directly in the source texts
(local, git-ignored extracts of the original PDFs). Result: **no fabricated citation was
found.** Every booklet page the chair and the experts relied on says what they report.

### 2.1 Claims verified as correct
| Claim | Source checked | Verdict |
|---|---|---|
| Table 11.1 is titled "כללי העיצוב המחייבים" (binding design rules): Hebrew font David, Calibri or Arial at 11–12 pt; 1.5 line spacing; justified; 2.5 cm margins + 0.5 cm gutter; italic variables with numbered equations; SI units; figure caption **below**, table caption **above**, numbered by chapter | BOOK p.32–33 | ✅ verified |
| ID numbers and e-mails appear only in the copy given to the supervisor and committee, never in a copy published online | BOOK p.5–6 (box on p.6) | ✅ verified |
| A RACI matrix is **mandatory** ("חובה") for teams of two or more | BOOK §8.2 p.25 | ✅ verified |
| The 7-item pre-submission checklist (summary and keywords; target value and verification for each requirement; flagship paper and one-sentence gap; matrix weights sum to 1.0; preventive action and contingency for each critical risk; every figure and table referenced; two-way references) | BOOK p.34 | ✅ verified |
| "A language model will find papers for you, and will also invent some" – open every source | BOOK p.14 | ✅ verified |
| Part B includes **chapter 19, quality control**, which the operator's source index had omitted (it said 12–18) | BOOK TOC, p.76 | ✅ E3 was right; the index was corrected |
| EX02 §5 attaches the Skills list as mandatory; Table 2 is "recommended"; §4 step 5 names five Skills "especially" | EX02 p.3–4 (page images) | ✅ verified; the C1 X1-F4 reading is sound |
| Fonts on the build computer: Windows `david.ttf`, `davidbd.ttf`, `calibri.ttf`, `arial.ttf` are installed; MiKTeX ships `DavidCLM-Medium.otf` (culmus) | Local file check | ✅ present. `luaotfload-tool --find` did not yet resolve "David CLM" or "Libertinus Serif" by name, so a font-database refresh or an on-demand install is needed in M9 (G1) |

### 2.2 Operator findings on the consolidation
| # | Finding | Severity | Resolution applied in the PRD |
|---|---|---|---|
| OV-1 | **Reproducibility is mandatory but G9 was made best-effort.** EX02 p.5 ("Important!") makes a re-runnable, identical PDF the proof of reproducibility (A1.11, M). C1 D5 already defines a feasible gate (same page count + same `pdftotext` hash on two fresh-clone builds) but then lists G9 under "best effort" | High | G9 is a **blocking** gate with the D5 definition. Byte identity stays optional (cut item 2) |
| OV-2 | **The length target departs from the course.** The committee chose 24 body pages; L04 Table 9 and BOOK §1.2 recommend about 40. This is above the mandatory 15-page floor (EX02 Table 1), so it is compliant. It is a deliberate scope decision under a one-day deadline, and the students should weigh it when choosing the self-grade | Medium | Recorded as a known deviation (PRD §15, decision D-02). Up to 30 pages if time allows |
| OV-3 | **Load imbalance.** painter owns the CLS, the Fixer role, all Python/TikZ figures **and** ch4–ch7 (≈13 pp.). poem writes ≈11 pp. joker only detects. painter is the critical-path bottleneck | Medium | PRD §11: figures are produced from finished chapter text; painter's ch6–ch7 move to poem if the M11 checkpoint shows painter behind. joker never writes, which keeps the Detector independent |
| OV-4 | **QA Skill naming.** C1 folds the QA families into one Detector Skill. Graders will look for the names that EX02 §4 and Table 2 use | Low | Each family is a named section (`qa-BiDi`, `qa-table`, `qa-code`, `qa-img`, `qa-typeset`) with its own run log, and `SKILLS.md` lists every name, mapped to its file |
| OV-5 | **Public-copy privacy (Q2).** The students deferred repository access (prompt 37). The BOOK rule is binding either way | Low | Default: the PDF committed to GitHub carries **no ID numbers**. The students may add them to a separate copy for the lecturer |
| OV-6 | **Topic approval (B13).** EX02 p.2 requires prior approval only for a topic that differs substantially from the listed types. A preliminary report for a proposed system is the form L04 §9.1 prescribes | Low | Treated as not requiring approval; the students remain responsible for confirming this |
| OV-7 | **Stale items in the operator draft** (deadline O1, topic O9), as E1, E2 and C1 state | – | Corrected in `01-requirements-analysis.md` v1.2 |

### 2.3 Answers to the chair's student questions that are already known
| Q | Status |
|---|---|
| Q1 deadline hour | **Unconfirmed.** Due 2026-12-01 (prompt 37); the exact time was not provided. Plan as if it were 08:00 (E2 risk P1) |
| Q2 public or private repository | Deferred by the students (prompt 37): no sharing changes yet. The default from OV-5 applies |
| Q3 new repository | Open. The students asked to push the work to this repository (prompts 33, 37). `report/` is root-ready if they later move it |
| Q4 Python | Open, a blocker for M12. Python is not installed on this computer |
| Q5 Word template | The students have it and will provide it at submission (prompt 37) |
| Q6 fonts | Answered by the operator: Windows David and MiKTeX David CLM are present (§2.1) |
| Q7 verified industry figures | A research task in M11. Until then, only SYNTHETIC or assumption-boxed numbers are used |
| Q8 supervisor and RACI roles | Default: the course lecturer is Accountable; each chapter's Responsible student follows the agent mapping. To be confirmed at M11 |
| Q9 self-grade | The students' decision before submission |
| Q10 personal design preferences | Default: the committee's "watchtower" identity (E3, C1 X2-F6). The students may change it in M9, through the CLS only |

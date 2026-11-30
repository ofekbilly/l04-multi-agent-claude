# Assignment 02: requirements analysis

| Field | Value |
|---|---|
| Milestone | 8 (first milestone of the report-production phase) |
| Author | Operator (development) session. Independent source analysis, written **before** the expert committee convened |
| Status | **v1.2.** v1.1 added the official Moodle instructions (prompt 36). v1.2 resolves O1 and O9 (prompt 37) and corrects the BOOK Part B range. The expert committee reviewed v1.1; its additions (A6.9, B14–B19) and decisions are in [04](04-committee-consolidation.md), [RTM v2](02-requirements-traceability-matrix.md) and the [PRD](../../report/PRD.md), which take precedence |
| Traceability | Every requirement ID here appears in [`02-requirements-traceability-matrix.md`](02-requirements-traceability-matrix.md) |

> **Scope note.** Assignment 02 asks for a *preliminary report* (דוח מכין) that **plans** a project.
> The project itself is never implemented. This document therefore separates
> (A) requirements on **producing the report** (LaTeX, agents, GitHub, submission) from
> (B) requirements on the **report's content**, which describes the proposed project.

## 1. Sources reviewed

The course materials are copyrighted, so they are kept locally and git-ignored. Their text
extracts are in `academic/sources/` (also git-ignored). Citations use the short keys below,
and page numbers are the printed page numbers.

| Key | Document | Pages | Authority |
|---|---|---|---|
| **MOODLE** | Lecturer's Moodle announcement for Assignment 02 (verbatim in [prompt 36](../../prompts/36-moodle-assignment-instructions.md)) | – | **Official.** It states that the definition file holds only the necessary requirements, and that original thinking and design are expected on top of them |
| **EX02** | `BIU26-27-A-ex02-pdf-via-LaTex-print.pdf`, the assignment definition, Dr. Yoram Segal, Nov 2026 | 5 | **Official.** Its text layer is broken, so it was read from the page images and transcribed locally |
| **BOOK** | `preparation-report-book.pdf`, "From Problem to PDF: The Professional Preparatory Report" (02-11-2026). Part A (chs 1–11) covers the content; Part B (chs 12–19, including ch. 19 on quality control) covers production | 97 | Official course material. MOODLE: Part A explains the report and Part B gives the prompts "for inspiration". L04 §9.1: Part A is what the assignment answers |
| **L04** | `l04-summary.pdf`, lesson 4 summary (10-11-2026). Ch. 9 is "Assignment 2: preliminary report"; §11.8 covers team principles; ch. 12 covers budget and lateness | 43 | Course summary. Table 9 is "the requirements as presented in class" |
| **MAC** | `Multi-Agent-With-Claude.pdf` (= L04 ch. 11, cross-session messaging) | 4 | Required reading for Claude Code users (MOODLE) |
| **L03** | `l03-html-summary.pdf`, lesson 3 summary (28-10-2026). Relevant: §6 image vs graphics (token cost), §7.3 critical eye, §7.4 PRD, §7.5 GitHub and README, §8.5–8.6 CLAUDE.md and Skills | 49 | Course summary (background) |
| **SAMPLE** | `report.pdf`, another team's finished preliminary report in a different course with the same lecturer | 61 | **Example only, not a requirement.** It shows how BOOK Part A is applied |
| – | agymesh user manual (HTML) | – | Not applicable: it covers the Antigravity route; we use Claude Code |

**Not available. These items are not invented here; each one is an open item in §7:**
- The exact submission date. MOODLE says "two weeks from the day the assignment was given",
  and the exact date and time "will be published on Moodle".
- The Word template for the submission report form, which MOODLE says is attached to the assignment.
- Any grading rubric. None was published. The only grading statements are listed in §5.

## 2. How the sources relate

1. **MOODLE and EX02 are the binding pair.** MOODLE explicitly says that EX02 lists only the
   necessary minimum.
2. **BOOK Part A is the content specification.** L04 §9.3 calls it the "tender document"
   that the report must answer point by point.
3. **L04 ch. 9 restates the class presentation.** Where it is more demanding than EX02
   (40 pages vs. a 15-page minimum), we treat the higher figure as the **target** and EX02's
   figure as the **floor**.
4. **SAMPLE** is used only to calibrate quality and structure. Nothing is required because
   SAMPLE does it.

## 3. Requirements on producing the report (A)

Classification: **M** = mandatory (an explicit "חובה"/"must", or an unconditional instruction
in MOODLE or EX02); **R** = recommended by the lecturer ("מומלץ", tips, the excellence column);
**D** = our own design decision or a requirement the user set in prompt 33 (to be confirmed
by the committee); **U** = still unconfirmed.

### A1. Document and toolchain
| ID | Requirement | Class | Source |
|---|---|---|---|
| A1.1 | Submit one PDF document produced with LaTeX, compiled with **LuaLaTeX** (via MiKTeX) | M | EX02 §1, §3.1 |
| A1.2 | Minimum length: 15 pages for Hebrew+English mixed text (25 pages for English) | M | EX02 Table 1 |
| A1.3 | Target length: about 40 numbered body pages plus about 4 separately numbered front-matter pages (about 44 in the file) | R | L04 Table 9 ("about 40 pages"); BOOK §1.2, Table 1.1 |
| A1.4 | Content includes images, graphs, summaries, texts and tables | M | EX02 Table 1 |
| A1.5 | At least one image, one table and one mathematical formula | R (excellence column) | EX02 Table 1 |
| A1.6 | Structure: division into chapters, a table of contents, and an **IEEE** bibliography | M | EX02 Table 1; BOOK §11.3, §17.3 |
| A1.7 | Professional footer and banner | R (excellence) | EX02 Table 1 |
| A1.8 | Design through a **custom `.cls`** template, "personally customized" | M | EX02 §1, §3.2, Table 1; L04 §9.1 |
| A1.9 | Full BiDi: correct Hebrew and English on the same page | R in EX02 (excellence), but MOODLE grades "technical accuracy, for example correct Hebrew–English combination". **Treated as M** | EX02 Table 1; MOODLE; BOOK ch. 14 |
| A1.10 | Book-style professional design with heading levels | M | L04 §9.1 ("the product") |
| A1.11 | **Reproducibility:** the submission contains every working file, so that re-running `lualatex` yields an identical PDF | M | EX02 §6 box, §1 |
| A1.12 | Compile sequence `lualatex → biber → lualatex → lualatex` | R (example) | EX02 §7; BOOK §13.4 |
| A1.13 | Start from a minimal compiling project and compile repeatedly | R | EX02 §7 |

### A2. Project structure
| ID | Requirement | Class | Source |
|---|---|---|---|
| A2.1 | A main file `main.tex` and **a separate `.tex` file per chapter** | M | EX02 §3.3; MOODLE; L04 Table 9 |
| A2.2 | The `.cls` template file in the project | M | EX02 §3.3 |
| A2.3 | `PRD.md`, `PLAN.md` and `TODO.md` in the project folder | M | EX02 §3.3, §4 steps 2–4, §6 |
| A2.4 | `README.md` at the **repository** root | M | EX02 §3.3; MOODLE ("חובה") |
| A2.5 | Organized folders (sources, template, figures, Python code) | M | MOODLE ("ותיקיות מסודרות") |
| A2.6 | `.bib` source file(s) | M | EX02 §6 |

### A3. Figures and graphs
| ID | Requirement | Class | Source |
|---|---|---|---|
| A3.1 | **Graphs are generated with Python code** | M | MOODLE; L04 Table 9 |
| A3.2 | No copyrighted internet images | M | MOODLE; L04 Table 9 |
| A3.3 | Prefer code-generated illustrations (TikZ and similar) | R | MOODLE ("העדיפו"); L04 Table 9; L03 §6 |
| A3.4 | Every figure and table is referenced and explained in the text (BOOK's "iron rule") | M (content standard) | BOOK §11.1 |
| A3.5 | The four rules for every figure: a Hebrew caption saying what is shown; a number referenced in the text; legible in print with no overlapping labels; consistent colors with the same meaning throughout | R | BOOK §16.6 |
| A3.6 | The Python source of the graphs is committed | M | MOODLE ("קוד ה-Python") |

### A4. Agents, Skills and quality control
| ID | Requirement | Class | Source |
|---|---|---|---|
| A4.1 | Run a **team of AI agents** that produces the document; first verify that the team works | M | MOODLE; L04 §9.4 |
| A4.2 | Build an expert committee that defines criteria and requirements; **the committee's document is the PRD** | R ("מומלץ") | MOODLE; L04 §9.4 ("not mandatory") |
| A4.3 | Build several agents, each with its own role, **as Skills** | M | MOODLE |
| A4.4 | Assign QA agents: a **Detector** (finds faults) and a **Fixer** (fixes them) | M | MOODLE |
| A4.5 | Run an **automatic "red team" review between the agents** | M | MOODLE; L04 §6, §11.8 |
| A4.6 | For every fault *you* (the students) find, carry out an **incident investigation** with the agent: why it happened, and why it was not detected | M | MOODLE |
| A4.7 | **Iron rule:** never fix a problem directly in the text. Every fix goes through an update of the Skill or the CLS | M | EX02 §4 box, step 7, §7 |
| A4.8 | Use QA Skills, especially `qa-super`, `qa-BiDi`, `qa-table`, `qa-code` and `qa-img` | M (EX02 §4 step 5 is an instruction) | EX02 §4 |
| A4.9 | The full recommended QA set adds `qa-typeset`, `qa-infra` and `qa-cls-version` (EX02 Table 2 is titled "recommended") | R | EX02 Table 2 |
| A4.10 | Check the PDF page by page | R | L04 §9.4 step 4 |
| A4.11 | Write precise instructions for the agents (prompt engineering) that include all the requirements | M | EX02 §1, §4 step 6 |
| A4.12 | Manage resources: suitable models, spread the work, avoid unnecessary rounds | R | MOODLE; L04 §9.2, §12.1 |
| A4.13 | Native Claude Code cross-session messaging (our chosen route) | D (MAC is the route MOODLE prescribes for Claude Code users) | MOODLE; MAC; HANDOFF |

### A5. Documentation and repository
| ID | Requirement | Class | Source |
|---|---|---|---|
| A5.1 | A **dedicated folder** in GitHub with the **prompt files** used to instruct the agents **and the Skill files** that were built ("a substantial part of the grade") | M | MOODLE |
| A5.2 | The list of Skills used, **including the files themselves**, in the repository | M | EX02 §5, §6 |
| A5.3 | A **new repository** for this assignment, not mixed with Assignment 01 | M | MOODLE |
| A5.4 | The repository contains the whole LaTeX project (sources, template, figures, Python code) **and the finished PDF** | M | MOODLE; EX02 §6 |
| A5.5 | A professional README with **screenshots and visuals**: report pages, figures and graphs, **and the agent team in action** | M (the README is "חובה"; the visuals are the instructed content) | MOODLE |
| A5.6 | Save working prompts for future reuse | R | EX02 §7 |

### A6. Submission protocol (from MOODLE; nothing added)
| ID | Requirement | Class |
|---|---|---|
| A6.1 | Submit in pairs. A single submission is allowed only when the number of students is odd; two single submissions instead of a pair each get half the grade | M |
| A6.2 | The repository must be fully accessible to the lecturer (shared with the lecturer's address given on Moodle, **or public**). **A project that is not accessible at the submission time gets a grade of 0** | M |
| A6.3 | **Each student** submits the report-form file on Moodle separately. Relying on the partner's submission is not accepted | M |
| A6.4 | Use the same 8-character group code as in Assignment 01 | M |
| A6.5 | Report form: fill in the attached **Word template** without changing its layout, then save it as **PDF only**, named `xxxxxxxx-ex02.pdf` (the group code). A Word file costs **30 points** | M |
| A6.6 | Choose a **recommended self-grade**. A grade of 100 triggers the strictest LLM-based check, and a moderate grade gets a more lenient check | M (the value is the students' decision) |
| A6.7 | Deadline: two weeks from the day the assignment was given, with the exact date and time on Moodle. Late submission costs **5 points per 24 hours** | M (the date is unknown) |
| A6.8 | Justified-delay approvals only from the official university bodies. No medical or personal documents | M (procedural) |

### A7. Originality and voice
| ID | Requirement | Class | Source |
|---|---|---|---|
| A7.1 | Original design, visualization, colors and structure that differ from other groups. Do not accept the model's default | M (MOODLE grades it: "original thinking is measured by your difference from the other groups") | MOODLE; L04 Table 9 |
| A7.2 | Critical thinking, innovation, originality and a personal voice beyond the threshold requirements | M as an expectation, with no defined measure | MOODLE |
| A7.3 | "Think big": the preliminary report may be ambitious (a company, not a product) | R | L04 §9.5 |

## 4. Requirements on the report's content (B): the proposed project
These come from BOOK Part A. They apply to whatever topic is chosen.

| ID | Requirement | Class | Source |
|---|---|---|---|
| B0 | The report is a **contract** between executor and client. It states what will be done, how, what can go wrong, and the expected problems | M (definition) | L04 §9.1; BOOK §1.1 |
| B1 | Front matter: title page (no page number; Hebrew and English titles; authors in both languages; affiliation; date; copyright), executive summary with keywords beside it, table of contents, lists of figures, tables and abbreviations | M | BOOK ch. 2, §12.2 |
| B2 | Ch. 1, introduction and background: from the macro trend to the applied context and motivation, plus the report's structure (about 3 pp.) | M | BOOK ch. 3, Table 1.1 |
| B3 | Ch. 2, problem, research question and objectives: quantitative problem statement, research question vs. design objectives, requirements specification and constraints (about 4 pp.) | M | BOOK ch. 4 |
| B4 | Ch. 3, literature review and flagship paper: a thematic, critical review of peer-reviewed sources, the choice and analysis of a flagship paper, and the **knowledge gap** (about 9 pp.) | M | BOOK ch. 5 |
| B5 | Ch. 4, market research: TAM/SAM/SOM market layers, a technical (not marketing) product survey, and two graphs that tell the story (about 6 pp.) | M | BOOK ch. 6 |
| B6 | Ch. 5, design alternatives: 2–3 fundamentally different alternatives, a weighted decision matrix, the system architecture and the innovation (about 8 pp.) | M | BOOK ch. 7 |
| B7 | Ch. 6, work plan: WBS, RACI and a Gantt chart with milestones (about 4 pp.) | M | BOOK ch. 8 |
| B8 | Ch. 7, risks: failures, probability × severity ("double quantification"), a risk matrix and a mitigation plan (about 2 pp.) | M | BOOK ch. 9 |
| B9 | Ch. 8, summary: findings, readiness and immediate next steps (about 1 p.) | M | BOOK ch. 10 |
| B10 | Writing style: third person only; professional, measured, fact-based; on first use, a Hebrew technical term is followed by the foreign term in parentheses | M | BOOK §11.2 |
| B11 | Two-way consistent references (every citation is listed, every listed source is cited), verified with the three-step source check | M | BOOK §11.3, §17.3 |
| B12 | Measurable commitments: whatever the report promises (for example a type of graph or a metric) becomes binding | M (definition) | L04 §9.1; BOOK §1.1 |
| B13 | The topic is chosen by the students; an applied topic is recommended. **A topic that differs substantially from the listed types needs the lecturer's approval in advance** | M (approval rule) / R (applied topic) | EX02 §2 box; L04 §9.1 |

## 5. Grading information (only what is stated)
- "A substantial part of the grade" is the ability to conduct a correct engineering dialogue with the agents, evidenced by the prompts folder (MOODLE).
- Original thinking is measured by difference from other groups, with emphasis on design, creation, structure and technical accuracy, including correct Hebrew–English typesetting (MOODLE).
- Fixed deductions and outcomes: an inaccessible repository gets **0**; a Word report form costs **−30**; lateness costs **−5 per 24 hours**; a single submission instead of a pair gets **half** the grade (MOODLE).
- The self-grade sets how strict the LLM-based check is (MOODLE).
- **No rubric or point breakdown has been published. None is assumed.**

## 6. Changes after the cross-check, and conflicts resolved
1. **Length.** EX02 sets a 15-page minimum and L04 and BOOK say about 40. Both are kept: 15 pages is the floor (A1.2) and 40 is the target (A1.3).
2. **Detector, Fixer, red team and incident investigation.** Before prompt 36 these were labelled as user-set (D). **MOODLE makes them mandatory** (A4.4–A4.6).
3. **Committee and PRD.** The committee is recommended (A4.2), but a `PRD.md` file is **mandatory** (A2.3). Our committee will produce it.
4. **BiDi.** EX02 lists it under excellence, but MOODLE names Hebrew–English correctness as a grading emphasis, so it is treated as mandatory (A1.9).
5. **QA Skills.** EX02 §4 instructs their use and Table 2 is titled "recommended". The five named in §4 are mandatory (A4.8); the other three are recommended (A4.9).
6. **Prompts folder.** The existing `prompts/` folder already meets A5.1 for the infrastructure phase. The report phase must also add the report Skills' files (A5.1, A5.2).

## 7. Open items and risks to decide (no assumptions made)
| # | Item | Why it matters | Owner |
|---|---|---|---|
| O1 | **Resolved (prompt 37):** the deadline is 2026-12-01; the exact time is **unconfirmed** | Plan as if it were 08:00 (PRD risk P1) | Students |
| O2 | **Repository access.** `ofekbilly/l04-multi-agent-claude` is **private** | Without access at the deadline the grade is 0 (A6.2). Add the lecturer as a collaborator or make the repository public. This is an outward-facing action that only the students may take | Students |
| O3 | **"New repository" (A5.3).** This repository was created for this course's L04 work, not for Assignment 01 | It appears to comply. Confirm that the infrastructure and the report belong in one repository, and that its name is acceptable | Students |
| O4 | **Report folder layout.** EX02 wants `main.tex`, the `.cls`, `PRD.md`, `PLAN.md` and `TODO.md` "in the project folder" and `README.md` at the root | Options: a `report/` subfolder with the MD files, or everything at the repository root. To be decided by the committee | Committee → students |
| O5 | **Word template for the report form** is not in our materials | Needed for A6.5 | Students (download from Moodle) |
| O6 | **Group code.** Assignment 01's local form uses an 8-character code | Confirm the same code for `xxxxxxxx-ex02.pdf` | Students |
| O7 | **Self-grade value** (A6.6) | A strategic choice that only the students can make | Students |
| O8 | **Python is not installed on this computer** (only the Microsoft Store stub). MiKTeX with LuaLaTeX and latexmk is installed | A3.1 needs Python for the graphs. Install it, or generate the graphs on the partner's computer | Students / milestone 9 |
| O9 | **Resolved (prompt 37):** the topic is Project Sentinel | A preliminary report for a proposed system is the prescribed form, so no prior approval is assumed (OV-6) | Students |
| O10 | **Grading rubric** | Not published. Do not assume one | – |

# 39 - Milestone 9 specification: professional academic agent team and LaTeX publication foundation

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T16:43:49Z |
| Milestone | 9 |
| Source | Development (operator) session on the first computer, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
Continue our Assignment 02 project, Project Sentinel.

This is milestone 9 of 14.

Milestone 8 was completed and pushed in commit 2cd8f5e. The PRD, expert committee reports, requirements analysis, traceability matrix and production plan are complete. All 204 automated infrastructure tests passed.

First, inspect the current Git status, safely synchronize with origin/main if necessary, and read the approved PRD, production plan, requirements analysis, traceability matrix, committee findings, HANDOFF.md and relevant official course materials.

The submission deadline is tomorrow, December 1, 2026. Prioritize academic production and avoid unnecessary infrastructure engineering.

## Phase A — Professional academic agent team

The original agent names, painter, poem and joker, were appropriate for the lecturer's introductory demonstration but are no longer appropriate for Project Sentinel.

Create a professional academic production team with these identities:

- Director: orchestration, project management, requirements enforcement and final acceptance.
- Writer: academic research, chapter planning and content production.
- Publisher: LaTeX architecture, typography, visual identity, figures and publication quality.
- Detector: independent detection of factual, technical, structural and visual defects.
- Fixer: correction of verified defects through the appropriate Skills or document class.
- Red Team: independent critical review of assumptions, claims, methodology and overall quality.

Implement these responsibilities as dedicated, reusable Claude Code Skills.

Adapt the existing launcher and orchestration infrastructure to support the professional agent identities with minimal changes. Preserve the original creative demonstration, historical evidence and existing regression tests.

Prefer independent CLI sessions with native ListAgents and SendMessage. If running six simultaneous sessions would cause unnecessary resource pressure, use a documented smaller team configuration with distinct Detector and Fixer responsibilities and independently assigned review tasks.

Do not merely rename the old creative agents while leaving their old instructions active.

Verify that:

- Each academic agent loads the correct role instructions.
- Academic agent names are meaningful and recognizable.
- The Director can delegate tasks through the shared board.
- Detector and Fixer have clearly separated responsibilities.
- Red Team reviews independently rather than merely approving the Writer's work.
- All document modifications follow the lecturer's Skill-based correction requirements.
- Original demonstration workflows remain available and do not interfere with academic production.

If agent relaunching requires external PowerShell, give me one exact command and minimize the necessary manual steps.

## Phase B — Academic Skills and quality-control workflow

Review the official course materials for the required and recommended QA Skills, including the recommended eight-Skill set.

Implement the mandatory Skills and any recommended Skills that can materially improve the report without excessive complexity.

Create a practical automated quality-control workflow:

1. Writer produces content through the appropriate Skill.
2. Detector identifies defects and records actionable findings.
3. Red Team independently challenges the content and assumptions.
4. Fixer corrects verified findings through Skills or the CLS, as required by the lecturer.
5. Detector verifies that the corrections resolved the original defects.
6. Director decides whether the quality gate passes.

Establish a structured defect and incident register that records:

- Finding identifier.
- Severity.
- Affected file or requirement.
- Evidence.
- Root cause.
- Why previous checks failed to detect the problem.
- Corrective action.
- Preventive action.
- Verification result.

Do not invent defects or incident investigations. Record actual findings as they occur.

## Phase C — LaTeX project foundation

Create the academic report project using the approved PRD and official booklet.

Implement:

- A modular `report/` directory.
- A main LaTeX source file.
- Separate `.tex` files for individual chapters.
- A custom `.cls` document class.
- IEEE bibliography infrastructure.
- Organized directories for figures, Python graphs, tables and supporting assets.
- PRD.md, PLAN.md and TODO.md in the required locations.
- A reproducible LuaLaTeX build process using the installed MiKTeX environment.
- A deterministic build script with clear error reporting.

Read and follow the official booklet's binding requirements for fonts, margins, spacing, headings, page structure and bilingual typography. These requirements take precedence over arbitrary design preferences.

Avoid duplicating planning documents unnecessarily. Preserve their history and ensure all existing links remain correct.

## Phase D — Original visual identity

Develop a distinctive professional visual identity for Project Sentinel.

Our design direction is an enterprise technology intelligence report:

- Deep navy as the primary color.
- Teal accents for system intelligence, monitoring and technology.
- Restrained amber accents for risks and warnings.
- Clean editorial typography.
- Generous but academically appropriate whitespace.
- Consistent chapter openings, headings, tables and figure captions.
- Professional original diagrams and visualizations.
- Correct Hebrew right-to-left layout and English left-to-right terminology.

The result should resemble a professionally published technology management report rather than a generic AI-generated academic document.

Respect all mandatory formatting requirements from the lecturer.

Create a typography and layout test document demonstrating:

- Hebrew paragraphs.
- Mixed Hebrew-English sentences.
- English technical terminology.
- Numbers and currency.
- Tables.
- Citations and bibliography.
- Mathematical notation.
- Chapter headings.
- Figure captions.
- An original code-generated sample diagram.

Compile it and inspect every generated page visually.

Fix any typography, overflow, encoding or layout defects through the appropriate Skill or CLS.

## Phase E — Python and reproducibility

Python is required for graph generation.

Check whether a usable Python installation is available, including the Windows Python launcher.

If Python is genuinely missing, attempt a standard user-level installation from an official distribution using an appropriate package manager, requesting approval only when required.

Do not make unnecessary system-wide changes.

Create a minimal, reproducible graph-generation environment and a sample Python-generated figure.

Clearly label any synthetic sample data.

Verify that the LaTeX build can incorporate generated figures correctly.

## Phase F — Page budget and production efficiency

Revise the previous 24-page production target.

Our preferred target is 35–40 meaningful pages, closer to the lecturer's recommendation. This is a quality target, not a reason to artificially inflate the document.

Maintain the mandatory minimum of 15 pages. If available time genuinely prevents reaching the preferred target, prioritize a complete, rigorous and coherent report over padding.

Prepare a realistic chapter-level production schedule that supports parallel agent work in the following milestones.

Do not write the complete academic report yet, but make the report architecture ready for immediate content production.

## Phase G — Verification, documentation and GitHub

- Run a real academic agent coordination test.
- Verify the Detector → Fixer → verification workflow using a genuine defect if one is found.
- Compile the LaTeX test document.
- Inspect all test pages visually.
- Run existing infrastructure regression tests.
- Preserve genuine screenshots of the professional agents and compiled test pages.
- Update the README, HANDOFF, PRD, PLAN, TODO and requirements traceability matrix as appropriate.
- Save this entire prompt verbatim in prompts/, continuing after prompt 38.
- Preserve subsequent user instructions and genuine agent communications.
- Update the prompt index and Skill references.
- Do not commit private local session transcripts, credentials, personal paths or copyrighted course materials.
- Commit the completed milestone with the message: "Establish professional academic agent team and LaTeX publication foundation".
- Push to origin/main normally and verify synchronization.

At the end, report:

- Professional agent identities and responsibilities.
- Skills created and their locations.
- Quality-control workflow.
- LaTeX project structure.
- Python availability.
- Actual compilation and visual inspection results.
- Genuine agent coordination test results.
- Regression test results.
- Updated page budget.
- Prompt documentation status.
- Git commit hash and push status.
- Remaining blockers.

Execute autonomously. Ask me only when genuinely necessary. Do not begin full chapter production until this foundation is verified.
~~~~

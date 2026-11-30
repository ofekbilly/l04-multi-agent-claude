# 33 - Milestone 8 specification: synchronize, analyze the assignment, convene an expert committee, PRD

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T15:33:35Z |
| Milestone | 8 |
| Source | Development (operator) session on the first computer, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
You are resuming our collaborative academic project after my partner completed milestones 5–7 on a different Windows computer.

Repository: https://github.com/ofekbilly/l04-multi-agent-claude

Expected latest infrastructure commit: b1bfde8.

This is milestone 8 of 14, and the first milestone of the actual academic report production phase.

**Phase A — Synchronize and restore the development environment**

1. Locate the existing local repository on this computer.
2. Inspect the working tree, current branch, remote configuration, and authentication status.
3. Fetch and safely pull the latest changes from origin/main. Prefer a fast-forward-only pull. Do not overwrite uncommitted work or force-reset the repository.
4. Verify that commit b1bfde8 is present and that the local repository is synchronized with GitHub.
5. Review all changes introduced by my partner during milestones 5–7.
6. Read HANDOFF.md, README.md, all CLAUDE.md files, existing Skills, implementation reports, automated tests, and the chronological prompt history.
7. Verify that Git commits use the current collaborator's identity rather than my partner's identity.
8. Run the existing regression tests and verify local compatibility.
9. Restore the independent Claude Code agent environment using the existing launcher. Check whether existing sessions are stale and restart them safely if necessary.
10. Continue operating as the development operator, distinct from the actual master agent.
11. Verify native cross-session connectivity using the existing mesh-check skill.

Do not rebuild infrastructure that already works. All seven infrastructure milestones are complete. The last reported automated test result was 203/203.

**Phase B — Understand the academic assignment**

We are now beginning Assignment 02 itself, not another infrastructure demonstration.

Locate and carefully read all available official course materials relevant to Assignment 02, including:

- The official assignment definition.
- The lecturer's Moodle instructions.
- The preliminary-report handbook, including parts A and B.
- Relevant L03 and L04 lesson summaries.
- Multi-Agent-With-Claude.pdf.
- Any official submission template or grading instructions.

Some course materials may be stored locally and intentionally excluded from Git because of copyright.

Do not assume that all required materials are present. Identify missing documents and ask me for them in one consolidated request if their absence prevents accurate requirements analysis.

The known assignment requirements include:

- Production of a professional academic preliminary project report, approximately 40 pages according to the course summary.
- A modular LaTeX project with a main file and separate chapter files.
- A custom CLS document class.
- Original visual design and correct Hebrew-English typography.
- Python-generated graphs and preferably code-generated illustrations.
- An expert committee defining the report requirements and PRD.
- Specialized AI agents implemented as Skills.
- Dedicated Detector and Fixer roles.
- Automated Red Team review between agents.
- Root-cause investigations for discovered defects.
- Complete documentation of actual user prompts and Skills.
- A professional GitHub README containing genuine visual evidence.
- A completed PDF and all necessary LaTeX source files.

Distinguish mandatory requirements, lecturer recommendations, our own design decisions, and requirements that still need confirmation from the official materials.

**Phase C — Convene a real expert committee**

Use the existing independent Claude Code sessions, native messaging, and shared task board to convene a temporary expert committee.

Assign distinct responsibilities:

- Academic requirements expert: analyze the official assignment and construct a requirements checklist.
- Project planning expert: define what a professional preliminary report should contain, including scope, objectives, methodology, feasibility, risks, and measurable success criteria.
- Publication and quality expert: define standards for LaTeX architecture, visual originality, bilingual typography, illustrations, validation, and quality assurance.
- Master: coordinate the committee, challenge recommendations, resolve disagreements, and consolidate findings.
- Operator: independently verify the committee's recommendations against the original course materials.

The existing specialist sessions may temporarily adopt these review responsibilities through explicit instructions and board tasks. Do not unnecessarily redesign the infrastructure yet.

Each expert must work independently and provide evidence-based recommendations. The committee must critically review its own proposed requirements before finalizing them.

**Phase D — Project topic and PRD**

Determine whether an academic project topic has already been explicitly selected and documented.

If no topic has been selected:

- Propose three distinctive, feasible, technically interesting project topics suitable for a professional preliminary report.
- Evaluate them against academic suitability, originality, available research, visual potential, and report complexity.
- Provide a justified recommendation.
- Ask me to select or approve a topic before treating it as our final decision.

Do not invent a previous decision or silently choose a final project topic on our behalf.

Based on the selected topic and the committee's findings, create a professional PRD containing:

- Project vision and purpose.
- Problem definition.
- Intended audience and stakeholders.
- Project objectives.
- Scope and exclusions.
- Proposed report structure and chapter responsibilities.
- Mandatory academic requirements.
- Content and research standards.
- Technical LaTeX requirements.
- Visual and typography requirements.
- Graph and illustration requirements.
- Agent responsibilities and collaboration workflow.
- Detector, Fixer, and Red Team responsibilities.
- Quality gates and measurable acceptance criteria.
- Risk register.
- Requirements traceability matrix.
- Definition of done.
- Remaining decisions and open questions.

Clearly distinguish the requirements of the proposed project from the requirements of producing its preliminary report.

Remember that Assignment 02 requires planning and documenting the proposed project, not actually implementing the proposed project itself.

If topic approval or missing course materials prevent completing a topic-specific PRD, finish the independent committee analysis and generic requirements first. Save a clearly labelled draft PRD and identify exactly what remains unresolved.

**Phase E — Documentation and deliverables**

Create an organized academic planning directory, preferably `academic/planning/`, containing:

- The assignment requirements analysis.
- Independent expert committee reports.
- Committee consolidation and critical review.
- Topic evaluation, if applicable.
- The PRD or clearly labelled draft PRD.
- A requirements traceability matrix.
- A phased production plan for milestones 9–14.

Document genuine agent participation using the existing evidence conventions.

Update README.md and HANDOFF.md to reflect the transition from infrastructure development to academic report production.

Do not begin writing the full report, implementing the LaTeX template, or creating permanent academic agent Skills yet. These belong to subsequent milestones.

**Phase F — Prompt documentation and GitHub**

- Save this entire user prompt verbatim in the existing prompts/ directory, starting at the next available number after 32.
- Save subsequent user instructions and relevant agent communication using the established chronological documentation format.
- Update the prompt index and Skill references.
- Preserve all previous infrastructure work and historical evidence.
- Do not commit copyrighted course materials, private session transcripts, credentials, personal paths, or authentication information.
- Review all changes for accuracy and consistency.
- Create a meaningful Git commit with the message: "Define academic report requirements through expert committee and PRD".
- Push to origin/main normally, without force-pushing.
- Verify synchronization with GitHub.

**General constraints**

- Minimize human intervention.
- Use actual independent Claude Code sessions for the expert committee.
- Use the infrastructure we have already built instead of developing another orchestration system.
- Do not fabricate source references, committee discussions, prompts, decisions, or test results.
- Do not silently substitute assumptions for missing assignment requirements.
- Do not bypass security permissions.
- Avoid unnecessary token consumption and overengineering.
- Ask me only when a genuinely necessary decision or missing source requires my involvement.

At the end, report:

- Git synchronization and local environment status.
- Changes received from milestones 5–7.
- Regression and connectivity test results.
- Course materials reviewed and any missing materials.
- Independent committee findings.
- Mandatory versus recommended academic requirements.
- Proposed topics or the confirmed existing topic.
- PRD status.
- Files created or modified.
- Open decisions and blockers.
- Prompt documentation status.
- Git commit hash and push status.

Execute this milestone autonomously. Stop after completing milestone 8, or at a clearly documented decision gate if human approval is genuinely required.
~~~~

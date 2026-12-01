# 45 - Milestone 12: complete the core academic report (ch5, ch6, ch7)

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-12-01T10:58:59Z (approximate; saved during the session) |
| Milestone | 12 |
| Source | Development (operator) session on the second computer, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
# Milestone 12 — Complete the core academic report

Continue Project Sentinel from milestone 11, commit 692f023.

The submission deadline is TODAY, December 1, 2026. Token consumption and time are now critical constraints.

Use the existing academic team, Skills, task board, PRD, PLAN, TODO and HANDOFF. Do not redesign the infrastructure or repeat previous milestones.

## 1. Resource constraints

- Reuse the six running agents.
- Read only relevant sections of existing documentation.
- Use concise agent messages referencing files rather than copying their contents.
- Use one production board with the minimum necessary tasks.
- Parallelize writing, figure generation and independent verification.
- Use lighter models for routine checks where supported.
- Do not run additional committee rounds or mesh checks unless communication actually fails.
- Do not test or further develop the new -Resume feature now.
- Do not repeat infrastructure regression tests unless infrastructure code changes.
- Avoid repeated full-document builds. Coordinate shared build output and prevent concurrent build collisions.
- Limit QA iterations to substantive findings and mandatory requirements.
- Never compromise factual accuracy or fabricate evidence to save tokens.

## 2. Produce chapters 5–7

Follow the existing chapter skeletons, PRD and official booklet, especially chapters 7–9.

### Chapter 5 — Alternatives, architecture and innovation

Produce approximately 6–8 meaningful pages covering:

- Three genuinely different alternatives: classical predictive ML, a single-LLM copilot, and a multi-agent system with independent critique and human approval.
- Advantages, disadvantages and constraints of each.
- Decision criteria derived from chapter 2 requirements.
- Weights established and recorded before scoring, summing to 1.0.
- Justified scores on a 1–5 scale, weighted decision matrix and correctly calculated totals.
- Sensitivity analysis with normalized weights and explicit conditions under which the preferred alternative changes.
- Proposed architecture and data-flow diagrams.
- Agent responsibilities, data sources, forecasting components, security, uncertainty, validation and human approval gates.
- A concrete illustrative end-to-end use case.
- Intended contribution and limitations.

Do not manipulate the decision matrix to guarantee that the multi-agent alternative wins. Treat design scores as engineering judgments, not measured results.

Distinguish predictive numerical models from LLM-generated reasoning. Do not assume that language models can reliably forecast project outcomes.

### Chapter 6 — Implementation work plan

Produce approximately 3–4 meaningful pages covering:

- Hierarchical WBS with five work packages, subtasks and defined deliverables.
- A RACI matrix assigning responsibilities between the two students, including the supervisor as the approving authority, following booklet section 8.2.
- Use Student A and Student B as proposed responsibility labels if confirmed personal assignments are unavailable. Do not invent actual past contributions.
- A realistic implementation-semester schedule.
- Task durations, dependencies, milestones and a mathematically valid critical path.
- A Python-generated Gantt chart consistent with the underlying schedule.
- Validation and acceptance activities tied to chapter 2 objectives.

This is the proposed implementation plan for Project Sentinel, not the schedule for producing the current report.

### Chapter 7 — Risk management

Produce approximately 2 meaningful pages covering:

- The proposed project's risk register, based on PRD section 16A.
- Defined probability and impact scales from 1 to 5.
- Correct risk scores R = P × I.
- Risk owners, mitigation, contingency and residual risk.
- Explicit mitigation and contingency plans for every risk with R ≥ 12.
- A Python-generated risk heat matrix.
- Risks involving data quality, hallucinations, forecasting reliability, automation bias, privacy, integration, cost and adoption.

Treat risk scores as preliminary design estimates, not empirical measurements.

## 3. Figures and numerical consistency

The Publisher should work in parallel using existing Skills and the approved visual identity.

Produce the substantive planned visuals: weighted decision scores, architecture and data flow, WBS, Gantt and risk heat matrix. Include a sensitivity plot if economical.

Use shared structured data for calculations, tables and graphs. Verify arithmetic programmatically.

All original figures must be referenced and explained in the report. Clearly label assumptions and synthetic data.

Avoid decorative figures that do not add information.

## 4. Close outstanding verification gaps

In parallel, review the carried TO-VERIFY items from milestone 11.

Prioritize claims actually appearing in the report.

Verify them using authoritative sources, qualify them as explicit assumptions or limitations, or remove unsupported nonessential claims. Do not merely delete the TO-VERIFY labels while retaining unsupported assertions.

Reuse existing verified sources wherever appropriate. Do not expand the literature review unnecessarily.

Check the reported page-23 layout issue during the next build. Fix it only if it constitutes a meaningful defect.

## 5. Efficient independent QA

Run one substantive Detector and Red Team review of chapters 5–7, followed by Fixer corrections and targeted Detector verification.

Focus on:

- Correct calculations and sensitivity analysis.
- Genuine alternative comparison.
- Architecture consistency with requirements.
- WBS, student RACI, dependencies and critical path.
- Risk scores and residual risks.
- Source integrity.
- Cross-chapter consistency.
- Mandatory academic and typography requirements.

Use the existing Skills and CLS correction rules. Record genuine findings and their root causes. Do not invent incidents.

## 6. Early completion insurance

Once chapters 5–7 are drafted, if the Writer has capacity while QA is running, also draft chapter 8, the 250–350-word executive summary, 5–7 keywords and abbreviations.

This is an early M13 draft to ensure that a nearly complete document exists before another potential usage-limit interruption. Do not run a separate QA board for these drafts yet.

Do not invent author names or student identification numbers.

## 7. Checkpoint and push

Compile the report, inspect the new pages and verify applicable quality gates.

Save a clearly labelled M12 intermediate PDF.

Update the RTM, TODO, HANDOFF, README and relevant findings. Keep the milestone documentation concise.

Save this exact prompt as prompt 45 and preserve genuine agent communication evidence using the established conventions.

Commit and push all completed work to origin/main. Verify synchronization. Preserve partial progress with a checkpoint commit if a usage limit approaches.

Do not change repository visibility or commit private settings, credentials, transcripts or copyrighted course materials.

Return a concise summary: chapters and pages completed, figures, numerical checks, QA results, remaining blockers, and commit hash.

Stop at the M12 checkpoint. Do not start full M13 QA or M14 publication.

Execute autonomously. Ask me only when genuinely necessary.
~~~~

# 46 - Milestone 13: partner takeover, final integration and academic QA

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-12-01T13:34:32Z (approximate; saved during the session) |
| Milestone | 13 |
| Source | Development (operator) session on the first computer, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
# Project Sentinel — Partner takeover and milestone 13: final integration and academic QA

You are taking over from my partner's computer and Claude account.

Repository: https://github.com/ofekbilly/l04-multi-agent-claude

Milestone 12 is complete and pushed as f80c705. The submission deadline is TODAY, December 1, 2026.

The report is substantially complete. Time and token consumption are critical constraints. Focus on finishing and validating the existing work, not expanding the project.

## 1. Pull and restore the project

- Inspect local Git status, branch and remote.
- Safely pull the latest origin/main, preferably using a fast-forward-only pull.
- Preserve legitimate local changes and actual collaborator Git identities.
- Verify synchronization. Do not use destructive resets or force-push.
- Read the latest HANDOFF.md, report/TODO.md, relevant PRD acceptance criteria, requirements traceability matrix and docs/chapter-wave-3-report.md.
- Understand the changes since your last local milestone through a concise Git diff summary and relevant changed files. Do not reread the entire repository or historical transcripts.

Current baseline:

- Board B009 completed 22/22 tasks.
- Chapters 1–7 completed and reviewed.
- Chapter 8, executive summary, keywords and abbreviations drafted.
- Intermediate PDF: report/intermediate/Project-Sentinel-M12-intermediate.pdf.
- Report builds at 53 pages using sentinel.cls v0.12.
- Findings F-078 through F-089 are verified.
- G2, G3, G4 and applicable G11 items passed.
- Three unresolved TO-VERIFY markers remain.

Verify these against the actual pulled state.

## 2. Restore the academic team locally

Reuse compatible academic sessions if genuinely active.

Check the necessary local permissions, Python environment, MiKTeX and course materials. Reuse existing installations and configuration where possible.

If the six academic agents need launching, inspect the current launcher and provide me with one exact command using my local project path.

The launcher now supports:

`.\Start-Agents.ps1 -Team academic -Resume`

Use Resume only when suitable local session history exists. Otherwise launch fresh academic sessions.

Do not assume my partner's sessions are transferable between computers. Do not launch duplicate agents.

The launcher must run from an external PowerShell window if required by the existing communication architecture.

Once the team is available, continue autonomously through the Director and shared task board.

Do not spend time further developing or separately testing Resume.

## 3. Finish chapter 8 and front matter

Review and finalize the existing drafts rather than rewriting them from scratch:

- Chapter 8: findings, readiness for implementation, limitations and three immediate actions.
- Executive summary: 250–350 words, following the booklet's required structure.
- Keywords: 5–7 appropriate technical terms.
- Abbreviations: alphabetical, accurate and consistent with the report.

Verify consistency with the final objectives, requirements, decision matrix, sensitivity analysis, architecture, work plan and risk register.

An independent review of the milestone 12 ZIP identified a specific issue: the executive summary reintroduces the unsupported claim that organizations detect deviations "לרוב מאוחר מדי". This contradicts the earlier F-046 correction and PRD v1.2 decision.

Check this finding, correct it through the appropriate Skill and investigate why the earlier preventive rule did not catch the recurrence.

Do not claim this was a human-discovered fault: it was identified during an external AI-assisted review.

Preserve the distinction between proposed system capabilities, design judgments, verified research and actual empirical results.

The proposed Project Sentinel system has not been implemented or empirically validated.

## 4. Resolve known submission blockers

### Three TO-VERIFY markers

The external review located them in:

- `report/chapters/ch5-alternatives.tex`, around line 306: forecasting abstention threshold and uncertainty acceptance test.
- `report/chapters/ch7-risks.tex`, around lines 65–67: unsupported probability estimates for GOV-08, MOD-16 and APR-18.
- The same chapter 7 paragraph: availability of a backup partner for PRT-15.

Resolve them honestly.

For unknown future thresholds, define a concrete validation activity and acceptance procedure tied to the requirements and work plan.

For unverified risk probabilities, explicitly classify them as preliminary design estimates requiring validation.

Do not invent regulatory conclusions, partner commitments or empirical thresholds.

Zero unresolved TO-VERIFY markers may remain in the submitted report.

### Title page

`report/front/metadata.tex` still contains TO-FILL placeholders for Hebrew and English author names.

Request the actual names from me in one concise message if they are not already confirmed. Do not invent them or derive legal names from GitHub usernames.

Continue other work while awaiting this information.

Do not include student identification numbers in the repository PDF.

### Documentation consistency

The external review also found:

- Stale 24-page targets in PRD section 15 despite the approved revised page budget.
- Outdated partial statuses in the requirements traceability matrix.

Reconcile these with the actual approved decisions and current evidence. Preserve the historical decisions and do not retroactively change acceptance criteria to conceal a failure.

## 5. One full independent QA round

Use one new production board and the existing qa-super Skill.

Run all required QA families in their established order.

The Detector and Red Team must independently review the integrated report, followed by Fixer corrections and targeted Detector verification.

Focus on:

- Academic accuracy and consistency across chapters.
- Unsupported or overstated claims.
- Citation integrity and bibliography consistency.
- Correctly labelled synthetic data and design assumptions.
- Decision-matrix calculations and sensitivity conclusions.
- WBS, RACI, Gantt and critical-path consistency.
- Risk scores, mitigations and residual risks.
- Hebrew-English typography, headings, tables, figures and captions.
- Table of contents, figure and table lists, numbering and PDF navigation.
- The official booklet's seven-item checklist on page 34.
- Compliance with the assignment and binding formatting requirements.

Reuse previously verified evidence when the relevant content has not changed. Do not repeat the entire research process.

Check the WBS table placement on PDF p.42. Fix only if it is a genuine readability or publication-quality defect.

The document already exceeds the original page target. Do not add filler or undertake extensive shortening merely to meet an approximate recommendation.

Record actual findings, root causes, corrective actions, preventive actions and verification results using the existing workflow.

## 6. Incident investigation and final gates

Evaluate G7, G8, G11 and G12 honestly and record evidence in report/qa/gates.md.

The assignment requires incident investigations for faults actually discovered by the students. The current PRD also defines G12 as requiring at least one incident record.

If a student genuinely identifies a fault during their review, document it through the existing incident procedure, including why the relevant Skill missed it and how recurrence is prevented.

Do not invent a human-discovered incident, misattribute an AI finding to a student, or silently weaken G12.

If genuine human input is still required, report that dependency explicitly and continue everything else.

Do not mark an unfulfilled gate as passed.

## 7. Compile and preserve a submission candidate

Compile the integrated report using the established LuaLaTeX process.

Inspect every final page at least once using the existing rendering and QA tools. After fixes, recheck affected pages and relevant regressions rather than repeating unnecessary full visual reviews.

Verify:

- Clean compilation.
- No undefined references or citations.
- No missing glyphs or blocking overflows.
- All eight chapters complete.
- Front matter complete, except explicitly reported human-input dependencies.
- No unresolved submission-blocking content placeholders.
- All required figures, tables, formulas and references.

Save a clearly identified M13 submission-candidate PDF.

Preserve a usable checkpoint before another possible usage-limit interruption. Do not represent an unapproved candidate as the final submission.

## 8. Resource constraints

- Use existing Skills, agents and infrastructure.
- Use concise file-based instructions.
- Use lighter models for routine checks where supported.
- One substantive QA round, followed by targeted verification.
- Additional iterations only for genuine blocking defects.
- No new committee rounds, mesh tests or infrastructure development.
- No full infrastructure regression suite unless infrastructure code changes.
- No redundant builds or repeated source verification.
- No decorative redesign.
- Keep communications and milestone documentation concise.

## 9. Document, commit and push

Update README.md, HANDOFF.md, TODO.md, the RTM and QA records with actual results.

Save this prompt verbatim as prompt 46 and update the index.

Preserve genuine agent communications and necessary screenshots under the established privacy rules.

Commit and push completed milestone 13 work normally to origin/main. Verify synchronization.

Do not change repository visibility, lecturer permissions or submission details without explicit approval.

Return a concise summary containing:

- Final chapter and front-matter status.
- Actual page count.
- Remaining placeholders.
- Findings and verified corrections.
- Gate decisions and evidence.
- Incident-investigation status.
- Submission-candidate PDF path.
- Commit hash and synchronization status.
- Exact remaining actions for milestone 14.

Stop at the milestone 13 checkpoint. Milestone 14 will handle final publication, fresh-clone reproducibility verification and submission preparation.

Execute autonomously. Ask me only for genuinely necessary human input.
~~~~

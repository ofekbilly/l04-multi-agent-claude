# 27 - Milestone 7 specification: independent red-team review, corrective engineering, live regression, final documentation

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T13:50:54Z |
| Milestone | 7 |
| Source | Development (operator) session on the second computer, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
Continue working on our existing L04 Multi-Agent Orchestration project.

This is milestone 7 of 7: independent red-team review, regression testing, corrective engineering, and final documentation.

Milestone 6 was completed and pushed in commit 298c808. The task-board suite passed 79/79 tests, the renderer suite passed 91/91 tests, and the live four-season demonstration completed successfully.

Your objective is to finalize the multi-agent infrastructure and ensure that it is reliable, portable, documented, and suitable for subsequent academic report production.

**Phase A — Independent multi-agent Red Team**

Inspect the entire repository and safely synchronize with origin/main if necessary.

Use the existing independent Claude Code sessions as a temporary expert review committee. Assign separate review responsibilities:

- Painter: HTML rendering, visual quality, accessibility, Hebrew typography, and presentation.
- Poem: documentation, agent instructions, messaging protocols, usability, and academic requirement alignment.
- Joker: concurrency, state management, failure recovery, security, and edge cases.
- Master: review coordination, consolidation, verification, and prioritization.
- Operator: independently verify findings, implement justified corrections, and run regression tests.

Use native cross-session messaging and the existing shared task board wherever appropriate.

Each reviewer must independently inspect the actual implementation, challenge assumptions, and provide actionable findings with supporting evidence.

Do not manufacture criticism. If a component is correct, say so.

Reviewers must not modify implementation files during the initial review.

**Phase B — Corrective engineering**

For every substantive finding:

1. Independently verify whether it is valid.
2. Classify its severity and practical impact.
3. Investigate the root cause.
4. Explain why previous checks did not detect it.
5. Fix confirmed issues where justified.
6. Add regression tests where appropriate.
7. Document the resolution or explain why the finding was rejected or deferred.

Pay particular attention to:

- Cross-session messaging reliability.
- Conflicting or inherited CLAUDE.md instructions.
- Agent restarts and stale sessions.
- Missing, duplicate, invalid, and stale messages.
- Incomplete creative rounds.
- Task-board concurrency and atomic writes.
- Lease handling and abandoned task recovery.
- Windows PowerShell 5.1 compatibility.
- UTF-8 encoding and Hebrew bidirectional rendering.
- Permission prompts and portability across computers.
- HTML injection and unsafe input.
- Documentation accuracy.
- Prompt-history completeness.
- Unnecessary complexity.

Do not introduce speculative features or redesign working components without a demonstrated reason.

**Phase C — Live end-to-end regression testing**

The role instructions were modified during milestone 6, but live mesh and creative-round tests were not repeated afterward.

Therefore:

1. Ensure the agents are running with current project instructions. Restart them safely if required.
2. Execute a fresh live mesh check and verify all 12 directed links.
3. Execute a new real creative round with all three specialists.
4. Verify that the HTML document is generated correctly.
5. Execute a new shared-task-board demonstration with two independent workers.
6. Verify task ownership, authorship, completion, and duplicate prevention.
7. Where safe and practical, exercise at least one real failure-and-recovery scenario.
8. Run all existing automated tests and any newly added regression tests.
9. Perform a fresh-clone verification of the committed project using an isolated temporary directory.
10. Clearly distinguish verified live behavior from automated fixtures and untested scenarios.

Verify actual agent behavior against available local session evidence. Never fabricate results or screenshots.

**Phase D — Final infrastructure documentation**

Improve the root README.md into a professional project landing page containing:

- Project purpose.
- Architecture diagram.
- Agent responsibilities.
- Native cross-session messaging explanation.
- Quick-start instructions.
- Available Skills and commands.
- Actual screenshots and demonstrations.
- Verified test results.
- Cross-machine compatibility.
- Known limitations and recovery procedures.
- Links to the original prompt history and agent communication records.

Create a final infrastructure review report under docs/ containing:

- Independent reviewer findings.
- Accepted and rejected findings with reasons.
- Root-cause investigations.
- Implemented corrections.
- Final regression test results.
- Remaining limitations.

Update HANDOFF.md to clearly distinguish completed infrastructure work from the remaining academic assignment.

The academic assignment still requires a professional LaTeX preliminary report, expert committee, PRD, specialized writing and quality-control Skills, Detector, Fixer, automated Red Team review, original visual design, and final PDF production.

Explain how the completed infrastructure can support those requirements, but do not begin producing the academic report in this milestone.

**Phase E — Mandatory prompt documentation and GitHub**

- Save this entire user prompt verbatim in prompts/, starting at the next available number after 26.
- Save all subsequent user instructions and relevant agent communication.
- Preserve the original wording and chronological order.
- Update the prompt index and Skill references.
- Review the repository for credentials, private transcripts, personal paths, session identifiers, and accidental temporary files.
- Preserve all historical commits and genuine test evidence.
- Create a meaningful Git commit with the message: "Finalize multi-agent infrastructure through independent red-team review".
- Push to origin/main without force-pushing.
- Verify that the local branch and GitHub are synchronized.

**Constraints**

- Minimize human intervention.
- Use the real independent Claude Code sessions for the review committee.
- Do not substitute internal subagents for the existing team.
- Do not bypass security permissions.
- Do not fabricate findings, prompts, agent messages, screenshots, or test results.
- Do not conceal unresolved defects.
- Do not modify unrelated files or global configuration.
- Prefer simplicity and reliability over additional features.
- Stop after completing and documenting milestone 7.

At the end, report:

- Independent findings from each reviewer.
- Verified defects and their severity.
- Root causes and implemented fixes.
- Live integration test results.
- Total automated tests passed and failed.
- Fresh-clone verification results.
- Remaining limitations.
- Documentation and prompt-history status.
- Git commit hash and push status.
- A justified readiness assessment for using this infrastructure in the academic assignment.

Execute this milestone autonomously. Ask me only when genuinely necessary.
~~~~

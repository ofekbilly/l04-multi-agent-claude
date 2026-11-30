# 24 - Milestone 6 specification: shared task board, autonomous coordination, duplicate prevention

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T13:07:57Z |
| Milestone | 6 |
| Source | Development (operator) session on the second computer, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
Continue working on our existing L04 Multi-Agent Orchestration project.

This is milestone 6 of 7: shared task board, autonomous task coordination, and duplicate prevention.

Milestone 5 was completed and pushed in commit 39d2a92. Cross-machine compatibility was verified, all 12 messaging links worked, and all 91 renderer tests passed.

First, inspect the current Git status, README.md, HANDOFF.md, CLAUDE.md files, existing Skills, prompt history, implementation, and test reports. Safely synchronize with origin/main if necessary.

Continue operating as the development operator, distinct from the actual master agent.

**Phase A — Shared task board**

Implement a lightweight, persistent, project-level shared task board that allows multiple independent agents to coordinate work.

The board must support:

- Unique task identifiers.
- Task descriptions.
- Task status: pending, in progress, completed, failed.
- Assigned agent or current owner.
- Task results.
- Dependencies between tasks where necessary.
- Basic timestamps and attempt counts.
- Recovery of abandoned or failed tasks.
- Prevention of duplicate task execution and conflicting ownership.

Use a simple portable implementation compatible with Windows PowerShell 5.1.

Choose the simplest reliable storage and coordination mechanism. Prefer existing project conventions, deterministic scripts, and native filesystem capabilities. Avoid databases, external services, and unnecessary dependencies.

Ensure that simultaneous attempts to claim the same task cannot result in two agents successfully owning it. Implement and test actual concurrency protection rather than relying solely on LLM instructions.

**Phase B — Agent integration**

1. Create a reusable project-level Skill for managing and operating the task board, preferably `/task-board`.
2. Provide clear operations for creating, listing, claiming, completing, failing, and recovering tasks.
3. Enable the master to populate the shared board and coordinate multiple available agents.
4. Enable specialists to discover available eligible tasks, claim them, execute them, and submit results.
5. Ensure that agents can continue with another eligible task after completing their current task, without requiring repeated human prompts.
6. Use native cross-session messaging for coordination and notifications.
7. Keep the board as the authoritative source of task state.
8. Do not allow an agent to claim or complete tasks on behalf of another agent.
9. Provide a readable status view accessible through a simple command, such as `/task-board status`.

If existing role instructions conflict with this workflow, resolve the conflict minimally. Preserve the existing creative-round behavior.

**Phase C — Real multi-agent demonstration**

Reproduce the lecturer's shared-task-board exercise:

- Create four creative tasks: one short Hebrew haiku about each season of the year.
- Assign eligibility to two existing specialist agents that can perform the demonstration.
- Allow the two agents to independently claim tasks from the shared board.
- Each agent should continue claiming eligible tasks until the board is complete.
- Ensure that each of the four tasks is completed exactly once.
- Verify that both agents actually participated.
- Verify task ownership and authorship using real messaging evidence and available session transcripts.
- Record the task-board progression and final results.

Also execute automated tests for:

- Simultaneous task claims.
- Duplicate claims.
- Duplicate completion attempts.
- Unauthorized ownership changes.
- Invalid status transitions.
- Missing or malformed task records.
- Failed-task recovery.
- Persistence across script restarts.
- Hebrew text preservation.

Separate deterministic automated tests from real multi-agent integration tests. Do not present simulated tests as evidence of actual agent behavior.

**Phase D — Documentation and integration**

1. Provide a readable visual representation of the task board, preferably a simple self-contained HTML view if it can reuse existing project conventions without unnecessary complexity.
2. Capture genuine screenshots or terminal evidence of the task board in action where possible.
3. Update README.md with commands, examples, and actual test evidence.
4. Update HANDOFF.md with design decisions, limitations, and recovery procedures.
5. Add a concise task-board implementation and testing report under docs/.
6. Document how this infrastructure could later support specialized academic report-writing agents, including Writer, Detector, Fixer, and Red Team.
7. Preserve all existing launcher, mesh-check, creative-round, and HTML rendering functionality.

**Phase E — Prompt documentation and GitHub**

- Save this entire prompt verbatim in the existing prompts/ directory, continuing from the next available number after 23.
- Save all subsequent user instructions and relevant agent communication following the established documentation conventions.
- Update the prompt index and Skill references.
- Run all existing regression tests and the new task-board tests.
- Review changes for security, privacy, simplicity, correctness, and portability.
- Do not commit credentials, private session transcripts, or personal paths.
- Create a meaningful Git commit with the message: "Implement concurrent shared task board and autonomous agent coordination".
- Push to origin/main without force-pushing.
- Verify that the local and remote branches are synchronized.

**Constraints**

- Minimize human intervention.
- Use real independent Claude Code CLI sessions.
- Do not substitute internal subagents or Agent Teams.
- Preserve native ListAgents and SendMessage communication.
- Do not bypass security permissions.
- Do not fabricate task results, agent communication, screenshots, or test evidence.
- Do not unnecessarily expand the project's scope.
- Do not begin milestone 7 or the final academic LaTeX report yet.

At the end, report:

- Implementation architecture and design decisions.
- Files created or modified.
- Exact commands for using the task board.
- Actual results of the four-season demonstration.
- Task ownership and completion evidence.
- Concurrency and duplicate-prevention test results.
- Existing regression test results.
- Prompt documentation status.
- Git commit hash and push status.
- Remaining limitations and blockers.

Execute milestone 6 autonomously. Ask me only when genuinely necessary. Stop after completing this milestone.
~~~~

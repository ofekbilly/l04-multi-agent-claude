# 06 - Milestone 2 specification: automated launcher for four independent sessions

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T11:50:43Z |
| Milestone | 2 |
| Source | Development (operator) session, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
Continue working on our existing L04 Multi-Agent Orchestration project.

This is milestone 2 of 7: automated multi-agent session initialization.

First, inspect the existing repository, README.md, HANDOFF.md, CLAUDE.md files, Git history, and current working tree. Understand the previous implementation before making changes.

The objective of this milestone is to eliminate the need to manually create and configure four independent Claude Code CLI sessions.

Implement the following:

1. Create a portable PowerShell launcher named `Start-Agents.ps1` that automatically opens four independent, interactive Claude Code CLI sessions:

   - master
   - painter
   - poem
   - joker

2. Each session must:
   - Run in its designated working directory.
   - Have a unique and predictable Claude session name.
   - Load its corresponding CLAUDE.md instructions.
   - Remain interactive and available for native cross-session communication.
   - Display a recognizable terminal window or tab title.

3. Prefer Windows Terminal when available, with a standard PowerShell fallback.

4. Make the launcher independent of absolute paths, usernames, and machine-specific configuration. Resolve all project paths dynamically.

5. Implement preflight checks for Claude Code availability, required directories, supported CLI arguments, and relevant version compatibility.

6. Prevent accidentally launching duplicate project sessions wherever reliably possible.

7. Configure the specialist sessions to initialize their assigned roles and remain available for incoming messages without requiring the user to manually paste initialization prompts into each terminal.

8. Verify the actual supported Claude Code CLI behavior using the installed version and official documentation. Do not invent CLI flags, commands, APIs, or capabilities.

9. Test the launcher on the current computer. Verify that all four independent sessions actually start in their correct directories with their intended identities. If interactive permissions or authentication require human intervention, request only the minimum necessary action.

10. Update README.md with simple startup instructions and update HANDOFF.md with the actual implementation status, test results, and remaining work.

Important constraints:

- Use real independent Claude Code CLI sessions, not internal subagents or Agent Teams.
- Use native Claude Code functionality.
- Do not install agymesh.
- Do not bypass security permissions.
- Avoid unnecessary dependencies and overengineering.
- Do not fabricate logs, screenshots, successful tests, or agent responses.
- Preserve the previous milestone and existing Git history.
- Do not implement the full PING/PONG mesh test, creative task orchestration, HTML output, or shared task board yet.
- Minimize human intervention throughout the process.
- Do not modify unrelated user files or global configuration without permission.

After completing the implementation:

- Review the changes.
- Run all relevant tests.
- Check for accidentally committed sensitive data.
- Create a meaningful Git commit with the message: "Automate independent Claude agent session initialization".
- Push the commit to the existing GitHub repository without force-pushing.

Finally, report:

- Files created or modified.
- Actual test results.
- Git commit hash and push status.
- The exact command required to launch all four agents.
- Any remaining limitations or blockers.

Execute this milestone now. Do not merely provide instructions or a proposed implementation. Stop after completing milestone 2.
~~~~

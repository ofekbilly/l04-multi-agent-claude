# 17 - Milestone 5 specification: environment takeover on a new computer, HTML presentation, prompt documentation

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T12:36:50Z |
| Milestone | 5 |
| Source | Development (operator) session on the second computer, local transcript |
| Type | Typed/pasted prompt. The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim |
| Redactions | none |

**Prompt (verbatim):**

~~~~text
You are taking over an existing collaborative academic project from my partner. This is a new computer and a fresh Claude Code session.

Repository: https://github.com/ofekbilly/l04-multi-agent-claude

Expected latest handoff commit:
797fe748fa6bdde9ac1199b9ec6160baa9ccad79

My GitHub account has been invited as a collaborator.

Your objective is to set up the entire local development environment autonomously and complete milestone 5 of 7.

**Phase A — Repository and environment setup**

1. Inspect the local Windows environment, PowerShell, Git, GitHub CLI, Claude Code installation, and authentication status.
2. Check whether the repository already exists locally. If not, clone it into an appropriate directory under my user profile, preferably `claude-projects/l04-multi-agent-claude`. If it already exists, inspect its status and pull the latest changes safely.
3. Verify GitHub access, the remote URL, branch, latest commit, and synchronization with origin/main.
4. Verify that Git commits will use my own configured Git identity, not my partner's.
5. Resolve missing dependencies and compatibility problems with minimal human intervention. Never overwrite existing credentials or bypass security restrictions.
6. Read HANDOFF.md, README.md, all CLAUDE.md files, existing Skills, prompt history, connectivity reports, creative-round reports, and relevant implementation files. Understand the complete project before changing anything.
7. Run the launcher's preflight checks.
8. Establish this session as the development operator, not the master agent.
9. Launch the four independent Claude Code sessions using the existing launcher. If launching from inside Claude Code is unsupported, provide the single exact PowerShell command I need to run externally, then continue once the agents are available.
10. Verify native cross-session messaging on this computer using the existing mesh-check skill. Verify specialist identities and working directories.

Preserve the existing architecture and functionality. Do not unnecessarily reinstall, rewrite, or replace working components.

**Phase B — Milestone 5: HTML presentation and result integration**

After verifying the local environment:

1. Inspect the JSON output format produced by the existing creative-round skill.
2. Implement a reusable mechanism that converts completed creative rounds into a polished, self-contained HTML document.
3. The document must present:
   - The round topic.
   - ASCII art authored by painter.
   - The four-line Hebrew poem authored by poem.
   - The Hebrew joke authored by joker.
   - Clear attribution to the responsible specialist.
   - Round identification and completion status.
4. Pay particular attention to Hebrew and English bidirectional text rendering, UTF-8 encoding, right-to-left typography, and left-to-right ASCII art. Preserve the original specialist outputs without reversing, rewriting, or corrupting their text.
5. Create an original, distinctive visual design inspired by Israeli winter: a restrained blue-gray palette, warm contrasting accents, readable typography, and a clean editorial layout. Avoid generic AI-generated dashboard aesthetics.
6. Make the HTML responsive, accessible, printable, and usable offline without external fonts, CDNs, or network dependencies.
7. Prefer a small deterministic renderer over asking an LLM to rewrite the HTML for every round.
8. Escape untrusted text correctly and prevent HTML or script injection.
9. Integrate rendering with the existing creative-round workflow so completed rounds can produce HTML automatically or through one simple command.
10. Do not render incomplete rounds as successfully completed.
11. Generate HTML documents from the existing C001 and C002 results.
12. Execute at least one new real creative round on this computer, using the independent specialist agents, and verify the complete workflow from delegation to HTML output.
13. Test the renderer for Hebrew text, ASCII alignment, missing results, malformed JSON, special characters, and HTML injection.
14. Inspect the rendered pages visually using available browser tools. Capture genuine screenshots if possible. Do not fabricate visual evidence.
15. Update README.md with usage instructions and actual visual demonstrations.
16. Update HANDOFF.md with all progress, implementation decisions, test results, and remaining limitations.

**Phase C — Mandatory prompt documentation and GitHub**

1. Preserve this entire user prompt verbatim in the existing `prompts/` directory, continuing the numbering from the previous collaborator, starting at 17.
2. Preserve any additional user prompts and relevant agent task instructions generated during this milestone, following the established documentation format.
3. Update the chronological prompt index and Skill references.
4. Do not commit private session transcripts, credentials, authentication data, or machine-specific personal paths.
5. Review the complete changes and run relevant regression tests.
6. Create a meaningful Git commit with the message: "Implement HTML presentation and validate cross-machine agent workflow".
7. Push to origin/main normally, without force-pushing.
8. Verify that the local and remote repositories are synchronized.

**Constraints**

- Minimize human intervention throughout.
- Execute the work rather than merely providing instructions.
- Use real independent Claude Code CLI sessions and native ListAgents and SendMessage.
- Do not substitute subagents or Agent Teams for the existing project agents.
- Do not fabricate test results, prompts, screenshots, or agent outputs.
- Do not bypass security permissions or alter global settings unnecessarily.
- Preserve the existing launcher, mesh-check skill, creative-round skill, and historical evidence.
- Do not implement milestone 6 or 7 yet.
- Do not begin writing the final academic LaTeX report yet. This milestone completes the HTML presentation component of the multi-agent infrastructure.

At the end, report:

- Local repository location.
- Environment and authentication status.
- Cross-machine compatibility issues found and resolved.
- Actual mesh connectivity results.
- Files created or modified.
- HTML presentation features.
- Exact commands for running the complete workflow.
- Actual test results and visual verification.
- Prompt documentation status.
- Git commit hash and push status.
- Remaining limitations and blockers.

Begin now and complete milestone 5 autonomously. Ask me only when a genuinely necessary human action is required.
~~~~

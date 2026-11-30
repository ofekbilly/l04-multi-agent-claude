# 18 - Launcher answer: the user ran Start-Agents.ps1 in a normal terminal

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T12:47:35Z |
| Milestone | 5 |
| Source | Development (operator) session on the second computer, local transcript |
| Type | Answer selected/typed by the user in an AskUserQuestion dialog (the question was written by Claude and is shown for context only) |
| Redactions | none |

**Question shown to the user (context, written by Claude):**

~~~~text
Please open a normal PowerShell window (not inside Claude Code) and run this single command:

cd "$env:USERPROFILE\claude-projects\l04-multi-agent-claude"; .\Start-Agents.ps1

It opens a Windows Terminal window with 4 tabs (master, painter, poem, joker). Because this is a new computer, each tab will probably ask whether to trust the folder; confirm it once in each tab, and wait for the four '<role> ready ...' lines. Later, the master tab will ask you to approve writes to rounds/ and the Render-Round.ps1 command. Tell me when the agents are ready.
~~~~

**User's answer (verbatim):**

~~~~text
Agents are ready
~~~~

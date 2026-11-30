# Handoff

**Current milestone:** 3 of 7 is complete (native cross-session communication verified).

## Done
- **Milestone 1:** project structure, a `CLAUDE.md` per agent, the `TASK` / `RESULT`
  protocol, README, `.gitignore`, `.gitattributes`. The repo is the private GitHub repo
  `ofekbilly/l04-multi-agent-claude`, and the partner has write access.
- **Milestone 2:** `Start-Agents.ps1` launches master, painter, poem and joker as four
  independent named interactive sessions in their own directories. It runs preflight
  checks, blocks duplicate launches, and refuses to start from inside a Claude session.
- **Milestone 3:** the `/mesh-check` project skill (`.claude/skills/mesh-check/SKILL.md`)
  runs a full-mesh PING/PONG test over native `ListAgents` / `SendMessage`.
  - **Result:** 12/12 directed links in two runs (R1407 and R1409), checked against each
    session's own transcript and not just the agents' self-reports.
  - **Report:** [`docs/connectivity-report.md`](docs/connectivity-report.md).
  - **CLAUDE.md change:** each specialist file gained one exception, which lets
    PING/PONG/MESH-* messages involve any team member. Without it, the
    "talk to master only" rule would block the mesh. The root CLAUDE.md documents
    `/mesh-check`.

## Key facts learned (from the docs and confirmed by the test)
- An **idle** session starts a new turn by itself when a message arrives, so no polling
  is needed. The mesh completed in about 18 seconds with no human input.
- `SendMessage` and `ListAgents` need no permission prompt in `manual` mode.
- Project skills in `<root>/.claude/skills/` are visible to sessions started in
  subdirectories and are reloaded live. Live reloading of edited CLAUDE.md files is not
  documented, so new rules for running agents should go in a skill or a message.
- Replies go to the sender's `from` attribute (a local pipe address), not to its name.
  Both work.
- The specialists kept their own roles in both runs. The root CLAUDE.md they inherit
  caused no confusion, so no `claudeMdExcludes` setting was needed.

## Not done yet
- Creative task orchestration (milestone 4), HTML output (5), shared task board (6),
  final review (7).

## Limitations
- `/mesh-check` relies on the agents' self-reports. Transcript-level verification was done
  once for the report, but it is not part of the skill.
- There is no timeout. A silent agent simply leaves its row missing.
- Same machine only. Remote Control (for cross-machine runs) was not tested.

## How to repeat the test (any computer)
0. New machine only: accept the GitHub invite, run
   `gh repo clone ofekbilly/l04-multi-agent-claude`, set `git config user.name` and
   `git config user.email`, and run `gh auth setup-git`.
1. From a normal terminal in the project folder, run `.\Start-Agents.ps1`.
2. Wait until the four tabs show `<role> ready ...`.
3. In the **master** tab, type `/mesh-check`. Expect a 12/12 matrix within about a minute.

## Next step
Milestone 4: the master splits one user request into `TASK` messages for painter, poem
and joker, collects the three `RESULT` messages asynchronously, and combines them.

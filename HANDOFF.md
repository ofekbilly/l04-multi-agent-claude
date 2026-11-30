# Handoff

**Current milestone:** 1 of 7 is complete (project structure and agent roles).

## Done
- Git repo initialized on branch `main` and pushed to the private GitHub repo
  `ofekbilly/l04-multi-agent-claude`. The partner was invited as a collaborator with
  write access.
- `painter/`, `poem/` and `joker/` were created. The repo root is the Master's directory.
- A `CLAUDE.md` for each agent defines its role, its communication rules, and the
  `TASK` / `RESULT` message protocol.
- `README.md` contains the architecture and milestones. `.gitignore` and `.gitattributes`
  were added.
- Environment checked: Claude Code 2.1.332 is newer than the v2.1.234 minimum for native
  Windows cross-session messaging. `ListAgents` ran successfully from a single session,
  which found no peers, as expected.

## Not done yet (do not assume these work)
- **Messaging between the four agents has not been tested.** No PING/PONG has been run.
- There is no launcher, no orchestration, no HTML output and no task board.

## What the next collaborator needs to know
1. **Parent CLAUDE.md is inherited.** A session started in `painter/` also loads the
   root `CLAUDE.md` (the Master's). Each specialist file says that it overrides the root
   file. Verify this in milestone 3 by asking each specialist who it is.
2. **Use the same permission mode for all four sessions.** Otherwise messages are held
   for manual approval. See the README section "How messaging works".
3. **Session names matter.** Start each session with `claude -n master|painter|poem|joker`
   from its own directory, because the name is the address.
4. **Getting started on another machine:** accept the GitHub invite, run
   `gh repo clone ofekbilly/l04-multi-agent-claude`, then set your own Git identity with
   `git config user.name` and `git config user.email`. Git identity is not committed.
5. Course PDFs and slides in the root are git-ignored (copyrighted). Get them from the
   course site.

## Next step
Milestone 2: write a portable PowerShell launcher using relative paths from
`$PSScriptRoot` that opens four Windows Terminal tabs, one per agent.

# Handoff

**Current milestone:** 4 of 7 is complete (autonomous creative delegation and result collection).

## Done
- **Milestone 1:** structure, a `CLAUDE.md` per agent, the `TASK` / `RESULT` protocol,
  README, `.gitignore`. The repo is the private GitHub repo
  `ofekbilly/l04-multi-agent-claude`, and the partner has write access.
- **Milestone 2:** `Start-Agents.ps1` launches the four named, independent, interactive
  sessions, with preflight checks and duplicate blocking.
- **Milestone 3:** `/mesh-check` reached 12/12 directed links in two runs
  ([report](docs/connectivity-report.md)).
- **Milestone 4:** the `/creative-round <topic>` skill
  (`.claude/skills/creative-round/SKILL.md`) runs in the master. It:
  - checks that all three specialists are listed with `ListAgents`;
  - sends all three TASKs in one turn with `notify_when_idle`;
  - validates sender, round, duplicates and content;
  - sends `REVISE` instead of editing work, with at most 3 attempts;
  - tracks `pending` / `completed` / `invalid` / `incomplete` in `rounds/<round>.json`
    (UTF-8).

  Two real rounds were run:
  - **C001 "חורף ישראלי"** (the required topic) and **C002 "קפה של בוקר"**. Both
    completed with 3/3 results on the first attempt.
  - Checked against each session's transcript: the three TASKs went out in a single model
    response, the specialists worked in parallel, and each stored text is byte-identical
    to what its specialist sent.
  - C001 was unchanged after C002.

  See the [report](docs/creative-rounds-report.md).
- Specialist `CLAUDE.md` files gained one line about `REVISE`. The root `CLAUDE.md`
  documents `/creative-round`.

## Not done yet
- HTML presentation from `rounds/*.json` (milestone 5), shared task board (6), final
  review (7).

## Limitations and open points
- **Approval for the master's writes.** In `manual` mode it asks before writing
  `rounds/*.json`. Adding a project allow rule (`Edit(/rounds/**)` in
  `.claude/settings.json`) was blocked as a change to permission settings. If the team
  wants it, a human should add it deliberately.
- **No timer.** Missing results are detected only through idle notices, and 1 of 6 (painter
  in C002) never arrived. The fallback is manual: `/creative-round status`,
  `resend <role>`, `close`.
- **Untested paths.** `REVISE` and the duplicate/stale/wrong-sender rejections exist in the
  skill but were never triggered, because no bad input occurred.
- **Running sessions don't reload CLAUDE.md.** New `CLAUDE.md` lines (`REVISE`) take
  effect after a relaunch. Until then, the TASK and REVISE messages are self-contained.

## How to repeat (any computer)
0. New machine: accept the invite, run `gh repo clone ofekbilly/l04-multi-agent-claude`,
   set your git name and email, and run `gh auth setup-git`.
1. From a normal terminal, run `.\Start-Agents.ps1` and wait for four `ready` lines.
2. Optional: `/mesh-check` in the master tab.
3. Run `/creative-round <topic>` in the master tab and approve the write to `rounds/`.
   Results appear in the tab and in `rounds/<round>.json`.

## Next step
Milestone 5: generate an HTML page from `rounds/*.json`. Render ASCII art in `<pre>`, and
Hebrew with `dir="rtl"` and `lang="he"`.

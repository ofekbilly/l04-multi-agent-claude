# Handoff

**Status:** milestones 1–4 of 7 are complete and verified. Next is milestone 5 (HTML
presentation). This file is self-contained: you do not need any earlier conversation or
session history.

Repo: `https://github.com/ofekbilly/l04-multi-agent-claude` (private, branch `main`).

---

## 1. Quick start on a new computer
1. Accept the GitHub invitation, then:
   ```powershell
   gh repo clone ofekbilly/l04-multi-agent-claude
   cd l04-multi-agent-claude
   git config user.name "<your name>"; git config user.email "<your email>"
   gh auth setup-git          # lets plain git push/pull use your gh login
   ```
2. Requirements: Windows 10/11, PowerShell 7 (or 5.1), Claude Code **≥ 2.1.234**,
   signed in, and optionally Windows Terminal. Check with `.\Start-Agents.ps1 -CheckOnly`.
3. **From a normal terminal** (not inside Claude Code), run `.\Start-Agents.ps1`. Four tabs
   open. Confirm the folder-trust prompt in each tab the first time, then wait for the four
   `<role> ready ...` lines.
4. Smoke test: type `/mesh-check` in the master tab. Expect 12/12.
5. Demo: type `/creative-round חורף ישראלי` in the master tab and approve its write to
   `rounds/`.

The course PDFs and slides are git-ignored (copyrighted). Get them from the course site.

## 2. What exists
| Path | Purpose |
|---|---|
| `Start-Agents.ps1` | Launcher: preflight checks, then four named interactive sessions (Windows Terminal tabs, or PowerShell windows as fallback) |
| `CLAUDE.md` | The master's role, plus the "which session are you" rule for development sessions |
| `painter/` `poem/` `joker/` `CLAUDE.md` | Specialist roles, the RESULT format, the PING/PONG exception, REVISE |
| `.claude/skills/mesh-check/SKILL.md` | `/mesh-check [run-id]`: full-mesh PING/PONG test, run in master |
| `.claude/skills/creative-round/SKILL.md` | `/creative-round <topic> \| status \| resend <role> \| close`, run in master |
| `rounds/C001.json`, `rounds/C002.json` | Real round results (UTF-8), the input for milestone 5 |
| `docs/connectivity-report.md` | Milestone 3 evidence: 12/12 in two runs |
| `docs/creative-rounds-report.md` | Milestone 4 evidence: outputs, concurrency, authorship |
| `prompts/` | **Required course documentation:** every user prompt (verbatim, numbered 01–16) and all inter-agent messages. See `prompts/README.md` |

## 3. Milestones done and their actual results
| # | Result |
|---|---|
| 1 | Structure, roles, protocol, `.gitignore`/`.gitattributes`, private repo + collaborator |
| 2 | Launcher tested on Windows 11 / pwsh 7.7 / Claude Code 2.1.332. All four sessions registered with the correct names and cwd; startup replies were read from their transcripts; a duplicate launch is refused; launching from inside Claude is refused |
| 3 | `/mesh-check`: **12/12** directed links in runs R1407 and R1409. 31 messages per run, 0 failed, 0 duplicates, no loops. The R1407 report race was fixed in the skill and confirmed in R1409 |
| 4 | `/creative-round`: **C001 "חורף ישראלי"** and **C002 "קפה של בוקר"**, both completed 3/3 on the first attempt. The three TASKs went out in one model response and the specialists worked in parallel. Stored texts are byte-identical to what each specialist sent. C001 was unchanged by C002 |

## 4. Implementation decisions (and why)
- **Separate CLI sessions, native messaging only.** This is a course requirement. No
  subagents, Agent Teams, agymesh, MCP or hub.
- **Session name = address.** The launcher passes `--name <role>`. Duplicate names make
  messages ambiguous, so the launcher refuses to start if a `claude` process already has
  `--name master|painter|poem|joker`.
- **Same permission mode (`manual`) for all agents.** A message sent to a session that
  bypasses permission prompts is held for approval, so mixed modes break delivery. Bypass
  modes are not offered.
- **Startup prompt as a positional argument** (`claude --name x "<prompt>"`). Each agent
  announces its role and waits, with no manual pasting.
- **Self-contained messages.** Running sessions do not reload `CLAUDE.md`, so every
  `MESH-START`, `TASK` and `REVISE` carries its full rules. Skills *are* reloaded live,
  which is why the procedures live in skills.
- **Asynchronous by design.** Nothing polls or waits in a loop. Agents send and end
  their turn. An idle session starts a new turn when a message or idle notice arrives.
- **Specialists talk only to the master,** except for the PING/PONG connectivity
  exception.
- **Validation without rewriting.** The master never edits creative content; it sends
  `REVISE`, at most 3 attempts. Rejected messages are logged in the JSON and never
  answered, which prevents loops.
- **The state file is the round record.** `rounds/<round>.json` holds the round's state
  and results, with no database. Only one round may be open at a time. IDs are `C001`,
  `C002`, …
- **Operator pattern.** A development session (not one of the four agents) can drive
  tests by sending **one request message to `master`**, for example "please run
  /creative-round <topic> and send me the summary". The master did this reliably and
  replies to the requester's `from` address. The operator must never message specialists
  as if it were the master, and never impersonate an agent.

## 5. Known issues and limitations
| # | Issue | Impact / workaround |
|---|---|---|
| 1 | **Idle notices are not guaranteed.** In C002, painter's notice never arrived (5 of 6 did) | A silent specialist can leave a round `pending`. Fix with `/creative-round status`, then `resend <role>` or `close` |
| 2 | **No timers.** Claude Code has no verified timer or callback apart from idle notices | Recovery is manual (see above) |
| 3 | **The master's file writes need approval** in `manual` mode | Approve in the master tab. A project allow rule `{"permissions":{"allow":["Edit(/rounds/**)"]}}` in `.claude/settings.json` would remove the prompt. Adding it automatically was blocked as a change to permission settings, so a human must decide to add it |
| 4 | **Launching from inside a Claude session** makes the agents child sessions, which are not reachable for messaging | The preflight check blocks it. Always launch from a normal terminal |
| 5 | **Untested paths:** `REVISE`, rejection of duplicate/stale/wrong-sender messages, `resend`, `close`, and the launcher's `-NoWindowsTerminal` fallback | The code and instructions exist, but no bad input or need occurred. Test them deliberately if they matter |
| 6 | **CLAUDE.md edits don't reach running agents** | Relaunch after pulling changes to any `CLAUDE.md` |
| 7 | **Duplicate detection is machine-wide and name-based** | Another project's session named `master` also blocks the launch |
| 8 | **Same machine only.** WSL 2 and native Windows sessions can't reach each other; cross-machine messaging needs Remote Control (untested) | Run all four agents in one environment |
| 9 | **Relevance and rhyme are judged by the master model,** not by deterministic code | Acceptable for the course; note it in the final report |
| 10 | **Loop throttle.** After long exchanges, `SendMessage` may return `Not delivered: this session keeps answering other sessions` | Type a prompt in that session |

## 6. How results were verified (reproducible without this history)
Each Claude Code session writes a local transcript at
`%USERPROFILE%\.claude\projects\<mangled project path>\<session-id>.jsonl`. **These are
private; never commit them.**
- **Incoming messages** are `{"type":"queue-operation","operation":"enqueue"}` records.
  Their `content` holds `<cross-session-message from="…" from-name="<sender>">` followed by
  the text.
- **Outgoing messages** are assistant `tool_use` blocks with `"name":"SendMessage"`, whose
  `input.to` and `input.message` hold the recipient and text. The matching `tool_result`
  says whether it was delivered.
- **Concurrency:** all `TASK` sends share one assistant `message.id`, which means one
  model response.
- **Authorship:** compare `rounds/<id>.json` content with the specialist's own
  `SendMessage` text.

Put only sanitized summaries in `docs/`: headers, times and roles. Leave out pipe
addresses, session IDs and absolute paths.

## Remaining milestones
### 5: HTML presentation (next)
- **Goal:** one portable HTML page per round, or an index, built from `rounds/*.json`.
- **Recommendations:**
  - Use `<meta charset="utf-8">`.
  - Put Hebrew blocks in `dir="rtl" lang="he"`.
  - Put ASCII art in `<pre>` with a monospace font and `dir="ltr"`.
  - Escape all content as HTML: the art contains `<`, `>`, `"` and `\`.
  - Show the round ID, topic and per-role status, and mark `invalid`/`incomplete` roles
    visibly.
  - Use no external dependencies.
- **Decide** whether the master generates the HTML (the course's story: "master combines
  the results") or a small deterministic `PowerShell` script renders the JSON. Either way,
  the master must not alter specialist content. Writing to a new output folder will need
  approval, as in issue 3.

### 6: Shared task board
- **Goal:** a shared view of task status across agents. The course calls it a shared
  bulletin board or task list.
- **Recommendation:** derive it from the existing round JSON (pending / completed /
  invalid / incomplete per role), for example a `board.md` or HTML table that the master
  updates. Avoid new infrastructure. Keep the master as the only writer, to avoid
  concurrent-write conflicts.

### 7: Final review and submission
- Do a fresh-clone dry run on the second computer:
  launcher → `/mesh-check` → `/creative-round חורף ישראלי` → HTML → board.
- Take screenshots of the four tabs and the HTML page, if the submission needs them.
- Update the docs with final results. Consider testing the untested paths in issue 5.
- Run a final secret scan and tag the submission commit.

## 7. Rules for whoever continues
- **Record your prompts (course requirement).** Save every user prompt you give a
  development session, including follow-ups, corrections and answers to Claude's questions.
  Keep each one verbatim as the next numbered file in `prompts/` (starting at
  `17-...md`), and add it to the index in `prompts/README.md`. Put new inter-agent task
  messages in `prompts/agent-communication/`. Follow the format and redaction rules in
  `prompts/README.md`.
- Commit only project files. Never commit transcripts, `.claude/settings.local.json`,
  credentials or absolute personal paths (`.gitignore` covers the common cases).
- Don't fabricate results. Record failures as failures.
- Preserve the launcher, `/mesh-check` and `/creative-round` behavior, or re-verify them
  after changes.

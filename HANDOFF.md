# Handoff

**Status:** milestones 1–5 of 7 are complete and verified, on **two computers**. Next is
milestone 6 (shared task board). This file is self-contained: you do not need any earlier
conversation or session history.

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
2. Requirements: Windows 10/11, PowerShell 7 or Windows PowerShell 5.1 (the second
   computer has 5.1 only, and everything works on it), Claude Code **≥ 2.1.234**, signed
   in, and optionally Windows Terminal. Check with `.\Start-Agents.ps1 -CheckOnly`.
3. **From a normal terminal** (not inside Claude Code), run `.\Start-Agents.ps1`. Four tabs
   open. Confirm the folder-trust prompt in each tab the first time, then wait for the four
   `<role> ready ...` lines.
4. Smoke test: type `/mesh-check` in the master tab. Expect 12/12.
5. Demo: type `/creative-round חורף ישראלי` in the master tab. Approve its write to
   `rounds/` and its `Render-Round.ps1` command, then open `html\index.html`.
6. Tests: `powershell -NoProfile -File tests\Test-RenderRound.ps1` (expect 91 passed).
7. If one agent's tab says its session ended, run `..\Start-Agents.ps1 -Role <role>` in that
   tab.

The course PDFs and slides are git-ignored (copyrighted). Get them from the course site.

## 2. What exists
| Path | Purpose |
|---|---|
| `Start-Agents.ps1` | Launcher: preflight checks, then four named interactive sessions (Windows Terminal tabs, or PowerShell windows as fallback) |
| `CLAUDE.md` | The master's role, plus the "which session are you" rule for development sessions |
| `painter/` `poem/` `joker/` `CLAUDE.md` | Specialist roles, the RESULT format, the PING/PONG exception, REVISE |
| `.claude/skills/mesh-check/SKILL.md` | `/mesh-check [run-id]`: full-mesh PING/PONG test, run in master |
| `.claude/skills/creative-round/SKILL.md` | `/creative-round <topic> \| status \| resend <role> \| close`, run in master |
| `rounds/C001.json` … `C003.json` | Real round results (UTF-8). C001/C002 come from computer 1, C003 from computer 2 |
| `Render-Round.ps1` | Milestone 5: deterministic renderer, `rounds/*.json` → `html/<id>.html` + `html/index.html`. UTF-8 **with BOM** (needed by PS 5.1) |
| `html/` | Generated pages (committed; regenerating them is byte-identical) |
| `tests/Test-RenderRound.ps1` | 91 dependency-free regression tests for the renderer |
| `docs/html-presentation-report.md`, `docs/screenshots/` | Milestone 5 evidence: second-computer setup, mesh R1452, round C003, tests, real screenshots |
| `docs/connectivity-report.md` | Milestone 3 evidence: 12/12 in two runs |
| `docs/creative-rounds-report.md` | Milestone 4 evidence: outputs, concurrency, authorship |
| `prompts/` | **Required course documentation:** every user prompt (verbatim, numbered 01–23) and all inter-agent messages. See `prompts/README.md` |

## 3. Milestones done and their actual results
| # | Result |
|---|---|
| 1 | Structure, roles, protocol, `.gitignore`/`.gitattributes`, private repo + collaborator |
| 2 | Launcher tested on Windows 11 / pwsh 7.7 / Claude Code 2.1.332. All four sessions registered with the correct names and cwd; startup replies were read from their transcripts; a duplicate launch is refused; launching from inside Claude is refused |
| 3 | `/mesh-check`: **12/12** directed links in runs R1407 and R1409. 31 messages per run, 0 failed, 0 duplicates, no loops. The R1407 report race was fixed in the skill and confirmed in R1409 |
| 4 | `/creative-round`: **C001 "חורף ישראלי"** and **C002 "קפה של בוקר"**, both completed 3/3 on the first attempt. The three TASKs went out in one model response and the specialists worked in parallel. Stored texts are byte-identical to what each specialist sent. C001 was unchanged by C002 |
| 5 | **Second computer** (Windows 11, PS 5.1 only, Claude Code 2.1.330): fresh clone at `797fe74`, launcher preflight OK.<ul><li>`/mesh-check` **R1452: 12/12** (32 messages, all delivered).</li><li>New round **C003 "גשם ראשון"**: 3/3 on attempt 1, TASKs in one model response, stored texts byte-identical to what each specialist sent. The master itself ran `Render-Round.ps1`, which produced `html/C003.html`.</li><li>Pages for C001–C003 and an index; 91/91 renderer tests; screenshots inspected visually.</li></ul>Details: `docs/html-presentation-report.md` |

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
- **Deterministic HTML renderer (milestone 5).** HTML comes from a PowerShell script, not
  from the master model:
  - **No rewriting.** Texts can't be rewritten or "fixed" by a model.
  - **Reproducible.** Output is byte for byte the same, so re-renders don't make Git diffs.
  - **Testable.** The renderer has its own test suite.
  - **No new dependencies.** PowerShell already runs the launcher.

  The master's part of "combining the results" is running the script at the end of the
  skill. Further rules:
  - **Escaping and errors.** Every text is HTML-escaped. Bad records are refused (exit 1, no
    page). A round is shown as completed only if the record and all three roles agree.
  - **Self-contained pages.** No JS, no web fonts and no network. A system serif is used
    for Hebrew, monospace with ligatures off for the art, `unicode-bidi: plaintext` per
    line, and the art in an LTR `<pre>`.
  - **Committed output.** `html/` is committed, so the pages can be viewed straight from the
    repo. A test fails if a committed page is out of date.
  - **Script encoding.** The scripts contain Hebrew and are saved as UTF-8 with BOM, which
    Windows PowerShell 5.1 needs. `Start-Agents.ps1` stays pure ASCII.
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
| 3 | **The master's file writes and its `Render-Round.ps1` command need approval** in `manual` mode | Approve in the master tab. A project allow rule `{"permissions":{"allow":["Edit(/rounds/**)"]}}` in `.claude/settings.json` would remove the prompt. Adding it automatically was blocked as a change to permission settings, so a human must decide to add it |
| 4 | **Launching from inside a Claude session** makes the agents child sessions, which are not reachable for messaging | The preflight check blocks it. Always launch from a normal terminal |
| 5 | **Untested paths:** `REVISE`, rejection of duplicate/stale/wrong-sender messages, `resend`, `close`, and the launcher's `-NoWindowsTerminal` fallback | The code and instructions exist, but no bad input or need occurred. Test them deliberately if they matter |
| 6 | **CLAUDE.md edits don't reach running agents** | Relaunch after pulling changes to any `CLAUDE.md` |
| 7 | **Duplicate detection is machine-wide and name-based** | Another project's session named `master` also blocks the launch |
| 8 | **Same machine only.** WSL 2 and native Windows sessions can't reach each other; cross-machine messaging needs Remote Control (untested) | Run all four agents in one environment |
| 9 | **Relevance and rhyme are judged by the master model,** not by deterministic code | Acceptable for the course; note it in the final report |
| 10 | **Loop throttle.** After long exchanges, `SendMessage` may return `Not delivered: this session keeps answering other sessions` | Type a prompt in that session |
| 11 | **An agent can exit on its first launch.** On computer 2, painter's session ended before it registered (no transcript, cause unknown) | Run `..\Start-Agents.ps1 -Role painter` in its tab, then check `ListAgents` shows the name once |
| 12 | **Specialists may ask to read files outside their folder.** In R1452, joker wanted to Read `../.claude/skills/mesh-check/SKILL.md` and waited on the prompt, which stalled the run for about 4 minutes | Approve or deny (MESH-START already carries the rules). Watch the tabs during runs |
| 13 | **Stale pages.** If a record becomes malformed, re-rendering it reports an error but leaves the old page (the script never deletes) | The index drops the round. Delete the page by hand if needed |
| 14 | **Fonts.** The Hebrew serif (FrankRuehl/David) is a Windows font; other systems fall back to their own serif | Cosmetic only; the text is unchanged |
| 15 | **GitHub email privacy.** The second collaborator's account blocks pushes whose commits contain the private email (`push declined due to email privacy restrictions`) | That clone uses the account's `…@users.noreply.github.com` address as a **repo-local** `user.email`. Each collaborator sets their own identity; never use the partner's |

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
### 5: HTML presentation: ✅ done
- **Chosen design:** a deterministic `Render-Round.ps1`, which the master runs at the end of
  `/creative-round` (step 8 and `close`; `render [<round>]` re-renders).
- **Usage:** `.\Render-Round.ps1` renders all rounds; `.\Render-Round.ps1 -Round C003`
  renders one.
- **Tests:** `tests/Test-RenderRound.ps1`.
- **Evidence:** `docs/html-presentation-report.md`.
- **Untested:** a real round that ends `incomplete` or `invalid`. The renderer's handling is
  covered by fixtures, but no such real round has happened.

### 6: Shared task board
- **Goal:** a shared view of task status across agents. The course calls it a shared
  bulletin board or task list.
- **Recommendation:** derive it from the existing round JSON (pending / completed /
  invalid / incomplete per role), for example a `board.md` or HTML table that the master
  updates. Avoid new infrastructure. Keep the master as the only writer, to avoid
  concurrent-write conflicts.
  - `Render-Round.ps1` already builds a validated per-round model (`Get-RoundModel`) and an
    index page. A board could extend the index (per-role status columns) rather than adding
    a new mechanism.

### 7: Final review and submission
- Do a fresh-clone dry run: launcher → `/mesh-check` → `/creative-round <topic>` → HTML →
  board. Milestone 5 already did this on the second computer up to the HTML step.
- Take screenshots of the four tabs and the HTML page, if the submission needs them.
- Update the docs with final results. Consider testing the untested paths in issue 5.
- Run a final secret scan and tag the submission commit.

## 7. Rules for whoever continues
- **Record your prompts (course requirement).** Save every user prompt you give a
  development session, including follow-ups, corrections, mid-turn messages and answers to
  Claude's questions. Keep each one verbatim as the next numbered file in `prompts/` (next:
  `24-...md`), and add it to the index in `prompts/README.md`. Put new inter-agent task
  messages in `prompts/agent-communication/`. Follow the format and redaction rules in
  `prompts/README.md`.
- Commit only project files. Never commit transcripts, `.claude/settings.local.json`,
  credentials or absolute personal paths (`.gitignore` covers the common cases).
- Don't fabricate results. Record failures as failures.
- Preserve the launcher, `/mesh-check` and `/creative-round` behavior, or re-verify them
  after changes.

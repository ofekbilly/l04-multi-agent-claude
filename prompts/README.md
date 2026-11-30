# Prompt Documentation

This folder holds the original prompts that built this project, recorded as required by the
course. Every prompt and message here was **extracted programmatically from the local Claude
Code session transcripts** and stored verbatim. Nothing was retyped, summarized or
reconstructed.

- **32 user inputs:** 14 typed or pasted prompts (one of them typed mid-turn) and 18 answers
  to Claude's clarification dialogs, in [chronological order](#chronological-index).
  - 01–16 come from the first computer (milestones 1–4).
  - 17–32 come from the second computer: 17–23 milestone 5, 24–26 milestone 6,
    27–32 milestone 7.
- **186 inter-agent messages, 56 `Task-Board.ps1`/`Render-Round.ps1` commands run by the
  agents, and 4 agent startup prompts,** in [`agent-communication/`](agent-communication/)
  (logs 01–12).

All times are UTC on 2026-11-30.

## How the prompts were recovered
- **Source:** the development session's transcript, the only development session for this
  project on the first computer (milestones 1–4, handoff, and prompt 16). Prompts 17–32 come
  from the single development session on the second computer (milestones 5–7), exported the
  same way by a script. The four agent sessions' transcripts on each computer were used for agent
  communication.
- **User prompts:** the transcript's user records whose content is a plain string. The CLI
  wraps pasted text in invisible `<pasted_content id="…">` tags. Those tags were removed,
  and the text between them is kept byte for byte. A check after export compared each
  prompt file with its transcript text. All 10 typed prompts from the first computer, and the
  milestone prompts 17, 24 and 27 from the second, are **identical** to the transcript.
- **Answers:** the user's selection or typed note from each `AskUserQuestion` dialog
  (`toolUseResult.answers`). The question is included for context, marked as written by
  Claude.
- **Agent messages:** the exact `message` argument of every `SendMessage` call, taken from
  the *sending* session's transcript, with its delivery result.
- **Redaction policy:** user profile paths, local project paths, session pipe addresses,
  emails, session IDs and credentials would be replaced by `[REDACTED: …]`. **No
  redactions were needed.** None of the recorded texts contained such data, and the
  pipe addresses of message recipients were resolved to session names. The raw transcripts
  are **not** committed.

## Chronological index
| # | File | Time (UTC) | Milestone | Type | Purpose |
|---|---|---|---|---|---|
| 01 | [01-milestone1-initialize-project.md](01-milestone1-initialize-project.md) | 11:42:30 | 1 | Prompt | Milestone 1 specification: environment check, repo, agent roles, docs, first commit |
| 02 | [02-create-github-repo.md](02-create-github-repo.md) | 11:46:18 | 1 | Prompt | Follow-up: create the private GitHub repo and push |
| 03 | [03-partner-github-username.md](03-partner-github-username.md) | 11:47:45 | 1 | Prompt | Follow-up: collaborator username for repo access |
| 04 | [04-fix-handoff-and-push.md](04-fix-handoff-and-push.md) | 11:48:39 | 1 | Prompt | Follow-up: update HANDOFF.md (remote info) and push |
| 05 | [05-gh-auth-setup-git.md](05-gh-auth-setup-git.md) | 11:49:58 | 1 | Prompt | Follow-up: configure the git credential helper via gh |
| 06 | [06-milestone2-launcher.md](06-milestone2-launcher.md) | 11:50:43 | 2 | Prompt | Milestone 2 specification: automated launcher for four independent sessions |
| 07 | [07-answer-trust-prompt-accepted.md](07-answer-trust-prompt-accepted.md) | 11:54:45 | 2 | Answer | Troubleshooting: the tabs showed a folder-trust prompt |
| 08 | [08-answer-prompt-text-unsent.md](08-answer-prompt-text-unsent.md) | 11:55:24 | 2 | Answer | Troubleshooting: the startup text appeared unsent |
| 09 | [09-answer-pressed-enter.md](09-answer-pressed-enter.md) | 11:55:35 | 2 | Answer | Troubleshooting: pressed Enter in all tabs |
| 10 | [10-answer-painter-tab-contents.md](10-answer-painter-tab-contents.md) | 11:58:17 | 2 | Answer | Troubleshooting: pasted the painter tab's contents, which showed it had replied |
| 11 | [11-answer-launcher-normal-terminal.md](11-answer-launcher-normal-terminal.md) | 12:00:12 | 2 | Answer | Test step: the user ran the launcher from a normal terminal |
| 12 | [12-milestone3-mesh-connectivity.md](12-milestone3-mesh-connectivity.md) | 12:04:48 | 3 | Prompt | Milestone 3 specification: native messaging and full-mesh verification |
| 13 | [13-milestone4-creative-rounds.md](13-milestone4-creative-rounds.md) | 12:14:26 | 4 | Prompt | Milestone 4 specification: creative delegation and result collection |
| 14 | [14-answer-approve-master-writes.md](14-answer-approve-master-writes.md) | 12:17:12 | 4 | Answer | Permission decision: proceed; the user approves the master's file writes |
| 15 | [15-handoff-preparation.md](15-handoff-preparation.md) | 12:24:08 | Handoff | Prompt | Prepare the complete handoff after milestone 4 |
| 16 | [16-prompt-documentation.md](16-prompt-documentation.md) | 12:29:55 | Docs | Prompt | Document all original prompts |
| 17 | [17-milestone5-html-presentation.md](17-milestone5-html-presentation.md) | 12:36:50 | 5 | Prompt | Milestone 5 specification: take over on a new computer, verify the mesh, HTML presentation, prompt documentation, commit and push |
| 18 | [18-answer-agents-launched.md](18-answer-agents-launched.md) | 12:47:35 | 5 | Answer | Launcher step: the user ran `Start-Agents.ps1` in a normal terminal |
| 19 | [19-midturn-reopen-painter.md](19-midturn-reopen-painter.md) | 12:48:08 | 5 | Prompt (mid-turn) | Troubleshooting: the painter session had exited and had to be opened again |
| 20 | [20-answer-painter-relaunched.md](20-answer-painter-relaunched.md) | 12:51:28 | 5 | Answer | Launcher step: painter restarted in its tab with `-Role painter` |
| 21 | [21-answer-approve-joker-read.md](21-answer-approve-joker-read.md) | 12:55:37 | 5 | Answer | Permission decision: joker may read the mesh-check skill file (outside `joker/`) |
| 22 | [22-answer-approve-round-c003.md](22-answer-approve-round-c003.md) | 12:56:16 | 5 | Answer | Permission decision: approve the master's `rounds/` writes and renderer command for C003 |
| 23 | [23-answer-noreply-commit-email.md](23-answer-noreply-commit-email.md) | 13:05:07 | 5 | Answer | Push decision: GitHub refused the push (email privacy), so commits use the account's no-reply address (repo-local config) |
| 24 | [24-milestone6-task-board.md](24-milestone6-task-board.md) | 13:07:57 | 6 | Prompt | Milestone 6 specification: shared task board, autonomous coordination, duplicate prevention, four-season demo, documentation and push |
| 25 | [25-answer-permission-allow-rule.md](25-answer-permission-allow-rule.md) | 13:33:45 | 6 | Answer | Permission decision: a narrow, git-ignored local allow rule for `Task-Board.ps1` only |
| 26 | [26-answer-agents-relaunched.md](26-answer-agents-relaunched.md) | 13:34:47 | 6 | Answer | Launcher step: the four agents were restarted to load the new role instructions and rule |
| 27 | [27-milestone7-red-team-final.md](27-milestone7-red-team-final.md) | 13:50:54 | 7 | Prompt | Milestone 7 specification: independent red-team review, corrective engineering, live regression, final documentation and push |
| 28 | [28-answer-review-read-access.md](28-answer-review-read-access.md) | 13:52:42 | 7 | Answer | Permission decision: read-only local access (`additionalDirectories`) for the three reviewers |
| 29 | [29-answer-approve-master-add-command.md](29-answer-approve-master-add-command.md) | 13:57:03 | 7 | Answer | Permission decision: approve the master's review-task command (a shell variable bypassed the allow rule, finding O2) |
| 30 | [30-answer-agents-restarted.md](30-answer-agents-restarted.md) | 14:10:24 | 7 | Answer | Launcher step: the agents were restarted after the corrections |
| 31 | [31-answer-approve-round-c004.md](31-answer-approve-round-c004.md) | 14:11:48 | 7 | Answer | Permission decision: approve the master's `rounds/` writes and renderer command for C004 |
| 32 | [32-answer-approve-painter-heredoc.md](32-answer-approve-painter-heredoc.md) | 14:20:46 | 7 | Answer | Permission decision: approve painter's heredoc submission of its ASCII art on B003 (finding O3) |

## Agent communication
Exact messages between the operator (development) session, `master`, and the specialists.
Each file lists the messages in send order.

| File | Milestone | Content | Messages |
|---|---|---|---|
| [01-startup-prompts.md](agent-communication/01-startup-prompts.md) | 2 | The startup prompt each agent received from `Start-Agents.ps1` | 4 |
| [02-mesh-check-R1407.md](agent-communication/02-mesh-check-R1407.md) | 3 | Full-mesh check R1407: operator request, MESH-START, 12 PING, 12 PONG, reports, result | 32 |
| [03-mesh-check-R1409.md](agent-communication/03-mesh-check-R1409.md) | 3 | Full-mesh check R1409, after the reporting rule was fixed | 32 |
| [04-creative-round-C001.md](agent-communication/04-creative-round-C001.md) | 4 | Creative round C001 "חורף ישראלי": operator request, 3 TASK, 3 RESULT, summary | 8 |
| [05-creative-round-C002.md](agent-communication/05-creative-round-C002.md) | 4 | Creative round C002 "קפה של בוקר" | 8 |
| [06-mesh-check-R1452.md](agent-communication/06-mesh-check-R1452.md) | 5 | Full-mesh check R1452 on the second computer: operator request, MESH-START, 12 PING, 12 PONG, reports, result | 32 |
| [07-creative-round-C003.md](agent-communication/07-creative-round-C003.md) | 5 | Creative round C003 "גשם ראשון": operator request, 3 TASK, 3 RESULT, summary with the renderer output | 8 |
| [08-task-board-B001.md](agent-communication/08-task-board-B001.md) | 6 | Shared task board B001 (four-season haiku):<ul><li>Messages: operator request, 2 BOARD-OPEN, 2 BOARD-REPORT, summary.</li><li>All 14 `Task-Board.ps1` commands the agents ran (master 4, poem 5, joker 5), with their outputs.</li></ul> | 6 + 14 commands |
| [09-red-team-review-B002.md](agent-communication/09-red-team-review-B002.md) | 7 | Red-team review committee on board B002: 3 read-only reviews and the master's consolidation (task T4, depending on R1–R3) | 8 + 17 commands |
| [10-mesh-check-M7A.md](agent-communication/10-mesh-check-M7A.md) | 7 | Live regression: full-mesh check M7A after the fixes, 12/12 | 32 |
| [11-creative-round-C004.md](agent-communication/11-creative-round-C004.md) | 7 | Live regression: creative round C004 "נר חנוכה", rendered by the master | 8 + 1 command |
| [12-task-board-B003.md](agent-communication/12-task-board-B003.md) | 7 | Live regression: board B003 with a planned failure, recovery and re-claim, plus heredoc art | 12 + 24 commands |

## Skills (the prompts that agents execute)
All three skills are tracked by Git. They are the reusable instructions the `master` session
follows.

| Skill | Location | Created / changed by prompt | Used in |
|---|---|---|---|
| `/mesh-check [run-id]` | [`.claude/skills/mesh-check/SKILL.md`](../.claude/skills/mesh-check/SKILL.md) | 12 (milestone 3); unchanged since | `agent-communication/02`, `03`, `06`, `10` |
| `/task-board status \| create \| start \| recover \| render` | [`.claude/skills/task-board/SKILL.md`](../.claude/skills/task-board/SKILL.md) | 24 (milestone 6); 27 changed the worker loop to heredoc submission (`-ResultStdin`) and full commands | `agent-communication/08`, `09`, `12` |
| `/creative-round <topic> \| status \| resend <role> \| close \| render [<round>]` | [`.claude/skills/creative-round/SKILL.md`](../.claude/skills/creative-round/SKILL.md) | 13 (milestone 4); 17 added the "HTML page" section and `render` | `agent-communication/04`, `05`, `07`, `11` |

The skill calls a deterministic script rather than a prompt:
[`Render-Round.ps1`](../Render-Round.ps1) (created by prompt 17) turns `rounds/<id>.json` into
`html/<id>.html`. No model writes the HTML. Likewise, [`Task-Board.ps1`](../Task-Board.ps1)
(created by prompt 24) is the only way agents change a task board.

Related standing instructions: the agent role files [`CLAUDE.md`](../CLAUDE.md),
[`painter/CLAUDE.md`](../painter/CLAUDE.md), [`poem/CLAUDE.md`](../poem/CLAUDE.md) and
[`joker/CLAUDE.md`](../joker/CLAUDE.md).

## Missing or inaccessible items
- **First launch attempt (milestone 2, about 11:52 UTC).** Four agent sessions were
  launched from inside the development session. They ran as child sessions and saved
  **no transcripts**, so their exchanges (the startup prompt, and the Enter key the user
  pressed in each tab, recorded in prompt 09) cannot be recovered. Their startup text was
  the same launcher prompt shown in `agent-communication/01`.
- **Non-text user actions are not prompts and have no transcript text:** accepting
  folder-trust prompts, running `.\Start-Agents.ps1` in a terminal, and approving the
  master's writes to `rounds/` in its tab. They are documented only through the answers
  above (07, 11, 14).
- **No prompts were typed directly into the agent tabs.** The agents' transcripts contain
  only the launcher's startup prompt. Everything else arrived as cross-session messages.
- **Excluded on purpose:** the development session's research requests to a
  documentation-lookup helper (questions about the official Claude Code docs). They were
  not user prompts and not part of the four-agent system. Harness-generated notices
  ("Tool loaded.", system reminders) were also left out.
- **Second computer (milestone 5):**
  - The first painter session there exited before it registered and saved **no transcript**,
    so its startup exchange cannot be recovered (prompt 19). Its replacement got the same
    launcher startup prompt as in `agent-communication/01`, and so did the other three agents.
  - Records the CLI writes when Claude views a screenshot (`[Image: original …]`) are
    harness output, not user text, and were left out.
  - Non-text actions are documented only through answers 18, 20, 21 and 22: folder-trust
    confirmations, running the launcher, and approving prompts in the agent tabs.

## Rule for future sessions: keep adding prompts
Every development session that continues this project must append its user prompts here:
1. Create the next number (next: `33-<short-description>.md`) with the same header table
   (timestamp UTC, milestone, type, redactions) and the prompt **verbatim** in a `~~~~text`
   block. Include follow-ups, corrections and answers to clarification dialogs.
2. Add a row to the [chronological index](#chronological-index).
3. Put new inter-agent task messages in `agent-communication/NN-<run>.md`, copied from the
   sending session's actual `SendMessage` text.
4. Redact only secrets, emails and personal paths, marked `[REDACTED: <what>]`. Never
   commit raw transcripts (`%USERPROFILE%\.claude\projects\…\*.jsonl`).

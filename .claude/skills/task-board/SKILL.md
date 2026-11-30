---
name: task-board
description: Master-only. Shared task board (milestone 6). Create a board in boards/B###.json, add tasks with eligible agents and dependencies, notify the eligible agents with BOARD-OPEN over native SendMessage, let them claim and complete tasks themselves through Task-Board.ps1, recover failed or abandoned tasks, show status, and render html/board-B###.html.
argument-hint: "status [<board>] | create <request> | start <board> | recover <board> <task> | render <board>"
---

# Shared task board (master)

The board file `boards/B###.json` is the **only authority** on task state. Messages only
announce work and report back. Every change goes through `Task-Board.ps1`, which:
- locks the board with an OS file lock, so two agents can never own the same task;
- takes each caller's identity from its working directory, so no agent can act for another;
- refuses invalid transitions and duplicates.

Never edit a board file by hand, and never claim, complete or fail a task for a specialist.

`$ARGUMENTS` selects the action. Run every command from the project root, with the **Bash**
tool, exactly as shown. (A native call from the PowerShell tool drops embedded `"`
characters in Windows PowerShell 5.1.)

Write each command in full, starting with `powershell -NoProfile -File Task-Board.ps1`.
Don't use shell variables or other prefixes: a pre-approved permission rule matches only the
plain command. When you complete a task yourself, submit the text with `-ResultStdin` and a
heredoc, as in the worker loop below.

## status [<board>]
`powershell -NoProfile -File Task-Board.ps1 status` lists all boards. Add `-Board <board>`
for one board with every task and its result. Show the output as it is.

## create <request>
1. Turn the request into small, independent tasks. Each task needs:
   - a short self-contained description (it is all the worker sees);
   - its eligible agents;
   - dependencies, only if a task truly needs another task's result first.
2. Run `ListAgents`. Make eligible only agents that are listed. If an agent the request
   names is missing, tell the user and stop.
3. Create the board, then add the tasks. One Bash command with `&&` is fine:
   ```
   powershell -NoProfile -File Task-Board.ps1 create -Title '<title>'
   powershell -NoProfile -File Task-Board.ps1 add -Board <B###> -Id T1 -Description '<text>' -Eligible poem,joker [-DependsOn T0]
   ```
   Use the board ID printed by `create`. Task IDs are `T1`, `T2`, ….
4. Continue with **start**.

## start <board>
1. Run `ListAgents`. Collect every listed agent that is eligible for at least one task on
   the board (read `status -Board <board>`).
2. **In one turn**, send each of them one `BOARD-OPEN` message with
   `notify_when_idle: true`. Use the template below, filled in for that agent.
3. End your turn. Do not poll. Reports and idle notices arrive as new turns.

### BOARD-OPEN template (self-contained: running agents do not reload CLAUDE.md)
```
BOARD-OPEN <board> | to: <agent> | from: master
You are eligible for tasks on shared task board <board>. The board file is the authority; this message only tells you that work is available. Board tasks you are eligible for are part of your role, even outside your usual genre.
Work loop. Use the Bash tool, run it from your own folder, and do not cd:
1. Claim:  powershell -NoProfile -File ../Task-Board.ps1 claim -Board <board>
   - "CLAIMED <id> ... lease: <lease>" and "TASK: <text>": do that task yourself, now.
   - "NO-TASK" (exit code 3): go to step 4.
   - "REFUSED ...": do not repeat the same command; include the line in your report.
2. Submit with this heredoc form, always. The text between the two EOF lines is stored exactly, whatever characters it contains:
   powershell -NoProfile -File ../Task-Board.ps1 complete -Board <board> -Id <id> -Lease <lease> -ResultStdin <<'EOF'
   <your text, as many lines as needed>
   EOF
   The closing EOF must stand alone at the very start of its line, with no indentation.
   Do not use -Result: its backslash escaping can corrupt ASCII art.
   If you cannot do the task:  powershell -NoProfile -File ../Task-Board.ps1 fail -Board <board> -Id <id> -Lease <lease> -Reason '<short reason>'
3. Go back to step 1 at once. Hold one task at a time. Keep going until claim says NO-TASK.
4. Send master exactly one message, then stop:
   BOARD-REPORT <board> | from: <agent> | completed: <task ids or none> | failed: <task ids or none>
Rules:
- Act only as yourself. Never pass -Agent with another name, and never edit the board file.
- Never complete a task you did not claim.
- Do not message other specialists.
- If a command waits for permission, wait. Do not work around it.
```

## When a BOARD-REPORT or an idle notice arrives
Run `status -Board <board>` first. The board decides; the message does not. Then:
- **All tasks completed:** run `render`, and show the user the status output and the HTML
  path. If another session asked for this board, send it the same summary with
  `SendMessage` to its `from` address.
- **A task is `failed`:** run `recover` (see below). Then send `BOARD-OPEN` again to the
  eligible agents that have already reported, because they have stopped.
- **An idle notice arrives from an agent that still owns an `in_progress` task:** that
  agent ended its turn without finishing, so the task is abandoned. Run
  `recover <board> <task>` with `-Force`, then re-open the board as above. Ignore idle notices
  from agents that own nothing.
- **Pending tasks remain, but every eligible agent has reported:** re-open the board to
  them once. Never do a task yourself.

## recover <board> <task>
```
powershell -NoProfile -File Task-Board.ps1 recover -Board <board> -Id <task> [-Force] [-Reason '<why>']
```
- **Failed tasks:** go back to `pending`, while attempts remain (default 3; `-Force` allows
  one more).
- **In-progress tasks:** recovered only once their claim is older than `-StaleMinutes`
  (default 15) or with `-Force`.
- **The old lease becomes invalid,** so a late result from the previous owner is refused.

## render <board>
`powershell -NoProfile -File Task-Board.ps1 render -Board <board>` writes
`html/board-<board>.html`. The page is self-contained and offline, every text is
HTML-escaped, and it includes the event log. Never write that HTML yourself.

## Report to a requesting session
If another session asked you to run a board, send it the final `status -Board` output, the
HTML path, and which agent completed which task, using its `from` attribute as `to`.

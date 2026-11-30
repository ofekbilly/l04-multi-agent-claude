---
name: sentinel-board
description: Project Sentinel academic team (director, writer, publisher, detector, fixer, redteam): shared task-board worker loop, message formats and command paths for sessions in team/<role>/.
---

# Shared board procedure for the academic team

Every academic agent runs in `team/<role>/`. Run every command with the **Bash** tool **from your own
folder**, written in full exactly as shown (permission rules match the plain command; no `cd`, no shell
variables, no prefixes).

## Messages (plain text; the first line is the header)
```
BOARD-OPEN <board> | to: <agent> | from: director        (director -> worker, followed by this loop)
BOARD-REPORT <board> | from: <agent> | completed: <ids or none> | failed: <ids or none>
STATUS <topic> | from: <agent>                           (any short reply to the director or operator)
```
Reply to a message by using its `from` attribute as `to`. Talk only to `director` (and to a requesting
operator session). Never message another worker.

## Worker loop (after BOARD-OPEN)
1. Claim: `powershell -NoProfile -File ../../Task-Board.ps1 claim -Board <board>`
   - `CLAIMED <id> ... lease: <lease>` + `TASK: <text>`: do the task now, following your role Skills.
   - `NO-TASK` (exit code 3): go to step 4.  `REFUSED ...`: do not repeat it; report the line.
2. Submit a short result (what you did, which files, finding IDs) with the heredoc form, always:
   ```
   powershell -NoProfile -File ../../Task-Board.ps1 complete -Board <board> -Id <id> -Lease <lease> -ResultStdin <<'EOF'
   <your text>
   EOF
   ```
   The closing `EOF` stands alone at the start of its line. **Do not use the characters less-than,
   greater-than, round parentheses, backtick or dollar in the result text** (they make the command wait for
   a permission prompt); use square brackets. Put long content in your files, not in the result.
   If you cannot do the task: `powershell -NoProfile -File ../../Task-Board.ps1 fail -Board <board> -Id <id> -Lease <lease> -Reason '<short reason>'`
3. Go back to step 1 at once. Hold one task at a time.
4. Send `director` exactly one `BOARD-REPORT` line, then stop.

Read other tasks' results with `powershell -NoProfile -File ../../Task-Board.ps1 show -Board <board> -Id <id>`.
Never complete a task you did not claim, never pass `-Agent` with another name, never edit a board file.

## Shared tools (paths from team/<role>/)
- Build (G2): `powershell -NoProfile -File ../../report/tools/build.ps1 -Target <main|typography-test>`
  Exit 0 = clean, 1 = blocking findings, 2 = tool failure. Summary: `../../report/build/<target>.summary.txt`.
- Page images: `powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target <main|typography-test> -Dpi 70` writes `../../report/build/pages/<target>-<n>.png`; open them with the Read tool.
- QA scan (candidates only): `powershell -NoProfile -File ../../report/tools/qa-scan.ps1 -Family <family|all> -Target <main|typography-test>`
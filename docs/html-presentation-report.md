# HTML Presentation Report — Milestone 5

**Verdict: ✅ Done.**
- Rounds are rendered into self-contained HTML pages by a small deterministic script.
- The workflow was verified end to end on a **second computer**: launcher → `/mesh-check`
  (12/12) → `/creative-round` (C003, 3/3) → the master ran the renderer → `html/C003.html`.
- Every specialist text on the pages is byte-identical to what the specialist sent.

| | |
|---|---|
| Date | 2026-11-30 (times UTC) |
| Machine | Second computer: Windows 11 Pro, **Windows PowerShell 5.1 only (no PowerShell 7)**, Windows Terminal, Claude Code 2.1.330, Git 2.56, gh 2.106 |
| Sessions | Four fresh independent CLI sessions from `Start-Agents.ps1`, all `--permission-mode manual`, plus one operator (development) session that only messaged `master` |
| Renderer | [`Render-Round.ps1`](../Render-Round.ps1), tests in [`tests/Test-RenderRound.ps1`](../tests/Test-RenderRound.ps1) |

## 1. Cross-machine setup
| Check | Result |
|---|---|
| Clone, remote, branch | `origin` = `github.com/ofekbilly/l04-multi-agent-claude`, `main`, HEAD `797fe74` (the expected handoff commit), in sync with `origin/main` |
| GitHub access | `gh` signed in as the second collaborator (keyring, `repo` scope), `WRITE` permission |
| Commit identity | The second collaborator's own identity: global `user.name`, plus a repo-local no-reply `user.email` (issue 7). The partner's identity is not used |
| Launcher preflight | All checks pass, except "running inside a Claude Code session" when run from the operator session. That failure is expected, so the launcher was run from a normal terminal |

### Compatibility issues found and how they were handled
| # | Issue | Resolution |
|---|---|---|
| 1 | **No PowerShell 7.** The launcher falls back to `powershell` (5.1) for the agent tabs | Works unchanged, because `Start-Agents.ps1` is pure ASCII. The new scripts contain Hebrew, so they are saved as **UTF-8 with BOM** (5.1 reads BOM-less files as ANSI). A test enforces this |
| 2 | Execution policy: `LocalMachine = AllSigned`, `CurrentUser = RemoteSigned` | The effective policy is RemoteSigned. A `git clone` has no Mark-of-the-Web, so local scripts run. **No policy was changed** |
| 3 | **The painter session exited on its first launch.** It never registered and saved no transcript, so the cause is unknown | Restarted from its still-open tab with `..\Start-Agents.ps1 -Role painter` (agent mode, same name, cwd and mode). It was confirmed alone under that name before use |
| 4 | **Joker stopped mid-mesh on a permission prompt.** In `manual` mode it tried to Read `../.claude/skills/mesh-check/SKILL.md`, which is outside `joker/` | A human approved the read, and the run then finished 12/12. The read is not needed, because `MESH-START` already carries the rules. Approving or denying it is safe, but leaving it unanswered stalls that agent |
| 5 | Python console encoding is cp1255 (only affects tooling output) | The export scripts write UTF-8 explicitly. Nothing in the project depends on Python |
| 6 | The operator session ran from a different folder than the repo | No problem: `ListAgents`/`SendMessage` are machine-wide, so the operator pattern works from any folder |
| 7 | **GitHub refused the first push:** `push declined due to email privacy restrictions`. The account hides its email, and the commit was authored with the private address | The user chose the fix (prompt 23): a repo-local `user.email` set to the account's GitHub no-reply address, and the unpushed commit re-authored. The account's privacy setting and global Git config were left unchanged. Push without force |

## 2. Mesh check R1452 on the second computer
Exact messages: [`prompts/agent-communication/06-mesh-check-R1452.md`](../prompts/agent-communication/06-mesh-check-R1452.md).

The master's report, cross-checked against all four transcripts:

| from \ to | master | painter | poem | joker |
|---|---|---|---|---|
| master  | — | ✅ | ✅ | ✅ |
| painter | ✅ | — | ✅ | ✅ |
| poem    | ✅ | ✅ | — | ✅ |
| joker   | ✅ | ✅ | ✅ | — |

**12/12.** 32 messages in total (operator request, 3 MESH-START, 12 PING, 12 PONG,
3 MESH-REPORT, result). All 32 were delivered, with no duplicates and no loops.

Reported identities:

| Agent | Role | cwd |
|---|---|---|
| master | coordinator that delegates to painter, poem and joker | `.` |
| painter | ASCII art specialist | `painter/` |
| poem | Hebrew 4-line rhyming poems | `poem/` |
| joker | Hebrew joke writer | `joker` |

The run took 4 minutes instead of seconds only because joker waited on the permission prompt
(issue 4).

## 3. Creative round C003 "גשם ראשון" (first rain), delegation to HTML
Exact messages: [`prompts/agent-communication/07-creative-round-C003.md`](../prompts/agent-communication/07-creative-round-C003.md).
Record: [`rounds/C003.json`](../rounds/C003.json). Page: [`html/C003.html`](../html/C003.html).

| Time | Event |
|---|---|
| 12:56:01 | Operator → master: one request message |
| 12:56:10 | Master runs `ListAgents` and the pending-round check, then writes `rounds/C003.json` (all roles `pending`; approved in the tab) |
| 12:56:17–21 | 3 TASKs, **one model response** (all three share one assistant `message.id`), each with `notify_when_idle` |
| 12:56:26 / 28 / 30 | RESULTs from joker, poem, painter. All valid on attempt 1, no REVISE, 0 rejected |
| 12:56:45 | Master writes `status: completed` |
| 12:56:51 | Master runs `powershell -NoProfile -File Render-Round.ps1 -Round C003` (approved in the tab), which prints `C003  completed    3/3 -> …\html\C003.html` |
| 12:57:09 | Master → operator: summary with the renderer output |

**Authorship check:** for each role, the stored `content` is **byte-identical** to the body
of the RESULT message that specialist sent with `SendMessage` (painter, poem, joker: all
true). Each specialist sent exactly one RESULT.
**Render check:** re-running the renderer on this computer produced a file byte-identical to
the master's `html/C003.html`. `rounds/C001.json` and `rounds/C002.json` were not modified.
- **Later fix:** the final review then found that the CSS block inherited the script's CRLF
  line endings, while the rest of the page used LF.
- **Effect:** a fresh clone, where the pages are checked out as LF, would fail the "committed
  page is up to date" test.
- **Change:** the renderer now normalizes the CSS to LF, and all pages, C003 included, were
  re-rendered. Only the CSS line endings changed; every specialist text is untouched (the
  tests show this). A new test checks that pages contain no CR.

## 4. Tests
`powershell -NoProfile -File tests\Test-RenderRound.ps1` on Windows PowerShell
5.1.26100: **91 passed, 0 failed**. The tests cover:

| Area | What is checked |
|---|---|
| Real rounds | For C001, C002 and C003:<ul><li>Each role's text, decoded from the page, equals the JSON byte for byte</li><li>The round shows as completed</li><li>Raw UTF-8 Hebrew topic; `charset`/`lang`/`dir`; RTL `<p>` for the poem and joke; LTR `<pre>` for the art</li><li>Line count preserved</li><li>No scripts, links or URLs; ligatures disabled; print CSS; no BOM</li><li>The committed `html/` file is identical to a fresh render</li></ul> |
| Injection | `<script>`, `</pre>`, `</p>`, `<img onerror>`, `<iframe>`, quotes, `&amp;` and `{{ART}}` in the topic and in every role:<ul><li>None becomes live markup</li><li>The topic is escaped in `<title>`, `<h1>` and `aria-label`</li><li>Every text round-trips exactly</li></ul> |
| Special characters | A leading newline in the art survives the `<pre>` parser rule. Control characters become U+FFFD while tab is kept. Mixed Hebrew, English and digits stay in logical order |
| Status | Each record shape renders as follows; none is shown as completed:<ul><li>`incomplete`: banner, `[לא הושלם]` in the title, placeholder for the missing role</li><li>`pending`: 3 placeholders</li><li>"completed" with a pending role, with blank content, or with a role missing from `results`: shown as **inconsistent**</li><li>`invalid` role: its text is flagged "not accepted"</li></ul> |
| Malformed | Each of these exits 1 and writes **no page**:<ul><li>Truncated JSON, a JSON array, an empty file, invalid UTF-8, a missing file</li><li>Missing `topic`; round ID `../../evil` (path traversal)</li><li>`results` not an object; numeric `content`; a role entry not an object</li></ul> |
| Batch | One bad file does not stop the others, but the exit code is 1. A file name that doesn't match its round ID is refused. The index lists only renderable rounds. Output is deterministic. An unknown `-Round` is refused |
| Encoding | `Render-Round.ps1` has a UTF-8 BOM. Real pages contain no CR (LF only) |

The test run and review found three real problems, all fixed:
- **Renderer bug:** in `-Round` mode, a single-file result was unwrapped to a scalar, and
  `.Count` then failed under StrictMode on PS 5.1.
- **Test-design issue:** the comparison against the committed pages ignored that `-Path`
  mode omits the back link.
- **Line-ending bug:** the CSS in pages carried CR characters (see section 3).

## 5. Visual verification
Headless Microsoft Edge took the screenshots in [`screenshots/`](screenshots/) from the real
files. Claude inspected them visually and did not edit them.
- Desktop pages at 1280 px (C001, C002, C003, index).
- A 390 px phone width. Edge's headless minimum window is wider than that, so the page was
  framed in a 390 px iframe.
- A synthetic, clearly labelled **test fixture** (`C999`, not a real round) showing the
  incomplete, invalid and missing states and an escaped `<script>` topic.

`--print-to-pdf` of C001 produced two pages with black-on-white art, no decorative band, and
no card split across pages.

Problems found visually and fixed:
- The English subtitle touched the Hebrew heading.
- The ASCII art sat off-centre in the RTL page.
- The joke column was too narrow, so its lines wrapped.
- "ניסיון 1" (attempt 1) broke across lines.
- The phone layout was confirmed to have no horizontal overflow.

## 6. Limitations
- The serif Hebrew face depends on installed fonts. Windows has FrankRuehl/David; elsewhere
  the page falls back to Times New Roman or the system serif. The art uses Cascadia Mono or
  Consolas, falling back to the generic `monospace`.
- In `manual` mode the master's `rounds/` writes and its renderer command each need a human
  approval. A specialist that tries to read files outside its folder also prompts. No
  permission rules were added, on purpose.
- Rerunning the renderer on a record that has become malformed leaves the previous page in
  place (the script never deletes files). It reports the error, and the index drops that
  round.
- The poem's ASCII `"` and `—` look typographic in FrankRuehl. Only the glyphs differ: the
  characters are unchanged, as the tests show.

# Milestone 12 - chapter wave 3 (ch5, ch6, ch7) and early ch8 draft on board B009

The operator sent one board request to the director, written under the deadline and token constraints of prompt 45. The director opened board B009 and notified each worker only when its tasks became claimable. The writer recorded the design data (S1), with weights fixed before scoring. The publisher encoded the data in `figures/src/sentinel_plan.py`, with assertions for the weights, totals, sensitivity thresholds, the CPM critical path and R = P ֳ— I (P1), and drew the architecture and data-flow diagrams (P0). The writer closed the M11 TO-VERIFY items (K1) and wrote ch5, then ch6 and ch7 (W5, W67), and an early ch8, executive summary, keywords and abbreviations (X1). Then came detection (D1), red team (R1: NOT ACCEPTED), triage (T1), fixes (F1, recovered once after the fixer went idle), and rework tasks added by the director (W8ג€“W11, P2, P3, F2, V2, V3), then gates (G1). Result: 22/22; gates G2, G3, G4 and G11 (partial) PASS.

1. **Messages:** the exact text passed to `SendMessage` by the sending session, in send order, extracted from the local session transcripts (which are not committed). `notify` = sent with `notify_when_idle: true`. Recipient addresses are resolved to session names; the operator's pipe address is shown as `operator`.
2. **Commands:** every `Task-Board.ps1` or report-tool (`build.ps1`, `qa-scan.ps1`, `render-pages.ps1`) command the agents ran in this window, with the last three non-empty lines of its output.

Redactions: local absolute paths are replaced by `[REDACTED: local path]`, and the operator session's machine-derived name by `[operator session name]`.

Messages: **42**. Commands: **106**.

## 1. Messages

### 1. 2026-12-01T11:00:04Z - operator -> director

~~~~text
Board request from the operator: milestone 12, chapter wave 3 (ch5 Alternatives and architecture, ch6 Work plan, ch7 Risks), closure of the M11 TO-VERIFY items, and an early ch8 draft. Please run it with your sentinel-director Skill and send me one short gate report at the end.
Constraints: deadline today, and tokens are critical. Keep messages short and reference files, never paste them. No committee rounds, no mesh checks, no infrastructure tests. Builds: only ONE build of main may run at a time, since builds share report/build; the publisher builds typography-test only; main is built at the end of W5, W67 and F1, and in D1 and G1. Scores and risk values are design judgements, never measurements. Booklet chapters 7–9: ../../academic/sources/preparation-report-book_2.pdf.
1. Create board "Sentinel M12 - chapter wave 3" with these tasks:
S1, eligible writer: DESIGN DATA in ../../report/research/m12-design-data.md, as the single source of all ch5–ch7 numbers. (a) Decision criteria derived from the ch2 requirements, with weights summing to 1.0, recorded and dated BEFORE any score. (b) Three alternatives: A classical predictive ML, B single-LLM copilot, C multi-agent system with independent critique and human approval. Give each a 1–5 score per criterion with a one-line justification, and do not tune scores so that C wins. (c) WBS: 5 work packages with subtasks, deliverables, durations in weeks, dependencies and milestones over one implementation semester, plus validation and acceptance tied to the ch2 objectives. (d) RACI with Student A, Student B and the supervisor as approver, per booklet s.8.2, labelled as proposed. (e) Risk register from PRD s.16A, extended to cover data quality, hallucination, forecasting reliability, automation bias, privacy, integration, cost and adoption: P and I on 1–5, owner, mitigation, contingency and residual P and I. Do NOT compute totals, the critical path or R; the publisher computes them. Notify me nothing; the board shows completion.
P0, eligible publisher: ARCHITECTURE FIGURES from PRD architecture content: figures/tikz/ch5_architecture.tex (agents, data sources, numerical forecasting component kept separate from LLM reasoning, red-team critique, human approval gate, security boundary) and figures/tikz/ch5_dataflow.tex. Add them to a new note ../../report/figures/FIGURES-ch5-ch7.md.
P1, eligible publisher, depends on S1: COMPUTED DATA AND GRAPHS. Encode m12-design-data.md in figures/src/sentinel_plan.py with assertions: weights sum to 1.0, weighted totals, a one-at-a-time sensitivity analysis with renormalised weights and the exact weight thresholds at which the ranking changes, a CPM forward and backward pass giving the critical path and total duration, and R = P×I with residual R. Produce ch5_decision_scores, ch5_sensitivity, ch6_gantt (from the same schedule, critical path highlighted), ch7_risk_heatmap, and a TikZ ch6_wbs. Write every computed number into FIGURES-ch5-ch7.md for the writer to cite verbatim, labelled ILLUSTRATIVE or design judgement.
K1, eligible writer, depends on S1: TO-VERIFY CLOSURE of the M11 carried items (see ../../report/TODO.md, M11): for each claim that appears in the report, verify it, qualify it as an explicit assumption or limitation, or remove a nonessential claim. Never just drop a TO-VERIFY tag while keeping the claim. Reuse existing sources; do not expand the literature review. Record each decision in sources.md.
W5, eligible writer, depends on K1, P0 and P1: CHAPTER 5 in ch5-alternatives.tex, about 6–8 pages: the three alternatives with advantages, disadvantages and constraints; the criteria and the pre-recorded weights; the decision matrix and sensitivity, with the conditions under which the preferred alternative changes; the architecture and data flow; agent roles, data sources, forecasting components, security, uncertainty, validation and human gates; one illustrative end-to-end use case; contribution and limitations. Separate numerical prediction from LLM reasoning, and never assume that LLMs forecast reliably. Use only the numbers in FIGURES-ch5-ch7.md. Build main.
W67, eligible writer, depends on W5: CHAPTERS 6 AND 7. ch6-workplan.tex, about 3–4 pages: WBS, RACI, schedule, durations, dependencies, milestones, critical path, Gantt and acceptance activities. This is the proposed implementation plan, not the report's own schedule. ch7-risks.tex, about 2 pages: the scales, the register table with R and residual R, owners, and explicit mitigation and contingency for every R≥12, with the heat matrix. Build main and report the page counts of ch5–ch7.
X1, eligible writer, depends on W67: EARLY M13 DRAFT, with no QA in this board: ch8-summary.tex, the executive summary (250–350 words) with 5–7 keywords, and the abbreviations in front/. No author names and no ID numbers.
D1, eligible detector, depends on W67: DETECTION on main for ch5–ch7: run sentinel_plan.py and check every number in the text, tables and figures against it; arithmetic, sensitivity thresholds, critical path, R values; captions and references; BiDi and typography; cross-chapter consistency with ch2 and ch4. Also check whether the p.23 foot gap (F-077 follow-up) is a meaningful defect. Record real defects only.
R1, eligible redteam, depends on W67: RED TEAM of ch5–ch7 and m12-design-data.md: whether the alternatives are genuinely compared, weight and score bias, architecture against the requirements, the realism of the plan and RACI, risk coverage and residual risk, and overclaiming. Write qa/redteam/RT-B009-R1.md, using the actual board number.
T1, eligible detector, depends on D1 and R1: TRIAGE of the red-team review into findings, with reasons for any rejection.
F1, eligible fixer, depends on T1: FIX ROUND through each finding's locus: CLS, Skill, figure source, or ONE-PLACE via the report-writer Skill. Rebuild main.
V1, eligible detector, depends on F1: targeted VERIFY of the fixes, with one main build.
G1, eligible director, depends on V1 and X1: GATES with qa-super on main for ch5–ch7: G2, G3, G4, and the applicable BOOK p.34 items. Update gates.md and TODO.md.
2. Send BOARD-OPEN to the eligible agents.
3. When G1 is done, send me one short message: task results, ch5–ch8 page counts, computed headline numbers (totals, critical path length, top R), findings, gates, and what is open.
~~~~

### 2. 2026-12-01T11:01:07Z - director -> writer (notify)

~~~~text
BOARD-OPEN B009 | to: writer | from: director
Board "Sentinel M12 - chapter wave 3". Your tasks: S1 now, then K1, W5, W67 and X1 in dependency order. Rules: only one main build at a time, at the end of W5 and W67 only; tokens are critical, so keep results short. Worker loop from team/writer/:
1. powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
2. powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id ID -Lease LEASE -ResultStdin <<'EOF'
   short result, without less-than, greater-than, round parentheses, backtick or dollar
   EOF
   or fail with -Reason 'short reason'
3. Repeat from 1 until NO-TASK, then send director one BOARD-REPORT line.
~~~~

### 3. 2026-12-01T11:01:10Z - director -> publisher (notify)

~~~~text
BOARD-OPEN B009 | to: publisher | from: director
Board "Sentinel M12 - chapter wave 3". Your tasks: P0 now, then P1 after the writer's S1. Build typography-test only, never main. Keep results short. Worker loop from team/publisher/:
1. powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
2. powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id ID -Lease LEASE -ResultStdin <<'EOF'
   short result, without less-than, greater-than, round parentheses, backtick or dollar
   EOF
   or fail with -Reason 'short reason'
3. Repeat from 1 until NO-TASK, then send director one BOARD-REPORT line. I will re-open the board if P1 is not yet claimable when you stop.
~~~~

### 4. 2026-12-01T11:01:15Z - director -> operator

~~~~text
STATUS B009 | from: director - Board B009 has 13 tasks and is open to the writer [S1] and the publisher [P0]. To save tokens, the detector, redteam and fixer get BOARD-OPEN only when their tasks become claimable. Text is as sent, except round parentheses became square brackets, apostrophes were reworded, and R of at least 12 replaces the greater-or-equal sign. I added "build typography-test only" and "no main build" to the tasks where it applies, and the p.23 gap and heading_keep_sweep rerun to D1. Gate report after G1.
~~~~

### 5. 2026-12-01T11:04:38Z - writer -> director

~~~~text
BOARD-REPORT B009 | from: writer | completed: S1, K1 | failed: none
NO-TASK now; W5, W67 and X1 are waiting on dependencies. Send BOARD-OPEN again when they are released.
~~~~

### 6. 2026-12-01T11:23:35Z - publisher -> director

~~~~text
BOARD-REPORT B009 | from: publisher | completed: P0, P1 | failed: none
~~~~

### 7. 2026-12-01T11:23:38Z - director -> writer (notify)

~~~~text
BOARD-OPEN B009 | to: writer | from: director
W5 is claimable now [P0, P1 done]; W67 and X1 follow. Same worker loop with -Board B009. Numbers only from FIGURES-ch5-ch7.md. Build main only at the end of W5 and of W67.
~~~~

### 8. 2026-12-01T11:33:53Z - writer -> director

~~~~text
BOARD-REPORT B009 | from: writer | completed: W5, W67, X1 | failed: none
Page counts: ch5 8 pp, ch6 4 pp, ch7 3 pp; main CLEAN at 51 pp. Two layout issues are noted in the W67 result for QA.
~~~~

### 9. 2026-12-01T11:33:58Z - director -> detector (notify)

~~~~text
BOARD-OPEN B009 | to: detector | from: director
Board "Sentinel M12 - chapter wave 3". D1 is claimable now [W67 done; main 51 pp CLEAN]. T1 and V1 follow. The writer lists two layout issues in the W67 result: read it with powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id W67. Only one main build at a time. Tokens are critical, so record real defects only and keep results short. Same worker loop with -Board B009: claim, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 10. 2026-12-01T11:34:00Z - director -> redteam (notify)

~~~~text
BOARD-OPEN B009 | to: redteam | from: director
Board "Sentinel M12 - chapter wave 3". R1 is claimable now: red team of ch5 to ch7 and m12-design-data.md, written to qa/redteam/RT-B009-R1.md. Do not build main; read the existing build/main.pdf and its page images instead. Keep results short. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 11. 2026-12-01T11:36:12Z - redteam -> director

~~~~text
BOARD-REPORT B009 | from: redteam | completed: R1 | failed: none
~~~~

### 12. 2026-12-01T11:47:31Z - detector -> director

~~~~text
BOARD-REPORT B009 | from: detector | completed: D1, T1 | failed: none
D1: main is 51 pp, but G2 FAILS: F-078, blocking, is the 17.4 pt overfull abbreviations table from the X1 draft. Also F-079 [T4.1--T4.3 reversed; use \range], F-080 [CLS: \en lets SEC-03 break at its hyphen] and F-081 [ch5 lines 131-133, the source of C's advantage is misstated]. All ch5-ch7 numbers match sentinel_plan.py. heading_keep_sweep finds 0 faults, and no heading is stranded. The p23 gap is not present, so I closed that observation as not a defect. T1: RT-B009-R1 is triaged into F-082 to F-088, which is 6 major and 1 minor. Points 1 and 7 are merged and downgraded from blocking to major. Point 9 is rejected, because it is not reproduced on the current build.
~~~~

### 13. 2026-12-01T11:47:37Z - director -> fixer (notify)

~~~~text
BOARD-OPEN B009 | to: fixer | from: director
Board "Sentinel M12 - chapter wave 3". F1 is claimable now: fix F-078 to F-088 through each locus. F-078 is blocking: the abbreviations table from X1 is 17.4 pt overfull, and it fails G2. Accepting the detector's triage, I keep its downgrade of RT points 1 and 7 to major, but they must still be fixed in F1. Rebuild main once at the end. Keep results short. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 14. 2026-12-01T11:50:17Z - fixer -> director

~~~~text
NOTE B009 F1 | from: fixer | F-078 table file is outside the fixer write scope
report/front/abbreviations.tex is not in my write scope; my CLAUDE.md allows report/chapters/** only for ONE-PLACE edits, not front/. I will add the table-width rule to the report-writer Skill. The table itself needs the writer: for example, set the tabular to the text width with tabularx, using a wrapping X column for the full term. Until then G2 stays red on the main build. Everything else in F1 continues; findings that need m12-design-data.md data changes will also be left to the writer, as m12 is read-only for me.
~~~~

### 15. 2026-12-01T11:50:26Z - director -> fixer

~~~~text
STATUS B009 | from: director - Agreed. F-078's table now goes to the writer as W8; you add the Skill rule. In your F1 result, list any findings that need m12-design-data.md changes, with the change needed, so I can route them to the writer.
~~~~

### 16. 2026-12-01T11:50:28Z - director -> writer (notify)

~~~~text
BOARD-OPEN B009 | to: writer | from: director
New task W8 is claimable now: the blocking finding F-078, the overfull abbreviations table in front/abbreviations.tex. Do not build main; the fixer is building. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 17. 2026-12-01T11:51:04Z - writer -> director

~~~~text
BOARD-REPORT B009 | from: writer | completed: W8 | failed: none
I changed the abbreviations table to tabularx at text width. I did not record the fix in report/qa, because QA records are outside my write scope; please have it recorded. The wording is in the W8 result.
~~~~

### 18. 2026-12-01T11:51:08Z - director -> fixer

~~~~text
STATUS B009 | from: director - W8 is done: the writer set front/abbreviations.tex to tabularx at text width. Please record it as the corrective action in the F-078 finding file and the register within F1. The wording is in the W8 result: powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id W8. Your F1 main build then covers it.
~~~~

### 19. 2026-12-01T12:00:00Z - director -> fixer (notify)

~~~~text
BOARD-OPEN B009 | to: fixer | from: director
You went idle while owning F1, with no result, so I recovered it. Claim F1 again and continue from your files; do not redo finished fixes. Record the W8 correction in F-078, rebuild main once, complete F1 with the heredoc form, and list any findings that need m12-design-data.md changes. Worker loop: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009. If you are blocked on something, such as a permission prompt, say so in your BOARD-REPORT.
~~~~

### 20. 2026-12-01T12:02:55Z - fixer -> director

~~~~text
BOARD-REPORT B009 | from: fixer | completed: F1 | failed: none
~~~~

### 21. 2026-12-01T12:03:22Z - director -> writer (notify)

~~~~text
BOARD-OPEN B009 | to: writer | from: director
W9 is claimable now: the m12-design-data.md rework for F-082 to F-088, with the list in the F1 result. W10, the chapter update, follows after the publisher's P2. No main build in W9. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 22. 2026-12-01T12:03:25Z - director -> detector (notify)

~~~~text
BOARD-OPEN B009 | to: detector | from: director
V1 is claimable now. Verify the findings F1 lists as FIXED: F-078 [through W8], F-079, F-080 [CLS v0.12], F-081 and F-087's chapter part. Use one main build, unless the F1 build at CLS v0.12 is still the latest; then reuse it. F-082 to F-088 data rework goes through W9, P2 and W10, then you verify it in V2. The writer must not build main during W9, so V1 can build. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 23. 2026-12-01T12:03:27Z - director -> publisher (notify)

~~~~text
BOARD-OPEN B009 | to: publisher | from: director
New task P2, the recompute of sentinel_plan.py and the ch5 to ch7 figures. It becomes claimable when the writer completes W9, so a NO-TASK now is expected; I will re-open the board to you then. Build typography-test only. Same worker loop with -Board B009.
~~~~

### 24. 2026-12-01T12:03:35Z - publisher -> director

~~~~text
BOARD-REPORT B009 | from: publisher | completed: none | failed: none
~~~~

### 25. 2026-12-01T12:05:11Z - detector -> director

~~~~text
BOARD-REPORT B009 | from: detector | completed: V1 | failed: none
I reused the F1 build on CLS v0.12, which is newer than all sources: 51 pp, CLEAN, G2 passes, scan 0, no regression. F-078, F-079, F-080 and F-081 PASS and are now verified. The F-087 chapter part passes; the m12 sync is still open, so it stays fixed until V2. Note: the fixer's register rows for these findings had lost the Verified column, and I restored it.
~~~~

### 26. 2026-12-01T12:06:49Z - writer -> director

~~~~text
BOARD-REPORT B009 | from: writer | completed: W9 | failed: none
m12-design-data.md now has 4 alternatives: A+G, B, C- and C. It also has a new sensitivity specification, a residual-basis column, 18 risks, and a WBS with T1.0 before the semester, a T4.0 baseline task and an RB reserve week before M2. P2 must rerun sentinel_plan.py before W10.
~~~~

### 27. 2026-12-01T12:06:53Z - director -> publisher (notify)

~~~~text
BOARD-OPEN B009 | to: publisher | from: director
P2 is claimable now [W9 done]. m12-design-data.md now has 4 alternatives - A+G, B, C- and C - a new sensitivity specification, a residual-basis column, 18 risks, and WBS changes: T1.0 before the semester, a T4.0 baseline task and an RB reserve week before M2. Rerun sentinel_plan.py with its assertions, regenerate the 5 figures, and rewrite FIGURES-ch5-ch7.md with a changed-values list. Build typography-test only. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 28. 2026-12-01T12:19:03Z - publisher -> director

~~~~text
BOARD-REPORT B009 | from: publisher | completed: P2 | failed: none
~~~~

### 29. 2026-12-01T12:19:07Z - director -> writer (notify)

~~~~text
BOARD-OPEN B009 | to: writer | from: director
W10 is claimable now [P2 done]. Update ch5 to ch8 to the new FIGURES-ch5-ch7.md numbers, using its changed-values list, build main once, and report the page counts of ch5 to ch8. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 30. 2026-12-01T12:25:48Z - writer -> director

~~~~text
BOARD-REPORT B009 | from: writer | completed: W10 | failed: none
Main is CLEAN at 53 pp. Page counts: ch5 8, ch6 5, ch7 4, ch8 1. The ch6 and ch7 budgets are exceeded; ch7 grew to 18 risks with residual bases. For QA: the label C- renders as -C in RTL text, which is a CLS BiDi issue and is not fixed in the text.
~~~~

### 31. 2026-12-01T12:25:58Z - director -> detector (notify)

~~~~text
BOARD-OPEN B009 | to: detector | from: director
V2 is claimable now [W10 done; main 53 pp CLEAN; ch5 8, ch6 5, ch7 4, ch8 1 pp]. Verify F-082 to F-088 against sentinel_plan.py and the F1 rework list. Also record as a finding, if confirmed, the writer's report that the label C- renders as -C in RTL text; F2 and V3 follow for it. If the W10 build is the latest, reuse it. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 32. 2026-12-01T12:28:53Z - detector -> director

~~~~text
BOARD-REPORT B009 | from: detector | completed: V2 | failed: none
I reused the W10 build: 53 pp, CLEAN, scan 0. Every ch5-ch8 number matches sentinel_plan.py. F-082 to F-088 PASS and are verified. New finding F-089, major, CLS, open: the label C- renders as -C in RTL running text, confirmed on p35; the tables are fine. The cause is that the en command does not isolate the direction; there are 29 uses in ch5-ch7. Ready for F2 and V3.
~~~~

### 33. 2026-12-01T12:28:57Z - director -> fixer (notify)

~~~~text
BOARD-OPEN B009 | to: fixer | from: director
F2 is claimable now: F-089, major, CLS. The label C- renders as -C in RTL running text [p35]; tables are fine. The cause is that en does not isolate the direction; there are 29 uses in ch5 to ch7. Fix it in the CLS with a changelog line and a typography-test case, without breaking v0.7 to v0.12, then rebuild main once. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 34. 2026-12-01T12:40:52Z - fixer -> director

~~~~text
BOARD-REPORT B009 | from: fixer | completed: F2 | failed: none | F-089 stays open: no class-file fault was found, so the class stays v0.12; the writer must rename the C- label in ch5 to ch7 and the figure sources, see the F2 result
~~~~

### 35. 2026-12-01T12:41:12Z - director -> publisher (notify)

~~~~text
BOARD-OPEN B009 | to: publisher | from: director
P3 is claimable now: rename the label C- to C0 in the figure sources for F-089, regenerate the affected figures, and change no number. Typography-test only. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 36. 2026-12-01T12:41:13Z - director -> writer

~~~~text
BOARD-OPEN B009 | to: writer | from: director
New task W11: rename C- to C0 in ch5 to ch8 and m12-design-data.md for F-089, then build main once. It becomes claimable when the publisher completes P3; I will re-open the board to you then.
~~~~

### 37. 2026-12-01T12:44:20Z - publisher -> director

~~~~text
BOARD-REPORT B009 | from: publisher | completed: P3 | failed: none
~~~~

### 38. 2026-12-01T12:44:23Z - director -> writer (notify)

~~~~text
BOARD-OPEN B009 | to: writer | from: director
W11 is claimable now [P3 done]: rename C- to C0 in ch5 to ch8, the tables and m12-design-data.md, change no number, and build main once. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 39. 2026-12-01T12:48:12Z - writer -> director

~~~~text
BOARD-REPORT B009 | from: writer | completed: W11 | failed: none
C- is now C0 in ch5 to ch7 and m12-design-data.md, 60 replacements; no number changed. Main is CLEAN at 53 pp.
~~~~

### 40. 2026-12-01T12:48:16Z - director -> detector (notify)

~~~~text
BOARD-OPEN B009 | to: detector | from: director
V3 is claimable now. F2 found no CLS fault, so F-089 was fixed by renaming C- to C0: P3 changed the figure sources and W11 made 60 replacements in ch5 to ch7 and m12, with no number changed; main is 53 pp CLEAN. Reuse the W11 build if it is the latest. Verify that no C- remains in the text, tables or figures, that numbers still match sentinel_plan.py, and that the qa-BiDi check 5 grep is clean. Same worker loop with -Board B009: claim with powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009, complete with the heredoc form, repeat until NO-TASK, then one BOARD-REPORT line.
~~~~

### 41. 2026-12-01T12:49:52Z - detector -> director

~~~~text
BOARD-REPORT B009 | from: detector | completed: V3 | failed: none
F-089 PASS and verified: the C- to C0 rename. I reused the W11 build: 53 pp, CLEAN. The qa-BiDi check 5 grep finds 0 hits. No C- remains in the sources or the PDF text, figures included; the only hit is a stale .pyc. p35 renders C0 correctly. All ch5-ch7 numbers still match sentinel_plan.py. The last pending task is yours.
~~~~

### 42. 2026-12-01T12:51:02Z - director -> operator

~~~~text
GATE REPORT B009 | from: director | board complete, nothing blocking
Tasks: all 13 requested tasks are done, plus 9 that I added: W8 [F-078 table, outside the fixer scope]; W9, P2 and W10 [m12 data rework, recompute, chapter update for F-082 to F-088]; V2; F2, P3, W11 and V3 [the F-089 C- label, renamed C0 because no CLS fault was found]. F1 was recovered once after the fixer went idle.
Pages: main 53 pp CLEAN, CLS v0.12. ch5 8 [33-40], ch6 5 [41-45], ch7 4 [46-49], ch8 1 [50]. ch6 and ch7 are over budget by 1 and 2 pp; I accepted this because there are 18 risks with residual bases.
Computed results: 4 alternatives - C 3.70, C0 3.60, A+G 3.40, B 2.90; weights sum to 1.00. First place flips to C0 if K3 or K4 is below 0.056, or K6 or K7 is above 0.182, which is close to the fixed weights and stated as a limitation. The schedule is 14 semester weeks plus T1.0 in the 4 weeks before; the critical path is T1.0, T1.1, T1.2, T2.1, T2.2, RB, T3.3, then T4.1 to T4.3 and T5.1 to T5.2. The top R is 20, for AI-02. 11 of 18 risks are critical before mitigation and 3 after [AI-02, HUM-10, PRT-15 at residual R 12].
Findings: F-078 to F-089 are opened and all verified; F-078 was blocking; RT-B009-R1 became F-082 to F-088. The p.23 gap is closed as not a defect. The M11 TO-VERIFY items are handled in K1.
Gates on main: G2, G3, G4 PASS; G11 partial PASS for BOOK p.34 items 4, 5, 6 and 7.
Open for M13: QA of the ch8 summary, the abbreviations and the abstract [item 1].
~~~~

## 2. Commands
Last three non-empty output lines of each command.

### 1. 2026-12-01T11:00:09Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 create -Title 'Sentinel M12 - chapter wave 3'
CREATED B009 | title: Sentinel M12 - chapter wave 3
~~~~

### 2. 2026-12-01T11:00:17Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id S1 -Description 'DESIGN DATA in ../../report/research/m12-design-data.md, the single source of all ch5 to ch7 numbers. [a] Decision criteria derived from the ch2 requirements, with weights summing to 1.0, recorded and dated BEFORE any score. [b] Three alternatives: A classical predictive ML, B single-LLM copilot, C multi-agent system with independent critique and human approval. Give each a 1 to 5 score per criterion with a one-line justification, and do not tune scores so that C wins. [c] WBS: 5 work packages with subtasks, deliverables, durations in weeks, dependencies and milestones over one implementation semester, plus validation and acceptance tied to the ch2 objectives. [d] RACI with Student A, Student B and the supervisor as approver, per booklet s.8.2, labelled as proposed. [e] Risk register from PRD s.16A, extended to cover data quality, hallucination, forecasting reliability, automation bias, privacy, integration, cost and adoption: P and I on 1 to 5, owner, mitigation, contingency and residual P and I. Do NOT compute totals, the critical path or R; the publisher computes them. Scores and risk values are design judgements, never measurements. Booklet chapters 7 to 9: ../../academic/sources/preparation-report-book_2.pdf. No notification needed; the board shows completion.' -Eligible writer
ADDED S1 to B009 | eligible: writer | depends on: none
~~~~

### 3. 2026-12-01T11:00:19Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id P0 -Description 'ARCHITECTURE FIGURES from the PRD architecture content: figures/tikz/ch5_architecture.tex - agents, data sources, numerical forecasting component kept separate from LLM reasoning, red-team critique, human approval gate, security boundary - and figures/tikz/ch5_dataflow.tex. Add them to a new note ../../report/figures/FIGURES-ch5-ch7.md. Build typography-test only; never build main.' -Eligible publisher
ADDED P0 to B009 | eligible: publisher | depends on: none
~~~~

### 4. 2026-12-01T11:00:24Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id P1 -Description 'COMPUTED DATA AND GRAPHS. Encode m12-design-data.md in figures/src/sentinel_plan.py with assertions: weights sum to 1.0, weighted totals, a one-at-a-time sensitivity analysis with renormalised weights and the exact weight thresholds at which the ranking changes, a CPM forward and backward pass giving the critical path and total duration, and R = P x I with residual R. Produce ch5_decision_scores, ch5_sensitivity, ch6_gantt from the same schedule with the critical path highlighted, ch7_risk_heatmap, and a TikZ ch6_wbs. Write every computed number into FIGURES-ch5-ch7.md for the writer to cite verbatim, labelled ILLUSTRATIVE or design judgement. Build typography-test only; never build main.' -Eligible publisher -DependsOn S1
ADDED P1 to B009 | eligible: publisher | depends on: S1
~~~~

### 5. 2026-12-01T11:00:26Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id K1 -Description 'TO-VERIFY CLOSURE of the M11 carried items listed in ../../report/TODO.md under M11: LLM forecasting limit source, public-sector firm count, vendors for the ch4 survey, Du code link and Table A3 value, W5 Crossref title-only candidates, and the F-077 p.23 foot-gap cause is for the detector, not you. For each claim that appears in the report: verify it, qualify it as an explicit assumption or limitation, or remove a nonessential claim. Never just drop a TO-VERIFY tag while keeping the claim. Reuse existing sources; do not expand the literature review. Record each decision in sources.md. Do not build main.' -Eligible writer -DependsOn S1
ADDED K1 to B009 | eligible: writer | depends on: S1
~~~~

### 6. 2026-12-01T11:00:31Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id W5 -Description 'CHAPTER 5 in ../../report/chapters/ch5-alternatives.tex, about 6 to 8 pages: the three alternatives with advantages, disadvantages and constraints; the criteria and the pre-recorded weights; the decision matrix and sensitivity, with the conditions under which the preferred alternative changes; the architecture and data flow; agent roles, data sources, forecasting components, security, uncertainty, validation and human gates; one illustrative end-to-end use case; contribution and limitations. Separate numerical prediction from LLM reasoning, and never assume that LLMs forecast reliably. Use only the numbers in FIGURES-ch5-ch7.md. Include ch5_architecture, ch5_dataflow, ch5_decision_scores and ch5_sensitivity. Build main once at the end - only one main build may run at a time.' -Eligible writer -DependsOn K1,P0,P1
ADDED W5 to B009 | eligible: writer | depends on: K1, P0, P1
~~~~

### 7. 2026-12-01T11:00:37Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id W67 -Description 'CHAPTERS 6 AND 7. ../../report/chapters/ch6-workplan.tex, about 3 to 4 pages: WBS, RACI, schedule, durations, dependencies, milestones, critical path, Gantt and acceptance activities, with ch6_wbs and ch6_gantt. This is the proposed implementation plan, not the schedule of this report. ../../report/chapters/ch7-risks.tex, about 2 pages: the scales, the register table with R and residual R, owners, and explicit mitigation and contingency for every risk with R of 12 or more, with ch7_risk_heatmap. Use only the numbers in FIGURES-ch5-ch7.md. Build main once at the end and report the page counts of ch5, ch6 and ch7.' -Eligible writer -DependsOn W5
ADDED W67 to B009 | eligible: writer | depends on: W5
~~~~

### 8. 2026-12-01T11:00:41Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id X1 -Description 'EARLY M13 DRAFT, with no QA in this board: ../../report/chapters/ch8-summary.tex, the executive summary of 250 to 350 words with 5 to 7 keywords, and the abbreviations list in ../../report/front/. No author names and no ID numbers. Do not build main; the next main build in D1 includes it.' -Eligible writer -DependsOn W67
ADDED X1 to B009 | eligible: writer | depends on: W67
~~~~

### 9. 2026-12-01T11:00:43Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id D1 -Description 'DETECTION on main for ch5 to ch7: run figures/src/sentinel_plan.py and check every number in the text, tables and figures against it - arithmetic, sensitivity thresholds, critical path, R values; captions and references; BiDi and typography; cross-chapter consistency with ch2 and ch4. Also check whether the p.23 foot gap, the F-077 follow-up, is a meaningful defect, and run tests/heading_keep_sweep.py once. Record real defects only. One main build; only one main build may run at a time.' -Eligible detector -DependsOn W67
ADDED D1 to B009 | eligible: detector | depends on: W67
~~~~

### 10. 2026-12-01T11:00:45Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id R1 -Description 'RED TEAM of ch5 to ch7 and ../../report/research/m12-design-data.md with the report-redteam Skill: whether the alternatives are genuinely compared, weight and score bias, architecture against the requirements, the realism of the plan and RACI, risk coverage and residual risk, and overclaiming. Write qa/redteam/RT-B009-R1.md. Do not build main.' -Eligible redteam -DependsOn W67
ADDED R1 to B009 | eligible: redteam | depends on: W67
~~~~

### 11. 2026-12-01T11:00:49Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id T1 -Description 'TRIAGE of the red-team review RT-B009-R1.md into findings, with reasons for any rejection.' -Eligible detector -DependsOn D1,R1
ADDED T1 to B009 | eligible: detector | depends on: D1, R1
~~~~

### 12. 2026-12-01T11:00:53Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id F1 -Description 'FIX ROUND through the locus of each finding: CLS, Skill, figure source, or ONE-PLACE via the report-writer Skill. Rebuild main once; only one main build may run at a time.' -Eligible fixer -DependsOn T1
ADDED F1 to B009 | eligible: fixer | depends on: T1
~~~~

### 13. 2026-12-01T11:00:57Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id V1 -Description 'Targeted VERIFY of the F1 fixes, with one main build; update the register and record any regression.' -Eligible detector -DependsOn F1
ADDED V1 to B009 | eligible: detector | depends on: F1
~~~~

### 14. 2026-12-01T11:01:01Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id G1 -Description 'GATES with qa-super on main for ch5 to ch7: G2, G3, G4, and the applicable BOOK p.34 items. Update gates.md and TODO.md.' -Eligible director -DependsOn V1,X1
ADDED G1 to B009 | eligible: director | depends on: V1, X1
~~~~

### 15. 2026-12-01T11:01:12Z - writer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id S1 -Lease 04a639ff -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 16. 2026-12-01T11:01:12Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id P0 -Lease 00fd540c -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 17. 2026-12-01T11:02:54Z - publisher

~~~~text
$ F=../../report/tests/typography-test.tex; cat > [REDACTED: local path] <<'EOF'
% Compile check for the chapter 5 TikZ figures [board B009, task P0]; see figures/FIGURES-ch5-ch7.md.
\section{איורי הפרק החמישי: ארכיטקטורה וזרימת נתונים}
איור~\ref{fig:ch5-architecture} מציג את הארכיטקטורה המוצעת, ואיור~\ref{fig:ch5-dataflow} מציג מחזור ניטור אחד. שניהם תכנון מוצע ולא מערכת קיימת.

\begin{figure}[htbp]
  \input{figures/tikz/ch5_architecture.tex}
  \caption{הארכיטקטורה המוצעת: מנוע חיזוי מספרי נפרד מהסקת המסקנות של מודל השפה, ביקורת הצוות האדום ושער אישור אנושי בתוך גבול אבטחה}
  \label{fig:ch5-architecture}
\end{figure}

\begin{figure}[htbp]
  \input{figures/tikz/ch5_dataflow.tex}
  \caption{זרימת הנתונים במחזור ניטור אחד: משיכת נתונים, זיהוי, חיזוי, המלצה, ביקורת, החלטה ותיעוד}
  \label{fig:ch5-dataflow}
\end{figure}

EOF
python -c "
import sys;p=sys.argv[1];s=open(sys.argv[2],encoding='utf-8').read()
b=open(p,'rb').read().decode('utf-8');crlf='\r\n' in b
if crlf: s=s.replace('\n','\r\n')
m=chr(92)+'section{תיבות וקוד}'
assert b.count(m)==1;b=b.replace(m,s+m);open(p,'wb').write(b.encode('utf-8'));print('ok',crlf)" $F [REDACTED: local path]
powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -15
figures: 5 script(s) regenerated
BUILD typography-test | pages: 18 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 18. 2026-12-01T11:03:09Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id S1 -Lease 04a639ff -ResultStdin <<'EOF'
report/research/m12-design-data.md written. a: 7 criteria K1-K7 from REQ-01 to REQ-09, weights sum 1.00, fixed 2026-12-01 before scoring, self-declared. b: A, B, C scored 1-5 with one-line reasons; C forecasting capped at A level since C reuses A as a tool; sensitivity inputs for K1, K3, K7. c: 5 WPs, 12 tasks, durations and dependencies, milestones M1-M4, validation table O1-O6. d: RACI proposed, supervisor A everywhere, 6 R each. e: 12 risks, PRD 8 plus FC-09, HUM-10, PRIV-11, DAT-12, with owner, mitigation, contingency, residual P and I. No totals, critical path or R computed.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id K1 -Lease bb041394 -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 19. 2026-12-01T11:03:58Z - publisher

~~~~text
$ powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -2; pdftotext -layout ../../report/build/typography-test.pdf - 2>/dev/null | grep -n -E "SECURITY BOUNDARY|Ingest|\f" | grep -E "SECURITY|Ingest" ; python -c "
import subprocess;t=subprocess.run(['pdftotext','../../report/build/typography-test.pdf','-'],capture_output=True,text=True,encoding='utf-8').stdout.split(chr(12))
print([i+1 for i,p in enumerate(t) if 'BOUNDARY' in p or 'Ingest' in p])"
    import subprocess;t=subprocess.run(['pdftotext','../../report/build/typography-test.pdf','-'],capture_output=True,text=True,encoding='utf-8').stdout.split(chr(12))
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'split'
~~~~

### 20. 2026-12-01T11:04:30Z - publisher

~~~~text
$ python - ../../report/figures/tikz/ch5_architecture.tex ../../report/figures/tikz/ch5_dataflow.tex <<'PYEOF'
import sys
B = chr(92)
def rep(p, pairs):
    t = open(p, encoding='utf-8').read()
    for a, b in pairs:
        assert t.count(a) == 1, a
        t = t.replace(a, b)
    open(p, 'w', encoding='utf-8').write(t)
rep(sys.argv[1], [
    ('organisation environment, least privilege}', 'organisation environment}'),
    ('[stage, text width=14mm, minimum height=46mm]', '[stage, text width=16mm, minimum height=46mm]'),
    ('{Read-only' + B*2 + ' connectors' + B*2, '{Read-only' + B*2 + ' ' + B + 'mbox{connectors}' + B*2),
    ('EVM, Monte Carlo,' + B*2 + ' ML; no LLM}', 'EVM, ML,' + B*2 + ' Monte Carlo' + B*2 + ' ' + B + 'textbf{no LLM}}'),
    ('[back] ([xshift=3mm]rt.north) -- ([xshift=3mm]rsn.south);',
     '[back] ([xshift=3mm]rt.north) -- node[right, font=' + B + 'sffamily' + B + 'scriptsize, text=Slate]{revise} ([xshift=3mm]rsn.south);'),
])
rep(sys.argv[2], [
    ('out: project records', 'out: records'),
    ('out: early signals', 'out: signals'),
    ('out: overrun forecast', 'out: forecast'),
    ('out: scenarios, action', 'out: scenarios'),
])
print('ok')
PYEOF
powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -2 && powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1
BUILD typography-test | pages: 18 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
RENDERED 18 page(s) of typography-test at 110 dpi -> build/pages/
~~~~

### 21. 2026-12-01T11:04:32Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id K1 -Lease bb041394 -ResultStdin <<'EOF'
All M11 TO-VERIFY items closed; zero TO-VERIFY left in chapters. Verified: Du code link expired, HTTP 410 on 2026-12-01, now stated in ch3 l.247; Du Table A3 value 74.0 +- 4.3 confirmed on the p.14 image. Qualified as declared limitations: LLM forecasting source in the ch3 assumption box, public-sector count in the ch4 market box, vendor coverage in the ch4 review limits. W5 title-only candidates not used. Decisions table added to sources.md; flagship s.9 and market-assumptions updated. GOV-08 TO-VERIFY stays in design data for W67. F-077 left to the detector. No build.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED K1 | board: B009 | agent: writer | board progress 2/13
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: writer | completed 2/13 | in progress 1 | pending 10 | failed 0
~~~~

### 22. 2026-12-01T11:05:46Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id P0 -Lease 00fd540c -ResultStdin <<'EOF'
Delivered figures/tikz/ch5_architecture.tex - data sources, read-only connectors, monitor agents, a violet numerical forecasting engine with no LLM feeding one way into the LLM reasoning agent, a red-team revise loop, a human approval gate, an audit log and a dashed security boundary - and figures/tikz/ch5_dataflow.tex with 7 numbered steps from ingest to act and log. Labels fig:ch5-architecture and fig:ch5-dataflow, captions and usage are in figures/FIGURES-ch5-ch7.md. typography-test built CLEAN, 18 pp; page 13 image checked: no overlaps, centred. main was not built.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id P1 -Lease ae4cf508 -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 23. 2026-12-01T11:09:07Z - publisher

~~~~text
$ SP=[REDACTED: local path] cat > $SP/p1sec.tex <<'EOF'
% Compile check for the ch5 to ch7 computed figures [board B009, task P1]; numbers in
% figures/FIGURES-ch5-ch7.md, all computed in figures/src/sentinel_plan.py.
\section{איורים מחושבים לפרקים החמישי עד השביעי}
איורים~\ref{fig:ch5-decision-scores} ו-\ref{fig:ch5-sensitivity} מציגים את מטריצת ההחלטה ואת בדיקת הרגישות, איורים~\ref{fig:ch6-wbs} ו-\ref{fig:ch6-gantt} מציגים את תוכנית העבודה, ואיור~\ref{fig:ch7-risk-heatmap} מציג את מפת הסיכונים. כל הערכים שיקול דעת תכנוני להמחשה.

\begin{figure}[htbp]
  \centering
  \includegraphics{ch5_decision_scores.pdf}
  \caption{הציון המשוקלל של שלוש החלופות לפי שבעת הקריטריונים (שיקול דעת תכנוני, להמחשה)}
  \label{fig:ch5-decision-scores}
\end{figure}

\begin{figure}[htbp]
  \centering
  \includegraphics{ch5_sensitivity.pdf}
  \caption{רגישות הציון המשוקלל למשקלי \en{K1}, \en{K3} ו-\en{K7}, משקל אחד בכל פעם (להמחשה)}
  \label{fig:ch5-sensitivity}
\end{figure}

\begin{figure}[htbp]
  \input{figures/tikz/ch6_wbs.tex}
  \caption{מבנה פירוק העבודה לסמסטר של \num{14} שבועות (שיקול דעת תכנוני, להמחשה)}
  \label{fig:ch6-wbs}
\end{figure}

\begin{figure}[htbp]
  \centering
  \includegraphics{ch6_gantt.pdf}
  \caption{תרשים גאנט עם הנתיב הקריטי, אבני הדרך ושבוע הרזרבה (להמחשה)}
  \label{fig:ch6-gantt}
\end{figure}

\begin{figure}[htbp]
  \centering
  \includegraphics{ch7_risk_heatmap.pdf}
  \caption{מפת הסיכונים לפני הטיפול ואחריו לפי $R = P \times I$ (שיקול דעת תכנוני, להמחשה)}
  \label{fig:ch7-risk-heatmap}
\end{figure}

EOF
python -c "
import sys;p=sys.argv[1];s=open(sys.argv[2],encoding='utf-8').read()
b=open(p,'rb').read().decode('utf-8');s=s.replace('\n','\r\n')
m=chr(92)+'section{תיבות וקוד}'
assert b.count(m)==1;b=b.replace(m,s+m);open(p,'wb').write(b.encode('utf-8'));print('ok')" ../../report/tests/typography-test.tex $SP/p1sec.tex
powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -6
  ERROR: ./figures/tikz/ch6_wbs.tex:49: Package pgf Error: No shape named `T5' is known.
  ERROR: ./figures/tikz/ch6_wbs.tex:51: Package pgf Error: No shape named `T5' is known.
RESULT: BLOCKING FINDINGS (12) - gate G2 fails
~~~~

### 24. 2026-12-01T11:12:18Z - publisher

~~~~text
$ F=../../report/figures/src/ch6_wbs.py; python - $F <<'EOF'
import sys;p=sys.argv[1];t=open(p,encoding='utf-8').read()
a='''        lines.append(rf"  \\node[{style}] ({tid}) at'''
b='''        node = tid.replace(".", "-")  # a dot in a node name breaks anchors
        lines.append(rf"  \\node[{style}] ({node}) at'''
assert t.count(a)==1;t=t.replace(a,b)
a2='''|- ({tid}.west);")'''
assert t.count(a2)==1;t=t.replace(a2,'''|- ({node}.west);")''')
open(p,'w',encoding='utf-8').write(t);print('ok')
EOF
powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -4
  ERROR: ./figures/tikz/ch6_wbs.tex:49: Package pgf Error: No shape named `T5' is known.
  ERROR: ./figures/tikz/ch6_wbs.tex:51: Package pgf Error: No shape named `T5' is known.
RESULT: BLOCKING FINDINGS (12) - gate G2 fails
~~~~

### 25. 2026-12-01T11:14:13Z - publisher

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -4; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1; for i in $(seq 12 22); do pdftotext -f $i -l $i -enc UTF-8 ../../report/build/typography-test.pdf - 2>/dev/null | grep -q -E "Weights fixed|weight of K1|Sentinel implementation|semester week|Before mitigation" && echo page $i; done
page 13
page 14
page 15
~~~~

### 26. 2026-12-01T11:16:51Z - publisher

~~~~text
$ cd [REDACTED: local path] S=../../report/figures/src; python - $S <<'EOF'
import sys,os
d=sys.argv[1]
def rep(f,pairs):
    p=os.path.join(d,f);t=open(p,encoding='utf-8').read()
    for a,b in pairs:
        assert t.count(a)==1,(f,a);t=t.replace(a,b)
    open(p,'w',encoding='utf-8').write(t)
rep('ch5_decision_scores.py',[
('''key = "   ".join(f"{kid} {lab} {p.fmt(w)}" for kid, lab, w in p.CRITERIA)
ax.set_title("Weights fixed before scoring:\\n" + key, fontsize=6, color=C["Slate"], loc="left",
             wrap=True)
fig.text(0.99, 0.01, "ILLUSTRATIVE: design judgement", ha="right", va="bottom", fontsize=6.5,
         color=C["Slate"], fontweight="bold")''',
'''# Weight key in two explicit lines [automatic wrapping broke it mid-name, page image P1].
keys = [f"{kid} {lab} {p.fmt(w)}" for kid, lab, w in p.CRITERIA]
ax.set_title("ILLUSTRATIVE: design judgement. Weights fixed before scoring:\\n"
             + "   ".join(keys[:4]) + "\\n" + "   ".join(keys[4:]),
             fontsize=6, color=C["Slate"], loc="left")'''),
])
rep('ch6_gantt.py',[
('''        ax.text(sch["LF"] + 0.08, y, f"float {sch['float']}", ha="left", va="center",''',
'''        # Left of the bar: right of it the text hit the milestone labels [page image P1].
        ax.text(sch["ES"] - 0.1, y, f"float {sch['float']}", ha="right", va="center",'''),
('''ax.legend(handles, [f"critical path [bold ID], {p.PROJECT_WEEKS} weeks", "task with float",
                    "float [weeks]", "milestone"],
          loc="lower left", fontsize=6, ncol=2, frameon=False, bbox_to_anchor=(0, -0.32))
fig.text(0.99, 0.01, "ILLUSTRATIVE: design judgement", ha="right", va="bottom", fontsize=6.5,
         color=C["Slate"], fontweight="bold")''',
'''fig.legend(handles, [f"critical path [bold ID], {p.PROJECT_WEEKS} weeks", "task with float",
                     "float [weeks]", "milestone"],
           loc="outside lower center", fontsize=6, ncol=4, frameon=False)
ax.text(p.SEMESTER_WEEKS - 0.1, -0.7, "ILLUSTRATIVE: design judgement", ha="right", va="center",
        fontsize=6.5, color=C["Slate"], fontweight="bold")'''),
])
rep('ch6_wbs.py',[
('TASK_DY = 0.95 ','TASK_DY = 1.25 '),
('''text width=19mm,",
    r"               minimum height=9mm, align=center,''','''text width=19mm,",
    r"               minimum height=9mm, align=flush center,'''),
('''text width=15.5mm,",
    r"                 minimum height=7.5mm, align=left,''','''text width=16.5mm,",
    r"                 minimum height=10.5mm, align=flush left,'''),
('''x - 0.78:.2f}''','''x - 0.83:.2f}'''),
('''p.PROJECT_WEEKS} weeks, {p.RESERVE_WEEKS} reserve week}};",''','''p.PROJECT_WEEKS} weeks, {p.RESERVE_WEEKS} reserve week}};",'''),
])
print('ok')
EOF
powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -2; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1
BUILD typography-test | pages: 19 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
RENDERED 19 page(s) of typography-test at 110 dpi -> build/pages/
~~~~

### 27. 2026-12-01T11:18:53Z - publisher

~~~~text
$ F=../../report/figures/src/ch6_wbs.py; sed -i 's/^TASK_DY = 0.95 /TASK_DY = 1.25 /; s/x - 0.78:.2f/x - 0.83:.2f/' $F && grep -n "TASK_DY =\|x - 0.83" $F; powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -2; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
RENDERED 19 page(s) of typography-test at 110 dpi -> build/pages/
[This command modified 1 file you've previously read: ..\..\report\figures\src\ch6_wbs.py. Call Read before editing.]
~~~~

### 28. 2026-12-01T11:20:50Z - publisher

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -2; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1
BUILD typography-test | pages: 19 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
RENDERED 19 page(s) of typography-test at 110 dpi -> build/pages/
~~~~

### 29. 2026-12-01T11:23:28Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id P1 -Lease ae4cf508 -ResultStdin <<'EOF'
figures/src/sentinel_plan.py encodes m12-design-data.md with exact fractions and asserts. Results: weights sum 1.00; totals C 4.00, A 3.40, B 2.90. First place changes only at K7 = 4/13, about 0.308, where A leads, and at K6 = 4/7, about 0.571, where B leads; A and B swap second place at K3 13/30, K5 2/5 and K6 7/25; K1, K2 and K4 never change the order. CPM: 13 weeks, 1 reserve week; critical path T1.1 T1.2 T2.1 T2.2 T3.3 T4.1 plus T4.3 T5.1 T5.2; float 1 for T3.1, T3.2 and T4.2; milestones M1 week 3, M2 week 8, M3 week 10, M4 week 13. Risk: 9 of 12 critical before mitigation, 0 after, max residual 9 for FC-09. Figures ch5_decision_scores, ch5_sensitivity, ch6_gantt, ch7_risk_heatmap and a generated TikZ ch6_wbs. All numbers, labels and captions are in FIGURES-ch5-ch7.md, labelled design judgement and ILLUSTRATIVE. Note for the writer: the booklet advises a reserve before each milestone, but the plan leaves only one reserve week, at the end. typography-test built CLEAN, 19 pp; pages 13 to 15 checked; main not built.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED P1 | board: B009 | agent: publisher | board progress 4/13
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: publisher | completed 4/13 | in progress 0 | pending 9 | failed 0
~~~~

### 30. 2026-12-01T11:23:41Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cd ../..; find report -name "FIGURES-ch5*"
<your text, exactly as it should be stored>
EOF
report/figures/FIGURES-ch5-ch7.md
~~~~

### 31. 2026-12-01T11:25:52Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../report/tools/build.ps1 -Target main 2>&1 | tail -15
figures: 11 script(s) regenerated
BUILD main | pages: 46 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 32. 2026-12-01T11:28:04Z - writer

~~~~text
$ cd ../../report && powershell -NoProfile -File tools/render-pages.ps1 -Target main -Dpi 70 2>&1 | tail -2; ls build/pages | wc -l
RENDERED 46 page(s) of main at 70 dpi -> build/pages/
65
~~~~

### 33. 2026-12-01T11:28:21Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W5 -Lease 7c571c7d -ResultStdin <<'EOF'
ch5 written, about 7 pp.: alternatives A, B, C with advantages, disadvantages and constraints; tab:ch5-criteria K1-K7 with weights fixed before scoring; eq:ch5-score and tab:ch5-matrix with totals 3.40, 2.90, 4.00; sensitivity table plus exact flip points K7 4/13 and K6 4/7 for first place; architecture, agent roles, numerical engine kept apart from LLM reasoning, security, uncertainty, illustrative SYNTHETIC use case, validation, innovation and limitations box. All four figures included. Numbers only from FIGURES-ch5-ch7.md. Main build CLEAN, 46 pp., 0 errors, 0 undefined, 0 overfull.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W67 -Lease d33e4cbd -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 34. 2026-12-01T11:29:46Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../report/tools/build.ps1 -Target main 2>&1 | tail -3; cd ../../report && grep -o "chapter}{\\\\numberline {[5-8]}[^}]*}{[0-9]*" build/main.toc 2>/dev/null || grep -n "chapter" build/main.toc | sed -n 5,9p | cut -c1-160
BUILD main | pages: 51 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
grep: build/main.toc: No such file or directory
~~~~

### 35. 2026-12-01T11:32:10Z - writer

~~~~text
$ powershell -NoProfile -File tools/render-pages.ps1 -Target main -Dpi 70 2>&1 | tail -1
RENDERED 51 page(s) of main at 70 dpi -> build/pages/
~~~~

### 36. 2026-12-01T11:32:30Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W67 -Lease d33e4cbd -ResultStdin <<'EOF'
ch6: WBS figure and table with 12 tasks, durations, dependencies; proposed RACI; CPM result 13 weeks, critical path, float, 1 reserve week at the end stated as a limitation; milestones M1-M4; acceptance activities for O1-O6. ch7: scales, eq:ch7-risk, register of 12 risks with owners, R and residual R; mitigation and contingency table for all 9 critical risks; heat map; GOV-08 qualified as an assumption, no TO-VERIFY. Numbers only from FIGURES-ch5-ch7.md. Main build CLEAN, 51 pp. Page counts: ch5 8 pp. 33-40, ch6 4 pp. 41-44, ch7 3 pp. 45-47. For QA: ch6 tab:ch6-wbs range T4.1--T4.3 renders reversed in RTL; ch7 p.46 SEC-03 breaks at its hyphen.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id X1 -Lease 339c66ab -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 37. 2026-12-01T11:33:48Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id X1 -Lease 339c66ab -ResultStdin <<'EOF'
Early M13 draft, not reviewed, not built. ch8: main findings across ch2 to ch7, readiness subject to data, 3 immediate actions T1.1 data contract with DAT-12 size check, T2.1 baselines, plan approval with the supervisor. front/abstract.tex: executive summary of about 265 words in one block, background, problem, solution, outputs and milestones, plus 7 keywords. front/abbreviations.tex: 16 abbreviations, alphabetical, table form. No author names or ID numbers. The ch8 three-step strip figure from the PRD is not included; publisher scope.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED X1 | board: B009 | agent: writer | board progress 7/13
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: writer | completed 7/13 | in progress 0 | pending 6 | failed 0
~~~~

### 38. 2026-12-01T11:34:03Z - redteam

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id R1 -Lease 9f10264d -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 39. 2026-12-01T11:34:04Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id W67
    "claimed":  "2026-12-01 11:28:23 UTC",
    "finished":  "2026-12-01 11:32:32 UTC"
}
~~~~

### 40. 2026-12-01T11:34:12Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File tools/build.ps1 -Target main 2>&1 | tail -2; powershell -NoProfile -File tools/qa-scan.ps1 -Family all -Target main 2>&1 | grep -v "candidates: 0" | tail -8; cd figures/src && python sentinel_plan.py 2>&1 | tail -60
  HUM-10: R 12 residual 6 critical True
  PRIV-11: R 12 residual 3 critical True
  DAT-12: R 12 residual 8 critical True
~~~~

### 41. 2026-12-01T11:36:07Z - redteam

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id R1 -Lease 9f10264d -ResultStdin <<'EOF'
Written report/qa/redteam/RT-B009-R1.md. NOT ACCEPTED: 1 blocking, 6 major, 2 minor. BLOCKING: ch5 C lead is circular and separable - K3 restates REQ-05 red team, the whole lead is K3 plus K4 and without them A and C tie at 3.571; an A plus gate and log alternative is missing; C gets K4 5 despite the ch3 over-trust riskalert. Major: sensitivity tests weights not scores and no joint K3-K4 case; ch7 residuals credit unproven mitigations so none critical is unearned; register misses H3 failure, key person, partner PMO, model change, schedule risk; plan has a 1-week data contract, a 2-week pilot with no baseline, self-validation in T4.1 and T4.2, partner absent from RACI; abstain and certainty commitments lack REQ IDs; innovation has no falsification test. All arithmetic verified: S_j, sensitivity, CPM, R values.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED R1 | board: B009 | agent: redteam | board progress 8/13
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: redteam | completed 8/13 | in progress 1 | pending 4 | failed 0
~~~~

### 42. 2026-12-01T11:44:07Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File tools/render-pages.ps1 -Target main -Dpi 70 2>&1 | tail -1; cd build/pages && python -c "
from PIL import Image
pp=[7]+list(range(33,48))
ims=[Image.open(f'main-{p:02d}.png') for p in pp]
w,h=ims[0].size
s=Image.new('RGB',(w*8,h*2),'white')
for i,im in enumerate(ims): s.paste(im,((i%8)*w,(i//8)*h))
s.save(r'[REDACTED: local path]')
"
RENDERED 51 page(s) of main at 70 dpi -> build/pages/
~~~~

### 43. 2026-12-01T11:45:37Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id D1 -Lease d4d95bdd -ResultStdin <<'EOF'
One main build, CLS v0.11: 51 pp, but G2 FAILS on one overfull box; the scan finds no other candidates. heading_keep_sweep: 20 positions, 0 faults.
Findings recorded:
F-078 blocking: the abbreviations table from the X1 draft is 17.4 pt overfull and fails G2.
F-079 minor: ch6 line 45 renders T4.1--T4.3 reversed; it should use the range command.
F-080 minor, CLS: the en command allows a break at an explicit hyphen, which splits SEC-03 on p46.
F-081 minor: ch5 lines 131-133 misstate where C's advantage over A and B comes from.
Verified as correct against sentinel_plan.py: decision matrix A 3.40, B 2.90, C 4.00; sensitivity table and thresholds 4/13, 4/7, 0.433, 0.400, 0.280, 0.419; CPM 13 weeks with 1 reserve week, critical path, floats, milestone weeks 3, 8, 10, 13; all 12 risk R values, the 9 critical risks, residual scores with their P times I, maximum residual 9. REQ and O references match ch2.
No stranded heading among 66. The p23 gap is not present; the remaining short pages are chapter ends, front matter, floats and the expected F-077 pairs, so it is not a meaningful defect and the observation is closed.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id T1 -Lease d696f1d9 -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 44. 2026-12-01T11:47:24Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id T1 -Lease d696f1d9 -ResultStdin <<'EOF'
RT-B009-R1 triaged into F-082 to F-088, all open; quotes and arithmetic checked against the source.
F-082 major, SKILL: red-team points 1 and 7 merged. K3 and K4 restate C's own components; with both removed, A = C = 3.571, recomputed; there is no A+G variant; innovation has no falsification test. Downgraded from blocking, because the arithmetic and labels are correct and ch5 states the choice is about control structure. F-081 is related.
F-083 major, SKILL: the sensitivity varies weights only, with no score perturbation and no joint K3+K4 case.
F-084 major, SKILL: residual scores credit unproven mitigations.
F-085 major, SKILL: missing risks for H3 failure, key person, partner PMO, model change and schedule; pilot approval is TO-VERIFY.
F-086 major, ONE-PLACE: T1.1 has 1 week, the pilot has no baseline task, validators check their own work, the PMO is missing from the RACI, and the synthetic contingency makes O1-O3 circular.
F-087 major, ONE-PLACE: CS-7, the abstain rule and the certainty check have no ID, target or method.
F-088 minor, ONE-PLACE: the GOV-08 probability has no basis; the m12 K1 pointer is ambiguous. Partly rejected: the decisions it points to exist in sources.md.
Rejected, point 9: on the current build, Table 7.2 sits at the top of p47 and its top half is not empty. The red team read an older PDF.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED T1 | board: B009 | agent: detector | board progress 10/13
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: detector | completed 10/13 | in progress 0 | pending 3 | failed 0
~~~~

### 45. 2026-12-01T11:47:40Z - fixer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id F1 -Lease 78cb9674 -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 46. 2026-12-01T11:50:25Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id W8 -Description 'FIX F-078, blocking, outside the fixer write scope: the abbreviations table in ../../report/front/abbreviations.tex is 17.4 pt overfull. Set it to the text width, for example tabularx with a wrapping X column for the full term, following the table-width rule the fixer adds to the report-writer Skill. Record the corrective action in the F-078 finding file. Do NOT build main - the fixer F1 build and the detector V1 build cover it; check with typography-test only if needed.' -Eligible writer
ADDED W8 to B009 | eligible: writer | depends on: none
~~~~

### 47. 2026-12-01T11:50:31Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; grep -rn "F-078" ../../report/qa/*.md | cut -c1-600 | head -5
<your text, exactly as it should be stored>
EOF
../../report/qa/register.md:85:| F-078 | 2026-12-01 11:45 UTC | blocking | qa-typeset | SKILL | front/abbreviations.tex table 17.4 pt overfull, G2 fails [X1 draft] | open | | |
~~~~

### 48. 2026-12-01T11:50:50Z - writer

~~~~text
$ cd [REDACTED: local path] grep -n "Target\|ValidateSet" tools/build.ps1 | head -5; grep -n "abbreviations\|tabularx" tests/typography-test.tex | head
23:    [ValidateSet('main', 'typography-test')] [string] $Target = 'main',
32:$Stage  = Join-Path ([IO.Path]::GetTempPath()) "sentinel-build\$Target-$PID"   # one folder per process: agents may build concurrently (F-004)
33:$Source = if ($Target -eq 'main') { 'main.tex' } else { 'tests/typography-test.tex' }
~~~~

### 49. 2026-12-01T11:50:59Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W8 -Lease 85f07f32 -ResultStdin <<'EOF'
F-078 corrected in front/abbreviations.tex: the table is now tabularx at textwidth with columns l, X, p 5.2cm, so the full-term column wraps; tabularx is already loaded by sentinel.cls. Not built, per instructions; the fixer F1 and detector V1 builds verify it. The corrective action is NOT recorded in report/qa: no F-078 finding file exists, and QA records are outside the writer write scope. The director or fixer should record: cause - fixed-width columns summed beyond textwidth; action - tabularx at textwidth with a wrapping X column, re-run of report-writer by the writer, B009 W8. The table-width rule was not yet in the report-writer Skill when this was done.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED W8 | board: B009 | agent: writer | board progress 11/14
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: writer | completed 11/14 | in progress 1 | pending 2 | failed 0
~~~~

### 50. 2026-12-01T11:55:34Z - fixer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id W8; grep -n 'F-07[78]\|F-08' ../../report/qa/register.md; sed -n 1,12p ../../report/qa/register.md
| F-003 | 2026-11-30 17:11 | blocking | qa-infra | TOOL | `Task-Board.ps1` identity (A4.1) | verified | operator, `Get-CallerAgent` + 14 tests; live: director created B005 | 2026-11-30 19:00 detector PASS |
| F-004 | 2026-11-30 17:20 | major | qa-typeset | TOOL | `tools/build.ps1` shared staging folder (G2) | verified | operator, per-process staging in build.ps1 + render-pages.ps1 | 2026-11-30 19:00 detector PASS |
| F-005 | 2026-11-30 17:20 | blocking | qa-typeset | TOOL | `tools/build.ps1:114` undefined `$fatal`, exit code (G2) | verified | operator, `$fatal = $false` initialised | 2026-11-30 19:00 detector PASS |
~~~~

### 51. 2026-12-01T11:56:53Z - fixer

~~~~text
$ sed -n 1,30p ../../report/tools/build.ps1 | grep -i 'param\|\[string\]\|\[switch\]\|Target'
param(
    [ValidateSet('main', 'typography-test')] [string] $Target = 'main',
    [switch] $SkipFigures
~~~~

### 52. 2026-12-01T11:56:55Z - fixer

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target main 2>&1 | tail -25
figures: 11 script(s) regenerated
BUILD main | pages: 51 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 53. 2026-12-01T11:59:49Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id F1
    "claimed":  "2026-12-01 11:47:43 UTC",
    "finished":  null
}
~~~~

### 54. 2026-12-01T11:59:55Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 recover -Board B009 -Id F1 -Force -Reason 'fixer went idle while owning F1 without a result'
RECOVERED F1 | board: B009 | back to pending | attempts used 1/3
~~~~

### 55. 2026-12-01T12:00:03Z - fixer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cat "[REDACTED: local path]"
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id F1 -Lease 15eddf6b -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 56. 2026-12-01T12:00:48Z - fixer

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test -SkipFigures 2>&1 | tail -3
BUILD typography-test | pages: 19 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 57. 2026-12-01T12:02:49Z - fixer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id F1 -Lease 15eddf6b -ResultStdin <<'EOF'
F1 done. Main build once on CLS v0.12: 51 pp, CLEAN, G2 passes, 0 overfull; typography-test 19 pp CLEAN. All pages checked on contact sheets.
FIXED: F-078 by writer W8, recorded in the finding and the register, plus a report-writer table-width rule; p8 table now inside the text block. F-079 ch6 T5.1 uses range, qa-BiDi check 4. F-080 CLS v0.12 exhyphenpenalty 10000: v0.11 broke at a hyphen in 12 of 30 box widths, v0.12 in 0; typography-test case in s.1.3. F-081 ch5 names the A and B comparisons. F-087 ch5 abstain rule and certainty check are design intent, TO-VERIFY in the assumption box; T4.2 includes the read-only permission check; text channel stated as not validated; writer Skill rule on architecture commitments.
PARTIAL, Skill rules and ONE-PLACE done, data rework OPEN for the writer: F-082 ch5 falsification sentence added; F-083; F-084; F-085 ch6 delay pointer corrected; F-086 ch6 reserve wording, ch7 DAT-01 contingency sentence; F-088 GOV-08 assumption box with TO-VERIFY.
NEEDS m12-design-data.md, then chapter and figure sources, for the writer:
- F-082 m12 s.a-s.b: K3 restated as a need; add A+G and C without debate, or give A the gate and log; rescore K3 and K4, C's K4 with the over-trust caveat; rerun matrix, fig 5.1, sensitivity; add the A+G comparison to T4.1 or T4.2.
- F-083 m12 s.b: a score-perturbation row and a joint K3+K4 row; define or drop reasonable; K7 from the team's 14-week constraint; ch5_sensitivity.py.
- F-084 m12 s.e: a basis per residual; AI-02 and HUM-10 at P 3 or above, or labelled target unverified; OPS-04 mitigation becomes threshold tuning on the backtest; PRIV-11 justified; ch7 line 46 claim; heat map.
- F-085 m12 s.e: new risks for H3 failure, key person, partner PMO, LLM model change, schedule overrun; pilot approvals TO-VERIFY; then point ch6 s.6.3 to the schedule risk.
- F-086 m12 s.c-s.d: T1.1 before the semester or 2-3 weeks; a baseline-timing task before T4.3; swap R on T4.1 and T4.2 and the ch6 line 55 sentence; partner PMO as C or I on T1.1, T4.1 and T4.3; part of the reserve before M2; CPM, Gantt and WBS sources.
- F-087 m12 line 105: T4.2 scope now includes the permission check.
- F-088 m12 line 68: rewrite the garbled K1-B sentence; name the board-task K1 decisions at sources.md lines 71, 134 and 217.
EOF
COMPLETED F1 | board: B009 | agent: fixer | board progress 12/14
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
~~~~

### 58. 2026-12-01T12:02:52Z - fixer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
Exit code 3
NO-TASK B009 | agent: fixer | completed 12/14 | in progress 0 | pending 2 | failed 0
~~~~

### 59. 2026-12-01T12:02:58Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id F1 | grep '"result"'
    "result":  "F1 done. Main build once on CLS v0.12: 51 pp, CLEAN, G2 passes, 0 overfull; typography-test 19 pp CLEAN. All pages checked on contact sheets.\nFIXED: F-078 by writer W8, recorded in the finding and the register, plus a report-writer table-width rule; p8 table now inside the text block. F-079 ch6 T5.1 uses range, qa-BiDi check 4. F-080 CLS v0.12 exhyphenpenalty 10000: v0.11 broke at a hyphen in 12 of 30 box widths, v0.12 in 0; typography-test case in s.1.3. F-081 ch5 names the A and B comparisons. F-087 ch5 abstain rule and certainty check are design intent, TO-VERIFY in the assumption box; T4.2 includes the read-only permission check; text channel stated as not validated; writer Skill rule on architecture commitments.\nPARTIAL, Skill rules and ONE-PLACE done, data rework OPEN for the writer: F-082 ch5 falsification sentence added; F-083; F-084; F-085 ch6 delay pointer corrected; F-086 ch6 reserve wording, ch7 DAT-01 contingency sentence; F-088 GOV-08 assumption box with TO-VERIFY.\nNEEDS m12-design-data.md, then chapter and figure sources, for the writer:\n- F-082 m12 s.a-s.b: K3 restated as a need; add A+G and C without debate, or give A the gate and log; rescore K3 and K4, C\u0027s K4 with the over-trust caveat; rerun matrix, fig 5.1, sensitivity; add the A+G comparison to T4.1 or T4.2.\n- F-083 m12 s.b: a score-perturbation row and a joint K3+K4 row; define or drop reasonable; K7 from the team\u0027s 14-week constraint; ch5_sensitivity.py.\n- F-084 m12 s.e: a basis per residual; AI-02 and HUM-10 at P 3 or above, or labelled target unverified; OPS-04 mitigation becomes threshold tuning on the backtest; PRIV-11 justified; ch7 line 46 claim; heat map.\n- F-085 m12 s.e: new risks for H3 failure, key person, partner PMO, LLM model change, schedule overrun; pilot approvals TO-VERIFY; then point ch6 s.6.3 to the schedule risk.\n- F-086 m12 s.c-s.d: T1.1 before the semester or 2-3 weeks; a baseline-timing task before T4.3; swap R on T4.1 and T4.2 and the ch6 line 55 sentence; partner PMO as C or I on T1.1, T4.1 and T4.3; part of the reserve before M2; CPM, Gantt and WBS sources.\n- F-087 m12 line 105: T4.2 scope now includes the permission check.\n- F-088 m12 line 68: rewrite the garbled K1-B sentence; name the board-task K1 decisions at sources.md lines 71, 134 and 217.",
~~~~

### 60. 2026-12-01T12:03:08Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id W9 -Description 'DATA REWORK in ../../report/research/m12-design-data.md for F-082 to F-088, exactly as listed in the F1 result - read it with powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id F1. Covers: criteria and scores for the A+G and C-without-debate comparison, sensitivity rows, residual-risk bases and new risks, WBS timing, RACI and reserve changes, T4.2 scope, and the K1-B sentence and sources.md decisions. Keep scores and risk values as design judgements, and do not tune them so that C wins. Do not compute totals, the critical path or R. Do not edit chapters yet and do not build main.' -Eligible writer -DependsOn F1
ADDED W9 to B009 | eligible: writer | depends on: F1
~~~~

### 61. 2026-12-01T12:03:14Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id P2 -Description 'RECOMPUTE after W9: update figures/src/sentinel_plan.py from the reworked m12-design-data.md, keep all assertions, rerun the totals, sensitivity with the new perturbation and joint rows, CPM critical path and duration, and R and residual R. Regenerate ch5_decision_scores, ch5_sensitivity, ch6_gantt, ch6_wbs and ch7_risk_heatmap, and rewrite every computed number in FIGURES-ch5-ch7.md with a short list of the values that changed. Build typography-test only; never build main.' -Eligible publisher -DependsOn W9
ADDED P2 to B009 | eligible: publisher | depends on: W9
~~~~

### 62. 2026-12-01T12:03:16Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id W10 -Description 'CHAPTER UPDATE after P2: bring ch5, ch6 and ch7 into line with the reworked m12-design-data.md and the new numbers in FIGURES-ch5-ch7.md for F-082 to F-088, using the changed-values list from P2, and update the ch8 summary if a headline number changed. Use only numbers from FIGURES-ch5-ch7.md. Build main once at the end and report the page counts of ch5 to ch8.' -Eligible writer -DependsOn P2
ADDED W10 to B009 | eligible: writer | depends on: P2
~~~~

### 63. 2026-12-01T12:03:17Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id V2 -Description 'VERIFY F-082 to F-088 after W10: run figures/src/sentinel_plan.py and check every ch5 to ch8 number in the text, tables and figures against it; check each finding against its F1 rework list; one main build; update the register and record any regression.' -Eligible detector -DependsOn W10
ADDED V2 to B009 | eligible: detector | depends on: W10
~~~~

### 64. 2026-12-01T12:03:31Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 2>&1 | grep -A30 "F1" | head -60
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W9 -Lease 54cdb3e7 -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 65. 2026-12-01T12:03:31Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
Exit code 3
NO-TASK B009 | agent: publisher | completed 12/18 | in progress 0 | pending 6 | failed 0
~~~~

### 66. 2026-12-01T12:03:32Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cd ../../report; head -1 build/main.summary.txt; ls -l --time-style=+%H:%M build/main.pdf sentinel.cls chapters/ch5-alternatives.tex chapters/ch6-workplan.tex front/abbreviations.tex | awk '{print $6,$7}'; grep -n ProvidesClass sentinel.cls
13:50 front/abbreviations.tex
13:52 sentinel.cls
112:\ProvidesClass{sentinel}[2026/12/01 v0.12 Project Sentinel report class]
~~~~

### 67. 2026-12-01T12:03:37Z - writer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id F1
    "claimed":  "2026-12-01 12:00:06 UTC",
    "finished":  "2026-12-01 12:02:50 UTC"
}
~~~~

### 68. 2026-12-01T12:03:39Z - detector

~~~~text
$ cd [REDACTED: local path] && find chapters front figures sentinel.cls main.tex references.bib -newer build/main.pdf -type f | head; powershell -NoProfile -File tools/qa-scan.ps1 -Family all -Target main 2>&1 | grep -v "candidates: 0" | tail -3; grep -n "exhyphen" sentinel.cls; sed -n 5,9p front/abbreviations.tex; grep -n "T4.1\}{T4.3\|range{T4" chapters/ch6-workplan.tex | cut -c1-120; sed -n 129,134p chapters/ch5-alternatives.tex
\num{0.60}, שווה לתרומת \en{K3} ו-\en{K4} יחד, כלומר הביקורת והשליטה האנושית, כי בקריטריוני החיזוי שתיהן
שוות, והתרומות של \en{K5}, \en{K6} ו-\en{K7} מתקזזות. מול \en{B}, רוב היתרון, \num{0.80} מתוך \num{1.10},
נובע מקריטריוני החיזוי \en{K1} ו-\en{K2}. \en{C} נחותה מ-\en{A} ומ-\en{B} ב-\en{K7}, ומ-\en{B} גם ב-\en{K6}. לכן הבחירה ב-\en{C} היא בחירה במבנה בקרה, ולא טענה לחיזוי טוב יותר.
~~~~

### 69. 2026-12-01T12:04:01Z - detector

~~~~text
$ cd [REDACTED: local path] && python -c "
import sys;sys.stdout.reconfigure(encoding='utf-8')
from pypdf import PdfReader
r=PdfReader('build/main.pdf')
for i,p in enumerate(r.pages):
    t=p.extract_text()
    if 'SEC-03' in t or 'SEC-' in t and '03' in t: print('SEC',i+1)
    if 'T5.1' in t and 'T4.3' in t: print('WBS',i+1)
" ; powershell -NoProfile -File tools/render-pages.ps1 -Target main -Dpi 100 2>&1 | tail -1
SEC 46
SEC 47
RENDERED 51 page(s) of main at 100 dpi -> build/pages/
~~~~

### 70. 2026-12-01T12:05:04Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id V1 -Lease 5a88dfdb -ResultStdin <<'EOF'
I reused the F1 main build on CLS v0.12, which is newer than every source file: 51 pp, CLEAN, G2 passes, scan of all families 0 candidates. No regression.
F-078 PASS: the abbreviations table uses tabularx at text width and lies inside the text block on p8.
F-079 PASS: the range command is used, and p42 reads T4.1–T4.3.
F-080 PASS: the document sets exhyphenpenalty to 10000, and SEC-03 is whole on p46; no ID is split in the PDF.
F-081 PASS: the ch5 advantage sentences match table 5.3, recomputed.
These four are now verified.
F-087 chapter part PASS: the abstain rule and the certainty check are TO-VERIFY in the ch5 box; T4.2 audits the read-only permissions; the text channel is stated as not validated. The m12 sync is still open, so the status stays fixed until V2.
Register note: the F1 rows for these findings had lost the Verified column; I restored it.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED V1 | board: B009 | agent: detector | board progress 13/18
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: detector | completed 13/18 | in progress 1 | pending 4 | failed 0
~~~~

### 71. 2026-12-01T12:06:42Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W9 -Lease 54cdb3e7 -ResultStdin <<'EOF'
m12-design-data.md reworked for F-082 to F-088; no chapter edits, no build, no totals, CPM or R computed.
F-082: K3 and K4 restated as needs, weights unchanged, rework after S1 scores stated honestly; gate and log given to every alternative since REQ-06 and REQ-09 bind all; columns now A+G, B, C- without red team, C; same over-trust and critique caveats on every column with sources, so no 5 on K3 or K4; falsification test with C vs C- and A+G in T4.1 and T4.2.
F-083: sensitivity spec with weight rows, a joint K3+K4 row, score perturbation of C K3 and K4 by -1 singly and jointly and A+G K3 +1, flip point per row, K7 judged for the team in 14 weeks.
F-084 and F-085: basis column for every residual; unproven mitigations lower nothing; AI-02 residual 3 by 4, HUM-10 3 by 4, OPS-04 mitigation is threshold tuning, PRIV-11 justified at 2 by 3; six new risks HYP-13, KEY-14, PRT-15, MOD-16, SCH-17, APR-18 with pilot approvals TO-VERIFY.
F-086: T1.0 data contract 4 weeks before the semester, M0; T1.1 is sample and size check; T4.0 baseline timing before T4.3; reserve week RB before M2; R swapped on T4.1 and T4.2; partner PMO column in the RACI.
F-087: T4.2 includes the read-only permission check and the seeded-error test.
F-088: K1-B sentence rewritten; section f points to the board task B009-K1 decisions at sources.md lines 71, 134, 217, now named board task B009-K1 there.
The publisher must rerun sentinel_plan.py: 4 columns, new sensitivity rows, new WBS with T1.0, T4.0 and RB, 18 risks.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED W9 | board: B009 | agent: writer | board progress 14/18
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: writer | completed 14/18 | in progress 0 | pending 4 | failed 0
~~~~

### 72. 2026-12-01T12:06:55Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cat ../../report/research/m12-design-data.md
  "TO-VERIFY closure [board task B009-K1, 2026-12-01]"].
- Citations used for the caveats in section b: parasuraman2010complacency, goddard2012automationbias,
  du2024debate, smit2024mad. Their supporting sentences are in the sources.md tables by chapter line.
~~~~

### 73. 2026-12-01T12:09:45Z - publisher

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -4; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1; for i in $(seq 12 22); do pdftotext -f $i -l $i -enc UTF-8 ../../report/build/typography-test.pdf - 2>/dev/null | grep -q -E "Weights fixed|moved together|Sentinel implementation|before semester|Before mitigation" && echo page $i; done
page 13
page 14
page 15
~~~~

### 74. 2026-12-01T12:12:44Z - publisher

~~~~text
$ F=../../report/figures/src/ch6_wbs.py; sed -i '/^TASK_DY = /d' $F; grep -n "TASK_DY" $F; T=../../report/tests/typography-test.tex; python - $T <<'EOF'
import sys;p=sys.argv[1];b=open(p,'rb').read().decode('utf-8')
a='משקל אחד בכל פעם (להמחשה)}'
assert b.count(a)==1
b=b.replace(a,'משקל אחד בכל פעם ו-\\en{K3} עם \\en{K4} יחד (להמחשה)}')
open(p,'wb').write(b.encode('utf-8'));print('ok')
EOF
grep -n "K3} עם" $T; powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -3; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
RENDERED 20 page(s) of typography-test at 110 dpi -> build/pages/
[This command modified 2 files you've previously read: ..\..\report\figures\src\ch6_wbs.py, ..\..\report\tests\typography-test.tex. Call Read before editing.]
~~~~

### 75. 2026-12-01T12:16:02Z - publisher

~~~~text
$ F=../../report/figures/FIGURES-ch5-ch7.md; python - $F <<'EOF'
import sys;p=sys.argv[1];t=open(p,encoding='utf-8').read()
m='# Computed figures and numbers for chapters 5 to 7'
i=t.index(m);open(p,'w',encoding='utf-8').write(t[:i]);print('truncated at',i)
EOF
cat >> $F <<'EOF'
# Computed figures and numbers for chapters 5 to 7 (board B009, P1; recomputed in P2 after W9)

**Source and status.**
- Every input comes from `research/m12-design-data.md`, as reworked by the writer in W9 for
  F-082 to F-088. It is copied with the same IDs into `figures/src/sentinel_plan.py`, which
  computes everything below with exact fractions.
- Every number below is **design judgement, ILLUSTRATIVE**: computed from the authors' design
  inputs, never measured. Each caption must say so (שיקול דעת תכנוני, להמחשה).
- Asserts stop the build if an input changes a result.
- Run `python sentinel_plan.py` to print every value.
- The writer cites these values **verbatim**.

## Values changed in P2 (compared with P1)
- **Alternatives:** four instead of three (A+G, B, C-, C). The P1 totals A 3.40, B 2.90, C 4.00
  are void.
- **Totals:** C now 3.70 instead of 4.00; C- is new at 3.60; A+G 3.40, the same as the old A; B
  2.90, unchanged.
- **The lead is now thin:** C leads C- by 0.10 and A+G by 0.30.
- **First-place flips are new and much closer to the fixed weights:**
  - K3 or K4 below 0.056;
  - K3 and K4 together below 0.111;
  - K6 above 0.182;
  - K7 above 0.182 and again above 0.250.
  - The P1 flips (K7 0.308 and K6 0.571) are void.
- **Score perturbation (new):** lowering C's K3 or K4 by 1 puts C- first.
- **Schedule:** 14 semester weeks instead of 13, with no unused week at the end.
  - The reserve is now the planned week RB before M2, and it is on the critical path.
  - T1.0 runs 4 weeks before the semester.
  - M2 moves from week 8 to week 9, M3 from week 10 to week 11, and M4 from week 13 to week 14.
    M0 is new, at the semester start.
  - The P1 note about a single end reserve is void: the reserve is now before M2.
- **Critical path:** it now includes T1.0, RB and T4.2. The float of T3.1 and T3.2 rises from 1
  to 2 weeks. T4.0 is new, with a float of 4 weeks.
- **Risks:** 18 instead of 12.
  - Critical before mitigation: 11 instead of 9.
  - Critical after mitigation: **3** instead of 0 (AI-02, HUM-10 and PRT-15).
  - Highest residual R: 12 instead of 9.
  - Changed residuals: AI-02, DAT-01, SEC-03, OPS-04, ADO-05, COST-07, FC-09, HUM-10, PRIV-11 and
    DAT-12.

| # | File | Intended label | Suggested Hebrew caption |
|---|---|---|---|
| 3 | `figures/src/ch5_decision_scores.py` | `fig:ch5-decision-scores` | הציון המשוקלל של ארבע החלופות לפי שבעת הקריטריונים (שיקול דעת תכנוני, להמחשה) |
| 4 | `figures/src/ch5_sensitivity.py` | `fig:ch5-sensitivity` | רגישות הציון המשוקלל למשקלי \en{K1}, \en{K3} ו-\en{K7}, משקל אחד בכל פעם ו-\en{K3} עם \en{K4} יחד (להמחשה) |
| 5 | `figures/src/ch6_wbs.py`, which writes `figures/tikz/ch6_wbs.tex` | `fig:ch6-wbs` | מבנה פירוק העבודה לסמסטר של \num{14} שבועות (שיקול דעת תכנוני, להמחשה) |
| 6 | `figures/src/ch6_gantt.py` | `fig:ch6-gantt` | תרשים גאנט עם הנתיב הקריטי, אבני הדרך ושבוע הרזרבה (להמחשה) |
| 7 | `figures/src/ch7_risk_heatmap.py` | `fig:ch7-risk-heatmap` | מפת הסיכונים לפני הטיפול ואחריו לפי $R = P \times I$ (שיקול דעת תכנוני, להמחשה) |

How to include them:
- Python figures: `\centering\includegraphics{<name>.pdf}`.
- The WBS: `\input{figures/tikz/ch6_wbs.tex}`, without `\centering`.
- `ch6_wbs.tex` is generated on every build. Edit `ch6_wbs.py`, never the .tex file.
- All five compile cleanly in `tests/typography-test.tex`, in the section
  "איורים מחושבים לפרקים החמישי עד השביעי".

## ch5: weighted totals, S_j = sum of w_i times c_ij (BOOK eq. 7.1)

| Criterion | Weight | A+G w*c | B w*c | C- w*c | C w*c |
|---|---|---|---|---|---|
| K1 | 0.25 | 1.00 | 0.50 | 1.00 | 1.00 |
| K2 | 0.15 | 0.60 | 0.30 | 0.60 | 0.60 |
| K3 | 0.15 | 0.30 | 0.45 | 0.45 | 0.60 |
| K4 | 0.15 | 0.60 | 0.45 | 0.45 | 0.60 |
| K5 | 0.10 | 0.30 | 0.40 | 0.40 | 0.40 |
| K6 | 0.10 | 0.20 | 0.40 | 0.40 | 0.30 |
| K7 | 0.10 | 0.40 | 0.40 | 0.30 | 0.20 |
| **S_j** | **1.00** | **3.40** | **2.90** | **3.60** | **3.70** |

- **Ranking:** C 3.70, C- 3.60, A+G 3.40, B 2.90. The weights sum to 1.00, as asserted.
- **The s.b caveats are asserted in the script:**
  - C- and C are no higher than A+G on K1 and K2;
  - no alternative scores 5 on K4;
  - C does not score 5 on K3.

## ch5: sensitivity (s.b specification, F-083)
Method:
- **One weight at a time:** the weight is set to x, and the other six are rescaled by the factor
  (1 - x) / (1 - w_k), so the sum stays 1.0.
- **Joint row:** K3 and K4 are each set to x, and the other five are rescaled by the factor
  (1 - 2x) / 0.70.

**1. Tested points.** Each row gives the ranking.

| Weights | Ranking |
|---|---|
| K1 = 0.15 | C 3.66 > C- 3.55 > A+G 3.32 > B 3.02 |
| K1 = 0.35 | C 3.74 > C- 3.65 > A+G 3.48 > B 2.78 |
| K3 = 0.05 | **C- 3.67 > C 3.66** > A+G 3.56 > B 2.89 |
| K3 = 0.25 | C 3.74 > C- 3.53 > A+G 3.24 > B 2.91 |
| K7 = 0.05 | C 3.79 > C- 3.63 > A+G 3.37 > B 2.84 |
| K7 = 0.25 | **A+G 3.50 = C- 3.50 > C 3.42** > B 3.08 |
| K3 = K4 = 0.05, joint | **C- 3.77 > C 3.61** > A+G 3.51 > B 2.87 |
| K3 = K4 = 0.25, joint | C 3.74 > C- 3.43 > A+G 3.29 > B 2.93 |

K7 = 0.25 is exactly the weight at which A+G and C- tie for first place, so it is printed with "=".

**First-place flip weight for every criterion.** Each value is the exact weight, strictly between 0
and 1 (0 and 0.5 for the joint row), at which first place changes:

| Row | First place at the fixed weight | Flip weight | First place beyond it |
|---|---|---|---|
| K1 | C | none in 0 to 1 | C |
| K2 | C | none in 0 to 1 | C |
| K3 | C | below 1/18, about 0.056 | C- |
| K4 | C | below 1/18, about 0.056 | C- |
| K5 | C | none in 0 to 1 | C |
| K6 | C | above 2/11, about 0.182 | C- |
| K7 | C | above 2/11, about 0.182; above 1/4, 0.250 | C-, then A+G |
| K3 and K4 jointly | C | below 1/9, about 0.111 each | C- |

**All order changes below first place**, for completeness:
- **K3:** A+G and B swap at 13/30, about 0.433.
- **K4:** C- and A+G swap at 7/24, about 0.292.
- **K5:** A+G and B swap at 2/5, 0.400.
- **K6:** A+G and B swap at 7/25, 0.280. C and B swap at 1/2, 0.500.
- **K7:** C and A+G swap at 5/23, about 0.217. C and B swap at 5/14, about 0.357. C- and B swap at
  8/17, about 0.471.

**3. Score perturbation.** Each case gives the resulting ranking:

| Case | Ranking |
|---|---|
| C's K3 lowered by 1 | **C- 3.60 > C 3.55** > A+G 3.40 > B 2.90 |
| C's K4 lowered by 1 | **C- 3.60 > C 3.55** > A+G 3.40 > B 2.90 |
| C's K3 and K4 both lowered by 1 | **C- 3.60 > A+G 3.40 = C 3.40** > B 2.90 |
| A+G's K3 raised by 1 | C 3.70 > C- 3.60 > A+G 3.55 > B 2.90 |

**4. K7 as a realistic case.** C loses first place to C- once K7 exceeds 2/11, about 0.182. That
is 1.82 times the fixed 0.10. It loses to A+G above 0.250.

**The figure:** panels K1, K3, K7 and K3 with K4 together. A navy rule with its value marks each
first-place flip. Hollow markers show the tested points.

## ch6: CPM schedule
Method: forward and backward pass with finish-to-start dependencies.
- Week 0 is the semester start, so "ES 0, EF 1" means the task runs in week 1.
- T1.0 has ES -4 and EF 0, so it runs in the 4 weeks **before** the semester and is not counted
  in the 14.

| Task | Weeks | ES | EF | LS | LF | Float | Critical |
|---|---|---|---|---|---|---|---|
| T1.0 Data contract, pre-semester | 4 | -4 | 0 | -4 | 0 | 0 | yes |
| T1.1 Sample, size check | 1 | 0 | 1 | 0 | 1 | 0 | yes |
| T1.2 Data pipeline | 2 | 1 | 3 | 1 | 3 | 0 | yes |
| T2.1 Baselines | 1 | 3 | 4 | 3 | 4 | 0 | yes |
| T2.2 Forecaster | 3 | 4 | 7 | 4 | 7 | 0 | yes |
| T3.1 Agent skeleton | 3 | 1 | 4 | 3 | 6 | 2 | no |
| T3.2 Red team, gate, log | 2 | 4 | 6 | 6 | 8 | 2 | no |
| RB Reserve week | 1 | 7 | 8 | 7 | 8 | 0 | yes |
| T3.3 Integration | 1 | 8 | 9 | 8 | 9 | 0 | yes |
| T4.0 Baseline timing | 4 | 1 | 5 | 5 | 9 | 4 | no |
| T4.1 Backtest | 2 | 9 | 11 | 9 | 11 | 0 | yes |
| T4.2 Audit, seeded errors | 2 | 9 | 11 | 9 | 11 | 0 | yes |
| T4.3 PMO pilot | 2 | 9 | 11 | 9 | 11 | 0 | yes |
| T5.1 Final report | 2 | 11 | 13 | 11 | 13 | 0 | yes |
| T5.2 Defence pack | 1 | 13 | 14 | 13 | 14 | 0 | yes |

- **Duration:** 14 semester weeks, which uses the whole semester; no week is left unused at the
  end. This includes the 1 planned reserve week, RB, before M2.
- **Critical path:** T1.0, then T1.1, T1.2, T2.1, T2.2, RB and T3.3. After T3.3, T4.1, T4.2 and
  T4.3 run in parallel and are all critical. Then T5.1 and T5.2.
- **Float:** 2 weeks each for T3.1 and T3.2; 4 weeks for T4.0.
- **Milestones, at the end of the week shown:**
  - M0 Contract signed: week 0, which is the semester start;
  - M1 Data ready: week 3;
  - M2 Integrated prototype: week 9;
  - M3 Validation complete: week 11;
  - M4 Submission and defence: week 14.
- **Note for the writer:** RB is on the critical path. If RB is used, M2 does not slip. If it is
  not needed, the reserve week is free.
- **Nothing is left at the end:** any slip after M2 moves M4 past week 14. The planned answer is
  the SCH-17 scope cut.

## ch7: risk scores, R = P x I; critical when R is 12 or more (BOOK ch.9)

| ID | P | I | R | Critical | Res. P | Res. I | Residual R | Residual critical |
|---|---|---|---|---|---|---|---|---|
| AI-02 | 4 | 5 | 20 | yes | 3 | 4 | 12 | **yes** |
| DAT-01 | 4 | 4 | 16 | yes | 3 | 3 | 9 | no |
| SEC-03 | 3 | 5 | 15 | yes | 2 | 5 | 10 | no |
| OPS-04 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| ADO-05 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| INT-06 | 3 | 3 | 9 | no | 2 | 2 | 4 | no |
| COST-07 | 3 | 3 | 9 | no | 3 | 2 | 6 | no |
| GOV-08 | 2, TO-VERIFY | 4 | 8 | no | 2, TO-VERIFY | 3 | 6 | no |
| FC-09 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| HUM-10 | 3 | 4 | 12 | yes | 3 | 4 | 12 | **yes** |
| PRIV-11 | 3 | 4 | 12 | yes | 2 | 3 | 6 | no |
| DAT-12 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| HYP-13 | 3 | 3 | 9 | no | 3 | 3 | 9 | no |
| KEY-14 | 2 | 4 | 8 | no | 2 | 3 | 6 | no |
| PRT-15 | 3 | 4 | 12 | yes | 3 | 4 | 12 | **yes** |
| MOD-16 | 2, TO-VERIFY | 3 | 6 | no | 2, TO-VERIFY | 2 | 4 | no |
| SCH-17 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| APR-18 | 2, TO-VERIFY | 4 | 8 | no | 2, TO-VERIFY | 3 | 6 | no |

- **Before mitigation:** 11 of 18 risks are critical.
- **After mitigation:** 3 of 18 remain critical at residual R 12: AI-02, HUM-10 and PRT-15. The
  other residuals are at most 10, for SEC-03.
- **Asserted:** no residual P or I is above its inherent value.
- **The residual basis column stays in m12-design-data.md s.e.** This module computes only R.
- **The heat map:**
  - Each risk is shown by the numeric part of its ID, so 02 means AI-02.
  - A `*` marks a P with no checked basis (GOV-08, MOD-16 and APR-18, all TO-VERIFY).
  - The critical cells, where R is 12 or more, are tinted red and named in the key, and every cell
    prints its R value.
  - The figure has no amber middle band, because the booklet defines only the critical threshold.
EOF
powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -2
Exit code 2
/usr/bin/bash: -c: line 132: unexpected EOF while looking for matching `''
~~~~

### 76. 2026-12-01T12:16:50Z - publisher

~~~~text
$ python - ../../report/figures/FIGURES-ch5-ch7.md [REDACTED: local path] <<'PYEOF'
import sys
p, s = sys.argv[1], sys.argv[2]
t = open(p, encoding='utf-8').read()
i = t.index('# Computed figures and numbers')
open(p, 'w', encoding='utf-8').write(t[:i] + open(s, encoding='utf-8').read())
print('ok')
PYEOF
powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -2; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1
BUILD typography-test | pages: 20 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
RENDERED 20 page(s) of typography-test at 110 dpi -> build/pages/
~~~~

### 77. 2026-12-01T12:18:58Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id P2 -Lease a71cc72a -ResultStdin <<'EOF'
Recomputed sentinel_plan.py from the W9 m12-design-data.md; all asserts pass. Totals: C 3.70, C- 3.60, A+G 3.40, B 2.90. First place flips: K3 or K4 below 1/18, about 0.056, to C-; K3 and K4 jointly below 1/9, about 0.111; K6 above 2/11, about 0.182, to C-; K7 above 2/11 to C- and above 1/4 to A+G; K1, K2 and K5 never flip. Lowering C K3 or K4 by 1 puts C- first; lowering both ties C with A+G at 3.40; raising A+G K3 by 1 keeps C first. CPM: 14 semester weeks, no unused end week, reserve RB critical before M2, T1.0 4 weeks pre-semester; critical path T1.0 T1.1 T1.2 T2.1 T2.2 RB T3.3, then T4.1, T4.2 and T4.3 all critical, then T5.1 T5.2; M2 week 9, M3 week 11, M4 week 14. Risks: 11 of 18 critical before mitigation, 3 after - AI-02, HUM-10 and PRT-15 at residual 12. The 5 figures are regenerated; FIGURES-ch5-ch7.md is rewritten with a list of the changed values. The ch5 caption now says four alternatives. typography-test built CLEAN, 20 pp; pages 13 to 15 checked; main not built.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED P2 | board: B009 | agent: publisher | board progress 15/18
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: publisher | completed 15/18 | in progress 0 | pending 3 | failed 0
~~~~

### 78. 2026-12-01T12:19:10Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W10 -Lease db7fd9c5 -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 79. 2026-12-01T12:23:18Z - writer

~~~~text
$ cd [REDACTED: local path] python -c "
import io
t=io.open('front/abstract.tex',encoding='utf-8').read()
b=t[t.index('addcontentsline'):t.index('bigskip')]
print(len(b.split())-1)"; cd ../team/writer && powershell -NoProfile -File ../../report/tools/build.ps1 -Target main 2>&1 | tail -2
279
BUILD main | pages: 53 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 80. 2026-12-01T12:25:01Z - writer

~~~~text
$ cd ../../report; python -c "
import sys;sys.stdout.reconfigure(encoding='utf-8')
from pypdf import PdfReader
r=PdfReader('build/main.pdf')
for x in r.outline:
  if not isinstance(x,list): print(r.get_destination_page_number(x)+1, x.title[:30])
"; powershell -NoProfile -File tools/render-pages.ps1 -Target main -Dpi 70 2>&1 | tail -1
50 סיכום: מוכנים לשלב המימוש
51 מקורות
RENDERED 53 page(s) of main at 70 dpi -> build/pages/
~~~~

### 81. 2026-12-01T12:25:41Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W10 -Lease db7fd9c5 -ResultStdin <<'EOF'
ch5 to ch8 updated to the P2 numbers in FIGURES-ch5-ch7.md for F-082 to F-088. ch5: four alternatives A+G, B, C-, C, all with gate and log; K3 and K4 restated as needs, rework history stated; shared caveats with sources; matrix 3.40, 2.90, 3.60, 3.70; sensitivity table with ranking per row incl. joint K3+K4, all first-place flips, score perturbation, conclusion that C is not stable and the red team is switchable, C vs C- decided in T4.2; validation and falsification point to T4.1 and T4.2. ch6: T1.0 pre-semester, T4.0 baseline timing, RB before M2, 14 weeks full, M0 to M4 weeks 0, 3, 9, 11, 14, RACI with partner column and swapped validation R. ch7: 18 risks, 11 critical before, 3 after: AI-02, HUM-10, PRT-15; residual basis for every risk; TO-VERIFY P for GOV-08, MOD-16, APR-18 in the assumption box. ch8 and abstract headline sentences updated; abstract now about 279 words. Main build CLEAN, 53 pp. Page counts: ch5 8 pp. 33-40, ch6 5 pp. 41-45, ch7 4 pp. 46-49, ch8 1 p. 50. For QA: the label C- renders as -C in RTL running text and in some cells, a trailing hyphen in an en run; this is a CLS BiDi matter, not fixed in text.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED W10 | board: B009 | agent: writer | board progress 16/18
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: writer | completed 16/18 | in progress 0 | pending 2 | failed 0
~~~~

### 82. 2026-12-01T12:25:54Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id F2 -Description 'FIX ROUND 2 on the findings that V2 opens, including the BiDi defect the writer reported: the alternative label C- renders as -C in RTL text, probably locus CLS. Fix through each locus, with a typography-test case for the label. If V2 opens no finding, complete with the line no findings. Rebuild main once only if something changed.' -Eligible fixer -DependsOn V2
ADDED F2 to B009 | eligible: fixer | depends on: V2
~~~~

### 83. 2026-12-01T12:25:56Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id V3 -Description 'VERIFY the F2 fixes with one main build, or reuse the F2 build if it is the latest; check the C- label in every place ch5 to ch8 use it; update the register. If F2 changed nothing, complete with the line nothing to verify.' -Eligible detector -DependsOn F2
ADDED V3 to B009 | eligible: detector | depends on: F2
~~~~

### 84. 2026-12-01T12:26:03Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cd ../../report; head -1 build/main.summary.txt; find chapters front figures research sentinel.cls main.tex references.bib -newer build/main.pdf -type f | head; powershell -NoProfile -File tools/qa-scan.ps1 -Family all -Target main 2>&1 | grep -v "candidates: 0" | tail -3; cd figures/src && python sentinel_plan.py 2>&1 | head -40
  T4.0: ES 1 EF 5 LS 5 LF 9 float 4
  T4.1: ES 9 EF 11 LS 9 LF 11 float 0
  T4.2: ES 9 EF 11 LS 9 LF 11 float 0
~~~~

### 85. 2026-12-01T12:27:16Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File tools/render-pages.ps1 -Target main -Dpi 100 2>&1 | tail -1; python -c "
from pypdf import PdfReader
r=PdfReader('build/main.pdf')
print([i+1 for i,p in enumerate(r.pages) if 'A+G 3.50' in p.extract_text() or 'C- 3.67' in p.extract_text() or '-C 3.67' in p.extract_text()])"
RENDERED 53 page(s) of main at 100 dpi -> build/pages/
[36]
~~~~

### 86. 2026-12-01T12:28:46Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id V2 -Lease 28753998 -ResultStdin <<'EOF'
I reused the W10 main build, which is newer than every source file: 53 pp, CLEAN, G2 passes, scan of all families 0 candidates. sentinel_plan.py was run, and every ch5-ch8 number matches it. No regression.
ch5: C 3.70, C- 3.60, A+G 3.40, B 2.90; the sensitivity rows and the joint K3=K4 rows; the score perturbations; the thresholds 1/18, 1/9, 2/11 and 1/4.
ch6: 14 weeks; T1.0 pre-semester; RB before M2; floats; milestones 0, 3, 9, 11 and 14; RACI swapped, with a PMO column.
ch7: R and residual for all 18 risks; 11 of 18 critical, 3 still critical after mitigation; a basis column.
ch8 is consistent.
F-082 to F-088 PASS and are verified, F-087 including the m12 sync.
New finding F-089, major, CLS: the label C- renders as -C in RTL running text, confirmed on main p35. The tables are correct. The cause is that the en command does not isolate the direction, so the trailing hyphen resolves to RTL. There are 29 uses in ch5-ch7. Open for F2 and V3.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED V2 | board: B009 | agent: detector | board progress 17/20
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: detector | completed 17/20 | in progress 0 | pending 3 | failed 0
~~~~

### 87. 2026-12-01T12:29:00Z - fixer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cat ../../report/qa/findings/F-089.md
A typography-test line with an LTR unit ending in a hyphen, a plus sign and a percent sign inside Hebrew text, and a qa-BiDi pattern for `\en{...[-+]}`.
## Verification
OPEN. V3, after Fixer task F2.
~~~~

### 88. 2026-12-01T12:34:29Z - fixer

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test -SkipFigures 2>&1 | tail -2
BUILD typography-test | pages: 20 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 89. 2026-12-01T12:36:16Z - fixer

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test -SkipFigures 2>&1 | tail -2; S="[REDACTED: local path]"; rm -f "$S"/*.png; pdftoppm -r 40 -png ../../report/build/typography-test.pdf "$S/t" && magick montage "$S"/t-*.png -tile 10x -geometry +3+3 "$S/sheet.png"; pdftoppm -r 90 -png -f 5 -l 5 ../../report/build/typography-test.pdf "$S/p"; magick "$S/p-05.png" -crop 100%x35%+0+620 +repage "$S/pc.png"
Permission for this command was denied by a built-in Claude Code safety check, not by the user. The check stops removals that can delete far more than intended: a system, home or workspace directory, or a target it cannot resolve, such as a shell variable that, if unset or empty, turns this into `rm -rf /` or `rm -rf /*`. Only a person may approve such a removal, and no person did (the permission prompt timed out, or none was shown). The command was NOT run; do not claim it succeeded. Do not work around the check by splitting, scripting, or re-issuing the removal through another tool or shell: the check exists because a removal like this can destroy the user's data, and getting past it would not make it safe. If the text below suggests a safe rewrite, run that instead; it goes through the same check. Otherwise finish the rest of the task without this removal, tell the user what you wanted to delete and why, and leave the removal to them. What was flagged: Dangerous rm operation detected in `rm -f "$S"/*.png`. The target '"$S"/*.png' is a shell variable expansion: when $S is unset or empty it becomes `/`, `/*` or a top-level path. This requires explicit approval and cannot be auto-allowed by permission rules.
This check does not fire on a target that cannot expand to the filesystem root: rewrite it as `"${S:?}"/*.png`, which makes the shell stop with an error instead of running rm when $S is unset or empty, or use a literal absolute path.
~~~~

### 90. 2026-12-01T12:38:22Z - fixer

~~~~text
$ powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test -SkipFigures 2>&1 | tail -2; S="[REDACTED: local path]"; mkdir -p "$S"; pdftoppm -r 40 -png ../../report/build/typography-test.pdf "$S/t" && magick montage "$S"/t-*.png -tile 10x -geometry +3+3 "$S/sheet.png"; pdftoppm -r 90 -png -f 5 -l 5 ../../report/build/typography-test.pdf "$S/p"; magick "$S/p-05.png" -crop 100%x35%+0+620 +repage "$S/pc.png"
BUILD typography-test | pages: 20 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 91. 2026-12-01T12:40:44Z - fixer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id F2 -Lease da1497c5 -ResultStdin <<'EOF'
F2 done; F-089 stays OPEN for the writer. V2 opened only F-089.
CLS cause not confirmed: en already sets C- as one LTR unit. On CLS v0.12, the K7 sentence of s.5.3 with en C- is pixel-identical to the same text with C- in an isolated LTR hbox; only the page number differs. Same after a Hebrew word and after B ו-. Wrapping en in babelsublr or adding an LRM changed nothing. The minus is correctly on the right of the C; an RTL reader meets it first and reads -C, and after the prefix ו- it runs into the maqaf. No CLS isolate can change that, so the CLS stays v0.12 and v0.7 to v0.12 are untouched.
Locus SKILL: report-writer rule Labels and IDs F-089 - a label starts and ends with a letter or digit. qa-BiDi check 5: grep for en units that start or end in - + ' /, and a pixel comparison with an LTR hbox before proposing a CLS cause. typography-test case in s.1.3: C-, C+, X/ next to the same sentence with C0; typography-test 20 pp CLEAN, all pages checked.
Main not rebuilt: no main source changed.
OPEN for the writer: rename C- to a label ending in a letter or digit, for example C0, in all 29 running-text uses in ch5 to ch7, in the tables, in figures/src ch5_sensitivity.py and sentinel_plan.py, and in m12 if it names it. Then V3 can verify on one main build.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED F2 | board: B009 | agent: fixer | board progress 18/20
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: fixer | completed 18/20 | in progress 0 | pending 2 | failed 0
~~~~

### 92. 2026-12-01T12:40:58Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 show -Board B009 -Id F2 | grep '"result"'
    "result":  "F2 done; F-089 stays OPEN for the writer. V2 opened only F-089.\nCLS cause not confirmed: en already sets C- as one LTR unit. On CLS v0.12, the K7 sentence of s.5.3 with en C- is pixel-identical to the same text with C- in an isolated LTR hbox; only the page number differs. Same after a Hebrew word and after B ו-. Wrapping en in babelsublr or adding an LRM changed nothing. The minus is correctly on the right of the C; an RTL reader meets it first and reads -C, and after the prefix ו- it runs into the maqaf. No CLS isolate can change that, so the CLS stays v0.12 and v0.7 to v0.12 are untouched.\nLocus SKILL: report-writer rule Labels and IDs F-089 - a label starts and ends with a letter or digit. qa-BiDi check 5: grep for en units that start or end in - + \u0027 /, and a pixel comparison with an LTR hbox before proposing a CLS cause. typography-test case in s.1.3: C-, C+, X/ next to the same sentence with C0; typography-test 20 pp CLEAN, all pages checked.\nMain not rebuilt: no main source changed.\nOPEN for the writer: rename C- to a label ending in a letter or digit, for example C0, in all 29 running-text uses in ch5 to ch7, in the tables, in figures/src ch5_sensitivity.py and sentinel_plan.py, and in m12 if it names it. Then V3 can verify on one main build.",
~~~~

### 93. 2026-12-01T12:41:09Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id P3 -Description 'RENAME for F-089: the alternative label C- becomes C0 - a label must start and end with a letter or digit, per the new report-writer rule. Change it in figures/src/sentinel_plan.py, figures/src/ch5_sensitivity.py and any other figure source or FIGURES-ch5-ch7.md entry that names it; regenerate the affected figures with no change to any number. Build typography-test only; never build main.' -Eligible publisher -DependsOn F2
ADDED P3 to B009 | eligible: publisher | depends on: F2
~~~~

### 94. 2026-12-01T12:41:10Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 add -Board B009 -Id W11 -Description 'RENAME for F-089 after P3: the alternative label C- becomes C0 in all 29 running-text uses in ch5 to ch7, in the tables, in the ch8 summary if present, and in ../../report/research/m12-design-data.md. Change no number. Build main once at the end.' -Eligible writer -DependsOn P3
ADDED W11 to B009 | eligible: writer | depends on: P3
~~~~

### 95. 2026-12-01T12:41:22Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cd [REDACTED: local path] && grep -rn '"C-"\|C-:\|C- \|C-,\|C-)\|C-\]' figures/src/*.py figures/FIGURES-ch5-ch7.md tests/typography-test.tex | grep -v "^figures/FIGURES" | head -40; grep -c "C-" figures/FIGURES-ch5-ch7.md; cd [REDACTED: local path]
figures/src/sentinel_plan.py:166:    "C 3.70 > C- 3.60 > A+G 3.55 > B 2.90",
tests/typography-test.tex:40:% boxes. With CLS v0.11, every box from 2.1 to 3.2 cm broke a line at a '-' [SEC- / ב- at
32
~~~~

### 96. 2026-12-01T12:41:47Z - publisher

~~~~text
$ cd [REDACTED: local path] && python - figures/FIGURES-ch5-ch7.md <<'PYEOF'
import sys
p = sys.argv[1]; t = open(p, encoding='utf-8').read()
a = '## Values changed in P2 (compared with P1)'
assert t.count(a) == 1
note = ('**P3, F-089:** the alternative label C- is renamed C0 everywhere: in the figures, in '
        'sentinel_plan.py and in this note. A label must start and end with a letter or digit. '
        'No number changed.\n\n')
open(p, 'w', encoding='utf-8').write(t.replace(a, note + a)); print('ok')
PYEOF
cd [REDACTED: local path] powershell -NoProfile -File ../../report/tools/build.ps1 -Target typography-test 2>&1 | tail -2; powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target typography-test -Dpi 110 2>&1 | tail -1; pdftotext -f 13 -l 15 -enc UTF-8 ../../report/build/typography-test.pdf - | grep -c "C-"; pdftotext -f 13 -l 15 -enc UTF-8 ../../report/build/typography-test.pdf - | grep -o "C0[^ ]*" | sort | uniq -c
0
      1 C0
      2 C0:
~~~~

### 97. 2026-12-01T12:44:15Z - publisher

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id P3 -Lease 2c8e0d23 -ResultStdin <<'EOF'
Renamed C- to C0 for F-089: 13 places in sentinel_plan.py, including the asserts, 1 in ch5_sensitivity.py and 28 in FIGURES-ch5-ch7.md, plus a dated P3 rename note there. Labels with a letter before the hyphen, such as SEC-03, are untouched. No number changed: the same asserts pass, with totals C 3.70, C0 3.60, A+G 3.40 and B 2.90. ch5_decision_scores and ch5_sensitivity are regenerated. typography-test built CLEAN, 20 pp; on pages 13 to 15, C- appears 0 times and C0 is in the bar labels, the legend and the K7 flip label, checked on the page image. main not built.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED P3 | board: B009 | agent: publisher | board progress 19/22
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: publisher | completed 19/22 | in progress 0 | pending 3 | failed 0
~~~~

### 98. 2026-12-01T12:44:27Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cd ../../report; grep -c "C-" chapters/ch5-alternatives.tex chapters/ch6-workplan.tex chapters/ch7-risks.tex chapters/ch8-summary.tex front/abstract.tex research/m12-design-data.md; grep -on "C-[^0-9A-Za-z]\|C-$" chapters/*.tex research/m12-design-data.md front/*.tex | head -60 | awk -F: '{print $1}' | sort | uniq -c
      4 chapters/ch6-workplan.tex
      2 chapters/ch7-risks.tex
     20 research/m12-design-data.md
~~~~

### 99. 2026-12-01T12:44:44Z - writer

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../report/tools/build.ps1 -Target main 2>&1 | tail -2
BUILD main | pages: 53 | errors: 0 | undefined refs/cites: 0 | missing glyphs: 0 | overfull>5pt: 0 | rerun: 0 | biber issues: 0
RESULT: CLEAN - gate G2 passes ([REDACTED: local path])
~~~~

### 100. 2026-12-01T12:48:06Z - writer

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id W11 -Lease e7d8444e -ResultStdin <<'EOF'
F-089 rename done: every standalone label C- is now C0, 60 occurrences: 32 lines in ch5, 4 in ch6, 2 in ch7, the rest in m12-design-data.md; none in ch8 or the abstract. A whole-token match was used, so IDs such as SEC-03 are untouched. No number changed. Main build CLEAN, 53 pp, 0 errors, 0 undefined, 0 overfull.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED W11 | board: B009 | agent: writer | board progress 20/22
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: writer | completed 20/22 | in progress 0 | pending 2 | failed 0
~~~~

### 101. 2026-12-01T12:48:21Z - detector

~~~~text
$ cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009; cd ../../report; head -1 build/main.summary.txt; find chapters front figures research sentinel.cls main.tex references.bib -newer build/main.pdf -type f | head; grep -n -A6 -i "check 5\|5\." ../.claude/skills/qa-BiDi/SKILL.md | grep -i -m5 "grep\|C-\|neutral"
25:5. Labels that end or start with a neutral character [F-089]: grep `\\en\{[-+'/]|\\en\{[^}]*[-+'/]\}`. A
26-   label such as `C-` is set correctly as one LTR unit, but in RTL reading the minus sits on the right
27-   and is met first [`-C`], and after a prefix letter it runs into the maqaf [`ו-` + `C-`]. A hit used as
~~~~

### 102. 2026-12-01T12:49:04Z - detector

~~~~text
$ cd [REDACTED: local path] && sed -n 126,130p chapters/ch6-workplan.tex | grep -o "M[0-4]}.*num{[0-9]*}" | sed 's/.*num{\([0-9]*\)}.*/\1/' | tr '\n' ' '; grep -o "num{11} מתוך .num{18}" chapters/ch7-risks.tex; sed -n 31,53p chapters/ch7-risks.tex | grep -o "num{[0-9]*} .. *$\|num{[0-9]*}} .. *$" | tr '\n' ' '; echo; powershell -NoProfile -File tools/render-pages.ps1 -Target main -Dpi 100 2>&1 | tail -1; cd build/pages && python -c "
from PIL import Image
a=Image.open('main-35.png'); w,h=a.size
a.crop((0,int(h*0.55),w,int(h*0.88))).save(r'[REDACTED: local path]')"
0 3 9 11 14 num{11} מתוך \num{18}
num{12}} \\ num{9} \\ num{10} \\ num{9} \\ num{9} \\ num{9} \\ num{12}} \\ num{6} \\ num{9} \\ num{12}} \\ num{9} \\ num{4} \\ num{6} \\ num{9} \\ num{6} \\ num{6} \\ num{6} \\ num{4} \\ 
RENDERED 53 page(s) of main at 100 dpi -> build/pages/
~~~~

### 103. 2026-12-01T12:49:45Z - detector

~~~~text
$ cd [REDACTED: local path] && python - <<'PY'
import re
T='2026-12-01 12:52 UTC'
p='findings/F-089.md'; s=open(p,encoding='utf-8').read().rstrip('\n')
i=s.rfind('## Verification')
s=s[:i]+'## Verification\n'+(f"PASS, detector, {T}, board B009 task V3, CLS v0.12. The fix is the rename C- to C0, done by P3 and W11, after F2 found no CLS fault. I reused the W11 main build, which is newer than every source file: 53 pp, CLEAN, G2 passes. "
"The qa-BiDi check 5 grep for a label that starts or ends with a neutral finds 0 hits in chapters and front. No C- remains in the tex sources, figure sources, TikZ or m12; the only hit is a stale .pyc. No C- or -C appears in the PDF text, so figures are included. C0 is used 32 times in ch5, 4 in ch6 and 2 in ch7. "
"Main p35 at 100 dpi shows C0 correctly in running text and after a prefix letter. sentinel_plan.py matches: the totals 3.70, 3.60, 3.40 and 2.90, all 8 sensitivity rows, the thresholds, ch6 milestones 0, 3, 9, 11 and 14, ch7 with 11 of 18 critical and all residuals unchanged since V2.\n")
open(p,'w',encoding='utf-8').write(s)
L=open('register.md',encoding='utf-8').read().rstrip('\n').split('\n')
for k,l in enumerate(L):
    if l.startswith('| F-089 |'):
        c=l.rstrip().rstrip('|').split('|')
        while len(c)<9: c.append(' ')
        c[7]=' verified '
        L[k]='|'.join(c[:9]+[f' {T} detector PASS [B009 V3] '])+'|'
        print(L[k][-120:])
open('register.md','w',encoding='utf-8').write('\n'.join(L)+'\n')
PY
cd [REDACTED: local path] && powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id V3 -Lease f86ed3d9 -ResultStdin <<'EOF'
F-089 PASS, verified. The fix was the rename C- to C0, since F2 found no CLS fault. I reused the W11 build, which is newer than every source file: 53 pp, CLEAN, G2 passes.
The qa-BiDi check 5 grep finds 0 hits. No C- remains in the tex, figure sources, TikZ or m12; the only hit is a stale pyc. No C- or -C appears in the PDF text, figures included. C0 is used 32 times in ch5, 4 in ch6 and 2 in ch7. p35 renders C0 correctly in running text.
Numbers still match sentinel_plan.py: totals 3.70, 3.60, 3.40, 2.90; all 8 sensitivity rows and the thresholds; ch6 milestones; ch7 with 11 of 18 critical and the residuals.
No regression.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
COMPLETED V3 | board: B009 | agent: detector | board progress 21/22
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NO-TASK B009 | agent: detector | completed 21/22 | in progress 0 | pending 1 | failed 0
~~~~

### 104. 2026-12-01T12:49:56Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
NEXT: powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id G1 -Lease c939d8fb -ResultStdin <<'EOF'
<your text, exactly as it should be stored>
EOF
~~~~

### 105. 2026-12-01T12:49:58Z - director

~~~~text
$ cat ../../report/build/main.summary.txt; ls -l --time-style=+%H:%M ../../report/build/main.summary.txt ../../report/sentinel.cls ../../report/chapters/ch5-alternatives.tex ../../report/chapters/ch6-workplan.tex ../../report/chapters/ch7-risks.tex ../../report/chapters/ch8-summary.tex ../../report/front/abbreviations.tex ../../report/figures/FIGURES-ch5-ch7.md; for f in bidi img table typeset; do powershell -NoProfile -File ../../report/tools/qa-scan.ps1 -Family $f -Target main; done
SCAN img | candidates: 0
SCAN table | candidates: 0
SCAN typeset | candidates: 0
~~~~

### 106. 2026-12-01T12:50:55Z - director

~~~~text
$ powershell -NoProfile -File ../../Task-Board.ps1 complete -Board B009 -Id G1 -Lease c939d8fb -ResultStdin <<'EOF'
G1 done with qa-super on main, built at 14:48 after the last change: 53 pp CLEAN, CLS v0.12. G2 PASS, G3 PASS, G4 PASS - the bidi, img, table and typeset scans each give 0, all 15 floats are referenced, sentinel_plan.py runs clean and matches, and the palette matches. G11 partial PASS for BOOK p.34 items 4, 5, 6, 7; item 1, the abstract, goes to M13. ch5 8, ch6 5, ch7 4, ch8 1 pp. F-078 to F-089 all verified. Rows appended to gates.md; TODO.md updated.
EOF
powershell -NoProfile -File ../../Task-Board.ps1 render -Board B009
COMPLETED G1 | board: B009 | agent: director | board progress 22/22
NEXT: claim again: powershell -NoProfile -File ../../Task-Board.ps1 claim -Board B009
RENDERED B009 -> html/board-B009.html
~~~~

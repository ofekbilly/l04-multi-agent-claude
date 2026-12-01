# Milestone 11: literature, flagship paper and market (chapter wave 2: ch3, ch4)

- **Prompt:** [44](../prompts/44-milestone11-partner-takeover-ch3-ch4.md). Run on the
  **partner's computer and Claude account**, after the handoff in prompt 43.
- **Board:** B008 (24/24 completed: 14 requested by the operator, 10 added by the director: C2, Z2, W5, P3, P4, V2 and, after the operator's page check, D2, F2, V3, G2).
- **Agent log:**
  [`agent-communication/18`](../prompts/agent-communication/18-academic-team-B008.md),
  62 messages and 139 commands.
- **Intermediate PDF:**
  [`report/intermediate/Project-Sentinel-M11-intermediate.pdf`](../report/intermediate/Project-Sentinel-M11-intermediate.pdf),
  39 pages. This is not the final report.

## 1. Setup on the second computer (operator)
- **Sync.** Local `main` (clean, at `b1bfde8`) was fast-forwarded to `origin/main` `90466fc`
  (milestones 8–10 and the handoff). No reset or force push. Each collaborator commits under
  their own Git identity.
- **Environment.**
  - Claude Code 2.1.330.
  - MiKTeX LuaLaTeX and biber; the Hebrew fonts and Arial are present.
  - Python 3.12 is not installed here, so `report/.venv` was built with **Python 3.13** and the
    pinned matplotlib 3.9.2 and numpy 2.1.3, which have 3.13 wheels.
  - Baseline build before any change: 23 pages, `RESULT: CLEAN`, identical to milestone 10.
- **Permissions.** The six git-ignored `team/<role>/.claude/settings.local.json` files were
  recreated from HANDOFF.md: role-scoped `Edit` rules, the four tool commands, and
  `WebSearch`/`WebFetch` for writer and detector only. Nothing was copied from the first
  computer.
- **Course materials.** A student copied the git-ignored `academic/sources/` here; it is never
  committed.
- **Launcher `-Resume`.** `Start-Agents.ps1 -Resume` runs `claude --continue` in each agent's own
  folder with the same `--name` and permission mode, and starts fresh when there is no local
  history.
  - **Verification:** a parser check, and `-CheckOnly` for both teams, which launches nothing. The
    academic team reported "fresh (no local history)" for all six; the demo team reported
    "resume latest local session" for all four. The default launch was unchanged.
  - **Defect caught in review:** the PowerShell-window fallback built its argument list as
    `@(...) + @(...)` without parentheses, which PowerShell's argument mode does not evaluate as
    one expression. It was fixed before the first launch and checked in isolation.

## 2. Board B008
| Stream | Tasks | Outcome |
|---|---|---|
| Carried M10 findings | C1, C2 fixer; Z1, Z2 detector | F-057 (ONE-PLACE: ch1 claim reduced to a labelled assumption), F-058 (DOI spacing, CLS v0.7), F-055 and F-056 (register backfill, Skill rule `Limit and contrary sources`), new F-059 (diagrams off-centre, CLS v0.9). All verified |
| Research | S1, S2 writer | S-20–S-24 (automation bias ×2, debate failure modes, ML in project management ×2: **research gap closed**); **Du et al. 2024 full text read** (31 pp.) into `report/research/flagship-du2024.md`; S-25–S-29 (Eurostat and four vendor documents; S-30 rejected: page inaccessible) and `report/research/market-assumptions.md` |
| Figures | P1–P4 publisher | Literature-matrix table style (CLS), Figure 3.1 flagship criteria (TikZ), Figure 4.1 capability radar and Figure 4.2 TAM/SAM/SOM (Python, ILLUSTRATIVE); the positioning scatter was dropped after the red-team triage |
| Chapters | W3, W4, W5 writer | ch3 Literature and flagship paper (10 pp.), ch4 Market (6 pp.), rework after F1 |
| QA | D1, R1, T1, F1, V1, V2, G1 | Detector F-060–F-065; red team **NOT ACCEPTED** (1 blocking, 8 major, 1 minor) triaged into F-066–F-076; fixes (CLS v0.10, Skill rules, ONE-PLACE re-runs); all verified; gates passed |
| Operator visual check | D2 detector, F2 fixer, V3 detector, G2 director | F-077: section headings stranded at the foot of PDF pp. 17 and 22 (found by the operator's page inspection, missed by D1), plus table-of-contents links and bookmarks pointing to the wrong page; fixed in CLS v0.11, verified, G2 re-decided PASS |

**Interruption:** a Claude usage limit stopped the detector during V1 and the writer during W5.
After the reset, the director reopened both, and each completed on its second attempt.

## 3. Research and the flagship paper
- **Flagship:** Du et al. 2024 (ICML) is kept. The director recorded that it meets the
  booklet criteria with **partial** problem proximity (F-070): it studies LLM reasoning
  benchmarks, not project risk. ch3 states the transfer limits, adds the counter-evidence
  of Smit et al. 2024, and never presents the paper as validating Sentinel.
- **Problem anchor:** Williams et al. 2012 (early-warning signs).
- **Market figures:** the only external number is Eurostat's count of EU enterprises with
  250+ employees (54,762, 2024). Price, serviceable share and capture rate are **ILLUSTRATIVE**
  assumptions: TAM = 54,762 × $60,000 ≈ $3.29B, SAM = 30% ≈ $985.7M, SOM = 1% ≈ $9.9M per year,
  with a one-at-a-time sensitivity table. No published market-size figure is claimed.

## 4. What the independent reviewers caught
- **Detector.** List-of-figures entries mirrored left-to-right (F-060). ch2 still said no
  forecasting source existed after ch3 added two (F-061). A claim not in the flagship notes
  (F-063). Bibliography punctuation (F-064) and a justified chapter title (F-065).
- **Red team.**
  - The capability comparison was circular: it scored Sentinel's intended features against
    vendor documentation (F-066).
  - The flagship results table compared debate with the weakest baseline and omitted the
    dispersion (F-067), and an adverse appendix result was missing (F-068).
  - A mitigating factor in Goddard et al. was given a direction the source does not state
    (F-069), and the flagship criteria were overstated (F-070).
  - The literature search was not documented (F-071).
  - The market method was incomplete: the time base, scope and year were unstated (F-072),
    and the sensitivity analysis moved two assumptions together (F-073).
- **Operator.** Section headings stranded at the foot of a page (F-077; the same fix also corrected the table-of-contents links and bookmarks).
- Repeated content faults were prevented through **report-writer Skill rules**, not text
  patches. Single-place faults were fixed by re-running the Skill (ONE-PLACE).

## 5. Gates (`report/qa/gates.md`, target main, ch1–ch4, CLS v0.11)
| Gate | Decision |
|---|---|
| G2 Build | PASS, 39 pages, 0 errors, 0 undefined references, 0 overfull |
| G3 BiDi | PASS |
| G4 Figures | PASS, after F-066 and F-074 were verified |
| G11 (partial) | PASS for BOOK p.34 items 3, 6 and 7 |

## 6. Carried to milestone 12 (none blocking; CS-6 `TO-VERIFY` before submission)
- A verified source on the limits of LLM forecasting reliability.
- The public-sector organisation count for the market scope.
- Further vendors for ch4.
- The Du et al. code link and the Table A3 value.
- Crossref title-only candidates from W5.
- The cause of the foot gap on PDF p.23 (`TO-VERIFY`); re-run the heading-keep sweep and `typography-test` in the next round.

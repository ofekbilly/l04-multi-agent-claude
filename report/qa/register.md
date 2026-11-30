# Defect register (index)

One row per finding. Details: `findings/F-###.md`. Format and workflow: [README.md](README.md).
Status values: `open` → `fixed` → `verified` (or `rejected`, with a reason in the finding file).

| ID | Detected (UTC) | Severity | Family | Locus | Affected | Status | Fixed by / CLS version | Verified (UTC) |
|---|---|---|---|---|---|---|---|---|
| F-001 | 2026-11-30 16:47 | blocking | qa-typeset | TOOL | build process (A1.6, G2) | verified | operator, `tools/build.ps1` (staging) | 2026-11-30 17:18 detector PASS |
| F-002 | 2026-11-30 17:05 | major | qa-img | FIGURE-SRC, TOOL | `figures/src/sample_leadtime.py` (A3.1) | verified | operator, script + `PYTHONIOENCODING` in `build.ps1` | 2026-11-30 17:18 detector PASS |
| F-003 | 2026-11-30 17:11 | blocking | qa-infra | TOOL | `Task-Board.ps1` identity (A4.1) | verified | operator, `Get-CallerAgent` + 14 tests; live: director created B005 | 2026-11-30 19:00 detector PASS |
| F-004 | 2026-11-30 17:20 | major | qa-typeset | TOOL | `tools/build.ps1` shared staging folder (G2) | verified | operator, per-process staging in build.ps1 + render-pages.ps1 | 2026-11-30 19:00 detector PASS |
| F-005 | 2026-11-30 17:20 | blocking | qa-typeset | TOOL | `tools/build.ps1:114` undefined `$fatal`, exit code (G2) | verified | operator, `$fatal = $false` initialised | 2026-11-30 19:00 detector PASS |
| F-006 | 2026-11-30 17:20 | blocking | qa-typeset | CLS | `\nis`: shekel sign is missing glyph U+22FC (G2) | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-007 | 2026-11-30 17:20 | blocking | qa-typeset | CLS | pythonbox overfull 18 pt (G2) | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-008 | 2026-11-30 17:20 | blocking | qa-code | CLS | pythonbox code set right-to-left | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-009 | 2026-11-30 17:20 | blocking | qa-BiDi | CLS | section, table and figure numbers reversed (G3) | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-010 | 2026-11-30 17:20 | major | qa-BiDi | CLS | box background in margin, not behind text | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-011 | 2026-11-30 17:20 | major | qa-BiDi | CLS | `\en` term hyphenated across a line inside Hebrew | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-012 | 2026-11-30 17:20 | major | qa-typeset | CLS | no banner; continuation pages use front-matter footer (PRD s.11) | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-013 | 2026-11-30 17:20 | minor | qa-typeset | CLS | footer total counts main matter only | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-014 | 2026-11-30 17:20 | major | qa-img | CLS | title page: band covers start of lines | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-015 | 2026-11-30 17:20 | minor | qa-img | CLS | title page: band label not visible | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-016 | 2026-11-30 17:20 | minor | content | CLS | chapter numeral teal, PRD says amber | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-017 | 2026-11-30 17:20 | major | qa-img | FIGURE-SRC | `sample_leadtime.py`: annotation overlaps legend | verified | fixer, figure source + Skill rule, typography-test rebuilt | 2026-11-30 18:45 detector PASS |
| F-018 | 2026-11-30 17:20 | major | qa-img | FIGURE-SRC | `sample_architecture.tex`: edge label overlaps nodes | verified | fixer, figure source + Skill rule, typography-test rebuilt | 2026-11-30 18:45 detector PASS |
| F-019 | 2026-11-30 17:35 | major | content | CLS | banner watch strip missing from CLS (PRD s.11) | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-020 | 2026-11-30 17:35 | minor | content | CLS | header SENTINEL in capitals, PRD says small caps | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-021 | 2026-11-30 17:35 | major | qa-img | FIGURE-SRC | `sample_leadtime.py:30`: SYNTHETIC stamp in ForecastViolet | verified | fixer, figure source + Skill rule, typography-test rebuilt | 2026-11-30 18:45 detector PASS |
| F-022 | 2026-11-30 17:35 | major | qa-table | CLS | status colour without second cue; no CLS status command | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-023 | 2026-11-30 17:35 | major | qa-img | CLS | figure printed about 14 cm, over 12.5 cm; no capped figure command | verified | fixer, `sentinel.cls` v0.2 + Skill rule | 2026-11-30 18:45 detector PASS |
| F-024 | 2026-11-30 18:28 | major | qa-infra | TOOL | `Task-Board.ps1` history author + NEXT path (A4.1, G12) | verified | operator, `$coord` in history, `Get-ScriptRef` + 2 tests | 2026-11-30 19:00 detector PASS |
| F-025 | 2026-11-30 18:45 | major | qa-BiDi | CLS | header and footer fields mirrored under RTL (G3) | verified | fixer, `sentinel.cls` v0.3 + Skill rule | 2026-11-30 19:40 detector PASS |
| F-026 | 2026-11-30 18:45 | major | qa-typeset | CLS | text block margins mirrored: gutter left, not binding right | verified | fixer, `sentinel.cls` v0.3 + Skill rule | 2026-11-30 19:40 detector PASS |
| F-027 | 2026-11-30 18:45 | major | qa-typeset | CLS | bibliography labels in left margin, entries short of right edge | verified | fixer, `sentinel.cls` v0.3 + Skill rule | 2026-11-30 19:40 detector PASS |
| F-028 | 2026-11-30 19:00 | minor | qa-infra | TOOL | per-process staging folders never removed | verified | operator, staging folders removed in build.ps1 + render-pages.ps1 | 2026-11-30 19:40 detector PASS |
| F-029 | 2026-11-30 19:00 | minor | qa-infra | TOOL | `Test-TaskBoard.ps1` stops under PS 5.1 from Bash: Get-FileHash | verified | operator, .NET SHA-256 in Test-TaskBoard.ps1 | 2026-11-30 19:40 detector PASS |
| F-030 | 2026-11-30 19:40 | blocking | qa-typeset | CLS | Hebrew itemize bullet U+2022 missing in David CLM (G2, latent) | verified | fixer, `sentinel.cls` v0.4 + Skill rule | 2026-11-30 21:00 detector PASS |
| F-031 | 2026-11-30 20:00 | major | qa-infra | SKILL | typography test lacks regression cases [subsection, long code, definition box, status warning/on-track, Hebrew list] (G1) | verified | fixer, report-fixer Skill + 6 stress cases, `sentinel.cls` v0.4 | 2026-11-30 21:00 detector PASS |
| F-032 | 2026-11-30 20:00 | major | content | CLS | decorative teal and amber against approved colour rule; list of uses in finding | verified | fixer, `sentinel.cls` v0.4 + Skill rule | 2026-11-30 21:00 detector PASS |
| F-033 | 2026-11-30 20:00 | minor | qa-img | FIGURE-SRC | `sample_leadtime.py`: amber used for a design objective | verified | fixer, figure source + Skill rule | 2026-11-30 21:00 detector PASS |
| F-034 | 2026-11-30 20:00 | minor | qa-BiDi | CLS | watch strip runs left to right, repeats after chapter 5 | verified | fixer, `sentinel.cls` v0.4 + Skill rule | 2026-11-30 21:00 detector PASS |
| F-035 | 2026-11-30 21:00 | minor | qa-typeset | CLS | italic DejaVu Mono not loaded; comments fell back upright [latent, v0.3] | verified | fixer, `sentinel.cls` v0.4 [F3] | 2026-11-30 21:00 detector PASS |
| F-036 | 2026-11-30 21:00 | major | qa-BiDi | CLS | status icon detached from value in running text [latent, v0.3] | verified | fixer, `sentinel.cls` v0.4 [F3] | 2026-11-30 21:00 detector PASS |
| F-037 | 2026-11-30 21:00 | major | qa-img | FIGURE-SRC | `sample_architecture.tex`: monitor node violet, human node teal [colour rule] | open |  |  |
| F-038 | 2026-11-30 21:00 | minor | qa-code | CLS | wrapped code: first continuation not indented | open |  |  |

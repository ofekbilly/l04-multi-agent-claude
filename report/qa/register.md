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
| F-035 | 2026-11-30 19:00 UTC, recorded as 21:00 local | minor | qa-typeset | CLS | italic DejaVu Mono not loaded; comments fell back upright [latent, v0.3] | verified | fixer, `sentinel.cls` v0.4 [F3] | 2026-11-30 19:00 UTC, recorded as 21:00 local; detector PASS |
| F-036 | 2026-11-30 19:00 UTC, recorded as 21:00 local | major | qa-BiDi | CLS | status icon detached from value in running text [latent, v0.3] | verified | fixer, `sentinel.cls` v0.4 [F3] | 2026-11-30 19:00 UTC, recorded as 21:00 local; detector PASS |
| F-037 | 2026-11-30 19:00 UTC, recorded as 21:00 local | major | qa-img | FIGURE-SRC | `sample_architecture.tex`: monitor node violet, human node teal [colour rule] | verified | fixer, figure source `sample_architecture.tex` | 2026-11-30 19:20 UTC detector PASS |
| F-038 | 2026-11-30 19:00 UTC, recorded as 21:00 local | minor | qa-code | CLS | wrapped code: first continuation not indented | verified | fixer, `sentinel.cls` v0.5 | 2026-11-30 19:20 UTC detector PASS |
| F-039 | 2026-11-30 23:26 UTC | major | qa-typeset | CLS | bibliography prints verification notes in every entry | verified | fixer, `sentinel.cls` v0.6 + Skill rule | 2026-11-30 23:46 UTC detector PASS |
| F-040 | 2026-11-30 23:26 UTC | major | qa-table | CLS | justified p-columns stretch word spacing in tables | verified | fixer, `sentinel.cls` v0.6 + stress case | 2026-11-30 23:46 UTC detector PASS |
| F-041 | 2026-11-30 23:26 UTC | major | content | ONE-PLACE | O1 at least 4 weeks vs REQ-01 median 4 weeks | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-042 | 2026-11-30 23:26 UTC | minor | qa-BiDi | SKILL | prefix letter glued to LTR term without maqaf [11 places] | verified | fixer, report-writer Skill + 11 places | 2026-11-30 23:46 UTC detector PASS |
| F-043 | 2026-11-30 23:26 UTC | minor | content | ONE-PLACE | second-person `ראו` in ch2 | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-044 | 2026-11-30 23:26 UTC | major | content | ONE-PLACE | ch1 states Vanhoucke background as finding; non sequitur in ch1 and ch2 [RT5] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-045 | 2026-11-30 23:26 UTC | minor | qa-img | FIGURE-SRC | fig 2.1 intervention window teal [colour rule] | verified | fixer, figure source | 2026-11-30 23:46 UTC detector PASS |
| F-046 | 2026-11-30 23:35 UTC | major | content | ONE-PLACE | problem stated as frequent fact without source [RT1] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-047 | 2026-11-30 23:35 UTC | major | content | ONE-PLACE | synthetic backtest circular; ch2 contradicts on data [RT2] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-048 | 2026-11-30 23:35 UTC | major | content | ONE-PLACE | `נשענים על מחקר מאומת` overstates sources [RT3] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-049 | 2026-11-30 23:35 UTC | major | content | SKILL | Skill lacks rule against claims beyond abstract evidence [RT1, RT3, RT5] | verified | fixer, report-writer Skill + F-044/046/048 | 2026-11-30 23:46 UTC detector PASS |
| F-050 | 2026-11-30 23:35 UTC | major | content | ONE-PLACE | S-03 formal-assessment limit not addressed [RT4] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-051 | 2026-11-30 23:35 UTC | major | content | ONE-PLACE | research question embeds the solution [RT6] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-052 | 2026-11-30 23:35 UTC | major | content | ONE-PLACE | targets lack rationale; O2, O3 no baseline [RT7] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-053 | 2026-11-30 23:35 UTC | minor | qa-img | FIGURE-SRC | fig 2.1 labels current state as fact [RT7] | verified | fixer, figure source | 2026-11-30 23:46 UTC detector PASS |
| F-054 | 2026-11-30 23:35 UTC | minor | content | ONE-PLACE | megaproject evidence without bridge to portfolio [RT8] | verified | fixer, ONE-PLACE via report-writer | 2026-11-30 23:46 UTC detector PASS |
| F-055 | 2026-11-30 23:35 UTC | major | content | SKILL | register lacks supporting abstract sentence [RT9] | open | | |
| F-056 | 2026-11-30 23:35 UTC | minor | content | SKILL | register has no limit or contrary sources [RT9] | open | | |
| F-057 | 2026-11-30 23:46 UTC | minor | content | ONE-PLACE | ch1 Flyvbjerg 2006 conclusion beyond abstract [F-049 pattern] | open | | |
| F-058 | 2026-11-30 23:46 UTC | minor | qa-typeset | CLS | bibliography [2] DOI letter-spaced by justification | open | | |

---
name: qa-table
description: QA family for Project Sentinel used by the Detector: table alignment and column order (EX02 Table 2).
---

# qa-table

Used by the `detector` within `report-detector`. Record confirmed defects only, as findings
(`../../report/qa/README.md`); never fix.

Checks: caption **above** the table and numbered by chapter; first column on the right; header row with
`\SentinelTableHead`/`\colhead`; zebra rows; width within the text block (at most 12.4 cm, nothing in the
margin); numbers right-to-left order not broken; every table referenced and explained in the text (scan
`-Family table` plus page images).
Also [fix round Q1, F-022]: every status colour carries a second cue; in sources, a cell coloured with
`\textcolor{BreachRed|SignalAmber|ClearTeal}` instead of `\statuscritical` / `\statuswarning` /
`\statusontrack` is a finding.
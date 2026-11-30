---
name: qa-typeset
description: QA family for Project Sentinel used by the Detector: compilation warnings: errors, overfull/underfull boxes, missing glyphs, undefined references (EX02 Table 2).
---

# qa-typeset

Used by the `detector` within `report-detector`. Record confirmed defects only, as findings
(`../../report/qa/README.md`); never fix.

Checks: build summary (`tools/build.ps1`) and scan `-Family typeset`: 0 errors, 0 undefined references
or citations, 0 missing glyphs (a missing glyph means a character the font cannot show), overfull boxes over
5 pt = finding, biber clean, no rerun request. Map each log line to its page and source line.
Layout [fix round Q2, F-026, F-027]: on EVERY page image, including the last one [bibliography], measure the
dark-pixel extent: right margin 3.0 cm [binding side], left 2.5 cm, and no list label or text outside it.
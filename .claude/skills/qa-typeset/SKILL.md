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
Headings and link targets [F-077]:
- Run `python -I tests/heading_keep_sweep.py` from `../../report/` on every change of `sentinel.cls`: it moves a
  section followed by a subsection across a page foot and checks that no heading is stranded and that each
  bookmark is on its heading's page. Exit 1 = finding [CLS], with the failing positions.
- In each target, compare every `section.*` and `subsection.*` named destination's page label with the page
  number of the same entry in the `.toc` [pypdf]: any difference = finding [a TOC link or bookmark lands on
  the wrong page]. A heading that is the last line of its page, with its body or subheading on the next
  page, is a finding too.
- A page that ends more than 4 body lines early is a candidate. Note what follows it: a heading pair or a
  float that does not fit is expected; anything else is a finding.
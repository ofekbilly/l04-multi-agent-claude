---
name: qa-BiDi
description: QA family for Project Sentinel used by the Detector: RTL/LTR correctness in bidirectional Hebrew-English text (EX02 Table 2).
---

# qa-BiDi

Used by the `detector` within `report-detector`. Record confirmed defects only, as findings
(`../../report/qa/README.md`); never fix.

Checks (BOOK Prompt B2, ch.14):
1. Scan `-Family bidi`: Hebrew words that start with a final letter (ך ם ן ף ץ) = reversed Hebrew.
2. On every page image: reversed English words or acronyms; split or reversed numbers, decimals, ranges,
   dates, currency (the symbol on the wrong side); mirrored headers or footers; reversed section or figure
   numbers (`2.1` where `1.2` is meant); English phrases hyphenated across a line break inside Hebrew;
   code or diagrams rendered right-to-left; boxes whose frame is not behind their text.
3. In sources: English or numbers not wrapped in `\en`/`\num`/`\pct`/`\range`/`\nis`/`\usd`.
Locus: a fault that comes from the template or a command is `CLS`; an unmarked word is `ONE-PLACE` unless
it repeats (then `SKILL`: report-writer lacks the rule).
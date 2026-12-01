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
4. Ranges and IDs [F-079, F-080]:
   - Grep the chapters and front matter for two LTR units joined by a dash:
     `\\(en|num)\{[^}]*\}\s*(--|–|-)\s*\\(en|num)\{`. Every hit must be `\range{..}{..}`; it renders reversed
     [`T4.3–T4.1`].
   - On every page image, and in the pypdf text of every page, look for a line that ends in an ID
     prefix and a hyphen [`SEC-`, `REQ-`] or in a prefix letter and a hyphen [`ב-`], with its number on the
     next line. Since CLS v0.12 there is no break at an explicit hyphen; such a line = finding [CLS].
5. Labels that end or start with a neutral character [F-089]: grep `\\en\{[-+'/]|\\en\{[^}]*[-+'/]\}`. A
   label such as `C-` is set correctly as one LTR unit, but in RTL reading the minus sits on the right
   and is met first [`-C`], and after a prefix letter it runs into the maqaf [`ו-` + `C-`]. A hit used as
   a name in running text = finding, locus SKILL [report-writer label rule]; not CLS. Before proposing a
   CLS cause for a reversed unit, compare its page image with the same text in an LTR `\hbox`: identical
   pixels mean the CLS sets it as one LTR unit.
6. Relations [F-110]: on every table and page image, an equation or comparison of IDs and numbers
   [`K1 = 0.15`] must read left to right as written in the source. Grep
   `\\en\{[^}]*\}\s*(=|<|>|\$[<>]\$)\s*\\(num|en)\{` in chapters/ and front/: each hit is a relation
   split into units = finding, locus SKILL [report-writer relation rule].
Locus: a fault that comes from the template or a command is `CLS`; an unmarked word is `ONE-PLACE` unless
it repeats (then `SKILL`: report-writer lacks the rule).
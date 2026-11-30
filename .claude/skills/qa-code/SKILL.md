---
name: qa-code
description: QA family for Project Sentinel used by the Detector: code background and pythonbox overflow (EX02 Table 2).
---

# qa-code

Used by the `detector` within `report-detector`. Record confirmed defects only, as findings
(`../../report/qa/README.md`); never fix.

Checks: every code block uses `pythonbox`; code is left-to-right and not mirrored; background `Paper` with
a thin frame; no line overflows the box or the page (scan `-Family code`: lines over 78 characters;
overfull boxes at the code's source line in the build summary); code is legible at print size.
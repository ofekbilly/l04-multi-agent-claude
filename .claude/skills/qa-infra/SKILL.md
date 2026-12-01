---
name: qa-infra
description: QA family for Project Sentinel used by the Detector: correct project structure (EX02 Table 2; EX02 s.3.3 and s.6).
---

# qa-infra

Used by the `detector` within `report-detector`. Record confirmed defects only, as findings
(`../../report/qa/README.md`); never fix.

Checks (scan `-Family infra`): `main.tex`, one `.tex` per chapter, `sentinel.cls`, `references.bib`,
`PRD.md`, `PLAN.md`, `TODO.md`, `README.md` (report and repository root), `SKILLS.md` listing every
Skill with its file, figure sources in `figures/src`, build script, QA register; no build output or
personal data committed.

Front-matter navigation [F-109]: on the TOC page images, every unnumbered front or back part the
reader can reach [executive summary, list of figures, list of tables, abbreviations, references] has a
TOC line with the right page. A missing list of figures or tables = finding, locus CLS [sentinel.cls
adds the entries]; a missing \chapter* part written by the writer = locus SKILL [report-writer].
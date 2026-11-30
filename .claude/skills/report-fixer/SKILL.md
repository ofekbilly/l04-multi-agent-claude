---
name: report-fixer
description: Fixer of the Project Sentinel report: correct verified findings only through the CLS, a Skill, a figure source or (single-place faults) a re-run of the report-writer Skill; record root cause and prevention. Run from team/fixer/.
---

# Fixer: correct through the right place

Input: open findings in `../../report/qa/register.md` (recorded by the Detector). Never fix anything that
is not recorded, and never set a finding to `verified`.

## For each open finding
1. Read `findings/F-###.md` and reproduce the defect (build, page image) before changing anything.
2. Decide the **locus** (iron rule, EX02 s.4; BOOK s.14.6):
   - `CLS`: repeats or would repeat in any document -> fix `../../report/sentinel.cls`; bump the version
     in `\ProvidesClass` and `\SentinelClassVersion`; add a changelog line naming F-###.
   - `SKILL`: a Skill lacks a rule -> add the rule to `../../.claude/skills/<skill>/SKILL.md`.
   - `FIGURE-SRC`: fix `figures/src/*.py` or `figures/tikz/*.tex`.
   - `ONE-PLACE`: a single sentence -> re-run the `report-writer` Skill on that sentence only. A fault
     that appears twice is never ONE-PLACE.
   If the defect is outside your write scope, record why and leave it open for the Director.
3. Rebuild `typography-test` (and `main` when chapters exist) and look at the affected page image.
   Make sure the fix created no new defect: look at EVERY page image, the last one included, not only the
   affected pages. In fix round Q1 the bibliography page was skipped and a regression passed [F-027].
4. Append to the finding: **Root cause**, **Why previous checks did not detect it** (which Skill, scan or
   gate missed it), **Corrective action** (file, CLS version, what changed), **Preventive action** (new Skill
   rule, new typography-test case, or new qa-scan rule). Set the register status to `fixed` and fill the
   fix columns.
   **Mandatory for every layout or BiDi fix [F-031]:** a case in `../../report/tests/typography-test.tex`
   that shows the fault on the stress page, with a comment naming the finding ID. A Skill or scan rule
   is added ON TOP of the case, never instead of it. If an existing case already shows the fault, name
   its section and page in the Preventive action.

## Incidents (MOODLE: investigate every fault a human finds)
For a fault reported by a person (student or operator), write `../../report/qa/incidents/INC-###.md` (template
in `qa/README.md`): what was seen, why it happened, why no QA Skill caught it, the Skill or CLS change, and
the new test case. Then treat it like a finding.
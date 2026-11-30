# Quality control: defect and incident register

Every defect in the report is recorded here **as it occurs**. Nothing is invented or back-filled.
The workflow, Skills and gates are defined in [`../PRD.md`](../PRD.md) §13–§15 and in the Skills
`report-detector`, `report-fixer`, `report-redteam` and `qa-super`.

## Workflow (one QA round = one board chain)
```
Writer/Publisher produce ──► Detector detects ──► Red Team challenges (content rounds)
        (report-writer,         (report-detector,     (report-redteam)
         report-publisher)       qa-* families)              │
                                     │                       ▼
                                     └──────────► Fixer fixes through Skill / CLS / figure source
                                                   (report-fixer; locus rule)
                                                             │
                                Detector verifies ◄──────────┘
                                         │
                                Director decides the gate (qa-super) ──► qa/gates.md
```
- The Detector and the Fixer are always different agents. The Detector never fixes, and the
  Fixer never verifies its own fix.
- The Red Team writes to `qa/redteam/`. Its points become findings only after the Detector
  records them, or after the Director accepts them as content findings.

## Files
| File | Written by | Content |
|---|---|---|
| `register.md` | Detector (new rows, verification), Fixer (fix columns) | One row per finding: the index |
| `findings/F-###.md` | Detector creates it; Fixer and Detector append | One finding, in the template below |
| `incidents/INC-###.md` | Fixer, with the person who found the fault | **Incident investigation** for every fault found by a *human* (MOODLE) |
| `redteam/RT-<round>.md` | Red Team | Independent critical review |
| `gates.md` | Director | Gate decisions G1–G12, with evidence |

## Finding template: `findings/F-###.md`
```markdown
# F-### <short title>
| Field | Value |
|---|---|
| Finding ID | F-### |
| Severity | blocking / major / minor |
| QA family | qa-BiDi / qa-table / qa-code / qa-img / qa-typeset / qa-infra / qa-cls-version / content |
| Affected file or requirement | e.g. report/sentinel.cls; requirement A1.9 |
| Locus (proposed by the Detector) | CLS / SKILL / FIGURE-SRC / ONE-PLACE / TOOL |
| Detected by / when | detector, <UTC time>, board <B###> task <T#> |

## Evidence
Page, exact text or a description of the rendered page, the log line, and the rule broken (with source).

## Root cause            (Fixer)
## Why previous checks did not detect it   (Fixer, with the Detector)
## Corrective action     (Fixer: what changed, which file, CLS version or Skill, commit)
## Preventive action     (Fixer: new rule in a Skill, a new stress-page case, or a scan rule)
## Verification          (Detector: rebuild, page re-check, PASS / FAIL, UTC time)
```

## Incident template: `incidents/INC-###.md`
Same fields as a finding, plus **Found by (human)** and **Which QA Skill should have caught it**.
An incident always ends with a Skill or CLS change and a new stress-page case, so the same fault
is caught automatically next time.

## Locus rule (iron rule, EX02 §4)
| Locus | Meaning | Who fixes, where |
|---|---|---|
| `CLS` | The fault would repeat in every document | Fixer: `sentinel.cls`, version bump and changelog line |
| `SKILL` | A Skill lacks a rule, so it produced or missed the fault | Fixer: `.claude/skills/<skill>/SKILL.md` |
| `FIGURE-SRC` | A generated figure is wrong | Fixer: `figures/src/*.py` or `figures/tikz/*.tex` |
| `ONE-PLACE` | A one-time fault in one sentence | Fixer re-runs the `report-writer` Skill on that sentence. A repeated fault is never ONE-PLACE |
| `TOOL` | A fault in the build or QA scripts (`tools/`) | Fixer, or the operator during development: `tools/*.ps1`, with a test or re-run as proof |

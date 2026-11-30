# Skills used in this project (EX02 §5: the list of Skills, with the files)

All Skill files are in the repository under [`../.claude/skills/`](../.claude/skills/). Each is a
`SKILL.md` that an agent loads as its working procedure.

## Academic report team (milestone 9 onward)
| Skill | Used by | Purpose | File |
|---|---|---|---|
| `sentinel-director` | director | Plan and delegate through task boards, enforce the PRD, run QA chains, decide gates | [SKILL.md](../.claude/skills/sentinel-director/SKILL.md) |
| `sentinel-board` | all six | Shared worker loop, message formats, build/scan/render commands | [SKILL.md](../.claude/skills/sentinel-board/SKILL.md) |
| `report-writer` | writer (fixer for ONE-PLACE fixes) | Hebrew chapters with CLS BiDi commands, verified sources, labelled data | [SKILL.md](../.claude/skills/report-writer/SKILL.md) |
| `report-publisher` | publisher | LaTeX architecture, CLS features, Python and TikZ figures | [SKILL.md](../.claude/skills/report-publisher/SKILL.md) |
| `report-detector` | detector | Detection runs, finding records, verification runs | [SKILL.md](../.claude/skills/report-detector/SKILL.md) |
| `report-fixer` | fixer | Fixes through CLS / Skill / figure source / ONE-PLACE; root cause; prevention; incidents | [SKILL.md](../.claude/skills/report-fixer/SKILL.md) |
| `report-redteam` | redteam | Independent critical review, 10 weakest points | [SKILL.md](../.claude/skills/report-redteam/SKILL.md) |

## QA Skills (EX02 §4 step 5 and Table 2: the full recommended set of eight)
| Skill | Used by | Purpose (EX02 Table 2) | File |
|---|---|---|---|
| `qa-super` | director | Super-orchestrator of all QA families; gate decisions | [SKILL.md](../.claude/skills/qa-super/SKILL.md) |
| `qa-BiDi` | detector | RTL/LTR correctness in bidirectional text | [SKILL.md](../.claude/skills/qa-BiDi/SKILL.md) |
| `qa-table` | detector | Table alignment, column order | [SKILL.md](../.claude/skills/qa-table/SKILL.md) |
| `qa-code` | detector | Code background, pythonbox overflow | [SKILL.md](../.claude/skills/qa-code/SKILL.md) |
| `qa-img` | detector | Placement, frames and captions of images | [SKILL.md](../.claude/skills/qa-img/SKILL.md) |
| `qa-typeset` | detector | Compilation warnings (hbox/vbox) | [SKILL.md](../.claude/skills/qa-typeset/SKILL.md) |
| `qa-infra` | detector | Correct project structure | [SKILL.md](../.claude/skills/qa-infra/SKILL.md) |
| `qa-cls-version` | detector | CLS version against the standard version | [SKILL.md](../.claude/skills/qa-cls-version/SKILL.md) |

Deterministic helpers called by these Skills: [`tools/build.ps1`](tools/build.ps1),
[`tools/qa-scan.ps1`](tools/qa-scan.ps1) and [`tools/render-pages.ps1`](tools/render-pages.ps1).

## Infrastructure Skills (milestones 3–8, L04 demo team)
| Skill | Used by | Purpose | File |
|---|---|---|---|
| `mesh-check` | master | Full-mesh PING/PONG connectivity test | [SKILL.md](../.claude/skills/mesh-check/SKILL.md) |
| `creative-round` | master | Creative delegation demo (art, poem, joke) | [SKILL.md](../.claude/skills/creative-round/SKILL.md) |
| `task-board` | master | Shared task board; it ran the expert committee (B004) | [SKILL.md](../.claude/skills/task-board/SKILL.md) |

Prompt history and agent messages: [`../prompts/`](../prompts/README.md).

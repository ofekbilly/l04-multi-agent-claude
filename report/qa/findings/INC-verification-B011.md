# Incident verification, INC-001 to INC-007 [detector, 2026-12-01 15:43 UTC, board B011 task V1]

Written here, not in the Verification sections of report/qa/incidents/INC-00*.md, because report/qa/incidents/ is outside the Detector's write scope [team/detector/CLAUDE.md: report/qa/findings/** and register.md]. The Fixer or Director may copy each row into its incident.
Build basis: the B011 V1 build above [main 60 pp clean; typography-test clean, CLS v0.14]. Per README, an incident ends with a Skill or CLS change and a stress-page case.

| Incident | Findings | Correction on the page | Skill or CLS change present | Stress case | Result |
|---|---|---|---|---|---|
| INC-001 | F-102, F-103 H01, F-111, F-112 | PASS except T4.1 margin [F-112] | report-writer s.Requirements, objectives and acceptance, l.115 | not applicable, content; accepted | FAIL until F-112 is closed |
| INC-002 | F-103, F-115 | PASS, Fig 5.3-5.4 p40, p42; ch5 l.265 | report-writer l.186-187 text, figure and caption agree. The cited report-publisher reading-scale and legend rule [P1] is absent | not applicable; three-way check by the detector | PASS on the writer rule; publisher part as INC-006 |
| INC-003 | F-104, F-113 | PASS, ch6 l.111-144, ch8 l.48 | report-writer Work plan rules, s. at l.223; capacity assertion in sentinel_plan.py only recommended | not applicable, content | PASS |
| INC-004 | F-105, F-114 | PASS, Table 7.1-7.2, Fig 7.1 p53 | report-writer l.195-209 risk rules incl. no double counting and LLM-agent checklist | not applicable, content | PASS |
| INC-005 | F-106 H09, F-108 | PASS, see F-106, F-108 | report-writer l.18 reader-facing text, l.22-24 first use | not applicable, wording | PASS |
| INC-006 | F-106 H08, F-107 | PASS on the figures, p30, p38, p40, p53 | heat-map asserts present [ch7_risk_heatmap.py l.36]; report-writer legends rule present; **report-publisher reading-scale readability rule cited as P1 is not in report-publisher SKILL.md** [no diff] | none added; only recommended | **FAIL**: Skill rule missing and no stress case |
| INC-007 | F-109, F-110 | PASS, TOC p3, Table 5.3 p38 | sentinel.cls v0.14 l.464-467; qa-infra l.16-18; qa-BiDi check 6; report-writer l.51 | typography-test TOC and F-110 cases, build clean | PASS |

## B011 V2 update [2026-12-01 15:49 UTC]
- INC-001: F-112 now PASS [T4.1 margin procedure, ch5 l.335-336, page 43]. Result: **PASS**.
- INC-006 and F-107: not re-checked, as instructed; stay FAIL pending the user decision on report-publisher SKILL.md.
- The Verification sections that the Fixer copied into INC-001 to INC-007 [F3] match the V1 rows of this file.
- Register: after the 17:45 rebuild, F-001 to F-101 match commit c853f89 byte for byte; V1 statuses of F-102 to F-115 re-entered; F-112 and F-116 verified in V2.

## B011 V3 update [2026-12-01 15:55 UTC]
- INC-006: report-publisher SKILL.md section Reading-scale readability [line 63] is present and substantive [size floor, no touching with asserts, narrow-mark floor, coincident series, unknown not low, notation, no internal IDs, diagram legends and reject paths]. F-107 PASS. Stress case: no typography-test page added; the rule's build-stopping asserts in the figure scripts serve as the automatic check, accepted. Result: **PASS**.
- INC-002: the publisher part it cited is now present. Result: **PASS**.

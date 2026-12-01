# Triage of RT-B011-R1 [detector, 2026-12-01 15:23 UTC, board B011 task T1]

All points checked against the working tree and sentinel_plan.py output. No build.

| RT # | Decision | Finding | Reason |
|---|---|---|---|
| 1 | accepted, major | F-111 | Confirmed ch5 l.200-203; matrix and sensitivity unchanged after REQ-05 became binding. |
| 2 | accepted, major | F-112 | Confirmed ch5 l.312-313; no metric, margin or rule. Grouped with 5, same root. |
| 3 | accepted, major | F-113 | Confirmed ch6 l.129-132; no effort or levelling; partner step uncommitted. |
| 4 | accepted, major | F-114 | Confirmed ch7 l.105, l.111. Grouped with 6 and 7, same root. |
| 5 | accepted, major | F-112 | Confirmed ch2 l.99, median over detected events only. |
| 6 | accepted, minor | F-114 | Confirmed ch7 l.116 wording. |
| 7 | accepted, minor | F-114 | Confirmed: LOOP-22 residual 2 in sentinel_plan.py, P 1 before the cap exists. |
| 8 | accepted, minor | F-115 | Clarity defect; the H02 contradiction itself is resolved, as RT says. |
| 9 | partly accepted, minor | F-113 | Rejected: staggered starts; the plan has ES 9 EF 11 for all three, fully parallel. Accepted: the range 9-11 with two weeks each should be weeks 10-11. |

Rejected outright: none. Adequate corrections listed by RT [H02/H14, H03, H04 requirements side, H10, H15, H16 counts] are not re-checked here; they are V1 scope.

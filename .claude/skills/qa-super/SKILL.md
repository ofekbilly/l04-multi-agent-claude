---
name: qa-super
description: QA super-orchestrator (EX02 Table 2) for Project Sentinel: runs the QA families in order through the Detector, collects findings and decides quality gates G1-G12. Used by the Director.
---

# qa-super: orchestrate all QA families and decide gates

Order (BOOK ch.19, template first): `qa-infra` -> `qa-cls-version` -> `qa-typeset` -> `qa-BiDi` ->
`qa-table` -> `qa-code` -> `qa-img` -> content and red team.

1. Delegate detection to the `detector` as a board task (never detect and fix in one agent).
2. Read the register and the finding files; a gate passes only when every blocking finding of its families is
   `verified` and the evidence is current (built after the last change).
3. Gate map (PRD s.15): G1 CLS stress page = typography-test with 0 blocking findings in qa-BiDi, qa-typeset,
   qa-table, qa-code, qa-img and qa-cls-version; G2 build summary clean; G3 qa-BiDi clean on main; G4 qa-img
   clean; G7 content counts; G8 red-team rounds closed; G9 two fresh-clone builds equal; G10 qa-infra clean;
   G11 BOOK p.34 checklist; G12 at least one incident and logged Detector and Fixer runs.
4. Write the decision row in `../../report/qa/gates.md`: date, gate, target, PASS or FAIL, evidence.
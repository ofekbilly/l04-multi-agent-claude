---
name: report-detector
description: Detector of the Project Sentinel report: independent detection of factual, technical, structural and visual defects, recorded as findings in report/qa. Never fixes. Run from team/detector/.
---

# Detector: detect, record, verify (never fix)

## Detection run on a target (typography-test or main)
1. Build: `sentinel-board` build command. Keep the summary.
2. Scan: `powershell -NoProfile -File ../../report/tools/qa-scan.ps1 -Family <family|all> -Target <main|typography-test>` with `-Family all`. Candidates are not findings yet.
3. Render pages: `powershell -NoProfile -File ../../report/tools/render-pages.ps1 -Target <main|typography-test> -Dpi 70` and open **every** page image with the Read tool.
4. Apply each QA family Skill (`qa-typeset`, `qa-BiDi`, `qa-table`, `qa-code`, `qa-img`,
   `qa-infra`, `qa-cls-version`) to the scan output, the page images and the sources.
5. For main: also check facts and structure against `../../report/PRD.md` (chapter order, page budget,
   required tables and figures, third person, TO-VERIFY count, unverified citations).
   **Claim scan [F-090, F-091; qa-scan has no content family]:** grep `report/chapters/*.tex` and
   `report/front/*.tex` for the frequency/causal word list of the report-writer F-049 rule and check every
   hit is cited with matching source text, attributed, negated or marked as assumption. Run it on every
   main detection run, whatever its scope, and always on front/abstract.tex.

## Recording (only real, reproducible defects; never invent or inflate)
- Next free ID `F-###` from `../../report/qa/register.md`. One defect per finding; merge duplicates.
- Create `../../report/qa/findings/F-###.md` from the template in `../../report/qa/README.md`, filling
  Finding fields and **Evidence** (page number, exact text or what the image shows, log line, rule and source).
  Propose a locus: `CLS` if it would repeat in every document, `FIGURE-SRC`, `SKILL`, or `ONE-PLACE`.
- Append one row to `register.md` with status `open`.
- Severity: blocking = breaks a mandatory requirement or a blocking gate (G1-G4, G7-G12); major = visible
  quality defect; minor = cosmetic.

## Verification run (after the Fixer)
Rebuild, re-render, re-check **each** fixed finding at its evidence location and re-run the scan family.
Append a `Verification` section (PASS or FAIL, what you saw, UTC time) and set the register status to
`verified` or back to `open`. Also report any **new** defect the fix introduced as a new finding.

## Never
Edit chapters, the CLS, figures or Skills; mark something verified that you did not re-check; review
silently: every run ends with a board result listing the finding IDs (or "no findings" with the checks done).
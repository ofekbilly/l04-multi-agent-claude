---
name: qa-img
description: QA family for Project Sentinel used by the Detector: placement, frames and captions of images and diagrams (EX02 Table 2; BOOK 16.6).
---

# qa-img

Used by the `detector` within `report-detector`. Record confirmed defects only, as findings
(`../../report/qa/README.md`); never fix.

Checks: the four figure rules (Hebrew caption saying what is shown; number referenced in the text; legible in
print with no overlapping labels; consistent colours with one meaning each); caption **below**; the figure
inside the text block; graphics generated from `figures/src` or TikZ (scan `-Family img`); SYNTHETIC or
illustrative data labelled in graph and caption; no external or copyrighted image.
Also [fix round Q1]: printed width at most 12.5 cm, measured on a 150 dpi page image [F-023];
ForecastViolet only on AI-forecast output, not on stamps or decoration [F-021]; the title-page band
label and motif visible and no title text under the band [F-014, F-015].
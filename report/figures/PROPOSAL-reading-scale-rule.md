# Proposed rule for the report-publisher Skill [board B011 P1, M14]

Status: APPLIED by the operator session on 2026-12-01 with the user's explicit approval (appended verbatim to the Skill). Originally, editing `.claude/skills/report-publisher/SKILL.md` was denied to the publisher
session [outside its write scope]. Someone with that permission appends the section below to the end of
the Skill file, unchanged.

---

## Reading-scale readability [M14; SR-M13 H08, H13, H14, H17, H18; F-103, F-106, F-107]
A figure is checked as the reader sees it: printed at its final width, at 100 percent, never only
zoomed. Before completing any figure task, render the page at 110 dpi or more and check each item:
- **Size floor.** No text below 6 pt at final size; IDs and values 6.5 pt or more. Never shrink a
  font to fit: change the layout [stack panels, widen cells, move lists under the plot].
- **No touching.** No label, ID, value or marker touches another or a line. Every element that can
  grow [IDs per cell, labels per bar] has a written capacity and an `assert` that stops the build
  when the data exceed it [example: heat map at most 3 IDs per line, 9 per cell].
- **Narrow marks.** A segment or bar that holds a label must be at least 0.45 cm at final width;
  assert it from the data, or move the label outside.
- **Coincident series.** Equal values must stay distinguishable: offset the series sideways
  [never the value axis], or vary marker and line style.
- **Unknown is not low.** "Not documented" or missing evidence is never drawn as 0; break the line
  and list it in the key.
- **Notation.** Symbols with indices use mathtext or LaTeX math [`$S_j$`, `$w_i \times c_{ij}$`],
  never raw underscores.
- **Self-contained.** No internal working IDs [S-xx, F-xxx, task IDs] in a figure; sources go in
  the LaTeX caption through the citation mechanism.
- **Diagrams.** Every line style, box style and boundary has a legend entry. A diagram states its
  view [structural or logical]. Every decision branch is drawn, including reject, and a rejected
  item can never reach an action. Boundaries are named for what they separate [organisation versus
  system], and caption text must match the drawing.
- **Long side text squeezes plots.** Text beside a polar or square plot shrinks the plot area
  under constrained layout; put long notes in the key below.

# Figures and table styles for chapters 3 and 4 (board B008, publisher)

Colour rule (prompt 39, F-032): navy is structure, Slate is neutral, teal only for the Sentinel
row and series, amber only for warnings. Both ch3 items compile cleanly in
`tests/typography-test.tex` (section 2.5) with CLS 0.8.

| # | File | Intended label | Numbers shown | Suggested Hebrew caption |
|---|---|---|---|---|
| 1 | `figures/tikz/ch3_flagship_criteria.tex` (TikZ) | `fig:ch3-flagship-criteria` | none (conceptual) | מאמר הדגל נמצא בחיתוך של שלושת הקריטריונים: במה שפיטה, קרבה לבעיה וחזרתיות |
| 2 | CLS `litmatrix` environment (table style, CLS 0.8) | `tab:ch3-litmatrix` | none; coverage marks only | מטריצת הספרות: השורות מקורות, העמודות נושאים; המשבצת המסומנת היא פער הידע |

## How to include them
```latex
\begin{figure}[htbp]
  \input{figures/tikz/ch3_flagship_criteria.tex}
  \caption{...}
  \label{fig:ch3-flagship-criteria}
\end{figure}

\begin{table}[htbp]
  \caption{...}                       % caption ABOVE the table
  \label{tab:ch3-litmatrix}
  \begin{litmatrix}{4}                % number of theme columns
    \SentinelTableHead
    \colhead{מקור} & \colhead{נושא 1} & \colhead{נושא 2} & \colhead{נושא 3} & \colhead{נושא 4} \\
    S-03 \cite{...} & \litfull & \litpart & \litnone & \litnone \\
    \litflagshiprow \textbf{S-09} \cite{...} & \litnone & \litnone & \litfull & \litfull \\
    \midrule
    \litownrow \textbf{\en{Sentinel}} & \litfull & \litfull & \litfull & \litgap \\
  \end{litmatrix}
  \litlegend                          % key: full, partial, not examined, gap
\end{table}
```
Marks: `\litfull` examined fully [full disc], `\litpart` partly [half disc], `\litnone` not
examined [dash], `\litgap` the gap cell [navy tint plus the word פער]. `\litflagshiprow` tints the
flagship row navy; `\litownrow` tints the Sentinel row light teal; put `\midrule` before it.
Column widths: `\SentinelLitSourceWidth` 3.8 cm, `\SentinelLitThemeWidth` 1.9 cm; with 5 theme
columns, set the theme width to 1.6 cm, because the table must fit the 15.5 cm text width.

## Notes
- The criteria are taken from BOOK s.5.2 p.13: a high-ranked peer-reviewed venue; direct
  closeness to the problem, meaning the model can serve as the project's basis; replicability with
  quantitative metrics. `research/sources.md` judges candidates on "relevance, methodological
  quality, recency or influence". Its wording differs from the BOOK, so the writer should align
  the flagship justification in ch3 with the BOOK criteria.
- Every coverage mark in the matrix must come from a verified source (CS-4). The table style
  claims nothing by itself.

# Chapter 4 figures (board B008, task P2; reworked in P4 for F-066, F-074 and the 2024 M-01)

All values come from `figures/src/sentinel_assumptions.py`, which copies the FINAL
`research/market-assumptions.md` s.3 and s.6 with the same IDs and labels. Asserts stop the build
if TAM, SAM, SOM or T-4 drift. Each figure prints the word ILLUSTRATIVE, and each caption must
say להמחשה. Every number shown must also appear in the text or a table (PRD s.12). Both figures
compile cleanly in `tests/typography-test.tex` (section 2.6).

| # | File | Intended label | Numbers shown | Suggested Hebrew caption |
|---|---|---|---|---|
| 3 | `figures/src/ch4_competitive_radar.py` → `out/ch4_competitive_radar.pdf` | `fig:ch4-radar` | the s.6 ordinal scores, 0-3, for needs N1-N5 and the 4 evidence columns: Spreadsheet [assumption], Primavera Cloud, Planner Agent, Planisware [vendor claims] | מענה החלופות הקיימות לצרכים \range{N1}{N5} לפי ראיות מתועדות (הערכה סדורה להמחשה) |
| 4 | `figures/src/ch4_tam_sam_som.py` → `out/ch4_tam_sam_som.pdf` | `fig:ch4-tam-sam-som` | M-01 54,762 [verified, Eurostat 2024]; M-03 60,000 USD; M-02 30 %; M-04 1 %; TAM 3.29 B and SAM 985.7 M USD per year; SOM 9.9 M USD in year 3, about 164 customers | הערכת שוק מלמטה למעלה: \en{TAM} ו-\en{SAM} לשנה, \en{SOM} בשנה השלישית (להמחשה, לא בקנה מידה) |

Include with `\centering\includegraphics{<name>.pdf}`; each figure is already 12.5 cm wide.

**Dropped:** `ch4_positioning_scatter` [label `fig:ch4-positioning`]. Its axes were the ordinal mean
and the self-scored adoption cost, which s.6 withdraws, so no valid axis remains. The source and
the PDF are deleted. Note: `chapters/ch4-market.tex` still references it [lines 95, 105, 107];
the writer removes it in W5. Until then the main build cannot find the PDF.

Notes:
- Radar: s.6 rules applied. It has no Sentinel series [the design target stays in the ch4 table
  text column], no mean or sum, and no teal. The four columns are navy or Slate and differ by line
  style and marker. Spreadsheet and Planisware share score 1 on N1-N4: the spreadsheet markers are
  hollow and larger, so both stay visible, and no value is offset. In the caption, write the need
  range with `\range{N1}{N5}`; `\en{N1}--\en{N5}` prints reversed in RTL.
- TAM/SAM/SOM: the circles are not to scale [SOM is 0.3 % of TAM]. SOM is labelled year 3, as in
  s.4. The text must state the scope in an `assumption` box: A-01, A-01b, and that public bodies
  are outside TAM and SAM.

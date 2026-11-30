# Figures for chapters 1 and 2 (board B007, task P1, publisher)

All numbers are SYNTHETIC values from PRD s.2 and s.4, held once in
`figures/src/sentinel_assumptions.py`. Every caption that shows a number must say SYNTHETIC
(סינתטי). Each number shown in a figure must also appear in the text or a table (PRD s.12).
Colour rule (prompt 39, F-032): navy is structure, including the red-team node (dashed) and the human decision. Teal is system intelligence and monitoring only. Amber is warnings only and always has a second cue (a triangle and the word WARNING), and slate is neutral.
All three figures compile cleanly in `tests/typography-test.tex` (section 2.4).

| # | File | Intended label | Numbers shown | Suggested Hebrew caption |
|---|---|---|---|---|
| 1 | `figures/tikz/ch1_sentinel_concept.tex` (TikZ) | `fig:ch1-concept` | none (conceptual) | רעיון \en{Sentinel}: מנתוני פרויקט מפוזרים, דרך התרעה מוקדמת וביקורת הצוות האדום, להחלטה של אדם |
| 2 | `figures/tikz/ch2_reactive_to_proactive.tex` (TikZ) | `fig:ch2-reactive-proactive` | median lead time today: 1 week; target: at least 4 weeks; axis 0 to 6 weeks before breach | זיהוי תגובתי מאוחר מול התערבות יזומה מוקדמת (ערכים סינתטיים) |
| 3 | `figures/src/ch2_leadtime_gap.py` → `figures/out/ch2_leadtime_gap.pdf` (Python) | `fig:ch2-leadtime-gap` | portfolio of 120 projects; current median 1 week; target at least 4 weeks (O1); gap 3 weeks | זמן ההתרעה הנוכחי מול זמן היעד בתיק של \num{120} פרויקטים (נתונים סינתטיים) |

## How to include them
```latex
\begin{figure}[htbp]
  \input{figures/tikz/ch1_sentinel_concept.tex}
  \caption{...}
  \label{fig:ch1-concept}
\end{figure}

\begin{figure}[htbp]
  \centering
  \includegraphics{ch2_leadtime_gap.pdf}   % already 12.5 cm wide; no width option needed
  \caption{...}
  \label{fig:ch2-leadtime-gap}
\end{figure}
```

## Notes
- Figure 1 shows five signal sources (budget, schedule, procurement, resources, milestones) from PRD s.2. It shows no data values.
- Figure 3: the hatched extension of the target bar is a visual cue for "at least 4 weeks". Its length carries no value.
- These figures claim no measured result. The gap is a design assumption (PRD s.4: all targets are SYNTHETIC).

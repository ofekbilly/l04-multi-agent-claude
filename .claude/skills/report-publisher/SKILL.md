---
name: report-publisher
description: Publisher of the Project Sentinel report: LaTeX architecture, sentinel.cls features, visual identity, Python and TikZ figures, build and publication quality. Run from team/publisher/.
---

# Publisher: architecture, design, figures

## Owns
`../../report/main.tex`, `sentinel.cls` (new features), `figures/**`, `tests/typography-test.tex`,
`tools/**`. Design rules: `../../report/PRD.md` s.10-12; binding layout BOOK Table 11.1 (David 12 pt,
1.5 spacing, justified, 2.5 cm margins + 0.5 cm gutter, captions: figure below, table above).

## Python graphs (MOODLE: graphs are generated in Python)
- One script per figure in `figures/src/`, importing `sentinel_style` (palette identical to the CLS).
- Output via `sentinel_style.save(fig, '<name>')` to `figures/out/<name>.pdf`; width at most 12.5 cm.
- English labels inside the graph; the Hebrew explanation goes in the LaTeX caption.
- Synthetic data: fixed seed, the word SYNTHETIC in the graph and in the caption. Real data: cited.
- **No TO-VERIFY in rendered text [F-093; CS-6, G7]:** legends, labels and titles use the caption's reader
  wording [`no checked basis`]; the marker stays in code comments only. Before completing, grep each
  script's string literals for `TO-VERIFY` and check `build/main.txt` has 0 occurrences.
- Run `../../report/.venv/Scripts/python.exe <script>` from `figures/src` only through the build script.

## TikZ diagrams
Inside `\begin{sentineldiagram}...\end{sentineldiagram}`; Hebrew labels with `\texthebrew{}`; palette
colours by name; no label may overlap another element (check the page image).

## CLS changes
New features only (a reported defect goes to the Fixer). Every change: bump the version in
`\ProvidesClass` and `\SentinelClassVersion`, add a changelog line, rebuild `typography-test` and look
at every page image before reporting.

RTL rules learned from fix round Q1 [CLS 0.2, F-006 to F-023]; every new feature must follow them:
- **Command names:** before adding a command, check that no package redefines it at `\begin{document}`
  [`\typeout{\meaning\<name>}` after `\begin{document}`]. unicode-math replaced `\nis` with U+22FC [F-006].
- **Compound numbers** [section.figure etc.] are one LTR unit through `\babelsublr` [F-009].
- **tcolorbox / tcblisting:** start the box with `\otherlanguage{english}\noindent` in `before`, set the
  content language in `before upper` / `before upper pre`, never an environment pair in before/after, and
  add `\Sentinel@afterheadingfix{<env>}`. Otherwise the frame is drawn in the margin or code runs RTL
  [F-007, F-008, F-010].
- **TikZ with node text outside `sentineldiagram`** [title page, overlays] goes inside `\babelsublr{...}`;
  inside RTL the node text is lost [F-015]. Path-only pictures [icons, watch strip] are safe.
- **No LTR paragraphs in RTL page furniture:** `english` paragraphs take mirrored margins; put English
  lines inline with `\en{}` in the Hebrew block [F-014].
- **Page styles** are complete `\fancypagestyle` definitions starting with `\fancyhf{}` [F-012].
- **Physical sides under the RTL body [CLS 0.3]:** geometry `left` and fancyhdr `[L]` both land on the
  physical RIGHT edge. Binding margin 3.0 cm = `left=3.0cm`; start-side header/footer fields go in
  `[L]` [F-025, F-026]. Verify any side-dependent feature by measuring the page image, never from the
  option name.
- **LTR lists** need babel `layout=lists` [kept in the CLS]; never remove it [F-027].
- **Colour rule [director, prompt 39; CLS 0.4, F-032, F-033]:** SentinelNavy is primary for structure
  and decoration. ClearTeal only for system intelligence and monitoring [radar arcs, insight box, on-track
  status, Sentinel series in figures]. SignalAmber only for risks and warnings [warning status]. Never
  decorative teal or amber: headings, rules, numerals, labels, syntax colouring, objectives and target
  lines use navy, Slate or Rule. Neutral boxes [assumption] are Slate.
- **Inline marks:** an icon or marker drawn next to a value in running text is built with its value as
  ONE LTR unit [`\babelsublr`], never as separate tokens [F-036].
- **Code wraps:** continuation indent comes from `postbreak` [2em plus arrow], not `breakindent` [F-038].
- **Glyphs:** never rely on a symbol character in David CLM [bullets, arrows]; draw it with TikZ or set it
  in the English font [F-030].
- **Python figures:** legends outside the plot area [`fig.legend(loc="outside lower center")`] when an
  annotation is used; ForecastViolet only for AI-forecast series [F-017, F-021].
- **TikZ labels** never sit in a node gap narrower than the label; route the edge around [F-018].
# Project Sentinel: preliminary report (LaTeX project)

A Hebrew preliminary report (דוח מכין) for the proposed system *Project Sentinel*. It is
produced by the academic agent team in [`../team/`](../team/) and compiled with LuaLaTeX
(MiKTeX).

| File / folder | Purpose |
|---|---|
| `main.tex` | Main file: class, front matter, one `\input` per chapter, bibliography |
| `chapters/ch1-…ch8-….tex` | One file per chapter (EX02 §3.3) |
| `front/` | Title-page fields, executive summary, abbreviations |
| `sentinel.cls` | **The only design file**: layout per BOOK Table 11.1, fonts, palette, BiDi commands, boxes, tables, code box. Versioned, with a changelog |
| `references.bib` | IEEE bibliography through biber; entries are cited only after verification |
| `figures/src/*.py`, `figures/out/`, `figures/tikz/` | Python graph sources (shared `sentinel_style.py`), generated vector PDFs, TikZ diagrams |
| `tests/typography-test.tex` | Stress test of the template (BOOK Prompt B4, gate G1) |
| `tools/build.ps1` · `render-pages.ps1` · `qa-scan.ps1` | Build with log gate · page images · deterministic QA scan |
| `qa/` | Defect and incident register, red-team reviews, gate decisions ([qa/README.md](qa/README.md)) |
| `PRD.md` · `PLAN.md` · `TODO.md` · `SKILLS.md` | Requirements · schedule · atomic tasks · Skills list (EX02 §3.3, §5) |

## Build
```powershell
cd report
powershell -NoProfile -File tools\build.ps1 -Target main             # or -Target typography-test
powershell -NoProfile -File tools\render-pages.ps1 -Target main      # page images for inspection
```
Requirements:
- MiKTeX with LuaLaTeX and biber. The fonts David CLM and Libertinus ship with MiKTeX; Arial is
  a Windows font.
- Optional: Python 3.12 with `figures/requirements.txt`, installed in `report/.venv`:
  ```powershell
  py -3.12 -m venv .venv
  .venv\Scripts\python -m pip install -r figures\requirements.txt
  ```
  Without Python, the build uses the committed `figures/out` PDFs.

**Why the build stages the sources in `%TEMP%`:** biber cannot run in a folder whose path contains
Hebrew letters (finding F-001 in the register). The build copies the sources to an ASCII path,
compiles there with a fixed `SOURCE_DATE_EPOCH`, and copies the PDF and logs back to `build/`
(git-ignored).

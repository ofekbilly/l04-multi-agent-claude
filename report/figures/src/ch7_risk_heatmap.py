"""Chapter 7 figure: risk heat map, R = P x I, before and after mitigation [BOOK ch.9].

DATA: design judgement, ILLUSTRATIVE. P, I and the residual values from sentinel_plan.py
[m12-design-data.md s.e]. Each risk is shown by the numeric part of its ID [AI-02 -> 02], which
is unique. Cells with R >= 12 are critical [BOOK ch.9]: red tint AND the word "critical" in the
key AND the R value printed in every cell. Caption must say ILLUSTRATIVE [להמחשה].

Colour rule [prompt 39, F-032]: BreachRed for critical R >= 12 only; other cells neutral Paper.
No amber band: the booklet defines only the critical threshold, so no middle band is invented.

Reading scale [M14, H17, F-107]: the two panels are STACKED, each the full text width, so a cell
is about 2 cm wide. IDs sit in the left half of the cell, at most IDS_PER_LINE per line and
MAX_LINES lines; the R value has its own top-right corner. The asserts below stop the build if a
larger register would crowd a cell, instead of shrinking the font.
"""
from collections import defaultdict

from matplotlib.patches import Patch, Rectangle

import sentinel_plan as p
import sentinel_style as s

IDS_PER_LINE, MAX_LINES, ID_PT = 3, 3, 6.5

s.apply()
C = s.PALETTE
fig, axes = s.plt.subplots(2, 1, figsize=(s.MAX_WIDTH_CM / 2.54, 13.6 / 2.54),
                           layout="constrained")

for ax, residual in zip(axes, (False, True)):
    cells = defaultdict(list)
    for rid, _, pp, ii, rp, ri in p.RISKS:
        key = (ri, rp) if residual else (ii, pp)
        # '*' marks a P with no checked basis [preliminary in m12-design-data.md s.e].
        cells[key].append(p.risk_number(rid) + ("*" if rid in p.P_TO_VERIFY else ""))
    assert max(len(v) for v in cells.values()) <= IDS_PER_LINE * MAX_LINES, \
        "a heat-map cell holds too many IDs to read: redesign, do not shrink the font"
    for i in range(1, 6):
        for q in range(1, 6):
            r = i * q
            crit = r >= p.R_CRITICAL
            ax.add_patch(Rectangle((i - 0.5, q - 0.5), 1, 1,
                                   facecolor=C["BreachRed"] if crit else C["Paper"],
                                   alpha=0.22 if crit else 1.0, edgecolor="white", linewidth=1.5))
            ax.text(i + 0.46, q + 0.42, f"R{r}", ha="right", va="top", fontsize=5.5,
                    color=C["BreachRed"] if crit else C["Slate"])
            ids = sorted(cells.get((i, q), []))
            if ids:
                lines = [" ".join(ids[k:k + IDS_PER_LINE])
                         for k in range(0, len(ids), IDS_PER_LINE)]
                ax.text(i - 0.45, q - 0.06, "\n".join(lines), ha="left", va="center",
                        fontsize=ID_PT, fontweight="bold", color=C["SentinelNavy"],
                        linespacing=1.15, family="DejaVu Sans Mono")
    n_crit = sum(1 for rid, *_ in p.RISKS
                 if p.RISK_SCORES[rid]["resCritical" if residual else "critical"])
    ax.set_title(("After mitigation [residual]" if residual else "Before mitigation")
                 + f": {n_crit} of {len(p.RISKS)} critical", fontsize=7.5, loc="left",
                 color=C["SentinelNavy"])
    ax.set_xlim(0.5, 5.5)
    ax.set_ylim(0.5, 5.5)
    ax.set_xticks(range(1, 6))
    ax.set_yticks(range(1, 6))
    ax.tick_params(labelsize=6.5, length=0)
    ax.set_xlabel("Impact I", fontsize=7)
    ax.set_ylabel("Probability P", fontsize=7)
    ax.grid(False)
    for side in ax.spines.values():
        side.set_visible(False)
fig.legend([Patch(facecolor=C["BreachRed"], alpha=0.22), Patch(facecolor=C["Paper"])],
           [f"critical: R = P x I >= {p.R_CRITICAL}", f"R < {p.R_CRITICAL}"],
           loc="outside lower center", ncol=2, fontsize=6.5,
           title="ILLUSTRATIVE: design judgement; numbers = risk IDs [02 = AI-02]; "
                 "* = preliminary P, no checked basis", title_fontsize=6)
print("wrote", s.save(fig, "ch7_risk_heatmap").name)

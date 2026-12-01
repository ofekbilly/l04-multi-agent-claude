"""Chapter 5 figure: weight sensitivity of the totals S_j [m12-design-data.md s.b, F-083].

DATA: design judgement, ILLUSTRATIVE. From sentinel_plan.py. Panels K1, K3 and K7: one weight is
varied, the others rescaled so the sum stays 1.0. Panel K3+K4: both move together [they share the
governance source]. Dotted line = the fixed weight; hollow markers = the tested points; a navy
rule with its value marks each exact weight where the alternative in FIRST place changes
[sentinel_plan.FIRST_PLACE_FLIPS]. Caption must say ILLUSTRATIVE [להמחשה]. The score
perturbations of s.b item 3 are in the FIGURES note, not in this figure.

Colour rule [prompt 39, F-032]: navy and Slate only; the four alternatives differ by line style
AND marker. No teal and no amber.
"""
from fractions import Fraction as Fr

import numpy as np

import sentinel_plan as p
import sentinel_style as s

s.apply()
C = s.PALETTE
fig, axes = s.plt.subplots(2, 2, figsize=(s.MAX_WIDTH_CM / 2.54, 10.5 / 2.54), sharey=True,
                           layout="constrained")
STYLE = {"A+G": (C["Slate"], "--", "s"), "B": (C["Slate"], ":", "^"),
         "C0": (C["SentinelNavy"], "-.", "D"), "C": (C["SentinelNavy"], "-", "o")}
PANELS = {  # panel -> weight path, plotted x range, tested points, fixed weight, x label
    "K1": (p.one_weight(0), 0.6, p.SENSITIVITY_POINTS["K1"], p.WEIGHTS[0], "weight of K1"),
    "K3": (p.one_weight(2), 0.6, p.SENSITIVITY_POINTS["K3"], p.WEIGHTS[2], "weight of K3"),
    "K7": (p.one_weight(6), 0.6, p.SENSITIVITY_POINTS["K7"], p.WEIGHTS[6], "weight of K7"),
    "K3+K4": (p.joint_weight((2, 3)), 0.45, p.JOINT_POINTS, p.WEIGHTS[2],
              "weight of K3 and of K4, each"),
}
TITLE = {"K1": "K1 Early warning", "K3": "K3 Checkable recommendations",
         "K7": "K7 Feasibility, team of 2", "K3+K4": "K3 and K4 moved together"}

for ax, (key, (path, xmax, pts, w0, xlab)) in zip(axes.flat, PANELS.items()):
    xs = np.linspace(0, xmax, 91)
    for j, (col, ls, mk) in STYLE.items():
        ys = [float(p.totals(path(Fr(x).limit_denominator(10_000)))[j]) for x in xs]
        ax.plot(xs, ys, color=col, linestyle=ls, linewidth=1.1, label=f"{j}: {p.ALTERNATIVES[j]}")
        ax.plot([float(x) for x in pts], [float(p.totals(path(x))[j]) for x in pts],
                linestyle="none", marker=mk, markersize=3.8, markerfacecolor="white",
                markeredgecolor=col, markeredgewidth=0.9)
    ax.axvline(float(w0), color=C["Slate"], linestyle=(0, (1, 1.5)), linewidth=0.8)
    ax.text(float(w0), 2.05, f"fixed {float(w0):.2f}", ha="center", va="bottom", fontsize=5.5,
            color=C["Slate"], backgroundcolor="white")
    # First-place changes. With two close rules [K7], the first label goes LEFT of its rule and
    # the second right of its own, so they cannot overlap [page image, P2].
    flips = p.FIRST_PLACE_FLIPS[key]
    for n, (x, first) in enumerate(flips):
        ax.axvline(float(x), color=C["SentinelNavy"], linewidth=0.8)
        left = len(flips) > 1 and n == 0
        ax.text(float(x) + (-0.008 if left else 0.008), 4.45, f"raw top: {first}\nfrom {float(x):.3f}",
                ha="right" if left else "left", va="top", fontsize=5.5, color=C["SentinelNavy"],
                backgroundcolor="white")
    ax.set_title(TITLE[key], fontsize=7, color=C["SentinelNavy"])
    ax.set_xlim(0, xmax)
    ax.set_xlabel(xlab, fontsize=6.5)
    ax.tick_params(labelsize=6)
    ax.grid(color=C["Rule"], linewidth=0.4)
    for side in ("top", "right"):
        ax.spines[side].set_visible(False)
for ax in axes[:, 0]:
    ax.set_ylabel(r"weighted total $S_j$", fontsize=6.5)
axes[0, 0].set_ylim(2.0, 4.5)
fig.legend(*axes[0, 0].get_legend_handles_labels(), loc="outside lower center", ncol=2,
           fontsize=6.5, handlelength=2.6,
           title="INFORMATION ONLY: raw totals. C0, A+G and B fail the must-pass REQ-05 screen,\n"
                 "so no crossing makes them selectable. ILLUSTRATIVE: design judgement;\n"
                 "other weights rescaled to sum 1.0; hollow markers = tested weights", title_fontsize=6)
print("wrote", s.save(fig, "ch5_sensitivity").name)

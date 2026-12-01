"""Chapter 4 figure: how far each existing alternative meets the five user needs N1-N5, by evidence.

DATA: ILLUSTRATIVE ordinal scores, sentinel_assumptions.EVIDENCE_SCORES, copied from
report/research/market-assumptions.md s.6 [FINAL; F-066, F-074]. 1 = partial or manual or claimed
only on a marketing page, 2 = documented feature, 3 = central documented feature. 0 = NOT
DOCUMENTED in the source read: an unknown, not a low capability [M14, H13, F-107], so it is not
plotted at the centre; the series line breaks there and the key under the plot names who is not
documented for each need. Rules from s.6:
  - NO Sentinel series: Sentinel is a design target, shown apart in the ch4 table, never scored.
  - NO mean, sum or index: the scores are ordinal; the radar only shows each score on its own axis.
Caption must say "illustrative ordinal assessment from the documents read" [הערכה סדורה להמחשה]
and cite the sources of each column [no internal S-IDs in the figure, M14, H08, F-106].

Colour rule [prompt 39, F-032]: no teal [no Sentinel series] and no amber [no warning]. The four
alternatives are navy or Slate and differ by line style AND marker shape, never by colour alone.
Equal scores [M14, H18.d]: each series is drawn a few degrees to the side of the axis, so equal
values stay distinguishable; the radius, which carries the score, is never offset.
"""
import numpy as np

import sentinel_assumptions as a
import sentinel_style as s

s.apply()
C = s.PALETTE
fig, ax = s.plt.subplots(figsize=(s.MAX_WIDTH_CM / 2.54, 10.0 / 2.54), layout="constrained",
                         subplot_kw={"projection": "polar"})

needs = a.NEEDS
n = len(needs)
angles = np.linspace(0, 2 * np.pi, n, endpoint=False)

STYLE = {  # column -> colour, line style, marker, side offset in degrees
    "Spreadsheet [assumption]":   (C["Slate"], ":", "s", -6),
    "Primavera Cloud":            (C["SentinelNavy"], "-", "^", -2),
    "Planner Agent":              (C["SentinelNavy"], "--", "D", 2),
    "Planisware [vendor claims]": (C["Slate"], "-.", "v", 6),
}
not_doc = {nid: [] for nid, _ in needs}
for name, scores in a.EVIDENCE_SCORES.items():
    colour, ls, marker, off = STYLE[name]
    th = angles + np.deg2rad(off)
    r = np.array([np.nan if v == a.NOT_DOCUMENTED else v for v in scores], dtype=float)
    for (nid, _), v in zip(needs, scores):
        if v == a.NOT_DOCUMENTED:
            not_doc[nid].append(name.split(" [")[0])
    ax.plot(np.append(th, th[0]), np.append(r, r[0]), color=colour, linestyle=ls,
            linewidth=1.2, marker=marker, markersize=5, markerfacecolor=colour,
            markeredgewidth=0.8, label=name)

ax.set_theta_offset(np.pi / 2)
ax.set_theta_direction(-1)
ax.set_xticks(angles)
ax.set_xticklabels([])
# Need labels by hand outside the outer ring, aligned away from the plot by angle.
for ang, (nid, label) in zip(angles, needs):
    x = np.sin(ang)  # theta offset pi/2, clockwise: screen x = sin, screen y = cos
    ha = "center" if abs(x) < 0.2 else ("left" if x > 0 else "right")
    ax.text(ang, a.SCORE_SCALE_MAX * 1.22, f"{nid}\n{label}", ha=ha, va="center",
            fontsize=7, color=C["SentinelNavy"])
ax.set_ylim(0, a.SCORE_SCALE_MAX)
ax.set_yticks(range(1, a.SCORE_SCALE_MAX + 1))
ax.set_yticklabels([str(v) for v in range(1, a.SCORE_SCALE_MAX + 1)], fontsize=6.5,
                   color=C["Slate"])
ax.set_rlabel_position(360 / n * 0.5)  # between N1 and N2, clear of every label
ax.spines["polar"].set_color(C["Rule"])

# Not-documented cells are listed under the plot: long text beside the polar labels squeezed the
# plot to a third of its size [page image, M14].
nd_text = "; ".join(f"{nid}: " + ", ".join(not_doc[nid]) for nid, _ in needs if not_doc[nid])
fig.legend(loc="outside lower center", ncol=2, fontsize=7, handlelength=2.6,
           title="Scale: 1 partial or claimed, 2 documented, 3 central feature\n"
                 "Not documented in the sources read [unknown, not low; not plotted]:\n"
                 + nd_text + "\nILLUSTRATIVE: ordinal scores from the documents read; "
                 "no aggregate; series drawn slightly apart", title_fontsize=6.5)
print("wrote", s.save(fig, "ch4_competitive_radar").name)

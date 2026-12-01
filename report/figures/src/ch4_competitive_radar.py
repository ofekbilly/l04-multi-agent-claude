"""Chapter 4 figure: how far each existing alternative meets the five user needs N1-N5, by evidence.

DATA: ILLUSTRATIVE ordinal scores, sentinel_assumptions.EVIDENCE_SCORES, copied from
report/research/market-assumptions.md s.6 [FINAL; F-066, F-074]. 0 = not documented in the source
read, 1 = partial or manual or claimed only on a marketing page, 2 = documented feature, 3 = central
documented feature. The spreadsheet column is the report's assumption; Planisware rests on vendor
claims [never above 1]. Rules from s.6:
  - NO Sentinel series: Sentinel is a design target, shown apart in the ch4 table, never scored.
  - NO mean, sum or index: the scores are ordinal; the radar only shows each score on its own axis.
Caption must say "illustrative ordinal assessment from the documents read" [הערכה סדורה להמחשה].

Colour rule [prompt 39, F-032]: no teal [no Sentinel series] and no amber [no warning]. The four
alternatives are navy or Slate and differ by line style AND marker shape, never by colour alone.
"""
import numpy as np

import sentinel_assumptions as a
import sentinel_style as s

s.apply()
C = s.PALETTE
fig, ax = s.plt.subplots(figsize=(s.MAX_WIDTH_CM / 2.54, 9.5 / 2.54), layout="constrained",
                         subplot_kw={"projection": "polar"})

needs = a.NEEDS
n = len(needs)
angles = np.linspace(0, 2 * np.pi, n, endpoint=False).tolist()
angles_closed = angles + angles[:1]

STYLE = {  # column -> colour, line style, marker
    "Spreadsheet [assumption]":         (C["Slate"], ":", "s"),
    "Primavera Cloud [S-26]":           (C["SentinelNavy"], "-", "^"),
    "Planner Agent [S-27, S-28]":       (C["SentinelNavy"], "--", "D"),
    "Planisware [S-29, vendor claims]": (C["Slate"], "-.", "v"),
}
# Equal scores coincide [Spreadsheet and Planisware are both 1 on N1-N4]. The spreadsheet markers
# are hollow and larger, so the Planisware marker stays visible inside them; no value is offset.
HOLLOW = {"Spreadsheet [assumption]"}
for name, scores in a.EVIDENCE_SCORES.items():
    colour, ls, marker = STYLE[name]
    hollow = name in HOLLOW
    ax.plot(angles_closed, scores + scores[:1], color=colour, linestyle=ls, linewidth=1.2,
            marker=marker, markersize=8 if hollow else 4.5,
            markerfacecolor="none" if hollow else colour, markeredgewidth=1.0,
            label=name, zorder=2 if hollow else 3)

ax.set_theta_offset(np.pi / 2)
ax.set_theta_direction(-1)
ax.set_xticks(angles)
ax.set_xticklabels([])
# Need labels set by hand outside the outer ring, aligned away from the plot by angle, so no
# label is clipped or crosses a series line [page image check, P2].
for ang, (nid, label) in zip(angles, needs):
    x = np.sin(ang)  # theta offset pi/2, clockwise: screen x = sin, screen y = cos
    ha = "center" if abs(x) < 0.2 else ("left" if x > 0 else "right")
    ax.text(ang, a.SCORE_SCALE_MAX * 1.22, f"{nid}\n{label}", ha=ha, va="center", fontsize=7,
            color=C["SentinelNavy"])
ax.set_ylim(0, a.SCORE_SCALE_MAX)
ax.set_yticks(range(0, a.SCORE_SCALE_MAX + 1))
# No "0" at the centre: it sat on the markers there. The centre is 0 by the scale note.
ax.set_yticklabels([str(v) if v else "" for v in range(0, a.SCORE_SCALE_MAX + 1)], fontsize=6.5,
                   color=C["Slate"])
ax.set_rlabel_position(360 / n * 0.5)  # between N1 and N2, clear of every label
ax.spines["polar"].set_color(C["Rule"])

# Legend BELOW the plot, two columns: a side legend squeezed the polar area [page image, P4].
fig.legend(loc="outside lower center", ncol=2, fontsize=7, handlelength=2.6,
           title="Scale [centre = 0]: 0 not documented, 1 partial or claimed, 2 documented, "
                 "3 central feature\nILLUSTRATIVE: ordinal scores from the documents read; "
                 "no aggregate", title_fontsize=6.5)
print("wrote", s.save(fig, "ch4_competitive_radar").name)

"""Chapter 5 figure: weighted decision matrix as stacked bars, S_j = sum_i w_i c_ij [BOOK eq. 7.1].

DATA: design judgement, ILLUSTRATIVE. Weights and scores from sentinel_plan.py, which copies
report/research/m12-design-data.md s.a-s.b. Each segment is one criterion's w_i c_ij; the bar
length is the total S_j. Caption must say design judgement / ILLUSTRATIVE [להמחשה].

Colour rule [prompt 39, F-032]: navy tints for the criteria [structure], each segment also
carries its criterion ID [never colour alone]. No teal, no amber: the figure ranks, it does not
recommend or warn.
"""
import matplotlib.colors as mcolors

import sentinel_plan as p
import sentinel_style as s

s.apply()
C = s.PALETTE
fig, ax = s.figure(height_cm=5.6)

navy = mcolors.to_rgb(C["SentinelNavy"])
n = len(p.CRITERIA)
# Navy to light tint, darkest = K1; text switches to navy on the light segments.
shades = [tuple(1 - (1 - c) * (1 - 0.82 * i / (n - 1)) for c in navy) for i in range(n)]

order = list(reversed(p.RANKING))  # highest total at the top
contrib = p.contributions()
for y, j in enumerate(order):
    left = 0.0
    for i, (kid, _, _) in enumerate(p.CRITERIA):
        w = float(contrib[j][i])
        ax.barh(y, w, left=left, height=0.58, color=shades[i], edgecolor="white", linewidth=0.8)
        ax.text(left + w / 2, y, kid, ha="center", va="center", fontsize=6,
                color="white" if i < 3 else C["SentinelNavy"])
        left += w
    ax.text(left + 0.06, y, f"{p.fmt(p.TOTALS[j])}", ha="left", va="center", fontsize=8,
            fontweight="bold", color=C["SentinelNavy"])

ax.set_yticks(range(len(order)))
ax.set_yticklabels([f"{j}: {p.ALTERNATIVES[j]}" for j in order], fontsize=7.5)
ax.set_xlim(0, 5)
ax.set_xticks([0, 1, 2, 3, 4, 5])
ax.set_xlabel("Weighted total S_j  [scale 1-5; segment = w_i x c_ij]", fontsize=7.5)
ax.grid(axis="x", color=C["Rule"], linewidth=0.5)
ax.set_axisbelow(True)
for side in ("top", "right"):
    ax.spines[side].set_visible(False)
# Weight key in explicit lines: automatic wrapping broke it mid-name [page image, P1].
keys = [f"{kid} {lab} {p.fmt(w)}" for kid, lab, w in p.CRITERIA]
# A figure-wide title: an axes title was clipped on the right [page image, P1].
fig.suptitle("ILLUSTRATIVE: design judgement. Weights fixed before scoring:\n"
             + "   ".join(keys[:3]) + "\n" + "   ".join(keys[3:5]) + "\n"
             + "   ".join(keys[5:]),
             fontsize=6, color=C["Slate"], x=0.02, ha="left")
print("wrote", s.save(fig, "ch5_decision_scores").name)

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
# Narrowest segment must hold a two-character ID at 6 pt [about 0.35 cm]: 10.5 cm plot width.
assert min(float(v) for vs in p.contributions().values() for v in vs) / 4.3 * 10.5 >= 0.45, "a segment is too narrow for its ID at reading scale"
shades = [tuple(1 - (1 - c) * (1 - 0.82 * i / (n - 1)) for c in navy) for i in range(n)]

# Screened-in alternatives first, then the screened-out ones by raw total [F-111]; top = first.
order = list(reversed(p.RANKING + [j for j in p.RAW_ORDER if j in p.SCREENED_OUT]))
contrib = p.contributions()
for y, j in enumerate(order):
    left = 0.0
    for i, (kid, _, _) in enumerate(p.CRITERIA):
        w = float(contrib[j][i])
        out = j in p.SCREENED_OUT  # screened out: faded bar, information only [F-111]
        ax.barh(y, w, left=left, height=0.62, color=shades[i], edgecolor="white", linewidth=0.8,
                alpha=0.4 if out else 1.0)
        ax.text(left + w / 2, y, kid, ha="center", va="center", fontsize=6,
                color=C["SentinelNavy"] if (out or i >= 3) else "white")
        left += w
    out = j in p.SCREENED_OUT
    ax.text(left + 0.06, y, p.fmt(p.TOTALS[j]) + (" info" if out else ""), ha="left",
            va="center", fontsize=8, fontweight="normal" if out else "bold",
            color=C["Slate"] if out else C["SentinelNavy"])

ax.set_yticks(range(len(order)))
ax.set_yticklabels([f"{j}: {p.ALTERNATIVES[j]}" + ("\n[screened out: REQ-05]"
                    if j in p.SCREENED_OUT else "\n[passes REQ-05]") for j in order],
                   fontsize=7)
# Axis to 4, not 5: every total is below 4, and the extra width keeps the narrowest segment
# [w_i c_ij = 0.20] wide enough for its ID at reading scale [M14, H18.f, F-107].
X_MAX = 4.3  # room for the "info" label after a raw total [F-111]
assert max(p.TOTALS.values()) < X_MAX - 0.5, "a total no longer fits the axis with its label"
ax.set_xlim(0, X_MAX)
ax.set_xticks([0, 1, 2, 3, 4])
# Math notation through mathtext, never raw underscores [M14, H18.e, F-107].
ax.set_xlabel(r"Weighted total $S_j$  [scale 1-5, axis shown to 4; segment = $w_i \times c_{ij}$]",
              fontsize=7.5)
ax.grid(axis="x", color=C["Rule"], linewidth=0.5)
ax.set_axisbelow(True)
for side in ("top", "right"):
    ax.spines[side].set_visible(False)
# Weight key in explicit lines: automatic wrapping broke it mid-name [page image, P1].
keys = [f"{kid} {lab} {p.fmt(w)}" for kid, lab, w in p.CRITERIA]
# A figure-wide title: an axes title was clipped on the right [page image, P1].
fig.suptitle("ILLUSTRATIVE: design judgement. Must-pass screen REQ-05 first: only C passes.\n"
             "Faded bars = raw totals, information only, not ranked. Weights fixed before scoring:\n"
             + "   ".join(keys[:3]) + "\n" + "   ".join(keys[3:5]) + "\n"
             + "   ".join(keys[5:]),
             fontsize=6, color=C["Slate"], x=0.02, ha="left")
print("wrote", s.save(fig, "ch5_decision_scores").name)

"""Chapter 2 figure: current versus target warning lead time over the synthetic portfolio.

DATA: SYNTHETIC. Every number comes from sentinel_assumptions.py (PRD s.2 and s.4); this
script invents no value. Caption must say SYNTHETIC.

Colour rule [prompt 39, F-032]: navy = structure; teal = system intelligence and monitoring
[the Sentinel target]; amber = risks and warnings only [the warning markers]; slate = neutral
[current practice]; BreachRed = the threshold breach itself [critical].
"""
import sentinel_assumptions as a
import sentinel_style as s

s.apply()
fig, ax = s.figure(height_cm=6.0)
C = s.PALETTE

now, target = a.CURRENT_MEDIAN_LEAD_WEEKS, a.TARGET_MIN_LEAD_WEEKS
x_min = -(target + 2)            # axis: weeks relative to the threshold breach at 0
rows = {"Sentinel target": 1.0, "Current practice": 0.0}
h = 0.42

# Current practice: warning arrives `now` weeks before the breach (median).
ax.barh(rows["Current practice"], now, left=-now, height=h, color=C["Slate"], alpha=0.85)
# Sentinel target: at least `target` weeks. The hatched extension is a visual cue for
# "at least", not a data value; its length carries no meaning.
ax.barh(rows["Sentinel target"], target, left=-target, height=h, color=C["ClearTeal"], alpha=0.85)
ax.barh(rows["Sentinel target"], 1.5, left=-target - 1.5, height=h, color="none",
        edgecolor=C["ClearTeal"], hatch="///", linewidth=0.0)

# Warning markers [amber: warnings only] with a second cue: a triangle shape and a word.
for y, lead in ((rows["Current practice"], now), (rows["Sentinel target"], target)):
    ax.plot(-lead, y + h / 2 + 0.12, marker="v", markersize=7, color=C["SignalAmber"],
            markeredgecolor=C["SentinelNavy"], markeredgewidth=0.5, clip_on=False)
    ax.text(-lead, y + h / 2 + 0.27, f"warning: {lead} wk", ha="center", va="bottom",
            fontsize=7.5, color=C["SentinelNavy"])

# Threshold breach [critical].
ax.axvline(0, color=C["BreachRed"], linewidth=1.4)
ax.text(0.12, 1.62, "threshold\nbreach", ha="left", va="top", fontsize=7.5, color=C["BreachRed"])

# Gap bracket in navy [structure], between the two warning points.
yb = -0.48
ax.annotate("", xy=(-target, yb), xytext=(-now, yb),
            arrowprops={"arrowstyle": "<->", "color": C["SentinelNavy"], "linewidth": 0.9})
ax.text(-(target + now) / 2, yb - 0.08, f"gap: {a.LEAD_GAP_WEEKS} weeks", ha="center", va="top",
        fontsize=8, color=C["SentinelNavy"])

ax.set_yticks([rows["Current practice"], rows["Sentinel target"]])
ax.set_yticklabels([f"Current practice\n[median {now} week]", f"Sentinel target\n[≥ {target} weeks, O1]"])
ax.set_xlim(x_min, 1.2)
ax.set_ylim(-0.85, 1.75)
ax.set_xticks(range(x_min, 1))
ax.set_xticklabels([str(abs(t)) for t in range(x_min, 1)])
ax.set_xlabel("Warning lead time before threshold breach [weeks]")
ax.grid(axis="y", visible=False)
ax.set_title(f"Portfolio of {a.PORTFOLIO_PROJECTS} projects", fontsize=9, loc="left")
ax.text(0.01, 0.02, "SYNTHETIC DATA", transform=ax.transAxes, ha="left", va="bottom",
        fontsize=7, color=C["Slate"], fontweight="bold",
        bbox={"facecolor": "white", "edgecolor": "none", "pad": 1.0})
print("wrote", s.save(fig, "ch2_leadtime_gap").name)

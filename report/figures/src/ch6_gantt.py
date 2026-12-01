"""Chapter 6 figure: Gantt chart of the 14-week implementation semester, critical path highlighted.

DATA: design judgement, ILLUSTRATIVE. Bars come from the CPM pass in sentinel_plan.py [earliest
start, durations and dependencies from m12-design-data.md s.c, reworked in W9]. Critical tasks
[float 0] are solid navy AND have a bold ID; other tasks are open bars with their float drawn as
a dotted extension. T1.0 runs before the semester [shaded, weeks -4 to -1]. The reserve week RB
is hatched AND labelled. Milestones are diamonds. Caption must say ILLUSTRATIVE [להמחשה].

Colour rule [prompt 39, F-032]: navy = structure and the critical path, Slate = neutral. No amber
[the critical path is a schedule property, not a warning]; no teal.
"""
from matplotlib.patches import Rectangle

import sentinel_plan as p
import sentinel_style as s

s.apply()
C = s.PALETTE
fig, ax = s.figure(height_cm=10.5)

rows = [t for t, *_ in p.TASKS]
label = {t: f"{t} {lab}" for t, _, lab, _, _ in p.TASKS}
start = min(p.SCHEDULE[t]["ES"] for t in rows)          # -4: the pre-semester task
H = 0.56
for y, t in enumerate(rows):
    sch = p.SCHEDULE[t]
    crit = sch["float"] == 0
    reserve = t in p.RESERVE_TASKS
    ax.add_patch(Rectangle((sch["ES"], y - H / 2), sch["weeks"], H,
                           facecolor="white" if reserve or not crit else C["SentinelNavy"],
                           edgecolor=C["SentinelNavy"] if crit else C["Slate"], linewidth=0.9,
                           hatch="////" if reserve else None))
    if sch["float"]:
        ax.plot([sch["EF"], sch["LF"]], [y, y], color=C["Slate"], linestyle=(0, (1, 1.2)),
                linewidth=1.0)
        # Total float that is not free float is shared with the chain [F-104]: say so.
        shared = p.FREE_FLOAT[t] < sch["float"]
        ax.text(sch["LF"] + 0.1, y, f"float {sch['float']}" + (", shared" if shared else ""),
                ha="left", va="center", fontsize=5.5, color=C["Slate"])
    if t == "T4.2":  # levelled pre-work, weeks 8-9, off the critical path [S2, F-113]
        a, b = p.T42_PREWORK
        ax.add_patch(Rectangle((a, y - H / 3), b - a, 2 * H / 3, facecolor="white",
                               edgecolor=C["SentinelNavy"], linewidth=0.7, linestyle="--"))
        ax.text(a + (b - a) / 2, y, "prep", ha="center", va="center", fontsize=5.5,
                color=C["SentinelNavy"])
    if reserve:  # label beside the bar: inside, it covered the 1-week hatch [page image, P2]
        ax.text(sch["EF"] + 0.1, y, "reserve", ha="left", va="center", fontsize=5.5,
                color=C["SentinelNavy"])
    else:
        ax.text(sch["ES"] + sch["weeks"] / 2, y, f"{sch['weeks']}w", ha="center", va="center",
                fontsize=5.5, color="white" if crit else C["Slate"])

# Milestones on the row of the last task that completes them, label to the right.
for m, _, ts in p.MILESTONES:
    wk = p.MILESTONE_WEEK[m]
    y = max(rows.index(t) for t in ts)
    # Above the bar end, so the diamond does not cover the bar's duration label.
    ax.plot(wk, y - H / 2 - 0.12, marker="D", markersize=5, color=C["SentinelNavy"],
            markeredgecolor="white", markeredgewidth=0.6, zorder=4)
    ax.text(wk + 0.25, y - H / 2 - 0.15, m, ha="left", va="center", fontsize=6,
            fontweight="bold", color=C["SentinelNavy"])

# Pre-semester weeks: shaded and named.
ax.axvspan(start, 0, color=C["Paper"], zorder=0)
ax.text(start / 2 - 0.1, -0.75, "before semester", ha="center", va="center", fontsize=5.5,
        color=C["Slate"], fontstyle="italic")
if p.RESERVE_WEEKS:  # unused weeks at the end, if any
    ax.axvspan(p.PROJECT_WEEKS, p.SEMESTER_WEEKS, color=C["Paper"], zorder=0)

ax.set_yticks(range(len(rows)))
ax.set_yticklabels([label[t] for t in rows], fontsize=6.5)
for tick, t in zip(ax.get_yticklabels(), rows):
    if p.SCHEDULE[t]["float"] == 0:
        tick.set_fontweight("bold")
ax.set_ylim(len(rows) - 0.4, -1.1)
ax.set_xlim(start, p.SEMESTER_WEEKS)
weeks = list(range(start, p.SEMESTER_WEEKS))
ax.set_xticks([w + 0.5 for w in weeks])
ax.set_xticklabels([str(w + 1) if w >= 0 else str(w) for w in weeks], fontsize=6)
ax.set_xticks(range(start, p.SEMESTER_WEEKS + 1), minor=True)
ax.tick_params(axis="x", which="major", length=0)
ax.grid(axis="x", which="minor", color=C["Rule"], linewidth=0.4)
ax.axvline(0, color=C["SentinelNavy"], linewidth=0.8)
ax.set_axisbelow(True)
ax.set_xlabel("week [negative = before the semester; 1-14 = semester]", fontsize=7)
for side in ("top", "right"):
    ax.spines[side].set_visible(False)

handles = [Rectangle((0, 0), 1, 1, facecolor=C["SentinelNavy"], edgecolor=C["SentinelNavy"]),
           Rectangle((0, 0), 1, 1, facecolor="white", edgecolor=C["SentinelNavy"], hatch="////"),
           Rectangle((0, 0), 1, 1, facecolor="white", edgecolor=C["Slate"]),
           s.plt.Line2D([], [], color=C["Slate"], linestyle=(0, (1, 1.2))),
           s.plt.Line2D([], [], marker="D", linestyle="none", color=C["SentinelNavy"]),
           Rectangle((0, 0), 1, 1, facecolor="white", edgecolor=C["SentinelNavy"], linestyle="--")]
fig.legend(handles, ["critical path [bold ID]", "reserve week RB [critical]", "task with float",
                     "float [weeks]", "milestone", "T4.2 prep, levelled [not critical]"],
           loc="outside lower center", fontsize=6, ncol=3, frameon=False, handlelength=1.6,
           columnspacing=1.0)
ax.text(p.SEMESTER_WEEKS - 0.1, -0.75, "ILLUSTRATIVE: design judgement", ha="right",
        va="center", fontsize=6.5, color=C["Slate"], fontweight="bold")
print("wrote", s.save(fig, "ch6_gantt").name)

"""Chapter 4 figure: TAM, SAM and SOM as nested layers with the bottom-up formulas.

DATA: M-01 is verified [eurostat2022sbs, S-25, year 2024: 54,762 enterprises]; M-02 to M-04 are ILLUSTRATIVE assumptions;
TAM, SAM and SOM are derived and therefore ILLUSTRATIVE [market-assumptions.md s.3-s.4]. All
values come from sentinel_assumptions.py. The layers are NOT to scale [SOM is 0.3 % of TAM].
Caption must say ILLUSTRATIVE [להמחשה] and "not to scale".

Colour rule [prompt 39, F-032]: navy tints for the market layers [structure]; teal only for
the SOM, the share Sentinel would serve. No amber.
"""
from matplotlib.patches import Circle

import sentinel_assumptions as a
import sentinel_style as s

s.apply()
C = s.PALETTE
fig, ax = s.figure(height_cm=7.0)
ax.set_aspect("equal")
ax.axis("off")


def usd(v: float) -> str:
    if v >= 1e9:
        return f"${v / 1e9:.2f} B"
    if v >= 1e6:
        return f"${v / 1e6:.1f} M"
    return f"${v:,.0f}"


# Nested circles touching at the bottom, radii chosen for legibility only [not to scale].
layers = [  # name, radius, fill, alpha, edge, value, formula
    ("TAM", 3.0, C["SentinelNavy"], 0.10, C["SentinelNavy"], a.TAM_USD_YEAR,
     f"{a.M01_EU_LARGE_ENTERPRISES:,} large EU firms, 2024 [verified]\n× ${a.M03_PRICE_USD_YEAR:,} per year [illustrative]"),
    ("SAM", 2.0, C["SentinelNavy"], 0.22, C["SentinelNavy"], a.SAM_USD_YEAR,
     f"TAM × {a.M02_PORTFOLIO_SHARE_PCT} % with a project portfolio\nand a PMO [illustrative]"),
    ("SOM", 0.95, C["ClearTeal"], 0.85, C["ClearTeal"], a.SOM_USD_YEAR3,
     f"SAM × {a.M04_SOM_SHARE_PCT} % paying customers in year 3\n[about {a.SOM_CUSTOMERS_YEAR3:.0f} firms, illustrative]"),
]
label_y = {"TAM": 5.35, "SAM": 3.4, "SOM": 0.95}
# TAM and SAM are annual; SOM is the revenue in year 3 after launch [market-assumptions.md s.4].
PERIOD = {"TAM": "/ yr", "SAM": "/ yr", "SOM": "\nyear 3"}
for name, r, fill, alpha, edge, value, formula in layers:
    ax.add_patch(Circle((0, r), r, facecolor=fill, alpha=alpha, edgecolor="none"))
    ax.add_patch(Circle((0, r), r, facecolor="none", edgecolor=edge, linewidth=1.0))
    y = label_y[name]
    inside_dark = name == "SOM"
    ax.text(0, y, f"{name}\n{usd(value)} {PERIOD[name]}", ha="center", va="center",
            fontsize=7.5 if name == "SOM" else 8, linespacing=1.05 if name == "SOM" else 1.2,
            fontweight="bold", color="white" if inside_dark else C["SentinelNavy"])
    # Formula to the right, joined to its layer by a hairline.
    # The hairline starts ON the layer's outline at the label height, never across the label.
    edge_x = (r ** 2 - (y - r) ** 2) ** 0.5
    ax.annotate(formula, xy=(edge_x, y), xytext=(3.55, y), ha="left", va="center",
                fontsize=7, color=C["SentinelNavy"],
                arrowprops={"arrowstyle": "-", "color": C["Rule"], "linewidth": 0.7})

ax.set_xlim(-3.2, 9.3)
ax.set_ylim(-0.6, 6.1)
ax.text(-3.1, -0.45, "ILLUSTRATIVE bottom-up estimate, not to scale", ha="left", va="bottom",
        fontsize=7, color=C["Slate"], fontweight="bold")
print("wrote", s.save(fig, "ch4_tam_sam_som").name)

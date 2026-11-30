"""Sample figure for the typography test: detection lead time, current vs. target.

DATA: SYNTHETIC. Generated here with a fixed seed for illustration only. These are not
measurements of any real organisation (PRD CS-5). Caption must say "SYNTHETIC".
"""
import numpy as np

import sentinel_style as s

SEED = 20261130
rng = np.random.default_rng(SEED)

# 120 synthetic projects: weeks of warning before a budget-threshold breach.
current = np.clip(rng.gamma(shape=1.6, scale=0.8, size=120), 0, 8)
target = np.clip(rng.normal(loc=5.0, scale=1.1, size=120), 0, 10)

s.apply()
fig, ax = s.figure(height_cm=6.5)
bins = np.arange(0, 10.5, 0.5)
ax.hist(current, bins=bins, color=s.PALETTE["Slate"], alpha=0.85, label="Current practice (synthetic)")
ax.hist(target, bins=bins, color=s.PALETTE["ClearTeal"], alpha=0.75, label="Sentinel design target (synthetic)")
# Design objective in navy: amber is only for risks and warnings (F-033).
ax.axvline(4, color=s.PALETTE["SentinelNavy"], linewidth=1.4, linestyle="--")
ax.annotate("objective O1: 4 weeks", xy=(4, ax.get_ylim()[1] * 0.92), xytext=(5.2, ax.get_ylim()[1] * 0.92),
            color=s.PALETTE["SentinelNavy"], fontsize=8, va="center",
            arrowprops={"arrowstyle": "->", "color": s.PALETTE["SentinelNavy"], "linewidth": 0.8})
ax.set_xlabel("Warning lead time before threshold breach [weeks]")
ax.set_ylabel("Projects [count]")
# Legend below the axes, so it can never overlap the annotation or the bars (F-017).
fig.legend(loc="outside lower center", ncols=2, fontsize=8)
# Stamp in Slate: ForecastViolet is reserved for AI-forecast output (PRD s.11, F-021).
ax.text(0.99, 0.02, "SYNTHETIC DATA", transform=ax.transAxes, ha="right", va="bottom",
        fontsize=7, color=s.PALETTE["Slate"], fontweight="bold")
print("wrote", s.save(fig, "sample_leadtime").name)

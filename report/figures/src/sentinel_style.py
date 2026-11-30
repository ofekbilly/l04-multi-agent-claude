"""Shared matplotlib style for every Project Sentinel graph.

The palette mirrors sentinel.cls exactly (PRD s.11, gate G4: identical hex values).
Labels inside graphs are English (matplotlib has no reliable RTL shaping); the Hebrew
explanation belongs in the LaTeX caption (PRD s.12).
Output is a vector PDF without a creation date, so rebuilds are reproducible (G9).
"""
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

PALETTE = {
    "SentinelNavy": "#12263A",
    "ClearTeal": "#1F7A6D",
    "SignalAmber": "#D98E04",
    "BreachRed": "#B3261E",
    "ForecastViolet": "#5B4B8A",
    "Slate": "#5F6B76",
    "Paper": "#F6F4EE",
    "Rule": "#C9CED3",
}

OUT_DIR = Path(__file__).resolve().parent.parent / "out"
MAX_WIDTH_CM = 12.5  # BOOK 18.7 Prompt 5


def apply() -> None:
    """Apply the Sentinel look to all following figures."""
    plt.rcParams.update({
        "font.family": "DejaVu Sans",
        "font.size": 9,
        "axes.edgecolor": PALETTE["Slate"],
        "axes.labelcolor": PALETTE["SentinelNavy"],
        "axes.titleweight": "bold",
        "axes.titlecolor": PALETTE["SentinelNavy"],
        "axes.spines.top": False,
        "axes.spines.right": False,
        "axes.grid": True,
        "grid.color": PALETTE["Rule"],
        "grid.linewidth": 0.5,
        "xtick.color": PALETTE["Slate"],
        "ytick.color": PALETTE["Slate"],
        "legend.frameon": False,
        "pdf.fonttype": 42,          # embed TrueType fonts (pdffonts check)
        "svg.hashsalt": "sentinel",
    })


def figure(width_cm: float = MAX_WIDTH_CM, height_cm: float = 7.0):
    """Create a figure no wider than the text block limit."""
    width_cm = min(width_cm, MAX_WIDTH_CM)
    return plt.subplots(figsize=(width_cm / 2.54, height_cm / 2.54), layout="constrained")


def save(fig, name: str) -> Path:
    """Save as a reproducible vector PDF into figures/out/<name>.pdf."""
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    path = OUT_DIR / f"{name}.pdf"
    fig.savefig(path, metadata={"CreationDate": None, "ModDate": None, "Producer": "matplotlib"})
    plt.close(fig)
    return path

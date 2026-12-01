"""Single source of every SYNTHETIC value used in Project Sentinel figures.

DATA: SYNTHETIC. Every value below is copied from report/PRD.md s.2 (problem definition) and
s.4 (objectives of the proposed system). They are design assumptions and design targets,
NOT measurements of any real organisation (PRD CS-5). Figures import from this module and
use no other number; every caption that shows one of them must say SYNTHETIC.

If the PRD changes, change the value here once; every figure follows on the next build.
"""

LABEL = "SYNTHETIC"

# --- PRD s.2: quantified gap (example values from E2) ------------------------------------
PORTFOLIO_PROJECTS = 120          # projects in the synthetic portfolio
CURRENT_MEDIAN_LEAD_WEEKS = 1     # median detection lead time today, weeks before breach
TARGET_MIN_LEAD_WEEKS = 4         # target: at least this many weeks before breach

# --- PRD s.4: objectives O1-O6 (all SYNTHETIC design targets) ----------------------------
O1_MIN_LEAD_WEEKS = TARGET_MIN_LEAD_WEEKS   # early warning >= 4 weeks
O2_MIN_RECALL_PCT = 80                      # overrun recall >= 80 %
O2_MIN_PRECISION_PCT = 60                   # overrun precision >= 60 %
O3_MAX_MAPE_PCT = 10                        # budget forecast MAPE <= 10 %
O3_AT_COMPLETION_PCT = 50                   # ... measured at 50 % completion
O4_REDTEAM_VERDICT_PCT = 100                # recommendations with a red-team verdict
O5_HUMAN_APPROVAL_PCT = 100                 # interventions that need human approval
O6_REVIEW_HOURS_NOW = 6                     # weekly portfolio review time today [h]
O6_REVIEW_HOURS_TARGET = 2                  # weekly portfolio review time target [h]
BACKTEST_WEEK = 12                          # implementation week of the backtest (O1-O3)

# --- Derived values (arithmetic on the values above only) --------------------------------
LEAD_GAP_WEEKS = TARGET_MIN_LEAD_WEEKS - CURRENT_MEDIAN_LEAD_WEEKS   # 3 weeks


# =========================================================================================
# Chapter 4: market values. Copied from report/research/market-assumptions.md [board B008,
# writer task S2]. Labels exactly as there: verified [cited], ILLUSTRATIVE [assumption], or
# derived [computed from the IDs named]. Keep the IDs; change a value there and here together.
# =========================================================================================
LABEL_ILLUSTRATIVE = "ILLUSTRATIVE"

# --- market-assumptions.md s.3 [2024 count, P4] --------------------------------------------
M01_EU_LARGE_ENTERPRISES = 54_762   # verified, eurostat2022sbs [S-25], year 2024: EU27, 250+ employed,
                                    # industry, construction and market services [B-S excl. O, S94]
M02_PORTFOLIO_SHARE_PCT = 30        # ILLUSTRATIVE, assumption A-02
M03_PRICE_USD_YEAR = 60_000         # ILLUSTRATIVE, assumption A-03: no price anchor
M04_SOM_SHARE_PCT = 1               # ILLUSTRATIVE, assumption A-04: paying share of SAM in year 3

# --- Derived, ILLUSTRATIVE [market-assumptions.md s.3 T-1..T-4, s.4 formulas] ---------------
TAM_USD_YEAR = M01_EU_LARGE_ENTERPRISES * M03_PRICE_USD_YEAR                 # T-1 3,285,720,000 per year
SAM_USD_YEAR = TAM_USD_YEAR * M02_PORTFOLIO_SHARE_PCT // 100                 # T-2   985,716,000 per year
SOM_USD_YEAR3 = SAM_USD_YEAR * M04_SOM_SHARE_PCT // 100                      # T-3     9,857,160 in year 3
SOM_CUSTOMERS_YEAR3 = M01_EU_LARGE_ENTERPRISES * M02_PORTFOLIO_SHARE_PCT * M04_SOM_SHARE_PCT / 10_000  # T-4 164.3
assert (TAM_USD_YEAR, SAM_USD_YEAR, SOM_USD_YEAR3) == (3_285_720_000, 985_716_000, 9_857_160),     "ch4 market values no longer match market-assumptions.md s.3"
assert round(SOM_CUSTOMERS_YEAR3, 1) == 164.3, "T-4 no longer matches market-assumptions.md s.3"

# --- market-assumptions.md s.6 [FINAL, F-066, F-074]: needs by evidence, ILLUSTRATIVE ------
# Ordinal 0-3: 0 not documented in the source read; 1 partial or manual, or claimed only on a
# marketing page; 2 documented feature; 3 central documented feature. NO mean, sum or index may
# be computed from these. Sentinel is NOT scored [design target, shown apart in the ch4 table].
SCORE_SCALE_MAX = 3
NEEDS = [  # ID, short label for figures
    ("N1", "Overrun forecast"),
    ("N2", "Portfolio view"),
    ("N3", "Several domains"),
    ("N4", "Readable explanation"),
    ("N5", "Human control"),
]
# Column names are reader-facing [M14, H08, F-106]: no internal S-IDs in a figure; the sources are
# cited in the LaTeX caption [Primavera S-26; Planner S-27, S-28; Planisware S-29].
EVIDENCE_SCORES = {  # column -> scores in NEEDS order
    "Spreadsheet [assumption]":       [1, 1, 1, 1, 3],
    "Primavera Cloud":                [3, 0, 1, 0, 2],
    "Planner Agent":                  [0, 0, 0, 3, 2],
    "Planisware [vendor claims]":     [1, 1, 1, 1, 1],
}
NOT_DOCUMENTED = 0   # unknown from the sources read, NOT a low capability [M14, H13]

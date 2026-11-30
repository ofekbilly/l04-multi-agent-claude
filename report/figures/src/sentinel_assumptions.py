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


if __name__ == "__main__":
    # The build runs every script in figures/src; this module only defines constants.
    pass

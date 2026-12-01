"""Single source of the ch5 to ch7 design data and every number computed from it.

DATA: design judgement by the authors, SYNTHETIC design inputs, not measurements. Every input
below is copied from report/research/m12-design-data.md [board B009, writer task S1, reworked in
W9 for F-082 to F-088] with the same IDs. This module only computes: weighted totals [BOOK eq.
7.1], the sensitivity analysis of the s.b specification [one weight at a time, the joint K3+K4
row, score perturbations], a CPM forward and backward pass, and R = P x I [BOOK ch.9]. Exact
arithmetic uses fractions, so every flip weight is exact. Asserts stop the build if an input
changes without the computed values being checked again.

If m12-design-data.md changes, change the value here once; every figure follows on the build.
Run directly to print every computed number: python sentinel_plan.py
"""
from fractions import Fraction as Fr

LABEL = "ILLUSTRATIVE"

# =========================================================================================
# a-b. Decision matrix [m12-design-data.md s.a and s.b; BOOK ch.7 eq. 7.1, scale 1-5]
# =========================================================================================
CRITERIA = [  # ID, short English label for figures, weight [fixed in S1, unchanged in W9]
    ("K1", "Early warning", Fr(25, 100)),
    ("K2", "Budget forecast", Fr(15, 100)),
    ("K3", "Checkable recommendations", Fr(15, 100)),
    ("K4", "Effective human control", Fr(15, 100)),
    ("K5", "Domain coverage", Fr(10, 100)),
    ("K6", "Review effort", Fr(10, 100)),
    ("K7", "Feasibility, team of 2", Fr(10, 100)),
]
CRIT_IDS = [c[0] for c in CRITERIA]
WEIGHTS = [w for _, _, w in CRITERIA]
ALTERNATIVES = {  # ID -> short label; all four carry the approval gate and the decision log
    "A+G": "Classical ML + gate",
    "B": "Single-LLM copilot",
    "C0": "Multi-agent, no red team",
    "C": "Multi-agent + red team",
}
SCORES = {  # c_ij in CRITERIA order, scale 1-5
    "A+G": [4, 4, 2, 4, 3, 2, 4],
    "B":   [2, 2, 3, 3, 4, 4, 4],
    "C0":  [4, 4, 3, 3, 4, 4, 3],
    "C":   [4, 4, 4, 4, 4, 3, 2],
}
assert sum(WEIGHTS) == 1, "weights must sum to 1.0"
assert all(1 <= c <= 5 for s in SCORES.values() for c in s), "scores must be on the 1-5 scale"
# s.b caveats: C0 and C no higher than A+G on K1, K2; no 5 on K4 for anyone; C no 5 on K3, K4.
assert all(SCORES[j][k] <= SCORES["A+G"][k] for j in ("C0", "C") for k in (0, 1))
assert all(s[3] < 5 for s in SCORES.values()) and SCORES["C"][2] < 5


def totals(weights=WEIGHTS, scores=SCORES) -> dict:
    """S_j = sum_i w_i c_ij [BOOK eq. 7.1]."""
    return {j: sum(w * c for w, c in zip(weights, s)) for j, s in scores.items()}


def contributions() -> dict:
    """w_i c_ij per criterion, for the stacked bar."""
    return {j: [w * c for w, c in zip(WEIGHTS, s)] for j, s in SCORES.items()}


def ranking(t: dict) -> list:
    return sorted(t, key=lambda j: t[j], reverse=True)


def ranking_text(t: dict) -> str:
    """'C 3.70 > C0 3.60 > ...', with '=' for an exact tie."""
    order = ranking(t)
    out = f"{order[0]} {fmt(t[order[0]])}"
    for prev, j in zip(order, order[1:]):
        out += (" = " if t[j] == t[prev] else " > ") + f"{j} {fmt(t[j])}"
    return out


def fmt(x: Fr, places: int = 2) -> str:
    return f"{float(x):.{places}f}"


# --- Must-pass screen before weighted scoring [M14, F-111; director decision, qa/gates.md row
# 2026-12-01 17:30]. Every mandatory requirement is a pass/fail screen. An alternative that fails
# one is SCREENED OUT: it is not ranked, and its raw scores are information only. Restated,
# solution-independent REQ-05: every recommendation receives a logged, independent adversarial
# challenge by a component separate from its generator, before approval, at 100 percent coverage.
# Assessment from the alternative definitions in m12-design-data.md s.b; criteria and weights
# are unchanged, so nothing is rescored.
MANDATORY_SCREEN = {
    "REQ-05": {
        "A+G": (False, "gate and log only; no component challenges a recommendation"),
        "B":   (False, "one model drafts and nothing separate challenges it"),
        "C0":  (False, "the red team is switched off; no independent challenge"),
        "C":   (True,  "a separate red-team agent challenges each recommendation before approval"),
    },
}
assert all(set(r) == set(SCORES) for r in MANDATORY_SCREEN.values()), "screen every alternative"
SCREENED_IN = [j for j in SCORES if all(r[j][0] for r in MANDATORY_SCREEN.values())]
SCREENED_OUT = [j for j in SCORES if j not in SCREENED_IN]
assert SCREENED_IN == ["C"] and SCREENED_OUT == ["A+G", "B", "C0"], "screen result changed"

TOTALS = totals()            # raw weighted totals of ALL alternatives: information only
RAW_ORDER = ranking(TOTALS)  # order of the raw totals, information only, not a ranking
RANKING = [j for j in RAW_ORDER if j in SCREENED_IN]  # the decision ranks screened-in only
assert RANKING == ["C"], "only C passes the must-pass screen"
assert TOTALS == {"A+G": Fr(340, 100), "B": Fr(290, 100), "C0": Fr(360, 100), "C": Fr(370, 100)}, \
    "totals changed"
assert RAW_ORDER == ["C", "C0", "A+G", "B"]  # information only


# --- Sensitivity [s.b "Sensitivity specification", F-083] --------------------------------
def one_weight(k: int):
    """Weight path: criterion k set to x, the others rescaled so the sum stays 1.0."""
    def w(x):
        scale = (1 - x) / (1 - WEIGHTS[k])
        return [x if i == k else wi * scale for i, wi in enumerate(WEIGHTS)]
    return w


def joint_weight(ks: tuple):
    """Weight path: every criterion in ks set to x, the others rescaled to keep the sum 1.0."""
    base = sum(WEIGHTS[k] for k in ks)
    def w(x):
        scale = (1 - len(ks) * x) / (1 - base)
        return [x if i in ks else wi * scale for i, wi in enumerate(WEIGHTS)]
    return w


def totals_at(k: int, x: Fr) -> dict:
    return totals(one_weight(k)(x))


def crossings(path, x_max: Fr) -> list:
    """Every x in (0, x_max) where two alternatives tie on an affine weight path.

    Totals are affine in x: S_j(x) = a_j + b_j x. Returns [(x, ahead below, ahead above,
    first place below, first place above)], sorted by x.
    """
    a, one = totals(path(Fr(0))), totals(path(Fr(1)))
    b = {j: one[j] - a[j] for j in a}
    ids, out = list(a), []
    for p in range(len(ids)):
        for q in range(p + 1, len(ids)):
            j, l = ids[p], ids[q]
            if b[j] == b[l]:
                continue
            x = (a[l] - a[j]) / (b[j] - b[l])
            if 0 < x < x_max:
                eps = Fr(1, 100_000)
                lo, hi = totals(path(x - eps)), totals(path(x + eps))
                below = j if lo[j] > lo[l] else l
                above = l if below == j else j
                out.append((x, below, above, ranking(lo)[0], ranking(hi)[0]))
    return sorted(out)


ONE_AT_A_TIME = {kid: crossings(one_weight(k), Fr(1)) for k, kid in enumerate(CRIT_IDS)}
JOINT_K3K4 = crossings(joint_weight((2, 3)), Fr(1, 2))
FIRST_PLACE_FLIPS = {kid: [(x, f_hi) for x, _, _, f_lo, f_hi in rows if f_lo != f_hi]
                     for kid, rows in (ONE_AT_A_TIME | {"K3+K4": JOINT_K3K4}).items()}
assert FIRST_PLACE_FLIPS == {
    "K1": [], "K2": [], "K3": [(Fr(1, 18), "C")], "K4": [(Fr(1, 18), "C")],
    "K5": [], "K6": [(Fr(2, 11), "C0")], "K7": [(Fr(2, 11), "C0"), (Fr(1, 4), "A+G")],
    "K3+K4": [(Fr(1, 9), "C")],
}, "first-place flip weights changed"
# INFORMATION ONLY [F-111]: these are flips of the RAW totals. C0, A+G and B are screened out by
# REQ-05, so no flip makes them a selectable outcome; the flips show how much the raw order
# depends on the weights. The decision [RANKING] cannot change with the weights.
FLIPS_ARE_INFORMATION_ONLY = all(j in SCREENED_OUT or j == "C"
                                 for rows in FIRST_PLACE_FLIPS.values() for _, j in rows)
assert FLIPS_ARE_INFORMATION_ONLY and RANKING == ["C"]

SENSITIVITY_POINTS = {"K1": [Fr(15, 100), Fr(35, 100)], "K3": [Fr(5, 100), Fr(25, 100)],
                      "K7": [Fr(5, 100), Fr(25, 100)]}
JOINT_POINTS = [Fr(5, 100), Fr(25, 100)]  # K3 and K4 each
SENSITIVITY_PLOTTED = ["K1", "K3", "K7", "K3+K4"]


def perturbed(changes: dict) -> dict:
    """Totals with score changes {(alternative, criterion ID): delta}."""
    s = {j: list(v) for j, v in SCORES.items()}
    for (j, kid), d in changes.items():
        s[j][CRIT_IDS.index(kid)] += d
    return totals(scores=s)


PERTURBATIONS = [  # label, changes [s.b item 3]
    ("C: K3 - 1", {("C", "K3"): -1}),
    ("C: K4 - 1", {("C", "K4"): -1}),
    ("C: K3 - 1 and K4 - 1", {("C", "K3"): -1, ("C", "K4"): -1}),
    ("A+G: K3 + 1", {("A+G", "K3"): +1}),
]
PERTURBATION_RESULTS = [(lab, perturbed(ch)) for lab, ch in PERTURBATIONS]
assert [ranking_text(t) for _, t in PERTURBATION_RESULTS] == [
    "C0 3.60 > C 3.55 > A+G 3.40 > B 2.90",
    "C0 3.60 > C 3.55 > A+G 3.40 > B 2.90",
    "C0 3.60 > A+G 3.40 = C 3.40 > B 2.90",
    "C 3.70 > C0 3.60 > A+G 3.55 > B 2.90",
], "perturbation rankings changed"

# =========================================================================================
# c. WBS and schedule [m12-design-data.md s.c; BOOK ch.8, 14-week semester]
# =========================================================================================
SEMESTER_WEEKS = 14
PRE_SEMESTER = {"T1.0"}   # runs before week 1 and is not counted in the 14 weeks
RESERVE_TASKS = {"RB"}    # planned reserve inside the schedule, before M2
WORK_PACKAGES = [
    ("WP1", "Data and requirements"),
    ("WP2", "Forecasting core"),
    ("WP3", "Agents and governance"),
    ("WP4", "Validation"),
    ("WP5", "Documentation and defence"),
]
TASKS = [  # ID, work package, short label, weeks, predecessors [finish-to-start], topological
    ("T1.0", "WP1", "Data contract, pre-semester", 4, []),
    ("T1.1", "WP1", "Sample, size check", 1, ["T1.0"]),
    ("T1.2", "WP1", "Data pipeline", 2, ["T1.1"]),
    ("T2.1", "WP2", "Baselines", 1, ["T1.2"]),
    ("T2.2", "WP2", "Forecaster", 3, ["T2.1"]),
    ("T3.1", "WP3", "Agent skeleton", 3, ["T1.1"]),
    ("T3.2", "WP3", "Red team, gate, log", 2, ["T3.1"]),
    ("RB",   "WP3", "Reserve week", 1, ["T2.2"]),
    ("T3.3", "WP3", "Integration", 1, ["RB", "T3.2"]),
    ("T4.0", "WP4", "Baseline timing", 4, ["T1.1"]),
    ("T4.1", "WP4", "Backtest", 2, ["T3.3"]),
    ("T4.2", "WP4", "Audit, seeded errors", 2, ["T3.3"]),
    ("T4.3", "WP4", "PMO pilot", 2, ["T3.3", "T4.0"]),
    ("T5.1", "WP5", "Final report", 2, ["T4.1", "T4.2", "T4.3"]),
    ("T5.2", "WP5", "Defence pack", 1, ["T5.1"]),
]
MILESTONES = [  # ID, label, reached when all these tasks are done
    ("M0", "Contract signed", ["T1.0"]),
    ("M1", "Data ready", ["T1.2"]),
    ("M2", "Integrated prototype", ["T3.3"]),
    ("M3", "Validation complete", ["T4.1", "T4.2", "T4.3"]),
    ("M4", "Submission and defence", ["T5.2"]),
]


def cpm() -> dict:
    """Forward and backward pass. Week 0 is the semester start, so a task with ES 0 runs in
    week 1; the pre-semester task ends at 0 and so has a negative start."""
    dur = {t: d for t, _, _, d, _ in TASKS}
    succ = {t: [s for s, _, _, _, ps in TASKS if t in ps] for t in dur}
    es, ef = {}, {}
    for t, _, _, d, p in TASKS:
        es[t] = max((ef[q] for q in p), default=-d if t in PRE_SEMESTER else 0)
        ef[t] = es[t] + d
    end = max(ef.values())
    lf, ls = {}, {}
    for t, _, _, d, _ in reversed(TASKS):
        lf[t] = min((ls[s] for s in succ[t]), default=end)
        ls[t] = lf[t] - d
    return {t: {"ES": es[t], "EF": ef[t], "LS": ls[t], "LF": lf[t], "float": ls[t] - es[t],
                "weeks": dur[t]} for t in dur} | {"_end": end}


SCHEDULE = cpm()
PROJECT_WEEKS = SCHEDULE.pop("_end")
CRITICAL = [t for t, *_ in TASKS if SCHEDULE[t]["float"] == 0]
RESERVE_WEEKS = SEMESTER_WEEKS - PROJECT_WEEKS                    # unused weeks at the end
PLANNED_RESERVE_WEEKS = sum(SCHEDULE[t]["weeks"] for t in RESERVE_TASKS)
MILESTONE_WEEK = {m: max(SCHEDULE[t]["EF"] for t in ts) for m, _, ts in MILESTONES}
assert PROJECT_WEEKS == 14 and RESERVE_WEEKS == 0 and PLANNED_RESERVE_WEEKS == 1, \
    "schedule length changed"
assert CRITICAL == ["T1.0", "T1.1", "T1.2", "T2.1", "T2.2", "RB", "T3.3", "T4.1", "T4.2",
                    "T4.3", "T5.1", "T5.2"], "critical path changed"
assert {t: SCHEDULE[t]["float"] for t in ("T3.1", "T3.2", "T4.0")} == {"T3.1": 2, "T3.2": 2,
                                                                      "T4.0": 4}
assert MILESTONE_WEEK == {"M0": 0, "M1": 3, "M2": 9, "M3": 11, "M4": 14}
# Free float = earliest start of the earliest successor minus own EF [M14, H15; F-104]. Total
# float on one chain is SHARED: T3.1 has free float 0, so its 2 weeks of total float are the same
# 2 weeks T3.2 holds; a 1-week slip of T3.1 leaves T3.2 with 1.
FREE_FLOAT = {t: min((SCHEDULE[s]["ES"] for s, *_ , ps in TASKS if t in ps), default=PROJECT_WEEKS)
              - SCHEDULE[t]["EF"] for t, *_ in TASKS}
assert {t: FREE_FLOAT[t] for t in ("T3.1", "T3.2", "T4.0")} == {"T3.1": 0, "T3.2": 2, "T4.0": 4}
# Weeks 10-11 overlap [s.c capacity note]: T4.1, T4.2, T4.3 all run ES 9 to EF 11.
PARALLEL_VALIDATION = [t for t in ("T4.1", "T4.2", "T4.3")
                       if (SCHEDULE[t]["ES"], SCHEDULE[t]["EF"]) == (9, 11)]
assert PARALLEL_VALIDATION == ["T4.1", "T4.2", "T4.3"]

# --- Effort against capacity, weeks 10-11, and the levelling decision [m12 s.c, S2, F-113].
# Unit: student-week. Design judgement, not a measurement. The CPM above is unchanged: the T4.2
# preparation is recorded as pre-work of T4.2 in weeks 8-9 [ES 7 to EF 9], off the critical path.
WINDOW = (9, 11)                      # ES 9 to EF 11 = weeks 10 and 11
CAPACITY = {"A": 2.0, "B": 2.0}       # one student-week per student per week, 2 weeks
EFFORT = [  # task, part, student R, student-weeks, (start, end) in CPM week units
    ("T4.1", "backtest", "B", 2.0, (9, 11)),
    ("T4.2", "preparation", "A", 1.0, (7, 9)),   # levelled: seeded-error set, audit checklist
    ("T4.2", "execution", "A", 1.0, (9, 11)),
    ("T4.3", "pilot timing", "A", 1.0, (9, 11)),
]
T42_PREWORK = (7, 9)


def load_in(window, effort=EFFORT) -> dict:
    return {s: sum(e for _, _, st, e, se in effort if st == s and se == window) for s in CAPACITY}


LOAD_UNLEVELLED = load_in(WINDOW, [(t, pt, s, e, WINDOW) for t, pt, s, e, _ in EFFORT])
LOAD_LEVELLED = load_in(WINDOW)
assert LOAD_UNLEVELLED == {"A": 3.0, "B": 2.0}, "unlevelled load changed"
assert all(LOAD_LEVELLED[s] <= CAPACITY[s] for s in CAPACITY), "weeks 10-11 over capacity"
assert LOAD_LEVELLED == {"A": 2.0, "B": 2.0}  # zero margin for both students
# Pre-work window: after T3.2 [EF 6], inside the T3.3 slack weeks 8-9, and Student A holds no R
# task there [RB week 8; C on T3.3 week 9]; it ends before T4.2 execution starts.
assert SCHEDULE["T3.2"]["EF"] <= T42_PREWORK[0] and T42_PREWORK[1] == SCHEDULE["T4.2"]["ES"]
assert MILESTONE_WEEK["M3"] == 11 and "T4.2" in CRITICAL  # levelling leaves M3 and the path

# =========================================================================================
# e. Risk register [m12-design-data.md s.e; BOOK ch.9, R = P x I, critical when R >= 12]
# =========================================================================================
R_CRITICAL = 12
RISKS = [  # ID, short label, P, I, residual P, residual I [M14, B011: AI-02 and PRIV-11 residual I
    # no longer lowered, F-105; INJ-19 to LOOP-22 added from the extended missing-risk checklist]
    ("AI-02", "Hallucinated recommendation", 4, 5, 3, 5),
    ("DAT-01", "Missing or poor data", 4, 4, 3, 3),
    ("SEC-03", "Data leakage", 3, 5, 2, 5),
    ("OPS-04", "Alert fatigue", 3, 4, 3, 3),
    ("ADO-05", "Distrust of agents", 3, 4, 3, 3),
    ("INT-06", "API integration effort", 3, 3, 2, 2),
    ("COST-07", "Token cost", 3, 3, 3, 2),
    ("GOV-08", "AI regulation", 2, 4, 2, 3),
    ("FC-09", "Forecaster misses targets", 3, 4, 3, 3),
    ("HUM-10", "Automation bias", 3, 4, 3, 4),
    ("PRIV-11", "Personal data", 3, 4, 2, 4),
    ("DAT-12", "Too few overrun projects", 3, 4, 3, 3),
    ("HYP-13", "Red team adds nothing", 3, 3, 3, 3),
    ("KEY-14", "Key person unavailable", 2, 4, 2, 3),
    ("PRT-15", "Partner PMO delays", 3, 4, 3, 4),
    ("MOD-16", "LLM model change", 2, 3, 2, 2),
    ("SCH-17", "Schedule overrun", 3, 4, 3, 3),
    ("APR-18", "Pilot approval late", 2, 4, 2, 3),
    ("INJ-19", "Prompt injection", 3, 4, 3, 4),
    ("CTX-20", "Context limits", 3, 3, 2, 3),
    ("SCL-21", "Latency and scale", 2, 3, 2, 3),
    ("LOOP-22", "Unbounded revision loop", 3, 2, 2, 2),  # residual P 2 [S2, F-114]
]
# P and residual P with no checked basis: "preliminary" in s.e [since B010 W1; TO-VERIFY in code only]
P_TO_VERIFY = {"GOV-08", "MOD-16", "APR-18"}
assert all(1 <= v <= 5 for r in RISKS for v in r[2:]), "P and I must be on the 1-5 scale"
assert all(rp <= p and ri <= i for _, _, p, i, rp, ri in RISKS), "a residual above its inherent"
RISK_SCORES = {rid: {"R": p * i, "resR": rp * ri, "critical": p * i >= R_CRITICAL,
                     "resCritical": rp * ri >= R_CRITICAL}
               for rid, _, p, i, rp, ri in RISKS}
CRITICAL_RISKS = [r for r in RISK_SCORES if RISK_SCORES[r]["critical"]]
RESIDUAL_CRITICAL_RISKS = [r for r in RISK_SCORES if RISK_SCORES[r]["resCritical"]]
assert [RISK_SCORES[r]["R"] for r, *_ in RISKS] == \
    [20, 16, 15, 12, 12, 9, 9, 8, 12, 12, 12, 12, 9, 8, 12, 6, 12, 8, 12, 9, 6, 6], "R changed"
assert [RISK_SCORES[r]["resR"] for r, *_ in RISKS] == \
    [15, 9, 10, 9, 9, 4, 6, 6, 9, 12, 8, 9, 9, 6, 12, 4, 9, 6, 12, 6, 6, 4], "residual R changed"
assert len(RISKS) == 22 and len(CRITICAL_RISKS) == 12, "critical count changed"
assert RESIDUAL_CRITICAL_RISKS == ["AI-02", "HUM-10", "PRT-15", "INJ-19"]


def risk_number(rid: str) -> str:
    """The unique numeric part of a risk ID [AI-02 -> 02], used as the marker in the heat map."""
    return rid.split("-")[1]


assert len({risk_number(r) for r, *_ in RISKS}) == len(RISKS), "risk numbers must be unique"


if __name__ == "__main__":
    print("Totals:", ranking_text(TOTALS))
    for kid, rows in (ONE_AT_A_TIME | {"K3+K4 joint": JOINT_K3K4}).items():
        for x, below, above, f_lo, f_hi in rows:
            flag = f"  FIRST PLACE {f_lo} -> {f_hi}" if f_lo != f_hi else ""
            print(f"  {kid}: tie at {x} = {fmt(x, 3)}; {below} ahead below, {above} above{flag}")
    for kid, xs in SENSITIVITY_POINTS.items():
        for x in xs:
            print(f"  {kid}={fmt(x)}: {ranking_text(totals_at(CRIT_IDS.index(kid), x))}")
    for x in JOINT_POINTS:
        print(f"  K3=K4={fmt(x)}: {ranking_text(totals(joint_weight((2, 3))(x)))}")
    for lab, t in PERTURBATION_RESULTS:
        print(f"  {lab}: {ranking_text(t)}")
    print("CPM: duration", PROJECT_WEEKS, "end reserve", RESERVE_WEEKS, "critical", CRITICAL)
    for t, s in SCHEDULE.items():
        print(f"  {t}: ES {s['ES']} EF {s['EF']} LS {s['LS']} LF {s['LF']} float {s['float']}")
    print("Milestones:", MILESTONE_WEEK)
    for rid, s in RISK_SCORES.items():
        print(f"  {rid}: R {s['R']} residual {s['resR']} critical {s['critical']} "
              f"res-critical {s['resCritical']}")

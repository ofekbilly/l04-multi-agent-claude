# Figures for chapters 5 to 7 (board B009, publisher)

Colour rule (prompt 39, F-032, CLS palette): navy is structure, the red team (dashed) and the
human decision (solid, heavier); teal is system intelligence (monitor and reasoning agents);
violet is AI-forecast output (the forecasting engine); Slate is neutral (data sources, log,
boundary); amber only for warnings, so it is not used here. Every role also has a word cue.
Both ch5 figures compile cleanly in `tests/typography-test.tex` (section "איורי הפרק החמישי").

| # | File | Intended label | Numbers shown | Suggested Hebrew caption |
|---|---|---|---|---|
| 1 | `figures/tikz/ch5_architecture.tex` (TikZ) | `fig:ch5-architecture` | none (proposed design) | הארכיטקטורה המוצעת, מבט מבני: רכיבי המערכת והקשרים ביניהם. מנוע חיזוי מספרי נפרד מהסקת המסקנות של מודל השפה וביקורת הצוות האדום נמצאים בתוך גבול המערכת; שער האישור האנושי נמצא בתוך הארגון ומחוץ לגבול המערכת. הנתיב המקווקו-מנוקד הוא תצורת ההשוואה \en{C0} בלבד |
| 2 | `figures/tikz/ch5_dataflow.tex` (TikZ) | `fig:ch5-dataflow` | none; steps 1-8 are an order, not values | זרימת הנתונים במחזור ניטור אחד, מבט לוגי: סדר הצעדים, לא מבנה הרכיבים שבאיור~\ref{fig:ch5-architecture}. המלצה שנדחתה נרשמת ביומן בלבד ואינה מגיעה לפעולה |

## How to include them
```latex
\begin{figure}[htbp]
  \input{figures/tikz/ch5_architecture.tex}
  \caption{...}
  \label{fig:ch5-architecture}
\end{figure}
```
The same applies to `ch5_dataflow.tex`. Do not add `\centering`: the `sentineldiagram`
environment inside each file already centres the figure.

## What each figure shows (source: PRD s.1, s.4 O4-O5, s.5, s.6 alternative C)
**M14 rework [board B011 P1; SR-M13 H02, H14; F-103].** Two boundaries instead of one
"security boundary": the outer solid box is the organisation trust boundary [data sources,
system and project manager are all inside the organisation]; the inner dashed box is the
Sentinel system boundary. The human gate is inside the organisation and outside the system.
Both figures now have a legend for every line and box style, a dash-dot C0 bypass [comparison
variant only, red team off] and a reject path that is logged and can never reach the approved
action. The architecture is labelled the structural view, the data flow the logical view: the
monitor agents run in parallel in the structure and form one step in the cycle order.

- **Architecture [structural view].**
  - Five data sources (budget, schedule, procurement, resources, milestones) sit inside the
    organisation and outside the dashed Sentinel system boundary. They enter through read-only
    connectors into a project data store.
  - Inside the system boundary are the monitor agents, one per domain.
  - The numerical forecasting engine (EVM, ML, Monte Carlo; no LLM) is a separate violet box.
    Its values flow one way, as a violet arrow, to the LLM reasoning agent, which builds
    scenarios and explanations.
  - The red-team agent challenges each recommendation, with a dashed revise loop back to the
    reasoning agent.
  - The human approval gate sits inside the organisation and outside the system boundary.
    Only "approve" leads to the approved action, carried out by people; a rejection is logged
    and stops.
  - The red-team verdict and the human decision both go to the audit log, which serves O4 and
    O5.
  - C0 [comparison variant only]: the reasoning agent's output goes straight to the gate.
- **Data flow [logical view].** One monitoring cycle runs in eight numbered steps:
  ingest, detect, forecast, recommend, challenge (with a bounded revise loop to step 4),
  decide, act [only if approved] and log. Reject goes from step 6 straight to step 8. The C0
  variant skips step 5. The cycle then starts again. Each box names its output.

## Notes for the writer
- Both are **proposed design** figures. The text must not present them as a built or measured
  system (PRD s.5 excludes building it and any claim of measured accuracy).
- The method names in the engine box (EVM, ML, Monte Carlo) are the PRD s.6 literature themes.
  If ch5 chooses other methods, tell the director and the box is changed here.
- Reference and explain each figure in the text (CS-2).

# Computed figures and numbers for chapters 5 to 7 (board B009, P1; recomputed in P2 after W9)

**Source and status.**
- Every input comes from `research/m12-design-data.md`, as reworked by the writer in W9 for
  F-082 to F-088. It is copied with the same IDs into `figures/src/sentinel_plan.py`, which
  computes everything below with exact fractions.
- Every number below is **design judgement, ILLUSTRATIVE**: computed from the authors' design
  inputs, never measured. Each caption must say so (שיקול דעת תכנוני, להמחשה).
- Asserts stop the build if an input changes a result.
- Run `python sentinel_plan.py` to print every value.
- The writer cites these values **verbatim**.

**P3, F-089:** the alternative label C- is renamed C0 everywhere: in the figures, in sentinel_plan.py and in this note. A label must start and end with a letter or digit. No number changed.

## Values changed in B011 P3 [S2; F-113, F-114]
- **LOOP-22:** residual P 2 instead of 1, residual R 4 instead of 2 [2 x 2]. Still not critical.
- **Critical counts unchanged:** 12 of 22 before mitigation, 4 of 22 after.
- **CPM unchanged:** no ES, EF, LS, LF, float, critical path or milestone changed. M3 stays at
  week 11.
- **Capacity in weeks 10 to 11 [asserted]:** unit student-week, design judgement. Effort T4.1
  2.0 [Student B]; T4.2 2.0 = preparation 1.0 + execution 1.0 [Student A]; T4.3 1.0 [Student A].
  - Without levelling: Student A 3.0 against capacity 2.0; Student B 2.0 against 2.0.
  - Levelled: the T4.2 preparation is pre-work in weeks 8 to 9 [after T3.2, before T4.2
    execution], off the critical path. Student A 2.0 and Student B 2.0 in weeks 10 to 11: equal to
    capacity, zero margin for both.
- **Gantt:** T4.2 row shows a dashed "prep" bar in weeks 8 to 9; T3.1 float is labelled
  "float 2, shared" [its free float is 0].

## Must-pass screen before scoring [B011 P2; F-111; director decision, qa/gates.md 2026-12-01 17:30]
- **Rule:** every mandatory requirement is a pass or fail screen applied BEFORE weighted
  scoring. An alternative that fails is **screened out**: it is not ranked, and its raw scores
  and totals are shown as information only.
- **Restated REQ-05, solution-independent:** every recommendation receives a logged, independent
  adversarial challenge by a component separate from its generator, before approval, at 100
  percent coverage. The red team is C's configuration-specific acceptance criterion [O4].
- **Screen result [asserted in sentinel_plan.py, MANDATORY_SCREEN]:**

| Alternative | REQ-05 | Why [from the alternative definitions, m12-design-data.md s.b] |
|---|---|---|
| A+G | fails | gate and log only; no component challenges a recommendation |
| B | fails | one model drafts the recommendation and nothing separate challenges it |
| C0 | fails | the red team is switched off; no independent challenge |
| C | **passes** | a separate red-team agent challenges each recommendation before approval |

- **Decision ranking:** C only. Raw totals C 3.70, C0 3.60, A+G 3.40, B 2.90 are information only.
- **Sensitivity:** every flip weight below is a flip of the RAW totals and is information about
  the weights, never a selectable outcome: C0, A+G and B stay screened out at every weight.
  Write "C0's raw total exceeds C's above K7 = 2/11", never "C0 overtakes C" or "C0 wins".
- **Perturbations:** the same; they change the raw order only.
- **Criteria, weights and scores are unchanged; nothing is rescored.**
- **Figures:** Fig. decision scores puts C first and fades the three screened-out bars, each
  marked "screened out: REQ-05" and its total "info". Fig. sensitivity labels each rule
  "raw top" and its key says INFORMATION ONLY.

## Values changed in B011 P1 [M14] (compared with P2)
Source: m12-design-data.md as updated in B011 S1 [F-102, F-104, F-105].
- **Decision matrix, sensitivity, WBS and CPM: no number changed.** The schedule data are
  unchanged; only the statements below are added [H15].
- **Float is shared [H15]:** T3.1 and T3.2 each have total float 2 on ONE chain. Free float:
  T3.1 = 0, T3.2 = 2, T4.0 = 4. A 1-week slip of T3.1 leaves T3.2 with 1 week. Never write
  "2 weeks each" as if additive.
- **Weeks 10 to 11 [H15]:** T4.1, T4.2 and T4.3 all run ES 9 to EF 11 [asserted]. The
  capacity answer is in m12-design-data.md s.c; the schedule is not changed.
- **Risks [H16]:** 22 instead of 18.
  - AI-02 residual I stays 5: residual R 15 instead of 12.
  - PRIV-11 residual I stays 4: residual R 8 instead of 6.
  - New: INJ-19 R 12, residual 12; CTX-20 R 9, residual 6; SCL-21 R 6, residual 6; LOOP-22
    R 6, residual 2.
  - Critical before mitigation: **12 of 22** instead of 11 of 18.
  - Critical after mitigation: **4 of 22** [AI-02 at 15; HUM-10, PRT-15, INJ-19 at 12] instead
    of 3. Highest residual R: 15 instead of 12.
- **Figures [F-103, F-106, F-107]:** radar without internal S-IDs and with "not documented"
  not drawn as 0; decision bars with $S_j$ and $w_i \times c_{ij}$ in math notation and an axis
  to 4 so every segment is readable; heat map with two stacked full-width panels.

## Values changed in P2 (compared with P1)
- **Alternatives:** four instead of three (A+G, B, C0, C). The P1 totals A 3.40, B 2.90, C 4.00
  are void.
- **Totals:** C now 3.70 instead of 4.00; C0 is new at 3.60; A+G 3.40, the same as the old A; B
  2.90, unchanged.
- **The lead is now thin:** C leads C0 by 0.10 and A+G by 0.30.
- **First-place flips are new and much closer to the fixed weights:**
  - K3 or K4 below 0.056;
  - K3 and K4 together below 0.111;
  - K6 above 0.182;
  - K7 above 0.182 and again above 0.250.
  - The P1 flips (K7 0.308 and K6 0.571) are void.
- **Score perturbation (new):** lowering C's K3 or K4 by 1 puts C0 first.
- **Schedule:** 14 semester weeks instead of 13, with no unused week at the end.
  - The reserve is now the planned week RB before M2, and it is on the critical path.
  - T1.0 runs 4 weeks before the semester.
  - M2 moves from week 8 to week 9, M3 from week 10 to week 11, and M4 from week 13 to week 14.
    M0 is new, at the semester start.
  - The P1 note about a single end reserve is void: the reserve is now before M2.
- **Critical path:** it now includes T1.0, RB and T4.2. The float of T3.1 and T3.2 rises from 1
  to 2 weeks. T4.0 is new, with a float of 4 weeks.
- **Risks:** 18 instead of 12.
  - Critical before mitigation: 11 instead of 9.
  - Critical after mitigation: **3** instead of 0 (AI-02, HUM-10 and PRT-15).
  - Highest residual R: 12 instead of 9.
  - Changed residuals: AI-02, DAT-01, SEC-03, OPS-04, ADO-05, COST-07, FC-09, HUM-10, PRIV-11 and
    DAT-12.

| # | File | Intended label | Suggested Hebrew caption |
|---|---|---|---|
| 3 | `figures/src/ch5_decision_scores.py` | `fig:ch5-decision-scores` | הציון המשוקלל של ארבע החלופות לפי שבעת הקריטריונים (שיקול דעת תכנוני, להמחשה) |
| 4 | `figures/src/ch5_sensitivity.py` | `fig:ch5-sensitivity` | רגישות הציון המשוקלל למשקלי \en{K1}, \en{K3} ו-\en{K7}, משקל אחד בכל פעם ו-\en{K3} עם \en{K4} יחד (להמחשה) |
| 5 | `figures/src/ch6_wbs.py`, which writes `figures/tikz/ch6_wbs.tex` | `fig:ch6-wbs` | מבנה פירוק העבודה לסמסטר של \num{14} שבועות (שיקול דעת תכנוני, להמחשה) |
| 6 | `figures/src/ch6_gantt.py` | `fig:ch6-gantt` | תרשים גאנט עם הנתיב הקריטי, אבני הדרך ושבוע הרזרבה (להמחשה) |
| 7 | `figures/src/ch7_risk_heatmap.py` | `fig:ch7-risk-heatmap` | מפת הסיכונים לפני הטיפול ואחריו לפי $R = P \times I$ (שיקול דעת תכנוני, להמחשה) |

How to include them:
- Python figures: `\centering\includegraphics{<name>.pdf}`.
- The WBS: `\input{figures/tikz/ch6_wbs.tex}`, without `\centering`.
- `ch6_wbs.tex` is generated on every build. Edit `ch6_wbs.py`, never the .tex file.
- All five compile cleanly in `tests/typography-test.tex`, in the section
  "איורים מחושבים לפרקים החמישי עד השביעי".

## ch5: weighted totals, S_j = sum of w_i times c_ij (BOOK eq. 7.1)

| Criterion | Weight | A+G w*c | B w*c | C0 w*c | C w*c |
|---|---|---|---|---|---|
| K1 | 0.25 | 1.00 | 0.50 | 1.00 | 1.00 |
| K2 | 0.15 | 0.60 | 0.30 | 0.60 | 0.60 |
| K3 | 0.15 | 0.30 | 0.45 | 0.45 | 0.60 |
| K4 | 0.15 | 0.60 | 0.45 | 0.45 | 0.60 |
| K5 | 0.10 | 0.30 | 0.40 | 0.40 | 0.40 |
| K6 | 0.10 | 0.20 | 0.40 | 0.40 | 0.30 |
| K7 | 0.10 | 0.40 | 0.40 | 0.30 | 0.20 |
| **S_j** | **1.00** | **3.40** | **2.90** | **3.60** | **3.70** |

- **Ranking:** C 3.70, C0 3.60, A+G 3.40, B 2.90. The weights sum to 1.00, as asserted.
- **The s.b caveats are asserted in the script:**
  - C0 and C are no higher than A+G on K1 and K2;
  - no alternative scores 5 on K4;
  - C does not score 5 on K3.

## ch5: sensitivity (s.b specification, F-083)
Method:
- **One weight at a time:** the weight is set to x, and the other six are rescaled by the factor
  (1 - x) / (1 - w_k), so the sum stays 1.0.
- **Joint row:** K3 and K4 are each set to x, and the other five are rescaled by the factor
  (1 - 2x) / 0.70.

**1. Tested points.** Each row gives the ranking.

| Weights | Ranking |
|---|---|
| K1 = 0.15 | C 3.66 > C0 3.55 > A+G 3.32 > B 3.02 |
| K1 = 0.35 | C 3.74 > C0 3.65 > A+G 3.48 > B 2.78 |
| K3 = 0.05 | **C0 3.67 > C 3.66** > A+G 3.56 > B 2.89 |
| K3 = 0.25 | C 3.74 > C0 3.53 > A+G 3.24 > B 2.91 |
| K7 = 0.05 | C 3.79 > C0 3.63 > A+G 3.37 > B 2.84 |
| K7 = 0.25 | **A+G 3.50 = C0 3.50 > C 3.42** > B 3.08 |
| K3 = K4 = 0.05, joint | **C0 3.77 > C 3.61** > A+G 3.51 > B 2.87 |
| K3 = K4 = 0.25, joint | C 3.79 > C0 3.43 > A+G 3.29 > B 2.93 |

K7 = 0.25 is exactly the weight at which A+G and C0 tie for first place, so it is printed with "=".

**2. First-place flip weight for every criterion.** Each value is the exact weight, strictly
between 0 and 1 (0 and 0.5 for the joint row), at which first place changes:

| Row | First place at the fixed weight | Flip weight | First place beyond it |
|---|---|---|---|
| K1 | C | none in 0 to 1 | C |
| K2 | C | none in 0 to 1 | C |
| K3 | C | below 1/18, about 0.056 | C0 |
| K4 | C | below 1/18, about 0.056 | C0 |
| K5 | C | none in 0 to 1 | C |
| K6 | C | above 2/11, about 0.182 | C0 |
| K7 | C | above 2/11, about 0.182; above 1/4, 0.250 | C0, then A+G |
| K3 and K4 jointly | C | below 1/9, about 0.111 each | C0 |

**All order changes below first place**, for completeness:
- **K3:** A+G and B swap at 13/30, about 0.433.
- **K4:** C0 and A+G swap at 7/24, about 0.292.
- **K5:** A+G and B swap at 2/5, 0.400.
- **K6:** A+G and B swap at 7/25, 0.280. C and B swap at 1/2, 0.500.
- **K7:** C and A+G swap at 5/23, about 0.217. C and B swap at 5/14, about 0.357. C0 and B swap at
  8/17, about 0.471.

**3. Score perturbation.** Each case gives the resulting ranking:

| Case | Ranking |
|---|---|
| C's K3 lowered by 1 | **C0 3.60 > C 3.55** > A+G 3.40 > B 2.90 |
| C's K4 lowered by 1 | **C0 3.60 > C 3.55** > A+G 3.40 > B 2.90 |
| C's K3 and K4 both lowered by 1 | **C0 3.60 > A+G 3.40 = C 3.40** > B 2.90 |
| A+G's K3 raised by 1 | C 3.70 > C0 3.60 > A+G 3.55 > B 2.90 |

**4. K7 as a realistic case.** C loses first place to C0 once K7 exceeds 2/11, about 0.182. That
is 1.82 times the fixed 0.10. It loses to A+G above 0.250.

**The figure:** panels K1, K3, K7 and K3 with K4 together. A navy rule with its value marks each
first-place flip. Hollow markers show the tested points.

## ch6: CPM schedule
Method: forward and backward pass with finish-to-start dependencies.
- Week 0 is the semester start, so "ES 0, EF 1" means the task runs in week 1.
- T1.0 has ES -4 and EF 0, so it runs in the 4 weeks **before** the semester and is not counted
  in the 14.

| Task | Weeks | ES | EF | LS | LF | Float | Critical |
|---|---|---|---|---|---|---|---|
| T1.0 Data contract, pre-semester | 4 | -4 | 0 | -4 | 0 | 0 | yes |
| T1.1 Sample, size check | 1 | 0 | 1 | 0 | 1 | 0 | yes |
| T1.2 Data pipeline | 2 | 1 | 3 | 1 | 3 | 0 | yes |
| T2.1 Baselines | 1 | 3 | 4 | 3 | 4 | 0 | yes |
| T2.2 Forecaster | 3 | 4 | 7 | 4 | 7 | 0 | yes |
| T3.1 Agent skeleton | 3 | 1 | 4 | 3 | 6 | 2 | no |
| T3.2 Red team, gate, log | 2 | 4 | 6 | 6 | 8 | 2 | no |
| RB Reserve week | 1 | 7 | 8 | 7 | 8 | 0 | yes |
| T3.3 Integration | 1 | 8 | 9 | 8 | 9 | 0 | yes |
| T4.0 Baseline timing | 4 | 1 | 5 | 5 | 9 | 4 | no |
| T4.1 Backtest | 2 | 9 | 11 | 9 | 11 | 0 | yes |
| T4.2 Audit, seeded errors | 2 | 9 | 11 | 9 | 11 | 0 | yes |
| T4.3 PMO pilot | 2 | 9 | 11 | 9 | 11 | 0 | yes |
| T5.1 Final report | 2 | 11 | 13 | 11 | 13 | 0 | yes |
| T5.2 Defence pack | 1 | 13 | 14 | 13 | 14 | 0 | yes |

- **Duration:** 14 semester weeks, which uses the whole semester; no week is left unused at the
  end. This includes the 1 planned reserve week, RB, before M2.
- **Critical path:** T1.0, then T1.1, T1.2, T2.1, T2.2, RB and T3.3. After T3.3, T4.1, T4.2 and
  T4.3 run in parallel and are all critical. Then T5.1 and T5.2.
- **Float:** T3.1 and T3.2 lie on one chain with 2 weeks of total float **shared** by the
  chain: free float T3.1 0, T3.2 2. T4.0 has 4 weeks [total and free].
- **Weeks 10 to 11:** T4.1, T4.2 and T4.3 run in parallel; Student A is R for T4.2 and T4.3
  [m12-design-data.md s.c capacity note; KEY-14, SCH-17].
- **Milestones, at the end of the week shown:**
  - M0 Contract signed: week 0, which is the semester start;
  - M1 Data ready: week 3;
  - M2 Integrated prototype: week 9;
  - M3 Validation complete: week 11;
  - M4 Submission and defence: week 14.
- **Note for the writer:** RB is on the critical path. If RB is used, M2 does not slip. If it is
  not needed, the reserve week is free.
- **Nothing is left at the end:** any slip after M2 moves M4 past week 14. The planned answer is
  the SCH-17 scope cut.

## ch7: risk scores, R = P x I; critical when R is 12 or more (BOOK ch.9)

| ID | P | I | R | Critical | Res. P | Res. I | Residual R | Residual critical |
|---|---|---|---|---|---|---|---|---|
| AI-02 | 4 | 5 | 20 | yes | 3 | 5 | 15 | **yes** |
| DAT-01 | 4 | 4 | 16 | yes | 3 | 3 | 9 | no |
| SEC-03 | 3 | 5 | 15 | yes | 2 | 5 | 10 | no |
| OPS-04 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| ADO-05 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| INT-06 | 3 | 3 | 9 | no | 2 | 2 | 4 | no |
| COST-07 | 3 | 3 | 9 | no | 3 | 2 | 6 | no |
| GOV-08 | 2, preliminary | 4 | 8 | no | 2, preliminary | 3 | 6 | no |
| FC-09 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| HUM-10 | 3 | 4 | 12 | yes | 3 | 4 | 12 | **yes** |
| PRIV-11 | 3 | 4 | 12 | yes | 2 | 4 | 8 | no |
| DAT-12 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| HYP-13 | 3 | 3 | 9 | no | 3 | 3 | 9 | no |
| KEY-14 | 2 | 4 | 8 | no | 2 | 3 | 6 | no |
| PRT-15 | 3 | 4 | 12 | yes | 3 | 4 | 12 | **yes** |
| MOD-16 | 2, preliminary | 3 | 6 | no | 2, preliminary | 2 | 4 | no |
| SCH-17 | 3 | 4 | 12 | yes | 3 | 3 | 9 | no |
| APR-18 | 2, preliminary | 4 | 8 | no | 2, preliminary | 3 | 6 | no |
| INJ-19 | 3 | 4 | 12 | yes | 3 | 4 | 12 | **yes** |
| CTX-20 | 3 | 3 | 9 | no | 2 | 3 | 6 | no |
| SCL-21 | 2 | 3 | 6 | no | 2 | 3 | 6 | no |
| LOOP-22 | 3 | 2 | 6 | no | 2 | 2 | 4 | no |

- **Before mitigation:** 12 of 22 risks are critical.
- **After mitigation:** 4 of 22 remain critical: AI-02 at residual R 15; HUM-10, PRT-15 and
  INJ-19 at 12. The other residuals are at most 10, for SEC-03.
- **Asserted:** no residual P or I is above its inherent value.
- **The residual basis column stays in m12-design-data.md s.e.** This module computes only R.
- **The heat map:**
  - Each risk is shown by the numeric part of its ID, so 02 means AI-02.
  - A `*` marks a preliminary P with no checked basis (GOV-08, MOD-16 and APR-18).
  - The critical cells, where R is 12 or more, are tinted red and named in the key, and every cell
    prints its R value.
  - The figure has no amber middle band, because the booklet defines only the critical threshold.
  - M14 [H17]: the two panels are stacked, each the full text width; at most 3 IDs per line and
    9 per cell, with the R value in its own corner. An assert stops the build if a larger
    register would crowd a cell.

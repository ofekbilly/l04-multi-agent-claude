# M12 design data: single source for ch5 to ch7

Board B009, task S1; reworked in task W9 for findings F-082 to F-088. Author: writer. Created and
reworked 2026-12-01. Updated in board B011 task S1 [M14] for the confirmed SR-M13 items H04, H05,
H10, H15 and H16 [findings F-102, F-104, F-105; SR-M13-verification.md]; the new rules are in
section g, and the edited rows say so.

**Status of every number in this file:** design judgement by the authors, not a measurement.
Weights, scores, durations, P and I values are SYNTHETIC design inputs. No total, weighted score,
critical path or R value is computed here; the publisher computes them from these inputs.

Booklet basis (preparation-report-book_2.pdf, printed pages): ch.7 p.19-22 (alternatives, eq. 7.1
S_j = sum w_i c_ij, scale 1 to 5, weights sum to 1.0, "fix the weights first" warning p.22);
ch.8 p.23-27 (WBS of five packages, RACI with the supervisor as A, Gantt over 14 weeks); ch.9
p.28-30 (R = P x I, scales 1 to 5, critical when R is 12 or more, mitigation, contingency, residual
score). Rules applied in W9: report-writer Skill sections "Decision matrices", "Architecture
commitments", "Risk register and residual scores" and "Work plan".

---

## a. Decision criteria and weights

**History, stated honestly.** The weights were fixed on 2026-12-01 in task S1, before any alternative
was scored; this ordering is the authors' own declaration and no third party witnessed it. In the W9
rework, after the S1 scores had been seen, the wording of K3 and K4 was restated as needs [F-082]. The
weights were not changed.

Each criterion is a need that does not depend on the design of any alternative. It is traced to the
ch2 requirements table [tab:ch2-requirements] or its stated constraint. REQ-05 names a red team, which is
a component of alternative C; K3 therefore keeps only the need behind it. REQ-06 and REQ-09 are mandatory
for every alternative, so every alternative carries the approval gate and the decision log [section b];
K4 then measures how well a human can actually exercise control, not whether a gate exists.

Weight rationale: detection quality is the reason the system exists, so it carries the largest weight;
the requirement groups with explicit 100 percent or MAPE targets share the middle; scope, effort and
delivery feasibility share the rest.

| ID | Criterion, stated as a need | Traced to | Weight |
|---|---|---|---|
| K1 | Early warning and detection quality | REQ-01, REQ-02, REQ-03; O1, O2 | 0.25 |
| K2 | Budget forecast accuracy | REQ-04; O3 | 0.15 |
| K3 | Checkable recommendations: each recommendation carries its evidence and a rationale that can be checked before approval and audited afterwards | the need behind REQ-05; O4 | 0.15 |
| K4 | Effective human control: the approver can judge a recommendation rather than accept it by default | the need behind REQ-06 and REQ-09; O5 | 0.15 |
| K5 | Coverage of the five domains: budget, schedule, procurement, resources, milestones | REQ-08 | 0.10 |
| K6 | Reduction of manager review effort | REQ-07; O6 | 0.10 |
| K7 | Delivery feasibility for the student team of two in one 14-week semester: complexity, running cost | ch2 scope; the team's semester | 0.10 |
| | **Sum** | | **1.00** |

Scale for c_ij, from booklet p.20: 1 very poor to 5 excellent.

## b. Alternatives and scores

All four alternatives include the human approval gate and the decision log, because REQ-06 and REQ-09
bind every alternative and the gate is not specific to agents [Skill rule: a separable feature is given
to every alternative that could carry it].

- **A+G. Classical predictive ML with gate and log.** Gradient-boosted or similar models on structured
  PM and ERP features, including earned-value indicators; a dashboard of risk scores; an approval gate
  and a decision log. This replaces the S1 alternative A.
- **B. Single-LLM copilot with gate and log.** One language model with read access to the project data.
  It answers questions and drafts warnings and recommendations; a human approves them.
- **C0. Multi-agent system without the red team.** Domain agents, the numerical forecasting engine, a
  reasoning agent, the approval gate and the log; no independent critique. This is the variant without
  the component under test, as ch3 calls for, since debate can converge on a wrong answer.
- **C. Multi-agent system with independent critique.** As C0, plus an independent red-team agent that
  challenges each recommendation before the human sees it.

Caveats applied to every column with the same sources:
- **Forecasting.** C0 and C use a forecasting component of the same kind as A+G, so their K1 and K2 are
  no higher than those of A+G. No verified source shows an LLM forecasting reliably, so B is marked down
  on K1 and K2; the decisions of board task K1 are recorded in sources.md, see section f.
- **Over-trust.** Automation bias occurs with imperfect decision aids, in naive and expert users alike,
  and training does not prevent it [parasuraman2010complacency]. It applies to every alternative, so no
  alternative scores 5 on K4. Differences rest only on the mitigators found by goddard2012automationbias:
  confidence levels attached to the output and information rather than recommendation.
- **Critique.** The red team's effect is unproven: debate can converge on a wrong answer [du2024debate,
  flagship s.7] and debate does not reliably beat other prompting strategies [smit2024mad]. So C gets no
  5 on K3 or K4.

| Criterion | A+G | B | C0 | C |
|---|---|---|---|---|
| K1 | 4 | 2 | 4 | 4 |
| K2 | 4 | 2 | 4 | 4 |
| K3 | 2 | 3 | 3 | 4 |
| K4 | 4 | 3 | 3 | 4 |
| K5 | 3 | 4 | 4 | 4 |
| K6 | 2 | 4 | 4 | 3 |
| K7 | 4 | 4 | 3 | 2 |

One-line justifications:

- K1. A+G=4: a mature approach for structured tabular signals; text signals are not used. B=2: no
  verified source for reliable LLM forecasting, and its arithmetic is unreliable without a tool. C0 and
  C=4: the same forecaster as A+G; the text signals read by domain agents are not validated, so they add
  nothing to the score.
- K2. A+G=4: EAC on earned-value features is a known method. B=2: as K1. C0 and C=4: the same component.
- K3. A+G=2: feature importances and the logged decision, but no written rationale to check. B=3: a
  readable rationale that may cite records, unchecked before approval. C0=3: a rationale that cites engine
  values and records, logged, unchecked before approval. C=4: as C0, plus a second, independent review
  before approval; not 5, because the review's effect is unproven.
- K4. A+G=4: scores presented as information, not as a recommendation, a listed mitigator of automation
  bias. B=3: one fluent recommendation with no counter-view. C0=3: the same as B, with agent agreement
  shown as consensus. C=4: the red-team objection is shown next to the recommendation; not 5, because its
  effect on approvers is unproven.
- K5. A+G=3: separate engineered features per domain, weak on text records. B, C0 and C=4: they read
  mixed records across domains.
- K6. A+G=2: managers interpret raw scores. B=4 and C0=4: one concise summary. C=3: a summary plus a
  critique to read before approving.
- K7, judged for the student team in 14 weeks. A+G=4 and B=4: the simplest to build; the gate and log add
  little. C0=3: orchestration of several agents. C=2: the most orchestration, token cost and integration.

### Sensitivity specification for the publisher [F-083]

Report the flip points for every row; never write "stable" without the range tested.

1. **One weight at a time,** others rescaled to keep the sum at 1.0: K1 at 0.15 and 0.35; K3 at 0.05
   and 0.25; K7 at 0.05 and 0.25; plus the exact flip weight for every criterion.
2. **Joint K3+K4 row:** K3 and K4, which share the governance source, move together to 0.05 each and to
   0.25 each, others rescaled; give the joint flip weight.
3. **Score perturbation:** C's scores in its deciding criteria K3 and K4 lowered by 1, first one at a
   time and then both together; and A+G's K3 raised by 1. Report the resulting ranking for each case.
4. **K7 judged from the decision-maker:** the student team is bound by the 14-week semester, so the K7
   flip weight is to be discussed as a realistic case for this team, not dismissed as a client view.

### Falsification test for the innovation claim [F-082]

The claim that independent critique adds value is refuted if, in validation, C does not outperform C0
and A+G on the seeded-error test and the log audit in T4.2. [M14, H01; F-103] The backtest T4.1 is not a
test of the claim: C and A+G share the forecasting component, so T4.1 only checks that C is not worse than
A+G on forecasts and alerts. The text channel is not validated, and the claim does not rest on it.

## c. WBS for one implementation semester of 14 weeks

Durations are in weeks. Dependencies are finish-to-start. Earliest starts and the critical path are left
to the publisher. T1.0 runs **before the semester** and is not counted in the 14 weeks; this is an
assumption that the partner PMO agrees to start negotiation 4 weeks before the semester [risk PRT-15].
RB is a reserve week placed before M2, where both chains meet [F-086].

**Schedule facts to state correctly [M14, H05, H15; F-104].** The schedule below is unchanged; only its
description is corrected.
- **T2.1 precedence.** The two baselines of T2.1 precede the forecaster T2.2 and the backtest T4.1, which
  is measured against them. They do not precede every other component: T1.1, T1.2, T3.1 and T4.0 start
  earlier. Never write that the baselines are built before any other component.
- **Float.** T3.1 and T3.2 lie on one chain, and that chain has 2 weeks of total float together. The 2
  weeks are shared, not 2 weeks for each task: a delay of 1 week in T3.1 leaves 1 week for T3.2.
- **Two-student capacity in weeks 9 to 11.** T4.1, T4.2 and T4.3 run in parallel for 2 weeks each.
  Student B is R for T4.1; Student A is R for both T4.2 and T4.3, because the no-self-validation rule
  rules Student B out of T4.2 and leaves T4.3 as the only task that could move. This is a known overload
  of Student A, not a balanced split. It is accepted only with these measures: the levelling decision
  below; the weekly pilot reviews of T4.3 are assumed to be run by the partner PMO and observed by the
  student [an assumption tied to PRT-15, not a partner commitment]; Student B is C on T4.3 and takes the
  timing record if Student A falls behind; and the predefined scope cut of SCH-17 shortens T4.3 first.
  The overload is mapped to KEY-14 and SCH-17 in section e.
- **Effort against capacity in weeks 10 to 11 and the levelling decision [M14, F-113].** All values
  below are design judgements of the authors, not measurements. Unit: student-week, one student working
  on the project for one week. T4.1, T4.2 and T4.3 all run ES 9 to EF 11, that is weeks 10 and 11, so the
  capacity in that window is 2 student-weeks per student, 4 in all.
  - Estimated effort: T4.1 backtest 2.0 [Student B]; T4.2 audit and seeded-error test 2.0, of which 1.0
    is preparation [building the seeded-error set and the audit checklist] and 1.0 is execution
    [Student A]; T4.3 pilot timing 1.0 [Student A: observing at most 2 weekly reviews and keeping the
    timing record]. Total 5.0 against 4.0; Student A needs 3.0 against 2.0.
  - **Levelling decision: resequence within the existing task T4.2.** The preparation part of T4.2 moves
    to weeks 8 and 9, after T3.2 has delivered the log schema and the C0 switch. In those weeks Student A
    holds no R task: week 8 is the reserve week RB and in week 9 Student A is only C on T3.3. The
    execution part of T4.2 stays in weeks 10 to 11, after M2, because it needs the integrated prototype.
    Student A then carries 2.0 in weeks 10 to 11 [T4.2 execution 1.0, T4.3 1.0], equal to capacity, and
    Student B carries 2.0 [T4.1]. No new task, no reassignment of R and no change to the critical path:
    the preparation is not on it, and M3 stays at week 11.
  - **Residual exposure, stated honestly.** Weeks 10 to 11 have zero margin for both students, and there
    is no slack after M2. If RB is consumed by a slip of T2.2, the preparation window shrinks to week 9 and
    the levelling no longer closes the gap; then the SCH-17 scope cut shortens T4.3 first. The T4.3
    estimate of 1.0 assumes that the partner runs its own weekly reviews and only allows them to be
    observed; this is an assumption tied to PRT-15, not a partner commitment. If it does not hold, T4.3
    is cut under SCH-17 and O6 is reported as not validated.
  - For the publisher: split T4.2 in the schedule data into a preparation part [1 week of Student A
    effort, weeks 8 to 9, after T3.2] and an execution part [weeks 10 to 11, after T3.3], or record the
    preparation as T4.2 pre-work; the durations of the existing tasks do not change.
- **T4.3 length and REQ-07.** The pilot lasts 2 weeks, so it observes at most 2 weekly reviews, against
  at least 4 baseline reviews in T4.0. The O6 result is therefore indicative only and is reported with
  the number of reviews observed. The 6 hours in REQ-07 is an assumption about the current review; the
  acceptance compares the pilot with the T4.0 measured baseline, and if that baseline differs from 6
  hours, the measured value is reported next to the 2-hour target. The target itself is not changed.

| WP | Task | Subtasks | Deliverable | Weeks | Depends on |
|---|---|---|---|---|---|
| WP1 Data and requirements | T1.0 | Pre-semester: data contract with the partner PMO, legal, privacy and IT sign-off, list of approvals the pilot needs | Signed data contract, approvals list | 4, before the semester | none |
| | T1.1 | Sample extract, size check of overrun projects for the backtest | Sample, size-check note | 1 | T1.0 |
| | T1.2 | Pipeline for the five domains, anonymisation, check that no direct identifier remains, quality checks | Anonymised historical dataset, quality report | 2 | T1.1 |
| WP2 Forecasting core | T2.1 | Rule-based threshold baseline and earned-value EAC baseline | Baseline results, used for O2 and O3 | 1 | T1.2 |
| | T2.2 | Overrun and delay forecaster: training and calibration | Forecasting model and model card | 3 | T2.1 |
| WP3 Agents and governance | T3.1 | Orchestration skeleton, five domain agents, data tools | Working agent pipeline on the sample | 3 | T1.1 |
| | T3.2 | Red-team critique agent, approval gate, audit log; C0 configuration with the red team switched off | Critique and approval flow, log schema, C0 switch | 2 | T3.1 |
| | RB | Reserve week before M2 | none | 1 | T2.2 |
| | T3.3 | Integration of the forecaster as an agent tool | Integrated prototype | 1 | RB, T3.2 |
| WP4 Validation | T4.0 | Baseline timing of the current weekly portfolio review, at least 4 weekly reviews observed | Baseline timing record for O6 | 4 | T1.1 |
| | T4.1 | Backtest on anonymised history for REQ-01 to REQ-04, against the T2.1 baselines and A+G | Backtest report | 2 | T3.3 |
| | T4.2 | Log and process audit for REQ-05, REQ-06, REQ-09, including the read-only permission check [F-087]; seeded-error test: recommendations with planted errors run through C and C0, and the A+G gate log is audited the same way | Audit and seeded-error report | 2 | T3.3 |
| | T4.3 | Pilot with the partner PMO: review timing for REQ-07 against the T4.0 baseline | Pilot timing record | 2 | T3.3, T4.0 |
| WP5 Documentation and defence | T5.1 | Final project book, results, limitations | Final report | 2 | T4.1, T4.2, T4.3 |
| | T5.2 | Poster, presentation, defence rehearsal | Defence pack | 1 | T5.1 |

Milestones:

| ID | Milestone | Reached when |
|---|---|---|
| M0 | Contract signed, before the semester | T1.0 done |
| M1 | Data ready | T1.2 done |
| M2 | Integrated prototype | T3.3 done |
| M3 | Validation complete | T4.1, T4.2 and T4.3 done |
| M4 | Submission and defence | T5.2 done |

Validation and acceptance, from ch2 "success and acceptance criteria":

| Objective | Requirement | Validated in | Method | Acceptance |
|---|---|---|---|---|
| O1 | REQ-01 | T4.1 | Backtest | Median warning is 4 weeks or more before the threshold crossing |
| O2 | REQ-02, REQ-03 | T4.1 | Backtest against the rule baseline from T2.1 | Recall 80 percent or more, precision 60 percent or more |
| O3 | REQ-04 | T4.1 | Backtest against the EAC baseline from T2.1 | MAPE 10 percent or less at 50 percent completion |
| O4 | REQ-05 | T4.2 | Audit log, seeded-error test | 100 percent of recommendations carry a red-team verdict and a rationale |
| O5 | REQ-06, REQ-09 | T4.2 | Process audit, permission check | 100 percent human approval, zero autonomous actions, no write permission to source systems |
| O6 | REQ-07 | T4.0, T4.3 | Baseline timing, then pilot timing | Weekly review of 2 hours instead of 6 |
| Scope | REQ-08 | T1.2 | Data check | All five domains present in the dataset |

A missed target is reported as a finding, per ch2. If the DAT-01 contingency, a synthetic sandbox, is
used, O1 to O3 cannot be validated and are reported as not validated.

**Time bound [M14, H10].** Every objective O1 to O6 is assessed by M3, the end of week 11 of the
implementation semester; the scope check of REQ-08 by M1. This is the time-bound element of SMART.

**Measurement definitions for O1 to O3 [M14, H10; F-102].** No new numeric threshold is set here.
- **Population.** The anonymised historical projects of the partner PMO delivered in T1.2. The backtest
  splits them by time: the earlier projects are used for calibration in T2.2, the later ones only for T4.1.
- **Deviation event and threshold crossing.** An event is the first week in which a project crosses the
  deviation threshold of one domain. The threshold for each domain is the partner PMO's own existing
  escalation threshold, recorded in the data contract in T1.0. If the partner has none for a domain, the
  team sets one in T1.2, before any model is trained, and records it with its reason. Each project counts
  at most once per domain.
- **Aggregation.** O1: the lead time of each event is the number of weeks between the first warning for
  that project and domain and the crossing; an event with no warning before the crossing counts as missed
  and enters O2 as a false negative. The O1 value is the median lead time over the detected events, as in
  the acceptance table, and the share of events with 4 weeks or more is reported next to it. O2: recall and
  precision over events in the held-out projects. O3: MAPE of the EAC at 50 percent completion over the
  held-out projects.
- **Calibration and freeze.** The alert threshold of the forecaster and the abstention threshold [ch5]
  are calibrated in T2.2 on the calibration projects only, then frozen and recorded with their date
  before T4.1 starts. They are not tuned on the held-out projects. Tuning per PMO after validation is a
  later activity and is reported as such.

## d. RACI, proposed

Proposed division, to be confirmed with the supervisor. Per booklet s.8.2 (p.25): one R per task, and
the supervisor is A for every task. The partner PMO is listed for the tasks it is needed for [F-086].
No student is R on the validation of a component they built: Student A builds the forecaster and
Student B validates it in T4.1; Student B builds the red team, gate and log and Student A audits them in
T4.2. R = Responsible, A = Accountable or approver, C = Consulted, I = Informed.

**Partner approval authority is separate from academic accountability [M14, H15; F-104].** The RACI is
the academic accountability inside the team: the supervisor is A for every task. The partner PMO is an
external organisation whose own approvals the team cannot grant or replace. They are listed in a separate
column, External approval, and are not an A in the RACI:
- T1.0: the partner signs the data contract and gives the legal, privacy and IT approvals.
- T4.0: the partner permits observation of its weekly reviews.
- T4.3: the partner, or its ethics or organisational body if APR-18 shows one is needed, approves the
  pilot. Without it, the APR-18 contingency applies.
A task whose external approval is missing does not start; this is a dependency, not a delay of the team.

| Task | Student A | Student B | Supervisor | Partner PMO | External approval |
|---|---|---|---|---|---|
| T1.0 Data contract, pre-semester | R | C | A | C | Partner: contract signature; legal, privacy, IT |
| T1.1 Sample and size check | R | C | A | C | - |
| T1.2 Data pipeline and anonymisation | R | C | A | - | - |
| T2.1 Baselines | R | I | A | - | - |
| T2.2 Forecaster | R | C | A | - | - |
| T3.1 Agent skeleton and domain agents | C | R | A | - | - |
| T3.2 Red team, gate, log, C0 switch | C | R | A | - | - |
| T3.3 Integration | C | R | A | - | - |
| T4.0 Baseline timing | C | R | A | C | Partner: permission to observe reviews |
| T4.1 Backtest | C | R | A | I | - |
| T4.2 Log, process and seeded-error audit | R | C | A | - | - |
| T4.3 Pilot | R | C | A | C | Partner, and any body found in APR-18: pilot approval |
| T5.1 Final report | R | C | A | I | - |
| T5.2 Defence pack | C | R | A | - | - |

Student A is R on 8 tasks and Student B on 6; T1.0 runs before the semester, so the in-semester split is
7 and 6. Each chain has the other student as C, which is the mitigation for KEY-14.

## e. Risk register of the proposed project

The base register is PRD s.16A: eight rows. Four were added in S1 [FC-09, HUM-10, PRIV-11, DAT-12]
and six in W9 from the missing-risk checklist [HYP-13, KEY-14, PRT-15, MOD-16, SCH-17, APR-18]. P is
probability and I is impact, both from 1 to 5. Res. P and Res. I are the residual values. R is not
computed here. All values are design judgements.

**Basis rule [F-084].** Each residual has a one-line basis naming the factor lowered. A mitigation whose
effect the report calls unproven [the red-team check, the approval-gate display, training] does not lower
the score. A residual that rests on an unverified effect is marked "target, unverified". A P or I with no
checked basis is marked TO-VERIFY and goes into the chapter's assumption box. [Since B010 W1 the
chapter states such values as preliminary design estimates validated in T1.0; the label in this table is
"preliminary".]

**Baseline-versus-mitigation convention [M14, H16; F-105].** P and I before mitigation already assume
the mandatory controls that every alternative carries: the human approval gate and decision log
[REQ-06], recommendation only with read-only access to source systems [REQ-09], and the red-team review
of REQ-05 for the delivered configuration. A mandatory control is therefore never listed again as a
mitigation that lowers P or I; only measures beyond the baseline may lower a score. This removes the
double counting of read-only access in AI-02. Mitigations are proposed measures, not implemented
safeguards.

**Rows changed in M14:** AI-02 [I no longer lowered], PRIV-11 [I no longer lowered], OPS-04 [tuning
moved to T2.2 so that thresholds stay frozen for T4.1], HYP-13 [contingency under C0 change control;
correlated failure and sycophancy mapped here], KEY-14 and SCH-17 [weeks 9 to 11 overload mapped], LOOP-22 [residual P stays 2, residual 4; F-114].
**Rows added in M14** from the extended missing-risk checklist: INJ-19 prompt injection, CTX-20 context
limits, SCL-21 latency and scale, LOOP-22 bounded revision loops. The publisher recomputes R, the
critical counts and the heat map from this table.

| ID | Risk | P | I | Owner | Mitigation | Contingency | Res. P | Res. I | Residual basis |
|---|---|---|---|---|---|---|---|---|---|
| AI-02 | Hallucinated or ungrounded recommendation | 4 | 5 | Student B | Every claim cites a source record or engine value, with a mechanical citation check in T4.2; red-team check; human gate | Advisory-only mode: show the sources, no recommendation text | 3 | 5 | P lowered by 1 for the mechanical citation check only; the red team and the gate are unproven and lower nothing. I not lowered [M14]: read-only access is the REQ-09 baseline already assumed in I, and an approved wrong recommendation still acts through the human |
| DAT-01 | Missing or poor PM or ERP data | 4 | 4 | Student A | Data contract with field and quality terms before the semester; quality checks in T1.2 | Reduced domain set; synthetic sandbox for development only, in which case O1 to O3 are reported as not validated | 3 | 3 | P lowered because the contract fixes fields and quality terms before work starts; I lowered because T1.2 finds problems by M1, leaving time for the reduced domain set |
| SEC-03 | Leakage of financial or contract data | 3 | 5 | Student B | Masked or on-premise data, least privilege, only the needed fields sent to the model | Switch to a local model | 2 | 5 | P lowered for least privilege and masking, checked in the T4.2 permission check; what reaches the model in prompts is not fully checked, so P stays at 2. I unchanged: a leak would still be severe |
| OPS-04 | False alarms cause alert fatigue | 3 | 4 | Student A | Alert threshold calibrated in T2.2 on the calibration projects and frozen before T4.1; precision measured in T4.1; tuning per PMO only after validation [M14] | Weekly digest instead of live alerts | 3 | 3 | P unchanged until the backtest shows the precision reached. I lowered because thresholds can be tuned per PMO, so alert volume can be cut quickly |
| ADO-05 | Managers distrust the agents | 3 | 4 | Student B | Explanations that cite sources; pilot limited to one PMO | Shadow mode: run in parallel without acting on outputs | 3 | 3 | P unchanged: the effect of explanations on trust is unproven. I lowered because the pilot is limited to one PMO, so distrust affects only the pilot |
| INT-06 | API integration effort | 3 | 3 | Student B | Start with export files, add APIs later | Stay on file exports for the semester | 2 | 2 | P lowered because export files remove the dependency on API access; I lowered because no task waits on an API |
| COST-07 | Token cost at the scale of hundreds of projects | 3 | 3 | Student B | Model tiering, caching, critique only on flagged items, cap on run frequency | Reduce the portfolio subset | 3 | 2 | P unchanged: the cost was not computed. I lowered because the run-frequency cap bounds the spend |
| GOV-08 | AI regulation changes | 2, preliminary | 4 | Supervisor | Governance section, audit logs | Restrict to advisory use pending review | 2, preliminary | 3 | P is a preliminary estimate: regulation was not reviewed; checked in T1.0 and updated at M0. I lowered because advisory-only use and full logs ease a compliance review |
| FC-09 | Forecaster misses the O1 to O3 targets in the backtest | 3 | 4 | Student A | Baselines from T2.1, calibration, early backtest on part of the data | Report as a finding and fall back to the baseline plus agent explanations | 3 | 3 | P unchanged: no mitigation makes the model meet the targets. I lowered because the baseline fallback keeps a working system |
| HUM-10 | Automation bias: approvers accept recommendations without review | 3 | 4 | Student B | Show the red-team objection and the evidence before approval; require a stated reason | Random audit of approvals; forced review of high-impact items | 3 | 4 | Not lowered: the display and the stated-reason rule are unproven mitigations, and training does not prevent automation bias |
| PRIV-11 | Personal data about employees in project records | 3 | 4 | Student A | Anonymise names and IDs in T1.2 with a check that no direct identifier remains; data minimisation | Drop affected fields or records | 2 | 4 | P lowered by the identifier check, which is verifiable; not to 1, because free-text fields may still name people. I not lowered [M14]: anonymisation is the measure that lowers P, and a person still named in free text would be harmed as before |
| DAT-12 | Too few historical projects with overruns for a meaningful backtest | 3 | 4 | Student A | Size check in T1.1; a second partner contacted in T1.0 | Report wide uncertainty and treat results as indicative only | 3 | 3 | P unchanged: the number of projects is a fact the check only reveals, and a second partner is not secured. I lowered because the early check leaves time to switch partner or scope |
| HYP-13 | The red team adds nothing: C does no better than C0 or A+G; the agents simply agree [sycophancy]; or the red team shares the reasoning agent's model and its blind spots [correlated failure] | 3 | 3 | Student B | Seeded-error test in T4.2 comparing C with C0; red team with a separate prompt and evidence view | Report as a finding and withdraw the innovation claim. Delivering C0 or A+G is possible only through the recorded change request of section g, and then REQ-05 and O4 are reported NOT MET [M14] | 3 | 3 | Not lowered: the test reveals the outcome, it does not change it |
| KEY-14 | Key person: one student unavailable for 2 weeks or more; each chain has one owner; Student A carries T4.2 and T4.3 in parallel in weeks 9 to 11 [M14] | 2 | 4 | Supervisor | The other student is C on each chain; shared repository; weekly handover notes | Supervisor reprioritises; cut T4.3 scope | 2 | 3 | I lowered because the consulted student knows the other chain and can continue it |
| PRT-15 | Partner PMO delays or withdraws; T1.0, T4.0, T4.3 and the DAT-12 backup depend on it | 3 | 4 | Student A | Negotiation 4 weeks before the semester; a named contact; a second partner contacted in T1.0 | Synthetic sandbox; O1 to O3 and O6 reported as not validated | 3 | 4 | Not lowered: a second partner is not secured; an open assumption, not a commitment |
| MOD-16 | The LLM model or provider changes or is retired during the semester | 2, preliminary | 3 | Student B | Pin the model version; one model-access layer; model version recorded in the log | Switch provider or use a local model, then re-run the T4.2 tests | 2, preliminary | 2 | P is a preliminary estimate: provider version policy not reviewed; checked in T1.0 and updated at M0. I lowered because the access layer limits the change to one place |
| SCH-17 | Schedule overrun on the critical path, including the parallel validation tasks of weeks 9 to 11 [M14] | 3 | 4 | Student A | Reserve week RB before M2; weekly tracking against the Gantt with the supervisor | Predefined scope cut: shorten T4.3, then reduce to three domains | 3 | 3 | P unchanged. I lowered because the scope-cut order is fixed in advance |
| APR-18 | The pilot needs organisational or ethics approval that is not obtained in time | 2, preliminary | 4 | Supervisor | Approvals listed in T1.0 with the partner and the supervisor | Pilot in shadow mode with no personal data, or O6 reported as not validated | 2, preliminary | 3 | Whether approval is needed is checked in T1.0, and P updated at M0. I lowered because the shadow-mode fallback keeps part of the pilot |
| INJ-19 | Prompt injection: text in project records [notes, e-mails, free-text fields] instructs an agent and changes its output | 3 | 4 | Student B | Record text passed to agents as delimited data, never as instructions; seeded injection cases added to the T4.2 seeded-error test | Use structured fields only and drop free text for the affected domain | 3 | 4 | Not lowered: the effect of delimiting is unproven and the T4.2 test only reveals it. I unchanged: read-only access is the REQ-09 baseline already assumed |
| CTX-20 | Context limits: a portfolio of hundreds of projects exceeds the model context, so records are truncated or missed | 3 | 3 | Student B | One call per project and domain; numbers come from the engine, agents receive summaries; each truncation is logged and counted in T4.2 | Reduce the records per call; report the affected projects as not covered | 2 | 3 | P lowered because per-project calls are a design choice checked in the T4.2 log count. I unchanged |
| SCL-21 | Latency and scale: a full portfolio run does not finish within the weekly review cycle | 2 | 3 | Student B | Run time of a full portfolio measured in T4.1; critique only on flagged items, shared with COST-07 | Run on a portfolio subset or less often | 2 | 3 | Not lowered: run time was not measured. Mapped to COST-07 for cost |
| LOOP-22 | Unbounded revision loop: the red team and the reasoning agent revise without end | 3 | 2 | Student B | A fixed cap on revision rounds, set in T3.2; at the cap the recommendation goes to the human with the open objection shown; cap hits counted in the T4.2 log | Disable revision and pass the first objection to the human | 2 | 2 | P lowered from 3 to 2 only because a cap is part of the design; not to 1, because the cap exists only after T3.2 and is verified only in the T4.2 log [M14, F-114]. The cap value is a T3.2 design choice and is not set in this report |

## f. Pointers to other records

- The decisions of **board task B009 K1** [not criterion K1] on the open TO-VERIFY items, including the
  LLM forecasting gap used in section b, are in research/sources.md at lines 71, 134 and 217 [the table
  "TO-VERIFY closure [board task B009-K1, 2026-12-01]"].
- Citations used for the caveats in section b: parasuraman2010complacency, goddard2012automationbias,
  du2024debate, smit2024mad. Their supporting sentences are in the sources.md tables by chapter line.

## g. Requirements, configuration acceptance and C0 change control [M14, H04; F-102]

Basis: Director decision, report/qa/gates.md row 2026-12-01 17:05. REQ-05 is not weakened.

- **Requirements stay solution-independent and mandatory.** REQ-01 to REQ-09 and O1 to O6 are the
  requirements for the delivered system. REQ-05 and O4 stay mandatory: 100 percent of recommendations
  receive a red-team review, with its rationale logged, before approval.
- **Configuration-specific acceptance is stated separately.** The acceptance table in section c applies
  to the delivered configuration C. For the comparison configurations of the validation, C0 and A+G are
  run only as test variants in T4.1 and T4.2; their results are comparison data, not acceptance of a
  delivery.
- **C0 is not a compliant delivery option.** C0 has no red team, so it cannot meet REQ-05 or O4. It is a
  fallback that may be delivered only through a recorded change request: a written justification, an
  impact analysis, and approval by the academic supervisor, with the partner PMO informed. In that case
  REQ-05 and O4 are reported as NOT MET, never as met or satisfied by C0. The same rule applies to A+G.
- **Where this is used.** The HYP-13 contingency [section e] and any ch5 or ch7 text that mentions
  delivering C0 or A+G refer to this change control and describe C0 as a fallback, not as an equivalent
  delivery.
- **Decision matrix unchanged.** The criteria K1 to K7, the weights and the scores in sections a and b
  do not change, because no criterion changes; no rescoring is done.

## h. Solution-independent REQ-05 and must-pass screen [M14, F-111; Director decision, gates.md 2026-12-01 17:30]

Supersedes the wording of section a that REQ-05 names a red team, and the ranking reading of section b.
- **REQ-05, restated without weakening:** every recommendation receives a logged, independent adversarial
  challenge by a component separate from its generator, before approval, at 100 percent coverage.
- **Configuration-specific acceptance of C:** 100 percent red-team review with verdict and rationale in
  the log [O4].
- **Must-pass screen before weighted scoring:** every mandatory requirement is pass or fail. REQ-06,
  REQ-08 and REQ-09 do not separate the alternatives. Against REQ-05: A+G fails [gate and log only, no
  challenger]; B fails [one model, nothing separate challenges it]; C0 fails [red team switched off]; C
  passes [a separate red-team agent challenges each recommendation before approval]. Only C is ranked
  and selected.
- **Raw totals and sensitivity are information only:** C 3.70, C0 3.60, A+G 3.40, B 2.90; every flip in
  section b's sensitivity specification is a flip of the raw order, never a selectable outcome. Criteria,
  weights and scores unchanged; nothing rescored. The section g change-control rule for delivering C0
  stands.

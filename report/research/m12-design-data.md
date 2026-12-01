# M12 design data: single source for ch5 to ch7

Board B009, task S1; reworked in task W9 for findings F-082 to F-088. Author: writer. Created and
reworked 2026-12-01.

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
and A+G on the seeded-error test and the log audit in T4.2, or if C's forecasts and alerts are no better
than A+G's in the backtest T4.1. Both comparisons are in the WBS, section c.

## c. WBS for one implementation semester of 14 weeks

Durations are in weeks. Dependencies are finish-to-start. Earliest starts and the critical path are left
to the publisher. T1.0 runs **before the semester** and is not counted in the 14 weeks; this is an
assumption that the partner PMO agrees to start negotiation 4 weeks before the semester [risk PRT-15].
RB is a reserve week placed before M2, where both chains meet [F-086].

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

## d. RACI, proposed

Proposed division, to be confirmed with the supervisor. Per booklet s.8.2 (p.25): one R per task, and
the supervisor is A for every task. The partner PMO is listed for the tasks it is needed for [F-086].
No student is R on the validation of a component they built: Student A builds the forecaster and
Student B validates it in T4.1; Student B builds the red team, gate and log and Student A audits them in
T4.2. R = Responsible, A = Accountable or approver, C = Consulted, I = Informed.

| Task | Student A | Student B | Supervisor | Partner PMO |
|---|---|---|---|---|
| T1.0 Data contract, pre-semester | R | C | A | C |
| T1.1 Sample and size check | R | C | A | C |
| T1.2 Data pipeline and anonymisation | R | C | A | - |
| T2.1 Baselines | R | I | A | - |
| T2.2 Forecaster | R | C | A | - |
| T3.1 Agent skeleton and domain agents | C | R | A | - |
| T3.2 Red team, gate, log, C0 switch | C | R | A | - |
| T3.3 Integration | C | R | A | - |
| T4.0 Baseline timing | C | R | A | C |
| T4.1 Backtest | C | R | A | I |
| T4.2 Log, process and seeded-error audit | R | C | A | - |
| T4.3 Pilot | R | C | A | C |
| T5.1 Final report | R | C | A | I |
| T5.2 Defence pack | C | R | A | - |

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
checked basis is marked TO-VERIFY and goes into the chapter's assumption box.

| ID | Risk | P | I | Owner | Mitigation | Contingency | Res. P | Res. I | Residual basis |
|---|---|---|---|---|---|---|---|---|---|
| AI-02 | Hallucinated or ungrounded recommendation | 4 | 5 | Student B | Every claim cites a source record or engine value, with a mechanical citation check in T4.2; red-team check; human gate | Advisory-only mode: show the sources, no recommendation text | 3 | 4 | P lowered by 1 for the mechanical citation check only; the red team and the gate are unproven and lower nothing. I lowered by 1 because read-only permissions, checked in T4.2, stop a wrong recommendation from acting by itself |
| DAT-01 | Missing or poor PM or ERP data | 4 | 4 | Student A | Data contract with field and quality terms before the semester; quality checks in T1.2 | Reduced domain set; synthetic sandbox for development only, in which case O1 to O3 are reported as not validated | 3 | 3 | P lowered because the contract fixes fields and quality terms before work starts; I lowered because T1.2 finds problems by M1, leaving time for the reduced domain set |
| SEC-03 | Leakage of financial or contract data | 3 | 5 | Student B | Masked or on-premise data, least privilege, only the needed fields sent to the model | Switch to a local model | 2 | 5 | P lowered for least privilege and masking, checked in the T4.2 permission check; what reaches the model in prompts is not fully checked, so P stays at 2. I unchanged: a leak would still be severe |
| OPS-04 | False alarms cause alert fatigue | 3 | 4 | Student A | Threshold tuning on the backtest in T4.1, per PMO | Weekly digest instead of live alerts | 3 | 3 | P unchanged until the backtest shows the precision reached. I lowered because thresholds can be tuned per PMO, so alert volume can be cut quickly |
| ADO-05 | Managers distrust the agents | 3 | 4 | Student B | Explanations that cite sources; pilot limited to one PMO | Shadow mode: run in parallel without acting on outputs | 3 | 3 | P unchanged: the effect of explanations on trust is unproven. I lowered because the pilot is limited to one PMO, so distrust affects only the pilot |
| INT-06 | API integration effort | 3 | 3 | Student B | Start with export files, add APIs later | Stay on file exports for the semester | 2 | 2 | P lowered because export files remove the dependency on API access; I lowered because no task waits on an API |
| COST-07 | Token cost at the scale of hundreds of projects | 3 | 3 | Student B | Model tiering, caching, critique only on flagged items, cap on run frequency | Reduce the portfolio subset | 3 | 2 | P unchanged: the cost was not computed. I lowered because the run-frequency cap bounds the spend |
| GOV-08 | AI regulation changes | 2, TO-VERIFY | 4 | Supervisor | Governance section, audit logs | Restrict to advisory use pending review | 2, TO-VERIFY | 3 | P has no checked basis: regulation was not reviewed. I lowered because advisory-only use and full logs ease a compliance review |
| FC-09 | Forecaster misses the O1 to O3 targets in the backtest | 3 | 4 | Student A | Baselines from T2.1, calibration, early backtest on part of the data | Report as a finding and fall back to the baseline plus agent explanations | 3 | 3 | P unchanged: no mitigation makes the model meet the targets. I lowered because the baseline fallback keeps a working system |
| HUM-10 | Automation bias: approvers accept recommendations without review | 3 | 4 | Student B | Show the red-team objection and the evidence before approval; require a stated reason | Random audit of approvals; forced review of high-impact items | 3 | 4 | Not lowered: the display and the stated-reason rule are unproven mitigations, and training does not prevent automation bias |
| PRIV-11 | Personal data about employees in project records | 3 | 4 | Student A | Anonymise names and IDs in T1.2 with a check that no direct identifier remains; data minimisation | Drop affected fields or records | 2 | 3 | P lowered by the identifier check, which is verifiable; not to 1, because free-text fields may still name people. I lowered because anonymised records limit the harm of exposure |
| DAT-12 | Too few historical projects with overruns for a meaningful backtest | 3 | 4 | Student A | Size check in T1.1; a second partner contacted in T1.0 | Report wide uncertainty and treat results as indicative only | 3 | 3 | P unchanged: the number of projects is a fact the check only reveals, and a second partner is not secured. I lowered because the early check leaves time to switch partner or scope |
| HYP-13 | The red team adds nothing: C does no better than C0 or A+G, or the agents simply agree | 3 | 3 | Student B | Seeded-error test in T4.2 comparing C with C0; red team with a separate prompt and evidence view | Report as a finding; deliver C0 or A+G; the innovation claim is withdrawn | 3 | 3 | Not lowered: the test reveals the outcome, it does not change it |
| KEY-14 | Key person: one student unavailable for 2 weeks or more; each chain has one owner | 2 | 4 | Supervisor | The other student is C on each chain; shared repository; weekly handover notes | Supervisor reprioritises; cut T4.3 scope | 2 | 3 | I lowered because the consulted student knows the other chain and can continue it |
| PRT-15 | Partner PMO delays or withdraws; T1.0, T4.0, T4.3 and the DAT-12 backup depend on it | 3 | 4 | Student A | Negotiation 4 weeks before the semester; a named contact; a second partner contacted in T1.0 | Synthetic sandbox; O1 to O3 and O6 reported as not validated | 3 | 4 | Not lowered: a second partner is not secured, TO-VERIFY |
| MOD-16 | The LLM model or provider changes or is retired during the semester | 2, TO-VERIFY | 3 | Student B | Pin the model version; one model-access layer; model version recorded in the log | Switch provider or use a local model, then re-run the T4.2 tests | 2, TO-VERIFY | 2 | P has no checked basis: provider plans were not reviewed. I lowered because the access layer limits the change to one place |
| SCH-17 | Schedule overrun on the critical path | 3 | 4 | Student A | Reserve week RB before M2; weekly tracking against the Gantt with the supervisor | Predefined scope cut: shorten T4.3, then reduce to three domains | 3 | 3 | P unchanged. I lowered because the scope-cut order is fixed in advance |
| APR-18 | The pilot needs organisational or ethics approval that is not obtained in time | 2, TO-VERIFY | 4 | Supervisor | Approvals listed in T1.0 with the partner and the supervisor | Pilot in shadow mode with no personal data, or O6 reported as not validated | 2, TO-VERIFY | 3 | Whether approval is needed is TO-VERIFY. I lowered because the shadow-mode fallback keeps part of the pilot |

## f. Pointers to other records

- The decisions of **board task B009 K1** [not criterion K1] on the open TO-VERIFY items, including the
  LLM forecasting gap used in section b, are in research/sources.md at lines 71, 134 and 217 [the table
  "TO-VERIFY closure [board task B009-K1, 2026-12-01]"].
- Citations used for the caveats in section b: parasuraman2010complacency, goddard2012automationbias,
  du2024debate, smit2024mad. Their supporting sentences are in the sources.md tables by chapter line.

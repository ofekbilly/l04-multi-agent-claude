# SR-M13 – Student review of the M13 submission candidate

| Field | Value |
|---|---|
| Reviewed artifact | `report/intermediate/Project-Sentinel-M13-submission-candidate.pdf` (57 pp.: title, i–vii, body 1–49; PDF page = printed body page + 8) |
| Reviewers | Both students (Itamar Tal, Ofek Hamami), using the 28-item review checklist |
| Submitted | 2026-12-01, in prompt 48 (`prompts/48-milestone14-student-review-final.md`), §2 and §4 |
| Status of the items | Student-reported **potential** defects, to be verified by the Detector (board B011) |
| Discovery provenance | Per-item provenance (independent student discovery vs. AI-assisted) is recorded in the provenance section below, as stated by the students |

The text of the 18 groups below is copied verbatim from prompt 48 §4.


### H01 — Contradictory innovation falsification criterion

PDF pp. 41–42, sections 5.6.2 and 5.7.

The report states that C and A+G use the same forecasting component and that the agent layer does not claim to improve forecasting accuracy.

However, section 5.7 subsequently requires C's forecasts and alerts to outperform A+G to avoid falsification of the innovation claim.

Furthermore, the text-based channel is excluded from the proposed validation.

Reconcile the claimed contribution, comparison baselines and falsification criteria.

Measure the actual incremental value of the agent layer using appropriate predefined metrics, rather than requiring an improvement in an identical forecasting component.

Ensure that the evaluation can genuinely disconfirm the proposed contribution.

### H02 — Human approval and security boundary contradiction

PDF p. 39, Figure 5.3, its caption, section 5.5.2 and the list of figures.

The caption places the human approval gate inside the security boundary, but the diagram places it outside the dashed boundary, and section 5.5.2 places it outside the system boundary.

The boundary is also labelled as the organisation environment, potentially implying that organizational data sources and the project manager are outside the organization.

Distinguish the system boundary, organizational trust boundary, external services and human decision authority. Align the diagram, text and captions.

### H03 — Five versus six monitoring domains

PDF p. 16, section 2.5.1 and REQ-08.

The scope lists six domains: budget, schedule, procurement, resources, milestones and operational risk.

Other sections consistently specify five monitoring domains and five monitoring agents.

Determine whether operational risk is a cross-cutting output or a separate monitored domain.

Correct the inconsistency across all relevant artifacts without unnecessarily changing the approved architecture.

### H04 — REQ-05 and O4 conflict with alternative C0

PDF pp. 16 and 38, Table 2.2, sections 2.5.2, 5.2 and 5.4, and risk HYP-13.

REQ-05 requires red-team review of every recommendation without exception. O4 is also affected.

However, the report allows C0, the configuration without red-team review, to be delivered if the red team adds no value.

This would violate the mandatory requirements as currently defined.

Resolve the requirements-engineering contradiction explicitly.

Consider separating solution-independent assurance requirements from configuration-specific red-team acceptance criteria.

Alternatively, clarify the formal change-control and approval process necessary before C0 could become an acceptable deliverable.

Do not quietly weaken mandatory requirements simply to make C0 eligible.

Recalculate the decision analysis if the approved correction materially affects its criteria or scoring.

### H05 — Immediate actions contradict the implementation schedule

PDF p. 54, section 8.3, compared with pp. 44 and 46.

T2.1 is described as occurring before every other component, but the WBS and Gantt schedule T1.1, T1.2, T3.1 and T4.0 earlier.

Correct the summary or underlying schedule according to the intended actual dependency.

### H06 — Missing SOM units and unclear wording

PDF p. 32, section 4.5.

The reported SOM range is $1.2 to $59.1 instead of $1.2M to $59.1M.

Verify the values against the shared market assumptions and correct the units.

Also investigate the unclear Hebrew wording "ארגוני החברות" in the assumption box.

### H07 — Automation-bias evidence appears contradictory

PDF p. 22, section 3.6.2.

One paragraph states that training or instructions do not prevent automation bias. The following paragraph identifies training as a factor that reduces it.

Check the cited evidence and distinguish complete prevention from partial mitigation, where supported.

Do not imply disagreement between the studies without examining their actual claims.

### H08 — Internal source identifiers in Figure 4.1

PDF p. 30.

The radar legend contains internal identifiers S-26 through S-29 rather than reader-facing bibliography references.

Replace or explain internal identifiers using the established citation mechanism.

Ensure the final PDF is understandable independently of the agents' internal working files.

Do not hard-code bibliography numbers that can change during compilation.

### H09 — References to internal research documents

PDF pp. 11, 18 and 24, sections 1.3, 3.1 and 3.8.1.

The report refers to the internal source register, including S-19, the search log and the flagship-paper section.

Ensure that essential academic claims and methodological explanations are self-contained in the PDF.

Where supplemental repository documentation is genuinely useful, identify it clearly as supplemental material and provide an accessible reference where appropriate.

### H10 — SMART objectives and threshold definitions

PDF p. 15, section 2.4 and Table 2.1.

O1–O6 are described as SMART objectives, but their time-bound component is unclear or absent.

The threshold-crossing definition in O1 and REQ-01 is unclear.

It is also unclear whether the four-week lead-time target refers to the median or every individual deviation.

Clarify the measurement population, aggregation metric, validation milestone and time horizon.

Tie acceptance criteria to the implementation schedule.

Do not invent empirical thresholds. If calibration is necessary, define when and how the thresholds will be established and frozen before evaluation.

### H11 — Flagship-paper results table lacks explanations

PDF p. 26, Table 3.2.

Investigate:

- The meaning, units and preferred direction of the Stockfish score.
- Missing percentage units for chess move validity.
- The unexplained empty majority-voting result for biographies.

Verify these directly against the accessible full text of Du et al. 2024.

Use a clear notation for unreported results. Do not fabricate missing values or metric definitions.

### H12 — Unexplained terminology and inconsistent language

PDF p. 8 and throughout the report.

Review the explanations and abbreviation list for:

- ML.
- XGBoost.
- Monte Carlo simulation.
- Anonymization and the Hebrew terminology התממה / מותממים.
- Recall and precision.
- Float and its relationship to the Hebrew term מרווח.
- Inconsistent use of אסימונים and tokens.

Provide concise first-use definitions and include appropriate abbreviations in the abbreviation list.

Avoid turning the report into an unnecessary textbook.

### H13 — Market comparison scope and evidentiary scoring

PDF pp. 29–30, sections 4.2 and 4.4, Table 4.1 and Figure 4.1.

The EVM and ERP-based BI dashboard category is discussed in the technology survey but disappears from the comparison without explanation.

Planisware receives low scores because the available evidence was limited to marketing material, potentially confusing lack of evidence with lack of capability.

Explain the comparison scope and exclusions.

Distinguish documented absence of capability, unknown capability and low confidence in available evidence.

Reconsider the radar methodology if it visually misrepresents unknown capabilities as demonstrated inferiority.

Do not conduct extensive additional vendor research unless necessary.

### H14 — Architecture and data-flow diagram completeness

PDF pp. 39–40, Figures 5.3 and 5.4.

Investigate:

- Missing legend for line styles, colors and boundaries.
- Missing C0 bypass path.
- Missing rejection path after approve/reject.
- Apparent contradiction between serial processing in Figure 5.4 and parallel connections in Figure 5.3.

Clarify whether one diagram represents logical sequencing and the other structural connectivity.

Correct genuine inconsistencies.

Ensure rejected recommendations cannot proceed to the approved-action stage.

### H15 — Implementation schedule, CPM and RACI

PDF pp. 44–46, Tables 6.1–6.2, section 6.3 and Figure 6.2.

Verify four reported problems:

1. T3.1 and T3.2 are described as each having two weeks of float despite belonging to a dependent task chain. Recompute CPM and explain individual total float versus shared schedule flexibility. Do not incorrectly assume that equal total float implies independent additive slack.

2. T4.1, T4.2 and T4.3 overlap during weeks 10–11, potentially overloading a two-student team. Check actual effort and resource capacity rather than assuming that overlapping tasks are automatically impossible. Provide a feasible allocation or revise the schedule and recompute the critical path.

3. The duration of T4.3 appears missing from Table 6.1. Investigate the short two-week pilot relative to the four-week baseline and whether REQ-07 handles a measured baseline different from six hours. Clarify evaluation limitations and relative performance metrics where appropriate.

4. In T1.0, the external partner is only Consulted in the RACI despite data-contract, privacy, legal and IT approvals. Distinguish academic accountability from the external organization's actual approval authority.

Keep the WBS, RACI, Gantt, dependencies, milestones, durations, critical path and related text synchronized through the shared data source.

### H16 — Residual-risk inconsistencies and missing risks

PDF pp. 48–51, Tables 7.1 and 7.2.

Verify:

- AI-02: the residual impact reduction is justified by read-only access and prohibition of autonomous actions, although those safeguards may already belong to the baseline architecture. Define the baseline-versus-mitigation convention consistently and avoid double-counting safeguards.
- PRIV-11: the impact reduction from 4 to 3 is not justified in the explanatory text.
- Potentially missing risks involving prompt injection through untrusted project data, context-window limitations, latency and scalability, unbounded revision loops and correlated model failures or sycophancy.

Add genuinely missing risks or explicitly map them to existing risks.

For agent revision loops, define bounded iterations, stopping conditions and human escalation.

For untrusted input, consider isolation of data from instructions and appropriate authorization controls.

Do not present these proposed mitigations as implemented safeguards.

Recompute affected risk scores, critical-risk counts, residual risks, heat matrices and cross-references.

### H17 — Risk heatmap clipping and readability

PDF p. 50, Figure 7.1.

The right-panel title appears clipped at "crit", and crowded risk identifiers may overlap each other and the cell score.

Verify at normal reading scale.

Fix the figure source and prevent recurrence through the relevant figure-generation Skill.

Preserve readability even if the risk register expands.

### H18 — Additional formatting, navigation and visual defects

Verify the following:

- PDF p. 3: the table of contents omits the lists of figures and tables while including other preliminary sections.
- PDF p. 23: ISO/IEC 2001 appears instead of ISO/IEC 42001.
- PDF p. 37, Table 5.3: mathematical weight expressions appear reversed by bidirectional rendering.
- PDF p. 30, Figure 4.1: overlapping radar markers make some alternatives indistinguishable.
- PDF pp. 37–38, Figures 5.1 and 5.2: raw underscore notation such as S_j and w_i x c_ij appears instead of mathematical subscripts.
- Figure 5.1: very narrow segments may be unreadable.

Fix confirmed defects through the appropriate CLS, Skill or figure source. Avoid unnecessary redesign.


## Discovery provenance

Asked by the operator session at about 2026-12-01T14:54:25Z (one multiple-choice question: "which of them did you two find yourselves, as opposed to with AI assistance?"). The students' answer, verbatim:

> **All by students** – "All 18 groups were found by the students themselves; AI at most helped phrase them. All confirmed items may become student incidents."

Recorded provenance: H01–H18 were discovered by the students; AI assistance was limited, at most, to phrasing. Confirmed items may therefore become student incidents (G12).

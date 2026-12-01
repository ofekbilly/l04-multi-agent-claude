# Milestone 12: alternatives, work plan and risks (chapter wave 3: ch5–ch7)

- **Prompt:** [45](../prompts/45-milestone12-chapters-5-7.md), under deadline and token constraints.
- **Board:** B009, 22/22. The operator requested 13 tasks; the director added 9 rework and
  verification tasks.
- **Agent log:**
  [`agent-communication/19`](../prompts/agent-communication/19-academic-team-B009.md),
  42 messages and 106 commands.
- **Intermediate PDF:**
  [`report/intermediate/Project-Sentinel-M12-intermediate.pdf`](../report/intermediate/Project-Sentinel-M12-intermediate.pdf),
  53 pages, CLS v0.12. This is not the final report.

## 1. How the wave was run
- **Single source of numbers.** The writer recorded the criteria, weights (fixed and dated before
  scoring), scores, WBS, RACI and risk register in `report/research/m12-design-data.md`. The
  publisher encoded them in `figures/src/sentinel_plan.py`, with assertions for Σw = 1, the
  weighted totals, the one-at-a-time sensitivity thresholds, the CPM critical path and R = P × I.
  Text, tables and figures all cite these computed values.
- **Token economy.**
  - One board with lazy notification: each worker was sent `BOARD-OPEN` only when its tasks
    became claimable.
  - File references instead of pasted content.
  - Only one build of `main` at a time.
  - No committee rounds, mesh checks or infrastructure tests.

## 2. Results
| Chapter | Pages (PDF) | Content |
|---|---|---|
| ch5 Alternatives, architecture, innovation | 8 (33–40) | Classical ML with a human gate (A+G), single-LLM copilot (B), multi-agent with red team (C), and multi-agent without red team (C0, a control added after review). Matrix Table 5.2, Figure 5.1 scores, Table 5.3 and Figure 5.2 sensitivity, Figure 5.3 architecture (numerical forecaster separate from LLM reasoning, human approval gate, security boundary), Figure 5.4 data flow, use case, contribution and limits |
| ch6 Work plan | 5 (41–45) | WBS of 5 work packages (Table 6.1, Figure 6.1); RACI with Student A, Student B and the supervisor as approver (Table 6.2, labelled proposed); milestones (Table 6.3); CPM and Gantt (Figure 6.2); acceptance tied to O1–O6 |
| ch7 Risks | 4 (46–49) | 18 risks on 1–5 scales (Table 7.1), heat matrix before and after mitigation (Figure 7.1), mitigation and contingency for every R ≥ 12 (Table 7.2) |
| ch8 and front matter | ch8: 1 (50) | **Early M13 draft, not yet QA-checked:** summary and three actions; executive summary with keywords; abbreviations |

**Computed headline numbers** (design judgements, labelled ILLUSTRATIVE):
- **Weighted totals:** C 3.70, C0 3.60, A+G 3.40, B 2.90.
- **Sensitivity:** first place moves to C0 if the weight of K3 or K4 falls below 0.056, or the
  weight of K6 or K7 rises above 0.182. This is close to the chosen weights and is stated in ch5
  as a limitation, not hidden.
- **Schedule:** 14 semester weeks plus 4 pre-semester weeks (T1.0), with one reserve week on
  the critical path.
- **Risks:** top R = 20 (AI-02); 11 of 18 risks are critical before mitigation and 3 after
  (AI-02, HUM-10, PRT-15, each at residual R = 12).

**Operator verification.** An independent recomputation, outside the module's own assertions,
matched every total, every interior sensitivity tie, the CPM forward and backward pass, and all
18 R and residual-R values.

## 3. QA
- **Findings F-078 to F-089, all verified.** F-078 was blocking, a table outside the fixer's
  scope, rewritten by the writer. Red-team review RT-B009-R1 was **NOT ACCEPTED**; its points
  became F-082 to F-088, which led to a data rework and recomputation. F-089 replaced a
  "C−" label with C0.
- **p.23 foot gap (F-077 follow-up):** closed as not a defect.
- **M11 `TO-VERIFY` items:** handled in K1 (verified, qualified as assumptions, or removed).
  Three markers remain, each on an explicit assumption: one in ch5, two in ch7.
- **Gates on `main`:** G2, G3 and G4 PASS. G11 (partial) PASS for BOOK p.34 items 4, 5, 6 and 7.
- **Over budget:** ch6 and ch7 run 1 and 2 pages over plan. The director accepted this because
  of the 18 risks with residual bases.

## 4. Open for M13
- QA of ch8, the executive summary, the keywords and the abbreviations (BOOK p.34 item 1).
- Table 6.1 starts about a quarter page down on PDF p.42 (cosmetic).
- Close or qualify the remaining `TO-VERIFY` markers.
- Title-page author names stay `TO-FILL`, a student decision.
- Full `qa-super` round and gates G7, G8, G11 and G12.

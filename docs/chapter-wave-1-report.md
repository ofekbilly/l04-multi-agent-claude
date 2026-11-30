# Milestone 10: research foundation and chapter wave 1 (ch1, ch2)

- **Prompt:** [42](../prompts/42-milestone10-research-chapters-1-2.md).
- **Board:** B007 (12/12).
- **Agent log:**
  [`agent-communication/17`](../prompts/agent-communication/17-academic-team-B007.md),
  31 messages and 72 commands.
- **Intermediate PDF:**
  [`report/intermediate/Project-Sentinel-M10-intermediate.pdf`](../report/intermediate/Project-Sentinel-M10-intermediate.pdf),
  23 pages. This is not the final report.

## 1. Setup (operator)
- **Research permissions.** `WebSearch` and `WebFetch` were added to the local, git-ignored rules
  of `writer` and `detector`, and `report/research/**` to the writer's write scope. A probe showed
  that running sessions pick up the permission change at once.
- **Role-file check.** In the probe, the writer **refused** to write outside the scope stated in
  its role file until `team/writer/CLAUDE.md` was updated. The role file, not the permission
  setting, is its authority.
- **Source register.** The `report-writer` Skill gained a section on the source-verification
  register: the three steps from BOOK §17.3, the access level actually read, and the flagship
  criteria from BOOK §5.2.

## 2. Board B007 (three parallel streams, then QA)
| Stream | Tasks | Outcome |
|---|---|---|
| Carried M9 items | C1 fixer, Z1 detector | F-037 diagram colours, F-038 code continuation indent (CLS v0.5), root-cause sections for F-035 and F-036 from the recorded evidence, and UTC labels corrected in rows F-035 to F-038 (originals kept) |
| Research | S1 writer | **19 sources considered, 14 verified** (register `report/research/sources.md`; IEEE entries in `references.bib`) and **5 rejected** with reasons, including the template's own PMBOK entry, which failed the check and stays `TO-VERIFY` |
| Figures | P1 publisher | `sentinel_assumptions.py` (single source of the SYNTHETIC values), Figure 1.1 concept diagram (TikZ), Figure 2.1 reactive-versus-proactive timeline (TikZ), Figure 2.2 lead-time gap (Python, SYNTHETIC), and the figure note `figures/FIGURES-ch1-ch2.md` |
| Chapters | W1, W2 writer | ch1 Introduction, about 3.2 pages; ch2 Problem and objectives, about 3.7 pages, with the objectives table (Table 2.1) and the requirements table (Table 2.2) |
| QA | D1, R1, T1, F1, V1, G1 | Detector findings F-039 to F-045; red team "NOT ACCEPTED" (2 blocking, 6 major); triage F-046 to F-054; one fix round (CLS v0.6); all verified; gates passed |

**Interruption:** a second Claude usage limit stopped the writer during W2 (claimed 19:24 UTC).
After the reset, the director recovered W2 at 23:21 UTC, and the writer continued its saved draft
and completed it at 23:22. No task ran twice.

## 3. Research
| Area | Verified sources (keys in `references.bib`) |
|---|---|
| Project risk and failure | Flyvbjerg 2014 (megaprojects), Flyvbjerg 2006 (reference class forecasting) |
| Early-warning indicators | Williams, Klakegg, Walker, Andersen, Magnussen 2012 |
| Earned Value Management | Vanhoucke and Vandevoorde 2007 |
| AI in organisational decisions | Shrestha, Ben-Menahem, von Krogh 2019 |
| LLM multi-agent systems | Guo et al. 2024 (IJCAI survey); Wu et al. 2023 (AutoGen, preprint, flagged as not peer-reviewed); Park et al. 2023 (generative agents) |
| Debate and red teaming | Du et al. 2024 (ICML, multiagent debate); Perez et al. 2022 (EMNLP, red teaming) |
| Human oversight and governance | Parasuraman, Sheridan, Wickens 2000; Shneiderman 2020; NIST AI RMF 1.0 (2023); ISO/IEC 42001:2023 |

**Honesty notes:**
- Every source was read at **abstract level only**, and the register says so. No full-text
  claims are made.
- 13 of the 14 verified sources are cited in ch1 and ch2.
- **Gap:** no verified source yet covers predictive analytics in project management. This is
  needed for ch3.

**Flagship candidate:** **Du et al. 2024**, *Improving Factuality and Reasoning in Language Models
through Multiagent Debate* (ICML). It is accepted on condition that the open-access full text is
read before ch3 analyses it. The problem-side anchor is Williams et al. 2012.

## 4. What the independent reviewers caught
- **Red team, blocking points (rated major in triage):**
  - The PRD claimed that failure signals are "often" detected only after a breach, with no
    source (F-046).
  - The PRD verified objectives O1–O3 by a backtest on the same synthetic portfolio that
    defined them, which is circular (F-047).

  The director decided both, and the operator updated the PRD to **v1.2**:
  - late detection is now a hedged design premise;
  - O1–O3 are to be validated on anonymised historical project data;
  - synthetic data is used for illustration and a method dry run only.
- **Detector:** BiDi, caption, table and consistency defects (F-039 to F-045), including a Hebrew
  prefix-maqaf defect (F-042), all fixed through the CLS or the writer Skill and verified.
- **Director:** checked the 8 palette hex values in the CLS and in `sentinel_style.py` itself.

## 5. Gates (`report/qa/gates.md`, target main, ch1–ch2, CLS v0.6)
| Gate | Result |
|---|---|
| G2 build | **PASS**: 23 pages, 0 errors, 0 undefined references, 0 missing glyphs, 0 overfull boxes, biber clean, exit 0 |
| G3 BiDi | **PASS** |
| G4 figures | **PASS**: 3 figures, each with a caption, a reference and an explaining sentence; regenerated from source; no external images |
| BOOK p.34, items applicable to ch1–ch2 | Items 2, 6 and 7 **yes**. Items 4 and 5 apply to ch5/ch7. Items 1 and 3 were not assessed (summary and keywords, and the flagship analysis, are not written yet) |

**Operator check:** the operator built `main` independently (23 pages, `RESULT: CLEAN`) and
inspected the ch1 and ch2 pages. The prose is formal Hebrew in the third person, with marked
English terms and inline IEEE citations. The tables have their captions above, and the figures
are original and substantive.

## 6. Carried to milestone 11 (none blocking)
| ID | Severity | Item |
|---|---|---|
| F-055 | major | The supporting-text column of `research/sources.md` needs a writer backfill (the Skill rule now exists) |
| F-056 | minor | Limitation sources (automation bias, failure modes of debate) are needed before ch3 |
| F-057 | minor | ch1 line 24: a conclusion goes beyond the Flyvbjerg 2006 abstract (a ONE-PLACE fix) |
| F-058 | minor | A letter-spaced DOI in bibliography entry 2 (CLS v0.6 side effect) |
| - | process | Several register timestamps labelled UTC were estimates, 14–50 minutes off. Only F-035 to F-038 were corrected; the rest are left as recorded |

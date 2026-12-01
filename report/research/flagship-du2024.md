# Flagship paper analysis: Du et al. 2024 [S-09, `du2024debate`]

Written by `writer`, board B008 task S1, 2026-12-01. Source read: the **full text**, PMLR PDF
`raw.githubusercontent.com/mlresearch/v235/main/assets/du24e/du24e.pdf`, linked from
proceedings.mlr.press/v235/du24e.html. It has 31 pages: the main paper on pp. 1-9, references on pp. 10-11, and
appendix A from p. 12. Page numbers below are the printed page numbers. All numbers are copied as reported. The
plus-minus values are reported without a stated definition in the text read, so they are copied as given and not
interpreted.

**Citation.** Y. Du, S. Li, A. Torralba, J. B. Tenenbaum, I. Mordatch. "Improving Factuality and Reasoning in
Language Models through Multiagent Debate". Proc. 41st ICML, PMLR 235, 11733-11763, 2024. Affiliations: MIT
and Google DeepMind [p. 1].

## 1. Research question
The paper asks whether several instances of a language model that propose answers and debate them over several
rounds give more accurate reasoning and fewer false facts than one instance [Introduction, p. 1]. The experiments
answer three questions [s.3, p. 4]: "[1] To what extent does multiagent debate improve reasoning? [2] To what
extent does multiagent debate improve factual validity? [3] What design choices enable multiagent debate to
improve language generation performance?"

## 2. Method [s.2, pp. 2-4]
- Several copies of one language model each answer the query on their own.
- In each debate round, every agent receives the answers of all the other agents, concatenated, with a
  consensus prompt [Figure 3], and writes an updated answer. The round is repeated.
- Only black-box access to the model is needed; no likelihoods or gradients [p. 2].
- The method is combined with zero-shot chain of thought in the evaluations [s.2.1, p. 4].
- **Consensus** [s.2.2, p. 4]: "debate can be seen as a multiagent game, where convergence is not guaranteed."
  Empirically the models converged. The authors observed that agents were "relatively agreeable", perhaps as a
  result of instruction tuning or RLHF. "In cases of disagreement, we took the majority answer across agents at
  the end of debate."
- Debate length is controlled by the prompt: a short prompt gives faster consensus, a long prompt gives slower
  consensus but a better final answer [Figure 3, Figure 10, p. 7; A.1, p. 12].

## 3. Experimental design [s.3, pp. 4-6; A.2-A.3, pp. 13-14]
- **Main model:** chatGPT-3.5, `gpt-3.5-turbo-0301` [A.2, p. 13]. Additional results with GPT-4 [Table A1] and
  Llama 7B / chat-Llama 2 7B [Table A5], and a chatGPT-Bard debate on 20 GSM8K problems [p. 7].
- **Default setting:** 3 agents and 2 rounds of debate, "due to computational expense" [p. 5].
- **Baselines** [p. 4-5; A.3]: single agent; single agent with one round of self-reflection; multiagent majority
  vote over 6 agents, chosen to match the cost of 3 agents with 2 rounds of debate.
- **Same prompts and model** for the baselines and the method [p. 5]. Zero-shot by default; few-shot results in A.1.
- **Sample sizes** [A.2, pp. 13-14]: 100 arithmetic tasks, 100 GSM8K problems, 300 chess games, 100 MMLU
  questions, 100 chess validity tasks. Biographies: 524 computer scientists [p. 5].
- **Biography scoring** uses a chatGPT critic against ground-truth facts taken from Wikipedia. In a human check
  of 100 judgements, the critic was correct in 93 [A.2, p. 13].

## 4. Tasks
| Group | Task | Metric | Source |
|---|---|---|---|
| Reasoning | Arithmetic: six two-digit numbers with +, x, - | accuracy | s.3.1, p. 4 |
| Reasoning | GSM8K grade-school math | accuracy | s.3.1, p. 4 |
| Reasoning | Chess: best next move after 14 moves of a grandmaster game | Stockfish pawn score | s.3.1, p. 4 |
| Factuality | Biographies of computer scientists [new benchmark] | share of facts judged consistent | s.3.2, p. 5 |
| Factuality | MMLU | accuracy | s.3.2, p. 5 |
| Factuality | Chess move validity [BIG-Bench] | validity | s.3.2, pp. 5-6 |

## 5. Main results, as reported
**Table 1, reasoning [p. 5]; 3 agents, 2 rounds:**

| Method | Arithmetic % | GSM8K % | Chess [pawn score] |
|---|---|---|---|
| Single agent | 67.0 ± 4.7 | 77.0 ± 4.2 | 91.4 ± 10.6 |
| Single agent, reflection | 72.1 ± 4.5 | 75.0 ± 4.3 | 102.1 ± 11.9 |
| Multiagent, majority | 75.0 ± 3.9 | 81.0 ± 3.9 | 105.2 ± 5.9 |
| Multiagent, debate | 81.8 ± 2.3 | 85.0 ± 3.5 | 122.9 ± 7.6 |

**Table 2, factuality [p. 6]:**

| Method | Biographies | MMLU | Chess move validity |
|---|---|---|---|
| Single agent | 66.0 ± 2.2 | 63.9 ± 4.8 | 29.3 ± 2.6 |
| Single agent, reflection | 68.3 ± 2.9 | 57.7 ± 5.0 | 38.8 ± 2.9 |
| Multiagent, majority | - [no majority vote possible] | 67.0 ± 4.7 | 36.0 ± 2.8 |
| Multiagent, debate | 73.8 ± 2.3 | 71.1 ± 4.6 | 45.2 ± 2.9 |

The Biographies debate value, 73.8 ± 2.3, is misaligned in the extracted layout of Table 2. It is confirmed by
Table A3 [p. 14].

**Other reported results:**
- Reflection "led to poor performance in the factuality setting" [s.3.2, p. 6]; on MMLU it is below the single
  agent [57.7 vs 63.9].
- More agents and more rounds raise arithmetic performance monotonically [Figure 9, s.3.3, p. 6].
- Per-token perplexity falls from 0.280 in round 1 to 0.203 in round 4. The authors read this as rising
  confidence [s.3.3, p. 6; Figure A2].
- Different personas per agent raise MMLU from 71.1 to 74.2 [p. 7].
- All agents can start wrong and still converge on the correct answer: "we find many cases where all the models
  initially make incorrect predictions, but then arrive at the correct answer" [p. 2]; also "we find cases in which
  all models initially give an incorrect response, yet the result of debate still obtains" the correct answer [p. 5].
- chatGPT and Bard on 20 GSM8K problems: Bard solved 11, chatGPT 14, and joint debate 17 [p. 7].
- GPT-4, Table A1 [p. 14]: MMLU 82.0 single vs 88.0 debate; MATH 47.0 single vs 56.0 debate.
- Few-shot GSM8K [A.1, p. 12]: 81.0 single, 78.0 reflection, 84.0 majority, 89.0 debate.
- 10 agents and 2 rounds of debate vs a 50-agent majority vote, Table A4 [p. 14]: arithmetic 96.0 vs 92.0, GSM8K
  89.0 vs 85.0, MMLU 71.0 vs 67.0.
- Consensus at the end of debate [A.1, p. 12]: 89.3 arithmetic, 88.6 GSM8K, 89.2 MMLU, 96.0 chess validity.
- Agents passing only final answers instead of answers with reasoning do worse, Table A7 [p. 14]: arithmetic
  77.5 vs 81.8.
- The authors' own debate outperforms the affirmative-negative-moderator debate of Liang et al. 2023, Table A6
  [p. 14]: arithmetic 81.8 vs 51.5.
- **Cost**, Table A9 [p. 15]: the average number of generated tokens per query is several times the single-agent
  figure. For example, arithmetic is 95.6 single vs 548.1 debate, and MMLU is 91.7 vs 527.7.

## 6. Limitations stated by the authors
- **Cost:** "our approach is more expensive as it requires both multiple agents and a debate procedure" [s.5,
  p. 9; also p. 2].
- **Long context:** "as debates got longer, current language models struggled to fully process the context"
  [s.5, p. 9].
- **Convergence on a wrong answer:** "Debate always causes agents to change opinion and converge to one fact
  [which is not necessarily correct]" [Figure 8 caption, p. 6]. Also: "sometimes answers would converge to the
  incorrect value" [A.1, p. 13].
- **No guaranteed convergence:** "convergence is not guaranteed" [s.2.2, p. 4].
- **Agreeableness:** agents were "relatively agreeable", possibly from instruction tuning or RLHF [s.2.2, p. 4].
  "RLHF significantly improves consensus in multiagent debate" [A.1, p. 13]. Prompts that push agents to adapt
  to the others improve consensus "at the expense of worse performance" [A.1, p. 12].
- **Confident facts resist change:** on facts the model was confident in, "it was very difficult to convince an
  agent to change their opinion" [s.3.2, p. 6].
- **Evaluation scale:** most results use 100 problems per task and 3 agents with 2 rounds, chosen for cost
  [p. 5; A.2].

## 7. Critical assessment for ch3 [writer's reading; for the chapter, not a source claim]
- **Settings tested:** benchmark tasks with a known correct answer [math, chess, MMLU, biographies]. Project-risk
  recommendations have no ground truth at decision time. Any transfer to Sentinel is a hypothesis
  [report-writer Skill, Transfer limit].
- **The design differs from Sentinel's red team:** Du et al. use symmetric peers that converge to a common
  answer. Sentinel's red team is an adversarial reviewer of one recommendation. Liang et al. 2023 is closer to
  that design, and in Table A6 it scored lower. This is a reason to state H3 carefully.
- **Contrary evidence:** S-22 [Smit et al. 2024] reports that debate in its current form does not reliably beat
  self-consistency or ensembling. The convergence-to-wrong-answer and agreeableness limits above bear on the
  human gate too. Together with S-20 and S-21, a human may over-trust a recommendation that has "survived"
  review.
- **Strengths:** a peer-reviewed top venue; the same prompts and model for every method; a cost-matched majority
  baseline; replication across GSM8K splits [Table A2], prompt paraphrases [Table A3] and several models.
- **Weaknesses:** small samples per task; an LLM critic scores the biographies [93 of 100 correct in a human
  check]; one main model version; the dispersion measure is not defined in the text read.

## 8. Choice retained
S-09 stays the flagship [see sources.md, Flagship paper; Director decision, gates.md wave 2 triage]. Against the
three BOOK s.5.2 criteria: a high-ranked peer-reviewed venue [ICML]; problem proximity **partial**, because
Sentinel's review mechanism draws **inspiration** from the debate procedure but differs in structure [symmetric
peers that converge against one adversarial reviewer, see s.7], and the tasks are not project risk; replicability
partial, see s.9. S-22 is the critical counterweight.

## 9. Replicability caveats, checked against the full text [B008 W5, 2026-12-01, F-070]
- **Code link:** appendix A, p. 12: "An anonymous repo with the code of the paper can be found in
  https://anonymous.4open.science/r/llm_multiagent_debate_anonymous-BE27/README.md". It is a review-time
  anonymous repository, not a permanent archive. Checked 2026-12-01 [B009 K1]: the repository API returns HTTP 410 with "repository_expired", so the link no longer resolves. Stated in ch3 l.247.
- **Table 1 against the appendix tables:** the same configuration is reported with different values.
  - Multiagent majority, arithmetic: 75.0 +- 3.9 in Table 1 [p. 5] and in Table A8, but 74.0 +- 4.3 in Table A3 [p. 14].
  - Multiagent debate, GSM8K: 85.0 +- 3.5 in Table 1 and Table A7, but 84.0 +- 2.1 in Tables A6 and A8 [p. 14].
  - Single agent with reflection, arithmetic: 72.1 +- 4.5 in Table 1, but 72.1 +- 2.4 in Table A8.
  The paper does not explain the differences. The text-extracted layout of Table A3 is misaligned, so the A3 value
  was read from its column position. Checked 2026-12-01 against the p. 14 page image [B009 K1]: Table A3, row Multiagent [Majority], Biographies is a dash and Arithmetic is 74.0 +- 4.3. Verified.

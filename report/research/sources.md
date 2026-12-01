# Source-verification register (Project Sentinel)

Maintained by `writer` under the Research section of the `report-writer` Skill. Created for board B007, task S1,
on 2026-11-30. Every source considered is listed here. Only `verified` rows are in `references.bib` with a
`verified:` note.

**How the checks were done.** Pages were opened with WebFetch, from the writer session and its web-fetch
helpers. Many publisher landing pages (SAGE, Elsevier/ScienceDirect, Taylor & Francis, ACM, IEEE Xplore, PMI,
EUR-Lex) refuse automated access with 403 or an empty 202. In those cases Step 1 and Step 2 rely on the DOI
registry record, which is the authoritative record for the DOI:
- Crossref: `https://api.crossref.org/works/<DOI>`
- OpenAlex: `https://api.openalex.org/works/https://doi.org/<DOI>`
- Semantic Scholar: `https://api.semanticscholar.org/graph/v1/paper/DOI:<DOI>`

Step 3 records only what was really read. In M10 that was never a full text, except the NIST title pages. In M11
the full text of S-09 was read.

**Columns.** Columns follow the Skill. Step 1 means the exact title was found. Step 2 means the authors, year
and identifier match. Step 3 means the abstract or summary was read.

## Register

| ID | Key | Type | Title, authors, year, venue | Identifier | Step 1 | Step 2 | Step 3 | Relevance | Supporting text | Status |
|---|---|---|---|---|---|---|---|---|---|---|
| S-01 | flyvbjerg2014megaprojects | peer-reviewed article | "What You Should Know About Megaprojects and Why: An Overview"; B. Flyvbjerg; 2014; Project Management Journal 45(2), 6-19 | DOI 10.1002/pmj.21409 (resolves via doi.org to SAGE; the landing page was not readable [403]) | api.crossref.org record for the DOI | yes | abstract [Crossref] | ch1/ch3: scale of cost and schedule overruns in large projects, and their causes | ch1 l.14-16 [6-9 trillion, 8 pct of GDP]: "total global megaproject spending is assessed, at US$6 to US$9 trillion annually, or 8% of the total global gross domestic product". ch1 l.16-17 [iron law]: "the iron law of megaprojects is laid out and documented: Over budget, over time, over and over again." | verified  |
| S-02 | flyvbjerg2006nobel | peer-reviewed article | "From Nobel Prize to Project Management: Getting Risks Right"; B. Flyvbjerg; 2006; Project Management Journal 37(3), 5-15 | DOI 10.1177/875697280603700302 (resolves to SAGE; 403) | api.crossref.org record | yes | abstract [Crossref, Semantic Scholar] | ch3: inaccurate forecasts as a major source of project risk; reference class forecasting | ch1 l.21: "A major source of risk in project management is inaccurate forecasts of project costs, demand, and other impacts." ch1 l.22: "it explains inaccuracy in terms of optimism bias and strategic misrepresentation." ch1 l.22-23 [RCF]: "achieves accuracy by basing forecasts on actual performance in a reference class of comparable projects". ch1 l.24: no longer a cited claim. Since F-057 [verified 2026-12-01, B008 C1] the sentence is labelled as the report's own assumption, which the source does not state, so it needs no supporting sentence. ch3 s.3.2.2 reuses l.21-23 support only | verified  |
| S-03 | williams2012earlywarning | peer-reviewed article | "Identifying and Acting on Early Warning Signs in Complex Projects"; T. Williams, O. J. Klakegg, D. H. T. Walker, B. Andersen, O. M. Magnussen; 2012; Project Management Journal 43(2), 37-53 | DOI 10.1002/pmj.21259 (resolves to SAGE; 403) | api.crossref.org record | yes | abstract [Crossref] | ch1/ch2/ch3: identification of early warning signs in projects and acting on them; the core of the late-detection problem [claims beyond the abstract need the full text] | ch1 l.89-90, ch2 l.18-19: "Project professionals are not good at detecting or acting on EWS. Barriers that lead to this are identified." ch1 l.90-92, ch2 l.19-20: "Project assessments, typically part of gateways, are useful in identifying EWS connected to the formalities of the project. As complexity increases, assessments have more limited use, and the project is increasingly dependent on detecting EWS by informal gut feeling. Thus, knowledge, experience, and communication skills are increasingly important" | verified  |
| S-04 | - | peer-reviewed article | "Prediction of project outcome ..." [subtitle not confirmed]; W. Lipke, O. Zwikael, K. Henderson, F. Anbari; IJPM 27(4), 400-407; Crossref gives 2009, OpenAlex gives 2008 | DOI 10.1016/j.ijproman.2008.02.009 (Elsevier; 403 / redirect stub) | Crossref and OpenAlex give the short title only | partly: authors and volume match; full title and year disagree between records | none: no abstract accessible [Crossref, OpenAlex, Semantic Scholar, ScienceDirect all failed] | would support EVM/ES statistical forecasting in ch3 | - [not cited] | rejected: title and abstract not verifiable; re-check with library access  |
| S-05 | vanhoucke2007evm | peer-reviewed article | "A simulation and evaluation of earned value metrics to forecast the project duration"; M. Vanhoucke, S. Vandevoorde; 2007; Journal of the Operational Research Society 58(10), 1361-1374 | DOI 10.1057/palgrave.jors.2602296 (resolves to Taylor & Francis; 403) | api.crossref.org record | yes [Crossref and OpenAlex agree on 2007; Semantic Scholar's 2005 treated as an error] | abstract [OpenAlex] | ch3: EVM gives reliable cost estimates but often fails to predict total duration; a limit Sentinel addresses | ch1 l.43-44, ch2 l.20-22: "Although EV systems have been proven to provide reliable estimates for the follow-up of cost performance within our project assumptions, they often fail to predict the total duration of the project." Stated as background of the study, so the text uses מציינים, not מצא [F-049] | verified  |
| S-06 | - | peer-reviewed article | "A comparative study of Artificial Intelligence methods for project duration forecasting"; M. Wauters, M. Vanhoucke; Expert Systems with Applications 46, 249-261; 2016 [Crossref] or 2015 online [OpenAlex] | DOI 10.1016/j.eswa.2015.10.008 (Elsevier; 403) | Crossref record | yes | none: only a Semantic Scholar machine TLDR; the abstract was not accessible | would support AI/ML forecasting of project duration in ch3 | - [not cited] | rejected: abstract not read; strong candidate for re-check with library access  |
| S-07 | guo2024llmmas | peer-reviewed article [conference, survey track] | "Large Language Model Based Multi-agents: A Survey of Progress and Challenges"; T. Guo, X. Chen, Y. Wang, R. Chang, S. Pei, N. V. Chawla, O. Wiest, X. Zhang; 2024; Proc. IJCAI-24, 8048-8057 | DOI 10.24963/ijcai.2024/890 (resolves to ijcai.org/proceedings/2024/890, read) | ijcai.org proceedings page | yes | abstract [publisher page] | ch3/ch5: state of LLM multi-agent systems: profiling, communication, open challenges | ch1 l.29-31: "an in-depth discussion on the essential aspects and challenges of LLM-based multi-agent systems ... the domains and settings where LLM-MA systems operate or simulate; the profiling and communication methods of these agents" | verified  |
| S-08 | wu2023autogen | preprint [not peer-reviewed] | "AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversation"; Q. Wu, G. Bansal, J. Zhang, Y. Wu, B. Li, E. Zhu, L. Jiang, X. Zhang, S. Zhang, J. Liu, A. H. Awadallah, R. W. White, D. Burger, C. Wang; 2023; arXiv | arXiv 2308.08155 v2, DOI 10.48550/arXiv.2308.08155 (arxiv.org/abs page read) | arxiv.org abstract page | yes | abstract [arXiv] | ch5: example framework of conversable agents mixing LLMs, tools and human input; cite as a preprint only | ch1 l.31-32: "AutoGen agents are customizable, conversable, and can operate in various modes that employ combinations of LLMs, human inputs, and tools." Preprint label in the text | verified [preprint]  |
| S-09 | du2024debate | peer-reviewed article [conference] | "Improving Factuality and Reasoning in Language Models through Multiagent Debate"; Y. Du, S. Li, A. Torralba, J. B. Tenenbaum, I. Mordatch; 2024; Proc. ICML 2024, PMLR 235, 11733-11763 | proceedings.mlr.press/v235/du24e.html (read); arXiv 2305.14325 | PMLR proceedings page | yes | full text [PMLR PDF linked from the proceedings page, 31 pages incl. appendix, read 2026-12-01, M11 S1; analysis in flagship-du2024.md] | ch3/ch5: several LLM instances that debate improve factuality and reasoning; supports hypothesis H3, the red-team challenge | ch1 l.63-64: "multiple language model instances propose and debate their individual responses and reasoning processes over multiple rounds to arrive at a common final answer. Our findings indicate that this approach significantly enhances mathematical and strategic reasoning ... improves the factual validity of generated content". Full text read 2026-12-01: see flagship-du2024.md for section-level support | verified  |
| S-10 | park2023generative | peer-reviewed article [conference] | "Generative Agents: Interactive Simulacra of Human Behavior"; J. S. Park, J. O'Brien, C. J. Cai, M. R. Morris, P. Liang, M. S. Bernstein; 2023; Proc. UIST '23, 1-22 | DOI 10.1145/3586183.3606763 (resolves to ACM DL; 403) | api.crossref.org record | yes | abstract [Semantic Scholar] | ch3: LLM agent architecture with memory, reflection and planning | cited in ch3 [and ch4 for S-20, S-23]; line entries in the F-062 table below. Abstract: "an architecture that extends a large language model to store a complete record of the agent's experiences ..., synthesize those memories over time into higher-level reflections, and retrieve them dynamically to plan behavior" | verified  |
| S-11 | perez2022redteaming | peer-reviewed article [conference] | "Red Teaming Language Models with Language Models"; E. Perez, S. Huang, F. Song, T. Cai, R. Ring, J. Aslanides, A. Glaese, N. McAleese, G. Irving; 2022; Proc. EMNLP 2022, 3419-3448 | DOI 10.18653/v1/2022.emnlp-main.225 (resolves to aclanthology.org, read) | ACL Anthology page | yes | abstract [publisher page] | ch3/ch5: an LM used to find failures of another LM; basis for the red-team agent | ch1 l.65-66: "we automatically find cases where a target LM behaves in a harmful way, by generating test cases [red teaming] using another LM" and "for finding and fixing diverse, undesirable LM behaviors before impacting users" | verified  |
| S-12 | shrestha2019orgdecision | peer-reviewed article | "Organizational Decision-Making Structures in the Age of Artificial Intelligence"; Y. R. Shrestha, S. M. Ben-Menahem, G. von Krogh; 2019; California Management Review 61(4), 66-83 | DOI 10.1177/0008125619862257 (resolves to SAGE; 403) | api.crossref.org record | yes | abstract [Crossref] | ch2/ch3: full delegation vs hybrid vs aggregated human-AI decisions; Sentinel uses a sequential hybrid with a human gate | ch1 l.26-28: "three structural categories ...: full human to AI delegation; hybrid human-to-AI and AI-to-human sequential decision making; and aggregated human-AI decision making" | verified  |
| S-13 | nist2023airmf | institutional report / standard | "Artificial Intelligence Risk Management Framework (AI RMF 1.0)"; National Institute of Standards and Technology; January 2023; NIST AI 100-1 | DOI 10.6028/NIST.AI.100-1 (resolves to nvlpubs.nist.gov PDF; PDF title pages read) | NIST PDF cover and title page, and the Crossref record | yes | abstract [Crossref] plus the title pages; body not read | ch3/ch6: voluntary framework for managing AI risk; governance of Sentinel | ch1 l.71-72: "to offer a resource to the organizations designing, developing, deploying, or using AI systems to help manage the many risks of AI" and "The Framework is intended to be voluntary" | verified  |
| S-14 | iso2023iso42001 | standard | "ISO/IEC 42001:2023 Information technology - Artificial intelligence - Management system"; ISO/IEC JTC 1/SC 42; edition 1.0; 2023-12-18 | ISO/IEC 42001:2023 (webstore.iec.ch/en/publication/90574, read; iso.org 403) | IEC webstore page | yes | summary page [abstract on the webstore]; full text paywalled | ch3/ch6: requirements for an organisational AI management system | ch1 l.72-73: "This document specifies the requirements and provides guidance for establishing, implementing, maintaining and continually improving an AI ... management system within the context of an organization." [IEC webstore summary] | verified  |
| S-15 | parasuraman2000automation | peer-reviewed article | "A model for types and levels of human interaction with automation"; R. Parasuraman, T. B. Sheridan, C. D. Wickens; 2000; IEEE Trans. Systems, Man, and Cybernetics - Part A 30(3), 286-297 | DOI 10.1109/3468.844354 (resolves to IEEE Xplore; empty 202) | api.crossref.org record | yes | abstract [OpenAlex] | ch3/ch5: four automation function types and levels; positions Sentinel as decision support with human action selection | ch1 l.67-69: "automation can be applied to four broad classes of functions: 1] information acquisition; 2] information analysis; 3] decision and action selection; and 4] action implementation. Within each of these types, automation can be applied across a continuum of levels ... from fully manual to fully automatic." | verified  |
| S-16 | shneiderman2020hcai | peer-reviewed article | "Human-Centered Artificial Intelligence: Reliable, Safe & Trustworthy"; B. Shneiderman; 2020; Int. J. Human-Computer Interaction 36(6), 495-504 | DOI 10.1080/10447318.2020.1741118 (resolves to Taylor & Francis; 403) | api.crossref.org record | yes | abstract [OpenAlex] | ch3/ch5: high automation together with high human control; supports hypothesis H4, the human gate | ch1 l.69-70: "Well-designed technologies that offer high levels of human control and high levels of computer automation can increase human performance". Stated as the author's framework claim, so the text uses טוען | verified  |
| S-17 | - | regulation | Regulation [EU] 2024/1689, the Artificial Intelligence Act | CELEX 32024R1689 | not found on an official page [EUR-Lex returned empty 202]; the Article 14 "Human Oversight" text was seen only on the third-party mirror artificialintelligenceact.eu | no: official title, adoption date and OJ date not confirmed | Article 14 text from the mirror only | would support the human-oversight requirement in ch6 | - [not cited] | rejected: not verified on an official source; re-check on EUR-Lex in a browser  |
| S-18 | - [existing entry pmi2021pmbok left as TO-VERIFY] | book / standard | "A Guide to the Project Management Body of Knowledge [PMBOK Guide] - Seventh Edition and The Standard for Project Management"; Project Management Institute; 2021 | ISBN 978-1-62825-664-2 [Open Library record read; pmi.org 403] | Open Library catalogue only, not the publisher | partly: ISBN, publisher and year match the catalogue | none: no description accessible | ch1/ch3: standard terminology for risk and performance domains | - [not cited] | rejected for now: publisher page and summary not read  |
| S-19 | - | institutional report | PMI Pulse of the Profession 2021 [report "Beyond Agility"]; Project Management Institute; March 2021 | none; pmi.org and businesswire.com pages returned 403; a pmi.org PDF URL returned an unrelated image file | only a web-search snippet, which is not acceptable | no | none | would quantify the industry gap in ch1 [PRD s.2] | - [not cited] | rejected: no primary page readable; per PRD s.2 the gap stays qualitative in an assumption box  |
| S-20 | parasuraman2010complacency | peer-reviewed article [review] | "Complacency and Bias in Human Use of Automation: An Attentional Integration"; R. Parasuraman, D. H. Manzey; 2010; Human Factors 52[3], 381-410 | DOI 10.1177/0018720810376055 [resolves to SAGE; landing page not opened] | api.crossref.org record for the DOI | yes [Crossref and OpenAlex agree] | abstract [Crossref and OpenAlex, structured abstract] | ch3 critical review, ch7 risks: limit of the human gate; automation bias and complacency at the approval step [F-056] | cited in ch3 [and ch4 for S-20, S-23]; line entries in the F-062 table below. Abstract: "Automation bias results in making both omission and commission errors when decision aids are imperfect." / "Automation bias occurs in both naive and expert participants, cannot be prevented by training or instructions, and can affect decision making in individuals as well as in teams." / "Automation complacency occurs under conditions of multiple-task load". Setting: review of empirical studies of automated and decision support systems, not project management | verified |
| S-21 | goddard2012automationbias | peer-reviewed article [systematic review] | "Automation bias: a systematic review of frequency, effect mediators, and mitigators"; K. Goddard, A. Roudsari, J. C. Wyatt; 2012; Journal of the American Medical Informatics Association 19[1], 121-127 | DOI 10.1136/amiajnl-2011-000089; PMC3240751 | api.crossref.org record and Europe PMC record | yes [Crossref, Europe PMC, OpenAlex agree] | abstract [OpenAlex and Europe PMC] | ch3 critical review, ch5 design, ch7: mediators and mitigators of over-reliance on decision support [F-056] | cited in ch3 [and ch4 for S-20, S-23]; line entries in the F-062 table below. Abstract: "Automation bias [AB]--the tendency to over-rely on automation" / "Of 13 821 retrieved papers, 74 met the inclusion criteria." / "Environmental mediators included workload, task complexity, and time constraint" / "Mitigators of AB included implementation factors such as training and emphasizing user accountability, and DSS design factors such as the position of advice on the screen, updated confidence levels attached to DSS output, and the provision of information versus recommendation." Setting: healthcare, clinical decision support | verified |
| S-22 | smit2024mad | peer-reviewed article [conference] | "Should we be going MAD? A Look at Multi-Agent Debate Strategies for LLMs"; A. P. Smit, N. Grinsztajn, P. Duckworth, T. D. Barrett, A. Pretorius; 2024; Proc. ICML 2024, PMLR 235, 45883-45905 | proceedings.mlr.press/v235/smit24a.html [read]; arXiv 2311.17371 | PMLR proceedings page | yes [page metadata: authors, pages 45883-45905] | abstract [PMLR page] | ch3 critical review of the flagship, ch5: limits of multi-agent debate [F-056] | cited in ch3 [and ch4 for S-20, S-23]; line entries in the F-062 table below. Abstract: "we find that multi-agent debating systems, in their current form, do not reliably outperform other proposed prompting strategies, such as self-consistency and ensembling using multiple reasoning paths." / "MAD protocols ... are more sensitive to different hyperparameter settings and difficult to optimize." / "adjusting agent agreement levels ... can significantly enhance performance". Setting: benchmark Q&A datasets | verified |
| S-23 | narbaev2024mlcost | peer-reviewed article | "A machine learning study to improve the reliability of project cost estimates"; T. Narbaev, Ö. Hazır, B. Khamitova, S. Talgat; International Journal of Production Research 62[12], 4372-4388; published online 2023-09-25, issue 2024 | DOI 10.1080/00207543.2023.2262051 [resolves to Taylor & Francis; open access CC BY-NC-ND 4.0 per Crossref licence field] | api.crossref.org record | yes [Crossref and OpenAlex agree] | abstract [OpenAlex] | ch3: ML prediction in project management; closes the predictive-analytics gap | cited in ch3 [and ch4 for S-20, S-23]; line entries in the F-062 table below. Abstract: "Project managers need reliable predictive analytics tools to make effective project intervention decisions throughout the project life cycle." / "A XGBoost forecasting model is developed and computational experiments are conducted using real data of 110 projects representing 1268 cost data points." / "The model produces more accurate estimates at the early, middle, and late stages of the project execution, allowing for early warning signals for more effective cost control." / "Project forecasting studies mainly used ML to estimate the project duration". Setting: 110 projects in the authors' dataset; cost only | verified |
| S-24 | ottaviani2025automl | peer-reviewed article | "Automated machine learning pipeline for robust project cost and duration forecasting"; F. M. Ottaviani, P. Ballesteros-Pérez, T. Narbaev; 2025; Automation in Construction 178, article 106426 | DOI 10.1016/j.autcon.2025.106426 [Elsevier; landing page not opened] | api.crossref.org record | yes [Crossref and OpenAlex agree] | abstract [OpenAlex] | ch3: ML estimate-at-completion models built on EVM and ES features; overfitting and underfitting risk | cited in ch3 [and ch4 for S-20, S-23]; line entries in the F-062 table below. Abstract: "these studies overlook several underfitting and overfitting issues that could compromise model robustness, leading to biased results." / "The pipeline was tested with 30 ML techniques on a dataset of 50 real-world construction projects." / "Results show that the EAC models developed through the pipeline achieve superior accuracy, precision, and timeliness to EVM and ESM ones." Setting: construction projects | verified |

**Summary.** 24 sources were considered in ch3 [plus S-25 to S-30 for ch4]: 19 verified and 5 rejected (S-04, S-06, S-17, S-18 and S-19).
S-20 to S-24 were added in M11 board B008 task S1 on 2026-12-01. The Supporting text column was backfilled in the
same task [F-055] from the abstracts re-read on 2026-12-01 [Crossref, OpenAlex, arXiv, IEC webstore]; quotations
are copied from those records. Every claim location refers to the chapter file line numbers on 2026-12-01.

**Topics covered by the verified sources:**
- project risk, failure and early warning: S-01, S-02, S-03
- EVM: S-05
- ML prediction in project management: S-23, S-24
- AI in organisational decisions: S-12
- LLM multi-agent systems and red teaming: S-07, S-08, S-09, S-10, S-11
- limits of multi-agent debate: S-22
- human oversight and governance: S-13, S-14, S-15, S-16
- limits of human oversight, automation bias and complacency: S-20, S-21

**Gap closed:** predictive analytics in project management now has two verified sources, S-23 and S-24. Both
study cost or duration forecasts on their own project datasets; their transfer to Sentinel's five domains is a
hypothesis. S-04 and S-06 remain rejected.

**Limit and contrary sources [F-056]:** S-20 and S-21 show that a human approval step does not by itself ensure
oversight; S-22 shows that debate does not reliably beat simpler prompting strategies; S-09 itself reports that
debate can converge on a wrong answer, see flagship-du2024.md. LLM forecasting reliability: closed in board task B009-K1 as a declared limitation, no verified
limit source yet [F-056, F-076]; an open CS-6 item to close before submission.

**Market sources for ch4:** S-25 to S-30 are registered in `market-assumptions.md` [B008 S2, 2026-12-01]:
S-25 to S-29 verified, of which S-29 is a vendor statement only; S-30 rejected.

## Flagship paper (BOOK s.5.2)

**Candidates**, judged on the three criteria of BOOK s.5.2 [p.13], worded as in the booklet and in figure
`ch3_flagship_criteria` [aligned in M11 B008 W3 at the publisher's flag; the M10 wording "relevance,
methodological quality, recency or influence" is withdrawn]:
1. **Peer-reviewed venue:** publication in a high-ranked peer-reviewed journal or conference.
2. **Problem proximity:** direct closeness to the problem, so that the architecture, equations or algorithms can
   serve as the basis of the project model.
3. **Replicability:** transparent results that allow replication, with quantitative performance metrics.

| Candidate | Peer-reviewed venue | Problem proximity | Replicability |
|---|---|---|---|
| S-09 Du et al. 2024, multiagent debate | yes: ICML 2024, PMLR 235 | partial: Sentinel's red-team review draws inspiration from the debate procedure but differs in structure [H3]; the tasks are LLM benchmarks, not project risk | partial: same prompts for all methods, prompts in the appendix, quantitative tables; but the code link is an anonymous review-time repository and some Table 1 values differ from the appendix tables [checked in the full text, flagship-du2024.md s.9] |
| S-22 Smit et al. 2024, MAD benchmark | yes: ICML 2024, PMLR 235 | partial: compares debate protocols; it does not define the mechanism | yes per the abstract: open-source repository and benchmarks [abstract level only] |
| S-03 Williams et al. 2012, early warning signs | yes: Project Management Journal | high for the problem, but it gives no algorithm or model to build on | no quantitative performance metric in the abstract read |
| S-23 Narbaev et al. 2024, ML cost forecasting | yes: IJPR | high for the forecasting component, not for the challenge mechanism | partial: real data of 110 projects; replication not assessed beyond the abstract |
| S-07 Guo et al. 2024, LLM-MAS survey | yes: IJCAI-24 survey track | low: a broad survey with no single model | no own experiments |

**Proposed choice: S-09, Du et al. 2024.** It meets the venue criterion, and problem proximity and replicability only
partially [table above]. It is chosen as the closest verified paper whose procedure Sentinel's review mechanism draws
inspiration from; S-03 has no model, method or experiment to inherit [Director decision, gates.md wave 2 triage]. S-03 is
proposed as the problem-side anchor in ch1 and ch3.

**Condition met [M11 B008 S1, 2026-12-01]:** the full text of S-09 was read from the PMLR PDF linked from
proceedings.mlr.press/v235/du24e.html. The analysis is in `flagship-du2024.md`. The choice stays S-09. S-22
[Smit et al. 2024, same venue and year] was considered as a replacement and rejected as flagship: it benchmarks
debate strategies against each other, while S-09 defines the mechanism that Sentinel's red-team review draws on.
S-22 is used instead as the critical counterweight to the flagship in ch3. S-23 is project-management specific,
but it does not concern the challenge mechanism that distinguishes Sentinel.

## Search log [F-071, B008 W5]

Rule: report-writer Skill `Search log`. Inclusion criteria for every round: peer-reviewed publication, standard or
official document, or a preprint labelled as such; relevance to one of the five ch3 themes or to a design component;
all three verification steps passed.

| Round | Date | Database or engine | Query string | Hits screened | Sources kept |
|---|---|---|---|---|---|
| M10, B007 S1 | 2026-11-30 | not recorded | not recorded: the queries of the first round were not logged and cannot be reconstructed | not recorded | S-01 to S-19 considered; identifiers checked in Crossref, OpenAlex and Semantic Scholar [see the top of this file] |
| M11, B008 S1 | 2026-12-01 | WebSearch | `Smit "Should we be going MAD? A Look at Multi-Agent Debate Strategies for LLMs" ICML 2024 PMLR` | not recorded | S-22 [a known-item title search] |
| M11, B008 S1 | 2026-12-01 | WebSearch | `machine learning project duration forecasting earned value open access journal article peer-reviewed` | not recorded | which query led to S-23 and S-24 was not recorded |
| M11, B008 S1 | 2026-12-01 | Crossref and Europe PMC, by DOI | known items for the human-gate limit [F-056] | - | S-20, S-21 |
| M11, B008 S2 | 2026-12-01 | WebSearch | `Oracle Primavera Cloud documentation risk analysis Monte Carlo simulation schedule risk` | not recorded | S-26 |
| M11, B008 S2 | 2026-12-01 | WebSearch | `Microsoft Learn Copilot in Planner project manager agent status report risks documentation` | not recorded | S-27, S-28 |
| M11, B008 S2 | 2026-12-01 | WebSearch | `Planisware documentation AI predictive analytics project risk` | not recorded | S-29 [vendor claims only] |
| M11, B008 S2 | 2026-12-01 | WebSearch | `monday.com support AI risk insights project portfolio documentation` | not recorded | none: S-30 rejected [403] |
| M11, B008 S2 | 2026-12-01 | Eurostat dissemination API | dataset sbs_sc_ovw, EU27, ENT_NR, GE250, B-S_X_O_S94 | 1 dataset | S-25 |
| W5 re-check | 2026-12-01 | Crossref `query.bibliographic`, top 20 by relevance | `early warning signs complex projects` | 20 titles [of 2,606,225 hits] | S-03 found [rank 4] |
| W5 re-check | 2026-12-01 | same | `earned value project duration forecasting` | 20 [of 1,561,949] | none of the register; candidates not assessed: 10.1016/j.ijproman.2005.10.004, 10.1016/j.ijproman.2015.04.003 |
| W5 re-check | 2026-12-01 | same | `machine learning project cost forecasting` | 20 [of 4,217,569] | S-24 found [rank 9]; candidate not assessed: 10.1016/j.ifacol.2022.10.127 |
| W5 re-check | 2026-12-01 | same | `large language model multi-agent survey` | 20 [of 7,383,475] | none [S-07 not in the top 20] |
| W5 re-check | 2026-12-01 | same | `multi-agent debate language models` | 20 [of 4,095,782] | none of the register; candidates not assessed: 10.52202/085713-3405 [debate or vote], 10.18653/v1/2024.emnlp-main.992 [divergent thinking through debate] |
| W5 re-check | 2026-12-01 | same | `red teaming language models` | 20 [of 3,084,204] | S-11 found [rank 11] |
| W5 re-check | 2026-12-01 | same | `automation bias decision support` | 20 [of 2,039,422] | none of the register [S-20, S-21 not in the top 20] |
| W5 re-check | 2026-12-01 | same | `large language model forecasting reliability` | 20 [of 5,750,498] | none: no title on the reliability of LLM forecasts of project outcomes; the gap stays open; closed as a declared limitation in B009 K1 |

Semantic Scholar and OpenAlex search returned HTTP 429 in W5, so the re-check used Crossref only. The candidates
named above were screened by title only and are not cited. Board task B009-K1 decision: not assessed further, not used, since the board forbids expanding the review. Total screened in W5: 160 titles; 3
sources of the register found. The ch3 s.3.1 summary states this.

## Supporting text by chapter line [F-062, B008 W5]

Line numbers are those of the chapter files at the end of B008 W5, 2026-12-01. Each row: the cited claim, and the
sentence of the read text that supports it. Quotes come from the abstracts recorded in the register rows above
[S-01 to S-24], from `flagship-du2024.md` [S-09, full text], or from `market-assumptions.md` s.1 [S-25 to S-29].
Rows marked `W5` quote abstract text re-read in W5 that was not yet recorded above.

### ch3-literature.tex [61 cite uses, 19 keys]

| Line | Key | Claim in the chapter | Supporting text |
|---|---|---|---|
| 44 | williams2012earlywarning | professionals are poor at detecting and acting on early warning signs; barriers identified | "Project professionals are not good at detecting or acting on EWS. Barriers that lead to this are identified." |
| 47 | williams2012earlywarning | formal assessments help with formal signals; with complexity, gut feeling, knowledge, experience | "Project assessments, typically part of gateways, are useful in identifying EWS connected to the formalities of the project. As complexity increases, assessments have more limited use ... gut feeling. Thus, knowledge, experience, and communication skills are increasingly important" |
| 57 | flyvbjerg2006nobel | inaccurate forecasts a major risk source; optimism bias and strategic misrepresentation; reference class forecasting | "A major source of risk in project management is inaccurate forecasts of project costs, demand, and other impacts." / "optimism bias and strategic misrepresentation" / "basing forecasts on actual performance in a reference class of comparable projects" |
| 58 | flyvbjerg2014megaprojects | iron law: over budget, over time, over and over | "Over budget, over time, over and over again." |
| 67 | narbaev2024mlcost | XGBoost model, real data of 110 projects, 1268 cost data points | "A XGBoost forecasting model is developed and computational experiments are conducted using real data of 110 projects representing 1268 cost data points." |
| 69 | narbaev2024mlcost | more accurate estimates at early, middle, late stages; early warning signals for cost control | "The model produces more accurate estimates at the early, middle, and late stages of the project execution, allowing for early warning signals for more effective cost control." |
| 70 | narbaev2024mlcost | earlier forecasting studies used ML mainly for duration [background: מציינים] | "Project forecasting studies mainly used ML to estimate the project duration" |
| 73 | ottaviani2025automl | earlier studies overlook underfitting and overfitting, which harm robustness and bias results | "these studies overlook several underfitting and overfitting issues that could compromise model robustness, leading to biased results." |
| 76 | ottaviani2025automl | pipeline EAC models better in accuracy, precision and timeliness than EVM and ES | "the EAC models developed through the pipeline achieve superior accuracy, precision, and timeliness to EVM and ESM ones." |
| 88 | vanhoucke2007evm | EV reliable for cost, often fails to predict total duration [background: מציינים] | "Although EV systems have been proven to provide reliable estimates for the follow-up of cost performance within our project assumptions, they often fail to predict the total duration of the project." |
| 90 | vanhoucke2007evm | simulation controls uncertainty, network structure, time horizon; tests earned schedule; stated limit of known activities, no unforeseeable events | W5: "We present an extensive simulation study where we carefully control the level of uncertainty in the project, the influence of the project network structure ... and the time horizon" / "We assume a project setting where project activities and precedence relations are known in advance and do not consider fundamentally unforeseeable events and/or unknown interactions among various actions" / "the earned schedule method" |
| 94 | ottaviani2025automl | the AutoML study compares its models with EVM and ES and reports that they did better; EV is therefore a baseline | "the EAC models developed through the pipeline achieve superior accuracy, precision, and timeliness to EVM and ESM ones." [W5: the earlier claim that both ML studies use EV measures as features was removed from ch3, because the Narbaev abstract does not state it] |
| 101 | guo2024llmmas | survey of LLM multi-agent systems: profiling, communication, open challenges | "an in-depth discussion on the essential aspects and challenges of LLM-based multi-agent systems ... the profiling and communication methods of these agents" |
| 103 | park2023generative | agents store experiences, synthesise reflections, retrieve them to plan | "store a complete record of the agent's experiences ..., synthesize those memories over time into higher-level reflections, and retrieve them dynamically to plan behavior" |
| 104 | wu2023autogen | conversable agents combining LLMs, tools and human input [preprint] | "AutoGen agents are customizable, conversable, and can operate in various modes that employ combinations of LLMs, human inputs, and tools." |
| 116 | perez2022redteaming | an LM generates test cases and finds harmful behaviour of another LM before deployment | "we automatically find cases where a target LM behaves in a harmful way, by generating test cases [red teaming] using another LM" |
| 117 | perez2022redteaming | one promising tool among many | W5 [ACL Anthology page]: "one promising tool (among many needed) for finding and fixing diverse, undesirable LM behaviors before impacting users." |
| 120 | du2024debate | instances propose answers and debate over rounds to a common answer | "multiple language model instances propose and debate their individual responses and reasoning processes over multiple rounds to arrive at a common final answer" |
| 125 | smit2024mad | debate does not reliably beat self-consistency and ensembling | "multi-agent debating systems, in their current form, do not reliably outperform other proposed prompting strategies, such as self-consistency and ensembling using multiple reasoning paths." |
| 127 | smit2024mad | more sensitive to hyperparameters, harder to optimise; tuning agreement improves performance | "more sensitive to different hyperparameter settings and difficult to optimize" / "adjusting agent agreement levels ... can significantly enhance performance" |
| 139 | shrestha2019orgdecision | full delegation, hybrid sequential, aggregated | "full human to AI delegation; hybrid human-to-AI and AI-to-human sequential decision making; and aggregated human-AI decision making" |
| 142 | parasuraman2000automation | four function classes, levels from manual to automatic | "four broad classes of functions: 1] information acquisition; 2] information analysis; 3] decision and action selection; and 4] action implementation ... from fully manual to fully automatic." |
| 145 | parasuraman2000automation | automation changes human activity and can impose new coordination demands | W5: "automation does not merely supplant but changes human activity and can impose new coordination demands on the human operator." |
| 146 | shneiderman2020hcai | high automation together with high human control [author's claim: טוען] | "high levels of human control and high levels of computer automation can increase human performance" |
| 154 | parasuraman2010complacency | omission and commission errors; experts too; not prevented by training; teams | "Automation bias results in making both omission and commission errors when decision aids are imperfect." / "occurs in both naive and expert participants, cannot be prevented by training or instructions, and can affect decision making in individuals as well as in teams." |
| 155 | parasuraman2010complacency | complacency under multiple-task load | "Automation complacency occurs under conditions of multiple-task load" [the competition of manual tasks for attention is the chapter's paraphrase of the same structured abstract] |
| 159 | goddard2012automationbias | definition; 74 of 13 821 papers included | "Automation bias [AB]--the tendency to over-rely on automation" / "Of 13 821 retrieved papers, 74 met the inclusion criteria." |
| 161 | goddard2012automationbias | mediators workload, complexity, time; mitigators training, accountability, confidence levels, information versus recommendation | "Environmental mediators included workload, task complexity, and time constraint" / "Mitigators of AB included ... training and emphasizing user accountability, and ... updated confidence levels attached to DSS output, and the provision of information versus recommendation." |
| 175 | goddard2012automationbias | the mitigators are the closest the review found to explainability | the same mitigator sentence as l.161; the "closest" judgement is the report's own |
| 180 | nist2023airmf | resource for organisations to manage AI risk; voluntary; not sector-specific | "to offer a resource to the organizations designing, developing, deploying, or using AI systems to help manage the many risks of AI" / W5: "The Framework is intended to be voluntary, rights-preserving, non-sector specific, and use-case agnostic" |
| 182 | iso2023iso42001 | requirements and guidance for an AI management system | "specifies the requirements and provides guidance for establishing, implementing, maintaining and continually improving an AI ... management system within the context of an organization." |
| 200-212 | 13 keys in tab:ch3-litmatrix | theme coverage marks | each mark follows the supporting rows of the same source above; the matrix itself makes no new claim |
| 243 | du2024debate | ICML 2024 | register S-09: PMLR 235, ICML 2024 |
| 248 | du2024debate | replicability partial: anonymous code link; Table 1 against appendix differences | flagship-du2024.md s.9 [appendix A, p. 12; Tables 1, A3, A6, A8] |
| 248 | smit2024mad | compares debate methods, defines no mechanism | the S-22 abstract quotes at l.125 [a comparison of strategies] |
| 249 | williams2012earlywarning | close to the problem, no model or quantitative measure | the S-03 abstract quotes at l.44 and l.47; no model or measure in the abstract read |
| 250 | narbaev2024mlcost | close to the forecasting component | the S-23 abstract quotes at l.67-70 |
| 256 | du2024debate | research question | flagship-du2024.md s.1 [Introduction p. 1; s.3 p. 4] |
| 268 | du2024debate | black-box access; no guaranteed convergence; agents agreeable, maybe from instruction tuning or RLHF | flagship-du2024.md s.2 [s.2.2 p. 4]: "convergence is not guaranteed" / "relatively agreeable" |
| 273 | du2024debate | chatGPT-3.5, 3 agents, 2 rounds, chosen for cost | flagship-du2024.md s.3 [p. 5]: "due to computational expense" |
| 278 | du2024debate | six tasks, 100 items, critic 93 of 100, three baselines, 6-agent majority cost-matched, same prompts and model | flagship-du2024.md s.3 and s.4 [p. 4-5; A.2-A.3, pp. 13-14] |
| 289 | du2024debate | GPT-4 improvement; more agents and rounds; 10 agents beat 50-agent majority; all agents wrong initially yet correct | flagship-du2024.md s.5 [Table A1, Figure 9, Table A4; p. 2 and p. 5 quotes] |
| 309 | du2024debate | the authors' limitations: cost [548.1 vs 95.6 tokens], long context, convergence to a wrong answer, agreeableness, confident facts | flagship-du2024.md s.6 and s.5 [Table A9] |
| 334 | du2024debate | Liang et al. debate 51.5 against 81.8 in arithmetic | flagship-du2024.md s.5 [Table A6, p. 14] |
| 339 | smit2024mad | debate not consistently better than simpler methods | the S-22 abstract quote at l.125 |
| 356 | narbaev2024mlcost, ottaviani2025automl | ML forecasting on EV measures tested separately | the S-23 and S-24 quotes at l.67-76 |
| 357 | du2024debate | the red-team agent draws inspiration from the debate procedure | flagship-du2024.md s.8 [inspiration, not basis; Director decision] |
| 358 | goddard2012automationbias | mitigators documented in the literature | the S-21 mitigator quote at l.161 |

### ch4-market.tex [11 cite uses, 10 keys]

| Line | Key | Claim in the chapter | Supporting text |
|---|---|---|---|
| 25 | narbaev2024mlcost | managers need reliable predictive tools for intervention decisions [background: מציינים] | "Project managers need reliable predictive analytics tools to make effective project intervention decisions throughout the project life cycle." |
| 26 | williams2012earlywarning | difficulty detecting and acting on early warning signs | "Project professionals are not good at detecting or acting on EWS." |
| 39 | oracle2025primaveraRisk | Monte Carlo; projects only; manual probability and impact; pre- and post-response comparison | market-assumptions.md s.1, S-26 quotes |
| 43 | microsoft2026plannerReports | status reports with a Risks and Blockers section | S-27: "choose which sections to include, such as Executive Summary , Risks and Blockers , and Achievements" |
| 46 | microsoft2026plannerAgent | Q&A, task edits limited to fields, approval before creation | S-28 quotes |
| 51 | planisware2026ai | vendor states predictive features since 2016, ML predictions, agents, review before update | S-29 quotes; vendor statement only |
| 56 | vanhoucke2007evm | EV limits in duration forecasting discussed in ch3 | the S-05 quote at ch3 l.88 |
| 114 | eurostat2022sbs | 54,762 enterprises, 250 or more employed, EU27, 2024, business economy | market-assumptions.md s.1, S-25 response values and NACE label |
| 183 | parasuraman2010complacency | omission and commission errors with imperfect decision aids | "Automation bias results in making both omission and commission errors when decision aids are imperfect." |
| 185 | iso2023iso42001 | organisations under ISO/IEC 42001 integrate AI into a management system | the S-14 quote at ch3 l.182; the integration need is the report's inference |
| 186 | microsoft2026plannerReports | still rolling out | S-27: "Planner Agent is currently rolling out to customers." |

**Count [F-062 closing step]:** ch3 has 61 cite uses of 19 keys on 58 lines; ch4 has 11 cite uses of 10 keys.
Every cite line has an entry above, and each claim was compared with its support in W5. One ch3 claim without
support [l.94, Narbaev] was rewritten instead of being cited.

## TO-VERIFY closure [board task B009-K1, 2026-12-01]

| Item | Report location | Decision | Basis |
|---|---|---|---|
| LLM forecasting reliability source | ch3 assumption box, end of s.3 | Qualified: stated as a declared limitation; the design does not assume an LLM can forecast; the forecaster is a classical model to be backtested | W5 Crossref re-check found no title; no new search, per board rule |
| Public-sector organisation count | ch4 market assumption box | Qualified: not estimated; the estimate excludes the public sector, stated as a limitation | No verified count in the register |
| Vendors to add to the ch4 survey | ch4 review limits | Qualified: dedicated AI vendors not reviewed; the comparison claims no full market coverage | Review limits already listed |
| Du code link | ch3 criterion 3, l.247 | Verified: link no longer resolves, HTTP 410 repository_expired, checked 2026-12-01; sentence now states it | flagship-du2024.md s.9 |
| Du Table A3 value | not in the report; flagship-du2024.md s.9 | Verified against the p. 14 page image: 74.0 +- 4.3 | flagship-du2024.md s.9 |
| W5 Crossref title-only candidates | not in the report | Not used; not assessed further | Board rule: reuse existing sources |
| S-18 PMBOK | not cited | Unchanged: rejected for now, not cited | Row S-18 |
| F-077 p.23 foot-gap cause | not writer scope | Left to the detector | Board task text |

## Register addendum [board B011 task W1, M14, 2026-12-01]
- ch4, caption of fig:ch4-radar: cites oracle2025primaveraRisk, microsoft2026plannerReports, microsoft2026plannerAgent, planisware2026ai for the scores drawn in the radar. Supporting text: the same rows that support Table 4.1 scores in this register [keys at rows 39, 43, 46 of the ch4 claim table, and S-29 for planisware2026ai, vendor claims only]. No new source; the caption repeats the table's evidence.

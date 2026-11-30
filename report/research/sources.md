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

Step 3 records only what was really read. In this wave that was never a full text, except the NIST title pages.

**Columns.** Columns follow the Skill. Step 1 means the exact title was found. Step 2 means the authors, year
and identifier match. Step 3 means the abstract or summary was read.

## Register

| ID | Key | Type | Title, authors, year, venue | Identifier | Step 1 | Step 2 | Step 3 | Relevance | Status |
|---|---|---|---|---|---|---|---|---|---|
| S-01 | flyvbjerg2014megaprojects | peer-reviewed article | "What You Should Know About Megaprojects and Why: An Overview"; B. Flyvbjerg; 2014; Project Management Journal 45(2), 6-19 | DOI 10.1002/pmj.21409 (resolves via doi.org to SAGE; the landing page was not readable [403]) | api.crossref.org record for the DOI | yes | abstract [Crossref] | ch1/ch3: scale of cost and schedule overruns in large projects, and their causes | verified |
| S-02 | flyvbjerg2006nobel | peer-reviewed article | "From Nobel Prize to Project Management: Getting Risks Right"; B. Flyvbjerg; 2006; Project Management Journal 37(3), 5-15 | DOI 10.1177/875697280603700302 (resolves to SAGE; 403) | api.crossref.org record | yes | abstract [Crossref, Semantic Scholar] | ch3: inaccurate forecasts as a major source of project risk; reference class forecasting | verified |
| S-03 | williams2012earlywarning | peer-reviewed article | "Identifying and Acting on Early Warning Signs in Complex Projects"; T. Williams, O. J. Klakegg, D. H. T. Walker, B. Andersen, O. M. Magnussen; 2012; Project Management Journal 43(2), 37-53 | DOI 10.1002/pmj.21259 (resolves to SAGE; 403) | api.crossref.org record | yes | abstract [Crossref] | ch1/ch2/ch3: identification of early warning signs in projects and acting on them; the core of the late-detection problem [claims beyond the abstract need the full text] | verified |
| S-04 | - | peer-reviewed article | "Prediction of project outcome ..." [subtitle not confirmed]; W. Lipke, O. Zwikael, K. Henderson, F. Anbari; IJPM 27(4), 400-407; Crossref gives 2009, OpenAlex gives 2008 | DOI 10.1016/j.ijproman.2008.02.009 (Elsevier; 403 / redirect stub) | Crossref and OpenAlex give the short title only | partly: authors and volume match; full title and year disagree between records | none: no abstract accessible [Crossref, OpenAlex, Semantic Scholar, ScienceDirect all failed] | would support EVM/ES statistical forecasting in ch3 | rejected: title and abstract not verifiable; re-check with library access |
| S-05 | vanhoucke2007evm | peer-reviewed article | "A simulation and evaluation of earned value metrics to forecast the project duration"; M. Vanhoucke, S. Vandevoorde; 2007; Journal of the Operational Research Society 58(10), 1361-1374 | DOI 10.1057/palgrave.jors.2602296 (resolves to Taylor & Francis; 403) | api.crossref.org record | yes [Crossref and OpenAlex agree on 2007; Semantic Scholar's 2005 treated as an error] | abstract [OpenAlex] | ch3: EVM gives reliable cost estimates but often fails to predict total duration; a limit Sentinel addresses | verified |
| S-06 | - | peer-reviewed article | "A comparative study of Artificial Intelligence methods for project duration forecasting"; M. Wauters, M. Vanhoucke; Expert Systems with Applications 46, 249-261; 2016 [Crossref] or 2015 online [OpenAlex] | DOI 10.1016/j.eswa.2015.10.008 (Elsevier; 403) | Crossref record | yes | none: only a Semantic Scholar machine TLDR; the abstract was not accessible | would support AI/ML forecasting of project duration in ch3 | rejected: abstract not read; strong candidate for re-check with library access |
| S-07 | guo2024llmmas | peer-reviewed article [conference, survey track] | "Large Language Model Based Multi-agents: A Survey of Progress and Challenges"; T. Guo, X. Chen, Y. Wang, R. Chang, S. Pei, N. V. Chawla, O. Wiest, X. Zhang; 2024; Proc. IJCAI-24, 8048-8057 | DOI 10.24963/ijcai.2024/890 (resolves to ijcai.org/proceedings/2024/890, read) | ijcai.org proceedings page | yes | abstract [publisher page] | ch3/ch5: state of LLM multi-agent systems: profiling, communication, open challenges | verified |
| S-08 | wu2023autogen | preprint [not peer-reviewed] | "AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversation"; Q. Wu, G. Bansal, J. Zhang, Y. Wu, B. Li, E. Zhu, L. Jiang, X. Zhang, S. Zhang, J. Liu, A. H. Awadallah, R. W. White, D. Burger, C. Wang; 2023; arXiv | arXiv 2308.08155 v2, DOI 10.48550/arXiv.2308.08155 (arxiv.org/abs page read) | arxiv.org abstract page | yes | abstract [arXiv] | ch5: example framework of conversable agents mixing LLMs, tools and human input; cite as a preprint only | verified [preprint] |
| S-09 | du2024debate | peer-reviewed article [conference] | "Improving Factuality and Reasoning in Language Models through Multiagent Debate"; Y. Du, S. Li, A. Torralba, J. B. Tenenbaum, I. Mordatch; 2024; Proc. ICML 2024, PMLR 235, 11733-11763 | proceedings.mlr.press/v235/du24e.html (read); arXiv 2305.14325 | PMLR proceedings page | yes | abstract [PMLR page]; full text not yet read | ch3/ch5: several LLM instances that debate improve factuality and reasoning; supports hypothesis H3, the red-team challenge | verified |
| S-10 | park2023generative | peer-reviewed article [conference] | "Generative Agents: Interactive Simulacra of Human Behavior"; J. S. Park, J. O'Brien, C. J. Cai, M. R. Morris, P. Liang, M. S. Bernstein; 2023; Proc. UIST '23, 1-22 | DOI 10.1145/3586183.3606763 (resolves to ACM DL; 403) | api.crossref.org record | yes | abstract [Semantic Scholar] | ch3: LLM agent architecture with memory, reflection and planning | verified |
| S-11 | perez2022redteaming | peer-reviewed article [conference] | "Red Teaming Language Models with Language Models"; E. Perez, S. Huang, F. Song, T. Cai, R. Ring, J. Aslanides, A. Glaese, N. McAleese, G. Irving; 2022; Proc. EMNLP 2022, 3419-3448 | DOI 10.18653/v1/2022.emnlp-main.225 (resolves to aclanthology.org, read) | ACL Anthology page | yes | abstract [publisher page] | ch3/ch5: an LM used to find failures of another LM; basis for the red-team agent | verified |
| S-12 | shrestha2019orgdecision | peer-reviewed article | "Organizational Decision-Making Structures in the Age of Artificial Intelligence"; Y. R. Shrestha, S. M. Ben-Menahem, G. von Krogh; 2019; California Management Review 61(4), 66-83 | DOI 10.1177/0008125619862257 (resolves to SAGE; 403) | api.crossref.org record | yes | abstract [Crossref] | ch2/ch3: full delegation vs hybrid vs aggregated human-AI decisions; Sentinel uses a sequential hybrid with a human gate | verified |
| S-13 | nist2023airmf | institutional report / standard | "Artificial Intelligence Risk Management Framework (AI RMF 1.0)"; National Institute of Standards and Technology; January 2023; NIST AI 100-1 | DOI 10.6028/NIST.AI.100-1 (resolves to nvlpubs.nist.gov PDF; PDF title pages read) | NIST PDF cover and title page, and the Crossref record | yes | abstract [Crossref] plus the title pages; body not read | ch3/ch6: voluntary framework for managing AI risk; governance of Sentinel | verified |
| S-14 | iso2023iso42001 | standard | "ISO/IEC 42001:2023 Information technology - Artificial intelligence - Management system"; ISO/IEC JTC 1/SC 42; edition 1.0; 2023-12-18 | ISO/IEC 42001:2023 (webstore.iec.ch/en/publication/90574, read; iso.org 403) | IEC webstore page | yes | summary page [abstract on the webstore]; full text paywalled | ch3/ch6: requirements for an organisational AI management system | verified |
| S-15 | parasuraman2000automation | peer-reviewed article | "A model for types and levels of human interaction with automation"; R. Parasuraman, T. B. Sheridan, C. D. Wickens; 2000; IEEE Trans. Systems, Man, and Cybernetics - Part A 30(3), 286-297 | DOI 10.1109/3468.844354 (resolves to IEEE Xplore; empty 202) | api.crossref.org record | yes | abstract [OpenAlex] | ch3/ch5: four automation function types and levels; positions Sentinel as decision support with human action selection | verified |
| S-16 | shneiderman2020hcai | peer-reviewed article | "Human-Centered Artificial Intelligence: Reliable, Safe & Trustworthy"; B. Shneiderman; 2020; Int. J. Human-Computer Interaction 36(6), 495-504 | DOI 10.1080/10447318.2020.1741118 (resolves to Taylor & Francis; 403) | api.crossref.org record | yes | abstract [OpenAlex] | ch3/ch5: high automation together with high human control; supports hypothesis H4, the human gate | verified |
| S-17 | - | regulation | Regulation [EU] 2024/1689, the Artificial Intelligence Act | CELEX 32024R1689 | not found on an official page [EUR-Lex returned empty 202]; the Article 14 "Human Oversight" text was seen only on the third-party mirror artificialintelligenceact.eu | no: official title, adoption date and OJ date not confirmed | Article 14 text from the mirror only | would support the human-oversight requirement in ch6 | rejected: not verified on an official source; re-check on EUR-Lex in a browser |
| S-18 | - [existing entry pmi2021pmbok left as TO-VERIFY] | book / standard | "A Guide to the Project Management Body of Knowledge [PMBOK Guide] - Seventh Edition and The Standard for Project Management"; Project Management Institute; 2021 | ISBN 978-1-62825-664-2 [Open Library record read; pmi.org 403] | Open Library catalogue only, not the publisher | partly: ISBN, publisher and year match the catalogue | none: no description accessible | ch1/ch3: standard terminology for risk and performance domains | rejected for now: publisher page and summary not read |
| S-19 | - | institutional report | PMI Pulse of the Profession 2021 [report "Beyond Agility"]; Project Management Institute; March 2021 | none; pmi.org and businesswire.com pages returned 403; a pmi.org PDF URL returned an unrelated image file | only a web-search snippet, which is not acceptable | no | none | would quantify the industry gap in ch1 [PRD s.2] | rejected: no primary page readable; per PRD s.2 the gap stays qualitative in an assumption box |

**Summary.** 19 sources were considered: 14 verified and 5 rejected (S-04, S-06, S-17, S-18 and S-19).

**Topics covered by the verified sources:**
- project risk, failure and early warning: S-01, S-02, S-03
- EVM: S-05
- AI in organisational decisions: S-12
- LLM multi-agent systems and red teaming: S-07, S-08, S-09, S-10, S-11
- human oversight and governance: S-13, S-14, S-15, S-16

**Gap:** predictive analytics specific to project management has no verified source. S-04 and S-06 are the
candidates, and both failed only at Step 3.

## Flagship paper (BOOK s.5.2)

**Candidates**, judged on the three criteria: relevance to the problem, methodological quality, and recency or
influence.

| Candidate | Relevance to the problem | Methodological quality | Recency / influence |
|---|---|---|---|
| S-09 Du et al. 2024, multiagent debate | High for the solution. Agents that challenge each other's answers are the mechanism behind H3, the red-team agent | Peer-reviewed ICML; the abstract reports experiments on reasoning and factuality tasks | 2024, at a top-tier venue |
| S-03 Williams et al. 2012, early warning signs | High for the problem. It studies identifying early warning signs in projects and acting on them | Peer-reviewed PMJ; the design is not stated in the abstract read so far | 2012; a central project-management journal |
| S-07 Guo et al. 2024, LLM-MAS survey | Medium. It is a broad survey, not a single method | Survey-track paper; no own experiments | 2024, IJCAI |
| S-06 Wauters and Vanhoucke 2016 | High. AI forecasting of project duration | Simulation-based comparative study | Not eligible: abstract not verified |

**Proposed choice: S-09, Du et al. 2024.** It is the only candidate that is strong on all three criteria and
tied to Sentinel's main point of difference, the independent challenge of each recommendation. S-03 is
proposed as the problem-side anchor in ch1 and ch3.

**Condition:** a flagship analysis needs the full text. It is open access, at the PMLR PDF linked from
proceedings.mlr.press/v235/du24e.html. The full text must be read and this register updated before ch3 analyses
the paper. Until then only the abstract may be cited. The director decides on this proposal.

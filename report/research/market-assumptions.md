# Market sources and assumptions for ch4 (Project Sentinel)

Written by `writer`, board B008 task S2, 2026-12-01; reworked in task W5 the same day under the report-writer Skill
section `Comparisons, scores and market sizing` [F-066, F-072, F-073, F-074]. Every number that ch4 uses is listed
here with an ID. Each number is **verified** [cited, with its source key], **ILLUSTRATIVE** [an assumption,
stated], or **derived** [computed from the rows named in its formula]. PRD CS-5 applies. No market-size figure from
an analyst firm is used: none was found on a readable primary page, and paywalled press-release numbers are not
acceptable [same rule as S-19]. The market size is therefore an **illustrative bottom-up estimate**, built on one
verified count.

## 1. Sources checked for ch4 [continues the register in sources.md]

| ID | Key | Type | Title, publisher, date | Identifier / URL | Step 1 | Step 2 | Step 3 | What it supports | Supporting text [quoted from the page read on 2026-12-01] | Status |
|---|---|---|---|---|---|---|---|---|---|---|
| S-25 | eurostat2022sbs | official statistics | "Enterprise statistics by size class and NACE Rev. 2 activity [from 2021 onwards]"; Eurostat; dataset updated 2026-09-30; reference years 2021-2024 | dataset code sbs_sc_ovw; Eurostat dissemination API, query geo=EU27_2020, indic_sbs=ENT_NR, size_emp=GE250, nace_r2=B-S_X_O_S94, time=2022, 2023, 2024 [re-queried in W5] | Eurostat API returned the dataset label exactly as quoted | yes: dataset label, indicator, years and update date in the response | the data values themselves [an official dataset, not an article] | M-01: count of large enterprises in the EU; the scope exclusion in A-01 | response values: 2022: 52478; 2023: 54256; 2024: 54762 enterprises, EU27, 250 or more persons employed. NACE label returned: "Industry, construction and market services [except public administration and defence; compulsory social security; activities of membership organisations]". ch4 uses 2024, the latest year in the dataset | verified |
| S-26 | oracle2025primaveraRisk | vendor documentation | "Identify and Analyze Risks", Oracle Primavera Cloud Risk Management User Guide; Oracle | docs.oracle.com/cd/E80480_01/English/user_guides/risk_management_user_guide/90788.htm [read] | official Oracle docs page | yes: title on the page | full page text | ch4 product survey: schedule-risk Monte Carlo in a commercial PPM product | "The application uses the Monte Carlo method to perform the quantitative risk analysis." / "Quantitative Risk Analysis [Projects Only]" / "you must assign probability and impact values based on the risk assessment criteria defined for the project or program." / "You can run risk analyses against the alternate response contexts to determine the effectiveness of your risk response actions." | verified |
| S-27 | microsoft2026plannerReports | vendor documentation | "Generate automatic status reports with Planner Agent"; Microsoft Support | support.microsoft.com/en-us/planner/copilot/generate-automatic-status-reports-with-planner-agent [read] | official Microsoft Support page | yes: title on the page | full page text | ch4: AI assistant inside a PM tool that writes status reports with a risks section | "Planner Agent automates status report emails for your plans by generating concise, professional summaries based on progress, milestones, and upcoming tasks." / "choose which sections to include, such as Executive Summary , Risks and Blockers , and Achievements" / "Open a shared plan that has at least 10 tasks" / "Planner Agent is currently rolling out to customers." / "You can make direct edits in your report" | verified |
| S-28 | microsoft2026plannerAgent | vendor documentation | "What can you do with Planner Agent in Copilot?"; Microsoft Support | support.microsoft.com/en-us/planner/what-can-you-do-with-planner-agent-in-copilot [read] | official Microsoft Support page | yes | full page text | ch4: scope of the assistant | "Planner Agent helps you ask questions about your work, create and update tasks and plans, and create status reports." / "Editing tasks in Planner Agent is currently limited to the following fields: Name, Progress, Due date, Start date, Priority, Plan name." / "Planner Agent generates proposed work in interactive task cards , allowing you to review and approve content before" creation | verified |
| S-29 | planisware2026ai | vendor web page [marketing, not technical documentation] | "Artificial Intelligence PPM Tools, Software & Solutions"; Planisware | planisware.com/artificial-intelligence [read] | official vendor page | yes: title on the page | full page text | ch4: vendor-claimed predictive and agent features of an enterprise PPM suite. Cite only as "the vendor states" | "predictive features seamlessly integrated within the tool since 2016" / "An orchestration agent coordinates multiple specialized agents such as forecasting, risk scoring, and scheduling" / "Prisma ... holds every change for your review before a single record update." / "Use our ML features to predict resource demand, costs, and task durations". The claims "600+ organizations" and "identify project risks 3 months in advance" are vendor marketing claims and are NOT to be used as facts | verified as a vendor statement only |
| S-30 | - | vendor support article | "The portfolio Risk Insights"; monday.com support | support.monday.com/hc/en-us/articles/22551628427666 | page returned 403 to curl and to WebFetch | no | none: only a search snippet | would support an AI portfolio risk feature in ch4 | none | rejected: page not readable; re-check in a browser |

**Not found:** no readable, reputable, non-paywalled source for the market size of PPM or project-risk software.
Analyst figures [Gartner, IDC, commercial market-research press releases] were not used. No public list price was
found in the documents read for any of the products, so the price assumption M-03 has no anchor [s.4].

## 2. Product categories for the ch4 survey [PRD s.6]

| Category | Example with a verified source | What the source documents | What is NOT documented and must not be claimed |
|---|---|---|---|
| Schedule-risk / Monte Carlo | Oracle Primavera Cloud [S-26] | Monte Carlo quantitative analysis per project, using a risk register with manually assigned probability and impact; pre- and post-response comparison | portfolio-level forecasts [quantitative analysis is "Projects Only"]; any ML prediction; automatic detection of new risks; a generated narrative explanation |
| AI assistant inside a PM tool | Microsoft Planner Agent [S-27, S-28] | LLM-generated status reports per plan with an optional Risks and Blockers section; Q&A and task edits; user review and approval | quantitative risk forecasting; a portfolio-wide risk view; cross-domain signals from ERP or procurement; any independent challenge of the output |
| PPM suite with AI | Planisware [S-29], vendor claims only | vendor states ML prediction of costs, durations and resource demand; agents for forecasting and risk scoring; changes held for review | any technical documentation; any measured accuracy; how the agents are checked |
| EVM dashboards; BI over ERP data | no product source verified | category only, described from S-05 [EVM] in general terms | any product feature |
| Spreadsheet and manual risk register | no source needed for the description: it is the report's own assumption about a manual process | qualitative only | any usage share; no verified statistic was found |

## 3. Numbers used by ch4

| ID | Quantity | Value | Unit | Label | Source key or assumption |
|---|---|---|---|---|---|
| M-01 | EU27 enterprises with 250 or more persons employed, industry, construction and market services, 2024 | 54,762 | enterprises | verified | eurostat2022sbs [S-25], year 2024 |
| M-02 | Share of those enterprises that run a portfolio of many concurrent projects with a PMO and digital PM or ERP data | 30 | % | ILLUSTRATIVE | Assumption A-02: no verified source. A round middle value; bounds in s.5 |
| M-03 | Annual subscription per organisation | 60,000 | USD per year | ILLUSTRATIVE | Assumption A-03: no price anchor. No public list price was found in the vendor documents read [s.1]; a notional enterprise-software price for one portfolio, used only for scale |
| M-04 | Share of SAM enterprises that are paying customers in year 3 after launch | 1 | % | ILLUSTRATIVE | Assumption A-04: an early-stage capture rate; no sales or pilot data |
| M-05 | Minimum plan size for Microsoft status reports | 10 | tasks | verified | microsoft2026plannerReports [S-27] |
| M-06 | Planisware predictive features since | 2016 | year | vendor claim | planisware2026ai [S-29]; write "according to the vendor" |
| T-1 | TAM | 3,285,720,000 | USD per year | derived, ILLUSTRATIVE | M-01 x M-03 |
| T-2 | SAM | 985,716,000 | USD per year | derived, ILLUSTRATIVE | M-01 x M-02 x M-03 |
| T-3 | SOM | 9,857,160 | USD in year 3 | derived, ILLUSTRATIVE | M-01 x M-02 x M-03 x M-04 |
| T-4 | Implied SOM customers | about 164 [164.3] | enterprises in year 3 | derived, ILLUSTRATIVE | M-01 x M-02 x M-04 |

**Data year [F-072].** S2 used 2022 [52,478]. W5 re-queried the dataset: 2023 = 54,256 and 2024 = 54,762, the
latest year it holds. ch4 now uses 2024, because it is the most recent verified value. Every value derived from
M-01 changed; the S2 and W4 values [TAM 3.15 B, SAM 944.6 M, SOM 9.4 M] are withdrawn.

**Rounding rule [one rule for text, tables and figures; set in B008 W4]:** values of 1 billion USD or more are shown
in billions with two decimals; smaller values are shown in millions with one decimal. The rounded values are:
TAM 3.29 B USD per year, SAM 985.7 M USD per year, SOM 9.9 M USD in year 3. Every use must say ILLUSTRATIVE.

## 4. Bottom-up formulas, scope and time base [F-072]
- **TAM** [all large EU enterprises in the population, if each bought one subscription]:
  `TAM = M-01 x M-03 = 54,762 x 60,000 = 3,285,720,000 USD per year`.
- **SAM** [those with a project portfolio, a PMO and digital data]:
  `SAM = TAM x M-02 = 3,285,720,000 x 0.30 = 985,716,000 USD per year`.
- **SOM** [annual revenue in year 3 after launch, if 1 % of the SAM enterprises are paying customers then]:
  `SOM = SAM x M-04 = 985,716,000 x 0.01 = 9,857,160 USD in year 3`. This is about 164 customers
  [54,762 x 0.30 x 0.01 = 164.3].

**Scope of every layer:**
- Population: enterprises with 250 or more persons employed, EU27, 2024.
- Activities: industry, construction and market services, NACE B-S. The Eurostat code `B-S_X_O_S94` excludes
  section O, public administration and defence and compulsory social security, and division S94, membership
  organisations [label returned by the API, S-25]. **Public bodies are therefore outside TAM and SAM**, although
  they own large project portfolios and are the setting of much of the megaproject evidence cited in ch1 and ch3.
  Including them would need a count from another source. K1 decision 2026-12-01: not estimated; ch4 states the exclusion as a declared limitation of the estimate.
- Geography: EU27 only, because it is the verified count that was found. Israel and other markets are not counted.
- Price anchor: none, as stated for M-03.
- Reachability of about 164 customers in year 3: not argued. There are no sales, pilot or interview data. It is
  an assumption, not a forecast.

Assumptions and limits to state in ch4, in an `assumption` box:
- A-01: the scope above. Mixing an EU count with a USD price is a simplification of the illustration.
- A-01b: one subscription per enterprise. Large groups may run several portfolios, and some smaller firms run
  large portfolios. Both effects are ignored.
- A-02 to A-04: as in the table. None is a measured value.

## 5. Sensitivity of the illustration, one assumption at a time [F-073; derived, ILLUSTRATIVE]
Each assumption is varied alone; the other two stay at their base values. **Bounds:** there is no source for any
bound, so each is set by one stated convention: half and double the base value for the price and the capture
share; for the portfolio share, half and one and a half times the base, because double [60 %] would assume most
large enterprises run a PMO with digital data, which nothing in the register supports.

| Assumption | Low | Base | High | SAM at low | SAM at high | SOM at low | SOM at high |
|---|---|---|---|---|---|---|---|
| M-02 portfolio share | 15 % | 30 % | 45 % | 492,858,000 [492.9 M] | 1,478,574,000 [1.48 B] | 4,928,580 [4.9 M] | 14,785,740 [14.8 M] |
| M-03 price, USD per year | 30,000 | 60,000 | 120,000 | 492,858,000 [492.9 M] | 1,971,432,000 [1.97 B] | 4,928,580 [4.9 M] | 19,714,320 [19.7 M] |
| M-04 capture share in year 3 | 0.5 % | 1 % | 2 % | 985,716,000 [985.7 M, unchanged] | 985,716,000 [985.7 M, unchanged] | 4,928,580 [4.9 M] | 19,714,320 [19.7 M] |

Formula for each row: SAM = 54,762 x M-02 x M-03; SOM = SAM x M-04.

**Conclusion that follows from the range.** Each assumption alone moves SOM by a factor of 3 to 4. With all three at
their bounds together, SOM spans 1,232,145 [1.2 M] to 59,142,960 [59.1 M] USD in year 3, a factor of 48. So the
estimate does not fix even the order of magnitude of the obtainable market. It shows only the structure of the
calculation. The price and the capture share move SOM the most [factor 4 each].

## 6. Comparison of the alternatives for the ch4 table and radar [F-066, F-074; FINAL in W5]

**Criteria are needs, not features [Skill rule].** Each criterion states a need of the target users in ch4 s.4.1;
none is a feature that only Sentinel has. Two S2 criteria are removed:
- "Independent challenge of each recommendation": it is Sentinel's own defining feature, on which every
  alternative scored 0 by construction, so it cannot carry a differentiation claim [F-066].
- "Low adoption cost": no column had evidence for it [no price, no integration estimate], and the Sentinel value
  was self-assigned. Adoption cost is discussed in words in ch4, not scored.

| ID | Need [criterion] | Why it is a need |
|---|---|---|
| N1 | A quantified forecast of a cost or schedule overrun | users decide on intervention before a threshold is crossed [ch4 s.4.1.2] |
| N2 | A view of risk across the whole portfolio | the PMO and management review the portfolio, not one project [ch4 s.4.1.1] |
| N3 | Signals combined from several domains [budget, schedule, procurement, resources, milestones] | the problem in ch2 is that the signals are spread across systems |
| N4 | An explanation the decision maker can read | a warning must be understood before it is acted on |
| N5 | Human control before any action | accountability for the decision stays with a person [ch3 human oversight] |

**Scale and evidence rule [same for every column].** 0 = not documented in the source read; 1 = partial or manual,
or claimed only on a marketing page; 2 = documented feature; 3 = central documented feature. Each score follows the
s.2 evidence note: anything listed there as not documented scores 0. A feature stated only on a marketing page
[Planisware, S-29] scores at most 1 and never the maximum. The spreadsheet has no document: its column is the
report's own assumption about a manual process, in which every function is possible only by hand [1] and the
person controls every step [3].

| Need | Spreadsheet [assumption] | Primavera Cloud [S-26] | Planner Agent [S-27, S-28] | Planisware [S-29, vendor claims] | Evidence for each score |
|---|---|---|---|---|---|
| N1 forecast | 1 | 3 | 0 | 1 | Primavera: Monte Carlo quantitative analysis is the documented core of the page. Planner: not documented [s.2]. Planisware: "ML features to predict ... costs, and task durations", vendor claim |
| N2 portfolio view | 1 | 0 | 0 | 1 | Primavera: quantitative analysis is "Projects Only" [s.2 note]. Planner: reports are per plan, portfolio view not documented. Planisware: a PPM suite by its own description, vendor claim |
| N3 several domains | 1 | 1 | 0 | 1 | Primavera: cost and schedule impacts entered by hand in the risk register, partial. Planner: cross-domain signals not documented [s.2]. Planisware: "resource demand, costs, and task durations", vendor claim |
| N4 readable explanation | 1 | 0 | 3 | 1 | Primavera: no generated narrative documented. Planner: generated status reports with a Risks and Blockers section are the documented core. Planisware: an agent interface is claimed, vendor claim |
| N5 human control | 3 | 2 | 2 | 1 | Primavera: the user assigns probability and impact and runs the analysis; nothing acts on its own. Planner: "review and approve content" and direct edits documented. Planisware: "holds every change for your review", vendor claim |

**No aggregate.** The scores are ordinal. No mean, sum or index is computed, and none may be plotted on an interval
axis. The S2 rows "capability mean" and "adoption cost" are withdrawn.

**Sentinel is shown apart, as a design target, not scored.** It is not a product, and scoring it from intent next
to documented products is the F-066 fault. The ch4 table puts the target in a separate text column, and no figure
includes it in a comparison.

| Need | Sentinel design target [proposed, not measured] |
|---|---|
| N1 | a forecast of a threshold breach for each project [objective O1] |
| N2 | the whole portfolio in one review cycle |
| N3 | signals from the five domains combined |
| N4 | a written rationale with each recommendation, and the red-team objections to it |
| N5 | a human approval gate before any action [hypothesis H4] |

**What the evidence shows, and what it does not.** In the documents read, no one alternative covers N1 to N4 at a
documented level together: Primavera documents N1 only, and Planner documents N4 only. Planisware claims all of them,
but on a marketing page only. That is the gap Sentinel targets. It is a positioning hypothesis, limited to three
products and the spreadsheet; products that were not checked may cover it.

**Figure data for the Publisher [FIGURE-SRC, P3]:** the radar shows the four evidence columns on N1 to N5 only,
without a Sentinel series. The positioning scatter has no valid data after this rework [its axes were the ordinal
mean and the self-scored adoption cost], so ch4 no longer includes it. The market-layer figure must use the 2024
values in s.3: TAM 3.29 B, SAM 985.7 M, SOM 9.9 M.

## 7. Limits of the product review and the market estimate [F-074]
- No interviews, survey or willingness-to-pay data: the needs in s.6 and the drivers in ch4 s.4.1.2 are design
  assumptions.
- Three products and the spreadsheet only. Dedicated AI project-risk vendors were not covered; which ones should be
  added was not assessed. K1 decision 2026-12-01: stated in ch4 as a limitation; the comparison claims no full market coverage. monday.com [S-30] was rejected because its page could not be read.
- Planisware rests on a marketing page; its scores are capped at 1.
- The documents were read on 2026-12-01 and describe that date only; Planner Agent was still "rolling out".
- The market estimate rests on one verified count and three assumptions with no anchor [s.4, s.5].

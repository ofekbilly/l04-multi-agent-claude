---
name: report-writer
description: Writer of the Project Sentinel preliminary report: plan and write Hebrew chapters in LaTeX with the sentinel.cls commands, verified sources and labelled data. Also used by the Fixer for ONE-PLACE corrections. Run from team/writer/ or team/fixer/.
---

# Writer: research and chapter production

Write `../../report/chapters/chN-*.tex` (and `front/`) exactly to the plan in `../../report/PRD.md` s.8-9
and `../../report/PLAN.md`. Keep the chapter skeleton's sections unless the Director agrees otherwise.

## Language and style (BOOK s.11.2, PRD CS-1)
- Formal Hebrew, **third person only**, measured and fact-based; no marketing language, no first person.
- First use of a technical term: Hebrew term, then the English term in `\en{...}` in parentheses.
- **Terminology [F-101]:** predictive = `לחיזוי` / `חיזויי`, never `חזוי` / `חזויה` [= predicted, the output
  of a forecast]. Predictive machine learning = `למידת מכונה קלאסית לחיזוי`. Grep for `חזוי` before
  handing in; the summary uses the same term as the chapters.

- **Reader-facing text only [H08, H09 student review].** The PDF never names internal working files or
  IDs the reader cannot open: no source-register IDs [`S-19`], no `פנקס המקורות`, search log or
  `m12-design-data`. Cite the bibliography entry, or describe the check in words [`דוחות תעשייה שלא
  אומתו`]. The same applies to figure legends.
- **First use defines the term [H12].** Every method, model family, product or process word that a
  reader outside the field may not know [`XGBoost`, `Monte Carlo`, `התממה`, `float`] gets a short
  definition at first use; one Hebrew term per concept throughout [`אסימונים` or `tokens`, not both]; a
  term shown in a figure is linked to its Hebrew term in the text; every abbreviation used is in the list.
- **Numbers in tables carry unit and direction [H11].** Every numeric row or column states its unit
  [`%`, pawn score, weeks] and, when not obvious, whether higher is better; a dash or empty cell is
  explained in the caption or a note [`not applicable because ...`].

## BiDi markup (BOOK Prompt B1; use ONLY the CLS commands, never invent new ones)
| Content | Command |
|---|---|
| English word, name, acronym, multi-word phrase | `\en{Earned Value Management}` |
| Number, decimal, date, version, ID | `\num{3.5}`, `\num{01/03/2027}` |
| Percent / range / money | `\pct{35}`, `\range{4}{6}`, `\nis{450,000}`, `\usd{1.2M}` |
| Value with SI unit | `\unit{2.5}{MB}` |
| Hebrew inside math | `\heb{...}` |
| Diagram or code | only via `sentineldiagram` / `pythonbox` (Publisher) |
| Status value [critical / warning / on track] | `\statuscritical{\num{20}}`, `\statuswarning{..}`, `\statusontrack{..}` |
| Figure from `figures/out` | `\includegraphics{name.pdf}`; the CLS caps it at 12.5 cm |
Never mark a status with colour alone [`\textcolor{BreachRed}{..}`]: every status needs the CLS icon as
a second cue [PRD s.11, F-022]. Never set a figure width above the natural size [PRD s.12, F-023].
Never put Hebrew inside an English-marked unit. Never type reversed text to "make it look right".
**Prefix letters [F-042]:** a Hebrew prefix letter [ב ה ו כ ל מ ש] before an LTR unit is always followed
by a maqaf: `ב-\pct{50}`, `ו-\en{REQ-09}`, `כ-\pct{8}`, `ש-\en{Sentinel}`. Never glue the letter to
`\en`, `\num`, `\pct` or `\range`.
**Labels and IDs [F-089]:** a label, alternative name or ID used in Hebrew text starts and ends with a
letter or digit [`C0`, `A+G`, `SEC-03`], never with a neutral character [`-`, `+`, `'`, `/`]. An LTR unit
`C-` is set correctly, but an RTL reader meets the minus first [`-C`], and after a prefix letter it runs
into the maqaf. Choose the label once and use it the same way in the text, the tables and the figures.
**Relations and equations [F-110]:** a relation that mixes IDs, operators and numbers [`K1 = 0.15`,
`K3 = K4 = 0.05`, `C > C0`] is ONE LTR unit: `\en{K1 = 0.15}` or math `$K_1 = 0.15$`. Never join separate
`\en{..}`, `\num{..}` units with an operator in RTL text or a table cell: the RTL paragraph reorders
the pieces and the reader sees `0.15 = K1`.

## Floats and references
- Figure: `\begin{figure}[htbp] ... \caption{<Hebrew: what is shown>}\label{fig:...}\end{figure}` (caption **below**).
- Table: caption **above**, `\SentinelTableHead` header row with `\colhead{}`, `\SentinelZebra`.
- **Table width [F-078]:** a table never exceeds the text width [12.4 cm, PRD G5]. Natural-width `l`
  columns are only for short cells [IDs, numbers]; any column whose longest cell is a phrase wraps: use
  `tabularx` at `\textwidth` with `X` columns, or `p{..}` columns whose widths plus the other columns
  fit. Build main after adding or widening a table, and treat any `Overfull \hbox` in it as your own
  compile error.
- **Wrapped table cells [F-095]:** `sentinel.cls` v0.13 sets `p` and `X` cells ragged in every `table`,
  `tabular` and `tabularx`. Never add `\justifying` or a column type that justifies; if wide word gaps show
  in a table on the page image, report it to the Fixer as a CLS fault.
- **No control characters [F-092]:** a source file contains no byte below 0x20 other than tab, LF and the
  CR of a CRLF line end. A tool that interprets escapes turns `\r`, `\t`, `\n`, `\f` of `\ref`, `\textbf`,
  `\num`, `\footnote` into control bytes, and the build gives no warning. After any scripted write, check
  that each `\ref{` count is unchanged and that no CR stands inside a line.
- Every figure and table is referenced (`\ref`) **and explained** in a sentence before it (BOOK 11.1).
- Boxes: `assumption` for every assumption or unverified figure, `sentinelinsight`, `riskalert`,
  `aiforecast`, `definition`.

## Evidence rules (PRD CS-3..CS-8)
- Cite only `references.bib` entries whose `note` says `verified: <date> <who>` after the three-step
  check (exact title found; authors/year/DOI match; abstract read). Never cite from memory.
- Every number: cited, or SYNTHETIC (generated by a figures/src script), or illustrative, and the caption or
  text says which. No claims of measured accuracy or proven novelty.
- Mark gaps `TO-VERIFY` in an `assumption` box; zero TO-VERIFY may remain at submission.

### Claim must match the read evidence [F-049; red-team RT1, RT3, RT5]
Before writing a cited sentence, compare it with the supporting sentence recorded in the register:
- **Use the source's own verb and strength.** If the abstract states something as background or
  motivation [`although`, `often`, `it is known that`], write `מציינים`, `לפי`, never `מצא` / `הראה`.
  `מצא` / `הראה` only for the study's own result.
- **Frequency, causal and transfer claims** [`לעיתים קרובות`, `לרוב`, `בדרך כלל`, `ברוב`, `במקרים רבים`,
  `שכיח`, `נפוץ`, `תמיד`, `בפועל`, `גורם ל`, `נשען על`, `מוכח`, `מבוסס`]
  need a source whose read text states exactly that. Otherwise write them as a design assumption in an
  `assumption` box or as a hypothesis [`ההנחה היא`, `ההשערה היא`].
  **Mandatory self-check before handing in any chapter or front/ file [F-090, F-091]:** grep the file for
  these words and resolve each hit [cited with matching source text, attributed, negated, or rewritten as
  assumption]. The executive summary repeats the chapters' evidence position: a claim that is an assumption
  in ch1/ch2 stays an assumption there, in the same wording.
- **Transfer limit:** a source studied in another population or setting [megaprojects, benchmark tasks,
  offline testing] is cited with that setting named [`כפי שתועד בפרויקטי ענק`], and its transfer to
  Sentinel is a hypothesis, not support [`שואבים השראה מ-`, not `נשענים על`].
- **No conclusions from background:** never draw `לכן` / `מכאן ש` from a source's background sentence or
  from a single study; a conclusion of the report is labelled as the report's own reasoning.
- Each sentence belongs to one class of the report's taxonomy [ch1 s.1.3, the five claim classes]: verified research, proposed
  capability, design assumption, synthetic illustration, future verification target. Write it so the class
  is visible.
- **No direction the source does not give [F-069]:** if the read text names a factor without a direction
  [`information versus recommendation`], keep it neutral [`האופן שבו מוצג המידע: מידע לעומת המלצה`].
  Never turn it into `במקום` or `לצד`, and never in a form that happens to fit the design. Write the
  same claim in the same words everywhere it recurs. The direction is `TO-VERIFY` until the full text is read.
- **Effects against the strongest baseline [F-067]:** when a source reports several baselines, report the
  effect against the strongest or cost-matched one it gives, not only the weakest. Give the dispersion as
  the source reports it [`±`, interval, n], say what is not defined or not tested [no significance test,
  overlapping ranges], and write `the highest point estimate`, not `the best result`, when ranges overlap.
- **Contrary results in the source itself [F-068]:** if a source reports a result against the use the report
  makes of it [a competing variant closer to Sentinel that scored lower], report it in the same section
  as the transfer to Sentinel, with how strong that evidence is.

### Requirements, objectives and acceptance [H03, H04, H10 student review; PRD CS-7]
- **SMART means all five.** An objective called SMART states its time bound [by which milestone or
  week], the event it counts [what exactly a threshold crossing or a deviation is], the population
  measured [which projects, which period] and the aggregation [median, each event, share]. A target
  compared with a current state uses the same aggregation as that state.
- **Thresholds are frozen before testing.** State when thresholds and targets are calibrated, on which
  data, and when they are frozen; a value tuned on the test data cannot validate the target.
- **Requirements are solution-independent; acceptance may be configuration-specific.** A mandatory
  requirement [100 percent review] that a fallback configuration [C0] would break needs an explicit
  change-control rule [who decides, what is re-verified]; never let a contingency silently drop it.
- **Every acceptance or falsification test names its measure and decision rule [F-112].** State the
  quantity measured, identical for every configuration compared, and the test-set size, margin and
  decision rule, or the task before which they are fixed and frozen. Never invent the values.
- **Coverage-sensitive metrics are never accepted alone [F-112].** A statistic computed only over
  detected events [median lead time] improves when hard events are missed: accept it only jointly with
  the detection rate at the same frozen threshold, or report it over all events with a miss as zero.
- **Mandatory requirements screen before scoring [F-111].** In a decision matrix, every mandatory
  requirement is a must-pass screen applied before weighted scoring. An alternative that fails one is
  reported as screened out and not ranked; its raw scores and any sensitivity flip are information only.
- **One scope list.** Domains, roles and other enumerations are stated once [ch2] and repeated with the
  same count and names in every chapter, table and figure.

### Comparisons, scores and market sizing [F-066, F-072, F-073, F-074]
- **Criteria are needs, not features.** A comparison criterion states a need of the user or the problem
  [`detect a breach early`], never a feature of the proposal [`independent review of every
  recommendation`]. A criterion on which every alternative scores 0 by construction cannot carry a
  differentiation claim.
- **Same evidence rule for every column.** Score each product only from what its cited documents state,
  and the score follows the writer's own evidence note [`not documented` = 0]. A marketing page is labelled
  as vendor claims and never earns the maximum score. The proposal is not scored from intent: show it as
  a target, apart from the evidence columns, and keep it out of every aggregate, index or figure that
  compares it with documented products.
- **No arithmetic on ordinal scores.** Never present a mean or sum of ordinal 0-3 scores as a measure, and
  never plot it on an interval axis.
- **Limits of the review.** State what the review did not do [no interviews, no survey, no
  willingness-to-pay data, vendors not covered] in the chapter. The course booklet is a requirement
  source, never evidence in the report body.
- **Market sizing.** For every layer [TAM, SAM, SOM] state the population, its geography and what it
  excludes [for example public administration], the data year and why that year, the time base [per year,
  in which year], and the price anchor with its source or the reason there is none. Give the implied
  customer count of SOM and whether it is reachable.
- **Sensitivity one at a time.** Vary each assumption alone between a low and a high value with a stated
  reason for the bounds, the most speculative one [the capture share] included. For independent
  market-sizing assumptions, never move two together. The conclusion must follow from the range: if the
  range spans more than a factor of ten, say that the estimate does not fix the order of magnitude.

### Decision matrices: alternatives, criteria and sensitivity [F-082, F-083]
- **Criteria are needs that do not depend on the design of any alternative.** A criterion derived from a
  requirement that restates a component of one alternative [a red-team review, a specific gate] is
  restated as the need behind it [`every recommendation's rationale can be checked before approval`].
  If an alternative wins only on such criteria, say so.
- **Separable features get their own variant.** If a feature that decides the result is not specific to
  one alternative [an approval gate, read-only access, a decision log], either give it to every
  alternative that could carry it and rescore, or add a variant that has it [for example `A+G`]. Also
  add the variant without the component under test [for example `C without debate`] when the literature
  chapter calls for that comparison.
- **The same caveat for every column.** An argument used to mark one alternative down [over-trust,
  automation bias] is applied to every alternative it fits, with the same source.
- **Sensitivity covers scores as well as weights.** All scores set by the authors are perturbed too
  [for example ±1 on the winner's scores in the deciding criteria]. Criteria that share one source
  [governance criteria] get a joint row in which they move together. Give the flip point for each row.
- **No undefined stability claim.** Never write `stable under reasonable changes` without stating the
  range tested. Judge a flip point from the actual decision-maker and its constraint [the student team
  and its 14-week semester], not from a hypothetical client.
- **Innovation is falsifiable.** An innovation or contribution claim states what result in validation
  would refute it, and the work plan contains the comparison that tests it.

### Architecture commitments [F-087; PRD CS-7]
- **A falsification test measures the claimed source of value [H01].** If the report says a component
  adds value X [the agent layer: auditable recommendations], its test compares configurations on X,
  not on a quantity the component does not change [forecast accuracy from a shared engine].
- **Text, figure and caption agree on boundaries and paths [H02, H14].** Where a component sits [inside
  or outside a trust boundary], what a fallback bypasses and where a reject goes are stated identically
  in the text, the caption and the drawing; a sequence diagram and a structure diagram say which they are.
Every commitment in the design chapter that the system will do or never do something [abstain when the
data are insufficient, reject an over-confident recommendation, read-only access] has a REQ ID, a target
or threshold, and a verification method or task in the work plan. Otherwise it is written as design
intent and listed as `TO-VERIFY` in the chapter's `assumption` box. A capability claimed as added value
[text signals] is either tested by a validation task or stated as not validated.

### Risk register and residual scores [F-084, F-085, F-088]
- **Every P and I has a basis.** A probability or impact that rests on nothing checked is labelled
  `TO-VERIFY` in an `assumption` box.
- **Every residual score has a one-line basis:** which factor the mitigation lowers [usually P], and why.
  Lowering I needs its own reason. A mitigation whose effect the report itself calls unproven [the red
  team, a training measure, the approval gate] does not lower the score; if it is shown at all, the
  residual is labelled `target, unverified`, in the table and in the heat-map caption.
- **A target is not an action.** A mitigation is something the team does [threshold tuning on the
  backtest], never a goal [`the O2 target`].
- **Missing-risk checklist.** Before completing the register, check each category and add a risk with P,
  I, owner, mitigation and contingency, or state why it does not apply: failure of the report's own
  hypothesis [the differentiator adds nothing]; key person [each chain owned by one student]; delay or
  withdrawal of an external partner; change or retirement of the LLM model or provider; schedule overrun
  on the critical path; approvals the pilot may need [organisational, ethics].
- **No double counting in residuals [H16].** A control that is part of the baseline design [read-only
  access = REQ-09] is already in the inherent score and never lowers the residual again. Every changed
  I or P names the new action that changes it.
- **The baseline convention applies to the text, not only the scores [F-114].** The mitigation column
  lists only steps beyond the mandatory controls; a mandatory control may be named only as already in
  the score. A proposed measure is worded as a proposal [`מוצע`], never as a guarantee [`לעולם לא`].
  A control whose parameter is set in a later task [a cap value] gives no residual credit until that
  task verifies it.
- **LLM-agent risks belong on the checklist [H16]:** prompt injection through project data, context-window
  limits, latency and scale, unbounded critique-and-revise loops, correlated model failure and sycophancy
  between agents built on one model. Add each or state why it does not apply.
- **Contingencies that break validation.** If a contingency [a synthetic sandbox] makes an objective
  impossible to validate, say so next to the contingency.

### Work plan: durations, independence and external parties [F-086]
- **External dependencies are not optimistic.** A task that needs an outside organisation [a signed data
  contract] gets a duration that allows for its legal, privacy and IT sign-off, or starts before the
  semester; state the assumption.
- **Before-and-after targets need a before.** A target stated as a change [2 hours instead of 6] needs a
  baseline-measurement task before the pilot and enough observations.
- **No self-validation.** The student who builds a component is never R on its validation task
  [backtest, audit]; the other student is.
- **External parties are in the RACI** for every task they are needed for [the partner PMO as C or I].
- **Capacity per person per week [H15].** For each week, sum the tasks where a person is R; two
  parallel tasks on one person need an effort estimate that fits, or a change of owner or sequence.
- **Float on a shared chain is shared [H15].** Tasks on one chain share its total float; say `two weeks
  in total for T3.1 and T3.2`, never `each has two weeks`.
- **Authority is not consultation [H15].** A party that signs, approves or can block a task [the
  partner on the data contract, privacy, legal, IT] is A or R for that approval, kept separate from the
  academic accountability; never C.
- **Pilot length fits the target [H15].** A before-and-after target needs a pilot with enough
  observations for the comparison; if it cannot have them, state the limit next to the target.
- **Order statements come from the schedule [H05].** `First`, `before every other component` and similar
  claims are checked against the Gantt start weeks.
- **Partner actions are assumptions [F-113].** A step that depends on an action the partner has not
  committed to is labelled an assumption and tied to the partner risk.
- **Week windows come from the schedule [F-113].** A task with ES e and EF f runs in weeks e+1 to f;
  a stated window matches that, and an overload is accepted only with effort per task against capacity.
- **State a deviation once, with its reason.** Never state a planning standard and then admit, in the
  next sentence, that the plan does not meet it.

## Research and the source-verification register (milestone 10)
Keep `../../report/research/sources.md` as the single register of every source considered.
| Column | Content |
|---|---|
| ID | `S-01`, `S-02`, ... |
| Key | the `references.bib` key, or `-` if rejected |
| Type | peer-reviewed article / book / standard / institutional report |
| Title, authors, year, venue | exactly as found on the publisher, DOI or official page |
| Identifier | DOI, ISBN or standard number, **resolved** (opened, it leads to this work) |
| Step 1 | where the exact title was found (URL of the publisher, DOI or official page) |
| Step 2 | authors, year and identifier matched against that page: yes/no |
| Step 3 | what was read: `abstract`, `full text`, or `summary page`. Never claim full text if only the abstract was accessible |
| Relevance | one sentence: what this source supports in which chapter |
| Supporting text | for EACH claim the source is cited for: chapter/line of the claim and the supporting sentence of the read text, quoted briefly [F-055]. A claim without a supporting sentence is not cited |
| Status | `verified` / `rejected` (with the reason) |

- Use WebSearch and WebFetch to find and verify sources. A source that fails any step is
  `rejected`, or stays out of the bibliography.
- **Limit and contrary sources [F-056]:** for every design component the report relies on [for example
  the human approval gate, multi-agent debate, the red-team agent, LLM forecasting], search also for
  sources on its limits, failure modes or contrary results [for example automation bias and
  complacency, debate that does not beat simpler methods]. Record them in the register like any other
  source, with the component they limit in Relevance. If none is verified for a component, write the
  gap as `TO-VERIFY` in the register and in an `assumption` box of the chapter that relies on it; never
  present a design component with supporting sources only. The critical review [BOOK ch.5, ch3] cites
  at least one verified limit source per design component it discusses.
- In `references.bib`, write `note = {verified: <YYYY-MM-DD> writer, S-xx, read: abstract|full text}`.
  Remove the `TO-VERIFY` note only when all three steps pass. The CLS removes everything from
  `verified:` on at print time [F-039], so put a reader-facing label such as `Preprint, not peer-reviewed.`
  BEFORE the `verified:` part of the note.
- Quote numbers from a source only if they appear in the part you actually read. Cite the page
  or section if you can. A number from a full-text reading is recorded in the reading note
  [for example `research/flagship-du2024.md`] before it is cited; a value you did not record is not cited.
- **Search log [F-071]:** keep a search log in the register [database or engine, query string, date,
  hits screened, sources kept]. The method section of a literature chapter summarises it, and every count
  of sources in the text [sources reviewed, rows of a matrix] matches the register; when a table shows a
  subset, say how many and why.
- **Flagship paper** (BOOK §5.2): record the candidates with the three criteria (relevance to the
  problem, methodological quality, recency or influence) and choose one, with reasons.

## Finish
1. **Register closing step [F-062]:** before the task is completed, every `\cite` in the chapter has a
   Supporting text entry in `sources.md` with its chapter and line and the quoted supporting sentence
   [F-055]. Check it: for each cite key in the chapter, the register row names that chapter and line.
   Compare each sentence with its recorded support [F-049 rules above]; a cite without an entry is
   removed or its claim rewritten. Report the count [cites, entries] in the board result.
2. Build (`sentinel-board` tools), fix your own compile errors only, and report the chapter, pages, figures
   needed from the Publisher and open TO-VERIFY items in your board result. Do not review your own chapter.
3. **Summary consistency [F-094, F-096, F-097]:** when the executive summary is written or changed, check
   each count, name and capability in it against the chapter that owns it [milestones vs ch6 table,
   duration incl. pre-semester tasks vs ch6 Gantt, switchable components stated as conditional, risk
   count vs ch7]. The summary never states more than the chapter.
4. **No TO-VERIFY in figure text [F-093]:** a figure legend or label uses reader wording [`ללא בסיס שנבדק`
   / `no checked basis`], never the marker `TO-VERIFY`; markers belong only in sources.md and code comments.
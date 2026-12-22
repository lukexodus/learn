## Daubert Hearings and Admissibility Challenges


### Purpose and Scope

A Daubert hearing is a pretrial or trial-stage proceeding in which a court decides, as gatekeeper, whether expert testimony meets the threshold for admissibility before the fact-finder hears it. For forensic accountants and financial experts, the same framework governs challenges to damages models, business valuations, fund-tracing analyses, accounting-standards opinions, and data-analytics work. This reference covers the legal framework, the structure of admissibility motions and hearings, the grounds on which financial experts are most often challenged, how to prepare for or mount a challenge, and emerging issues such as AI-assisted analysis.

**Note:** This material is educational and describes common practice in U.S. federal courts. State law, local rules, circuit precedent, and individual judges' practices vary, and arbitral or regulatory forums often apply looser standards. It is not legal advice. The retaining attorney controls legal strategy and the filing of motions.

**Key Points**

- Admissibility is a threshold question decided by the judge. Weight and credibility are decided by the fact-finder.
- The proponent of the testimony bears the burden of showing, by a preponderance of the evidence, that each requirement is met.
- Challenges to financial experts cluster around a small set of themes: unsupported assumptions, insufficient or unreliable data, unreliable method, unreliable application, ill-fitting opinions, and opinions that stray into legal conclusions.
- Exclusion can be total, partial, or conditional. Excluding a damages expert frequently has dispositive consequences for the case.

---

### Legal Foundations

| Authority | Core Holding or Function | Relevance to Financial Experts |
| --- | --- | --- |
| *Frye v. United States* (D.C. Cir. 1923) | Novel scientific evidence must be generally accepted in the relevant field. | Still the test in some states. Rarely decisive for accounting methods that are long established. |
| *Daubert v. Merrell Dow Pharmaceuticals* (U.S. 1993) | Federal Rules of Evidence superseded *Frye* in federal court. Judges must ensure expert testimony is relevant and reliable. | Origin of the gatekeeping role. |
| *General Electric Co. v. Joiner* (U.S. 1997) | Abuse-of-discretion review of admissibility rulings. A court may exclude an opinion when too great an analytical gap separates the data from the opinion, and need not accept the expert's say-so (*ipse dixit*). | Basis for challenging projections that do not follow from the underlying data. |
| *Kumho Tire Co. v. Carmichael* (U.S. 1999) | Gatekeeping applies to all expert testimony, including technical and experience-based. | Makes the framework applicable to accountants, appraisers, and economists. |
| *Comcast Corp. v. Behrend* (U.S. 2013) | In the class-certification setting, a damages model must measure only damages attributable to the theory of liability. | Frequently cited when a damages model does not isolate the effects of the alleged wrong. |
| Fed. R. Evid. 702 (amended eff. Dec. 1, 2023) | Codifies the standard and states that the proponent must show it is more likely than not that each requirement is met. | Central text for every challenge. |
| Fed. R. Evid. 104(a) | The court decides preliminary questions of admissibility. It is not bound by the rules of evidence, except privilege, when doing so. | Allows hearsay and other material at the hearing itself. |
| Fed. R. Evid. 403 | Relevant evidence may be excluded if its probative value is substantially outweighed by unfair prejudice, confusion, or waste of time. | Used against opinions that mislead through false precision or labeling. |
| Fed. R. Evid. 703 and 705 | Experts may rely on facts or data that experts in the field reasonably rely on. The expert may be required to disclose the underlying facts on cross-examination. | Limits "conduit" testimony that merely repeats another expert's work. |
| Fed. R. Evid. 706 | The court may appoint its own neutral expert. | Occasionally used where competing financial experts diverge sharply. |
| Fed. R. Civ. P. 26(a)(2), 26(e), 37(c)(1) | Governs expert disclosure and report contents, the duty to supplement, and exclusion for nondisclosure unless substantially justified or harmless. | Procedural grounds for exclusion that sit beside Rule 702. |
| Fed. R. Crim. P. 16(a)(1)(G) | Governs expert disclosures in federal criminal cases. | Relevant in white-collar prosecutions. |

#### Text and Structure of Rule 702

In substance, Rule 702 permits a qualified witness to give opinion testimony if the proponent demonstrates it is more likely than not that:

- **(a)** the expert's specialized knowledge will help the trier of fact understand the evidence or determine a fact in issue;
- **(b)** the testimony is based on sufficient facts or data;
- **(c)** the testimony is the product of reliable principles and methods; and
- **(d)** the opinion reflects a reliable application of those principles and methods to the facts of the case.

The 2023 amendment was adopted because the Advisory Committee concluded that many courts had treated the sufficiency of an expert's factual basis and the application of the method as questions of weight. The amended text and the Committee's note signal that these are admissibility questions the proponent must establish. [Inference] Judicial practice remains uneven after the amendment, so counsel should review recent decisions from the controlling circuit and the specific judge.

#### The Daubert Factors and the Advisory Committee's Additional Considerations

The original non-exclusive factors are:

1. Whether the theory or technique can be, and has been, tested.
2. Whether it has been subjected to peer review and publication.
3. The known or potential error rate.
4. The existence and maintenance of standards and controls.
5. General acceptance in the relevant community.

The Advisory Committee's note to the 2000 amendment adds further considerations frequently applied to financial experts:

- Whether the expert's work grew out of research independent of litigation.
- Whether the expert unjustifiably extrapolated from an accepted premise to an unfounded conclusion.
- Whether the expert adequately accounted for obvious alternative explanations.
- Whether the expert used the same intellectual rigor in court as in professional practice.
- Whether the field of expertise is known to reach reliable results for the type of opinion offered.

These factors are flexible. For accounting and valuation work, courts commonly shift emphasis from testability and error rate toward adherence to professional standards, use of recognized methodologies, documented data sources, and the rigor of the application.

---

### Gatekeeping Analysis for Financial Experts

```mermaid
flowchart TD
    A["Expert report served"] --> B["Expert deposition"]
    B --> C["Admissibility motion filed per scheduling order"]
    C --> D["Opposition and reply briefs"]
    D --> E{"Hearing needed?"}
    E -->|"No"| F["Ruling on the papers"]
    E -->|"Yes"| G["Daubert hearing: live testimony and argument"]
    G --> H["Court findings under Rule 104(a)"]
    F --> H
    H --> I["Admit in full"]
    H --> J["Limit or partially exclude"]
    H --> K["Exclude in full"]
    J --> L["Trial: motions in limine and voir dire"]
    I --> L
    K --> M["Summary judgment risk or substitute expert request"]
    L --> N["Appeal: abuse-of-discretion review"]
    M --> N
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 390" width="720" height="390" role="img" aria-labelledby="t2">
<title id="t2">Rule 702 Gatekeeping Analysis (svg_diagram)</title>
<rect x="0" y="0" width="720" height="390" fill="#ffffff" stroke="#cccccc" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">Rule 702 Gatekeeping Analysis (svg_diagram)</text>
<rect x="40" y="44" width="660" height="40" fill="#f3f3f3" stroke="#666666" />
<text x="370" y="69" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Proponent must show each requirement is more likely than not (Rule 104(a))</text>
<g font-family="Arial, sans-serif" font-size="12">
<rect x="40" y="110" width="150" height="110" fill="#eaf3ff" stroke="#3b6fb6" />
<text x="115" y="132" text-anchor="middle" font-weight="bold">702(a) Helpfulness</text>
<text x="115" y="156" text-anchor="middle">Qualified expert</text>
<text x="115" y="174" text-anchor="middle">Opinion fits the</text>
<text x="115" y="192" text-anchor="middle">issue in dispute</text>
<rect x="210" y="110" width="150" height="110" fill="#eaf3ff" stroke="#3b6fb6" />
<text x="285" y="132" text-anchor="middle" font-weight="bold">702(b) Basis</text>
<text x="285" y="156" text-anchor="middle">Sufficient facts</text>
<text x="285" y="174" text-anchor="middle">or data from</text>
<text x="285" y="192" text-anchor="middle">reliable sources</text>
<rect x="380" y="110" width="150" height="110" fill="#eaf3ff" stroke="#3b6fb6" />
<text x="455" y="132" text-anchor="middle" font-weight="bold">702(c) Method</text>
<text x="455" y="156" text-anchor="middle">Reliable principles</text>
<text x="455" y="174" text-anchor="middle">and methods</text>
<text x="455" y="192" text-anchor="middle">(Daubert factors)</text>
<rect x="550" y="110" width="150" height="110" fill="#eaf3ff" stroke="#3b6fb6" />
<text x="625" y="132" text-anchor="middle" font-weight="bold">702(d) Application</text>
<text x="625" y="156" text-anchor="middle">Method reliably</text>
<text x="625" y="174" text-anchor="middle">applied to the</text>
<text x="625" y="192" text-anchor="middle">facts of the case</text>
<line x1="115" y1="220" x2="115" y2="248" stroke="#666666" />
<line x1="285" y1="220" x2="285" y2="248" stroke="#666666" />
<line x1="455" y1="220" x2="455" y2="248" stroke="#666666" />
<line x1="625" y1="220" x2="625" y2="248" stroke="#666666" />
<rect x="40" y="248" width="660" height="34" fill="#fff6d6" stroke="#b08a00" />
<text x="370" y="270" text-anchor="middle" font-weight="bold">Court's ruling on admissibility</text>
<line x1="150" y1="282" x2="150" y2="316" stroke="#666666" />
<line x1="370" y1="282" x2="370" y2="316" stroke="#666666" />
<line x1="590" y1="282" x2="590" y2="316" stroke="#666666" />
<rect x="60" y="316" width="180" height="50" fill="#e8f6e8" stroke="#3a8a3a" />
<text x="150" y="346" text-anchor="middle">Admit in full</text>
<rect x="280" y="316" width="180" height="50" fill="#fff1e6" stroke="#c4661f" />
<text x="370" y="346" text-anchor="middle">Limit or partially exclude</text>
<rect x="500" y="316" width="180" height="50" fill="#fde8e8" stroke="#b03a3a" />
<text x="590" y="346" text-anchor="middle">Exclude in full</text>
</g>
</svg>

#### Prong-by-Prong Application

| Rule 702 Element | Typical Questions the Court Asks | Forensic Accounting Illustrations |
| --- | --- | --- |
| Qualification | Does the education, credential, or experience match the specific opinion? | A CPA offering a business valuation in an industry never worked in; a valuation specialist offering opinions on audit standards of care. |
| Helpfulness and fit | Does the opinion address an issue the fact-finder must decide, in a way jurors cannot easily do themselves? Does it match the legal theory? | A damages model that measures harm from all causes when only one is actionable; an opinion that merely restates arithmetic. |
| Sufficient facts or data | Is the factual foundation adequate and from reliable sources? | Projections built on two quarters of data; reliance on management's unaudited spreadsheet without testing it to source records. |
| Reliable principles and methods | Is the approach recognized, standards-based, and consistently followed? | Net worth method, bank deposits method, specific-items tracing, discounted cash flow, comparable-company analysis, before-and-after lost-profits analysis. |
| Reliable application | Did the expert actually follow the method, correctly, on these facts? | Arithmetic or formula errors that drive the result; cherry-picked comparables; selectively excluded periods; undisclosed changes in the model. |
| Not a legal conclusion | Does the opinion tell the fact-finder what result to reach or what the law requires? | Opinions that conduct was "fraudulent," that a party "intended" to deceive, or that a contract was "breached." |

**Refresher on terms used above:** The *net worth method* infers unreported income by comparing changes in net worth plus expenditures to reported income. *Specific-items tracing* follows individual transactions through documents. A *but-for analysis* estimates what would have happened absent the alleged wrong and compares it with actual results.

---

### Procedural Lifecycle

#### Timing and Mechanics

1. **Disclosure.** The report must be served by the deadline in the scheduling order or, absent one, generally at least 90 days before trial (Fed. R. Civ. P. 26(a)(2)(D)). Rebuttal reports are generally due 30 days after the other party's disclosure unless the court orders otherwise.
2. **Deposition.** The expert deposition builds the record on which most challenges rest. Testimony about assumptions, data limitations, and alternative scenarios often becomes the core of the motion.
3. **Motion.** The scheduling order sets the deadline. Local rules may limit page counts or require meet-and-confer steps.
4. **Briefing.** The movant identifies specific opinions and specific deficiencies. The proponent responds with declarations, supporting literature, and the expert's own explanation.
5. **Hearing.** Whether to hold one is generally within the court's discretion. Courts may rule on the papers if the record is adequate.
6. **Ruling.** The court may exclude, admit, limit, or defer to trial. Detailed findings are common and help on appeal, though requirements vary by circuit.
7. **Trial.** Rulings may be revisited. Opponents often renew objections through motions in limine or voir dire on qualifications before the expert gives testimony.
8. **Appellate review.** Rulings are generally reviewed for abuse of discretion, which gives trial courts wide latitude. Failure to perform any gatekeeping can itself be error.

#### Variations by Setting

| Setting | Practical Differences |
| --- | --- |
| Jury trial | Hearing held outside the jury's presence. Gatekeeping is most rigorous because the jury cannot "unhear" excluded material. |
| Bench trial | Courts are often more willing to admit and then assign weight, since the judge is both gatekeeper and fact-finder. Practice varies. |
| Class certification | Circuits differ on whether and how strictly expert admissibility standards apply at certification. Verify controlling circuit law. |
| Summary judgment | Exclusion of the sole damages or causation expert frequently results in judgment for the opponent on that element. |
| Criminal case | Rule 16 disclosure standards apply. Separate Confrontation Clause issues can arise when an expert relays another analyst's out-of-court statements for their truth. |
| Arbitration and regulatory hearings | Evidence rules are typically relaxed. Reliability arguments still carry persuasive force but are framed as weight or procedural objections. |
| State court | Standards differ by state (see table below). |

#### State Standards (Illustrative; Verify Current Law)

| Approach | Examples |
| --- | --- |
| Daubert-style | Federal courts and a majority of states, including Delaware and, since 2019, Florida. |
| *Frye* general acceptance | New York, Illinois, Pennsylvania, Washington. |
| Hybrid or state-specific | California (court gatekeeping with state-specific case law), Texas (the *Robinson* reliability framework). |

---

### The Daubert Hearing

#### Typical Structure

1. **Preliminary matters.** The court identifies the challenged opinions and any stipulations. Parties may narrow the dispute.
2. **Proponent's foundation.** The expert is qualified, describes the engagement, and explains the method, data, and application.
3. **Challenger's examination.** Opposing counsel tests the foundation with leading questions. The hearing is before the judge alone, so the tone is more technical than before a jury.
4. **Court questioning.** Judges frequently question experts directly about methodology, assumptions, and sensitivity.
5. **Argument.** Counsel tie the record to each Rule 702 element.
6. **Ruling.** The court rules from the bench or in a written order.

Because Rule 104(a) frees the court from strict evidence rules at this stage, parties commonly submit declarations, treatises, and summary exhibits. Illustrative aids and summaries of voluminous records are governed by Fed. R. Evid. 107 and 1006, both amended or added effective December 1, 2024. Every figure presented should tie to the report and working papers.

#### What the Proponent's Expert Must Be Able to Show

- A clear description of the methodology, in plain terms, and why it is appropriate for the question.
- Authorities showing the method is recognized, such as professional standards, practice aids, treatises, or peer-reviewed literature.
- Source documents for every material input, and testing of data supplied by clients or counsel.
- The steps taken to apply the method, in enough detail that another qualified expert could reproduce the result.
- Alternatives considered, why they were rejected, and sensitivity results showing how the conclusion moves when key assumptions change.
- The expert's role as independent, including what was assumed on instruction from counsel and what was independently determined.
- Acknowledged limitations and the effect, if any, on the opinion.

**Example: Foundation Testimony at a Hearing (Excerpt)**

```text
Q: Dr. Rivera, what method did you use to estimate lost profits?
A: A before-and-after analysis with a growth benchmark. I measured the
   company's performance before the alleged interference, projected a
   but-for path, and compared it with actual results.

Q: Why did you choose a growth rate of 12%?
A: It reflects the company's three-year average before the event, adjusted
   for the market data in Exhibit 9. I also tested 3% and 8% as sensitivity
   cases, and the results are on page 41 of my report.

Q: What did you do about the loss of the Hartwell account in Year 2?
A: I identified it as a separate cause unrelated to the defendant's conduct
   and removed its revenue from the but-for projection, which lowered my
   original figure by about 14%.

Q: Which professional standards or texts guide that approach?
A: The AICPA's forensic and valuation practice aids and the damages
   treatises I list in Appendix C.
```

---

### Grounds for Exclusion Common to Financial Experts

| Ground | Description | Mitigation Practice |
| --- | --- | --- |
| Unsupported assumptions | Key inputs (growth, margin, discount rate, market share) lack an evidentiary source. | Cite data for each assumption. Distinguish assumptions from counsel versus independently derived ones. |
| Analytical gap (*ipse dixit*) | The conclusion rests on the expert's assurance rather than on the data or method. | Explain how the data leads to the opinion step by step. |
| Insufficient or unreliable data | The expert relied on summaries, estimates, or client-supplied figures without testing. | Trace to source records, disclose data limits, and document gaps. |
| Failure to account for alternative causes | The model attributes all loss to the defendant. | Disaggregate causation factors and quantify non-actionable contributors. |
| Cherry-picking | Favorable periods, comparables, or transactions used while unfavorable ones are omitted without explanation. | Document selection criteria before computing results and apply them consistently. |
| Methodology departures | The expert claims to follow a recognized method but deviates or changes it for the litigation. | State and justify every deviation. Show consistency with prior professional practice. |
| Hindsight | Information unknown at the valuation or breach date is used. | State the as-of date and filter inputs accordingly. |
| Double counting | Overlapping categories (e.g., lost profits and diminution in value) are both claimed. | Reconcile categories in a single bridge schedule. |
| Legal conclusions and credibility | Opinion on intent, guilt, or truthfulness of witnesses. | Confine opinions to financial facts and patterns. |
| Overreach beyond expertise | Opinions outside the expert's discipline. | Match each opinion to a documented qualification or retain a second expert. |
| Mathematical or clerical errors | Formula errors or unreconciled schedules that affect results. | Independent review and tie-out before service. Correct errors promptly and formally. |
| Late or undisclosed opinions | New theories after the deadline. | Disclose fully in the report. Seek leave of court to supplement when needed. |
| Black-box models | Spreadsheets or software the expert cannot explain or reproduce. | Maintain versioned working files, formulas visible, and a logic memo. |
| Rule 403 concerns | Misleading precision or confusing labeling (e.g., calling an estimate "forensic proof"). | Use neutral labels and present ranges where uncertainty is material. |

#### Weight Versus Admissibility

Traditionally, vigorous cross-examination, contrary evidence, and the burden of proof are the tools for attacking shaky but admissible evidence. The distinction is where courts disagree most. A dispute about which of two reasonable inputs is better (for example, a 9% versus 10% discount rate, each supported by data) is usually weight. A dispute about whether any reliable basis exists for the input at all goes to admissibility. After the 2023 amendment, the proponent should expect to be asked to show a sufficient basis, not merely a plausible one.

---

### Worked Example: Challenge to a Lost-Profits Projection

**Fact pattern.** A plaintiff's expert projects lost profits for three years following an alleged breach. The company had $20.0 million of revenue in the base year, and the expert projects 12\% annual growth based on the two years preceding the breach. Industry growth over the same period was 3\%. The expert applies a 35\% contribution margin and a 10\% discount rate, assumes actual post-breach revenue stayed flat at $20.0 million, and does not address a documented loss of a major customer unrelated to the defendant.

The present value of lost profits is:

$$PV_{LP}=\sum_{t=1}^{n}\frac{\left(R_t^{BF}-R_t^{A}\right)\times CM}{(1+r)^t}$$

where $R_t^{BF}=R_0(1+g)^t$ is but-for revenue, $R_t^{A}$ is actual revenue, $CM$ is the contribution margin, $r$ is the discount rate, and $g$ is the growth rate.

**Output**

| Scenario | But-For Growth | Lost Revenue (Yr 1 / 2 / 3) | Present Value of Lost Profits (approx.) |
| --- | --- | --- | --- |
| Expert's model | 12% | $2.40M / $5.09M / $8.10M | $4.36 million |
| Industry-benchmark sensitivity | 3% | $0.60M / $1.22M / $1.85M | $1.03 million |

The difference of roughly $3.33 million, or about 76% of the expert's figure, shows how much of the result depends on a single assumption supported by two years of data. This is the pattern on which many admissibility motions are built.

**Likely arguments.**

- *Challenger:* The 12% rate is an unjustified extrapolation from a short history. The expert ignored the market rate and an obvious alternative cause, so the opinion fails Rule 702(b) and (d).
- *Proponent:* The rate comes from the company's own record, the expert tested alternative rates, and the choice among reasonable inputs goes to weight.

[Inference] A court is more likely to exclude or limit the projection if the expert cannot explain why 12% was preferable to the benchmark and did not address the lost customer. A court is more likely to admit it if the expert documents the reasoning, shows the customer-loss adjustment, and presents the sensitivity analysis. Outcomes differ by judge and jurisdiction.

---

### Preparing for a Challenge

**Key Points: For the Proponent and Its Expert**

1. **Build the reliability record from the start.** Document the method, sources, and decisions as the work progresses, not after a motion is filed.
2. **Draft the report as an admissibility document.** State the method, the data, and the reasons for each major choice. Reports that read as conclusions without reasoning are vulnerable.
3. **Run and retain sensitivity analyses.** Be ready to explain how the result changes under reasonable alternatives.
4. **Separate assumptions from findings.** Label items supplied by counsel and explain why reliance is reasonable.
5. **Test client data.** Reconcile to bank, tax, and third-party records where possible. Disclose any limits.
6. **Align with professional standards.** Identify the standards and practice aids that apply, and follow them.
7. **Prepare an independent quality review.** A reviewer who did not work on the engagement should check formulas and schedules.
8. **Prepare for a cure scenario.** Understand what the court may allow by way of supplementation and what must be requested by motion.
9. **Prepare a short, plain-language explanation.** Judges respond well to a clear, structured account of the method.

**Key Points: For the Challenger and the Critique Expert**

1. **Isolate specific opinions.** Challenge each opinion and its basis, not "the expert" in general. Courts are more receptive to targeted motions and may admit what is not specifically challenged.
2. **Use the deposition.** Admissions about unverified data, untested assumptions, and discarded alternatives are the strongest material.
3. **Retain a rebuttal or consulting expert** to identify methodological deviations and to quantify the effect of corrections.
4. **Show materiality.** Demonstrate that the flaw changes the result, not that it exists.
5. **Link the flaw to the rule.** Identify the Rule 702 element and tie the facts to the relevant case law.
6. **Check the disclosure record.** Opinions beyond the report, or late data, may be excluded under Rule 26 and Rule 37(c)(1).
7. **Seek alternative relief.** Request partial exclusion, limits on terminology, or a hearing if the court is inclined to admit.
8. **Preserve the record.** Obtain a ruling, make offers of proof where necessary, and renew objections at trial.

**Example: Typical Components of an Admissibility Motion**

```text
1. Introduction and summary of the specific opinions challenged
2. Background: engagement, report, deposition testimony
3. Legal standard: Rule 702 (as amended), Rule 104(a), controlling circuit law
4. Argument:
   a. Qualification (if contested)
   b. Insufficient facts or data (Rule 702(b))
   c. Unreliable method (Rule 702(c))
   d. Unreliable application (Rule 702(d))
   e. Opinions that are legal conclusions or fail to fit the claims
   f. Rule 403
5. Alternative relief: partial exclusion, limiting instruction, hearing
6. Exhibits: report, deposition excerpts, CV, authorities, rebuttal declaration
```

---

### Outcomes and Remedies

| Outcome | Effect | Practical Next Steps |
| --- | --- | --- |
| Admitted in full | Challenges go to weight at trial. | Prepare for cross-examination on the same issues. |
| Partial exclusion or limits | Certain opinions, labels, or periods are excluded. | Revise the direct examination and demonstratives to conform. |
| Conditional or deferred ruling | Court reserves a decision pending trial foundation. | Prepare a streamlined foundation and anticipate renewed objection. |
| Full exclusion | Opinion unavailable. Without a substitute, the party may lack proof of an element such as damages. | Consider motion for reconsideration, leave to cure or substitute an expert, or interlocutory strategy. Courts often resist reopening expert deadlines. |
| Exclusion for nondisclosure | Applied under Rule 37(c)(1) unless substantially justified or harmless. | Courts apply multi-factor tests (surprise, ability to cure, disruption, importance, explanation) that vary by circuit. |

After a ruling, parties should confirm the scope of what remains admissible, instruct the expert accordingly, and preserve any appealable issue.

---

### Emerging Issues: AI-Assisted and Machine-Generated Analysis

Forensic accountants increasingly use machine-learning classifiers, anomaly-detection tools, large language models, and automated document review. These do not create a separate admissibility regime. Rule 702 applies to an expert's reliance on them, and the expert must be able to explain and defend the tool's role.

- **Proposed Federal Rule of Evidence 707.** The proposal would allow machine-generated evidence offered without an expert witness to be admitted only if it satisfies the Rule 702 requirements. The Committee's stated aim was to prevent a party from avoiding Rule 702's reliability requirements by offering machine output directly. As of reporting in mid-2026, the Advisory Committee on Evidence Rules chose not to advance the proposal and to gather further input, including at a fall 2026 mini-conference. The proposed rule is not in effect, and its status may have changed, so verify the current status before relying on it. [natlawreview](https://natlawreview.com/article/new-evidence-rule-707-would-set-standards-ai-generated-courtroom-evidence)[lexvisio](https://www.lexvisio.com/article/2026/08/26/federal-rules-committee-still-reviewing-ai-expert-witnesses)
- **Validation.** Experts using analytic software should be able to describe training or configuration, validation testing, known error rates, and the human review applied to outputs.
- **Reproducibility.** Retain input data, parameters, version information, and logs sufficient for another expert to reproduce results.
- **Explainability.** A tool whose logic the expert cannot explain invites a "black-box" objection under Rule 702(c) and (d), regardless of how accurate it may be.
- **Responsibility.** The expert, not the software vendor, must stand behind the opinion. Tool output is an input to the expert's own judgment.

---

### Ethics and Professional Conduct in the Admissibility Phase

- **Candor.** Do not overstate certainty, credentials, or the acceptance of a method. Statements in declarations are made under penalty of perjury.
- **Independence.** The duty is to the court and to the integrity of the analysis. Avoid advocacy in tone and in selection of data.
- **Correction of errors.** If a mistake is discovered, notify counsel promptly so it can be corrected in compliance with procedural rules, rather than defending an error.
- **Scope discipline.** Decline to opine outside demonstrated expertise, and disclose limits on access to data.
- **Privilege awareness.** Understand which communications and drafts are protected under Fed. R. Civ. P. 26(b)(4) and which facts, data, and assumptions provided by counsel must be disclosed.
- **Compensation.** Fees should not depend on the outcome or on the ruling. Be prepared to disclose billing arrangements.

---

### Common Pitfalls

1. **Treating the hearing as a formality.** An unprepared expert can lose the case at this stage.
2. **Over-relying on credentials.** Reliability turns on method and application, not reputation.
3. **Unreconciled exhibits.** A demonstrative that differs from the report by even a small amount undermines credibility.
4. **Describing method after the fact.** Rationales invented for the hearing that were not in the report or working papers are easily attacked.
5. **Challenging everything.** Broad motions dilute strong arguments. Judges reward focus.
6. **Ignoring materiality.** Pointing out an error without showing its effect on the result rarely persuades.
7. **Leaving sensitivity analysis to chance.** Opposing counsel will run the numbers. The expert should do so first.
8. **Missing deadlines.** Late motions or late supplemental opinions can forfeit rights regardless of merit.
9. **Opining on intent or credibility.** Experts can identify patterns consistent with fraud indicators, but conclusions on intent are generally for the fact-finder.
10. **Assuming one court's approach applies in another.** Standards for weight versus admissibility differ across circuits and states.

---

### Checklists

**Proponent: Admissibility Readiness**

- [ ] Report states method, data sources, assumptions, and reasoning for each opinion
- [ ] Working papers indexed, formulas visible, and every figure reconciled to the report
- [ ] Data tested to source or limitations disclosed
- [ ] Alternatives and sensitivities documented
- [ ] Qualifications matched to each opinion
- [ ] Authorities identified for the method (standards, treatises, literature)
- [ ] Legal conclusions and credibility opinions removed
- [ ] Disclosure and supplementation deadlines calendared
- [ ] Hearing outline and demonstratives prepared and tied to the record

**Challenger: Motion Readiness**

- [ ] Specific opinions and specific deficiencies identified
- [ ] Deposition admissions extracted and cited
- [ ] Rebuttal declaration quantifying the impact of the flaws
- [ ] Rule 702 elements and controlling-circuit authority mapped to each argument
- [ ] Rule 26 and Rule 37 grounds considered
- [ ] Alternative relief requested
- [ ] Local rules on page limits, meet-and-confer, and hearing requests followed

---

**Conclusion**

Daubert hearings and admissibility challenges decide whether a financial expert's analysis reaches the fact-finder at all. The governing test under Rule 702 asks whether the expert is qualified, whether the opinion helps the fact-finder, whether it rests on sufficient facts or data, whether it uses a reliable method, and whether that method was reliably applied. Financial experts are most exposed where assumptions lack evidentiary support, data are untested, alternative causes are ignored, or opinions drift into legal conclusions. Proponents protect their opinions by building the reliability record while the work is performed, and challengers succeed by making narrow, materiality-focused arguments tied to the record and the controlling law.

**Related Topics**

- Drafting expert reports under Fed. R. Civ. P. 26(a)(2)(B)
- Direct and cross-examination of experts at trial
- Expert depositions: defending and taking
- Rebuttal experts and critique reports
- Lost-profits and economic-damages methodologies
- Business valuation methods and their admissibility
- Fund tracing, net worth, and bank deposits methods of proof
- Forensic data analytics and AI-assisted analysis in litigation
- Illustrative aids and summaries under Fed. R. Evid. 107 and 1006
- Expert testimony in arbitration and regulatory proceedings
- Ethics and professional standards for testifying experts
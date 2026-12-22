## Uncertain Tax Positions under IFRIC 23 and ASC 740

### Purpose and Scope

An **uncertain tax position (UTP)** exists when an entity has taken, or plans to take, a tax treatment on a return and it is not certain that the taxation authority will accept it under tax law. Tax law is often ambiguous, and authorities and courts can disagree with the filer. The accounting question is how much of the claimed tax benefit to recognize in the financial statements before the dispute is resolved.

Two frameworks answer this question:

- **IFRIC 23** *Uncertainty over Income Tax Treatments* is an interpretation of IAS 12 *Income Taxes* under IFRS.
- **ASC 740-10** (originally FASB Interpretation No. 48) is the uncertain-tax-position guidance within ASC 740 *Income Taxes* under US GAAP.

This reference covers definitions, the recognition and measurement models of both frameworks, subsequent measurement, interest and penalties, presentation and disclosure, worked computations, a side-by-side comparison, and forensic techniques for testing tax reserves.

> Tax rules, statutes of limitation, interest rates, and standards vary by jurisdiction and change over time. Amounts below are illustrative, in currency units (CU), and should be validated against the applicable tax law and the version of the standard in force.

**Key Points**

- Both frameworks assume the taxation authority **will examine** the position and has **full knowledge** of all relevant facts. The probability of being audited (detection risk) is not a factor.
- US GAAP uses a **two-step** approach: a recognition test (more likely than not to be sustained on technical merits), then a measurement step (largest amount greater than 50% likely to be realized on settlement).
- IFRIC 23 uses a **probable acceptance** test, and if it is failed, measures the effect of uncertainty with either the **most likely amount** or the **expected value**.
- The two frameworks can produce different liabilities for the same facts, and both give management wide judgment, which makes reserves a recurring forensic focus.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **Tax position / uncertain tax treatment** | A treatment used or planned in a tax filing for which there is uncertainty over whether the taxation authority will accept it under tax law |
| **Technical merits** | The strength of the position based on statutes, regulations, rulings, case law, and their application to the facts |
| **Unrecognized tax benefit (UTB)** | Under US GAAP, the difference between the tax benefit claimed or expected to be claimed on a return and the benefit recognized in the financial statements |
| **Unit of account** | The level at which the position is evaluated (single treatment, or a group of treatments considered together) |
| **Settlement** | Resolution of the position with the taxation authority through examination, negotiation, appeal, or litigation |
| **Detection risk** | The probability that the authority will not audit the position. Both frameworks ignore it |
| **Effective settlement (US GAAP)** | A condition under which a position is treated as settled without a formal closing agreement, and which permits recognition of previously unrecognized benefit |

Uncertain positions can affect current tax (taxable profit), deferred tax (tax bases of assets and liabilities), unused tax losses, unused tax credits, and tax rates. The effect of uncertainty must be reflected consistently across all of them.

---

### Framework Overview

| Feature | IFRIC 23 (IFRS) | ASC 740-10 (US GAAP) |
| --- | --- | --- |
| Authority | Interpretation of IAS 12 | Subtopic within ASC 740 |
| Effective | Annual reporting periods beginning on or after 1 January 2019 | Fiscal years beginning after 15 December 2006 (as FIN 48) |
| Threshold | "Probable" the authority accepts the treatment | "More likely than not" (greater than 50%) sustained on technical merits |
| Steps | Single assessment with a measurement choice | Two steps: recognition, then measurement |
| Measurement | Filed position if probable of acceptance, otherwise most likely amount or expected value | Largest benefit with cumulative probability greater than 50% |
| Unit of account | Separately or together, whichever better predicts resolution | Individual position, based on how it is prepared and supported |
| Examination assumption | Examination with full knowledge | Examination with full knowledge [iasplus](https://www.iasplus.com/en-ca/standards/part-i-ifrs/ifric-interpretations/ifric-23-uncertainty-over-income-tax-treatments) |

---

### ASC 740-10 Model

#### Unit of Account

The unit of account is the individual tax position. It is determined by how the entity prepares and supports its return and the approach it expects the authority to take during an examination (ASC 740-10-25-13). A position may relate to a deduction, the character of income, an allocation among jurisdictions, an entity's tax status, or the timing of a deduction.

#### Step 1: Recognition

A tax benefit is recognized only if it is **more likely than not** that the position will be sustained upon examination, including resolution of any related appeals or litigation, based on **technical merits** alone (ASC 740-10-25-6).

The assessment must:

- Presume that the taxing authority will examine the position and has full knowledge of all relevant information.
- Rely on technical merits, and not on the likelihood of audit or on the expectation of negotiated compromise.
- Evaluate each position **without offsetting or aggregating** it with other positions (ASC 740-10-25-7).

If the position does not meet the threshold, no benefit is recognized and the full amount is reserved.

#### Step 2: Measurement

A position that passes Step 1 is measured at the **largest amount of tax benefit that is greater than 50% likely of being realized upon settlement** with a taxing authority that has full knowledge of all relevant information (ASC 740-10-30-7).

$$B_{\text{recognized}} = \max\{\,B_i : P(\text{benefit} \ge B_i) > 50\%\,\}$$



$$UTB = B_{\text{claimed}} - B_{\text{recognized}}$$

Measurement considers the possible outcomes of settlement, which can include negotiation, and builds a **cumulative probability** from the largest outcome downward. The measurement is not an expected value and not the single most probable outcome.

```mermaid
flowchart TD
    A["Identify tax position and unit of account"] --> B["Assume examination by the taxing authority with full knowledge of all relevant facts"]
    B --> C{"Step 1: More likely than not to be sustained on technical merits?"}
    C -- "No" --> D["Recognize no benefit and record UTB for the full amount"]
    C -- "Yes" --> E["Step 2: Estimate possible settlement outcomes and their probabilities"]
    E --> F["Compute cumulative probabilities starting from the largest benefit"]
    F --> G["Recognize the largest benefit with cumulative probability greater than 50%"]
    G --> H["UTB equals benefit claimed minus benefit recognized"]
    D --> I["Accrue interest and penalties under the entity's policy"]
    H --> I
    I --> J["Reassess each reporting date for new facts, settlement, or statute expiry"]
```

#### Subsequent Recognition, Derecognition, and Remeasurement

| Event | Treatment |
| --- | --- |
| Position becomes more likely than not on technical merits by the reporting date | Recognize the benefit in the first period the threshold is met |
| Position is **effectively settled** | Recognize the benefit. Effective settlement requires completed examination procedures including appeals, no intent to appeal or litigate, and remote likelihood of re-examination (ASC 740-10-25-10) |
| **Statute of limitations expires** | Recognize the benefit in the period of expiry |
| Position no longer meets more likely than not | Derecognize the benefit in the first period the threshold is no longer met (ASC 740-10-40-2) |
| New information changes the settlement estimate | Remeasure in the period of change |

The change in judgment is not recognized retroactively. Under ASC 740-270, a change in judgment about a UTB is recognized discretely in the interim period in which it occurs, rather than spread through the estimated annual effective tax rate.

#### Interest and Penalties

- **Interest** is recognized beginning in the first period the interest would begin accruing under the relevant tax law (ASC 740-10-25-56).
- **Penalties** are recognized in the period the entity claims or expects to claim a position that does not meet the minimum statutory threshold to avoid payment of penalties (ASC 740-10-25-57).
- **Classification** is an accounting policy election: interest and penalties may be classified as income tax expense or as another expense line, applied consistently and disclosed (ASC 740-10-45-25).

#### Balance Sheet Classification

- A UTB liability is classified as current to the extent payment is expected within one year (or the operating cycle if longer), and as non-current otherwise.
- A UTB that relates to a position affecting only the *timing* of deductions is reflected in deferred taxes, with interest accruing on the underlying liability.
- When a UTB relates to a position that would reduce an NOL, similar tax loss, or tax credit carryforward available to settle the additional tax, it is generally presented as a **reduction of the related deferred tax asset** rather than as a separate liability (ASC 740-10-45-10A, from ASU 2013-11).

#### Business Combinations

Acquired uncertain tax positions are measured under ASC 740-10 at the acquisition date. Changes within the measurement period that relate to facts existing at the acquisition date adjust goodwill. Other changes are recognized in income tax expense.

---

### IFRIC 23 Model

#### Scope

IFRIC 23 applies to any situation in which there is uncertainty as to whether an income tax treatment is acceptable under tax law, and it is not limited to ongoing disputes. It applies to the determination of taxable profit (tax loss), tax bases, unused tax losses, unused tax credits, and tax rates. It does not apply to taxes outside the scope of IAS 12. Non-income taxes such as indirect taxes are generally assessed under other standards [Inference: depends on the nature of the tax and the entity's accounting policy]. [forvismazars](https://www.forvismazars.com/th/en/insights/doing-business-in-thailand/ifrs/ifric-23-uncertainty-over-income-tax-treatments)

#### Unit of Account

An entity considers uncertain tax treatments separately or together with one or more other uncertain tax treatments, using whichever approach better predicts the resolution of the uncertainty. A group of related treatments (for example, several transfer pricing flows examined together) may be assessed jointly if the authority is likely to resolve them as a package. [bdo](https://global-www.bdo.global/en-gb/news/ifrs-news/ifric-23-uncertainty-over-income-tax-treatments)

#### Examination Assumption

The entity assumes that the taxation authority will examine amounts it has a right to examine and will have full knowledge of all related information. Detection risk is not considered.

#### Probable Acceptance Test

The entity assesses whether it is **probable** that the taxation authority will accept the uncertain tax treatment. IFRIC 23 does not define "probable"; consistent with IAS 12 and practice, it is commonly read as more likely than not [Inference: interpretation may vary by jurisdiction and preparer].

| Conclusion | Accounting |
| --- | --- |
| Probable that the treatment is accepted | Determine taxable profit, tax bases, losses, credits, and rates consistently with the treatment used or planned in the tax filing. No liability for the uncertainty is recorded |
| Not probable that the treatment is accepted | Reflect the effect of uncertainty for each uncertain treatment using the **most likely amount** or the **expected value**, whichever better predicts resolution |

#### Measurement Methods

**Most likely amount.** The single most likely outcome in a range of possible outcomes. It may better predict resolution when the outcomes are binary or concentrated on one value.

**Expected value.** The sum of probability-weighted amounts in a range of possible outcomes. It may better predict resolution when the range of outcomes is wide and not concentrated.

$$EV = \sum_{i=1}^{n} p_i \, B_i \qquad \sum_{i=1}^{n} p_i = 1$$



$$\text{Uncertain tax liability} = B_{\text{claimed}} - B_{\text{measured}}$$

The measured amount under the expected value method need not equal any possible single outcome.

```mermaid
flowchart TD
    A["Identify uncertain tax treatment"] --> B["Decide the unit: separately or together, whichever better predicts resolution"]
    B --> C["Assume examination with full knowledge and ignore detection risk"]
    C --> D{"Is it probable that the authority will accept the treatment?"}
    D -- "Yes" --> E["Measure taxable profit, tax bases, losses, credits, and rates consistently with the tax filing"]
    D -- "No" --> F{"Which method better predicts resolution?"}
    F -- "Binary or concentrated outcomes" --> G["Most likely amount"]
    F -- "Wide range of outcomes" --> H["Expected value"]
    G --> I["Reflect the effect in current tax and deferred tax"]
    H --> I
    E --> J["Reassess when facts or circumstances change and account for it as a change in estimate"]
    I --> J
```

#### Reassessment

An entity reassesses a judgment or estimate when facts and circumstances change or new information arises. Typical triggers include examinations or actions by the taxation authority, new case law or rulings, and expiry of the authority's right to examine. The effect of a change is accounted for as a **change in accounting estimate** under IAS 8, and a change arising after the reporting date is evaluated as an event after the reporting period under IAS 10. The absence of agreement or disagreement by an authority, in isolation, is generally not new information.

#### Presentation

IFRIC 23 outcomes are presented within current and deferred tax assets and liabilities. The IFRS Interpretations Committee considered the presentation of liabilities or assets related to uncertain tax treatments in a September 2019 agenda decision. Uncertain tax liabilities that relate to income taxes within IAS 12 are not presented as provisions under IAS 37 [Inference: confirm the current wording of the agenda decision when applying]. [ifrs](https://www.ifrs.org/content/dam/ifrs/publications/html-standards/english/2026/issued/ifric23.html)

#### Interest and Penalties

IFRIC 23 contains no specific requirements for interest and penalties. Practice follows an entity judgment: if the entity considers the amounts to be income taxes, IAS 12 applies, and otherwise IAS 37 applies. The classification should be an applied, consistent accounting policy.

#### Disclosure

- Judgments made in determining taxable profit, tax bases, losses, credits, and rates (IAS 1 judgments disclosure).
- Information about assumptions and estimates with a significant risk of material adjustment (IAS 1 estimation uncertainty disclosure).
- If the entity concludes it is probable that the authority will accept a treatment, the potential effect of the uncertainty as a **tax-related contingency** (IAS 12.88).

#### Transition

On first application, an entity could apply IFRIC 23 fully retrospectively (if possible without hindsight) or with a modified approach that recognizes the cumulative effect in opening retained earnings (or another equity component) without restating comparatives.

---

### Worked Example A: ASC 740-10 Measurement

**Example**

An entity deducts a 1,000,000 CU settlement payment on its return. The tax rate is 25%, so the claimed benefit is $1{,}000{,}000 \times 25\% = 250{,}000$ CU.

- **Step 1.** The entity and its advisers conclude, on technical merits, that the deduction is more likely than not (about 60%) to be sustained. The recognition threshold is met.
- **Step 2.** Management estimates the following settlement outcomes. The distribution reflects negotiation outcomes, which can differ from the technical-merit probability.

| Outcome (benefit realized) | Probability | Cumulative Probability |
| --- | --- | --- |
| 250,000 (full deduction allowed) | 40% | 40% |
| 175,000 (70% allowed) | 25% | 65% |
| 100,000 (40% allowed) | 20% | 85% |
| 0 (deduction disallowed) | 15% | 100% |

The largest benefit with cumulative probability greater than 50% is **175,000**.

$$UTB = 250{,}000 - 175{,}000 = 75{,}000$$

**Journal entry (initial)**

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (current) | 75,000 |  |
| Unrecognized tax benefit liability |  | 75,000 |

**Interest.** Assume tax law imposes interest at 6% per year on the potential underpayment and the entity classifies interest as income tax expense. For one year:

$$\text{Interest} = 75{,}000 \times 6\% = 4{,}500$$

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (interest) | 4,500 |  |
| Accrued interest on unrecognized tax benefits |  | 4,500 |

**Output**

The entity recognizes 175,000 of the 250,000 claimed benefit. The 75,000 UTB reduces net income and is a reconciling item in the effective tax rate reconciliation. [Interest compounding, deductibility of interest, and penalty exposure vary by jurisdiction.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Cumulative Probability of Settlement Outcomes (svg_diagram)</title>
<rect width="700" height="340" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Cumulative Probability of Settlement Outcomes (svg_diagram)</text>
<line x1="90" y1="260" x2="610" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="90" y1="60" x2="90" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="90" y1="210" x2="610" y2="210" stroke="#dddddd" stroke-width="1" />
<line x1="90" y1="110" x2="610" y2="110" stroke="#dddddd" stroke-width="1" />
<line x1="90" y1="60" x2="610" y2="60" stroke="#dddddd" stroke-width="1" />
<text x="82" y="264" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">0%</text>
<text x="82" y="214" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">25%</text>
<text x="82" y="164" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">50%</text>
<text x="82" y="114" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">75%</text>
<text x="82" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">100%</text>
<rect x="130" y="180" width="80" height="80" fill="#1f77b4" />
<rect x="250" y="130" width="80" height="130" fill="#2ca02c" />
<rect x="370" y="90" width="80" height="170" fill="#1f77b4" />
<rect x="490" y="60" width="80" height="200" fill="#1f77b4" />
<text x="170" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">40%</text>
<text x="290" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">65%</text>
<text x="410" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">85%</text>
<text x="530" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">100%</text>
<line x1="90" y1="160" x2="610" y2="160" stroke="#d62728" stroke-width="2" stroke-dasharray="8,4" />
<text x="606" y="153" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#d62728">50% threshold</text>
<text x="170" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">250,000</text>
<text x="290" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">175,000</text>
<text x="410" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">100,000</text>
<text x="530" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">0</text>
<text x="350" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Benefit realized (CU), ordered from largest to smallest</text>
<rect x="190" y="314" width="14" height="14" fill="#2ca02c" />
<text x="210" y="326" font-family="Arial, sans-serif" font-size="12" fill="#222222">First outcome above 50% (amount recognized)</text>
<rect x="470" y="314" width="14" height="14" fill="#1f77b4" />
<text x="490" y="326" font-family="Arial, sans-serif" font-size="12" fill="#222222">Other outcomes</text>
</svg>

---

### Worked Example B: IFRIC 23 Expected Value versus Most Likely Amount

**Example**

The same position is assessed under IFRS with the same outcome distribution. The entity assesses whether it is probable that the authority will accept the full deduction. The probability of full acceptance is 40%, which is below 50%, so the treatment is judged **not probable** of acceptance and the effect of uncertainty must be reflected.

**Expected value**

$$EV = 0.40(250{,}000) + 0.25(175{,}000) + 0.20(100{,}000) + 0.15(0) = 163{,}750$$



$$\text{Uncertain tax liability} = 250{,}000 - 163{,}750 = 86{,}250$$

**Most likely amount.** The single most likely outcome is the full benefit of 250,000 (40%), which would imply no liability.

| Method | Benefit Reflected | Liability |
| --- | --- | --- |
| Most likely amount | 250,000 | 0 |
| Expected value | 163,750 | 86,250 |
| ASC 740-10 for comparison | 175,000 | 75,000 |

Because the outcomes are spread across four values and no single outcome dominates, the expected value better predicts resolution and is the appropriate method here.

**Journal entry**

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (current) | 86,250 |  |
| Current tax liability (uncertain tax treatment) |  | 86,250 |

**Output**

The IFRS liability is 11,250 CU higher than the US GAAP UTB for identical facts, because expected value weights the lower outcomes while US GAAP selects the largest outcome that clears a 50% cumulative probability. The choice between most likely amount and expected value alone moves the liability from 0 to 86,250, so the rationale for the choice must be documented and applied consistently.

---

### Worked Example C: Release on Expiry of the Statute of Limitations

**Example**

An entity carries a UTB liability of 300,000 CU and accrued interest of 40,000 CU on a position. The taxing authority's right to assess the relevant year expires in the third quarter without examination or an extension agreement. The entity classifies interest as income tax expense.

| Account | Debit | Credit |
| --- | --- | --- |
| Unrecognized tax benefit liability | 300,000 |  |
| Accrued interest on unrecognized tax benefits | 40,000 |  |
| Income tax expense |  | 340,000 |

**Output**

- Under US GAAP, the release is a **discrete item** in the interim period of expiry and is reported as a reconciling item ("changes in unrecognized tax benefits") in the effective tax rate reconciliation.
- Under IFRIC 23, expiry of the authority's right to examine is a change in facts that requires reassessment, and the effect is a change in estimate recognized in profit or loss in the period.
- If the position had instead been **settled** for a payment of 120,000 CU, the entity would release the difference between the liability and the payment, with the balance of the accrued interest evaluated separately.

---

### Worked Example D: UTB Presented against a Net Operating Loss Asset

**Example**

An entity holds a deferred tax asset of 500,000 CU on a net operating loss carryforward. It has taken a position whose disallowance would reduce the NOL by 400,000 CU, giving a tax effect of $400{,}000 \times 25\% = 100{,}000$ CU. The reduced NOL would remain available under tax law, so it can be used to settle any additional tax that would result from disallowance.

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (deferred) | 100,000 |  |
| Deferred tax asset (NOL carryforward) |  | 100,000 |

**Output**

The position is reflected as a reduction of the DTA, so the net DTA is 400,000 CU and no separate UTB liability is recorded for that portion. If the carryforward was not available at the reporting date to settle the additional tax (for example, because the law would not permit its use), the amount would be presented as a liability. Under IFRS, the uncertainty is reflected in the amount of unused tax losses and hence the DTA, subject to recognition criteria for deferred tax assets.

---

### Framework Comparison

| Topic | IFRIC 23 | ASC 740-10 |
| --- | --- | --- |
| Recognition basis | Probable acceptance by the authority | More likely than not sustained on technical merits |
| Measurement when uncertain | Most likely amount or expected value of the whole position | Largest benefit above 50% cumulative probability |
| Reflects negotiated settlement | Reflected through the measurement method | Reflected only in Step 2 |
| Position aggregation | Together if it better predicts resolution | Individual position, no aggregation or offset |
| Detection risk | Ignored | Ignored |
| Subsequent triggers | Change in facts or new information, treated as a change in estimate | Recognition, derecognition, effective settlement, statute expiry, remeasurement |
| Interest and penalties | Outside IFRIC 23, apply IAS 12 or IAS 37 by judgment | Accounting policy election on classification |
| Balance sheet | Current or deferred tax asset or liability | UTB liability, or net against NOL or credit DTA where available |
| Disclosure | Judgments, estimation uncertainty, tax contingencies | UTB rollforward (public entities), policy for interest and penalties, open tax years, other items |
| Discounting | Not permitted | Not permitted |

---

### Recent Developments

- **ASU 2023-09 (US GAAP).** For public business entities, ASU 2023-09 is effective for fiscal years beginning after December 15, 2024, and for other entities for annual periods beginning after December 15, 2025. It eliminates certain disclosures, including the disclosure of changes in uncertain benefits within 12 months and cumulative unrecognized temporary differences. Public business entities still have an annual requirement to disclose the UTB rollforward in a tabular format. [FASB issues final standard on income tax disclosures +2](https://www.rsmus.com/insights/financial-reporting/fasb-issues-final-standard-on-income-tax-disclosures)
- **IFRS 18.** IFRIC 23 has been subject to conforming amendments from IFRS 18 Presentation and Disclosure in Financial Statements, with wording applying from 1 January 2027 under EU endorsement. The recognition and measurement requirements are not changed by those amendments [Inference: verify the specific wording for the applicable jurisdiction]. [faronline](https://www.faronline.se/dokument/ifrs-english/ifric/ifric0023_eng/)

---

### Evidence and Documentation

Support for a position is built from authority, facts, and analysis.

| Evidence | Considerations |
| --- | --- |
| Statutes and regulations | Clarity, effective dates, and whether the position follows the plain reading |
| Case law and rulings | Precedent in the relevant jurisdiction, and whether facts are comparable |
| Administrative guidance and prior audit history | Consistent treatment in prior examinations, but absence of prior challenge is not conclusive |
| External opinions | Level of assurance, scope of facts assumed, and independence. Opinion language (for example "should" or "more likely than not") maps imperfectly to the accounting thresholds and must be assessed on its merits |
| Contemporaneous documentation | Transfer pricing studies, valuations, legal analysis, and board-approved facts |
| Facts and substance | Whether the facts supporting the position actually occurred and were properly documented |

**Key Points**

- The assessment is performed at each reporting date using all information available then.
- Documentation should show the position, the evidence, the unit of account, the conclusion, the settlement scenarios, and the approval, so another professional can reperform the judgment.

---

### Common Sources of Uncertain Positions

| Area | Typical Uncertainty |
| --- | --- |
| Transfer pricing | Arm's-length pricing of intercompany goods, services, royalties, and financing, with possible double taxation and correlative relief |
| Research and development credits | Eligibility of activities and qualified expenses |
| Deductibility | Settlements, restructuring costs, executive compensation, and expense classification |
| Capitalization versus expensing | Timing of deductions for certain costs |
| Nexus and apportionment | State and local filing obligations and allocation formulas |
| Permanent establishment | Existence of taxable presence in a foreign jurisdiction |
| Withholding taxes | Treaty eligibility and characterization of payments |
| Entity classification and structure | Tax status of entities, hybrid instruments, and reorganizations |
| Character of income | Capital versus ordinary treatment and sourcing |
| Credits and incentives | Qualification for government incentives and credit amounts |

---

### Forensic Accounting Perspective

Reserves for uncertain tax positions rest on management's judgment about legal outcomes and settlement probabilities. These inputs are hard for outsiders to verify, which makes reserves a recognized vehicle for earnings management. Increasing a reserve in a strong year ("cookie jar") and releasing it in a weak year moves earnings without cash, and releases are easy to attribute to settlements or expired statutes.

#### Red Flags

| Indicator | Possible Explanation | Forensic Response |
| --- | --- | --- |
| UTB declines steadily without settlements or statute expiries | Reserve release without a supported trigger | Trace each decrease to a closing agreement, payment, or computed statute date |
| Large releases in periods where earnings would otherwise miss targets | Earnings management | Compare timing to analyst consensus, bonus thresholds, and covenant tests |
| Reserve built in strong years and reversed in weak years | "Cookie jar" smoothing | Review multi-year rollforward patterns and the evidence at each date |
| Large unexplained "other" in the UTB rollforward | Obscured movements | Obtain detail by jurisdiction, position, and year |
| Switching between most likely amount and expected value without a change in facts | Method selected to reach a desired result | Reperform both methods and examine the documented rationale |
| Position split into smaller units to pass the threshold, or aggregated to net favorable against unfavorable | Manipulated unit of account (aggregation is generally not permitted under US GAAP) | Compare the unit of account to how returns are prepared and supported |
| Detection risk or audit likelihood cited in the assessment | Violation of the full-knowledge examination assumption | Inspect documentation and reserve memoranda |
| Settlement probabilities not supported by external advice or history | Unsupported estimates | Inspect advisers' reports, prior settlements, and correspondence with authorities |
| Aggressive structures (transfer pricing, hybrids, shelters) with no reserve | Understated liabilities | Evaluate substance, valuation, and arm's-length support |
| Return position differs from the financial statement position | Inconsistent treatment | Compare the filed return, workpapers, and the reserve |
| Interest and penalties not accrued, or accrued inconsistently with policy | Understated expense | Recompute interest from the date accrual begins under tax law |
| Reserves remain after statutes expire | Stale reserves, or reserves kept for later release | Compute the statute dates and check for extension consents |

#### Analytics

**Reserve coverage** (how much of the claimed benefit is reserved):

$$RC = \frac{UTB}{B_{\text{claimed}}}$$

**Release intensity** (relative size of releases to earnings):

$$RI_t = \frac{\text{UTB releases to income}_t}{\text{Pre-tax income}_t}$$

**Rollforward composition**:

$$UTB_{\text{end}} = UTB_{\text{beg}} + \text{Current-year positions} + \text{Prior-year increases} - \text{Prior-year decreases} - \text{Settlements} - \text{Statute lapses} \pm \text{FX}$$

Persistent releases that are labeled as "statute lapses" but exceed what the filing and extension history supports are a classic finding. No universal numeric threshold identifies manipulation. Interpretation depends on industry, structure, and audit history [Inference].

#### Substantive Procedures

1. **Reconstruct the rollforward.** Rebuild beginning-to-ending UTB by jurisdiction and year from source records and reconcile to the ledger and disclosures.
2. **Recompute measurement.** Reperform the cumulative-probability measurement (US GAAP) or the expected value or most likely amount (IFRS) from management's scenarios, and test the probabilities against advice and settlement history.
3. **Test statute dates.** Recompute expiry dates from filing dates and the applicable statute. For US federal income tax, the assessment period is generally three years from the later of the due date and the filing date, longer where a substantial omission of income occurs or an extension is agreed, and unlimited in cases such as fraud or non-filing. Confirm whether extension consents were signed and verify against authority correspondence.
4. **Compare to regulatory filings.** In the US, corporations meeting the asset threshold (currently $10 million) that record reserves for uncertain positions generally disclose them to the IRS on Schedule UTP. Compare those disclosures to the financial statement reserves and to the rate reconciliation, and investigate positions that appear in one but not the other.
5. **Obtain external confirmation.** Review tax authority notices, closing agreements, tax adviser memoranda, and legal letters.
6. **Test the unit of account and thresholds.** Verify that positions are evaluated individually (US GAAP) and that groupings (IFRS) are supported by how the authority is likely to resolve the matters.
7. **Verify interest and penalties.** Recompute accruals from the earliest accrual date, and confirm the classification matches the disclosed policy.
8. **Test period-end entries.** Examine manual reserve entries and releases near reporting dates, and the approval chain.
9. **Evaluate disclosures.** Compare the rollforward, rate reconciliation, and narrative with the underlying evidence.
10. **Review management incentives.** Evaluate the link between reserve changes and compensation, targets, and covenants.

---

### Practitioner Checklist

- [ ] Inventory all material tax positions and treatments, including those affecting deferred taxes and carryforwards.
- [ ] Define the unit of account consistently with how returns are prepared and supported.
- [ ] Assume examination with full knowledge of all relevant facts.
- [ ] Assess technical merits (US GAAP Step 1) or probable acceptance (IFRIC 23) and document the authority relied on.
- [ ] Build settlement scenarios and probabilities, then measure by cumulative probability (US GAAP) or by most likely amount or expected value (IFRS).
- [ ] Accrue interest and penalties according to the policy and the law.
- [ ] Present liabilities correctly, including netting against carryforward assets where permitted.
- [ ] Reassess each reporting date and after examinations, rulings, settlements, and statute expiries.
- [ ] Recognize changes discretely in interim periods (US GAAP) or as changes in estimate (IFRS).
- [ ] Complete the rollforward, rate reconciliation, and required disclosures.

---

**Conclusion**

IFRIC 23 and ASC 740-10 both require that uncertain tax positions be accounted for on the premise that the taxation authority will examine the position with full knowledge. They differ in structure: US GAAP applies a two-step recognition and measurement process that yields a largest-amount-above-50% outcome, while IFRIC 23 asks whether acceptance is probable and otherwise measures the whole position by the most likely amount or expected value. The same facts can therefore produce different liabilities. Both frameworks depend on documented technical analysis, defensible settlement probabilities, and timely reassessment. For forensic purposes, the combination of subjective inputs, non-cash earnings effects, and statute-driven release opportunities makes tax reserves a high-risk area, and reconstruction of the rollforward, retesting of measurement, and verification of triggers against authority records are the core tests.

**Related Topics**

- Temporary Differences and Tax Bases
- Deferred Tax Asset Recoverability and Valuation Allowance
- Net Operating Losses and Tax Credit Carryforwards
- Transfer Pricing Documentation and Accounting Implications
- Interest and Penalties on Tax Liabilities
- Effective Tax Rate Reconciliation and Analysis
- Interim Income Tax Reporting
- Deferred Taxes in Business Combinations
- Tax Contingencies and Loss Contingency Accounting
- Earnings Management Through Tax Reserves
- Forensic Examination of Income Tax Provisions
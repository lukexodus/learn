## Changes in Accounting Policy and Estimates


### Overview and Purpose

Financial reporting rests on two kinds of management choices that can later be revised:

1. **Accounting policies (IFRS) or accounting principles (US GAAP).** These are the specific principles, bases, conventions, rules, and practices an entity applies when recognising, measuring, presenting, and disclosing items. Examples include inventory cost formulas, revenue recognition methods, and the choice between the cost and revaluation models.
2. **Accounting estimates.** These are monetary amounts that cannot be observed directly and must be approximated, such as expected credit losses, useful lives, warranty provisions, and fair values of unquoted instruments.

The two categories receive opposite treatment when revised:

| Dimension | Change in policy / principle | Change in estimate |
| --- | --- | --- |
| Nature | Switch of recognition, measurement, or presentation basis | Revision of an uncertain amount because of new information or developments |
| Reporting method | Retrospective (as if always applied) | Prospective (current and future periods) |
| Prior periods | Recast | Not restated |
| Opening equity | Adjusted for cumulative effect | Not adjusted |
| Governing IFRS | IAS 8.13–31 | IAS 8.32–40 |
| Governing US GAAP | ASC 250-10-45-1 to 45-14 | ASC 250-10-45-17 to 45-20 |

Because retrospective recasting is visible and burdensome, while prospective estimate changes flow quietly through current earnings, management has an incentive to describe a change as an estimate. In forensic accounting, the line between the two is therefore a recurring area of scrutiny. Paragraph references in this material are indicative, so verify them against the current IFRS Accounting Standards and the FASB Codification.

### Definitions

| Term | IFRS (IAS 8) | US GAAP (ASC 250) |
| --- | --- | --- |
| Accounting policy | Specific principles, bases, conventions, rules, and practices applied by an entity in preparing and presenting financial statements | Principle: a choice among two or more generally accepted alternatives, or a change from one no longer generally accepted |
| Accounting estimate | Monetary amount in financial statements subject to measurement uncertainty (2021 amendment) | Approximation reflecting judgment about uncertain future events |
| Change in estimate | Adjustment of the carrying amount of an asset or liability, or the amount of periodic consumption of an asset, resulting from new information or developments and therefore not a correction of an error | Change that adjusts the carrying amount of an existing asset or liability, or the subsequent accounting for it, resulting from new information about expected future benefits and obligations |
| Measurement technique and input | Valuation techniques and inputs used to develop an estimate | Methods and assumptions used to develop an estimate |
| Retrospective application | Applying a new policy to transactions as if it had always been applied | Applying a different principle to prior periods as if it had always been used |
| Prospective application | Recognising the effect in the current and future periods | Same concept |
| Impracticable | Entity cannot apply a requirement after making every reasonable effort | Same concept |

### Classification Decision Framework

Classification is the first analytical step. Misclassification changes both reported earnings and the disclosure package.

```mermaid
flowchart TD
    A["Management proposes a change"] --> B{"Is the old treatment non-compliant with IFRS or GAAP, or based on misused available information?"}
    B -- Yes --> C["Error correction: restatement (separate framework)"]
    B -- No --> D{"Does the change alter the recognition, measurement basis, or presentation basis?"}
    D -- Yes --> E{"Required by a new standard, or voluntary?"}
    E -- Required --> F["Apply transition provisions; if none, retrospective"]
    E -- Voluntary --> G{"IFRS: reliable and more relevant? US GAAP: preferable?"}
    G -- No --> H["Change not permitted"]
    G -- Yes --> I{"Can policy effect be separated from estimate effect?"}
    I -- Yes --> J["Retrospective application, unless impracticable"]
    I -- No --> K["Treat as change in estimate: prospective"]
    D -- No --> L{"Does it revise an uncertain amount because of new information or developments?"}
    L -- Yes --> K
    L -- No --> M["Not a change: new or immaterial transaction type, apply appropriate policy"]
```

Key tests for the boundary:

- **Basis versus input.** A change in the measurement basis (for example, from cost to fair value, or from FIFO to weighted average) is a policy change. A change in an input used to apply the basis (for example, the remaining useful life) is an estimate change.
- **Information timing.** A change in estimate relies on information or developments that arose after the prior statements were authorised or issued. If reliable information existed and was misused, the matter is an error.
- **Inseparability.** Where a policy change cannot be distinguished from an estimate change, both frameworks treat the whole as an estimate change (IAS 8.35).
- **New or immaterial transactions.** Applying a different policy to transactions that differ in substance from previous ones, or to transactions that did not occur or were immaterial before, is not a policy change (IAS 8.16).

### Selecting and Applying Accounting Policies

**IFRS hierarchy (IAS 8.7–12)**

1. If an IFRS specifically applies to a transaction, event, or condition, that IFRS governs, considering relevant implementation guidance.
2. If no IFRS applies, management uses judgment to develop a policy that produces information that is relevant to economic decision-making and reliable (faithfully representative, reflecting economic substance, neutral, prudent, and complete).
3. In making that judgment, management considers, in descending order:
   - IFRS dealing with similar and related issues.
   - The definitions, recognition criteria, and measurement concepts in the Conceptual Framework.
   - Pronouncements of other standard-setters that use a similar conceptual framework, other accounting literature, and accepted industry practice, to the extent they do not conflict with the above.

**US GAAP hierarchy (ASC 105)**

The FASB Accounting Standards Codification is the single authoritative source. SEC rules and releases are additional authoritative sources for registrants. Where the Codification is silent, entities consider analogous guidance and other accounting literature.

**Consistency requirement**

Policies are applied consistently to similar transactions unless a standard specifically requires or permits categorisation with different policies (IAS 8.13). Consistency across periods is a qualitative characteristic that supports comparability. A change is the exception, not the rule.

### Changes in Accounting Policy

#### Conditions for a Permitted Change

| Condition | IAS 8.14 | ASC 250-10-45-2 |
| --- | --- | --- |
| Required by a new or amended standard | Permitted | Permitted |
| Voluntary | Must result in financial statements providing reliable and more relevant information about the effects of transactions on the entity's financial position, performance, or cash flows | Entity must justify that the new principle is **preferable** |
| Evidence for SEC registrants | Not applicable | Auditor's preferability letter filed as an exhibit to the first Form 10-Q or 10-K after the change (Regulation S-K Item 601(b)(18)) |

Management should document the reasons, the alternative policies considered, and supporting evidence such as peer practice, system capability, regulatory drivers, and improved decision usefulness. A change motivated purely by a desire to improve reported results is not a valid reason, and under US GAAP it fails the preferability test.

#### Transition Methods

1. **Specific transitional provisions of the standard.** When a new standard contains transition requirements, they take precedence over the general rule (IAS 8.19(a); ASC 250-10-45-3).
2. **Full retrospective application.** The default where no specific provisions exist.
3. **Modified retrospective approach.** Some standards allow the cumulative effect to be recognised in opening equity at the date of initial application with no recast of comparatives. This is a standard-specific election, not a general option under IAS 8 or ASC 250.
4. **Impracticability exceptions.** These apply where period-specific or cumulative effects cannot be determined.

#### Retrospective Application Mechanics

For IAS 8.22 and ASC 250-10-45-5, the entity:

1. Adjusts the carrying amount of affected assets and liabilities at the beginning of the earliest period presented for the cumulative effect of the change on all prior periods.
2. Records the corresponding adjustment to opening retained earnings (or another equity component, as appropriate).
3. Adjusts each prior period presented for the period-specific effects of the change.
4. Adjusts related tax balances, interim periods, and per-share data.

The after-tax adjustment to opening equity at the start of the earliest period presented, $p_0$, is:

$$\Delta E_{p_0} = \left(\sum_{s < p_0} \Delta PTI_s\right)\times(1-\tau)$$

where $\Delta PTI_s$ is the pre-tax income effect for each year $s$ prior to $p_0$ and $\tau$ is the applicable tax rate.

#### Impracticability

| Situation | Treatment |
| --- | --- |
| Period-specific effects on comparatives cannot be determined | Apply the new policy to carrying amounts at the start of the earliest period for which retrospective application is practicable, which may be the current period, with a corresponding adjustment to opening equity (IAS 8.24) |
| Cumulative effect at the start of the current period cannot be determined | Apply the new policy prospectively from the earliest date practicable (IAS 8.25) |

An entity cannot claim impracticability merely because the exercise is costly. Impracticability exists where, after every reasonable effort, it cannot reconstruct the data, or the application requires assumptions about management's intent in a prior period, or requires significant estimates that cannot be objectively distinguished from information that was available at the time.

#### Worked Example: Voluntary Change in Inventory Cost Formula

Gamma Co. voluntarily changes from FIFO to weighted-average cost effective 1 January 20X4. It presents 20X4 and 20X3 financial statements. Management concludes that the new formula better reflects commodity price pass-through and demonstrates preferability. The tax rate is 30%, and there are 200,000 weighted-average shares outstanding.

Inventory carrying amounts under each method:

| Date | FIFO | Weighted average | Difference |
| --- | --- | --- | --- |
| 31 Dec 20X2 | $900,000 | $840,000 | ($60,000) |
| 31 Dec 20X3 | $1,150,000 | $1,040,000 | ($110,000) |

**Step 1: Opening equity adjustment at 1 January 20X3**

$$\Delta E = -60000 \times (1-0.30) = -42000$$

**Step 2: 20X3 income statement effect**

The change in the inventory difference increases 20X3 cost of goods sold by $110{,}000 - 60{,}000 = 50{,}000$.

After tax, 20X3 net income falls by $50{,}000 \times 0.70 = 35{,}000$.

EPS falls by $35{,}000 / 200{,}000 = \$0.175$.

**Output**

| 20X3 Income Statement | As originally reported | Adjustment | As adjusted |
| --- | --- | --- | --- |
| Revenue | $9,000,000 | none | $9,000,000 |
| Cost of goods sold | $5,400,000 | +$50,000 | $5,450,000 |
| Operating expenses | $2,800,000 | none | $2,800,000 |
| Pre-tax income | $800,000 | ($50,000) | $750,000 |
| Income tax (30%) | $240,000 | ($15,000) | $225,000 |
| Net income | $560,000 | ($35,000) | $525,000 |
| EPS | $2.800 | ($0.175) | $2.625 |

| 31 Dec 20X3 Balance Sheet | As originally reported | Adjustment | As adjusted |
| --- | --- | --- | --- |
| Inventory | $1,150,000 | ($110,000) | $1,040,000 |
| Deferred tax liability | $150,000 | ($33,000) | $117,000 |
| Retained earnings | $3,000,000 | ($77,000) | $2,923,000 |

The cumulative retained earnings adjustment of $77,000 equals the opening adjustment of $42,000 plus the 20X3 after-tax effect of $35,000. Assets fall by $110,000, liabilities by $33,000, and equity by $77,000, so the balance sheet remains in balance.

**Conclusion of the example.** Opening retained earnings at 1 January 20X3 is reduced from the reported figure by $42,000. The 20X4 statements apply the weighted-average formula, with 20X3 comparatives shown as adjusted. [Inference] If the entity were an IFRS reporter and the change affected the opening statement of financial position of the preceding period materially, a third statement of financial position (IAS 1.40A) would be presented as at 1 January 20X3.

#### Special Cases Under US GAAP

- **Change from LIFO.** A change from LIFO to another method is applied retrospectively. A change to LIFO is commonly impracticable to apply retrospectively because base-year layers cannot be reconstructed, so it is applied prospectively from the beginning of the year in which the change is made, with the LIFO base inventory equal to the previous carrying amount.
- **Indirect effects.** Changes in current or future cash flows that result from a retrospective change, such as profit-sharing payments or incentive compensation, are recognised in the period of the change and are not retrospectively adjusted (ASC 250-10-45-8). Where the entity elects to adjust such effects, it must do so only if it is contractually required.
- **Change in presentation.** A change in classification, such as the line item in which a gain is presented, is generally treated as a retrospective reclassification of comparative amounts, with disclosure.
- **Interim periods.** Interim statements of the year of change are recast to reflect the new principle as if it had been applied from the beginning of the year (ASC 250-10-45-14; ASC 270).

### Changes in Accounting Estimates

#### Principles

- Estimates are an inherent part of financial reporting. Revising an estimate in light of new information is a normal and expected event, not a correction.
- The effect is recognised **prospectively** (IAS 8.36; ASC 250-10-45-17):
  - In the period of change if the change affects that period only.
  - In the period of change and future periods if the change affects both.
- The change is not a restatement and does not adjust opening retained earnings.
- Where a change gives rise to a change in assets, liabilities, or equity, it is recognised by adjusting the carrying amount of the related asset, liability, or equity item in the period of change (IAS 8.37).
- A change in estimate may be accompanied by a change in the cash-flow statement and other disclosures that require updates.

#### The 2021 IAS 8 Amendment (effective 1 January 2023)

The amendment, issued in February 2021, clarified that:

- Accounting estimates are monetary amounts in financial statements subject to measurement uncertainty.
- An accounting policy may require items to be measured using estimates. In that case, the entity develops an accounting estimate to achieve the objective set out by the policy.
- Changes in measurement techniques or inputs used to develop an accounting estimate are **changes in accounting estimates**, unless they result from the correction of prior-period errors (IAS 8.34, 8.34A).
- Examples of estimates include expected credit losses, net realisable value of inventory, the fair value of an asset or liability, and a warranty obligation.

The amendment narrowed some previous ambiguity about whether changing a measurement technique, for example moving from one valuation model to another, constituted a policy change.

#### Common Estimate Categories

| Category | Typical estimate | Example trigger |
| --- | --- | --- |
| Property, plant, and equipment | Useful life, residual value, depreciation pattern | Technology obsolescence, revised usage plans |
| Intangibles | Amortisation period, impairment assumptions | Legal or competitive developments |
| Receivables and financial assets | Expected credit losses | Changes in customer credit quality, macroeconomic forecasts |
| Inventory | Net realisable value, obsolescence reserve | Price declines, changes in demand |
| Provisions and contingencies | Warranty, litigation, restructuring, environmental | New claims, rulings, or settlement discussions |
| Employee benefits | Discount rate, mortality, salary growth, return on plan assets | Actuarial valuations |
| Revenue | Variable consideration, standalone selling prices, progress toward completion | Updated forecasts of rebates, returns, or costs to complete |
| Income taxes | Valuation allowance, uncertain tax positions | Changes in forecast taxable profit or tax rulings |
| Fair values | Level 3 inputs and models | Market developments |

Revenue recognised over time provides an additional illustration. Changes in the estimated costs to complete under the cost-to-cost input method are changes in estimate, and the cumulative catch-up is recognised in the period of change.

#### Change in Depreciation, Amortisation, or Depletion Method

| Framework | Classification | Consequence |
| --- | --- | --- |
| IFRS | Change in estimate (IAS 16.61; IAS 38.104) because the method reflects the expected pattern of consumption of future economic benefits | Prospective |
| US GAAP | Change in estimate effected by a change in accounting principle (ASC 250-10-45-18) | Prospective, and preferability must be justified. For SEC registrants, an auditor preferability letter is generally required |

IAS 16.51 also requires an entity to review the residual value and useful life at least at each financial year end, and the depreciation method as well. Any change is accounted for as a change in estimate.

#### Depreciation Revision Formula

If the net book value is $NBV$, the old remaining life is $n$, and the revised remaining life is $n'$, then:

$$\Delta D = \frac{NBV}{n'} - \frac{NBV}{n}$$

Where residual value $RV$ also changes from $RV$ to $RV'$:

$$D' = \frac{NBV - RV'}{n'}$$

#### Worked Example: Change in Useful Life and Residual Value

Delta Co. purchased machinery on 1 January 20X1 for $2,400,000. Initial estimates were a 10-year useful life and a residual value of $400,000, with straight-line depreciation.

- Annual depreciation 20X1–20X3: $\dfrac{2{,}400{,}000 - 400{,}000}{10} = 200{,}000$.
- Accumulated depreciation at 31 December 20X3: $600,000.
- Net book value at 1 January 20X4: $1,800,000.

On 1 January 20X4, management revises the total life to 14 years (11 remaining years from that date) and the residual value to $250,000, following an engineering review supported by new maintenance data.

$$D' = \frac{1{,}800{,}000 - 250{,}000}{11} = 140{,}909$$

**Output**

| Item | Value |
| --- | --- |
| Depreciation previously expected for 20X4 | $200,000 |
| Revised 20X4 depreciation | $140,909 |
| Pre-tax income increase | $59,091 |
| After-tax increase at 25% | $44,318 |
| Restatement of 20X1–20X3 | None |
| Journal entry for 20X4 | Dr Depreciation expense 140,909; Cr Accumulated depreciation 140,909 |

Required disclosure is the nature and amount of the change in estimate that affects the current period. Under US GAAP, ASC 250-10-50-4 additionally requires the effect on income from continuing operations, net income, and related per-share amounts for the current period. Where practicable, IAS 8.39–40 requires disclosure of the effect on future periods, or a statement that estimating it is impracticable.

#### Worked Example: Change in Expected Credit Loss Estimate

Epsilon Co. had a loss allowance of $480,000 on receivables of $8,000,000 at 31 December 20X3, equal to 6.0%. During 20X4, a new model calibrated with updated customer payment data, together with improved macroeconomic indicators, leads management to estimate losses of 4.5% on the year-end balance of $9,000,000.

- Required allowance at 31 December 20X4: $9{,}000{,}000 \times 4.5\% = 405{,}000$.
- Write-offs during 20X4 (assumed): $300,000.
- Allowance before 20X4 expense: $480{,}000 - 300{,}000 = 180{,}000$.
- Credit loss expense required for 20X4: $405{,}000 - 180{,}000 = 225{,}000$.

Under the previous 6.0% estimate, the required allowance would have been $540,000, so the expense would have been $360,000. The revised estimate reduces 20X4 expense by $135,000.

The reduction is recognised in 20X4 profit or loss and 20X3 results are not restated. Because the update of the model is a change in measurement technique, it is a change in an accounting estimate under IAS 8.34A. The entity should disclose the nature and amount of the change. [Inference] Where the change is material in the context of the entity's judgments and sources of estimation uncertainty, IAS 1.122 and IAS 1.125 disclosures are also relevant.

#### Revaluation Policy as a Special Case

The first-time adoption of a revaluation policy for property, plant, and equipment or intangible assets under IAS 16 or IAS 38 is treated as a revaluation in accordance with that standard, not as a policy change under IAS 8 (IAS 8.17). The entity records a revaluation surplus in other comprehensive income. Subsequent changes in revalued amounts also follow the specific standard.

### Disclosure Requirements

| Item | IFRS (IAS 8) | US GAAP (ASC 250-10-50) |
| --- | --- | --- |
| Policy change required by a standard | Title of the IFRS, nature of the change, a statement of transitional provisions and their potential effect on future periods, the adjustment for each line item and for basic and diluted EPS (current and each prior period, to the extent practicable), and the amount of the adjustment relating to periods before those presented (IAS 8.28) | Nature of and reason for the change, method of applying the change, description of prior-period information that has been retrospectively adjusted, the effect on income from continuing operations, net income, other affected line items, and per-share amounts, and the cumulative effect on opening retained earnings (ASC 250-10-50-1) |
| Voluntary policy change | In addition to the above, the reasons why the new policy provides reliable and more relevant information (IAS 8.29) | Reason why the newly adopted principle is preferable |
| Impracticability | Circumstances that led to the situation and how and from when the policy has been applied (IAS 8.29(d)) | Reasons why retrospective application is impracticable and the date from which the change has been applied |
| Estimate change | Nature and amount of a change in an accounting estimate that has an effect in the current period or is expected to have an effect in future periods, and a note if the future effect is not disclosed because it is impracticable to estimate (IAS 8.39–40) | Effect on income from continuing operations, net income, and related per-share amounts for the current period. Disclosure is also needed for effects on future periods if material (ASC 250-10-50-4) |
| Standards issued but not yet effective | Known or reasonably estimable information relevant to assessing the possible impact of a new IFRS, including its title, nature of the change, date of required adoption, and expected effect (IAS 8.30–31) | SEC registrants disclose the impact in accordance with SAB Topic 11.M |

### Interaction With Related Standards

- **IAS 1 and IFRS 18.** IAS 1.117–124 requires disclosure of material accounting policy information and of judgments and sources of estimation uncertainty. IAS 1.40A–40D requires a third statement of financial position when an entity applies a policy retrospectively, makes a retrospective restatement, or reclassifies items and the effect is material to the opening statement of financial position. IFRS 18 replaces IAS 1 for annual periods beginning on or after 1 January 2027.
- **IAS 34 and ASC 270.** Interim financial statements reflect the same policies as annual statements, except where a change is adopted after the beginning of the year, in which case the interim periods already reported within that year are restated.
- **IAS 33 and ASC 260.** Retrospective changes alter EPS for all periods presented. Estimate changes alter current-period EPS only.
- **IAS 12 and ASC 740.** Policy changes produce current and deferred tax effects, and tax authorities may require separate consent for method changes (for example, an IRS Form 3115 for tax accounting method changes in the United States).
- **IFRS 1.** First-time adopters apply specific exemptions and mandatory exceptions, not IAS 8.
- **IAS 10 and ASC 855.** A change in estimate resulting from new information after the reporting date, but before authorisation, is an adjusting or non-adjusting event, depending on whether it provides evidence of conditions that existed at the reporting date.

### Distinguishing Changes From Errors

| Consideration | Points to change in estimate | Points to error |
| --- | --- | --- |
| Information source | New data or developments after the prior statements were authorised | Reliable information available but ignored or misused |
| Method | Previously acceptable technique now refined | Technique was never acceptable or applied incorrectly |
| Documentation | Contemporaneous documents show reasonable judgment at the time | Contemporaneous documents show contrary evidence or ignored conclusions |
| Pattern | Isolated, well-supported adjustments | Persistent, directional adjustments that smooth earnings |

IAS 8.5 defines a prior-period error as arising from a failure to use, or a misuse of, reliable information that was available when the statements were authorised for issue and could reasonably be expected to have been obtained and taken into account. IAS 8.38 clarifies that a change in estimate relating to a prior period is not an error correction. Hindsight must not be used to reclassify a reasonable prior estimate as an error.

### Forensic Accounting Perspective

#### Red Flags

- Voluntary policy changes in periods of weak results, near debt-covenant tests, or ahead of bonus or equity-offering milestones.
- Lengthened useful lives, increased residual values, or switches to slower depreciation methods without operational justification.
- Successive reductions of reserves (bad debts, warranties, inventory obsolescence, restructuring) that increase earnings, particularly when business conditions have not improved.
- Revised revenue estimates (variable consideration constraints, percentage-of-completion inputs) that pull revenue forward.
- Changes in pension assumptions (discount rate, expected return) that decrease expense.
- Frequent changes in estimates in one direction, or "cookie jar" reserve releases that bridge a shortfall against analyst consensus.
- Policy changes described as "clarifications" or changes in "presentation" to avoid preferability analysis.
- Missing, vague, or recycled documentation supporting the change, and auditor pushback or auditor change.

#### Analytical Procedures

1. Build a **change log** of every policy change and estimate revision over 8–12 quarters, noting date, line item, direction, and pre-tax effect.
2. Compute the **earnings-effect ratio**:

$$R = \frac{|\Delta PTI|}{PTI_{\text{reported}}}$$

3. Test whether results cross critical thresholds because of the change, such as meeting analyst consensus, avoiding a loss, or satisfying a covenant. Evaluate whether the effect is concentrated in the threshold period.
4. Benchmark useful lives, depreciation methods, reserve ratios, and discount rates against peers and industry norms.
5. Compare estimate revisions with subsequent actual outcomes (back-testing). Systematic overestimates of reserves in good years followed by releases in weak years suggest earnings management.
6. Corroborate the stated trigger with independent evidence such as capex plans, maintenance logs, customer collection data, or legal correspondence.
7. Review emails, board and audit committee minutes, and valuation reports for evidence on timing, knowledge, and intent.

#### Beneish Indices Relevant to Estimate Manipulation

The depreciation index (DEPI) screens for a slower depreciation rate:

$$DEPI = \frac{Dep_{t-1}/(Dep_{t-1} + PPE_{t-1})}{Dep_{t}/(Dep_{t} + PPE_{t})}$$

where $PPE$ is net property, plant, and equipment. A value above 1 indicates a falling depreciation rate. In the Delta Co. example, the 20X3 rate is $200{,}000/(200{,}000+1{,}800{,}000)$ using NBV at the start of 20X4 as the 20X3 closing balance, i.e. 0.100, and the 20X4 rate is $140{,}909/(140{,}909+1{,}659{,}091)$, i.e. approximately 0.0783. Therefore $DEPI \approx 1.28$. The index is a screening statistic that signals the need for investigation and does not by itself prove manipulation.

The accruals-based indices (total accruals to total assets, TATA, and days' sales in receivables, DSRI) also help detect changes in reserve and revenue estimates.

#### Typical Manipulation Techniques

| Technique | Mechanism | Detection cue |
| --- | --- | --- |
| Extending asset lives | Reduces depreciation expense | DEPI above 1, no capex change, peers use shorter lives |
| Releasing reserves | Reverses earlier overaccruals into income | Reserve ratios fall while exposure does not |
| Switching inventory formula | Raises margins when prices rise or fall | Change timed to price trend, no operational rationale |
| Changing discount rates | Reduces pension or lease liabilities | Rate departs from high-quality bond benchmarks |
| Relabelling an error as a change in estimate | Avoids restatement and non-reliance filings | Information was available earlier, prior-period documents conflict |
| Voluntary policy changes with weak preferability | Enhances earnings or covenant metrics | Boilerplate preferability letter, no peer support |

### Audit and Governance Considerations

- **Auditor consistency evaluation.** Under PCAOB AS 2820 and ISA 710, auditors evaluate whether accounting principles are applied consistently and whether the change is appropriately accounted for and disclosed. For SEC registrants, the auditor evaluates preferability and issues the letter.
- **Estimates audit.** ISA 540 (Revised) and PCAOB AS 2501 require auditors to understand management's process, test methods, data, and assumptions, evaluate indicators of management bias, and consider whether an independent point estimate or range is appropriate.
- **Management bias.** Retrospective review of prior-year estimates against outcomes is a required procedure under ISA 540 (Revised).
- **Audit committee oversight.** The committee reviews significant policy choices, critical accounting estimates, and the consistency of each with prior periods. Critical accounting estimates disclosed in MD&A for SEC registrants are particularly relevant.
- **Internal control.** Controls over estimates and policy changes include formal policy approval, documentation of preferability or relevance and reliability analysis, model validation, and independent review of key assumptions.

### Common Pitfalls

- Applying retrospective treatment to an estimate change, or prospective treatment to a policy change.
- Treating a change in measurement basis as a change in estimate to avoid recasting comparatives.
- Overlooking the inseparability rule and failing to account for a combined change as an estimate.
- Missing the third statement of financial position under IFRS when a retrospective change has a material effect.
- Omitting tax, EPS, interim period, and indirect effects.
- Ignoring the preferability requirement and auditor preferability letter under US GAAP.
- Using hindsight to deem past estimates erroneous.
- Treating the initial application of a policy to a new or previously immaterial transaction as a policy change.
- Failing to disclose the future effect of a change in estimate when it is practicable.
- Assuming that impracticability is satisfied by cost or inconvenience.

**Key Points**

- Policy changes are applied retrospectively, as if the new policy had always been used, and estimate changes are applied prospectively.
- Voluntary changes require a "reliable and more relevant" demonstration under IFRS and "preferability" under US GAAP.
- A change in measurement technique or input is a change in estimate, a change in measurement basis is a policy change, and inseparable changes are treated as estimate changes.
- A change in depreciation method is a change in estimate under IFRS and a change in estimate effected by a change in principle under US GAAP.
- Disclosure must give users enough information to compare periods, quantifying effects on line items, net income, and EPS.
- Forensic analysis targets patterns of one-directional, threshold-driven changes and tests whether information existed before the change, in which case the matter is an error.

**Conclusion**

Changes in accounting policy and changes in accounting estimates draw on different information, follow different transition methods, and carry different disclosure and risk profiles. Policy changes demand recast comparatives and opening equity adjustments, and estimate changes pass prospectively through current earnings. Accurate classification, supported by contemporaneous evidence and judgment documentation, preserves comparability and reduces the risk of misstated results. For forensic accountants and auditors, the key task is testing whether management's label for a change is substantively correct, whether the trigger is genuine, and whether the cumulative pattern signals earnings management.

**Related Topics**

- Correction of prior-period errors and restatement mechanics
- Materiality assessment: SAB 99, SAB 108, and IFRS Practice Statement 2
- Change in reporting entity under ASC 250
- IFRS 18 transition and the amendments to IAS 8
- Critical accounting estimates and sources of estimation uncertainty disclosures
- Earnings management detection models (Beneish M-Score, Jones model, accrual quality)
- Impairment testing assumptions and estimate bias
- Expected credit loss models (IFRS 9, ASC 326) and estimate revisions
- Interim reporting of accounting changes (IAS 34, ASC 270)
- Tax accounting method changes and Form 3115
- Auditor consistency evaluation and preferability letters
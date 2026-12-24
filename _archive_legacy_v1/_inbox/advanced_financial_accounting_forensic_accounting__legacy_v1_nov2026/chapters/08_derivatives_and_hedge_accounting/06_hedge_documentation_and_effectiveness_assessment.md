## Hedge Documentation and Effectiveness Assessment

### Overview

Hedge accounting is an **elective, conditional** override of the normal measurement rules for derivatives and hedged items. The accounting is available only if two gatekeeping requirements are met:

1. **Formal designation and documentation** of the hedging relationship at inception, which establishes what is being hedged, with what, against which risk, and how success will be measured.
2. **Effectiveness assessment**, the demonstration, at inception and on an ongoing basis, that the hedging instrument and the hedged item are related so that the hedge achieves its purpose.

Documentation answers the question "what did management intend, and when?" Effectiveness assessment answers "does the relationship work economically, and how much ineffectiveness remains?" Failures in either are among the most common causes of hedge accounting restatements. They are also the principal evidence base in forensic engagements involving derivatives, because both are testable against contemporaneous records.

Two terms are used throughout:

- **Hedge effectiveness** is the degree to which changes in the fair value or cash flows of the hedging instrument offset changes in the fair value or cash flows of the hedged item attributable to the hedged risk.
- **Hedge ineffectiveness** is the extent to which the changes in the hedging instrument exceed (or, under some frameworks, differ from) the changes in the hedged item. Where recognized, it affects profit or loss.

### Standards Landscape

| Framework | Primary guidance | Documentation requirement | Effectiveness model |
| --- | --- | --- | --- |
| IFRS 9 | Paragraphs 6.4.1 and 6.5.1–6.5.6, B6.4.1–B6.4.19, B6.5.1–B6.5.21 | Formal designation and documentation at inception, including the risk management objective and strategy, and the assessment approach | Principle-based: economic relationship, credit risk does not dominate, hedge ratio. Prospective only. No 80–125% test. Rebalancing. |
| US GAAP | ASC 815-20-25 (hedge criteria), ASC 815-20-25-102 to 25-104 (shortcut), ASC 815-30 and 815-25 (accounting), ASU 2017-12 | Formal documentation at inception (including the method of assessing effectiveness) | "Highly effective" at inception and on an ongoing basis, assessed at least quarterly. Qualitative methods allowed in specified conditions. |
| IAS 39 (legacy) | Paragraphs 88–101, AG105–AG113A | Formal documentation at inception | Prospective and retrospective tests, with retrospective results in the 80–125% range |
| SFAS 133 (legacy) | Superseded by ASC 815 | Contemporaneous documentation | "Highly effective" prospective and retrospective; dollar-offset corridor used in practice |

Paragraph references and effective dates may vary by jurisdiction and amendment. Verify against the version of each standard in force for the reporting period.

### Part A: Hedge Documentation

#### Purpose and Timing

Documentation serves four functions:

- It **fixes the designation date**, so that hedge accounting starts prospectively and cannot be applied with hindsight.
- It records **management's intent and risk management strategy**, which is the anchor for later judgments.
- It specifies the **measurement approach**, so that effectiveness cannot be reassessed using a more favorable method after the fact.
- It gives auditors and regulators **evidence** that the relationship existed and qualified.

Hedge accounting cannot be applied retrospectively under either framework. If documentation is late, the hedge relationship begins on the date the documentation and designation are complete (IFRS), or the relationship does not qualify from the earlier trade date (US GAAP) [verify against facts and policy].

#### Required Contents

| Element | IFRS 9 expectation | US GAAP expectation | Practical content |
| --- | --- | --- | --- |
| Risk management objective and strategy | Required, including how the relationship fits the entity's overall strategy | Required (the entity's risk management objective and strategy for undertaking the hedge) | Reference to the board-approved hedging policy, the exposure being managed, and the target outcome (for example, convert floating to fixed) |
| Hedging instrument | Identification, including notional or quantity and any portion designated | Identification of the instrument, notional, and maturity | Trade ID, counterparty, trade date, terms, the legal entity that holds it |
| Hedged item | Identification, including the portion, layer, or component hedged | Identification, specific enough to determine when the transaction occurs for forecasts | Loan reference, forecast transaction (nature, volume, period), net investment amount |
| Nature of the risk hedged | Required (and any risk component must be separately identifiable and reliably measurable) | Required (benchmark rate, foreign exchange rate, commodity price, or other eligible risk) | For example SOFR OIS benchmark, EUR/USD spot, or a contractually specified component of a commodity price |
| Hedge type | Fair value, cash flow, or net investment | Fair value, cash flow, or net investment | Selection with the accounting model |
| Effectiveness approach | How the entity will assess whether the economic relationship and hedge ratio requirements are met, including sources of ineffectiveness | The method used for the initial and ongoing assessments and for measuring ineffectiveness where applicable (including any fallback method) | Qualitative, regression, dollar-offset, or hypothetical derivative; a fallback quantitative method |
| Hedge ratio | Required, and must reflect the quantities actually used | Not a separate documentation item in the same way, although the notional is specified | Quantities and ratio, with the rationale |
| Sources of ineffectiveness | Required (IFRS 9 6.4.1(b)) | Expected as part of the assessment documentation | Timing differences, credit valuation adjustments, index or tenor basis, curve differences |
| Excluded components | If any part of the instrument is excluded (forward points, option time value, currency basis spread), designation and treatment must be documented | Same | The election and the accounting approach |
| Rebalancing or discontinuation triggers | Recommended | Recommended | Criteria that prompt reassessment (for example credit downgrade, change in hedged volume) |
| Approvals and dates | Practice requirement | Practice requirement | Name, role, and date of preparer and approver, plus the date of designation |

#### Timing Rules and Practical Treatment

| Topic | IFRS 9 | US GAAP |
| --- | --- | --- |
| When documentation must exist | At the inception of the hedging relationship (the designation date) | At inception of the hedge (contemporaneous) |
| Retroactive designation | Not permitted. Hedge accounting is prospective from designation. | Not permitted. Documentation prepared after inception does not support the earlier period. |
| Initial effectiveness assessment | Performed at inception. Prospective only. | Performed at inception. ASU 2017-12 allows the initial quantitative assessment to be completed by the first quarterly assessment date, provided the method was documented at inception. |
| Trade date versus designation date | A derivative may be entered before designation. A non-zero initial fair value creates ineffectiveness on designation. | Same. A non-zero fair value affects shortcut eligibility and the measurement of the relationship. |
| Records retention | Entity policy and audit requirements | Entity policy, audit, and SEC requirements for registrants |

Auditors and regulators generally expect completion of documentation at or very close to the trade date, with a policy-defined and supportable grace period at most [Inference].

#### Illustrative Hedge Designation Memo (Cash Flow Hedge)

| Field | Content |
| --- | --- |
| Hedge ID | CFH-2026-014 |
| Designation date | 15 January 2026 (same date as the swap trade) |
| Reporting entity / holder | Parent Treasury Entity |
| Risk management objective | Fix the interest cost on the $10,000,000 variable-rate term loan to reduce earnings volatility from SOFR movements |
| Hedging instrument | Pay-fixed 4.00% / receive 3-month Term SOFR interest rate swap, notional $10,000,000, maturity 15 January 2029, counterparty Bank A |
| Hedged item | Variable interest payments on the term loan (SOFR + 2.00%), quarterly resets and payments, same dates as the swap |
| Hedged risk | Variability in cash flows attributable to changes in the SOFR benchmark rate |
| Hedge type | Cash flow hedge |
| Designation | Full swap designated. No excluded components. |
| Hedge ratio | 1:1 (notional $10,000,000 to $10,000,000) |
| IFRS 9 assessment | Economic relationship by critical terms match (notional, reset dates, index, maturity). Credit risk assessment: counterparty is an investment-grade bank. Sources of ineffectiveness: counterparty credit valuation adjustment, differences in discount curves. |
| US GAAP assessment | Initial assessment: qualitative (critical terms match). Subsequent assessments: qualitative each quarter. Fallback: quantitative, hypothetical derivative method with regression if circumstances change. |
| Ineffectiveness measurement | Hypothetical derivative method (IFRS 9 lower-of test) |
| Reassessment triggers | Credit downgrade of the counterparty or borrower; amendment or prepayment of the loan; change in the forecast quantity or timing |
| Prepared by / approved by | Treasury analyst, name and date. Controller, name and date. |

The numbers in this table are illustrative.

#### Amending and Updating Documentation

| Event | IFRS 9 | US GAAP |
| --- | --- | --- |
| Hedge ratio no longer appropriate, objective unchanged | **Rebalancing** is required, and the documentation is updated | No rebalancing concept. Entity may adjust the designation or de-designate and redesignate. |
| Risk management objective changes | Hedge accounting is discontinued prospectively | De-designation is permitted, and a new hedge can be documented |
| Hedging instrument terminated, sold, or expires | Discontinue prospectively (partial discontinuation if only part) | Discontinue prospectively |
| Change in the effectiveness method | Update the documentation. A method that provides a reasonable assessment of the economic relationship is required. | Update the documentation contemporaneously. ASU 2017-12 allows switching between qualitative and quantitative methods when the documentation provides for it [verify]. |
| Interest rate benchmark reform | Documentation updated for the alternative benchmark rate under the reform amendments | Documentation updated under ASC 848 expedients, where applicable |
| Voluntary de-designation | Not permitted while criteria are still met and the objective is unchanged | Permitted |

#### Governance and Control Environment

Controls that support defensible documentation include:

- A **board-approved hedging policy** that defines permitted instruments, exposures, ratios, and approval levels.
- **Segregation of duties** between the traders who execute the derivative, the treasury staff who document the designation, and the accountants who test effectiveness and record the entries.
- A **hedge documentation template** with mandatory fields, version control, and a date stamp generated by a system and not typed by hand.
- **Linkage between the treasury management system and the general ledger**, so that each trade ID maps to exactly one documented hedge relationship (or none).
- A **checklist** that confirms eligibility of the hedged item, risk, and instrument before designation.
- **Periodic independent review** by accounting policy, internal audit, or the external auditors.

### Part B: Effectiveness Assessment

#### Conceptual Differences Between Models

| Feature | IAS 39 / SFAS 133 (legacy) | IFRS 9 | US GAAP (ASC 815, after ASU 2017-12) |
| --- | --- | --- | --- |
| Bright-line corridor | 80–125% retrospective | None | None in the Codification. Entities often use internal thresholds. |
| Assessment direction | Prospective and retrospective | Prospective only | Prospective at inception. Ongoing, with qualitative allowances. |
| Frequency | At least each reporting date | At each reporting date or on a significant change in circumstances | Whenever financial statements or earnings are reported, and at least quarterly |
| Ineffectiveness | Separately measured and recognized in profit or loss | Measured and recognized | Not separately measured or reported for hedging relationships that remain highly effective |
| Failure consequence | Discontinue hedge accounting | Rebalance if possible, otherwise discontinue prospectively | Discontinue prospectively |

#### IFRS 9 Requirements

IFRS 9 6.4.1(c) requires all of the following:

1. **An economic relationship.** The hedging instrument and the hedged item must have values that generally move in opposite directions because of the hedged risk.
2. **The effect of credit risk does not dominate** the value changes that result from that economic relationship.
3. **A hedge ratio** that is the same as the one the entity actually uses, and that does not intentionally create ineffectiveness that would lead to an accounting outcome inconsistent with the purpose of hedge accounting.

**Assessing the economic relationship.** The entity chooses a method that fits its circumstances and documents it. The standard does not prescribe one.

- **Qualitative:** If the critical terms (notional, maturity, underlying, timing) of the instrument and the hedged item match or are closely aligned, the relationship can be assumed.
- **Quantitative:** Regression analysis, dollar-offset, or comparison with a hypothetical derivative.

**Credit risk dominance.** Credit risk dominates when the effect of credit losses on the instrument or the hedged item outweighs the value changes that arise from the economic relationship. An example is a hedge in which the counterparty is distressed and its probability of default drives the derivative's value.

**Hedge ratio and rebalancing.** The hedge ratio should reflect the ratio of quantities used in risk management. If the relationship stops meeting the effectiveness requirement relating to the hedge ratio but the risk management objective is unchanged, the entity must **rebalance**: it adjusts the quantity of the hedged item or the hedging instrument. Hedge ineffectiveness is measured and recognized immediately before rebalancing. A change in the risk management objective is not a rebalancing event. It leads to discontinuation.

**Sources of ineffectiveness** that IFRS 9 expects entities to analyze include:

- Differences in timing of cash flows or reset dates.
- Differences in notional, quantity, or maturity.
- Differences in the underlying or index (basis risk).
- Counterparty credit risk (credit valuation adjustment).
- Differences in discount curves.
- A non-zero fair value of the hedging instrument at designation.
- Option time value, forward points, and currency basis excluded from the designation.

#### US GAAP Requirements

ASC 815-20-25 requires that the hedging relationship be **expected to be highly effective** in achieving offsetting changes in fair value or cash flows attributable to the hedged risk, both at inception and on an ongoing basis.

- **Initial prospective assessment:** Performed at hedge inception. A quantitative assessment is generally required unless a qualitative method is supportable (for example, a critical terms match or the shortcut method). ASU 2017-12 gives entities until the first quarterly assessment date to complete the initial quantitative assessment, provided the method is documented at inception.
- **Ongoing assessments:** At least every quarter and whenever financial statements are issued. If the initial quantitative assessment shows that the relationship was highly effective with a substantial cushion, an entity may use a qualitative assessment thereafter, if facts and circumstances support it, and must return to a quantitative assessment if they no longer do.
- **Excluded components:** Entities may exclude components such as forward points or option time value from the assessment. The amounts are then recognized under the amortization approach or at fair value in earnings.
- **Consequence of failure:** Hedge accounting is discontinued prospectively.

**Shortcut method.** For a qualifying interest rate swap, the shortcut method allows an entity to assume no ineffectiveness without a periodic quantitative assessment. Conditions under ASC 815-20-25-102 through 25-104 include the following (specific conditions differ for fair value and cash flow hedges, so verify against the Codification):

- The notional of the swap matches the principal of the hedged item.
- The fair value of the swap at inception is zero (subject to specific relief for items such as bid-ask spread [verify]).
- The formula for computing net settlements is the same for each settlement.
- The hedged item is not prepayable, unless the swap has a matching option.
- The swap's variable leg uses the designated benchmark rate of the hedged item.
- The expiration date of the swap matches the maturity of the hedged item.
- Any cap or floor on the variable rate is the same on the swap and the hedged item.
- The repricing interval of the variable rate is frequent enough to support the assumption of a market rate.
- All other terms are typical of those instruments and do not invalidate the assumption.

If any condition fails and no alternative method was documented, hedge accounting is not available for the whole period from inception. ASU 2017-12 provides a mechanism that can allow the entity to continue hedge accounting using a documented quantitative method (a "long-haul" method) in some circumstances [verify against ASC 815-20-25-117 and related guidance].

**Critical terms match.** Where the critical terms of the hedging instrument and hedged forecast transaction or item match, an entity may conclude that the relationship is highly effective and assume that changes in value offset. Critical terms typically include the underlying, notional, maturity, timing, and currency. ASU 2017-12 extended this approach to a broader range of forecast transactions.

#### Catalog of Quantitative Methods

| Method | Description | Typical use | Limitations |
| --- | --- | --- | --- |
| **Dollar-offset (period)** | Ratio of the change in fair value of the instrument to that of the hedged item in each period | Simple hedges with stable relationships | Unstable when changes are small, so small denominators give extreme ratios |
| **Dollar-offset (cumulative)** | Ratio of cumulative changes since inception | Hedges where period results are noisy | Unstable early in the hedge and whenever cumulative changes are close to zero |
| **Regression analysis** | Statistical regression of changes in the instrument on changes in the hedged item | Hedges with basis risk (cross-commodity, proxy currency) | Requires sufficient data. Results depend on sample window and data frequency. |
| **Hypothetical derivative** | Compare the actual derivative with a perfect hypothetical derivative that mirrors the hedged item's critical terms | Cash flow hedges, and ineffectiveness measurement | Needs a defensible valuation of the hypothetical derivative |
| **Change-in-variable-cash-flows** | Compare the change in the variable cash flows of the derivative with those of the hedged item | Cash flow hedges of floating-rate items | Limited to hedges with variable cash flow terms |
| **Variance reduction** | Percentage reduction in variance of the hedged position relative to the unhedged position | Portfolio and proxy hedges | Entity-specific thresholds. It measures risk reduction, not offset. |
| **Critical terms match** (qualitative) | Match of critical terms supports an assertion of offset | Plain-vanilla relationships | Must be reassessed when terms or credit conditions change |
| **Shortcut method** (US GAAP) | Assumes perfect effectiveness if conditions are met | Interest rate swaps hedging fixed-rate debt or variable-rate debt | Conditions are strict, and failure can invalidate the whole hedge period |

**Formulas**

Dollar-offset ratio in period $t$:

$$DO_t=\left|\frac{\Delta FV_{HI,t}}{\Delta FV_{HD,t}}\right|$$

Cumulative dollar-offset ratio:

$$DO^{cum}_t=\left|\frac{\sum_{i=1}^{t}\Delta FV_{HI,i}}{\sum_{i=1}^{t}\Delta FV_{HD,i}}\right|$$

Regression of instrument changes on hedged item changes:

$$\Delta FV_{HI,i}=\alpha+\beta\,\Delta FV_{HD,i}+\varepsilon_i$$

For a well-functioning hedge, the slope $\beta$ is close to $-1$ and the coefficient of determination $R^2$ is high. Common conventions are $R^2\ge 0.80$, a slope between $-0.80$ and $-1.25$, and a statistically significant F-test. These thresholds originate in legacy practice and are not mandated by either IFRS 9 or the Codification [Inference].

The hedge ratio that minimizes variance of the hedged position is:

$$h^{*}=-\beta=\rho\,\frac{\sigma_{HD}}{\sigma_{HI}}$$

where $\rho$ is the correlation between changes in the hedged item and the hedging instrument, and $\sigma_{HD}$ and $\sigma_{HI}$ are their standard deviations.

#### Measuring Ineffectiveness

| Hedge type | IFRS 9 | US GAAP (after ASU 2017-12) |
| --- | --- | --- |
| Fair value hedge | Change in fair value of the hedged item (hedged risk) goes to profit or loss alongside the instrument. Net amount is ineffectiveness. | Both changes go to the same income statement line. Net amount is not separately labeled as ineffectiveness. |
| Cash flow hedge | Lower-of test: the reserve holds the lower, in absolute amount, of the cumulative instrument change and the cumulative hypothetical derivative change. The excess goes to profit or loss. | The entire change in fair value of the instrument included in the assessment goes to OCI. No separate ineffectiveness. |
| Net investment hedge | Effective portion to OCI. Ineffective portion (for example over-hedge) to profit or loss. | Entire change included in the assessment to the cumulative translation adjustment in OCI |

#### Assessment Lifecycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" role="img">
<title>Hedge Documentation and Effectiveness Assessment Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="820" height="360" fill="#ffffff" stroke="#999999" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hedge Documentation and Effectiveness Assessment Lifecycle (svg_diagram)</text>
<rect x="20" y="60" width="170" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" />
<text x="105" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Inception</text>
<text x="105" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Designation and</text>
<text x="105" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">formal documentation</text>
<rect x="225" y="60" width="170" height="90" rx="8" fill="#fde68a" stroke="#92400e" />
<text x="310" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">2. Initial Assessment</text>
<text x="310" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Economic relationship /</text>
<text x="310" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">highly effective expectation</text>
<rect x="430" y="60" width="170" height="90" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="515" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">3. Ongoing Assessment</text>
<text x="515" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Each reporting date or</text>
<text x="515" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">quarter, plus triggers</text>
<rect x="635" y="60" width="165" height="90" rx="8" fill="#e9d5ff" stroke="#6b21a8" />
<text x="717" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">4. Measurement</text>
<text x="717" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ineffectiveness and</text>
<text x="717" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">accounting entries</text>
<line x1="190" y1="105" x2="225" y2="105" stroke="#374151" stroke-width="2" />
<line x1="395" y1="105" x2="430" y2="105" stroke="#374151" stroke-width="2" />
<line x1="600" y1="105" x2="635" y2="105" stroke="#374151" stroke-width="2" />
<rect x="225" y="230" width="170" height="80" rx="8" fill="#fecaca" stroke="#991b1b" />
<text x="310" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">5a. Rebalance (IFRS 9)</text>
<text x="310" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Adjust hedge ratio if</text>
<text x="310" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">objective unchanged</text>
<rect x="430" y="230" width="170" height="80" rx="8" fill="#fecaca" stroke="#991b1b" />
<text x="515" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">5b. Discontinue</text>
<text x="515" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Criteria fail or objective</text>
<text x="515" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">changes (prospective)</text>
<line x1="515" y1="150" x2="515" y2="230" stroke="#991b1b" stroke-width="2" stroke-dasharray="5,4" />
<line x1="515" y1="190" x2="310" y2="190" stroke="#991b1b" stroke-width="2" stroke-dasharray="5,4" />
<line x1="310" y1="190" x2="310" y2="230" stroke="#991b1b" stroke-width="2" stroke-dasharray="5,4" />
<text x="410" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Documentation fixes the designation date and the assessment method before outcomes are known</text>
</svg>

#### Method Selection and Outcome Workflow

```mermaid
flowchart TD
    A["New hedging relationship"] --> B{"Documentation complete at inception?"}
    B -- "No" --> X["No hedge accounting for the period before documentation"]
    B -- "Yes" --> C{"Eligible item, risk, instrument?"}
    C -- "No" --> X
    C -- "Yes" --> D{"Framework"}
    D -- "IFRS 9" --> E["Assess economic relationship, credit risk dominance, hedge ratio"]
    D -- "US GAAP" --> F{"Shortcut or critical terms match conditions met?"}
    F -- "Yes" --> G["Qualitative or assumed effectiveness; document each condition"]
    F -- "No" --> H["Quantitative method: regression, dollar-offset, hypothetical derivative"]
    E --> I{"Criteria met?"}
    G --> I
    H --> I
    I -- "No" --> J{"IFRS 9: ratio issue with objective unchanged?"}
    J -- "Yes" --> K["Rebalance, record ineffectiveness first"]
    J -- "No" --> L["Discontinue prospectively"]
    I -- "Yes" --> M["Measure and record ineffectiveness (IFRS) or OCI/earnings amounts (US GAAP)"]
    K --> M
    M --> N["Reassess each period and on trigger events"]
    N --> I
```

### Worked Examples

**Example 1: Quantitative Assessment with Dollar-Offset and Regression**

**Facts**

- An entity hedges the benchmark interest rate risk of a fixed-rate asset with a swap. For 12 months, it records the monthly changes in fair value of the hedged item (attributable to the hedged risk) and of the swap, in thousands of dollars.
- The entity's policy tests the period dollar-offset ratio against 80–125%, performs a regression on the 12 observations, and monitors the cumulative ratio. The thresholds are policy choices.

| Month | Δ Hedged item ($000) | Δ Swap ($000) | Period offset | Cumulative hedged ($000) | Cumulative swap ($000) | Cumulative offset | Net P&L ($000) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | (120) | 118 | 98.3% | (120) | 118 | 98.3% | (2) |
| 2 | 85 | (80) | 94.1% | (35) | 38 | 108.6% | 5 |
| 3 | (60) | 63 | 105.0% | (95) | 101 | 106.3% | 3 |
| 4 | 140 | (136) | 97.1% | 45 | (35) | 77.8% | 4 |
| 5 | (95) | 99 | 104.2% | (50) | 64 | 128.0% | 4 |
| 6 | 70 | (66) | 94.3% | 20 | (2) | 10.0% | 4 |
| 7 | (150) | 148 | 98.7% | (130) | 146 | 112.3% | (2) |
| 8 | 110 | (112) | 101.8% | (20) | 34 | 170.0% | (2) |
| 9 | (40) | 41 | 102.5% | (60) | 75 | 125.0% | 1 |
| 10 | 90 | (88) | 97.8% | 30 | (13) | 43.3% | 2 |
| 11 | (130) | 126 | 96.9% | (100) | 113 | 113.0% | (4) |
| 12 | 60 | (64) | 106.7% | (40) | 49 | 122.5% | (4) |

**Output**

| Statistic | Result |
| --- | --- |
| Period offset range | 94.1% to 106.7% (all within 80–125%) |
| Regression slope $\beta$ | −0.988 |
| $R^2$ | 0.9991 |
| Implied hedge ratio ($-\beta$) | 0.988 |
| Cumulative net effect in profit or loss | +$9,000 |
| Cumulative offset at month 12 | 122.5% |

**Interpretation.** The relationship is highly effective on a period basis and by regression. The cumulative offset ratio, however, swings from 10.0% in month 6 to 170.0% in month 8 even though period results are consistently close to 100%. The cumulative ratio is unstable when cumulative changes in the hedged item are small, so it can produce false failures. An entity that relies on the cumulative test alone would have failed the hedge in months 4, 6, 8, and 10 for statistical reasons and not economic ones. The documented method must therefore specify which ratio is tested and how small denominators are handled.

**Example 2: Invalid Shortcut Method and Restatement Effect**

**Facts**

- An entity issues $50,000,000 of 5-year, 5.00% fixed-rate notes and enters a receive-fixed swap designated as a fair value hedge of benchmark interest rate risk. It applies the shortcut method.
- The swap matures in 4.5 years while the notes mature in 5 years, so the expiration condition is not met.
- Over three years, the swap has lost $1,200,000 in fair value, and the notes' fair value attributable to the benchmark rate has fallen by $1,150,000 (a gain on the liability). Tax is ignored.

**As originally recorded under the shortcut method**

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Notes payable (basis adjustment) | 1,200,000 |  |
| Swap derivative liability |  | 1,200,000 |

No amount reaches profit or loss, because the hedged item's adjustment is assumed to equal the swap's change.

**Restatement outcomes**

| Scenario | Treatment | Restatement entry ($) | Cumulative pre-tax earnings effect ($) |
| --- | --- | --- | --- |
| Hedge accounting invalid, no documented fallback method | Swap loss goes to profit or loss. Basis adjustment reversed. | Dr Loss on derivative 1,200,000, Cr Notes payable 1,200,000 | (1,200,000) |
| Hedge qualifies under a documented long-haul fallback method | Basis adjustment equals the hedged item's actual change ($1,150,000). Difference is ineffectiveness. | Dr Loss on derivative 50,000, Cr Notes payable 50,000 | (50,000) |

**Output**

The long-haul dollar-offset ratio is 1,200,000 ÷ 1,150,000 ≈ 104.3%, which would support a highly effective conclusion. The difference between the two scenarios ($1,150,000) shows why documentation of the method, including any fallback, can decide the size of a restatement. The entity's ability to apply a long-haul fallback depends on the specific facts and the standard's conditions [verify].

**Example 3: IFRS 9 Rebalancing**

**Facts**

- An entity hedges a forecast purchase of **100,000 barrels** of jet fuel using crude oil futures, designated at a ratio of **1.00** (100,000 barrels of futures). Management's risk analysis later shows that jet fuel prices move 0.80 for each 1.00 move in crude, so the appropriate hedge ratio is **0.80**.
- Since designation, crude has risen by $1.50 per barrel and jet fuel by $1.20 per barrel. The forecast purchase remains highly probable.

| Item | Calculation | Amount ($) |
| --- | --- | --- |
| Cumulative gain on the futures | 100,000 × 1.50 | 150,000 |
| Cumulative change in the hypothetical derivative | 100,000 × 1.20 | 120,000 |
| Amount in OCI (lower of the two) |  | 120,000 |
| Ineffectiveness in profit or loss (over-hedge) | 150,000 − 120,000 | 30,000 |

**Entry before rebalancing**

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Futures contract asset | 150,000 |  |
| OCI: cash flow hedge reserve |  | 120,000 |
| Gain on derivative (ineffectiveness) |  | 30,000 |

**Rebalancing.** The entity then reduces the designated hedging instrument to **80,000 barrels**. The ratio of 0.80 gives an expected offset of 80,000 × 1.50 = $120,000 against 100,000 × 1.20 = $120,000. The 20,000 barrels of futures no longer designated are accounted for at fair value through profit or loss from that date. Amounts already in the reserve stay there, because the forecast purchase is still expected to occur. Ineffectiveness was recognized before the rebalancing, as IFRS 9 requires.

### Practical Example: Effectiveness Screening in Python

The following snippet reproduces the calculations in Example 1. The thresholds are illustrative, and the output depends on the data and policy.

```python
import numpy as np, pandas as pd
from scipy import stats

hd = np.array([-120, 85, -60, 140, -95, 70, -150, 110, -40, 90, -130, 60], float)   # $000, hedged item (hedged risk)
hi = np.array([ 118,-80,  63,-136,  99,-66,  148,-112,  41,-88,  126,-64], float)   # $000, hedging instrument

df = pd.DataFrame({"month": range(1,13), "d_hd": hd, "d_hi": hi})
df["period_do"] = (df.d_hi/df.d_hd).abs()
df["cum_hd"] = df.d_hd.cumsum()
df["cum_hi"] = df.d_hi.cumsum()
df["cum_do"] = (df.cum_hi/df.cum_hd).abs()
df["period_outside_80_125"] = ~df.period_do.between(0.80,1.25)
df["net_pl"] = df.d_hi + df.d_hd
print(df.round(3).to_string(index=False))

res = stats.linregress(hd, hi)
print("\nslope", round(res.slope,4), "intercept", round(res.intercept,3), "R2", round(res.rvalue**2,4), "p", res.pvalue)
print("cum net P&L ($000):", df.net_pl.sum(), " cum DO:", round(df.cum_do.iloc[-1],4))
print("hedge ratio = -slope:", round(-res.slope,4))
```

**Output**



```
 month  d_hd  d_hi  period_do  cum_hd  cum_hi  cum_do  period_outside_80_125  net_pl
     1  -120.0   118.0      0.983  -120.0   118.0   0.983                  False    -2.0
     2    85.0   -80.0      0.941   -35.0    38.0   1.086                  False     5.0
     3   -60.0    63.0      1.050   -95.0   101.0   1.063                  False     3.0
     4   140.0  -136.0      0.971    45.0   -35.0   0.778                  False     4.0
     5   -95.0    99.0      1.042   -50.0    64.0   1.280                  False     4.0
     6    70.0   -66.0      0.943    20.0    -2.0   0.100                  False     4.0
     7  -150.0   148.0      0.987  -130.0   146.0   1.123                  False    -2.0
     8   110.0  -112.0      1.018   -20.0    34.0   1.700                  False    -2.0
     9   -40.0    41.0      1.025   -60.0    75.0   1.250                  False     1.0
    10    90.0   -88.0      0.978    30.0   -13.0   0.433                  False     2.0
    11  -130.0   126.0      0.969  -100.0   113.0   1.130                  False    -4.0
    12    60.0   -64.0      1.067   -40.0    49.0   1.225                  False    -4.0

slope -0.988 intercept 0.79 R2 0.9991 p 1.3301966212675086e-16
cum net P&L ($000): 9.0  cum DO: 1.225
hedge ratio = -slope: 0.988
```

### Disclosure Requirements

**IFRS 7 (paragraphs 21A–24G)** requires, among other items:

- The entity's risk management strategy and how it is applied to manage risk.
- The terms and conditions of hedging instruments, including nominal amounts, average prices or rates, and timing.
- The sources of hedge ineffectiveness that are expected to affect the hedging relationship (IFRS 7 paragraph 23F).
- The hedge ratio and how the entity determines it.
- The changes in value of the hedging instrument and the hedged item used as the basis for recognizing ineffectiveness, and the ineffectiveness recognized in profit or loss.
- The effect of rebalancing and the reconciliation of the hedge reserve.

**US GAAP (ASC 815-10-50)** requires, among other items:

- A description of the entity's objectives and strategies for using derivatives.
- The fair value of derivatives and the location of gains and losses in the financial statements.
- The amounts recognized in OCI and reclassified into earnings, by line item.
- For fair value hedges, the carrying amount of hedged items and the cumulative fair value hedging adjustments.
- For the shortcut method and any assumed-effectiveness approach, entities typically describe the policy and the basis for the assertions, to support the reasonableness of the accounting [Inference on specific presentation].

### Forensic Accounting Perspective

Documentation and effectiveness assessment are the control points that determine whether a derivative's volatility reaches earnings. Both depend on records that management creates and that can be backdated, tailored, or selectively tested. Hedge accounting failures, especially misapplied shortcut method conclusions and inadequate contemporaneous documentation, have repeatedly produced restatements. Regulatory findings on SFAS 133 hedge accounting at Fannie Mae from 2004 onward remain a frequently cited case.

#### Common Schemes and Red Flags

| Scheme | Description | Red flags | Forensic procedures |
| --- | --- | --- | --- |
| **Backdated or retroactive documentation** | Preparing the memo after the market has moved so that a favorable derivative is designated | File metadata later than the trade date; unsigned or undated memos; approval signatures that postdate period end | Compare trade confirmations, system timestamps, file metadata, and email trails. Interview preparers and approvers. |
| **Boilerplate documentation** | Generic memos that do not identify the specific instrument, item, or risk, and are reused across hedges | Identical text across hedges; missing trade IDs; descriptions that do not match the actual terms | Map each memo field to the trade ticket and loan agreement. Test for terms that do not reconcile. |
| **Improper shortcut method** | Applying the shortcut method to swaps that fail the conditions (term, reset date, non-zero initial fair value, embedded options) | Mismatched maturity or payment dates; swap off-market at inception; no ongoing assessment | Re-perform each condition term by term. Re-compute using the long-haul method. Quantify the restatement range. |
| **Method shopping** | Switching between quantitative and qualitative methods, or between dollar-offset and regression, to obtain a passing result | Method changes after a failed test; documentation silent on the fallback method | Roll forward each period's method and result. Compare to the documented method at inception. |
| **Window and sample manipulation** | Choosing regression observation windows, data frequency, or outlier exclusions to raise $R^2$ | Changes in sample period; outliers removed without a policy; $R^2$ just above threshold | Re-run regressions using the policy's windows and unfiltered data. Perform sensitivity tests. |
| **Threshold tuning** | Adjusting internal thresholds (for example 75–133%) after a result narrowly fails | Policy revisions near period ends; inconsistent thresholds across hedges | Inspect policy version history and approvals. Compare thresholds applied to similar hedges. |
| **Cumulative-versus-period cherry-picking** | Reporting whichever dollar-offset ratio passes in a period | Test reports that alternate bases | Compare reported ratios to the documented basis. Recompute both. |
| **Failure to retest on trigger events** | Not reassessing after a credit downgrade, loan amendment, or change in forecast | Events in minutes or credit reports with no corresponding reassessment | Build an event timeline and look for tests that should have occurred. |
| **Designation and de-designation gaming** | De-designating hedges when results are unfavorable and redesignating off-market derivatives to reset the basis | Frequent de-designation and redesignation; derivatives designated with large non-zero fair values | Review designation history and initial fair values. Compare to the stated risk management policy. |
| **Valuation manipulation** | Using non-market inputs, stale curves, or omitting credit valuation adjustments so that offset appears near perfect | Offset ratios persistently near 100.00%; valuations that disagree with counterparty statements | Independent revaluation, counterparty confirmation, comparison of curves with market data. |
| **Ignored credit risk dominance** | Failing to consider counterparty distress when asserting an economic relationship | Counterparty downgrade or default concerns with no analysis | Examine credit assessments and compare to the relationship's assertions. |
| **Concealed ineffectiveness** | Netting ineffectiveness into other lines or omitting disclosure | Ineffectiveness absent in periods with obvious mismatches; disclosures that do not reconcile | Tie ledger accounts to disclosure tables. Recompute ineffectiveness. |

#### Forensic Analytical Tests

1. **Timeline reconstruction.** Tabulate trade date, system booking date, documentation date, approval date, and first assessment date for every hedge. Investigate any hedge whose documentation date follows an adverse market move.
2. **Trade-to-memo reconciliation.** Compare notional, rate, dates, and counterparty on the memo to the confirmation and the ledger.
3. **Reperformance of qualifying conditions.** For each shortcut method or critical-terms-match assertion, re-test every condition using source documents.
4. **Independent effectiveness recalculation.** Recompute dollar-offset, regression, and hypothetical derivative results using independent market data and valuation models.
5. **Method and threshold consistency.** Verify that the method and threshold used each period equal the documented ones, and that any change has a documented rationale and approval.
6. **Offset-ratio distribution analysis.** Genuine hedges show noise. Ratios that cluster at exactly 100% for dissimilar items suggest that the hedged item's fair value was derived from the derivative.
7. **Trigger-event coverage.** Compare credit rating changes, amendments, prepayments, and forecast revisions against the dates of reassessment.
8. **Designation history analysis.** List designations, de-designations, and redesignations by period, and test whether they correlate with earnings targets or covenant thresholds.
9. **Rebalancing and ineffectiveness trace (IFRS).** Confirm that ineffectiveness was recognized before each rebalancing and that the revised ratio reflects the risk management practice.
10. **Disclosure reconciliation.** Tie disclosed ineffectiveness, sources of ineffectiveness, and hedge ratios to the ledger and the effectiveness workpapers.

### Common Pitfalls

- Treating documentation as an after-the-fact formality and completing it after the trade date.
- Describing the hedged item too generally (for example "forecast sales") so that the transaction cannot be identified when it occurs.
- Failing to document a fallback quantitative method when relying on the shortcut method or a qualitative approach.
- Relying on cumulative dollar-offset ratios early in a hedge's life or when cumulative changes are small.
- Applying the 80–125% corridor as a legal requirement under IFRS 9 or the Codification, when it is an entity policy [Inference].
- Using regression results from a window that is not representative of the hedge's term.
- Ignoring the effect of credit risk on the derivative's value and on the economic relationship.
- Treating a change in the risk management objective as a rebalancing event, instead of discontinuing.
- Rebalancing without first recognizing ineffectiveness measured under the old ratio.
- Continuing a qualitative assessment after facts and circumstances have changed.
- Designating a derivative with a large non-zero fair value without accounting for the resulting ineffectiveness.
- Not retaining supporting data for assessments, which makes later audit or regulatory reperformance impossible.

**Key Points**

- Hedge accounting requires formal, contemporaneous designation and documentation at inception. It cannot be applied retroactively.
- Documentation must identify the instrument, the hedged item, the risk, the hedge type, the effectiveness method, and the sources of ineffectiveness. Under IFRS 9 it must also state the hedge ratio and the risk management objective.
- IFRS 9 replaced the 80–125% test with three principle-based requirements: an economic relationship, no dominance of credit risk, and a hedge ratio consistent with risk management. It requires rebalancing when the ratio drifts and the objective is unchanged.
- US GAAP requires a highly effective relationship at inception and on an ongoing basis, with at least quarterly assessments. ASU 2017-12 allows qualitative follow-up assessments, extends the time for the initial quantitative assessment, and removes separate measurement of ineffectiveness.
- Quantitative methods include dollar-offset, regression, and the hypothetical derivative. Each has limitations. Cumulative dollar-offset in particular is unstable when cumulative changes are small.
- Documentation of the method and any fallback method can decide how large a restatement is when a shortcut method conclusion fails.
- Forensic work concentrates on documentation timing, template integrity, method and sample consistency, reperformance of effectiveness, and designation and de-designation patterns.

**Conclusion**

Hedge documentation and effectiveness assessment are the two gatekeepers of hedge accounting. Documentation records, before outcomes are known, what the entity is hedging, with what, and how success will be judged. The effectiveness assessment tests whether the relationship works and quantifies what remains unhedged. IFRS 9 and US GAAP differ in how they define and measure effectiveness, but both depend on records that management controls. For forensic accountants, each element (timeline, template content, method selection, data and sample integrity, valuation inputs, and designation history) is a distinct place where errors or manipulation can occur. Reperformance of the assessment with independent data and reconciliation of documentation to trade and ledger records are the primary tools for detecting them.

**Related Topics**

- Fair Value Hedges
- Cash Flow Hedges and Reclassification from Other Comprehensive Income
- Net Investment Hedges
- Shortcut Method and Critical Terms Match
- Hypothetical Derivative Method
- Rebalancing and Discontinuation of Hedge Accounting
- Cost of Hedging and Excluded Components
- Regression Analysis for Hedge Effectiveness
- Credit Valuation Adjustment and Hedge Accounting
- Interest Rate Benchmark Reform and Hedge Documentation
- Internal Controls over Derivatives and Hedge Accounting
- Restatements Arising from Hedge Accounting Errors
- Forensic Data Analytics for Derivative Portfolios
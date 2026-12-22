## Variable Consideration and the Constraint

### Prerequisites

Each concept below is needed before the main material.

| Prerequisite | One-line refresher |
| --- | --- |
| **Contract** | An agreement creating enforceable rights and obligations between an entity and a customer. |
| **Performance obligation (PO)** | A promise to transfer a distinct good or service (or a series of distinct goods or services) to a customer. |
| **Transaction price (TP)** | The amount of consideration an entity expects to be entitled to in exchange for transferring promised goods or services, excluding amounts collected for third parties (e.g., sales taxes). |
| **Standalone selling price (SSP)** | The price at which an entity would sell a promised good or service separately to a customer. |
| **Probability-weighted average** | $E[X] = \sum_{i=1}^{n} p_i x_i$, where $p_i$ is the probability of outcome $x_i$ and $\sum p_i = 1$. |
| **Cumulative catch-up** | Recognizing the effect of a change in estimate in the period of change, as if the new estimate had always applied. |

**Why this matters:** Under IFRS 15 and ASC 606, the TP is the starting point for every revenue number. If any part of the price is uncertain, the TP must be estimated, and an estimate can be biased. This is why variable consideration is both a technical topic and a primary forensic risk area.

---

### Concrete Motivation Before the Rules

Consider a software implementation contract with a fixed fee of $500,000. The customer also pays a timeliness bonus: $100,000 if the project finishes by 31 March, $50,000 if it finishes by 30 June, and nothing after that.

The entity does not know at inception how much it will ultimately be paid. The standards answer two questions in sequence:

1. **How much do we expect to receive?** This is the estimation step.
2. **How much of that expectation may we recognize now without a likely future reversal?** This is the constraint step.

Everything below formalizes these two questions.

---

### Definition and Scope

**Variable consideration** is any part of the TP that can change depending on the occurrence or non-occurrence of a future event. Both frameworks cover it:

| Framework | Core guidance |
| --- | --- |
| IFRS 15 | Paragraphs 50–59 (estimation, refund liabilities, constraint, reassessment); 84–90 (allocation and changes); B20–B27 (right of return); B63–B63B (sales- or usage-based royalties); Illustrative Examples 20–25 |
| ASC 606 | 606-10-32-5 through 32-14 (variable consideration, constraint, reassessment); 606-10-32-39 through 32-41 (allocation of variable consideration); 606-10-55-22 through 55-29 (right of return); 606-10-55-65 through 55-65B (royalties) |

**Note:** Paragraph references are for navigation. Verify them against the current text of each standard before citing them in work product.

#### Sources of Variability

| Source | Example |
| --- | --- |
| Discounts and rebates | Retrospective volume rebate |
| Refunds and credits | Money-back guarantee |
| Rights of return | Retail sale with a 30-day return window |
| Price concessions | Entity customarily grants partial discounts after sale |
| Incentives and bonuses | Early-completion or performance bonus |
| Penalties | Liquidated damages for late delivery |
| Contingent amounts | Fee payable only if a regulatory approval or milestone occurs |
| Usage- or sales-based fees | Royalties; special rules apply (see Royalty Exception) |

#### Implicit Variability

Variability can exist even when the contract states a fixed price. The TP is variable if:

- The customer has a **valid expectation**, created by the entity's customary business practice, published policies, or specific statements, that the entity will accept less than the stated price.
- Other facts and circumstances indicate the entity intends to offer a price concession when it enters the contract.

**Key Points**

- **Price concession vs. credit loss:** A concession the entity intended or expected at contract inception reduces the TP, and therefore revenue. A later credit deterioration of the customer is an impairment (IFRS 9 / ASC 326), not a revenue adjustment. The distinction drives where the amount lands in the income statement.
- **Contract-level assessment:** The constraint is applied to estimated amounts of variable consideration, but the "significant reversal" test is measured against cumulative revenue for the contract.

---

### Step 1: Estimating Variable Consideration

An entity chooses one of two methods, whichever better predicts the amount it will be entitled to. It must then apply that method consistently throughout the contract for similar uncertainties.

#### Method A: Expected Value

$$\hat{V}_{EV} = \sum_{i=1}^{n} p_i \cdot x_i$$

Best suited when the entity has a large number of contracts with similar characteristics, so a probability-weighted average is a reasonable proxy for what any one contract will yield. Only a reasonable number of discrete outcomes and probabilities is required, not an exhaustive distribution.

#### Method B: Most Likely Amount

$$\hat{V}_{ML} = x_k \quad \text{where } p_k = \max_i p_i$$

Best suited when the contract has only two possible outcomes (e.g., a bonus is earned or it is not).

**Key Points**

- The method is a **predictor-selection** decision, not a free choice to pick the higher or lower number.
- All information reasonably available (historical, current, forecast) must be considered.
- A single contract may use different methods for different variable elements, for example expected value for volume rebates and most likely amount for a milestone bonus.

#### Worked Example 1: Estimation

Fixed fee is $500,000. The bonus scenarios and probabilities are:

| Outcome | Bonus | Probability |
| --- | --- | --- |
| Complete by 31 March | $100,000 | 0.70 |
| Complete by 30 June | $50,000 | 0.20 |
| Later | $0 | 0.10 |

$$\hat{V}_{EV} = (0.70)(100{,}000) + (0.20)(50{,}000) + (0.10)(0) = 80{,}000$$



$$\hat{V}_{ML} = 100{,}000$$

With three outcomes and a wide spread, expected value is typically the better predictor here. The unconstrained estimate is **$80,000**, giving an unconstrained TP of $580,000. Estimation is not finished, because the constraint must still be applied.

---

### Step 2: The Constraint

#### The Principle

An entity includes variable consideration in the TP **only to the extent that it is highly probable (IFRS 15) / probable (ASC 606) that a significant reversal in the amount of cumulative revenue recognized will not occur** when the uncertainty is later resolved.

The constraint is a limit on revenue recognition, not a second estimate. It can result in:

- Including the full estimate,
- Including only part of it (a partial constraint), or
- Including none of it (a full constraint).

$$TP_{\text{recognized}} = F + \min\left(\hat{V},\; V^{*}\right)$$

where $F$ is fixed consideration, $\hat{V}$ is the estimated variable consideration, and $V^{*}$ is the largest amount for which a significant reversal is not probable (highly probable not to occur under IFRS 15).

#### Understanding the Threshold Wording

- IFRS 15 uses "highly probable" and ASC 606 uses "probable." Both standards state that these terms carry the **same intended meaning** for this purpose, a high level of confidence that a significant reversal will not occur.
- Neither standard prescribes a numeric percentage. Probability figures in examples are illustrative.
- The reversal is assessed against **cumulative revenue recognized for the contract**, including fixed consideration and amounts from all POs. It is not assessed per line item. Both the likelihood and the magnitude of a possible reversal are considered.

#### Factors That Increase Reversal Risk

Both frameworks list factors that could increase the likelihood or magnitude of a reversal (IFRS 15.57; ASC 606-10-32-12):

| # | Factor | Forensic reading |
| --- | --- | --- |
| (a) | Amount is highly susceptible to factors outside the entity's influence (market volatility, third-party judgment, weather, obsolescence risk) | Is management relying on outcomes it cannot control? |
| (b) | Uncertainty is not expected to be resolved for a long time | Longer horizons give more room for optimistic estimates to survive unchallenged. |
| (c) | Entity's experience with similar contracts is limited, or its predictive value is limited | New products or markets deserve heightened scrutiny. |
| (d) | Entity has a practice of offering a broad range of price concessions or changing payment terms | Historical concession patterns should inform estimates. |
| (e) | Contract has a large number and broad range of possible consideration amounts | A wide range makes high-confidence amounts harder to identify. |

#### Worked Example 2: Applying the Constraint

Continue Example 1. The entity has limited experience with this technology (factor (c)), and completion depends partly on the customer's third-party vendors (factor (a)). The entity concludes:

- It is highly probable (assumed ~90% for illustration) that the bonus will be **at least $50,000**.
- Reaching $100,000 has only a 70% likelihood, so a 30% chance exists that the $50,000 increment would reverse. This is not highly probable that no significant reversal will occur.

| Measure | Amount |
| --- | --- |
| Unconstrained estimate (expected value) | $80,000 |
| Amount for which significant reversal is highly improbable ($V^{*}$) | $50,000 |
| Included in TP: $\min(80{,}000,\ 50{,}000)$ | **$50,000** |
| Transaction price | $500,000 + $50,000 = **$550,000** |

**Output (revenue pattern, cost-to-cost over time, 40% complete at end of Year 1):**

| Period | Calculation | Revenue |
| --- | --- | --- |
| Year 1 | 40% × $550,000 | $220,000 |

#### Worked Example 3: Reassessment and Cumulative Catch-Up

Early in Year 2, the project completes by 31 March, so the full $100,000 bonus is earned. The TP is now $600,000, the PO is fully satisfied, and the entity applies a cumulative catch-up.

| Item | Amount |
| --- | --- |
| Cumulative revenue required | $600,000 |
| Revenue already recognized (Year 1) | $220,000 |
| **Year 2 revenue** | **$380,000** |

Of the $380,000, $20,000 is the catch-up on the $50,000 bonus increment: 40% of the increment relates to work already performed in Year 1.

```plaintext
Year 1:  Dr Contract asset / Receivable   220,000
            Cr Revenue                              220,000

Year 2:  Dr Receivable / Contract asset   380,000
            Cr Revenue                              380,000   (includes 20,000 catch-up)
```

**Conclusion:** The constraint delayed the recognition of the uncertain portion of the bonus. It did not forgive it. When the uncertainty resolved favorably, the cumulative catch-up recognized the rest.

---

### Process Overview

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 250" width="860" height="250" role="img">
<title>Variable Consideration Estimation and Constraint Flow (svg_diagram)</title>
<text x="430" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Variable Consideration Flow (svg_diagram)</text>
<rect x="20" y="60" width="180" height="110" rx="8" fill="#e8f1fb" stroke="#333" />
<text x="110" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">1. Identify</text>
<text x="110" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Rebates, bonuses,</text>
<text x="110" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">returns, concessions,</text>
<text x="110" y="141" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">penalties</text>
<rect x="240" y="60" width="180" height="110" rx="8" fill="#eaf6e8" stroke="#333" />
<text x="330" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">2. Estimate</text>
<text x="330" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Expected value OR</text>
<text x="330" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">most likely amount</text>
<text x="330" y="141" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">(best predictor)</text>
<rect x="460" y="60" width="180" height="110" rx="8" fill="#fdf1e0" stroke="#333" />
<text x="550" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">3. Constrain</text>
<text x="550" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Include only amount with</text>
<text x="550" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">no significant cumulative</text>
<text x="550" y="141" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">revenue reversal</text>
<rect x="680" y="60" width="160" height="110" rx="8" fill="#f3e8fb" stroke="#333" />
<text x="760" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">4. Allocate and</text>
<text x="760" y="102" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Recognize</text>
<text x="760" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Reassess every</text>
<text x="760" y="141" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">reporting date</text>
<line x1="200" y1="115" x2="238" y2="115" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="420" y1="115" x2="458" y2="115" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="115" x2="678" y2="115" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<path d="M760,170 L760,215 L330,215 L330,172" fill="none" stroke="#333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="545" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">update estimate and constraint assessment</text>
</svg>

```mermaid
flowchart TD
    A["Contract with possible variable terms"] --> B{"Is any consideration variable?"}
    B -- "No" --> C["Transaction price = fixed amount"]
    B -- "Yes" --> D{"Which method predicts better?"}
    D -- "Many outcomes / large portfolio" --> E["Expected value"]
    D -- "Two outcomes" --> F["Most likely amount"]
    E --> G["Unconstrained estimate"]
    F --> G
    G --> H{"Is a significant reversal of cumulative revenue not probable?"}
    H -- "Yes" --> I["Include full estimate"]
    H -- "Partly" --> J["Include constrained portion only"]
    H -- "No" --> K["Include none of the variable amount"]
    I --> L["Transaction price"]
    J --> L
    K --> L
    L --> M["Allocate to performance obligations"]
    M --> N["Recognize revenue"]
    N --> O["Reassess at each reporting date"]
    O --> G
```

---

### Refund Liabilities and Rights of Return

When an entity receives consideration it expects to refund, it recognizes a **refund liability** (IFRS 15.55; ASC 606-10-32-10) measured at the amount it does not expect to be entitled to. The liability is updated at each reporting date.

For sales with a right of return:

- Revenue is recognized only for products **not expected to be returned** (applying the constraint).
- A **refund liability** is recognized for expected returns.
- An **asset** is recognized for the right to recover the products, measured at the former carrying amount less expected recovery costs, and presented separately from the refund liability (not netted).
- Exchanges of one product for another of the same type, quality, condition and price are not returns.

#### Worked Example 4: Right of Return

An entity sells 1,000 units at $200 each for cash; unit cost is $120. Based on historical data, it expects 6% (60 units) to be returned and concludes that is the best estimate.

| Account | Calculation | Amount |
| --- | --- | --- |
| Revenue | 940 × $200 | $188,000 |
| Refund liability | 60 × $200 | $12,000 |
| Cost of sales | 940 × $120 | $112,800 |
| Asset for right to recover | 60 × $120 | $7,200 |

```plaintext
Dr Cash                                 200,000
   Cr Revenue                                       188,000
   Cr Refund liability                               12,000

Dr Cost of sales                        112,800
Dr Asset for right to recover products    7,200
   Cr Inventory                                     120,000
```

**Subsequent event:** Actual returns are 80 units. The entity refunds $16,000 and receives 80 units back (assume no impairment).

```plaintext
Dr Refund liability                      12,000
Dr Revenue (change in estimate)            4,000
   Cr Cash                                           16,000

Dr Inventory                              9,600
   Cr Asset for right to recover                      7,200
   Cr Cost of sales                                   2,400
```

---

### Volume Rebates: Retrospective vs. Prospective

- **Retrospective rebate:** The reduced price applies to all units once a threshold is crossed. The rebate is variable consideration, estimated from the first sale.
- **Prospective rebate:** The reduced price applies only to units after the threshold, and the discount may be a material right instead of variable consideration. That is a separate analysis (option for additional goods or services).

#### Worked Example 5: Retrospective Rebate

The price is $50 per unit. If the customer buys more than 100,000 units in the calendar year, the price is retrospectively reduced to $45 per unit for all units.

**Quarter 1.** The customer buys 20,000 units. The entity estimates the customer will buy 120,000 units for the year, so the threshold will be met.

| Item | Amount |
| --- | --- |
| Revenue (20,000 × $45) | $900,000 |
| Invoiced (20,000 × $50) | $1,000,000 |
| Refund liability | $100,000 |

**Quarter 2.** The customer buys 30,000 units, and the entity now estimates 95,000 total units for the year (threshold not met).

| Item | Amount |
| --- | --- |
| Q2 sales at $50 (30,000 × $50) | $1,500,000 |
| Release of Q1 refund liability (change in estimate) | $100,000 |
| **Q2 revenue** | **$1,600,000** |

**Constraint nuance:** If the entity is unsure whether the threshold will be met, using the $50 price risks a significant reversal. The constraint may then require using the lower $45 price until the uncertainty narrows. [Inference] In practice this tends to bias early-period revenue downward when thresholds are close.

---

### Allocation of Variable Consideration

Variable consideration is normally allocated across all POs in proportion to SSP. It is allocated **entirely to one PO** (or to one distinct good or service within a series) when both conditions hold (IFRS 15.85; ASC 606-10-32-40):

1. The variable payment terms relate specifically to the entity's efforts to satisfy that PO (or to a specific outcome from it), **and**
2. Allocating the variable amount entirely to that PO is consistent with the allocation objective, i.e., depicts the amount the entity expects to be entitled to for that PO.

**Example:** A contract covers a software license (delivered at inception) and 12 months of hosting. A monthly bonus is payable if hosting uptime exceeds 99.9%. The bonus relates specifically to hosting performance, so it is allocated to the hosting PO (or to the specific month) and recognized as hosting is delivered, not on the license.

#### Changes in Transaction Price

Subsequent changes in the TP are allocated to POs on the **same basis as at contract inception**. SSPs are **not** updated. Amounts allocated to already-satisfied POs are recognized as revenue (or a reduction of revenue) in the period of the change.

---

### The Royalty Exception

For a **license of intellectual property** in exchange for a **sales- or usage-based royalty**, the entity recognizes revenue at the later of:

1. The subsequent sale or usage occurring, and
2. The satisfaction (or partial satisfaction) of the PO to which some or all of the royalty has been allocated.

This exception is not subject to estimation and the constraint.

- **Example:** A franchisor licenses a brand for 3% of franchisee sales. If franchisee sales for the quarter are $2,000,000, revenue is $60,000 when the sales occur.
- **Scope condition:** The exception applies when the royalty relates **solely or predominantly** to the license. If the license is only an insignificant part of a bundle, the general variable consideration and constraint model applies.
- **No splitting:** An entity does not split a royalty into a portion subject to the exception and a portion subject to the general model.

---

### Presentation and Disclosure

| Requirement | Reference |
| --- | --- |
| Methods, inputs and assumptions for estimating variable consideration | IFRS 15.126(a); ASC 606-10-50-20 |
| How the entity assessed whether an estimate of variable consideration is constrained | IFRS 15.126(b); ASC 606-10-50-20 |
| Measurement of obligations for returns and refunds | IFRS 15.126(d) |
| Revenue recognized from POs satisfied in prior periods (e.g., changes in TP) | IFRS 15.116(c); ASC 606-10-50-12A |
| Refund liabilities | Presented as a liability, separate from the right-to-recover asset |

---

### Forensic Accounting Perspective

Variable consideration is a high-risk area because it combines **judgment, discretion and timing**. Management controls the inputs (probabilities, return rates, thresholds), and the outcome is unobservable until later.

#### Common Manipulation Patterns

| Pattern | Mechanism | Effect |
| --- | --- | --- |
| **Under-constraining** | Including optimistic bonuses, incentives or milestone payments despite weak evidence | Accelerates revenue |
| **Over-constraining then releasing ("cookie jar")** | Building excess refund liabilities or rebate accruals in strong periods, then releasing them in weak periods | Smooths earnings |
| **Understating returns** | Using return rates lower than experience, especially after sell-in spikes | Inflates current revenue |
| **Channel stuffing with side terms** | Shipping excess product to distributors with undocumented return rights or extended payment terms | Revenue at risk of reversal |
| **Misclassified concessions** | Booking post-sale discounts as bad-debt or marketing expense instead of revenue reductions | Overstates revenue and gross margin |
| **Selective method choice** | Switching between expected value and most likely amount to get a better number | Estimate manipulation |
| **Ignoring contractual terms** | Failing to identify rebates, penalties or concessions embedded in side letters | Understated liabilities |

Pre-ASC 606 enforcement history includes well-known channel-stuffing and sales-incentive cases (e.g., the Bristol-Myers Squibb wholesaler inventory matter and the Sunbeam bill-and-hold matter). They illustrate the risk patterns above, which remain relevant under the current standards. [Inference] The mechanisms are similar, but the current standards' specific requirements for estimating and constraining variable consideration would change how auditors and regulators frame the analysis.

#### Analytical Indicators

Estimation accuracy ratio (actual outcome relative to estimate):

$$A_t = \frac{\text{Actual outcome}_t}{\text{Estimate}_t}$$

A persistent $A_t > 1$ suggests chronic overestimation of refunds or rebates, and $A_t < 1$ the opposite. Either pattern can indicate directional bias rather than random error.

Refund liability intensity:

$$R_t = \frac{\text{Refund liability}_t}{\text{Gross revenue}_t}$$

Sudden drops in $R_t$ without a change in business terms, or sharp releases in an otherwise weak quarter, warrant inquiry.

| Red flag | Why it matters |
| --- | --- |
| Returns or credit memos spike immediately after period end | Possible understatement of the liability at the reporting date |
| Gross-to-net revenue ratio improves without a pricing change | Possible under-accrual of rebates or discounts |
| Distributor inventory (sell-in vs. sell-through) rises abnormally | Possible channel stuffing |
| Unusual quarter-end sales concentration | Revenue pulled forward |
| Reserve releases coincide with missed targets | Earnings management [Inference] |
| Rapid growth in receivables relative to revenue | Collectibility, concessions or fictitious terms |
| Estimate methodology changes without a documented reason | Possible discretion abuse |

#### Forensic Test Procedures

1. **Retrospective review (look-back):** Compare prior-period estimates to actual outcomes by contract cohort, then test for directional bias.
2. **Subsequent-event testing:** Examine credit memos, refunds and rebate settlements issued after the balance sheet date.
3. **Contract inspection:** Read for side letters, email commitments, rebate schedules, return and exchange rights, and concession practices.
4. **Rollforward analysis:** Reconcile opening refund liability + additions − utilization − releases = closing balance, and test large releases.
5. **Constraint documentation:** Obtain management's analysis of each factor (a)–(e) and the rationale for any amount included.
6. **Data analytics:** Segment by customer, product, period and approver, and flag outliers in return rate, rebate rate and concession frequency.
7. **Third-party corroboration:** Confirm terms and volumes with distributors and customers directly.

**Note:** Behavior of these indicators varies by industry, contract mix and accounting system, so no single metric establishes manipulation. They indicate where further procedures are warranted.

---

### IFRS 15 vs. ASC 606 Comparison

| Topic | IFRS 15 | ASC 606 |
| --- | --- | --- |
| Constraint threshold wording | "Highly probable" | "Probable" |
| Intended meaning for the constraint | Same as US GAAP "probable" in this context | Same as IFRS "highly probable" in this context |
| Estimation methods | Expected value or most likely amount | Same |
| Refund liability and right-of-return asset | Required | Same |
| Royalty exception | B63 | 606-10-55-65 |
| Contract-existence collectibility criterion | "Probable" | "Probable" |

**On the last row:** The word is identical, but the underlying threshold is not. [Inference, based on observed practice] IFRS "probable" is generally read as *more likely than not*, while US GAAP "probable" is generally read as *likely to occur* (often applied as a materially higher percentage). Interpretations vary by entity and auditor.

---

### Common Pitfalls

1. **Treating the constraint as a probability-weighting exercise.** The constraint tests the *likelihood and size of reversal*, not the expected value.
2. **Applying the constraint per PO instead of at contract level.** The test uses cumulative revenue for the contract.
3. **Using the constraint to defer fixed consideration.** The constraint applies to variable amounts only.
4. **Treating bad debts as price concessions.** Concessions are priced into the TP. Credit losses are separate.
5. **Failing to update the estimate at each reporting date.** Both the estimate and the constraint assessment must be refreshed.
6. **Netting the refund liability against the returned-goods asset.** The two are presented separately.
7. **Mixing methods inconsistently.** The chosen method applies consistently to similar uncertainties.
8. **Ignoring variable terms hidden in side agreements.** These can invalidate the entire TP estimate.

---

### Checkpoints

**Checkpoint 1.** A contract has a fixed price of $300,000 and a $30,000 bonus with a 60% chance of being earned and a 40% chance of zero. Which method fits, and what are the estimates?

*Answer:* There are only two outcomes, so most likely amount fits: $30,000. Expected value would be $18,000. Under the constraint test, the 40% reversal chance on $30,000 means that including $30,000 is likely not "highly probable" of avoiding a significant reversal, so the entity would likely constrain the bonus.

**Checkpoint 2.** In Checkpoint 1, what transaction price results if the bonus is fully constrained, and what happens if the bonus is later earned?

*Answer:* TP is $300,000 initially. When the bonus is earned, TP increases to $330,000. The increase is allocated on the inception basis, and the portion allocated to satisfied POs is recognized immediately as a cumulative catch-up.

**Checkpoint 3.** Which of these is variable consideration: (a) a customer's bankruptcy after delivery, (b) a retrospective volume rebate, (c) a delivery-delay penalty?

*Answer:* (b) and (c). Item (a) is credit loss, not a change in the contract price.

**Checkpoint 4.** Why is the royalty exception useful, and when does it not apply?

*Answer:* It avoids estimating uncertain future sales or usage of licensed IP, recognizing revenue when the underlying sales occur. It does not apply if the royalty is not predominantly related to the license.

**Checkpoint 5 (forensic).** A company's returns reserve fell from 7% to 3% of gross sales while returns processed after each quarter-end rose. What does this suggest and what would you test?

*Answer:* [Inference] Possible under-reserving and revenue pull-forward. Test the look-back accuracy ratio, post-period credit memos, distributor inventory levels, and contract terms for unrecorded return rights.

---

### Conclusion

Variable consideration and the constraint operate as a two-stage control on revenue measurement. First estimate the amount using the best predictor, then limit recognition to the amount with no probable significant reversal. Reassess both stages each reporting date. The royalty exception, refund-liability rules, and allocation provisions modify how the model applies in specific fact patterns. From a forensic standpoint, the pervasive judgment involved makes this area a leading site of earnings management, and look-back testing, subsequent-event review, and contract inspection are the principal ways to detect it.

**Related Topics**

- Identifying performance obligations and distinct goods or services
- Significant financing components and non-cash consideration
- Principal vs. agent considerations
- Licenses of intellectual property (right-to-use vs. right-to-access)
- Contract modifications and cumulative catch-up adjustments
- Contract assets, contract liabilities and receivables
- Material rights and customer options
- Revenue-focused fraud schemes and SEC enforcement patterns
- Audit procedures for estimates (ISA 540 / AS 2501)
- Disclosure of significant judgments under IFRS 15 and ASC 606
## Simplified Approach for Trade Receivables and Contract Assets


### Overview and Purpose

IFRS 9 *Financial Instruments* requires entities to recognise expected credit losses (ECL) on financial assets measured at amortised cost, on debt instruments at fair value through other comprehensive income (FVOCI), on lease receivables, on contract assets, and on certain loan commitments and financial guarantee contracts. The **general approach** uses a three-stage model that depends on whether credit risk has increased significantly since initial recognition. For short-term operating assets such as trade receivables, tracking changes in credit risk since origination is often impractical and adds little value. IFRS 9 therefore provides the **simplified approach**, under which the loss allowance is **always measured at an amount equal to lifetime ECL**, with no staging assessment.

Refresher: **Lifetime ECL** is the expected credit loss resulting from all possible default events over the expected life of a financial instrument. **Expected credit loss** is a probability-weighted, discounted estimate of the shortfall between contractual cash flows due and cash flows the entity expects to receive.

**Key Points**

- Under the simplified approach, the loss allowance equals **lifetime ECL at initial recognition and at every subsequent reporting date**.
- There is **no Stage 1/Stage 2 distinction** and no assessment of significant increase in credit risk (SICR). The allowance is still re-estimated at each reporting date.
- The approach is **mandatory** for trade receivables and contract assets that **do not contain a significant financing component** (IFRS 9 paragraph 5.5.15(a)).
- It is an **accounting policy choice** for trade receivables and contract assets that **do** contain a significant financing component, and for lease receivables (paragraph 5.5.15(b) and (c)).
- A **provision matrix** is a common practical expedient, but it is not mandated, and it must still reflect **forward-looking information**.
- The approach reduces operational complexity but does not remove judgement: loss rates, segmentation, forward-looking overlays and data quality are all areas of estimation risk.
- It is a frequent focus of forensic review because trade receivable allowances are directly linked to revenue quality and earnings.

### Scope: When the Simplified Approach Applies

| Asset | Significant financing component? | Treatment |
| --- | --- | --- |
| Trade receivables (IFRS 15) | No | Simplified approach is **mandatory** |
| Contract assets (IFRS 15) | No | Simplified approach is **mandatory** |
| Trade receivables | Yes | **Policy choice**: simplified or general approach |
| Contract assets | Yes | **Policy choice**: simplified or general approach |
| Lease receivables (IFRS 16) | Not applicable | **Policy choice**: simplified or general approach, applied separately to finance lease receivables and operating lease receivables |
| Loans, debt securities, bank deposits | Not applicable | General approach (simplified approach does not apply) |
| Loan commitments, financial guarantees | Not applicable | General approach |

Key scoping observations:

- The **policy choice** is applied **separately** to trade receivables, to contract assets, and to each category of lease receivables, and must then be applied consistently within each category.
- Trade receivables are defined by reference to IFRS 15: unconditional rights to consideration for goods or services already transferred, where only the passage of time is required before payment is due.
- **Contract assets** represent a right to consideration that is conditional on something other than the passage of time (for example, completion of another performance obligation).
- A **significant financing component** exists where the timing of payments agreed by the parties provides the customer or the entity with a significant benefit of financing. Under IFRS 15 practical expedient (paragraph 63), the entity need not adjust for a financing component if the period between transfer and payment is **expected to be one year or less**. Most trade receivables therefore have no significant financing component and fall under the mandatory simplified approach.
- **Other financial assets** such as intercompany loans, deposits, and other receivables that are not IFRS 15 trade receivables are generally **outside** the simplified approach and fall under the general approach, although an entity may use practical expedients with similar mechanics for short-dated items where results are not materially different.

```mermaid
flowchart TD
    A["Financial asset in ECL scope"] --> B{"Trade receivable or contract asset under IFRS 15?"}
    B -- "Yes" --> C{"Significant financing component?"}
    B -- "No" --> D{"Lease receivable under IFRS 16?"}
    C -- "No" --> E["Simplified approach: mandatory"]
    C -- "Yes" --> F["Policy choice: simplified or general approach"]
    D -- "Yes" --> F
    D -- "No" --> G["General approach: three-stage model"]
    E --> H["Allowance = lifetime ECL at all times"]
    F -- "Simplified elected" --> H
    F -- "General elected" --> G
```

### Core Requirements of the Simplified Approach

#### Measurement Basis

Paragraph 5.5.15 requires the loss allowance to be measured at an amount **equal to lifetime expected credit losses**. Lifetime ECL measurement follows the same core principles as the general approach (paragraph 5.5.17):

1. **An unbiased, probability-weighted amount** determined by evaluating a range of possible outcomes
2. **The time value of money**
3. **Reasonable and supportable information** available at the reporting date without undue cost or effort, about past events, current conditions and forecasts of future economic conditions

#### Discounting

Lifetime ECL is a **present value** concept. For short-term trade receivables, the effect of discounting is often **immaterial**, and many entities do not discount, relying on materiality. This is a practical simplification and not an exemption from the standard. Where credit terms are long (for example, extended payment terms of 12 months or more, or receivables subject to long-delayed settlements), discounting at an appropriate rate (the receivable's effective interest rate, or an approximation of it) can be material and must be considered.

#### No Need to Track Changes in Credit Risk

An entity applying the simplified approach is **not required** to:

- Assess whether credit risk has increased significantly since initial recognition
- Maintain separate 12-month and lifetime ECL calculations
- Disclose a stage-based reconciliation (IFRS 7 requires a separate reconciliation line for assets under the simplified approach)

An entity must still recognise **lifetime ECL from day one**. For a newly recognised trade receivable on a credit sale, a loss allowance is recognised immediately, so a **day-one impairment loss** (typically small) arises, in contrast to the IAS 39 incurred-loss model.

#### Individually Credit-impaired Receivables

The simplified approach does not exclude individual assessment. Where a specific trade receivable is **credit-impaired** (for example, the customer is in liquidation, the debt is disputed and the dispute is unlikely to be resolved in the entity's favour, or the customer has defaulted on a payment plan), the entity usually measures **lifetime ECL on an individual basis** using specific information. The remaining receivables are then assessed **collectively**, typically via a provision matrix.

### Provision Matrix Approach

IFRS 9 (paragraph B5.5.35) gives a provision matrix as an example of a practical expedient for measuring ECL on trade receivables. It is a table of **loss rates by ageing bucket** (days past due) applied to the gross carrying amount of receivables in each bucket.

#### Illustrative Matrix Structure

| Days past due | Typical purpose |
| --- | --- |
| Current (not past due) | Captures day-one lifetime ECL on performing balances |
| 1–30 days | Early arrears |
| 31–60 days | Mid arrears |
| 61–90 days | Late arrears |
| 91–180 days | Severe arrears |
| Over 180 days | Typically near full provision, unless recoveries are reasonably expected |

The matrix is applied to **homogeneous groups** (segments), and separate matrices are commonly built for different customer segments.

#### Segmentation

Segmentation must reflect shared credit risk characteristics. Common segmentation dimensions are:

| Dimension | Example |
| --- | --- |
| Customer type | Retail, wholesale, government, related party |
| Geography | Domestic vs export, country risk tiers |
| Product or service line | Different payment behaviours by product |
| Credit rating or internal score | Investment grade vs unrated customers |
| Payment terms | Standard 30-day vs extended terms |
| Collateral or credit insurance | Insured vs uninsured exposures |
| Sales channel | Direct, distributors, online |

Segmentation should avoid **over-fragmentation** (too few observations for stable loss rates) and **under-segmentation** (heterogeneous behaviours mixed together, which hides high-risk pockets).

#### Steps to Build a Provision Matrix

1. **Define the portfolio and segments** based on shared credit risk characteristics.
2. **Select the historical observation period** that is representative of the portfolio. A period spanning a full economic cycle is preferable, and the entity should document why the chosen window is appropriate.
3. **Compute historical loss rates by ageing bucket**, using either a **roll-rate** method or a **loss-rate (cohort)** method (both described below).
4. **Adjust for current conditions** (for example, changes in collection practices, credit policy or customer mix) that are not reflected in historical data.
5. **Adjust for forward-looking information** (macroeconomic forecasts, sector outlook, customer-specific news) so that the loss rates reflect expected, not merely historical, experience.
6. **Apply the adjusted loss rates** to the gross carrying amount of receivables in each bucket at the reporting date.
7. **Review individually significant or credit-impaired balances** separately and remove them from the collective matrix to avoid double counting.
8. **Document, validate and back-test** the results.

#### Loss Rate (Cohort) Method

The loss rate for a bucket is derived from the proportion of balances that eventually become uncollectible. For a cohort of invoices that were in a given bucket at a point in time:

$$\text{Loss rate}_{b} = \frac{\text{Net write-offs from bucket } b \text{ cohort}}{\text{Gross balance of bucket } b \text{ cohort}}$$

where net write-offs are write-offs less subsequent recoveries (and, if material, adjusted for the time value of money).

#### Roll-rate Method

The roll-rate method tracks the proportion of balances that **migrate from one delinquency bucket to the next** over a period. The probability that a balance currently in bucket $b$ ultimately reaches write-off is the **product of successive roll rates**:

$$\text{Loss rate}_{b} = \left(\prod_{i=b}^{n-1} r_{i \to i+1}\right) \times \text{LGD}$$

where $r_{i \to i+1}$ is the observed roll rate from bucket $i$ to bucket $i+1$, $n$ is the write-off bucket, and LGD is the loss given write-off (a fraction between 0 and 1, accounting for expected recoveries).

**Example**

A company observes the following average monthly roll rates over a 24-month window:

| Roll | Roll rate |
| --- | --- |
| Current to 1–30 days | 8.0% |
| 1–30 to 31–60 days | 25.0% |
| 31–60 to 61–90 days | 45.0% |
| 61–90 to write-off (90+) | 70.0% |

Assume an LGD of 80% on balances that reach write-off.

| Bucket | Cumulative roll rate to write-off | Loss rate (× 80% LGD) |
| --- | --- | --- |
| 61–90 | 70.0% | $0.70 \times 0.80 = 56.0\%$ |
| 31–60 | $0.45 \times 0.70 = 31.5\%$ | $0.315 \times 0.80 = 25.2\%$ |
| 1–30 | $0.25 \times 0.45 \times 0.70 = 7.875\%$ | $0.07875 \times 0.80 = 6.3\%$ |
| Current | $0.08 \times 0.25 \times 0.45 \times 0.70 = 0.63\%$ | $0.0063 \times 0.80 = 0.504\%$ |

**Output**

The derived historical loss rates (about 0.50%, 6.3%, 25.2% and 56.0%) become the base rates in the provision matrix, before forward-looking adjustment.

#### Applying the Matrix

**Example**

| Days past due | Gross receivables | Adjusted loss rate | Lifetime ECL |
| --- | --- | --- | --- |
| Current | $3,000,000 | 0.60\% | $18,000 |
| 1–30 | $800,000 | 2.50\% | $20,000 |
| 31–60 | $350,000 | 7.00\% | $24,500 |
| 61–90 | $150,000 | 18.00\% | $27,000 |
| 91–180 | $90,000 | 45.00\% | $40,500 |
| Over 180 | $60,000 | 85.00\% | $51,000 |
| **Total** | **$4,450,000** | 4.4\% (average) | **$181,000** |

**Output**

The required closing loss allowance is $181,000. If the opening allowance was $150,000 and no receivables were written off during the period, the entity records:

Dr Impairment loss on trade receivables (P&L) $31,000 / Cr Loss allowance $31,000.

#### Forward-looking Adjustment Example

**Example**

The entity's historical rates were derived over a period of stable GDP growth. The finance team forecasts a downturn with the following scenarios, with each scenario implying a scaling factor on historical loss rates:

| Scenario | Weight | Scaling factor on loss rates | Resulting allowance |
| --- | --- | --- | --- |
| Base | 55% | 1.00 | $181,000 |
| Downside | 35% | 1.30 | $235,300 |
| Upside | 10% | 0.85 | $153,850 |

$$ECL_{weighted} = 0.55(181{,}000) + 0.35(235{,}300) + 0.10(153{,}850) = 99{,}550 + 82{,}355 + 15{,}385 = 197{,}290$$

**Output**

The probability-weighted allowance is $197,290, which exceeds the unadjusted matrix result of $181,000 by $16,290. The additional charge reflects the forward-looking downside skew. Scaling factors and weights are entity-specific and require supportable evidence. [Inference] A single uniform scaling factor is a simplification, because macroeconomic shocks usually affect later-bucket and higher-risk segments disproportionately.

### Contract Assets Under the Simplified Approach

Contract assets arise under IFRS 15 when an entity has performed but its right to consideration is conditional on something other than the passage of time. The simplified approach applies with the same lifetime ECL principle, with some specific considerations:

- **No ageing by days past due:** because contract assets are not yet billed, there is no due date from which to measure arrears. Entities typically age contract assets by **time since the performance obligation was satisfied** or by **project or contract stage**.
- **Link to trade receivables:** many entities assume that the credit risk characteristics of contract assets are **similar to those of billed receivables from the same customer group**, and use the trade receivable loss rates as a proxy, provided that segmentation, terms and customer profiles are comparable. Loss rates are sometimes adjusted when unbilled balances carry longer collection periods or additional performance or dispute risk.
- **Distinguish credit risk from other risks:** a reduction in the value of a contract asset because of a **dispute, variation or performance issue** (for example, a customer claiming the work is defective) is typically a **revenue measurement** matter under IFRS 15 (variable consideration or constraint), not an ECL matter. Misclassifying one as the other distorts both revenue and impairment.
- **Reclassification:** when the right becomes unconditional, the contract asset is reclassified to trade receivable. The allowance moves with it.

**Example**

A construction contractor has unbilled work-in-progress recognised as a contract asset of $2,000,000 on contracts with local government clients. Historical loss on government billed receivables is 0.8% (lifetime). The entity assesses that unbilled balances share similar customer risk, adds a 0.2 percentage-point premium for the longer expected time to billing, and applies a 1.0% loss rate.

$$ECL_{contract\ asset} = 2{,}000{,}000 \times 1.0\% = 20{,}000$$

**Output**

Dr Impairment loss $20,000 / Cr Loss allowance (contract assets) $20,000. The premium is a judgement and must be documented.

### Trade Receivables with a Significant Financing Component and Lease Receivables: The Policy Choice

For trade receivables and contract assets that contain a significant financing component, and for lease receivables, the entity may choose, **as an accounting policy**, either approach.

| Consideration | Simplified approach | General approach |
| --- | --- | --- |
| Operational effort | Lower | Higher (staging, SICR tracking, 12-month ECL calculations) |
| Initial allowance | Lifetime ECL | 12-month ECL |
| Allowance in a stable portfolio | Higher | Lower |
| Earnings volatility | Generally lower for short-dated assets | Cliff effect at Stage 2 migration |
| Data needs | Ageing and loss history | Origination credit data, PD curves, SICR thresholds |
| Reversibility | Policy change requires IAS 8 analysis | Policy change requires IAS 8 analysis |

Practical considerations:

- Many non-financial entities elect the simplified approach for all in-scope assets for consistency and simplicity.
- The election is **by class** (trade receivables, contract assets, finance lease receivables, operating lease receivables), and each class must then be applied consistently.
- Where an entity elects the **general approach**, it must apply staging, including the 30 days past due rebuttable presumption and SICR assessments.

### Initial Recognition and Subsequent Measurement Mechanics

#### Journal Entries

| Event | Journal entry |
| --- | --- |
| Credit sale recognised | Dr Trade receivables / Cr Revenue |
| Day-one lifetime ECL recognised | Dr Impairment loss (P&L) / Cr Loss allowance |
| Increase in allowance at reporting date | Dr Impairment loss (P&L) / Cr Loss allowance |
| Decrease in allowance at reporting date | Dr Loss allowance / Cr Impairment gain (P&L) |
| Write-off of an uncollectible receivable | Dr Loss allowance / Cr Trade receivables |
| Recovery of an amount previously written off | Dr Cash / Cr Trade receivables (reinstated), or Cr Impairment gain, depending on policy, with the allowance reassessed |

#### Allowance Roll-forward

$$\text{Closing allowance} = \text{Opening allowance} + \text{Impairment charge} - \text{Write-offs} + \text{Recoveries and other movements}$$

The income statement charge is derived as:

$$\text{Impairment charge} = \text{Closing allowance} - \text{Opening allowance} + \text{Write-offs} - \text{Recoveries credited to allowance}$$

**Example**

| Item | Amount |
| --- | --- |
| Opening allowance | $150,000 |
| Write-offs during the year | $40,000 |
| Closing allowance (from provision matrix) | $181,000 |

$$\text{Impairment charge} = 181{,}000 - 150{,}000 + 40{,}000 = 71{,}000$$

**Output**

The P&L impairment charge is $71,000. Write-offs only reduce the gross receivable and the allowance, they do not themselves create a P&L charge.

### Presentation and Disclosure

#### Presentation

- Impairment losses and reversals on trade receivables are presented in profit or loss. IAS 1 (and IFRS 18 for periods beginning on or after 1 January 2027) requires the impairment loss determined under IFRS 9 to be presented separately where material. IFRS 15 also requires impairment losses on receivables and contract assets arising from contracts with customers to be presented separately from impairment losses on other contracts.
- Receivables are typically presented net of the loss allowance on the balance sheet, with gross carrying amount and allowance detailed in the notes.
- Contract assets and trade receivables are presented as separate line items or disclosed separately.

#### Disclosure (IFRS 7 and IFRS 15)

| Requirement | Content |
| --- | --- |
| Simplified approach election | Disclose that the simplified approach is applied, to which asset classes, and the basis of any policy choice |
| Provision matrix | IFRS 7 paragraph 35M requires an entity to disclose credit risk exposure and loss allowance by ageing; where a provision matrix is used, a table of loss rates and gross carrying amounts by bucket is common |
| Loss allowance reconciliation | Separate reconciliation for assets measured under the simplified approach (IFRS 7 paragraph 35H(c)) |
| Inputs and assumptions | Methods, key assumptions, changes during the period and forward-looking information used |
| Write-off policy | When amounts are written off and whether enforcement activity continues |
| Concentrations | Significant customer concentrations of credit risk |
| Collateral and credit insurance | Description and effect on ECL |

Paragraph references should be confirmed against the current IFRS Foundation text.

### Credit Insurance, Factoring and Other Credit Enhancements

| Arrangement | Effect on ECL under the simplified approach |
| --- | --- |
| Credit insurance (integral to the contractual terms) | Expected insurance recoveries may be reflected in the cash flows expected to be received, to the extent they are part of the contractual terms and not accounted for separately |
| Credit insurance (separate, purchased by the entity) | Expected recoveries are included in ECL measurement only where the insurance is part of the contractual terms or is an integral part of credit risk management and meets the recognition criteria; otherwise it may be a separate reimbursement asset recognised when virtually certain [Inference] |
| Letters of credit and guarantees | Reduce expected loss through lower LGD where they are enforceable and part of the terms |
| Factoring with recourse | The receivable generally remains on balance sheet and remains subject to ECL |
| Factoring without recourse (derecognition met) | Receivable derecognised, so no ECL; loss on sale recognised |
| Retention of title | May reduce LGD to the extent the goods are recoverable at a realisable value |

### Specific Practical Issues

| Issue | Treatment and considerations |
| --- | --- |
| Related-party receivables | Subject to ECL. A related-party receivable is not automatically zero risk. Consider the counterparty's financial position and any parental support |
| Government and public sector customers | Low historical default does not mean zero ECL. Delays in payment can create a cash shortfall measured at present value |
| Disputed balances | Distinguish a **credit loss** from a **price concession or dispute** that reduces revenue under IFRS 15 |
| Customers with credit balances or rights of set-off | Where there is a legally enforceable right of set-off and an intention to settle net, expected set-off reduces exposure |
| Foreign-currency receivables | ECL is measured in the receivable's currency and then translated, and country or transfer risk should be considered |
| Intercompany trade receivables (separate financial statements) | In scope, and parental support and intragroup funding arrangements affect expected recoveries |
| Post-period-end cash receipts | Subsequent collections are evidence of conditions at the reporting date and should inform ECL, but collection after the reporting date does not eliminate day-one lifetime ECL recognition on the reporting date balance |
| Write-off policy | Write off when there is **no reasonable expectation of recovery**, and avoid arbitrary time-based rules not supported by evidence |
| Changes in credit policy, collection practices, or customer mix | Historical loss rates may become unrepresentative and require adjustment |
| Seasonality | Reporting dates at seasonal peaks or troughs affect the ageing profile. Matrix rates should be consistent with the ageing pattern at the reporting date |

### Comparison with Other Frameworks

| Dimension | IFRS 9 simplified approach | US GAAP CECL (ASC 326-20) | IAS 39 (superseded) |
| --- | --- | --- | --- |
| Basis | Lifetime ECL | Lifetime expected credit losses | Incurred loss |
| Staging | None | None | None |
| Forward-looking information | Required | Required (reasonable and supportable forecast, then reversion) | Not permitted |
| Discounting | Required in principle; immaterial for short-term items | Not required | Required where impairment recognised on a discounted basis |
| Provision matrix | Practical expedient (paragraph B5.5.35) | Aging-schedule and loss-rate methods commonly used | Collective impairment with loss emergence period |
| Scope | Trade receivables, contract assets, lease receivables | Trade receivables, contract assets, net investment in leases and other amortised cost assets | Trade receivables |

### Forensic Accounting Considerations

The allowance for trade receivables sits directly against revenue and earnings. Because the simplified approach is formulaic and the inputs (loss rates, segmentation, forward-looking factors) are judgemental, it is a recurring source of both unintentional error and intentional manipulation. Fictitious or overstated receivables, delayed write-offs and loose matrices can mask revenue fraud.

#### Common Manipulation Schemes

| Scheme | Mechanism | Red flags |
| --- | --- | --- |
| Understated loss rates | Using a benign historical window that excludes loss-heavy periods | Observation window changes without rationale, rates well below peers or below actual write-offs |
| Missing forward-looking adjustment | Applying unadjusted historical rates during a clear downturn | No scenario analysis despite adverse sector news, adjustments disappear while conditions worsen |
| Over-broad segmentation | Pooling high-risk customers with low-risk to dilute the average loss rate | Single matrix across heterogeneous customers, segment definitions changed late |
| Ageing manipulation | Resetting invoice dates, issuing credit notes and re-invoicing, or applying cash to newer invoices to keep balances in lower buckets | Rising credit notes near period end, unusual cash application patterns, re-ageing of old invoices |
| Delayed write-offs | Retaining uncollectible debts in the over-90-day bucket without full provision | Large old balances, low coverage in the oldest bucket |
| Cookie-jar reserves | Over-provisioning in strong years and releasing in weak years | Allowance rises and falls in line with earnings pressure rather than ageing and collections |
| Channel stuffing and bill-and-hold | Recognising revenue early on sales unlikely to be collected | Rising days sales outstanding (DSO), growth in receivables faster than revenue, large year-end sales to distributors |
| Fictitious receivables | Recording receivables for non-existent customers or sales | Receivables from unverifiable counterparties, round-sum invoices, no subsequent cash collection |
| Misclassifying disputes | Treating customer disputes as credit losses to avoid reducing revenue, or the reverse | Dispute volumes not reflected in revenue adjustments |
| Contract asset overstatement | Recognising unbilled revenue ahead of performance, with low ECL on weak contract assets | Contract assets growing faster than revenue, long unbilled periods, no corresponding billing milestones |
| Unsupported management overlays | Plug adjustments to reach a target allowance | Large unexplained post-matrix adjustments, no documented methodology |
| Related-party receivables | Exempting related parties from ECL | Related-party balances with zero allowance despite weak counterparty finances |

#### Forensic Analytical Procedures

1. **Ratio analysis:** monitor trends in the following measures against prior periods and peers.

$$\text{DSO} = \frac{\text{Average trade receivables}}{\text{Revenue}} \times 365$$



$$\text{Allowance coverage} = \frac{\text{Loss allowance}}{\text{Gross trade receivables}}$$



$$\text{Write-off ratio} = \frac{\text{Write-offs}}{\text{Opening gross receivables}}$$



$$\text{Allowance adequacy ratio} = \frac{\text{Closing allowance}}{\text{Average annual write-offs}}$$

2. **Ageing analysis integrity:** re-perform the ageing from invoice-level data, test invoice date integrity, credit note timing and cash application logic.
3. **Back-testing:** compare the prior-year allowance with actual subsequent write-offs and recoveries. Persistent over- or under-provisioning indicates bias.
4. **Roll-rate re-performance:** recompute roll rates and loss rates from raw ledger data and compare with the rates used in the matrix.
5. **Subsequent receipts testing:** vouch post-period cash receipts for aged balances to bank statements and remittance advice, and identify whether payers are the named customers.
6. **Confirmation procedures:** send third-party confirmations on significant and aged balances, and investigate non-responses and disputes.
7. **Credit note and rebate testing:** analyse credit notes issued after period end relating to pre-period revenue.
8. **Customer concentration and credit file review:** examine credit limits, limit overrides, credit approvals and customer financial data for the largest and slowest-paying customers.
9. **Revenue-receivable linkage:** test whether receivable growth is consistent with revenue growth, order backlog, cash conversion and operating cash flow.
10. **Journal entry testing:** examine manual entries to the allowance and revenue accounts near period end, particularly entries by senior personnel or posted outside normal hours.
11. **Benford's Law analysis:** run first-digit and second-digit tests on invoice amounts to detect fabricated or manipulated documents.

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1, 2, \ldots, 9\}$$

12. **Related-party and unusual counterparty identification:** match customer master data to employee, vendor and related-party registers for shared addresses, bank accounts and directors.

Outcomes of these tests depend on data quality, industry and the economic cycle. They are screening signals requiring corroboration and are not proof of misstatement.

### Governance, Validation and Documentation

| Component | Expected content |
| --- | --- |
| Accounting policy | Defines scope, policy choices by asset class, segmentation, observation window, handling of credit-impaired balances, write-off criteria and forward-looking methodology |
| Data controls | Reconciliation of ageing report to general ledger, invoice date integrity, change logs on customer master and credit limits |
| Model governance | Approval of matrix changes by finance and credit functions, independent review, audit committee visibility for material changes |
| Back-testing | At least annual comparison of expected losses with actual losses by segment and bucket |
| Sensitivity analysis | Effect of changes in loss rates, scaling factors and scenario weights on the allowance |
| Change control | Changes in methodology are generally changes in accounting estimates (IAS 8), whereas a change in the policy election (for example, from simplified to general approach) is a change in accounting policy and requires retrospective treatment where applicable |
| Documentation | Rationale for each judgement, evidence supporting forward-looking adjustments, and records of management overlays |

### Common Pitfalls

- Applying a **12-month ECL** to trade receivables that fall under the mandatory simplified approach.
- Recognising no allowance on **current (not past due)** balances, which ignores the lifetime ECL requirement on performing balances.
- Using unadjusted historical loss rates without **forward-looking information**.
- Applying a single matrix across **heterogeneous** customer groups.
- Counting **dispute-related revenue reductions** as credit losses, or ignoring them in revenue measurement.
- Applying the provision matrix to **credit-impaired individual balances** and double-counting them with a specific allowance.
- Ignoring **contract assets**, or applying a loss rate to contract assets without considering the nature of the unbilled balance.
- Treating **related-party and government** receivables as risk-free.
- Writing off balances using **fixed time limits** with no consideration of recovery prospects.
- Assuming that collection **after the reporting date** removes the need for an allowance on the balance at the reporting date, instead of using it as evidence for the estimate.
- Using ageing buckets based on invoice date instead of **due date**, which misstates days past due.
- Failing to disclose the **separate reconciliation** for assets under the simplified approach.
- Neglecting to review matrices after **changes in credit policy, customer mix or economic conditions**.

**Conclusion**

The simplified approach under IFRS 9 removes the staging complexity of the general model for trade receivables, contract assets and (by election) lease receivables, by requiring lifetime ECL at all times. It is practical, but it is not mechanical. A sound application requires appropriately segmented portfolios, representative loss history, genuine forward-looking adjustments, careful treatment of credit-impaired and disputed balances, and robust data and governance. Because the allowance interacts directly with revenue recognition and reported earnings, trade receivable impairment is a high-attention area for forensic review, particularly where unusual ageing patterns, receivable growth outpacing revenue, or unsupported overlays appear.

**Related Topics**

- IFRS 9 general approach and the three-stage model
- Significant increase in credit risk assessment
- Provision matrix construction, roll-rate and vintage analysis
- Forward-looking information and macroeconomic scenario design
- IFRS 15 significant financing component and contract assets
- Lease receivables and IFRS 16 impairment interaction
- Factoring, securitisation and derecognition of receivables
- Management overlays and post-model adjustments
- Revenue recognition fraud and receivable manipulation
- Benford's Law and data analytics in forensic accounting
- IFRS 7 credit risk disclosures and loss allowance reconciliation
- Audit of accounting estimates (ISA 540) applied to ECL
## Asset Based Approach and Adjusted Net Asset Value

**Note on figures:** All amounts are hypothetical and expressed in USD thousands. Standards of value, tax treatment, and court acceptance of specific adjustments vary by jurisdiction and engagement, so confirm the governing law and professional standards before relying on any treatment shown here.

### Overview

The **asset based approach** (also called the *asset approach* or *cost approach* to business valuation) estimates the value of a business, an ownership interest, or a security from the value of the entity's assets net of its liabilities. It treats the enterprise as a collection of economic resources and obligations rather than as a stream of future earnings.

The **Adjusted Net Asset Value (ANAV)** method, also called the *adjusted book value method* or *asset accumulation method*, is the principal going-concern method within this approach. It begins with the balance sheet, restates every asset and liability to fair value (or fair market value, depending on the standard of value), adds assets and liabilities missing from the books, and reports the resulting net equity.

$$E_{ANAV} = \sum_{i=1}^{n} FV(A_i) - \sum_{j=1}^{m} FV(L_j) - T_{BIG}$$

Where:

- $FV(A_i)$ is the fair value of asset $i$, recorded or unrecorded.
- $FV(L_j)$ is the fair value of liability $j$, recorded, contingent, or off-balance-sheet.
- $T_{BIG}$ is the deferred tax charge on built-in gains, where applicable.

**Key Points**

- Book equity is an accounting residual. ANAV is a valuation conclusion.
- ANAV rests on the *premise of value* (going concern, orderly liquidation, or forced liquidation) and on the *standard of value* (fair market value, statutory fair value, investment value, or another contractual or statutory definition).
- It is most reliable when asset values dominate earning power, as with holding companies, real estate entities, and investment vehicles.
- In disputes it is also a forensic tool, because rebuilding the balance sheet at fair value tends to expose concealed assets, understated liabilities, and related-party distortions.

### Governing Frameworks and Standards

| Source | Relevance to the asset based approach |
| --- | --- |
| AICPA Statement on Standards for Valuation Services No. 1 (VS Section 100) | Defines the asset approach as a general approach based on assets net of liabilities. Requires the valuer to consider each approach and explain why any is excluded. |
| NACVA and ASA professional standards | Similar requirements for considering all approaches, documenting adjustments, and reconciling indications. |
| USPAP Standards 9 and 10 | Business appraisal development and reporting requirements for appraisers subject to USPAP. |
| International Valuation Standards (IVS 105, valuation approaches and methods) | Describes the cost approach and its use for assets and entities. |
| Revenue Ruling 59-60 | Lists factors for valuing closely held stock for tax purposes. It indicates that asset value may deserve primary weight for holding and investment companies, while earnings usually dominate for operating companies. |
| ASC 820 and ASC 805 | Financial reporting fair value measurement (market-participant exit price) and acquisition accounting. Identifiable net assets measured at fair value under ASC 805 closely resemble the components of ANAV. Goodwill is the residual in that framework. |
| ASC 450 | Recognition and measurement of loss contingencies. This is useful when searching for unrecorded liabilities. |

Statutory fair value in shareholder disputes is a legal construct. It is not necessarily the same as ASC 820 fair value or fair market value, and the governing statute and case law control.

### Standard of Value and Premise of Value

The same balance sheet can yield very different ANAV conclusions depending on two definitional choices.

| Premise | Description | Typical asset measurement |
| --- | --- | --- |
| Going concern | The business continues to operate. Assets are valued in continued use. | Fair value in continued use, including installation and assembly. |
| Orderly liquidation | Assets are sold over a reasonable marketing period. | Net realizable value after selling costs. |
| Forced liquidation | Assets are sold quickly under time pressure. | Distressed prices, often substantially below orderly values. |

```mermaid
flowchart TD
    S["Subject entity and valuation purpose"] --> Q1{"Holding, investment, or real estate entity?"}
    Q1 -- Yes --> P1["Asset approach carries primary weight"]
    Q1 -- No --> Q2{"Do sustainable earnings exceed a fair return on net assets?"}
    Q2 -- No --> Q3{"Is liquidation plausible or required?"}
    Q3 -- Yes --> P2["Liquidation premise: use net realizable values"]
    Q3 -- No --> P3["Going concern ANAV may be a floor indication for a control interest"]
    Q2 -- Yes --> Q4{"Are identifiable intangibles significant?"}
    Q4 -- Yes --> P4["Income or market approach primary; ANAV as cross-check with intangibles included"]
    Q4 -- No --> P5["Income or market approach primary; ANAV as reasonableness test"]
```

### Methods Within the Asset Approach

| Method | Premise | Description | Typical use |
| --- | --- | --- | --- |
| Adjusted net asset (asset accumulation) | Going concern | Restates all assets and liabilities to fair value and nets them. | Holding companies, real estate, asset-heavy operating firms |
| Liquidation value | Orderly or forced liquidation | Deducts disposal costs, taxes, and wind-down expenses from asset proceeds. | Failing entities, bankruptcy, minimum value tests |
| Replacement or reproduction cost | Going concern | Estimates the cost to rebuild the assets, then deducts obsolescence. | Specialized plant, insurance claims, certain damages |
| Excess earnings (hybrid) | Going concern | Values tangible net assets, then capitalizes earnings above a normal return on those assets to capture intangible value. | Professional practices, small businesses. Mixes asset and income approaches. |

The excess earnings method is a hybrid because its tangible asset base comes from the asset approach while its intangible value comes from capitalized earnings. This item focuses on ANAV and liquidation value.

### When the Asset Approach Is Appropriate

**Conditions favoring the approach**

- The entity is a holding, investment, or real estate company.
- Earnings are negative, volatile, or not representative, so an income approach is unreliable.
- The business is early stage with substantial tangible assets but little operating history.
- Liquidation is probable, mandated, or the economically rational alternative.
- Assets are readily marketable (securities, real property, commodities) and their value is the economic substance.
- The subject interest is a controlling interest with the power to liquidate or sell assets.

**Conditions limiting the approach**

- Value is driven by intangibles that are hard to identify or measure (workforce, relationships, processes, brand), as in service and professional firms.
- The subject is a noncontrolling interest with no ability to force asset sales.
- Reliable asset-level appraisals are unavailable or prohibitively costly.

**Floor concept [Inference]:** Practitioners often treat going-concern ANAV or liquidation value as a lower bound for a controlling interest, on the logic that an owner could liquidate rather than accept less. This logic generally does not transfer to minority interests and is not accepted uniformly by courts.

### Step-by-Step Process for ANAV

```mermaid
flowchart TD
    A["1. Define standard of value, premise, valuation date, and interest"] --> B["2. Obtain balance sheet at valuation date and reconcile to tax returns"]
    B --> C["3. Identify recorded, unrecorded, and nonoperating assets"]
    C --> D["4. Value each asset at fair value using an appropriate method"]
    D --> E["5. Identify and value recorded, contingent, and off-balance-sheet liabilities"]
    E --> F["6. Compute deferred tax on built-in gains if applicable"]
    F --> G["7. Compute ANAV: fair value of assets less liabilities less tax"]
    G --> H["8. Apply interest-level adjustments if the standard permits"]
    H --> I["9. Cross-check against income and market approaches and reconcile"]
```

**Procedures**

1. **Scope the engagement.** Fix the valuation date, the interest being valued, the standard and premise of value, and any statutory or contractual definitions.
2. **Build the opening balance sheet.** Use a balance sheet as of the valuation date. Reconcile it to tax return Schedule L and to the general ledger. Review for unusual or period-end entries.
3. **Classify assets.** Separate operating, nonoperating (excess) assets, and unrecorded assets.
4. **Restate assets.** Apply the asset-specific techniques below.
5. **Restate liabilities.** Capture contingencies, off-balance-sheet commitments, and debt at fair value.
6. **Address taxes.** Decide whether and how to recognize deferred taxes on built-in gains.
7. **Compute equity.** Sum adjusted assets, subtract adjusted liabilities and taxes.
8. **Apply interest-level adjustments.** Consider discounts for lack of control and lack of marketability only if the standard of value allows them.
9. **Reconcile.** Compare with other indications and explain the weighting.

### Adjusting Individual Assets

| Asset | Common adjustment | Typical technique |
| --- | --- | --- |
| Cash and equivalents | Usually none. Confirm restricted or trapped cash. | Bank confirmations, reconciliations |
| Accounts receivable | Collectibility, aging, concentrations, disputed balances, related-party balances | Aging analysis, subsequent collections testing |
| Inventory | LIFO reserve, obsolescence, slow-moving stock, valuation of work in process | Net realizable value techniques (below) |
| Prepaids | Remove amounts with no transferable future benefit | Contract review |
| Marketable securities | Mark to quoted price at valuation date. Consider blockage for large positions. | Level 1 quotes, observable inputs |
| Real estate | Replace depreciated book cost with current value | Sales comparison, income capitalization, cost approach, independent appraisal |
| Machinery and equipment | Restate from tax-driven depreciation to fair value | Market data, replacement cost less depreciation |
| Private equity investments | Value as separate businesses | Income or market approach for each investee |
| Notes and loans receivable | Credit quality, interest versus market rates | Discounted cash flow at market rate |
| Life insurance | Cash surrender value, plus consideration of key-person role | Insurer statements |
| Intangible assets | Identify and value | See below |

**Inventory (finished goods):**

$$FV_{inv} = ASP - C_{disp} - \pi_{sell}$$

Where $ASP$ is the expected average selling price, $C_{disp}$ is disposal and selling costs, and $\pi_{sell}$ is a reasonable profit allowance for the selling effort. Work in process additionally deducts the cost to complete and a profit allowance on the completion effort. Raw materials are commonly valued at replacement cost.

**Plant and equipment under a cost approach:**

$$RCNLD = RCN - D_{phys} - D_{func} - D_{ext}$$

Where $RCNLD$ is replacement cost new less depreciation, $RCN$ is replacement cost new, and $D_{phys}$, $D_{func}$, and $D_{ext}$ are physical deterioration, functional obsolescence, and external (economic) obsolescence.

### Identifying Unrecorded Assets and Intangibles

Internally generated intangibles generally do not appear on a GAAP balance sheet. In ANAV they are identified and valued separately if the engagement standard and premise support it.

| Intangible | Common valuation technique | Note |
| --- | --- | --- |
| Customer relationships | Multi-period excess earnings method | Requires contributory asset charges |
| Trade names and trademarks | Relief-from-royalty | Needs credible royalty-rate evidence |
| Patents and developed technology | Relief-from-royalty or cost approach | Remaining life is critical |
| Non-compete agreements | With-and-without method | Probability of competition drives value |
| Favorable or unfavorable leases | Market rent versus contract rent, discounted | Link to lease terms |
| Assembled workforce | Cost to recruit and train | Often subsumed in goodwill; treatment varies by standard |
| Goodwill | Residual, or excluded | ANAV generally includes it only if justified. Otherwise the conclusion represents net identifiable assets. |

**Caution on double counting:** If intangible values are derived from the same earnings stream that an income approach would capitalize, summing them with an income-approach value overstates the total. Each approach should be treated as an independent indication.

### Adjusting Liabilities

| Liability | Adjustment |
| --- | --- |
| Accounts payable and accruals | Confirm completeness through subsequent disbursements and cutoff testing |
| Debt | Restate to fair value using a market interest rate if materially different from the contract rate. Some engagements keep face value. |
| Deferred revenue | Consider the cost to fulfill rather than the book amount |
| Pension and postretirement obligations | Use the actuarial funded status |
| Environmental and litigation contingencies | Estimate probable and reasonably estimable losses (ASC 450 concepts) |
| Leases | Consider right-of-use and lease liabilities (ASC 842) and any off-balance-sheet commitments |
| Guarantees and warranties | Estimate expected claims |
| Deferred income taxes | Replace book deferred taxes with a valuation-specific analysis |
| Related-party payables and loans | Evaluate substance, repayment terms, and enforceability |

### Deferred Taxes and Built-In Gains

When assets are restated above tax basis, a hypothetical buyer or the entity itself may face tax on the appreciation upon sale. For a C corporation, gain on liquidating distributions is generally recognized (IRC §336), which is the basis for the built-in gains (BIG) tax adjustment.

$$T_{BIG} = \tau \cdot \left(\sum_i FV(A_i) - \sum_i TB(A_i)\right) \cdot DF$$

Where $\tau$ is the applicable combined tax rate, $TB(A_i)$ is the tax basis of asset $i$, and $DF$ is a discount factor reflecting expected timing of recognition ($DF = 1$ for immediate recognition, otherwise $DF = \frac{1}{(1+r)^{n}}$ for an assumed deferral of $n$ years at rate $r$). Netting of losses against gains depends on tax law and facts.

**Treatment options**

| Approach | Description | When used |
| --- | --- | --- |
| Full deduction | Deduct the full BIG tax | Liquidation premise, or an actual or probable sale of assets |
| Discounted deduction | Deduct the present value of tax over an expected holding period | Going concern with no planned sale |
| No deduction | Ignore the potential tax | Where the standard of value or governing case law excludes it |

**Authority varies.** Courts have addressed BIG tax in estate and gift valuation with differing results. Examples include *Estate of Davis v. Commissioner*, 110 T.C. 530 (1998), which allowed a discount; *Eisenberg v. Commissioner*, 155 F.3d 50 (2d Cir. 1998), which rejected the argument that BIG tax was irrelevant to a going concern; and *Estate of Jelke v. Commissioner*, 507 F.3d 1317 (11th Cir. 2007). [Unverified] Confirm current authority and the controlling jurisdiction before relying on any of these. For S corporations, tax effects differ because of pass-through taxation and the separate IRC §1374 built-in gains rules.

### Worked Example

**Example**

Ridgeline Holdings Inc. is a C corporation that owns a distribution warehouse, equipment, a securities portfolio, and an operating distribution business. A 30% shareholder is dissenting. The valuation date is December 31. The statutory standard is under dispute, so the analyst presents ANAV on a pro rata basis and with discounts for comparison. Premise: going concern.

#### Asset adjustments (USD thousands)

| Item | Book | Adjustment | Adjusted FV | Basis for adjustment |
| --- | --- | --- | --- | --- |
| Cash | 400 | 0 | 400 | Bank confirmations |
| Accounts receivable, net | 1,200 | (120) | 1,080 | Aging analysis, uncollectible balances |
| Inventory (LIFO) | 1,500 | 200 | 1,700 | LIFO reserve +300, obsolescence (100) |
| Prepaid expenses | 80 | (20) | 60 | Non-transferable prepaid removed |
| Marketable securities | 500 | 150 | 650 | Quoted prices at valuation date |
| Land and building | 2,000 | 1,600 | 3,600 | Independent appraisal |
| Machinery and equipment | 1,100 | 300 | 1,400 | Appraisal in continued use |
| Life insurance cash surrender value | 100 | 0 | 100 | Insurer statement |
| Customer relationships (unrecorded) | 0 | 900 | 900 | Multi-period excess earnings |
| Trade name (unrecorded) | 0 | 300 | 300 | Relief-from-royalty |
| **Total assets** | **6,880** | **3,310** | **10,190** |  |

#### Liability adjustments (USD thousands)

| Item | Book | Adjustment | Adjusted FV | Basis for adjustment |
| --- | --- | --- | --- | --- |
| Accounts payable | 700 | 0 | 700 | Cutoff testing |
| Accrued expenses | 250 | 0 | 250 | Subsequent disbursements |
| Unrecorded environmental remediation | 0 | 180 | 180 | Probable and estimable loss |
| Line of credit | 600 | 0 | 600 | Variable rate, near par |
| Long-term debt | 1,200 | (100) | 1,100 | Fair value at market rate |
| Book deferred tax liability | 150 | (150) | 0 | Replaced by explicit BIG analysis |
| **Total liabilities** | **2,900** | **(70)** | **2,830** |  |

**Pre-tax ANAV:**

$$10{,}190 - 2{,}830 = 7{,}360$$

**Reconciliation from book equity:**

$$3{,}980 + 3{,}310 + 70 = 7{,}360$$

#### Built-in gains schedule (USD thousands)

Assumptions: the tax rate is 25% (a blended federal and state rate). Other assets are assumed to have a tax basis equal to fair value for simplicity.

| Asset | Fair value | Tax basis | Built-in gain |
| --- | --- | --- | --- |
| Inventory | 1,700 | 1,500 | 200 |
| Marketable securities | 650 | 500 | 150 |
| Land and building | 3,600 | 1,650 | 1,950 |
| Machinery and equipment | 1,400 | 600 | 800 |
| Intangibles | 1,200 | 0 | 1,200 |
| **Total** | **8,550** | **4,250** | **4,300** |

$$T_{BIG,full} = 0.25 \times 4{,}300 = 1{,}075$$

If recognition is assumed to be deferred 10 years at 8%:

$$DF = \frac{1}{(1.08)^{10}} \approx 0.4632 \qquad T_{BIG,PV} \approx 1{,}075 \times 0.4632 \approx 498$$

#### Scenario results

| Scenario | BIG tax treatment | ANAV (USD thousands) |
| --- | --- | --- |
| A | Full BIG tax | 7,360 − 1,075 = 6,285 |
| B | Discounted BIG tax | 7,360 − 498 = 6,862 |
| C | No BIG tax | 7,360 |

#### Interest-level conclusion (using scenario B)

$$V_{interest} = p \times E_{ANAV} \times (1-DLOC) \times (1-DLOM)$$

With $p = 30\%$, $DLOC = 15\%$, and $DLOM = 20\%$ (illustrative):

| Step | Value (USD thousands) |
| --- | --- |
| Pro rata share: 30% × 6,862 | 2,058.6 |
| After DLOC: × 0.85 | 1,749.8 |
| After DLOM: × 0.80 | 1,399.8 |

Under a statutory fair value standard that disallows discounts, the pro rata amount of approximately 2,059 would be the relevant indication. Under fair market value, the discounted amount of approximately 1,400 applies, subject to support for the discounts selected.

**Output**

The valuation range for the 30% interest spans roughly 1,400 to 2,059 in scenario B, and the choice depends on the legal standard and the tax treatment. Across scenarios A and C, the pre-discount range for the interest is 1,886 (30% × 6,285) to 2,208 (30% × 7,360).

### Book Equity to ANAV Bridge

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="100%" role="img" aria-label="Bridge from book equity to adjusted net asset value">
<title>Book Equity to ANAV Bridge (svg_diagram)</title>
<text x="380" y="16" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Book Equity to ANAV Bridge (svg_diagram)</text>
<line x1="20" y1="260" x2="740" y2="260" stroke="currentColor" stroke-width="1" />
<rect x="30" y="140.6" width="90" height="119.4" fill="#4a6fa5" />
<rect x="150" y="41.3" width="90" height="99.3" fill="#3b8b5a" />
<rect x="270" y="39.2" width="90" height="2.1" fill="#3b8b5a" />
<rect x="390" y="39.2" width="90" height="220.8" fill="#4a6fa5" />
<rect x="510" y="39.2" width="90" height="14.9" fill="#b5483a" />
<rect x="630" y="54.1" width="90" height="205.9" fill="#4a6fa5" />
<text x="75" y="134.6" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">3,980</text>
<text x="195" y="35.3" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">+3,310</text>
<text x="315" y="33.2" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">+70</text>
<text x="435" y="33.2" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">7,360</text>
<text x="555" y="33.2" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">-498</text>
<text x="675" y="48.1" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">6,862</text>
<text x="75" y="280" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Book</text>
<text x="75" y="295" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">equity</text>
<text x="195" y="280" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Asset</text>
<text x="195" y="295" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">adjustments</text>
<text x="315" y="280" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Liability</text>
<text x="315" y="295" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">adjustments</text>
<text x="435" y="280" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Pre-tax</text>
<text x="435" y="295" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">adjusted NAV</text>
<text x="555" y="280" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Deferred BIG</text>
<text x="555" y="295" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">tax (PV)</text>
<text x="675" y="280" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">ANAV</text>
<text x="675" y="295" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">(final)</text>
<text x="740" y="315" text-anchor="end" font-size="10" font-family="sans-serif" fill="currentColor">USD thousands, illustrative</text>
</svg>

### Liquidation Value Variant

Under a liquidation premise, assets are measured at net realizable value and the costs of winding down are deducted.

$$V_{liq} = \sum_{i} NRV(A_i) - \sum_{j} L_j - C_{liq} - T_{liq}$$

Where $NRV(A_i)$ is the net realizable value of asset $i$, $L_j$ is the settlement amount of liability $j$, $C_{liq}$ is liquidation costs (broker commissions, legal and accounting fees, severance, lease termination, and carrying costs during the sale period), and $T_{liq}$ is taxes triggered by the liquidation.

If proceeds are collected over an extended period, discount each cash flow:

$$V_{liq,PV} = \sum_{t=1}^{N} \frac{CF_t}{(1+r)^{t}}$$

**Distinguishing features**

- Intangibles that depend on continued operations (assembled workforce, going-concern goodwill) are typically excluded or heavily reduced.
- Forced liquidation values can fall far below orderly values for specialized equipment and inventory.
- The result is commonly used as a minimum indication or where insolvency, dissolution, or distress is the context.

### Application in Disputes

| Dispute context | Typical standard of value | Role of ANAV | Key issues |
| --- | --- | --- | --- |
| Marital dissolution | Varies by state (fair market value, fair value, or investment value) | Real estate and investment entities, and as a cross-check | Personal versus enterprise goodwill, avoiding double counting with support or income |
| Shareholder oppression and dissenting shareholder appraisal | Statutory fair value, often without minority or marketability discounts in many jurisdictions | Holding companies and asset-heavy firms | Whether discounts or BIG tax apply, corporate waste, asset diversion |
| Partnership and buy-sell disputes | Defined by the agreement | Formula or fair value of net assets | Contract interpretation, treatment of goodwill |
| Fraudulent transfer and insolvency | Fair valuation of assets versus debts | Balance sheet insolvency test | Reasonably equivalent value, valuation date, contingent liabilities |
| Business damages | Value before versus after the wrongful act | Value of destroyed or impaired assets | Causation, mitigation |
| Estate and gift tax | Fair market value (Revenue Ruling 59-60 factors) | Holding and investment entities | BIG tax, discounts, tax court precedent |
| Purchase price and working capital disputes | Per contract | Net asset and working capital true-ups | Accounting policy consistency, contract definitions |

### Forensic Procedures and Red Flags

Rebuilding the balance sheet at fair value is a natural way to detect concealment and manipulation.

| Red flag | Possible indication | Procedure |
| --- | --- | --- |
| Real estate carried at old cost with no appraisal | Hidden appreciation | Title search, county records, independent appraisal |
| Assets owned by affiliates or family members | Diversion of assets | Public records, UCC filings, related-party analysis |
| Unusual receivables growth or aged balances | Overstatement or sham sales | Confirmations, subsequent receipts, credit memos |
| Inventory growth without sales growth | Overstatement, obsolescence, or manipulated counts | Observation of counts, cutoff testing |
| Missing liabilities or sudden post-period expenses | Understated liabilities | Search for unrecorded liabilities, legal letters, subsequent events |
| Transfers shortly before the dispute | Asset stripping or fraudulent conveyance | Bank records, journal entry testing, tracing |
| Below-market related-party leases or loans | Distorted earnings and values | Market rent and rate comparison |
| Personal expenses run through the entity | Hidden compensation or income | Expense analysis, lifestyle comparison |
| Book-tax differences that do not reconcile | Concealed assets or income | Schedule L and M-1 or M-3 reconciliation |

**Key Points for forensic use**

- Compare the ANAV balance sheet to tax returns, loan applications, and insurance schedules. Differences in asset values and ownership across these documents often reveal inconsistencies.
- Test completeness of assets and liabilities, not only valuation of recorded items.
- Document the valuation date carefully. Transfers before and after that date may matter legally.

### Strengths, Limitations, and Common Errors

**Strengths**

- Transparent and tied to observable asset values.
- Useful where earnings are unreliable.
- Provides a reasonableness check and a floor reference for control interests.
- Exposes balance sheet misstatements.

**Limitations**

- Ignores earning power and synergies unless intangibles are separately valued.
- Appraisal quality varies, and costs can be significant.
- Sensitive to the premise and standard of value.
- Treatment of taxes and discounts is contested.

**Common errors**

1. Using book value as if it were fair value.
2. Mixing premises, for example valuing inventory at liquidation prices while keeping going-concern intangibles.
3. Double counting nonoperating assets, or counting intangibles that are already embedded in another approach.
4. Omitting contingent and off-balance-sheet liabilities.
5. Applying BIG tax inconsistently with the premise of value.
6. Applying discounts that the standard of value does not permit, or omitting discounts that it requires.
7. Failing to reconcile ANAV with income and market indications and explain the differences.

### Reporting and Testimony Considerations

- State the standard, premise, valuation date, and interest at the outset.
- Present a schedule showing book value, each adjustment, and adjusted value, with the source and method for every adjustment.
- Disclose reliance on third-party appraisals and the valuer's review of them.
- Explain why the asset approach was used, weighted, or excluded, as required by professional standards.
- Be prepared to defend each material adjustment under *Daubert* or *Frye* style scrutiny, depending on jurisdiction. Sensitivity analysis on the largest adjustments (typically real estate and intangibles) strengthens credibility.

**Conclusion**

ANAV converts the balance sheet from an accounting record into a valuation by restating each asset and liability to fair value, adding what the books omit, and addressing taxes and interest-level effects consistent with the governing standard. It is most persuasive for asset-intensive and holding entities and least persuasive where intangible earning power dominates. In disputes, it also serves as a forensic check on completeness, ownership, and valuation of the entity's resources and obligations.

**Related Topics**

- Income approach: capitalization of earnings and discounted cash flow
- Market approach: guideline public company and transaction methods
- Excess earnings method and its use for professional practices
- Discounts for lack of control and lack of marketability
- Standards of value and premises of value in litigation
- Personal versus enterprise goodwill in marital dissolution
- Fair valuation of assets in insolvency and fraudulent transfer analysis
- Built-in gains tax and tax affecting in valuation
- Valuation of intangible assets (relief-from-royalty, multi-period excess earnings)
- Searching for unrecorded liabilities and concealed assets
- Expert report preparation and admissibility standards
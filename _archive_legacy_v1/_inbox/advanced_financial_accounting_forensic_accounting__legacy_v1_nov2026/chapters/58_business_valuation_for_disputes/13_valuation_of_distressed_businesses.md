## Valuation of Distressed Businesses


### Overview

Valuing a distressed business means estimating the value of an enterprise, its assets, or its securities when the entity cannot reliably meet its obligations, is in default or covenant breach, faces a liquidity crisis, or is in or near a formal insolvency process. In disputes, the valuation is rarely an academic exercise. It is evidence for a specific legal test, such as solvency at a transfer date, collateral value, plan feasibility, or damages.

Distress changes the valuation problem in five ways:

1. **Cash flows are highly uncertain and often bimodal.** The firm may recover or be liquidated.
2. **Historical earnings are unreliable.** They are depressed, manipulated, or distorted by one-time restructuring items.
3. **Capital structure matters directly.** Equity behaves like an option, and the allocation of value across claims drives the economic dispute.
4. **The premise of value is contestable.** Going concern and liquidation values can differ materially.
5. **Observable market evidence is sparse and biased.** Distressed sale prices may reflect time pressure rather than fair value.

**Key Points**

- The valuation premise (going concern, orderly liquidation, forced liquidation) must be chosen based on the legal question and the facts at the valuation date.
- Enterprise value is only the first step. Disputes usually turn on how value is allocated across a priority waterfall to find the **fulcrum security**, the class that is only partly paid and so receives the residual value.
- Cash-flow risk should be modeled explicitly, through scenarios, rather than buried in an inflated discount rate.
- Forensic normalization of distressed financial statements is critical, because distress is both a pressure factor for financial misstatement and a cause of genuine distortion.
- Legal standards and their interpretation vary by jurisdiction and court. All statutory and case references below should be confirmed by counsel for the relevant matter.

---

### Legal and Professional Context

| Dispute Context | Valuation Question | Typical Valuation Date | Typical Premise |
| --- | --- | --- | --- |
| Preference avoidance (11 U.S.C. §547) | Was the debtor insolvent (presumed during the 90 days before filing, §547(f))? Would the creditor have received less in a hypothetical Chapter 7 liquidation? | Transfer date; hypothetical liquidation as of the petition date | Going concern for insolvency; liquidation for the hypothetical Chapter 7 test |
| Constructive fraudulent transfer (§548(a)(1)(B); state UVTA/UFTA via §544(b)) | Reasonably equivalent value, insolvency, unreasonably small capital, or inability to pay debts as they mature | Transfer date | Generally going concern if the business was one at the time |
| Secured claim valuation (§506(a)) | Value of collateral, "in light of the purpose of the valuation and of the proposed disposition or use" | Depends on the purpose, such as petition date or use date | Depends on the proposed disposition or use |
| Plan confirmation (§1129) | Best-interests test (§1129(a)(7)), feasibility (§1129(a)(11)), absolute priority and cramdown (§1129(b)) | Confirmation or effective date | Reorganization value vs. hypothetical liquidation |
| Section 363 sale | Adequacy of price, market test, credit bid | Sale date | Market-based |
| Fresh-start accounting (ASC 852) | Reorganization value allocated to assets and liabilities | Emergence date | Fair value per ASC 820 and ASC 805 principles |
| Going-concern evaluation (ASC 205-40) | Substantial doubt about ability to meet obligations within one year after the financial statements are issued | Issuance date | Management's evaluation, not a valuation per se |
| Tax insolvency (IRC §108(a)(1)(B)) | Liabilities vs. fair market value of assets immediately before discharge | Discharge date | Fair market value |
| Shareholder, marital, or damages disputes | Value or lost value of a financially weak enterprise | Event date | Fair value, fair market value, or damages-specific measure |

The Bankruptcy Code defines insolvency for entities (§101(32)) as financial condition such that the sum of debts is greater than all property at a **fair valuation**. "Fair valuation" is not further defined. Courts have generally looked to fair market value, using a going-concern premise when the business was a going concern at the relevant date and a liquidation premise when it was not (often described as "on its feet" vs. "on its deathbed"). Courts have also generally required contingent liabilities to be reflected on a probability-adjusted basis [Inference: application varies by circuit and by case].

Relevant U.S. Supreme Court decisions frequently cited in valuation disputes include *BFP v. Resolution Trust Corp.* (1994), which held that a price from a regularly conducted, non-collusive foreclosure sale satisfies reasonably equivalent value under §548. *Associated Commercial Corp. v. Rash* (1997) held that collateral retained by a debtor in a cramdown is valued at replacement value. *Bank of America v. 203 North LaSalle Street Partnership* (1999) held that the new-value exception to absolute priority requires market testing. *Czyzewski v. Jevic Holding Corp.* (2017) held that structured dismissals cannot ordinarily deviate from the priority scheme without consent. Counsel should confirm the current holdings and subsequent treatment of each.

---

### Standards and Premises of Value

| Concept | Definition | Distress Relevance |
| --- | --- | --- |
| Fair market value | Price between hypothetical willing, informed, unpressured buyer and seller | Excludes compulsion, so a distressed sale price may not equal FMV |
| Fair value (ASC 820) | Exit price in an orderly transaction between market participants | Prices from forced liquidations or distressed sales are not determinative of fair value |
| Investment value | Value to a specific investor | Relevant to synergistic or strategic bids |
| Going-concern premise | Business continues operating | Requires credible projections showing operations are worth more than assets sold piecemeal |
| Orderly liquidation | Assets sold over a reasonable marketing period | Higher recoveries than forced sale |
| Forced liquidation | Assets sold quickly, often at auction | Lowest recoveries, used for stress cases |
| Value in place vs. value in exchange | Assets valued as installed and operating vs. sold for removal | Matters for specialized machinery |

The premise is a question of fact and law, not a modeling preference. A defensible approach tests both premises and explains why one applies. A rational market participant would pursue whichever yields higher value, so the economic reference point is:

$$V = \max(V_{GC},\ V_{Liq})$$

where $V_{GC}$ is going-concern value and $V_{Liq}$ is net liquidation value. This holds only where the legal test does not mandate a premise. For example, the Chapter 7 comparison in the best-interests test mandates a liquidation premise.

```mermaid
flowchart TD
    A["Scope engagement: purpose, valuation date, standard of value"] --> B{"Going concern at the valuation date?"}
    B -- "Yes" --> C["Going-concern premise"]
    B -- "No or on its deathbed" --> D["Liquidation premise: orderly or forced"]
    C --> E["Normalize financials and test management projections"]
    E --> F["Income approach: DCF and scenario analysis"]
    E --> G["Market approach: distressed comps and transactions"]
    E --> H["Asset approach: adjusted net assets"]
    D --> I["Asset-by-asset recovery and cost estimates"]
    F --> J["Reconcile value indications"]
    G --> J
    H --> J
    I --> K["Compare going-concern value to liquidation value"]
    J --> K
    K --> L["Allocate value through priority waterfall"]
    L --> M["Apply legal test: solvency, best interests, collateral value, damages"]
    M --> N["Sensitivity analysis, reasonableness checks, report"]
```

---

### Diagnosing Distress

#### Taxonomy

| Level | Description |
| --- | --- |
| Economic distress | Returns on invested capital persistently below the cost of capital, or structurally declining demand |
| Financial distress | Difficulty meeting obligations: covenant breaches, liquidity strain, vendor credit tightening |
| Balance sheet insolvency | Liabilities exceed fair value of assets |
| Cash flow insolvency | Unable to pay debts as they come due |
| Default | Failure to pay or perform under a debt instrument |
| Formal proceeding | Chapter 11, Chapter 7, receivership, assignment for benefit of creditors, or non-U.S. equivalents |

#### Warning Indicators

- Interest coverage below 1.0x, negative operating cash flow, or a shrinking cash runway
- Covenant waivers, forbearance agreements, or cross-defaults
- Going-concern emphasis or doubt language in the audit report
- Stretched days payable, supplier demands for cash on delivery, and unpaid payroll taxes
- Deferred maintenance and capital expenditures, and layoffs of key staff
- Late financial reporting, restatements, or auditor and CFO turnover

#### Altman Z-Score Models

The original Altman model applies to public manufacturers. Variants exist for private firms ($Z'$) and non-manufacturers ($Z''$).

$$Z' = 0.717X_1 + 0.847X_2 + 3.107X_3 + 0.420X_4 + 0.998X_5$$

where $X_1$ is working capital / total assets, $X_2$ is retained earnings / total assets, $X_3$ is EBIT / total assets, $X_4$ is book value of equity / total liabilities, and $X_5$ is sales / total assets. Commonly cited zones for $Z'$ are below 1.23 (distress), 1.23 to 2.90 (grey), and above 2.90 (safe). Z-scores are screening tools and are not valuation or solvency conclusions.

**Example**

The following fictitious company, Northwind Fabrication, is used throughout this topic. Amounts are in $ millions.

| Item | Amount |
| --- | --- |
| Cash | 0.5 |
| Accounts receivable | 8.0 |
| Inventory | 6.0 |
| Net PP&E | 14.0 |
| Intangibles | 3.0 |
| **Total assets** | **31.5** |
| Senior secured credit facility (all-asset lien, in default, classified current) | 20.0 |
| Trade payables | 7.0 |
| Accrued wages and taxes (priority claims) | 2.0 |
| Unsecured notes | 8.0 |
| **Total liabilities** | **37.0** |
| Book equity | (5.5) |
| Retained earnings | (9.0) |
| Sales | 40.0 |
| EBIT | (0.8) |

Current assets are 14.5 and current liabilities are 29.0, so working capital is $-14.5$.

| Ratio | Calculation | Value |
| --- | --- | --- |
| $X_1$ | $-14.5/31.5$ | -0.4603 |
| $X_2$ | $-9.0/31.5$ | -0.2857 |
| $X_3$ | $-0.8/31.5$ | -0.0254 |
| $X_4$ | $-5.5/37.0$ | -0.1486 |
| $X_5$ | $40.0/31.5$ | 1.2698 |

**Output**

$Z' \approx -0.330 - 0.242 - 0.079 - 0.062 + 1.267 \approx 0.55$

This is well below 1.23, placing Northwind in the distress zone.

---

### Forensic Normalization of Distressed Financial Statements

Normalization in distress is harder than in healthy companies, because "one-time" costs may be recurring and apparent profitability may reflect underinvestment or accounting pressure.

| Area | Typical Issue | Forensic Adjustment |
| --- | --- | --- |
| Revenue | Channel stuffing, bill-and-hold, premature recognition, side agreements | Test cut-off, returns after period-end, and customer confirmations; restate to supportable revenue |
| Receivables | Aged balances, disputed items, concentration in weak customers | Re-estimate collectibility and allowance by aging and customer credit |
| Inventory | Obsolescence, overstated counts, capitalized variances | Apply lower of cost and net realizable value; test counts and cost build-up |
| Fixed assets | Deferred maintenance, impairment, specialized equipment | Adjust to fair value; estimate catch-up capital expenditure |
| Working capital | Vendor stretching, collections acceleration, factoring | Normalize days payable and receivable; deduct cash needed to restore terms |
| Liabilities | Unrecorded accruals, trust-fund taxes, lease obligations, litigation, guarantees | Identify and probability-weight contingent items |
| Related parties | Above-market loans, rent, or management fees | Adjust to arm's-length terms |
| Earnings | Restructuring add-backs that recur, owner compensation, cost cuts that are unsustainable | Accept add-backs only with evidence of non-recurrence; reverse unsustainable cuts |
| Off-balance-sheet items | Operating leases, factoring with recourse, guarantees | Bring onto the analytical balance sheet |

#### Liquidity Analysis (13-Week Cash Flow)

A rolling 13-week cash flow forecast is the standard tool for assessing near-term viability and the cash-flow insolvency test. It projects weekly receipts, disbursements, and financing availability. A basic runway measure is:

$$\text{Runway (weeks)} = \frac{\text{Cash} + \text{Undrawn availability}}{\text{Average weekly net burn}}$$

With 0.5 of cash, no undrawn availability, and an average weekly burn of 0.1, Northwind's runway is about 5 weeks.

#### Misstatement Screening

Distress is a pressure element in the fraud triangle. The Beneish M-score screens for earnings manipulation using eight indices:

$$M = -4.84 + 0.920\,DSRI + 0.528\,GMI + 0.404\,AQI + 0.892\,SGI + 0.115\,DEPI - 0.172\,SGAI + 4.679\,TATA - 0.327\,LVGI$$

A threshold of about -1.78 is commonly cited, but the cut-off and accuracy vary by sample and industry. A high score is a prompt for targeted forensic procedures, not proof of manipulation.

---

### Income Approach

#### Structuring Turnaround Projections

Use explicit phases:

1. **Stabilization:** Liquidity repair, supplier terms, and restructuring costs, usually with negative or low cash flow.
2. **Recovery:** Margin and volume improvement.
3. **Normalized state:** Sustainable margins and reinvestment, used for the terminal value.

Test management's projections against the historical record, industry benchmarks, and capacity. Management projections in distressed settings often show "hockey-stick" recoveries and are prepared with incentives that depend on the party's position.

#### Cash-Flow Risk vs. Discount-Rate Risk

The bimodal outcome in distress (recovery or failure) is better represented in the cash flows, through probability-weighted scenarios, than by inflating the discount rate. Raising the discount rate to reflect default risk and also using scenario-weighted cash flows double-counts risk.

$$EV = \sum_{i} p_i \cdot EV_i, \qquad \sum_i p_i = 1$$

#### Discount Rate Considerations

$$WACC = \frac{E}{V}k_e + \frac{D}{V}k_d(1-t)$$

- **Cost of debt:** A distressed company's promised yield overstates the expected return to lenders. An approximation of expected cost of debt is:

$$k_d^{exp} \approx y - p \cdot LGD$$

where $y$ is the promised yield, $p$ the annual default probability, and $LGD$ the loss given default. With $y = 14\%$, $p = 6\%$, and $LGD = 60\%$, $k_d^{exp} \approx 14\% - 3.6\% = 10.4\%$.

- **Capital structure:** Use a target or industry-normal structure for a going-concern valuation of the operating business, not the temporarily distorted actual structure, unless the facts support otherwise.
- **Beta:** Peer betas should be unlevered and relevered. In distress, debt carries market risk, so a debt-beta-aware form is preferable to the standard Hamada form:

$$\beta_L = \beta_U + (\beta_U - \beta_D)(1-t)\frac{D}{E}$$

[Inference: the exact relevering convention is a judgment that varies by practitioner and tax-shield assumption.]

#### Terminal Value

$$TV_n = \frac{FCF_n(1+g)}{WACC - g}$$

In turnarounds, terminal value usually dominates total value, so margins, reinvestment, and growth in the terminal year must be consistent with mature-state economics.

**Example**

Northwind's management-case projections, a 14% WACC, and 2% terminal growth ($ millions):

| Year | FCF | Discount Factor (14%) | PV |
| --- | --- | --- | --- |
| 1 | (1.0) | 0.8772 | (0.88) |
| 2 | 1.5 | 0.7695 | 1.15 |
| 3 | 2.8 | 0.6750 | 1.89 |
| 4 | 3.6 | 0.5921 | 2.13 |
| 5 | 4.0 | 0.5194 | 2.08 |
| **Sum of explicit PVs** |  |  | **6.38** |

Terminal value is $4.0 \times 1.02 / (0.14 - 0.02) = 34.0$, with a present value of $34.0 \times 0.5194 = 17.66$.

**Output**

Enterprise value $\approx 6.38 + 17.66 = 24.03 \approx$ $24.0 million. The terminal value is about 73.5% of the total, and small rounding differences in the table are expected.

#### Sensitivity (Enterprise Value, $ millions)

| WACC \ g | 1% | 2% | 3% |
| --- | --- | --- | --- |
| 12% | 27.7 | 30.0 | 32.8 |
| 14% | 22.5 | 24.0 | 25.8 |
| 16% | 18.8 | 19.8 | 21.0 |

Senior claims (secured debt of 20.0 plus priority claims of 2.0) total 22.0. The sensitivity range straddles that threshold, so reasonable changes in assumptions move the fulcrum between classes. This is typical of valuation disputes in restructurings.

#### Scenario-Weighted Value

Illustrative assumptions:

| Scenario | Probability | Enterprise Value ($M) |
| --- | --- | --- |
| A: Turnaround succeeds | 35% | 30.0 |
| B: Partial recovery | 40% | 22.0 |
| C: Failure and liquidation | 25% | 13.5 (net liquidation value) |

$$E[EV] = 0.35(30.0) + 0.40(22.0) + 0.25(13.5) = 10.5 + 8.8 + 3.375 \approx 22.7$$

Each scenario value should be a present value computed at a rate that reflects systematic risk only.

---

### Market Approach

| Method | Application in Distress | Cautions |
| --- | --- | --- |
| Guideline public companies | Apply multiples to **normalized or prospective** earnings, or revenue, not the depressed current figure | Healthy peers trade at multiples that embed growth and stability; adjust for execution risk |
| Precedent transactions | Use completed sales, including Section 363 and other distressed sales | Determine whether the sale was orderly, and whether it involved a market test or credit bid |
| Subject-company securities | Observed prices of distressed bonds or loans imply a value for the claim and the fulcrum | Thin trading, forced selling, and information asymmetry can distort prices |
| Trading price of distressed equity | Reflects option value | Equity can trade above zero even when enterprise value is below total debt |

A guideline multiple applied to Northwind's normalized EBITDA illustrates the method. If normalized EBITDA is 3.0 and the selected peer multiple is 6.0x, the indication is 18.0, which an analyst might adjust (for example, 10% to 20%) for execution risk and the viability of the turnaround [Inference: the size of such adjustments is a judgment]. Courts generally give weight to real market evidence, such as an actual marketed sale process, over purely model-based estimates, but weight varies by case.

---

### Asset Approach and Liquidation Analysis

#### Components

1. Estimate gross proceeds by asset class (orderly or forced).
2. Deduct liquidation costs: wind-down expenses, trustee or liquidator fees, professional fees, and carrying costs.
3. Distribute net proceeds through the priority waterfall: secured claims (to the extent of collateral), administrative claims, priority claims (for example, wages under §507(a)(4), certain taxes), general unsecured claims, subordinated claims, and equity.

#### Example: Northwind Orderly Liquidation ($ millions)

Recovery percentages are illustrative [Inference: actual recoveries depend heavily on asset type, market conditions, and marketing period].

| Asset | Book Value | Recovery % | Proceeds |
| --- | --- | --- | --- |
| Cash | 0.5 | 100% | 0.50 |
| Accounts receivable | 8.0 | 70% | 5.60 |
| Inventory | 6.0 | 40% | 2.40 |
| PP&E | 14.0 | 45% | 6.30 |
| Intangibles | 3.0 | 5% | 0.15 |
| **Gross proceeds** | 31.5 |  | **14.95** |
| Liquidation costs (10% of gross) |  |  | (1.50) |
| **Net distributable** |  |  | **13.46** |

**Output**

The secured lender (claim of 20.0) receives about 13.46, a recovery of roughly 67%. Priority claims, unsecured creditors, and equity receive nothing.

---

### Contingent Claims (Option Pricing) Approach

Equity in a leveraged firm is analogous to a call option on the firm's assets, with a strike price equal to the face value of debt. Even when the asset value is below the debt face value, equity retains positive value because of the possibility of recovery. The Merton model gives:

$$E = V\,N(d_1) - D\,e^{-rT}N(d_2)$$



$$d_1 = \frac{\ln(V/D) + (r + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

where $V$ is the asset value, $D$ the face value of debt, $r$ the risk-free rate, $\sigma$ the asset volatility, $T$ the debt maturity, and $N(\cdot)$ the standard normal cumulative distribution. The risk-neutral probability of default is $N(-d_2)$.

**Example**

Take an illustrative firm with $V = 100$, $D = 120$, $r = 4\%$, $\sigma = 40\%$, and $T = 2$ years (all in $ millions). Then:

- $d_1 \approx 0.102$ and $d_2 \approx -0.464$
- $N(d_1) \approx 0.5406$ and $N(d_2) \approx 0.3214$
- $D\,e^{-rT} = 120 \times e^{-0.08} \approx 110.77$

**Output**

$E \approx 54.06 - 35.60 \approx 18.5$. Debt is worth about $100 - 18.5 = 81.5$, and the risk-neutral default probability is about 67.9%. Book equity is negative at $-20$, yet the equity is worth about $18.5 million because of option value.

The same logic underlies the Option Pricing Method for allocating enterprise value among classes of securities with different priorities and conversion terms. Inputs, especially volatility and time to exit, are judgments and should be tested with sensitivity analysis.

---

### Allocating Enterprise Value: Waterfall and Fulcrum Security

The bridge from enterprise value to claim recoveries is:

$$\text{Equity value} = EV - \text{Debt} - \text{Other senior claims}$$

The **absolute priority rule** (§1129(b)) means a senior class may not receive more than 100% of its claim, and no junior class receives anything until the senior class is paid in full. The class at which value runs out is the fulcrum.

**Example**

Northwind recoveries by scenario ($ millions; claims: secured 20.0, priority 2.0, unsecured 15.0, equity residual):

| Scenario | EV | Secured | Priority | Unsecured | Fulcrum |
| --- | --- | --- | --- | --- | --- |
| A (35%) | 30.0 | 20.0 (100%) | 2.0 (100%) | 8.0 (53.3%) | Unsecured |
| B (40%) | 22.0 | 20.0 (100%) | 2.0 (100%) | 0 | Boundary |
| C (25%) | 13.5 | 13.5 (67.3%) | 0 | 0 | Secured |

Probability-weighted recoveries:

- Secured: $0.35(20) + 0.40(20) + 0.25(13.46) \approx 18.4$, or about 92% of its claim
- Priority: $0.35(2) + 0.40(2) + 0 = 1.5$, or 75%
- Unsecured: $0.35(8.0) = 2.8$, or about 18.7%

At the base-case DCF value of 24.0, the unsecured class would recover only 13.3% (2.0 of 15.0), yet its expected recovery across scenarios is higher at about 18.7%. This shows the option-like payoff of junior claims, and it explains why valuation range and scenario selection are contested.

#### Best-Interests Test

Each impaired class must receive under the plan at least what it would receive in a Chapter 7 liquidation. For Northwind, the secured class receives 20.0 vs. 13.46 in liquidation, and unsecured creditors receive 2.0 vs. 0, so the test is satisfied under the base-case valuation.

#### Stakeholder Incentives

| Stakeholder | Typical Valuation Incentive | Reason |
| --- | --- | --- |
| Junior creditors and equity | Higher enterprise value | Supports being "in the money" and entitled to recovery |
| Senior creditor that is the fulcrum | Often a lower enterprise value in a cramdown fight | Supports excluding juniors from distribution |
| Debtor management | Varies | May favor feasible-looking projections to support a plan and continued employment |
| Purchaser in a Section 363 sale | Lower price | Benefits from low-value findings |
| Trustee or plaintiff in avoidance action | Lower value at the transfer date | Supports proof of insolvency |

[Inference: incentives depend on each party's position relative to the fulcrum and the specific legal remedy sought. Evaluate them case by case.]

---

### Insolvency Testing Mechanics

#### Balance Sheet Test

$$\text{Insolvency amount} = \text{Liabilities} - FV_{\text{assets}}$$

**Example**

At the going-concern fair value of 24.0 against liabilities of 37.0, Northwind is insolvent by 13.0. On a liquidation basis (13.5 vs. 37.0), the deficit is 23.5. The conclusion is the same under both premises, so premise selection is not outcome-determinative here. When assets and liabilities are close, it often is.

Contingent liabilities are generally recognized on a probability-weighted basis. A pending 5.0 claim with a 30% probability of success adds 1.5 to liabilities.

#### Cash Flow Test (Inability to Pay Debts as They Mature)

- Prepare a forward-looking cash flow forecast and compare maturities with available liquidity.
- Test whether the company could have refinanced or raised capital on commercially reasonable terms at the relevant date.
- Consider only what was **known or reasonably foreseeable** at the test date.

#### Capital Adequacy Test (Unreasonably Small Capital)

- Project cash flows under the base case and under reasonable downside scenarios.
- Evaluate whether the company had a sufficient cushion to survive foreseeable adverse developments.
- Examine the historical accuracy of management projections and whether they were reasonable at the time.

---

### Tax Attributes and Special Value Components

| Item | Key Points |
| --- | --- |
| NOL carryforwards and IRC §382 | Annual use after an ownership change is limited to the value of the old loss corporation's equity multiplied by the long-term tax-exempt rate. In bankruptcy, §382(l)(6) allows the equity value to reflect the increase from cancellation of creditor claims, and §382(l)(5) offers an alternative with its own conditions and attribute reductions |
| Cancellation of debt income | Excluded from income in a Title 11 case under §108(a)(1)(A), with attribute reduction under §108(b); the insolvency exclusion applies only to the extent of insolvency, which itself requires an asset valuation |
| Value of NOLs | Value is the present value of the tax savings that can be used given projected taxable income and §382 limits; do not treat nominal NOLs as asset value |
| Key employees and customers | Departure risk and customer concern affect projections; reflect them in cash flows |
| Intangible assets | Brand and customer relationships may be impaired by distress; test with relief-from-royalty or excess-earnings methods under distress-adjusted assumptions |

---

### Costs of Distress and Discounts

- **Direct costs:** legal, advisory, and administrative fees of restructuring or bankruptcy.
- **Indirect costs:** lost customers, tighter vendor terms, employee attrition, foregone investment.

Empirical studies of highly leveraged firms that became distressed (for example, Andrade and Kaplan, 1998) estimated net distress costs on the order of 10% to 23% of pre-distress value. These results are sample-specific [Inference when generalized to other companies]. The costs should be reflected in the cash flows (as lower revenues or higher costs) rather than as an arbitrary discount, to avoid double-counting.

Consider marketability and control carefully. A distressed company's shares may carry a discount for lack of marketability, but creditors may effectively hold control rights (covenants, liens, board seats) that limit the value of nominal control.

---

### Valuation Date, Hindsight, and Evidence

- Value the business using information **known or knowable** at the valuation date. Subsequent events can corroborate or test reasonableness but should not replace contemporaneous judgment.
- Hindsight bias is a major risk. The ultimate bankruptcy filing does not by itself prove insolvency at an earlier date.
- Document the sources: board materials, lender presentations, internal forecasts, bank covenant certificates, and market data at the date.
- Reconcile multiple approaches and explain the weight given to each.

---

### Damages and Other Dispute Settings

- **Lost profits for a financially weak plaintiff:** Defendants argue the plaintiff would have failed anyway. The expert must separate harm caused by the defendant from pre-existing distress by modeling the "but-for" world with realistic assumptions.
- **Loss of business value:** Measure value in the but-for world minus actual value, using consistent premises and dates.
- **Shareholder and marital disputes:** Distress reduces the cash flows available to owners and may mean the business has little or no equity value; apply the standard of value required by the jurisdiction.

---

### Expert Report and Testimony Considerations

- **Admissibility:** Under Federal Rule of Evidence 702 (amended in 2023), the proponent must demonstrate that it is more likely than not that the testimony meets reliability requirements. Methods and data must be defensible and applied reliably.
- **Standards:** Follow applicable professional standards (for example, AICPA VS Section 100, NACVA, ASA, and International Valuation Standards) and state the standard and premise of value clearly.
- **Disclosure:** State assumptions, limiting conditions, reliance on management data, and any divergences from historical financial statements.
- **Sensitivity:** Present ranges and demonstrate which assumptions drive the legal conclusion.

#### Common Errors

| Error | Consequence | Mitigation |
| --- | --- | --- |
| Applying healthy-peer multiples to depressed earnings | Understated or overstated value | Normalize earnings; adjust for risk |
| Double-counting risk (scenarios plus inflated discount rate) | Undervaluation | Model risk in one place only |
| Using promised yield as cost of debt | Overstated WACC | Use expected cost of debt |
| Ignoring working capital catch-up | Overstated cash flows | Model vendor-terms normalization and capex catch-up |
| Using a liquidation premise for a going concern (or vice versa) | Wrong legal test | Document premise selection |
| Treating NOLs as face-value assets | Overstated value | Apply §382 and projected taxable income |
| Hindsight | Challenge to credibility | Use only information known or knowable at the date |
| Stopping at enterprise value | Misses fulcrum and recovery disputes | Complete the waterfall |

---

### Reconciling Indications

Illustrative indications for Northwind ($ millions):

| Method | Indication |
| --- | --- |
| DCF, management case | 24.0 |
| Scenario-weighted | 22.7 |
| Market approach (normalized EBITDA of 3.0 at 6.0x, before adjustment) | 18.0 |
| Net orderly liquidation | 13.5 |

A reasonable concluded range might be about 20 to 23. That range brackets the 22.0 of senior claims, so the fulcrum determination and the final legal outcome depend on supportable assumptions about the turnaround, discount rate, and market evidence.

The following SVG shows how the claim stack compares with the value indications.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 268" width="720" height="268" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">Claim Coverage vs. Value Indications (svg_diagram)</title>
<rect x="0" y="0" width="720" height="268" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Claim Coverage vs. Value Indications (svg_diagram)</text>
<rect x="40" y="120" width="320" height="40" fill="#bcd4f0" stroke="#333333" />
<rect x="360" y="120" width="32" height="40" fill="#f5c98a" stroke="#333333" />
<rect x="392" y="120" width="240" height="40" fill="#d9d9d9" stroke="#333333" />
<rect x="632" y="120" width="48" height="40" fill="#cfe8c9" stroke="#333333" />
<text x="200" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Secured 20.0</text>
<text x="512" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Unsecured 15.0</text>
<text x="656" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Equity</text>
<line x1="256" y1="96" x2="256" y2="160" stroke="#b00020" stroke-width="2" />
<text x="256" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b00020">Net liquidation 13.5</text>
<line x1="403" y1="96" x2="403" y2="160" stroke="#6a1b9a" stroke-width="2" />
<text x="399" y="88" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#6a1b9a">E[EV] 22.7</text>
<line x1="424" y1="96" x2="424" y2="160" stroke="#0a6b2f" stroke-width="2" />
<text x="428" y="88" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#0a6b2f">DCF 24.0</text>
<line x1="40" y1="172" x2="680" y2="172" stroke="#333333" stroke-width="1" />
<line x1="40" y1="172" x2="40" y2="178" stroke="#333333" />
<line x1="200" y1="172" x2="200" y2="178" stroke="#333333" />
<line x1="360" y1="172" x2="360" y2="178" stroke="#333333" />
<line x1="520" y1="172" x2="520" y2="178" stroke="#333333" />
<line x1="680" y1="172" x2="680" y2="178" stroke="#333333" />
<text x="40" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="200" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10</text>
<text x="360" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">20</text>
<text x="520" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">30</text>
<text x="680" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">40</text>
<line x1="376" y1="160" x2="376" y2="204" stroke="#555555" stroke-width="1" />
<text x="376" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Priority 2.0</text>
<text x="360" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cumulative claims and value (USD millions); bands show priority order, lines show value indications</text>
</svg>

---

**Conclusion**

Valuing a distressed business is a structured exercise in deciding which premise of value applies, testing and normalizing unreliable financial data, modeling the bimodal range of outcomes, and allocating value through the priority waterfall. The conclusions drive legal outcomes (solvency, recoveries, plan confirmation, damages), so the valuation must be anchored to the valuation date, supported by contemporaneous evidence, tested with sensitivity analysis, and defensible under cross-examination.

**Related Topics**

- Solvency and fairness opinions in leveraged transactions
- Fraudulent transfer and preference analysis (forensic tracing and recovery)
- Liquidation analyses and Chapter 7 hypotheticals
- Plan of reorganization valuation and cramdown disputes
- Fresh-start accounting under ASC 852
- Section 363 sales and credit bidding
- Distressed debt and claims valuation
- NOL valuation and Section 382 limitations
- Option Pricing Method for equity allocation
- Going-concern assessment under ASC 205-40
- Earnings-quality and financial-statement fraud detection
- Expert witness reliability, Rule 702, and report writing
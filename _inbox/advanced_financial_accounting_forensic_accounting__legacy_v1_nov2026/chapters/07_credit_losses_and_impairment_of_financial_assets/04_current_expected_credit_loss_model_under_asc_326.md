## Current Expected Credit Loss Model under ASC 326


### Overview and Rationale

ASC 326 *Financial Instruments, Credit Losses*, created by ASU 2016-13, replaced the US GAAP **incurred loss** impairment model. That model recognised a credit loss only when it was "probable" that a loss had been incurred. The **Current Expected Credit Loss (CECL)** model, codified mainly in **ASC 326-20**, requires an entity to recognise an allowance for **all expected credit losses over the remaining contractual life** of in-scope financial assets. This applies from the day the asset is recognised and removes the "probable" threshold.

Refresher: an **allowance for credit losses (ACL)** is a valuation account that reduces a financial asset's amortised cost basis to the amount the entity expects to collect. **Amortised cost basis** is the amount at which a financial asset is originated or acquired, adjusted for repayments, fair value hedge accounting adjustments, charge-offs, write-offs, premiums, discounts and accrued interest where applicable.

**Key Points**

- CECL measures **lifetime expected credit losses** on day one for assets at amortised cost. There is no staging and no "significant increase in credit risk" test.
- The estimate must be based on **relevant information about past events, current conditions, and reasonable and supportable forecasts** that affect collectability.
- ASC 326 **does not mandate a specific method**. Discounted cash flow (DCF), loss-rate, roll-rate, probability of default / loss given default (PD/LGD), ageing schedule and vintage methods are all acceptable if they apply the CECL principles.
- Expected credit losses are measured on a **collective (pooled) basis** when assets share similar risk characteristics, and **individually** when they do not.
- The **allowance for available-for-sale (AFS) debt securities** follows a separate model (ASC 326-30) with a **fair value floor** and **reversals** permitted.
- **Purchased credit-deteriorated (PCD)** assets use a **gross-up** approach, and ASU 2025-08 has expanded that approach to **purchased seasoned loans**.
- Estimating the allowance involves significant judgement over forecasts, reversion, qualitative adjustments and pooling. This makes it an important area for forensic scrutiny.

### Standard-setting Timeline and Effective Dates

| Milestone | Content |
| --- | --- |
| ASU 2016-13 (June 2016) | Introduced CECL (ASC 326-20), revised AFS debt security impairment (ASC 326-30), PCD model |
| ASU 2018-19 | Clarified that operating lease receivables are outside ASC 326 |
| ASU 2019-04, 2019-05, 2019-11, 2020-02 | Codification improvements: accrued interest, transfers between classifications, fair value option for existing loans, expected recoveries, collateral maintenance clarifications |
| ASU 2019-10 | Deferred effective dates for smaller reporting companies and non-SEC filers |
| ASU 2022-02 | Eliminated troubled debt restructuring (TDR) recognition and measurement guidance; added disclosures for modifications to borrowers experiencing financial difficulty; added gross write-off disclosures by vintage |
| ASU 2025-05 (July 2025) | Practical expedient for current accounts receivable and current contract assets |
| ASU 2025-08 (November 2025) | Purchased loans: extends gross-up approach to purchased seasoned loans |

**Original effective dates (ASU 2016-13 as amended by ASU 2019-10):** fiscal years beginning after 15 December 2019 for SEC filers other than smaller reporting companies, and after 15 December 2022 for all other entities. Most entities have therefore already adopted CECL.

**Recent developments.** The FASB issued ASU 2025-05 on 30 July 2025, providing a practical expedient for estimating expected credit losses on current accounts receivable and current contract assets arising from Topic 606 transactions. The amendments are effective for annual periods beginning after 15 December 2025, including interim periods within those years. Under the expedient, an entity may assume, when developing its reasonable and supportable forecast, that conditions existing at the balance sheet date stay unchanged for the remaining life of the asset. The ASU also adds an accounting policy election, available to entities other than public business entities that elect the expedient. [Newly Adopted and Pending Accounting Pronouncements +3](https://app.edgar.tools/companies/BOKF/disclosures/new-accounting-standards)

ASU 2025-08 was issued on 12 November 2025. It requires acquired loans that meet specified criteria ("purchased seasoned loans") to use the gross-up approach, so they are recognised at purchase price plus an allowance for expected credit losses. Credit cards are excluded from the guidance. It is effective for fiscal years beginning after 15 December 2026, early adoption is permitted, and PCD accounting is unchanged. Application is prospective to loans acquired on or after the adoption date. The precise scope criteria, the election for non-DCF methods and transition mechanics should be confirmed against the codified text. [Newly Adopted and Pending Accounting Pronouncements +4](https://app.edgar.tools/companies/BOKF/disclosures/new-accounting-standards)

### Scope of ASC 326

| Instrument | Applicable guidance | Notes |
| --- | --- | --- |
| Loans held for investment (HFI) | ASC 326-20 | Core CECL population |
| Held-to-maturity (HTM) debt securities | ASC 326-20 | Pooled by risk characteristics; zero-loss expectation possible for some |
| Trade receivables | ASC 326-20 | ASU 2025-05 practical expedient for current balances |
| Contract assets (ASC 606) | ASC 326-20 | Same measurement principles as receivables |
| Net investment in leases (lessor, sales-type and direct financing) | ASC 326-20 | Allowance on lessor's net investment |
| Off-balance-sheet credit exposures (unfunded loan commitments, standby letters of credit, financial guarantees) not accounted for as insurance or derivatives | ASC 326-20 | Liability, not contra-asset; excludes unconditionally cancellable commitments |
| Reinsurance recoverables | ASC 326-20 | In scope |
| Available-for-sale debt securities | ASC 326-30 | Separate model; fair value floor |
| Loans and debt securities at fair value through net income | Out of scope | Credit risk reflected in fair value |
| Loans held for sale | Out of scope | Lower of cost or fair value |
| Equity securities | Out of scope | Not debt instruments |
| Operating lease receivables (lessor) | Out of scope of ASC 326 | Governed by ASC 842 |
| Related-party loans | In scope | Often individually evaluated |
| Receivables from repurchase agreements, securities lending | In scope but collateral maintenance practical expedient may apply | See below |
| Policy loan receivables of insurers | Out of scope | Specific exclusion |

```mermaid
flowchart TD
    A["Financial asset or exposure"] --> B{"Measured at fair value through net income or held for sale?"}
    B -- "Yes" --> X["Out of scope of ASC 326"]
    B -- "No" --> C{"AFS debt security?"}
    C -- "Yes" --> D["ASC 326-30: allowance limited by fair value floor, credit loss through allowance, remainder in OCI"]
    C -- "No" --> E{"Amortized cost asset, HTM security, lease net investment, or off-balance-sheet exposure?"}
    E -- "No" --> X
    E -- "Yes" --> F{"Purchased with credit deterioration or purchased seasoned loan?"}
    F -- "Yes" --> G["Gross-up: initial allowance added to purchase price, no day-one expense"]
    F -- "No" --> H["Lifetime ECL recognized on day one through credit loss expense"]
    G --> I{"Similar risk characteristics?"}
    H --> I
    I -- "Yes" --> J["Collective (pooled) measurement"]
    I -- "No" --> K["Individual measurement, including collateral-dependent assets"]
```

### Core Measurement Principles

#### Information Set

ASC 326-20-30-9 requires the estimate to be based on:

1. **Relevant information about past events**, including historical credit loss experience on similar assets
2. **Current conditions**, including borrower, portfolio and economic conditions at the reporting date
3. **Reasonable and supportable forecasts** that affect the expected collectability of the remaining cash flows

An entity must not rely solely on past events. Historical data is the starting point and is adjusted for differences between the conditions in the historical data period and conditions at the reporting date. Adjustments may relate to underwriting standards, portfolio mix, delinquency levels, collateral values, unemployment, interest rates and similar drivers.

#### Reflecting the Risk of Loss

The estimate must reflect the **risk of loss even when that risk is remote**, so an entity must not assume a zero loss without a basis. The standard permits a zero-loss expectation only where historical and forecast information supports it, as for some US Treasury securities and certain highly rated, collateral-protected exposures. No discrete requirement exists to use multiple probability-weighted macroeconomic scenarios, although many large institutions use them. [Inference] Entities with non-linear loss sensitivity to macroeconomic variables are less likely to meet the CECL objective with a single point forecast.

#### Lifetime Horizon: Contractual Term

ASC 326-20-30-6 measures expected losses over the **contractual term** of the asset, adjusted for **expected prepayments**. Key rules:

- Expected extensions, renewals and modifications are generally **not** included, except for extension or renewal options in the contract terms that the entity cannot unconditionally cancel.
- **Revolving exposures** such as credit cards are an exception: the entity does not have to limit the horizon to the period over which it can cancel the commitment, because ASC 326-20 requires the entity to estimate the life of the existing balance.
- Following ASU 2022-02, TDR-specific recognition and measurement guidance has been eliminated, and modifications to borrowers experiencing financial difficulty are handled through ordinary allowance measurement plus new disclosures.

#### Reasonable and Supportable Forecast Period and Reversion

The forecast period is the horizon over which the entity can make reasonable and supportable forecasts. Beyond it, the entity **reverts to historical loss information** on a rational and systematic basis. The standard does not prescribe a forecast period length or a reversion method. Common choices include:

| Reversion method | Description |
| --- | --- |
| Immediate | Revert directly to the historical average after the forecast period |
| Straight-line | Move linearly from the forecast-end loss rate to the historical average over a defined reversion period |
| Mean-reverting model | Use a statistical model whose macroeconomic inputs revert to long-run values |

The reasonable and supportable period, reversion period and reversion method should be disclosed and applied consistently. Changes require justification and are changes in estimate.

#### Pooling and Individual Evaluation

ASC 326-20-30-2 requires assets with **similar risk characteristics** to be evaluated on a collective basis. Candidate characteristics include internal or external credit score or rating, risk rating or classification, financial asset type, collateral type, size, effective interest rate, term, geographic location, industry of the borrower, vintage and historical or expected credit loss patterns.

An asset that does not share risk characteristics with others is evaluated **individually**. An asset evaluated individually that does not have a loss is not then included in a pool, because it was individually assessed and no longer shares characteristics with the pool. If an asset's risk characteristics change, it moves between pools or to individual evaluation.

#### Accrued Interest

Accrued interest receivable is part of amortised cost. ASC 326 allows policy elections, including:

- Excluding accrued interest from the amortised cost basis used for the allowance and certain disclosures
- Not measuring an allowance on accrued interest when the entity writes it off in a timely manner by reversing interest income, recognising credit loss expense, or both

The entity must disclose the policy and the period in which it writes off accrued interest.

### Methods for Estimating Expected Credit Losses

ASC 326-20-30-3 does not mandate a method. The entity chooses an approach, or a combination, appropriate to the portfolio.

| Method | Summary | Typical use |
| --- | --- | --- |
| Discounted cash flow (DCF) | Allowance = amortised cost − PV of expected cash flows at effective interest rate | Commercial loans, individually assessed loans, HTM securities |
| Loss-rate (cumulative or annual) | Historical net charge-off rate applied to current balances, adjusted | Consumer, small business, trade receivables |
| Weighted-average remaining maturity (WARM) | Annual loss rate multiplied by the weighted-average remaining life | Commercial and consumer pools, smaller institutions |
| Roll-rate | Uses delinquency migration to estimate probability of reaching charge-off | Consumer lending, card portfolios, receivables |
| PD/LGD (probability of default × loss given default × exposure at default) | Statistical estimate per exposure or segment | Commercial lending, larger institutions |
| Vintage (cohort) analysis | Cumulative loss curves by origination year, projected forward | Auto, mortgage, installment loans |
| Ageing schedule | Loss rates by past-due bucket | Trade receivables, contract assets |

**Discounted cash flow.** The allowance is the difference between amortised cost and the present value of expected future cash flows, discounted at the asset's **effective interest rate (EIR)**. For variable-rate assets, the entity may project interest rates or use the current rate without projection, but must be consistent.

$$ACL = AC - \sum_{t=1}^{T}\frac{E[CF_t]}{(1+EIR)^{t}}$$

where $AC$ is amortised cost and $E[CF_t]$ is the expected cash flow in period $t$ after credit losses.

**Non-DCF methods** do not require explicit discounting. Entities must still ensure that the lifetime horizon, expected prepayments and the forecast and reversion approach are properly reflected.

**PD/LGD.**

$$ECL = \sum_{t=1}^{T} mPD_t \times LGD_t \times EAD_t$$

where $mPD_t$ is the marginal probability of default in period $t$, $LGD_t$ is loss given default and $EAD_t$ is exposure at default (with optional discounting).

**Loss-rate (annual) and WARM.**

$$ACL_{pool} = Balance \times \left(AnnualLossRate \times WARM\right) \pm Adjustments$$

**Roll-rate.** The loss rate for a bucket is the product of successive roll rates to charge-off times the loss severity.

$$LossRate_{b} = \left(\prod_{i=b}^{n-1} r_{i \to i+1}\right) \times Severity$$

**Vintage (cumulative loss).** For a vintage at age $a$ with historical cumulative loss curve $CL(a)$ and ultimate loss $CL(T)$:

$$ECL_{vintage} = OriginalBalance \times \left[CL(T) - CL(a)\right] \times (1 + ForecastAdj)$$

**Allowance roll-forward.**

$$ACL_{closing} = ACL_{opening} + Provision - ChargeOffs + Recoveries$$



$$Provision = ACL_{closing} - ACL_{opening} + ChargeOffs - Recoveries$$

```mermaid
flowchart LR
    A["Historical loss experience on similar assets"] --> B["Adjust for current conditions and portfolio differences"]
    B --> C["Reasonable and supportable forecast period"]
    C --> D["Reversion to historical information"]
    D --> E["Lifetime expected credit loss over contractual term adjusted for prepayments"]
    E --> F["Qualitative adjustments for items not captured by the model"]
    F --> G["Allowance for credit losses and credit loss expense"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" role="img" aria-label="CECL estimation horizon">
<title>CECL Estimation Horizon (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">CECL Estimation Horizon (svg_diagram)</text>
<rect x="30" y="60" width="200" height="90" rx="8" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="130" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Reasonable and supportable</text>
<text x="130" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">forecast period</text>
<text x="130" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Loss rates reflect forecasts</text>
<rect x="290" y="60" width="200" height="90" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="390" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Reversion period</text>
<text x="390" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Immediate or straight-line</text>
<text x="390" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">move to historical average</text>
<rect x="550" y="60" width="200" height="90" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="650" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Remaining contractual term</text>
<text x="650" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Historical average loss</text>
<text x="650" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">information applies</text>
<line x1="230" y1="105" x2="288" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrCecl)" />
<line x1="490" y1="105" x2="548" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arrCecl)" />
<text x="390" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lifetime loss = forecast-period loss + reversion-period loss + remaining-term loss</text>
<text x="390" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Period lengths and reversion method are judgements that must be supported and disclosed</text>
</svg>

### Qualitative Adjustments (Q-factors)

Model output usually requires adjustments for factors that are not captured in historical data or model inputs. These are commonly called **qualitative factors** or **Q-factors**. Examples drawn from supervisory guidance include:

- Changes in lending policies, underwriting standards and collection practices
- Changes in the nature and volume of the portfolio, and in the experience and depth of lending staff
- Changes in the volume and severity of past-due, nonaccrual and classified exposures
- Quality of the loan review system
- Changes in the value of underlying collateral
- Concentrations of credit
- Changes in the national or local economy or industry conditions not captured by the forecast
- External factors such as regulatory, legal or technological change

Q-factors must be **documented, supported by data where possible, applied consistently, and reconciled to model limitations**. They must not duplicate adjustments already in the forecast. [Inference] Large or growing Q-factor components relative to the quantitative model are often a red flag for model weakness or for use as a plug.

### Individually Assessed Assets and Collateral-dependent Exposures

An asset is **collateral-dependent** when the borrower is experiencing financial difficulty and repayment is expected to be provided **substantially through the operation or sale of the collateral**. For these, the entity measures expected credit loss using the **fair value of collateral**:

- If repayment is expected through **sale** of the collateral, fair value is reduced by **estimated costs to sell**.
- If repayment is expected through **operation** of the collateral, costs to sell are not deducted.
- The entity may adjust fair value for the time value of money in certain cases, and the allowance is limited to the amount by which amortised cost exceeds the (net) collateral value where only the shortfall is expected as a loss.

**Collateral maintenance provision practical expedient** (ASC 326-20-35-6). For financial assets where the borrower is required to continually adjust the collateral securing the asset, and the borrower is expected to continue to replenish collateral, the entity may measure expected credit loss as the difference between the collateral fair value at the reporting date and the amortised cost. Where fair value exceeds amortised cost and replenishment is expected, the expected loss is zero. This commonly applies to repurchase agreements, securities lending and margin loans.

### Off-balance-sheet Credit Exposures

For unfunded loan commitments, standby letters of credit and similar exposures that the entity cannot unconditionally cancel, the entity estimates expected credit losses over the **contractual period of exposure**, taking into account the likelihood that funding will occur. The result is recorded as a **liability** (commonly within other liabilities), not as a deduction from an asset. Changes in the liability are recognised through **credit loss expense**.

Unconditionally cancellable commitments are outside the allowance requirement. Credit risk on exposures that are accounted for as derivatives, or as insurance contracts, remains outside ASC 326-20.

### Available-for-sale Debt Securities (ASC 326-30)

AFS debt securities remain measured at fair value, with unrealised gains and losses in other comprehensive income (OCI). CECL differs from the HTM and loan model as follows:

| Feature | AFS (ASC 326-30) | Amortised cost (ASC 326-20) |
| --- | --- | --- |
| Trigger | Only when fair value is below amortised cost | Always, from day one |
| Measurement | Credit loss component only, estimated using the present value of expected cash flows at the effective interest rate | Lifetime expected credit loss |
| Floor | Allowance limited to amortised cost less fair value (**fair value floor**) | No floor |
| Pooling | Individual security assessment (no pooling) | Pooling by similar risk characteristics |
| Reversal | Allowance can be reversed through credit loss expense, as credit improves, up to previously recognised credit loss | Reversal through credit loss expense |
| Intent / ability to sell | If the entity intends to sell, or more likely than not will be required to sell, before recovery, write down to fair value through earnings (no allowance) | Not applicable |
| Non-credit decline | Remains in OCI | Not applicable |

**Assessment sequence.** (1) If fair value is below amortised cost, determine whether the entity intends to sell or will more likely than not be required to sell. If so, write the security down to fair value through earnings. (2) Otherwise, assess whether the decline is due to credit or non-credit factors, using qualitative indicators (adverse conditions affecting the issuer or industry, rating changes, payment structure, failure to make scheduled payments, and similar). (3) If a credit loss exists, measure it using discounted expected cash flows, subject to the fair value floor.

### Purchased Credit-deteriorated Assets and Purchased Seasoned Loans

#### PCD Gross-up

For **purchased financial assets with credit deterioration (PCD)**, the entity records an initial allowance at acquisition for expected credit losses, and that allowance is **added to the purchase price** to determine the amortised cost basis. No credit loss expense is recognised on day one. The difference between the amortised cost basis and the par (contractual) amount is the **non-credit discount or premium**, which is accreted or amortised into interest income. Subsequent changes in the allowance are recognised through credit loss expense.

A PCD asset is one acquired with more-than-insignificant deterioration in credit quality since origination, based on the entity's assessment.

#### Expansion to Purchased Seasoned Loans

As described above, ASU 2025-08 extends the gross-up approach to a broader population labelled purchased seasoned loans. The scope criteria, exclusions and the policy election related to subsequent measurement for entities that use non-DCF methods should be applied from the codified text.

### Charge-offs, Write-offs and Recoveries

- Amounts are **written off** against the allowance when the entity determines they are **uncollectible**, with expected recoveries considered in the allowance but not exceeding the amounts previously written off.
- **Recoveries** are recorded as credits to the allowance up to the amount previously written off, and cash recoveries beyond that are recognised in income as appropriate.
- The entity must disclose its write-off policy and, under ASU 2022-02, **gross write-offs by origination year** for term loans.

### Modifications to Borrowers Experiencing Financial Difficulty

ASU 2022-02 removed the TDR accounting model, so the entity applies the general **loan modification** guidance (ASC 310-20) to decide whether a modification is a new loan or a continuation of an existing loan. Credit risk is captured through the allowance. The ASU requires disclosures about modifications in the form of principal forgiveness, interest rate reductions, other-than-insignificant payment delays and term extensions (or combinations) made to borrowers experiencing financial difficulty, including the effect on financial performance and subsequent defaults.

### Trade Receivables, Contract Assets and Leases

ASC 326-20 applies to trade receivables, contract assets and lessors' net investments in leases. Trade receivables are typically assessed on a **collective basis** using an **ageing schedule** or loss-rate approach. Contract assets use the same principles. A provision matrix is an accepted approach, but unadjusted historical rates are insufficient because the standard requires current-condition and forward-looking adjustment.

**ASU 2025-05** (effective for annual periods beginning after 15 December 2025) lets entities use a practical expedient for **current** receivables and contract assets from ASC 606 transactions that holds conditions at the balance sheet date constant in the forecast. For entities that are not public business entities, an additional accounting policy election is available for subsequent cash collection information. Entities electing the expedient must disclose that fact, and application is prospective.

### Transition (Historical)

| Item | Treatment on adoption |
| --- | --- |
| Loans and HTM securities | **Modified retrospective** approach: cumulative-effect adjustment to opening retained earnings for the difference between the incurred-loss allowance and the CECL allowance |
| PCD assets (previously POCI) | Prospective gross-up of existing PCI assets without reassessing the pool |
| AFS debt securities | **Prospective** application, with previously recognised other-than-temporary impairment amounts adjusted |
| Regulatory capital (US banking organisations) | Optional phase-in of the day-one capital effect over three years; a separate temporary election also existed in 2020 |

### Presentation and Disclosure

**Presentation.**

- The allowance is a **contra-asset** on the balance sheet for assets at amortised cost, with the carrying value shown net.
- Credit loss expense (provision) is presented in profit or loss, and the liability for off-balance-sheet exposures is presented separately within liabilities.
- Allowance for AFS debt securities is presented as a contra-asset, and the AFS security remains at fair value on the balance sheet, net of the allowance.

**Principal disclosures (ASC 326-20-50).**

| Disclosure | Content |
| --- | --- |
| Credit quality indicators | By class of financing receivable, and for term loans by **year of origination** (up to five annual vintages plus prior) |
| Gross write-offs by vintage | Required for term financing receivables (ASU 2022-02) |
| Allowance roll-forward | By portfolio segment: beginning balance, credit loss expense, write-offs, recoveries, other adjustments, ending balance |
| Past-due and nonaccrual status | Ageing, nonaccrual balances and interest income recognised on nonaccrual |
| Collateral-dependent assets | Type of collateral and significant changes in collateral |
| Significant judgements | Factors that influenced management's estimate: past events, current conditions and forecasts, changes in methodology and reasons |
| Reasonable and supportable forecast period, reversion method | Disclosure of the periods and methods used |
| Accounting policies | Write-off policy, accrued interest policy, nonaccrual policy, pooling methodology |
| Modifications | Types of modifications to borrowers experiencing financial difficulty |
| Purchases of PCD assets | Reconciliation of purchase price to par value |

Disclosure relief exists for some smaller entities, and exact requirements should be confirmed in the codification.

### Worked Examples

#### Example 1: WARM-style Loss-rate Method with Qualitative Adjustment

**Example**

A bank has a commercial loan pool with an amortised cost of $50,000,000.

- Historical average annual net charge-off rate: 0.60%
- Weighted-average remaining maturity (WARM): 2.5 years
- Adjustment for the reasonable and supportable forecast: +0.20 percentage points on the lifetime rate
- Qualitative adjustment (loosened underwriting in prior two years): +0.10 percentage points
- Opening allowance: $780,000; charge-offs: $150,000; recoveries: $20,000

$$BaseRate = 0.60\% \times 2.5 = 1.50\%$$



$$AdjustedRate = 1.50\% + 0.20\% + 0.10\% = 1.80\%$$



$$ACL_{closing} = 50{,}000{,}000 \times 1.80\% = 900{,}000$$



$$Provision = 900{,}000 - 780{,}000 + 150{,}000 - 20{,}000 = 250{,}000$$

**Output**

| Item | Amount |
| --- | --- |
| Opening allowance | $780,000 |
| Provision (credit loss expense) | $250,000 |
| Charge-offs | ($150,000) |
| Recoveries | $20,000 |
| Closing allowance | $900,000 |

Journal entry: Dr Credit loss expense $250,000 / Cr Allowance for credit losses $250,000.

#### Example 2: Discounted Cash Flow Method

**Example**

A three-year bullet loan with amortised cost of $1,000,000 pays a 6\% annual coupon, and the EIR is 6\%. Expected principal shortfalls (marginal PD × LGD × principal) are $8,000 in year 1, $12,000 in year 2 and $16,000 in year 3, each assumed to arise at year end. Interest shortfalls are ignored for simplicity.

| Year | Expected shortfall | Discount factor at 6% | Present value |
| --- | --- | --- | --- |
| 1 | $8,000 | 0.943396 | $7,547.17 |
| 2 | $12,000 | 0.889996 | $10,679.95 |
| 3 | $16,000 | 0.839619 | $13,433.91 |
| **Total** |  |  | **$31,661.03** |

**Output**

Because the EIR equals the coupon, the PV of contractual cash flows equals amortised cost of $1,000,000. The PV of expected cash flows is $968,338.97, so the allowance is $31,661.03. Journal entry on day one: Dr Credit loss expense $31,661.03 / Cr Allowance $31,661.03. This reflects the CECL day-one lifetime charge, in contrast with the incurred-loss model.

#### Example 3: Ageing Schedule with Qualitative Adjustment (Trade Receivables)

**Example**

| Days past due | Gross receivables | Loss rate | Expected loss |
| --- | --- | --- | --- |
| Current | $2,400,000 | 0.40\% | $9,600 |
| 1–30 | $600,000 | 1.50\% | $9,000 |
| 31–60 | $300,000 | 5.00\% | $15,000 |
| 61–90 | $150,000 | 12.00\% | $18,000 |
| Over 90 | $100,000 | 35.00\% | $35,000 |
| **Total** | **$3,550,000** | 2.44\% (average) | **$86,600** |

A qualitative adjustment of +10% of the modelled amount is applied for deteriorating customer payment behaviour in one region.

$$ACL = 86{,}600 \times 1.10 = 95{,}260$$

**Output**

The closing allowance is $95,260. The qualitative adjustment of $8,660 must be documented and supported.

#### Example 4: Vintage Analysis

**Example**

A vintage of three-year auto loans has an original balance of $10,000,000 and is at age 1 year. Historical cumulative loss curves (as a percentage of original balance) are:

| Age | Cumulative loss |
| --- | --- |
| 1 year | 0.50% |
| 2 years | 1.40% |
| 3 years (ultimate) | 2.00% |

Actual losses to date match the historical curve at age 1. The forecast implies losses 10% higher than history.

$$RemainingLossRate = 2.00\% - 0.50\% = 1.50\%$$



$$ECL = 10{,}000{,}000 \times 1.50\% \times 1.10 = 165{,}000$$

**Output**

The vintage's allowance is $165,000. An entity aggregates results across vintages to determine the pool allowance.

#### Example 5: PD/LGD with Multiple Scenarios

**Example**

A pool has exposure of $20,000,000 and a remaining life of two years. Discounting is ignored for simplicity.

| Scenario | Weight | Lifetime PD | LGD | Loss rate | Expected loss |
| --- | --- | --- | --- | --- | --- |
| Upside | 10% | 2.0% | 40% | 0.80% | $160,000 |
| Base | 60% | 3.0% | 45% | 1.35% | $270,000 |
| Downside | 30% | 5.0% | 50% | 2.50% | $500,000 |

$$ECL_{weighted} = 0.10(160{,}000) + 0.60(270{,}000) + 0.30(500{,}000) = 16{,}000 + 162{,}000 + 150{,}000 = 328{,}000$$

**Output**

The probability-weighted allowance is $328,000 versus the base case of $270,000. The $58,000 difference reflects the non-linear, downside-skewed loss distribution. Scenario weights should be supported and kept consistent with the entity's forecasting governance.

#### Example 6: Collateral-dependent Loan

**Example**

A borrower is in financial difficulty, and repayment of a $1,200,000 loan is expected substantially through sale of the collateral, which has a fair value of $1,000,000. Estimated costs to sell are 8%.

$$NetCollateral = 1{,}000{,}000 \times (1 - 0.08) = 920{,}000$$



$$ACL = 1{,}200{,}000 - 920{,}000 = 280{,}000$$

**Output**

The allowance is $280,000. If repayment were expected through operation of the collateral instead, costs to sell would not be deducted and the allowance would be $200,000.

#### Example 7: AFS Debt Security with Credit Loss

**Example**

An AFS debt security has an amortised cost of $5,000,000 and a fair value of $4,300,000. Management does not intend to sell and is not more likely than not required to sell. The issuer's credit has deteriorated, and the present value of expected cash flows, discounted at the security's effective yield, is $4,650,000.

| Step | Calculation | Amount |
| --- | --- | --- |
| Credit loss (amortised cost − PV of expected cash flows) | $5,000,000 − $4,650,000 | $350,000 |
| Fair value floor (amortised cost − fair value) | $5,000,000 − $4,300,000 | $700,000 |
| Allowance (lesser of the two) |  | $350,000 |
| Non-credit decline recognised in OCI | $700,000 − $350,000 | $350,000 |

**Output**

Journal entries: Dr Credit loss expense $350,000 / Cr Allowance for credit losses on AFS securities $350,000; and Dr Other comprehensive income (unrealised loss) $350,000 / Cr Securities AFS (fair value adjustment) $350,000. If the security recovers, the allowance may be reversed through credit loss expense up to the amount previously recorded.

#### Example 8: PCD Gross-up versus Non-PCD Purchase

**Example**

An entity acquires a loan portfolio with a par (contractual) amount of $10,000,000 for $8,600,000. The initial expected credit loss is $900,000.

| Item | PCD (gross-up) | Non-PCD |
| --- | --- | --- |
| Purchase price | $8,600,000 | $8,600,000 |
| Initial allowance added to cost | $900,000 | None |
| Amortised cost at acquisition | $9,500,000 | $8,600,000 |
| Discount to par | $500,000 (non-credit) | $1,400,000 |
| Allowance recognised | $900,000 (balance sheet only) | $900,000 |
| Day-one credit loss expense | $0 | $900,000 |

**Output**

Under gross-up accounting the $900,000 allowance is established by adjusting the amortised cost basis, with no income statement charge. For a non-PCD purchase the $900,000 allowance is established through credit loss expense on day one. The scope of the gross-up approach has been expanded by ASU 2025-08 for purchased seasoned loans.

#### Example 9: Unfunded Commitment

**Example**

A $5,000,000 revolving line has no drawn balance and is not unconditionally cancellable. Expected funding is 60% of the line, and the lifetime loss rate on funded amounts is 1.8%.

$$ExpectedFunded = 5{,}000{,}000 \times 0.60 = 3{,}000{,}000$$



$$Liability = 3{,}000{,}000 \times 1.8\% = 54{,}000$$

**Output**

Journal entry: Dr Credit loss expense $54,000 / Cr Liability for credit losses on off-balance-sheet exposures $54,000.

### Comparison with IFRS 9

| Dimension | ASC 326 (CECL) | IFRS 9 ECL |
| --- | --- | --- |
| Staging | None; lifetime losses from day one | Three stages; 12-month ECL for Stage 1 |
| Initial allowance | Lifetime expected loss | 12-month expected loss for performing assets |
| Discounting | Not required; DCF is one permitted method | Required at original EIR |
| Probability threshold | None (no "probable" threshold) | None |
| Scenario weighting | Not explicitly required | Unbiased, probability-weighted amount required |
| Forecast and reversion | Reasonable and supportable forecast then reversion to history | Reasonable and supportable information; no mandated reversion |
| AFS or FVOCI debt | Allowance only, with fair value floor, reversals allowed | FVOCI with ECL allowance, no fair value floor |
| Purchased impaired assets | PCD gross-up (and purchased seasoned loans) | POCI: credit-adjusted EIR |
| Trade receivables | Collective ageing method, ASU 2025-05 expedient | Simplified approach (lifetime ECL), provision matrix |
| Interest on impaired assets | Nonaccrual policies and cash or cost-recovery methods | Stage 3 interest on net carrying amount |
| Day-one P&L (originated loans) | Larger, because of lifetime allowance | Smaller, because of 12-month allowance |

### Forensic Accounting Considerations

CECL moves the allowance from a lagging estimate to a forward-looking one, with more discretion in forecasts, reversion, qualitative factors and pooling. The allowance is often one of the largest estimates in a lender's balance sheet and can materially affect earnings and regulatory capital. [Inference] Greater discretion creates both greater risk of unintentional bias and greater opportunity for earnings management.

#### Typical Manipulation Schemes

| Scheme | Mechanism | Red flags |
| --- | --- | --- |
| Cookie-jar reserve | Over-reserving in strong earnings periods, releasing in weak periods | Reserve builds with stable credit quality, releases timed with earnings shortfalls |
| Big bath at adoption or downturn | Excessive day-one or crisis-period reserve to depress the base | Large increase without matching credit deterioration, followed by sustained releases |
| Optimistic forecast selection | Using favourable macro forecasts or short forecast periods | Forecast materially more optimistic than consensus or supervisory scenarios |
| Reversion manipulation | Shortening reversion or switching from straight-line to immediate reversion to a benign average | Changes in reversion method or period near reporting dates without justification |
| Historical window selection | Choosing a loss history that omits stress periods | Look-back window changes; historical loss rates well below actual recent charge-offs |
| Q-factor plug | Large unsupported qualitative adjustments to hit a target reserve | Q-factors grow as a share of the total allowance with no documented data support |
| Pool re-segmentation | Moving weak loans into pools with low loss rates | Frequent pool definition changes; weak credits migrating into stronger pools |
| Delayed charge-offs | Retaining uncollectible balances at amortised cost | Charge-offs fall below peers while nonaccrual or past-due balances rise |
| Modification masking | Extending terms or capitalising arrears to hold loans in performing status | Surge in modifications, interest capitalisation, "extend and pretend" patterns |
| Collateral valuation inflation | Stale or inflated appraisals in collateral-dependent measurement | Valuations dated, prepared by related or unqualified appraisers, unchanged during market decline |
| Zero-loss assertions | Claiming no expected loss on exposures that do not meet the standard's conditions | Large exposures with no allowance and no documented basis |
| Misuse of practical expedients | Applying collateral maintenance expedient or ASU 2025-05 expedient outside conditions | Expedient applied to balances that are not current, or with weak collateral replenishment evidence |

#### Forensic Analytical Procedures

1. **Coverage ratios.** Track and benchmark against peers and history.

$$ACLRatio = \frac{ACL}{GrossLoans_{HFI}}$$



$$NPLCoverage = \frac{ACL}{NonaccrualLoans}$$



$$ProvisionToNCO = \frac{CreditLossExpense}{NetChargeOffs}$$



$$NCORate = \frac{ChargeOffs - Recoveries}{AverageGrossLoans}$$

2. **Reserve build analysis.** Compare reserve build (provision minus net charge-offs) with changes in nonaccrual loans, past dues and risk-rating migration.
3. **Back-testing.** Compare prior-period expected losses with realised losses by pool, vintage and horizon. Persistent bias in one direction is a signal of model weakness or management bias.
4. **Forecast reasonableness testing.** Compare the macroeconomic scenarios and weights used against independent consensus and supervisory scenarios, and test whether forecast changes between periods are consistent with the entity's own commentary.
5. **Reversion and look-back sensitivity.** Rerun the allowance under alternative reversion methods, forecast periods and loss-history windows and assess the range.
6. **Q-factor review.** Quantify each qualitative adjustment as a share of the allowance, test supporting evidence and test for double counting with model forecasts.
7. **Pool integrity testing.** Reconcile loan-level data to pool assignments, test for migration of loans between pools, and examine risk-rating changes near period end.
8. **Risk rating and nonaccrual testing.** Re-perform risk ratings on a sample of large exposures and test consistency with credit files, covenants and borrower financial statements.
9. **Collateral-dependent testing.** Obtain independent appraisals for a sample of collateral-dependent loans and test valuation dates, assumptions and cost-to-sell estimates.
10. **Modification review.** Analyse modified loans for term extensions, capitalised interest, payment delays and subsequent default rates.
11. **Data integrity.** Reconcile model input data to the general ledger and loan subledger and test delinquency fields, origination dates and balance fields for manipulation.
12. **Journal entry testing.** Examine manual entries to the allowance and credit loss expense near period end, particularly top-side adjustments.
13. **Benford's Law screening.** Apply first-digit tests to loan balances, collateral values and charge-offs to highlight anomalous populations.

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1, 2, \ldots, 9\}$$

14. **Governance review.** Review model validation reports, committee minutes, and the audit trail for changes to methodology, Q-factors and scenario weights.

Indicator behaviour varies by institution, portfolio composition and the economic cycle. These procedures produce screening signals that require corroboration and do not by themselves prove misstatement.

### Governance, Validation and Documentation

| Component | Expected content |
| --- | --- |
| Policy | Documented methodology by portfolio segment: pooling, loss-driver selection, forecast period, reversion, Q-factors, collateral treatment, write-off and accrued interest policy |
| Model risk management | Independent validation of models, including conceptual soundness, data quality, performance testing and ongoing monitoring |
| Forecast governance | Defined process for selecting scenarios and weights, with approval by an appropriate committee |
| Controls over data | Reconciliation of loan-level data to the ledger, change logs on risk ratings and customer data |
| Back-testing and sensitivity | Regular comparison of expected and realised losses, plus sensitivity of the allowance to key assumptions |
| Change control | Changes in methodology and assumptions treated as changes in estimate, with impact analysis and disclosure |
| Audit and oversight | Audit committee visibility on significant judgements, with assurance from internal audit and external audit |

### Common Pitfalls

- Treating CECL as a "life of loan" charge that ignores prepayments, which overstates the allowance.
- Failing to adjust historical loss rates for current conditions and forecasts.
- Using a forecast period or reversion method without documented support.
- Assuming zero loss on assets for which the standard does not support a zero-loss expectation.
- Pooling assets with dissimilar risk characteristics, which can hide high-risk exposures.
- Double counting adjustments in both model forecasts and Q-factors.
- Applying the collateral maintenance expedient without evidence of ongoing collateral replenishment.
- Netting the allowance for AFS debt securities against more than the fair value floor permits.
- Applying the AFS write-down model when the entity intends to sell the security.
- Overlooking the off-balance-sheet liability for unfunded commitments.
- Treating accrued interest inconsistently between measurement, write-off and disclosure.
- Ignoring the vintage and gross write-off disclosure requirements.
- Treating operating lease receivables as in scope of ASC 326.
- Applying a practical expedient (for example ASU 2025-05) to balances that do not meet its conditions.

**Conclusion**

CECL under ASC 326 changes the timing and basis of credit loss recognition by requiring a lifetime expected loss estimate on day one, informed by past events, current conditions and reasonable and supportable forecasts. It remains method-agnostic, which gives preparers flexibility and also leaves substantial room for judgement. The model's reliability depends on the quality of data, pooling, forecasting, reversion and qualitative adjustments, and on governance around each. Because the allowance is large relative to earnings at many lenders, and highly sensitive to unobservable judgements, it is a prominent area of both audit and forensic attention. Recent updates (ASU 2025-05 and ASU 2025-08) refine the treatment of current receivables and purchased seasoned loans, and the codification text should be consulted for precise application.

**Related Topics**

- IFRS 9 expected credit loss model and three stage approach
- Loss-rate, roll-rate, vintage and PD/LGD model development and validation
- Reasonable and supportable forecasts, reversion and macroeconomic scenario governance
- Qualitative factor frameworks and management overlays
- Purchased credit-deteriorated assets and purchased seasoned loans
- AFS and HTM debt security impairment under ASC 326-30 and ASC 326-20
- Loan modifications to borrowers experiencing financial difficulty (ASU 2022-02)
- Collateral-dependent loans and appraisal review
- Trade receivables, contract assets and ASU 2025-05 practical expedient
- Regulatory capital and CECL transition
- Earnings management through loan loss provisioning
- Audit of accounting estimates (AS 2501 and AU-C 540) applied to the allowance for credit losses
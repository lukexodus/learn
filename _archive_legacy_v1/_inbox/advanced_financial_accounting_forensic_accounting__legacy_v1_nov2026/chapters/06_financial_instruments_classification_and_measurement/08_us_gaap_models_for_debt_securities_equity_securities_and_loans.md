## US GAAP Models for Debt Securities, Equity Securities, and Loans


### Overview

US GAAP has no single measurement model for financial assets. The model depends on the asset's legal form (security or loan), its contractual cash flows (debt or equity), and management's intent (trade, hold to maturity, or hold for investment or sale). Credit impairment is handled by a separate framework, the **Current Expected Credit Loss (CECL)** model in ASC 326. In this curriculum, "amortized cost" means the amount at which a financial asset is originally recorded, adjusted for principal repayments, premium or discount amortization using the effective interest method, deferred fees and costs, and write-offs.

| Asset | Primary Topic | Measurement |
| --- | --- | --- |
| Debt securities, trading | ASC 320 | Fair value through net income |
| Debt securities, available-for-sale (AFS) | ASC 320, ASC 326-30 | Fair value; non-credit changes in OCI; credit losses through an allowance |
| Debt securities, held-to-maturity (HTM) | ASC 320, ASC 326-20 | Amortized cost less allowance for credit losses |
| Equity securities with readily determinable fair value | ASC 321 | Fair value through net income |
| Equity securities without readily determinable fair value | ASC 321 | NAV practical expedient, measurement alternative, or fair value |
| Loans held for investment (HFI) | ASC 310, ASC 326-20 | Amortized cost less allowance for credit losses |
| Loans held for sale (HFS) | ASC 310 (and ASC 948 for mortgage loans) | Lower of cost or fair value |
| Any eligible instrument | ASC 825-10 | Irrevocable fair value option (FVO) election |

**Key Points**

- **ASC 320** covers debt securities only, in three categories (trading, AFS, HTM) driven by intent and ability.
- **ASC 321** (from ASU 2016-01) removed the AFS category for equity securities. Fair value changes go through net income, with a measurement alternative for equities lacking a readily determinable fair value.
- **ASC 310** and **ASC 326-20** cover loans. HFI loans are carried at amortized cost with a lifetime expected credit loss allowance. HFS loans are carried at lower of cost or fair value.
- **CECL** (ASU 2016-13) replaced the "probable, incurred loss" threshold with lifetime expected losses recognized at origination or acquisition. AFS debt securities use a separate, capped allowance model (ASC 326-30).
- **Purchased financial assets** have two acquisition models: the gross-up approach (allowance added to purchase price, with no day-one expense) and the non-PCD approach (day-one credit loss expense). A late-2025 ASU extended the gross-up approach to a new class of seasoned purchased loans.
- Classification choices (HTM versus AFS, HFI versus HFS, measurement alternative versus fair value) and estimates (allowance, Level 3 fair values) are the highest-risk areas for earnings management, so they drive forensic procedures.

---

### Standards Landscape

| Source | Subject |
| --- | --- |
| ASC 320 *Investments—Debt Securities* | Classification, measurement, transfers, sales of HTM |
| ASC 321 *Investments—Equity Securities* | Fair value through net income; measurement alternative |
| ASC 323 *Investments—Equity Method and Joint Ventures* | Significant influence (generally 20% to 50% voting interest presumption) |
| ASC 310 *Receivables* | Loan classification, fees and costs (310-20), nonaccrual practices |
| ASC 326 *Credit Losses* | 326-20 (amortized cost, including HTM and loans), 326-30 (AFS debt securities) |
| ASC 325-40 | Beneficial interests in securitized financial assets |
| ASC 820 | Fair value measurement and hierarchy |
| ASC 825-10 | Fair value option and financial instrument disclosures |
| ASC 860 | Transfers and servicing (sales versus secured borrowings) |
| ASC 942 / ASC 948 | Banking-specific and mortgage banking guidance |
| ASC 815 | Derivatives and hedging, including hedges of AFS and HTM positions |
| ASU 2016-01 | Equity securities and FVO liability changes |
| ASU 2016-13 | CECL |
| ASU 2017-08 | Premium amortization on callable debt securities |
| ASU 2019-04, ASU 2020-03 | Codification improvements to ASC 326, ASC 825 |
| ASU 2020-01 | Interactions among ASC 321, ASC 323, ASC 815 |
| ASU 2022-02 | Elimination of TDR accounting; vintage write-off disclosures |
| ASU 2025-05, ASU 2025-08 | Receivables practical expedient; purchased seasoned loans |
| SEC Staff Accounting Bulletin 102 (updated by SAB 119) | Allowance methodology and documentation |

*Paragraph and ASU references are provided for orientation. Verify them against the current Codification, because requirements and interpretations may vary by entity type and over time.*

---

### Classification Framework

```mermaid
flowchart TD
    A["Financial asset held"] --> B{"Equity interest?"}
    B -->|Yes| C{"Consolidated or equity method?"}
    C -->|Yes| C1["Follow ASC 810 or ASC 323"]
    C -->|No| D{"Readily determinable fair value?"}
    D -->|Yes| D1["ASC 321: fair value through net income"]
    D -->|No| D2["ASC 321: NAV expedient, measurement alternative, or fair value"]
    B -->|No| E{"Meets the definition of a security?"}
    E -->|Yes| F{"Management intent and ability"}
    F -->|"Near-term sale"| F1["Trading: fair value through net income"]
    F -->|"Hold to maturity"| F2["HTM: amortized cost, allowance under ASC 326-20"]
    F -->|"Neither"| F3["AFS: fair value through OCI, allowance under ASC 326-30"]
    E -->|No| G{"Held for investment?"}
    G -->|Yes| G1["Loan HFI: amortized cost, allowance under ASC 326-20"]
    G -->|No| G2["Loan HFS: lower of cost or fair value"]
```

The fair value option (ASC 825-10) can override the diagram for eligible items, as described later.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="920" height="470" role="img" aria-label="Measurement and income statement effects matrix (svg_diagram)">
<title>Measurement and Earnings Effects Matrix (svg_diagram)</title>
<rect width="920" height="470" fill="#ffffff" />
<text x="460" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Measurement and Earnings Effects Matrix (svg_diagram)</text>
<rect x="10" y="40" width="190" height="36" fill="#1a4fa0" />
<rect x="200" y="40" width="250" height="36" fill="#1a4fa0" />
<rect x="450" y="40" width="200" height="36" fill="#1a4fa0" />
<rect x="650" y="40" width="260" height="36" fill="#1a4fa0" />
<text x="105" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Asset</text>
<text x="325" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Balance sheet measurement</text>
<text x="550" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Unrealized changes</text>
<text x="780" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Credit loss mechanism</text>
<rect x="10" y="76" width="900" height="48" fill="#e8f0fe" stroke="#9aa5b8" />
<text x="18" y="105" font-family="Arial, sans-serif" font-size="12" fill="#111111">Debt: trading</text>
<text x="208" y="105" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fair value</text>
<text x="458" y="105" font-family="Arial, sans-serif" font-size="12" fill="#111111">Net income</text>
<text x="658" y="105" font-family="Arial, sans-serif" font-size="12" fill="#111111">Not applicable (fair value in NI)</text>
<rect x="10" y="124" width="900" height="48" fill="#ffffff" stroke="#9aa5b8" />
<text x="18" y="153" font-family="Arial, sans-serif" font-size="12" fill="#111111">Debt: AFS</text>
<text x="208" y="153" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fair value</text>
<text x="458" y="148" font-family="Arial, sans-serif" font-size="12" fill="#111111">OCI (non-credit portion)</text>
<text x="658" y="142" font-family="Arial, sans-serif" font-size="12" fill="#111111">Allowance (ASC 326-30),</text>
<text x="658" y="160" font-family="Arial, sans-serif" font-size="12" fill="#111111">capped at fair value shortfall</text>
<rect x="10" y="172" width="900" height="48" fill="#e8f0fe" stroke="#9aa5b8" />
<text x="18" y="201" font-family="Arial, sans-serif" font-size="12" fill="#111111">Debt: HTM</text>
<text x="208" y="201" font-family="Arial, sans-serif" font-size="12" fill="#111111">Amortized cost</text>
<text x="458" y="201" font-family="Arial, sans-serif" font-size="12" fill="#111111">Not recognized</text>
<text x="658" y="201" font-family="Arial, sans-serif" font-size="12" fill="#111111">Allowance (ASC 326-20)</text>
<rect x="10" y="220" width="900" height="48" fill="#ffffff" stroke="#9aa5b8" />
<text x="18" y="249" font-family="Arial, sans-serif" font-size="12" fill="#111111">Equity: readily determinable FV</text>
<text x="208" y="249" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fair value</text>
<text x="458" y="249" font-family="Arial, sans-serif" font-size="12" fill="#111111">Net income</text>
<text x="658" y="249" font-family="Arial, sans-serif" font-size="12" fill="#111111">Not applicable (fair value in NI)</text>
<rect x="10" y="268" width="900" height="48" fill="#e8f0fe" stroke="#9aa5b8" />
<text x="18" y="297" font-family="Arial, sans-serif" font-size="12" fill="#111111">Equity: no readily det. FV</text>
<text x="208" y="282" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cost less impairment, adjusted for</text>
<text x="208" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">observable price changes</text>
<text x="458" y="297" font-family="Arial, sans-serif" font-size="12" fill="#111111">Net income</text>
<text x="658" y="282" font-family="Arial, sans-serif" font-size="12" fill="#111111">Qualitative impairment test</text>
<text x="658" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">(ASC 321), not CECL</text>
<rect x="10" y="316" width="900" height="48" fill="#ffffff" stroke="#9aa5b8" />
<text x="18" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111111">Loan: HFI</text>
<text x="208" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111111">Amortized cost</text>
<text x="458" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111111">Not recognized</text>
<text x="658" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111111">Allowance (ASC 326-20)</text>
<rect x="10" y="364" width="900" height="48" fill="#e8f0fe" stroke="#9aa5b8" />
<text x="18" y="393" font-family="Arial, sans-serif" font-size="12" fill="#111111">Loan: HFS</text>
<text x="208" y="393" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lower of cost or fair value</text>
<text x="458" y="393" font-family="Arial, sans-serif" font-size="12" fill="#111111">Net income (valuation allowance)</text>
<text x="658" y="393" font-family="Arial, sans-serif" font-size="12" fill="#111111">Embedded in lower of cost or FV</text>
<text x="460" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fair value option (ASC 825-10) can move eligible items to fair value through net income</text>
<text x="460" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Matrix is a simplification; entity type (bank, insurer, broker-dealer) can change the model</text>
</svg>

---

### Debt Securities (ASC 320)

#### Definition of a security versus a loan

A **security** under the ASC glossary is a share, participation, or other interest in property or an entity of the issuer, or an obligation of the issuer, that meets all three tests below.

| Test | Requirement |
| --- | --- |
| Form | Represented by an instrument in bearer or registered form, or transferred through a book-entry system or registry |
| Marketability | Of a type commonly traded on securities exchanges or markets, or commonly recognized as a medium for investment |
| Fungibility | One of a class or series, or divisible into a class or series by its terms |

A privately negotiated bilateral term loan generally fails these tests and is a **loan**. A bond issued under an indenture and traded in a dealer market is a **security**. Syndicated loans and loan participations require judgment, and the substance of the instrument governs. Scope exclusions include entities that measure all investments at fair value through earnings (investment companies, broker-dealers, and certain insurers and funds), derivatives, equity-method investments, and consolidated subsidiaries.

#### The three categories

| Category | Criterion | Balance sheet | Unrealized holding gains and losses | Realized gains and losses |
| --- | --- | --- | --- | --- |
| Trading | Acquired principally to sell in the near term (generating profits from short-term price differences) | Fair value | Net income | Net income |
| Held-to-maturity | **Positive intent and ability** to hold to maturity | Amortized cost less allowance | Not recognized (disclosed) | Net income if sold or when a credit loss is recognized |
| Available-for-sale | All debt securities not classified as trading or HTM | Fair value | OCI (net of tax), except credit-related amounts | Net income; accumulated OCI reclassified on sale |

Interest income is recognized for all categories using the **effective interest method**, which applies a constant yield to the carrying amount so that premium or discount is amortized over the instrument's life. Under ASU 2017-08, premiums on callable debt securities are amortized to the **earliest call date** when the call is explicit, noncontingent, and at a fixed price on a preset date. Discounts continue to amortize to contractual maturity.

#### Restrictions on HTM

HTM requires more than a statement of intent. Evidence of ability includes liquidity analysis and absence of regulatory or contractual constraints. Sales or transfers from HTM are permitted without calling the intent into question only in limited circumstances:

| Permitted event | Rationale |
| --- | --- |
| Significant deterioration in the issuer's creditworthiness | Change in the asset's risk, not the holder's strategy |
| Change in tax law eliminating or reducing tax-exempt status | External change |
| Major business combination or disposition | Interest rate or credit risk management needs arise |
| Statutory or regulatory change in permissible investments or maximum holdings | External constraint |
| Significant regulatory increase in capital requirements or risk weights | External constraint |
| Sale so near maturity or call date that interest rate risk is essentially eliminated, or after collecting at least 85% of original principal | Sale is economically equivalent to holding to maturity |
| Isolated, nonrecurring, unusual event beyond the entity's control that could not have been reasonably anticipated | Exceptional circumstance |

A sale outside these categories "taints" the portfolio and calls intent into question for the remaining HTM securities. Practice has commonly treated this as barring HTM classification for a period of about two years, although the Codification does not set a specific number. [Inference: the two-year period is a practice convention.]

#### Transfers between categories

Transfers are accounted for at **fair value** on the transfer date.

| Transfer | Accounting |
| --- | --- |
| Into trading | Unrealized gain or loss at transfer recognized immediately in net income; transfers into or out of trading should be rare |
| Out of trading | Unrealized gains and losses already in earnings; the fair value becomes the new amortized cost |
| AFS to HTM | Unrealized gain or loss stays in AOCI and is amortized over the remaining life as a yield adjustment, offsetting the amortization of the premium or discount created by the new basis |
| HTM to AFS | Unrealized gain or loss at transfer recognized in OCI |

The allowance for credit losses is measured under the model of the destination category after transfer. [Inference: verify the allowance transition mechanics for transfers involving an existing AFS allowance.]

#### AFS credit losses (ASC 326-30)

For AFS debt securities, an unrealized loss does not automatically indicate a credit loss. The analysis proceeds as follows.

```mermaid
flowchart TD
    A["AFS debt security with fair value below amortized cost"] --> B{"Intend to sell, or more likely than not required to sell before recovery?"}
    B -->|Yes| C["Write amortized cost down to fair value through net income; no allowance"]
    B -->|No| D{"Is any part of the decline due to credit loss?"}
    D -->|No| E["Entire decline recognized in OCI"]
    D -->|Yes| F["Allowance for credit loss, capped at the fair value shortfall; credit loss expense in net income"]
    F --> G["Remaining non-credit decline in OCI"]
```

Key features:

- The credit loss is estimated as the amount by which amortized cost exceeds the **present value of expected cash flows** discounted at the security's effective interest rate.
- The allowance cannot exceed the difference between amortized cost and fair value (the **fair value floor**).
- Allowance changes, up or down, flow through credit loss expense, and the allowance can be reversed if conditions improve.
- Entities may elect not to measure an allowance on accrued interest and instead write off uncollectible accrued interest through a timely reversal of interest income.

Before CECL, AFS and HTM debt securities were tested under an "other-than-temporary impairment" (OTTI) model that wrote down the security's cost basis, with no reversal through earnings. The allowance model replaced it.

#### HTM credit losses (ASC 326-20)

HTM securities use the same lifetime expected credit loss framework as loans. A zero-loss expectation is acceptable only when the security's nature and history support it, for example certain US Treasury obligations. The assumption should be documented and not applied by default to securities that lack government backing.

---

### Equity Securities (ASC 321)

#### Scope and the three measurement routes

ASC 321 applies to investments in equity securities and to other ownership interests that do not result in consolidation or equity-method accounting. Investments carrying significant influence (commonly presumed at 20% to 50% of voting stock, with qualitative factors) follow the equity method, where the investor recognizes its share of investee earnings. Investments that lack significant influence follow ASC 321.

| Route | When Available | Measurement | Unrealized changes |
| --- | --- | --- | --- |
| Fair value | Readily determinable fair value (for example, exchange-listed shares, mutual funds with a published per-share value) | Fair value | Net income |
| NAV practical expedient | Investment in a fund or similar entity that reports NAV per share consistent with investment company principles (ASC 820-10-35-59) | NAV per share | Net income |
| Measurement alternative | Equity without readily determinable fair value (policy election per investment) | Cost minus impairment, plus or minus changes from observable prices in orderly transactions for the identical or a similar investment of the same issuer | Net income (adjustments and impairment) |

Dividends are recognized in net income when declared (or otherwise when the right to receive them is established). There is no AFS category for equities, and no recycling of gains and losses from OCI.

#### Measurement alternative mechanics

- **Observable price changes:** The entity must monitor for orderly transactions in identical or *similar* securities of the same issuer, such as a later funding round with comparable rights and preferences. Adjustments are made to reflect differences in rights and obligations, and the new carrying amount is recorded with the adjustment in net income.
- **Impairment:** The entity performs a **qualitative assessment** each reporting period. Indicators include a significant deterioration in the investee's earnings, adverse regulatory or economic changes, going concern doubt, or a material decline in the industry. If indicators exist, the entity estimates fair value, and if fair value is below carrying amount, it records an impairment through net income equal to the shortfall.
- **No reversal** of an impairment unless a later observable price change adjusts the carrying amount upward.
- **Discontinuation:** The alternative ends if the security acquires a readily determinable fair value. The entity then measures at fair value going forward and does not revert.
- **ASU 2020-01 interactions:** Entities consider observable transactions that would require equity-method accounting (or discontinue it) before applying the measurement alternative. The ASU also clarifies how forward contracts and purchased options on such equities are evaluated.

---

### Loans (ASC 310 and ASC 326-20)

#### Classification and initial measurement

| Classification | Intent | Measurement | Notes |
| --- | --- | --- | --- |
| Held for investment (HFI) | Hold for the foreseeable future or until maturity or payoff | Amortized cost less allowance | Includes net deferred fees and costs, premiums, and discounts |
| Held for sale (HFS) | Sell | Lower of cost or fair value, by individual loan or pool as appropriate | Valuation allowance recorded in net income; deferred fees remain deferred until sale |

Transfers between HFI and HFS occur at the lower of cost or fair value on the transfer date. A change in intent should be supported by actual plans and capacity to sell, because reclassifying loans can move losses between the allowance and the HFS valuation allowance and can change timing of earnings recognition.

#### Fees and costs (ASC 310-20)

- **Loan origination fees** and **direct origination costs** (such as underwriting salaries and commissions for successfully originated loans) are deferred and recognized as an adjustment of yield over the loan's life using the interest method.
- **Commitment fees** are deferred and recognized over the commitment period when exercise is probable, or recognized in income at expiration if the commitment expires unexercised.
- Prepayment estimates may be used to anticipate prepayments when a pool of similar loans has reliable history.
- Costs that are not direct (general overhead, advertising, unsuccessful origination efforts) are expensed as incurred.

#### Nonaccrual and income recognition

US GAAP does not specify a single nonaccrual threshold. Regulatory guidance for banks and entity policy commonly place loans on nonaccrual when principal or interest is **90 days past due** or when collection of all amounts due is doubtful. Interest received on a nonaccrual loan is applied either to principal (cost-recovery) or recognized as income (cash-basis) by policy. A loan can return to accrual status once contractual amounts are current and future payments are reasonably assured. [Inference: threshold and reversion criteria are policy- and regulator-dependent.]

#### Loan modifications after ASU 2022-02

ASU 2022-02 eliminated the recognition and measurement guidance for **troubled debt restructurings (TDRs)** for entities that have adopted CECL. Modifications are now evaluated under normal loan modification accounting (ASC 310-20 and related guidance), while the credit effects flow through the allowance. Replacement disclosures cover modifications to **borrowers experiencing financial difficulty** (principal forgiveness, interest rate reduction, other-than-insignificant payment delay, term extension, or a combination) and the subsequent performance of those loans. Public business entities also disclose **current-period gross write-offs by origination year (vintage)**.

---

### Current Expected Credit Loss (CECL) Model

#### Scope of ASC 326-20

| Included | Excluded |
| --- | --- |
| Loans HFI, HTM debt securities, trade receivables, lessor net investment in leases, certain reinsurance recoverables, off-balance-sheet credit exposures not unconditionally cancellable | Assets at fair value through net income, AFS debt securities (ASC 326-30), loans HFS, policy loan receivables of insurers, loans between entities under common control, operating lease receivables of lessors |

#### Core principles

1. **Lifetime expected losses** are recognized at initial recognition, with no probability threshold.
2. The estimate reflects **historical experience, current conditions, and reasonable and supportable forecasts**, and reverts to historical loss information beyond the forecast horizon on a systematic basis.
3. The estimation horizon is the **contractual term**, adjusted for expected prepayments, and includes extension or renewal options that are in the contract and not unconditionally cancellable by the entity.
4. Assets with **similar risk characteristics** are pooled, and assets that do not share risk characteristics are evaluated individually.
5. The allowance is a **valuation account** deducted from amortized cost, with changes recognized as credit loss expense (or reversals) in net income.
6. **Write-offs** are recorded when amounts are deemed uncollectible, and expected **recoveries** may be included in the estimate up to amounts previously written off.
7. Off-balance-sheet commitments carry a separate liability for expected credit losses over the period of exposure to credit risk.

#### Permitted estimation methods

CECL does not prescribe a method, and methods must reflect the factors above.

| Method | Essence |
| --- | --- |
| Discounted cash flow (DCF) | Allowance = amortized cost minus present value of expected cash flows at the effective interest rate |
| Loss-rate | Historical loss rate (cumulative or annualized) applied to pool balance, adjusted for conditions and forecasts |
| Roll-rate | Rates of migration between delinquency buckets to charge-off |
| Probability of default / loss given default (PD/LGD) | Expected loss = exposure × PD × LGD |
| Aging schedule | Loss percentages by past-due bucket |
| Remaining life (including WARM) | Average annual loss rate × weighted-average remaining life of the pool |

$$ACL_{\text{DCF}} = \text{Amortized cost} - \sum_{t} \frac{E[CF_t]}{(1+y)^t}$$



$$ACL_{\text{PD/LGD}} = \sum_{i} EAD_i \times PD_i \times LGD_i$$



$$ACL_{\text{loss rate}} = \text{Pool amortized cost} \times (\bar{L} + A_q)$$

where $y$ is the effective interest rate, $E[CF_t]$ are expected cash flows, $EAD_i$ is exposure at default, $\bar{L}$ is the historical lifetime loss rate, and $A_q$ is the adjustment for current conditions and forecasts.

#### Collateral-dependent practical expedient

If the borrower is experiencing financial difficulty and repayment is expected substantially through the operation or sale of collateral, the allowance may equal amortized cost minus the fair value of the collateral (less costs to sell when sale is the expected repayment source).

#### Purchased assets

| Category | Initial accounting | Income statement at acquisition |
| --- | --- | --- |
| **PCD** (purchased with credit deterioration, defined as a more-than-insignificant deterioration since origination) | Gross-up: the allowance is added to the purchase price to determine amortized cost, and the remaining difference to par is the non-credit discount or premium | None |
| **Purchased seasoned loans** (new category, see below) | Gross-up | None |
| Other non-PCD loans (for example, loans bought shortly after origination or in which the purchaser took part in the origination) and HTM debt securities | Recorded at purchase price; the allowance is set up with a **day-one credit loss expense** | Credit loss expense at acquisition |

#### Recent developments: purchased loans

The FASB issued ASU 2025-08 on November 12, 2025, and it extends the gross-up approach under ASC 326 to a new class called purchased seasoned loans. Non-PCD loans other than credit cards count as seasoned if they were bought at least 90 days after origination and the acquirer had no part in originating them. The seasoning definition also reaches loans obtained in a business combination. [Unverified here: confirm the full definition in ASC 326-20-30-17 and related paragraphs.] [deloitte](https://dart.deloitte.com/USDART/home/publications/deloitte/heads-up/2025/fasb-asu-2025-08-accounting-purchased-loans)[rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-purchased-loans)

Credit card receivables and held-to-maturity debt securities fall outside the scope of the ASU. The ASU does not change ASC 326's measurement, presentation, or disclosure requirements. Institutions that do not use a discounted cash flow method may measure the allowance on these loans from amortized cost instead of unpaid principal balance. [Goodbye Double Count: FASB Finalizes Purchased Loans ASU 2025-08 +2](https://www.crowe.com/insights/take-into-account/goodbye-double-count-fasb-finalizes-purchased-loans-asu)

The ASU is effective for annual reporting periods beginning after December 15, 2026, and interim periods within them. Adoption is prospective, so it applies only to loans acquired on or after the adoption date. Early adoption is permitted, and at least one bank holding company reported adopting it as of January 1, 2026. [fasb issues asu purchased loans +2](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-purchased-loans)

A separate ASU on credit losses for accounts receivable and contract assets (ASU 2025-05) introduced a practical expedient for current receivables and contract assets. [Unverified in this session: confirm scope and effective date in the ASU text.]

---

### Fair Value Option (ASC 825-10)

- Entities may irrevocably elect fair value for eligible financial assets and liabilities, instrument by instrument, at initial recognition or at specified remeasurement events.
- Eligible items include loans, debt securities (including AFS), and equity-method investments. Excluded items include investments in consolidated subsidiaries and certain employee benefit obligations.
- Unrealized gains and losses go through net income. For liabilities, the portion arising from **instrument-specific credit risk** is presented in OCI.
- A fair-valued asset is outside ASC 326, so no allowance is recorded.
- Entities commonly elect FVO to offset fair value changes on hedged items or to avoid separating embedded derivatives. The election is also a lever for earnings management when used selectively.

---

### Fair Value Hierarchy Considerations

ASC 820 ranks inputs by observability. **Level 1** uses quoted prices for identical assets in active markets (for example, listed shares). **Level 2** uses observable inputs other than Level 1 prices (for example, matrix pricing for corporate bonds). **Level 3** uses unobservable inputs (for example, a private loan valued with internally derived spreads). Level 3 fair values for AFS securities, HFS loans, and FVO assets rely on management judgment, so they receive extended disclosure and heightened audit attention.

---

### Worked Examples

#### Example 1: AFS Debt Security with Premium and Credit Loss

**Example**

Entity D buys a 5-year, 5% annual-coupon bond with par of USD 1,000,000, priced to yield 4%, and classifies it as AFS. All amounts are pre-tax.

$$\text{Price} = 50{,}000 \times 4.451822 + 1{,}000{,}000 \times 0.821927 \approx 1{,}044{,}518$$

**Year 1:** Interest income = 1,044,518 × 4% = 41,781. Cash received is 50,000. Premium amortization is 8,219, and amortized cost is 1,036,299. Year-end fair value is 1,020,000 because rates have risen, and there is no credit concern.

| Entry | Debit | Credit |
| --- | --- | --- |
| Cash | 50,000 |  |
| Interest income |  | 41,781 |
| AFS securities (premium amortization) |  | 8,219 |
| OCI: unrealized loss (1,036,299 − 1,020,000) | 16,299 |  |
| AFS securities (fair value adjustment) |  | 16,299 |

**Year 2:** Interest income = 1,036,299 × 4% = 41,452. Premium amortization is 8,548, and amortized cost is 1,027,751. The issuer's credit deteriorates, fair value falls to 900,000, and the entity estimates a **credit loss of 60,000** (PV of expected cash flow shortfall at the 4% effective rate). It does not intend to sell and is not required to sell.

- Total unrealized loss: 1,027,751 − 900,000 = 127,751.
- Allowance: the lesser of 60,000 and 127,751, so 60,000.
- Non-credit portion in OCI: 127,751 − 60,000 = 67,751. OCI moves from a 16,299 loss to a 67,751 loss, a further 51,452 loss.

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| Credit loss expense (net income) | 60,000 |  |
| Allowance for credit losses, AFS |  | 60,000 |
| OCI: unrealized loss | 51,452 |  |
| AFS securities (fair value adjustment) |  | 51,452 |

| Check | Amount |
| --- | --- |
| Amortized cost | 1,027,751 |
| Less allowance | (60,000) |
| Less unrealized non-credit loss (AOCI) | (67,751) |
| **Carrying value (fair value)** | **900,000** |

If conditions improve, the allowance can be reduced through credit loss expense (reversal) but not below zero.

#### Example 2: Transfer from AFS to HTM

**Example**

An AFS security has amortized cost of 1,000,000 and fair value of 940,000, with a 60,000 unrealized loss in AOCI. Management transfers it to HTM with five years remaining.

**Output**

| Item | Treatment |
| --- | --- |
| New HTM carrying amount | 940,000 (fair value at transfer date) |
| Discount to par | 60,000, accreted into interest income over 5 years |
| AOCI loss of 60,000 | Remains in equity and is amortized over 5 years, reducing income by the same annual amount |
| Net earnings effect of discount accretion and AOCI amortization | Offsetting, so there is no earnings effect from the two pieces combined |

#### Example 3: Equity Measurement Alternative

**Example**

Entity E buys 100,000 ordinary shares of Private Co for USD 2,000,000 (USD 20 per share). The stake is below 20% with no significant influence, and the shares have no readily determinable fair value. Entity E elects the measurement alternative.

**Output**

| Event | Entry | Debit | Credit |
| --- | --- | --- | --- |
| Purchase | Equity investment | 2,000,000 |  |
|  | Cash |  | 2,000,000 |
| Private Co sells identical ordinary shares to an unrelated investor at USD 26 in an orderly transaction | Equity investment | 600,000 |  |
|  | Gain on equity investment (net income) |  | 600,000 |
| Later, going concern doubts arise and fair value is estimated at USD 15 per share (1,500,000) versus carrying amount of 2,600,000 | Impairment loss (net income) | 1,100,000 |  |
|  | Equity investment |  | 1,100,000 |

The investment is carried at 1,500,000 after the impairment. Without a new observable price change, the carrying amount is not written back up.

#### Example 4: Loan Origination Fees and Effective Yield

**Example**

Entity F originates a 3-year, USD 1,000,000 loan with a 6% annual coupon. It receives a 30,000 origination fee and incurs 10,000 of direct origination costs. Net deferred fee is 20,000, so the net investment is 980,000.

The effective yield $y$ solves:

$$980{,}000 = \frac{60{,}000}{1+y} + \frac{60{,}000}{(1+y)^2} + \frac{1{,}060{,}000}{(1+y)^3} \;\Rightarrow\; y \approx 6.76\%$$

**Output**

| Year | Beginning amortized cost | Interest income (6.76%) | Cash coupon | Net fee amortization | Ending amortized cost |
| --- | --- | --- | --- | --- | --- |
| 1 | 980,000 | 66,248 | 60,000 | 6,248 | 986,248 |
| 2 | 986,248 | 66,670 | 60,000 | 6,670 | 992,918 |
| 3 | 992,918 | 67,082 | 60,000 | 7,082 | 1,000,000 |

The year-3 figure is a rounding plug to bring the carrying amount to par. Loan fees and costs are recognized as an adjustment to interest income, not as separate fee income, when the loan is HFI.

#### Example 5: CECL Loss-Rate Allowance on a Pool

**Example**

Entity G has a consumer installment pool with amortized cost of USD 50,000,000. Its historical annual net charge-off rate is 0.96%, and the pool's weighted-average remaining life is 2.5 years. Forecasts of rising unemployment justify a +0.35% qualitative adjustment.

$$\bar{L} = 0.96\% \times 2.5 = 2.40\%, \qquad ACL = 50{,}000{,}000 \times (2.40\% + 0.35\%) = 1{,}375{,}000$$

Beginning allowance is 1,200,000, charge-offs during the period are 400,000, and recoveries are 50,000.

**Output**

| Roll-forward | Amount |
| --- | --- |
| Beginning allowance | 1,200,000 |
| Less charge-offs | (400,000) |
| Plus recoveries | 50,000 |
| Balance before provision | 850,000 |
| **Credit loss expense required** | **525,000** |
| Ending allowance | 1,375,000 |

#### Example 6: Purchased Loans, Gross-Up versus Day-One Expense

**Example**

Entity H purchases a PCD loan portfolio with unpaid principal of USD 10,000,000 for 8,900,000. The estimated allowance at acquisition is 600,000.

| Component | Amount |
| --- | --- |
| Purchase price | 8,900,000 |
| Plus allowance at acquisition | 600,000 |
| **Amortized cost** | **9,500,000** |
| Non-credit discount (10,000,000 − 9,500,000) | 500,000 |

**Output**

| Entry (acquisition date) | Debit | Credit |
| --- | --- | --- |
| Loans (unpaid principal) | 10,000,000 |  |
| Cash |  | 8,900,000 |
| Allowance for credit losses |  | 600,000 |
| Discount on loans (non-credit, accreted to interest income) |  | 500,000 |

Net income effect at acquisition: zero.

Contrast with a non-PCD, non-seasoned loan: Entity H buys 10,000,000 of principal for 9,700,000 with an estimated allowance of 150,000. Under the day-one approach it records the loan at 9,700,000 and takes a 150,000 credit loss expense on the acquisition date. If the loan qualifies as a purchased seasoned loan under the new guidance, the entry is the gross-up form:

| Entry (purchased seasoned loan) | Debit | Credit |
| --- | --- | --- |
| Loans (unpaid principal) | 10,000,000 |  |
| Cash |  | 9,700,000 |
| Allowance for credit losses |  | 150,000 |
| Discount on loans |  | 150,000 |

Net income effect at acquisition: zero, because the purchase discount is accreted into interest income rather than a day-one expense recorded alongside it.

---

### Disclosures

| Area | Typical disclosure content |
| --- | --- |
| Debt securities | By major security type: amortized cost, allowance, gross unrealized gains and losses, fair value; contractual maturities; proceeds, gross realized gains and losses; transfers; HTM sale circumstances |
| Equity securities | Gains and losses recognized in the period, split between securities sold and still held; carrying amounts, adjustments, and impairment under the measurement alternative |
| Loans | Classes of loans, credit quality indicators by vintage, past-due aging, nonaccrual status, allowance roll-forward, collateral-dependent loans, modifications to borrowers experiencing financial difficulty, gross write-offs by vintage |
| Fair value | Hierarchy level, valuation techniques and inputs, Level 3 reconciliations and sensitivity |
| Allowance policy | Methodology, pooling, forecast horizon and reversion, qualitative factors, accrued interest policy |

Registrants that are banks also follow SEC industry disclosure rules (Regulation S-X Article 9 and Regulation S-K Subpart 1400). [Inference: confirm the current SEC form and item references before relying on them.]

---

### Comparison with IFRS 9

Under IFRS 9, financial assets are classified by **business model** and **SPPI** (solely payments of principal and interest) characteristics into amortized cost, fair value through OCI (FVOCI), or fair value through profit or loss (FVTPL). Impairment uses a **three-stage expected credit loss model**, where stage 1 recognizes 12-month losses and stages 2 and 3 recognize lifetime losses once credit risk has increased significantly.

| Topic | US GAAP | IFRS 9 |
| --- | --- | --- |
| Debt classification driver | Intent and ability (HTM, AFS, trading) | Business model plus SPPI |
| Equity at FVOCI | Not permitted | Irrevocable election, no recycling |
| Equity without a readily determinable fair value | Measurement alternative permitted | Fair value required (cost only in limited cases) |
| Impairment timing | Lifetime expected losses at initial recognition (CECL) | 12-month losses at stage 1, lifetime at stages 2 and 3 |
| AFS / FVOCI debt impairment | Allowance capped at fair value shortfall | Loss allowance recognized in profit or loss without a fair value cap |
| Reversal of allowance | Permitted through credit loss expense | Permitted |
| Purchased credit-impaired assets | Gross-up for PCD and purchased seasoned loans | Credit-adjusted effective interest rate for purchased or originated credit-impaired assets |
| Equity impairment | Qualitative assessment under measurement alternative | No impairment model for FVTPL or FVOCI equities |

---

### Forensic Accounting Perspective

#### Where distortion arises

| Area | Typical manipulation | Why it works |
| --- | --- | --- |
| HTM classification | Classifying securities as HTM to keep unrealized losses off the balance sheet and out of OCI, then selling outside permitted exceptions or taking unusual positions | Unrealized HTM losses appear only in footnotes, and intent is hard to audit |
| AFS "gains trading" | Selling appreciated AFS securities in weak quarters to realize gains while holding loss positions | Realized gains reach net income, and unrealized losses stay in AOCI |
| Allowance (CECL) | Under-reserving to boost earnings, or over-reserving in strong periods then releasing it ("cookie jar") | Forecasts, pooling, and qualitative adjustments are judgmental |
| Delayed charge-offs and nonaccrual | Keeping deteriorating loans current on paper | Delays recognition of losses and interest reversals |
| Loan modifications (evergreening) | Extending, refinancing, or capitalizing interest to avoid delinquency, or making new loans to fund the old ones | Masks distress; post-ASU 2022-02 recognition rules offer less visibility |
| Stale collateral values | Using outdated appraisals to support collateral-dependent measurement | Lowers the apparent allowance |
| Measurement alternative abuse | Recording upward price adjustments on "observable" transactions that were engineered or involve side agreements, while ignoring impairment indicators | Asymmetric recognition, and private company prices are hard to verify |
| Level 3 valuation | Choosing favorable discount rates, spreads, or prepayment assumptions | Unobservable inputs |
| Classification between HFI and HFS | Moving loans to avoid lower-of-cost-or-fair-value markdowns, or holding loans HFS to defer fees | Intent is subjective |
| Fee and cost deferral | Over-deferring direct costs or recognizing fees upfront | Accelerates income |
| Purchased loan classification | Characterizing acquired loans as PCD or seasoned (or not) to control day-one expense | Classification determines whether day-one expense arises. [Inference] |
| FVO elections | Electing fair value only for items with gains | Selective application |

Bank failures illustrate the visibility problem. A bank can carry large unrealized losses in an HTM portfolio that are disclosed in the footnotes but do not reduce equity or regulatory capital, and the market can still price the institution on those unrecognized losses. [Illustration based on widely reported public events, so verify details before citing specific figures.]

#### Red flags and procedures

| Red Flag | Possible Scheme | Forensic Procedure |
| --- | --- | --- |
| Large unrealized HTM losses relative to equity | Classification used to avoid recognition; liquidity risk | Compare HTM fair value disclosure to equity; review liquidity forecasts and intent documentation |
| Sales of HTM securities not fitting exceptions | Taint of the portfolio ignored | Reconcile HTM roll-forward to sales listings; examine board and ALCO minutes |
| Realized gains consistently timed near quarter-end | Gains trading | Analyze realized gains by date against earnings targets and unrealized loss positions |
| Provision correlates positively with pre-provision income | Income smoothing | Regress provision on pre-provision income across periods; compare with peers |
| Allowance ratio falls while nonaccrual or past-due ratios rise | Under-reserving | Compare ACL coverage to credit quality trends; challenge qualitative adjustments |
| Qualitative factors changed without supporting forecast data | Management override | Trace each adjustment to documented data and approval; reperform |
| High volume of repeat modifications or extensions | Evergreening | Review modification files, repeat borrower patterns, and subsequent performance |
| Capitalized interest or interest reserves on distressed projects | Masking nonperformance | Test cash flows to underlying project, not just loan account |
| Appraisals older than policy or inconsistent with market data | Stale collateral | Independent valuation or desktop review of a sample |
| Persistent upward adjustments under measurement alternative with no impairments | Asymmetric recognition | Examine the counterparty, rights and preferences, and side agreements for each "observable" transaction |
| Unusual manual journal entries to allowance or securities accounts at period end | Management override | Journal entry testing on timing, preparers, and descriptions |
| Level 3 inputs differ from third-party pricing | Valuation bias | Reperform with independent inputs; back-test to realized sale prices |

#### Allowance analytics script

The following Python script performs basic analytic checks on a quarterly allowance data set. It tests roll-forward integrity, computes the correlation between provision and pre-provision income (a heuristic for smoothing), and flags periods where coverage falls while the nonperforming ratio rises. It is a screening aid that produces false positives, and flags require professional judgment.

```python
import csv
import statistics as st

REQUIRED = [
    "period", "loans", "acl_begin", "provision", "charge_offs",
    "recoveries", "acl_end", "pre_provision_income", "npl_ratio",
]


def load(path):
    rows = []
    with open(path, newline="", encoding="utf-8") as fh:
        for rec in csv.DictReader(fh):
            missing = [c for c in REQUIRED if c not in rec]
            if missing:
                raise ValueError(f"Missing columns: {missing}")
            row = {k: (v if k == "period" else float(v)) for k, v in rec.items() if k in REQUIRED}
            rows.append(row)
    return rows


def analyze(rows, tol=1.0, corr_threshold=0.7):
    findings = []
    for r in rows:
        expected = r["acl_begin"] + r["provision"] - r["charge_offs"] + r["recoveries"]
        if abs(expected - r["acl_end"]) > tol:
            findings.append((r["period"], "rollforward_break", round(r["acl_end"] - expected, 2)))
        r["coverage"] = r["acl_end"] / r["loans"]

    corr = None
    if len(rows) > 2:
        try:
            corr = st.correlation(
                [r["pre_provision_income"] for r in rows],
                [r["provision"] for r in rows],
            )
        except st.StatisticsError:
            corr = None
    if corr is not None and corr >= corr_threshold:
        findings.append(("ALL", "possible_income_smoothing", round(corr, 3)))

    for prev, cur in zip(rows, rows[1:]):
        if cur["npl_ratio"] > prev["npl_ratio"] and cur["coverage"] < prev["coverage"]:
            findings.append((cur["period"], "coverage_down_while_npl_up",
                             round(cur["coverage"] - prev["coverage"], 5)))
    return corr, findings


if __name__ == "__main__":
    data = load("allowance_quarterly.csv")
    correlation, flags = analyze(data)
    print("Correlation(provision, pre-provision income):", correlation)
    for flag in flags:
        print(flag)
```

**Documentation checklist for classification and measurement reviews:**

- Security or loan determination and the basis for it.
- Intent and ability evidence for HTM, HFI, or HFS designations, including liquidity analysis and board approvals.
- Support for every sale, transfer, or reclassification, with dates and fair value at transfer.
- Allowance methodology memo: pooling, forecast horizon, reversion method, qualitative adjustments with data support, and model validation.
- For measurement alternative holdings: monitoring of observable transactions, impairment indicator assessment each period, and counterparty and rights analysis.
- Fair value inputs, sources, and hierarchy level for Level 2 and Level 3 positions.
- Acquisition-date analysis for purchased loans (PCD, seasoned, or other).

---

### Common Pitfalls

- Treating any decline in fair value of an AFS security as a credit loss, or assuming that no credit loss exists simply because the decline is small.
- Applying a zero-loss assumption to HTM securities without documented support.
- Forgetting the fair value cap on the AFS allowance, or recording an allowance for a security where the entity intends to sell (a direct write-down to fair value applies instead).
- Retaining the pre-ASU 2016-01 view that equities can be AFS.
- Using the measurement alternative for an investment that has a readily determinable fair value, or ignoring observable price changes on similar securities of the same issuer.
- Applying equity-method accounting thresholds mechanically (20%) without assessing significant influence.
- Continuing TDR language and measurement after adopting CECL and ASU 2022-02.
- Using a historical loss rate without adjusting for current conditions and reasonable and supportable forecasts, or never reverting beyond the forecast horizon.
- Misclassifying purchased loans (PCD versus seasoned versus other), which changes whether day-one expense is recorded.
- Failing to evaluate whether a loan is actually a security, and vice versa.

---

**Conclusion**

US GAAP measures financial assets under a patchwork of models that depend on form (security or loan), nature (debt or equity), and intent. Debt securities follow trading, AFS, and HTM categories with separate credit loss mechanics. Equity securities are at fair value through net income, with a measurement alternative for those without readily determinable fair values. Loans are at amortized cost or lower of cost or fair value. CECL layers a lifetime expected loss model onto amortized cost assets, and recent standard-setting has narrowed the difference in acquisition accounting between purchased credit-deteriorated and seasoned loans. Forensic work concentrates on the judgment points: intent-driven classification, allowance and valuation estimates, modifications that mask distress, and the evidence behind "observable" price changes.

**Related Topics**

- Fair value measurement and the ASC 820 hierarchy
- Effective interest method and amortization of premiums, discounts, and fees
- Hedge accounting for AFS and HTM securities (ASC 815, including last-of-layer hedges)
- Equity method investments and significant influence (ASC 323)
- Transfers of financial assets and securitization (ASC 860, ASC 325-40)
- CECL model validation, governance, and SAB 102 and SAB 119 documentation
- Bank regulatory capital treatment of AOCI and HTM unrealized losses
- Loan modifications, nonaccrual policies, and collateral-dependent measurement
- IFRS 9 classification, SPPI test, and three-stage expected credit loss model
- Embedded derivatives and the fair value option
- Forensic detection of allowance manipulation and income smoothing
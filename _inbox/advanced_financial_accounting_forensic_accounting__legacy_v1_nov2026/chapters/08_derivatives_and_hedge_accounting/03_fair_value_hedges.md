## Fair Value Hedges

### Overview

A **fair value hedge** is a hedging relationship in which a derivative (or, in limited cases, a non-derivative) is designated to offset the exposure to changes in the fair value of a recognized asset or liability, an unrecognized firm commitment, or an identified component of either, where those changes are attributable to a particular risk and could affect profit or loss.

Fair value hedge accounting is an **elective measurement override**. Without it, a derivative is measured at fair value through profit or loss (FVTPL), while the hedged item is often carried at amortized cost. Gains and losses then hit earnings in different periods, which creates an accounting mismatch. Fair value hedge accounting removes the mismatch by:

1. Continuing to measure the **hedging instrument** at fair value through profit or loss.
2. **Adjusting the carrying amount of the hedged item** for the gain or loss attributable to the hedged risk, also through profit or loss.

The result is that the two offsetting movements are recognized in the same period. Net earnings volatility is limited to **hedge ineffectiveness**, plus any components deliberately excluded from the designation.

### Standards Landscape

| Framework | Primary guidance | Key characteristics |
| --- | --- | --- |
| IFRS | IFRS 9 *Financial Instruments* (Chapter 6), IFRS 7 (disclosures) | Principle-based; requires an "economic relationship" and no bright-line 80–125% test |
| IFRS (macro hedging carve-out) | IAS 39 paragraphs 81A and AG114–AG132 | Entities may continue to apply IAS 39 fair value portfolio hedging of interest rate risk |
| US GAAP | ASC 815-20 (general hedge criteria), ASC 815-25 (fair value hedges), ASC 815-10-50 (disclosures) | Rules-based; ASU 2017-12 substantially simplified it; ASU 2022-01 extended portfolio layer method |
| Historical | IAS 39, SFAS 133 | Quantitative "highly effective" tests, 80–125% dollar-offset corridor |

Behavior and paragraph references may vary by jurisdiction, adoption date, and later amendments. Verify against the version of the standard in force for the reporting period.

### Components of a Fair Value Hedging Relationship

#### Eligible Hedged Items

| Hedged item | IFRS 9 | US GAAP (ASC 815) |
| --- | --- | --- |
| Recognized fixed-rate debt (issued or held) | Yes | Yes |
| Unrecognized firm commitment | Yes (FX risk may alternatively be a cash flow hedge) | Yes (FX risk may alternatively be a cash flow hedge) |
| Inventory or commodity holdings | Yes, for a separately identifiable and measurable risk component | Yes |
| Available-for-sale debt security | Not applicable, since AFS is replaced by FVOCI | Yes |
| Debt at FVOCI | Yes | Not applicable |
| Equity instrument at FVOCI (election) | Yes, with a special OCI presentation rule | Not applicable (equity securities at FVTPL, except for equity-method investments) |
| Held-to-maturity debt | Not applicable | Cannot be hedged for interest rate or prepayment risk |
| Own equity instruments | No | No |
| Investment in a subsidiary or equity-method investee (for the investee's results) | No | No |
| Portion of an item (percentage, layer, partial term) | Yes | Yes (partial-term and layer hedges expanded by ASU 2017-12 and ASU 2022-01) |

#### Eligible Hedged Risks

- **Interest rate risk**, typically a benchmark rate component. Under US GAAP, eligible benchmarks include U.S. Treasury rates, SOFR OIS, Fed Funds OIS, and the SIFMA Municipal Swap Rate. IFRS 9 allows a designated risk component if it is separately identifiable and reliably measurable.
- **Foreign currency risk** of a recognized item or firm commitment.
- **Commodity price risk**, as an entire item or an eligible component.
- **Credit risk** of the obligor (US GAAP). IFRS 9 allows credit risk as a component but excludes using it as a hedge ratio driver.
- **Overall changes in fair value** of the item, where permitted.

#### Eligible Hedging Instruments

- Derivatives measured at FVTPL, such as interest rate swaps, forwards, futures, and purchased options.
- **Written options** do not qualify unless designated to offset a purchased option (net purchased option position).
- **Non-derivative** financial instruments generally qualify only as hedges of foreign currency risk.
- The instrument must be with a party **external to the reporting entity** for consolidated reporting, with limited intragroup exceptions.

### Qualifying Criteria

#### Formal Designation and Documentation

At inception, there must be **contemporaneous documentation** covering:

- The risk management objective and strategy.
- Identification of the hedging instrument and the hedged item.
- The nature of the hedged risk.
- How hedge effectiveness will be assessed, including the hedge ratio and sources of ineffectiveness.
- The method used to measure ineffectiveness (US GAAP).

Documentation timing is a major forensic focal point (see the forensic section below). Under US GAAP, documentation is required at inception, with a limited grace period for shortcut and certain qualitative assessments (ASU 2017-12 allows the initial quantitative assessment to be completed by the first quarterly effectiveness assessment date).

#### Effectiveness Requirements

**IFRS 9** requires all of the following:

1. An **economic relationship** between the hedged item and the hedging instrument.
2. **Credit risk does not dominate** the value changes of the relationship.
3. The **hedge ratio** reflects the quantities actually used in risk management, without intentionally creating ineffectiveness.

Assessment is prospective, and *rebalancing* is required when the hedge ratio changes but the risk management objective stays the same.

**US GAAP (ASC 815-20-25)** requires the hedge to be *highly effective* at inception and on an ongoing basis. Assessment can use:

- Qualitative methods, if the critical terms match or other conditions are met.
- Quantitative methods (dollar-offset, regression).
- The **shortcut method** or the **critical terms match** method for qualifying interest rate hedges.

### Core Accounting Mechanics

#### Fundamental Journal Entry Pattern

For each reporting period:

1. Recognize the **change in fair value of the hedging instrument** in profit or loss.
2. Recognize the **change in fair value of the hedged item attributable to the hedged risk** in profit or loss, as an adjustment to the carrying amount of the hedged item (a "basis adjustment").
3. Recognize periodic accruals and settlements on the instrument and the hedged item in the normal way.

$$\text{Net earnings impact} = \Delta FV_{\text{hedging instrument}} + \Delta FV_{\text{hedged item (hedged risk)}}$$

Where the two terms carry opposite signs, the net equals **ineffectiveness**.

#### Hedge Effectiveness Metrics

**Dollar-offset ratio** (a retrospective quantitative measure still used in practice):

$$DO = \left|\frac{\Delta FV_{\text{hedging instrument}}}{\Delta FV_{\text{hedged item (hedged risk)}}}\right|$$

The 80%–125% corridor originates from IAS 39 and SFAS 133 practice. IFRS 9 removed it as a bright line, and ASC 815 does not prescribe a specific numeric threshold in the Codification text, but many entities continue to use it internally.

**Hedge ratio:**

$$HR = \frac{N_{\text{hedging instrument}}}{N_{\text{hedged item}}}$$

**Fair value of a fixed-rate item attributable to a benchmark rate** (discounted at the benchmark curve rather than the full effective discount rate):

$$FV_{\text{hedged}} = \sum_{t=1}^{n}\frac{CF_t}{(1+r_t^{\text{bm}})^{t}}$$

where $CF_t$ are the contractual cash flows and $r_t^{\text{bm}}$ is the benchmark spot rate for maturity $t$.

#### Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>Fair Value Hedge Accounting Flow (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fair Value Hedge Accounting Flow (svg_diagram)</text>
<rect x="40" y="60" width="250" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" />
<text x="165" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Hedged Item</text>
<text x="165" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fixed-rate debt / commitment</text>
<text x="165" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Carrying amount adjusted (basis adj.)</text>
<rect x="470" y="60" width="250" height="90" rx="8" fill="#fde68a" stroke="#92400e" />
<text x="595" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Hedging Instrument</text>
<text x="595" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Derivative (e.g., swap)</text>
<text x="595" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Measured at fair value (FVTPL)</text>
<line x1="165" y1="150" x2="165" y2="215" stroke="#1e3a8a" stroke-width="2" />
<line x1="595" y1="150" x2="595" y2="215" stroke="#92400e" stroke-width="2" />
<line x1="165" y1="215" x2="300" y2="215" stroke="#1e3a8a" stroke-width="2" />
<line x1="595" y1="215" x2="460" y2="215" stroke="#92400e" stroke-width="2" />
<rect x="300" y="185" width="160" height="60" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="380" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Profit or Loss</text>
<text x="380" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Offsetting gains and losses</text>
<text x="380" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Net P&amp;L effect = hedge ineffectiveness + excluded components</text>
<text x="380" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Opposite-sign movements recognized in the same period</text>
</svg>

#### Qualification and Measurement Workflow

```mermaid
flowchart TD
    A["Identify exposure to fair value changes"] --> B["Select hedging instrument and hedged risk"]
    B --> C{"Formal designation and documentation at inception?"}
    C -- "No" --> X["No hedge accounting: derivative at FVTPL only"]
    C -- "Yes" --> D{"Eligible hedged item, risk, and instrument?"}
    D -- "No" --> X
    D -- "Yes" --> E{"Effectiveness criteria met?"}
    E -- "No" --> X
    E -- "Yes" --> F["Apply fair value hedge accounting"]
    F --> G["Remeasure derivative at fair value through P&L"]
    F --> H["Adjust hedged item carrying amount for hedged risk through P&L"]
    G --> I["Net P&L = ineffectiveness"]
    H --> I
    I --> J{"Criteria still met each period?"}
    J -- "Yes" --> F
    J -- "No or de-designation" --> K["Discontinue; amortize basis adjustment"]
```

### Special Accounting Rules

#### Firm Commitments

An unrecognized firm commitment has no carrying amount, so the fair value change attributable to the hedged risk is recognized as a **recognized asset or liability** on the balance sheet, with the offsetting entry in profit or loss. When the commitment is fulfilled and the asset or liability is recognized, the cumulative commitment asset or liability is **included in the initial carrying amount** of the acquired asset or liability.

#### Equity Instruments at FVOCI (IFRS 9)

For an equity instrument designated at fair value through other comprehensive income, hedging gains and losses on both the instrument and the hedged item are recognized in **OCI** (not profit or loss), because the underlying fair value changes are already presented in OCI. Any hedge ineffectiveness is also recognized in OCI.

#### Debt at FVOCI / US GAAP AFS Securities

Hedged-risk fair value changes are recognized in profit or loss and removed from OCI. Only the changes in fair value *not* attributable to the hedged risk remain in OCI.

#### Excluded Components

| Component | IFRS 9 | US GAAP (post ASU 2017-12) |
| --- | --- | --- |
| Time value of options | May exclude; presented in OCI as a "cost of hedging", then reclassified based on the nature of the hedged item | May exclude; recognized in earnings under an amortization approach or at fair value |
| Forward points | Same treatment, as an election | Same, on a systematic and rational basis, or via fair value |
| Foreign currency basis spread | Same treatment, as an election | Same |

ASU 2017-12 also removed the separate measurement and reporting of hedge ineffectiveness: the **entire change in fair value** of the hedging instrument included in the assessment is presented in the **same income statement line** as the earnings effect of the hedged item.

#### Basis Adjustment Amortization

When the hedged item is a debt instrument measured at amortized cost, the cumulative basis adjustment is amortized to profit or loss.

- **IFRS 9:** Amortization must begin no later than when the hedged item ceases to be adjusted for hedging gains and losses, using a recalculated effective interest rate.
- **US GAAP:** Amortization follows an effective-yield approach, beginning upon discontinuation.

#### Portfolio and Layer Hedging (US GAAP)

- **Last-of-layer method (ASU 2017-12):** Permits hedging a stated amount of a closed portfolio of prepayable assets, where prepayment is not expected to reduce the layer.
- **Portfolio layer method (ASU 2022-01):** Expands to multiple hedged layers and non-prepayable assets, with the basis adjustment tracked at the portfolio level rather than allocated to individual assets, and fair value hedge basis adjustment disclosures required.
- **Partial-term hedging:** A hedge of interest rate risk may cover only a portion of the remaining term of the hedged item.

#### Discontinuation

| Trigger | IFRS 9 | US GAAP |
| --- | --- | --- |
| Hedging instrument expires, is sold, terminated, or exercised | Discontinue prospectively | Discontinue prospectively |
| Hedge no longer meets qualifying criteria | Discontinue (after any rebalancing) | Discontinue |
| Voluntary de-designation | **Not permitted** if criteria are still met and objective unchanged | **Permitted**, since the election is voluntary |
| Hedged item sold or settled | Release remaining basis adjustment to P&L | Release remaining basis adjustment to P&L |

### Worked Example 1: Fixed-Rate Debt Hedged with a Receive-Fixed Swap

**Facts**

- Entity issues $10,000,000 of 5-year, 5.00% fixed-rate notes at par on January 1, Year 1, with annual coupons.
- The same day it enters a 5-year interest rate swap, notional $10,000,000: **receive 5.00% fixed, pay floating (benchmark + 0% spread)**. The swap has zero fair value at inception.
- The entity designates the swap as a fair value hedge of **benchmark interest rate risk** on the notes.
- During Year 1, floating rates average 4.20%.
- At December 31, Year 1, benchmark rates have fallen. Assume the fair value of the swap has increased by $400,000 and the fair value of the notes attributable to the benchmark rate has increased by $412,000.

**Effectiveness**

$$DO = \frac{400{,}000}{412{,}000} \approx 97.1\%$$

This is inside the traditional 80%–125% corridor, and the relationship is economically sound.

**Journal Entries (Year 1)**

| # | Account | Debit ($) | Credit ($) |
| --- | --- | --- | --- |
| 1 | Cash | 10,000,000 |  |
|  | Notes payable |  | 10,000,000 |
|  | *Issue notes at par* |  |  |
| 2 | Interest expense | 500,000 |  |
|  | Cash |  | 500,000 |
|  | *Pay 5.00% coupon* |  |  |
| 3 | Cash | 80,000 |  |
|  | Interest expense |  | 80,000 |
|  | *Net swap settlement: receive $500,000 fixed, pay $420,000 floating* |  |  |
| 4 | Swap derivative asset | 400,000 |  |
|  | Gain on derivative |  | 400,000 |
|  | *Remeasure swap to fair value* |  |  |
| 5 | Loss on hedged item | 412,000 |  |
|  | Notes payable (hedge basis adjustment) |  | 412,000 |
|  | *Adjust carrying amount for hedged risk* |  |  |

**Resulting Position at December 31, Year 1**

| Item | Amount ($) |
| --- | --- |
| Notes payable (face) | 10,000,000 |
| Fair value hedge basis adjustment | 412,000 |
| **Notes payable, carrying amount** | **10,412,000** |
| Swap derivative asset | 400,000 |
| Net interest expense | 420,000 |
| Gain on derivative | (400,000) |
| Loss on hedged item | 412,000 |
| **Net hedge ineffectiveness (loss)** | **12,000** |

The effective cost of funding is the floating rate (4.20%), which is the objective of converting fixed-rate debt to floating-rate exposure.

**Subsequent Treatment**

The $412,000 basis adjustment is amortized to interest expense once the hedge is discontinued, or over the remaining term as applicable. If the hedge continues to maturity, both the swap value and the basis adjustment converge toward zero as the instruments mature.

### Worked Example 2: Foreign Currency Firm Commitment

**Facts**

- A US-dollar functional currency entity signs a binding contract to buy equipment for **€1,000,000**, payable in 6 months.
- It enters a 6-month forward to **buy €1,000,000 at $1.10/€** and designates it as a fair value hedge of the foreign currency risk on the firm commitment.
- To keep the illustration focused, assume the entire forward is included in the assessment, discounting is ignored, and the forward-rate method is used.
- At the 3-month reporting date, the remaining-term forward rate is $1.13/€.
- At settlement, the spot rate is $1.15/€.

**Quarter-End Remeasurement**

| Calculation | Amount |
| --- | --- |
| Forward gain: €1,000,000 × (1.13 − 1.10) | $30,000 |
| Firm commitment loss (same magnitude, opposite direction) | $(30,000) |
| Net P&L effect | $0 |

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Forward contract asset | 30,000 |  |
| Gain on forward |  | 30,000 |
| Loss on firm commitment | 30,000 |  |
| Firm commitment liability |  | 30,000 |

**Settlement and Equipment Purchase**

Cumulative forward gain: €1,000,000 × (1.15 − 1.10) = $50,000. Cumulative commitment loss: $50,000.

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Forward contract asset | 20,000 |  |
| Gain on forward |  | 20,000 |
| Loss on firm commitment | 20,000 |  |
| Firm commitment liability |  | 20,000 |
| Cash | 50,000 |  |
| Forward contract asset |  | 50,000 |
| Equipment | 1,100,000 |  |
| Firm commitment liability | 50,000 |  |
| Cash (€1,000,000 at $1.15) |  | 1,150,000 |

**Output**

The equipment is capitalized at **$1,100,000**, equal to the hedged forward rate, and no net earnings volatility arises from exchange-rate movements during the commitment period. Net cash cost is $1,150,000 − $50,000 = $1,100,000.

### Disclosure and Presentation

**US GAAP (ASC 815-10-50)** requires, among other items:

- A tabular presentation of the location and amounts of gains and losses on fair value hedging instruments and the hedged items.
- The carrying amount of the hedged assets or liabilities and the **cumulative amount of fair value hedging adjustments** included in those carrying amounts, including amounts related to discontinued hedges.
- Disclosure of the portfolio-layer basis adjustment where that method is applied.
- Income statement line items in which the hedging instrument gains and losses appear, which must align with the line of the hedged item's earnings effect.

**IFRS 7 (paragraphs 21A–24G)** requires:

- The risk management strategy, the terms and amounts of hedging instruments, and the timing and uncertainty they introduce.
- The carrying amount and accumulated fair value hedge adjustments for hedged items, by line item.
- The hedge ineffectiveness recognized in profit or loss and the line item in which it appears.
- A reconciliation or analysis of the effects of hedge accounting on equity components where relevant.

### Hedge Effectiveness Measurement Methods

| Method | Description | Typical use |
| --- | --- | --- |
| **Shortcut method (US GAAP)** | Assumes perfect effectiveness if conditions of ASC 815-20-25-102 are met (matching notional, same terms, zero fair value at inception, floating leg reset terms, etc.) | Plain-vanilla interest rate swaps hedging fixed-rate debt |
| **Critical terms match** | Qualitative assessment that terms of the hedged item and instrument match, so changes offset | Forwards, options, and swaps with aligned terms |
| **Hypothetical derivative** | Constructs a perfect hypothetical derivative with terms matching the hedged risk | Cash flow hedge focus; also used as a comparator |
| **Dollar-offset** | Ratio of cumulative changes in fair value | Retrospective quantitative measure |
| **Regression analysis** | Statistical relationship between changes in value of hedged item and instrument (for example $R^2$ and slope tests) | Non-identical hedges (basis risk) |

Regression criteria frequently applied in practice are a high correlation coefficient and a slope close to −1 (conventions differ by entity and are not mandated by IFRS 9) [Inference].

### Practical Quantitative Example: Effectiveness Screening in Python

The following snippet performs a dollar-offset screening and flags hedge periods whose ratio is outside an acceptable corridor or suspiciously perfect. The thresholds are illustrative, and actual behavior depends on your entity's policy and the governing standard.

```python
import pandas as pd

data = pd.DataFrame({
    "period": ["Q1", "Q2", "Q3", "Q4"],
    "d_fv_instrument": [120_000, -85_000, 210_000, 400_000],
    "d_fv_hedged_item": [-125_000, 90_000, -205_000, -412_000],
})

data["offset_ratio"] = (data["d_fv_instrument"] / data["d_fv_hedged_item"]).abs()
data["net_pnl"] = data["d_fv_instrument"] + data["d_fv_hedged_item"]
data["outside_corridor"] = ~data["offset_ratio"].between(0.80, 1.25)
data["suspiciously_perfect"] = (data["net_pnl"].abs() < 1)  # exactly zero ineffectiveness

print(data)
```

**Output (abbreviated)**



```
  period  d_fv_instrument  d_fv_hedged_item  offset_ratio  net_pnl  outside_corridor  suspiciously_perfect
0     Q1           120000           -125000      0.960000    -5000             False                 False
1     Q2           -85000             90000      0.944444     5000             False                 False
2     Q3           210000           -205000      1.024390     5000             False                 False
3     Q4           400000           -412000      0.970874   -12000             False                 False
```

### Forensic Accounting Perspective

Fair value hedging attracts forensic scrutiny because it combines judgment-heavy documentation, valuation inputs that are often Level 2 or Level 3, and a direct pathway to **earnings management**. Hedge accounting errors have historically led to significant restatements, particularly among financial institutions that applied the shortcut method to relationships that did not qualify, and among corporates that lacked contemporaneous documentation.

#### Common Schemes and Red Flags

| Scheme | Description | Red flags | Forensic procedures |
| --- | --- | --- | --- |
| **Backdated designation** | Documentation prepared after the fact so that a hedge designated retrospectively captures favorable movements | Documentation metadata later than trade date; signatory dates inconsistent with trade confirmations | Compare trade date, confirmation timestamps, and file metadata; interview treasury staff; inspect email trails |
| **Improper shortcut method** | Applying the shortcut method to a swap whose terms do not match the debt (off-market terms, mismatched reset dates, non-zero initial fair value, embedded caps) | Swap with a nonzero initial fair value; mismatched payment dates or notional; ongoing assessment never performed | Re-perform the 815-20-25-102 conditions term by term; recompute ineffectiveness under the long-haul method |
| **Cherry-picked designation or de-designation** | De-designating hedges that show losses on the hedged item and re-designating when favorable | Frequent de-designation and re-designation; timing around reporting dates | Roll forward designation history; compare to the stated risk management policy |
| **Ineligible hedged items** | Hedging held-to-maturity debt for interest rate risk, own equity, or inconsistent risk components | Hedge relationships listing HTM securities; non-separable risk components | Map each relationship to the eligibility rules; confirm accounting classification |
| **Valuation manipulation** | Using non-market inputs (stale curves, unsupported volatility, omitted credit valuation adjustments) so that the derivative offsets artificially | Offset ratios persistently near 100.0%; valuations that differ from counterparty statements | Independent revaluation; confirm values with counterparties; compare curves to market data |
| **Mischaracterized transaction types** | Treating a forecast transaction as a firm commitment, or labeling a cash flow exposure as a fair value hedge to alter earnings timing | Commitments lacking enforceable penalties or fixed price and quantity | Review contracts for firm-commitment criteria (binding, with disincentive for nonperformance) |
| **Hedge ratio gaming (IFRS)** | Deliberately selecting a ratio that creates or hides ineffectiveness | Hedge ratio departing from risk management practice | Compare documented ratio to treasury position records |
| **Concealed ineffectiveness** | Netting ineffectiveness into other lines or omitting required disclosure | Missing or inconsistent line-item reporting; disclosure not reconciling to ledgers | Tie ledger accounts to the disclosure tables |

#### Forensic Analytical Tests

1. **Reasonableness of the offset ratio.** Real hedges show some noise. Ratios clustering at exactly 100% across many periods warrant inquiry into whether the "hedged item" fair value was backed into from the derivative value.
2. **Trade-to-designation timeline analysis.** Tabulate trade date, documentation date, approval date, and first effectiveness test date.
3. **Reperformance.** Recalculate the benchmark-rate component of the hedged item with an independent discount curve and compare to reported basis adjustments.
4. **Roll-forward of basis adjustments.** Opening balance + period adjustment − amortization − derecognition should equal the closing balance and the disclosed cumulative adjustment.
5. **Counterparty confirmation.** Obtain direct confirmation of notional, terms, and mark-to-market values.
6. **Policy-to-practice comparison.** Compare the documented hedging policy and board-approved limits with actual hedges executed.
7. **Earnings sensitivity.** Test whether hedge gains and losses systematically fall in periods when earnings targets or covenant thresholds were at risk.

### Common Pitfalls

- Failing to adjust the hedged item's carrying amount, leaving the swap's gain as unmatched volatility.
- Measuring the hedged item's fair value change at the full discount rate instead of the **hedged risk only** (for example, including credit spread movements).
- Applying the shortcut method when the swap has a nonzero fair value at inception or mismatched terms.
- Neglecting to amortize basis adjustments after discontinuation.
- Ignoring counterparty credit risk (credit valuation adjustments) in the derivative's fair value, which creates ineffectiveness that must be recognized.
- Mixing up cash flow hedge presentation (effective portion deferred in OCI) with fair value hedge presentation (no OCI deferral, except for the FVOCI equity case under IFRS 9).
- Treating voluntary de-designation as a free choice under IFRS 9.

### Key Points

- A fair value hedge offsets exposure to **changes in fair value**, typically of fixed-rate instruments, inventories, or firm commitments.
- Both the derivative and the hedged item (for the hedged risk) are recognized in **profit or loss**, so effective hedges produce offsetting entries and net earnings impact equals ineffectiveness.
- The hedged item's **carrying amount is adjusted** (basis adjustment), and that adjustment is amortized once hedging ends.
- Eligibility, documentation, and effectiveness requirements differ between IFRS 9 (principle-based, economic relationship) and US GAAP (rules-based, ASU 2017-12 simplifications).
- Forensic review should concentrate on **documentation timing, shortcut method eligibility, valuation inputs, and patterns of designation and de-designation**.

### Conclusion

Fair value hedge accounting aligns the earnings recognition of derivatives with the exposures they offset, but it depends on strict qualification, valuation, and documentation discipline. For forensic accountants, each element (designation timing, eligible items and risks, effectiveness measurement, fair value inputs, and basis adjustment tracking) is a distinct control point where errors or manipulation can occur. Rigorous reperformance, independent valuation, and review of the hedge documentation trail remain the primary detection tools.

### Related Topics

- Cash Flow Hedges
- Net Investment Hedges in Foreign Operations
- Hedge Effectiveness Testing Methods
- Shortcut Method and Critical Terms Match
- Embedded Derivatives and Bifurcation
- Fair Value Measurement and the Fair Value Hierarchy
- Credit Valuation Adjustment and Debit Valuation Adjustment
- Macro Hedging and Portfolio Layer Method
- Benchmark Reference Rate Reform and Hedge Accounting
- Restatements Arising from Hedge Accounting Errors
- Disclosure Requirements for Derivatives and Hedging Activities
- Forensic Data Analytics for Derivative Portfolios
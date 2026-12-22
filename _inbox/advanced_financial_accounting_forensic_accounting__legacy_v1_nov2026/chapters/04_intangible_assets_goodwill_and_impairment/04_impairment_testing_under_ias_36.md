## Impairment Testing under IAS 36


### Scope and Authority Framework

IAS 36 *Impairment of Assets* prescribes the procedures an entity applies so that its assets are not carried at more than their recoverable amount. This reference covers:

- Scope and indicators
- The recoverable amount measurement model (fair value less costs of disposal and value in use)
- Cash-generating units and corporate assets
- The goodwill impairment test, including non-controlling interests
- Loss allocation and reversal
- Disclosures
- Interactions with other IFRS Accounting Standards
- Forensic indicators
- The status of the IASB's amendment project as of November 2026

All monetary amounts in the examples are in currency units (CU). Paragraph references are to IAS 36 unless stated. Application depends on facts, jurisdiction-specific endorsement, and the current text of the Standard, so verify specifics against the authoritative source.

### Objective and Core Principle

An asset is impaired when its carrying amount exceeds its recoverable amount. When that occurs, the entity reduces the carrying amount to the recoverable amount and recognizes an impairment loss.

$$\text{Impairment loss} = \max\big(0,\; CA - RA\big)$$



$$RA = \max\big(FVLCOD,\; VIU\big)$$

Where:

- $CA$ is the carrying amount (after depreciation, amortization, and prior impairment)
- $RA$ is the recoverable amount
- $FVLCOD$ is fair value less costs of disposal
- $VIU$ is value in use, the present value of the future cash flows expected from continuing use and ultimate disposal

An entity need not compute both measures. If either one exceeds the carrying amount, the asset is not impaired and the other need not be estimated (para 19).

### Scope

IAS 36 applies to most non-financial assets and to investments in subsidiaries, joint ventures, and associates. It applies, among others, to:

- Property, plant and equipment (IAS 16), including revalued assets
- Intangible assets (IAS 38), including goodwill
- Right-of-use assets (IFRS 16)
- Investment property carried at cost (IAS 40)
- Goodwill arising in business combinations (IFRS 3)
- Investments in subsidiaries, joint ventures, and associates, subject to the equity-method rules described below

IAS 36 does not apply to the following, which are covered by their own Standards:

| Excluded asset | Governing Standard |
| --- | --- |
| Inventories | IAS 2 |
| Contract assets and costs to obtain or fulfil a contract | IFRS 15 |
| Deferred tax assets | IAS 12 |
| Assets arising from employee benefits | IAS 19 |
| Financial assets within the scope of IFRS 9 | IFRS 9 |
| Investment property measured at fair value | IAS 40 |
| Biological assets measured at fair value less costs to sell | IAS 41 |
| Deferred acquisition costs and insurance contract assets | IFRS 17 |
| Non-current assets (or disposal groups) classified as held for sale | IFRS 5 |

### Key Definitions

| Term | Meaning |
| --- | --- |
| Carrying amount | Amount at which an asset is recognized after deducting accumulated depreciation or amortization and accumulated impairment losses |
| Fair value less costs of disposal | Fair value under IFRS 13 (an exit price between market participants at the measurement date) less incremental costs directly attributable to disposal |
| Value in use | Present value of the future cash flows expected to be derived from an asset or cash-generating unit |
| Cash-generating unit (CGU) | Smallest identifiable group of assets that generates cash inflows largely independent of the cash inflows from other assets or groups of assets |
| Corporate assets | Assets other than goodwill that contribute to future cash flows of both the CGU under review and other CGUs, such as headquarters buildings or central IT |
| Recoverable amount | Higher of FVLCOD and VIU |
| Depreciable amount | Cost of an asset (or substitute) less its residual value |

### When to Test

#### Indicator-Based Assessment

At the end of each reporting period, an entity assesses whether there is any indication that an asset may be impaired (para 9). If there is, it estimates the recoverable amount.

**Minimum sources of information (para 12):**

| Category | Examples |
| --- | --- |
| External | Significant decline in an asset's market value; adverse changes in the technological, market, economic, or legal environment; increases in market interest rates or other market rates of return likely to affect the discount rate; carrying amount of the entity's net assets exceeding its market capitalization |
| Internal | Evidence of obsolescence or physical damage; significant adverse changes in the extent or manner of use (idle assets, plans to discontinue or restructure, plans to dispose before the previously expected date, reassessing useful life as finite); evidence from internal reporting that economic performance is, or will be, worse than expected |
| Investments in subsidiaries, JVs, associates (separate financial statements) | Dividend exceeds the total comprehensive income of the investee in the period, or the carrying amount of the investment exceeds the carrying amount of the investee's net assets (including goodwill) in the consolidated statements |

The list is not exhaustive. An increase in market interest rates does not automatically require a recalculation of value in use, for example when the discount rate is based on long-term rates that have not moved (para 16). If a previous calculation shows substantial headroom, and subsequent events are unlikely to eliminate it, no new estimate is needed (para 15).

#### Mandatory Annual Tests

The following must be tested annually regardless of indicators (para 10):

- Goodwill acquired in a business combination (tested at the level of the CGU or group of CGUs to which it is allocated)
- Intangible assets with an indefinite useful life
- Intangible assets not yet available for use

The annual test may be performed at any time during the year provided it is performed at the same time every year. Different CGUs may be tested at different times (paras 96 and 97). An intangible asset first recognized during the current year is tested before the end of that year.

**Carry-forward of a prior calculation (paras 24 and 99).** The most recent detailed recoverable amount calculation may be used in the current period for the annual test if all of the following hold:

- The assets and liabilities of the CGU have not changed significantly.
- The prior calculation produced a recoverable amount substantially above the carrying amount.
- Based on an analysis of events and circumstances, the likelihood that current recoverable amount is below carrying amount is remote.

**Interim reporting.** Under IAS 34 and IFRIC 10, an impairment loss recognized on goodwill in an interim period cannot be reversed in a subsequent interim or annual period.

**Testing flow:**

```mermaid
flowchart TD
    A["End of reporting period"] --> B{"Goodwill, indefinite-life intangible, or intangible not yet available for use?"}
    B -->|Yes| C["Mandatory annual test plus tests on indicators"]
    B -->|No| D{"Any indication of impairment?"}
    D -->|No| E["No test required"]
    D -->|Yes| F["Estimate recoverable amount"]
    C --> F
    F --> G{"Asset generates largely independent cash inflows?"}
    G -->|Yes| H["Test the individual asset"]
    G -->|No| I["Identify the CGU and include allocated goodwill and corporate assets"]
    H --> J["Recoverable amount equals the higher of FVLCOD and VIU"]
    I --> J
    J --> K{"Carrying amount above recoverable amount?"}
    K -->|No| L["No impairment. Assess reversal indicators for previously impaired non-goodwill assets."]
    K -->|Yes| M["Recognize impairment loss"]
    M --> N["CGU: reduce goodwill first, then other assets pro rata subject to floors"]
```

### Measuring Recoverable Amount

#### Level of Measurement

Recoverable amount is determined for an individual asset unless the asset does not generate cash inflows that are largely independent of those from other assets or groups of assets. In that case recoverable amount is determined for the CGU to which the asset belongs (para 22). For an asset held for disposal, recoverable amount is typically close to FVLCOD, because the disposal proceeds dominate the cash flows. If there is no reason to believe VIU materially exceeds FVLCOD, FVLCOD may be used as recoverable amount (para 21).

#### Fair Value Less Costs of Disposal

FVLCOD uses IFRS 13 and so reflects the assumptions of market participants, not the entity's specific intentions.

- Costs of disposal include legal costs, stamp duty and similar transaction taxes, costs of removing the asset, and direct incremental costs to bring the asset into condition for sale.
- Termination benefits and costs associated with reducing or reorganizing a business after disposal are not costs of disposal (para 28).
- Where FVLCOD is estimated using a discounted cash flow technique, the inputs follow market-participant assumptions and are classified in the IFRS 13 fair value hierarchy. Level 3 classification is common for CGUs.

#### Value in Use: Elements

The following elements are reflected in the calculation (para 30):

1. An estimate of the future cash flows the entity expects to derive from the asset
2. Expectations about possible variations in the amount or timing of those cash flows
3. The time value of money, represented by the current market risk-free rate
4. The price for bearing the uncertainty inherent in the asset
5. Other factors, such as illiquidity, that market participants would reflect

#### Cash Flow Projections (para 33)

- Reasonable and supportable assumptions representing management's best estimate of the range of economic conditions over the asset's remaining life, with greater weight on external evidence.
- Based on the most recent budgets and forecasts approved by management, covering a maximum of five years unless a longer period can be justified.
- Cash flows beyond the explicit period are extrapolated using a steady or declining growth rate, unless an increasing rate can be justified. The rate may not exceed the long-term average growth rate for the products, industries, or countries in which the entity operates, or for the market in which the asset is used, unless a higher rate can be justified.
- Management assesses the reasonableness of assumptions by examining the causes of differences between past cash flow projections and actual cash flows (para 34).

#### What to Include and Exclude

| Item | Treatment under the current Standard |
| --- | --- |
| Cash inflows from continuing use | Included |
| Cash outflows necessarily incurred to generate inflows, including directly attributable overheads and overheads that can be allocated on a reasonable and consistent basis | Included |
| Net cash flows from disposal at the end of useful life | Included |
| Capital expenditure required to maintain the asset's performance | Included |
| Future restructuring to which the entity is not yet committed | Excluded (para 44) |
| Future capital expenditure that improves or enhances performance beyond its current standard | Excluded (para 44) |
| Financing cash flows | Excluded (para 50) |
| Income tax receipts and payments | Excluded (para 50) |
| Foreign currency cash flows | Estimated in the currency in which they are generated, discounted at a rate appropriate for that currency, then translated at the spot rate at the date of the VIU calculation (para 54) |
| Internal transfer prices | Use management's best estimate of the arm's-length prices that could be achieved (para 70) |
| Recognized liabilities | Excluded from the CGU carrying amount, unless recoverable amount cannot be determined without them. Where liabilities are included, the cash flows and carrying amount must be treated consistently (para 76) |

#### The Discount Rate

The discount rate is a pre-tax rate reflecting current market assessments of the time value of money and the risks specific to the asset for which future cash flow estimates have not been adjusted (para 55).

- It is independent of the entity's capital structure and of how the entity financed the asset.
- Starting points include the entity's weighted average cost of capital, its incremental borrowing rate, and other market borrowing rates. These are adjusted to reflect the specific risks of the cash flows (country, currency, price, and cash-flow risk) and to avoid double counting risks already reflected in the cash flows (para 56).
- A pre-tax rate is derived by the rate that would result in the same value in use as discounting post-tax cash flows at a post-tax rate. Where the cash flows and the tax basis are simple, a rough approximation is:

$$r_{pre} \approx \frac{r_{post}}{1 - t}$$

The approximation applies to a perpetuity with no tax-basis timing differences. In general, the pre-tax rate is found iteratively.

**Example: Pre-Tax Rate Derivation**

An asset generates a perpetual pre-tax cash flow of CU100, a post-tax cash flow of CU70 (tax rate 30%), and the post-tax market rate is 8%.

$$VIU = \frac{70}{0.08} = 875
\qquad
r_{pre} = \frac{100}{875} = 11.43\%$$

This agrees with $0.08 / (1 - 0.30) = 11.43\%$.

#### Present Value Formula

$$VIU = \sum_{t=1}^{n}\frac{CF_t}{(1+r)^t} + \frac{TV_n}{(1+r)^n}
\qquad
TV_n = \frac{CF_{n}(1+g)}{r-g}$$

Where $CF_t$ is the pre-tax cash flow in year $t$, $r$ is the pre-tax discount rate, $g$ is the long-term growth rate, and $TV_n$ is the terminal value at the end of the explicit forecast.

### Cash-Generating Units

#### Identification

If an asset does not generate largely independent cash inflows, the entity determines the CGU to which it belongs. Judgment factors (paras 69 and 70):

- How management monitors operations (by product lines, businesses, individual locations, districts, or regions)
- How management makes decisions about continuing or disposing of assets and operations
- Whether an active market exists for the output of the asset or group of assets, even if some or all of the output is used internally

CGUs are identified consistently from period to period for the same asset or types of assets, unless a change is justified (para 72).

#### Carrying Amount of a CGU

The carrying amount includes assets that can be attributed directly, or allocated on a reasonable and consistent basis, to the CGU and that will generate the future cash inflows used in determining VIU (para 75). Recognized liabilities are excluded unless recoverable amount cannot be determined without considering them (para 76). For example, a decommissioning obligation may be included in both the carrying amount and in the cash flow estimate so that the comparison is on a consistent basis.

#### Corporate Assets (paras 100 to 108)

- If a portion of the carrying amount of a corporate asset can be allocated to a CGU on a reasonable and consistent basis, the CGU is tested including that allocated portion.
- If it cannot, a two-level test applies. First the CGU is tested without the corporate asset. Then the smallest group of CGUs to which a portion of the corporate asset can be allocated reasonably and consistently is tested, including the allocated portion.

### Goodwill Impairment Testing

#### Allocation of Goodwill (para 80)

For impairment testing, goodwill acquired in a business combination is allocated from the acquisition date to each of the acquirer's CGUs or groups of CGUs expected to benefit from the synergies of the combination, whether or not other assets or liabilities of the acquiree are assigned to those units. Each unit or group to which goodwill is allocated must:

- Represent the lowest level within the entity at which goodwill is monitored for internal management purposes, and
- Not be larger than an operating segment determined under IFRS 8 before aggregation.

If the initial allocation cannot be completed before the end of the annual period in which the combination occurs, it must be completed before the end of the first annual period beginning after the acquisition date (para 84).

#### Testing (para 90)

A CGU (or group) to which goodwill has been allocated is tested for impairment annually, and whenever there is an indication that the unit may be impaired, by comparing the carrying amount of the unit, including goodwill, to its recoverable amount.

**Order of testing (paras 97 to 98).** When a CGU containing goodwill also contains other assets that are individually tested (for example an indefinite-life intangible asset), the other assets are tested first and any impairment loss recognized. Then the CGU including goodwill is tested.

#### Disposals and Reorganizations

- **Disposal of an operation within a goodwill-bearing CGU.** Goodwill associated with the operation is included in its carrying amount when determining the gain or loss on disposal, measured on the basis of the relative values of the operation disposed of and the portion of the CGU retained, unless the entity demonstrates another method is better (para 86).
- **Reorganization that changes the composition of CGUs.** Goodwill is reallocated to the affected units on a relative value basis (para 87).

#### Goodwill and Foreign Operations

Goodwill arising on the acquisition of a foreign operation is treated as an asset of that foreign operation and is expressed in its functional currency, translated at the closing rate under IAS 21. The impairment test is performed in the functional currency of the foreign operation.

#### Non-Controlling Interests and Partial Goodwill (Appendix C)

When the non-controlling interest (NCI) was measured at its proportionate share of identifiable net assets, recognized goodwill relates only to the parent's share. To compare like with like, the carrying amount of the CGU is notionally grossed up for the goodwill attributable to the NCI before comparing with recoverable amount.

- Any impairment loss is first allocated to goodwill, including the notional goodwill attributable to the NCI.
- Only the portion of the goodwill impairment attributable to the parent is recognized, because goodwill attributable to the NCI was never recognized.
- The impairment loss recognized on other assets is allocated between the parent and the NCI according to their profit-sharing rights.

**Example: Partial Goodwill Gross-Up**

A parent holds 80% of a subsidiary CGU. The NCI (20%) was measured at its proportionate share of net identifiable assets, so recognized goodwill of CU200 is attributable to the parent only. Carrying amount of the CGU's identifiable net assets is CU1,000.

- Notional total goodwill: $200 / 0.80 = 250$
- Notional goodwill attributable to the NCI: $250 - 200 = 50$
- Carrying amount for the test: $1{,}000 + 250 = 1{,}250$

**Output**

| Recoverable amount | Total loss | Allocated to goodwill | Recognized goodwill loss (parent 80%) | Unrecognized (NCI share) | Loss on other assets |
| --- | --- | --- | --- | --- | --- |
| CU1,100 | 150 | 150 | 120 | 30 | 0 |
| CU1,000 | 250 | 250 | 200 | 50 | 0 |

In the second case the recognized goodwill balance of CU200 is eliminated entirely, and the notional CU50 attributable to the NCI is not recognized.

### Recognizing and Measuring Impairment Losses

#### Individual Assets

An impairment loss is recognized immediately in profit or loss, unless the asset is carried at a revalued amount under another Standard, in which case the loss is treated as a revaluation decrease (paras 60 and 61). A revaluation decrease is charged against any revaluation surplus for that same asset in other comprehensive income, and any excess goes to profit or loss. After recognition, the depreciation or amortization charge is adjusted for future periods to allocate the revised carrying amount, less any residual value, over the remaining life (para 63). A liability is recognized for an impairment loss only if another Standard requires it (para 62).

#### Cash-Generating Units (paras 104 and 105)

An impairment loss for a CGU is allocated to reduce the carrying amount of the assets of the unit in the following order:

1. First, goodwill allocated to the CGU
2. Then, the other assets of the unit pro rata on the basis of the carrying amount of each asset

The carrying amount of an individual asset is not reduced below the highest of:

- Its FVLCOD, if measurable
- Its VIU, if determinable
- Zero

Any loss that cannot be allocated to an asset because of this floor is allocated pro rata to the other assets in the unit.

$$L_i = L_{rem}\times\frac{CA_i}{\sum_j CA_j}
\quad\text{subject to}\quad CA_i - L_i \ge \max\big(FVLCOD_i,\; VIU_i,\; 0\big)$$

where $L_{rem}$ is the loss remaining after goodwill has been eliminated, and the sum is taken over the assets still eligible to absorb loss.

**Loss allocation flow:**

```mermaid
flowchart TD
    A["CGU carrying amount exceeds recoverable amount"] --> B["Loss = carrying amount minus recoverable amount"]
    B --> C["Step 1: reduce goodwill allocated to the CGU"]
    C --> D{"Loss remaining after goodwill?"}
    D -->|No| E["Stop. Other assets unchanged."]
    D -->|Yes| F["Step 2: allocate remainder pro rata to other assets by carrying amount"]
    F --> G{"Any asset would fall below the higher of FVLCOD, VIU, and zero?"}
    G -->|No| H["Allocation complete"]
    G -->|Yes| I["Cap that asset at its floor and reallocate the excess pro rata to remaining assets"]
    I --> F
```

**Example: CGU Loss Allocation with a Floor**

A CGU has the following assets:

| Asset | Carrying amount (CU) | Individual floor (FVLCOD) |
| --- | --- | --- |
| Goodwill | 100 | n/a |
| Building | 300 | not determinable |
| Machinery | 400 | not determinable |
| Finite-life intangible | 200 | 190 |
| **Total** | **1,000** |  |

Recoverable amount of the CGU is CU800, so the loss is CU200.

1. Goodwill absorbs CU100. CU100 remains.
2. Pro rata on CU900 (300 + 400 + 200): Building 33.33; Machinery 44.44; Intangible 22.22.
3. The intangible can only be reduced by CU10 (200 − 190). The excess of CU12.22 is reallocated pro rata to the building and machinery in the ratio 300:400 (5.24 and 6.98).

**Output**

| Asset | Carrying before | Loss allocated | Carrying after |
| --- | --- | --- | --- |
| Goodwill | 100.0 | 100.0 | 0.0 |
| Building | 300.0 | 38.57 | 261.43 |
| Machinery | 400.0 | 51.43 | 348.57 |
| Intangible | 200.0 | 10.0 | 190.0 |
| **Total** | **1,000.0** | **200.0** | **800.0** |

### Complete Worked Example: Value in Use of a CGU with Goodwill

A retail CGU has the following carrying amounts at the reporting date:

| Component | Carrying amount (CU) |
| --- | --- |
| Property, plant and equipment | 560 |
| Finite-life intangible assets | 150 |
| Net working capital | 140 |
| **Identifiable net operating assets** | **850** |
| Goodwill | 250 |
| **Carrying amount of the CGU** | **1,100** |

Management-approved pre-tax cash flows for the next five years are 80, 85, 90, 95, and 100. The long-term growth rate is 2% (consistent with the long-term average for the market). The pre-tax discount rate is 11%. FVLCOD is estimated at CU940.

**Calculation of value in use at 11%:**

| Year | Cash flow | Discount factor | Present value |
| --- | --- | --- | --- |
| 1 | 80 | 0.9009 | 72.07 |
| 2 | 85 | 0.8116 | 68.99 |
| 3 | 90 | 0.7312 | 65.81 |
| 4 | 95 | 0.6587 | 62.58 |
| 5 | 100 | 0.5935 | 59.35 |
| **Sum of explicit years** |  |  | **328.79** |

Terminal value at end of year 5:

$$TV_5 = \frac{100 \times 1.02}{0.11 - 0.02} = 1{,}133.33
\qquad
PV(TV_5) = 1{,}133.33 \times 0.5935 = 672.58$$



$$VIU = 328.79 + 672.58 = 1{,}001.4$$

**Output**

| Step | Amount (CU) |
| --- | --- |
| Value in use | 1,001.4 |
| FVLCOD | 940.0 |
| Recoverable amount (higher) | 1,001.4 |
| Carrying amount | 1,100.0 |
| **Impairment loss** | **98.6** |
| Allocated to goodwill | 98.6 |
| Goodwill after impairment | 151.4 |

The terminal value represents about 67% of value in use ($672.58 / 1{,}001.4$), which is typical and explains why the long-term growth and discount rate assumptions dominate the result.

**Sensitivity analysis:**

| Variable | Value | VIU (CU) | Headroom / (shortfall) vs. carrying amount of 1,100 |
| --- | --- | --- | --- |
| Discount rate (g = 2%) | 10% | 1,129.2 | 29.2 |
| Discount rate (g = 2%) | 11% | 1,001.4 | (98.6) |
| Discount rate (g = 2%) | 12% | 899.1 | (200.9) |
| Growth rate (r = 11%) | 1% | 928.2 | (171.8) |
| Growth rate (r = 11%) | 2% | 1,001.4 | (98.6) |
| Growth rate (r = 11%) | 3% | 1,092.9 | (7.1) |

The break-even discount rate (where VIU equals CU1,100) is approximately 10.2% by linear interpolation between the 10% and 11% results. A roughly 0.8 percentage point change in the discount rate flips the conclusion, which is the type of sensitivity that paragraph 134(f) disclosure is designed to expose when a reasonably possible change in a key assumption would cause impairment.

### Reversal of Impairment Losses

#### Assets Other Than Goodwill (paras 110 to 123)

At each reporting date, an entity assesses whether there is any indication that an impairment loss recognized in prior periods for an asset other than goodwill may no longer exist or may have decreased. The indicators mirror those for impairment (para 111). If such an indication exists, the entity estimates the recoverable amount.

- A reversal is recognized only if there has been a change in the estimates used to determine the recoverable amount since the last impairment loss was recognized (para 114).
- The carrying amount is increased to the recoverable amount, but not above the carrying amount that would have been determined (net of depreciation or amortization) had no impairment loss been recognized (para 117).
- The reversal is recognized in profit or loss, unless the asset is carried at a revalued amount, in which case it is treated as a revaluation increase.
- For a CGU, the reversal is allocated to the assets of the unit, except goodwill, pro rata to their carrying amounts, subject to the same cap per asset (paras 122 and 123).
- After a reversal, depreciation is adjusted for future periods (para 121).

#### Goodwill

An impairment loss recognized for goodwill is never reversed in a subsequent period (para 124). The rationale is that any subsequent increase in recoverable amount is likely to be an increase in internally generated goodwill, which is not recognized.

**Example: Reversal Cap**

A machine costs CU100, has a 10-year life and no residual value. Depreciation is CU10 per year.

- End of year 3: carrying amount is CU70. Recoverable amount is CU50. Impairment loss is CU20.
- Remaining life is 7 years, so annual depreciation becomes $50 / 7 = 7.14$.
- End of year 5: carrying amount is $50 - 2 \times 7.14 = 35.71$. Recoverable amount has risen to CU60.
- Carrying amount had there been no impairment: $100 - 5 \times 10 = 50$.

**Output**

| Measure | Amount (CU) |
| --- | --- |
| Carrying amount before reversal | 35.71 |
| Recoverable amount | 60.00 |
| Cap (carrying amount without impairment) | 50.00 |
| **Reversal recognized** | **14.29** |

The reversal is limited to CU14.29 and not to the full CU24.29 difference to recoverable amount.

### Journal Entries

| Event | Entry |
| --- | --- |
| Impairment of an asset carried at cost | Dr Impairment loss (profit or loss); Cr Accumulated impairment losses (or the asset) |
| Impairment of a CGU | Dr Impairment loss; Cr Goodwill, then Cr other assets as allocated |
| Impairment of a revalued asset | Dr Revaluation surplus (OCI) up to the surplus held for that asset; Dr Impairment loss for the excess; Cr Asset |
| Reversal (cost model) | Dr Asset (or accumulated impairment losses); Cr Reversal of impairment loss (profit or loss) |
| Reversal (revalued asset) | Dr Asset; Cr Revaluation surplus (OCI), except to the extent it reverses a loss previously recognized in profit or loss |
| Tax effect | Dr or Cr Deferred tax per IAS 12 for the temporary difference changes created by the loss or reversal |

### Disclosure Requirements (paras 126 to 137)

**By class of assets and by reportable segment (IFRS 8 entities):**

- Impairment losses and reversals recognized in profit or loss and the line items in which they are included
- Impairment losses and reversals recognized in other comprehensive income

**For each material impairment loss or reversal on an individual asset (including goodwill) or CGU (para 130):**

- The events and circumstances that led to the recognition or reversal
- The amount recognized
- The nature of the asset or a description of the CGU (and the amounts by class and segment), including any change in aggregation since the previous estimate
- The recoverable amount and whether it is FVLCOD or VIU
- If FVLCOD: the level of the IFRS 13 hierarchy, the valuation technique, the key assumptions, and the discount rate used if a present value technique applies
- If VIU: the discount rate(s) used in the current and previous estimates

**For each CGU (or group) with significant goodwill or indefinite-life intangible assets (para 134):**

| Disclosure | Content |
| --- | --- |
| Carrying amounts | Goodwill and indefinite-life intangible carrying amounts allocated to the unit |
| Basis | Whether recoverable amount is based on VIU or FVLCOD |
| If VIU | Key assumptions and how determined; basis for the cash flow projections and the period covered; growth rate used to extrapolate beyond the budget; discount rate(s) applied |
| If FVLCOD | Valuation technique; key assumptions; hierarchy level; changes in technique and why; if present value technique, cash flow period, growth rate, and discount rate |
| Sensitivity | If a reasonably possible change in a key assumption would cause carrying amount to exceed recoverable amount: the headroom, the value assigned to the key assumption, and the amount by which the value assigned must change for recoverable amount to equal carrying amount |

A 2013 narrow-scope amendment (Recoverable Amount Disclosures for Non-Financial Assets) corrected an unintended consequence of IFRS 13 by confining the recoverable amount disclosures to periods in which an impairment loss was recognized or reversed.

### Interactions with Other Standards and Specific Situations

| Area | Treatment |
| --- | --- |
| Held for sale (IFRS 5) | Non-current assets and disposal groups held for sale are measured at the lower of carrying amount and fair value less costs to sell and are outside IAS 36. Assets are tested under IAS 36 before classification. |
| Equity-method investments (IAS 28) | Goodwill is included in the investment's carrying amount and is not separately recognized or tested. After applying IFRS 9 impairment indicators, the whole carrying amount is tested as a single asset by comparing its recoverable amount to its carrying amount. A reversal is permitted to the extent recoverable amount subsequently increases, because goodwill is not separately recognized. |
| Right-of-use assets (IFRS 16) | IAS 36 applies. IAS 36 does not specify how to treat lease liabilities in the CGU. Practice either excludes lease payments from cash flows and lease liabilities from the carrying amount, or includes lease payments and deducts lease liabilities. The key requirement is consistency between cash flows and carrying amount [Inference: practice varies]. |
| Deferred tax (IAS 12) | Deferred tax assets are outside the scope of IAS 36 and cash flows are pre-tax. Where goodwill has been grossed up for deferred tax on acquisition fair value adjustments, entities commonly adjust for it so the carrying amount and recoverable amount are comparable [Inference: practice varies]. |
| Provisions (IAS 37) | An impairment loss does not itself create a liability. A liability arises only if required by another Standard, such as for an onerous contract. |
| Exploration and evaluation assets (IFRS 6) | IFRS 6 specifies when to test and permits aggregation of CGUs at a level not larger than an operating segment. Measurement follows IAS 36. |
| Climate-related and other uncertainties | Cash flows, discount rates, useful lives, and the disclosure of key assumptions should be consistent with the entity's other communications and the information used in the financial statements, to the extent material. |

### Comparison with U.S. GAAP

| Feature | IAS 36 | U.S. GAAP (ASC 350 and ASC 360) |
| --- | --- | --- |
| Long-lived assets | One-step: compare carrying amount to recoverable amount | Two-step: recoverability test on undiscounted cash flows, then measure loss at fair value |
| Measurement basis | Higher of FVLCOD and VIU | Fair value (long-lived assets); fair value of reporting unit (goodwill) |
| Goodwill allocation unit | CGU or group, not larger than an operating segment | Reporting unit |
| Goodwill annual test | Mandatory, no qualitative bypass | Annual, with optional qualitative assessment |
| Reversal of losses | Permitted for non-goodwill assets, prohibited for goodwill | Prohibited |
| Discount rate in value in use | Pre-tax (current text) | Not applicable (fair value uses market-participant inputs) |
| Partial goodwill | Option (NCI at fair value or at proportionate share) | Not available (NCI at fair value) |

### Forensic Accounting Perspective

Recoverable amount estimates are among the most judgment-intensive and manipulable numbers in IFRS financial statements. Typical indicators and procedures:

| Red flag | Mechanism | Forensic procedure |
| --- | --- | --- |
| Discount rate not tied to market evidence | Understated WACC or arbitrary specific-risk adjustments inflate VIU | Rebuild the rate (risk-free rate, equity risk premium, beta, debt cost, capital structure); compare to peers and broker reports; test consistency across periods |
| Hockey-stick forecasts | Management-approved budgets assume sharp near-term recovery after missing prior budgets | Back-test prior-period forecasts against actual results (para 34) |
| Explicit forecast longer than five years without justification | Lengthens the period before an unsupported terminal growth rate applies | Obtain the justification and compare it to industry life cycles |
| Terminal growth above long-term market growth | Terminal value is typically 60 to 80 percent of VIU | Compare to long-term nominal GDP and industry growth; run sensitivity |
| Cash flows inconsistent with carrying amount | Including uncommitted restructuring or enhancement benefits, double counting working capital, mixing pre-tax and post-tax flows | Reconcile cash flow components to the assets included in the CGU |
| CGU aggregation to hide losses | Combining a loss-making unit with a strong unit so headroom offsets shortfall | Compare the CGU structure to IFRS 8 segment reporting, internal management reports, and prior-period definitions |
| Goodwill allocated at an overly high level | Large high-headroom groups absorb goodwill from underperforming businesses | Examine the monitoring level and the synergy rationale at acquisition |
| Market capitalization below net assets with no impairment | Indicator ignored or explained away | Reconcile aggregate recoverable amounts to market capitalization and net debt |
| Reversals timed to smooth earnings | Reversal of previously recognized losses on non-goodwill assets in a weak year | Compare reversal timing and size to earnings targets; examine the change in estimates supporting the reversal |
| Inadequate sensitivity disclosure | Omitting key assumptions or headroom for CGUs near the break-even point | Compare disclosures to paragraph 134 and to peers; recompute break-even values |

**Example: CGU Aggregation Masking a Loss**

| CGU | Carrying amount (CU) | Recoverable amount (CU) | Headroom / (shortfall) |
| --- | --- | --- | --- |
| A | 500 | 420 | (80) |
| B | 300 | 450 | 150 |
| Combined | 800 | 870 | 70 |

Testing separately yields an impairment loss of CU80 on CGU A. Testing the two as a single unit shows headroom of CU70 and no loss. Headroom in one unit cannot offset a shortfall in another unless they are genuinely a single CGU, so any unexplained change in the grouping near a period of deterioration warrants investigation.

**Market-implied reasonableness check:**

$$\text{Implied ratio} = \frac{\sum RA_{CGU} - \text{Net debt (and other adjustments)}}{\text{Market capitalization}}$$

A ratio materially above 1.0 without a documented control premium or other explanation suggests that recoverable amounts may be overstated.

**Evidence sources.** Board and audit committee papers, budgets and forecasts approved by management, valuation specialist reports and engagement terms, segment reporting packs, covenant compliance models, incentive plan targets, and correspondence with regulators. Regulators such as ESMA and national enforcers repeatedly highlight impairment testing, discount rate consistency, and disclosure of key assumptions in their enforcement priorities and thematic reviews. Consult the current publications for specifics.

### Current Standard-Setting Developments (as of November 2026)

The IASB's project on goodwill and impairment is not yet complete, so the requirements in this reference remain those of the current IAS 36 text.

- The IASB issued the Exposure Draft Business Combinations—Disclosures, Goodwill and Impairment on 14 March 2024, proposing amendments to IFRS 3 and IAS 36 that primarily relate to the disclosure requirements in IFRS 3 and the impairment test in IAS 36. [ey](https://ey.com/en_gl/ifrs-technical-resources/iasb-proposes-amendments-to-ifrs-3-and-ias-36)
- The proposed IAS 36 changes included targeted improvements to the requirements for calculating value in use. Documented summaries of the Exposure Draft indicate these would permit the inclusion of cash flows from future restructuring and asset enhancement and the use of post-tax inputs [Unverified: confirm the final decisions]. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/january/iasb/ap18g-plan-for-redeliberations.pdf)
- Another proposal addresses how goodwill is allocated to CGUs, aligning the level with how the entity reports internally and manages its operations, which is the stated intent of IAS 36. The IASB tentatively decided to retain the proposals to clarify the allocation of goodwill to CGUs, with tentative decisions on the other IAS 36 amendments made during 2025 and 2026. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)[ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/july/iasb/ap18b-whether-retain-other-proposals.pdf)
- The IASB has previously concluded that developing a different impairment test that is significantly more effective at recognizing goodwill impairment at a reasonable cost is not feasible. The Board has not proposed reintroducing goodwill amortization. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/december/iasb/ap18a-allocating-goodwill-cgus.pdf)
- At its meeting on 23 September 2026, the IASB discussed what type of information to require about the subsequent performance of a business combination, and was not asked to make decisions. Earlier staff plans had expected final amendments in the fourth quarter of 2026. [Inference: given the status of the remaining deliberations, the timing of the final amendments may slip.] [ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/goodwill-and-impairment.html)[ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2025/november/ac/ap4-update-iasb-activities.pdf)

Entities should monitor the project and, once amendments are issued, evaluate transition provisions and effective dates before changing their testing methodology.

### Practical Documentation Checklist

- Documented CGU identification, including rationale and consistency with prior periods
- Goodwill allocation memorandum, including synergy rationale and the lowest monitoring level
- Indicator assessment at each reporting date, with evidence for each category in paragraph 12
- Approved budgets and forecasts, with a variance analysis against prior-period projections
- Discount rate build-up, including peer analysis and treatment of specific risks
- Terminal growth support and comparison to long-term market growth
- Consistency review between cash flows and carrying amounts (tax, working capital, leases, provisions, corporate assets)
- Sensitivity and break-even analysis for each CGU with significant goodwill or indefinite-life intangibles
- Reconciliation of aggregate recoverable amounts to market capitalization
- Disclosure drafting against paragraphs 130 and 134

### Common Pitfalls

- Applying a post-tax discount rate to pre-tax cash flows, or the reverse
- Including cash flows from uncommitted restructuring or enhancement under the current text
- Using budgets older than those most recently approved by management
- Failing to test intangible assets not yet available for use annually
- Reversing a goodwill impairment loss
- Reversing a loss above the cap based on the carrying amount that would have existed without impairment
- Allocating the loss pro rata before reducing goodwill
- Ignoring the individual asset floor when allocating loss within a CGU
- Omitting the notional goodwill gross-up when NCI was measured at proportionate share
- Changing CGU definitions without documented justification
- Omitting the sensitivity disclosure when a reasonably possible change would produce impairment

**Key Points**

- Recoverable amount is the higher of FVLCOD and VIU, and the test compares it to carrying amount at the level of the individual asset or CGU.
- Goodwill, indefinite-life intangibles, and intangibles not yet available for use are tested annually, and other assets are tested when indicators exist.
- VIU uses pre-tax cash flows based on management-approved budgets (generally not more than five years), a steady or declining long-term growth rate, and a pre-tax discount rate reflecting market assessments, excluding financing and tax cash flows.
- CGU losses are allocated first to goodwill, then pro rata to other assets, with each asset floored at the highest of its FVLCOD, its VIU, and zero.
- Impairment losses on non-goodwill assets may be reversed up to the carrying amount that would have existed without impairment, and goodwill impairment is never reversed.
- When NCI is measured at proportionate share, the CGU is grossed up for notional goodwill, and only the parent's share of the goodwill loss is recognized.
- Disclosure of key assumptions, discount rates, growth rates, and sensitivity is central to the transparency of the estimate and to forensic review.
- The IASB's amendment project is still in redeliberation, so the current text applies.

**Conclusion**

IAS 36 requires a rigorous, judgment-intensive comparison between carrying amount and recoverable amount, and its value lies in disciplined application: coherent CGU identification, internally consistent cash flows and discount rates, a documented link to market evidence, and transparent disclosure of sensitivity. The same features make it a focal point for earnings management and enforcement attention, so practitioners and forensic examiners need to understand both the mechanics and the manipulation levers.

**Related Topics**

- Fair value measurement under IFRS 13 and valuation techniques for CGUs
- Business combinations under IFRS 3 and purchase price allocation
- Intangible assets under IAS 38, including indefinite-life assessments
- Segment reporting under IFRS 8 and its link to goodwill allocation
- Leases under IFRS 16 and impairment testing of right-of-use assets
- Income taxes under IAS 12 and deferred tax on acquired assets
- Equity-method accounting and impairment of investments in associates (IAS 28)
- Held-for-sale classification and discontinued operations (IFRS 5)
- Discount rate estimation: CAPM, WACC, and pre-tax rate derivation
- Regulatory enforcement themes and audit evidence for accounting estimates
- IASB project on Business Combinations—Disclosures, Goodwill and Impairment
## Straight Line and Declining Balance Depreciation

### Overview

Straight-line and declining balance depreciation represent the two most fundamental depreciation methodologies used in capital asset accounting and tax modeling, differing primarily in how they distribute an asset's depreciable cost across its useful life. This distinction is central to Make-or-Buy TCO analysis because the two methods produce materially different depreciation tax shield timing profiles, directly affecting the present value of a capital-intensive Make option's after-tax cash flows.

**Key Points**

- Straight-line depreciation allocates an equal expense amount to each period of the asset's useful life.
- Declining balance depreciation applies a fixed percentage rate to the asset's remaining (declining) book value each period, producing progressively smaller depreciation amounts over time.
- Both methods fully depreciate the asset (down to salvage value, or zero) by the end of its useful life, but they differ substantially in the *timing* of when that depreciation expense — and the associated tax shield — is recognized.

### Straight-Line Depreciation

#### Formula

$$Depreciation_t = \frac{Cost - Salvage\ Value}{Useful\ Life\ (n)}$$

This produces a constant depreciation expense $Depreciation_t$ for every period $t = 1, \ldots, n$.

#### Worked Example

A $400,000 piece of equipment with an estimated $40,000 salvage value and a 6-year useful life:

$$Depreciation_t = \frac{400{,}000 - 40{,}000}{6} = \$60{,}000\ per\ year$$

| Year | Depreciation Expense | Book Value (End of Year) |
| --- | --- | --- |
| 1 | 60,000 | 340,000 |
| 2 | 60,000 | 280,000 |
| 3 | 60,000 | 220,000 |
| 4 | 60,000 | 160,000 |
| 5 | 60,000 | 100,000 |
| 6 | 60,000 | 40,000 |

**Key Points**

- Straight-line's simplicity and predictability make it the most common method for financial statement reporting, since it produces a smooth, easily forecastable expense pattern.
- The constant depreciation expense translates into a constant depreciation tax shield each year: $Tax\ Shield_t = 60{,}000 \times T_c$, unchanging across the asset's life.

### Declining Balance Depreciation

#### Formula

$$Depreciation_t = Book\ Value_{t-1} \times Rate$$



$$Book\ Value_t = Book\ Value_{t-1} - Depreciation_t$$

The rate is commonly set as a multiple of the straight-line rate. **Double-Declining Balance (DDB)**, the most widely used variant, doubles the straight-line rate:

$$Rate_{DDB} = \frac{2}{Useful\ Life\ (n)}$$

Other common multiples include 150% declining balance ($Rate = 1.5/n$).

#### Worked Example (Double-Declining Balance)

Same $400,000 asset, 6-year life, $40,000 salvage value. $Rate_{DDB} = 2/6 = 33.33\%$.

| Year | Beginning Book Value | Depreciation (33.33%) | Ending Book Value |
| --- | --- | --- | --- |
| 1 | 400,000 | 133,320 | 266,680 |
| 2 | 266,680 | 88,880 | 177,800 |
| 3 | 177,800 | 59,257 | 118,543 |
| 4 | 118,543 | 39,505 | 79,038 |
| 5 | 79,038 | 26,306 | 52,732 |
| 6 | 52,732 | 12,732* | 40,000 |

*Year 6 depreciation is capped at 12,732 (rather than the full 33.33% rate, which would compute to 17,577) to avoid depreciating the asset below its $40,000 salvage value floor — a standard convention when applying declining balance methods.

**Key Points**

- Notice that depreciation expense declines each year under this method — front-loaded in years 1–2, tapering substantially by years 5–6 — the defining characteristic that distinguishes accelerated methods from straight-line.
- The salvage value floor requires an explicit check each period: if the standard rate calculation would reduce book value below salvage value, depreciation for that period must be limited to the amount that brings book value exactly to the salvage floor.
- In practice, many tax jurisdictions require (or permit) an automatic switch from declining balance to straight-line partway through the asset's life, once straight-line on the remaining book value and remaining life would yield a larger deduction than continuing the declining balance calculation — maximizing the taxpayer's allowable deduction while ensuring full depreciation by the end of the useful life. [Unverified — the specific switch-over mechanics, permissible rates, and salvage value treatment vary by jurisdiction and applicable tax code and should be confirmed against current rules for the relevant jurisdiction.]

### Side-by-Side Comparison

```mermaid
flowchart LR
    A[Same asset: Cost, Salvage,
Useful Life] --> B[Straight-Line Method]
    A --> C[Declining Balance Method]
    B --> D[Equal depreciation
expense every year]
    C --> E[High depreciation
in early years,
declining over time]
    D --> F[Constant annual
tax shield]
    E --> G[Front-loaded
tax shield]
    F --> H[Lower PV of total
tax shield stream]
    G --> I[Higher PV of total
tax shield stream]
```

| Characteristic | Straight-Line | Declining Balance |
| --- | --- | --- |
| Depreciation pattern | Constant each period | Front-loaded, declining each period |
| Calculation basis | Original depreciable cost (Cost − Salvage) | Current (declining) book value |
| Complexity | Simple, easy to forecast | Requires period-by-period book value tracking |
| Common use | Financial reporting (book depreciation) | Tax reporting, where permitted, to accelerate tax shield |
| PV of tax shield (same total, same $r$) | Lower | Higher |
| Terminal-year adjustment needed | No | Often yes (salvage floor or switch to straight-line) |

### Present Value Impact on Make-or-Buy Analysis

Because Make options frequently involve capital assets while Buy options are structured as pure operating expenses with no depreciation, the choice between straight-line and declining balance for the Make option's tax treatment directly affects the after-tax cost comparison.

**Worked Example — PV of Tax Shield Comparison**

Using the $400,000 asset above, $T_c = 25\%$, discount rate $r = 9\%$:

**Straight-line tax shield PV:**

$$PV = \sum_{t=1}^{6} \frac{60{,}000 \times 0.25}{(1.09)^t} = \sum_{t=1}^{6} \frac{15{,}000}{(1.09)^t} \approx 67{,}280$$

**Double-declining balance tax shield PV:**

| Year | Depreciation | Tax Shield (25%) | PV Factor (9%) | PV |
| --- | --- | --- | --- | --- |
| 1 | 133,320 | 33,330 | 0.9174 | 30,573 |
| 2 | 88,880 | 22,220 | 0.8417 | 18,702 |
| 3 | 59,257 | 14,814 | 0.7722 | 11,441 |
| 4 | 39,505 | 9,876 | 0.7084 | 6,996 |
| 5 | 26,306 | 6,577 | 0.6499 | 4,274 |
| 6 | 12,732 | 3,183 | 0.5963 | 1,898 |
| **Total** |  |  |  | **73,884** |

**Output**

$$PV_{Straight-Line} \approx \$67{,}280 \qquad PV_{Declining\ Balance} \approx \$73{,}884$$

Both methods produce the same total nominal tax shield ($90,000 total depreciable base × 25% = $90,000), but the declining balance method's front-loaded pattern yields a present value approximately **$6,600 higher** than straight-line — a direct benefit to the Make option's after-tax NPV purely from the timing of tax shield recognition, with no change to the asset's underlying pre-tax economics.

**Key Points**

- This present value advantage of accelerated depreciation increases with higher discount rates, since later cash flows are discounted more heavily — making the timing benefit of front-loaded tax shields more pronounced.
- When a jurisdiction's tax code permits a choice between depreciation methods, selecting the accelerated method (where consistent with tax compliance and the firm's broader tax planning strategy) generally improves the after-tax NPV of a capital-intensive Make option relative to using straight-line, all else equal.

### Key Modeling Considerations

- **Book vs. tax depreciation divergence**: A firm may use straight-line for financial statement (book) reporting while using an accelerated method for tax purposes, where jurisdictional rules permit — TCO cash flow analysis should use the **tax** depreciation schedule, since that determines actual cash tax savings.
- **Salvage value estimation**: Both methods require an estimated salvage value, though declining balance calculations often apply the salvage floor as a terminal constraint rather than as a component of the periodic formula itself (unlike straight-line, which subtracts salvage value directly in its formula).
- **Consistency across the comparison**: If a Make option's depreciation method assumption changes, the after-tax cash flows should be recalculated consistently rather than mixing partial-period assumptions from different methods.

**Key Points**

- Confirm whether the applicable tax jurisdiction permits declining balance for the specific asset class being modeled — some jurisdictions restrict accelerated methods to certain asset categories or require specific statutory schedules (e.g., MACRS-style prescribed tables) rather than a pure formulaic declining balance calculation. [Unverified — asset class eligibility for specific depreciation methods varies by jurisdiction and requires verification against current tax code.]

### Common Pitfalls

- **Applying declining balance rates below the salvage value floor** without capping the final year(s) of depreciation, resulting in an asset depreciated below its estimated residual value.
- **Using book (financial reporting) depreciation figures instead of tax depreciation figures** in a TCO cash flow model, misstating the actual cash tax shield realized.
- **Forgetting the required switch-over to straight-line** in jurisdictions that mandate it once straight-line yields a larger remaining deduction under declining balance.
- **Treating the two methods as producing different total tax shields** — assuming the same tax rate and full depreciation to the same salvage value, both methods produce the same total nominal tax shield; only the *timing* (and therefore present value) differs.
- **Ignoring jurisdiction-specific asset class eligibility rules** when assuming a declining balance method is automatically available for a given capital asset type.

### Conclusion

Straight-line and declining balance depreciation represent the two foundational approaches to allocating a capital asset's cost over its useful life, producing identical total nominal depreciation and tax shield amounts but materially different timing profiles. For Make-or-Buy TCO analysis, this timing difference translates directly into a measurable present value impact on the after-tax cost of a capital-intensive Make option — front-loaded declining balance depreciation generally produces a higher present value tax shield than straight-line, making the choice of applicable tax depreciation method a relevant and quantifiable input to the overall Make-or-Buy financial comparison.

**Related Topics**

- Depreciation Methods Overview
- Depreciation Tax Shield Present Value Calculation
- Depreciation Recapture and Asset Disposal Tax Treatment
- Sum-of-the-Years'-Digits and Units-of-Production Depreciation
- Net Present Value (NPV) as Primary Decision Criterion
- Bonus Depreciation and Immediate Expensing Provisions
- After-Tax Cash Flow Modeling for Capital Assets
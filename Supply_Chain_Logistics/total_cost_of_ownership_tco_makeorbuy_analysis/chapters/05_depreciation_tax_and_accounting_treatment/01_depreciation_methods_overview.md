## Depreciation Methods Overview


### Overview

Depreciation methods allocate the cost of a capital asset over its useful life for accounting and tax purposes, directly affecting the after-tax cash flows used in Make-or-Buy and TCO analysis. Because the "Make" option frequently involves capital asset acquisition (equipment, infrastructure, software) while the "Buy" option is typically structured as a pure operating expense, the choice and treatment of depreciation method can materially influence the relative after-tax cost comparison between alternatives.

**Key Points**

- Depreciation itself is a non-cash accounting expense, but it generates a real cash flow effect through the **depreciation tax shield** — the reduction in tax liability resulting from depreciation expense.
- Different depreciation methods allocate the same total depreciable amount across different time patterns, which affects the *timing* (and therefore present value) of the tax shield, even though the total tax shield over the asset's full life is often similar across methods.
- Make-or-Buy comparisons involving a capital asset must incorporate the depreciation tax shield as part of the Make option's after-tax cash flow stream to avoid overstating its true cost relative to a Buy option with no equivalent capital asset.

### The Depreciation Tax Shield

$$Tax\ Shield_t = Depreciation_t \times T_c$$

Where $T_c$ is the marginal corporate tax rate. This tax shield is added as a cash inflow (cost reduction) in the period it is recognized, since it reduces the actual cash taxes paid without itself being a cash outflow.

**Key Points**

- The tax shield's value depends on the firm having sufficient taxable income to use it — a firm with net operating losses may not realize the full tax shield benefit in the period it is recognized, requiring carryforward treatment.
- Because the tax shield is realized at different times under different depreciation methods, its **present value** (not just its total nominal amount) is what matters for Make-or-Buy comparison — a tax shield received earlier is worth more than an equal nominal tax shield received later, due to the time value of money.

### Straight-Line Depreciation

The simplest method, allocating an equal depreciation expense across each year of the asset's useful life.

$$Depreciation_t = \frac{Cost - Salvage\ Value}{Useful\ Life\ (n)}$$

**Example:** A $500,000 asset with $50,000 estimated salvage value and a 5-year useful life:

$$Depreciation_t = \frac{500{,}000 - 50{,}000}{5} = \$90{,}000\ per\ year$$

**Key Points**

- Straight-line is the most common method for financial reporting purposes due to its simplicity and predictability.
- Because it spreads the tax shield evenly, straight-line produces a lower present value of total tax shields compared to accelerated methods, since more of the shield's value is pushed into later, more heavily-discounted periods.

### Declining Balance (Accelerated) Depreciation

Applies a constant percentage rate to the asset's declining book value each period, front-loading depreciation expense (and therefore the tax shield) into earlier years.

$$Depreciation_t = Book\ Value_{t-1} \times Rate$$

Common variants include **Double-Declining Balance (DDB)**, which uses twice the straight-line rate:

$$Rate_{DDB} = \frac{2}{Useful\ Life\ (n)}$$

**Example (Double-Declining Balance):** Same $500,000 asset, 5-year life (ignoring salvage value floor for this illustration, $Rate = 2/5 = 40\%$):

| Year | Beginning Book Value | Depreciation (40%) | Ending Book Value |
| --- | --- | --- | --- |
| 1 | 500,000 | 200,000 | 300,000 |
| 2 | 300,000 | 120,000 | 180,000 |
| 3 | 180,000 | 72,000 | 108,000 |
| 4 | 108,000 | 43,200 | 64,800 |
| 5 | 64,800 | 25,920* | 38,880 |

*Note: Most declining balance schedules switch to straight-line in later years, or are floored at salvage value, once straight-line depreciation on the remaining book value would exceed the declining balance amount — a standard convention to fully depreciate the asset by the end of its useful life.

**Key Points**

- Because DDB (and other accelerated methods) front-load depreciation expense, they generate a higher present value of tax shields than straight-line depreciation for the same total depreciable amount, all else equal — this makes accelerated depreciation generally more favorable from a pure time-value-of-money perspective when comparing after-tax Make option costs.
- Most accelerated methods require an explicit switch-over rule to straight-line in later years, or a floor at salvage value, to ensure the asset is not depreciated below its residual value or left with an un-depreciated balance at the end of its useful life.

### Sum-of-the-Years'-Digits (SYD)

Another accelerated method, allocating a decreasing fraction of the depreciable base each year based on the sum of the years' digits.

$$SYD = \frac{n(n+1)}{2}$$



$$Depreciation_t = (Cost - Salvage) \times \frac{n - t + 1}{SYD}$$

**Example:** Same $500,000 asset, $50,000 salvage, 5-year life. $SYD = \frac{5 \times 6}{2} = 15$.

| Year | Fraction | Depreciation |
| --- | --- | --- |
| 1 | 5/15 | 150,000 |
| 2 | 4/15 | 120,000 |
| 3 | 3/15 | 90,000 |
| 4 | 2/15 | 60,000 |
| 5 | 1/15 | 30,000 |

**Key Points**

- SYD produces a smoother acceleration curve than double-declining balance, front-loading depreciation but less aggressively than DDB in the earliest years.
- Like DDB, SYD generates a higher present value of tax shields than straight-line depreciation.

### Units-of-Production Depreciation

Allocates depreciation expense based on actual usage (units produced, hours operated, or miles driven) rather than the passage of time.

$$Depreciation_t = (Cost - Salvage) \times \frac{Units\ Produced_t}{Total\ Estimated\ Units}$$

**Key Points**

- This method is particularly relevant for Make options involving manufacturing equipment or vehicles where usage varies significantly year to year, since it more accurately matches depreciation expense to actual asset utilization and wear.
- Units-of-production depreciation requires a reliable estimate of total lifetime production capacity, introducing forecast uncertainty not present in time-based methods.

### Jurisdiction-Specific Statutory Depreciation Systems

Many jurisdictions mandate specific depreciation systems for **tax** purposes that differ from the depreciation method used for financial reporting (book depreciation). Because tax depreciation directly determines the actual cash tax shield realized, the tax-basis method — not the book/financial-reporting method — is what matters for Make-or-Buy after-tax cash flow analysis.

**Key Points**

- Tax depreciation schedules, asset class lives, and applicable methods vary substantially by jurisdiction and are subject to periodic legislative change, including temporary provisions such as bonus depreciation or immediate expensing allowances that can significantly accelerate the tax shield timing.
- Because statutory tax depreciation rules change over time and vary by jurisdiction and asset class, analysts should verify current applicable rules for the specific jurisdiction and asset class involved rather than assuming a generic accelerated or straight-line schedule applies. [Unverified — specific statutory depreciation schedules, bonus depreciation rates, and eligibility rules require verification against current tax code for the relevant jurisdiction at the time of analysis.]

### Decision Framework: Selecting a Depreciation Method for TCO Modeling

```mermaid
flowchart TD
    A[Capital asset identified
in Make option] --> B{Purpose of
depreciation calculation?}
    B -- Financial reporting --> C[Use method matching company
accounting policy, often straight-line]
    B -- Tax cash flow / TCO analysis --> D[Use applicable statutory tax
depreciation method for jurisdiction]
    D --> E{Accelerated method or
bonus depreciation available?}
    E -- Yes --> F[Model front-loaded tax shield;
compute PV of tax shield stream]
    E -- No, straight-line only --> G[Model even tax shield
across useful life]
    F --> H[Incorporate tax shield as
cash inflow in Make option
after-tax cash flow stream]
    G --> H
```

### Present Value Comparison of Tax Shield Timing

**Example:** Using the $500,000 asset ($50,000 salvage, 5-year life, $T_c = 25\%$, discount rate $r = 8\%$), comparing the present value of total tax shields under straight-line versus double-declining balance:

**Straight-line tax shield PV:**

$$PV = \sum_{t=1}^{5} \frac{90{,}000 \times 0.25}{(1.08)^t} = \sum_{t=1}^{5} \frac{22{,}500}{(1.08)^t} \approx 89{,}843$$

**Double-declining balance tax shield PV (using illustrative schedule above, applying 25% tax rate to each year's depreciation):**

$$PV = \frac{50{,}000}{1.08} + \frac{30{,}000}{1.08^2} + \frac{18{,}000}{1.08^3} + \frac{10{,}800}{1.08^4} + \frac{6{,}480}{1.08^5}$$



$$= 46{,}296 + 25{,}720 + 14{,}288 + 7{,}937 + 4{,}411 \approx 98{,}652$$

**Output**

Despite both methods depreciating the same total $450,000 depreciable base and generating the same $112,500 total nominal tax shield, the double-declining balance schedule produces a present value of approximately **$98,652** versus straight-line's **$89,843** — a difference of roughly $8,800, purely attributable to the earlier timing of the tax shield under the accelerated method. This illustrates why depreciation method choice affects the after-tax NPV of a Make option even when the asset's pre-tax economics are identical.

**Key Points**

- This timing-driven present value advantage is the primary reason accelerated depreciation (where permitted) is generally favorable from a pure discounted cash flow perspective, independent of any accounting presentation considerations.
- The magnitude of this timing benefit increases with higher discount rates and longer asset useful lives, making depreciation method selection more consequential for long-lived, capital-intensive Make investments.

### Common Pitfalls

- **Using book/financial-reporting depreciation figures for TCO cash flow analysis** instead of the applicable statutory tax depreciation schedule, which determines the actual cash tax shield.
- **Ignoring the depreciation tax shield entirely** in a Make option's after-tax cash flow analysis, overstating its true net cost relative to a Buy option.
- **Failing to account for depreciation recapture** upon disposal, where a sale price above the depreciated tax basis can trigger additional taxable income that partially reverses prior tax shield benefits.
- **Applying a generic accelerated depreciation assumption without verifying current jurisdiction-specific statutory rules**, including any temporary bonus depreciation or immediate expensing provisions that may apply.
- **Comparing pre-tax cash flows for a Make option against post-tax-equivalent assumptions for a Buy option**, rather than maintaining consistent pre-tax or after-tax treatment across both alternatives.

### Conclusion

Depreciation method selection directly affects the timing and present value of the tax shield associated with a capital asset, making it a materially relevant input to after-tax Make-or-Buy cash flow analysis whenever the Make option involves depreciable capital investment. While the choice of depreciation method for financial reporting purposes may follow company accounting policy (often straight-line), the tax cash flow analysis embedded in a rigorous TCO comparison must reflect the actual applicable statutory tax depreciation method for the relevant jurisdiction and asset class, since this determines the true cash tax shield realized and its present value contribution to the Make option's after-tax economics.

**Related Topics**

- Depreciation Tax Shield Present Value Calculation
- Depreciation Recapture and Asset Disposal Tax Treatment
- Net Present Value (NPV) as Primary Decision Criterion
- Bonus Depreciation and Immediate Expensing Provisions
- After-Tax Cash Flow Modeling for Capital Assets
- Analysis Horizon and Terminal Value
- Jurisdiction-Specific Corporate Tax Rate Considerations
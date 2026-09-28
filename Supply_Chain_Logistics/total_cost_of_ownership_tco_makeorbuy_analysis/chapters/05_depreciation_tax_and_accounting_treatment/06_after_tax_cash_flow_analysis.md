## After Tax Cash Flow Analysis


### Overview

After-tax cash flow analysis converts pre-tax operating and capital cash flows into their true, tax-adjusted cash impact, integrating operating tax effects, depreciation tax shields, and disposal tax consequences into a single coherent framework. In Make-or-Buy analysis, after-tax treatment is essential because Make (capital asset) and Buy (service/expense) options frequently have fundamentally different tax profiles, and comparing pre-tax figures — or applying inconsistent tax treatment across the two options — produces a materially misleading comparison.

**Key Points**

- After-tax cash flow analysis integrates several previously-covered components — operating cash flows, the depreciation tax shield, and terminal/salvage value tax effects — into a single unified cash flow schedule for NPV/EAC evaluation.
- Make and Buy options frequently differ structurally in their tax treatment: capital expenditures are capitalized and depreciated over time, while most service/vendor payments are fully deductible as ordinary operating expenses in the period incurred.
- Consistent, correct after-tax treatment applied to both options is required for a fair Make-or-Buy comparison; inconsistent treatment (e.g., after-tax Make vs. pre-tax Buy) introduces an artificial bias.

### General After-Tax Cash Flow Formula

$$After\text{-}tax\ CF_t = (Revenue_t - Operating\ Costs_t)(1 - T_c) + (Depreciation_t \times T_c) - CapEx_t + Terminal\ CF_n$$

For pure cost-comparison TCO analysis (no revenue), this simplifies to:

$$After\text{-}tax\ Cost_t = -Operating\ Costs_t \times (1 - T_c) + (Depreciation_t \times T_c) - CapEx_t + Terminal\ CF_n$$

Where:

- $Operating\ Costs_t \times (1 - T_c)$ = after-tax operating cost, reflecting that the pre-tax expense is partially offset by the tax deduction it generates
- $Depreciation_t \times T_c$ = the depreciation tax shield (see Depreciation Tax Shield)
- $CapEx_t$ = capital expenditure, occurring as a cash outflow at acquisition, not deductible in the period incurred (recovered instead via depreciation over time)
- $Terminal\ CF_n$ = after-tax salvage/disposal cash flow at the end of the analysis horizon (see Salvage Value and Residual Value)

**Key Points**

- The $(1-T_c)$ multiplier applied to fully-deductible operating costs (labor, vendor fees, maintenance, utilities) reflects that every dollar of deductible expense reduces taxable income by a dollar, saving $T_c$ dollars of tax — so the true after-tax cost is only $(1-T_c)$ of the pre-tax amount.
- Capital expenditure itself is **not** multiplied by $(1-T_c)$ at the time of purchase, since it is not immediately tax-deductible; its tax benefit is instead recovered gradually (or accelerated, per applicable schemes) through the depreciation tax shield over the asset's life.

### Building a Complete After-Tax Cash Flow Schedule — Make Option

```mermaid
flowchart TD
    A[Year 0: Capital
expenditure outflow] --> B[Years 1-n: Pre-tax
operating costs]
    B --> C[Apply 1-Tc multiplier
to operating costs]
    A --> D[Compute depreciation
schedule per applicable
tax method]
    D --> E[Compute depreciation
tax shield each period]
    C --> F[Combine: after-tax
operating cost +
depreciation tax shield]
    E --> F
    F --> G[Year n: Add after-tax
terminal salvage cash flow]
    G --> H[Complete after-tax
cash flow schedule]
    H --> I[Discount at appropriate
after-tax discount rate
for NPV/EAC]
```

### Worked Example — Full After-Tax Make Option Analysis

**Make option:** $450,000 capital equipment, 5-year straight-line depreciation to $0 salvage for tax purposes, $110,000/year pre-tax operating costs, expected resale value of $40,000 (net of disposal costs) at end of year 5. Tax rate $T_c = 25\%$, discount rate $r = 8\%$.

**Step 1 — Annual depreciation and tax shield:**

$$Depreciation_t = \frac{450{,}000}{5} = 90{,}000/year \qquad Tax\ Shield_t = 90{,}000 \times 0.25 = 22{,}500/year$$

**Step 2 — After-tax operating cost each year:**

$$After\text{-}tax\ Operating\ Cost_t = 110{,}000 \times (1 - 0.25) = 82{,}500$$

**Step 3 — Net annual after-tax cash outflow (operating cost net of tax shield):**

$$Net\ Annual\ CF_t = -82{,}500 + 22{,}500 = -60{,}000$$

**Step 4 — Terminal salvage cash flow** (sale price $40,000, tax book value $0, so full amount is taxable gain):

$$Terminal\ CF_5 = 40{,}000 - (40{,}000 \times 0.25) = 30{,}000$$

**Step 5 — Full cash flow schedule and NPV:**

| Year | Cash Flow | PV Factor (8%) | PV |
| --- | --- | --- | --- |
| 0 | -450,000 | 1.0000 | -450,000 |
| 1 | -60,000 | 0.9259 | -55,554 |
| 2 | -60,000 | 0.8573 | -51,438 |
| 3 | -60,000 | 0.7938 | -47,628 |
| 4 | -60,000 | 0.7350 | -44,100 |
| 5 | -60,000 + 30,000 = -30,000 | 0.6806 | -20,418 |
| **Total NPV** |  |  | **-669,138** |

**Output**

$$NPV_{Make,\ after\text{-}tax} = -\$669{,}138$$

This complete after-tax cash flow figure — incorporating the initial capital outflow, tax-shielded operating costs, and after-tax terminal salvage value — represents the true, ready-to-compare cost of the Make option, suitable for direct NPV or EAC comparison against a similarly after-tax-adjusted Buy option.

### Building the Corresponding After-Tax Buy Option

**Buy option:** $135,000/year vendor contract for 5 years, fully deductible as an operating expense each year, no capital asset or residual value involved.

$$After\text{-}tax\ CF_t = -135{,}000 \times (1 - 0.25) = -101{,}250/year$$



$$NPV_{Buy} = \sum_{t=1}^{5} \frac{-101{,}250}{(1.08)^t} = -101{,}250 \times 3.9927 = -\$404{,}260$$

**Output**

$$NPV_{Buy,\ after\text{-}tax} = -\$404{,}260$$

Comparing the two after-tax NPVs directly: Buy (-$404,260) is preferred over Make (-$669,138) under these assumptions — a comparison only valid because both figures reflect fully consistent after-tax treatment specific to each option's actual tax character (capitalized/depreciated asset vs. fully deductible service expense).

**Key Points**

- Notice that the Buy option's after-tax cash flow calculation is considerably simpler, since it involves no depreciation schedule, no capital expenditure timing mismatch, and no terminal value — this simplicity is itself a reason Buy options are often easier to model with confidence.
- The example demonstrates why comparing *pre-tax* Make and Buy cash flows directly would be incorrect: the tax shield materially improves Make's relative position (though not enough to overcome Buy's advantage in this specific illustrative example), and omitting it would understate Make's true after-tax competitiveness.

### Key Structural Differences: Make vs. Buy Tax Treatment

| Cash Flow Element | Make (Capital Asset) | Buy (Service/Operating Expense) |
| --- | --- | --- |
| Initial outlay | Capitalized, not immediately deductible | N/A (no upfront capital cost) |
| Ongoing cost deductibility | Operating costs deductible at $(1-T_c)$; capital cost recovered via depreciation | Full contract payment deductible at $(1-T_c)$ each period |
| Tax shield mechanism | Depreciation tax shield (Depreciation × $T_c$), timing depends on method | None (already fully expensed) |
| Terminal value | Salvage value, net of tax on gain/loss | Typically none (no owned asset) |
| Modeling complexity | Higher — requires full depreciation schedule and terminal value estimate | Lower — straightforward periodic expense × $(1-T_c)$ |

**Key Points**

- This structural asymmetry between Make and Buy tax treatment is a primary reason accelerated depreciation and bonus depreciation provisions specifically matter for Make-or-Buy decisions — they narrow (or in some cases reverse) the tax-driven disadvantage of upfront capital investment relative to a fully-deductible service arrangement.
- Some jurisdictions or specific arrangements (e.g., certain software-as-a-service classifications, or capitalized internal software development costs) blur this distinction — analysts should confirm the actual applicable tax treatment for any specific cost category rather than assuming a strict capital-vs-operating split always applies cleanly.

### Discount Rate Consistency in After-Tax Analysis

Because after-tax cash flows are being discounted, the discount rate itself should generally be an **after-tax** rate — most commonly the after-tax WACC (which already incorporates the after-tax cost of debt component) or an after-tax hurdle rate consistent with the risk of the specific cash flow stream (see Discount Rate Selection and Weighted Average Cost of Capital and Hurdle Rates).

**Key Points**

- Using a pre-tax discount rate on after-tax cash flows (or vice versa) is a consistency error analogous to the real/nominal mismatch discussed in Real vs Nominal Cash Flows — the cash flow basis and the discount rate basis must match.
- WACC's standard formula already incorporates the after-tax cost of debt via the $(1-T_c)$ adjustment on $r_d$, making it inherently an after-tax rate suitable for discounting after-tax cash flows without further adjustment.

### Common Pitfalls

- **Comparing pre-tax Make and Buy cash flows directly**, ignoring the materially different tax treatment each option receives (capitalized/depreciated vs. fully expensed).
- **Applying the $(1-T_c)$ multiplier to capital expenditure itself**, when CapEx is not immediately deductible and should not be tax-adjusted at the time of purchase (its tax benefit flows through depreciation instead).
- **Omitting the depreciation tax shield** from the Make option's after-tax cash flow, understating its competitiveness relative to Buy.
- **Neglecting the after-tax terminal salvage value calculation**, either omitting it entirely or failing to apply the correct tax treatment to any gain or loss on disposal.
- **Mismatching pre-tax and after-tax discount rates** with the cash flow basis being discounted.

### Conclusion

After-tax cash flow analysis synthesizes operating cost tax effects, the depreciation tax shield, and terminal value tax treatment into a single, internally consistent cash flow framework — and is the correct basis for any Make-or-Buy NPV or EAC comparison involving a capital asset. Because Make and Buy options frequently have structurally different tax treatment (capitalized and depreciated versus fully and immediately deductible), applying consistent, complete after-tax treatment to both options is not an optional refinement but a requirement for a comparison that reflects the alternatives' true relative economics.

**Related Topics**

- Depreciation Tax Shield
- Salvage Value and Residual Value
- Net Present Value (NPV) as Primary Decision Criterion
- Weighted Average Cost of Capital and Hurdle Rates
- Real vs Nominal Cash Flows
- Equivalent Annual Cost and Annualized Comparisons
- Accelerated Depreciation and Tax Schemes
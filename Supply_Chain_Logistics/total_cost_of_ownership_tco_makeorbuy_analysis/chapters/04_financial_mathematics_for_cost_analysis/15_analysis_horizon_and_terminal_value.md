## Analysis Horizon and Terminal Value

### Overview

The analysis horizon defines the time period over which cash flows are explicitly forecast and discounted in a TCO or Make-or-Buy comparison, while terminal value captures the residual economic value (or remaining cost obligation) that extends beyond that explicit horizon. Selecting an appropriate horizon and correctly estimating terminal value are critical to avoiding systematic bias toward or against options with different useful lives, ramp-up patterns, or long-tail cost exposures.

**Key Points**

- The analysis horizon should be long enough to capture the material economic differences between Make and Buy options, but not so long that forecast uncertainty overwhelms the reliability of the analysis.
- Terminal value represents everything of continuing economic consequence beyond the explicit forecast period — whether an asset's residual worth, a wind-down/disposal cost, or the present value of an assumed indefinite continuation.
- Omitting or mishandling terminal value is a common source of bias, particularly when one option (often the capital-intensive Make option) retains meaningful residual value or ongoing obligations beyond the explicit forecast window.

### Choosing the Analysis Horizon

| Consideration | Guidance |
| --- | --- |
| Asset/contract useful life | Horizon should generally span at least the useful life of the shorter-lived option, or use Equivalent Annual Cost to normalize across differing lives |
| Technology obsolescence risk | Shorter horizons are more defensible in fast-changing technology domains where 7-10 year forecasts carry excessive uncertainty |
| Contract renewal cycles | Horizon should align with natural decision-review points (e.g., contract renewal dates) where the Make-or-Buy choice could realistically be revisited |
| Forecast reliability | Cash flow estimates become progressively less reliable further into the future; very long horizons should be discounted (in confidence, not just in NPV terms) |
| Strategic planning cycle | Many organizations align capital analysis horizons with standard strategic planning periods (commonly 3, 5, or 10 years) for organizational consistency |

**Key Points**

- There is no universally correct horizon length — the choice is a judgment balancing capturing material long-term differences against compounding forecast uncertainty, and should be explicitly justified in the analysis rather than defaulted to an arbitrary round number.
- When Make and Buy options have different natural lifespans, the horizon decision interacts directly with the choice between Equivalent Annual Cost and explicit terminal value estimation (see below) — these are two alternative ways of handling the same underlying unequal-life problem.

### Types of Terminal Value

#### 1. Salvage/Residual Value (Asset-Based)

For a Make option involving a capital asset (equipment, infrastructure, software with resale or repurposing value), terminal value may represent the expected resale, scrap, or repurposing value at the end of the explicit horizon.

$$Terminal\ Value_{salvage} = Expected\ Resale\ Value_n - Disposal\ Costs_n$$

This is typically treated as a **positive** cash inflow (net of any tax effects on the gain/loss relative to book value) occurring at period $n$, discounted back to present value alongside all other cash flows.

#### 2. Decommissioning / Wind-Down Cost (Liability-Based)

Conversely, some assets or arrangements carry an **obligation** at end-of-life — environmental remediation, contract termination penalties, data migration costs, or facility decommissioning.

$$Terminal\ Value_{decommission} = -(Decommissioning\ Costs_n)$$

This is treated as a **negative** cash outflow at period $n$ (or spread across a wind-down period if decommissioning is not instantaneous).

#### 3. Perpetuity / Going-Concern Value

When an asset or arrangement is expected to continue generating (or requiring) cash flows indefinitely beyond the explicit horizon at a roughly stable rate, a terminal value can be estimated using the growing perpetuity formula:

$$Terminal\ Value_{perpetuity} = \frac{CF_{n+1}}{r - g}$$

Where:

- $CF_{n+1}$ = the expected cash flow in the first period beyond the explicit horizon
- $r$ = discount rate
- $g$ = expected long-term growth rate of the cash flow (must be less than $r$ for the formula to be valid)

This terminal value is calculated as of period $n$ and must then be discounted back to present value like any other cash flow at period $n$:

$$PV(Terminal\ Value) = \frac{Terminal\ Value_{perpetuity}}{(1+r)^n}$$

**Key Points**

- The perpetuity growth method is highly sensitive to the assumed growth rate $g$ — small changes in $g$ near the value of $r$ can produce dramatically different terminal values, warranting sensitivity testing whenever this method is used.
- For pure cost-only TCO comparisons (no revenue), the "growing perpetuity" of costs represents an assumed indefinite continuation of the Make or Buy arrangement at a steady escalation rate — appropriate when there is no expected end date to the underlying business need.

### Worked Example — Asset Salvage Value in a Make Option

**Make option:** $500,000 upfront equipment investment, 5-year explicit analysis horizon, $90,000/year operating costs, with expected equipment resale value of $80,000 (net of disposal costs) at the end of year 5. Discount rate $r = 8\%$.

**Without terminal value:**

$$NPV_{without\ TV} = -500{,}000 - \sum_{t=1}^{5}\frac{90{,}000}{(1.08)^t} = -500{,}000 - 359{,}370 = -859{,}370$$

**With terminal value (salvage) included:**

$$PV(Terminal\ Value) = \frac{80{,}000}{(1.08)^5} = \frac{80{,}000}{1.4693} = 54{,}448$$



$$NPV_{with\ TV} = -859{,}370 + 54{,}448 = -804{,}922$$

**Output**

Omitting the $80,000 salvage value understates the Make option's true economics by approximately **$54,448** in present-value terms — a difference that could tip a close Make-or-Buy comparison in favor of Buy if terminal value is neglected, when a fair comparison would favor Make (or narrow the gap) once the residual asset value is properly credited.

**Key Points**

- Salvage value is frequently omitted or understated in practice due to the difficulty of forecasting resale markets years in advance — but its systematic omission biases comparisons against capital-intensive Make options that retain meaningful residual value, relative to Buy options with no such residual asset.
- Tax treatment of the gain or loss on disposal (relative to the asset's depreciated book value) should be incorporated for after-tax analysis, since a sale above book value may trigger a taxable gain, reducing net proceeds.

### Decision Framework for Terminal Value Treatment

```mermaid
flowchart TD
    A[Does the option involve
a capital asset or contract
with end-of-horizon consequences?] -->|No ongoing consequence| B[No terminal value adjustment
needed beyond explicit horizon]
    A -->|Yes| C{What happens
at end of horizon?}
    C -->|Asset has resale/
repurposing value| D[Estimate salvage value
net of disposal costs and taxes]
    C -->|Decommissioning/
wind-down obligation| E[Estimate decommissioning
cost as terminal outflow]
    C -->|Arrangement continues
indefinitely at steady state| F[Apply growing perpetuity
terminal value formula]
    D --> G[Discount terminal value
back to present at period n]
    E --> G
    F --> G
    G --> H[Add to explicit-horizon NPV
for total NPV]
```

### Interaction with Equivalent Annual Cost

Terminal value and EAC are two complementary techniques for handling unequal-life or open-ended comparisons, and understanding their relationship avoids double-counting or gaps:

| Approach | When to Use | Terminal Value Treatment |
| --- | --- | --- |
| Explicit terminal value + common horizon | When both options can be reasonably forecast over the same explicit horizon, with residual value/obligations captured at the horizon's end | Terminal value explicitly estimated and discounted |
| Equivalent Annual Cost | When options have fundamentally different useful lives and explicit terminal value estimation for a much longer-lived asset partway through its life is impractical | Implicitly assumes constant-terms replacement in perpetuity; no separate terminal value calculation needed |

**Key Points**

- These two methods should not typically be combined redundantly on the same option — using EAC already implicitly handles the "beyond the current asset's life" question through its perpetual-replacement assumption, whereas explicit terminal value estimation is used within a single common, finite horizon.
- Analysts should choose one method deliberately based on which cash flow structure is easier to forecast credibly: an explicit salvage/decommissioning estimate at a defined horizon, or an assumption of steady-state indefinite replacement.

### Common Pitfalls

- **Truncating the analysis horizon at an arbitrary point without considering terminal value**, effectively assuming any residual asset value or ongoing obligation simply vanishes — this systematically penalizes capital-intensive options with genuine end-of-horizon residual value.
- **Ignoring decommissioning, remediation, or contract-termination costs** that fall due after the explicit forecast period, understating the true total cost of an option with such obligations.
- **Using an overly aggressive perpetuity growth rate ($g$)** close to or exceeding the discount rate, which produces mathematically invalid or extreme terminal values.
- **Double-counting** by applying both an explicit terminal value calculation and an Equivalent Annual Cost perpetual-replacement assumption to the same cash flow stream.
- **Choosing an analysis horizon based on convenience or a round number** rather than the actual useful life, contract term, or decision-relevant review point.

### Conclusion

The analysis horizon and terminal value are two sides of the same modeling challenge: determining what to explicitly forecast versus what to capture as a residual estimate beyond that point. Because Make options frequently involve capital assets with genuine residual value or decommissioning obligations that Buy options (structured as recurring service payments) typically lack, careful and consistent terminal value treatment is often decisive in ensuring the Make-or-Buy comparison reflects the true, complete economic picture rather than an artificially truncated one.

**Related Topics**

- Equivalent Annual Cost and Annualized Comparisons
- Net Present Value (NPV) as Primary Decision Criterion
- Depreciation and Tax Treatment of Capital Asset Disposal
- Perpetuity and Growing Perpetuity Valuation
- Sensitivity Analysis on Terminal Growth Assumptions
- Discount Rate Selection for Cash Flows of Differing Risk
- Decommissioning and Environmental Liability Cost Estimation
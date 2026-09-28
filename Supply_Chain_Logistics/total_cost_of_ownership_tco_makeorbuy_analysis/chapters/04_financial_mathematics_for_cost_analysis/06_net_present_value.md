## Net Present Value

### Overview

Net Present Value (NPV) is the sum of discounted cash flows — inflows and outflows — associated with a project or decision, expressed in today's dollars. In TCO and Make-or-Buy analysis, NPV is the primary decision criterion used to compare mutually exclusive options (e.g., building an internal capability vs. purchasing an external service) on a like-for-like, time-value-adjusted basis.

**Key Points**

- NPV converts cash flows occurring at different points in time into a single comparable present-value figure.
- A positive NPV (for revenue-generating projects) indicates value creation above the cost of capital; in cost-only TCO comparisons, the option with the higher (less negative) NPV of costs is preferred.
- NPV is additive across mutually exclusive projects and is the theoretically preferred criterion over payback period or accounting return metrics for capital allocation decisions.

### Formula

$$NPV = \sum_{t=0}^{n} \frac{CF_t}{(1+r)^t}$$

Where:

- $CF_t$ = net cash flow at time $t$ (positive for inflows, negative for outflows)
- $r$ = discount rate (WACC, hurdle rate, or cost of debt, as appropriate)
- $n$ = number of periods
- $t=0$ typically represents the initial investment outlay, occurring at present value already (undiscounted)

Expanded form:

$$NPV = CF_0 + \frac{CF_1}{(1+r)^1} + \frac{CF_2}{(1+r)^2} + \cdots + \frac{CF_n}{(1+r)^n}$$

### Application to TCO / Make-or-Buy Analysis

For Make-or-Buy decisions, NPV is typically computed as a **cost NPV** — the present value of all outflows (acquisition, operating, maintenance, labor, disposal) associated with each option, without offsetting revenue (since both options usually deliver the same output/service, revenue is often identical or irrelevant to the comparison and is excluded).

$$NPV_{cost} = \sum_{t=0}^{n} \frac{-Cost_t}{(1+r)^t}$$

The decision rule becomes: **select the option with the smaller total cost NPV (less negative, or lower absolute value)**, rather than the traditional "NPV > 0 → accept" rule used for standalone revenue-generating investments.

**Key Points**

- When comparing Make vs. Buy, discount each option's cash flow stream using the discount rate appropriate to *that* stream's risk (see Discount Rate Selection and WACC/Hurdle Rate topics) — not necessarily the same rate for both.
- Sign conventions must be applied consistently; mixing sign conventions between the two options is a common spreadsheet error.

### Worked Example

**Buy option:** Outsource a function for $200,000/year for 4 years, paid at year-end, no upfront cost.

**Make option:** Build internal capability with $300,000 upfront investment, then $120,000/year operating cost for 4 years.

Assume discount rate $r = 8\%$ for both (illustrative — in practice these may differ per risk).

**Buy NPV of costs:**

$$NPV_{Buy} = \sum_{t=1}^{4} \frac{-200{,}000}{(1.08)^t}$$

| Year | Cash Flow | Discount Factor (1/(1.08)^t) | Present Value |
| --- | --- | --- | --- |
| 1 | -200,000 | 0.9259 | -185,180 |
| 2 | -200,000 | 0.8573 | -171,460 |
| 3 | -200,000 | 0.7938 | -158,760 |
| 4 | -200,000 | 0.7350 | -147,000 |
| **Total** |  |  | **-662,400** |

**Make NPV of costs:**

$$NPV_{Make} = -300{,}000 + \sum_{t=1}^{4} \frac{-120{,}000}{(1.08)^t}$$

| Year | Cash Flow | Discount Factor | Present Value |
| --- | --- | --- | --- |
| 0 | -300,000 | 1.0000 | -300,000 |
| 1 | -120,000 | 0.9259 | -111,108 |
| 2 | -120,000 | 0.8573 | -102,876 |
| 3 | -120,000 | 0.7938 | -95,256 |
| 4 | -120,000 | 0.7350 | -88,200 |
| **Total** |  |  | **-697,440** |

**Output**

$$NPV_{Buy} = -\$662{,}400 \qquad NPV_{Make} = -\$697{,}440$$

Buy has the less negative (lower total cost) NPV, making it the preferred option under these assumptions — despite Make's lower nominal cash outflow in years 2–4, the large upfront investment combined with discounting favors Buy in this scenario. This illustrates why nominal cost totals (undiscounted: Buy = $800,000; Make = $780,000) can give a different, incorrect ranking than the NPV-based comparison.

### NPV Profile and Crossover Analysis

Because Make and Buy options often have different cash flow timing (Make front-loaded with capex, Buy evenly distributed as opex), their relative NPV ranking can change depending on the discount rate used. Plotting NPV against a range of discount rates reveals a **crossover rate** — the discount rate at which both options have equal NPV.

```mermaid
flowchart LR
    A[Build cash flow schedule
for Make option] --> C[Compute NPV at multiple
discount rates: 4%, 8%, 12%, 16%]
    B[Build cash flow schedule
for Buy option] --> C
    C --> D[Plot NPV vs Discount Rate
for both options]
    D --> E{Do lines cross
within plausible rate range?}
    E -- Yes --> F[Identify crossover rate;
flag decision as rate-sensitive]
    E -- No --> G[Ranking is robust
across plausible rates]
```

**Key Points**

- A crossover rate falling within the firm's plausible cost-of-capital range signals that the Make-or-Buy decision is sensitive to financing assumptions and warrants sensitivity disclosure to decision-makers.
- Front-loaded (capex-heavy) options are more sensitive to discount rate changes than evenly distributed (opex-heavy) options, because later cash flows are discounted more heavily as $r$ increases.

### NPV vs. Other Capital Budgeting Metrics

| Metric | Strength | Limitation for Make-or-Buy |
| --- | --- | --- |
| NPV | Additive, theoretically sound, direct $ impact | Requires reliable discount rate and full cash flow forecast |
| IRR | Intuitive percentage return | Can give multiple/misleading results for cost-only streams with sign changes; not directly meaningful when all cash flows are outflows |
| Payback Period | Simple, liquidity-focused | Ignores time value of money and all cash flows beyond payback point |
| Equivalent Annual Cost (EAC) | Handles unequal asset lives well | Requires converting NPV to annuity; added computation step |

**Key Points**

- IRR is generally **not meaningful** for pure cost-comparison Make-or-Buy analysis because an all-negative cash flow stream has no sign change and therefore no conventional IRR; NPV (or EAC, when comparing unequal-life assets) is the preferred metric.
- When Make and Buy options have different time horizons (e.g., a 5-year internal asset vs. a 3-year renewable vendor contract), NPV alone can be misleading and should be converted to Equivalent Annual Cost for a fair comparison.

### Sensitivity and Terminal Value Considerations

- **Terminal/salvage value**: If the Make option involves a capital asset with residual value at the end of the analysis period, this inflow (positive cash flow) must be included and discounted at $t=n$.
- **Working capital changes**: Changes in inventory, receivables, or payables tied to insourcing/outsourcing should be captured as incremental cash flows at the relevant periods.
- **Terminal period truncation**: Analysts must ensure both options are compared over the same time horizon; truncating one option's cash flow stream early without accounting for continuing costs biases the comparison.

**Key Points**

- Excluding terminal/salvage value understates the attractiveness of options involving owned capital assets.
- Both options must be evaluated over a common, explicitly stated time horizon to ensure comparability.

### Common Pitfalls

- **Sign errors** — inconsistent treatment of outflows as positive/negative between the two options being compared.
- **Ignoring the timing of taxes and depreciation tax shields**, which can materially affect after-tax cash flows for the Make option involving capital assets. [Inference — actual tax treatment is jurisdiction- and asset-class-specific and should be confirmed with tax guidance for a specific analysis.]
- **Using a single discount rate for both options** despite differing risk profiles (see Discount Rate Selection).
- **Neglecting terminal value or unequal time horizons**, producing biased rankings.
- **Conflating NPV ranking with IRR ranking** when cash flow patterns differ substantially in timing.

### Conclusion

NPV provides the most rigorous, additive basis for comparing Make and Buy alternatives once cash flows and discount rates have been estimated, converting cash flows at different times into a single comparable figure. Its reliability depends entirely on the quality of the underlying cash flow forecasts and the appropriateness of the discount rate(s) applied — errors upstream in either input propagate directly into the NPV comparison and can reverse the recommended decision.

**Related Topics**

- Equivalent Annual Cost (EAC) for Unequal Asset Lives
- Internal Rate of Return and Its Limitations for Cost-Only Analysis
- Depreciation Tax Shields in Capital Asset Make-or-Buy Decisions
- Terminal Value and Salvage Value Estimation
- Sensitivity Analysis and Monte Carlo Simulation in TCO Models
- Working Capital Impact of Insourcing vs. Outsourcing
- Payback Period and Discounted Payback Period
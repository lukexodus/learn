## Salvage Value and Residual Value

### Overview

Salvage value (also called residual value) represents the estimated worth of a capital asset at the end of its useful life or at the conclusion of the analysis horizon. In Make-or-Buy and TCO analysis, correctly estimating and incorporating salvage value is essential to fairly capturing the full economics of a capital-intensive Make option, since a Buy option structured as recurring service payments typically has no equivalent residual asset value to offset its ongoing costs.

**Key Points**

- Salvage value serves two distinct roles: it reduces the depreciable base for tax/accounting depreciation calculations, and it represents an actual expected cash inflow (net of disposal costs and tax effects) at the end of the analysis horizon.
- Omitting salvage value from a Make option's cash flow analysis systematically understates its true economics, potentially biasing a close Make-or-Buy decision toward Buy when a fair comparison might favor Make (or narrow the gap).
- Salvage value estimates carry inherent forecast uncertainty, particularly for long-lived assets or those in fast-changing technology categories, and should generally be sensitized rather than treated as a single certain figure.

### Distinguishing Depreciation Salvage Value from Terminal Cash Flow Salvage Value

These two uses of "salvage value" are related but distinct and should not be conflated:

| Concept | Purpose | Typical Treatment |
| --- | --- | --- |
| Depreciation salvage value | Reduces the depreciable base for straight-line depreciation calculations | An accounting/tax estimate, often set conservatively or per statutory convention (may be $0 under some tax depreciation systems) |
| Terminal cash flow salvage value | The actual expected cash proceeds from disposal at the end of the analysis horizon | An economic estimate based on expected resale/scrap market value, net of disposal costs and tax effects |

**Key Points**

- Many statutory tax depreciation systems (e.g., MACRS in the U.S.) assume a $0 salvage value for tax depreciation purposes regardless of the asset's actual expected resale value — meaning the *tax* depreciation salvage value and the *economic* terminal cash flow salvage value can differ substantially, and both must be tracked separately in a rigorous model.
- The terminal cash flow salvage value is what matters for NPV analysis as an explicit period-$n$ cash inflow; the depreciation salvage value only affects the depreciation schedule (and therefore the tax shield timing) during the asset's life.

### Formula — Terminal Salvage Value Cash Flow

$$Terminal\ Salvage\ CF_n = Sale\ Price_n - Disposal\ Costs_n - Tax\ on\ Gain_n$$

Where the tax on gain (or benefit from loss) reflects the difference between the sale price and the asset's remaining tax book value:

$$Tax\ on\ Gain_n = (Sale\ Price_n - Book\ Value_n) \times T_c$$

If $Sale\ Price_n < Book\ Value_n$, this produces a negative "tax on gain" (i.e., a tax benefit from the loss on disposal), which increases the net cash proceeds.

**Key Points**

- If the sale price exceeds the tax book value (which is often $0 or near-$0 under accelerated tax depreciation systems that fully depreciate an asset), the entire sale price — or the portion exceeding tax book value — may be subject to ordinary income tax or depreciation recapture treatment, reducing net proceeds relative to a naive assumption of tax-free sale proceeds. [Unverified — the specific tax character of a gain on disposal (ordinary income, depreciation recapture, or capital gain treatment) depends on asset type and jurisdiction-specific tax rules and should be verified for the relevant asset and jurisdiction.]

### Worked Example

**Make option asset:** $700,000 equipment, MACRS tax depreciation (assume fully depreciated to $0 tax book value by year 6), sold at the end of year 6 for an estimated $85,000, with $5,000 in disposal/decommissioning costs. Tax rate $T_c = 25\%$.

**Step 1 — Net sale proceeds before tax:**

$$Net\ Sale\ Proceeds = 85{,}000 - 5{,}000 = 80{,}000$$

**Step 2 — Tax on gain** (since tax book value is $0, the full net proceeds represent a taxable gain, commonly subject to depreciation recapture treatment):

$$Tax\ on\ Gain = (80{,}000 - 0) \times 0.25 = 20{,}000$$

**Step 3 — After-tax terminal salvage cash flow:**

$$Terminal\ Salvage\ CF = 80{,}000 - 20{,}000 = \$60{,}000$$

**Step 4 — Present value at $r = 9\%$:**

$$PV = \frac{60{,}000}{(1.09)^6} = \frac{60{,}000}{1.6771} = \$35{,}776$$

**Output**

The after-tax present value contribution of the salvage value is approximately **$35,776** — a meaningful addition to the Make option's overall NPV that would be entirely missed if the analysis simply truncated the cash flow stream at year 6 without an explicit terminal disposal calculation.

**Key Points**

- The tax treatment of the gain materially reduces the net cash benefit compared to a naive assumption of tax-free sale proceeds (in this example, from $80,000 gross to $60,000 after tax) — omitting this tax effect overstates the salvage value's contribution.
- This example assumes ordinary depreciation recapture treatment for simplicity; actual tax character (recapture vs. capital gain, and applicable rates) depends on jurisdiction-specific rules and asset classification.

### Decision Process for Salvage Value Estimation

```mermaid
flowchart TD
    A[Capital asset in
Make option at end
of analysis horizon] --> B{Expected disposition?}
    B -- Resale in secondary market --> C[Estimate resale value
from market data/comparables]
    B -- Scrap/salvage only --> D[Estimate scrap value
net of dismantling costs]
    B -- Repurpose internally --> E[Estimate value as avoided
replacement cost for
new use case]
    B -- Decommissioning/disposal
obligation --> F[Estimate net negative
terminal cash flow:
disposal cost exceeds value]
    C --> G[Net of disposal costs
and tax on gain/loss]
    D --> G
    E --> G
    F --> G
    G --> H[Discount to present value
at period n]
    H --> I[Add to Make option NPV]
```

### Estimation Approaches for Salvage Value

| Approach | Best Used For |
| --- | --- |
| Market comparables (secondary market pricing) | Assets with an active resale market (vehicles, standard equipment) |
| Percentage-of-cost heuristic (e.g., 10% of original cost) | Simplified modeling when no better data exists; should be flagged as a rough estimate |
| Scrap/material value | Assets with no functional resale market but recoverable material value (metal scrap, etc.) |
| Avoided replacement cost | Assets repurposed internally rather than sold, valued at what a replacement would have cost |
| Zero/negative (net decommissioning cost) | Assets with environmental, regulatory, or contractual disposal obligations exceeding any residual value |

**Key Points**

- A simplified percentage-of-cost heuristic is a common practical shortcut but introduces meaningful estimation risk; wherever feasible, market comparable data or vendor/manufacturer buyback program terms provide more defensible estimates.
- For technology assets in fast-depreciating categories (e.g., computing hardware, specialized electronics), salvage value estimates should be conservative, reflecting the tendency for such assets to lose value faster than their accounting depreciation schedule might suggest.

### Sensitivity Analysis on Salvage Value Assumptions

Because salvage value estimates for assets 5–10+ years in the future carry substantial uncertainty, sensitivity testing is standard practice — particularly important because salvage value can be a decisive factor in a close Make-or-Buy comparison.

**Key Points**

- A simple sensitivity range (e.g., 0%, 10%, and 20% of original asset cost as alternative salvage value scenarios) allows decision-makers to see how dependent the Make-or-Buy recommendation is on this single, inherently uncertain assumption.
- If the Make-or-Buy ranking changes materially across a plausible salvage value range, this should be explicitly disclosed as a key sensitivity in the final analysis, rather than presenting a single point estimate as definitive.

### Negative Salvage Value: Decommissioning and Disposal Obligations

Some assets carry a **negative** terminal value — the cost of decommissioning, environmental remediation, or contractual disposal obligations exceeds any residual resale or scrap value. This is common for specialized industrial equipment, assets with hazardous material content, or facilities subject to environmental restoration requirements.

$$Terminal\ CF_n = -(Decommissioning\ Cost_n) \quad \text{when disposal costs exceed any residual value}$$

**Key Points**

- Negative salvage value (net decommissioning cost) must be included as an explicit negative cash outflow at the terminal period — omitting it understates the Make option's true total cost, the opposite bias from omitting a positive salvage value.
- Assets with foreseeable negative terminal value obligations may also warrant earlier-period sensitivity analysis, since regulatory or environmental liability estimates can themselves change significantly between initial modeling and eventual disposal.

### Common Pitfalls

- **Omitting salvage value entirely** from the Make option's cash flow stream, understating its true economics relative to a Buy option with no equivalent residual asset.
- **Conflating the tax depreciation salvage value with the economic terminal cash flow salvage value**, when statutory tax depreciation may assume $0 salvage regardless of actual expected resale value.
- **Ignoring the tax effect on disposal gain**, treating gross sale proceeds as if they were fully after-tax cash inflows.
- **Failing to consider negative salvage value (decommissioning obligations)** for asset categories with known environmental, regulatory, or contractual disposal costs.
- **Treating a single-point salvage value estimate as certain** without sensitivity testing, particularly for long-horizon or fast-obsolescing asset categories.

### Conclusion

Salvage and residual value estimation captures the genuine economic consequence of what happens to a capital asset at the end of the analysis horizon — whether a positive net disposal benefit or a negative decommissioning obligation — and is a required, not optional, component of a complete Make-or-Buy TCO comparison whenever the Make option involves depreciable capital assets. Because this figure necessarily involves forecasting years into the future, it should be estimated using the most defensible available method (market comparables where possible), adjusted for disposal costs and tax effects, and explicitly sensitized to demonstrate how dependent the overall recommendation is on this inherently uncertain input.

**Related Topics**

- Analysis Horizon and Terminal Value
- Depreciation Tax Shield
- Depreciation Recapture and Asset Disposal Tax Treatment
- Net Present Value (NPV) as Primary Decision Criterion
- Equivalent Annual Cost and Annualized Comparisons
- Sensitivity Analysis and Scenario Planning
- Decommissioning and Environmental Liability Cost Estimation
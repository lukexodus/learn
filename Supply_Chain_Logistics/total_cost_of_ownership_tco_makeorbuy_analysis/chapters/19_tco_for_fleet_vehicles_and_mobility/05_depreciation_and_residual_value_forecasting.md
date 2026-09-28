## Depreciation and Residual Value Forecasting

### Overview

Depreciation and Residual Value Forecasting develops the analytical methods for projecting a vehicle's value decline over its ownership period and its expected resale or trade-in value at the end of that period. As introduced in Vehicle Ownership Cost Components, depreciation is typically the largest single fixed cost component of vehicle ownership, and residual value forecasting directly determines the final term in every Total Cost of Ownership (TCO) equation used throughout this chapter — an inaccurate residual value estimate propagates directly into an inaccurate TCO conclusion regardless of how precisely every other cost component is modeled.

### Depreciation Curve Shapes

**Key Points**

- **Declining Balance (Exponential) Curve**: the standard model introduced in Vehicle Ownership Cost Components, reflecting the commonly observed pattern of vehicles losing a larger percentage of remaining value in earlier ownership years than later ones.
- **Straight-Line Approximation**: a simplified linear depreciation assumption, less representative of actual vehicle value curves but sometimes used for internal budgeting simplicity when precision is not required.
- **S-Curve/Segmented Patterns**: some vehicle classes exhibit a steeper initial drop (reflecting new-vehicle-to-used-vehicle transition) followed by a flatter, more linear decline in subsequent years, requiring a piecewise rather than single-formula model for accurate representation.
- **Mileage-Adjusted Depreciation**: value decline driven by accumulated mileage rather than elapsed time alone, relevant for fleet vehicles whose annual mileage may substantially exceed typical consumer usage patterns.

### Declining Balance Model (Recap and Extension)

$$V_t = V_0 \times (1-d)^t$$

For fleet vehicles with above-average mileage, a combined time-and-mileage adjustment factor is often applied:

$$V_t = V_0 \times (1-d)^t \times \left(1 - k \times \max(0, M_t - M_{expected,t})\right)$$

Where $M_t$ is actual cumulative mileage at time $t$, $M_{expected,t}$ is the mileage assumption embedded in the base depreciation rate $d$ (often calibrated to a typical annual mileage such as 12,000–15,000 miles/year), and $k$ is an excess-mileage value-impact factor.

**Example**

A fleet pickup truck acquired for $48,000, base annual depreciation rate 16%, with a standard mileage assumption of 13,000 miles/year built into that rate. The fleet actually drives it 28,000 miles/year, and excess mileage reduces value by an estimated 0.8% per 1,000 miles over the standard assumption.

At year 3: $V_{3,base} = 48{,}000 \times 0.84^3 \approx \$28{,}449$

Cumulative excess mileage at year 3: $(28{,}000 - 13{,}000) \times 3 = 45{,}000$ excess miles, or 45 thousand-mile increments:

$$Mileage\ Adjustment = 1 - (0.008 \times 45) = 1 - 0.36 = 0.64$$



$$V_{3,adjusted} = 28{,}449 \times 0.64 \approx \$18{,}207$$

[Unverified] The specific excess-mileage value-impact coefficient varies substantially by vehicle class, market segment, and prevailing used-vehicle market conditions, so this factor should be calibrated against actual market data (auction results, trade-in appraisals) for the relevant vehicle class rather than assumed generically; this example illustrates the mechanism, not a universal rate.

### Data Sources for Residual Value Forecasting

**Key Points**

- **Historical Fleet Disposal Data**: actual sale, auction, or trade-in prices realized by the organization's own prior vehicles, generally the most reliable input where sufficient volume and history exist.
- **Third-Party Residual Value Guides**: published industry residual value forecasts and used-vehicle pricing guides, useful for vehicle classes or models with limited internal historical data.
- **Auction and Wholesale Market Data**: wholesale auction results provide a market-clearing price reference distinct from retail listing prices, often more representative of actual fleet disposal proceeds.
- **Manufacturer Residual Value Programs**: some manufacturers or leasing programs publish guaranteed or projected residual values, which can serve as a benchmark though they may embed the manufacturer's own incentive or marketing considerations rather than a neutral market forecast.

### Factors Affecting Residual Value

```mermaid
flowchart TD
    A[Residual Value at Disposal] --> B[Vehicle Condition]
    A --> C[Accumulated Mileage]
    A --> D[Market Segment Demand]
    A --> E[Vehicle Age]
    A --> F[Model-Specific Factors]
    B --> B1[Maintenance History and Wear]
    B --> B2[Accident/Damage History]
    D --> D1[Used Vehicle Supply and Demand Balance]
    D --> D2[New Vehicle Pricing and Incentive Levels]
    F --> F1[Brand/Model Reputation for Reliability]
    F --> F2[Technology Obsolescence, esp. for EVs]
    F --> F3[Fuel Type Market Shifts]
```

**Key Points**

- **Maintenance History**: documented, consistent maintenance service records can materially support resale value, particularly in fleet remarketing channels where buyers value verifiable condition history.
- **Fuel Type and Powertrain Trends**: shifting market preference toward or away from a given powertrain type (e.g., diesel, hybrid, or BEV) can compress or expand residual values independent of the vehicle's physical condition, a factor especially relevant given the depreciation uncertainty for BEVs noted in Electric vs Internal Combustion Vehicle TCO.
- **Model Year Timing at Disposal**: disposing of vehicles shortly before or after a manufacturer redesign or major model update can affect achieved resale value, since buyers may discount an outgoing generation.

### Depreciation Forecasting in the Replacement Timing Decision

The point at which a vehicle's declining residual value and rising maintenance cost combine to make replacement more economical than continued ownership follows the same economic logic as equipment replacement analysis:

$$Total\ Annual\ Cost_t = Depreciation_t + Maintenance_t + Operating_t$$

Since depreciation cost (in dollar terms) typically declines with vehicle age under a declining-balance model while maintenance cost typically rises, the combined cost curve is frequently U-shaped or relatively flat across a middle range of vehicle age, with the optimal replacement point occurring where the marginal cost of keeping the vehicle another year begins to exceed the annualized cost of replacing it.

$$EAC_{replace} = (C_{new} - PV(Resale_{future})) \times CRF$$

Comparing this equivalent annual cost of replacement against the actual marginal cost of continued ownership for the current vehicle — following the same equivalent-annual-cost logic established in Retrofit, Upgrade, and Modernization Economics for capital equipment — is the standard basis for fleet vehicle replacement timing decisions.

### Sensitivity of TCO to Residual Value Assumptions

**Example**

A fleet sedan with a $32,000 acquisition cost and a 5-year holding period is evaluated under two residual value scenarios: a base case of $9,500 and a pessimistic case of $6,800, reflecting uncertainty in used-market conditions at disposal.

$$\Delta TCO = 9{,}500 - 6{,}800 = \$2{,}700 \text{ over the 5-year holding period}$$



$$\Delta TCO_{annualized} \approx \frac{2{,}700}{5} = \$540/\text{year}$$

[Inference] Because residual value is realized only once, at the end of the holding period, and is therefore subject to the full multi-year forecast horizon's worth of market uncertainty, it is typically one of the more sensitive single inputs in a fleet vehicle TCO model — a relatively modest-looking percentage error in the residual value assumption can shift the annualized TCO by a magnitude comparable to a full year's maintenance cost variance, which argues for explicit sensitivity or scenario analysis around this input rather than reliance on a single-point forecast.

### Depreciation Forecasting's Role in Related Fleet Decisions

**Key Points**

- Residual value forecasts feed directly into the $Resale$ term of the Unified TCO Comparison Model in Electric vs Internal Combustion Vehicle TCO, and the greater forecasting uncertainty for BEV residual values noted there should be reflected as a wider sensitivity range rather than a single-point estimate when comparing drivetrains.
- Lease versus buy analysis for fleet vehicles depends directly on residual value forecasting, since a lease's implicit residual value assumption (set by the lessor) can be compared against the fleet's own internal residual value forecast to assess whether the lease pricing embeds favorable or unfavorable residual risk transfer.
- Vehicle replacement cycle policy — the standard age or mileage threshold at which a fleet disposes of vehicles — should be periodically re-validated against actual realized residual values and maintenance cost trends rather than fixed permanently at an initial assumption.

### Common Pitfalls

**Key Points**

- Applying a single generic depreciation rate across all vehicle classes and usage patterns without adjusting for the fleet's actual mileage profile, which is frequently well above typical consumer usage assumptions embedded in published depreciation rates.
- Treating residual value as a fixed, low-uncertainty input in TCO models despite it being one of the most sensitive and forecast-uncertain components, particularly over longer holding periods.
- Failing to validate published or third-party residual value forecasts against the organization's own historical disposal data where sufficient volume exists to do so.
- Applying ICE-derived depreciation curve shapes to BEVs without adjustment, given the distinct market dynamics and greater forecasting uncertainty specific to electric vehicle residual values.
- Ignoring the interaction between depreciation and maintenance cost curves when setting fleet replacement cycle policy, rather than evaluating the combined equivalent annual cost across candidate holding periods.

**Related Topics**

- Vehicle Ownership Cost Components
- Electric vs Internal Combustion Vehicle TCO
- Fleet Maintenance and Lifecycle Replacement Strategy
- Lease vs. Buy Analysis for Fleet Vehicles
- Retrofit, Upgrade, and Modernization Economics
- Total Cost of Ownership (TCO) Modeling for Capital Assets
- Telematics and Fleet Utilization Analytics
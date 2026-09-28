## Levelized Cost of Energy


### Definition and Purpose

Levelized Cost of Energy (LCOE) is a metric that expresses the total lifecycle cost of an energy-generating asset as a constant per-unit cost of the energy it produces, typically expressed in cost per kilowatt-hour ($/kWh) or cost per megawatt-hour ($/MWh). It converts the full stream of capital, operating, fuel, and financing costs over an asset's operating life into a single normalized figure, allowing direct cost comparison between energy generation technologies with very different cost structures and timing profiles — for example, a high-upfront-cost, low-operating-cost solar installation versus a low-upfront-cost, high-fuel-cost natural gas generator.

### LCOE Formula

$$LCOE = \frac{\sum_{t=0}^{n} \frac{C_t + O\&M_t + F_t}{(1+d)^t}}{\sum_{t=0}^{n} \frac{E_t}{(1+d)^t}}$$

Where $C_t$ is capital expenditure in year $t$, $O\&M_t$ is operating and maintenance cost in year $t$, $F_t$ is fuel cost in year $t$, $E_t$ is energy output (kWh or MWh) in year $t$, $d$ is the discount rate, and $n$ is the asset's operating life. The numerator is the present value of total lifecycle cost; the denominator is the present value of total lifetime energy output — LCOE is the ratio of the two, yielding a cost-per-unit-of-energy figure directly comparable across technologies.

### Key Points

- LCOE is a **levelized** metric — it spreads all cost and output over the asset's life using discounting, producing a single average figure rather than a year-by-year cost profile
- LCOE is widely used to compare generation technology options (solar, wind, natural gas, nuclear, coal) on a common cost basis, both for utility-scale planning and for organizational on-site generation investment decisions
- LCOE reflects the cost of generation only — it does not capture the value or cost of when the energy is delivered relative to demand (see Limitations below), which is an increasingly significant caveat as variable renewable generation share grows

### Cost Components by Technology Type

#### 1. Capital-Intensive, Low-Operating-Cost Technologies (Solar PV, Wind)

- Dominated by upfront capital expenditure (panels/turbines, installation, grid interconnection)
- Minimal fuel cost (zero marginal fuel cost for solar and wind)
- Low ongoing O&M cost relative to capital cost
- LCOE is therefore highly sensitive to capital cost, discount rate, and capacity factor (the actual output achieved relative to theoretical maximum output)

#### 2. Fuel-Intensive Technologies (Natural Gas, Coal)

- Lower relative capital cost per unit of capacity compared to renewables
- Fuel cost represents a substantial, recurring, and price-volatile component of total lifecycle cost
- LCOE is therefore highly sensitive to fuel price assumptions and forecast fuel price volatility over the asset's operating life

#### 3. Capital-Intensive, Long-Life Technologies (Nuclear, Hydroelectric)

- Very high upfront capital cost and long construction lead times
- Very low fuel cost (nuclear) or zero fuel cost (hydro) once operational
- Long operating life (often 40–60+ years) spreads capital cost over a large cumulative energy output, which can produce competitive LCOE despite high absolute capital cost

### Key Sensitivity Drivers

| Input Variable | Effect on LCOE |
| --- | --- |
| Capital cost | Higher capital cost increases LCOE directly, with effect magnified for capital-intensive technologies |
| Discount rate | Higher discount rate increases LCOE for capital-intensive technologies more than for fuel-intensive technologies, since it more heavily discounts far-future low-cost generation relative to near-term capital outlay |
| Capacity factor | Higher capacity factor (more actual output per unit of installed capacity) reduces LCOE by spreading fixed capital cost over more energy units |
| Fuel price | Directly affects LCOE for fuel-based technologies; negligible effect for solar/wind |
| Operating life/asset lifetime | Longer operating life generally reduces LCOE by extending the denominator's energy output, subject to increasing O&M cost in later years |

Because LCOE is highly sensitive to these inputs, published LCOE comparisons should be evaluated alongside the underlying assumptions (discount rate, capacity factor, fuel price forecast) rather than treated as fixed, assumption-free figures. Sensitivity analysis on discount rate and capacity factor assumptions is standard practice when using LCOE for investment decisions.

**Example (illustrative, not sourced to a specific current market figure)**

A utility-scale solar installation with $1,200/kW capital cost, 25% capacity factor, 25-year life, 6% discount rate, negligible fuel/O&M cost, versus a natural gas plant with $900/kW capital cost, 50% capacity factor, 30-year life, 6% discount rate, and a material fuel cost component — the relative LCOE ranking between the two depends materially on the fuel price assumption used, illustrating why fuel price sensitivity is typically the single largest driver of relative ranking between renewable and fuel-based LCOE comparisons. [Inference — actual current LCOE figures for specific technologies vary by region, project scale, and time period and should be sourced from current market data rather than assumed]

```mermaid
flowchart TD
    A[Estimate Capital Cost by Technology] --> D[Discount All Costs to Present Value]
    B[Estimate O and M Cost over Asset Life] --> D
    C[Estimate Fuel Cost over Asset Life, if applicable] --> D
    D --> E[Sum: PV of Total Lifecycle Cost]
    F[Estimate Annual Energy Output via Capacity Factor] --> G[Discount Energy Output to Present Value]
    G --> H[Sum: PV of Total Lifetime Energy Output]
    E --> I[LCOE = PV Cost / PV Energy Output]
    H --> I
    I --> J[Compare LCOE Across Technology Options]
```

### Application in TCO and Make-or-Buy Decisions

- **On-site generation vs. grid purchase (Make-or-Buy)**: LCOE of a proposed on-site generation asset (e.g., rooftop solar) can be compared directly against the organization's current grid electricity rate to evaluate whether on-site generation is financially favorable — a direct application of Make-or-Buy logic to energy sourcing
- **Power Purchase Agreement (PPA) evaluation**: LCOE provides a benchmark against which a proposed PPA price (a long-term contracted electricity purchase price from a third-party generator) can be assessed for reasonableness
- **Technology selection for facility energy planning**: Where an organization has discretion over generation technology (e.g., a campus or industrial site with on-site generation options), LCOE supports comparison across candidate technologies on a normalized cost basis

### Limitations

- LCOE does not account for the **time-of-delivery value** of energy — a kilowatt-hour delivered during peak demand periods is generally more valuable than one delivered during off-peak periods, a distinction LCOE does not capture since it averages cost over total output regardless of timing [Inference — this limitation is particularly material for variable renewable generation, whose output timing does not necessarily align with demand peaks, though the degree of misalignment is system- and region-specific]
- LCOE does not capture **system integration costs**, such as the cost of grid flexibility, storage, or backup capacity needed to accommodate variable generation sources at scale
- LCOE is highly sensitive to discount rate assumptions, and different studies or vendors may use different discount rate conventions, complicating direct comparison of LCOE figures from different sources without verifying the underlying assumptions
- LCOE reflects generation cost only and does not include transmission, distribution, or retail markup costs that determine the delivered price of electricity to an end consumer

### Related Topics

- Energy Efficiency Investment Analysis
- Net Present Value and Discounted Cash Flow Methods
- Sensitivity Analysis
- Power Purchase Agreements
- Alternative Fuel and Fleet Electrification Planning
- Building Life Cycle Cost Components
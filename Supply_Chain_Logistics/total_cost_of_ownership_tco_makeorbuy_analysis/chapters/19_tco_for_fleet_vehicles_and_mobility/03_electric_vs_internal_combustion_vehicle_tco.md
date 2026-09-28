## Electric vs Internal Combustion Vehicle TCO


### Definition and Purpose

Electric Vehicle (EV) versus Internal Combustion Engine (ICE) vehicle Total Cost of Ownership analysis is a comparative financial model that quantifies all direct and indirect costs of owning and operating each powertrain type over a defined holding period, in order to determine which option delivers lower total cost — independent of purchase price alone. Because EVs typically carry a higher acquisition cost but lower operating cost, and ICE vehicles show the inverse pattern, TCO is the standard framework for making an apples-to-apples comparison.

### TCO Cost Structure

$$TCO = C_{acq} + C_{energy} + C_{maint} + C_{insurance} + C_{tax/reg} + C_{infra} - V_{residual}$$

Where $C_{acq}$ is acquisition cost, $C_{energy}$ is fuel or electricity cost, $C_{maint}$ is maintenance and repair, $C_{insurance}$ is insurance premiums, $C_{tax/reg}$ is taxes, registration, and incentives, $C_{infra}$ is charging or fueling infrastructure cost, and $V_{residual}$ is the resale/salvage value at end of holding period.

### Key Points

- EV and ICE TCO models share the same structural formula but differ sharply in the weight of each cost category
- EVs shift cost from operating expense (fuel, maintenance) toward capital expense (higher purchase price, battery-related depreciation, charging infrastructure)
- The comparison is highly sensitive to annual mileage, local electricity/fuel prices, holding period, and available purchase incentives — a single "EV is cheaper" or "ICE is cheaper" conclusion does not generalize across all use cases

### Cost Category Comparison

#### 1. Acquisition Cost

- EVs generally carry a higher Manufacturer's Suggested Retail Price (MSRP) than a comparable ICE model within the same vehicle segment, primarily due to battery pack cost
- Government incentives (tax credits, rebates, grants) can substantially narrow or eliminate this gap depending on jurisdiction, vehicle eligibility, and program funding status at time of purchase [Unverified — incentive programs change frequently by region and are not stable inputs; current program details should be verified against the applicable government source at time of analysis]

#### 2. Energy Cost

- ICE operating cost is driven by fuel price ($/gallon or $/liter) and vehicle fuel economy (miles per gallon or liters per 100km)
- EV operating cost is driven by electricity price ($/kWh) and vehicle efficiency (kWh per 100 miles/km), plus charging losses (typically 10–15% between grid draw and battery storage)

$$Cost_{per\ mile,\ ICE} = \frac{Fuel\ Price\ (\$/gal)}{Fuel\ Economy\ (mpg)}$$



$$Cost_{per\ mile,\ EV} = \frac{Electricity\ Price\ (\$/kWh) \times Efficiency\ (kWh/mile)}{1 - Charging\ Loss\ \%}$$

- On a per-mile basis, electricity is typically cheaper than gasoline in most markets due to the higher thermodynamic efficiency of electric drivetrains (roughly 85–90% energy-to-wheel efficiency for EVs versus roughly 20–35% for ICE) [Inference — actual per-mile cost advantage depends heavily on local electricity and fuel prices, which vary significantly by region and time]
- Home/overnight charging is typically the lowest-cost energy source; DC fast charging at public stations is typically priced closer to, or sometimes above, gasoline cost per mile

#### 3. Maintenance and Repair Cost

- ICE vehicles require regular maintenance tied to the combustion drivetrain: oil changes, oil filters, spark plugs, timing belts, exhaust system, and transmission service
- EVs eliminate most of these line items since they lack an internal combustion engine, transmission (in most single-speed EV designs), and exhaust system
- EVs still require tire rotation, brake fluid, cabin filters, and coolant system service; regenerative braking typically extends brake pad life relative to ICE vehicles
- Battery degradation and potential mid-life battery replacement is an EV-specific cost risk not present in ICE TCO models (see Risk Factors below)

#### 4. Insurance

- EV insurance premiums are frequently higher than for comparable ICE vehicles, generally attributed to higher vehicle replacement cost, higher repair cost per claim (specialized technicians, battery pack replacement), and a smaller pool of historical claims data for actuarial pricing [Inference — the magnitude of the premium difference varies by insurer, model, and region, and narrows over time as EV claims data matures]

#### 5. Taxes, Registration, and Incentives

- Many jurisdictions offer purchase tax credits, reduced registration fees, HOV lane access, or exemption from certain emissions-related fees for EVs
- Some jurisdictions have introduced EV-specific annual registration surcharges intended to offset lost fuel tax revenue, which should be included as a recurring cost in the model
- ICE vehicles are subject to standard fuel taxes embedded in the price per gallon/liter, and in some jurisdictions, emissions testing fees

#### 6. Charging/Fueling Infrastructure

- EV TCO for fleet or individual ownership must account for home or depot charging equipment installation (Level 2 charger hardware and electrical work), which is a one-time capital cost with no ICE equivalent
- Fleet-scale EV adoption may require additional site electrical infrastructure upgrades (transformer capacity, panel upgrades), which should be amortized across the fleet's vehicle count over the infrastructure's useful life
- ICE vehicles incur no equivalent capital infrastructure cost, relying on existing public fuel retail networks

#### 7. Residual Value

- ICE residual value curves are well-established through decades of used-vehicle market data
- EV residual value is comparatively less predictable due to battery degradation uncertainty, the pace of EV technology improvement (newer models with longer range can depress resale value of older EVs faster than typical ICE depreciation), and evolving incentive/policy environments [Speculation — long-run EV residual value trends remain an active area of market observation and are not yet as stable as ICE residual benchmarks]

### Illustrative TCO Comparison (5-Year Holding Period)

| Cost Category | ICE Sedan | EV Sedan |
| --- | --- | --- |
| Acquisition Cost (net of incentives) | $28,000 | $32,000 |
| Energy Cost (5 yr, 12,000 mi/yr) | $9,000 | $4,500 |
| Maintenance (5 yr) | $4,500 | $1,800 |
| Insurance (5 yr) | $6,000 | $7,200 |
| Registration/Taxes (5 yr) | $1,200 | $1,500 |
| Charging Infrastructure | $0 | $1,200 |
| Residual Value (at Year 5) | −$9,000 | −$9,600 |
| **Total 5-Year TCO** | **$39,700** | **$38,600** |

*(Illustrative figures for structural comparison only; actual values depend on make/model, region, energy prices, and incentive eligibility at time of analysis.)*

### Breakeven Analysis

Because EVs typically have a higher upfront cost offset by lower running cost, a breakeven mileage or breakeven year can be calculated — the point at which cumulative EV TCO drops below cumulative ICE TCO.

$$Mileage^* = \frac{C_{acq,EV} - C_{acq,ICE}}{Cost_{per\ mile,\ ICE} - Cost_{per\ mile,\ EV}}$$

Vehicles driven above this breakeven annual mileage favor EV adoption on a pure cost basis; low-mileage use cases may never reach breakeven within a typical ownership period.

```mermaid
flowchart TD
    A[Define Holding Period and Annual Mileage] --> B[Model ICE Acquisition + Fuel + Maintenance + Insurance + Residual]
    A --> C[Model EV Acquisition + Electricity + Maintenance + Insurance + Infrastructure + Residual]
    B --> D[Compute Cumulative ICE TCO Curve]
    C --> E[Compute Cumulative EV TCO Curve]
    D --> F[Compare Curves at Each Year]
    E --> F
    F --> G{Crossover Point Exists?}
    G -- Yes --> H[Report Breakeven Mileage/Year]
    G -- No --> I[Report Dominant Option Across Full Period]
```

### Fleet-Specific Considerations

- Fleet operators evaluate EV/ICE TCO at the fleet level, amortizing shared charging infrastructure cost across all vehicles using it, rather than attributing full infrastructure cost to a single vehicle
- High daily-mileage fleet use cases (delivery, ride-hailing) tend to favor EV economics due to the fuel/energy cost advantage compounding over higher annual mileage
- Route predictability and depot-based (versus distributed) parking favor EV fleet adoption, since overnight depot charging avoids reliance on public fast-charging cost premiums
- Fleet residual value risk is typically managed through structured replacement cycles (e.g., 3–5 year vehicle turnover) rather than holding vehicles through the full depreciation curve

### Risk Factors Specific to EV TCO Models

- **Battery degradation**: Capacity loss over time can reduce effective range and, in some cases, trigger warranty-covered or out-of-pocket battery replacement; most manufacturers provide multi-year/mileage battery warranties that should be reflected as a cost mitigant in the model
- **Electricity price volatility**: Regional electricity rates, especially time-of-use commercial rates for fleet depots, can shift the energy cost advantage more than retail fuel price volatility in some markets [Inference — relative volatility of electricity versus fuel prices depends on the specific regional energy market]
- **Incentive policy risk**: Purchase incentives and tax credits are subject to legislative change and program funding limits, introducing model risk for multi-year fleet procurement planning
- **Charging infrastructure availability**: Public charging network density and reliability affect the practical usability and thus the effective cost of EV ownership for use cases without dedicated home/depot charging

### Related Topics

- Battery Degradation Modeling and Warranty Cost Impact
- Fleet Electrification Transition Planning
- Charging Infrastructure Capital Planning
- Residual Value Forecasting Methods
- Government EV Incentive Program Analysis
- Lifecycle Emissions and Carbon Cost Accounting (Scope 1/2/3)
- Breakeven Analysis
- Sensitivity Analysis
## Utility Tariffs and Demand Charges


### Definition and Purpose

Utility Tariffs and Demand Charges refer to the rate structures utilities use to bill commercial and industrial electricity customers, which typically combine a volumetric energy charge (cost per kWh consumed) with a separate demand charge (cost based on the customer's peak rate of power draw, in kW, during a billing period). Understanding tariff structure is foundational to accurately modeling facility energy cost within a TCO framework, since demand charges can represent a substantial and easily underestimated share of total electricity cost, and directly influence the economic case for measures such as storage, load shifting, and on-site generation covered in Renewable Energy and Storage Economics.

### Key Points

- A facility's total electricity bill is rarely just "kWh consumed × rate" — demand charges, time-of-use pricing, and other tariff components can materially change effective cost per unit of energy delivered
- Demand charges are based on peak power draw (kW), not total energy consumed (kWh), meaning two facilities with identical monthly energy consumption can have very different bills if their consumption patterns differ in peakiness
- Tariff structure directly determines which energy-related investments (storage, load shifting, efficiency, on-site generation) are financially attractive for a specific facility — the same measure can be highly valuable under one tariff structure and marginal under another

### Core Tariff Components

#### 1. Volumetric Energy Charge

The straightforward cost per unit of energy consumed, expressed in $/kWh, applied to total metered consumption over the billing period. This is the most intuitive and widely understood tariff component.

#### 2. Demand Charge

$$Demand\ Charge = Peak\ Demand\ (kW) \times Demand\ Rate\ (\$/kW)$$

Peak demand is typically measured as the highest average power draw sustained over a short interval (commonly 15 minutes) at any point during the billing period, not the highest instantaneous draw. A single brief spike in power use can set the demand charge for the entire billing period, even if that peak occurred for only a few minutes.

**Example**

A facility with average consumption of 50,000 kWh/month but a single 15-minute peak of 500 kW (perhaps triggered by simultaneous equipment startup) faces a demand charge based on that 500 kW peak for the full month, even though the facility's typical operating draw is far lower — illustrating why demand charge management focuses specifically on peak reduction rather than overall consumption reduction.

#### 3. Time-of-Use (TOU) Pricing

Energy (and sometimes demand) rates that vary by time period, typically structured as:

- **On-peak period**: Highest rates, corresponding to periods of highest system-wide demand (commonly weekday afternoons/early evenings)
- **Mid-peak/shoulder period**: Intermediate rates
- **Off-peak period**: Lowest rates, corresponding to periods of lowest system-wide demand (commonly overnight)

TOU pricing creates a direct financial incentive to shift flexible load (or discharge stored energy) from on-peak to off-peak periods.

#### 4. Ratchet Clauses

Some demand charge structures include a "ratchet" provision, under which the billed demand for a given month is set as the greater of the current month's peak demand or a specified percentage (commonly 50–90%) of the customer's highest peak demand from a prior period (often the preceding 11–12 months). Ratchet clauses mean a single unusually high peak can elevate demand charges for many subsequent months, even if actual demand returns to normal levels immediately afterward.

#### 5. Fixed/Customer Charges

A flat monthly charge independent of consumption or demand, covering the utility's fixed cost of providing metering, billing, and connection infrastructure regardless of usage level.

#### 6. Power Factor Charges

Charges or penalties applied when a facility's power factor (the ratio of real power used to apparent power drawn) falls below a specified threshold, reflecting the additional grid capacity required to serve loads with poor power factor (common in facilities with significant motor or inductive equipment loads).

### Illustrative Bill Breakdown

| Component | Monthly Amount (illustrative) | Share of Bill |
| --- | --- | --- |
| Volumetric Energy Charge | $18,000 | 60% |
| Demand Charge | $9,000 | 30% |
| Fixed/Customer Charge | $500 | 2% |
| Power Factor Penalty | $1,500 | 5% |
| Taxes/Fees | $1,000 | 3% |
| **Total** | **$30,000** | **100%** |

*(Illustrative proportions only; actual tariff composition varies substantially by utility, rate class, region, and facility load profile — facilities with peaky load patterns typically show a higher demand charge share than shown here.)*

### Demand Charge Management Strategies

```mermaid
flowchart TD
    A[Analyze Interval Load Data] --> B[Identify Peak Demand Events and Drivers]
    B --> C{Peak is Predictable/Controllable?}
    C -- Yes --> D[Load Shifting/Scheduling to Flatten Peak]
    C -- No --> E[Evaluate Storage for Peak Shaving]
    D --> F[Model Demand Charge Reduction Value]
    E --> F
    F --> G[Compare Reduction Value vs Implementation Cost]
    G --> H{Financially Justified?}
    H -- Yes --> I[Implement Peak Management Measure]
    H -- No --> J[Monitor and Reassess as Load Profile Changes]
```

- **Load scheduling**: Staggering equipment startup or shifting flexible/deferrable processes away from periods that would otherwise coincide to create a peak
- **Peak shaving via storage**: Discharging a battery system during periods approaching the facility's demand threshold, directly reducing metered peak demand (see Renewable Energy and Storage Economics)
- **On-site generation coincident with peak**: Operating on-site generation (solar, backup generators used for peak shaving where permitted) during anticipated peak periods to reduce grid draw
- **Equipment sequencing controls**: Building automation system logic that prevents multiple high-draw pieces of equipment from starting simultaneously

### Tariff Structure and Investment Decision Interaction

- A facility on a tariff with a high demand-charge-to-energy-charge ratio will see proportionally greater value from peak-shaving measures (storage, load shifting) than from pure energy-consumption-reduction measures (efficiency upgrades that reduce total kWh but not necessarily peak kW)
- A facility on a tariff with strong time-of-use energy pricing differentials will see proportionally greater value from load-shifting and energy-arbitrage measures than a facility on a flat volumetric rate
- Accurately modeling the applicable tariff structure — rather than using an average blended $/kWh rate — is a prerequisite for correctly evaluating the financial case for any facility energy investment, since a simplified average rate can materially understate or overstate the value of demand-focused or time-shifting measures [Inference — the degree of distortion from using a simplified average rate depends on how significant the demand charge and TOU differential components are within the specific applicable tariff]

### Regulatory and Rate Design Context

- Utility rate structures are typically approved through a regulatory rate case process (varying by jurisdiction) and are subject to periodic revision, meaning tariff assumptions used in multi-year investment analysis carry a degree of policy risk
- Rate class eligibility (commercial vs. industrial, size thresholds) determines which specific tariff a facility is billed under, and facilities near a rate class threshold may have some ability to influence which tariff structure applies to them through load management
- Some jurisdictions offer optional tariff structures (e.g., real-time pricing, alternative demand charge structures) that customers can elect into, requiring a facility-specific cost comparison to determine the most favorable available option

### Limitations

- Demand charge structures vary substantially across utilities and jurisdictions, making generic guidance less useful than facility-specific tariff analysis using the actual applicable rate schedule
- Interval-level (typically 15-minute) load data is required for accurate demand charge modeling; monthly total consumption data alone is insufficient to identify peak demand drivers or evaluate peak-shaving measure effectiveness
- Tariff structures are subject to periodic regulatory revision, introducing forecast risk into long-term investment analysis that assumes current tariff structure remains stable over the full analysis period

### Related Topics

- Renewable Energy and Storage Economics
- Energy Efficiency Investment Analysis
- Levelized Cost of Energy
- Facilities Management Costs
- Sensitivity Analysis
- Power Purchase Agreements
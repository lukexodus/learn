## Fleet Electrification TCO Case Study


### Overview

This case study examines the Total Cost of Ownership (TCO) analysis behind a regional delivery company's decision to electrify its light/medium-duty delivery van fleet. Fleet electrification is a distinctive Make-or-Buy-adjacent decision: rather than choosing between internal production and external sourcing, the company is choosing between two competing asset acquisition paths (diesel/ICE versus battery-electric vehicles) with fundamentally different cost structures — high upfront capital versus lower operating cost — making it a canonical capital-asset TCO comparison rather than a traditional sourcing decision.

### Case Background

**Company profile**: A regional parcel delivery company operates 60 light/medium-duty delivery vans, each averaging approximately 55,000 miles/year on urban and suburban delivery routes — a high-utilization duty cycle considered favorable for electrification economics.

**Decision trigger**: The current diesel van fleet is approaching its standard replacement cycle; the company must decide whether to replace like-for-like with diesel vans or transition to battery-electric vans (BEVs) as part of the replacement cycle.

**Industry context**: As of 2026, industry cost-analysis reporting indicates the purchase price gap between electric and diesel commercial vehicles has narrowed to roughly 15–25% for most light and medium-duty vehicle classes, while electric drivetrain maintenance costs have proven out at approximately 40–60% below combustion equivalents over the first 150,000 miles. Reported five-year TCO ranges for commercial electric vans commonly span approximately $65,000–$95,000 per vehicle in the US, compared with $70,000–$105,000 for gasoline or diesel equivalents, depending on range, payload, and charging strategy. These figures originate from third-party industry cost-analysis publications rather than a single authoritative source, and should be treated as directional market benchmarks rather than figures applicable without adjustment to any specific fleet's duty cycle, region, or vehicle class. [Inference — third-party industry reporting; actual costs vary substantially by vehicle class, region, electricity/diesel pricing, and specific incentive eligibility at time of purchase]

### Step 1: Establish the Baseline Diesel TCO

| Cost Element (per vehicle, 5-year horizon) | Diesel Van |
| --- | --- |
| Purchase price | $48,000 |
| Fuel cost (55,000 mi/yr at reported $0.15–$0.35/mile range, midpoint used) | $13,750/year |
| Annual maintenance | $4,000/year (industry-typical range $3,000–$5,000 for diesel commercial vans) |
| Estimated residual value at 5 years | $9,500 |
| Compliance/emissions risk | Increasing, per industry commentary citing tightening emissions regulation timelines |

### Step 2: Model the Electric Van TCO

| Cost Element (per vehicle, 5-year horizon) | Electric Van |
| --- | --- |
| Purchase price (before incentives) | $62,000 |
| Applicable incentives (illustrative, jurisdiction-dependent) | -$12,000 |
| Net purchase price | $50,000 |
| Energy cost (55,000 mi/yr at reported $0.04–$0.05/mile industry range, midpoint used) | $2,475/year |
| Annual maintenance | $2,000/year (industry-typical range $1,500–$2,500 for electric commercial vans) |
| Estimated residual value at 5 years | $11,000 (residual value trajectories for EVs are described in industry reporting as diverging from ICE vehicles, in either direction depending on market segment and battery health perception) |
| Charging infrastructure cost (allocated per vehicle) | $3,200 one-time, amortized |

Industry commentary specifically flags charging infrastructure cost as a cost category diesel fleets do not face at all, making it one of the categories most likely to be omitted or underestimated in a naive EV TCO comparison that simply substitutes energy cost for fuel cost without accounting for supporting infrastructure. [Inference — this is a general pattern noted across multiple industry sources rather than a claim about this specific company's infrastructure requirement, which depends on depot layout, grid capacity, and charging strategy]

### Step 3: Five-Year Discounted TCO Comparison

$$TCO_{Diesel} = C_{purchase} + \sum_{t=1}^{5} \frac{C_{fuel,t} + C_{maint,t}}{(1+r)^t} - \frac{S_{residual,5}}{(1+r)^5}$$



$$TCO_{Electric} = C_{purchase,net} + C_{charging,infra} + \sum_{t=1}^{5} \frac{C_{energy,t} + C_{maint,t}}{(1+r)^t} - \frac{S_{residual,5}}{(1+r)^5}$$

Using an 8% discount rate:

$$TCO_{Diesel} = \$48{,}000 + \sum_{t=1}^{5} \frac{\$17{,}750}{(1.08)^t} - \frac{\$9{,}500}{(1.08)^5} \approx \$48{,}000 + \$70{,}890 - \$6{,}465 \approx \$112{,}425$$



$$TCO_{Electric} = \$50{,}000 + \$3{,}200 + \sum_{t=1}^{5} \frac{\$4{,}475}{(1.08)^t} - \frac{\$11{,}000}{(1.08)^5} \approx \$53{,}200 + \$17{,}870 - \$7{,}487 \approx \$63{,}583$$

Under this constructed comparison, the electric van shows a substantially lower five-year TCO than diesel, driven primarily by the large energy-cost and maintenance-cost differentials compounding across 55,000 annual miles — consistent with industry reporting that high-mileage, high-utilization duty cycles (of the kind this delivery fleet exhibits) tend to see the fastest and most favorable electrification payback. [Inference — illustrative figures constructed for this case study using midpoints of reported industry ranges; a real analysis must use vehicle-specific quotes, the company's actual electricity/diesel rates, and current incentive eligibility rather than industry-average figures]

**Crossover point**: Industry reporting describes the TCO crossover point — where cumulative EV savings exceed the purchase price premium — as having compressed to a range of approximately month 28 to month 42 for typical commercial fleet applications as of 2026 reporting, a meaningful acceleration from the 60-plus-month crossover period described for prior years. [Inference — this crossover timeline is duty-cycle and vehicle-class dependent, and this company's specific crossover point should be calculated directly from its own cost inputs rather than assumed from industry averages]

```mermaid
flowchart TD
    A[Fleet Electrification TCO Decision] --> B[Step 1: Establish Diesel Baseline TCO]
    A --> C[Step 2: Model Electric Van TCO Including Charging Infrastructure]
    B --> D[Step 3: Five-Year Discounted TCO Comparison]
    C --> D
    D --> E{TCO Favors Electric?}
    E -- Yes --> F[Assess Duty-Cycle Suitability and Charging Feasibility]
    E -- No/Marginal --> G[Consider Partial or Delayed Electrification]
    F --> H[Phased Fleet Replacement Plan]
```

### Step 4: Duty-Cycle Suitability and Non-Financial Risk Factors

A favorable TCO result does not automatically mean every vehicle in the fleet should electrify immediately. Industry guidance frames this as a **readiness assessment**, identifying which vehicles, routes, and use cases are electrification-ready today versus requiring future technology improvement or operational modification:

- **Route range compatibility**: Routes with predictable daily mileage well within vehicle range and reliable depot-return patterns are considered strong electrification candidates; long-haul or unpredictable-route vehicles may not be.
- **Charging infrastructure feasibility**: Depot electrical service capacity, available charging windows between shifts, and any required electrical service upgrades must be assessed before infrastructure costs can be reliably estimated.
- **Battery degradation and warranty risk**: Industry reporting notes that modern battery packs show long-term reliability with 8–10 year warranties common in many markets, which mitigates but does not eliminate residual-value uncertainty tied to perceived battery health at resale.
- **Cost of a rushed or poorly planned deployment**: Industry commentary specifically quantifies the potential cost of electrification mistakes — citing wrong vehicle selection, inadequate charging infrastructure, unplanned electrical service upgrades, and operational disruption from rushed deployment — as potentially exceeding $200,000 in cumulative avoidable cost, underscoring the value of the phased readiness-assessment approach over an all-at-once fleet conversion. [Inference — this figure originates from third-party industry commentary as a general order-of-magnitude warning rather than a company-specific estimate]

### Outcome and Phased Approach

Based on the favorable TCO comparison and confirmed route-range/charging feasibility for approximately 70% of the current fleet, the company adopts a phased electrification plan:

- **Phase 1**: Electrify the highest-mileage, most route-predictable 20 vans first, aligned with confirmed depot charging capacity.
- **Phase 2**: Expand charging infrastructure capacity in parallel with Phase 1 operation, informed by real-world energy cost and uptime data from the initial deployment.
- **Phase 3**: Electrify remaining eligible vans over the following two replacement cycles, while continuing to monitor routes not yet electrification-ready for future technology or infrastructure changes that could shift their suitability.

### Key Lessons from This Case

- **High-utilization duty cycles materially favor electrification economics**: The compounding of per-mile energy and maintenance savings across 55,000 annual miles is the primary driver of favorable TCO in this case; lower-mileage fleets would see a slower and less certain payback.
- **Charging infrastructure is a distinct, easily underestimated cost category**: Unlike a direct fuel-to-energy cost substitution, infrastructure cost has no diesel-side analog and requires separate, site-specific estimation.
- **Incentive dependency introduces a variable, jurisdiction-specific input**: Purchase price incentives materially affect the TCO comparison and should be treated as a current-policy-dependent input requiring verification at time of purchase, not a fixed assumption.
- **A favorable fleet-average TCO does not mean uniform electrification suitability**: Route-level readiness assessment is necessary to avoid the documented risk of costly, poorly planned rushed deployment.

### Related Topics

- EV Charging Infrastructure Planning and Depot Electrical Capacity Assessment
- Residual Value and Battery Degradation Risk in Electric Fleet Assets
- Government Incentive Programs and Their Effect on Capital TCO Modeling
- Route and Duty-Cycle Readiness Assessment Frameworks
- Capital Avoidance and Phased Asset Replacement Strategy
- Life Cycle Costing and Asset Management Standards (ISO 55000 series)
- Emissions Compliance Risk as a Forward-Looking TCO Input
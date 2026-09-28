## Facilities and Energy Investment Case Study


### Overview

This case study examines a Total Cost of Ownership (TCO) analysis for a facilities and energy capital investment decision — a manufacturing company evaluating whether to invest in an on-site solar photovoltaic (PV) system with battery storage, versus continuing to purchase 100% of its electricity from the grid. Facilities and energy investment decisions are a distinct application of TCO/Make-or-Buy methodology: the "Make" option (self-generate energy) requires large upfront capital investment against a long asset life, while the "Buy" option (continued grid purchase) carries no capital cost but full exposure to future energy price volatility — a risk-versus-capital tradeoff structurally similar to the fleet electrification and cloud migration cases but centered on energy economics specifically.

### Case Background

**Company profile**: A mid-sized manufacturing facility consumes approximately 4.2 million kWh of electricity annually, currently purchased entirely from the grid at a blended commercial rate.

**Decision trigger**: The facility's roof (installed 8 years ago) is due for replacement within 3 years regardless of the energy decision, creating a natural window to combine roof replacement with solar PV installation, since installing PV on a roof shortly before its own replacement would be economically wasteful. Additionally, the company's corporate sustainability commitments include a stated emissions-reduction target relevant to this facility.

**Candidate options**:

- **Option A — Continue full grid purchase** (status quo, no capital investment)
- **Option B — Install on-site solar PV without battery storage** (self-generate a portion of demand, remain grid-connected for balance)
- **Option C — Install on-site solar PV with battery storage** (self-generate plus store excess generation for use during non-generating hours, reducing grid dependency further)

### Step 1: Establish the Grid-Only Baseline (Option A)

| Cost Element | Annual Cost |
| --- | --- |
| Electricity purchase (4.2M kWh at blended $0.11/kWh commercial rate) | $462,000 |
| Projected annual rate escalation (assumed 3.5%/year, consistent with typical utility rate escalation planning assumptions) | Applied cumulatively across projection horizon |
| Demand charges (peak load-based utility charges) | $85,000 |
| **Total Annual Baseline Energy Cost (Year 1)** | **$547,000** |

The projected rate escalation assumption is a critical and uncertain input: this case uses a 3.5% annual escalation as an illustrative planning assumption consistent with commonly used utility planning conventions, but actual future utility rates depend on regional energy market conditions, regulatory decisions, and fuel price trends that cannot be forecast with certainty over a multi-year horizon. [Inference — the specific escalation rate is a planning assumption requiring validation against the company's own regional utility's historical rate trends and any available utility rate-case filings, not a guaranteed future outcome]

### Step 2: Model the Solar PV Without Storage Option (Option B)

| Cost Element | Value |
| --- | --- |
| System capital cost (PV system sized to offset ~55% of annual demand) | $1,850,000 |
| Available incentives/tax credits (illustrative, jurisdiction and policy-dependent) | -$555,000 |
| Net capital cost | $1,295,000 |
| Annual operations and maintenance (inverter servicing, panel cleaning, monitoring) | $28,000/year |
| Estimated annual generation value (offsetting ~55% of the $462,000 purchased-electricity baseline, before escalation) | -$254,000/year (cost avoidance) |
| Remaining grid purchase (45% of demand, still subject to rate escalation) | $208,000/year (Year 1) + demand charges largely unchanged |
| System useful life | 25 years (typical PV panel warranty/performance-life range) |

**Key limitation of Option B**: Without storage, the system can only offset demand during actual generation hours (daylight), meaning any generation exceeding real-time facility demand is either exported to the grid (at a rate typically lower than the retail purchase rate, depending on the jurisdiction's net-metering or export-compensation policy) or curtailed — limiting the system's effective offset percentage below its nameplate generation capacity relative to the facility's actual demand profile. [Inference — the specific effective offset percentage depends heavily on the facility's hourly demand profile relative to the solar generation profile, and on the jurisdiction's specific net-metering/export compensation policy, both of which must be modeled with facility-specific hourly data for an accurate real analysis]

### Step 3: Model the Solar PV With Battery Storage Option (Option C)

| Cost Element | Value |
| --- | --- |
| System capital cost (PV system plus battery storage, sized for ~75% annual demand offset including time-shifted storage use) | $2,780,000 |
| Available incentives/tax credits (illustrative, jurisdiction and policy-dependent, often more favorable for storage-inclusive systems) | -$920,000 |
| Net capital cost | $1,860,000 |
| Annual operations and maintenance (PV plus battery system) | $48,000/year |
| Estimated annual generation/storage value (offsetting ~75% of baseline, including time-shifted use during non-generating hours) | -$347,000/year (cost avoidance) |
| Demand charge reduction (battery discharge during peak-demand periods reduces demand charges specifically) | -$35,000/year (partial reduction of the $85,000 baseline demand charge) |
| Remaining grid purchase | $115,000/year (Year 1) + reduced demand charges |
| Battery system useful life/replacement consideration | 10–15 years typical, potentially requiring one mid-life battery replacement within a 25-year PV system life |

**Key advantage of Option C over Option B**: The addition of battery storage allows the system to specifically target peak-demand-charge reduction (by discharging stored energy during the facility's highest-demand periods) in addition to simple energy-cost offset — a distinct value stream not available to a non-storage PV system, and often a significant portion of the total financial benefit in facilities with high demand charges relative to energy charges.

### Step 4: Twenty-Five Year Discounted TCO Comparison

```mermaid
flowchart TD
    A[Facilities Energy Investment Decision] --> B[Option A: Continue Grid-Only Purchase]
    A --> C[Option B: Solar PV Without Storage]
    A --> D[Option C: Solar PV With Battery Storage]
    B --> E[No Capital Cost, Full Exposure to Rate Escalation]
    C --> F[Moderate Capital Cost, Partial Rate Escalation Protection]
    D --> G[Higher Capital Cost, Greater Rate and Demand-Charge Protection]
    E --> H[25-Year Discounted TCO Comparison]
    F --> H
    G --> H
    H --> I[Investment Decision Aligned to Roof Replacement Timing]
```

$$TCO_{OptionA} = \sum_{t=1}^{25} \frac{C_{energy,1} \times (1+e)^{t-1} + C_{demand}}{(1+r)^t}$$



$$TCO_{OptionB \text{ or } C} = C_{capital,net} + \sum_{t=1}^{25} \frac{C_{O\&M,t} + C_{remaining grid,t}}{(1+r)^t} + C_{battery replacement (Option C only)}$$

Using a 3.5% annual energy rate escalation ($e$), a 7% discount rate ($r$), and incorporating a one-time battery replacement cost for Option C at approximately Year 12:

- **Option A (25-year discounted TCO)**: The escalating grid-only cost, discounted over 25 years, yields a substantial cumulative present value driven primarily by the compounding effect of the assumed 3.5% annual rate escalation applied to a large and growing nominal annual cost base.
- **Option B (25-year discounted TCO)**: The net capital cost plus discounted remaining grid purchases and O&M shows a lower cumulative TCO than Option A once the avoided-escalation benefit compounds over the long horizon, though the crossover point (the year at which cumulative Option B cost falls below cumulative Option A cost) occurs several years into the analysis period due to the large upfront capital outlay.
- **Option C (25-year discounted TCO)**: Shows the greatest degree of rate-escalation and demand-charge protection, but also the highest capital cost and the added complexity of a mid-life battery replacement cost; whether Option C's additional capital cost over Option B is justified depends on the facility's specific demand-charge structure and the relative value of additional escalation protection versus simply achieving a lower nominal capital outlay via Option B. [Inference — illustrative directional comparison constructed for this case study; actual comparative outcomes are highly sensitive to the assumed rate escalation, the facility's specific hourly demand profile, and current incentive/tax credit policy at time of investment, all of which require detailed facility-specific modeling and current policy verification for a real investment decision]

### Step 5: Non-Financial and Risk Considerations

- **Roof replacement timing synergy**: Combining the PV installation with the already-necessary roof replacement avoids the wasted cost of installing PV on a roof that would need to be removed and reinstalled shortly afterward — a scheduling consideration that is not itself a TCO line item but materially affects the decision's practical feasibility and least-cost execution sequencing.
- **Corporate sustainability commitment alignment**: The stated emissions-reduction target provides a qualitative decision factor independent of the pure financial TCO comparison, potentially justifying selection of Option C over Option B even if Option B shows a marginally more favorable pure financial TCO, depending on how the company weighs its sustainability commitment against incremental cost.
- **Energy price volatility risk reduction**: Beyond the point-estimate rate-escalation assumption used in the base TCO model, self-generation options (B and C) provide genuine risk reduction against energy price volatility scenarios more severe than the base-case assumption — a risk-mitigation value that a single-point-estimate TCO comparison does not fully capture, and which could be modeled through a supplementary scenario analysis (e.g., comparing outcomes under a low, base, and high rate-escalation scenario) for a more complete risk picture.
- **Incentive/policy risk**: The capital cost estimates for Options B and C depend on current tax credit and incentive policy remaining available and unchanged through the procurement and installation timeline; policy changes affecting incentive eligibility or value represent a risk specifically relevant to the timing of any final investment decision. [Behavior may vary as energy policy and incentive programs are subject to legislative and regulatory change]

### Outcome

Based on the combined financial TCO analysis (favoring self-generation over the 25-year horizon once escalation is incorporated), the scheduling synergy with the necessary roof replacement, and alignment with the corporate sustainability commitment, the company selects Option C (solar PV with battery storage), timing the installation to coincide directly with the planned roof replacement to avoid redundant work, and structuring the capital investment to lock in currently available incentive eligibility ahead of any potential future policy change.

### Key Lessons from This Case

- **Facility-specific hourly demand profiles are essential inputs, not optional detail**: The effective value of solar generation (and the incremental value of adding storage) depends heavily on how well the generation profile aligns with the facility's actual hourly demand pattern — a facility-specific data requirement that cannot be approximated from generic industry averages alone.
- **Demand charges represent a distinct value stream from energy charges**: Battery storage's ability to specifically target peak-demand-charge reduction is a separate and sometimes substantial financial benefit beyond simple kWh offset, and should be modeled as its own line item rather than folded generically into "energy savings."
- **Rate escalation assumptions drive long-horizon comparisons significantly**: Because energy investment decisions are typically evaluated over very long asset lives (20–25+ years), the assumed annual rate escalation percentage has an outsized compounding effect on the comparison outcome, warranting explicit sensitivity analysis across multiple escalation scenarios rather than reliance on a single point estimate.
- **Natural scheduling synergies (like a concurrent roof replacement) can be decisive practical factors**: Even a financially favorable investment can be poorly timed if it ignores an already-necessary related capital project; aligning timing avoided a clearly wasteful redundant cost.

### Related Topics

- Energy Price Escalation Scenario Modeling and Sensitivity Analysis
- Demand Charge Reduction Strategies and Battery Storage Dispatch Optimization
- Government Incentive Programs and Policy Risk in Capital Energy Investment
- Corporate Sustainability Commitments as Non-Financial Decision Criteria
- Life Cycle Costing and Asset Management Standards (ISO 55000 series) Applied to Facility Assets
- Fleet Electrification TCO Case Study (parallel capital-vs-operating-cost energy investment pattern)
- Net Metering and Energy Export Compensation Policy
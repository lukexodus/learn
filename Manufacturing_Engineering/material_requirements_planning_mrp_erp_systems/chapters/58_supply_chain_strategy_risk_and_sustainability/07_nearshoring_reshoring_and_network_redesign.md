## Nearshoring, Reshoring, and Network Redesign


### Conceptual Foundations

Nearshoring, reshoring, and network redesign refer to strategic decisions about the geographic placement of production and sourcing nodes within a supply chain, made in response to cost shifts, risk concentration, lead-time pressure, or regulatory change. These are distinguished by relocation direction:

**Key Points**

- **Offshoring**: Locating production or sourcing in a distant, typically lower-labor-cost country relative to the primary demand market (the baseline condition these strategies react against).
- **Nearshoring**: Relocating production or sourcing to a country geographically closer to the demand market, often within the same continent or trade bloc, primarily to reduce transit lead time and logistics risk while retaining some labor-cost advantage.
- **Reshoring**: Relocating production back to the home/demand-market country entirely, prioritizing supply security, quality control, and lead-time minimization over labor-cost arbitrage.
- **Friendshoring**: [Inference — this term is used inconsistently across industry sources] Concentrating sourcing among politically aligned or trusted-partner countries, distinct from pure geographic proximity, driven primarily by geopolitical risk mitigation rather than cost or lead time alone.

Unlike the tariff and sustainability topics covered elsewhere in this chapter, network redesign is fundamentally a strategic/capital-planning decision rather than a transactional MRP calculation — but it directly determines the master data (vendor locations, routings, lead times, sourcing rules) that MRP subsequently operates against, which is why it belongs in the same planning discipline.

### Decision Drivers

===MERMAID_DIAGRAM===

flowchart TD

A[Network Redesign Decision] --> B[Cost Factors]

A --> C[Risk Factors]

A --> D[Service Factors]

B --> B1[Labor cost differential]

B --> B2[Total landed cost incl. tariffs/freight]

B --> B3[Facility/capital investment cost]

C --> C1[Geopolitical/trade policy volatility]

C --> C2[Single-source/single-region concentration]

C --> C3[Currency exchange exposure]

D --> D1[Lead time to market]

D --> D2[Demand responsiveness / agility]

D --> D3[Quality control and IP protection]

B1 --> E[Total Cost of Ownership Model]

B2 --> E

B3 --> E

C1 --> F[Risk-Adjusted Sourcing Score]

C2 --> F

C3 --> F

D1 --> G[Service-Level Impact Model]

D2 --> G

D3 --> G

E --> H[Network Redesign Decision Output]

F --> H

G --> H



```
### Total Cost of Ownership (TCO) Modeling

A pure landed-cost comparison (covered under global trade and tariff impacts) is necessary but insufficient for network redesign decisions, since it omits capital investment, transition cost, and risk-adjusted cost of disruption. A TCO model for a sourcing-location decision typically extends landed cost with:

$$TCO = LC \times V + C_{transition} + C_{capital} + (P_{disruption} \times C_{disruption})$$

Where $LC$ is landed cost per unit, $V$ is annual volume, $C_{transition}$ is one-time transition cost (supplier qualification, tooling transfer, dual-run overlap), $C_{capital}$ is amortized facility/equipment investment if reshoring into owned capacity, $P_{disruption}$ is the estimated probability of a significant supply disruption in a given period, and $C_{disruption}$ is the estimated cost of that disruption (expedite freight, lost sales, safety stock carrying cost).

**Example**
Comparing an existing offshore source (landed cost \$28/unit, annual volume 100,000 units, low transition cost since already qualified) against a nearshore alternative (landed cost \$34/unit, one-time qualification cost of \$150,000, but disruption probability reduced from an estimated 8% to 2% per year with an estimated disruption cost of \$500,000 per event):

$$TCO_{offshore} = (28 \times 100000) + 0 + 0 + (0.08 \times 500000) = 2,800,000 + 40,000 = 2,840,000$$

$$TCO_{nearshore, year 1} = (34 \times 100000) + 150000 + 0 + (0.02 \times 500000) = 3,400,000 + 150,000 + 10,000 = 3,560,000$$

In year one, the offshore option remains lower TCO despite higher disruption-risk exposure; the nearshore option's transition cost is a one-time charge, so a multi-year TCO comparison (amortizing $C_{transition}$ across the qualification's useful life) is required before drawing a sourcing conclusion, since a single-year snapshot understates the nearshore option's long-run competitiveness. [Inference — the specific breakeven year depends entirely on the assumed disruption probability and volume stability, which are inherently uncertain estimates rather than fixed facts.]

### Master Data and System Impact of Network Redesign

Network redesign decisions cascade into concrete ERP master data changes, distinct from the strategic analysis itself:

**Key Points**
- **New vendor/plant master records**: Each redesign introduces new source records requiring full qualification data — capacity, lead time, quality certifications, incoterm defaults — before the planning engine can allocate demand to them.
- **Dual-run/parallel sourcing period**: Most transitions require an overlap period where both the legacy and new source are active in the approved source list simultaneously, with the planning engine gradually shifting allocation percentages (source-split ratios) rather than an instantaneous cutover, to de-risk the transition.
- **BOM and routing re-validation**: A new production location may use different equipment, tooling, or process routings, requiring the routing master to be re-validated (and potentially re-engineered) rather than assumed identical to the legacy site.
- **Lead time and safety stock recalculation**: Shorter geographic distance in nearshoring/reshoring typically reduces transit lead time, which should trigger a recalculation of reorder points and safety stock levels rather than carrying forward parameters calibrated for the prior, longer lead time.

### Source Allocation Transition Modeling

A phased transition is commonly modeled as a time-based allocation split across the planning horizon:

| Period | Legacy Source Allocation | New Source Allocation |
|---|---|---|
| Month 1–3 | 100% | 0% (qualification/pilot phase) |
| Month 4–6 | 70% | 30% |
| Month 7–9 | 40% | 60% |
| Month 10+ | 0% | 100% |

The planning engine applies these percentages during source-list resolution when splitting a period's net requirement across multiple approved sources, which is functionally similar to standard multi-vendor allocation logic but driven by a deliberate transition schedule rather than a static sourcing-percentage policy.

### Risk Concentration Analysis

Network redesign is frequently motivated by diversifying single-source or single-region dependency. A simple concentration metric commonly used is a Herfindahl-Hirschman Index (HHI) analog applied to sourcing share:

$$HHI_{sourcing} = \sum_{i=1}^{n} s_i^2 \times 10000$$

Where $s_i$ is the fraction of total spend or volume sourced from region/supplier $i$. A higher HHI indicates greater concentration risk; [Speculation] thresholds for "acceptable" concentration vary substantially by industry and criticality of the item, and no universal standard threshold applies across all supply chain contexts.

**Example**
An item currently sourced 90% from a single country and 10% from a secondary source:

$$HHI = (0.90^2 + 0.10^2) \times 10000 = (0.81 + 0.01) \times 10000 = 8200$$

After redesign to a 50/30/20 three-region split:

$$HHI = (0.50^2 + 0.30^2 + 0.20^2) \times 10000 = (0.25 + 0.09 + 0.04) \times 10000 = 3800$$

The lower resulting HHI reflects reduced concentration risk, which is the quantitative rationale often used to justify network diversification even when it does not minimize unit cost.

### Interaction with Related Planning Disciplines

===MERMAID_DIAGRAM===
flowchart LR
    A[Network Redesign Decision] --> B[Global Trade & Tariff Impacts]
    A --> C[Sustainable Sourcing & Carbon Tracking]
    A --> D[Supplier Risk Scoring]
    B -->|Tariff exposure changes with new origin| A
    C -->|Shorter transit often reduces transport emissions| A
    D -->|Diversification reduces concentration risk score| A
```

Network redesign does not operate in isolation: a nearshoring decision that reduces tariff exposure (by shifting country of origin to a preferential trade agreement partner) simultaneously affects the landed-cost calculation discussed under global trade impacts, and a shorter transit distance frequently reduces Scope 3 Category 4 transportation emissions relevant to carbon footprint tracking — though [Inference] this environmental benefit is not guaranteed if the nearshore facility itself has a higher-carbon energy grid or less efficient production process than the offshore alternative, so a full lifecycle comparison rather than transit distance alone is needed to confirm a net emissions reduction.

### Capacity and Facility Planning Considerations

For reshoring specifically, where new owned or contracted domestic capacity is being established, network redesign intersects with capacity requirements planning (CRP):

**Key Points**

- **Ramp-up capacity curve**: New facilities rarely reach nameplate capacity immediately; planning must model a ramp-up curve (e.g., 40% of rated capacity in month 1, scaling to 100% by month 6) rather than assuming full capacity availability from day one.
- **Labor availability constraints**: [Speculation] Reshoring decisions in some regions face skilled-labor shortages that can constrain effective capacity below theoretical equipment capacity; the severity of this constraint is highly region- and skill-specific and should be validated against local labor market data rather than assumed.
- **Automation substitution**: Reshoring business cases frequently pair with increased automation investment to offset higher domestic labor costs, which shifts the cost structure from variable labor cost toward fixed capital cost — a structural change that affects breakeven volume calculations in the TCO model above.

### Implementation Considerations

**Key Points**

- Model transitions as explicit, time-phased source-allocation schedules in the ERP rather than a single cutover date, allowing MRP to gradually shift demand while both sources remain active and monitored.
- Recalculate lead time, safety stock, and reorder point parameters immediately upon source transition rather than carrying forward legacy parameters, since geographic proximity changes materially affect these values.
- Maintain a concentration-risk metric (such as sourcing HHI) at the item or category level as a standing KPI, enabling proactive redesign triggers rather than purely reactive responses to disruption events.
- Treat TCO — not landed cost alone — as the basis for network redesign business cases, since capital investment, transition cost, and disruption-risk exposure are frequently decisive factors that a spot landed-cost comparison omits.

**Related Topics**

- Global Trade and Tariff Impacts on Planning
- Sustainable Sourcing and Carbon Footprint Tracking
- Capacity Requirements Planning (CRP) and Ramp-Up Modeling
- Supplier Risk Scoring and Approved Vendor List Governance
- Multi-Echelon Safety Stock Planning Under Supply Uncertainty
- Scenario-Based and What-If MRP Simulation
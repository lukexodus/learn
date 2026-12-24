## Network Design Case Exercise


### Purpose and Scope

Network design is the discipline of determining the number, location, capacity, and role of facilities (plants, distribution centers, cross-docks, ports) and the flows between them that together minimize total delivered cost while meeting service-level constraints. Where the prior exercises in this capstone sequence map and score an *existing* supply base (tier mapping, classification, concentration/criticality, heat mapping), network design is prospective and structural: it asks where facilities *should* be located and how the physical/logistics network *should* be shaped, given demand, cost, and risk inputs — often using the concentration and criticality findings as binding constraints (e.g., "do not consolidate two plants into a single site already flagged as a geographic concentration risk").

A network design case exercise applies this discipline to a concrete scenario (a focal product, region, or business unit) using structured optimization and scenario-comparison methods, typically culminating in a facility-location and flow-allocation recommendation with supporting sensitivity analysis.

### Core Decision Variables

**Key Points**

- **Facility location:** Which candidate sites to open, close, or retain (plants, DCs, cross-docks)
- **Facility count and tiering:** How many echelons the network should have (e.g., plant → regional DC → local DC → customer, vs. a flatter plant → customer direct-ship model)
- **Capacity allocation:** How much volume/capacity to assign to each open facility
- **Flow assignment:** Which facility serves which downstream demand point, and via which mode/lane
- **Make-vs-buy and sourcing footprint:** Which production/sourcing locations feed which facilities (linking back to the tier map's upstream structure)

### Standard Modeling Approaches

#### 1. Center-of-Gravity Method

A quick heuristic for initial facility siting that minimizes weighted transportation distance, treating demand points as weighted by volume:

$$X_{cog} = \frac{\sum_{i=1}^{n} w_i x_i}{\sum_{i=1}^{n} w_i}, \quad Y_{cog} = \frac{\sum_{i=1}^{n} w_i y_i}{\sum_{i=1}^{n} w_i}$$

where $w_i$ is the demand volume at location $i$ and $(x_i, y_i)$ are its coordinates. This method is useful for a rough initial candidate site but ignores fixed facility costs, capacity constraints, and network-wide interactions, so it is typically only a starting point rather than a final answer. [Inference — treating center-of-gravity as a starting heuristic rather than a final method is standard practice, though some smaller/simpler network cases do stop here]

#### 2. Mixed-Integer Linear Programming (MILP) Facility Location Models

The standard rigorous approach for cases with multiple candidate sites, capacity tiers, and fixed/variable cost trade-offs. A canonical formulation (capacitated facility location problem):

$$\min \sum_{j} f_j y_j + \sum_{i,j} c_{ij} x_{ij}$$

subject to:

$$\sum_{j} x_{ij} = d_i \quad \forall i$$



$$\sum_{i} x_{ij} \leq C_j y_j \quad \forall j$$



$$y_j \in \{0,1\}, \quad x_{ij} \geq 0$$

Where $f_j$ is the fixed cost of opening facility $j$, $y_j$ is a binary open/close decision, $c_{ij}$ is the variable cost of serving demand point $i$ from facility $j$, $d_i$ is demand at point $i$, and $C_j$ is facility $j$'s capacity. This structure is solved with commercial or open-source MILP solvers (e.g., Gurobi, CPLEX, or open-source solvers such as CBC/HiGHS) rather than by hand for realistic case sizes.

#### 3. Scenario-Based Comparison

Rather than (or in addition to) full optimization, cases are frequently structured as a comparison of a small number of discrete, named network configurations against a common cost/service scorecard — more tractable for workshop/classroom settings and more transparent to non-technical stakeholders than an opaque optimization output.

### Exercise Procedure

```mermaid
flowchart TD
    A[Define Focal Product/Scope and Planning Horizon] --> B[Collect Demand Data by Location/Segment]
    B --> C[Identify Candidate Facility Sites]
    C --> D[Collect Cost Data: fixed, variable, transport, tariff]
    D --> E[Incorporate Risk Constraints from Concentration/Criticality Findings]
    E --> F[Build Baseline 'As-Is' Network Model]
    F --> G[Define Alternative Scenarios]
    G --> H[Run Center-of-Gravity and/or MILP Optimization per Scenario]
    H --> I[Score Scenarios: Cost, Service Level, Risk Exposure]
    I --> J[Sensitivity Analysis on Key Assumptions]
    J --> K[Recommend Network Configuration]
```

#### Step 1: Scope and Demand Data

Define the planning horizon (typically 3–5 years for strategic network design), the product/business unit in scope, and demand at a defensible level of granularity (customer, zip/postal code, or regional aggregate depending on case size).

#### Step 2: Candidate Sites and Cost Data

Assemble candidate facility locations (existing sites plus greenfield options) with:

- Fixed costs (land, construction/lease, base labor, permitting)
- Variable costs (per-unit production/handling cost, labor rate by geography)
- Transportation cost matrices (per-lane, per-mode)
- Duties/tariffs and trade agreement effects for cross-border flows

#### Step 3: Risk-Constrained Scenario Definition

This is the step where the exercise explicitly links back to prior capstone outputs: scenarios should not be defined purely on cost grounds. A network design case exercise embedded in a broader risk curriculum typically requires at least one scenario that explicitly diversifies away from a Priority-1 concentration/criticality finding (e.g., "Scenario C: dual-region sourcing to eliminate single-region Tier 2 exposure identified in the concentration assessment"), even if that scenario is not cost-optimal, so that the trade-off between cost and resilience is made visible rather than assumed away.

**Example scenario set:**

- **Scenario A (As-Is):** Current network, no changes — baseline for comparison.
- **Scenario B (Cost-Optimized):** MILP-optimized facility count/location ignoring risk constraints — establishes the cost "floor."
- **Scenario C (Risk-Constrained):** Same optimization with a minimum-diversification constraint (e.g., no single region may supply more than 60% of total capacity).
- **Scenario D (Nearshoring/Regionalization):** Tests a "region-for-region" network structure, often evaluated for tariff and lead-time effects independent of pure unit cost.

#### Step 4: Scoring and Trade-off Analysis

Each scenario is scored on a common set of dimensions, typically presented as a comparison table rather than a single blended score, mirroring the "don't over-composite" principle from heat map construction:

| Scenario | Total Landed Cost (Δ vs. baseline) | Avg. Service Lead Time | Max Single-Region Exposure | Facility Count |
| --- | --- | --- | --- | --- |
| A – As-Is | 0% (baseline) | 12 days | 78% | 3 |
| B – Cost-Optimized | −9% | 14 days | 85% | 2 |
| C – Risk-Constrained | −3% | 11 days | 58% | 4 |
| D – Regionalized | +4% | 6 days | 40% | 5 |

#### Step 5: Sensitivity Analysis

Rerun the optimization/scoring under perturbed key assumptions — demand growth rate, fuel/freight cost shocks, tariff changes, a candidate site's capacity being reduced — to test how robust the recommended scenario is to forecast error. A network design recommendation presented without sensitivity bounds is treated as materially incomplete in most practice standards, since facility-location decisions carry multi-year capital commitments. [Inference — "materially incomplete" reflects common practitioner and consulting standards rather than a codified universal rule]

### Common Pitfalls

- **Optimizing purely on landed cost without incorporating concentration/criticality constraints**, silently reproducing or worsening the exact risk concentrations identified earlier in the capstone sequence.
- **Using average annual demand instead of peak/seasonal demand for capacity sizing**, producing a network that is cost-optimal on paper but under-capacitated during actual peak periods.
- **Ignoring ramp-up time and switching costs** when comparing scenarios, treating a network transition as instantaneous rather than phased over months or years.
- **Presenting a single optimized answer without a comparative scenario table**, removing decision-makers' ability to see and explicitly choose the cost-resilience trade-off.
- **Static single-period models for inherently multi-period decisions** — facility location decisions have long asset lives and should be tested against multi-year demand and cost trajectories, not a single snapshot year.

**Next Steps**

- Mixed-Integer Programming Formulations for Multi-Echelon Network Design
- Nearshoring and Regionalization Strategy Trade-offs
- Capacity Planning Under Demand Uncertainty
- Total Landed Cost Modeling (duties, tariffs, transport, inventory carrying cost)
- Capstone Integration: Synthesizing Tier Mapping, Risk Scoring, and Network Design Outputs
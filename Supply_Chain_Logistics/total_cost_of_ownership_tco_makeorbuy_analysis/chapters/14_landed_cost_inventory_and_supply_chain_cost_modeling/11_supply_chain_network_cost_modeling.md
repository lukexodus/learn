## Supply Chain Network Cost Modeling


### Overview

Supply chain network cost modeling is the practice of representing an end-to-end supply chain — suppliers, plants, warehouses, distribution centers, and demand points — as a structured cost-and-flow system, in order to optimize facility locations, sourcing assignments, and transportation flows against total network cost. Within Total Cost of Ownership (TCO) and Make-or-Buy analysis, network cost modeling is the framework that aggregates unit-level costs (landed cost, holding cost, pipeline cost) into a system-wide view, revealing trade-offs that are invisible when each cost is evaluated at a single node in isolation.

### Core Network Components

**Key Points**

- A supply chain network model represents the physical system as **nodes** (suppliers, plants, warehouses/DCs, customers/demand points) and **arcs** (transportation lanes connecting them), each carrying its own cost structure.
- Node costs are typically **fixed** (facility operation, regardless of throughput) plus **variable** (throughput-driven, e.g., handling cost per unit); arc costs are typically variable per unit-distance or per shipment, sometimes with fixed costs per lane (carrier contracts, customs clearance setup).

| Element | Cost Type | Examples |
| --- | --- | --- |
| Supplier node | Variable (per unit) | Unit price, minimum order quantities |
| Plant/production node | Fixed + Variable | Facility overhead, production cost per unit |
| Warehouse/DC node | Fixed + Variable | Facility lease, warehousing/handling cost per unit |
| Transportation arc | Variable (+ sometimes fixed) | Freight rate per unit-distance, customs/duties, carrier minimums |
| Demand node | N/A (destination) | Service level requirement, demand volume/variability |

### The Facility Location-Allocation Problem

**Key Points**

- The central optimization question in network design is: **which facilities should exist, where, and which demand points should each facility serve** — this is formally a facility location-allocation problem, a well-studied class of mixed-integer optimization problems.
- The classic formulation minimizes total network cost subject to demand satisfaction and capacity constraints.

$$\min \sum_{j} f_j y_j + \sum_{i,j} c_{ij} x_{ij}$$

Subject to:

$$\sum_j x_{ij} = D_i \quad \forall i \quad \text{(demand satisfied)}$$



$$\sum_i x_{ij} \leq K_j y_j \quad \forall j \quad \text{(capacity limit if facility open)}$$



$$y_j \in \{0,1\}, \quad x_{ij} \geq 0$$

Where:

- $y_j$ = binary decision: whether facility $j$ is opened
- $f_j$ = fixed cost of operating facility $j$
- $x_{ij}$ = flow quantity from facility $j$ to demand point $i$
- $c_{ij}$ = variable cost (transport + handling) per unit from $j$ to $i$
- $D_i$ = demand at point $i$
- $K_j$ = capacity of facility $j$

This is a standard mixed-integer linear program (MILP); real implementations are typically solved with commercial or open-source solvers (e.g., CPLEX, Gurobi, or open-source alternatives like CBC/HiGHS) rather than by hand, given the combinatorial explosion of facility-demand combinations in realistic networks.

### Total Landed Cost as the Network Cost Basis

**Key Points**

- Network cost modeling requires each arc and node cost to be expressed in **fully loaded landed cost** terms — unit price plus freight, duties, insurance, and handling — otherwise the optimization will systematically favor low-unit-price, high-hidden-cost paths.
- Failing to include inventory-related costs (pipeline inventory, safety stock) at each node understates the true cost of longer or less reliable supply paths, biasing the model toward network configurations that look cheap on paper but carry higher working-capital burden in practice.

$$C_{node} = C_{fixed} + \sum_{units} \left( C_{handling} + H \times \bar{I} \right)$$

Where $\bar{I}$ is the average inventory level held at that node (informed by the Economic Order Quantity and safety stock calculations for flows through that node).

### Single-Sourcing vs Multi-Sourcing Network Trade-offs

**Key Points**

- **Single-sourcing** (one supplier or one DC serving a region) typically minimizes per-unit cost through volume consolidation and simpler coordination, but concentrates supply risk — a disruption at that single node halts the entire downstream flow.
- **Multi-sourcing/dual-sourcing** spreads risk across multiple nodes at the cost of losing volume-based pricing leverage and potentially requiring redundant safety stock at each source relationship.
- This trade-off directly parallels the Make-or-Buy decision at a network scale: resilience (a qualitative and risk-cost factor) must be weighed against pure landed cost efficiency, and the "right" answer depends on the cost of disruption relative to the savings from consolidation. [Inference] Organizations with high-value or safety-critical supply chains often accept a cost premium for multi-sourcing as risk mitigation, though this is a risk-tolerance policy decision rather than a purely mathematical optimum derivable from the cost model alone.

### Network Cost Visualization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<title>Supply Chain Network Nodes and Cost Flows (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" />
<circle cx="90" cy="80" r="30" fill="#fee0d2" stroke="#b2182b" stroke-width="2" />
<text x="90" y="85" font-size="11" text-anchor="middle">Supplier A</text>
<circle cx="90" cy="220" r="30" fill="#fee0d2" stroke="#b2182b" stroke-width="2" />
<text x="90" y="225" font-size="11" text-anchor="middle">Supplier B</text>
<circle cx="320" cy="150" r="35" fill="#deebf7" stroke="#2166ac" stroke-width="2" />
<text x="320" y="148" font-size="11" text-anchor="middle">Regional</text>
<text x="320" y="162" font-size="11" text-anchor="middle">DC</text>
<circle cx="560" cy="60" r="28" fill="#e5f5e0" stroke="#238b45" stroke-width="2" />
<text x="560" y="65" font-size="11" text-anchor="middle">Demand 1</text>
<circle cx="600" cy="180" r="28" fill="#e5f5e0" stroke="#238b45" stroke-width="2" />
<text x="600" y="185" font-size="11" text-anchor="middle">Demand 2</text>
<circle cx="560" cy="300" r="28" fill="#e5f5e0" stroke="#238b45" stroke-width="2" />
<text x="560" y="305" font-size="11" text-anchor="middle">Demand 3</text>
<line x1="118" y1="90" x2="290" y2="140" stroke="#666" stroke-width="1.5" />
<line x1="118" y1="210" x2="290" y2="165" stroke="#666" stroke-width="1.5" />
<line x1="352" y1="130" x2="535" y2="70" stroke="#666" stroke-width="1.5" />
<line x1="352" y1="150" x2="575" y2="175" stroke="#666" stroke-width="1.5" />
<line x1="352" y1="170" x2="535" y2="290" stroke="#666" stroke-width="1.5" />

<text x="200" y="100" font-size="10" fill="#333">c_ij (inbound)</text>

<text x="440" y="90" font-size="10" fill="#333">x_ij (outbound flow)</text>

<text x="320" y="200" font-size="10" fill="`#2166ac`">f_j (DC fixed cost)</text>

</svg>

### Network Cost Sensitivity Analysis

**Key Points**

- Because network optimization models rest on cost estimates (freight rates, facility fixed costs, demand forecasts) that carry uncertainty, sensitivity/scenario analysis is standard practice before committing to a network configuration.
- Common scenario dimensions include fuel/freight cost shocks, demand volume shifts, tariff/duty rate changes, and facility cost escalation — each rerun through the model to test whether the optimal configuration is robust or "brittle" to a single assumption.
- [Inference] A network design that changes dramatically (e.g., different facilities chosen as optimal) under small input perturbations is generally considered a riskier choice than one that remains stable across a range of reasonable assumptions, even if the single-point-estimate cost of the more brittle design is nominally lower — this reflects the value of robustness in a real-world decision even though it isn't captured in a base-case-only comparison.

### Network Cost Modeling Workflow

```mermaid
flowchart TD
    A[Define Network Scope: nodes and candidate locations] --> B[Collect Node Costs: fixed facility, handling, holding]
    B --> C[Collect Arc Costs: freight rate, duties, transit time]
    C --> D[Build Total Landed Cost per Node/Arc]
    D --> E[Formulate Location-Allocation Optimization Model]
    E --> F[Solve MILP: select facilities and assign flows]
    F --> G[Run Sensitivity Analysis: freight, demand, tariff shocks]
    G --> H{Configuration stable across scenarios?}
    H -->|Yes| I[Adopt Network Configuration]
    H -->|No, brittle| J[Reassess assumptions or favor more robust alternative]
    J --> E
```

### Integration with TCO and Make-or-Buy

**Key Points**

- Network cost modeling is where individual Make-or-Buy decisions aggregate into a system-level view: a series of locally optimal "buy" decisions at each node can produce a globally suboptimal network if inventory, pipeline, and disruption-risk costs are not consistently modeled across all nodes.
- A "make" (internal production/vertical integration) decision changes the network topology itself — potentially eliminating a supplier node and its associated transportation arcs and pipeline inventory — which is why Make-or-Buy analysis for strategically significant volumes should be evaluated at the network level, not just as an isolated unit-cost comparison.
- Network models provide the structural context for evaluating **where** a new facility (warehouse, plant, or DC) should sit relative to suppliers and demand — a decision that directly determines the lead time and pipeline inventory costs applicable to every flow through that facility.

**Conclusion**

Supply chain network cost modeling extends unit-level landed cost and inventory cost analysis into a system-wide optimization problem over facility locations, capacities, and flow assignments. Framing it as a location-allocation model with fully loaded landed costs at every node and arc ensures the optimization reflects true total cost rather than unit price alone, and sensitivity analysis guards against adopting a network configuration that is only optimal under a narrow set of assumptions. In TCO and Make-or-Buy contexts, network modeling is the layer that reveals whether individually reasonable sourcing decisions compose into a coherent, cost-efficient, and resilient overall supply chain.

**Related Topics**

- Facility Location-Allocation Optimization (Mixed-Integer Programming)
- Total Landed Cost Calculation Methodology
- Single-Sourcing vs Multi-Sourcing Risk-Cost Trade-offs
- Lead Time and Pipeline Inventory Costs
- Scenario and Sensitivity Analysis in Supply Chain Design
- Supply Chain Risk and Disruption Cost Quantification
- Vertical Integration Decisions in Make-or-Buy Analysis
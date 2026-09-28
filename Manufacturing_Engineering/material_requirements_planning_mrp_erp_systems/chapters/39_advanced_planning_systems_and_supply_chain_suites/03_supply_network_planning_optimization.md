## Supply Network Planning Optimization

### Overview

Supply Network Planning (SNP) Optimization determines how to source, produce, and distribute product across a multi-echelon network — plants, distribution centers, and customers — to satisfy demand at minimum cost or maximum service, subject to capacity, sourcing, and inventory constraints. It sits between tactical S&OP and detailed production scheduling, translating a consensus demand plan into a feasible, network-wide supply plan.

**Key Points**

- SNP is inherently a network-level problem — decisions at one node (a plant's production quantity) affect feasibility at every other connected node (a DC's replenishment)
- It differs from single-site MRP by explicitly optimizing *sourcing and transportation* decisions, not just material requirements
- Most implementations use mathematical optimization (LP/MIP) or heuristic-based propagation, depending on problem scale and time-to-solve requirements

### Network Model Structure

An SNP model represents the supply chain as a directed graph:

- **Nodes**: plants, distribution centers, suppliers, customer/demand zones
- **Arcs**: transportation lanes, transfer routes, production-to-distribution flows
- **Resources**: production capacity, storage capacity, transportation capacity (fleet, lane throughput)
- **Bill of Distribution (BOD)**: defines the allowed and preferred flow paths from source to destination

#### Diagram: Multi-Echelon Network Model (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320">
<text x="390" y="22" text-anchor="middle" font-size="16" font-weight="bold">Multi-Echelon Network Model (svg_diagram)</text>
<rect x="30" y="60" width="100" height="50" rx="5" fill="#dbeafe" stroke="#2563eb" />
<text x="80" y="90" text-anchor="middle" font-size="11">Supplier A</text>
<rect x="30" y="130" width="100" height="50" rx="5" fill="#dbeafe" stroke="#2563eb" />
<text x="80" y="160" text-anchor="middle" font-size="11">Supplier B</text>
<rect x="220" y="95" width="100" height="50" rx="5" fill="#fef3c7" stroke="#d97706" />
<text x="270" y="125" text-anchor="middle" font-size="11">Plant 1</text>
<rect x="410" y="60" width="100" height="50" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="460" y="90" text-anchor="middle" font-size="11">DC North</text>
<rect x="410" y="140" width="100" height="50" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="460" y="170" text-anchor="middle" font-size="11">DC South</text>
<rect x="600" y="40" width="120" height="40" rx="5" fill="#f3e8ff" stroke="#7c3aed" />
<text x="660" y="65" text-anchor="middle" font-size="10">Customer Zone A</text>
<rect x="600" y="100" width="120" height="40" rx="5" fill="#f3e8ff" stroke="#7c3aed" />
<text x="660" y="125" text-anchor="middle" font-size="10">Customer Zone B</text>
<rect x="600" y="160" width="120" height="40" rx="5" fill="#f3e8ff" stroke="#7c3aed" />
<text x="660" y="185" text-anchor="middle" font-size="10">Customer Zone C</text>
<line x1="130" y1="85" x2="220" y2="115" stroke="#333" marker-end="url(#a1)" />
<line x1="130" y1="155" x2="220" y2="130" stroke="#333" marker-end="url(#a1)" />
<line x1="320" y1="110" x2="410" y2="85" stroke="#333" marker-end="url(#a1)" />
<line x1="320" y1="135" x2="410" y2="160" stroke="#333" marker-end="url(#a1)" />
<line x1="510" y1="75" x2="600" y2="60" stroke="#333" marker-end="url(#a1)" />
<line x1="510" y1="85" x2="600" y2="120" stroke="#333" marker-end="url(#a1)" />
<line x1="510" y1="155" x2="600" y2="120" stroke="#333" marker-end="url(#a1)" />
<line x1="510" y1="165" x2="600" y2="180" stroke="#333" marker-end="url(#a1)" />
</svg>

### Optimization Formulation

#### Objective Function

Most SNP optimization problems minimize total supply chain cost (or maximize service/profit) across the planning horizon:

$$\min \sum_{i,j,t} c_{ij} x_{ijt} + \sum_{p,t} c_p y_{pt} + \sum_{n,t} c_h I_{nt} + \sum_{n,t} c_b B_{nt}$$

Where:

- $x_{ijt}$ = quantity shipped on lane $(i,j)$ in period $t$, with transportation cost $c_{ij}$
- $y_{pt}$ = production quantity at plant $p$ in period $t$, with cost $c_p$
- $I_{nt}$ = inventory held at node $n$ in period $t$, with holding cost $c_h$
- $B_{nt}$ = backorder/unmet demand at node $n$ in period $t$, with penalty cost $c_b$

#### Key Constraints

$$\sum_{i} x_{ijt} + I_{n,t-1} = \sum_{k} x_{jkt} + I_{nt} - B_{nt} + D_{nt}$$

(flow conservation: inflow plus prior inventory equals outflow plus ending inventory minus backorders, net of local demand $D_{nt}$)

$$y_{pt} \leq \text{Capacity}_{pt} \quad \forall p, t$$



$$x_{ijt} \leq \text{LaneCapacity}_{ij} \quad \forall (i,j), t$$

**Key Points**

- Real-world SNP models add binary variables for sourcing decisions (single-sourcing constraints, minimum order quantities), making the problem Mixed-Integer rather than pure LP
- Large multi-echelon, multi-period, multi-product models can become computationally intensive; commercial solvers (CPLEX, Gurobi) or vendor-proprietary heuristic engines are used depending on required solve time

### Solution Approaches

| Approach | Description | Trade-off |
| --- | --- | --- |
| Linear/Mixed-Integer Programming | Exact mathematical optimization | Provably optimal (within gap tolerance); can be slow for very large models |
| Heuristic/Rule-Based Propagation | Priority-based allocation, fair-share rules | Fast, transparent to planners; not guaranteed optimal |
| Constraint-Based Concurrent Planning | Kinaxis-style simultaneous constraint propagation across the network | Enables rapid what-if simulation; optimality depends on heuristic design |
| Metaheuristics (Genetic Algorithms, Simulated Annealing) | Approximate search for very large/nonlinear problems | Used when exact MIP is computationally infeasible; no optimality guarantee |

### Sourcing and Allocation Logic

When multiple supply sources can satisfy the same demand, SNP optimization must decide sourcing:

- **Single Sourcing**: all demand for a location assigned to one preferred source, simplifying operations but reducing flexibility
- **Multi-Sourcing / Split Allocation**: demand split across sources by percentage or optimized ratio, improving resilience
- **Fair-Share Allocation**: when total supply is insufficient, available supply is distributed proportionally across demand nodes based on their relative need
- **Priority-Based Allocation**: demand nodes or customer segments ranked, with higher-priority demand satisfied first during shortages

$$\text{Allocation}_n = \text{Available Supply} \times \frac{\text{Demand}_n}{\sum_n \text{Demand}_n}$$

(basic proportional fair-share formula; priority-weighted variants multiply each node's demand by a priority weight before normalizing)

### Capacity-Constrained Planning

**Finite Capacity Planning**: production and transportation constraints are treated as hard limits — the optimizer cannot generate a plan exceeding them.

**Infinite Capacity Planning**: used for early-stage rough-cut planning where capacity is assumed unconstrained; useful for identifying gross demand-supply gaps before detailed constrained optimization.

```mermaid
flowchart TD
    A[Consensus Demand Plan] --> B[Rough-Cut Capacity Check - Infinite Capacity]
    B -->|Feasible| C[Finite Capacity Optimization Run]
    B -->|Gaps Identified| D[Capacity Adjustment: Overtime, Subcontracting, Network Rebalancing]
    D --> C
    C --> E[Optimized Supply Plan]
    E --> F[Publish Planned Orders to ERP/MRP]
```

### Multi-Echelon Inventory Optimization (MEIO) Integration

SNP optimization frequently integrates with, or directly incorporates, MEIO logic to determine *where* in the network safety stock should be held, rather than treating each node's inventory independently.

**Key Points**

- MEIO accounts for demand variability propagation and lead-time variability across echelons, not just at a single stocking point
- Risk pooling effects mean holding safety stock centrally (at a DC serving multiple downstream nodes) can reduce total inventory versus holding it at each downstream node independently
- This is often the most mathematically sophisticated module in an SNP suite, sometimes licensed/implemented as a distinct sub-module (e.g., SAP IBP for Inventory, Kinaxis MEIO)

### What-If Simulation and Scenario Planning

A defining capability of modern SNP optimization tools is rapid scenario comparison without disrupting the live/baseline plan.

- **Scenario Cloning**: planners branch off a copy of the current plan to test disruptions (supplier outage, demand spike, capacity loss)
- **Concurrent Planning Architectures** (notably Kinaxis) recalculate the *entire* network's feasibility in near-real-time as inputs change, rather than requiring a full batch re-optimization run
- **In-Memory Computing** underpins this responsiveness — the full network model resides in memory rather than requiring repeated database round-trips

### Common Implementation Pitfalls

- **Over-constraining the model**: adding excessive real-world business rules as hard constraints can make the optimization infeasible or push the solver toward degenerate solutions
- **Cost parameter miscalibration**: if holding cost, backorder penalty, and transportation cost parameters aren't calibrated to real financial data, the "optimal" solution optimizes the wrong objective
- **Ignoring solve-time practicality**: an exact MIP formulation that takes 12 hours to solve may be useless for a planning cycle requiring same-day results — heuristic or decomposition approaches are often a deliberate trade-off, not a shortcut
- **Static Bill of Distribution**: hardcoding network flow paths prevents the optimizer from identifying genuinely better sourcing/routing options during disruptions

### Best Practices

- Calibrate cost coefficients (holding, backorder, transportation) against actual financial data before trusting optimizer output as decision-grade
- Use infinite-capacity rough-cut planning as an early feasibility check before running full finite-capacity optimization
- Apply MEIO principles when setting safety stock targets — network-wide risk pooling frequently outperforms node-by-node inventory policies
- Maintain scenario planning discipline: always compare a disruption scenario against the current baseline plan, not just its own outcome in isolation
- Match solution technique (exact MIP vs. heuristic vs. concurrent constraint propagation) to the actual planning cycle time available, not solely theoretical optimality

**Related Topics**

- Multi-Echelon Inventory Optimization (MEIO) in Depth
- Distribution Requirements Planning (DRP)
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) Allocation Logic
- Mixed-Integer Programming Formulations for Production Planning
- Concurrent Planning Architecture (Kinaxis-Style In-Memory Simulation)
- Supply Chain Control Towers and Exception-Based Management
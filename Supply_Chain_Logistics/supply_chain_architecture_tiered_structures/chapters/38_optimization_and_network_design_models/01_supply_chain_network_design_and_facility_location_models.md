## Supply Chain Network Design and Facility Location Models


### Overview

Supply chain network design determines the optimal number, location, size, and capacity of facilities (plants, distribution centers, cross-docks) along with the flow of product between them, to minimize total cost or maximize service subject to demand and capacity constraints. Facility location models are the mathematical optimization core of this discipline, translating a strategic network question into a solvable operations research problem. These models are used both for greenfield network design (starting from no existing footprint) and for network reconfiguration (optimizing an existing footprint in response to demand shifts, cost changes, or M&A integration).

### The Network Design Problem Structure

**Core Decision Variables**

A typical network design model determines simultaneously:

- Which candidate facility locations to open (binary: open or not)
- What capacity/size to build at each opened facility
- How much product flows from each source (plant/supplier) to each opened facility
- How much product flows from each opened facility to each demand point (customer/market)

**Core Objective**

$$\text{Minimize } Z = \sum_{i} F_i y_i + \sum_{i,j} C_{ij} x_{ij}$$

Where:

- $F_i$ = fixed cost of opening facility $i$ (annualized capital and fixed operating cost)
- $y_i$ = binary variable, 1 if facility $i$ is opened, 0 otherwise
- $C_{ij}$ = variable cost (transportation + variable handling) of shipping one unit of flow from node $i$ to demand point $j$
- $x_{ij}$ = quantity flowing from $i$ to $j$

**Core Constraints**

$$\sum_{i} x_{ij} = D_j \quad \forall j \quad \text{(demand satisfaction)}$$



$$\sum_{j} x_{ij} \leq K_i \, y_i \quad \forall i \quad \text{(capacity limit, only if facility is open)}$$



$$x_{ij} \geq 0, \quad y_i \in \{0, 1\}$$

This structure is a classic Mixed-Integer Linear Program (MILP): the facility open/close decisions are integer (binary), while the flow quantities are continuous.

**Key Points**

- The binary facility-opening decision combined with continuous flow variables is what makes this a mixed-integer program rather than a simpler linear program, and is also what makes the problem computationally harder to solve as the number of candidate locations grows
- Fixed cost $F_i$ should be annualized/amortized consistently with the variable cost time horizon (both typically expressed as an annual cost) so that the trade-off between fixed and variable cost is evaluated on a like-for-like basis
- Real-world network design models typically extend this base structure substantially: multiple echelons (plant → DC → customer rather than a single flow layer), multiple product types with different cost structures, multiple time periods to capture demand growth, and service-level constraints beyond pure cost minimization

### Common Facility Location Model Variants

**Uncapacitated Facility Location Problem (UFLP)**

The base model above without the capacity constraint, facilities have unlimited capacity once opened. Useful as a simplified starting model or when capacity is genuinely not a binding constraint, but rarely realistic for physical distribution networks where facility capacity is a genuine limit.

**Capacitated Facility Location Problem (CFLP)**

Adds the capacity constraint shown above, reflecting that each facility has a maximum throughput or storage capacity. This is the standard formulation used for most real-world distribution network design.

**P-Median Problem**

Determines the location of exactly $p$ facilities to minimize the total (often demand-weighted) distance between facilities and the demand points they serve, without an explicit fixed-cost trade-off, useful when the number of facilities is set by policy or budget constraint rather than being an optimization output itself.

$$\text{Minimize} \sum_{j} D_j \times \min_{i \in \text{Open}} d_{ij}$$

**P-Center Problem**

Minimizes the maximum distance from any demand point to its nearest open facility, rather than the total or average distance, used when the design priority is guaranteeing a worst-case service level (e.g., maximum response time) rather than minimizing average cost.

**Gravity/Center-of-Gravity Model**

A simplified, non-integer-programming heuristic that locates a single facility at the demand-weighted geographic centroid of its service area:

$$\bar{x} = \frac{\sum_j D_j x_j}{\sum_j D_j}, \quad \bar{y} = \frac{\sum_j D_j y_j}{\sum_j D_j}$$

where $(x_j, y_j)$ are the coordinates of demand point $j$ and $D_j$ is its demand volume.

**Key Points**

- The Center-of-Gravity model is fast and intuitive but has significant limitations: it ignores fixed costs, capacity constraints, actual road network distance (using straight-line distance instead), and produces only a continuous optimal point that may not correspond to any real, buildable location; it is best used for rough initial screening rather than final site selection
- P-median and p-center models serve different strategic objectives (average-case cost efficiency versus worst-case service guarantee) and can produce meaningfully different facility placements for the same demand data, so model choice should be driven by which objective genuinely reflects the organization's strategic priority
- CFLP is the appropriate default for most real distribution network design work, since capacity constraints are almost always a genuine physical reality; using an uncapacitated model when capacity is actually binding will produce an infeasible or misleadingly optimistic recommended network

### Worked Example: Simplified Two-Facility Decision

A company is deciding whether to serve three regional markets from one central DC or two regional DCs.

| Option | Annual Fixed Cost | Annual Transportation Cost | Total Annual Cost |
| --- | --- | --- | --- |
| 1 Central DC | $2,000,000 | $8,500,000 | $10,500,000 |
| 2 Regional DCs | $3,600,000 | $5,200,000 | $8,800,000 |

The two-DC option carries $1,600,000 more in annual fixed cost but saves $3,300,000 in transportation cost (from reduced average shipping distance), for a net annual saving of $2,700,000. This illustrates the fundamental fixed-cost-versus-variable-cost trade-off at the heart of every facility location decision: more facilities generally increase fixed cost but reduce transportation cost (shorter average distance to demand), and the optimal network configuration is the point that minimizes their sum, not either extreme.

### Network Design Trade-off Curve (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Total Cost vs. Number of Facilities (svg_diagram)</text>
<line x1="70" y1="320" x2="600" y2="320" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="320" stroke="#333" stroke-width="1.5" />
<text x="335" y="355" font-size="12" text-anchor="middle" fill="#333">Number of Facilities</text>
<text x="30" y="190" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 30 190)">Annual Cost ($)</text>
<path d="M 90 100 L 550 300" fill="none" stroke="#cc6600" stroke-width="2.5" />
<text x="480" y="290" font-size="11" fill="#cc6600">Total Fixed Cost</text>
<path d="M 90 300 C 200 200, 350 110, 550 90" fill="none" stroke="#0066cc" stroke-width="2.5" />
<text x="440" y="115" font-size="11" fill="#0066cc">Transportation Cost</text>
<path d="M 90 250 C 180 180, 260 155, 320 155 C 400 158, 480 200, 550 260" fill="none" stroke="#009933" stroke-width="3" />
<text x="330" y="140" font-size="12" font-weight="bold" fill="#009933">Total Cost (sum)</text>
<circle cx="320" cy="155" r="5" fill="#009933" />
<text x="320" y="180" font-size="11" text-anchor="middle" fill="#009933">Optimal Network Size</text>
</svg>

### Model Extensions for Realistic Network Design

**Multi-Echelon Networks**

Real networks typically involve multiple flow layers (plants → regional DCs → local DCs/cross-docks → customers), requiring the model to jointly optimize facility location and flow assignment across every echelon simultaneously rather than one layer at a time, since a change at one echelon shifts the optimal configuration of adjacent echelons.

**Multi-Period and Demand Growth**

Static single-period models assume demand is fixed; multi-period extensions incorporate demand growth or seasonality over a planning horizon (typically 3–5 years) and allow facility opening/closing/expansion decisions to be phased over time rather than fixed at a single point.

**Service-Level Constraints**

Many implementations add explicit service constraints (e.g., percentage of demand served within a defined transit time or distance) alongside or instead of pure cost minimization, reflecting that lowest-cost is rarely the sole objective in practice.

**Stochastic and Robust Optimization**

Deterministic models assume known demand and cost inputs; stochastic and robust optimization variants explicitly account for uncertainty in demand, cost, or disruption risk, producing a network design that performs acceptably across a range of scenarios rather than one optimized for a single point forecast that may not materialize. [Inference: the specific choice between stochastic programming, robust optimization, or scenario-based sensitivity analysis depends on data availability and the nature of the uncertainty being modeled, and is a substantial methodological decision in its own right.]

**Key Points**

- Multi-echelon models are substantially more computationally complex than single-echelon models, and large-scale, multi-echelon, multi-period, multi-product formulations frequently require commercial MILP solvers (e.g., Gurobi, CPLEX) and problem-specific decomposition or heuristic techniques to solve within practical time limits, rather than being solvable via manual or simple spreadsheet methods
- Service-level constraints should be calibrated against actual customer requirements and competitive benchmarks rather than set arbitrarily, since an overly tight service constraint can eliminate genuinely cost-effective network configurations from consideration
- Multi-period models allow phased capital investment (opening facilities incrementally as demand grows) which is frequently more realistic and capital-efficient than a static model's implicit assumption that the entire network is built at once

### Tiered Supply Chain Considerations

- **Network design decisions ripple across upstream tiers**: opening or closing a manufacturing facility changes the optimal sourcing footprint for the raw material and component suppliers feeding it, meaning network design at the focal company's own tier has direct structural implications for Tier 1 and Tier 2 supplier location strategy, particularly for suppliers who co-locate near a major customer facility.
- **Multi-tier network design (joint plant-supplier location)**: in industries with high logistics cost sensitivity or just-in-time delivery requirements (automotive being the clearest example), network design models are sometimes extended to jointly optimize focal company facility location alongside key Tier 1 supplier facility location, rather than treating supplier location as a fixed input.
- **Network design and multi-tier resilience are linked but distinct objectives**: a network optimized purely for cost efficiency (e.g., single large centralized facility) can conflict with network-level resilience objectives, since a cost-optimal, most-concentrated network is frequently also the most fragile network under a single-node disruption scenario, requiring an explicit trade-off decision between the two objectives rather than assuming cost optimization and resilience are automatically aligned.

### Common Pitfalls

- Using an uncapacitated model or a Center-of-Gravity heuristic for a final network design decision when facility capacity constraints are genuinely binding in the real network
- Optimizing network design purely for cost minimization without incorporating service-level constraints, producing a technically optimal-cost solution that violates actual customer service commitments
- Treating a network design study as a one-time exercise rather than periodically re-running it as demand patterns, cost structures, and the competitive/tariff environment evolve
- Ignoring the resilience implications of network consolidation, since the cost-optimal network configuration frequently concentrates risk in ways that are only visible when explicitly modeled

**Related Topics**

- Mixed-Integer Linear Programming (MILP) solver methodology and commercial solvers
- Multi-echelon inventory optimization
- Center-of-Gravity and heuristic location screening methods
- Network resilience, Time to Recovery, and Time to Survive metrics
- Transportation and vehicle routing optimization
- Scenario planning and robust optimization under demand uncertainty
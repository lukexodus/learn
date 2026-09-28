## Facility Location and Network Footprint Decisions


### Overview

Facility location and network footprint decisions determine how many distribution facilities a network should have, where each should be sited, and which demand points each should serve. These are long-horizon, high-capital-commitment decisions — reversing a poorly placed distribution center is far more costly than reversing an inventory policy — so they are typically modeled with formal optimization rather than heuristics alone, and re-evaluated only periodically (annually or upon significant demand/network shifts) rather than continuously.

### Core Decision Variables

A facility location problem, in its general form, jointly determines:

1. **Facility count**: how many nodes to operate at a given echelon
2. **Facility siting**: the specific location (region, site) of each facility
3. **Facility sizing**: capacity allocated to each facility
4. **Demand assignment**: which demand points (customers, stores, downstream nodes) each facility serves
5. **Flow allocation**: how much volume moves along each origin-destination lane

These are interdependent — changing facility count changes the optimal siting and demand assignment — which is why they are usually solved jointly as a single optimization problem rather than sequentially.

### Classical Formulations

**The Uncapacitated Facility Location Problem (UFLP)**

The baseline formulation: choose a subset of candidate facility sites to open, and assign each demand point to exactly one open facility, minimizing total fixed facility cost plus transportation cost, with no constraint on facility throughput capacity.

$$\min \sum_{j \in J} f_j y_j + \sum_{i \in I} \sum_{j \in J} c_{ij} x_{ij}$$

subject to:

$$\sum_{j \in J} x_{ij} = 1 \quad \forall i \in I$$



$$x_{ij} \le y_j \quad \forall i \in I, j \in J$$



$$y_j \in \{0,1\}, \quad x_{ij} \ge 0$$

Where $f_j$ is the fixed cost of opening facility $j$, $c_{ij}$ is the cost of serving demand point $i$ from facility $j$, $y_j$ indicates whether facility $j$ is opened, and $x_{ij}$ is the fraction of demand point $i$'s volume served by facility $j$.

**The Capacitated Facility Location Problem (CFLP)**

Extends the UFLP with a throughput constraint per facility:

$$\sum_{i \in I} d_i x_{ij} \le \text{Cap}_j \cdot y_j \quad \forall j \in J$$

where $d_i$ is demand volume at point $i$. This is the more realistic formulation for distribution network design, since real facilities have finite storage, dock, and labor capacity.

**[Inference]** In practice, most production network-design tools extend these base formulations further — adding multi-echelon linkage constraints (a facility's inbound flow must match its outbound assignment), multi-period dynamics (opening/closing facilities across a planning horizon with transition costs), and multiple product/service-level segments — rather than solving the textbook single-period, single-commodity formulation directly.

### Center-of-Gravity Method (Heuristic)

A simpler, non-optimization heuristic often used for initial siting estimates before formal optimization: compute a weighted centroid of demand points, weighted by volume, to suggest a candidate facility location.

$$\bar{x} = \frac{\sum_i d_i x_i}{\sum_i d_i}, \quad \bar{y} = \frac{\sum_i d_i y_i}{\sum_i d_i}$$

where $(x_i, y_i)$ are the coordinates of demand point $i$ and $d_i$ is its demand volume.

**[Inference]** The center-of-gravity method ignores fixed costs, capacity constraints, actual road/rail network topology, and multi-facility interaction effects, so it is best used as a rough starting point for candidate site generation rather than a final siting decision — a straight-line centroid frequently lands somewhere with no viable real-world site (e.g., a lake, a residential zone, or a location with no transportation infrastructure).

### Key Cost Components Modeled

| Cost Category | Description | Scaling Behavior |
| --- | --- | --- |
| Fixed facility cost | Land, construction/lease, base staffing, equipment | Step function per facility opened |
| Inbound transportation | Supplier/CDC to facility | Roughly linear in volume, sensitive to distance |
| Outbound transportation | Facility to downstream node/customer | Often the largest variable cost component; highly distance-sensitive |
| Inventory holding cost | Safety stock and cycle stock carried at the facility | Scales with facility count per square-root law (more facilities → more pooled safety stock needed network-wide) |
| Labor and handling | Throughput-driven operating cost | Roughly linear in volume, with economies of scale at higher throughput |
| Service-level / lost-sales cost | Penalty for demand points outside acceptable lead-time radius | Non-linear, often modeled as a threshold or penalty function |

### The Central Tension: Facility Count vs. Total Cost

**[Inference]** Facility location decisions center on a well-known tradeoff curve: as facility count increases, transportation cost to demand points generally decreases (shorter last-mile distances) while fixed facility cost and network-wide inventory holding cost increase (more locations, less risk pooling per the square-root law). The optimal facility count sits where the marginal reduction in transportation cost equals the marginal increase in fixed and inventory cost.

**Mermaid Diagram: Cost Tradeoff Across Facility Count**

```mermaid
flowchart LR
    A[Few Facilities] -->|Increase count| B[Optimal Range]
    B -->|Increase count| C[Many Facilities]
    A --- A1[High transport cost<br/>Low fixed cost<br/>Low inventory cost]
    B --- B1[Balanced total cost<br/>minimum point]
    C --- C1[Low transport cost<br/>High fixed cost<br/>High inventory cost]
```

### Illustrative SVG: Total Cost Curve vs. Facility Count (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Cost vs. Facility Count (svg_diagram)</text>
<line x1="70" y1="320" x2="600" y2="320" stroke="#333" stroke-width="2" />
<line x1="70" y1="320" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="355" text-anchor="middle" font-size="13" fill="#333">Number of Facilities</text>
<text x="30" y="185" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30 185)">Total Network Cost</text>
<path d="M 90 100 Q 200 260 320 290 Q 440 260 580 90" fill="none" stroke="#1a73e8" stroke-width="3" />
<text x="580" y="80" font-size="11" fill="#1a73e8" text-anchor="end">Total Cost</text>
<path d="M 90 300 L 580 100" fill="none" stroke="#e06666" stroke-width="2" stroke-dasharray="6,4" />
<text x="560" y="95" font-size="11" fill="#e06666" text-anchor="end">Fixed + Inventory Cost</text>
<path d="M 90 90 Q 250 200 580 310" fill="none" stroke="#6aa84f" stroke-width="2" stroke-dasharray="6,4" />
<text x="560" y="325" font-size="11" fill="#6aa84f" text-anchor="end">Transportation Cost</text>
<circle cx="320" cy="290" r="6" fill="#1a1a1a" />
<text x="320" y="275" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">Optimal Count</text>
</svg>

### Data Inputs Required for a Facility Location Study

- Historical and forecast demand by location (granularity: customer, ZIP/postal code, or aggregated region depending on network scale)
- Candidate site list, including real estate availability, zoning, labor market characteristics, and utility/infrastructure access
- Transportation cost matrices or rate cards between candidate sites and demand points, ideally reflecting actual road/rail/port network distances rather than straight-line distance
- Service-level requirements (maximum acceptable lead time or delivery radius per customer segment)
- Existing facility fixed and variable cost baselines, for brownfield (reconfiguring an existing network) rather than greenfield (starting from scratch) studies
- Capacity constraints per candidate facility type/size tier

### Solving Approaches in Practice

```typescript
// Simplified representation of a capacitated facility location
// problem input, as it would typically be assembled before
// being handed to a MILP solver (e.g., via OR-Tools, Gurobi, CPLEX).

interface CandidateFacility {
  id: string;
  fixedCost: number;
  capacityUnitsPerYear: number;
  coordinates: [number, number];
}

interface DemandPoint {
  id: string;
  annualDemand: number;
  coordinates: [number, number];
  maxAcceptableLeadTimeDays: number;
}

interface TransportCostMatrix {
  // costPerUnit[facilityId][demandPointId]
  costPerUnit: Record<string, Record<string, number>>;
}

interface FacilityLocationProblem {
  candidates: CandidateFacility[];
  demandPoints: DemandPoint[];
  transportCosts: TransportCostMatrix;
  maxFacilitiesToOpen?: number; // optional cardinality constraint
}

// Solving this is a MILP and is not implemented here — this
// structure represents the problem input typically passed to
// a dedicated optimization solver rather than solved via a
// hand-rolled heuristic in application code.
```

**[Unverified]** Exact solver choice and formulation complexity (e.g., whether multi-period transition costs or stochastic demand scenarios are included) vary significantly by vendor and by the planning horizon of the specific network design study; large-scale instances with many candidate sites and demand points commonly require commercial MILP solvers or decomposition techniques (e.g., Benders decomposition) rather than being solved as a single monolithic linear program.

### Common Design Pitfalls

- Using straight-line (Euclidean) distance in cost matrices instead of actual transportation network distance/time, which systematically misestimates cost, especially where geography (rivers, mountains, border crossings) creates detours
- Optimizing footprint against current demand data without stress-testing against forecast demand shifts, since facility decisions have multi-year commitments and demand patterns evolve
- Treating facility location as a one-time exercise rather than periodically re-optimizing as demand geography shifts (e.g., e-commerce growth shifting demand density away from historical retail-driven patterns)
- Ignoring inventory pooling effects when evaluating facility count, focusing the analysis solely on transportation and fixed cost while omitting the offsetting inventory cost increase from de-pooling safety stock across more locations
- Failing to model service-level constraints explicitly, resulting in a cost-optimal network that violates delivery-time commitments to some customer segments

**Related Topics**

- Multi Echelon Distribution Structures
- Central, Regional, and Local Distribution Center Roles
- Transportation Network Design and Mode Selection
- Mixed-Integer Linear Programming for Supply Chain Optimization
- Greenfield vs. Brownfield Network Redesign
- Demand Forecasting for Long-Horizon Capacity Planning
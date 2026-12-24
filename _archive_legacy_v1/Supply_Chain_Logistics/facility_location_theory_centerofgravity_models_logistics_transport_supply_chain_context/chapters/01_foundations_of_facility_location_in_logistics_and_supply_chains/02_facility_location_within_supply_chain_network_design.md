## Facility Location within Supply Chain Network Design

<syllabot_broad_topic/>

### Definition and Positioning

**Supply chain network design (SCND)** is the strategic process of configuring the physical and flow structure of a supply chain: which facilities exist, where they are, what role each plays, how large they are, which products they handle, and how material flows between them. **Facility location** is the spatial core of that process, answering "where, and how many?" Network design wraps that core in a fuller representation of sourcing, capacity, inventory, transport, and risk.

Three terms recur in this material:

- **Center of gravity (CoG):** the volume-weighted centroid of demand and supply points, a closed-form starting location for a single facility.
- **Fixed-charge facility location:** choosing which candidate sites to open, with a fixed cost per opened site and a transport cost per unit shipped, so that total cost is minimized.
- **Echelon:** a tier of the network (for example suppliers, plants, distribution centers, customers).

**Key Points**

- Location decisions are strategic, capital-intensive, and slow to reverse. They set the cost structure and service capability of the network for years.
- Network design adds the *interactions* that location alone ignores: sourcing, product-to-site assignment, capacity sizing, inventory deployment, transport mode choice, and duties or taxes.
- The central purpose is to find the configuration with the best trade-off among total landed cost, service level, resilience, and sustainability.

### Location versus Network Design

| Aspect | Facility location (core problem) | Supply chain network design (full problem) |
| --- | --- | --- |
| Main decision | Sites to open, customer assignment | Sites, roles, capacities, sourcing, flows, inventory policy |
| Echelons | Often one (facility to customer) | Two or more (supplier → plant → DC → customer) |
| Products | Usually one aggregate commodity | Multiple products with different weights, volumes, and handling |
| Capacity | Uncapacitated or a single capacity per site | Capacity tiers, technology choice, expansion options |
| Time | Static | Multi-period phasing, openings, closures, relocations |
| Costs | Fixed charge plus linear transport | Fixed, variable, handling, inventory, duties, taxes, emissions |
| Uncertainty | Deterministic | Scenarios, stochastic, robust, disruption-aware |
| Typical tools | CoG, Weber, $p$-median, UFLP | Mixed-integer programming, decomposition, heuristics, simulation |

### Decision Levels in a Supply Chain

| Level | Horizon | Example decisions | Link to location |
| --- | --- | --- | --- |
| Strategic | Years (commonly 3 to 15) | Number and sites of plants and DCs, capacity, make-or-buy, outsourcing | Location is chosen here |
| Tactical | Months to 1 year | Product-to-site allocation, sourcing, seasonal inventory build, transport contracts | Uses the fixed network |
| Operational | Days to weeks | Replenishment, vehicle routing, order fulfillment | Constrained by site placement |

Location decisions are made at the strategic level. Their cost consequences are realized through tactical and operational performance, which is why design models include approximations of those lower levels (for example, a linear transport cost standing in for routing).

### Network Structure and Flows

```mermaid
flowchart LR
    S["Suppliers"] -->|"inbound"| P["Plants / production sites"]
    P -->|"transfer / replenishment"| D["Distribution centers (candidate sites)"]
    D -->|"outbound delivery"| C["Customers / demand zones"]
    C -.->|"returns"| R["Return / recycling centers"]
    R -.->|"recovered goods and material"| P
    R -.->|"redistribution"| D
```

**Typical facility roles that network design assigns**

- **Production plant:** manufacturing, with capacity limits and product-specific capability.
- **Central or regional distribution center (DC):** stocking, consolidation, order fulfillment.
- **Cross-dock:** flow-through consolidation with little or no storage.
- **Forward stocking location or micro-fulfillment node:** inventory placed near demand for speed.
- **Hub:** consolidation and sorting point for parcel, air, or intermodal flows.
- **Return or recycling center:** reverse-flow processing in closed-loop supply chains.

### Required Data

| Data group | Examples | Notes |
| --- | --- | --- |
| Demand | Volume by product and customer zone, growth, seasonality, variability | Aggregation level affects accuracy |
| Supply | Plant and supplier locations, capacities, product capability | Includes sourcing restrictions |
| Transport | Rate tables by lane and mode, minimum charges, fuel, transit times | Nonlinear (tapering, truckload versus less-than-truckload) |
| Facility | Land, build or lease, labor, utilities, taxes, incentives, handling cost per unit | Often has economies of scale |
| Inventory | Holding cost rate, lead times, service targets, demand variability | Drives safety stock |
| Trade and tax | Duties, tariffs, exchange rates, free-trade zones, transfer pricing | Global networks only |
| Constraints | Coverage standards, budget, zoning, labor availability | Hard or soft |
| Candidate sites | Feasible parcels or regions with cost data | Prescreened list |

**Aggregation:** many customers are grouped into zones (for example postal-code areas) and many products into families to keep models tractable. Aggregation introduces error, especially in covering and minimax objectives. [Unverified] Practitioners often report that a few hundred well-chosen customer zones retain most of the accuracy for cost-based models, but the adequate level depends on the instance.

### Objectives and Constraints

**Common objectives**

- Minimize **total landed cost**: fixed, handling, transport, inventory carrying, duties, and emissions cost.
- Maximize **profit** or **net present value** when revenue depends on service (market-sensitive demand).
- Maximize **demand covered within a service standard** (for example next-day delivery).
- Minimize **worst-case** or **expected disruption loss** (resilience).

**Common constraints**

- Demand satisfaction for each customer and product.
- Flow conservation at every intermediate facility.
- Plant and facility capacity limits.
- A limit on the number of facilities or on capital budget.
- Service coverage (maximum distance or transit time).
- Single-sourcing rules (each customer served by one DC).
- Policy or regulatory rules (local content, country exclusion).

### Mathematical Formulation

#### Two-Echelon Multi-Commodity Capacitated Model

This is a standard design form in the lineage of the Geoffrion and Graves multicommodity distribution model.

**Sets and indices:** plants $s\in S$, candidate DCs $j\in J$, customers $i\in I$, products $k\in K$.

**Parameters**

- $f_j$: annual fixed cost of operating DC $j$
- $d_{ik}$: demand of customer $i$ for product $k$
- $K_j$: throughput capacity of DC $j$, with $b_k$ the capacity consumed per unit of product $k$
- $C_s$: capacity of plant $s$, with $a_k$ the capacity consumed per unit of product $k$
- $p_{sk}$: unit production cost of $k$ at $s$
- $t_{sjk}$: unit inbound transport cost from $s$ to $j$ for $k$
- $c_{jik}$: unit outbound transport cost from $j$ to $i$ for $k$
- $v_{jk}$: unit handling cost of $k$ at $j$
- $T_{ji}$: transit time from $j$ to $i$, with service limit $\bar{T}$

**Decision variables**

- $y_j\in\{0,1\}$: 1 if DC $j$ is open
- $q_{sjk}\ge 0$: flow of $k$ from plant $s$ to DC $j$
- $x_{jik}\ge 0$: flow of $k$ from DC $j$ to customer $i$

**Model**

$$\min \sum_{j\in J} f_j y_j+\sum_{s,j,k}\left(p_{sk}+t_{sjk}\right)q_{sjk}+\sum_{j,i,k}\left(v_{jk}+c_{jik}\right)x_{jik}$$

subject to

$$\sum_{j\in J}x_{jik}=d_{ik}\quad\forall i,k$$



$$\sum_{s\in S}q_{sjk}=\sum_{i\in I}x_{jik}\quad\forall j,k$$



$$\sum_{j,k}a_k\,q_{sjk}\le C_s\quad\forall s$$



$$\sum_{i,k}b_k\,x_{jik}\le K_j\,y_j\quad\forall j$$



$$x_{jik}=0\ \text{ if } T_{ji}>\bar{T}$$



$$\sum_{j}y_j\le N_{\max},\qquad y_j\in\{0,1\},\quad q_{sjk},x_{jik}\ge 0$$

The constraint $\sum_{i,k}b_k x_{jik}\le K_j y_j$ links flow to the opening decision: no flow passes through a closed DC.

**Single-sourcing variant.** Introduce $u_{ij}\in\{0,1\}$ (customer $i$ is served by DC $j$), set $x_{jik}=d_{ik}u_{ij}$, and require $\sum_j u_{ij}=1$.

#### Cost Components and Their Shapes

| Component | Typical shape | Modeling approach |
| --- | --- | --- |
| Facility fixed cost | Step function in capacity | Capacity tiers as binary choices |
| Facility variable cost | Concave in volume (economies of scale) | Piecewise linear, tiers |
| Transport | Concave in distance and volume (tapering), mode thresholds | Lane-level rate tables, piecewise linear |
| Inventory | Concave in number of sites (risk pooling) | Square-root approximation or conic constraints |
| Duties and taxes | Lane- or country-dependent | Per-unit or percentage lane cost |
| Emissions | Proportional to load and distance | Added cost term or constraint |

#### Inventory and Risk Pooling

Safety stock for a facility with demand standard deviation $\sigma_d$ per period, lead time $L$ periods, and service factor $z_\alpha$ is:

$$SS=z_\alpha\,\sigma_d\sqrt{L}$$

Pooling $n$ identical, independent demand streams at one location gives $\sigma_{agg}=\sigma_d\sqrt{n}$, so the pooled safety stock is $\sqrt{n}$ times that of one stream, against $n$ times for $n$ separate stocks. With pairwise demand correlation $\rho$ and equal variances:

$$\sigma_{agg}=\sigma_d\sqrt{n+n(n-1)\rho}$$

Higher correlation weakens the pooling benefit. A widely used approximation, the **square-root law** for inventory, states that total network inventory scales roughly with $\sqrt{n_2/n_1}$ when the number of stocking points changes from $n_1$ to $n_2$. It assumes similar demand patterns, equal service levels, and unchanged lead times, and holds only approximately.

Joint location-inventory models (for example, Shen, Coullard, and Daskin) embed safety stock in the location objective. For a DC $j$ under single-sourcing with independent customer demands of variance $\sigma_i^2$, the safety stock term is $z_\alpha\sqrt{L_j\sum_i\sigma_i^2u_{ij}}$, which yields a second-order cone constraint.

### Core Trade-Offs

| Network change | Fixed cost | Outbound transport | Inbound transport | Inventory | Service speed |
| --- | --- | --- | --- | --- | --- |
| More facilities | Up | Down | Can rise (smaller shipments, less consolidation) | Up | Improves |
| Fewer facilities | Down | Up | Can fall (larger consolidated loads) | Down | Worsens |
| Larger facilities | Per-unit cost can fall (scale) | Up (greater average distance) | Down | Down | Worsens |

Total cost is typically U-shaped in the number of facilities, so the best count is an *output* of the model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img" aria-label="Illustrative cost versus number of facilities curves">
<title>Cost versus Number of Facilities (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Cost versus Number of Facilities, illustrative (svg_diagram)</text>
<line x1="80" y1="50" x2="80" y2="300" stroke="#111111" stroke-width="1.5" />
<line x1="80" y1="300" x2="680" y2="300" stroke="#111111" stroke-width="1.5" />
<path d="M100,90 Q220,230 640,265" fill="none" stroke="#1f5f99" stroke-width="3" />
<path d="M100,270 Q300,235 640,120" fill="none" stroke="#e07b00" stroke-width="3" />
<path d="M100,60 Q300,170 640,85" fill="none" stroke="#9d2b2b" stroke-width="4" />
<line x1="335" y1="121" x2="335" y2="300" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="335" cy="121" r="6" fill="#9d2b2b" />
<text x="335" y="320" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">n* (lowest total cost)</text>
<text x="380" y="346" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Number of facilities (n)</text>
<text x="30" y="175" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 30 175)">Annual cost</text>
<line x1="100" y1="375" x2="130" y2="375" stroke="#1f5f99" stroke-width="3" />
<text x="136" y="379" font-family="sans-serif" font-size="12" fill="#111111">Transport cost</text>
<line x1="260" y1="375" x2="290" y2="375" stroke="#e07b00" stroke-width="3" />
<text x="296" y="379" font-family="sans-serif" font-size="12" fill="#111111">Facility fixed + inventory cost</text>
<line x1="500" y1="375" x2="530" y2="375" stroke="#9d2b2b" stroke-width="4" />
<text x="536" y="379" font-family="sans-serif" font-size="12" fill="#111111">Total cost</text>
</svg>

The curves are schematic. Actual shapes and the position of $n^*$ depend on cost parameters, and total cost is often flat near the minimum, so service or risk considerations can decide among near-equivalent configurations [Inference].

### Role of the Center-of-Gravity Method

For a single facility with points $i$ at coordinates $(x_i,y_i)$ and weights $w_i$ (volume times transport rate):

$$\bar{x}=\frac{\sum_i w_i x_i}{\sum_i w_i},\qquad \bar{y}=\frac{\sum_i w_i y_i}{\sum_i w_i}$$

Within network design, CoG is used for:

- **Region screening:** seeding the search for a candidate area before detailed modeling.
- **Cluster centers:** after grouping customers into regions (for example by clustering), the CoG of each cluster suggests a regional DC area.
- **Baseline sanity check:** comparing an optimized solution against a simple heuristic.

Its limits matter in design work. It assumes straight-line distance, linear cost, and one facility, and it ignores fixed costs, capacities, and road networks. Strictly, the centroid minimizes the weighted sum of *squared* Euclidean distances, not the weighted sum of distances. The latter is the Weber objective, solved iteratively (for example by the Weiszfeld algorithm).

### Typical Network Design Study Process

1. **Scope and objectives.** Define business questions, service targets, time horizon, and which echelons are in scope.
2. **Data collection.** Gather demand, rates, facility costs, and constraints.
3. **Baseline model.** Reproduce the current network and calibrate it to actual costs (commonly within a few percent of reported costs [Unverified: target tolerance varies by organization]).
4. **Candidate generation.** Use CoG, clustering, GIS analysis, and qualitative screening (labor, infrastructure, regulation) to create a candidate site list.
5. **Optimization.** Solve location-allocation and network models for several facility counts.
6. **Scenario analysis.** Vary demand, fuel and labor cost, tariffs, service targets, and disruptions.
7. **Evaluation and selection.** Combine model output with qualitative factors and financial appraisal.
8. **Implementation planning.** Phase openings and closures, negotiate leases, and plan the transition.

#### Greenfield versus Brownfield Analysis

- **Greenfield:** no existing network is assumed. All candidate sites are open for selection. This gives a theoretical ideal and a benchmark.
- **Brownfield:** existing facilities, leases, and sunk investments are part of the model. Opening, closing, and relocation costs and contractual limits restrict the solution.

### Extensions

| Extension | Description | Typical formulation |
| --- | --- | --- |
| Multi-period | Phased openings, demand growth, relocation | Time-indexed binaries $y_{jt}$, opening and closing costs |
| Stochastic | Uncertain demand or cost | Scenario set $\omega$ with probabilities $\pi_\omega$; first-stage $y$, second-stage flows $x^\omega$; minimize expected cost |
| Robust | Protection against worst case | Min-max cost or min-max regret; uncertainty sets |
| Reliability and disruption | Facilities may fail | Failure probabilities and backup assignment; expected failure cost (Snyder and Daskin) |
| Sustainability | Emissions and energy | Emission cost term or cap constraint |
| Reverse and closed-loop | Returns, remanufacturing, recycling | Added return flows and processing nodes |
| Global network | Tariffs, tax, exchange rates, transfer pricing | Lane-level duty terms, country-level constraints |
| Omnichannel | Ship-from-store, micro-fulfillment, delivery-time promises | Time-based coverage constraints, capacity per node |
| Competitive | Market share depends on rivals | Gravity or choice-based demand capture |

For a two-stage stochastic model with scenarios $\omega\in\Omega$:

$$\min \sum_j f_j y_j+\sum_{\omega\in\Omega}\pi_\omega\,Q(y,\omega)$$

where $Q(y,\omega)$ is the optimal operating cost (flows) for the network $y$ under scenario $\omega$.

### Solution Methods

| Method | Use | Notes |
| --- | --- | --- |
| Mixed-integer programming (branch-and-bound/cut) | Exact solution for small to mid-size models | Strong formulations (disaggregated linking $x_{ji}\le y_j$) give tighter relaxations than aggregated big-M constraints |
| Benders decomposition | Separates opening decisions from flow subproblems | Useful with many scenarios |
| Lagrangian relaxation | Bounds and heuristic solutions for large fixed-charge problems | Classic for uncapacitated and capacitated cases |
| Greedy add / drop, interchange (swap) heuristics | Fast approximate solutions | Quality is instance dependent |
| Metaheuristics (tabu search, genetic algorithms, simulated annealing) | Large or nonlinear problems | No optimality guarantee |
| Matheuristics | Heuristic search combined with MIP subproblems | Common in practice |
| Simulation | Validate dynamic performance of a chosen design | Complements optimization |

Both commercial and open-source solvers are used (for example Gurobi, CPLEX, Xpress, HiGHS, SCIP, OR-Tools). Dedicated supply chain design platforms also exist, but vendor products and capabilities change, so verify current offerings. Solution times depend on instance size, formulation, and solver version.

### Worked Example

A company has three candidate DCs and four customer zones. Unit delivery cost already combines inbound and outbound cost per thousand units. All costs are in thousands of currency units (CU) per year.

|  | C1 | C2 | C3 | C4 | Fixed cost $f_j$ |
| --- | --- | --- | --- | --- | --- |
| D1 | 2 | 4 | 6 | 7 | 60 |
| D2 | 5 | 2 | 3 | 4 | 80 |
| D3 | 7 | 5 | 2 | 1 | 70 |
| Demand (thousand units) | 20 | 30 | 25 | 15 |  |

Variable cost per assignment (unit cost × demand):

|  | C1 | C2 | C3 | C4 |
| --- | --- | --- | --- | --- |
| D1 | 40 | 120 | 150 | 105 |
| D2 | 100 | 60 | 75 | 60 |
| D3 | 140 | 150 | 50 | 15 |

**Uncapacitated case.** With no capacity limits, each customer is served by the cheapest open DC. Enumerating all seven non-empty subsets of DCs gives:

| Open DCs | Fixed | Variable | Total |
| --- | --- | --- | --- |
| D1 | 60 | 415 | 475 |
| D2 | 80 | 295 | 375 |
| D3 | 70 | 355 | 425 |
| D1, D2 | 140 | 235 | 375 |
| **D1, D3** | **130** | **225** | **355** |
| D2, D3 | 150 | 225 | 375 |
| D1, D2, D3 | 210 | 165 | 375 |

The best network opens D1 and D3 (total 355), with C1 and C2 served by D1 and C3 and C4 served by D3. One DC costs at best 375, two DCs cost 355, and three DCs cost 375 again, which is the U-shape in the number of facilities.

**Capacitated case.** Suppose each DC can handle at most 45 thousand units. Then C1 and C2 together (50) exceed the capacity of D1. The optimal flow with D1 and D3 open sends 25 units of C2 from D1 and the remaining 5 from D3, adding 5 to variable cost:

$$100+125=225\ \text{ vs }\ 120\ \text{ for C2 under no capacity} \Rightarrow \text{total}=130+230=360$$

The alternatives all cost more: D1 and D2 total 425, D2 and D3 total 385, and all three open total 375. So the capacity limit raises cost from 355 to 360 but leaves the open set unchanged.

**Example**

```python
from itertools import combinations

fixed = {"D1": 60, "D2": 80, "D3": 70}
demand = {"C1": 20, "C2": 30, "C3": 25, "C4": 15}
unit = {
    "D1": {"C1": 2, "C2": 4, "C3": 6, "C4": 7},
    "D2": {"C1": 5, "C2": 2, "C3": 3, "C4": 4},
    "D3": {"C1": 7, "C2": 5, "C3": 2, "C4": 1},
}

results = []
for k in range(1, len(fixed) + 1):
    for S in combinations(fixed, k):
        var = sum(min(unit[d][c] for d in S) * demand[c] for c in demand)
        total = sum(fixed[d] for d in S) + var
        results.append((total, S, var))

for total, S, var in sorted(results):
    print(f"total={total} open={S} variable={var}")
```

**Output**

```text
total=355 open=('D1', 'D3') variable=225
total=375 open=('D1', 'D2') variable=235
total=375 open=('D1', 'D2', 'D3') variable=165
total=375 open=('D2',) variable=295
total=375 open=('D2', 'D3') variable=225
total=425 open=('D3',) variable=355
total=475 open=('D1',) variable=415
```

Subset enumeration grows as $2^{|J|}$, so it is only suitable for very small instances. The capacitated version is solved as a mixed-integer program:

**Example**

```python
import pulp

I, J = list(demand), list(fixed)
cap = 45

prob = pulp.LpProblem("capacitated_facility_location", pulp.LpMinimize)
y = pulp.LpVariable.dicts("y", J, cat="Binary")
x = pulp.LpVariable.dicts("x", (I, J), lowBound=0, upBound=1)

prob += (pulp.lpSum(fixed[j] * y[j] for j in J)
         + pulp.lpSum(demand[i] * unit[j][i] * x[i][j] for i in I for j in J))

for i in I:
    prob += pulp.lpSum(x[i][j] for j in J) == 1
    for j in J:
        prob += x[i][j] <= y[j]
for j in J:
    prob += pulp.lpSum(demand[i] * x[i][j] for i in I) <= cap * y[j]

prob.solve(pulp.PULP_CBC_CMD(msg=False))

print("status:", pulp.LpStatus[prob.status])
print(f"total cost: {pulp.value(prob.objective):.1f}")
print("open:", [j for j in J if y[j].value() > 0.5])
for i in I:
    for j in J:
        flow = demand[i] * x[i][j].value()
        if flow > 1e-6:
            print(f"{i} -> {j}: {flow:.1f} units")
```

**Output**

```text
status: Optimal
total cost: 360.0
open: ['D1', 'D3']
C1 -> D1: 20.0 units
C2 -> D1: 25.0 units
C2 -> D3: 5.0 units
C3 -> D3: 25.0 units
C4 -> D3: 15.0 units
```

The optimum is unique for this data, but library API details and solver behavior can vary by version.

### Key Performance Indicators for Comparing Designs

| KPI | Meaning |
| --- | --- |
| Total landed cost | Sum of fixed, handling, transport, inventory, duty, and emission costs |
| Service coverage | Share of demand within the service standard (for example one-day or 48 hours) |
| Average and maximum delivery distance or time | Measures of responsiveness and worst case |
| Number and size of facilities | Capital and management footprint |
| Capacity utilization | Efficiency and expansion headroom |
| Inventory level and turns | Working-capital effect |
| Emissions per unit shipped | Sustainability performance |
| Resilience metrics | Expected loss under disruption scenarios, share of demand served after loss of the largest site |
| Net present value | Financial result including transition cost |

### Practical Considerations and Pitfalls

**Key Points**

- **Data quality governs result quality.** Errors in demand or rate data propagate directly into location choices. Calibrating the baseline model against actual cost is a core validation step.
- **Aggregation error.** Coarse customer or product aggregation can distort transport cost and distance-based service measures.
- **Static assumptions.** One-period models miss demand shifts, so test the design across scenarios and look for **no-regret** decisions that perform well in most scenarios.
- **Qualitative factors.** Labor availability, local regulation, infrastructure reliability, and community acceptance often decide among quantitatively similar sites.
- **Cost linearity.** Real transport and facility costs are often nonlinear. Linear approximations can bias the selection toward too many or too few sites.
- **Transition cost.** Closure, relocation, severance, lease penalties, and temporary service disruption can outweigh steady-state savings in the near term.
- **Optimization versus execution.** A mathematically optimal network may be impractical if it ignores operational constraints, contracts, or organizational capacity. Simulation and operational review help validate it.
- **Solver reproducibility.** Large mixed-integer models can yield different but near-equivalent solutions across solvers and settings, so compare solutions by cost gap and structure, not only by exact site list.

### Typical Applications

| Setting | Network design question |
| --- | --- |
| Consumer goods | Number and location of regional DCs versus a central DC |
| E-commerce and retail | Fulfillment center and micro-fulfillment placement for delivery-time promises |
| Manufacturing | Plant footprint, global sourcing, near-shoring |
| Healthcare and pharma | Cold-chain depots, emergency stock pre-positioning |
| Humanitarian logistics | Pre-positioned relief hubs under uncertain disasters |
| Automotive | Plant-supplier cluster design, cross-dock and inbound consolidation |
| Post-merger integration | Consolidating overlapping networks |
| Circular supply chains | Collection, sorting, and remanufacturing site location |

**Conclusion**

Facility location is the spatial foundation of supply chain network design, deciding where facilities go, how many are needed, and which customers each one serves. Network design extends this core to multiple echelons, products, capacities, sourcing choices, inventory effects, transport structure, and uncertainty. Simple tools such as the center-of-gravity method provide fast starting points and screening, while mixed-integer and decomposition methods handle the full trade-offs among cost, service, inventory, and risk. The worked example shows the central pattern: total cost is U-shaped in the number of facilities, and capacity, service, and resilience constraints can change the best configuration. A sound design study pairs calibrated data and scenario analysis with qualitative site assessment and a realistic transition plan.

**Related Topics**

- Center-of-gravity and Weber problem solution methods (Weiszfeld algorithm)
- Uncapacitated and capacitated fixed-charge facility location models
- $p$-median, $p$-center, and covering location models
- Multi-echelon and multi-commodity distribution system design (Geoffrion and Graves)
- Location-inventory models and risk pooling (square-root law)
- Location-routing problems
- Hub location and hub-and-spoke network design
- Stochastic, robust, and reliability-based network design
- Multi-period and dynamic network design, including phasing and relocation
- Total landed cost modeling, duties, tariffs, and incoterms
- Transport rate structures and mode choice in network models
- Sustainable and closed-loop supply chain network design
- Decomposition methods: Benders, Lagrangian relaxation, matheuristics
- GIS-based site screening and candidate generation
- Network design software and scenario management
- Simulation for validating network designs
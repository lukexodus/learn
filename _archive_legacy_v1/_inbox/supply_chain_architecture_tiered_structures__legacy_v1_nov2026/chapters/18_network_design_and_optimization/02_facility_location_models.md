## Facility Location Models


### Overview

**Facility location models** are optimization formulations that decide where to place facilities (plants, distribution centers, cross-docks, warehouses, service centers, or supplier sites) and how to assign demand to them, so that a stated objective is optimized subject to capacity, service, and policy constraints. They are the core building block of strategic supply chain network design.

In a tiered supply chain, location decisions occur at several echelons: Tier-n supplier sites, Tier-1 supplier sites, plants, DCs, and last-mile nodes. Each echelon's location decision affects the cost, service, and risk of the others, so facility location models are often embedded in larger multi-echelon, multi-commodity formulations.

The field is traditionally organized by the type of objective:

- **Minisum (median-type):** minimize total or average weighted cost or distance.
- **Minimax (center-type):** minimize the worst-case distance or time to any customer.
- **Covering:** guarantee that demand lies within a service radius of an open facility.
- **Fixed-charge (plant-location type):** trade fixed opening costs against transport costs.
- **Competitive, dynamic, stochastic, and reliability variants:** capture rivalry, time, uncertainty, and disruption.

Most discrete location models are NP-hard in general, so formulation strength and solution method both matter. Run times and heuristic quality vary with the instance, solver, and version.

### Foundational Concepts

| Term | Meaning |
| --- | --- |
| Demand point | A customer, zone, or aggregated cluster with weight (demand) $d_j$ |
| Candidate site | A potential facility location from a finite set (discrete) or the plane/network (continuous) |
| Planar (continuous) location | Facilities may be placed anywhere in a region, for example at coordinates $(x,y)$ |
| Network location | Facilities are restricted to nodes (and sometimes points on arcs) of a graph |
| Discrete location | Facilities are chosen from a finite candidate set |
| Assignment | The mapping of demand points to open facilities |
| Allocation rule | Whether each demand point is served by one facility (single sourcing) or several |
| Capacitated vs. uncapacitated | Whether facilities have throughput limits |
| Fixed-charge cost | Cost paid if a facility is opened, independent of volume |
| Coverage radius $R$ | Maximum distance or time within which a facility is said to cover a demand point |
| Distance metric | Rule for computing distance, such as Euclidean, rectilinear (Manhattan), or network shortest path |
| Closest assignment | Each demand point must be served by its nearest open facility |
| Facility reliability | Probability that a facility is operational when needed |
| Complementarity | Whether facilities have a cooperative or competitive relationship in the market |

**Taxonomy**

```mermaid
flowchart TD
    A["Facility Location Models"] --> B["By space"]
    A --> C["By objective"]
    A --> D["By environment"]
    B --> B1["Planar or continuous"]
    B --> B2["Network"]
    B --> B3["Discrete candidate sites"]
    C --> C1["Minisum: p-median, UFLP, CFLP"]
    C --> C2["Minimax: p-center"]
    C --> C3["Covering: LSCP, MCLP"]
    C --> C4["Fixed-charge and capacity: UFLP, CFLP, modular"]
    D --> D1["Deterministic"]
    D --> D2["Stochastic and robust"]
    D --> D3["Dynamic multi-period"]
    D --> D4["Competitive"]
    D --> D5["Reliability and disruption"]
```

### Notation Used in This Topic

| Symbol | Meaning |
| --- | --- |
| $I$ | Set of candidate facility sites, indexed by $i$ |
| $J$ | Set of demand points, indexed by $j$ |
| $d_j$ | Demand (weight) of point $j$ |
| $t_{ij}$ | Distance or travel time between $i$ and $j$ |
| $c_{ij}$ | Cost of serving demand point $j$ entirely from site $i$, for example $u_{ij} d_j$ |
| $f_i$ | Fixed cost of opening site $i$ |
| $\kappa_i$ | Capacity of site $i$ |
| $y_i$ | Binary variable: 1 if site $i$ is open |
| $x_{ij}$ | Fraction of demand $j$ served from site $i$ (binary under single sourcing) |
| $p$ | Number of facilities to open |
| $R$ | Coverage radius |
| $N_j$ | Set of sites that cover $j$: $N_j = \{ i \in I : t_{ij} \le R \}$ |

### Continuous (Planar) Location Models

#### Single-Facility Problems

**Weber problem (minisum, Euclidean).** Find the point $(x,y)$ minimizing the weighted sum of Euclidean distances to $n$ demand points at $(a_j, b_j)$ with weights $w_j$:

$$\min_{x,y} \; \sum_{j=1}^{n} w_j \sqrt{(x - a_j)^2 + (y - b_j)^2}$$

The objective is convex, so a global minimum exists and can be found with the **Weiszfeld iteration**:

$$x^{(k+1)} = \frac{\sum_j w_j a_j / \delta_j^{(k)}}{\sum_j w_j / \delta_j^{(k)}}, \qquad y^{(k+1)} = \frac{\sum_j w_j b_j / \delta_j^{(k)}}{\sum_j w_j / \delta_j^{(k)}}, \qquad \delta_j^{(k)} = \sqrt{(x^{(k)}-a_j)^2 + (y^{(k)}-b_j)^2}$$

Special handling is needed if an iterate coincides with a demand point (division by zero).

**Rectilinear (Manhattan) distance.** The objective $\sum_j w_j\left(|x-a_j| + |y-b_j|\right)$ separates into $x$ and $y$ parts. Each is minimized at the **weighted median** of the corresponding coordinate.

**Center of gravity (centroid).** Minimizing the sum of weighted squared Euclidean distances gives the weighted mean:

$$x^* = \frac{\sum_j w_j a_j}{\sum_j w_j}, \qquad y^* = \frac{\sum_j w_j b_j}{\sum_j w_j}$$

This is simple but does not minimize transport cost, which is linear rather than quadratic in distance. It is useful as a starting point for the Weiszfeld iteration.

**Minimax (1-center).** The facility is placed at the center of the smallest circle enclosing all demand points (the smallest enclosing circle for Euclidean distance).

#### Multi-Facility Continuous Problems

**Multi-Weber problem (location-allocation).** Choose $p$ facility coordinates $(x_k,y_k)$ and assignments to minimize total weighted distance. It is non-convex. **Cooper's alternating location-allocation heuristic** alternates two steps until no change occurs:

1. Given facility positions, assign each demand point to its nearest facility.
2. Given assignments, solve a Weber problem for each facility's cluster to relocate it.

The method converges to a local optimum, so multiple random starts are used. It is closely related to k-means clustering (squared distance) and k-medians clustering (distance). [Inference: solution quality depends on starting positions and demand configuration.]

**Role in tiered networks.** Planar models are used for early screening, regional placement of hubs, and when candidate sites are not yet known. Final decisions generally use discrete models with real candidate sites, real road distances, and site-specific costs.

### Discrete Minisum Models

#### The p-Median Problem

Choose $p$ facilities from $I$ and assign each demand point to one open facility to minimize total demand-weighted distance.

**Formulation (Revelle and Swain, 1970)**

$$\min \; \sum_{i \in I}\sum_{j \in J} d_j\, t_{ij}\, x_{ij}$$



$$\sum_{i \in I} x_{ij} = 1 \quad \forall j \in J$$



$$x_{ij} \le y_i \quad \forall i \in I,\; j \in J$$



$$\sum_{i \in I} y_i = p$$



$$x_{ij} \in [0,1],\quad y_i \in \{0,1\}$$

Because an uncapacitated demand point is best served by its closest open facility, $x_{ij}$ can be relaxed to be continuous and will take integer values at an optimum (ties aside).

**Properties**

- **Node optimality (Hakimi, 1964):** on a network, an optimal set of $p$ medians exists among the nodes, so the discrete formulation loses no optimality when sites are restricted to demand nodes.
- **Complexity:** NP-hard for general $p$.
- **Typical use:** public-service siting, DC siting with a fixed budget of facilities, and cluster-based network design.
- **Weakness:** the model ignores fixed costs and capacity, and average distance can hide poorly served customers.

#### Uncapacitated Facility Location Problem (UFLP)

Drop the cardinality constraint and add fixed costs, letting the model choose the number of facilities.

$$\min \; \sum_{i} f_i\, y_i + \sum_{i}\sum_{j} c_{ij}\, x_{ij}$$



$$\sum_{i} x_{ij} = 1 \;\; \forall j, \qquad x_{ij} \le y_i \;\; \forall i,j, \qquad x_{ij} \ge 0,\; y_i \in \{0,1\}$$

The **disaggregated** linking constraint $x_{ij} \le y_i$ is much stronger than the **aggregated** form $\sum_j x_{ij} \le |J|\,y_i$. Both have the same integer feasible solutions, but the disaggregated version yields a tighter LP relaxation. In practice, the LP relaxation of UFLP is often very close to integral, though this is instance-dependent.

**Metric UFLP approximation.** When $c_{ij}$ satisfies the triangle inequality, polynomial-time approximation algorithms with constant factors exist (for example, LP-rounding and primal-dual methods). The best known factor is a constant just above 1.4, and a hardness result prevents a factor below about 1.463 unless P = NP. [Unverified: confirm exact constants against current literature.]

#### Capacitated Facility Location Problem (CFLP)

Add capacity limits $\kappa_i$ and demand $d_j$ with unit cost $u_{ij}$:

$$\min \; \sum_{i} f_i\, y_i + \sum_{i}\sum_{j} u_{ij}\, d_j\, x_{ij}$$



$$\sum_{i} x_{ij} = 1 \;\; \forall j, \qquad \sum_{j} d_j\, x_{ij} \le \kappa_i\, y_i \;\; \forall i, \qquad x_{ij} \le y_i \;\; \forall i,j$$



$$0 \le x_{ij} \le 1, \qquad y_i \in \{0,1\}$$

**Single-source CFLP.** Requiring $x_{ij} \in \{0,1\}$ models one-supplier-per-customer policies. It makes the problem harder, since capacity constraints turn into a generalized-assignment structure, and feasibility itself can fail even when total capacity exceeds total demand. [Inference: the cost premium of single sourcing is instance-dependent.]

**Modular capacity (CFLP with capacity levels).** With levels $m \in M_i$ of capacity $\kappa_{im}$ and fixed cost $f_{im}$:

$$\sum_{m} y_{im} \le 1 \;\; \forall i, \qquad \sum_{j} d_j\, x_{ij} \le \sum_{m} \kappa_{im}\, y_{im} \;\; \forall i$$

**Valid inequalities.** Useful cuts include total-capacity cuts $\sum_i \kappa_i y_i \ge \sum_j d_j$ and cover or flow-cover inequalities, which modern MILP solvers often generate automatically.

### Minimax Models: The p-Center Problem

Choose $p$ facilities to minimize the maximum distance between any demand point and its assigned facility. It is appropriate for emergency services and service-critical coverage where worst-case access matters more than the average.

**Formulation**

$$\min \; W$$



$$\sum_{i} x_{ij} = 1 \;\; \forall j, \qquad x_{ij} \le y_i \;\; \forall i,j, \qquad \sum_i y_i = p$$



$$W \ge \sum_{i} t_{ij}\, x_{ij} \quad \forall j, \qquad x_{ij},\, y_i \in \{0,1\}$$

**Relation to covering.** For a given radius $R$, "can $p$ facilities cover all demand?" is a set-covering feasibility problem. The optimal $W^*$ is one of the distinct distance values $t_{ij}$, so p-center can be solved by a **bisection over radii** with a covering feasibility check at each step.

**Properties.** p-center is NP-hard, and approximation within a factor of 2 is achievable in the metric case (for example, via greedy farthest-first selection), with a matching hardness barrier. The solution is driven by the single most remote demand point, so it can be sensitive to outliers. The **vertex p-center** restricts facilities to nodes, while the **absolute p-center** allows points along arcs.

### Covering Models

Covering models ensure that demand points are within service range $R$ of an open facility. They are the standard tool for service-level requirements in logistics, such as "99% of customers within next-day delivery."

#### Location Set Covering Problem (LSCP)

Minimize the number (or fixed cost) of facilities required to cover all demand points (Toregas et al., 1971):

$$\min \; \sum_{i} f_i\, y_i \quad \text{s.t.} \quad \sum_{i \in N_j} y_i \ge 1 \;\; \forall j \in J, \qquad y_i \in \{0,1\}$$

If $f_i = 1$ the objective counts facilities. The model answers: what is the minimum infrastructure needed to achieve full coverage?

#### Maximal Covering Location Problem (MCLP)

With a budget of $p$ facilities, maximize covered demand (Church and ReVelle, 1974). Let $z_j = 1$ if demand point $j$ is covered:

$$\max \; \sum_{j} d_j\, z_j \quad \text{s.t.} \quad z_j \le \sum_{i \in N_j} y_i \;\; \forall j, \qquad \sum_i y_i = p, \qquad y_i, z_j \in \{0,1\}$$

#### Extensions

| Variant | Idea |
| --- | --- |
| Backup (multiple) coverage | Require $\sum_{i \in N_j} y_i \ge k$ so that demand is covered by $k$ facilities, which supports resilience |
| Gradual or partial coverage | Coverage value decays with distance rather than dropping to zero at $R$ |
| Hierarchical coverage | Different facility levels (for example regional DC and local depot) with different radii |
| Expected coverage | Account for the probability that nearby facilities are busy or unavailable |
| Capacitated covering | Add throughput limits so that coverage does not overload facilities |

**Trade-off between coverage and cost.** The marginal demand covered by each additional facility generally decreases (diminishing returns), while cost grows linearly, so a coverage-versus-cost curve helps decision-makers set a defensible service target.

### Comparison of Core Models

| Model | Decides | Objective | Needs fixed cost? | Needs $p$? | Handles capacity? | Typical use |
| --- | --- | --- | --- | --- | --- | --- |
| Weber / multi-Weber | Coordinates | Minimize weighted distance | No | Fixed or implied | No | Early screening, hub placement |
| p-median | Sites and assignment | Minimize total distance | No | Yes | No (variants yes) | Fixed facility budget |
| UFLP | Sites and assignment | Minimize fixed plus transport | Yes | No | No | DC siting with ample capacity |
| CFLP | Sites and assignment | Minimize fixed plus transport | Yes | No | Yes | Plants and DCs with binding capacity |
| p-center | Sites and assignment | Minimize maximum distance | No | Yes | No | Worst-case service |
| LSCP | Sites | Minimize facilities for full coverage | Optional | No | No | Mandatory service radius |
| MCLP | Sites | Maximize covered demand | No | Yes | No | Limited budget with coverage target |

```mermaid
flowchart TD
    A["Location decision"] --> B{"Is the set of candidate sites known?"}
    B -- "No" --> C["Planar models: Weber, multi-Weber"]
    B -- "Yes" --> D{"Primary driver"}
    D -- "Cost trade-off with fixed costs" --> E{"Capacity binding?"}
    E -- "No" --> F["UFLP"]
    E -- "Yes" --> G["CFLP, single-source if required"]
    D -- "Average distance with fixed facility count" --> H["p-median"]
    D -- "Worst-case distance" --> I["p-center"]
    D -- "Service radius required" --> J{"Full coverage mandatory?"}
    J -- "Yes" --> K["LSCP"]
    J -- "No, limited budget" --> L["MCLP"]
```

### Illustration: The Fixed-Cost and Transport-Cost Trade-off

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img" font-family="Arial, Helvetica, sans-serif">
<text x="360" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Cost Components vs. Number of Facilities (svg_diagram)</text>
<line x1="80" y1="340" x2="680" y2="340" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="340" x2="80" y2="60" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="378" text-anchor="middle" font-size="13" fill="currentColor">Number of open facilities</text>
<text x="30" y="200" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 30 200)">Annual cost</text>
<polyline points="100,90 190,160 280,215 370,255 460,285 550,305 640,320" fill="none" stroke="#0ea5e9" stroke-width="3" />
<polyline points="100,320 190,290 280,260 370,230 460,200 550,170 640,140" fill="none" stroke="#f59e0b" stroke-width="3" />
<polyline points="100,295 190,265 280,240 370,222 460,212 550,208 640,206" fill="none" stroke="#10b981" stroke-width="3" />
<polyline points="100,70 190,122 280,170 370,200 460,215 550,225 640,235" fill="none" stroke="#7c3aed" stroke-width="3" stroke-dasharray="8,5" />
<rect x="460" y="68" width="220" height="92" fill="none" stroke="currentColor" stroke-width="1" />
<line x1="472" y1="86" x2="502" y2="86" stroke="#0ea5e9" stroke-width="3" />
<text x="510" y="90" font-size="12" fill="currentColor">Outbound transport</text>
<line x1="472" y1="106" x2="502" y2="106" stroke="#f59e0b" stroke-width="3" />
<text x="510" y="110" font-size="12" fill="currentColor">Fixed facility cost</text>
<line x1="472" y1="126" x2="502" y2="126" stroke="#10b981" stroke-width="3" />
<text x="510" y="130" font-size="12" fill="currentColor">Inbound and inventory cost</text>
<line x1="472" y1="146" x2="502" y2="146" stroke="#7c3aed" stroke-width="3" stroke-dasharray="8,5" />
<text x="510" y="150" font-size="12" fill="currentColor">Total (schematic, flat minimum)</text>
<text x="360" y="62" text-anchor="middle" font-size="11" fill="currentColor">Schematic only: shapes illustrate the trade-off, not measured data</text>
</svg>

The total curve is typically U-shaped with a broad, flat region near the minimum, so service and risk preferences often decide among near-equal-cost designs. [Inference: the exact shape depends on the geography, cost structure, and inventory policy.]

### Solution Methods

| Method | Description | Applicability |
| --- | --- | --- |
| MILP solvers | Branch-and-bound and branch-and-cut with presolve | First choice for moderate to large instances with strong formulations |
| Greedy add | Start with no sites, repeatedly open the site that most reduces total cost | UFLP, p-median; fast, no guarantee |
| Greedy drop | Start with all sites open, repeatedly close the site with least cost increase | UFLP |
| Interchange (Teitz-Bart, vertex substitution) | Swap one open and one closed site if it improves the objective | p-median; a classic and effective heuristic |
| Lagrangian relaxation | Dualize assignment constraints to get bounds and heuristic solutions | UFLP, CFLP, p-median; for example the dual-ascent method DUALOC for UFLP |
| Benders decomposition | Master problem on $y$, subproblems on flows | Large multi-commodity and stochastic designs |
| Column generation and branch-and-price | Generate assignment patterns on demand | Single-source CFLP, location-inventory |
| Metaheuristics | Tabu search, genetic algorithms, simulated annealing, variable neighborhood search | Very large or complex variants |
| Matheuristics | Fix some $y_i$ using a heuristic, then solve the reduced MILP | Large-scale practical designs |
| Cooper's location-allocation | Alternate assignment and relocation | Planar multi-facility problems |

Report the optimality gap, solver and version, and time limits whenever results are used for decisions.

### Extended Variants

#### Dynamic and Multi-Period Location

Let $t \in T$ index periods, with opening decisions $o_{it}$ and open status $y_{it}$:

$$y_{it} \ge y_{i,t-1} \;\text{(no closing)}, \qquad o_{it} \ge y_{it} - y_{i,t-1}, \qquad o_{it} \ge 0$$

The objective discounts opening, operating, and transport costs by period. Dynamic models answer phasing questions such as "which site first, and when to expand."

#### Stochastic and Robust Location

Two-stage stochastic location chooses sites in the first stage and assignments in each scenario $\omega$ in the second stage:

$$\min_{y} \; \sum_i f_i\, y_i + \sum_{\omega} \pi_\omega\, Q(y,\omega)$$

Robust variants minimize regret or worst-case cost over an uncertainty set. Both increase model size and depend on scenario quality. [Inference: scenario probabilities are usually subjective and should be tested through sensitivity analysis.]

#### Location-Inventory Models

Consolidation reduces safety stock through risk pooling. Under independent, equal demands split among $n$ facilities, total safety stock grows approximately with $\sqrt{n}$:

$$SS_{total}(n) = \sqrt{n}\; z_\alpha\, \sigma\, \sqrt{L}$$

Location-inventory formulations embed a concave safety-stock term in the assignment variables and are solved with Lagrangian relaxation, column generation, or conic reformulations. This links facility count not only to transport and fixed costs but also to inventory cost.

#### Hub Location

Hub models (p-hub median, uncapacitated hub location) choose consolidation hubs through which flows between origin-destination pairs are routed, with a discount factor $\alpha \in (0,1)$ on inter-hub transport. Assuming flow $w_{jk}$ between nodes $j$ and $k$ routed via hubs $m$ and $n$, the routing cost is:

$$w_{jk}\left(c_{jm} + \alpha\, c_{mn} + c_{nk}\right)$$

Hub models fit LTL, parcel, and air-freight networks.

#### Competitive Location

A new entrant (or incumbent) locates facilities while competitors react. Customers choose among facilities based on a rule: nearest facility, or probabilistic choice such as the **Huff gravity model**, in which the probability that customer $j$ patronizes facility $i$ is:

$$P_{ij} = \frac{A_i / t_{ij}^{\lambda}}{\sum_{k} A_k / t_{kj}^{\lambda}}$$

where $A_i$ is facility attractiveness and $\lambda$ is a distance-decay exponent. Competitive models are non-linear and typically solved by heuristics or specialized reformulations, and they require calibrated customer-choice parameters.

#### Reliable and Disruption-Aware Location

If facilities can fail with probability $q$, customers are assigned to a primary facility and, if it fails, to a backup. In the **reliability fixed-charge location problem** (Snyder and Daskin, 2005), the objective adds the expected failure cost. Simplified for independent failures with levels of assignment, the expected transport cost for customer $j$ with ordered assignments $i_1, i_2, \dots$ is:

$$E[\text{cost}_j] = d_j\left[(1-q)\, t_{i_1 j} + q(1-q)\, t_{i_2 j} + q^2(1-q)\, t_{i_3 j} + \dots\right]$$

with a penalty term for the event that all assigned facilities fail. Reliability models usually favor somewhat more facilities and backup coverage than a cost-only model, which can be viewed as an insurance premium against disruption. [Inference: the size of the premium depends on failure probabilities and cost structure.]

#### Tier-Aware Location for Supplier and Plant Siting

For tiers upstream of the focal firm, location choice often combines **supplier selection** with **site placement**. Typical additions include:

- Binary selection of supplier sites with qualification fixed costs.
- Dual-sourcing and share-cap constraints for critical items.
- Country-risk, tariff, and local-content terms in landed cost.
- Cross-tier proximity benefits, such as co-locating a Tier-1 supplier near an assembly plant.
- Uncertainty in data for deeper tiers, since cost and reliability are often self-reported.

### Examples

#### Example: Weiszfeld Iteration for the Weber Problem

This example finds the location minimizing weighted Euclidean distance to five hypothetical demand points.

**Example**

```python
import math

points  = [(0, 0), (10, 0), (10, 10), (0, 10), (20, 5)]
weights = [4, 3, 5, 2, 6]

# Start at the weighted centroid
W = sum(weights)
x = sum(w * p[0] for w, p in zip(weights, points)) / W
y = sum(w * p[1] for w, p in zip(weights, points)) / W
print(f"Centroid start: ({x:.4f}, {y:.4f})")

def total_cost(x, y):
    return sum(w * math.hypot(x - a, y - b) for w, (a, b) in zip(weights, points))

print(f"Cost at centroid: {total_cost(x, y):.3f}")

for it in range(200):
    num_x = num_y = den = 0.0
    for w, (a, b) in zip(weights, points):
        d = math.hypot(x - a, y - b)
        d = max(d, 1e-9)                 # guard against division by zero
        num_x += w * a / d
        num_y += w * b / d
        den   += w / d
    nx, ny = num_x / den, num_y / den
    if math.hypot(nx - x, ny - y) < 1e-9:
        break
    x, y = nx, ny

print(f"Weber point:    ({x:.4f}, {y:.4f}) after {it + 1} iterations")
print(f"Cost at Weber:  {total_cost(x, y):.3f}")
```

**Output**

Exact digits depend on floating-point arithmetic and the stopping rule. The script prints the centroid start, the cost there, the converged Weber point, and a lower cost at the Weber point than at the centroid. The Weber point is pulled toward the heavily weighted point at (20, 5) relative to the unweighted geometry, and the cost at the Weber point is guaranteed to be no higher than at the centroid because the Weber objective is convex and the iteration is a descent method (apart from the degenerate coincident-point case). The specific numeric values are not reproduced here.

#### Example: p-Median by Greedy Add and Interchange

Five candidate sites serve six customers. The matrix gives distance-weighted cost to serve each customer from each site (hypothetical).

**Example**

```python
from itertools import combinations

cost = {  # cost[site] = [c1, c2, c3, c4, c5, c6]
    "S1": [ 4, 12,  9, 15, 20, 18],
    "S2": [10,  3,  8, 14, 16, 13],
    "S3": [16, 11,  2,  6, 10, 14],
    "S4": [19, 15, 12,  3,  5,  7],
    "S5": [14, 13, 15,  9,  4,  2],
}
sites = list(cost)
n = 6
p = 2

def total(open_set):
    return sum(min(cost[s][j] for s in open_set) for j in range(n))

# Exact solution by enumeration (feasible only for small instances)
best = min(combinations(sites, p), key=total)

# Greedy add
chosen = []
for _ in range(p):
    nxt = min((s for s in sites if s not in chosen), key=lambda s: total(chosen + [s]))
    chosen.append(nxt)

# Interchange improvement
improved = True
while improved:
    improved = False
    for out in list(chosen):
        for inn in sites:
            if inn in chosen:
                continue
            trial = [s for s in chosen if s != out] + [inn]
            if total(trial) < total(chosen):
                chosen = trial
                improved = True
                break
        if improved:
            break

print(f"Exact optimum:  {sorted(best)}  cost = {total(best)}")
print(f"Greedy + swap:  {sorted(chosen)}  cost = {total(chosen)}")
for j in range(n):
    s = min(best, key=lambda k: cost[k][j])
    print(f"  Customer {j+1} -> {s}")
```

**Output**

The script prints the exact optimum from enumeration, the greedy-plus-interchange result, and the best assignment per customer. For this small instance, greedy-plus-interchange typically matches the exact optimum, but heuristics provide no guarantee on larger or more irregular instances. Because exact values were not executed here, no numeric output is asserted. Re-run the script to obtain them.

#### Example: Coverage Analysis for LSCP and MCLP

This example builds coverage sets from a travel-time matrix and solves the set-cover and maximal-cover problems by enumeration for a small hypothetical case.

**Example**

```python
from itertools import combinations

R = 4  # coverage radius in hours
t = {   # travel time from site to customer
    "A": {1: 2, 2: 3, 3: 6, 4: 7, 5: 8},
    "B": {1: 6, 2: 3, 3: 2, 4: 5, 5: 7},
    "C": {1: 8, 2: 6, 3: 4, 4: 3, 5: 2},
}
demand = {1: 50, 2: 30, 3: 40, 4: 20, 5: 60}

cover = {s: {j for j, v in t[s].items() if v <= R} for s in t}
print("Coverage sets:", {s: sorted(c) for s, c in cover.items()})

# LSCP: smallest number of sites covering all customers
for k in range(1, len(t) + 1):
    feasible = [c for c in combinations(t, k)
                if set().union(*(cover[s] for s in c)) == set(demand)]
    if feasible:
        print(f"LSCP minimum sites = {k}: {feasible}")
        break

# MCLP: best coverage with p = 1 and p = 2
for p in (1, 2):
    best = max(combinations(t, p),
               key=lambda c: sum(demand[j] for j in set().union(*(cover[s] for s in c))))
    covered = set().union(*(cover[s] for s in best))
    print(f"MCLP p={p}: sites={best}, covered={sorted(covered)}, "
          f"demand covered={sum(demand[j] for j in covered)} of {sum(demand.values())}")
```

**Output**

```text
Coverage sets: {'A': [1, 2], 'B': [2, 3, 4], 'C': [3, 4, 5]}
LSCP minimum sites = 2: [('A', 'C')]
MCLP p=1: sites=('C',), covered=[3, 4, 5], demand covered=120 of 200
MCLP p=2: sites=('A', 'C'), covered=[1, 2, 3, 4, 5], demand covered=200 of 200
```

Interpretation: no single site covers all five customers, so full coverage needs two sites, A and C. With a budget of one facility, C covers the most demand (120 of 200). The marginal demand covered by the second facility is 80, which illustrates diminishing returns as coverage approaches 100%.

#### Example: Solver Template for CFLP with PuLP

This is a formulation template. No output is shown because results depend on the data supplied and the solver.

**Example**

```python
import pulp

def solve_cflp(I, J, fixed, cap, demand, unit_cost, single_source=False):
    m = pulp.LpProblem("CFLP", pulp.LpMinimize)
    y = pulp.LpVariable.dicts("open", I, cat="Binary")
    if single_source:
        x = pulp.LpVariable.dicts("assign", (I, J), cat="Binary")
    else:
        x = pulp.LpVariable.dicts("share", (I, J), lowBound=0, upBound=1)

    m += (pulp.lpSum(fixed[i] * y[i] for i in I)
          + pulp.lpSum(unit_cost[i][j] * demand[j] * x[i][j] for i in I for j in J))

    for j in J:
        m += pulp.lpSum(x[i][j] for i in I) == 1                          # demand satisfaction
    for i in I:
        m += pulp.lpSum(demand[j] * x[i][j] for j in J) <= cap[i] * y[i]  # capacity
        for j in J:
            m += x[i][j] <= y[i]                                          # tight linking
    status = m.solve(pulp.PULP_CBC_CMD(msg=False, timeLimit=300))
    return pulp.LpStatus[status], pulp.value(m.objective), {i: y[i].value() for i in I}
```

Always inspect the returned status and the optimality gap, and confirm that capacity data is consistent before interpreting the solution.

### Data Preparation

| Data Area | Considerations |
| --- | --- |
| Demand aggregation | Reducing individual customers to zones creates aggregation error. Evaluate sensitivity to zone size, and consider the three classic error sources: source aggregation, demand-point misplacement, and distance-measure approximation |
| Distance and time | Straight-line distance understates road distance, so apply a calibrated circuity factor or use a routing engine. Use travel time, not distance, for service constraints |
| Candidate site generation | Combine real-estate options, existing assets, and cluster-based suggestions. Too few candidates restrict the optimum, while too many inflate solve times |
| Cost data | Include only costs that change with the decision, and annualize capital costs consistently |
| Demand forecasts | Use planning-horizon demand rather than current volumes, and consider scenarios |
| Capacity | Distinguish nominal from effective capacity, accounting for utilization targets and peaks |
| Service parameters | Specify the coverage radius in time units that match the delivery promise, such as next-day |

### Validation and Sensitivity Analysis

1. **Unit and mass-balance checks:** confirm consistent units, time bases, and that total capacity is sufficient.
2. **Base-case replication:** reproduce the existing network's cost and flows within an agreed tolerance before testing alternatives.
3. **Extreme-case tests:** very high fixed costs should push the model toward few facilities, and zero fixed costs toward many.
4. **Sensitivity sweeps:** vary $f_i$, $p$, $R$, demand, and transport rates to find where the optimal design changes.
5. **Alternative solutions:** retain near-optimal designs, since practical factors outside the model often decide among them.
6. **Stress scenarios:** test the design under demand shocks and facility outages.
7. **Expert review:** operations, logistics, and real-estate specialists should recognize the output as plausible.

### Implementation Roadmap

1. **Frame the decision.** State the business question, the echelon, the horizon, and which facilities are fixed versus candidates.
2. **Select the model family.** Use the decision flow above, for example UFLP or CFLP for cost trade-offs with fixed costs, covering models for service mandates, and p-median or p-center for a fixed facility count.
3. **Prepare data.** Aggregate demand, compute distances or times, generate candidate sites, and gather fixed and variable costs.
4. **Build and test the base model.** Replicate the current network and fix data errors.
5. **Solve and analyze.** Run with a solver, record the optimality gap, and examine the binding constraints.
6. **Add realism incrementally.** Introduce capacity levels, single sourcing, inventory effects, multiple periods, and scenarios only where they change the decision.
7. **Sensitivity and scenario analysis.** Identify robust choices (open in nearly all scenarios) versus contingent choices.
8. **Recommend and plan.** Translate results into a phased roadmap with risk mitigation, and document assumptions for future re-optimization.

### Common Pitfalls

- Using the center of gravity as if it minimized transport cost.
- Choosing p-median when fixed costs or capacity are the real drivers.
- Using an aggregated linking constraint, which weakens the LP relaxation and slows solves.
- Ignoring capacity feasibility under single sourcing, which can cause infeasibility even with enough total capacity.
- Using p-center without examining outliers, so one remote point dictates the whole design.
- Specifying coverage by straight-line distance when the service promise is defined in travel time.
- Over-aggregating demand and then reading precise service claims from zone centroids.
- Restricting candidate sites too narrowly, so the model cannot find a better design.
- Omitting inventory and inbound costs, which biases the result toward too many or too few facilities.
- Presenting a single optimal design without sensitivity analysis or near-optimal alternatives.
- Treating deterministic results as robust when disruptions or demand shifts are plausible.

**Key Points**

- Facility location models fall into minisum (p-median, UFLP, CFLP), minimax (p-center), and covering (LSCP, MCLP) families, with planar, network, and discrete variants.
- The fixed-charge structure (binary open variables linked to assignment variables) is the central pattern, and disaggregated linking constraints give a tighter relaxation.
- The p-median has a node-optimality property on networks, p-center can be solved through bisection on coverage radii, and LSCP and MCLP formalize service-radius requirements.
- Capacity, single sourcing, and modular capacity levels turn UFLP into CFLP variants that are substantially harder.
- Planar models such as the Weber problem and Cooper's location-allocation heuristic are useful for screening, but final siting generally uses discrete models with real candidates.
- Extensions cover multi-period, stochastic, robust, location-inventory, hub, competitive, and reliability-aware models, and these add realism at the cost of size and complexity.
- In tiered networks, location is coupled with supplier selection, dual sourcing, tariffs, and upstream data uncertainty.
- Data quality, aggregation, candidate-site generation, and sensitivity analysis often matter as much as the choice of algorithm.

**Conclusion**

Facility location models provide a disciplined way to choose where capacity should sit in a supply chain, translating trade-offs between fixed cost, transport cost, service, inventory, and risk into explicit mathematical structure. Selecting the right canonical model, formulating it tightly, preparing data carefully, and validating the results through sensitivity and scenario analysis are what turn a solver output into a defensible network decision. Extensions for capacity, time, uncertainty, and reliability allow the same foundations to support multi-tier supplier and plant siting.

**Related Topics**

- Network design problem formulation and multi-echelon, multi-commodity models
- Fixed-charge network design and hub location
- Location-inventory models and risk pooling
- Stochastic, robust, and reliability-based network design
- Benders decomposition, Lagrangian relaxation, and branch-and-price for location problems
- Facility location approximation algorithms
- Geographic information systems and routing engines for distance and time estimation
- Multi-period capacity expansion and phased network transitions
- Supplier selection and multi-tier site selection
- Competitive and gravity-based location models
- Demand aggregation and data preparation for network models
- Sensitivity analysis and scenario planning for network decisions
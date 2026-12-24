## Desirable Versus Undesirable Facilities


### Overview

Facility location models are classified by how the facility affects the people and assets around it. This classification determines the objective function, the direction of optimization, and the constraints that make the problem well posed.

- **Desirable (attractive) facilities** are sites that customers want to be near: warehouses, distribution centers, retail outlets, hospitals, fire stations, ambulance bases, and schools. The planner wants to **minimize** distance, travel time, or transport cost between facility and demand.
- **Undesirable (obnoxious) facilities** are sites that nearby populations want to be far from: landfills, incinerators, hazardous-waste treatment plants, wastewater plants, chemical storage, nuclear facilities, and some heavy-industry or cross-dock sites. The planner wants to **maximize** some measure of distance, or **minimize** exposure.
- **Semi-obnoxious (semi-desirable) facilities** are both useful and nuisance-generating: airports, power plants, container terminals, truck depots, and large logistics parks. They produce a service benefit that decays with distance and a nuisance that grows closer to the facility. Models must trade the two off.

The distinction is not merely a sign change on an objective. Maximizing a distance function is generally a harder, non-convex problem, and undesirable facilities introduce **equity**, **risk**, and **regulatory** concerns that desirable-facility models rarely face.

**Key Points**

- Desirable: minimize distance-based cost (Weber, p-median, p-center, covering).
- Undesirable: maximize distance-based separation (maxisum, maximin, anti-covering, risk minimization).
- Semi-obnoxious: combine attraction and repulsion in a single or multi-objective model.
- Undesirable-facility models are typically harder because the objective is a maximization of convex distance functions, a non-convex problem.
- Siting of undesirable facilities carries public-acceptance (NIMBY) and environmental-justice considerations that are often modeled as explicit constraints or objectives.

### Taxonomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" font-family="Arial, Helvetica, sans-serif">
<title>Classification of Facilities by Neighbor Attitude (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Classification of Facilities by Neighbor Attitude (svg_diagram)</text>
<line x1="60" y1="210" x2="660" y2="210" stroke="#444444" stroke-width="2" />
<text x="60" y="236" text-anchor="start" font-size="12" fill="#333333">Want nearby</text>
<text x="660" y="236" text-anchor="end" font-size="12" fill="#333333">Want far away</text>
<rect x="40" y="70" width="200" height="110" fill="#e8f1fb" stroke="#4a78b5" stroke-width="1.5" />
<text x="140" y="96" text-anchor="middle" font-size="14" font-weight="bold" fill="#1d3c66">Desirable</text>
<text x="140" y="120" text-anchor="middle" font-size="12" fill="#222222">Warehouses, retail, depots</text>
<text x="140" y="138" text-anchor="middle" font-size="12" fill="#222222">Hospitals, fire stations</text>
<text x="140" y="160" text-anchor="middle" font-size="12" fill="#1d3c66">Objective: minimize distance</text>
<rect x="260" y="70" width="200" height="110" fill="#fdf1e3" stroke="#c98a3a" stroke-width="1.5" />
<text x="360" y="96" text-anchor="middle" font-size="14" font-weight="bold" fill="#6b4410">Semi-obnoxious</text>
<text x="360" y="120" text-anchor="middle" font-size="12" fill="#222222">Airports, power plants</text>
<text x="360" y="138" text-anchor="middle" font-size="12" fill="#222222">Container terminals</text>
<text x="360" y="160" text-anchor="middle" font-size="12" fill="#6b4410">Objective: trade off both</text>
<rect x="480" y="70" width="200" height="110" fill="#f6e9f6" stroke="#9a4f9a" stroke-width="1.5" />
<text x="580" y="96" text-anchor="middle" font-size="14" font-weight="bold" fill="#5a1f5a">Undesirable</text>
<text x="580" y="120" text-anchor="middle" font-size="12" fill="#222222">Landfills, incinerators</text>
<text x="580" y="138" text-anchor="middle" font-size="12" fill="#222222">Hazmat storage, waste plants</text>
<text x="580" y="160" text-anchor="middle" font-size="12" fill="#5a1f5a">Objective: maximize separation</text>
<text x="360" y="290" text-anchor="middle" font-size="13" fill="#333333">Typical model families</text>
<text x="140" y="318" text-anchor="middle" font-size="12" fill="#222222">p-median, p-center</text>
<text x="140" y="336" text-anchor="middle" font-size="12" fill="#222222">Set covering, MCLP</text>
<text x="360" y="318" text-anchor="middle" font-size="12" fill="#222222">Weighted attraction-repulsion</text>
<text x="360" y="336" text-anchor="middle" font-size="12" fill="#222222">Multi-objective, bi-criteria</text>
<text x="580" y="318" text-anchor="middle" font-size="12" fill="#222222">Maxisum, maximin</text>
<text x="580" y="336" text-anchor="middle" font-size="12" fill="#222222">Anti-covering, risk models</text>
<text x="360" y="395" text-anchor="middle" font-size="12" fill="#555555">Spectrum from attractive to obnoxious</text>
</svg>

### Desirable Facilities

#### Definition and Objectives

For desirable facilities the planner seeks proximity. Customers benefit from short access, so the objective penalizes distance. Three families dominate:

- **Minisum (median) objectives** minimize total demand-weighted distance, a proxy for aggregate transport cost.
- **Minimax (center) objectives** minimize the worst-case distance, appropriate for emergency services where the farthest customer matters.
- **Covering objectives** require or maximize the demand lying within a coverage radius $R$.

#### Canonical Formulations

**Weber (continuous minisum).** For demand points $P_i$ with weights $w_i$:

$$\min_{X} \; \sum_{i=1}^{n} w_i \lVert X - P_i \rVert$$

The objective is convex, so any local minimum is global, and the Weiszfeld iteration is a standard solution method.

**p-Median (discrete minisum).** With candidate sites $j \in J$, customers $i \in I$, demand $h_i$, and distance $d_{ij}$:

$$\min \sum_{i \in I}\sum_{j \in J} h_i d_{ij} x_{ij}$$

subject to

$$\sum_{j} x_{ij} = 1 \;\; \forall i, \qquad x_{ij} \le y_j \;\; \forall i,j, \qquad \sum_{j} y_j = p, \qquad y_j \in \{0,1\}, \; x_{ij} \ge 0$$

**p-Center (discrete minimax).** Introduce $z$ for the maximum distance:

$$\min z \quad \text{s.t.} \quad z \ge \sum_{j} d_{ij} x_{ij} \;\; \forall i, \quad \text{(assignment constraints as above)}$$

**Maximal Covering Location Problem (MCLP).** With coverage radius $R$, let $N_i = \{j : d_{ij} \le R\}$ and $z_i = 1$ if customer $i$ is covered:

$$\max \sum_{i} h_i z_i \quad \text{s.t.} \quad z_i \le \sum_{j \in N_i} y_j \;\; \forall i, \quad \sum_j y_j = p, \quad y_j, z_i \in \{0,1\}$$

**Example: Desirable Facility Siting by p-Median**

Three customers sit on a line at positions $0$, $4$, and $10$ with demands $5$, $3$, and $2$. Candidate sites coincide with the customers. Place $p = 1$ facility.

| Site | Distance cost $\sum_i h_i d_{ij}$ |
| --- | --- |
| 0 | $5\cdot 0 + 3\cdot 4 + 2\cdot 10 = 32$ |
| 4 | $5\cdot 4 + 3\cdot 0 + 2\cdot 6 = 32$ |
| 10 | $5\cdot 10 + 3\cdot 6 + 2\cdot 0 = 68$ |

**Output**

Sites $0$ and $4$ tie at cost $32$ (the weighted median interval is $[0,4]$, since the weight at $0$ is exactly half of the total of $10$). Site $10$ is clearly inferior because it is far from the heavy demand.

### Undesirable Facilities

#### Definition and Rationale

An undesirable (obnoxious) facility imposes a nuisance, health risk, or property-value loss on its neighbors. Because the harm typically decreases with distance, the planner seeks to push the facility away from populated areas, subject to practical constraints such as site availability, transport access, and a bound on how far from the generating sources the facility may be placed. Without such bounds a pure "maximize distance" model would push the site to infinity.

#### Typical Objectives

- **Maxisum:** maximize total demand-weighted distance, $\max \sum_i w_i \lVert X - P_i \rVert$.
- **Maximin:** maximize the distance to the *nearest* affected population, $\max_X \min_i \lVert X - P_i \rVert$. This is the classic "largest empty circle" problem and protects the most exposed community.
- **Anti-covering:** require that no more than a limited amount of population lies within a danger radius $R$ of the facility.
- **Risk or exposure minimization:** minimize expected population exposed, using a risk function that decays with distance.
- **Equity objectives:** minimize the difference in exposure across communities, or the maximum exposure of any single community.

#### Formulations

**Maximin (continuous, bounded region $\mathcal{S}$).**

$$\max_{X \in \mathcal{S}} \; \min_{i} \lVert X - P_i \rVert$$

This problem is typically solved over a bounded feasible region using the Voronoi diagram of the demand points. In the plane, an optimal solution lies at a Voronoi vertex, an intersection of a Voronoi edge with the region boundary, or a vertex of the region. The objective is not concave, so local search can become trapped.

**Maxisum (continuous).** The objective is a sum of convex functions being *maximized*, so the optimum (when the feasible region is a bounded polytope) lies at an extreme point of the region. Because the problem is non-convex, multiple local optima can exist. [Inference] Without a bounded region the problem is unbounded, so the region definition drives the answer more than the demand geometry does.

**Discrete maximin with $p$ facilities.** Let $z$ be the minimum distance from any customer to its nearest *open* facility:

$$\max z \quad \text{s.t.} \quad z \le d_{ij} + M(1 - y_j) \;\; \forall i, \forall j \in J, \quad \sum_j y_j = p, \quad y_j \in \{0,1\}$$

Here $M$ is a sufficiently large constant (for example, $\max_{i,j} d_{ij}$). The constraint only binds for open facilities, so $z$ cannot exceed the distance from any customer to any open site.

**Anti-covering (maximum independent set style).** If two candidate sites $j, k$ are within a minimum separation distance $S$ of each other, at most one may be opened:

$$y_j + y_k \le 1 \quad \forall \, (j,k) : d_{jk} < S$$

This is used for facilities that must not cluster, such as hazardous-material depots or competing hubs.

**Example: Discrete Maximin Site Selection**

Three population centers are located at positions $0$, $6$, and $10$ on a line. Choose one site from candidates at positions $2$, $8$, and $14$ to maximize the distance to the nearest population center.

| Candidate | Distances to $(0, 6, 10)$ | Nearest-population distance |
| --- | --- | --- |
| 2 | $2, 4, 8$ | $2$ |
| 8 | $8, 2, 2$ | $2$ |
| 14 | $14, 8, 4$ | $4$ |

**Output**

Candidate $14$ is the maximin choice, with a minimum separation of $4$. It is also the most remote option and may carry the highest haul cost, which illustrates the central tension in undesirable-facility siting.

### Semi-Obnoxious Facilities

#### Definition

Semi-obnoxious facilities deliver essential service yet generate negative externalities such as noise, emissions, congestion, or visual impact. Placing them too close harms neighbors, and placing them too far raises transport costs, travel times, and economic dependence on the facility.

#### Attraction-Repulsion Model

A common continuous formulation assigns each demand point $i$ a signed weight, positive when the point is attracted and negative when it is repelled. For a facility at $X$:

$$\min_{X} \; \sum_{i \in A} a_i \lVert X - P_i \rVert \; - \; \sum_{k \in R} r_k \, g\big(\lVert X - P_k \rVert\big)$$

where $A$ is the attracting set, $R$ is the repelling set, $a_i > 0$ and $r_k > 0$ are weights, and $g(\cdot)$ is an increasing function of distance, possibly saturating beyond an impact radius. Because of the negative term, the overall objective is generally non-convex.

#### Bi-Objective Formulation

A frequently used alternative treats cost and nuisance as separate objectives:

$$\min \big( f_1(X), \; f_2(X) \big), \quad f_1(X) = \sum_i w_i \lVert X - P_i \rVert, \quad f_2(X) = -\min_k \lVert X - P_k \rVert$$

The solution is a Pareto frontier rather than a single optimum. Methods include weighted-sum scalarization, the $\varepsilon$-constraint method (minimize cost subject to a minimum buffer distance), and goal programming.

**Example: Epsilon-Constraint on a Line**

A facility serving demand at position $0$ (weight $10$) must stay at least $d_{\min}$ from a residential area at position $8$. The position $x$ is in $[0, 8]$ and transport cost is $10x$.

| $d_{\min}$ | Feasible $x$ | Optimal $x$ | Transport cost |
| --- | --- | --- | --- |
| 0 | $[0, 8]$ | 0 | 0 |
| 3 | $[0, 5]$ | 0 | 0 |
| 8 | $\{0\}$ | 0 | 0 |

In this degenerate case the constraint never binds against the transport objective because both pull the facility toward $x=0$. A more interesting setup places the demand point and the residential area on the same side of the candidate region, for instance demand at position $8$ and residence at position $0$ with $x \in [0,8]$. Then transport cost is $10(8-x)$, and the constraint $x \ge d_{\min}$ forces a cost of $10(8 - d_{\min})$ for $d_{\min} \le 8$. The cost-versus-buffer curve is the Pareto frontier.

### Environmental Justice, Equity, and Risk

Undesirable-facility siting is a distributive-justice problem as much as an optimization problem. A model that minimizes total exposure can still concentrate harm on a small, often disadvantaged, community. Common equity measures include:

| Measure | Idea |
| --- | --- |
| Maximin exposure protection | Maximize the protection of the worst-off community |
| Minimax exposure | Minimize the largest exposure borne by any community |
| Variance or Gini of exposure | Reduce disparity across communities |
| Per-capita risk cap | Constrain each community's exposure below a threshold |

**Key Points**

- Efficiency (total exposure) and equity (distribution of exposure) can conflict; models often expose the trade-off explicitly via multi-objective formulations.
- Regulatory buffers (minimum setback distances) are typically encoded as hard constraints, and statutory limits vary by jurisdiction and facility type.
- Transport of hazardous materials introduces **route risk**, which is distinct from facility-site risk and is often modeled as a separate routing sub-problem.

#### Location-Routing for Hazardous Materials

For hazardous-material logistics, the location decision for the treatment or disposal facility interacts with the routes from generators to the facility. Risk of a route segment is commonly approximated as

$$\text{Risk}(e) = p_e \cdot \text{Pop}_e,$$

where $p_e$ is the incident probability on edge $e$ and $\text{Pop}_e$ is the population exposed along it. The location-routing model minimizes a weighted combination of facility cost, route cost, and route/site risk. Parameter values depend heavily on data sources and assumptions, so sensitivity analysis is prudent.

### Comparison

| Criterion | Desirable | Undesirable | Semi-obnoxious |
| --- | --- | --- | --- |
| Neighbor attitude | Wants proximity | Wants separation | Mixed |
| Objective direction | Minimize distance/cost | Maximize distance / minimize exposure | Trade off both |
| Typical models | Weber, p-median, p-center, MCLP | Maxisum, maximin, anti-covering | Attraction-repulsion, bi-objective |
| Convexity | Often convex (Weber) | Non-convex (maximizing convex terms) | Non-convex |
| Optimum location | Interior, near demand | Boundary or extreme point of feasible region | Intermediate |
| Need for bounded region | No | Yes (otherwise unbounded) | Often |
| Equity concerns | Access equity | Burden equity, siting justice | Both |
| Typical examples | DCs, retail, hospitals | Landfills, incinerators | Airports, power plants, depots |

### Solution Approaches for Undesirable Models

| Approach | Description | Notes |
| --- | --- | --- |
| Geometric methods | Use Voronoi diagrams and boundary enumeration for planar maximin | Exact for planar bounded cases |
| Big-M MILP | Linearize maximin with big-$M$ constraints | Weak LP relaxations if $M$ is loose |
| Branch-and-bound (interval or "big square small square") | Global optimization for non-convex planar objectives | Guarantees global optimality at higher cost |
| Heuristics and local search | Multi-start descent, simulated annealing, genetic algorithms | Practical for large instances; no optimality guarantee |
| Multi-objective methods | Weighted sum, $\varepsilon$-constraint, evolutionary Pareto search | Produce trade-off sets |
| GIS-based screening | Exclude infeasible zones (water, protected land), then optimize on the remainder | Common in practice for siting studies |

```python
import numpy as np

# Discrete maximin: choose p sites that maximize the minimum
# customer-to-open-site distance (brute force for small instances).
from itertools import combinations

pop = np.array([0.0, 6.0, 10.0])          # population centers on a line
cand = np.array([2.0, 8.0, 14.0])         # candidate sites
p = 1

def min_sep(sites):
    return min(abs(c - s) for c in pop for s in sites)

best = max(combinations(range(len(cand)), p),
           key=lambda idx: min_sep(cand[list(idx)]))
sites = cand[list(best)]
print(f"Chosen sites: {sites.tolist()}  min separation: {min_sep(sites)}")
```

Expected printed output (hand-verified against the example above):



```
Chosen sites: [14.0]  min separation: 4.0
```

### Selecting a Model Class

```mermaid
flowchart TD
    A["Characterize facility externalities"] --> B{"Do neighbors want proximity<br/>or separation?"}
    B -- "Proximity" --> C["Desirable<br/>(p-median, p-center, MCLP)"]
    B -- "Separation" --> D{"Is the facility still<br/>economically necessary nearby?"}
    B -- "Mixed" --> E["Semi-obnoxious<br/>(attraction-repulsion, bi-objective)"]
    D -- "Yes" --> E
    D -- "No" --> F["Undesirable<br/>(maximin, maxisum, anti-covering)"]
    F --> G{"Is equity or risk<br/>a primary concern?"}
    E --> G
    G -- "Yes" --> H["Add equity measures,<br/>risk objectives, or caps"]
    G -- "No" --> I["Single-objective model<br/>with buffer constraints"]
    C --> J["Validate with sensitivity analysis"]
    H --> J
    I --> J
```

**Practical heuristics:**

- Always bound the feasible region for undesirable facilities. Without bounds, the optimum is not well defined.
- Treat setback distances and zoning rules as hard constraints, and optimize cost or exposure within them.
- Use a bi-objective view when stakeholders disagree about the cost-versus-nuisance trade-off, and present the Pareto frontier rather than a single answer.
- For hazardous materials, model site risk and transport-route risk together, because minimizing one can inflate the other.
- Test the stability of the chosen site against perturbations in population data and risk parameters.

### Common Pitfalls

- **Flipping the sign naively:** converting a minimization into a maximization of distance without bounding the region yields an unbounded or trivial solution.
- **Assuming convexity:** local solvers can return non-global solutions for maxisum and attraction-repulsion objectives.
- **Ignoring the transport side of undesirable facilities:** pushing a site far away reduces local exposure but increases haul distance, cost, emissions, and route risk.
- **Using only total exposure:** efficient solutions may concentrate burden on a small community. Add equity measures where fairness matters.
- **Mislabeling facilities:** the same facility type can be desirable to some stakeholders and undesirable to others, such as a distribution center that provides jobs but generates truck traffic. Classification depends on the stakeholder perspective modeled.
- **Treating risk decay as universal:** the functional form and range of distance-decay in exposure vary by hazard type and are often uncertain. [Inference] Sensitivity analysis on the decay function is advisable before relying on a single model.

Behavior of solution methods and the quality of results vary with instance structure, solver, and parameter choices, so validate on representative data.

**Conclusion**

Desirable, undesirable, and semi-obnoxious facilities require different objective directions, different geometric structure, and different attention to equity and risk. Desirable facilities lead to well-understood minimization models such as the Weber problem, p-median, and covering. Undesirable facilities lead to harder non-convex maximization models that depend on a bounded region, typically combined with risk and equity considerations. Semi-obnoxious facilities sit between these and are most naturally treated as multi-objective problems. The right model class follows from who bears the externalities and how the planner values proximity against separation.

**Related Topics**

- Maximin and maxisum location on networks and in the plane
- Voronoi diagrams and the largest empty circle problem
- Attraction-repulsion and multi-objective location models
- Anti-covering and p-dispersion problems
- Hazardous-materials location-routing
- Environmental justice and equity measures in facility siting
- NIMBY effects and stakeholder analysis in siting decisions
- Global optimization methods for non-convex location problems
- GIS-based suitability analysis for facility siting
- Risk functions and distance-decay modeling
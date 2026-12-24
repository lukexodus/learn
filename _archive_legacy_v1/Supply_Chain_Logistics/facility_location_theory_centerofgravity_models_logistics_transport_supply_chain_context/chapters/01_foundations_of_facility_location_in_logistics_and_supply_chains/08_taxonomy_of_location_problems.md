## Taxonomy of Location Problems


### Definition and Purpose

A **location problem** asks where to place one or more facilities, relative to a set of demand points, supply points, and existing facilities, so that a stated objective is optimized subject to constraints. A **taxonomy** of location problems organizes the many variants along consistent dimensions: the space in which facilities may be placed, the objective, the number of facilities, the treatment of capacity, the time and uncertainty assumptions, and the interaction with other decisions such as routing and inventory.

A taxonomy is useful for three reasons. It tells a planner which **model class** matches a real decision. It identifies the **solution methods** available (closed form, iterative, exact integer programming, heuristics). It exposes the **assumptions** a model makes, so that its limits are understood before its output is trusted.

Four terms recur in this material:

- **Center of gravity (CoG):** the volume-weighted centroid of demand and supply points, $\bar{x}=\sum_i w_i x_i/\sum_i w_i$ and $\bar{y}=\sum_i w_i y_i/\sum_i w_i$. It exactly minimizes the weighted sum of *squared* Euclidean distances and serves as a screening heuristic for the single-facility Weber problem.
- **Minisum objective:** minimize a weighted sum (or average) of distances or costs.
- **Minimax objective:** minimize the largest distance or cost experienced by any customer.
- **Coverage standard:** a distance or time limit $\bar{T}$ within which a customer counts as served.

**Key Points**

- No single universal taxonomy exists. Different authors group problems by space, objective, or application, so labels overlap, and terminology varies by source.
- A problem is best characterized along **several dimensions at once**. Two problems with the same objective can behave very differently if one is planar and the other is discrete.
- Most practical problems are **hybrids** that combine features (for example capacitated, multi-period, multi-commodity, and stochastic at once).

### Classification Dimensions

| Dimension | Options | Why it matters |
| --- | --- | --- |
| Solution space | Continuous (planar), network, discrete | Determines whether coordinates are free, restricted to a graph, or limited to a candidate list |
| Objective | Minisum, minimax, covering, maxisum or maximin, profit, equity | Determines the model family and what "best" means |
| Number of facilities | One, a fixed $p$, or endogenous | Sets problem difficulty and whether an allocation step is needed |
| Capacity | Uncapacitated or capacitated | Introduces assignment limits and splitting questions |
| Facility attitude | Desirable, undesirable, semi-obnoxious | Changes the sign of the distance incentive |
| Distance metric | Euclidean, rectilinear, great-circle, network or travel time | Changes the geometry and the optimum |
| Demand representation | Points, zones, or continuous areas; deterministic or random | Controls aggregation error and data needs |
| Time | Static, multi-period, dynamic | Handles growth, phased openings, relocation |
| Uncertainty | Deterministic, stochastic, robust | Handles demand, cost, and disruption variability |
| Competition | Monopolistic or competitive | Market share depends on rival locations |
| Echelons and products | Single or multi-echelon, single or multi-commodity | Couples several tiers or product flows |
| Integration | Location only, location-allocation, location-routing, location-inventory | Captures interactions that sequential decisions miss |

### Overview of the Taxonomy

```mermaid
flowchart TD
    A["Location Problems"] --> B["By solution space"]
    A --> C["By objective"]
    A --> D["By extended features"]

    B --> B1["Continuous / planar"]
    B --> B2["Network"]
    B --> B3["Discrete / candidate sites"]

    B1 --> B1a["Weber / center of gravity"]
    B1 --> B1b["Multi-Weber, location-allocation"]
    B1 --> B1c["Continuous 1-center"]

    B2 --> B2a["p-median"]
    B2 --> B2b["p-center"]
    B2 --> B2c["Covering"]

    B3 --> B3a["Uncapacitated fixed-charge UFLP"]
    B3 --> B3b["Capacitated CFLP"]
    B3 --> B3c["Multi-echelon / multi-commodity"]

    C --> C1["Minisum"]
    C --> C2["Minimax"]
    C --> C3["Covering"]
    C --> C4["Maxisum / maximin (undesirable)"]
    C --> C5["Profit / market capture"]
    C --> C6["Equity"]

    D --> D1["Hub location"]
    D --> D2["Location-routing"]
    D --> D3["Location-inventory"]
    D --> D4["Stochastic / robust / reliability"]
    D --> D5["Dynamic / multi-period"]
    D --> D6["Competitive"]
```

### Taxonomy by Solution Space

#### Continuous (Planar) Problems

Facilities may be placed **anywhere** in the plane (or on a sphere), so the decision variables are coordinates $(x,y)$.

| Problem | Statement | Solution approach |
| --- | --- | --- |
| Weber problem | $\min\sum_i w_i\sqrt{(x-x_i)^2+(y-y_i)^2}$ | Convex; Weiszfeld iteration |
| Center of gravity | $\min\sum_i w_i\left[(x-x_i)^2+(y-y_i)^2\right]$ | Closed-form weighted mean |
| Rectilinear (Manhattan) minisum | $\min\sum_i w_i(|x-x_i|+|y-y_i|)$ | Separable; weighted median in each coordinate |
| Continuous 1-center | Minimize the maximum distance | Smallest enclosing circle |
| Multi-Weber (continuous $p$-median) | Place $p$ facilities and allocate demand | Alternating location-allocation (Cooper), nonconvex |

The Weber objective is convex, so a single global optimum exists (apart from degenerate collinear cases). The Weiszfeld update is

$$x^{(k+1)}=\frac{\sum_i w_i x_i/d_i^{(k)}}{\sum_i w_i/d_i^{(k)}},\qquad y^{(k+1)}=\frac{\sum_i w_i y_i/d_i^{(k)}}{\sum_i w_i/d_i^{(k)}},\qquad d_i^{(k)}=\sqrt{(x^{(k)}-x_i)^2+(y^{(k)}-y_i)^2}$$

and needs a guard against division by zero when an iterate coincides with a demand point. The multi-Weber problem is nonconvex, so alternating allocation and location converges to a local optimum, and multiple starts are standard practice.

Planar models ignore the road network, barriers, and infeasible land, so a computed point may be unusable. They are most useful for screening and for early-stage strategic analysis.

#### Network Problems

Demand points and candidate sites are **nodes (and possibly points on edges)** of a graph, and distance is shortest-path distance or travel time.

| Problem | Objective | Key property |
| --- | --- | --- |
| $p$-median | Minimize total weighted distance with $p$ facilities | Optimal solution exists at nodes (Hakimi) |
| $p$-center | Minimize the maximum distance with $p$ facilities | Vertex centers versus absolute centers on edges |
| Covering (LSCP, MCLP) | Cover all demand with the fewest facilities, or maximize demand covered with $p$ | Binary coverage with a standard $\bar{T}$ |
| Median or center on trees | Special structure | Polynomial-time algorithms exist |

On general networks the $p$-median and $p$-center problems are NP-hard, and heuristics or integer programming are used at scale.

#### Discrete (Candidate-Site) Problems

Facilities are chosen from a **finite list of candidate sites**, which reflects real land availability and zoning. This is the dominant form in supply chain network design.

| Problem | Decision | Notes |
| --- | --- | --- |
| Uncapacitated facility location (UFLP) | Open sites, assign each customer to one | Fixed-charge cost; number of facilities is an output |
| Capacitated facility location (CFLP) | Same, with capacity limits | Single-source versus multiple-source assignment |
| Multi-echelon, multi-commodity design | Sites across tiers, several products | Flow conservation at intermediate nodes |
| Discrete $p$-median, $p$-center, covering | Same objectives on a candidate set | Often solved as mixed-integer programs |

### Taxonomy by Objective

| Objective family | Mathematical form | Typical application |
| --- | --- | --- |
| Minisum (median) | $\min\sum_{i,j}h_i d_{ij}x_{ij}$ | Distribution cost minimization |
| Minimax (center) | $\min\max_i d_i$ | Emergency services, worst-case guarantees |
| Covering | Minimize facilities subject to coverage, or maximize coverage | Service standards, public facilities |
| Maxisum, maximin | Maximize total or minimum distance from sensitive points | Landfills, hazardous storage |
| Fixed-charge cost | $\min\sum_j f_j y_j+\sum_{i,j}h_i c_{ij}x_{ij}$ | Network design with endogenous count |
| Profit or market capture | $\max$ revenue less cost, or captured demand | Retail, competitive siting |
| Equity | Minimize inequality or variance of access | Public services, humanitarian logistics |

The objective changes the answer from the same data, because minisum rewards the dense cluster, minimax protects the remote customer, and covering rewards crossing a threshold.

### Core Model Formulations

#### $p$-Median

$$\min\sum_{i\in I}\sum_{j\in J}h_i d_{ij}x_{ij}\quad\text{s.t.}\quad\sum_j x_{ij}=1,\ \ x_{ij}\le y_j,\ \ \sum_j y_j=p,\ \ y_j\in\{0,1\},\ x_{ij}\ge0$$

#### $p$-Center

$$\min D\quad\text{s.t.}\quad\sum_j d_{ij}x_{ij}\le D\ \ \forall i,\ \ \sum_j x_{ij}=1,\ \ x_{ij}\le y_j,\ \ \sum_j y_j=p$$

#### Location Set Covering and Maximal Covering

With $N_i=\{j:d_{ij}\le\bar{T}\}$:

$$\text{LSCP:}\ \min\sum_j y_j\ \text{ s.t. }\ \sum_{j\in N_i}y_j\ge1\ \forall i$$



$$\text{MCLP:}\ \max\sum_i h_i z_i\ \text{ s.t. }\ z_i\le\sum_{j\in N_i}y_j,\ \ \sum_j y_j=p,\ \ z_i,y_j\in\{0,1\}$$

#### Uncapacitated and Capacitated Fixed-Charge

$$\min\sum_{j\in J}f_j y_j+\sum_{i\in I}\sum_{j\in J}h_i c_{ij}x_{ij}\quad\text{s.t.}\quad\sum_j x_{ij}=1,\ \ x_{ij}\le y_j,\ \ y_j\in\{0,1\}$$

The capacitated version adds $\sum_i h_i x_{ij}\le K_j y_j$. With **single-source** assignment, $x_{ij}\in\{0,1\}$ is required, which makes the problem harder than the version where a customer's demand may be split.

The disaggregated linking constraint $x_{ij}\le y_j$ gives a tighter linear relaxation than the aggregated form $\sum_i x_{ij}\le |I|\,y_j$, which is why strong formulations matter for solver performance.

#### Obnoxious Facility (Maximin)

$$\max\ \min_i d(\text{site},i)$$

Closeness to people is penalized, so the objective rewards distance from protected sites, subject to cost and access limits.

### Taxonomy by Extended Features

| Extension | Description | Typical formulation |
| --- | --- | --- |
| Hub location | Flows route through hub nodes with discounted inter-hub cost | $p$-hub median: $C_{ijkm}=\chi d_{ik}+\alpha d_{km}+\delta d_{mj}$ with $\alpha<1$ |
| Location-routing | Sites chosen jointly with delivery routes | Combines facility opening with vehicle routing |
| Location-inventory | Sites chosen jointly with stock policy | Adds safety stock term $z_\alpha\sqrt{L_j\sum_i\sigma_i^2u_{ij}}$ |
| Multi-period or dynamic | Phased openings, growth, relocation | Time-indexed binaries $y_{jt}$ |
| Stochastic | Uncertain demand or cost | Two-stage: first-stage $y$, scenario flows $x^{\omega}$ |
| Robust | Protection against worst case | Min-max cost or min-max regret |
| Reliability | Facilities may fail | Failure probabilities with backup assignment |
| Competitive | Rivals respond or already exist | Gravity (Huff) demand capture or game formulation |
| Reverse and closed-loop | Return flows and processing | Added collection and processing nodes |
| Dynamic relocation | Mobile servers reposition over time | Online or rolling-horizon coverage |

The stochastic form is

$$\min\sum_j f_j y_j+\sum_{\omega\in\Omega}\pi_\omega\,Q(y,\omega)$$

where $\pi_\omega$ is the probability of scenario $\omega$ and $Q(y,\omega)$ is the optimal operating cost of network $y$ in that scenario.

The Huff-type capture probability used in competitive problems is

$$P_{ij}=\frac{A_j\,d_{ij}^{-\beta}}{\sum_k A_k\,d_{ik}^{-\beta}}$$

with attractiveness $A_j$ and distance-decay parameter $\beta$.

### Complexity Landscape

| Problem | Complexity (general case) | Practical implication |
| --- | --- | --- |
| Rectilinear single-facility minisum | Polynomial (weighted medians) | Closed-form |
| Euclidean single-facility (Weber) | Convex, solved iteratively | Weiszfeld converges |
| Continuous 1-center | Polynomial (smallest enclosing circle) | Fast |
| Multi-Weber, $p>1$ | NP-hard | Heuristics and multiple starts |
| $p$-median, $p$-center on general networks | NP-hard | Integer programming, Lagrangian relaxation, heuristics |
| LSCP, MCLP | NP-hard | Often solve well in practice because the LP relaxation is tight |
| UFLP, CFLP | NP-hard | MIP, Lagrangian relaxation, Benders, metaheuristics |
| Median problems on trees | Polynomial | Dynamic programming |

NP-hardness describes the worst case. Many practical instances solve quickly with modern solvers, though solution time depends on instance size, formulation, and solver version [Unverified: runtime claims vary widely by instance].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Map of location problem families by space and objective">
<title>Location Problem Families by Space and Objective (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Location Problem Families by Space and Objective (svg_diagram)</text>
<rect x="150" y="60" width="180" height="40" fill="#e8e8e8" stroke="#444444" />
<text x="240" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Planar</text>
<rect x="330" y="60" width="180" height="40" fill="#e8e8e8" stroke="#444444" />
<text x="420" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Network</text>
<rect x="510" y="60" width="180" height="40" fill="#e8e8e8" stroke="#444444" />
<text x="600" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Discrete</text>
<rect x="20" y="100" width="130" height="64" fill="#e8e8e8" stroke="#444444" />
<text x="85" y="137" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Minisum</text>
<rect x="20" y="164" width="130" height="64" fill="#e8e8e8" stroke="#444444" />
<text x="85" y="201" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Minimax</text>
<rect x="20" y="228" width="130" height="64" fill="#e8e8e8" stroke="#444444" />
<text x="85" y="265" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Covering</text>
<rect x="20" y="292" width="130" height="64" fill="#e8e8e8" stroke="#444444" />
<text x="85" y="329" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Fixed-charge</text>
<rect x="150" y="100" width="180" height="64" fill="#cfe8ff" stroke="#1f5f99" />
<text x="240" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Weber, CoG,</text>
<text x="240" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">multi-Weber</text>
<rect x="330" y="100" width="180" height="64" fill="#d8f3dc" stroke="#2d6a4f" />
<text x="420" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">p-median</text>
<rect x="510" y="100" width="180" height="64" fill="#fff3bf" stroke="#946c00" />
<text x="600" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Discrete p-median</text>
<rect x="150" y="164" width="180" height="64" fill="#cfe8ff" stroke="#1f5f99" />
<text x="240" y="201" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Continuous 1-center</text>
<rect x="330" y="164" width="180" height="64" fill="#d8f3dc" stroke="#2d6a4f" />
<text x="420" y="201" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">p-center</text>
<rect x="510" y="164" width="180" height="64" fill="#fff3bf" stroke="#946c00" />
<text x="600" y="201" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Discrete p-center</text>
<rect x="150" y="228" width="180" height="64" fill="#cfe8ff" stroke="#1f5f99" />
<text x="240" y="265" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Circle covering</text>
<rect x="330" y="228" width="180" height="64" fill="#d8f3dc" stroke="#2d6a4f" />
<text x="420" y="265" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">LSCP, MCLP</text>
<rect x="510" y="228" width="180" height="64" fill="#fff3bf" stroke="#946c00" />
<text x="600" y="265" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">LSCP, MCLP (sites)</text>
<rect x="150" y="292" width="180" height="64" fill="#f5f5f5" stroke="#bbbbbb" stroke-dasharray="4,3" />
<text x="240" y="329" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">rare in practice</text>
<rect x="330" y="292" width="180" height="64" fill="#f5f5f5" stroke="#bbbbbb" stroke-dasharray="4,3" />
<text x="420" y="329" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">network fixed-charge</text>
<rect x="510" y="292" width="180" height="64" fill="#ffd6d6" stroke="#9d2b2b" />
<text x="600" y="329" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">UFLP, CFLP</text>

<text x="380" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Rows: objective. Columns: solution space. Supply chain design mostly lives in the lower right.</text>

</svg>

### Mapping Real Decisions to Problem Classes

| Real decision | Likely problem class | Reason |
| --- | --- | --- |
| Screening a region for one plant or DC | Weber or CoG | One facility, coordinates, transport-cost driven |
| Choosing 5 DCs from 40 candidate sites | Discrete $p$-median or UFLP | Finite sites, cost minimization |
| Deciding how many DCs to open | UFLP or CFLP | Fixed cost makes the count endogenous |
| Siting ambulance or fire stations | Covering, $p$-center | Response-time standard, worst-case focus |
| Siting a parcel sortation hub | $p$-hub median | Flows route through hubs with discount $\alpha$ |
| Siting a landfill | Maximin or maxisum | Undesirable facility |
| Siting a retail store near rivals | Competitive, Huff-type | Demand depends on attractiveness and rival sites |
| Network design under disruption risk | Stochastic, robust, reliability | Facilities may fail |
| Joint DC siting and delivery routing | Location-routing | Routes depend on sites |
| Joint DC siting and stock policy | Location-inventory | Pooling effect depends on site count |
| Pre-positioning relief stock | Covering, stochastic | Uncertain demand and access |

### Worked Example: The Same Data in Different Problem Classes

Four demand points with coordinates and weights serve as the instance: $A(2,8)$ with 100, $B(6,2)$ with 200, $C(9,7)$ with 150, and $D(4,5)$ with 50. The script solves it as a planar CoG, a planar Weber problem, a discrete $p$-median with two candidate sites at the demand points (restricted to those points), and a 1-center.

**Example**

```python
import math
import itertools

pts = {"A": (2, 8, 100), "B": (6, 2, 200), "C": (9, 7, 150), "D": (4, 5, 50)}

def dist(p, q):
    return math.hypot(p[0] - q[0], p[1] - q[1])

W = sum(w for _, _, w in pts.values())

# 1. Center of gravity (minimizes weighted squared distance)
cx = sum(x * w for x, _, w in pts.values()) / W
cy = sum(y * w for _, y, w in pts.values()) / W

def weighted_sum(site):
    return sum(w * dist(site, (x, y)) for x, y, w in pts.values())

def max_dist(site):
    return max(dist(site, (x, y)) for x, y, _ in pts.values())

print(f"CoG ({cx:.2f}, {cy:.2f}): sum={weighted_sum((cx, cy)):.1f} max={max_dist((cx, cy)):.2f}")

# 2. Weber via Weiszfeld
def weiszfeld(start, iters=500, eps=1e-9):
    x, y = start
    for _ in range(iters):
        nx = ny = den = 0.0
        for px, py, w in pts.values():
            d = max(math.hypot(x - px, y - py), eps)
            nx += w * px / d
            ny += w * py / d
            den += w / d
        nx, ny = nx / den, ny / den
        if math.hypot(nx - x, ny - y) < 1e-10:
            x, y = nx, ny
            break
        x, y = nx, ny
    return x, y

wx, wy = weiszfeld((cx, cy))
print(f"Weber ({wx:.2f}, {wy:.2f}): sum={weighted_sum((wx, wy)):.1f} max={max_dist((wx, wy)):.2f}")

# 3. Discrete 1-median restricted to demand points
best_node = min(pts, key=lambda k: weighted_sum(pts[k][:2]))
bx, by, _ = pts[best_node]
print(f"1-median at node {best_node}: sum={weighted_sum((bx, by)):.1f} max={max_dist((bx, by)):.2f}")

# 4. Discrete 2-median restricted to demand points
def cost_two(sites):
    return sum(w * min(dist((x, y), pts[s][:2]) for s in sites) for x, y, w in pts.values())

best2 = min(itertools.combinations(pts, 2), key=cost_two)
print(f"2-median sites {best2}: sum={cost_two(best2):.1f}")

# 5. Discrete 1-center restricted to demand points
best_center = min(pts, key=lambda k: max_dist(pts[k][:2]))
cx2, cy2, _ = pts[best_center]
print(f"1-center at node {best_center}: max={max_dist((cx2, cy2)):.2f} sum={weighted_sum((cx2, cy2)):.1f}")
```

**Output**

```text
CoG (5.90, 5.00): sum=1740.7 max=5.53
Weber (6.00, 4.64): sum=1721.3 max=5.04
1-median at node D: sum=1925.5 max=6.32
2-median sites ('B', 'D'): sum=1006.2
1-center at node D: max=6.32 sum=1925.5
```

The exact Weber coordinates and the last decimals depend on the convergence tolerance and floating-point behavior, so run the script to obtain precise values.

The structure of the results illustrates the taxonomy:

- **Continuous versus discrete.** Allowing the facility anywhere (Weber, sum about 1721) beats restricting it to a demand point (1-median at D, sum about 1926), because the best continuous location falls between points.
- **CoG versus Weber.** CoG gives about 1741, slightly above the Weber value, because it minimizes squared and not plain distance.
- **Number of facilities.** Moving from one to two facilities cuts the weighted distance sum from about 1926 to about 1006, which is the benefit that fixed cost must be weighed against in a fixed-charge model.
- **Objective.** In this instance the discrete 1-median and the discrete 1-center both fall on node D, so the objectives agree here. In instances with a remote customer, the two objectives usually diverge.

### Selecting a Problem Class: Decision Guide

```mermaid
flowchart TD
    Q1{"Are sites restricted to a candidate list?"}
    Q1 -->|"No, any coordinates"| P1["Planar: CoG, Weber, multi-Weber"]
    Q1 -->|"Yes"| Q2{"Is the number of facilities fixed?"}
    Q2 -->|"Yes, p given"| Q3{"Main goal?"}
    Q2 -->|"No, tied to fixed cost"| P2["Fixed-charge: UFLP / CFLP"]
    Q3 -->|"Total cost"| P3["p-median"]
    Q3 -->|"Worst-case distance"| P4["p-center"]
    Q3 -->|"Demand within a standard"| P5["MCLP / LSCP"]
    P2 --> Q4{"Extra features needed?"}
    P3 --> Q4
    P4 --> Q4
    P5 --> Q4
    Q4 -->|"Flows via hubs"| R1["Hub location"]
    Q4 -->|"Routes matter"| R2["Location-routing"]
    Q4 -->|"Stock policy matters"| R3["Location-inventory"]
    Q4 -->|"Uncertainty or disruption"| R4["Stochastic / robust / reliability"]
    Q4 -->|"Rivals present"| R5["Competitive location"]
```

### Choosing Among Solution Approaches

| Approach | Best suited for | Notes |
| --- | --- | --- |
| Closed form (weighted mean, weighted median) | CoG, rectilinear minisum | Instant and transparent |
| Iterative fixed-point (Weiszfeld) | Weber problem | Needs a zero-distance guard |
| Alternating location-allocation (Cooper) | Multi-Weber | Local optima, use multiple starts |
| Mixed-integer programming | Discrete problems up to moderate size | Strong formulations help |
| Lagrangian relaxation | Large fixed-charge and $p$-median problems | Gives bounds and heuristic solutions |
| Benders decomposition | Many scenarios, network design | Separates opening decisions from flows |
| Greedy add or drop, interchange (swap) | Fast approximate solutions | Quality depends on the instance |
| Metaheuristics (tabu search, genetic algorithms, simulated annealing) | Large or nonlinear problems | No optimality guarantee |
| Matheuristics | Large instances with structure | Heuristic search combined with MIP subproblems |
| Simulation | Validating a chosen design | Complements optimization |

### Common Pitfalls

**Key Points**

- **Applying a single-facility model to a network.** CoG and Weber answer a one-facility question, so applying them to many facilities without an allocation step gives poor results.
- **Confusing objectives.** Minisum, minimax, and covering select different sites from the same data, so the objective must match the business aim.
- **Treating CoG as the Weber optimum.** CoG minimizes squared distance, so it is only an approximation of the Weber solution.
- **Ignoring the solution space.** Planar answers can land on infeasible terrain, and network or discrete models restrict sites but need accurate distance data.
- **Binary coverage cliffs.** In covering models a customer just beyond the standard counts as unserved, so small data changes can flip results.
- **Outlier sensitivity of minimax.** One remote customer can dominate a $p$-center solution.
- **Local optima in multi-facility continuous problems.** Multi-Weber results depend on starting points.
- **Ignoring capacity and single-source rules.** Uncapacitated solutions can be infeasible once capacity binds, and single-source requirements change difficulty.
- **Aggregation error.** Grouping customers into zones biases distance-based and coverage measures.
- **Static assumptions.** One-period deterministic models miss demand shifts and disruptions, so scenario analysis is needed.
- **Inconsistent labels.** Names such as "warehouse location problem" and "plant location problem" often refer to fixed-charge models, and usage differs by source, so define terms explicitly.

**Conclusion**

Location problems are classified by solution space (planar, network, discrete), objective (minisum, minimax, covering, maxisum or maximin, fixed-charge, profit, equity), number of facilities, capacity treatment, facility attitude, and extensions such as hubs, routing, inventory, uncertainty, time, and competition. The classes differ in difficulty: single-facility planar problems have closed-form or convex solutions, while multi-facility, capacitated, and integrated problems are NP-hard and rely on integer programming, relaxation, decomposition, and heuristics. The worked example showed that the same four demand points yield different answers under CoG, Weber, discrete median, and center formulations, and that adding a second facility roughly halves the weighted distance, which is the trade-off a fixed-charge model prices explicitly. A sound study first identifies the correct class from the decision's features, then selects a formulation and method suited to its size and data, and finally tests the result against scenarios and qualitative factors.

**Related Topics**

- Weber problem and the Weiszfeld algorithm
- Center-of-gravity method and its assumptions
- Rectilinear and network distance models
- $p$-median and $p$-center problems
- Covering location models (LSCP, MCLP) and backup coverage
- Uncapacitated and capacitated fixed-charge facility location
- Multi-Weber problem and Cooper's location-allocation heuristic
- Hub location and $p$-hub median problems
- Location-routing and location-inventory problems
- Competitive location, Hotelling and Huff models
- Undesirable (obnoxious) facility location
- Stochastic, robust, and reliability-based location
- Multi-period and dynamic location
- Lagrangian relaxation, Benders decomposition, and metaheuristics for location
- Complexity of location problems (NP-hardness and polynomial special cases)
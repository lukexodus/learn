## Standard Notation and Terminology


### Overview

Facility location literature draws on operations research, geography, economics, and supply-chain management, and each community has developed its own symbols and vocabulary. The same quantity may appear as $h_i$, $w_i$, $d_i$, or $\lambda_i$ depending on the source, and the same word (for example "node" or "service level") can carry different meanings. This reference fixes a consistent notation and glossary that is used throughout the rest of this document and that maps to the conventions most common in the literature.

**Key Points**

- Notation is a convention, not a law; always check the definitions in any source before comparing formulas.
- The most widely used discrete-location conventions descend from the ReVelle-Swain and Daskin-style formulations: $I$ for customers, $J$ for candidate sites, $h_i$ for demand, $d_{ij}$ for distance, $y_j$ for site-opening variables, and $x_{ij}$ for assignment variables.
- Continuous (planar) location typically uses $P_i$ or $(a_i, b_i)$ for demand points, $X$ or $(x, y)$ for the facility, and $w_i$ for weights.
- Where this document introduces a symbol, the symbol is stated with a short definition so that each section can be read independently.

### Notation Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Standard Location Notation Map (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Standard Location Notation Map (svg_diagram)</text>
<rect x="30" y="60" width="210" height="270" fill="#e8f1fb" stroke="#4a78b5" stroke-width="1.5" />
<text x="135" y="86" text-anchor="middle" font-size="14" font-weight="bold" fill="#1d3c66">Sets and Indices</text>
<text x="135" y="116" text-anchor="middle" font-size="12" fill="#222222">I, i : customers / demand</text>
<text x="135" y="140" text-anchor="middle" font-size="12" fill="#222222">J, j : candidate facilities</text>
<text x="135" y="164" text-anchor="middle" font-size="12" fill="#222222">K, k : products / echelons</text>
<text x="135" y="188" text-anchor="middle" font-size="12" fill="#222222">T, t : time periods</text>
<text x="135" y="212" text-anchor="middle" font-size="12" fill="#222222">S, s : scenarios</text>
<text x="135" y="236" text-anchor="middle" font-size="12" fill="#222222">N, n : nodes of a network</text>
<text x="135" y="260" text-anchor="middle" font-size="12" fill="#222222">E, e : edges / arcs</text>
<text x="135" y="284" text-anchor="middle" font-size="12" fill="#222222">N_i : coverage set of i</text>
<rect x="275" y="60" width="210" height="270" fill="#eaf6ea" stroke="#4f9a4f" stroke-width="1.5" />
<text x="380" y="86" text-anchor="middle" font-size="14" font-weight="bold" fill="#1f5a1f">Parameters</text>
<text x="380" y="116" text-anchor="middle" font-size="12" fill="#222222">h_i, w_i : demand / weight</text>
<text x="380" y="140" text-anchor="middle" font-size="12" fill="#222222">d_ij : distance i to j</text>
<text x="380" y="164" text-anchor="middle" font-size="12" fill="#222222">c_ij : unit service cost</text>
<text x="380" y="188" text-anchor="middle" font-size="12" fill="#222222">f_j : fixed opening cost</text>
<text x="380" y="212" text-anchor="middle" font-size="12" fill="#222222">K_j : capacity of j</text>
<text x="380" y="236" text-anchor="middle" font-size="12" fill="#222222">p : number of facilities</text>
<text x="380" y="260" text-anchor="middle" font-size="12" fill="#222222">R : coverage radius</text>
<text x="380" y="284" text-anchor="middle" font-size="12" fill="#222222">p_s : scenario probability</text>
<rect x="520" y="60" width="210" height="270" fill="#fdf1e3" stroke="#c98a3a" stroke-width="1.5" />
<text x="625" y="86" text-anchor="middle" font-size="14" font-weight="bold" fill="#6b4410">Decision Variables</text>
<text x="625" y="116" text-anchor="middle" font-size="12" fill="#222222">y_j : 1 if site j is open</text>
<text x="625" y="140" text-anchor="middle" font-size="12" fill="#222222">x_ij : share of i served by j</text>
<text x="625" y="164" text-anchor="middle" font-size="12" fill="#222222">z_i : 1 if i is covered</text>
<text x="625" y="188" text-anchor="middle" font-size="12" fill="#222222">X = (x, y) : planar location</text>
<text x="625" y="212" text-anchor="middle" font-size="12" fill="#222222">u_i : unserved fraction</text>
<text x="625" y="236" text-anchor="middle" font-size="12" fill="#222222">z : minimax distance value</text>
<text x="625" y="260" text-anchor="middle" font-size="12" fill="#222222">q_ij : flow on a link</text>
<text x="625" y="284" text-anchor="middle" font-size="12" fill="#222222">y_jt : open in period t</text>
<text x="380" y="372" text-anchor="middle" font-size="12" fill="#555555">Sets index the problem, parameters are data, variables are decisions</text>
</svg>

### Sets and Indices

| Symbol | Meaning | Notes |
| --- | --- | --- |
| $I$, index $i$ | Set of customers or demand points | Sometimes called demand nodes; may be aggregated zones |
| $J$, index $j$ | Set of candidate facility sites | Often $J \subseteq I$ in node-restricted models |
| $K$, index $k$ | Products, commodities, or hub/echelon levels | Context-dependent; always define locally |
| $T$, index $t$ | Planning periods | Used in dynamic and multi-period models |
| $S$, index $s$ | Scenarios | Used in stochastic and robust models |
| $N$ | Node set of a network | In graph form, $G = (N, E)$ |
| $E$ | Edge (undirected) or arc (directed) set |  |
| $N_i$ | Coverage set $\{j \in J : d_{ij} \le R\}$ | Sites that can cover customer $i$ |

#### Cardinality and Size

For a finite set $A$, $\lvert A \rvert$ denotes its number of elements. A discrete location problem with $\lvert I \rvert$ customers and $\lvert J \rvert$ sites has $\lvert J \rvert$ binary opening variables and up to $\lvert I \rvert \cdot \lvert J \rvert$ assignment variables.

### Parameters

| Symbol | Meaning | Typical units |
| --- | --- | --- |
| $h_i$ | Demand at customer $i$ | Units, shipments, or population per period |
| $w_i$ | Weight of demand point $i$ in continuous models | Often $h_i$ times a per-unit transport rate |
| $d_{ij}$ | Distance (or travel time) from $i$ to $j$ | km, miles, minutes |
| $c_{ij}$ | Unit cost of serving $i$ from $j$ | Currency per unit |
| $f_j$ | Fixed cost of opening (or operating) facility $j$ | Currency per period or one-time |
| $K_j$ | Capacity of facility $j$ | Same units as demand |
| $p$ | Number of facilities to be located | Count |
| $R$ (or $S$, $D_c$) | Coverage radius or distance standard | Same as $d_{ij}$ |
| $\alpha$ | Service-level threshold, or hub discount factor | Context-dependent |
| $\beta$ | Discount factor $1/(1+r)$ in dynamic models | Dimensionless |
| $q_j$ | Failure probability of facility $j$ | $[0,1]$ |
| $p_s$ | Probability of scenario $s$ | $[0,1]$, $\sum_s p_s = 1$ |

**Caution on overloaded symbols.** The letter $p$ denotes the number of facilities in median and center models, but it is also used for probabilities (as in $p_s$) in stochastic models. The letter $S$ may denote a scenario set or a separation or coverage distance. This document defines every symbol locally when it first appears in a formula.

### Decision Variables

| Symbol | Domain | Meaning |
| --- | --- | --- |
| $y_j$ | $\{0,1\}$ | $1$ if a facility is opened at site $j$ |
| $x_{ij}$ | $[0,1]$ or $\{0,1\}$ | Fraction (or indicator) of customer $i$'s demand served by $j$ |
| $z_i$ | $\{0,1\}$ | $1$ if customer $i$ is covered |
| $X = (x, y)$ | $\mathbb{R}^2$ | Location of a facility in the plane |
| $u_i$ | $[0,1]$ | Unserved (outsourced or lost) fraction of demand |
| $y_{jt}$, $x_{ijt}$ | as above | Time-indexed versions for dynamic models |
| $x_{ijs}$, $u_{is}$ | as above | Scenario-indexed second-stage variables |

In a planar model the coordinate $y$ conflicts with the binary $y_j$. Planar models therefore often write the facility as $X = (X_1, X_2)$ or $(x, y)$ only when no binary variable is present.

### Distance Measures

Distance is the central quantity in location science, and the choice of metric is a modeling decision with consequences for both accuracy and tractability.

| Metric | Formula for points $P=(p_1,p_2)$, $Q=(q_1,q_2)$ | Typical use |
| --- | --- | --- |
| Euclidean ($\ell_2$) | $\sqrt{(p_1-q_1)^2 + (p_2-q_2)^2}$ | Straight-line, air, pipeline |
| Rectilinear / Manhattan ($\ell_1$) | $\lvert p_1-q_1 \rvert + \lvert p_2-q_2 \rvert$ | Grid-like street networks, warehouse aisles |
| Chebyshev ($\ell_\infty$) | $\max(\lvert p_1-q_1 \rvert, \lvert p_2-q_2 \rvert)$ | Gantry cranes, simultaneous axis movement |
| General $\ell_p$ | $\big(\lvert p_1-q_1 \rvert^p + \lvert p_2-q_2 \rvert^p\big)^{1/p}$ | Empirical fitting of road distance |
| Squared Euclidean | $(p_1-q_1)^2 + (p_2-q_2)^2$ | Center-of-gravity objective; not a metric |
| Network (shortest path) | $d(i,j)$ = length of a shortest path in $G$ | Road, rail, or air networks |
| Great-circle | Distance on a sphere | Large-scale geographic problems |

A **metric** must satisfy non-negativity, symmetry, identity of indiscernibles, and the triangle inequality. Squared Euclidean distance violates the triangle inequality, so it is a convenient cost function but not a metric. Road network distances can be asymmetric (one-way streets), in which case they are quasi-metrics.

**Example: Comparing Metrics**

For $P=(0,0)$ and $Q=(3,4)$:

| Metric | Value |
| --- | --- |
| Euclidean | $5$ |
| Rectilinear | $7$ |
| Chebyshev | $4$ |
| Squared Euclidean | $25$ |

**Output**

The same pair of points can be $4$, $5$, $7$, or $25$ units apart, depending on the metric, so the metric must always be stated.

### Core Terminology

#### Problem Setting

| Term | Definition |
| --- | --- |
| **Facility** | Any location that provides a service or performs an operation: warehouse, plant, depot, hub, store, clinic |
| **Customer / demand point** | An entity (individual, zone, or aggregated cluster) that generates demand for service |
| **Candidate site** | A location eligible to host a facility |
| **Demand aggregation** | Replacing many individual demand points by a smaller set of representative points; introduces *aggregation error* |
| **Allocation / assignment** | The mapping of customers to the facilities that serve them |
| **Single-source assignment** | Each customer is served by exactly one facility ($x_{ij} \in \{0,1\}$) |
| **Multiple-source (split) assignment** | A customer's demand may be divided among several facilities |
| **Echelon / tier** | A level in a multi-stage supply chain (plants, DCs, retailers) |

#### Space and Solution Types

| Term | Definition |
| --- | --- |
| **Planar (continuous) location** | Facilities may be placed anywhere in a region of the plane |
| **Network location** | Facilities may be placed on nodes (and possibly edges) of a graph |
| **Discrete location** | Facilities may be placed only at a finite set of candidate sites |
| **Vertex (node) restricted** | Candidate sites are limited to the network's nodes |
| **Absolute** | Candidate sites include points along edges |
| **Greenfield analysis** | Network design with no existing facilities fixed |
| **Brownfield analysis** | Network design that takes existing facilities as given or partly fixed |

#### Objective Types

| Term | Objective | Typical model |
| --- | --- | --- |
| **Minisum** | Minimize the sum of weighted distances | Weber, p-median |
| **Minimax** | Minimize the maximum distance | p-center |
| **Maximin** | Maximize the minimum distance | Undesirable facility location |
| **Maxisum** | Maximize the sum of weighted distances | Undesirable facility location |
| **Covering** | Maximize covered demand, or minimize cost of covering all demand | LSCP, MCLP |
| **Fixed-charge** | Trade off fixed opening cost against service cost | UFLP, CFLP |
| **Equity** | Reduce disparity among customers | Gini, variance, minimax-regret |

#### Named Problems

| Abbreviation | Full name | Short description |
| --- | --- | --- |
| **COG** | Center of Gravity | Weighted mean of demand coordinates |
| **Weber** | Weber problem | Minimize weighted Euclidean distance in the plane |
| **p-median** | p-median problem | Locate $p$ facilities to minimize total weighted distance |
| **p-center** | p-center problem | Locate $p$ facilities to minimize maximum distance |
| **LSCP** | Location Set Covering Problem | Fewest facilities covering all demand within $R$ |
| **MCLP** | Maximal Covering Location Problem | Maximize demand covered by $p$ facilities |
| **UFLP** | Uncapacitated Facility Location Problem | Fixed-charge problem with no capacity limits |
| **CFLP** | Capacitated Facility Location Problem | UFLP with capacity $K_j$ |
| **SSCFLP** | Single-Source CFLP | Capacitated, with single-source assignment |
| **SPLP** | Simple Plant Location Problem | Alternative name for the UFLP |
| **FLP** | Facility Location Problem | Generic umbrella term |
| **LRP** | Location-Routing Problem | Joint depot location and routing |
| **HLP** | Hub Location Problem | Location of consolidation points with flow discounts |
| **SNDP** | Supply Network Design Problem | Multi-echelon facility and flow design |

Abbreviations vary by author, and some (such as SPLP versus UFLP) refer to the same formulation.

### Standard Model Statements

#### Uncapacitated Fixed-Charge Model

$$\min \; \sum_{j \in J} f_j y_j + \sum_{i \in I}\sum_{j \in J} h_i c_{ij} x_{ij}$$



$$\text{s.t.} \quad \sum_{j \in J} x_{ij} = 1 \;\; \forall i \in I, \qquad x_{ij} \le y_j \;\; \forall i \in I,\, j \in J, \qquad y_j \in \{0,1\}, \;\; x_{ij} \ge 0$$

Here the first constraint is the **assignment (demand satisfaction) constraint**, and the second is the **linking (or variable-upper-bound) constraint**, which prevents assignment to an unopened facility.

#### p-Median

$$\min \sum_{i \in I}\sum_{j \in J} h_i d_{ij} x_{ij} \quad \text{s.t. assignment, linking, and} \quad \sum_{j \in J} y_j = p$$

#### Capacitated Extension

Add the **capacity constraint**

$$\sum_{i \in I} h_i x_{ij} \le K_j y_j \;\; \forall j \in J$$

This constraint both limits the load and, because of the factor $y_j$, forces unopened sites to serve nothing, which makes the linking constraint partly redundant for the aggregate but still useful as a stronger formulation.

#### Maximal Covering

$$\max \sum_{i \in I} h_i z_i \quad \text{s.t.} \quad z_i \le \sum_{j \in N_i} y_j \;\; \forall i, \quad \sum_{j} y_j = p, \quad y_j, z_i \in \{0,1\}$$

**Constraint vocabulary**

| Term | Role |
| --- | --- |
| Assignment / demand constraint | Every customer's demand is fully served (or its unserved share is tracked) |
| Linking / variable upper bound | Service is only provided from open facilities |
| Capacity constraint | Load at a facility cannot exceed its capacity |
| Cardinality constraint | Fixes the number of open facilities ($\sum_j y_j = p$) |
| Budget constraint | Limits total investment, $\sum_j f_j y_j \le B$ |
| Coverage constraint | Ensures a customer has at least one open facility within $R$ |

### Continuous Location Notation

For planar problems, a demand point is $P_i = (a_i, b_i)$, the facility is $X = (x_1, x_2)$, and $w_i > 0$ is a weight.

| Concept | Expression |
| --- | --- |
| Euclidean distance | $\lVert X - P_i \rVert_2 = \sqrt{(x_1 - a_i)^2 + (x_2 - b_i)^2}$ |
| Weber objective | $f(X) = \sum_{i=1}^{n} w_i \lVert X - P_i \rVert$ |
| Center of gravity | $\bar{X} = \dfrac{\sum_i w_i P_i}{\sum_i w_i}$ |
| Weiszfeld update | $X^{k+1} = \dfrac{\sum_i w_i P_i / \lVert X^k - P_i \rVert}{\sum_i w_i / \lVert X^k - P_i \rVert}$ |

The center of gravity minimizes the weighted *squared* Euclidean distance. It coincides with the Weber solution only in special cases, such as a single demand point or symmetric configurations.

**Example: Notation in Practice**

Three customers have coordinates $P_1=(0,0)$, $P_2=(10,0)$, $P_3=(0,10)$ and weights $w=(10,20,30)$. Written in standard notation:

- $I = \{1,2,3\}$, $n = \lvert I \rvert = 3$
- $a = (0, 10, 0)$, $b = (0, 0, 10)$
- $\bar{X} = \Big(\dfrac{10\cdot 0 + 20\cdot 10 + 30\cdot 0}{60},\ \dfrac{10\cdot 0 + 20 \cdot 0 + 30 \cdot 10}{60}\Big) = (3.33,\ 5.00)$

**Output**

The weighted center of gravity is approximately $(3.33,\ 5.00)$, and the notation makes it clear which symbols are data ($a_i$, $b_i$, $w_i$) and which are computed.

### Network Terminology

| Term | Definition |
| --- | --- |
| **Graph** $G=(N,E)$ | Nodes $N$ connected by edges $E$ |
| **Arc** | A directed edge |
| **Path** | A sequence of connected edges between two nodes |
| **Shortest-path distance** $d(i,j)$ | Minimum total edge length over all paths from $i$ to $j$ |
| **Tree network** | A connected graph with no cycles; many location problems are polynomially solvable on trees |
| **Eccentricity** | $\max_{j} d(i,j)$ for node $i$; the radius of the network is the minimum eccentricity |
| **Transmission** | $\sum_j w_j\, d(i,j)$; the 1-median is the node minimizing transmission |
| **Median** | A node (or point) minimizing total weighted distance |
| **Center** | A node (or point) minimizing maximum distance |
| **Centroid (network sense)** | In some network-location literature, a point maximizing the minimum advantage over a competitor; do not confuse with the geometric centroid |

### Dimensions of Model Classification

The following axes describe a problem and appear in the names of model variants.

| Axis | Values |
| --- | --- |
| Space | Planar, network, discrete |
| Number of facilities | Single, multiple ($p$ fixed or free) |
| Capacity | Uncapacitated, capacitated |
| Assignment | Single-source, multiple-source |
| Time | Static, dynamic (multi-period) |
| Information | Deterministic, stochastic, robust, fuzzy |
| Facility attitude | Desirable, undesirable, semi-obnoxious |
| Competition | Monopoly, duopoly, competitive |
| Structure | Single-echelon, multi-echelon, hierarchical, hub-and-spoke |
| Objective count | Single-objective, multi-objective |

```mermaid
flowchart LR
    A["Location problem"] --> B["Space"]
    A --> C["Objective"]
    A --> D["Constraints"]
    A --> E["Data"]
    B --> B1["Planar"]
    B --> B2["Network"]
    B --> B3["Discrete"]
    C --> C1["Minisum / Minimax"]
    C --> C2["Covering"]
    C --> C3["Maximin / Maxisum"]
    D --> D1["Capacity"]
    D --> D2["Cardinality p"]
    D --> D3["Budget"]
    E --> E1["Deterministic"]
    E --> E2["Stochastic / Robust"]
    E --> E3["Dynamic"]
```

### Supply-Chain Terminology

Logistics and supply-chain applications add terms that sit alongside the mathematical vocabulary.

| Term | Meaning |
| --- | --- |
| **Distribution center (DC)** | Facility that receives, stores, and ships goods to downstream customers |
| **Cross-dock** | Facility where inbound goods are transferred to outbound vehicles with little or no storage |
| **Fulfillment center** | DC specialized in order picking and parcel shipment |
| **Hub** | Consolidation and transfer node in a hub-and-spoke network |
| **Spoke** | A non-hub node connected to a hub |
| **Network design** | Joint decisions on facility number, location, capacity, and flows |
| **Landed cost** | Total delivered cost including transport, duties, handling, and inventory costs |
| **Service level** | Target proportion of demand met on time or within a distance or time standard |
| **Lead time** | Elapsed time between order and delivery |
| **Transshipment** | Transfer of goods through an intermediate node |
| **Inbound / outbound** | Flow toward / away from the facility |
| **Reverse logistics** | Flows of returns, recycling, or remanufacturing |
| **TL / LTL** | Truckload / less-than-truckload transport modes |
| **Total cost trade-off** | Balancing transport, facility, and inventory costs; more facilities lower transport cost but raise fixed and inventory-holding costs |

### Common Notational Pitfalls

- **Same symbol, different meaning.** $p$ may be the number of facilities, a probability, or a power in an $\ell_p$ norm. Define it at first use.
- **Index conventions differ.** Some sources use $j$ for customers and $i$ for facilities (or $k$ for facilities). Check the index sets before comparing formulas.
- **Distance versus cost.** $d_{ij}$ measures separation; $c_{ij}$ is a cost that may include a per-unit rate, handling, and demand scaling. Models sometimes absorb $h_i$ into $c_{ij}$.
- **Weights versus demands.** In the Weber problem, $w_i$ often bundles demand and unit transport rate, so it is not necessarily the same as $h_i$.
- **"Center" is ambiguous.** The *center of gravity* (weighted mean), the *p-center* (minimax), and the *network center* are three different concepts.
- **"Centroid" is ambiguous.** In geometry, the centroid is the (weighted) mean point; in some network and competitive-location literature the term carries a different technical meaning.
- **Coverage radius symbols vary.** $R$, $S$, $D_c$, and $r$ all appear, and some authors use strict inequality $d_{ij} < R$ rather than $d_{ij} \le R$.
- **Binary versus continuous assignment.** If $y_j$ is binary and demand is splittable, $x_{ij}$ can be continuous without loss in the uncapacitated case. Under single-source assignment or capacities, restricting $x_{ij}$ to be binary changes the problem.
- **Scenario notation.** A scenario subscript $s$ can attach to parameters (such as $h_{is}$) or to variables (such as $x_{ijs}$), and the two roles must not be confused.

### Reference Glossary of Greek and Special Symbols

| Symbol | Common use in location science |
| --- | --- |
| $\alpha$ | Hub discount factor; service-level probability; weight in a weighted-sum objective |
| $\beta$ | Discount factor in multi-period models |
| $\lambda$ | Distance-decay exponent in the Huff model; Lagrange multiplier |
| $\pi$ | Penalty per unit of unserved demand (in some models, a dual price) |
| $\xi$ | Random vector of uncertain parameters |
| $\mathbb{E}[\cdot]$ | Expectation over $\xi$ |
| $\Pr(\cdot)$ | Probability |
| $\mathcal{U}$ | Uncertainty set in robust optimization |
| $\varepsilon$ | Bound in the $\varepsilon$-constraint method; small tolerance |
| $M$ | Large constant ("big-$M$") in linearizations |
| $\lVert \cdot \rVert$ | Norm; unless subscripted, usually Euclidean |

```python
import numpy as np

# Notation in code: sets, parameters, and a tiny p-median brute force.
from itertools import combinations

I = range(3)                         # customers
J = range(3)                         # candidate sites (J = I here)
h = np.array([5.0, 3.0, 2.0])        # demand h_i
pos = np.array([0.0, 4.0, 10.0])     # coordinates on a line
d = np.abs(pos[:, None] - pos[None, :])   # distance matrix d_ij
p = 1

def cost(open_sites):
    # each customer is assigned to its nearest open site
    return sum(h[i] * min(d[i, j] for j in open_sites) for i in I)

best = min(combinations(J, p), key=cost)
print(list(best), cost(best))
```

Expected printed output (hand-verified: sites $0$ and $1$ tie at cost $32$, and `min` returns the first encountered):



```
[0] 32.0
```

**Conclusion**

Consistent notation makes location models readable and comparable. Sets index customers, sites, products, periods, and scenarios; parameters carry the data such as demands, distances, costs, and capacities; and decision variables encode where to locate and how to assign. Careful attention to distance metrics, to overloaded symbols, and to the distinction between related terms such as center of gravity, p-center, and network center prevents the most common misreadings when moving between papers, textbooks, and solver implementations.

**Related Topics**

- Distance metrics and their effect on optimal locations
- Standard formulations: p-median, p-center, covering, and fixed-charge models
- Network graph terminology and shortest-path computation
- Assignment structures: single-source versus multiple-source
- Mathematical programming notation for stochastic and robust models
- Mapping notation between textbooks and solver modeling languages
- Supply-chain network design vocabulary and cost components
- Aggregation error and demand-point representation
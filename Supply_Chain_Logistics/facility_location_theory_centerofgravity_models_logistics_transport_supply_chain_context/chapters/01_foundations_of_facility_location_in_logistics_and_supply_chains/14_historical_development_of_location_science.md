## Historical Development of Location Science


### Overview

Location science is the branch of operations research, geography, and economics that studies where to place facilities relative to demand, supply, and one another. Its history spans roughly four centuries and passes through five broad phases:

1. **Geometric origins (17th to early 20th century):** minimizing distance sums in the plane, posed first as pure geometry.
2. **Economic location theory (1826 to 1950s):** explaining where firms, farms, and cities locate, from land-use rings to central places.
3. **Network and discrete optimization (1960s to 1970s):** the p-median, p-center, covering, and fixed-charge models on graphs, along with the first mathematical programming solution methods.
4. **Computational and extended models (1980s to 2000s):** capacitated, competitive, hierarchical, reliability, and location-routing models, together with metaheuristics and GIS.
5. **Data-driven, uncertain, and sustainable network design (2000s to present):** stochastic and robust formulations, disruption risk, equity, and integration with large-scale analytics.

The history matters for practitioners because every modern model is a descendant of a few seminal formulations, and their assumptions (Euclidean distance, a single facility, deterministic data) still shape how problems are posed.

**Key Points**

- The earliest problems were geometric; the first "location problems" were posed as puzzles about points and distances.
- Economic theory (von Thünen, Weber, Hotelling, Christaller, Lösch) supplied the questions about *why* facilities locate where they do; operations research supplied the tools for *where they should* locate.
- The modern discrete location literature crystallized around Hakimi's network results (1964, 1965) and the p-median, p-center, and covering formulations of the late 1960s and early 1970s.
- Dates and attributions below are those commonly cited in the location-science literature; priority claims in early history are sometimes debated.

### Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Timeline of Location Science Milestones (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Timeline of Location Science Milestones (svg_diagram)</text>
<line x1="40" y1="190" x2="720" y2="190" stroke="#444444" stroke-width="2" />
<circle cx="70" cy="190" r="6" fill="#4a78b5" />
<text x="70" y="170" text-anchor="middle" font-size="11" font-weight="bold" fill="#1d3c66">c. 1640</text>
<text x="70" y="154" text-anchor="middle" font-size="11" fill="#222222">Fermat</text>
<text x="70" y="226" text-anchor="middle" font-size="11" fill="#222222">Three-point</text>
<text x="70" y="240" text-anchor="middle" font-size="11" fill="#222222">problem</text>
<circle cx="170" cy="190" r="6" fill="#4a78b5" />
<text x="170" y="170" text-anchor="middle" font-size="11" font-weight="bold" fill="#1d3c66">1826</text>
<text x="170" y="154" text-anchor="middle" font-size="11" fill="#222222">von Thünen</text>
<text x="170" y="226" text-anchor="middle" font-size="11" fill="#222222">Isolated State</text>
<text x="170" y="240" text-anchor="middle" font-size="11" fill="#222222">land-use rings</text>
<circle cx="270" cy="190" r="6" fill="#4f9a4f" />
<text x="270" y="170" text-anchor="middle" font-size="11" font-weight="bold" fill="#1f5a1f">1909</text>
<text x="270" y="154" text-anchor="middle" font-size="11" fill="#222222">A. Weber</text>
<text x="270" y="226" text-anchor="middle" font-size="11" fill="#222222">Industrial</text>
<text x="270" y="240" text-anchor="middle" font-size="11" fill="#222222">location theory</text>
<circle cx="360" cy="190" r="6" fill="#4f9a4f" />
<text x="360" y="170" text-anchor="middle" font-size="11" font-weight="bold" fill="#1f5a1f">1929-1954</text>
<text x="360" y="154" text-anchor="middle" font-size="11" fill="#222222">Hotelling, Christaller,</text>
<text x="360" y="226" text-anchor="middle" font-size="11" fill="#222222">Lösch, central</text>
<text x="360" y="240" text-anchor="middle" font-size="11" fill="#222222">place theory</text>
<circle cx="460" cy="190" r="6" fill="#c98a3a" />
<text x="460" y="170" text-anchor="middle" font-size="11" font-weight="bold" fill="#6b4410">1964-65</text>
<text x="460" y="154" text-anchor="middle" font-size="11" fill="#222222">Hakimi</text>
<text x="460" y="226" text-anchor="middle" font-size="11" fill="#222222">Medians and</text>
<text x="460" y="240" text-anchor="middle" font-size="11" fill="#222222">centers on networks</text>
<circle cx="560" cy="190" r="6" fill="#c98a3a" />
<text x="560" y="170" text-anchor="middle" font-size="11" font-weight="bold" fill="#6b4410">1970-74</text>
<text x="560" y="154" text-anchor="middle" font-size="11" fill="#222222">ReVelle-Swain,</text>
<text x="560" y="226" text-anchor="middle" font-size="11" fill="#222222">Toregas, Church</text>
<text x="560" y="240" text-anchor="middle" font-size="11" fill="#222222">Covering models</text>
<circle cx="660" cy="190" r="6" fill="#9a4f9a" />
<text x="660" y="170" text-anchor="middle" font-size="11" font-weight="bold" fill="#5a1f5a">1990s-now</text>
<text x="660" y="154" text-anchor="middle" font-size="11" fill="#222222">Reliability, robust,</text>
<text x="660" y="226" text-anchor="middle" font-size="11" fill="#222222">GIS, large-scale</text>
<text x="660" y="240" text-anchor="middle" font-size="11" fill="#222222">network design</text>
<text x="380" y="320" text-anchor="middle" font-size="12" fill="#555555">Geometry, then economics, then discrete optimization, then extended and uncertain models</text>
</svg>

### Phase 1: Geometric Origins

#### Fermat and the Three-Point Problem

The earliest recognized location problem is usually attributed to Pierre de Fermat in the early 17th century: given three points in the plane, find a fourth point minimizing the sum of its distances to the three. Torricelli is commonly credited with an early geometric solution, and the solution point is known as the **Fermat point** or **Torricelli point**. For a triangle whose angles are all below $120^\circ$, the optimum is the interior point from which each side subtends an angle of $120^\circ$; if one angle is $120^\circ$ or more, the optimum is the vertex at that angle.

#### Generalization to the Weber Problem

The generalization to $n$ points with weights $w_i$ is

$$\min_{X \in \mathbb{R}^2} \; \sum_{i=1}^{n} w_i \lVert X - P_i \rVert$$

This is now called the **Weber problem**, after Alfred Weber's use of it in industrial location theory. Related historical threads:

- **Steiner** is often associated with generalizations of the problem, which is why related network problems carry his name. The **Steiner tree problem** asks for a minimum-length network connecting points using optional extra junction points.
- **Weiszfeld (1937)** proposed an iterative algorithm for the Weber problem, in which each step is a weighted average with weights inversely proportional to the current distances:

$$X^{k+1} = \frac{\sum_i \dfrac{w_i P_i}{\lVert X^k - P_i \rVert}}{\sum_i \dfrac{w_i}{\lVert X^k - P_i \rVert}}$$

Weiszfeld's method was published in 1937 and was widely rediscovered in later decades; it is also what the modern literature often calls the Weiszfeld procedure. It requires a guard when an iterate coincides with a demand point, a case later analyzed in work by Kuhn and others.

**Key Points**

- The planar Weber objective is convex, so its minimizer is global.
- The weighted center of gravity (centroid) minimizes *squared* distances and is a standard starting point and heuristic for the Weber problem.

**Example: The Fermat Point of a Right-Angled Triangle**

Take points $A=(0,0)$, $B=(1,0)$, and $C=(0,1)$ with equal weights. All angles are below $120^\circ$, so the optimum is the interior point seeing each side at $120^\circ$.

| Candidate | Sum of distances |
| --- | --- |
| Vertex $A=(0,0)$ | $0 + 1 + 1 = 2$ |
| Centroid $(1/3, 1/3)$ | $\approx 0.471 + 0.745 + 0.745 \approx 1.962$ |
| Fermat point (approx.) | $\approx 1.932$ |

**Output**

The Fermat point yields a total of approximately $1.932$, slightly better than the centroid ($1.962$) and clearly better than any vertex ($2.0$). This illustrates why the centroid is a good starting point but not exactly optimal for the distance-sum objective.

### Phase 2: Economic Location Theory

This phase asked descriptive questions: given rational economic actors, where do farms, factories, retailers, and cities end up?

| Contributor | Year | Idea | Relevance to modern models |
| --- | --- | --- | --- |
| Johann Heinrich von Thünen | 1826 | Land-use rings around a central market, driven by transport cost and land rent | Distance-cost trade-offs; foundation of land-use and bid-rent models |
| Wilhelm Launhardt | 1882 | Early formulation of the industrial location problem and the location triangle | Precursor to Weber |
| Alfred Weber | 1909 | Least-cost industrial location using the weighted location triangle; later labor and agglomeration factors | Named the Weber problem; transport-cost minimization |
| Harold Hotelling | 1929 | Spatial competition between two sellers on a line | Competitive location; principle of minimum differentiation |
| Walter Christaller | 1933 | Central place theory: hierarchical settlement patterns | Hierarchical facility systems |
| August Lösch | 1940 | General equilibrium of spatial markets; hexagonal market areas | Market-area analysis and demand-side competition |
| Edgar Hoover | 1937, 1948 | Transport-cost structure, terminal costs, and location | Cost structure for logistics location |
| Walter Isard | 1956 | Regional science and the integration of location theory | Institutional foundation for the field |

**Hotelling's Model (Competitive Location)**

Two sellers choose locations on a line segment $[0,1]$ with uniformly distributed customers who buy from the nearest seller. In the classic result, both sellers cluster at the center, an outcome called the **principle of minimum differentiation**. The result depends on assumptions (inelastic demand, fixed prices, two sellers) and breaks down under relaxed assumptions. For example, with three sellers no pure-strategy equilibrium exists in the basic version, and with price competition the incentive can reverse toward differentiation. [Inference] Later work generally shows that the clustering result is sensitive to the modeling assumptions.

**Key Points**

- Economic theory explained *outcomes* while operations research later prescribed *decisions*.
- Competitive location (Hotelling, Lösch) and hierarchical location (Christaller) re-emerged decades later as modern competitive and hierarchical facility models.

### Phase 3: Network and Discrete Optimization (1960s to 1970s)

#### Hakimi's Network Results

S. Louis Hakimi (1964, 1965) formulated the problems of locating one or more facilities on a network to minimize either the total weighted distance (the **median**) or the maximum distance (the **center**). His central results are:

- **Absolute median theorem:** for a network with node weights, there exists an optimal location of $p$ medians that is located at nodes of the network. This reduces a continuous problem on the network to a discrete search over nodes.
- **Absolute centers** can fall in the interior of edges, so the node-only result does not extend to the center problem. The $p$-center is therefore handled by considering points along edges.

The **node-optimality property** of the median is what made the p-median problem amenable to integer programming, because the candidate set is finite.

#### The p-Median Problem

ReVelle and Swain (1970) gave an integer-programming formulation of the p-median problem on a discrete candidate set:

$$\min \sum_{i \in I}\sum_{j \in J} h_i d_{ij} x_{ij}$$



$$\text{s.t.} \quad \sum_j x_{ij} = 1 \;\; \forall i, \quad x_{ij} \le y_j \;\; \forall i,j, \quad \sum_j y_j = p, \quad y_j \in \{0,1\}, \; x_{ij} \ge 0$$

They observed that the LP relaxation often yielded integer solutions on the instances they tested, a property that stimulated decades of research on strong relaxations and Lagrangian methods. The p-median remains NP-hard in general networks, so such integrality is common in practice but not guaranteed.

#### Fixed-Charge and Plant Location

The **uncapacitated fixed-charge facility location problem (UFLP)**, sometimes called the simple plant location problem, adds fixed opening costs $f_j$ and removes the cardinality constraint $\sum_j y_j = p$, letting the number of facilities emerge from the cost trade-off:

$$\min \sum_j f_j y_j + \sum_i \sum_j h_i c_{ij} x_{ij}$$

Early solution methods drew on branch-and-bound, with dual-ascent approaches (notably Erlenkotter's DUALOC, 1978) offering strong lower bounds. Warehouse location work by Kuehn and Hamburger (1963) introduced an influential heuristic for the capacitated warehouse problem.

#### Covering Models

Covering models arose from emergency-service planning, where the question is whether a demand can be reached within a time or distance standard.

| Model | Authors | Year | Idea |
| --- | --- | --- | --- |
| Location Set Covering Problem (LSCP) | Toregas, Swain, ReVelle, Bergman | 1971 | Minimize the number of facilities so that every demand is within coverage radius $R$ |
| Maximal Covering Location Problem (MCLP) | Church and ReVelle | 1974 | Given $p$ facilities, maximize the covered demand |
| p-Center (vertex and absolute) | Hakimi; Minieka | 1964-1970 | Minimize the maximum distance |

The LSCP formulation, with $N_i = \{j : d_{ij} \le R\}$, is

$$\min \sum_j y_j \quad \text{s.t.} \quad \sum_{j \in N_i} y_j \ge 1 \;\; \forall i, \quad y_j \in \{0,1\}$$

**Example: LSCP on a Small Instance**

Four demand nodes $1$ to $4$ and three candidate sites $A$, $B$, $C$ have coverage sets $N_1=\{A\}$, $N_2=\{A,B\}$, $N_3=\{B,C\}$, $N_4=\{C\}$.

| Constraint | Meaning |
| --- | --- |
| $y_A \ge 1$ | Node 1 is covered only by $A$ |
| $y_C \ge 1$ | Node 4 is covered only by $C$ |
| $y_A + y_B \ge 1$ | Node 2, already satisfied by $A$ |
| $y_B + y_C \ge 1$ | Node 3, already satisfied by $C$ |

**Output**

The minimum cover is $\{A, C\}$ with $2$ facilities, because nodes $1$ and $4$ each have a single covering site and the other nodes are then covered automatically.

#### Complexity

Kariv and Hakimi (1979) showed that the p-median and p-center problems on general networks are NP-hard. This theoretical result redirected research toward heuristics, relaxations, and special-structure (tree and path) algorithms. On trees, p-median problems are solvable in polynomial time by dynamic programming (Tamir, 1996, and earlier work by Goldman, 1971, for the 1-median).

### Phase 4: Extended Models and Computational Advances (1980s to 2000s)

As computing power grew and applications broadened, the literature extended the basic models in many directions.

| Extension | Representative idea | Typical logistics context |
| --- | --- | --- |
| Capacitated facility location | Facility capacities $K_j$; single-source or split assignment | Warehouses with throughput limits |
| Multi-commodity and multi-echelon | Several product flows across plant, DC, and customer tiers | Supply-chain network design |
| Hierarchical location | Facilities at several service levels with referral flows | Health care, postal systems |
| Competitive location | Facilities competing for market share (Hotelling lineage; later Huff-based models) | Retail, franchise siting |
| Hub location | Consolidation and transfer at hubs with discounted inter-hub transport (O'Kelly, 1986-87) | Airlines, express freight |
| Location-routing | Joint depot location and vehicle routing | Distribution and collection systems |
| Dynamic location | Multi-period planning | Phased network growth |
| Stochastic and robust location | Random or uncertain data | Demand and disruption risk |
| Undesirable and semi-obnoxious facilities | Maximin, maxisum, attraction-repulsion | Waste, hazmat, and energy facilities |

#### Hub Location

O'Kelly (1986, 1987) introduced the quadratic formulation of the single-allocation hub location problem, where flow between origin $i$ and destination $j$ travels via hubs $k$ and $m$ with inter-hub discount factor $\alpha < 1$:

$$\text{cost}_{ij} = w_{ij}\big( \chi\, d_{ik} + \alpha\, d_{km} + \delta\, d_{mj}\big)$$

Campbell (1994) and others later developed linearizations and alternative formulations, making hub location a standalone subfield.

#### Competitive Location and the Huff Model

Huff (1964) proposed a probabilistic spatial-interaction model in which the probability that customer $i$ patronizes facility $j$ is

$$P_{ij} = \frac{A_j / d_{ij}^{\lambda}}{\sum_k A_k / d_{ik}^{\lambda}}$$

where $A_j$ is an attractiveness measure and $\lambda$ a distance-decay parameter. This model, which has roots in gravity models of retail, became a core demand model in competitive facility location and market-area analysis.

#### Computational Developments

- **Lagrangian relaxation** (widely applied from the 1970s to 1980s) yielded strong bounds for p-median and capacitated problems.
- **Metaheuristics** (tabu search, simulated annealing, genetic algorithms, variable neighborhood search) gave practical solutions for large instances, with the Teitz-Bart interchange heuristic (1968) as a classical precursor for p-median.
- **Benders and branch-and-cut decomposition** exploited the structure of fixed-charge models.
- **Geographic Information Systems (GIS)** made it practical to compute realistic road-network distances and to visualize facility configurations.

#### Approximation Algorithms

From the late 1990s, theoretical computer science contributed constant-factor approximation algorithms for metric UFLP, using LP rounding, primal-dual, and local search techniques. A well-known line of results (Shmoys, Tardos, and Aardal, 1997; Jain and Vazirani, 2001; and subsequent improvements) established provable guarantees for the metric case. These results are for the metric version; the non-metric UFLP is much harder to approximate.

**Key Points**

- The 1980s to 2000s transformed location science from a set of isolated models into a toolkit of modular components that can be combined.
- Complexity theory explained why heuristics and relaxations were necessary.

### Phase 5: Uncertainty, Resilience, and Data-Driven Design (2000s to Present)

Modern work emphasizes that networks must perform under uncertainty, remain resilient to disruption, and satisfy sustainability and equity goals.

| Theme | Representative contributions | Notes |
| --- | --- | --- |
| Stochastic location | Two-stage and chance-constrained formulations; scenario-based methods | Reflects demand and cost randomness |
| Robust location | Minimax cost and regret criteria | Useful when distributions are unknown |
| Reliability and disruption | Snyder and Daskin (2005) reliability fixed-charge location; the PMP/UFLP with facility failures | Facilities fail with probability $q_j$ |
| Interdiction and fortification | Church, Scaparra, and others (early 2000s) | Protecting facilities against worst-case attacks |
| Sustainability and green logistics | Emissions, energy, and carbon costs in location objectives | Includes closed-loop and reverse logistics |
| Equity and justice | Equity measures for service and burden distribution | Links to desirable and undesirable facilities |
| Large-scale and data-driven | Real-time data, big-data demand estimation, GIS integration | Scale supports finer demand resolution |
| Healthcare and humanitarian logistics | Ambulance location, shelter and relief-distribution siting | Often combines covering, stochastic, and equity features |

**Example: Why Reliability Changed the Models**

Consider a customer served by a single facility with transport cost $c$ and failure probability $q$, with an emergency cost $e > c$ if the facility fails. The expected cost is

$$(1-q)\,c + q\,e = c + q\,(e - c)$$

A classical deterministic model ignores the second term. With a second backup facility at distance cost $c'$, assumed to fail independently with the same probability $q$, the expected cost becomes

$$(1-q)\,c + q\,(1-q)\,c' + q^2 e$$

For $c = 10$, $c' = 14$, $e = 100$, and $q = 0.1$, the single-facility cost is $0.9\cdot 10 + 0.1\cdot 100 = 19$, and the backed-up cost is $0.9\cdot 10 + 0.1\cdot 0.9 \cdot 14 + 0.01 \cdot 100 = 9 + 1.26 + 1 = 11.26$.

**Output**

Adding the backup lowers expected cost per customer from $19$ to $11.26$ under these assumptions. The independence assumption is a simplification, and correlated failures, such as regional disasters, would reduce the benefit. This reasoning explains why reliability-aware models often recommend more or differently placed facilities than classical models.

### Evolution of the Core Models

```mermaid
flowchart TD
    A["Fermat three-point problem"] --> B["Weber problem<br/>(weighted, planar)"]
    B --> C["Weiszfeld iteration"]
    B --> D["Hakimi network<br/>median and center"]
    D --> E["p-median integer program"]
    D --> F["p-center"]
    D --> G["Covering: LSCP, MCLP"]
    E --> H["Fixed-charge and capacitated<br/>plant location"]
    H --> I["Multi-echelon<br/>supply-chain network design"]
    E --> J["Hub location"]
    G --> K["Emergency and healthcare siting"]
    H --> L["Location-routing"]
    I --> M["Stochastic, robust, reliable<br/>network design"]
    N["Hotelling, Christaller, Lösch"] --> O["Competitive and hierarchical location"]
    O --> M
```

### Disciplinary Streams

Location science developed from several communities that overlapped only gradually.

| Stream | Core question | Principal tools |
| --- | --- | --- |
| Economics and geography | Why do activities locate where they do? | Equilibrium theory, spatial interaction, regional science |
| Operations research | Where should facilities be placed to optimize an objective? | Integer programming, network optimization, heuristics |
| Computational geometry | What is the structure of optimal planar solutions? | Voronoi diagrams, Steiner trees, geometric algorithms |
| Computer science | How hard is the problem and how well can it be approximated? | Complexity theory, approximation algorithms |
| Public-sector planning | How to site emergency, health, and environmental facilities? | Covering, equity, multi-objective models, GIS |
| Supply-chain management | How to design cost-effective, resilient logistics networks? | Network design, simulation, stochastic programming |

### Landmark References

The following works are commonly cited as foundational in the field. [Unverified] Exact bibliographic details should be confirmed against the original sources before formal citation.

- von Thünen, J. H., *Der isolierte Staat* (1826)
- Weber, A., *Über den Standort der Industrien* (1909)
- Hotelling, H., "Stability in Competition," *Economic Journal* (1929)
- Weiszfeld, E., "Sur le point pour lequel la somme des distances de n points donnés est minimum," *Tôhoku Mathematical Journal* (1937)
- Hakimi, S. L., "Optimum locations of switching centers and the absolute centers and medians of a graph," *Operations Research* (1964); "Optimum distribution of switching centers in a communication network and some related graph theoretic problems," *Operations Research* (1965)
- ReVelle, C. and Swain, R., "Central facilities location," *Geographical Analysis* (1970)
- Toregas, C., Swain, R., ReVelle, C., and Bergman, L., "The location of emergency service facilities," *Operations Research* (1971)
- Church, R. and ReVelle, C., "The maximal covering location problem," *Papers of the Regional Science Association* (1974)
- Kariv, O. and Hakimi, S. L., "An algorithmic approach to network location problems," *SIAM Journal on Applied Mathematics* (1979)
- O'Kelly, M. E., "The location of interacting hub facilities," *Transportation Science* (1986)
- Snyder, L. V. and Daskin, M. S., "Reliability models for facility location," *Transportation Science* (2005)

### Lessons for Modern Practice

- **Assumptions are inherited.** Euclidean distance, single-period planning, and known demand are artifacts of the historical development, so check whether they hold before using a classical model.
- **Models compose.** Most real supply-chain problems combine modules from several historical streams, such as fixed-charge costs, capacity limits, multi-echelon flows, and scenario-based uncertainty.
- **Complexity shapes methods.** NP-hardness explains why practitioners rely on relaxations, decomposition, and heuristics rather than brute-force search.
- **Descriptive and prescriptive theories complement one another.** Economic theory explains observed patterns that optimization models should be validated against.
- **Standards and objectives evolve.** Concerns such as resilience, emissions, and equity were largely absent from early models and are now first-order considerations.

```python
import numpy as np

def weiszfeld(points, weights, tol=1e-9, max_iter=1000):
    """Weber problem via the Weiszfeld iteration (starts at the centroid)."""
    points = np.asarray(points, dtype=float)
    weights = np.asarray(weights, dtype=float)
    x = (weights[:, None] * points).sum(axis=0) / weights.sum()
    for _ in range(max_iter):
        d = np.linalg.norm(points - x, axis=1)
        if np.any(d < 1e-12):          # iterate hit a demand point
            break
        w = weights / d
        x_new = (w[:, None] * points).sum(axis=0) / w.sum()
        if np.linalg.norm(x_new - x) < tol:
            x = x_new
            break
        x = x_new
    return x

pts = [(0, 0), (1, 0), (0, 1)]
wts = [1, 1, 1]
x = weiszfeld(pts, wts)
cost = sum(w * np.linalg.norm(np.array(p) - x) for p, w in zip(pts, wts))
print(np.round(x, 3), round(cost, 3))
```

Expected printed output (approximate, from the Fermat-point analysis above):



```
[0.211 0.211] 1.932
```

Numerical results may differ slightly in the last digits depending on tolerance and platform.

**Conclusion**

Location science grew from a 17th-century geometry puzzle into a mature, multidisciplinary field. Economic theorists asked why activities cluster where they do, operations researchers turned the question into prescriptive optimization models on networks, computer scientists explained the computational limits, and practitioners continually extended the models to match the realities of logistics: capacities, multiple echelons, competition, uncertainty, and disruption. Understanding this lineage helps in selecting the right model and in recognizing which of its inherited assumptions need to be relaxed for the problem at hand.

**Related Topics**

- Weber problem and Weiszfeld algorithm convergence
- Hakimi's node-optimality theorem for medians
- Covering models: LSCP, MCLP, and backup coverage
- Complexity of location problems and approximation algorithms
- Hub location and hub-and-spoke network design
- Competitive location and the Huff model
- Hierarchical and multi-echelon facility location
- Reliability, interdiction, and resilient network design
- Regional science and central place theory
- GIS in facility location analysis
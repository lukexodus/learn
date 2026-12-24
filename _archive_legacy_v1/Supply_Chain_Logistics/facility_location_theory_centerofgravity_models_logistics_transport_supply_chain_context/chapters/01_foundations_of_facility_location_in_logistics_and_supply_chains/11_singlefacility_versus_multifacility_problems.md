## Single-Facility Versus Multi-Facility Problems


A location problem is classified first by how many facilities must be placed. A **single-facility problem** has one location decision and no choice of which facility serves which customer. A **multi-facility problem** adds the choice of how many facilities to open and which customers each one serves. This changes the mathematics, the solution methods, and the economics, because the best number of facilities is a trade-off between transportation cost, fixed cost, inventory, and service level.

**Key Points**

- **Single-facility** models (Weber/Center-of-Gravity, network 1-median, 1-center) are small and often convex. The planar Euclidean case has a unique optimum and a reliable iterative algorithm.
- **Multi-facility** models add an **allocation** decision. The planar version (multi-Weber) is non-convex and NP-hard, and the discrete p-median and fixed-charge versions are also NP-hard.
- Multi-facility problems have two forms: facilities that each serve their own demand (location-allocation), and new facilities that exchange flow with each other (inter-facility interaction, which stays convex in the planar case).
- Adding facilities has diminishing returns in transportation cost, while fixed cost rises linearly and inventory rises roughly with the square root of the number of stocking locations under standard assumptions. The total cost curve is typically flat near its minimum.
- Heuristics such as Cooper's alternating method can stop at local optima, so multi-start is standard. Greedy construction can be materially suboptimal.
- Optimal solutions for $p$ and $p+1$ facilities are not necessarily nested. Building a network by adding one site at a time may not reach the best $(p+1)$-site design.
- A single-facility result is a useful baseline and starting point, but the extra facilities decide most of the real network design.

### Problem Definitions

Let $I$ be the set of demand points with weights $h_i$ (volume, or volume multiplied by a transport rate), $a_i$ the location of point $i$, and $X=\{x_1,\dots,x_p\}$ the set of facility locations.

| Dimension | Single-Facility ($p=1$) | Multi-Facility ($p>1$ or $p$ variable) |
| --- | --- | --- |
| Decisions | Location of one facility | Number of facilities, their locations, and demand allocation |
| Allocation | None (every customer goes to the one facility) | Customer-to-facility assignment, nearest or constrained |
| Planar convexity | Convex (Euclidean Weber objective) | Non-convex because of the minimum over facilities |
| Complexity | Polynomial to any accuracy | NP-hard (planar p-median, discrete p-median, fixed-charge models) |
| Local optima | None in the planar Euclidean case | Common |
| Role of fixed cost | Irrelevant to location | Central to deciding $p$ |
| Typical supply chain use | Central warehouse, single plant, emergency depot, baseline | Regional distribution network, multi-plant networks |

The **Center-of-Gravity Model** is the standard planar single-facility technique. It locates a facility at the volume-and-rate-weighted centroid of the demand and supply points. Strictly, the centroid minimizes the sum of weighted *squared* distances, and the exact minimizer of linear Euclidean transport cost (the Weber point) is found with the iterative Weiszfeld method.

Two different problems are called "multi-facility":

1. **Location-allocation (multiple servers):** each of the $p$ facilities serves a subset of customers, and facilities do not exchange flow with each other.
2. **Interacting new facilities:** several new facilities are placed simultaneously, and flow between them (for example, from a plant to a distribution center) affects their positions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img">
<title>Single-Facility and Multi-Facility Allocation (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Single-Facility and Multi-Facility Allocation (svg_diagram)</text>
<rect x="10" y="45" width="340" height="230" fill="none" stroke="currentColor" stroke-width="1.5" />
<g fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3">
<line x1="180" y1="165" x2="50" y2="215" />
<line x1="180" y1="165" x2="75" y2="235" />
<line x1="180" y1="165" x2="45" y2="250" />
<line x1="180" y1="165" x2="290" y2="85" />
<line x1="180" y1="165" x2="315" y2="105" />
<line x1="180" y1="165" x2="270" y2="100" />
<line x1="180" y1="165" x2="290" y2="225" />
<line x1="180" y1="165" x2="315" y2="245" />
<line x1="180" y1="165" x2="270" y2="250" />
</g>
<g fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5">
<circle cx="50" cy="215" r="5" /><circle cx="75" cy="235" r="5" /><circle cx="45" cy="250" r="5" />
<circle cx="290" cy="85" r="5" /><circle cx="315" cy="105" r="5" /><circle cx="270" cy="100" r="5" />
<circle cx="290" cy="225" r="5" /><circle cx="315" cy="245" r="5" /><circle cx="270" cy="250" r="5" />
</g>
<circle cx="180" cy="165" r="9" fill="currentColor" />
<text x="180" y="298" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Single facility (p = 1)</text>
<text x="180" y="314" text-anchor="middle" font-size="11" fill="currentColor">one location, no allocation decision</text>
<rect x="370" y="45" width="340" height="230" fill="none" stroke="currentColor" stroke-width="1.5" />
<g fill="none" stroke="currentColor" stroke-width="1">
<line x1="417" y1="233" x2="410" y2="215" />
<line x1="417" y1="233" x2="435" y2="235" />
<line x1="417" y1="233" x2="405" y2="250" />
<line x1="652" y1="97" x2="650" y2="85" />
<line x1="652" y1="97" x2="675" y2="105" />
<line x1="652" y1="97" x2="630" y2="100" />
<line x1="652" y1="240" x2="650" y2="225" />
<line x1="652" y1="240" x2="675" y2="245" />
<line x1="652" y1="240" x2="630" y2="250" />
</g>
<g fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5">
<circle cx="410" cy="215" r="5" /><circle cx="435" cy="235" r="5" /><circle cx="405" cy="250" r="5" />
<circle cx="650" cy="85" r="5" /><circle cx="675" cy="105" r="5" /><circle cx="630" cy="100" r="5" />
<circle cx="650" cy="225" r="5" /><circle cx="675" cy="245" r="5" /><circle cx="630" cy="250" r="5" />
</g>
<g fill="currentColor">
<rect x="411" y="227" width="12" height="12" />
<rect x="646" y="91" width="12" height="12" />
<rect x="646" y="234" width="12" height="12" />
</g>
<text x="540" y="298" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Multi-facility (p = 3)</text>
<text x="540" y="314" text-anchor="middle" font-size="11" fill="currentColor">locations plus allocation of demand</text>
</svg>

### Single-Facility Problems

**Planar formulations**

- **Weber (minisum) problem:**

$$\min_{x} \; \sum_{i=1}^{n} w_i \, \lVert x - a_i \rVert$$

The objective is convex, and strictly convex unless all points are collinear, so any local optimum is global. For more than a few points there is generally no closed form, so the Weiszfeld iteration is used:

$$x^{(k+1)} = \frac{\sum_i w_i a_i / d_i^{(k)}}{\sum_i w_i / d_i^{(k)}}, \qquad d_i^{(k)} = \lVert x^{(k)} - a_i \rVert$$

The update is undefined when an iterate coincides with a demand point. A common implementation practice is to start from the weighted centroid, which is almost never exactly on a demand point.

- **Weighted centroid (Center-of-Gravity):** $\bar{x} = \sum_i w_i a_{i}/\sum_i w_i$, exact for squared Euclidean distance and a fast approximation otherwise.
- **Rectilinear (Manhattan) median:** the objective separates by coordinate, and each optimal coordinate is a weighted median of the demand-point coordinates.
- **Minimax:** for Euclidean distance, the optimal point is the center of the smallest circle enclosing all demand points.

**Network formulations**

- **1-median:** by Hakimi's theorem, for nonnegative weights and edge lengths an optimal 1-median exists at a node, so every node can be evaluated.
- **1-center:** may lie in the interior of an edge (the absolute center).
- On a tree, the 1-median is the weighted centroid node, where no branch holds more than half of the total weight.

**Discrete formulation.** With a candidate list $J$, the single-facility problem is solved by enumeration. Evaluate the objective for every candidate and choose the best, at a cost proportional to $|I|\cdot|J|$ distance lookups.

**Typical single-facility applications.** A national spare-parts warehouse, a single production plant or cross-dock serving a compact region, an emergency or disaster-relief depot for a small area, and a baseline or starting point for larger designs.

**Limits.** The optimum can fall in a location that is far from every cluster (see the example below), and a single facility has long outbound distances in large regions, no regional redundancy, and no way to trade fixed cost against service.

### Multi-Facility Problems

#### Location-Allocation Structure

For $p$ facilities, each demand point must be assigned to a facility. The planar version is the **multi-Weber** (planar p-median) problem:

$$\begin{aligned}
\min_{\{x_j\},\{\alpha_{ij}\}} \quad & \sum_{i}\sum_{j=1}^{p} h_i\, \alpha_{ij}\, \lVert x_j - a_i \rVert \\
\text{s.t.} \quad & \sum_{j} \alpha_{ij} = 1 \quad \forall i, \qquad \alpha_{ij} \ge 0
\end{aligned}$$

Two facts drive the standard heuristic:

- For fixed facility locations, the best uncapacitated allocation sends each customer to its nearest facility.
- For a fixed allocation, the problem splits into $p$ independent single-facility Weber problems.

**Cooper's alternating location-allocation heuristic**

1. Choose initial facility locations.
2. Allocate every demand point to its nearest facility.
3. Re-locate each facility by solving a single-facility problem for its assigned customers.
4. Repeat steps 2 and 3 until allocations stop changing.

Each iteration cannot increase the objective, so the method converges to a local optimum. Which local optimum depends on the starting locations, so the procedure is run from many starts. With squared Euclidean distance, the re-location step is a weighted centroid and the procedure is the same as Lloyd's k-means algorithm.

**Complexity.** The planar Euclidean p-median problem is NP-hard (Megiddo and Supowit), as is the discrete and network p-median problem (Kariv and Hakimi).

#### Discrete Multi-Facility Formulations

With sites $j\in J$, binary $y_j$ (site opened), and $x_{ij}$ the share of demand $i$ served by site $j$:

*p-median (fixed number of facilities):*

$$\begin{aligned}
\min \quad & \sum_i \sum_j h_i d_{ij} x_{ij} \\
\text{s.t.} \quad & \sum_j x_{ij} = 1 \;\; \forall i, \qquad x_{ij} \le y_j \;\; \forall i,j, \qquad \sum_j y_j = p
\end{aligned}$$

*Uncapacitated fixed-charge facility location (UFLP):* add $\sum_j f_j y_j$ to the objective and drop the constraint on $p$. Here the model chooses $p$ itself.

*Capacitated variant (CFLP):* add $\sum_i h_i x_{ij} \le K_j y_j$ for every site $j$. With $x_{ij}\in\{0,1\}$ (single sourcing), allocation becomes a generalized assignment problem.

Capacity changes the structure of the problem, because customers can no longer simply choose the nearest open facility. The allocation step in Cooper's heuristic then becomes a transportation problem.

#### Interacting New Facilities

When $m$ new facilities (for example, plants and distribution centers) exchange flow with demand points and with each other:

$$\min_{x_1,\dots,x_m} \; \sum_{j=1}^{m}\sum_{i=1}^{n} w_{ji}\, \lVert x_j - a_i \rVert \;+\; \sum_{j<k} v_{jk}\, \lVert x_j - x_k \rVert$$

Here $w_{ji}$ is the flow between new facility $j$ and existing point $i$, and $v_{jk}$ is the flow between new facilities $j$ and $k$. This problem is convex and can be solved by Weiszfeld-type iterations. For rectilinear distance it separates by coordinate into linear programs. It differs from location-allocation in that the assignment of customers is fixed by the flow data, not chosen by the model.

#### Solution Methods

| Method | Applies To | Notes |
| --- | --- | --- |
| Weiszfeld iteration | Single-facility planar Euclidean | Converges to the global optimum; needs care at demand points |
| Weighted median | Single-facility planar rectilinear | Closed form |
| Cooper alternating heuristic (with multi-start) | Planar multi-facility | Local optima; solution quality depends on starts |
| Greedy ADD / DROP | Discrete | Fast construction; no general optimality guarantee |
| Vertex substitution (Teitz and Bart) | Discrete p-median | Swaps sites until no swap improves the solution; reaches a local optimum |
| Lagrangian relaxation and branch and bound | Discrete | Provides bounds and exact solutions for moderate sizes |
| MILP solvers with strong linking constraints ($x_{ij}\le y_j$) | UFLP, CFLP, p-median | Routine for mid-sized instances; performance varies by solver and data |
| Metaheuristics (tabu search, simulated annealing, genetic algorithms) | Large instances | No proof of optimality |

#### Why the Number of Facilities Is a Decision

Adding a facility changes several cost components in opposite directions:

| Component | Effect of Adding Facilities | Typical Shape |
| --- | --- | --- |
| Fixed facility cost | Increases | Linear in $p$ (concave if economies of scale apply) |
| Outbound transportation | Decreases | Diminishing returns |
| Inbound transportation | Increases | Smaller, less consolidated inbound shipments |
| Safety stock and inventory | Increases | Roughly proportional to $\sqrt{p}$ (square-root law) |
| Delivery time and service level | Improves | Diminishing returns |

The **square-root law of inventory** states that, for identical uncorrelated demand at each stocking location and a constant service level, total safety stock scales with the square root of the number of locations. Consolidating four stocking locations into one therefore reduces safety stock by about 50%.

**Continuous approximation.** For demand spread uniformly over a region of area $A$ and $p$ facilities serving compact, regular cells, the average distance to the nearest facility is approximately

$$\bar{d} \approx k \sqrt{A/p}$$

with $k \approx 0.383$ for square cells and $k \approx 0.377$ for hexagonal cells, assuming straight-line distance. Real road distances are larger by a circuity factor, often cited between 1.2 and 1.3 [Inference: the value varies by region and should be calibrated]. With annual demand $D$ and transport rate $r$ per unit-distance, a total cost model is

$$TC(p) = F p + a\sqrt{p} + \frac{b}{\sqrt{p}}, \qquad b = r\,D\,k\sqrt{A}$$

where $F$ is fixed cost per facility and $a$ is the inventory cost with one stocking location. Without the inventory term, setting the derivative to zero gives

$$p^* = \left(\frac{b}{2F}\right)^{2/3}$$

This approximation is useful for early estimation of the right order of magnitude of $p$, but it assumes uniform demand density and regular service areas.

### Worked Example: From One Facility to Several (Planar)

**Example**

Twelve demand points (coordinates in km, annual weights), arranged as three clusters plus two scattered points. Transport cost is 100 monetary units (MU) per weight-unit per km, and each facility has an annual fixed cost of 150,000 MU.

| Point | $(x,y)$ | Weight | Point | $(x,y)$ | Weight |
| --- | --- | --- | --- | --- | --- |
| P1 | (10, 15) | 20 | P7 | (92, 90) | 25 |
| P2 | (18, 25) | 30 | P8 | (85, 15) | 30 |
| P3 | (12, 32) | 15 | P9 | (75, 25) | 20 |
| P4 | (20, 12) | 25 | P10 | (92, 30) | 25 |
| P5 | (80, 85) | 40 | P11 | (48, 92) | 10 |
| P6 | (88, 76) | 35 | P12 | (50, 55) | 15 |

```python
import math, itertools

# (x_km, y_km, annual weight)
pts = [(10, 15, 20), (18, 25, 30), (12, 32, 15), (20, 12, 25),
       (80, 85, 40), (88, 76, 35), (92, 90, 25),
       (85, 15, 30), (75, 25, 20), (92, 30, 25),
       (48, 92, 10), (50, 55, 15)]
RATE = 100          # cost per weight-unit per km
FIXED = 150_000     # annual fixed cost per facility

def dist(p, q):
    return math.hypot(p[0] - q[0], p[1] - q[1])

def weber(cluster):
    """Weiszfeld iteration started at the cluster's weighted centroid."""
    W = sum(w for _, _, w in cluster)
    x = sum(a * w for a, _, w in cluster) / W
    y = sum(b * w for _, b, w in cluster) / W
    for _ in range(2000):
        ds = [max(dist((x, y), (a, b)), 1e-9) for a, b, _ in cluster]
        den = sum(w / d for (_, _, w), d in zip(cluster, ds))
        nx = sum(a * w / d for (a, _, w), d in zip(cluster, ds)) / den
        ny = sum(b * w / d for (_, b, w), d in zip(cluster, ds)) / den
        done = math.hypot(nx - x, ny - y) < 1e-7
        x, y = nx, ny
        if done:
            break
    return (x, y)

def wdist(centers):
    return sum(w * min(dist((a, b), c) for c in centers) for a, b, w in pts)

def cooper(centers):
    """Alternating allocation / single-facility Weber re-location."""
    centers = list(centers)
    for _ in range(100):
        groups = [[] for _ in centers]
        for a, b, w in pts:
            j = min(range(len(centers)), key=lambda k: dist((a, b), centers[k]))
            groups[j].append((a, b, w))
        new = [weber(g) if g else c for g, c in zip(groups, centers)]
        if all(dist(n, o) < 1e-6 for n, o in zip(new, centers)):
            break
        centers = new
    return centers, wdist(centers)

# Effect of the starting solution (p = 3)
for name, start in (("poor start (all in west)", [(5.5, 5.5), (25.5, 25.5), (35.5, 35.5)]),
                    ("spread start", [(15.5, 20.5), (85.5, 80.5), (85.5, 20.5)])):
    c, k = cooper(start)
    print(f"p=3 {name:25s}: weighted distance = {k:8.0f}  centers = "
          f"{[(round(x, 1), round(y, 1)) for x, y in sorted(c)]}")

# Multi-start over every set of p demand points used as initial centers
print("\n p  weighted dist.  transport cost   fixed cost   total cost")
best_total = None
for p in range(1, 7):
    best = min((cooper([(a, b) for a, b, _ in S]) for S in itertools.combinations(pts, p)),
               key=lambda r: r[1])
    transport, fixed = RATE * best[1], FIXED * p
    total = transport + fixed
    if best_total is None or total < best_total[1]:
        best_total = (p, total)
    print(f" {p}  {best[1]:13.0f}  {transport:14,.0f}  {fixed:11,.0f}  {total:11,.0f}")
print(f"\nLowest total cost at p = {best_total[0]}")
```

**Output**



```
p=3 poor start (all in west)  : weighted distance =     6286  centers = [(18.0, 25.0), (20.0, 12.0), (85.2, 74.3)]
p=3 spread start              : weighted distance =     3107  centers = [(17.1, 23.3), (80.0, 85.0), (84.6, 19.7)]

 p  weighted dist.  transport cost   fixed cost   total cost
 1          12428        1,242,764      150,000    1,392,764
 2           6658          665,780      300,000      965,780
 3           3107          310,738      450,000      760,738
 4           2471          247,098      600,000      847,098
 5           2050          204,952      750,000      954,952
 6           1654          165,448      900,000    1,065,448

Lowest total cost at p = 3
```

**Interpretation**

- **Starting solution matters.** With $p=3$, a start that places all initial centers in the west converges to a local optimum with weighted distance 6286, about twice the 3107 reached from a spread start. Multi-start (here, using every combination of demand points as initial centers) is therefore standard. The results are the best found, not a proof of global optimality.
- **Diminishing returns.** The transport cost saved by each added facility is 576,984 (1 to 2), 355,042 (2 to 3), 63,640 (3 to 4), 42,146 (4 to 5), and 39,504 (5 to 6). A new facility pays for itself only while the saving exceeds the 150,000 fixed cost, so the total cost is lowest at $p=3$, matching the three visible clusters.
- **Single-facility baseline.** The single-facility optimum (weighted distance 12,428) sits in the middle of the region, far from every cluster. Its location is mathematically optimal but has the lowest service quality of the designs shown.
- The exact iteration behavior, trailing digits, and ties may vary slightly with floating-point details and tolerances.

### Worked Example: Discrete Multi-Facility Selection

**Example**

Using the same twelve points as candidate sites (a stand-in for a real candidate list), solve the discrete p-median problem exactly by enumeration and compare it with a greedy ADD heuristic (add the site that most reduces cost at each step).

```python
import math, itertools

pts = [(10, 15, 20), (18, 25, 30), (12, 32, 15), (20, 12, 25),
       (80, 85, 40), (88, 76, 35), (92, 90, 25),
       (85, 15, 30), (75, 25, 20), (92, 30, 25),
       (48, 92, 10), (50, 55, 15)]
n = len(pts)
D = [[math.hypot(pts[i][0] - pts[j][0], pts[i][1] - pts[j][1]) for j in range(n)] for i in range(n)]

def cost(S):
    return sum(pts[i][2] * min(D[i][j] for j in S) for i in range(n))

def name(S):
    return "{" + ",".join(f"P{j + 1}" for j in sorted(S)) + "}"

print("Candidate sites = the 12 demand points; weighted Euclidean distance")
print(" p  exact optimum            cost    greedy ADD                cost    gap")
chosen, prev_opt = [], None
for p in range(1, 7):
    opt = min(itertools.combinations(range(n), p), key=cost)
    j = min((j for j in range(n) if j not in chosen), key=lambda j: cost(chosen + [j]))
    chosen.append(j)
    gap = (cost(chosen) - cost(opt)) / cost(opt)
    nested = "" if prev_opt is None else ("  nested" if set(prev_opt) <= set(opt) else "  NOT nested")
    print(f" {p}  {name(opt):22s} {cost(opt):7.0f}    {name(chosen):22s} {cost(chosen):7.0f}  {gap:5.1%}{nested}")
    prev_opt = opt
```

**Output**



```
Candidate sites = the 12 demand points; weighted Euclidean distance
 p  exact optimum            cost    greedy ADD                cost    gap
 1  {P12}                    12976    {P12}                    12976   0.0%
 2  {P2,P6}                   6690    {P5,P12}                  9096  36.0%  NOT nested
 3  {P2,P5,P8}                3130    {P2,P5,P12}               5395  72.3%  NOT nested
 4  {P2,P5,P8,P12}            2494    {P2,P5,P8,P12}            2494   0.0%  nested
 5  {P2,P5,P6,P8,P12}         2072    {P2,P5,P6,P8,P12}         2072   0.0%  nested
 6  {P2,P5,P6,P8,P10,P12}     1659    {P2,P5,P6,P8,P10,P12}     1659   0.0%  nested
```

**Interpretation**

- **Non-nested optima.** The optimal 2-site solution {P2, P6} is not contained in the optimal 3-site solution {P2, P5, P8}. A network built by repeatedly adding "the best next site" cannot reach the best $p=2$ or $p=3$ designs here.
- **Greedy gaps.** The greedy solution is 36.0% above the optimum at $p=2$ and 72.3% above at $p=3$, then matches the optimum from $p=4$. Greedy has no general optimality guarantee, so it is normally followed by an interchange (vertex-substitution) improvement step.
- **Discretization cost.** The best discrete 2-site cost (6,690) is about 0.5% above the planar continuous result (6,658) from the first example, and the 3-site cost (3,130) is about 0.7% above 3,107. The restriction to a candidate list costs little here because the candidates lie near the cluster centers. This depends on the candidate list and is not guaranteed in general.
- The single-site discrete optimum (P12 at (50, 55)) is a candidate-limited result, because the planar optimum at (65.0, 47.9) is not on the list.

### Worked Example: Estimating the Number of Facilities

**Example**

A region of 160,000 km² with annual demand of 400,000 tonnes, transport cost of 0.08 MU per tonne-km, fixed cost of 150,000 MU per facility per year, and inventory cost of 300,000 MU for a single stocking location that scales with $\sqrt{p}$. Use $k=0.38$.

```python
import math

A = 160_000      # service region area, km^2
D = 400_000      # annual demand, tonnes
r = 0.08         # transport cost per tonne-km (monetary units)
k = 0.38         # mean-distance constant for compact service cells
F = 150_000      # annual fixed cost per facility
a = 300_000      # inventory cost with a single stocking location (scales with sqrt(p))

b = r * D * k * math.sqrt(A)          # transport cost coefficient: b / sqrt(p)

def parts(p):
    return F * p, a * math.sqrt(p), b / math.sqrt(p)

print(" p    fixed   inventory   transport       total")
best = None
for p in range(1, 11):
    f, inv, tr = parts(p)
    tot = f + inv + tr
    if best is None or tot < best[1]:
        best = (p, tot)
    print(f"{p:2d} {f:8,.0f} {inv:11,.0f} {tr:11,.0f} {tot:11,.0f}")
print(f"Best integer p (fixed + inventory + transport): {best[0]}")

p_no_inv = (b / (2 * F)) ** (2 / 3)
print(f"Continuous optimum ignoring inventory: p* = {p_no_inv:.2f}")
```

**Output**



```
 p    fixed   inventory   transport       total
 1  150,000     300,000   4,864,000   5,314,000
 2  300,000     424,264   3,439,367   4,163,631
 3  450,000     519,615   2,808,232   3,777,847
 4  600,000     600,000   2,432,000   3,632,000
 5  750,000     670,820   2,175,247   3,596,067
 6  900,000     734,847   1,985,720   3,620,567
 7 1,050,000     793,725   1,838,419   3,682,145
 8 1,200,000     848,528   1,719,684   3,768,212
 9 1,350,000     900,000   1,621,333   3,871,333
10 1,500,000     948,683   1,538,132   3,986,815
Best integer p (fixed + inventory + transport): 5
Continuous optimum ignoring inventory: p* = 6.41
```

**Interpretation**

- Ignoring inventory suggests about 6.4 facilities. Including the square-root inventory term lowers the best integer value to 5, because inventory grows as facilities are added.
- The total cost curve is flat near the optimum. The designs with $p=4$ and $p=6$ cost about 1.0% and 0.7% more than $p=5$, so other criteria (delivery time, resilience, available sites, labor markets) can reasonably break the tie.
- This is a screening estimate based on uniform demand and regular cells. Actual designs need a location model with real demand, sites, and road distances.

### Choosing the Problem Form

```mermaid
flowchart TD
    A["Define scope and decision stage"] --> B{"Is the number of facilities fixed at one?"}
    B -- Yes --> C["Single-facility model: Weber or COG, network 1-median, discrete evaluation"]
    B -- No --> D{"Do new facilities exchange flow with each other?"}
    D -- Yes --> E["Interacting multi-facility model: convex, with inter-facility flow terms"]
    D -- No --> F{"Is a finite list of candidate sites available?"}
    F -- Yes --> G["Discrete p-median, UFLP, or CFLP via MILP or heuristics"]
    F -- No --> H["Planar location-allocation: Cooper heuristic with multi-start"]
    H --> I["Snap results to real sites and re-evaluate on network distances"]
    I --> G
    C --> J["Compare values of p on total cost, service, and risk"]
    E --> J
    G --> J
    J --> K["Select design and run sensitivity analysis on demand, costs, and p"]
```

| Situation | Preferred Form | Reason |
| --- | --- | --- |
| One central depot for a compact region | Single-facility | No allocation decision, closed-form or iterative solution |
| Early screening of how many regional facilities are needed | Continuous approximation, planar multi-facility | Fast order-of-magnitude estimate |
| Choosing among zoned, available warehouse sites with fixed costs | Discrete UFLP or CFLP | Handles fixed charges and capacities |
| Plants and distribution centers that ship to each other | Interacting multi-facility | Inter-facility flow determines positions |
| Large instances beyond exact solvers | Heuristics with multi-start | Practical solution quality without a proof of optimality |

### Practical Considerations and Common Pitfalls

- **Treating the single-facility optimum as a network design.** It is a baseline. Compare service levels and costs against multi-facility alternatives before choosing.
- **Running a location-allocation heuristic once.** Use multiple starts, and keep the best result. Compare the best result with a different method (for example, a MILP) when instance size permits.
- **Building the network by adding one site at a time.** Optimal solutions for $p$ and $p+1$ facilities are not necessarily nested, so re-solve for each $p$.
- **Ignoring the cost of additional facilities beyond fixed cost.** Add inventory, inbound consolidation loss, management overhead, and lease or labor effects.
- **Assuming linear costs.** Facility cost often has economies of scale, and transport cost has tapering rates. Concave costs favor fewer, larger facilities.
- **Skipping capacity.** Without capacity constraints, every customer goes to its nearest open facility, which may overload attractive sites.
- **Over-trusting the continuous approximation.** It assumes uniform demand, regular cells, and a constant circuity factor. Check it against a model with real data.
- **Forgetting that the cost curve is flat near the optimum.** Use secondary criteria such as service time, risk, and flexibility to choose among near-equal values of $p$.
- **Not testing robustness.** Re-run the analysis under demand growth, rate changes, and facility disruption scenarios. Solver behavior and heuristic outcomes can vary with software version and settings.

**Conclusion**

Single-facility problems are small, often convex, and well understood, and they serve as a baseline and as the building block for larger models. Multi-facility problems add allocation and the choice of $p$. They are non-convex or combinatorial, depend on heuristics or integer programming, and make the trade-off between transportation, fixed cost, inventory, and service the central question. Effective practice combines a quick continuous estimate of the right number of facilities, a multi-start or exact discrete model with real candidate sites, and sensitivity analysis on cost and demand, because the total cost curve is usually flat near its minimum.

**Related Topics**

- Weiszfeld algorithm and the Weber problem
- Cooper's location-allocation heuristic and k-means connections
- p-median, UFLP, and CFLP formulations
- Vertex-substitution and Lagrangian relaxation methods
- Multi-facility Weber problems with inter-facility flows
- Continuous approximation models for network design
- Risk pooling and the square-root law of inventory
- Capacitated and single-sourcing location models
- Multi-echelon network design (plants, regional DCs, local hubs)
- Dynamic and phased facility opening
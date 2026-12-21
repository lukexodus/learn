## Minisum Versus Minimax Versus Covering Objectives


Every facility location model encodes a judgment about what a "good" network is. The **objective function** states that judgment mathematically. Minisum objectives minimize total (or average) weighted distance, which favors overall efficiency. Minimax objectives minimize the worst-case distance, which favors the least-served customer. Covering objectives require or reward service within a distance or time threshold, which favors compliance with a service standard. The three often select different networks from the same data.

**Key Points**

- **Minisum** (median-type) models minimize $\sum_i h_i d_i$. They align with total transport cost and are the default for cost-driven supply chain design.
- **Minimax** (center-type) models minimize $\max_i d_i$. They guarantee a worst-case distance or time and give equitable access, but they are driven by the single farthest demand point and can be costly overall.
- **Covering** models count demand served within a radius or time limit $R$. They either minimize the facilities needed for full coverage (set covering) or maximize coverage for a fixed number of facilities (maximal covering).
- The three are related. The p-center problem is the smallest radius $R$ for which a covering problem with $p$ facilities is feasible, and covering is a minisum problem with a step-function distance penalty.
- A single-facility minisum solution sits at a median. A minimax solution sits at a midpoint between extremes. An outlier demand point barely moves the median but moves the minimax solution a great deal.
- Real designs often combine objectives through constraints (cost minimization subject to a coverage standard), weighted sums, or lexicographic ordering.
- Objective choice changes the answer. Reporting average time, maximum time, and coverage together for any candidate design is good practice, whichever objective was optimized.

### Objectives as Value Judgments

Let $I$ be the set of demand points with weights $h_i$ (demand volume, or volume multiplied by transport rate), $X$ the set of selected facilities, and $d_i(X) = \min_{x \in X} d(a_i, x)$ the distance from demand point $i$ to its nearest facility. Distance may be physical distance, travel time, or cost.

| Objective Family | Mathematical Form | What It Values | Typical Supply Chain Meaning |
| --- | --- | --- | --- |
| Minisum | $\min_X \sum_i h_i\, d_i(X)$ | Efficiency (average outcome) | Total transportation cost or demand-weighted delivery time |
| Minimax | $\min_X \max_i\, w_i\, d_i(X)$ | Equity (worst-off customer) | Guaranteed maximum delivery time |
| Covering | $\min |X|$ s.t. $d_i(X) \le R\ \forall i$, or $\max \sum_{i:\,d_i(X) \le R} h_i$ | Standards (threshold compliance) | Share of demand reachable within a time commitment |

All three can be written as special cases of a penalty form $\min_X \sum_i h_i\,\phi(d_i(X))$ or its worst-case limit:

| Penalty $\phi(d)$ | Resulting Model |
| --- | --- |
| $\phi(d) = d$ | Minisum (median) |
| $\phi(d) = d^2$ | Weighted least-squares (the Center-of-Gravity solution in the plane, the weighted centroid) |
| $\phi(d) = \mathbb{1}[d > R]$ | Maximal covering (minimizes uncovered demand) |
| $\max_i$ instead of $\sum_i$ | Minimax (center) |

The weighted centroid used by the **Center-of-Gravity Model** minimizes the sum of weighted *squared* distances. It lies between the median and the center in how strongly it reacts to far-away points. Squaring penalizes large distances more than the median does, but not as completely as the max does.

A related view uses the $\ell_q$ norm of the distance vector:

$$\left(\sum_i h_i\, d_i^{\,q}\right)^{1/q}$$

Here $q=1$ is the median objective, and as $q \to \infty$ the expression approaches the maximum, which is the center objective.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Minisum, Minimax, and Covering Placement on a Line (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Minisum, Minimax, and Covering Placement on a Line (svg_diagram)</text>
<line x1="40" y1="160" x2="680" y2="160" stroke="currentColor" stroke-width="2" />
<g fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5">
<circle cx="80" cy="160" r="6" />
<circle cx="110" cy="160" r="6" />
<circle cx="140" cy="160" r="6" />
<circle cx="170" cy="160" r="6" />
<circle cx="640" cy="160" r="6" />
</g>
<text x="125" y="182" text-anchor="middle" font-size="11" fill="currentColor">demand cluster</text>
<text x="640" y="182" text-anchor="middle" font-size="11" fill="currentColor">remote outlier</text>
<line x1="140" y1="100" x2="140" y2="154" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<rect x="133" y="86" width="14" height="14" fill="currentColor" />
<text x="140" y="62" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Minisum</text>
<text x="140" y="77" text-anchor="middle" font-size="11" fill="currentColor">x = 140 (median)</text>
<line x1="360" y1="100" x2="360" y2="154" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<path d="M360,84 L368,93 L360,102 L352,93 Z" fill="currentColor" />
<text x="360" y="62" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Minimax</text>
<text x="360" y="77" text-anchor="middle" font-size="11" fill="currentColor">x = 360 (midpoint of extremes)</text>
<polygon points="125,194 119,206 131,206" fill="currentColor" />
<path d="M65,216 L65,226 L185,226 L185,216" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="246" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Covering (R = 60)</text>
<text x="125" y="261" text-anchor="middle" font-size="11" fill="currentColor">x = 125 covers 4 of 5 points</text>

<text x="360" y="288" text-anchor="middle" font-size="11" fill="currentColor">Five equal-weight demand points at x = 80, 110, 140, 170, 640</text>

</svg>

**Example: outlier sensitivity on a line.** Five equal-weight points sit at 0, 1, 2, 3, and 100, and one facility is to be placed:

| Placement | Location | Total Distance | Maximum Distance |
| --- | --- | --- | --- |
| Minisum optimum (median) | 2 | 102 | 98 |
| Minimax optimum (midpoint of 0 and 100) | 50 | 244 | 50 |

The median ignores the exact position of the outlier, as long as it remains on the same side. The center moves to the midpoint of the extremes and sits far from four of the five points.

### Minisum (Median) Objectives

**Definition.** Minimize total or average weighted distance:

$$\min_X \sum_{i \in I} h_i \, d_i(X)$$

**Variants**

- **Weber problem (planar, one facility):** minimize $\sum_i w_i \lVert x - a_i \rVert$. The objective is convex, and the Weiszfeld iteration converges to the optimum when no iterate coincides with a demand point.
- **Network 1-median / p-median:** minimize weighted shortest-path distances. By Hakimi's theorem, for nonnegative weights and edge lengths, an optimal p-median solution exists using only nodes. This makes the discrete formulation exact for the network median problem.
- **Discrete p-median:**

$$\begin{aligned}
\min \quad & \sum_i \sum_j h_i d_{ij} x_{ij} \\
\text{s.t.} \quad & \sum_j x_{ij} = 1 \quad \forall i \\
& x_{ij} \le y_j \quad \forall i, j \\
& \sum_j y_j = p, \quad y_j \in \{0,1\}, \; x_{ij} \ge 0
\end{aligned}$$

- **Uncapacitated fixed-charge facility location (UFLP):** the same structure with $\sum_j f_j y_j$ added to the objective and the constraint $\sum_j y_j = p$ removed. This is a minisum objective that prices facilities as well as transportation, so it is the usual form of total-cost network design.

**Properties**

- Weights matter. High-volume customers pull facilities toward them.
- Moving one far, low-weight point changes the solution little.
- For a single facility on a tree network, the median is the weighted centroid node: no branch carries more than half of the total weight.
- The p-median problem is NP-hard on general networks. Mid-sized instances are routinely solved with mixed-integer programming, Lagrangian relaxation, and vertex-substitution heuristics.

**Strengths and limits**

| Strengths | Limits |
| --- | --- |
| Matches linear transportation cost directly | A remote, low-volume customer can receive very poor service |
| Stable against outliers and small data errors | Averages hide the distribution of service |
| Mature algorithms and solver support | No guarantee on worst-case delivery time |
| Extends naturally to fixed charges, capacities, and multi-echelon structures | Solution can be sensitive to demand weights |

### Minimax (Center) Objectives

**Definition.** Minimize the maximum (optionally weighted) distance from any demand point to its nearest facility:

$$\min_X \max_{i \in I} \, w_i \, d_i(X)$$

**Variants**

- **Planar 1-center:** equivalent to finding the center of the smallest circle enclosing the demand points in the Euclidean case. It is determined by two or three extreme points, so interior points have no influence.
- **Network center:** the **vertex center** restricts facilities to nodes. The **absolute center** allows points along edges and may have a strictly smaller radius than the best vertex center. Unlike the median, the center does not satisfy a node-optimality property.
- **Discrete p-center:**

$$\begin{aligned}
\min \quad & z \\
\text{s.t.} \quad & \sum_j x_{ij} = 1, \quad x_{ij} \le y_j \quad \forall i, j \\
& \sum_j y_j = p \\
& z \ge \sum_j w_i d_{ij} x_{ij} \quad \forall i
\end{aligned}$$

**Properties**

- The solution is determined by the worst-served demand point. Adding or removing a remote point can change the entire network.
- p-center problems are NP-hard. For metric distances, a 2-approximation algorithm exists, and obtaining a better guarantee in polynomial time is NP-hard (Hsu and Nemhauser).
- Weights $w_i$ are typically priority or urgency factors rather than demand volumes, because minimax ignores volume otherwise.
- Because maximum time can be tied across many solutions, a **lexicographic minimax** extension is common: after minimizing the maximum, minimize the second-largest, and so on.

**Strengths and limits**

| Strengths | Limits |
| --- | --- |
| Guarantees a worst-case distance or time | Dominated by the single farthest or most remote customer |
| Reflects equity and universal service requirements | Can produce high average cost and low efficiency |
| Suited to emergency and life-critical supply | Ignores demand volume unless weights are used |
| Closely tied to covering through a threshold radius | Sensitive to data errors for extreme points |

### Covering Objectives

**Definition.** A demand point $i$ is *covered* by site $j$ if $d_{ij} \le R$, where $R$ is the coverage radius or time standard. The coverage set is $N_i = \{ j \in J : d_{ij} \le R \}$.

**Location Set Covering Problem (LSCP).** Minimize the number of facilities (or fixed cost) such that every demand point is covered:

$$\min \sum_j f_j y_j \quad \text{s.t.} \quad \sum_{j \in N_i} y_j \ge 1 \;\; \forall i, \quad y_j \in \{0,1\}$$

**Maximal Covering Location Problem (MCLP).** With a facility budget $p$, maximize covered demand:

$$\begin{aligned}
\max \quad & \sum_i h_i z_i \\
\text{s.t.} \quad & z_i \le \sum_{j \in N_i} y_j \quad \forall i \\
& \sum_j y_j = p, \quad y_j, z_i \in \{0,1\}
\end{aligned}$$

**Extensions**

| Extension | Idea |
| --- | --- |
| Tiered coverage | Two radii $R_1 < R_2$, such as 80% of demand within $R_1$ and all demand within $R_2$ |
| Gradual (decaying) coverage | Coverage value falls from 1 to 0 as $d_{ij}$ moves from $R_1$ to $R_2$ instead of a hard cutoff |
| Backup coverage | Maximize the demand covered at least twice, subject to full single coverage |
| Probabilistic or expected coverage | Account for the probability that a facility or server is unavailable (for example, the MEXCLP model of Daskin) |
| Cost-constrained covering | Minimize total cost subject to coverage of at least a fraction $\theta$ of demand |

**Properties**

- Both LSCP and MCLP are NP-hard. LP relaxations of LSCP are often close to integral on practical instances, though this is instance dependent.
- The result is highly sensitive to the chosen $R$. A small change in $R$ can change the number of facilities required.
- Covering is **binary**: a customer just inside $R$ counts the same as one at the facility, and a customer just outside counts the same as one very far away. This "cliff effect" ignores service quality beyond the threshold, so tie-breaking by a minisum term or gradual coverage is a standard remedy.

**Strengths and limits**

| Strengths | Limits |
| --- | --- |
| Directly encodes service-level commitments and regulations | Sensitive to the choice of $R$ |
| Easy to explain to non-technical stakeholders | Ignores service quality inside and outside the radius |
| Solutions are often cost-efficient for a given standard | May leave a small, hard-to-reach demand share very poorly served |
| Naturally combines with cost constraints | Binary demand classification can discard useful distance information |

### Relationships Between the Three Objectives

**Covering and center.** Let $R^*(p)$ be the optimal p-center value. For any radius $R$, the LSCP with threshold $R$ can be solved with at most $p$ facilities if and only if $R \ge R^*(p)$. A p-center problem can therefore be solved by searching over the distinct values in the distance matrix for the smallest feasible $R$, solving a covering problem at each step (binary search).

**Covering and minisum.** Maximal covering is a minisum problem in which the distance penalty is a step function, with zero cost inside $R$ and a fixed cost outside it.

**Trade-offs and multi-objective methods.** Optimizing one objective generally worsens another. Common ways to combine them:

| Method | Formulation | Behavior |
| --- | --- | --- |
| Constraint-based (epsilon-constraint) | Minimize average time subject to $\max_i d_i \le \varepsilon$ | Finds trade-off solutions across a range of $\varepsilon$, including ones weighted sums can miss |
| Weighted sum (centdian-style) | $\min\ \lambda \cdot \overline{d} + (1-\lambda) \cdot \max_i d_i$ | Simple, but only finds solutions on the convex hull of the trade-off set |
| Lexicographic | Optimize the primary objective, then the secondary among its optima | Strict priority ordering |
| Ordered median | $\min \sum_k \lambda_k\, d_{(k)}$ with distances sorted $d_{(1)} \le \dots \le d_{(n)}$ | Generalizes median ($\lambda_k=1$), center ($\lambda_n=1$, others 0), and k-centrum (sum of the largest $k$ distances) |

Units differ across objectives, so weighted sums normally combine normalized quantities, such as average time and maximum time both in hours.

### Comparison of the Objectives

| Dimension | Minisum | Minimax | Covering |
| --- | --- | --- | --- |
| Question answered | What minimizes total cost or average time? | What minimizes the worst case? | How much demand is served within the standard? |
| Sensitivity to outliers | Low | Very high | Moderate (outliers determine feasibility in LSCP) |
| Sensitivity to demand weights | High | Low (often unweighted) | Moderate (MCLP uses weights, LSCP typically does not) |
| Equity | Weak | Strong | Depends on $R$ |
| Efficiency | Strong | Weak | Moderate |
| Parameter to choose | $p$ or fixed costs | $p$ | $R$ and $p$ |
| Fixed-cost handling | Natural (UFLP) | Not natural | Natural (LSCP minimizes fixed cost) |
| Complexity | NP-hard | NP-hard | NP-hard |
| Typical logistics use | Distribution network cost design | Emergency, humanitarian, critical supply | Delivery-time commitments, service-level agreements |

### Worked Example: Comparing the Three Objectives on One Dataset

**Example**

Eight demand zones with demand volumes and travel times (hours) to five candidate sites S1 to S5. The task is to open $p=2$ (and then $p=3$) sites. Full enumeration is used because the instance is small. Ties are broken by the secondary criterion noted in the code.

| Zone | Demand | S1 | S2 | S3 | S4 | S5 |
| --- | --- | --- | --- | --- | --- | --- |
| Z1 | 30 | 1 | 4 | 6 | 7 | 9 |
| Z2 | 20 | 2 | 3 | 5 | 8 | 8 |
| Z3 | 25 | 4 | 1 | 3 | 6 | 7 |
| Z4 | 15 | 7 | 5 | 2 | 3 | 6 |
| Z5 | 40 | 6 | 6 | 4 | 1 | 5 |
| Z6 | 10 | 9 | 7 | 5 | 3 | 2 |
| Z7 | 35 | 8 | 8 | 6 | 4 | 1 |
| Z8 | 5 | 12 | 10 | 9 | 8 | 3 |

```python
import itertools

sites = ["S1", "S2", "S3", "S4", "S5"]
h = [30, 20, 25, 15, 40, 10, 35, 5]          # demand of zones Z1..Z8
t = [                                         # travel time (hours): rows = zones, cols = sites
    [1, 4, 6, 7, 9],
    [2, 3, 5, 8, 8],
    [4, 1, 3, 6, 7],
    [7, 5, 2, 3, 6],
    [6, 6, 4, 1, 5],
    [9, 7, 5, 3, 2],
    [8, 8, 6, 4, 1],
    [12, 10, 9, 8, 3],
]
H, n = sum(h), len(h)

def nearest(S):
    return [min(t[i][j] for j in S) for i in range(n)]

def avg_time(S):  return sum(hi * di for hi, di in zip(h, nearest(S))) / H
def max_time(S):  return max(nearest(S))
def covered(S, R): return sum(hi for hi, di in zip(h, nearest(S)) if di <= R) / H
def label(S):     return "+".join(sites[j] for j in S)

for p in (2, 3):
    combos = list(itertools.combinations(range(len(sites)), p))
    print(f"--- p = {p} ---")
    S = min(combos, key=lambda S: (avg_time(S), max_time(S)))
    print(f"Minisum (p-median): {label(S):9s} avg = {avg_time(S):.2f} h  max = {max_time(S)} h")
    S = min(combos, key=lambda S: (max_time(S), avg_time(S)))
    print(f"Minimax (p-center): {label(S):9s} avg = {avg_time(S):.2f} h  max = {max_time(S)} h")
    for R in (2, 3, 4):
        S = max(combos, key=lambda S: (covered(S, R), -avg_time(S)))
        print(f"MCLP, R = {R} h     : {label(S):9s} covered = {covered(S, R):.0%}  "
              f"avg = {avg_time(S):.2f} h  max = {max_time(S)} h")

print("--- LSCP: smallest number of sites giving 100% coverage within R ---")
for R in range(2, 8):
    result = None
    for p in range(1, len(sites) + 1):
        feasible = [label(S) for S in itertools.combinations(range(len(sites)), p)
                    if covered(S, R) == 1.0]
        if feasible:
            result = (p, feasible)
            break
    print(f"R = {R} h: {result}")

print("--- Epsilon-constraint (p = 2): minimize avg time subject to max time <= eps ---")
combos = list(itertools.combinations(range(len(sites)), 2))
for eps in (8, 6, 5):
    feasible = [S for S in combos if max_time(S) <= eps]
    S = min(feasible, key=avg_time)
    print(f"eps = {eps} h: {label(S)}  avg = {avg_time(S):.2f} h  max = {max_time(S)} h")

print("--- Weighted sum (centdian-style) lam*avg + (1-lam)*max, p = 2 ---")
for lam in (0.5, 0.9, 0.95):
    S = min(combos, key=lambda S: lam * avg_time(S) + (1 - lam) * max_time(S))
    print(f"lambda = {lam:.2f}: {label(S)}  avg = {avg_time(S):.2f} h  max = {max_time(S)} h")
```

**Output**



```
--- p = 2 ---
Minisum (p-median): S1+S4     avg = 2.58 h  max = 8 h
Minimax (p-center): S2+S5     avg = 3.06 h  max = 5 h
MCLP, R = 2 h     : S1+S5     covered = 53%  avg = 2.94 h  max = 6 h
MCLP, R = 3 h     : S1+S4     covered = 64%  avg = 2.58 h  max = 8 h
MCLP, R = 4 h     : S1+S4     covered = 97%  avg = 2.58 h  max = 8 h
--- p = 3 ---
Minisum (p-median): S1+S4+S5  avg = 1.81 h  max = 4 h
Minimax (p-center): S1+S4+S5  avg = 1.81 h  max = 4 h
MCLP, R = 2 h     : S1+S4+S5  covered = 75%  avg = 1.81 h  max = 4 h
MCLP, R = 3 h     : S1+S4+S5  covered = 86%  avg = 1.81 h  max = 4 h
MCLP, R = 4 h     : S1+S4+S5  covered = 100%  avg = 1.81 h  max = 4 h
--- LSCP: smallest number of sites giving 100% coverage within R ---
R = 2 h: None
R = 3 h: (4, ['S1+S2+S4+S5', 'S1+S3+S4+S5'])
R = 4 h: (3, ['S1+S3+S5', 'S1+S4+S5', 'S2+S3+S5', 'S2+S4+S5'])
R = 5 h: (2, ['S2+S5'])
R = 6 h: (2, ['S1+S5', 'S2+S5', 'S3+S5'])
R = 7 h: (2, ['S1+S5', 'S2+S5', 'S3+S5'])
--- Epsilon-constraint (p = 2): minimize avg time subject to max time <= eps ---
eps = 8 h: S1+S4  avg = 2.58 h  max = 8 h
eps = 6 h: S1+S5  avg = 2.94 h  max = 6 h
eps = 5 h: S2+S5  avg = 3.06 h  max = 5 h
--- Weighted sum (centdian-style) lam*avg + (1-lam)*max, p = 2 ---
lambda = 0.50: S2+S5  avg = 3.06 h  max = 5 h
lambda = 0.90: S1+S4  avg = 2.58 h  max = 8 h
lambda = 0.95: S1+S4  avg = 2.58 h  max = 8 h
```

**Interpretation**

- **Different objectives, different networks.** With $p=2$, minisum selects S1+S4 (lowest average time, 2.58 h), but this leaves Z8 eight hours from the nearest site. Minimax selects S2+S5, which cuts the worst case from 8 h to 5 h but raises the average to 3.06 h, an increase of about 19%.
- **Covering depends on the threshold.** At $R=2$ h the best 2-site coverage (53%) comes from S1+S5, a third distinct design. At $R=3$ and $R=4$ the covering objective happens to select the same sites as minisum, and at $R=4$ h it covers 97% of demand, missing only Z8, whose demand share is $5/180$.
- **Covering and center are linked.** LSCP needs 2 sites only once $R \ge 5$ h, and at $R=5$ h the only solution is S2+S5, which is the p-center solution. This confirms that the optimal p-center value (5 h) is the smallest radius at which $p=2$ sites achieve full coverage.
- **Adding a facility can remove the conflict.** At $p=3$, S1+S4+S5 is optimal for all three objectives in this dataset. This is a feature of this instance, not a general rule.
- **Trade-off set.** Among the 10 possible 2-site pairs, only three are non-dominated on (average time, maximum time): S1+S4 (2.58 h, 8 h), S1+S5 (2.94 h, 6 h), and S2+S5 (3.06 h, 5 h). The epsilon-constraint method finds all three. The weighted-sum sweep finds only S1+S4 and S2+S5, because S1+S5 lies above the straight line joining the other two on the trade-off plot, so no weighting selects it. This illustrates why constraint-based methods are preferred when the trade-off is non-convex.
- Exact tie-breaking and enumeration results depend on the stated secondary criteria. Large real instances require MILP solvers or heuristics rather than enumeration.

### Choosing an Objective

```mermaid
flowchart TD
    A["Identify the decision driver"] --> B{"Is a service standard or time threshold mandated?"}
    B -- Yes --> C{"Must every demand point meet the standard?"}
    C -- Yes --> D["LSCP or p-center: minimize facilities or worst-case time"]
    C -- No --> E["MCLP or gradual coverage: maximize demand covered"]
    B -- No --> F{"Is total cost the dominant driver?"}
    F -- Yes --> G["Minisum: p-median or fixed-charge UFLP"]
    F -- No --> H{"Is worst-case access or equity primary?"}
    H -- Yes --> I["Minimax: p-center"]
    H -- No --> J["Multi-objective: epsilon-constraint, lexicographic, or ordered median"]
    D --> K["Report average time, maximum time, coverage, and cost for the chosen design"]
    E --> K
    G --> K
    I --> K
    J --> K
    K --> L["Run sensitivity analysis on R, p, and demand weights"]
```

| Situation | Preferred Objective | Reason |
| --- | --- | --- |
| Central warehouse network for a retailer minimizing freight cost | Minisum (UFLP) | Cost aligns with weighted distance and fixed charges |
| Humanitarian or medical supply depots with a maximum response time | Minimax or LSCP | Worst-case time is the binding requirement |
| Next-day or same-day delivery promise to a fixed share of customers | MCLP with a cost constraint | Service-level agreements define a threshold and a target share |
| Public service where unequal access is unacceptable | Minimax or lexicographic minimax | Equity of access is explicit |
| Network with both cost pressure and a guaranteed outer limit | Minisum with a maximum-distance constraint | Combines efficiency with a service floor |

### Practical Considerations and Common Pitfalls

- **Optimizing one metric and reporting only that metric.** Always compute average time, maximum time, coverage at relevant radii, and total cost for every candidate design.
- **Letting an outlier drive a minimax solution.** Check whether a remote demand point is genuine or a data error, and consider serving it by a separate policy (for example, a dedicated express shipment) instead of reshaping the whole network.
- **Setting the coverage radius by habit.** Test a range of $R$ values. A threshold just above a natural gap in the distance data can change the required number of facilities.
- **Ignoring the cliff effect in covering.** Add a minisum tie-breaker, gradual coverage, or a second tier so that uncovered demand is not treated as equally poorly served.
- **Using weights inconsistently.** Volume weights suit minisum and maximal covering. Minimax weights should express priority, and LSCP normally treats every demand point equally.
- **Relying only on weighted sums for multi-objective design.** Weighted sums cannot reach solutions that lie inside the convex hull of the trade-off set, so use epsilon-constraint or lexicographic methods when needed.
- **Mixing distance and time units.** Combine objectives only after normalizing to common units, and use percentile travel times for service commitments rather than mean times.
- **Forgetting capacity.** Pure median, center, and covering models assume a facility can serve any demand assigned to it. If capacity binds, use capacitated formulations.
- **Assuming robustness without testing.** Check how each objective's solution changes under demand growth, disruption of a facility, or changes in the travel time matrix.

**Conclusion**

Minisum, minimax, and covering objectives are three ways of expressing what a good logistics network is: low total cost, protection of the worst-served customer, or compliance with a service threshold. They are mathematically related through the p-center and covering equivalence, through the distance-penalty view, and through the $\ell_q$ norm family. In practice they generally produce different designs, and the gaps between them quantify the cost of efficiency versus equity versus standards. Strong analyses select a primary objective, express the others as constraints or reported metrics, and use multi-objective methods to expose the trade-off set before a final decision.

**Related Topics**

- p-median and fixed-charge facility location formulations
- p-center problems, binary search on the covering radius, and lexicographic minimax
- Set covering and maximal covering with gradual and probabilistic coverage
- Backup coverage and expected coverage models for resilient networks
- Centdian, ordered median, and k-centrum objectives
- Multi-objective optimization: epsilon-constraint, lexicographic, and Pareto methods
- Equity measures such as variance and Gini-based criteria
- Capacitated and multi-echelon location models
- Choosing service radii from percentile transit-time data
- Sensitivity and scenario analysis for location decisions
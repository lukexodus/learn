## Effect of Metric Choice on Optimal Locations


### Purpose and Scope

The **single-facility Weber problem** locates a facility at the point $x$ that minimizes total weighted transport cost:

$$\min_{x}\ F(x)=\sum_{i=1}^{n} w_i\, g\big(d(x,p_i)\big)$$

Here $p_i$ is the location of demand or supply node $i$, $w_i$ is its weight (tonnes, trips, or cost-rate-adjusted volume), $d(\cdot,\cdot)$ is the distance measure (the **metric**), and $g$ is a cost transformation. The **Center-of-Gravity (CoG)** method in supply chain practice is the weighted-mean special case of this problem. The textbook CoG formula $\bar x=\sum w_i p_i/\sum w_i$ is the exact optimum only for squared Euclidean distance. It is a good starting point, but not the true minimizer of linear transport cost.

The choice of $d$ and $g$ determines the shape of the cost surface. It therefore determines the location of the optimum, whether the optimum is unique, which algorithm finds it, and how sensitive it is to weights and to coordinate-system orientation. This topic documents those effects, bounds the loss from using the "wrong" metric, and gives a practical workflow for choosing one.

**Disclaimer:** Numerical results below come from illustrative data. Real effects depend on the geometry of the demand points, weights, and the actual road, rail, or sea network.

---

### Distance Metrics Used in Location Models

For a displacement $z=x-p\in\mathbb{R}^2$, the common metrics are:

| Metric | Definition | Unit ball shape | Typical interpretation |
| --- | --- | --- | --- |
| Squared Euclidean (not a metric) | $\lVert z\rVert_2^2=z_1^2+z_2^2$ | Paraboloid | Mean-square dispersion; textbook CoG |
| Euclidean ($\ell_2$) | $\lVert z\rVert_2=\sqrt{z_1^2+z_2^2}$ | Circle | Straight-line distance |
| Rectilinear ($\ell_1$, Manhattan) | $\lVert z\rVert_1=\lvert z_1\rvert+\lvert z_2\rvert$ | Diamond | Orthogonal street grids, warehouse aisles |
| Chebyshev ($\ell_\infty$) | $\lVert z\rVert_\infty=\max(\lvert z_1\rvert,\lvert z_2\rvert)$ | Square | Simultaneous independent axis motion (gantries, cranes) |
| General $\ell_p$ | $\lVert z\rVert_p=(\lvert z_1\rvert^p+\lvert z_2\rvert^p)^{1/p}$ | Between diamond and square | Empirical fit to road networks |
| Scaled $\ell_p$ (Love–Morris form) | $k\,\lVert z\rVert_p$ with fitted $k,p$ | Scaled $\ell_p$ ball | Regression-calibrated road distance |
| Weighted or elliptic | $\sqrt{\kappa_1^2z_1^2+\kappa_2^2z_2^2}$ | Ellipse | Direction-dependent circuity |
| Great-circle | Haversine formula (below) | Not applicable | Continental or global distances |
| Network shortest path | $d_G(a,b)$ | Not applicable | Actual road, rail, or sea networks |

The **great-circle distance** between points with latitudes $\varphi_1,\varphi_2$ and longitudes $\lambda_1,\lambda_2$ on a sphere of radius $R$ is:

$$d=2R\arcsin\sqrt{\sin^2\frac{\varphi_2-\varphi_1}{2}+\cos\varphi_1\cos\varphi_2\sin^2\frac{\lambda_2-\lambda_1}{2}}$$

The unit balls of the $\ell_p$ family nest: $\ell_1\subset\ell_{1.5}\subset\ell_2\subset\ell_\infty$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 400" width="560" height="400" role="img" aria-label="Unit balls of l1, l1.5, l2 and l-infinity norms">
<rect x="0" y="0" width="560" height="400" fill="#ffffff" />
<text x="280" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Unit Balls of Common Location Metrics (svg_diagram)</text>
<line x1="70" y1="190" x2="330" y2="190" stroke="#cccccc" stroke-width="1" />
<line x1="200" y1="60" x2="200" y2="320" stroke="#cccccc" stroke-width="1" />
<rect x="90" y="80" width="220" height="220" fill="none" stroke="#9467bd" stroke-width="2.5" />
<circle cx="200" cy="190" r="110" fill="none" stroke="#2ca02c" stroke-width="2.5" />
<polygon points="310.0,190.0 306.6,176.0 300.9,163.0 294.0,151.1 286.3,140.2 278.1,130.1 269.3,120.7 259.9,111.9 249.8,103.7 238.9,96.0 227.0,89.1 214.0,83.4 200.0,80.0 186.0,83.4 173.0,89.1 161.1,96.0 150.2,103.7 140.1,111.9 130.7,120.7 121.9,130.1 113.7,140.2 106.0,151.1 99.1,163.0 93.4,176.0 90.0,190.0 93.4,204.0 99.1,217.0 106.0,228.9 113.7,239.8 121.9,249.9 130.7,259.3 140.1,268.1 150.2,276.3 161.1,284.0 173.0,290.9 186.0,296.6 200.0,300.0 214.0,296.6 227.0,290.9 238.9,284.0 249.8,276.3 259.9,268.1 269.3,259.3 278.1,249.9 286.3,239.8 294.0,228.9 300.9,217.0 306.6,204.0" fill="none" stroke="#ff7f0e" stroke-width="2.5" />
<polygon points="310,190 200,80 90,190 200,300" fill="none" stroke="#d62728" stroke-width="2.5" />
<g font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">
<line x1="350" y1="110" x2="380" y2="110" stroke="#d62728" stroke-width="3" />
<text x="388" y="115">ℓ1 (rectilinear, diamond)</text>
<line x1="350" y1="140" x2="380" y2="140" stroke="#ff7f0e" stroke-width="3" />
<text x="388" y="145">ℓ1.5 (rounded diamond)</text>
<line x1="350" y1="170" x2="380" y2="170" stroke="#2ca02c" stroke-width="3" />
<text x="388" y="175">ℓ2 (Euclidean, circle)</text>
<line x1="350" y1="200" x2="380" y2="200" stroke="#9467bd" stroke-width="3" />
<text x="388" y="205">ℓ∞ (Chebyshev, square)</text>
</g>
<text x="350" y="245" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">Nesting: ℓ1 ⊂ ℓ1.5 ⊂ ℓ2 ⊂ ℓ∞</text>
<text x="350" y="265" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">Points on a ball are all at distance 1</text>
<text x="350" y="285" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">from the center under that metric.</text>
<text x="280" y="372" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#555555">Axes aligned with the coordinate system; ℓ1 and ℓ∞ shapes depend on axis orientation</text>
</svg>

---

### Solution Structure by Metric

#### Squared Euclidean: The Textbook Center of Gravity

$$\min_x \sum_i w_i\lVert x-p_i\rVert_2^2\ \Rightarrow\ x^*=\frac{\sum_i w_i p_i}{\sum_i w_i}$$

The objective is strictly convex and the solution is the weighted mean, in closed form. Because squared distance penalizes far nodes disproportionately, the optimum is pulled toward outlying points. Real freight cost is closer to linear in distance, so this model tends to over-weight remote nodes.

#### Euclidean: The Weber Problem

$$\min_x \sum_i w_i\lVert x-p_i\rVert_2$$

The solution is the **weighted geometric (spatial) median**. It has no closed form and is computed by the **Weiszfeld iteration**:

$$x^{(k+1)}=\frac{\sum_i w_i\,p_i/\lVert x^{(k)}-p_i\rVert_2}{\sum_i w_i/\lVert x^{(k)}-p_i\rVert_2}$$

The solution lies in the convex hull of the nodes and is unique unless all nodes are collinear. A node $p_k$ is itself optimal if and only if:

$$\Big\lVert\sum_{i\ne k} w_i\,\frac{p_i-p_k}{\lVert p_i-p_k\rVert_2}\Big\rVert_2\le w_k$$

The iteration is undefined if it lands exactly on a node, so implementations guard the denominator.

#### Rectilinear: Separable Weighted Medians

$$\sum_i w_i\big(\lvert x_1-a_i\rvert+\lvert x_2-b_i\rvert\big)$$

The objective separates by coordinate. Each coordinate is minimized independently by a **weighted median**: any $t$ with

$$\sum_{a_i<t}w_i\le \frac W2\quad\text{and}\quad\sum_{a_i>t}w_i\le \frac W2,\qquad W=\sum_i w_i$$

Consequences:

- The optimum lies on the lines through demand-node coordinates, so a finite grid of candidates suffices.
- The solution can be a segment or rectangle when cumulative weight equals exactly $W/2$.
- Only the ranking of coordinates and the cumulative weights matter, not how far away a node is along the axis.

#### Chebyshev: Rotation to the Rectilinear Case

In two dimensions the $\ell_\infty$ and $\ell_1$ norms are linked by a 45° rotation:

$$\lVert z\rVert_\infty=\tfrac12\lVert Rz\rVert_1,\qquad R=\begin{pmatrix}1&1\\1&-1\end{pmatrix}$$

This follows from $\lvert z_1+z_2\rvert+\lvert z_1-z_2\rvert=2\max(\lvert z_1\rvert,\lvert z_2\rvert)$. A minisum problem under $\ell_\infty$ is therefore solved by weighted medians in the rotated coordinates $(u,v)=(x+y,\,x-y)$, then rotated back. The same identity shows that an $\ell_1$ problem on a street grid rotated by 45° is the $\ell_\infty$ problem in the original axes, up to a constant factor.

#### General $\ell_p$

For $1\le p\le\infty$ the objective is convex. For $1<p<\infty$ it is strictly convex except in degenerate collinear configurations. Gradient-based fixed-point schemes (a Weiszfeld-type generalization with component-wise weights) or derivative-free search can be used. For $p<1$ the function is not a norm and the objective becomes non-convex.

#### Objective Aggregation Also Matters

The minisum objective above is one of several. The same metric can produce very different solutions under different aggregators (unweighted center problems shown):

| Aggregator | $\ell_1$ | $\ell_2$ | $\ell_\infty$ |
| --- | --- | --- | --- |
| Sum of distances (median) | Coordinate-wise weighted median | Geometric median (Weiszfeld) | Weighted median in 45°-rotated coordinates |
| Sum of squared distances | No separable closed form | Weighted mean | No separable closed form |
| Maximum distance (center) | Center of the 45°-rotated bounding rectangle (often a set) | Center of the smallest enclosing circle | Center of the bounding box (midpoint of the longer side; non-unique along the other axis if the box is not square) |

---

### Properties that Differ by Metric

| Property | Squared $\ell_2$ | $\ell_2$ | $\ell_1$ | $\ell_\infty$ | $\ell_p$, $1<p<2$ |
| --- | --- | --- | --- | --- | --- |
| Solution method | Weighted mean | Weiszfeld iteration | Weighted median per axis | Weighted median in rotated axes | Iterative or numerical |
| Uniqueness | Unique | Unique unless collinear | May be a segment or rectangle | May be a set | Unique except degenerate cases |
| Rotation of coordinate system | Equivariant | Equivariant | Not invariant | Not invariant | Not invariant |
| Response to weight changes | Smooth | Smooth | Piecewise constant with jumps | Piecewise constant with jumps | Smooth |
| Sensitivity to remote nodes | High | Low | Low (ranks, not magnitudes) | Low | Moderate |
| Region containing optimum | Convex hull | Convex hull | Coordinate bounding box | Rotated coordinate bounding box | Coordinate bounding box |
| Statistical analogue | Mean | Spatial median | Coordinate-wise median | Median in rotated axes | Between median and mean |

"Equivariant" means that rotating the data rotates the optimum with it. The Euclidean solution does not depend on how the axes are drawn. The $\ell_1$ and $\ell_\infty$ solutions do, so the rectilinear model must be aligned with the actual street grid.

---

### Transformations of Distance: The Cost Function $g$

Using $g(d)=d^q$ in the objective $\sum w_i\,g(d(x,p_i))$ changes the optimum even when $d$ is fixed:

| Exponent $q$ | Effect |
| --- | --- |
| $q=2$ | Mean-type solution; pulled toward remote nodes |
| $1<q<2$ | Intermediate; smooth and convex |
| $q=1$ | Median-type solution; robust to remote nodes |
| $0<q<1$ (concave) | Non-convex; local minima tend to sit at or near demand nodes; transport-cost tapering has this effect |
| $q\to\infty$ (aggregated as a maximum) | Approaches the minimax (center) solution |

If $g$ is concave, nondecreasing, and $g(0)=0$, then $g\circ d$ is still a metric. A concave tapering cost therefore keeps the triangle inequality but loses convexity of the location objective, so local-minimum safeguards are needed.

---

### Scale, Rotation, and Anisotropy

#### Constant Scaling Has No Effect

If $d'=\kappa\,d$ with a constant $\kappa>0$ (for example, a uniform circuity factor applied to Euclidean distance), then $F'=\kappa F$ and the minimizer is unchanged. Metric calibration of a single overall scale matters for cost estimation but not for the optimal location.

#### Direction-Dependent Scaling Changes the Optimum

If the circuity differs by axis, $d=\sqrt{(\kappa_1\Delta x)^2+(\kappa_2\Delta y)^2}$, the problem is a Euclidean problem in scaled coordinates $(\kappa_1x,\kappa_2y)$, and the optimum maps back by dividing by $\kappa_1,\kappa_2$. In the worked example below, stretching one axis by 30% shifts the Euclidean optimum by less than 1 unit, so the effect is real but modest.

#### Rotation Matters Only for Non-Euclidean Norms

Rotating the street grid by angle $\theta$ leaves the $\ell_2$ optimum unchanged but moves the $\ell_1$ optimum. Using the wrong grid orientation introduces a metric error, even when the distance values look reasonable.

#### Geographic Coordinates Are Not Planar

Latitude and longitude are angles. One degree of longitude spans $111.195\cos\varphi$ km at latitude $\varphi$, so treating degrees as Cartesian coordinates distorts distances, especially at high latitude and over large extents. Large-area problems should use a great-circle metric, or project coordinates into an appropriate planar system before applying planar methods.

---

### Bounding the Loss from the Wrong Metric

In two dimensions the standard norms satisfy:

$$\lVert z\rVert_\infty\le\lVert z\rVert_2\le\lVert z\rVert_1\le\sqrt2\,\lVert z\rVert_2\le 2\,\lVert z\rVert_\infty$$

**Norm-equivalence loss lemma.** Let $F_a$ and $F_b$ be the minisum objectives under metrics $d_a$ and $d_b$, with minimizers $x_a^*$ and $x_b^*$. If $\alpha\,d_b\le d_a\le\beta\,d_b$ for all point pairs, then:

$$F_b(x_a^*)\le\frac{\beta}{\alpha}\,F_b(x_b^*)$$

*Proof.* Chain the inequalities: $F_b(x_a^*)\le F_a(x_a^*)/\alpha\le F_a(x_b^*)/\alpha\le\beta\,F_b(x_b^*)/\alpha$. The middle step uses optimality of $x_a^*$ under $F_a$.

In $\mathbb{R}^2$ this gives worst-case multipliers:

- $\ell_1$ versus $\ell_2$: using one metric's optimum under the other costs at most a factor $\sqrt2$ (41.4% extra).
- $\ell_1$ versus $\ell_\infty$: at most a factor of 2.
- $\ell_2$ versus $\ell_\infty$: at most a factor $\sqrt2$.

These are worst cases that rarely occur. In the worked example below, the largest observed loss is 7.89%, far below the bounds. However, a small cost loss does not imply a small location difference, and it does not guarantee that the same candidate site ranks first when sites are restricted to a discrete set.

#### A Metric-Free Dominance Rule

For any metric, if one node's weight satisfies $w_k\ge\sum_{i\ne k}w_i$, then $p_k$ is optimal. By the triangle inequality, $F(x)\ge F(p_k)+d(x,p_k)\big(w_k-\sum_{i\ne k}w_i\big)\ge F(p_k)$.

---

### Worked Example: Planar Metrics

Eight demand nodes (coordinates in km, weights in tonnes per period):

| Node | $(x,y)$ | Weight |
| --- | --- | --- |
| 1 | (10, 80) | 30 |
| 2 | (25, 20) | 20 |
| 3 | (40, 60) | 15 |
| 4 | (60, 10) | 25 |
| 5 | (75, 70) | 10 |
| 6 | (90, 30) | 35 |
| 7 | (95, 95) | 5 |
| 8 | (15, 45) | 18 |

**Optimal locations by metric** (see the code and output below):

| Metric | Optimal $(x,y)$ |
| --- | --- |
| Squared Euclidean (textbook centroid) | (47.75, 44.21) |
| Euclidean (Weber) | (44.49, 43.17) |
| Rectilinear ($\ell_1$) | (40.00, 30.00) |
| Chebyshev ($\ell_\infty$) | (47.50, 42.50) |
| $\ell_{1.5}$ | (43.09, 42.33) |

**Cross-evaluation (excess total cost over each metric's own optimum, %):**

| Solution derived under (row) | Evaluated under $\ell_1$ | $\ell_2$ | $\ell_\infty$ | $\ell_{1.5}$ |
| --- | --- | --- | --- | --- |
| Squared $\ell_2$ (centroid) | 1.11 | 0.24 | 0.83 | 0.39 |
| $\ell_2$ (Weber) | 0.76 | 0.00 | 1.48 | 0.05 |
| $\ell_1$ (median) | 0.00 | 3.91 | 7.89 | 2.70 |
| $\ell_\infty$ | 1.04 | 0.15 | 0.00 | 0.24 |
| $\ell_{1.5}$ | 0.60 | 0.06 | 2.28 | 0.00 |

Observations:

- The textbook centroid is within about 1.1% of the best on every linear-distance metric here, so it is a reasonable first pass.
- The $\ell_1$ solution differs most: its $y$-coordinate is 30, compared with about 43 for the Euclidean-type solutions, because the weighted median depends on cumulative weight ranks and not on node distances.
- The cost surface is flat near the optimum, so locations that differ by over 13 units in $y$ can differ by only a few percent in cost. Real siting is restricted to feasible parcels, so such differences can still change which site wins.

#### Rotation Sensitivity of the $\ell_1$ Optimum

| Grid rotation | $\ell_1$ optimum $(x,y)$ |
| --- | --- |
| 0° | (40.00, 30.00) |
| 15° | (49.00, 26.43) |
| 30° | (46.92, 32.66) |
| 45° | (47.50, 42.50) |

At 45° the $\ell_1$ optimum coincides with the $\ell_\infty$ solution, consistent with the rotation identity above. For a street grid rotated by 30°, using the axis-aligned solution costs 7,965.4 against 7,802.1 for the correctly oriented solution (+2.09%). The Euclidean optimum, (44.49, 43.17), is the same for every orientation.

#### Weight Sensitivity: Medians Jump, Means Glide

Varying the weight $w_6$ of node 6 at $(90,30)$, with all other weights fixed:

| $w_6$ | $\ell_1$ optimal $y$ | $\ell_2$ optimal $y$ |
| --- | --- | --- |
| 40 | 30.0 | 41.95 |
| 35 | 30.0 | 43.17 |
| 33 | 30.0 | 43.65 |
| 32 | 45.0 | 43.89 |
| 30 | 45.0 | 44.36 |
| 25 | 45.0 | 45.45 |

The $\ell_2$ optimum moves smoothly. The $\ell_1$ optimum jumps from $y=30$ to $y=45$ as $w_6$ falls below 33. At $w_6=33$ the cumulative weight up to $y=30$ equals exactly half the total (78 of 156), so every $y\in[30,45]$ is optimal and the code reports the lower endpoint. At $w_6=32$ the cumulative weight is 77 against a half-total of 77.5, so the median moves to the next coordinate. Rectilinear solutions are therefore stable against small weight changes except near these thresholds, where they are highly sensitive.

---

### Worked Example: Spherical Metric

Six cities with illustrative demand weights, using the great-circle distance with mean Earth radius $R=6371.0088$ km:

| City | Latitude | Longitude | Weight |
| --- | --- | --- | --- |
| Seattle | 47.61 | -122.33 | 15 |
| Los Angeles | 34.05 | -118.24 | 40 |
| Houston | 29.76 | -95.37 | 30 |
| Chicago | 41.88 | -87.63 | 35 |
| New York | 40.71 | -74.01 | 50 |
| Miami | 25.76 | -80.19 | 25 |

| Method | Latitude | Longitude | Weighted great-circle distance | Excess over best |
| --- | --- | --- | --- | --- |
| Naive latitude/longitude mean | 36.48 | -93.32 | 311,298 | 2.84% |
| Spherical centroid (mean of unit vectors) | 37.79 | -93.15 | 310,111 | 2.45% |
| Spherical Weber point (numerical) | 39.70 | -88.31 | 302,695 | 0.00% |

The naive mean treats degrees as planar coordinates. The spherical centroid fixes the geometry but is still a mean-type solution. The spherical Weber point minimizes the actual linear great-circle cost and sits about 4 degrees of longitude east of the other two in this example. Degrees of longitude shrink with latitude: 111.2 km at 0°, 96.3 km at 30°, 78.6 km at 45°, and 55.6 km at 60°.

---

### Network Metrics

When distances are shortest-path distances on a transport network, the location problem becomes partly discrete:

- **Hakimi's theorem:** for the minisum (median) problem on a network with nonnegative node weights, an optimal location exists at a node. The search can be restricted to nodes, using all-pairs shortest path distances from Dijkstra or Floyd–Warshall.
- For the minimax (center) problem, the optimum may lie in the interior of an edge (the absolute center).
- Real networks can be **asymmetric** (one-way streets, congestion, directional tolls), so $d(a,b)\ne d(b,a)$. Inbound and outbound flows then need separate distance matrices.
- Time-dependent or mode-dependent costs make the effective metric differ by flow, which can violate the assumption of a single common metric.

Geometric metrics are approximations to the network metric. The question is whether the approximation changes the decision, and that can be tested directly with a regret analysis.

---

### Choosing a Metric in Practice

**Calibration.** Fit candidate metrics to a sample of observed network distances $d_{ij}^{net}$. Two simple options:

$$\hat\kappa=\frac{\sum_{ij}d^{net}_{ij}}{\sum_{ij}\lVert p_i-p_j\rVert_2},\qquad (\hat k,\hat p)=\arg\min_{k,p}\sum_{ij}\big(d^{net}_{ij}-k\,\lVert p_i-p_j\rVert_p\big)^2$$

Empirical fits of the exponent $p$ for road networks typically fall between about 1.5 and 2, and vary by region.

**Regret analysis.** Distance-fit error is not the same as location error. The decision-relevant test is to compute the optimum under each candidate metric, then evaluate every solution under the metric that best represents reality (the network metric where available), and compare excess cost.

```mermaid
flowchart TD
    A["Define the cost driver: distance, time, or monetary cost"] --> B["Collect a sample of true network distances"]
    B --> C["Fit candidate metrics: scaled l1, l2, lp, great-circle"]
    C --> D["Compute the optimal location under each candidate metric"]
    D --> E["Cross-evaluate each solution under the network metric"]
    E --> F{"Maximum regret acceptable?"}
    F -- "Yes" --> G["Use the cheapest metric to compute: Weiszfeld or weighted median"]
    F -- "No" --> H["Use network distances and evaluate candidate sites directly"]
    G --> I["Test sensitivity to weights and to grid orientation"]
    H --> I
```

**When the choice matters most:**

- Few demand nodes with large spread, so one remote node dominates a squared-distance objective.
- Strong anisotropy (grid-like cities, rivers, mountain ranges) or a rotated grid with an $\ell_1$ model.
- Cumulative weights near the 50% threshold along an axis (rectilinear jumps).
- Large geographic extent or high latitude (spherical effects).
- Strongly tapering cost, where concavity creates multiple local minima.
- Discrete candidate sites, where small cost differences can reorder the ranking.

**When it matters less:** many dispersed nodes, a flat cost surface near the optimum, and a continuous search region, where the choice often changes cost by only a few percent.

---

### Implementation

#### Planar Metrics

The script below computes optimal locations under five metrics, cross-evaluates them, tests rotation sensitivity, and tests weight sensitivity. It requires NumPy and SciPy. Results are sensitive to the data, and the numerical $\ell_p$ search is a local method for a convex problem.

```python
import numpy as np
from scipy.optimize import minimize

# ---- Demand data: coordinates (km) and weights (tonnes per period) ----
P = np.array([(10, 80), (25, 20), (40, 60), (60, 10),
              (75, 70), (90, 30), (95, 95), (15, 45)], float)
w = np.array([30, 20, 15, 25, 10, 35, 5, 18], float)

def dist(P, x, kind):
    D = np.abs(P - x)
    if kind == "l1":   return D.sum(1)
    if kind == "l2":   return np.sqrt((D ** 2).sum(1))
    if kind == "linf": return D.max(1)
    p = float(kind[2:])                     # "lp1.5" -> p = 1.5
    return (D ** p).sum(1) ** (1.0 / p)

def total(x, kind, P=P, w=w):
    return float((w * dist(P, x, kind)).sum())

def weighted_median(v, w):
    o = np.argsort(v); v, w = v[o], w[o]
    return v[np.searchsorted(np.cumsum(w), w.sum() / 2.0)]

def solve_l2sq(P, w):                       # textbook center of gravity (weighted mean)
    return (w[:, None] * P).sum(0) / w.sum()

def solve_l2(P, w, iters=2000, tol=1e-10):  # Weiszfeld iteration (geometric median)
    x = solve_l2sq(P, w)
    for _ in range(iters):
        d = np.maximum(np.linalg.norm(P - x, axis=1), 1e-12)
        c = w / d
        xn = (c[:, None] * P).sum(0) / c.sum()
        if np.linalg.norm(xn - x) < tol:
            return xn
        x = xn
    return x

def solve_l1(P, w):                         # separable: coordinate-wise weighted median
    return np.array([weighted_median(P[:, 0], w), weighted_median(P[:, 1], w)])

R = np.array([[1.0, 1.0], [1.0, -1.0]])     # (x, y) -> (u, v) = (x + y, x - y)
def solve_linf(P, w):                       # minisum under l-infinity via 45-degree rotation
    return np.linalg.solve(R, solve_l1(P @ R.T, w))

def solve_lp(P, w, p):                      # convex for p >= 1; derivative-free search
    f = lambda x: total(x, f"lp{p}", P, w)
    return minimize(f, solve_l2(P, w), method="Nelder-Mead",
                    options=dict(xatol=1e-9, fatol=1e-12, maxiter=20000)).x

solutions = {
    "l2sq (centroid)": solve_l2sq(P, w),
    "l2 (Weber)":      solve_l2(P, w),
    "l1 (median)":     solve_l1(P, w),
    "linf":            solve_linf(P, w),
    "lp1.5":           solve_lp(P, w, 1.5),
}
metrics = ["l1", "l2", "linf", "lp1.5"]
best = {"l1": "l1 (median)", "l2": "l2 (Weber)", "linf": "linf", "lp1.5": "lp1.5"}

print("Optimal locations (x, y):")
for k, x in solutions.items():
    print(f"  {k:16s} ({x[0]:6.2f}, {x[1]:6.2f})")

print("\nExcess total cost (%) of each solution when evaluated under each metric:")
print(f"  {'solution':16s}" + "".join(f"{m:>9s}" for m in metrics))
for k, x in solutions.items():
    row = [100 * (total(x, m) / total(solutions[best[m]], m) - 1) for m in metrics]
    print(f"  {k:16s}" + "".join(f"{v:9.2f}" for v in row))

# ---- Rotation sensitivity of the rectilinear (l1) optimum ----
def solve_l1_rotated(theta):
    c, s = np.cos(theta), np.sin(theta)
    Rt = np.array([[c, s], [-s, c]])        # coordinates in the rotated grid frame
    return Rt.T @ solve_l1(P @ Rt.T, w), Rt

def l1_cost_in_frame(x, Rt):
    return float((w * np.abs(P @ Rt.T - Rt @ x).sum(1)).sum())

print("\nl1 optimum when the street grid is rotated by theta:")
for deg in (0, 15, 30, 45):
    x, _ = solve_l1_rotated(np.deg2rad(deg))
    print(f"  theta = {deg:2d} deg -> ({x[0]:6.2f}, {x[1]:6.2f})")
x0, _ = solve_l1_rotated(0.0); x30, R30 = solve_l1_rotated(np.deg2rad(30))
c0, c30 = l1_cost_in_frame(x0, R30), l1_cost_in_frame(x30, R30)
print(f"  30-degree grid: cost of axis-aligned solution = {c0:.1f}, "
      f"cost of rotated-grid solution = {c30:.1f} (+{100 * (c0 / c30 - 1):.2f}%)")
print(f"  l2 optimum is rotation-equivariant: {solve_l2(P, w).round(2)} for any theta")

# ---- Weight sensitivity: l1 median jumps, l2 moves smoothly ----
print("\nSensitivity to the weight of node (90, 30):")
print(f"  {'w6':>4s} {'l1 y*':>7s} {'l2 y*':>7s}")
for w6 in (40, 35, 33, 32, 30, 25):
    ww = w.copy(); ww[5] = w6
    print(f"  {w6:4d} {solve_l1(P, ww)[1]:7.1f} {solve_l2(P, ww)[1]:7.2f}")
```

**Output:**

```text
Optimal locations (x, y):
  l2sq (centroid)  ( 47.75,  44.21)
  l2 (Weber)       ( 44.49,  43.17)
  l1 (median)      ( 40.00,  30.00)
  linf             ( 47.50,  42.50)
  lp1.5            ( 43.09,  42.33)

Excess total cost (%) of each solution when evaluated under each metric:
  solution               l1       l2     linf    lp1.5
  l2sq (centroid)      1.11     0.24     0.83     0.39
  l2 (Weber)           0.76     0.00     1.48     0.05
  l1 (median)          0.00     3.91     7.89     2.70
  linf                 1.04     0.15     0.00     0.24
  lp1.5                0.60     0.06     2.28     0.00

l1 optimum when the street grid is rotated by theta:
  theta =  0 deg -> ( 40.00,  30.00)
  theta = 15 deg -> ( 49.00,  26.43)
  theta = 30 deg -> ( 46.92,  32.66)
  theta = 45 deg -> ( 47.50,  42.50)
  30-degree grid: cost of axis-aligned solution = 7965.4, cost of rotated-grid solution = 7802.1 (+2.09%)
  l2 optimum is rotation-equivariant: [44.49 43.17] for any theta

Sensitivity to the weight of node (90, 30):
    w6   l1 y*   l2 y*
    40    30.0   41.95
    35    30.0   43.17
    33    30.0   43.65
    32    45.0   43.89
    30    45.0   44.36
    25    45.0   45.45
```

#### Spherical Metric

```python
import numpy as np
from scipy.optimize import minimize

R_EARTH = 6371.0088  # km, mean Earth radius

cities = {            # name: (lat, lon, weight)
    "Seattle":     (47.61, -122.33, 15),
    "Los Angeles": (34.05, -118.24, 40),
    "Houston":     (29.76,  -95.37, 30),
    "Chicago":     (41.88,  -87.63, 35),
    "New York":    (40.71,  -74.01, 50),
    "Miami":       (25.76,  -80.19, 25),
}
lat = np.array([v[0] for v in cities.values()])
lon = np.array([v[1] for v in cities.values()])
w   = np.array([v[2] for v in cities.values()], float)

def haversine(lat1, lon1, lat2, lon2):
    p1, p2 = np.radians(lat1), np.radians(lat2)
    dphi, dlmb = p2 - p1, np.radians(lon2 - lon1)
    a = np.sin(dphi / 2) ** 2 + np.cos(p1) * np.cos(p2) * np.sin(dlmb / 2) ** 2
    return 2 * R_EARTH * np.arcsin(np.sqrt(a))

def gc_total(lat0, lon0):
    return float((w * haversine(lat0, lon0, lat, lon)).sum())

# (a) naive: weighted mean of latitude/longitude treated as planar coordinates
naive = ((w * lat).sum() / w.sum(), (w * lon).sum() / w.sum())

# (b) spherical centroid: weighted mean of 3-D unit vectors, projected to the sphere
phi, lam = np.radians(lat), np.radians(lon)
V = np.c_[np.cos(phi) * np.cos(lam), np.cos(phi) * np.sin(lam), np.sin(phi)]
m = (w[:, None] * V).sum(0); m /= np.linalg.norm(m)
sph = (np.degrees(np.arcsin(m[2])), np.degrees(np.arctan2(m[1], m[0])))

# (c) spherical Weber point: minimize total great-circle distance numerically
res = minimize(lambda z: gc_total(z[0], z[1]), x0=np.array(sph),
               method="Nelder-Mead", options=dict(xatol=1e-8, fatol=1e-10))
weber = tuple(res.x)

best = gc_total(*weber)
print(f"{'method':28s}{'lat':>8s}{'lon':>9s}{'weighted GC dist':>20s}{'excess %':>10s}")
for name, (a, b) in [("naive lat/lon mean", naive),
                     ("spherical centroid", sph),
                     ("spherical Weber (GC)", weber)]:
    t = gc_total(a, b)
    print(f"{name:28s}{a:8.2f}{b:9.2f}{t:20,.0f}{100 * (t / best - 1):10.2f}")

# Planar distortion: degrees of longitude shrink with cos(latitude)
for L in (0, 30, 45, 60):
    print(f"1 degree of longitude at {L:2d} deg latitude = {111.195 * np.cos(np.radians(L)):6.1f} km")
```

**Output:**

```text
method                           lat      lon    weighted GC dist  excess %
naive lat/lon mean             36.48   -93.32             311,298      2.84
spherical centroid             37.79   -93.15             310,111      2.45
spherical Weber (GC)           39.70   -88.31             302,695      0.00
1 degree of longitude at  0 deg latitude =  111.2 km
1 degree of longitude at 30 deg latitude =   96.3 km
1 degree of longitude at 45 deg latitude =   78.6 km
1 degree of longitude at 60 deg latitude =   55.6 km
```

---

### Common Pitfalls

- **Treating the textbook CoG as the Weber optimum.** The weighted mean minimizes squared distance, not linear distance. Use it as a starting point and refine with the Weiszfeld iteration.
- **Using the Euclidean metric on latitude/longitude degrees.** Longitude degrees shrink with latitude. Project coordinates or use great-circle distance.
- **Applying $\ell_1$ without aligning the axes to the street grid.** The rectilinear optimum depends on orientation.
- **Reading a flat cost surface as a unique answer.** Several locations may be nearly tied in cost, so check feasibility, land use, and discrete candidate rankings.
- **Ignoring weight thresholds in median solutions.** Near a 50% cumulative-weight split, a small weight change can move the $\ell_1$ optimum a long way.
- **Calibrating only a scale factor.** A constant factor does not change the optimum. Direction dependence and the exponent $p$ do.
- **Assuming convexity under concave cost transformations.** Tapering cost makes the objective non-convex, so use multi-start search.
- **Ignoring asymmetry.** Inbound and outbound network distances can differ, and a single symmetric metric then misprices the flows.
- **Choosing the metric by distance-fit error alone.** Evaluate regret in the location objective itself.

---

**Key Points**

- The metric determines the **solution method and its properties**: weighted mean (squared $\ell_2$), Weiszfeld iteration ($\ell_2$), coordinate-wise weighted medians ($\ell_1$), and 45°-rotated medians ($\ell_\infty$).
- A **constant circuity factor** does not move the optimum, but **direction-dependent** scaling, the exponent $p$, and the **cost transformation** $g$ do.
- The $\ell_1$ and $\ell_\infty$ optima depend on **axis orientation** and respond to weights in **jumps**. The $\ell_2$ optimum is rotation-equivariant and responds smoothly.
- The **norm-equivalence loss lemma** bounds the cost of using the wrong metric: a factor $\sqrt2$ between $\ell_1$ and $\ell_2$, and a factor of 2 between $\ell_1$ and $\ell_\infty$ in two dimensions. Observed losses are usually far smaller.
- In the worked example, optimal locations differed by more than 13 units in one coordinate while total costs differed by under 8% in the worst case. Cost flatness does not guarantee location agreement.
- On large or high-latitude regions, planar treatment of geographic coordinates introduces measurable error (about 2.8% in the spherical example).
- On networks, **Hakimi's theorem** restricts the median problem to nodes, and asymmetry can require flow-specific distances.
- Choose metrics by **regret analysis** against the best available representation of true travel cost, not by distance-fit alone.

**Conclusion**

The distance measure is a modeling decision that directly shapes where the optimal facility sits, whether the answer is unique, how it reacts to data changes, and which algorithm is appropriate. For many problems with dispersed demand, the cost penalty of a mismatched continuous metric is small, but the location can still shift enough to change which feasible site is best. A disciplined approach calibrates candidate metrics, computes and cross-evaluates their optima, and falls back on network distances when the regret is not acceptable.

**Related Topics**

- Weiszfeld algorithm convergence, singularities, and accelerations
- Calibrating circuity factors and $\ell_p$ exponents from network data
- Block norms and polyhedral gauges for network-like distances
- Minimax (center) and covering location problems under different metrics
- Network median problems, Hakimi's theorem, and absolute center
- Multi-facility location and allocation under non-Euclidean metrics
- Concave transport cost tapering and non-convex location search
- Map projections and geodesic distance for continental-scale location
- Robust and stochastic facility location under weight and metric uncertainty
## Weighted Averages and Centroids


### Overview

A **weighted average** combines several values by giving each a nonnegative importance factor, so that influential observations count more than minor ones. A **centroid** is the weighted average of a set of positions: the balance point of a collection of masses, or the geometric center of a shape. In facility location, demand points carry weights such as shipment volume, population, or order frequency, and the weighted centroid is the classic first estimate of a good facility position (the Center of Gravity method).

The central fact is that the weighted centroid is a **convex combination** of the demand points. It therefore lies inside their convex hull, it is easy to compute in closed form, and it is the exact minimizer of the weighted *sum of squared* distances. It is not, in general, the minimizer of the weighted sum of *unsquared* Euclidean distances (the Weber problem), nor of rectilinear distances, which is why it serves as a starting point rather than a final answer.

**Key Points**

- A weighted average requires weights $w_i \ge 0$ that are not all zero; normalizing them to sum to one turns the average into a convex combination.
- The weighted centroid minimizes $\sum_i w_i \lVert X - P_i\rVert^2$ and is the balance point (center of mass) of the weighted points.
- It is sensitive to outliers and to the weight definition, since weights directly scale each point's pull.
- The weighted median, not the mean, is the minimizer of the weighted sum of absolute deviations in one dimension.
- Centroids of continuous regions use integrals (or decompositions into simple shapes) instead of sums.

### Weighted Arithmetic Mean

#### Definition

For values $x_1,\dots,x_n$ and weights $w_1,\dots,w_n$ with $\sum_i w_i > 0$:

$$\bar{x}_w = \frac{\sum_{i=1}^{n} w_i x_i}{\sum_{i=1}^{n} w_i} = \sum_{i=1}^{n} \alpha_i x_i, \qquad \alpha_i = \frac{w_i}{\sum_k w_k}$$

The normalized weights $\alpha_i$ satisfy $\alpha_i \ge 0$ and $\sum_i \alpha_i = 1$.

#### Properties

| Property | Statement |
| --- | --- |
| Bounds | $\min_i x_i \le \bar{x}_w \le \max_i x_i$ |
| Scale invariance of weights | Multiplying every $w_i$ by $c>0$ leaves $\bar{x}_w$ unchanged |
| Translation equivariance | Replacing $x_i$ by $x_i + t$ shifts the mean by $t$ |
| Linearity | $\overline{(ax+b)}_w = a\bar{x}_w + b$ |
| Zero-weight points | A point with $w_i=0$ has no influence |
| Equal weights | Reduces to the ordinary arithmetic mean |

#### Least-Squares Characterization

The weighted mean is the unique minimizer of the weighted sum of squared deviations:

$$\bar{x}_w = \arg\min_{c} \sum_{i=1}^{n} w_i (x_i - c)^2$$

Setting the derivative to zero gives $-2\sum_i w_i (x_i - c) = 0$, hence $c = \sum_i w_i x_i / \sum_i w_i$. The second derivative $2\sum_i w_i > 0$ confirms a strict minimum when the total weight is positive.

A useful identity is that weighted deviations from the mean sum to zero:

$$\sum_{i=1}^{n} w_i (x_i - \bar{x}_w) = 0$$

This is the "balance" property: the weighted mean is the fulcrum position at which a lever carrying masses $w_i$ at positions $x_i$ stays level.

**Example: Weighted Average Delivery Time**

Three regions have mean delivery times of 2, 4, and 6 days with shipment volumes 500, 300, and 200.

$$\bar{t}_w = \frac{500\cdot 2 + 300\cdot 4 + 200\cdot 6}{500+300+200} = \frac{1000+1200+1200}{1000} = 3.4 \text{ days}$$

**Output**

The weighted average is $3.4$ days, versus an unweighted average of $4$ days. The unweighted figure overstates the typical delivery time because it treats the small, slow region the same as the large, fast one.

### Centroid of a Discrete Point Set

#### Planar Formula

For demand points $P_i = (a_i, b_i)$ with weights $w_i$:

$$\bar{X} = \frac{\sum_i w_i P_i}{\sum_i w_i}, \qquad \text{i.e.} \qquad \bar{x}=\frac{\sum_i w_i a_i}{\sum_i w_i}, \quad \bar{y}=\frac{\sum_i w_i b_i}{\sum_i w_i}$$

Each coordinate is an independent weighted average, so the computation separates by axis. The formula extends directly to $\mathbb{R}^d$ and to a vector-valued form $\bar{X} = (\mathbf{w}^\top P)/(\mathbf{w}^\top \mathbf{1})$ for an $n\times d$ coordinate matrix $P$.

#### Why It Minimizes Squared Distance

Let $g(X)=\sum_i w_i \lVert X-P_i\rVert^2$. Its gradient is $\nabla g(X)=2\sum_i w_i (X-P_i)$, which vanishes at $X=\bar{X}$. The Hessian is $2\left(\sum_i w_i\right) I$, positive definite, so $\bar{X}$ is the unique global minimizer.

#### Parallel-Axis (Decomposition) Identity

For any point $X$:

$$\sum_i w_i \lVert X - P_i\rVert^2 = \sum_i w_i \lVert \bar{X} - P_i\rVert^2 + \Big(\sum_i w_i\Big)\lVert X - \bar{X}\rVert^2$$

The cost at any location equals the minimum cost (at the centroid) plus a penalty proportional to the squared distance from the centroid. This identity quantifies how quickly the squared-distance objective degrades as the facility moves away from the centroid, and it is the weighted analogue of the variance decomposition in statistics.

**Example: Two-Dimensional Weighted Centroid**

Customers at $(0,0)$, $(10,0)$, and $(0,10)$ with weights $10$, $20$, and $30$:

$$\bar{x}=\frac{10\cdot0+20\cdot10+30\cdot0}{60}=3.33, \qquad \bar{y}=\frac{10\cdot0+20\cdot0+30\cdot10}{60}=5.00$$

**Output**

The centroid is approximately $(3.33,\ 5.00)$. It sits closer to the heaviest customer at $(0,10)$ and inside the triangle formed by the three points.

**Example: Verifying the Parallel-Axis Identity**

Using the same data, evaluate the squared-distance cost at the centroid and at the origin $X=(0,0)$.

| Location | Computation | Cost |
| --- | --- | --- |
| Centroid $(3.333, 5)$ | $10(36.11)+20(69.44)+30(36.11)$ | $361.1+1388.9+1083.3=2833.3$ |
| Origin $(0,0)$ | $10(0)+20(100)+30(100)$ | $5000$ |

Check: $2833.3 + 60\cdot\lVert(0,0)-(3.333,5)\rVert^2 = 2833.3 + 60\cdot 36.11 = 2833.3+2166.7 = 5000$.

**Output**

The identity holds exactly: the origin costs $5000$, which equals the centroid cost $2833.3$ plus $2166.7$ for the displacement.

### Weighted Median Versus Weighted Mean

The mean minimizes squared deviations, while the **weighted median** minimizes the weighted sum of absolute deviations:

$$\operatorname{med}_w = \arg\min_c \sum_i w_i \lvert x_i - c\rvert$$

It is any value $m$ such that the weight at or below $m$ is at least half the total, and the weight at or above $m$ is also at least half the total.

| Statistic | Minimizes | Sensitivity to outliers | Location-model link |
| --- | --- | --- | --- |
| Weighted mean | $\sum w_i (x_i-c)^2$ | High | Center of gravity (squared Euclidean) |
| Weighted median | $\sum w_i \lvert x_i-c\rvert$ | Low | 1-median on a line, rectilinear problems |

**Example: Mean Versus Median**

Positions $0, 4, 10$ with weights $5, 3, 2$ (total $10$).

- Weighted mean: $(5\cdot0+3\cdot4+2\cdot10)/10 = 3.2$.
- Weighted median: cumulative weights are $5$ at position $0$, which already equals half the total. Every point in $[0,4]$ is a weighted median (the minimizer set is an interval).

**Output**

The mean ($3.2$) lies inside the median interval $[0,4]$ here, but the two statistics generally differ. For rectilinear distance, the optimal $x$ and $y$ coordinates are found separately as weighted medians, whereas the centroid would be optimal only for squared distance.

### Centroid Versus the Weber Solution

The centroid minimizes the *squared* Euclidean objective, whereas the transport-cost objective is usually the *unsquared* distance. The difference matters because squaring penalizes far-away points more heavily, pulling the optimum toward outliers.

| Objective | Minimizer | Closed form? |
| --- | --- | --- |
| $\sum w_i \lVert X-P_i\rVert_2^2$ | Weighted centroid | Yes |
| $\sum w_i \lVert X-P_i\rVert_2$ (Weber) | Weber point (weighted geometric median) | No; iterative (Weiszfeld) |
| $\sum w_i \lVert X-P_i\rVert_1$ | Coordinate-wise weighted medians | Yes (by sorting) |
| $\max_i w_i\lVert X-P_i\rVert_2$ | Weighted minimax center | Geometric construction or optimization |

Using the centroid as the initial iterate for the Weiszfeld procedure is standard practice. Each Weiszfeld update is itself a weighted average of the demand points with weights $w_i/\lVert X^k - P_i\rVert$, so the centroid and the Weber iteration are connected through the same operation.

**Example: Centroid Is Not Weber-Optimal**

Points $A=(0,0)$, $B=(1,0)$, $C=(0,1)$ with equal weights.

| Candidate | Sum of Euclidean distances |
| --- | --- |
| Centroid $(1/3,1/3)$ | $0.471+0.745+0.745\approx 1.962$ |
| Fermat point (approx.) | $\approx 1.932$ |

**Output**

The centroid is close to, but not exactly at, the Weber optimum for the unsquared objective, and its cost is about $1.5\%$ higher in this case. The gap can be much larger when weights or geometry are strongly asymmetric.

### Centroid of Continuous Regions

For a region $\Omega$ with density $\rho(x,y)$ (use $\rho\equiv1$ for the geometric centroid):

$$\bar{x}=\frac{\iint_\Omega x\,\rho\,dA}{\iint_\Omega \rho\,dA}, \qquad \bar{y}=\frac{\iint_\Omega y\,\rho\,dA}{\iint_\Omega \rho\,dA}$$

Continuous demand (for example, population spread over a service area) is handled this way, and in practice the integral is often approximated by a fine grid of weighted cells.

#### Standard Shapes (Uniform Density)

| Shape | Centroid |
| --- | --- |
| Rectangle $[0,W]\times[0,H]$ | $(W/2,\ H/2)$ |
| Triangle with vertices $V_1,V_2,V_3$ | $(V_1+V_2+V_3)/3$ |
| Circular disk of radius $r$ centered at $C$ | $C$ |
| Semicircular disk of radius $r$ (flat side on the $x$-axis, centered at the origin) | $(0,\ 4r/(3\pi))$ |

#### Composite Shapes

A region decomposed into parts with areas $A_k$ and centroids $C_k$ has centroid

$$\bar{C}=\frac{\sum_k A_k C_k}{\sum_k A_k}$$

Areas act as weights. Holes are handled with negative areas.

#### Polygon Centroid

For a simple polygon with vertices $(x_i,y_i)$, indices cyclic, and signed area $A$ from the shoelace formula, define $c_i = x_i y_{i+1}-x_{i+1}y_i$. Then

$$A=\tfrac12\sum_i c_i, \qquad \bar{x}=\frac{1}{6A}\sum_i (x_i+x_{i+1})\,c_i, \qquad \bar{y}=\frac{1}{6A}\sum_i (y_i+y_{i+1})\,c_i$$

The formula requires a consistent vertex ordering, and the signed area $A$ keeps the same sign as the ordering so that the ratio is correct either way. It differs from the average of the vertices unless the polygon has special symmetry (a triangle being the main exception).

**Example: Centroid of an L-Shaped Region**

An L-shape is built from two rectangles: $R_1=[0,4]\times[0,1]$ (area $4$, centroid $(2, 0.5)$) and $R_2=[0,1]\times[1,3]$ (area $2$, centroid $(0.5, 2)$).

$$\bar{x}=\frac{4\cdot2+2\cdot0.5}{6}=\frac{9}{6}=1.5, \qquad \bar{y}=\frac{4\cdot0.5+2\cdot2}{6}=\frac{6}{6}=1.0$$

**Output**

The centroid is $(1.5,\ 1.0)$. Note that for this concave shape the centroid happens to fall inside the region; for strongly concave shapes (a C or U shape), the centroid can lie outside the region, so a feasibility check against the allowed site area is necessary.

### Incremental, Streaming, and Grouped Computation

#### Combining Group Centroids

If groups $g=1,\dots,G$ have total weights $W_g$ and centroids $\bar{X}_g$, the overall centroid is the weighted average of the group centroids:

$$\bar{X}=\frac{\sum_g W_g \bar{X}_g}{\sum_g W_g}$$

This justifies hierarchical aggregation: customers may be grouped into zones, and each zone replaced by its weighted centroid and total weight. The centroid computed from the zone summaries equals the centroid computed from the underlying points, so, for the squared-distance objective, this aggregation introduces no error in the overall centroid. Aggregation error does arise for other objectives (such as unsquared distances) and for assignment-based models.

#### Streaming Update

When a new observation $(P_{n+1}, w_{n+1})$ arrives, update the running weighted mean without storing history:

$$W_{n+1}=W_n+w_{n+1}, \qquad \bar{X}_{n+1}=\bar{X}_n+\frac{w_{n+1}}{W_{n+1}}\big(P_{n+1}-\bar{X}_n\big)$$

The update form is numerically gentler than recomputing a large sum and is suited to rolling re-optimization from live order data.

**Example: Streaming Update**

Current state: $\bar{X}_n=(3.33, 5.00)$ with $W_n=60$. A new customer at $(20, 0)$ with weight $20$ arrives.

$$W_{n+1}=80, \qquad \bar{X}_{n+1}=(3.33,5.00)+\tfrac{20}{80}\big((20,0)-(3.33,5.00)\big)=(3.33+4.17,\ 5.00-1.25)=(7.50,\ 3.75)$$

**Output**

The centroid moves to $(7.50,\ 3.75)$, toward the new customer by a fraction $20/80 = 0.25$ of the gap.

### Weights in Location Practice

The meaning of $w_i$ determines what the centroid represents, so the weight definition is a modeling decision.

| Weight definition | Interpretation of the centroid |
| --- | --- |
| Demand volume (units/year) | Balance point of shipped volume |
| Volume times per-unit-distance rate | Balance point of transport cost sensitivity |
| Number of trips or shipments | Balance point of trip frequency |
| Population | Population-weighted center |
| Revenue or margin | Value-weighted center |
| Volume divided by a handling-cost index | Adjusts for lane-specific rate differences |

In classical center-of-gravity applications, supply points (plants, suppliers) and demand points (customers) can both be included, with weights equal to volume times the applicable transport rate, since inbound and outbound freight both depend on facility position. Weights must be expressed in consistent units. A mixed set of weights (some in pounds, some in pallets) produces a meaningless centroid.

**Example: Inbound and Outbound Weights**

A plant at $(0,0)$ ships $400$ units to a supplier-side node and receives from a supplier at $(8,0)$, with rate-adjusted weights as follows:

| Point | Coordinates | Rate-adjusted weight |
| --- | --- | --- |
| Supplier | $(8,0)$ | $300$ |
| Customer X | $(0,6)$ | $500$ |
| Customer Y | $(4,10)$ | $200$ |

$$\bar{x}=\frac{300\cdot8+500\cdot0+200\cdot4}{1000}=\frac{3200}{1000}=3.2, \qquad \bar{y}=\frac{300\cdot0+500\cdot6+200\cdot10}{1000}=\frac{5000}{1000}=5.0$$

**Output**

The centroid is $(3.2,\ 5.0)$. Because the weights embed freight rates, a high-rate lane pulls the centroid toward its endpoint more strongly than its raw volume alone would.

### Limitations of the Centroid Approach

| Limitation | Consequence |
| --- | --- |
| Minimizes squared, not actual, distance | Not the true minimum-transport-cost location for unsquared distances |
| Assumes straight-line (Euclidean) geometry | Ignores road networks, barriers, and one-way restrictions |
| Ignores fixed-cost differences and capacity | Cannot weigh land price, labor, or site availability |
| Single facility | Does not decide how many facilities to open |
| Location may be infeasible | Result may land in water, a protected area, or an unsuitable parcel |
| Static data | Reflects the weights supplied, not future demand shifts |
| Sensitive to outliers and weight errors | One distant, heavy point can shift the centroid substantially |

The centroid is best treated as a quick, transparent screening estimate that is refined with the Weber iteration, discrete candidate evaluation, or a full network design model.

### Process View

```mermaid
flowchart TD
    A["Demand points P_i with weights w_i"] --> B["Check units and weight definition"]
    B --> C["Compute total weight W = sum of w_i"]
    C --> D["Weighted average per coordinate"]
    D --> E["Centroid X-bar"]
    E --> F{"Is the objective<br/>squared distance?"}
    F -- "Yes" --> G["Centroid is optimal"]
    F -- "No, Euclidean sum" --> H["Use centroid as Weiszfeld start"]
    F -- "No, rectilinear" --> I["Use coordinate-wise weighted medians"]
    G --> J["Feasibility check on candidate area"]
    H --> J
    I --> J
```

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 380" width="620" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Weighted Centroid as a Balance Point (svg_diagram)</title>
<rect x="0" y="0" width="620" height="380" fill="#ffffff" />
<text x="310" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Weighted Centroid as a Balance Point (svg_diagram)</text>
<line x1="60" y1="170" x2="560" y2="170" stroke="#444444" stroke-width="3" />
<polygon points="236,170 218,205 254,205" fill="#c0392b" />
<text x="236" y="225" text-anchor="middle" font-size="12" font-weight="bold" fill="#c0392b">Balance point: 3.2</text>
<circle cx="60" cy="150" r="20" fill="#4a78b5" />
<text x="60" y="154" text-anchor="middle" font-size="12" fill="#ffffff">5</text>
<text x="60" y="198" text-anchor="middle" font-size="11" fill="#222222">x = 0</text>
<circle cx="220" cy="153" r="14" fill="#4f9a4f" />
<text x="220" y="157" text-anchor="middle" font-size="12" fill="#ffffff">3</text>
<text x="190" y="198" text-anchor="middle" font-size="11" fill="#222222">x = 4</text>
<circle cx="560" cy="156" r="11" fill="#c98a3a" />
<text x="560" y="160" text-anchor="middle" font-size="12" fill="#ffffff">2</text>
<text x="560" y="198" text-anchor="middle" font-size="11" fill="#222222">x = 10</text>
<text x="310" y="280" text-anchor="middle" font-size="12" fill="#333333">Weighted deviations sum to zero: 5(0-3.2) + 3(4-3.2) + 2(10-3.2) = 0</text>
<text x="310" y="305" text-anchor="middle" font-size="12" fill="#333333">Circle size is proportional to weight (labels show weights)</text>
<text x="310" y="345" text-anchor="middle" font-size="11" fill="#555555">Positions are schematic and not drawn to exact scale</text>
</svg>

### Numerical Implementation

```python
import numpy as np

def weighted_centroid(P, w):
    """Weighted centroid of points P (n x d) with weights w (n,)."""
    P = np.asarray(P, dtype=float)
    w = np.asarray(w, dtype=float)
    if np.any(w < 0) or w.sum() <= 0:
        raise ValueError("weights must be nonnegative with positive sum")
    return (w[:, None] * P).sum(axis=0) / w.sum()

def weighted_median_1d(x, w):
    """A weighted median of 1-D values (lower median if ties)."""
    x = np.asarray(x, dtype=float)
    w = np.asarray(w, dtype=float)
    order = np.argsort(x)
    x, w = x[order], w[order]
    cum = np.cumsum(w)
    return x[np.searchsorted(cum, 0.5 * w.sum())]

def polygon_centroid(V):
    """Centroid of a simple polygon given vertices V (n x 2) in order."""
    V = np.asarray(V, dtype=float)
    x, y = V[:, 0], V[:, 1]
    x1, y1 = np.roll(x, -1), np.roll(y, -1)
    c = x * y1 - x1 * y
    A = 0.5 * c.sum()
    return np.array([((x + x1) * c).sum(), ((y + y1) * c).sum()]) / (6 * A)

def streaming_update(cent, W, p_new, w_new):
    W_new = W + w_new
    return cent + (w_new / W_new) * (np.asarray(p_new, float) - cent), W_new

P = np.array([[0, 0], [10, 0], [0, 10]])
w = np.array([10, 20, 30])
c = weighted_centroid(P, w)

# L-shape as a polygon (vertices in order).
L = [(0, 0), (4, 0), (4, 1), (1, 1), (1, 3), (0, 3)]

c2, W2 = streaming_update(c, w.sum(), (20, 0), 20)

print(np.round(c, 2))
print(weighted_median_1d([0, 4, 10], [5, 3, 2]))
print(np.round(polygon_centroid(L), 2))
print(np.round(c2, 2), W2)
```

Expected printed output (hand-verified from the examples above; the weighted median returns the lower endpoint of the median interval $[0,4]$, and the L-shape centroid matches the composite-shape calculation):



```
[3.33 5.  ]
0.0
[1.5 1. ]
[7.5  3.75] 80
```

Exact formatting of the printed arrays (spacing, trailing zeros, and whether `80` prints as `80.0`) may differ slightly across NumPy versions.

### Common Pitfalls

- **Wrong or inconsistent weights:** mixing units, or omitting rate differences, shifts the centroid without any warning.
- **Negative weights:** these can place the "centroid" outside the convex hull and break its interpretation; they are valid only for deliberate constructs such as holes in composite areas.
- **Treating the centroid as the cost-minimizing site:** it minimizes squared distance, so for transport cost it is an approximation that should be refined.
- **Averaging latitude and longitude directly over large regions:** angular coordinates distort distances; project to a planar system or average unit vectors on the sphere for wide areas.
- **Ignoring feasibility:** the centroid can fall on water, in a restricted zone, or outside a concave region.
- **Averaging polygon vertices instead of using the area formula:** the vertex average is generally not the area centroid for polygons with more than three vertices.
- **Aggregation without total weights:** when replacing points by zone centroids, carry the zone's total weight, or the combined centroid will be wrong.
- **Mean versus median confusion:** use the weighted median for absolute-deviation (rectilinear) objectives.
- **Division by zero:** guard against a total weight of zero (for example, an empty group).

Numerical behavior of floating-point computations varies with platform and library versions, so validate implementations on small hand-checkable cases.

**Conclusion**

Weighted averages formalize the idea that observations deserve influence in proportion to their importance, and the weighted centroid extends that idea to positions in space. Because it is a convex combination of the demand points, the centroid is always located within their hull, is computed in closed form, and is the exact minimizer of the weighted squared-distance objective. In logistics it provides a transparent first estimate of a facility's position and a natural starting point for the Weiszfeld iteration, while its limitations (squared rather than actual distance, Euclidean geometry, no cost or capacity data, potential infeasibility) mean that it is a screening device to be followed by richer models.

**Related Topics**

- Weiszfeld algorithm and the geometric median
- Weighted median and rectilinear location problems
- Center-of-gravity method for single-facility siting
- Convex combinations, convex hulls, and optimality conditions
- Variance, moments of inertia, and the parallel-axis theorem
- Demand aggregation and aggregation error
- Polygon and area centroids in GIS
- Spherical means and centroids on the Earth's surface
## Minkowski Distance and Lp Norms

### Overview

The Minkowski distance is a single parametric family of distance functions that contains the three metrics most used in logistics and transport modeling: Manhattan (rectilinear), Euclidean (straight-line), and Chebyshev (maximum-coordinate). It is induced by the $\ell_p$ norm, and the parameter $p$ controls how strongly the longest coordinate difference dominates the total distance. In facility location, the choice of $p$ changes the transport cost function, the shape of the cost surface, the solution method, and the optimal site itself.

### Formal Definition

For vectors $x,y\in\mathbb{R}^n$ and a real parameter $p\ge 1$, the $\ell_p$ norm and the Minkowski distance are:

$$\|x\|_p=\left(\sum_{j=1}^{n}|x_j|^p\right)^{1/p}$$



$$d_p(x,y)=\|x-y\|_p=\left(\sum_{j=1}^{n}|x_j-y_j|^p\right)^{1/p}$$

For $p=\infty$ the definition is the limit:

$$\|x\|_\infty=\lim_{p\to\infty}\|x\|_p=\max_j|x_j|$$

In planar location problems, $n=2$ and $x=(x_1,x_2)$ are map coordinates.

#### Norm Axioms

A function $\|\cdot\|$ is a norm if it satisfies:

1. **Positive definiteness:** $\|x\|\ge 0$, and $\|x\|=0$ only if $x=0$.
2. **Absolute homogeneity:** $\|\alpha x\|=|\alpha|\,\|x\|$ for every scalar $\alpha$.
3. **Triangle inequality (Minkowski inequality):** $\|x+y\|\le\|x\|+\|y\|$.

A norm induces a metric through $d(x,y)=\|x-y\|$. The metric is symmetric, satisfies the triangle inequality, and is translation invariant: $d(x+z,y+z)=d(x,y)$. Translation invariance is why Minkowski distances suit location models, since the cost of a trip depends only on the displacement vector.

#### Proof of the Minkowski Inequality (for $1<p<\infty$)

Let $q=p/(p-1)$, so $1/p+1/q=1$. Expanding the $p$-th power and using the ordinary triangle inequality on each coordinate:

$$\sum_j|x_j+y_j|^p\le\sum_j|x_j|\,|x_j+y_j|^{p-1}+\sum_j|y_j|\,|x_j+y_j|^{p-1}$$

Apply Hölder's inequality to each sum. Because $(p-1)q=p$:

$$\sum_j|x_j|\,|x_j+y_j|^{p-1}\le\|x\|_p\,\|x+y\|_p^{p-1}$$

The same bound holds for $y$. Therefore $\|x+y\|_p^p\le(\|x\|_p+\|y\|_p)\,\|x+y\|_p^{p-1}$, and dividing by $\|x+y\|_p^{p-1}$ gives the result. The cases $p=1$ and $p=\infty$ follow directly from the scalar triangle inequality.

#### Why $p<1$ Fails

For $0<p<1$, the expression is a quasi-norm: the triangle inequality is violated and the unit ball is non-convex. Counterexample with $p=1/2$, $x=(1,0)$, $y=(0,1)$:

$$\|x+y\|_{1/2}=(1+1)^2=4>2=\|x\|_{1/2}+\|y\|_{1/2}$$

Such functions are not valid metrics for routing or location models, because a detour through an intermediate point could appear cheaper than a direct trip.

### Special Cases

| $p$ | Name | Formula in 2D | Typical logistics interpretation |
| --- | --- | --- | --- |
| 1 | Manhattan, taxicab, rectilinear | $\lvert\Delta x\rvert+\lvert\Delta y\rvert$ | Orthogonal street grids, warehouse aisle travel, picker walking distance |
| 2 | Euclidean | $\sqrt{\Delta x^2+\Delta y^2}$ | Straight-line travel, pipelines, conveyors, drones, air-freight approximations |
| $\infty$ | Chebyshev | $\max(\lvert\Delta x\rvert,\lvert\Delta y\rvert)$ | Gantry cranes and shuttles with independent, simultaneous axis motion (travel time) |
| $1<p<2$ | Intermediate | $(\lvert\Delta x\rvert^p+\lvert\Delta y\rvert^p)^{1/p}$ | Fitted approximation to real road networks |
| $0<p<1$ | Quasi-norm | not a metric | Not used for physical transport cost |

### Geometry of Unit Balls

The unit ball $B_p=\{x:\|x\|_p\le 1\}$ is the set of points at distance at most 1 from the origin. Its shape shows how the metric treats direction. $B_1$ is a diamond, $B_2$ a circle, and $B_\infty$ a square. As $p$ grows from 1 to $\infty$, $B_p$ expands monotonically from the diamond to the square.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400" width="400" height="400" role="img">
<title>Unit balls of L1, L2 and L-infinity norms (svg_diagram)</title>
<text x="200" y="24" text-anchor="middle" font-size="15" fill="currentColor">Unit Balls of L1, L2, L∞ (svg_diagram)</text>
<line x1="40" y1="210" x2="360" y2="210" stroke="currentColor" stroke-width="1" opacity="0.5" />
<line x1="200" y1="50" x2="200" y2="370" stroke="currentColor" stroke-width="1" opacity="0.5" />
<rect x="80" y="90" width="240" height="240" fill="none" stroke="#d9534f" stroke-width="2.5" />
<circle cx="200" cy="210" r="120" fill="none" stroke="#2e8b57" stroke-width="2.5" />
<polygon points="200,90 320,210 200,330 80,210" fill="none" stroke="#3b7dd8" stroke-width="2.5" />
<text x="326" y="204" font-size="12" fill="currentColor">1</text>
<text x="206" y="86" font-size="12" fill="currentColor">1</text>
<rect x="30" y="352" width="12" height="12" fill="none" stroke="#3b7dd8" stroke-width="2.5" />
<text x="48" y="363" font-size="12" fill="currentColor">L1 (diamond)</text>
<rect x="140" y="352" width="12" height="12" fill="none" stroke="#2e8b57" stroke-width="2.5" />
<text x="158" y="363" font-size="12" fill="currentColor">L2 (circle)</text>
<rect x="245" y="352" width="12" height="12" fill="none" stroke="#d9534f" stroke-width="2.5" />
<text x="263" y="363" font-size="12" fill="currentColor">L∞ (square)</text>
</svg>

The area of the planar unit ball has a closed form:

$$A_p=\frac{4\,\Gamma(1+1/p)^2}{\Gamma(1+2/p)}$$

This gives $A_1=2$, $A_2=\pi$, and $A_\infty=4$, confirming that the balls are nested.

### Fundamental Properties

#### Monotonicity in $p$

For a fixed vector, $\|x\|_p$ is non-increasing in $p$. For $1\le p\le q\le\infty$:

$$\|x\|_q\le\|x\|_p\le n^{\frac1p-\frac1q}\,\|x\|_q$$

In two dimensions the extreme ratios are:

- $\|x\|_2\le\|x\|_1\le\sqrt2\,\|x\|_2$
- $\|x\|_\infty\le\|x\|_2\le\sqrt2\,\|x\|_\infty$
- $\|x\|_\infty\le\|x\|_1\le2\,\|x\|_\infty$

If travel directions are uniformly distributed, the average ratio of Manhattan to Euclidean distance in the plane is $4/\pi\approx1.273$. This is why a rectilinear network is often approximated by about 27% more distance than the straight line.

#### Equivalence of Norms

In finite dimensions all $\ell_p$ norms are equivalent, so they define the same topology and the same convergent sequences. They are not equivalent for optimization, because the location of the minimizer depends on $p$.

#### Convexity

For $p\ge1$ the map $x\mapsto\|x-a\|_p$ is convex. A weighted sum of such terms with nonnegative weights is convex, so Weber-type objectives built from $\ell_p$ distances have no spurious local minima. For $1<p<\infty$ the unit ball is strictly convex, so the minimizer is unique whenever the demand points are not collinear. For $p=1$ and $p=\infty$ the ball has flat faces, so ties and non-unique minimizers can occur.

#### Differentiability

For $1<p<\infty$ and $x\ne0$, the gradient of the norm is:

$$\frac{\partial\|x\|_p}{\partial x_j}=\frac{|x_j|^{p-1}\,\mathrm{sgn}(x_j)}{\|x\|_p^{\,p-1}}$$

For $p=1$ and $p=\infty$ the norm is non-smooth, so subgradients or linear programming are needed. For $p=2$ it is smooth except at the origin.

#### Duality

The dual norm of $\ell_p$ is $\ell_q$ with $1/p+1/q=1$:

$$\|x\|_p=\max_{\|z\|_q\le1}z^\top x$$

Hölder's inequality $|z^\top x|\le\|z\|_q\|x\|_p$ is the basis of the triangle-inequality proof and of the dual formulations of location problems. The pairs $(1,\infty)$ and $(2,2)$ are dual.

#### Two-Dimensional Rotation Identity

In the plane, the $\ell_1$ and $\ell_\infty$ norms are the same norm in rotated coordinates. With $u=x+y$ and $v=x-y$:

$$\max(|x|,|y|)=\tfrac12\big(|u|+|v|\big),\qquad |x|+|y|=\max(|u|,|v|)$$

So a Chebyshev problem in $(x,y)$ is a Manhattan problem in $(u,v)$ (up to a factor of $\tfrac12$), and the reverse also holds. This identity gives an exact solution method for the planar $\ell_\infty$ Weber problem.

### Worked Numeric Example: Distance Values

**Example**

Distance between $A=(0,0)$ and $B=(3,4)$ for several values of $p$:

| $p$ | $d_p(A,B)$ |
| --- | --- |
| 1 | 7.0000 |
| 1.5 | 5.5843 |
| 2 | 5.0000 |
| 3 | 4.4979 |
| 10 | 4.0220 |
| $\infty$ | 4.0000 |

The values decrease monotonically toward $\max(3,4)=4$.

A three-dimensional example with $v=(3,-4,12)$ gives $\|v\|_1=19$, $\|v\|_2=13$, and $\|v\|_\infty=12$.

### Role in Transport Cost Modeling

#### Cost as a Function of Distance

A common transport cost model sets the cost of serving demand point $i$ from facility location $x$ as:

$$C_i(x)=w_i\cdot r\cdot d_p(x,a_i)$$

where $w_i$ is volume or shipment frequency, $r$ is the rate per unit-distance, and $a_i$ is the demand coordinate. The choice of $p$ is a modeling assumption about the physical transport system.

#### Calibrated Lp Distance for Road Networks

Observed road distances between locations are typically longer than straight-line distances and follow the street layout. A widely used approach fits a scaled, optionally rotated, $\ell_p$ distance to observed network distances:

$$\hat d(x,y)=k\left(|\Delta x'|^{p}+|\Delta y'|^{p}\right)^{1/p}$$

where $k$ is a circuity (detour) factor and $(\Delta x',\Delta y')$ are displacements measured in axes rotated by an angle $\theta$ to align with the dominant road orientation. Fitted values of $k$ and $p$ vary by region and road network. Published fits commonly place $p$ between 1 and 2 and $k$ above 1 [Inference: values are region-dependent and should be fitted to local data rather than assumed].

#### Choosing $p$ by Transport Mode

- **Orthogonal grid, sequential axis travel:** $p=1$.
- **Free-space or near-direct routing:** $p=2$.
- **Time-based travel with simultaneous independent axes (for example, automated storage and retrieval shuttles or gantries):** $p=\infty$, because the travel time is the larger of the horizontal and vertical times.
- **Mixed or irregular networks:** fit $p$ and $k$ from data.

```mermaid
flowchart TD
    A["Define transport mode and cost driver"] --> B{"Movement restricted to an orthogonal grid?"}
    B -- "Yes, sequential axes" --> C["Use p = 1 (Manhattan)"]
    B -- "No" --> D{"Axes move simultaneously and cost is travel time?"}
    D -- "Yes" --> E["Use p = infinity (Chebyshev)"]
    D -- "No" --> F{"Straight-line travel realistic?"}
    F -- "Yes" --> G["Use p = 2 (Euclidean)"]
    F -- "No" --> H["Calibrate k and p from observed network distances"]
    C --> I["Solve location problem"]
    E --> I
    G --> I
    H --> I
```

### Lp Distance in Facility Location

#### Weber (Minisum) Problem

Given demand points $a_1,\dots,a_m\in\mathbb{R}^2$ with weights $w_i>0$, find the facility location $x$ minimizing total weighted transport distance:

$$\min_{x}\ F_p(x)=\sum_{i=1}^{m}w_i\,\|x-a_i\|_p$$

The objective is convex for $p\ge1$. The solution method depends on $p$.

#### Case $p=1$: Separable Weighted Medians

Because $\|x-a_i\|_1=|x_1-a_{i1}|+|x_2-a_{i2}|$, the objective separates by coordinate. The optimum is the weighted median of the first coordinates paired with the weighted median of the second coordinates. A weighted median is the value $m$ such that the weight on each side does not exceed half the total weight.

#### Case $p=\infty$: Rotation to Manhattan

Use the rotation identity: transform each demand point to $(u_i,v_i)=(a_{i1}+a_{i2},\,a_{i1}-a_{i2})$, solve the $\ell_1$ problem with weighted medians in $(u,v)$, and transform back with $x_1=(u+v)/2$, $x_2=(u-v)/2$. The optimal cost is half the $\ell_1$ cost in the rotated space. This gives an exact planar solution without linear programming. In dimensions higher than 2 the rotation identity does not hold, and the problem is solved as a linear program.

#### Case $p=2$: Weiszfeld Iteration

The first-order condition gives a fixed-point iteration:

$$x^{(t+1)}=\frac{\sum_i w_i\,a_i/\|x^{(t)}-a_i\|_2}{\sum_i w_i/\|x^{(t)}-a_i\|_2}$$

This is a weighted average whose weights are inverse distances. It is undefined when an iterate coincides with a demand point $a_k$. The optimum lies exactly at $a_k$ when $w_k\ge\left\|\sum_{i\ne k}w_i\,\dfrac{a_i-a_k}{\|a_i-a_k\|_2}\right\|_2$ (Kuhn's optimality condition). Implementations guard with a small $\varepsilon$ in the denominators.

#### General $p\in(1,\infty)$: Generalized Weiszfeld

Setting the gradient to zero coordinate by coordinate yields a coordinate-wise reweighted average:

$$x_j^{(t+1)}=\frac{\sum_i c_{ij}\,a_{ij}}{\sum_i c_{ij}},\qquad c_{ij}=w_i\,d_i^{\,1-p}\,|x_j^{(t)}-a_{ij}|^{p-2}$$

where $d_i=\|x^{(t)}-a_i\|_p$. For $p=2$ this reduces to the standard Weiszfeld update. For $p<2$ the factor $|x_j-a_{ij}|^{p-2}$ is singular when a coordinate matches, so a small $\varepsilon$ floor is applied. Convergence behavior of this update is problem-dependent and may vary [Inference: it converged in the worked example below, but no general convergence guarantee is claimed here]. A general-purpose convex solver is a safe fallback.

#### Relation to the Center of Gravity

The center of gravity (weighted centroid) is:

$$\bar a=\frac{\sum_i w_i\,a_i}{\sum_i w_i}$$

It minimizes the weighted sum of squared Euclidean distances, $\sum_i w_i\|x-a_i\|_2^2$, not the sum of distances. Because squaring penalizes far-away points heavily, the centroid is pulled toward distant demand and usually differs from the Weber ($p=2$) optimum. The Weber optimum with $p=2$ is the exact minimizer of linear transport cost under straight-line distance, and the centroid is often used as its starting point.

### Worked Facility Example

**Example**

Five demand points with weights (shipment volumes):

| Point | Coordinates | Weight $w_i$ |
| --- | --- | --- |
| $a_1$ | (2, 8) | 40 |
| $a_2$ | (9, 9) | 25 |
| $a_3$ | (12, 3) | 30 |
| $a_4$ | (5, 1) | 20 |
| $a_5$ | (14, 11) | 35 |

Total weight is 150. The center of gravity is $\bar a\approx(8.367,\,6.933)$.

**Manhattan solution ($p=1$), by hand:**

- First coordinates sorted with cumulative weights: 2 (40), 5 (60), 9 (85), … The half-weight threshold is 75, reached at 9, so $x_1^*=9$.
- Second coordinates sorted with cumulative weights: 1 (20), 3 (50), 8 (90), … The threshold 75 is reached at 8, so $x_2^*=8$.
- Optimum $(9,8)$ with cost $280+25+240+220+280=1045$.

**Chebyshev solution ($p=\infty$), by rotation:**

- Rotated points $(u,v)=(x+y,\,x-y)$: $(10,-6)$, $(18,0)$, $(15,9)$, $(6,4)$, $(25,3)$.
- Weighted median of $u$: sorted 6, 10, 15, … cumulative weights 20, 60, 90, so $u^*=15$.
- Weighted median of $v$: sorted $-6$, 0, 3, … cumulative weights 40, 65, 100, so $v^*=3$.
- Back-transform: $x=(15+3)/2=9$, $y=(15-3)/2=6$. Optimum $(9,6)$.
- Rotated $\ell_1$ cost is 1440, so the Chebyshev cost is $1440/2=720$.

**Output**

Numerical results for several values of $p$ (optimizer results for non-integer $p$; trailing digits may vary slightly):

| $p$ | Optimal location | Total cost $F_p$ |
| --- | --- | --- |
| 1 | (9.000, 8.000) | 1045.00 |
| 1.5 | (8.994, 8.084) | 901.89 |
| 2 | (8.853, 7.957) | 844.93 |
| 4 | (8.502, 6.768) | 772.43 |
| $\infty$ | (9.000, 6.000) | 720.00 |

**Key Points**

- The total cost falls as $p$ rises, consistent with $\|x\|_p$ being non-increasing in $p$. Costs from different values of $p$ are not directly comparable as business outcomes unless they reflect physically different transport systems.
- The optimal site shifts, mainly in the second coordinate (8.0 down to 6.0), so the metric assumption changes the decision, not just the objective value.
- The Weber optimum for $p=2$, at $(8.853,\,7.957)$, differs from the center of gravity at $(8.367,\,6.933)$, because the centroid minimizes squared rather than linear distance.
- The generalized Weiszfeld update converged on this instance: 55 iterations for $p=1.5$ and 68 for $p=2$, reproducing the optimizer results.

### Python Implementation

```python
import numpy as np
from scipy.optimize import minimize
from scipy.spatial.distance import cdist

def minkowski(x, y, p):
    d = np.abs(np.asarray(x, float) - np.asarray(y, float))
    if np.isinf(p):
        return d.max()
    return (d ** p).sum() ** (1.0 / p)

# Pairwise distance matrix between two point sets
# D = cdist(XA, XB, metric="minkowski", p=1.5)

def weighted_median(v, w):
    order = np.argsort(v)
    cum = np.cumsum(w[order])
    return v[order][np.searchsorted(cum, w.sum() / 2)]

def weber_p1(pts, w):
    return np.array([weighted_median(pts[:, j], w) for j in range(2)])

def weber_pinf(pts, w):
    u = pts[:, 0] + pts[:, 1]
    v = pts[:, 0] - pts[:, 1]
    u_star, v_star = weighted_median(u, w), weighted_median(v, w)
    return np.array([(u_star + v_star) / 2, (u_star - v_star) / 2])

def weber_general(pts, w, p, iters=500, eps=1e-9, tol=1e-10):
    x = (w[:, None] * pts).sum(0) / w.sum()       # start at center of gravity
    for _ in range(iters):
        diff = x - pts
        d = np.maximum((np.abs(diff) ** p).sum(1) ** (1 / p), eps)
        new = np.empty_like(x)
        for j in range(pts.shape[1]):
            ad = np.maximum(np.abs(diff[:, j]), eps)
            c = w * d ** (1 - p) * ad ** (p - 2)
            new[j] = (c * pts[:, j]).sum() / c.sum()
        if np.abs(new - x).max() < tol:
            return new
        x = new
    return x

pts = np.array([[2, 8], [9, 9], [12, 3], [5, 1], [14, 11]], float)
w = np.array([40, 25, 30, 20, 35], float)

cost = lambda x, p: sum(wi * minkowski(x, a, p) for wi, a in zip(w, pts))
print(weber_p1(pts, w), cost(weber_p1(pts, w), 1))          # [9. 8.]  1045.0
print(weber_pinf(pts, w), cost(weber_pinf(pts, w), np.inf)) # [9. 6.]  720.0
print(weber_general(pts, w, 2.0))                           # approx [8.853 7.957]
```

For calibrating a road-network approximation from observed distances:

```python
from scipy.optimize import least_squares

def fit_kp(dx, dy, d_obs):
    def resid(theta):
        k, p = theta
        return k * (np.abs(dx) ** p + np.abs(dy) ** p) ** (1 / p) - d_obs
    return least_squares(resid, x0=[1.2, 1.5],
                         bounds=([0.5, 1.0], [3.0, 10.0])).x   # returns (k, p)
```

Behavior of numerical solvers may vary with starting points, tolerances, and library versions.

### Common Pitfalls

- **Using $p<1$:** violates the triangle inequality and makes the Weber objective non-convex.
- **Inconsistent units:** coordinates must be in the same unit. If one axis is in kilometers and another in minutes, rescale or weight the axes before applying $\ell_p$.
- **Geographic coordinates:** raw latitude and longitude degrees are not equal-length units, and $\ell_p$ on them distorts distances. Project to a planar system (or use great-circle distance) first.
- **Numerical overflow at large $p$:** compute $\|x\|_p=m\left(\sum_j|x_j/m|^p\right)^{1/p}$ with $m=\max_j|x_j|$, or switch to $\ell_\infty$.
- **Weiszfeld singularities:** an iterate landing on a demand point causes division by zero. Use an $\varepsilon$ floor and check Kuhn's condition.
- **Non-unique optima:** for $p=1$ and $p=\infty$ a flat region of optimal locations can occur when a median is attained over a weight tie. Tie-breaking should use secondary criteria such as land cost or access.
- **Treating the fitted metric as exact:** a calibrated $\ell_p$ distance approximates network distance. Validate with held-out routes and report error (for example, mean absolute percentage error) before relying on the result.
- **Centroid as optimum:** the center of gravity is not the minimizer of linear transport cost for any $p$ except as an approximation or starting point.

**Conclusion**

Minkowski distance unifies the main distance assumptions in logistics under one parameter. The value of $p$ encodes how the physical system combines movement along different axes. It also determines the geometry of the cost surface, the solver (weighted medians for $p=1$ and, after rotation, $p=\infty$; iterative reweighting for $1<p<\infty$), and the location chosen. Because the optimal site moves with $p$, the metric should be justified by the transport mode or fitted to observed network distances, not chosen for computational convenience.

**Related Topics**

- Weber problem and Weiszfeld algorithm convergence analysis
- Center-of-gravity method and its relationship to squared-distance minimization
- Circuity factors and road-network distance estimation
- Haversine and great-circle distance for geographic coordinates
- Rotated and weighted $\ell_p$ distances (anisotropic metrics)
- Minimax (center) location problems under $\ell_p$ norms
- Multi-facility location and location-allocation models
- Network distance versus Lp approximation validation
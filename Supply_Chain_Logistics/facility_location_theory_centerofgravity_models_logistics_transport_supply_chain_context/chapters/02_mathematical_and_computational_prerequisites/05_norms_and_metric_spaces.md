## Norms and Metric Spaces


### Overview

Every facility location model rests on a notion of "how far apart" two locations are. Norms and metric spaces formalize that notion. A **metric** is a function that assigns a nonnegative distance to each pair of points and obeys four axioms. A **norm** is a measure of vector length from which a metric is derived by $d(X,Y)=\lVert X-Y\rVert$. A **metric space** is a set equipped with a metric.

The choice of metric is a modeling decision with direct consequences: it determines the shape of equal-distance contours, the location of optimal facilities, the convexity of the objective, and the algorithm that applies. Euclidean distance models straight-line travel, rectilinear distance models grid-like streets, Chebyshev distance models simultaneous-axis movement, and shortest-path distance models real networks.

**Key Points**

- Every norm induces a metric, but not every metric comes from a norm (for example, shortest-path distance on a graph and the discrete metric are not norm-induced).
- The unit ball of a norm is a convex, symmetric set; its shape defines the geometry of coverage regions and bisectors.
- All norms on $\mathbb{R}^n$ are equivalent: they bound one another by constant factors, so they generate the same notion of convergence.
- Squared Euclidean distance is not a metric (it violates the triangle inequality), yet it is the objective behind the center of gravity.
- Road-network, asymmetric, and travel-time distances may violate symmetry or the triangle inequality in practice, so the assumptions of a model must be checked against the data.

### Metric Spaces

#### Definition

A **metric space** $(M,d)$ is a set $M$ with a function $d:M\times M\to[0,\infty)$ satisfying, for all $x,y,z\in M$:

| Axiom | Statement | Meaning |
| --- | --- | --- |
| Non-negativity | $d(x,y)\ge0$ | Distances are never negative |
| Identity of indiscernibles | $d(x,y)=0\iff x=y$ | Only a point is at zero distance from itself |
| Symmetry | $d(x,y)=d(y,x)$ | Travel from $x$ to $y$ costs the same as from $y$ to $x$ |
| Triangle inequality | $d(x,z)\le d(x,y)+d(y,z)$ | No detour is shorter than the direct route |

Relaxations of these axioms give useful variants:

| Variant | Axiom relaxed | Location-science example |
| --- | --- | --- |
| Pseudometric | $d(x,y)=0$ possible for $x\ne y$ | Aggregating zones so distinct points share a representative |
| Quasi-metric | Symmetry dropped | One-way streets, upstream versus downstream river transport |
| Semimetric | Triangle inequality dropped | Raw travel times with toll or routing quirks |
| Extended metric | Distance may be $+\infty$ | Disconnected networks, unreachable nodes |

#### Examples of Metric Spaces

| Space | Distance | Metric? |
| --- | --- | --- |
| $\mathbb{R}^n$ with Euclidean norm | $\lVert x-y\rVert_2$ | Yes |
| Connected graph with positive edge lengths | Shortest-path length | Yes (if undirected) |
| Any set with the discrete metric | $d(x,y)=1$ if $x\neq y$, else $0$ | Yes |
| Sphere with great-circle distance | Arc length | Yes |
| Hamming space (binary strings) | Number of differing positions | Yes |
| $\mathbb{R}^n$ with squared Euclidean | $\lVert x-y\rVert_2^2$ | No (fails triangle inequality) |
| Directed road network | Shortest directed path | Quasi-metric only |

**Example: Squared Euclidean Fails the Triangle Inequality**

On the real line take $x=0$, $y=1$, $z=2$.

| Quantity | Value |
| --- | --- |
| $d(x,z)=\lvert0-2\rvert^2$ | $4$ |
| $d(x,y)+d(y,z)=1+1$ | $2$ |

**Output**

The direct "distance" $4$ exceeds the two-leg sum $2$, so the triangle inequality fails. Squared distance is therefore a cost function, convenient because it is smooth and has a closed-form minimizer, but not a metric. Its square root, the ordinary Euclidean distance, is a metric.

#### Open Sets, Balls, and Convergence

The **open ball** of radius $r$ about $x$ is $B(x,r)=\{y:d(x,y)<r\}$ and the **closed ball** is $\bar B(x,r)=\{y:d(x,y)\le r\}$. A sequence $x_k$ **converges** to $x$ if $d(x_k,x)\to0$. A sequence is **Cauchy** if $d(x_k,x_m)\to0$ as $k,m\to\infty$. A metric space is **complete** if every Cauchy sequence converges within the space; $\mathbb{R}^n$ with any norm is complete. Completeness underlies convergence proofs for iterative algorithms such as the Weiszfeld procedure.

Coverage regions in covering models, $N_i=\{j:d_{ij}\le R\}$, are closed balls in the chosen metric.

### Norms

#### Definition

A **norm** on $\mathbb{R}^n$ is a function $\lVert\cdot\rVert:\mathbb{R}^n\to[0,\infty)$ satisfying:

| Axiom | Statement |
| --- | --- |
| Positive definiteness | $\lVert x\rVert=0\iff x=\mathbf{0}$ |
| Absolute homogeneity | $\lVert cx\rVert=\lvert c\rvert\,\lVert x\rVert$ for all scalars $c$ |
| Triangle inequality (subadditivity) | $\lVert x+y\rVert\le\lVert x\rVert+\lVert y\rVert$ |

Non-negativity follows from these axioms. The induced metric is $d(x,y)=\lVert x-y\rVert$, which automatically has the translation-invariance property $d(x+z,y+z)=d(x,y)$ and the homogeneity property $d(cx,cy)=\lvert c\rvert d(x,y)$.

A function satisfying only the last two axioms (and allowing zero for nonzero vectors) is a **seminorm**. A function with homogeneity and subadditivity relaxed to a one-sided scaling is a **gauge** (Minkowski functional), which can be asymmetric.

#### The $\ell_p$ Family

For $x=(x_1,\dots,x_n)$ and $1\le p<\infty$:

$$\lVert x\rVert_p=\Big(\sum_{i=1}^n\lvert x_i\rvert^p\Big)^{1/p},\qquad\lVert x\rVert_\infty=\max_i\lvert x_i\rvert$$

| Norm | Formula in the plane | Unit ball | Typical location use |
| --- | --- | --- | --- |
| $\ell_1$ (rectilinear, Manhattan, taxicab) | $\lvert x_1\rvert+\lvert x_2\rvert$ | Diamond (rotated square) | Grid street networks, warehouse picking aisles |
| $\ell_2$ (Euclidean) | $\sqrt{x_1^2+x_2^2}$ | Circle | Straight-line transport, air, pipelines, Weber problem |
| $\ell_p$, $1<p<2$ | $(\lvert x_1\rvert^p+\lvert x_2\rvert^p)^{1/p}$ | Between diamond and circle | Fitted road-distance models |
| $\ell_\infty$ (Chebyshev) | $\max(\lvert x_1\rvert,\lvert x_2\rvert)$ | Axis-aligned square | Simultaneous motion along two axes, gantry crane time |

For $0<p<1$, the expression $(\sum\lvert x_i\rvert^p)^{1/p}$ violates the triangle inequality and is a **quasi-norm**, not a norm; its unit ball is non-convex.

**Example: Norms of One Vector**

For $x=(3,-4)$:

| Norm | Computation | Value |
| --- | --- | --- |
| $\lVert x\rVert_1$ | $3+4$ | $7$ |
| $\lVert x\rVert_2$ | $\sqrt{9+16}$ | $5$ |
| $\lVert x\rVert_3$ | $(27+64)^{1/3}=91^{1/3}$ | $4.498$ |
| $\lVert x\rVert_\infty$ | $\max(3,4)$ | $4$ |

**Output**

The values decrease monotonically as $p$ increases: $7\ge5\ge4.498\ge4$. This reflects the general fact that $\lVert x\rVert_p$ is nonincreasing in $p$, with $\lVert x\rVert_\infty=\lim_{p\to\infty}\lVert x\rVert_p$.

#### Weighted, Block, and Polyhedral Norms

| Norm | Definition | Use |
| --- | --- | --- |
| Weighted $\ell_p$ | $(\sum_i a_i\lvert x_i\rvert^p)^{1/p}$, $a_i>0$ | Anisotropic travel costs, different cost per axis |
| Elliptical (quadratic form) norm | $\sqrt{x^\top Qx}$, $Q\succ0$ | Skewed or correlated axes |
| Block norm | Gauge of a convex symmetric polygon | Approximating road networks with preferred directions |
| Weighted-sum-of-axes | $a\lvert x_1\rvert+b\lvert x_2\rvert$ | Different horizontal and vertical per-unit costs |
| Mixed network-plus-radial (hub) metrics | Piecewise combinations | Hub-and-spoke or ring-and-radial road systems |

Block norms, defined by a convex polygon unit ball symmetric about the origin, include $\ell_1$ and $\ell_\infty$ as special cases and give location problems that can be solved as linear programs.

### Relationships Between Norms

#### Ordering and Equivalence

In $\mathbb{R}^n$, for every $x$:

$$\lVert x\rVert_\infty\le\lVert x\rVert_2\le\lVert x\rVert_1\le\sqrt n\,\lVert x\rVert_2\le n\,\lVert x\rVert_\infty$$

In the plane ($n=2$) this gives $\lVert x\rVert_2\le\lVert x\rVert_1\le\sqrt2\,\lVert x\rVert_2$, so rectilinear distance exceeds Euclidean distance by a factor between $1$ and $\sqrt2\approx1.414$.

More generally, any two norms on a finite-dimensional space are **equivalent**: there exist constants $0<c\le C$ with $c\lVert x\rVert_a\le\lVert x\rVert_b\le C\lVert x\rVert_a$. Equivalence implies that convergence, boundedness, and openness do not depend on the norm, although optimal locations and numerical constants do.

| Pair | Tight inequalities in $\mathbb{R}^2$ |
| --- | --- |
| $\ell_2$ vs $\ell_1$ | $\lVert x\rVert_2\le\lVert x\rVert_1\le\sqrt2\lVert x\rVert_2$ |
| $\ell_\infty$ vs $\ell_2$ | $\lVert x\rVert_\infty\le\lVert x\rVert_2\le\sqrt2\lVert x\rVert_\infty$ |
| $\ell_\infty$ vs $\ell_1$ | $\lVert x\rVert_\infty\le\lVert x\rVert_1\le2\lVert x\rVert_\infty$ |

**Example: Circuity Factor Between Rectilinear and Euclidean Distance**

For displacement $(a,b)$ at angle $\theta$ from the $x$-axis, the ratio of rectilinear to Euclidean length is $\lvert\cos\theta\rvert+\lvert\sin\theta\rvert$.

| Angle $\theta$ | Ratio $\ell_1/\ell_2$ |
| --- | --- |
| $0^\circ$ | $1.000$ |
| $30^\circ$ | $0.866+0.5=1.366$ |
| $45^\circ$ | $0.707+0.707=1.414$ |
| $60^\circ$ | $1.366$ |

**Output**

The ratio is largest ($\sqrt2$) for diagonal travel and equals $1$ for axis-aligned travel. Averaged uniformly over all directions in a perfect grid, the ratio is $4/\pi\approx1.273$, which is close to empirical circuity factors reported for street networks, although real values depend on the region. [Inference] Using a single scalar multiplier on Euclidean distance is often a reasonable approximation to a rectilinear network, but the quality of the approximation depends on how closely the streets follow a grid.

#### Dual Norms and Hölder's Inequality

The **dual norm** of $\lVert\cdot\rVert$ is $\lVert y\rVert_*=\sup\{x^\top y:\lVert x\rVert\le1\}$. The dual of $\ell_p$ is $\ell_q$ with $1/p+1/q=1$, so $\ell_1$ and $\ell_\infty$ are dual to each other and $\ell_2$ is self-dual. **Hölder's inequality** states

$$\lvert x^\top y\rvert\le\lVert x\rVert_p\lVert y\rVert_q,\qquad\tfrac1p+\tfrac1q=1$$

and the case $p=q=2$ is the Cauchy-Schwarz inequality. Dual norms appear in sensitivity analysis and in the optimality conditions for norm-based location problems: the gradient (subgradient) of $\lVert x\rVert$ has dual norm at most $1$.

### Geometry of Distance: Unit Balls, Bisectors, and Contours

#### Unit Balls

| Metric | Closed unit ball in $\mathbb{R}^2$ | Area of radius-$R$ ball | Perimeter of radius-$R$ ball (in that metric's own geometry) |
| --- | --- | --- | --- |
| $\ell_2$ | Disk | $\pi R^2$ | $2\pi R$ (Euclidean length) |
| $\ell_1$ | Diamond with vertices $(\pm R,0),(0,\pm R)$ | $2R^2$ | $4\sqrt2\,R$ (Euclidean length) |
| $\ell_\infty$ | Square $[-R,R]^2$ | $4R^2$ | $8R$ (Euclidean length) |

For the same radius $R$, the coverage area of a rectilinear ball ($2R^2$) is only about $64\%$ of the Euclidean disk ($\pi R^2\approx3.14R^2$), and the Chebyshev ball ($4R^2$) is about $127\%$ of the disk. The metric chosen for coverage therefore changes the count of facilities needed to cover a region.

#### Bisectors

The set of points equidistant from two facilities $P_1,P_2$ is the **bisector**.

| Metric | Bisector shape |
| --- | --- |
| $\ell_2$ | A straight line (perpendicular bisector) |
| $\ell_1$ | Piecewise linear; may contain a two-dimensional region when the facilities are aligned on a diagonal |
| $\ell_\infty$ | Piecewise linear; may also contain a two-dimensional region |
| Shortest-path network | Set of points and edge midpoints at equal network distance |

The possible two-dimensional equidistant regions under $\ell_1$ and $\ell_\infty$ mean that assignment rules need explicit tie-breaking, and Voronoi cells under these metrics can have unusual shapes.

**Example: Rectilinear Bisector Region**

Facilities at $P_1=(0,0)$ and $P_2=(2,2)$. The point $X=(x_1,x_2)$ with $x_1\ge2$, $x_2\le0$ has

$$d_1(X,P_1)=x_1+\lvert x_2\rvert=x_1-x_2,\qquad d_1(X,P_2)=(x_1-2)+(2-x_2)=x_1-x_2$$

**Output**

Every point in the quadrant $\{x_1\ge2,\ x_2\le0\}$ is equidistant from both facilities under rectilinear distance. The equidistant set is a full two-dimensional region, unlike the one-dimensional bisector line of Euclidean distance.

### Metrics on Networks and the Earth

#### Shortest-Path Metric

For a connected undirected graph $G=(N,E)$ with positive edge lengths $\ell_e$, the distance $d(i,j)$ is the minimum total length of an $i$-$j$ path. This is a metric on the node set. Extending it to points along edges (the continuous network) gives the metric space used for absolute medians and centers. Computation uses Dijkstra's algorithm for single-source and Floyd-Warshall (or repeated Dijkstra) for all pairs.

Directed graphs give quasi-metrics. Travel times with turn penalties or time-dependent congestion may violate the triangle inequality when expressed over a reduced node set, so the matrix should be passed through a shortest-path closure before use in models that assume a metric.

**Example: Metric Closure of a Distance Matrix**

A raw matrix of driving times (minutes) among three towns has $t(A,C)=50$, $t(A,B)=15$, $t(B,C)=20$.

| Pair | Raw time | Closure (min over paths) |
| --- | --- | --- |
| $A\to C$ | $50$ | $\min(50,15+20)=35$ |

**Output**

The raw entry $50$ violates the triangle inequality because the route through $B$ takes only $35$ minutes. Replacing the entry with $35$ restores the metric property, which matters because models that assume the triangle inequality (including many approximation algorithms for metric facility location) can give invalid guarantees otherwise.

#### Spherical and Geodesic Distance

On a sphere, the great-circle distance between points with latitudes $\varphi_1,\varphi_2$ and longitudes $\lambda_1,\lambda_2$ (radians) and radius $R$ is

$$d=2R\arcsin\sqrt{\sin^2\!\Big(\tfrac{\varphi_2-\varphi_1}{2}\Big)+\cos\varphi_1\cos\varphi_2\sin^2\!\Big(\tfrac{\lambda_2-\lambda_1}{2}\Big)}$$

This is a metric on the sphere. Ellipsoidal geodesic distance is more accurate for an oblate Earth, and the choice depends on the precision required. Applying planar Euclidean formulas directly to latitude and longitude in degrees does not produce a valid distance in kilometers.

### Norms and Convexity in Location Objectives

A norm is a convex function, and the sum of a norm composed with an affine map is convex. Consequently, for any norm $\lVert\cdot\rVert$ and nonnegative weights $w_i$:

$$F(X)=\sum_iw_i\lVert X-P_i\rVert$$

is convex, so every local minimizer is global. Strict convexity of the unit ball matters for uniqueness: for strictly convex norms such as $\ell_p$ with $1<p<\infty$ and non-collinear demand points, the minimizer is unique, whereas $\ell_1$ and $\ell_\infty$ can have entire segments or regions of optimal points.

| Norm | Objective $\sum_iw_i\lVert X-P_i\rVert$ | Solution method |
| --- | --- | --- |
| $\ell_2$ | Weber | Weiszfeld iteration, SOCP |
| $\ell_1$ | Separable | Coordinate-wise weighted medians |
| $\ell_\infty$ | Rotated-axis equivalent | Transformation to $\ell_1$ (see below), or LP |
| $\ell_p$, $1<p<\infty$ | Generalized Weber | Iterative methods; convex programming |
| Block norm | Piecewise linear | Linear programming |

#### The $\ell_\infty$-to-$\ell_1$ Rotation

In the plane, Chebyshev distance becomes rectilinear distance after a $45^\circ$ rotation and a scaling by $1/2$. With $u=x_1+x_2$ and $v=x_1-x_2$:

$$\lVert x\rVert_\infty=\max(\lvert x_1\rvert,\lvert x_2\rvert)=\tfrac12\big(\lvert u\rvert+\lvert v\rvert\big)$$

**Example: Verifying the Identity**

For $x=(3,-4)$: $u=-1$, $v=7$, so $\tfrac12(1+7)=4=\max(3,4)$.

**Output**

The identity holds. As a consequence, a planar Chebyshev location problem can be solved by transforming coordinates, solving the separable rectilinear problem with weighted medians in $(u,v)$ space, and mapping back.

**Example: Rectilinear Minisum via Weighted Medians**

Demand points $(0,0)$, $(4,1)$, $(6,5)$ with weights $2,3,1$ (total $6$).

| Coordinate | Sorted values with weights | Cumulative weight | Weighted median |
| --- | --- | --- | --- |
| $x_1$ | $0(2),\,4(3),\,6(1)$ | $2,\,5,\,6$ | $4$ (first point where cumulative $\ge3$) |
| $x_2$ | $0(2),\,1(3),\,5(1)$ | $2,\,5,\,6$ | $1$ |

**Output**

The optimal rectilinear facility is $(4,1)$, which coincides with the heaviest demand point. The total cost is $2(4+1)+3(0)+1(2+4)=16$.

### Distance Matrices and Their Properties

For a set of $m$ points, the **distance matrix** $D=[d_{ij}]$ is symmetric with zero diagonal when $d$ is a metric. Useful facts:

| Property | Statement |
| --- | --- |
| Metric matrix | Satisfies $d_{ik}\le d_{ij}+d_{jk}$ for all triples |
| Embeddability | Euclidean distance matrices are characterized by the positive semidefiniteness of the doubly centered squared-distance matrix (classical multidimensional scaling) |
| Storage | $O(m^2)$; large instances use sparse neighbor lists or on-the-fly computation |
| Verification | Check the triangle inequality in $O(m^3)$ time, or by Floyd-Warshall closure |

Vectorized computation of Euclidean distances uses $\lVert P_i-Q_j\rVert^2=\lVert P_i\rVert^2-2P_i\cdot Q_j+\lVert Q_j\rVert^2$, which is fast but can suffer cancellation error for nearly coincident points. [Inference] For coordinates with large magnitudes (such as projected meters in the millions), centering the coordinates before applying this identity usually reduces numerical error.

### Selecting a Metric

```mermaid
flowchart TD
    A["Define the travel environment"] --> B{"Is movement constrained<br/>to a real road or rail network?"}
    B -- "Yes" --> C["Use shortest-path (network) distance<br/>and compute metric closure"]
    B -- "No" --> D{"Is travel along<br/>two perpendicular axes?"}
    D -- "Yes, one at a time" --> E["Rectilinear l1"]
    D -- "Yes, simultaneously" --> F["Chebyshev l-infinity"]
    D -- "No, free straight-line travel" --> G{"Is the region large<br/>(hundreds of km or more)?"}
    G -- "Yes" --> H["Great-circle or ellipsoidal distance"]
    G -- "No" --> I["Euclidean l2 in a projected system"]
    C --> J["Calibrate: compare to observed distances"]
    E --> J
    F --> J
    H --> J
    I --> J
    J --> K["Optionally fit l_p or a circuity factor"]
```

#### Calibrating a Metric to Data

Empirical studies of road distance often fit a model of the form

$$\hat d(P,Q)=\kappa\,\lVert P-Q\rVert_p$$

with a circuity multiplier $\kappa\ge1$ and exponent $p\in[1,2]$ estimated by least squares from observed route distances. [Unverified] Reported circuity factors vary by country and urban form, so the parameters should be estimated from local data rather than taken from published averages.

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Unit Balls of Common Norms (svg_diagram)</title>
<rect x="0" y="0" width="700" height="330" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Unit Balls of Common Norms (svg_diagram)</text>
<line x1="40" y1="160" x2="200" y2="160" stroke="#bbbbbb" stroke-width="1" />
<line x1="120" y1="80" x2="120" y2="240" stroke="#bbbbbb" stroke-width="1" />
<polygon points="120,90 190,160 120,230 50,160" fill="#e8f1fb" stroke="#4a78b5" stroke-width="2" />
<text x="120" y="268" text-anchor="middle" font-size="13" font-weight="bold" fill="#1d3c66">l1 (diamond)</text>
<text x="120" y="286" text-anchor="middle" font-size="11" fill="#222222">rectilinear distance</text>
<line x1="270" y1="160" x2="430" y2="160" stroke="#bbbbbb" stroke-width="1" />
<line x1="350" y1="80" x2="350" y2="240" stroke="#bbbbbb" stroke-width="1" />
<circle cx="350" cy="160" r="70" fill="#eaf6ea" stroke="#4f9a4f" stroke-width="2" />
<text x="350" y="268" text-anchor="middle" font-size="13" font-weight="bold" fill="#1f5a1f">l2 (circle)</text>
<text x="350" y="286" text-anchor="middle" font-size="11" fill="#222222">Euclidean distance</text>
<line x1="500" y1="160" x2="660" y2="160" stroke="#bbbbbb" stroke-width="1" />
<line x1="580" y1="80" x2="580" y2="240" stroke="#bbbbbb" stroke-width="1" />
<rect x="510" y="90" width="140" height="140" fill="#fdf1e3" stroke="#c98a3a" stroke-width="2" />
<text x="580" y="268" text-anchor="middle" font-size="13" font-weight="bold" fill="#6b4410">l-infinity (square)</text>
<text x="580" y="286" text-anchor="middle" font-size="11" fill="#222222">Chebyshev distance</text>
<text x="350" y="318" text-anchor="middle" font-size="11" fill="#555555">Each shape is the set of points at distance at most 1 from the center; schematic only</text>
</svg>

### Numerical Implementation

```python
import numpy as np
from itertools import product

def lp_norm(x, p):
    x = np.abs(np.asarray(x, dtype=float))
    if np.isinf(p):
        return x.max()
    return (x ** p).sum() ** (1.0 / p)

def check_metric(D, tol=1e-9):
    """Return (symmetric, zero_diagonal, triangle_ok) for a distance matrix."""
    D = np.asarray(D, dtype=float)
    sym = np.allclose(D, D.T, atol=tol)
    diag = np.allclose(np.diag(D), 0.0, atol=tol)
    m = len(D)
    tri = all(D[i, k] <= D[i, j] + D[j, k] + tol
              for i, j, k in product(range(m), repeat=3))
    return sym, diag, tri

def metric_closure(D):
    """Floyd-Warshall shortest-path closure of a distance matrix."""
    D = np.array(D, dtype=float)
    for k in range(len(D)):
        D = np.minimum(D, D[:, [k]] + D[[k], :])
    return D

x = (3, -4)
print([round(lp_norm(x, p), 3) for p in (1, 2, 3, np.inf)])

# Raw driving times among towns A, B, C (A-C violates the triangle inequality).
D = np.array([[0, 15, 50],
              [15, 0, 20],
              [50, 20, 0]])
print(check_metric(D))
Dc = metric_closure(D)
print(Dc[0, 2], check_metric(Dc))

# Chebyshev identity: max(|x1|,|x2|) = (|x1+x2| + |x1-x2|) / 2
print(max(abs(3), abs(-4)), (abs(3 + -4) + abs(3 - -4)) / 2)
```

Expected printed output (hand-verified from the worked examples above):



```
[7.0, 5.0, 4.498, 4.0]
(True, True, False)
35.0 (True, True, True)
4 4.0
```

Exact formatting may vary slightly across Python and NumPy versions.

### Common Pitfalls

- **Treating squared distance as a metric:** it fails the triangle inequality, so metric-based guarantees (for example, approximation ratios for metric facility location) do not apply to it.
- **Assuming symmetry on road data:** one-way streets and directional congestion make travel times asymmetric, so a quasi-metric treatment is required.
- **Unverified triangle inequality in raw matrices:** matrices assembled from separate queries or rounded values can contain violations; apply a shortest-path closure before using them in metric-dependent algorithms.
- **Using $\ell_p$ with $p<1$ and calling it a norm:** it is a quasi-norm with a non-convex unit ball, and convex optimization theory does not apply.
- **Applying planar Euclidean formulas to latitude and longitude:** degrees are angular, so distances are distorted away from the equator; project coordinates or use great-circle distance.
- **Ignoring tie regions under $\ell_1$ and $\ell_\infty$:** bisectors can be two-dimensional, so assignments and Voronoi cells need deterministic tie-breaking.
- **Rotating a rectilinear problem:** $\ell_1$ distance is not invariant under rotation, so rotating the map changes distances and optimal locations, whereas Euclidean distance is rotation-invariant.
- **Mixing units across axes:** a norm combines coordinates, so each axis must use consistent units (convert degrees to kilometers before measuring).
- **Overlooking that equivalent norms still change the answer:** norm equivalence guarantees the same convergence behavior, not the same optimal location.
- **Cancellation error in vectorized distance formulas:** the expansion of squared distances can lose precision for nearly coincident points or large coordinates.

Behavior of distance computations and metric checks varies with data quality, numerical precision, and implementation, so validate on small hand-checkable cases.

**Conclusion**

Norms and metric spaces provide the formal foundation for measuring distance in facility location. A metric is defined by four axioms, a norm induces a translation-invariant, homogeneous metric, and the $\ell_p$ family supplies Euclidean, rectilinear, and Chebyshev distances with distinct unit-ball geometry, bisectors, coverage areas, and solution methods. Norms are convex, which makes norm-based minisum and minimax objectives tractable, while network, spherical, and empirically calibrated metrics adapt the framework to real transportation systems. Choosing, calibrating, and validating the metric, including checking symmetry and the triangle inequality in real distance data, is a modeling step that precedes and shapes every subsequent optimization.

**Related Topics**

- Weiszfeld algorithm and generalized Weber problems under $\ell_p$ norms
- Block norms and polyhedral-gauge location problems
- Shortest-path algorithms and metric closure
- Voronoi diagrams under non-Euclidean metrics
- Convex analysis: dual norms, subdifferentials, and conjugates
- Classical multidimensional scaling and distance-matrix embedding
- Great-circle and ellipsoidal geodesic distance computation
- Calibration of road-distance circuity factors from observed data
## Rectilinear (Manhattan) Distance

### Overview

**Rectilinear distance**, also called Manhattan, taxicab, city-block or $\ell_1$ distance, is the sum of the absolute coordinate differences between two points. It measures travel that is restricted to axis-parallel segments, as on a street grid, in a warehouse with orthogonal aisles, or along gantry rails.

In facility location it is the distance behind the **rectilinear Weber (minisum) problem**, which separates into two independent one-dimensional **weighted-median** problems. Its optimum is a median, not a centroid, which makes it robust to remote demand points, and it is often non-unique.

**Key Points**

- $d_1(x,y)=\sum_i|x_i-y_i|$ is a true metric, but it is **not rotation-invariant**: results depend on how the axes are oriented relative to the actual grid.
- In the plane, rectilinear distance becomes Chebyshev ($\ell_\infty$) distance after a $45^\circ$ rotation and scaling, which simplifies minimax and nearest-neighbor computations.
- The minisum optimum is given by **weighted medians** of the $x$ and $y$ coordinates, computed independently, and it can be an entire interval or rectangle of equally good sites.
- It never underestimates the Euclidean distance: $d_2\le d_1\le\sqrt{n}\,d_2$.
- For straight trips with uniformly random orientation on a perfect obstacle-free grid, the average ratio $d_1/d_2$ is $4/\pi\approx1.273$.

### Definition and Formulation

For $x,y\in\mathbb{R}^n$:

$$d_1(x,y)=\lVert x-y\rVert_1=\sum_{i=1}^{n}|x_i-y_i|$$

In the plane:

$$d_1\big((x_1,y_1),(x_2,y_2)\big)=|x_1-x_2|+|y_1-y_2|$$

**Axis-specific rates.** When the two axes have different unit costs $\alpha$ and $\beta$, the weighted form is $\alpha|\Delta x|+\beta|\Delta y|$, which remains separable.

**Example**

Two sites at $(2,3)$ and $(8,1)$ on a grid with unit km: $d_1=6+2=8$ km, while the straight-line distance is $\sqrt{40}\approx6.32$ km. At $1.50 per km, the grid trip costs $12.00 and the straight-line proxy gives $9.49.

### Mathematical Properties

#### Metric Axioms

$d_1$ satisfies non-negativity, identity of indiscernibles, symmetry and the triangle inequality, so it is a genuine metric. The triangle inequality follows from the scalar inequality $|a+b|\le|a|+|b|$ applied to each coordinate.

#### Invariance and Scaling

- Invariant under translation, reflection about an axis and swapping of axes.
- **Not invariant under general rotation.** A vector of Euclidean length 5 can have $\ell_1$ length anywhere between 5 (axis-aligned) and $5\sqrt2\approx7.07$ ($45^\circ$ offset).
- Homogeneous: $d_1(\alpha x,\alpha y)=|\alpha|\,d_1(x,y)$.
- Sensitive to the unit of each axis, so coordinates must share a common unit.

#### Relationship to Other Norms

For $z=x-y\in\mathbb{R}^n$:

$$\lVert z\rVert_\infty\le\lVert z\rVert_2\le\lVert z\rVert_1\le\sqrt{n}\,\lVert z\rVert_2$$

In the plane, $d_1\le\sqrt2\,d_2$, with equality when the displacement is at $45^\circ$ to the axes, and $d_1=d_2$ when the displacement is axis-aligned.

#### The $45^\circ$ Rotation Identity

With the transformation $u=x+y$ and $v=x-y$:

$$d_1(p,q)=\max\big(|u_p-u_q|,\;|v_p-v_q|\big)=d_\infty\big((u_p,v_p),(u_q,v_q)\big)$$

Rectilinear problems in the plane can therefore be converted into Chebyshev problems, which are often simpler.

#### Isodistance Shape and Geometry

- The set of points at distance $r$ from a center is a **diamond** (a square rotated $45^\circ$) with vertices on the axes. The ball $\{|x|+|y|\le r\}$ has area $2r^2$, compared with $\pi r^2$ for the Euclidean disk and $4r^2$ for the Chebyshev square.
- For integer $r$, the number of integer lattice points within rectilinear radius $r$ is $2r^2+2r+1$.
- **Many shortest paths:** between two grid points offset by $m$ and $n$ blocks, every monotone staircase path has the same length, and there are $\binom{m+n}{m}$ of them.
- **Thick bisectors:** the set of points equidistant from two sites can contain two-dimensional regions (for example, when the sites lie on a $45^\circ$ diagonal), so nearest-facility assignment can have ties over areas, unlike the Euclidean perpendicular bisector, which is always a line.

(svg_diagram) The figure shows the unit balls for the three common distances.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 330" role="img" font-family="sans-serif">
<title>Unit Balls of L1, L2 and Linf Distance (svg_diagram)</title>
<text x="210" y="22" text-anchor="middle" font-size="13" fill="currentColor">Unit Balls of L1, L2 and Linf Distance (svg_diagram)</text>
<line x1="90" y1="170" x2="330" y2="170" stroke="currentColor" stroke-opacity="0.3" />
<line x1="210" y1="50" x2="210" y2="290" stroke="currentColor" stroke-opacity="0.3" />
<rect x="110" y="70" width="200" height="200" fill="none" stroke="#8e6bbf" stroke-width="2" stroke-dasharray="6 4" />
<circle cx="210" cy="170" r="100" fill="none" stroke="#2e9e5b" stroke-width="2" />
<polygon points="210,70 310,170 210,270 110,170" fill="#4a90d9" fill-opacity="0.18" stroke="#4a90d9" stroke-width="2.5" />
<circle cx="210" cy="170" r="3" fill="currentColor" />
<text x="316" y="164" font-size="10" fill="currentColor">(r, 0)</text>
<text x="216" y="66" font-size="10" fill="currentColor">(0, r)</text>
<rect x="30" y="298" width="10" height="10" fill="#4a90d9" />
<text x="44" y="307" font-size="10" fill="currentColor">L1 diamond, area 2r²</text>
<rect x="160" y="298" width="10" height="10" fill="#2e9e5b" />
<text x="174" y="307" font-size="10" fill="currentColor">L2 circle, area πr²</text>
<rect x="285" y="298" width="10" height="10" fill="#8e6bbf" />
<text x="299" y="307" font-size="10" fill="currentColor">Linf square, 4r²</text>
<text x="210" y="324" text-anchor="middle" font-size="10" fill="currentColor">All three balls have the same extent along each axis</text>
</svg>

### Comparison of Distance Measures

| Aspect | Rectilinear $\ell_1$ | Euclidean $\ell_2$ | Chebyshev $\ell_\infty$ |
| --- | --- | --- | --- |
| Formula (plane) | $|\Delta x|+|\Delta y|$ | $\sqrt{\Delta x^2+\Delta y^2}$ | $\max(|\Delta x|,|\Delta y|)$ |
| Ball shape | Diamond | Circle | Axis-aligned square |
| Rotation invariant | No | Yes | No |
| Movement model | One axis at a time | Any direction | Both axes simultaneously |
| Minisum solution | Weighted medians (per axis) | Weiszfeld iteration | Linear programming |
| Typical use | Street grids, aisles | Air, pipeline, drone, screening | Crane or gantry travel time |

### Role in Facility Location

#### The Rectilinear Weber (Minisum) Problem

For demand points $(a_i,b_i)$ with weights $w_i>0$ and total weight $W=\sum_i w_i$:

$$\min_{x,y}\;F(x,y)=\sum_{i}w_i\big(|x-a_i|+|y-b_i|\big)=F_x(x)+F_y(y)$$

The objective is **separable**: the optimal $x$ depends only on the $a_i$, and the optimal $y$ only on the $b_i$. Each part is a convex, piecewise-linear function. The slope of $F_x$ at a point $x$ is $\sum_{a_i<x}w_i-\sum_{a_i>x}w_i$.

#### Weighted Median

A value $m$ is a **weighted median** of coordinates $a_i$ with weights $w_i$ if:

$$\sum_{a_i<m}w_i\le\frac{W}{2}\quad\text{and}\quad\sum_{a_i>m}w_i\le\frac{W}{2}$$

The optimal $x$ is any weighted median of the $a_i$, and the optimal $y$ is any weighted median of the $b_i$. When the cumulative weight at some coordinate equals exactly $W/2$, the objective is flat between that coordinate and the next, and **every point in the interval is optimal**. If this happens in both axes, the optimal set is a rectangle. A consequence is that an optimal location always exists at an intersection of a vertical and a horizontal line through demand points (a Hanan-grid property), so it suffices to search that finite set.

**Algorithm.** Sort each coordinate (with weights), accumulate weights, and stop at the first coordinate where the cumulative weight reaches $W/2$. The time is $O(m\log m)$ for $m$ demand points.

#### Median vs Centroid

| Objective | Minimizer | Behavior with a remote point |
| --- | --- | --- |
| Rectilinear (sum of $|\cdot|$) | Weighted median per axis | Barely moves; robust to outliers |
| Squared Euclidean | Weighted centroid | Moves linearly with every point; sensitive |

The median is unaffected by how far an extreme point lies, only by which side of the median it falls on.

#### Rectilinear Minimax (1-Center)

The minimax problem minimizes the largest distance, $\min_x\max_i d_1(x,a_i)$, which matters when a service radius must be guaranteed. Using the $45^\circ$ rotation $u=x+y$, $v=x-y$, the problem becomes the Chebyshev problem of centering the bounding box of the transformed points:

$$u^*=\frac{u_{\max}+u_{\min}}{2},\quad v^*=\frac{v_{\max}+v_{\min}}{2},\quad r^*=\max\!\left(\frac{u_{\max}-u_{\min}}{2},\;\frac{v_{\max}-v_{\min}}{2}\right)$$

The center in the original coordinates is $x^*=(u^*+v^*)/2$, $y^*=(u^*-v^*)/2$. The solution is non-unique when the two half-ranges differ, since the box has slack in the shorter direction.

#### Pairwise Distance Sums

Because $d_1$ is separable, the sum of all pairwise distances reduces to one-dimensional sums. For sorted values $x_{(1)}\le\dots\le x_{(n)}$:

$$\sum_{i<j}|x_i-x_j|=\sum_{k=1}^{n}(2k-n-1)\,x_{(k)}$$

This evaluates in $O(n\log n)$ instead of $O(n^2)$.

### Where Rectilinear Distance Fits Logistics

| Setting | Why $\ell_1$ applies | Remarks |
| --- | --- | --- |
| Urban grid delivery | Streets run along two orthogonal directions | Align axes to the street grid; real grids may be rotated (the Manhattan grid is rotated roughly $29^\circ$ from true north) |
| Warehouse picking | Pickers move along aisles and cross-aisles | Real routing is constrained by aisle layout and heuristics (S-shape, return), so $\ell_1$ is an approximation |
| Gantry, conveyor and rail layouts | Movement along orthogonal rails | Matches the geometry directly |
| AS/RS crane travel | Horizontal and vertical motion occur *simultaneously* | Travel time is $\max(\Delta x/v_x,\Delta y/v_y)$, a Chebyshev measure, not $\ell_1$ (ignoring acceleration) |
| Facility screening in grid-like cities | Closer to network distance than Euclidean | Validate against routing data |

**Relation to circuity.** If straight trips have uniformly random orientation on an obstacle-free grid, the expected ratio of rectilinear to Euclidean length is:

$$\mathbb{E}\big[|\cos\theta|+|\sin\theta|\big]=\frac{4}{\pi}\approx1.273$$

This is consistent with the commonly cited road circuity range of roughly 1.2–1.4 for many networks, although actual values vary with network density, barriers and orientation. The $\ell_p$ family $d_p=(|\Delta x|^p+|\Delta y|^p)^{1/p}$ interpolates between the two extremes ($p=1$ rectilinear, $p=2$ Euclidean), and fitted exponents for real road networks usually lie between them.

### Geographic Coordinates

- Do not apply $\ell_1$ to raw latitude and longitude in degrees as if they were planar. One degree of longitude spans $\cos\varphi$ times the length of one degree of latitude.
- For a local approximation with mean Earth radius $R$ and mean latitude $\varphi_m$:

$$d_1\approx R\big(|\Delta\varphi|+|\Delta\lambda|\cos\varphi_m\big),\quad\text{angles in radians}$$

- For regional studies, project to a planar coordinate system (a UTM zone or national grid), then rotate to the local street grid before applying $\ell_1$.

### Computation and Numerical Practice

- **Cost:** $O(n)$ per pair with no square root, and no cancellation issues of the Gram-matrix expansion used for Euclidean distance.
- **Libraries:** pairwise matrices are available as the "cityblock" metric in common scientific libraries, or from NumPy broadcasting.
- **Rotation of axes:** if the street grid is not aligned with the coordinate axes, rotate points before computing $\ell_1$, or the result will be biased.
- **Medians:** use weighted-median routines with explicit tie handling, because the optimal set may be an interval.
- **Tie-aware assignment:** with thick bisectors, nearest-facility assignment may need deterministic tie-breaking rules.

### Worked Example (Python, executed)

The script verifies the $45^\circ$ identity, rotation dependence, path counting, the weighted-median solution with its non-unique optimum, outlier robustness, the rectilinear 1-center, the sorted pairwise-sum shortcut and the $4/\pi$ ratio.

```python
import math, itertools
import numpy as np

# ---- 1. Definition, 45-degree rotation identity (L1 in 2D == L_inf of (x+y, x-y)) ----
rng = np.random.default_rng(7)
A = rng.uniform(0, 100, (1000, 2)); B = rng.uniform(0, 100, (1000, 2))
d1 = np.abs(A - B).sum(1)
uA, vA = A[:, 0] + A[:, 1], A[:, 0] - A[:, 1]
uB, vB = B[:, 0] + B[:, 1], B[:, 0] - B[:, 1]
dinf_rot = np.maximum(np.abs(uA - uB), np.abs(vA - vB))
print("d1 == Linf after 45-degree transform:", bool(np.allclose(d1, dinf_rot)))

# ---- 2. Not rotation invariant ----
z = np.array([3.0, 4.0])
for deg in (0, 30, 45, 90):
    t = math.radians(deg)
    R = np.array([[math.cos(t), -math.sin(t)], [math.sin(t), math.cos(t)]])
    zr = R @ z
    print(f"rotation {deg:3d} deg: L2 = {np.linalg.norm(zr):.3f}  L1 = {np.abs(zr).sum():.3f}")

# ---- 3. Number of shortest grid paths = C(m+n, m) ----
m, n = 4, 3
dp = np.zeros((m + 1, n + 1), dtype=int); dp[0, :] = 1; dp[:, 0] = 1
for i in range(1, m + 1):
    for j in range(1, n + 1):
        dp[i, j] = dp[i-1, j] + dp[i, j-1]
print("paths by DP:", dp[m, n], "| C(m+n,m):", math.comb(m + n, m))

# ---- 4. Rectilinear Weber problem: weighted medians ----
pts = np.array([[2,3],[8,1],[5,9],[9,7],[1,6]], float)
w = np.array([4,2,3,1,2], float); W = w.sum()
def wmedian_interval(vals, w):
    order = np.argsort(vals); v, ww = vals[order], w[order]
    cum = np.cumsum(ww); half = ww.sum()/2
    lo = v[np.searchsorted(cum, half - 1e-12)]            # first value with cum >= half
    hi = v[np.searchsorted(cum, half + 1e-12)] if cum[-1] > half else v[-1]
    return float(lo), float(hi)
ix, iy = wmedian_interval(pts[:, 0], w), wmedian_interval(pts[:, 1], w)
print("optimal x interval:", ix, "| optimal y interval:", iy)
F1 = lambda p, P=pts, ww=w: float((ww*np.abs(P - p).sum(1)).sum())
print("L1 cost at (2,3):", F1(np.array([2,3.])), "| at (5,6):", F1(np.array([5,6.])), "| at (3.5,4.5):", F1(np.array([3.5,4.5])))
grid = [(x, y) for x in np.arange(0, 10.01, 0.5) for y in np.arange(0, 10.01, 0.5)]
costs = np.array([F1(np.array(g)) for g in grid]); best = costs.min()
opt = [g for g, c in zip(grid, costs) if abs(c - best) < 1e-9]
print("grid-search minimum:", best, "| optimal grid x range:", (float(min(o[0] for o in opt)), float(max(o[0] for o in opt))),
      "| y range:", (float(min(o[1] for o in opt)), float(max(o[1] for o in opt))), "| #optimal grid points:", len(opt))
cen = (w[:, None]*pts).sum(0)/W
print("centroid:", np.round(cen, 3), "| L1 cost at centroid:", round(F1(cen), 3),
      "| gap % vs optimum:", round(100*(F1(cen)/best - 1), 2))

# ---- 5. Outlier robustness: median vs centroid ----
P2 = np.vstack([pts, [100, 100]]); w2 = np.append(w, 1.0)
cen2 = (w2[:, None]*P2).sum(0)/w2.sum()
print("with remote point -> x interval:", wmedian_interval(P2[:, 0], w2), "y interval:", wmedian_interval(P2[:, 1], w2),
      "| centroid:", np.round(cen2, 3))
print("L1 cost at median (5,6):", F1(np.array([5, 6.]), P2, w2), "| at centroid:", round(F1(cen2, P2, w2), 3),
      "| centroid excess %:", round(100*(F1(cen2, P2, w2)/F1(np.array([5, 6.]), P2, w2) - 1), 1))

# ---- 6. Rectilinear 1-center via 45-degree rotation ----
Q = np.array([[0,0],[10,2],[4,9],[7,7],[1,6]], float)
u, v = Q[:, 0] + Q[:, 1], Q[:, 0] - Q[:, 1]
uc, vc = (u.max() + u.min())/2, (v.max() + v.min())/2
rad = max((u.max() - u.min())/2, (v.max() - v.min())/2)
cx, cy = (uc + vc)/2, (uc - vc)/2
print("1-center:", (float(cx), float(cy)), "| radius:", rad, "| max L1 dist at center:", float(np.abs(Q - [cx, cy]).sum(1).max()))
g = np.arange(-5, 15.01, 0.25)
best_r = min(float(np.abs(Q - [x, y]).sum(1).max()) for x in g for y in g)
print("brute-force min of max L1 distance:", best_r)

# ---- 7. Sum of pairwise L1 distances via sorting ----
X = rng.uniform(0, 100, (300, 2))
def pair_sum_1d(a):
    s = np.sort(a); k = np.arange(1, len(a) + 1)
    return float(((2*k - len(a) - 1)*s).sum())
fast = pair_sum_1d(X[:, 0]) + pair_sum_1d(X[:, 1])
brute = sum(float(np.abs(X[i] - X[j]).sum()) for i in range(len(X)) for j in range(i + 1, len(X)))
print("pairwise L1 sum fast vs brute:", round(fast, 4), round(brute, 4))

# ---- 8. Mean ratio d1/d2 for uniformly random orientation on a perfect grid ----
th = rng.uniform(0, 2*math.pi, 1_000_000)
print("MC mean of |cos|+|sin|:", round(float((np.abs(np.cos(th)) + np.abs(np.sin(th))).mean()), 4), "| 4/pi:", round(4/math.pi, 4))
```

**Output**

```text
d1 == Linf after 45-degree transform: True
rotation   0 deg: L2 = 5.000  L1 = 7.000
rotation  30 deg: L2 = 5.000  L1 = 5.562
rotation  45 deg: L2 = 5.000  L1 = 5.657
rotation  90 deg: L2 = 5.000  L1 = 7.000
paths by DP: 35 | C(m+n,m): 35
optimal x interval: (2.0, 5.0) | optimal y interval: (3.0, 6.0)
L1 cost at (2,3): 62.0 | at (5,6): 62.0 | at (3.5,4.5): 62.0
grid-search minimum: 62.0 | optimal grid x range: (2.0, 5.0) | y range: (3.0, 6.0) | #optimal grid points: 49
centroid: [4.167 5.   ] | L1 cost at centroid: 62.0 | gap % vs optimum: 0.0
with remote point -> x interval: (5.0, 5.0) y interval: (6.0, 6.0) | centroid: [11.538 12.308]
L1 cost at median (5,6): 251.0 | at centroid: 352.308 | centroid excess %: 40.4
1-center: (4.25, 2.75) | radius: 7.0 | max L1 dist at center: 7.0
brute-force min of max L1 distance: 7.0
pairwise L1 sum fast vs brute: 2970211.7239 2970211.7239
MC mean of |cos|+|sin|: 1.2734 | 4/pi: 1.2732
```

**Interpretation**

- **Rotation identity:** $d_1$ equals the Chebyshev distance of the transformed coordinates across all 1,000 random pairs.
- **Rotation dependence:** the vector $(3,4)$ keeps $\ell_2=5$ under every rotation, but its $\ell_1$ length changes between 7.000 and 5.562 as the angle changes. The axes must therefore be aligned with the real grid.
- **Paths:** the dynamic program counts 35 shortest paths for a $4\times3$ offset, matching $\binom{7}{4}=35$.
- **Weighted medians:** the cumulative weight reaches exactly half (6 of 12) at $x=2$ and at $y=3$, so the optimal set is the rectangle $[2,5]\times[3,6]$. Every point in it costs 62, and the grid search finds 49 optimal grid points ($7\times7$ at 0.5 spacing), confirming the theory.
- **Centroid in this instance:** the centroid $(4.17,5.0)$ happens to fall inside the optimal rectangle, so its gap is 0%. This is incidental and not guaranteed.
- **Outlier:** with one remote point of weight 1 at $(100,100)$, the median becomes a unique point $(5,6)$ with cost 251, while the centroid jumps to $(11.54,12.31)$ with cost 352.31, which is 40.4% higher.
- **1-center:** the rotation method gives center $(4.25,2.75)$ and radius 7, which matches the brute-force minimum of the maximum rectilinear distance (7.0).
- **Pairwise sums:** the sorted shortcut matches the $O(n^2)$ brute force.
- **Average ratio:** the Monte Carlo mean of $|\cos\theta|+|\sin\theta|$ is 1.2734, close to $4/\pi\approx1.2732$.

Results depend on the instance and the data, and these figures are for illustration.

(mermaid) The decision flow selects among rectilinear, Chebyshev, Euclidean and network distance.

```mermaid
flowchart TD
    S["Choose a distance measure"] --> Q1{"Movement restricted to orthogonal axes?"}
    Q1 -->|"Yes, one axis at a time"| Q2{"Grid axes aligned with coordinate axes?"}
    Q2 -->|"No"| R["Rotate coordinates to the street or aisle grid"]
    R --> L1["Rectilinear L1 distance"]
    Q2 -->|"Yes"| L1
    Q1 -->|"No"| Q3{"Both axes move simultaneously, e.g. crane or gantry?"}
    Q3 -->|"Yes"| LI["Chebyshev Linf distance with per-axis speeds"]
    Q3 -->|"No"| Q4{"Real road network data available?"}
    Q4 -->|"Yes"| N["Network shortest-path distance"]
    Q4 -->|"No"| E["Euclidean distance times a circuity factor"]
```

### Limitations

- **Idealized grid:** real networks have diagonal arterials, one-way streets, barriers, rivers and congestion, so $\ell_1$ can overestimate where diagonals exist and underestimate where barriers force detours.
- **Orientation dependence:** a grid rotated relative to the coordinate axes inflates or deflates the distance unless coordinates are rotated first.
- **Non-unique optima:** the minisum solution and the 1-center may be intervals or regions, so downstream decisions need explicit tie-breaking (for example, by land cost or accessibility).
- **Non-differentiable objective:** gradient methods are not applicable, though the separable median structure makes them unnecessary.
- **Cost model:** it assumes cost proportional to distance, so tapering rates, fixed charges, time and mode effects are ignored.
- **Not a travel-time model:** distance is not time, and congestion, speed limits and turn penalties require network data.

**Conclusion**

Rectilinear distance models movement restricted to orthogonal directions, and it turns the single-facility minisum problem into two independent weighted-median problems. Its optimum is robust to remote demand, frequently non-unique, and always found at intersections of demand coordinates. The $45^\circ$ rotation identity links it to Chebyshev distance and gives a direct solution for the rectilinear 1-center. Its main caveats are dependence on axis orientation and the gap between an idealized grid and a real road network, so it is best used with aligned coordinates and validated against network distances.

**Related Topics**

- Chebyshev ($\ell_\infty$) distance and AS/RS crane travel time
- $\ell_p$ norms and fitted road-distance metrics
- Weighted median and the rectilinear minisum problem
- Rectilinear minimax (center) location problems
- Circuity factors and detour index estimation
- Network (shortest-path) distance and travel-time matrices
- Warehouse order-picking routing heuristics
- Hanan grid and discrete candidate-site reduction
- Map projections and grid alignment for urban logistics
- Transport cost functions: linear, tapering and step pricing
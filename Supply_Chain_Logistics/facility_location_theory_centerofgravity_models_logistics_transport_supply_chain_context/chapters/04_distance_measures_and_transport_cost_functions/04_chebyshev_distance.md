## Chebyshev Distance

### Overview

**Chebyshev distance**, also called $\ell_\infty$, maximum-norm, chessboard or "king's move" distance, is the largest absolute coordinate difference between two points. It models movement in which all axes advance **simultaneously**, so the time (or distance) needed is set by the slowest axis rather than by the sum of the axes.

In logistics it appears in automated storage and retrieval system (AS/RS) crane travel time, gantry and robotic motion, 8-connected grid pathfinding, square service areas and bounding-box spatial queries. In facility location it gives the **minimax** (center) problem a closed-form solution, and its minisum version reduces to rectilinear weighted medians after a $45^\circ$ rotation.

**Key Points**

- $d_\infty(x,y)=\max_i|x_i-y_i|$ is a true metric and the limit of the $\ell_p$ distances as $p\to\infty$.
- Its isodistance contour is an **axis-aligned square**, and its balls sandwich the Euclidean ball: $B_2(r)\subseteq B_\infty(r)\subseteq B_2(\sqrt2\,r)$ in the plane.
- In the plane, $d_\infty=\tfrac12\,d_1$ after the transformation $u=x+y$, $v=x-y$, which links Chebyshev and rectilinear problems.
- Unweighted Chebyshev 1-center: center of the bounding box, with radius equal to half the larger coordinate range. The weighted minimax has a closed form from pairwise per-axis conditions.
- It is a lower bound on Euclidean distance and therefore **underestimates** road or network distance. It fits only when axes truly move in parallel.

### Definition and Formulation

For $x,y\in\mathbb{R}^n$:

$$d_\infty(x,y)=\lVert x-y\rVert_\infty=\max_{1\le i\le n}|x_i-y_i|$$

In the plane:

$$d_\infty=\max\big(|x_1-x_2|,\;|y_1-y_2|\big)$$

**Limit of $\ell_p$ distances.** For $z\in\mathbb{R}^n$:

$$\lim_{p\to\infty}\Big(\sum_i|z_i|^p\Big)^{1/p}=\max_i|z_i|$$

For $z=(3,4)$ the values are 7.0 for $p=1$, 5.0 for $p=2$, 4.2846 for $p=4$, 4.0480 for $p=8$ and 4.0000 for $p=64$, converging to the maximum, 4.

**Scaled form for different axis speeds.** If axis $i$ moves at speed $v_i$, travel time is $\max_i|\Delta x_i|/v_i$. This is the Chebyshev distance after scaling each axis by $1/v_i$, and its balls are rectangles instead of squares.

### Mathematical Properties

#### Metric Axioms

$d_\infty$ satisfies non-negativity, identity of indiscernibles, symmetry and the triangle inequality, because $\max_i|a_i+b_i|\le\max_i|a_i|+\max_i|b_i|$.

#### Invariance and Scaling

- Invariant under translation, axis swapping and axis reflection.
- **Not invariant under general rotation.** A displacement of Euclidean length 1 has Chebyshev length between $1/\sqrt2$ (diagonal) and 1 (axis-aligned) in the plane.
- Homogeneous: $d_\infty(\alpha x,\alpha y)=|\alpha|\,d_\infty(x,y)$.
- Unit-sensitive: all coordinates must share a common unit, or be converted to a common one (for example, time).

#### Relationship to Other Norms

For $z\in\mathbb{R}^n$:

$$\lVert z\rVert_\infty\le\lVert z\rVert_2\le\lVert z\rVert_1\le n\,\lVert z\rVert_\infty,\qquad \lVert z\rVert_2\le\sqrt{n}\,\lVert z\rVert_\infty$$

In the plane: $d_\infty\le d_2\le\sqrt2\,d_\infty$ and $d_1\le2\,d_\infty$. For a straight trip with uniformly random orientation, the mean ratio is $\mathbb{E}[d_\infty/d_2]=\mathbb{E}[\max(|\cos\theta|,|\sin\theta|)]=\tfrac{2\sqrt2}{\pi}\approx0.900$.

#### The $45^\circ$ Rotation Identity

With $u=x+y$ and $v=x-y$:

$$d_\infty(p,q)=\tfrac12\big(|u_p-u_q|+|v_p-v_q|\big)=\tfrac12\,d_1\big((u_p,v_p),(u_q,v_q)\big)$$

because $\max(|a|,|b|)=\tfrac12\big(|a+b|+|a-b|\big)$. Rotating by $45^\circ$ therefore turns a Chebyshev problem into a rectilinear problem and back.

#### Geometry of Balls

- The ball $\{d_\infty\le r\}$ is an axis-aligned square with side $2r$ and area $4r^2$.
- Its integer lattice contains $(2r+1)^2$ points for integer $r$.
- In the plane, $B_2(r)\subseteq B_\infty(r)\subseteq B_2(\sqrt2\,r)$. The inclusion makes a square bounding box a safe **prefilter** for Euclidean range queries: every point within Euclidean distance $r$ is inside the square of half-side $r$.
- As with rectilinear distance, the set of points equidistant from two sites (the bisector) can contain two-dimensional regions, so nearest-facility assignment can tie over areas.

(svg_diagram) The figure shows how the Chebyshev unit ball relates to Euclidean balls.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 350" role="img" font-family="sans-serif">
<title>Chebyshev Ball Between Two Euclidean Balls (svg_diagram)</title>
<text x="210" y="22" text-anchor="middle" font-size="13" fill="currentColor">Chebyshev Ball Between Two Euclidean Balls (svg_diagram)</text>
<line x1="70" y1="175" x2="350" y2="175" stroke="currentColor" stroke-opacity="0.3" />
<line x1="210" y1="40" x2="210" y2="310" stroke="currentColor" stroke-opacity="0.3" />
<circle cx="210" cy="175" r="127.3" fill="none" stroke="#2e9e5b" stroke-width="1.5" stroke-dasharray="6 4" />
<rect x="120" y="85" width="180" height="180" fill="#8e6bbf" fill-opacity="0.14" stroke="#8e6bbf" stroke-width="2.5" />
<circle cx="210" cy="175" r="90" fill="none" stroke="#2e9e5b" stroke-width="2.5" />
<circle cx="210" cy="175" r="3" fill="currentColor" />
<text x="304" y="170" font-size="10" fill="currentColor">(r, 0)</text>
<text x="216" y="80" font-size="10" fill="currentColor">(0, r)</text>
<line x1="40" y1="313" x2="62" y2="313" stroke="#2e9e5b" stroke-width="2.5" />
<text x="68" y="317" font-size="10" fill="currentColor">L2 ball, radius r</text>
<rect x="40" y="324" width="22" height="9" fill="#8e6bbf" fill-opacity="0.4" stroke="#8e6bbf" />
<text x="68" y="332" font-size="10" fill="currentColor">Linf ball, radius r (square, area 4r²)</text>
<line x1="40" y1="344" x2="62" y2="344" stroke="#2e9e5b" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="68" y="347" font-size="10" fill="currentColor">L2 ball, radius √2 r (circumscribes the square)</text>
</svg>

### Comparison of Distance Measures

| Aspect | Chebyshev $\ell_\infty$ | Rectilinear $\ell_1$ | Euclidean $\ell_2$ |
| --- | --- | --- | --- |
| Formula (plane) | $\max(|\Delta x|,|\Delta y|)$ | $|\Delta x|+|\Delta y|$ | $\sqrt{\Delta x^2+\Delta y^2}$ |
| Ball shape | Axis-aligned square | Diamond | Circle |
| Movement model | All axes simultaneously | One axis at a time | Any direction |
| Rotation invariant | No | No | Yes |
| Relation to others | $\tfrac12\,\ell_1$ after $45^\circ$ rotation | $2\,\ell_\infty$ after $45^\circ$ rotation | Between the two |
| Typical logistics use | Crane, gantry, robot travel time; 8-connected grids | Street grids, aisles | Air, pipeline, drone, screening |

### Applications in Logistics and Supply Chain

#### AS/RS Crane Travel Time

A storage and retrieval crane moves horizontally along the aisle and vertically along the mast at the same time. Ignoring acceleration and deceleration, the time to reach a rack location is:

$$t=\max\!\left(\frac{|\Delta x|}{v_x},\;\frac{|\Delta y|}{v_y}\right)$$

Classical AS/RS travel-time models (for example, Bozer and White, 1984) are built on this structure.

**Example**

A crane must travel $\Delta x=30$ m horizontally at $v_x=2$ m/s and $\Delta y=6$ m vertically at $v_y=0.5$ m/s:

- Horizontal time: $30/2=15$ s. Vertical time: $6/0.5=12$ s.
- Simultaneous motion (Chebyshev): $t=\max(15,12)=15$ s.
- One axis at a time (sum): $15+12=27$ s.

Using a rectilinear model for such a crane would overstate travel time by 80% in this case.

#### Other Parallel-Axis Motion

- Overhead bridge cranes (bridge and trolley), container-terminal gantries (trolley and hoist), pick-and-place robots, CNC-style positioning and plotters.
- Any process where several independent resources work in parallel and the **bottleneck** (the maximum) determines completion time, which is the idea behind makespan measures.

#### Grid Pathfinding for Robots and Drones

On an 8-connected grid (moves in the four axis directions and four diagonals):

- If diagonal and straight moves cost the same, the shortest-path distance between two cells is exactly the Chebyshev distance, the "king's move" count.
- If a diagonal costs $\sqrt2$, the shortest-path distance is the **octile distance**:

$$d_{oct}=\max(\Delta x,\Delta y)+(\sqrt2-1)\min(\Delta x,\Delta y)$$

These serve as admissible heuristics for A*-type search on obstacle-free regions. With obstacles, true path lengths are at least these values.

#### Spatial Filtering

Square bounding boxes (Chebyshev balls) are cheap to test. A range query for Euclidean radius $r$ can first select candidates within the square of half-side $r$, then refine with the exact distance. Spatial index structures commonly support the maximum-norm directly.

#### Square Service Tiles

When coverage is defined by grid cells or square tiles (for example, delivery zones built from regular cells), the natural distance is Chebyshev.

### Role in Facility Location

#### Chebyshev Minimax (1-Center), Unweighted

For demand points $(a_i,b_i)$, the problem $\min_{x,y}\max_i d_\infty\big((x,y),(a_i,b_i)\big)$ separates by axis. The center is the center of the bounding box, and the radius is half the larger range:

$$x^*=\frac{a_{\max}+a_{\min}}{2},\quad y^*=\frac{b_{\max}+b_{\min}}{2},\quad r^*=\frac12\max\big(a_{\max}-a_{\min},\;b_{\max}-b_{\min}\big)$$

When the two ranges differ, the shorter axis has slack, and the optimal center can slide within an interval along that axis. The solution is then non-unique.

#### Weighted Chebyshev Minimax

Minimize $\max_i w_i\,d_\infty(x,a_i)$ with weights $w_i>0$ (larger $w_i$ means a more demanding customer). For a target value $t$, feasibility requires $|x-a_i|\le t/w_i$ and $|y-b_i|\le t/w_i$ for every $i$. On one axis this means the intervals $[a_i-t/w_i,\;a_i+t/w_i]$ must all intersect, which holds exactly when for every pair $(i,j)$:

$$t\ge\frac{a_i-a_j}{1/w_i+1/w_j}$$

The optimal value is therefore the maximum of this pairwise expression over both axes:

$$t^*=\max\!\left(\max_{i,j}\frac{a_i-a_j}{1/w_i+1/w_j},\;\max_{i,j}\frac{b_i-b_j}{1/w_i+1/w_j}\right)$$

Any point in the resulting feasible box (the intersection of the intervals at $t=t^*$) is optimal. The evaluation is $O(n^2)$ as written, and faster methods exist.

#### Chebyshev Minisum via Rotation

Since $d_\infty=\tfrac12(|\Delta u|+|\Delta v|)$ in rotated coordinates:

$$F_\infty(x,y)=\sum_i w_i\,d_\infty=\tfrac12\sum_i w_i\big(|u-u_i|+|v-v_i|\big)$$

The problem separates into two weighted-median problems: the optimal $u^*$ is a weighted median of the $u_i=a_i+b_i$, and the optimal $v^*$ is a weighted median of the $v_i=a_i-b_i$. The location in the original coordinates is $x^*=(u^*+v^*)/2$, $y^*=(u^*-v^*)/2$. As with rectilinear problems, the optimum can be a non-unique interval when the cumulative weight is exactly half.

#### Relationship to the Centroid

The weighted centroid minimizes the squared Euclidean objective, not the Chebyshev one. For a Chebyshev cost, it is generally suboptimal, though sometimes close, as the numerical example below shows.

(mermaid) The diagram summarizes how the two Chebyshev location objectives are solved.

```mermaid
flowchart TD
    S["Chebyshev location problem"] --> Q1{"Objective?"}
    Q1 -->|"Minimax: worst-case time or distance"| M1["Per-axis interval analysis"]
    M1 --> M2["t star is the largest pairwise value of (a_i - a_j) / (1/w_i + 1/w_j) over both axes"]
    M2 --> M3["Pick any point in the feasible box"]
    Q1 -->|"Minisum: total time or distance"| A1["Rotate: u = x + y, v = x - y"]
    A1 --> A2["Weighted median of u and of v"]
    A2 --> A3["Rotate back: x = (u + v) / 2, y = (u - v) / 2"]
```

### Transport Cost Functions Using Chebyshev Distance

| Cost form | Expression | Remarks |
| --- | --- | --- |
| Time-based parallel-axis cost | $c_t\max(|\Delta x|/v_x,\,|\Delta y|/v_y)$ | Equipment with independent axis drives |
| Distance-proportional | $t\,d_\infty$ | Plain Chebyshev analog of ton-kilometre cost |
| Fixed plus variable | $f+t\,d_\infty$ | Fixed handling cost per move |
| Bottleneck / makespan | $\max_k(\text{time of resource }k)$ | Worst-case across parallel resources |

### Geographic Coordinates

- Do not apply Chebyshev distance to raw latitude and longitude as if they were planar coordinates, since a degree of longitude spans $\cos\varphi$ times the length of a degree of latitude.
- For small areas, a local approximation with mean Earth radius $R$ and mean latitude $\varphi_m$ (angles in radians) is $d_\infty\approx R\max\big(|\Delta\varphi|,\;|\Delta\lambda|\cos\varphi_m\big)$.
- For regional studies, project coordinates to a suitable planar system and apply the planar formulas. Orientation matters, because $d_\infty$ is not rotation-invariant.

### Computation and Numerical Practice

- **Cost:** $O(n)$ per pair with no square root and no cancellation issues.
- **Libraries:** pairwise matrices are available as the "chebyshev" metric in common scientific libraries, and spatial index trees typically accept the maximum-norm as a Minkowski parameter.
- **Axis scaling:** when axes have different speeds, scale each axis by $1/v_i$ before computing the maximum, or the result is not a time.
- **Ties:** thick bisectors mean ties in nearest-facility assignment may need deterministic tie-breaking.
- **Rotation to a rectilinear problem:** the $45^\circ$ identity allows reuse of $\ell_1$ median routines.

### Worked Example (Python, executed)

The script verifies the $\ell_p$ limit, the rotation identity, norm bounds and ball inclusions, grid shortest paths (Chebyshev and octile), AS/RS travel time, the unweighted and weighted minimax solutions, and the minisum solution via weighted medians.

```python
import math, heapq, itertools
import numpy as np

rng = np.random.default_rng(11)

# ---- 1. Definition, l_p limit, rotation identity ----
z = np.array([3.0, 4.0])
print("Linf of (3,4):", np.abs(z).max())
for p in (1, 2, 4, 8, 16, 64):
    print(f"  p={p:3d}  ||z||_p = {(np.abs(z)**p).sum()**(1/p):.4f}")
A = rng.uniform(0, 100, (1000, 2)); B = rng.uniform(0, 100, (1000, 2))
dinf = np.abs(A - B).max(1)
uA, vA = A[:, 0] + A[:, 1], A[:, 0] - A[:, 1]
uB, vB = B[:, 0] + B[:, 1], B[:, 0] - B[:, 1]
half_l1 = 0.5*(np.abs(uA - uB) + np.abs(vA - vB))
print("Linf == 0.5 * L1 after 45-degree transform:", bool(np.allclose(dinf, half_l1)))

# ---- 2. Norm bounds and ball inclusions ----
d2 = np.linalg.norm(A - B, axis=1); d1 = np.abs(A - B).sum(1)
print("Linf <= L2 <= sqrt(2) Linf:", bool(np.all(dinf <= d2 + 1e-12) and np.all(d2 <= math.sqrt(2)*dinf + 1e-12)),
      "| L1 <= 2 Linf:", bool(np.all(d1 <= 2*dinf + 1e-12)))
pts = rng.uniform(-1.5, 1.5, (200000, 2))
r = 1.0
in2 = np.linalg.norm(pts, axis=1) <= r; ininf = np.abs(pts).max(1) <= r; in2s = np.linalg.norm(pts, axis=1) <= math.sqrt(2)*r
print("B2(r) subset of Binf(r):", bool(np.all(ininf[in2])), "| Binf(r) subset of B2(sqrt2 r):", bool(np.all(in2s[ininf])))

# ---- 3. 8-connected grid: king-move and octile distance ----
def grid_dist(src, dst, N, diag_cost):
    dist = {src: 0.0}; pq = [(0.0, src)]
    while pq:
        d, (x, y) = heapq.heappop(pq)
        if (x, y) == dst: return d
        if d > dist[(x, y)] + 1e-12: continue
        for dx, dy in itertools.product((-1, 0, 1), repeat=2):
            if dx == dy == 0: continue
            nx, ny = x + dx, y + dy
            if 0 <= nx < N and 0 <= ny < N:
                c = 1.0 if dx == 0 or dy == 0 else diag_cost
                nd = d + c
                if nd < dist.get((nx, ny), 1e18) - 1e-12:
                    dist[(nx, ny)] = nd; heapq.heappush(pq, (nd, (nx, ny)))
    return None
N = 25
tests = [((0,0),(24,10)), ((3,20),(17,5)), ((12,12),(12,2))]
for s, t in tests:
    dx, dy = abs(s[0]-t[0]), abs(s[1]-t[1])
    cheb = max(dx, dy); octile = max(dx, dy) + (math.sqrt(2) - 1)*min(dx, dy)
    print(s, t, "| diag cost 1:", grid_dist(s, t, N, 1.0), "vs Chebyshev", cheb,
          "| diag cost sqrt2:", round(grid_dist(s, t, N, math.sqrt(2)), 4), "vs octile", round(octile, 4))

# ---- 4. AS/RS style travel time ----
dxm, dym, vx, vy = 30.0, 6.0, 2.0, 0.5
tx, ty = dxm/vx, dym/vy
print("t_x =", tx, "s, t_y =", ty, "s | simultaneous (Chebyshev) =", max(tx, ty), "s | one axis at a time (sum) =", tx + ty, "s")

# ---- 5. Chebyshev 1-center (unweighted) ----
Q = np.array([[0,0],[10,2],[4,9],[7,7],[1,6]], float)
cx = (Q[:, 0].max() + Q[:, 0].min())/2; cy = (Q[:, 1].max() + Q[:, 1].min())/2
rad = max(np.ptp(Q[:, 0]), np.ptp(Q[:, 1]))/2
print("center:", (float(cx), float(cy)), "| radius:", rad, "| max Linf dist at center:", float(np.abs(Q - [cx, cy]).max(1).max()))
g = np.arange(-2, 12.01, 0.25)
vals = {(x, y): float(np.abs(Q - [x, y]).max(1).max()) for x in g for y in g}
bm = min(vals.values()); opt = [k for k, v in vals.items() if abs(v - bm) < 1e-9]
print("brute-force min:", bm, "| optimal x range:", (float(min(o[0] for o in opt)), float(max(o[0] for o in opt))),
      "| optimal y range:", (float(min(o[1] for o in opt)), float(max(o[1] for o in opt))))

# ---- 6. Weighted Chebyshev minimax: closed form vs brute force ----
wq = np.array([1, 2, 1, 3, 2], float)
def axis_t(a, w):
    return max((a[i] - a[j])/(1/w[i] + 1/w[j]) for i in range(len(a)) for j in range(len(a)))
tstar = max(axis_t(Q[:, 0], wq), axis_t(Q[:, 1], wq))
def axis_interval(a, w, t):
    return float((a - t/w).max()), float((a + t/w).min())
ix, iy = axis_interval(Q[:, 0], wq, tstar), axis_interval(Q[:, 1], wq, tstar)
print("t* =", round(tstar, 4), "| feasible x interval:", np.round(ix, 4), "| y interval:", np.round(iy, 4))
gx = np.arange(-2, 12.0001, 0.05)
X, Y = np.meshgrid(gx, gx, indexing="ij")
obj = np.max([wq[i]*np.maximum(np.abs(X - Q[i, 0]), np.abs(Y - Q[i, 1])) for i in range(len(Q))], axis=0)
print("brute-force min of weighted max:", round(float(obj.min()), 4))

# ---- 7. Chebyshev minisum via rotation to weighted medians ----
w = np.array([4,2,3,1,2], float)
P = np.array([[2,3],[8,1],[5,9],[9,7],[1,6]], float)
def wmed(vals, w):
    o = np.argsort(vals); v, ww = vals[o], w[o]; cum = np.cumsum(ww)
    return float(v[np.searchsorted(cum, ww.sum()/2 - 1e-12)])
u, v = P[:, 0] + P[:, 1], P[:, 0] - P[:, 1]
us, vs = wmed(u, w), wmed(v, w)
xs, ys = (us + vs)/2, (us - vs)/2
Fcheb = lambda p: float((w*np.abs(P - p).max(1)).sum())
print("minisum Linf via medians at:", (xs, ys), "cost:", Fcheb(np.array([xs, ys])))
gg = np.arange(0, 10.01, 0.5)
bf = min(Fcheb(np.array([x, y])) for x in gg for y in gg)
print("brute-force minisum Linf:", bf)
cen = (w[:, None]*P).sum(0)/w.sum()
print("centroid cost under Linf:", round(Fcheb(cen), 3))
```

**Output**

```text
Linf of (3,4): 4.0
  p=  1  ||z||_p = 7.0000
  p=  2  ||z||_p = 5.0000
  p=  4  ||z||_p = 4.2846
  p=  8  ||z||_p = 4.0480
  p= 16  ||z||_p = 4.0025
  p= 64  ||z||_p = 4.0000
Linf == 0.5 * L1 after 45-degree transform: True
Linf <= L2 <= sqrt(2) Linf: True | L1 <= 2 Linf: True
B2(r) subset of Binf(r): True | Binf(r) subset of B2(sqrt2 r): True
(0, 0) (24, 10) | diag cost 1: 24.0 vs Chebyshev 24 | diag cost sqrt2: 28.1421 vs octile 28.1421
(3, 20) (17, 5) | diag cost 1: 15.0 vs Chebyshev 15 | diag cost sqrt2: 20.799 vs octile 20.799
(12, 12) (12, 2) | diag cost 1: 10.0 vs Chebyshev 10 | diag cost sqrt2: 10.0 vs octile 10.0
t_x = 15.0 s, t_y = 12.0 s | simultaneous (Chebyshev) = 15.0 s | one axis at a time (sum) = 27.0 s
center: (5.0, 4.5) | radius: 5.0 | max Linf dist at center: 5.0
brute-force min: 5.0 | optimal x range: (5.0, 5.0) | optimal y range: (4.0, 5.0)
t* = 9.0 | feasible x interval: [5.5 5.5] | y interval: [4.  6.5]
brute-force min of weighted max: 9.0
minisum Linf via medians at: (3.0, 4.0) cost: 39.0
brute-force minisum Linf: 39.0
centroid cost under Linf: 39.833
```

**Interpretation**

- **$\ell_p$ limit:** the $p$-norm of $(3,4)$ falls from 7 toward 4 as $p$ grows, converging to the maximum coordinate.
- **Rotation identity and bounds:** $d_\infty=\tfrac12d_1$ in rotated coordinates for all 1,000 random pairs, the norm inequalities hold, and the ball inclusions $B_2(r)\subseteq B_\infty(r)\subseteq B_2(\sqrt2r)$ hold on 200,000 random points.
- **Grid paths:** with unit diagonal cost, shortest 8-connected paths equal the Chebyshev distance (24, 15, 10). With diagonal cost $\sqrt2$ they equal the octile distance (28.1421, 20.799, 10.0).
- **AS/RS:** the crane takes 15 s with simultaneous motion versus 27 s under a one-axis-at-a-time model.
- **Unweighted minimax:** the bounding box gives center $(5,4.5)$ and radius 5. The brute-force search agrees and shows the optimal set is $\{5\}\times[4,5]$, a segment, because the $y$ range (9) is shorter than the $x$ range (10).
- **Weighted minimax:** the closed form gives $t^*=9$, with a unique feasible $x=5.5$ and a $y$ interval $[4,6.5]$. The brute-force search over a fine grid finds the same value.
- **Minisum:** the rotated weighted medians place the facility at $(3,4)$ with Chebyshev cost 39.0, matching brute force. The centroid costs 39.833, which is about 2.1% higher.

Results are for this illustrative instance and will differ for other data. Behavior of numerical routines may vary with software and version.

### Limitations

- **Underestimates real travel:** $d_\infty\le d_2$, so it underestimates Euclidean, road and network distances, and it is not suitable as a road-freight cost proxy.
- **Idealized motion:** acceleration limits, jerk, collision avoidance, interlocked axes, differing speed profiles and turning constraints make real equipment slower than the Chebyshev model.
- **Orientation dependence:** the result changes with the axis orientation, so coordinates must be aligned with the equipment or grid.
- **Non-unique optima:** minimax and minisum solutions can be segments or regions, which requires explicit tie-breaking.
- **Non-differentiable objective:** gradient methods do not apply, though the separable and rotated structures give direct solutions.
- **Unit consistency:** mixing axes with different units or speeds without scaling gives meaningless maxima.

**Conclusion**

Chebyshev distance measures the bottleneck axis. It is the right model when all axes move in parallel, as in AS/RS cranes, gantries, robots and square grid tiles, and it yields exact, closed-form location solutions: the bounding-box center for unweighted minimax, a pairwise formula for weighted minimax, and weighted medians after a $45^\circ$ rotation for minisum. Its square balls sandwich Euclidean balls, which makes it a convenient spatial prefilter. Its main caveats are that it underestimates road and network distances, that it depends on axis orientation, and that real equipment dynamics add time that the model omits.

**Related Topics**

- Rectilinear (Manhattan) distance and weighted-median location
- $\ell_p$ norms and Minkowski distance
- Minimax (center) location and $p$-center problems
- AS/RS travel-time models and warehouse design
- Octile distance and heuristics for grid pathfinding
- Bounding-box spatial indexing and range queries
- Makespan and bottleneck measures in scheduling
- Axis-scaled (speed-adjusted) distance and time-based metrics
- Map projections and grid alignment for equipment layouts
- Transport cost functions: linear, tapering and time-based
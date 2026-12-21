## Euclidean Distance

### Overview

**Euclidean distance** is the length of the straight-line segment between two points. In logistics and facility location it is the default "as the crow flies" measure. It underlies the Weber problem, the center-of-gravity method, radius-based coverage, clustering and many routing heuristics.

It is attractive because it is simple, isotropic, differentiable almost everywhere, convex and cheap to compute. Its weakness is that freight rarely travels in straight lines, and applying it to raw latitude and longitude produces large errors away from the equator.

**Key Points**

- Euclidean distance is a true metric and the shortest possible path length in the plane, so it is a **lower bound** for any road, rail or network distance.
- Squared Euclidean distance is not a metric, but it preserves nearest-neighbor ordering and is the objective whose exact minimizer is the weighted centroid.
- Straight-line distance on unprojected latitude and longitude is invalid. Use projected coordinates or great-circle (geodesic) formulas.
- A constant circuity factor $\kappa$ rescales cost but leaves the location of a linear-cost Weber optimum unchanged. Spatially varying circuity does move it.

### Definition and Formulation

For points $x=(x_1,\dots,x_n)$ and $y=(y_1,\dots,y_n)$ in $\mathbb{R}^n$:

$$d_2(x,y)=\lVert x-y\rVert_2=\sqrt{\sum_{i=1}^{n}(x_i-y_i)^2}$$

In the plane and in three dimensions:

$$d=\sqrt{(x_2-x_1)^2+(y_2-y_1)^2},\qquad d=\sqrt{(x_2-x_1)^2+(y_2-y_1)^2+(z_2-z_1)^2}$$

The planar formula is the Pythagorean theorem applied to the horizontal and vertical offsets $\Delta x$ and $\Delta y$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 300" role="img" font-family="sans-serif">
<title>Euclidean Distance as the Hypotenuse (svg_diagram)</title>
<text x="210" y="22" text-anchor="middle" font-size="13" fill="currentColor">Euclidean Distance as the Hypotenuse (svg_diagram)</text>
<line x1="60" y1="230" x2="340" y2="90" stroke="#2e9e5b" stroke-width="2.5" />
<line x1="60" y1="230" x2="340" y2="230" stroke="currentColor" stroke-opacity="0.6" stroke-dasharray="5 4" />
<line x1="340" y1="230" x2="340" y2="90" stroke="currentColor" stroke-opacity="0.6" stroke-dasharray="5 4" />
<path d="M328 230 L328 218 L340 218" fill="none" stroke="currentColor" stroke-opacity="0.7" />
<circle cx="60" cy="230" r="6" fill="#4a90d9" />
<circle cx="340" cy="90" r="6" fill="#4a90d9" />
<text x="60" y="252" font-size="11" fill="currentColor">P1 (x1, y1)</text>
<text x="335" y="78" font-size="11" text-anchor="end" fill="currentColor">P2 (x2, y2)</text>
<text x="200" y="248" font-size="11" text-anchor="middle" fill="currentColor">Δx = |x2 - x1|</text>
<text x="350" y="165" font-size="11" fill="currentColor">Δy = |y2 - y1|</text>
<text x="185" y="146" font-size="11" text-anchor="end" fill="#2e9e5b">d = √(Δx² + Δy²)</text>
<text x="210" y="278" font-size="11" text-anchor="middle" fill="currentColor">Rectilinear path Δx + Δy is never shorter than d</text>
</svg>

### Mathematical Properties

#### Metric Axioms

$d_2$ satisfies all four metric axioms:

1. Non-negativity: $d_2(x,y)\ge 0$
2. Identity of indiscernibles: $d_2(x,y)=0 \iff x=y$
3. Symmetry: $d_2(x,y)=d_2(y,x)$
4. Triangle inequality: $d_2(x,z)\le d_2(x,y)+d_2(y,z)$

The triangle inequality follows from the Cauchy–Schwarz inequality. For vectors $a$ and $b$:

$$\lVert a+b\rVert^2=\lVert a\rVert^2+2\,a\cdot b+\lVert b\rVert^2\le(\lVert a\rVert+\lVert b\rVert)^2$$

#### Invariance and Scaling

- **Isometry invariance:** distances are unchanged by translation, rotation and reflection of the coordinate system.
- **Homogeneity:** $d_2(\alpha x,\alpha y)=|\alpha|\,d_2(x,y)$.
- **Not invariant to non-uniform axis scaling.** Changing the unit of one axis (kilometres on one axis, degrees on the other) changes distances and can change which point is nearest. All coordinates must share a common unit, and attribute-based distances (location plus demand, for example) require standardization first.

#### Relationship to Other $\ell_p$ Distances

For $z=x-y\in\mathbb{R}^n$:

$$\lVert z\rVert_\infty\le\lVert z\rVert_2\le\lVert z\rVert_1\le\sqrt{n}\,\lVert z\rVert_2$$

In the plane, the rectilinear ($\ell_1$, Manhattan) distance is at most $\sqrt{2}$ times the Euclidean distance. A grid-like road network whose paths follow axis-aligned segments can therefore exceed the straight-line distance by up to about 41%.

#### Squared Euclidean Distance

$$d_2^2(x,y)=\sum_{i=1}^{n}(x_i-y_i)^2$$

- It is **not a metric** (it can violate the triangle inequality).
- It preserves ordering, so "which facility is nearest" gives the same answer with or without the square root, and the square root can be skipped for speed.
- It is strictly convex and differentiable everywhere.
- It is the objective that the weighted centroid minimizes exactly.

#### Convexity and Differentiability

The function $x\mapsto\lVert x-a\rVert_2$ is convex. Its gradient away from $a$ is:

$$\nabla_x\lVert x-a\rVert=\frac{x-a}{\lVert x-a\rVert}$$

At $x=a$ the function has a kink (a cone point), so the gradient is undefined and the subdifferential is the closed unit ball. A weighted sum of such terms with positive weights is convex, and it is strictly convex unless all points $a_i$ are collinear. This is why the Weber problem with Euclidean distance has a unique optimum for non-collinear demand points, which makes it tractable.

### Isodistance Contours and Voronoi Regions

- The set of points at distance $r$ from a facility is a **circle** (a sphere in 3D). A coverage radius $R$ therefore defines a disk of area $\pi R^2$.
- The Euclidean distance is **isotropic**: it treats every direction identically, which matches modes that can move in any direction (drones, helicopters, pipelines, cables).
- For $k$ facilities, the nearest-facility assignment partitions the plane into a **Euclidean Voronoi diagram**. The boundary between two facilities is the perpendicular bisector of the segment joining them, and each cell is a convex polygon. Voronoi cells are a standard model of market areas under nearest-facility assignment.

### Role in Location Theory and the Center-of-Gravity Method

#### Weber Problem

The **Weber problem** locates a single facility $x$ minimizing weighted Euclidean distance to $m$ demand points $a_i$ with weights $w_i$:

$$\min_{x}\ f(x)=\sum_{i=1}^{m}w_i\lVert x-a_i\rVert_2$$

At a point $x$ that is not a demand point, the first-order condition is a force balance (the physical Varignon frame):

$$\sum_{i=1}^{m}w_i\,\frac{x-a_i}{\lVert x-a_i\rVert}=0$$

The solution is computed iteratively by the **Weiszfeld algorithm**:

$$x^{(k+1)}=\frac{\sum_i w_i a_i/\lVert x^{(k)}-a_i\rVert}{\sum_i w_i/\lVert x^{(k)}-a_i\rVert}$$

The update is undefined if an iterate lands exactly on a demand point, so implementations must detect that case. A demand point $a_k$ is the optimum when:

$$\left\lVert\sum_{i\ne k}w_i\frac{a_i-a_k}{\lVert a_i-a_k\rVert}\right\rVert\le w_k$$

For three equally weighted points whose triangle has all angles below $120^\circ$, the optimum is the **Fermat point**, where the three segments meet at $120^\circ$ angles.

#### Center of Gravity

The **center-of-gravity (CoG)** point is the weighted centroid:

$$\bar a=\frac{\sum_i w_i a_i}{\sum_i w_i}$$

It minimizes the *squared* Euclidean objective, not the Weber objective. The parallel-axis (Huygens–Steiner) identity, with $W=\sum_i w_i$, shows why:

$$\sum_i w_i\lVert x-a_i\rVert^2=\sum_i w_i\lVert a_i-\bar a\rVert^2+W\lVert x-\bar a\rVert^2$$

The right-hand side is minimized at $x=\bar a$, and moving away from it adds a penalty growing with the squared offset. Practitioners often treat the centroid as the transport-cost optimum, but that holds only if cost grows with the square of distance, which freight pricing seldom does.

### Transport Cost Functions Built on Euclidean Distance

With $d_i=\lVert x-a_i\rVert_2$ and shipment weight $w_i$, general cost models take the form $C(x)=\sum_i w_i\,g(d_i)$.

| Cost form | $g(d)$ | Remarks |
| --- | --- | --- |
| Linear (ton-kilometre) | $t\,d$ | Classical Weber assumption; convex objective |
| Fixed plus linear | $f+t\,d$ | Fixed handling cost per shipment; location effect same as linear if $f$ is constant per shipment |
| Power / tapering | $t\,d^{\beta}$, $0<\beta<1$ | Concave; models economies of distance; objective becomes non-convex |
| Convex penalty | $t\,d^{2}$ | Yields the centroid as exact optimum |
| Step / zone | piecewise constant in $d$ | Zone pricing; discontinuous objective |

#### Circuity (Detour) Factor

Network distance is at least the Euclidean distance. The ratio is the **circuity** (detour index):

$$\kappa=\frac{d_{network}}{d_{Euclid}}\ge 1$$

Values for road networks are often reported around 1.2–1.4, and they vary by region, terrain and network density. The straight-line distance can be scaled as $\hat d=\kappa\,d_2$.

**Example**

Shipping 50 tonnes over a 120 km straight-line distance at $0.12 per tonne-km:

- Straight-line cost: $50\times120\times0.12=\$720$
- With $\kappa=1.3$: $d=156$ km, cost $=50\times156\times0.12=\$936$

A **constant** $\kappa$ multiplies every distance by the same number. Under linear cost this scales the objective by $\kappa$, so the optimal *location* is unchanged and only the cost level shifts. Where $\kappa$ varies spatially (coastal, mountainous or river-crossing regions) or the cost function is nonlinear, the optimum moves.

### Useful Closed-Form Facts

These are standard geometric and probabilistic results used for network sizing and first-cut estimates. They assume uniform random or well-spread points, and real data will deviate.

- Mean distance from the center of a disk of radius $R$ to a uniformly random point: $\tfrac{2}{3}R$.
- Mean distance between two uniformly random points in a unit square: approximately 0.5214.
- For a homogeneous Poisson point pattern of facilities with density $\rho$ per unit area, the mean distance from a random location to the nearest facility is $\dfrac{1}{2\sqrt{\rho}}$.
- With $n$ facilities spread over area $A$, this gives average distance scaling as $\sqrt{A/n}$, the basis of facility-count scaling models.
- For $n$ random uniform points in area $A$, the optimal traveling-salesman tour length grows asymptotically as about $0.7124\sqrt{nA}$ (Beardwood–Halton–Hammersley constant, approximate).

### Geographic Coordinates

Treating latitude and longitude as planar $(x,y)$ coordinates is incorrect. One degree of latitude is about 111.2 km everywhere, but one degree of longitude is about $111.2\cos\varphi$ km, which shrinks toward the poles (about half at $60^\circ$ latitude).

| Method | Formula idea | Typical use |
| --- | --- | --- |
| Projected coordinates, then Euclidean | Convert to a local planar coordinate reference system (e.g., a UTM zone or national grid), then apply $d_2$ | Regional studies; accuracy degrades with extent and distortion varies by projection |
| Equirectangular approximation | Scale longitude by $\cos\varphi_m$ at mean latitude $\varphi_m$ | Quick estimates over short to moderate spans |
| Haversine (great-circle on a sphere) | See below | Continental and global distances on a spherical model |
| Ellipsoidal geodesic (Vincenty, Karney) | Shortest path on the WGS84 ellipsoid | High-accuracy requirements |
| 3D chord | Euclidean distance through the Earth between 3D Cartesian points | Interior straight-line distance; shorter than surface arc |

Haversine, with latitudes $\varphi$, longitudes $\lambda$ and mean Earth radius $R=6371.0088$ km:

$$a=\sin^2\frac{\Delta\varphi}{2}+\cos\varphi_1\cos\varphi_2\,\sin^2\frac{\Delta\lambda}{2},\qquad d=2R\arcsin\sqrt{a}$$

Equirectangular approximation:

$$d\approx R\sqrt{\Delta\varphi^2+(\Delta\lambda\cos\varphi_m)^2}$$

With central angle $\theta$, the surface arc is $R\theta$ and the straight chord through the Earth is $2R\sin(\theta/2)$. Because the Earth is an ellipsoid, spherical haversine results can differ from ellipsoidal geodesic distances by a fraction of a percent, with the size depending on latitude and direction.

### Computation and Numerical Practice

- **Complexity:** a distance between two $n$-dimensional points costs $O(n)$. A full $N\times M$ matrix costs $O(NMn)$ time and $O(NM)$ memory, so large instances need chunking or spatial indexes.
- **Spatial indexing:** k-d trees and ball trees answer nearest-facility and radius queries in roughly logarithmic time per query in low dimensions, without building the full matrix.
- **Avoid square roots when only ordering matters:** nearest-neighbor and assignment decisions can use squared distance.
- **Overflow and underflow:** use a hypotenuse routine (e.g., `math.hypot`) for robustness at extreme magnitudes.
- **Cancellation in the expanded form:** fast libraries sometimes compute $\lVert x\rVert^2-2x\cdot y+\lVert y\rVert^2$. For nearby points with large coordinate values (UTM eastings are on the order of $10^5$ m), this loses precision and can yield small negative values before the square root. Center coordinates (subtract the mean) and clip negative results to zero.
- **Singularity in Weiszfeld:** detect an iterate coinciding with a demand point, and apply the dominance test or a perturbation.

### Worked Example (Python, executed)

The script covers the basic computation, a pairwise matrix, metric-axiom and norm-ordering checks, the Fermat–Weber point of a triangle, and straight-line vs geographic distances. City coordinates are approximate city-center values.

```python
import math
import numpy as np

# ---- 1. Basic computation ----
p = np.array([3.0, 4.0]); q = np.array([0.0, 0.0])
print("norm / manual / hypot:", np.linalg.norm(p - q), math.sqrt(((p - q)**2).sum()), math.hypot(*(p - q)))

# ---- 2. Pairwise matrix by broadcasting ----
pts = np.array([[0,0],[4,0],[2,3],[6,5]], float)
diff = pts[:, None, :] - pts[None, :, :]
D = np.sqrt((diff**2).sum(-1))
print("Distance matrix:\n", np.round(D, 3))

# ---- 3. Metric axioms and norm ordering on random points ----
rng = np.random.default_rng(42)
X = rng.uniform(0, 100, (60, 2))
dX = X[:, None, :] - X[None, :, :]
D2 = np.sqrt((dX**2).sum(-1)); D1 = np.abs(dX).sum(-1); Dinf = np.abs(dX).max(-1)
# slack(i,j,k) = d(i,j) + d(j,k) - d(i,k) must be >= 0 for every triple
min_slack = min(float((D2[i][:, None] + D2 - D2[i][None, :]).min()) for i in range(len(X)))
print("symmetric:", np.allclose(D2, D2.T), "| zero diagonal:", np.allclose(np.diag(D2), 0),
      "| triangle inequality holds (min slack >= -1e-9):", min_slack >= -1e-9)
print("d_inf <= d_2 <= d_1 <= sqrt(2) d_2:",
      bool(np.all(Dinf <= D2 + 1e-12) and np.all(D2 <= D1 + 1e-12) and np.all(D1 <= math.sqrt(2)*D2 + 1e-12)))

# ---- 4. Fermat-Weber point of a triangle (equal weights) ----
tri = np.array([[0,0],[4,0],[2,3]], float); w = np.ones(3)
x = (w[:, None]*tri).sum(0)/w.sum()
for _ in range(500):
    d = np.linalg.norm(tri - x, axis=1)
    x = ((w/d)[:, None]*tri).sum(0)/(w/d).sum()
v = tri - x
ang = [math.degrees(math.acos(np.dot(v[i], v[j])/np.linalg.norm(v[i])/np.linalg.norm(v[j])))
       for i, j in ((0,1),(1,2),(0,2))]
print("Fermat point:", np.round(x, 4), "| angles (deg):", np.round(ang, 2))
print("sum of distances at Fermat:", round(np.linalg.norm(tri-x, axis=1).sum(), 4),
      "| at centroid:", round(np.linalg.norm(tri-tri.mean(0), axis=1).sum(), 4))

# ---- 5. Geographic coordinates ----
R = 6371.0088  # mean Earth radius, km
def haversine(lat1, lon1, lat2, lon2):
    p1, p2 = map(math.radians, (lat1, lat2))
    dphi, dlmb = p2 - p1, math.radians(lon2 - lon1)
    a = math.sin(dphi/2)**2 + math.cos(p1)*math.cos(p2)*math.sin(dlmb/2)**2
    return 2*R*math.asin(math.sqrt(a))
def chord(lat1, lon1, lat2, lon2):
    def xyz(lat, lon):
        la, lo = math.radians(lat), math.radians(lon)
        return np.array([math.cos(la)*math.cos(lo), math.cos(la)*math.sin(lo), math.sin(la)])
    return R*float(np.linalg.norm(xyz(lat1, lon1) - xyz(lat2, lon2)))
def naive_degrees(lat1, lon1, lat2, lon2):
    return math.hypot(lat2-lat1, lon2-lon1)*math.pi/180*R
def equirect(lat1, lon1, lat2, lon2):
    lm = math.radians((lat1+lat2)/2)
    return R*math.hypot(math.radians(lat2-lat1), math.radians(lon2-lon1)*math.cos(lm))

pairs = {"Manila-Cebu": (14.5995,120.9842,10.3157,123.8854),
         "Hamburg-Rome": (53.5511,9.9937,41.9028,12.4964),
         "Oslo-Helsinki": (59.9139,10.7522,60.1699,24.9384)}
print(f"{'pair':14s}{'haversine':>11s}{'chord':>9s}{'equirect':>10s}{'naive deg':>11s}{'naive err %':>12s}")
for name, c in pairs.items():
    h = haversine(*c)
    print(f"{name:14s}{h:11.1f}{chord(*c):9.1f}{equirect(*c):10.1f}{naive_degrees(*c):11.1f}{100*(naive_degrees(*c)/h-1):12.1f}")

# ---- 6. Squared vs true distance for nearest-neighbour assignment ----
C = np.array([[10,10],[80,20],[50,90]], float)
cust = rng.uniform(0, 100, (5, 2))
d2sq = ((cust[:, None, :] - C[None, :, :])**2).sum(-1)
print("nearest by squared distance == nearest by distance:",
      bool(np.all(d2sq.argmin(1) == np.sqrt(d2sq).argmin(1))))
```

**Output**

```text
norm / manual / hypot: 5.0 5.0 5.0
Distance matrix:
 [[0.    4.    3.606 7.81 ]
 [4.    0.    3.606 5.385]
 [3.606 3.606 0.    4.472]
 [7.81  5.385 4.472 0.   ]]
symmetric: True | zero diagonal: True | triangle inequality holds (min slack >= -1e-9): True
d_inf <= d_2 <= d_1 <= sqrt(2) d_2: True
Fermat point: [2.     1.1547] | angles (deg): [120. 120. 120.]
sum of distances at Fermat: 6.4641 | at centroid: 6.4721
pair            haversine    chord  equirect  naive deg naive err %
Manila-Cebu         571.0    570.8     571.1      575.3         0.7
Hamburg-Rome       1308.5   1306.2    1308.7     1324.8         1.2
Oslo-Helsinki       786.7    786.2     788.2     1577.7       100.5
nearest by squared distance == nearest by distance: True
```

**Interpretation**

- The distance matrix confirms symmetry and a zero diagonal. The 3-4-5 triangle gives exactly 5.0 from all three methods.
- The Weiszfeld iteration converges to the Fermat point $(2,\,1.1547)$ with $120^\circ$ angles between all three segments. Its total distance (6.4641) is slightly lower than at the centroid (6.4721), a difference of about 0.12%. The centroid is a good but not exact approximation to the Weber optimum here.
- The parallel-axis identity checks by hand: the squared-distance objective is 14 at the centroid $(2,1)$ and $14+3\times0.1547^2\approx14.072$ at $(2,\,1.1547)$, matching a direct calculation.
- The naive "degrees as planar coordinates" method is accurate only when latitude is low and spans are small. For Oslo–Helsinki (about $60^\circ$N), it overstates the distance by 100.5% because one degree of longitude there is about half as long as one degree of latitude.
- The equirectangular approximation tracks haversine within a few tenths of a percent for these spans, while the 3D chord is slightly shorter than the surface arc, as expected.

Results for other points and coordinates will differ, and accuracy of each geographic method depends on region and span.

### Where Euclidean Distance Fits and Where It Does Not

| Situation | Suitability | Reason or remedy |
| --- | --- | --- |
| Strategic screening, first-cut site search | Good | Cheap lower bound; direction-agnostic |
| Air freight, drones, pipelines, conveyors, cable runs | Good | Paths approximate straight lines (great-circle for air) |
| Radius-based coverage or catchment estimates | Acceptable | Underestimates travel on networks; validate with travel-time isochrones |
| Clustering customers (k-means) | Standard | Uses squared Euclidean; requires consistent units and scaling |
| Admissible heuristic in A* or branch-and-bound | Good | Never overestimates network distance |
| Urban road delivery | Poor | Grid, one-way, congestion and barriers; use network distances or $\kappa\,d_2$ |
| Terrain with rivers, mountains, water crossings | Poor | Path length depends on crossings; use shortest paths around barriers |
| Cost driven by time, tolls or mode | Poor | Distance is not the cost driver; use travel-time or cost matrices |

The triangle inequality also underpins theoretical guarantees in routing. For metric instances such as Euclidean TSP, Christofides' algorithm gives a 1.5-approximation, and Euclidean TSP admits a polynomial-time approximation scheme (Arora; Mitchell).

### Variants and Generalizations

- **Weighted (anisotropic) Euclidean:** $\sqrt{\sum_i\alpha_i(x_i-y_i)^2}$ with axis weights $\alpha_i>0$, useful when directions have different costs.
- **Mahalanobis distance:** $\sqrt{(x-y)^\top\Sigma^{-1}(x-y)}$, which accounts for correlation and scale across dimensions.
- **Euclidean with barriers:** the shortest path around obstacles (rivers, lakes, restricted zones), computed on a visibility graph.
- **Three-dimensional distance:** adds altitude, relevant for drones, multi-level warehouses and mountainous terrain.
- **Distance with detour factor:** $\kappa\,d_2$ as a cheap proxy for network distance.

(mermaid) The decision flow below selects a distance method from the data and the transport context.

```mermaid
flowchart TD
    S["Need a distance between two locations"] --> Q1{"Coordinates in latitude and longitude?"}
    Q1 -->|"No, projected metres or km"| Q3
    Q1 -->|"Yes"| Q2{"Study area small, a few hundred km?"}
    Q2 -->|"Yes"| P["Project to a local CRS, then Euclidean"]
    Q2 -->|"No"| G["Haversine or ellipsoidal geodesic"]
    P --> Q3{"Does travel follow roads or other networks?"}
    G --> Q3
    Q3 -->|"No: air, pipeline, drone, screening"| E["Use straight-line distance"]
    Q3 -->|"Yes"| N["Use network distance, or circuity factor times straight-line"]
```

**Conclusion**

Euclidean distance is the foundational distance measure of classical location theory. It is a genuine metric, convex, isotropic and a guaranteed lower bound on any path length. It makes the Weber problem solvable and justifies the weighted centroid as the exact minimizer of the squared-distance objective. Its practical use requires care: coordinates must be projected or handled with great-circle formulas, units must be consistent, and the straight-line value must be corrected or replaced by network distances where freight follows roads, crosses barriers or is priced by time. Used as a screening measure, a lower bound or a rescaled proxy via a circuity factor, it remains a valuable tool.

**Related Topics**

- Rectilinear (Manhattan) and Chebyshev distance
- $\ell_p$ norms and fitted road-distance metrics
- Network (shortest-path) distance and travel-time matrices
- Great-circle and ellipsoidal geodesic distance
- Map projections and coordinate reference systems for logistics
- Circuity and detour index estimation
- Transport cost functions: linear, tapering, step and zone pricing
- Weber problem and the Weiszfeld algorithm
- Voronoi diagrams and nearest-facility assignment
- Distance decay and gravity models
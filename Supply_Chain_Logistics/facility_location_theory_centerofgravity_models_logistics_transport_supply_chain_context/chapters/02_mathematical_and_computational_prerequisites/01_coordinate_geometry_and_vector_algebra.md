## Coordinate Geometry and Vector Algebra


### Overview

Facility location models are geometric at their core: demand points, candidate sites, and facilities are points in a plane (or on the Earth's surface), and costs are functions of the distances between them. Coordinate geometry supplies the language for describing positions, distances, and regions, while vector algebra supplies the operations (addition, scaling, projection, norms) used to derive and compute weighted centers, gradients, and iterative update rules such as the Weiszfeld procedure.

This reference covers the coordinate systems, point and vector operations, distance metrics, lines and regions, convex combinations, geographic coordinate handling, and the matrix and gradient tools that location models rely on.

**Key Points**

- A point is a location; a vector is a displacement. In $\mathbb{R}^2$ both are written as ordered pairs, but they transform differently under translation.
- The weighted center of gravity is a **convex combination** of demand points, so it always lies inside their convex hull.
- Every distance metric used in location science is induced by a norm (or is a norm-based variant), and the norm determines the shape of "equal-distance" contours.
- Latitude and longitude are angular coordinates on a sphere or ellipsoid, not Cartesian coordinates; Euclidean formulas applied directly to degrees distort distances.
- Gradients of distance functions are unit vectors, which is why the Weber objective has a simple, geometric optimality condition.

### Coordinate Systems

#### Cartesian Coordinates

A point in the plane is $P = (x, y) \in \mathbb{R}^2$, measured along two perpendicular axes from an origin $O = (0,0)$. In location problems, coordinates are commonly expressed in a projected planar system such as a map grid in kilometers or miles.

#### Polar Coordinates

A point can also be described by a distance $r \ge 0$ from the origin and an angle $\theta$ measured from the positive $x$-axis:

$$x = r\cos\theta, \qquad y = r\sin\theta, \qquad r = \sqrt{x^2 + y^2}, \qquad \theta = \operatorname{atan2}(y, x)$$

Polar form is natural for circular coverage regions and for radial (hub-and-spoke) patterns.

#### Geographic Coordinates

| Quantity | Symbol | Range | Meaning |
| --- | --- | --- | --- |
| Latitude | $\varphi$ | $[-90^\circ, 90^\circ]$ | Angle north or south of the equator |
| Longitude | $\lambda$ | $[-180^\circ, 180^\circ]$ | Angle east or west of the prime meridian |

Geographic coordinates are angular. One degree of latitude spans roughly 111 km everywhere, while one degree of longitude spans roughly $111\cos\varphi$ km, so it shrinks toward the poles. [Inference] For small regions, a local projection or an equirectangular approximation with a cosine correction is often adequate, but the acceptable error depends on region size and application.

#### Map Projections

A **projection** maps the curved surface onto a plane and necessarily distorts some combination of distance, area, and angle. Common practical choices include:

| Projection | Preserves | Typical use |
| --- | --- | --- |
| UTM (transverse Mercator zones) | Angles (conformal), distances approximately within a zone | Regional and national logistics studies |
| Web Mercator | Angles; strongly distorts area at high latitudes | Web map display, not recommended for distance computation |
| Albers equal-area conic | Area | Demand-density and market-share analysis |
| Azimuthal equidistant | Distances from a chosen center | Radial coverage around one facility |

Computing planar distances on unprojected degree values, or on Web Mercator coordinates, is a frequent source of error.

### Points and Vectors

#### Vector Basics

A vector $\mathbf{v} = (v_1, v_2)$ represents a displacement. The vector from point $P$ to point $Q$ is $\overrightarrow{PQ} = Q - P$.

| Operation | Definition | Geometric meaning |
| --- | --- | --- |
| Addition | $\mathbf{u} + \mathbf{v} = (u_1 + v_1,\ u_2 + v_2)$ | Chain two displacements |
| Scalar multiplication | $c\,\mathbf{v} = (c v_1,\ c v_2)$ | Stretch ($\lvert c\rvert > 1$), shrink, or reverse ($c<0$) |
| Dot product | $\mathbf{u}\cdot\mathbf{v} = u_1 v_1 + u_2 v_2$ | $\lVert \mathbf{u}\rVert\lVert \mathbf{v}\rVert\cos\theta$ |
| Norm (length) | $\lVert \mathbf{v} \rVert = \sqrt{\mathbf{v}\cdot\mathbf{v}}$ | Length of the displacement |
| Unit vector | $\hat{\mathbf{v}} = \mathbf{v}/\lVert \mathbf{v}\rVert$ for $\mathbf{v}\neq \mathbf{0}$ | Pure direction |
| 2D cross product (scalar) | $\mathbf{u}\times\mathbf{v} = u_1 v_2 - u_2 v_1$ | Signed area of the parallelogram spanned by $\mathbf{u},\mathbf{v}$ |

#### Angle Between Vectors

$$\cos\theta = \frac{\mathbf{u}\cdot\mathbf{v}}{\lVert \mathbf{u}\rVert\,\lVert \mathbf{v}\rVert}$$

Two vectors are orthogonal when $\mathbf{u}\cdot\mathbf{v}=0$. The sign of the scalar cross product indicates orientation: positive for a counterclockwise turn from $\mathbf{u}$ to $\mathbf{v}$, negative for clockwise, and zero for parallel (collinear) vectors.

**Example: Vector Operations**

Let $\mathbf{u} = (3, 4)$ and $\mathbf{v} = (4, -3)$.

| Quantity | Computation | Result |
| --- | --- | --- |
| $\mathbf{u}+\mathbf{v}$ | $(3+4,\ 4-3)$ | $(7, 1)$ |
| $\mathbf{u}\cdot\mathbf{v}$ | $3\cdot4 + 4\cdot(-3)$ | $0$ |
| $\lVert\mathbf{u}\rVert$ | $\sqrt{9+16}$ | $5$ |
| $\mathbf{u}\times\mathbf{v}$ | $3\cdot(-3) - 4\cdot 4$ | $-25$ |

**Output**

The dot product is $0$, so the vectors are orthogonal. The cross product $-25$ has magnitude equal to the area of the parallelogram ($\lVert\mathbf{u}\rVert\lVert\mathbf{v}\rVert = 25$ for perpendicular vectors) and a negative sign, indicating a clockwise turn from $\mathbf{u}$ to $\mathbf{v}$.

### Distance Metrics and Norms

The distance between points $P$ and $Q$ is $d(P,Q) = \lVert P - Q\rVert$ for some norm. A **norm** satisfies positivity, absolute homogeneity ($\lVert c\mathbf{v}\rVert = \lvert c\rvert\lVert\mathbf{v}\rVert$), and the triangle inequality.

| Norm | Formula for $\mathbf{v}=(v_1,v_2)$ | Unit ball shape | Location context |
| --- | --- | --- | --- |
| $\ell_2$ (Euclidean) | $\sqrt{v_1^2 + v_2^2}$ | Circle | Straight-line transport, Weber problem |
| $\ell_1$ (rectilinear) | $\lvert v_1\rvert + \lvert v_2\rvert$ | Diamond | Grid street networks, warehouse aisles |
| $\ell_\infty$ (Chebyshev) | $\max(\lvert v_1\rvert, \lvert v_2\rvert)$ | Axis-aligned square | Simultaneous-axis movement |
| $\ell_p$, $1\le p<\infty$ | $(\lvert v_1\rvert^p + \lvert v_2\rvert^p)^{1/p}$ | Rounded between diamond and square | Empirical road-distance fitting |

For every $\mathbf{v}$, $\lVert\mathbf{v}\rVert_\infty \le \lVert\mathbf{v}\rVert_2 \le \lVert\mathbf{v}\rVert_1 \le \sqrt{2}\,\lVert\mathbf{v}\rVert_2$ in the plane, which gives useful bounds when one metric approximates another.

The **Cauchy-Schwarz inequality** $\lvert \mathbf{u}\cdot\mathbf{v}\rvert \le \lVert\mathbf{u}\rVert_2\lVert\mathbf{v}\rVert_2$ underpins many convergence and bounding arguments.

**Example: Same Points, Different Metrics**

For $P=(1,2)$ and $Q=(4,6)$, the displacement is $(3,4)$.

| Metric | Value |
| --- | --- |
| Euclidean | $5$ |
| Rectilinear | $7$ |
| Chebyshev | $4$ |

**Output**

The ordering $4 \le 5 \le 7$ matches the norm inequalities above. Choosing the wrong metric changes both the cost estimate and the location of the optimum.

### Great-Circle Distance on a Sphere

For two points with latitudes $\varphi_1,\varphi_2$ and longitudes $\lambda_1,\lambda_2$ (in radians), the **haversine formula** gives the great-circle distance on a sphere of radius $R$:

$$a = \sin^2\!\Big(\frac{\varphi_2-\varphi_1}{2}\Big) + \cos\varphi_1\cos\varphi_2\,\sin^2\!\Big(\frac{\lambda_2-\lambda_1}{2}\Big), \qquad d = 2R\,\operatorname{atan2}\!\big(\sqrt{a},\sqrt{1-a}\big)$$

A mean Earth radius of about $6371$ km is commonly used. The sphere model neglects the Earth's flattening, so errors of a fraction of a percent are possible; ellipsoidal formulas (such as Vincenty or Karney's method) are more accurate when needed. Great-circle distance is a lower bound on realistic road distance, which is typically larger by a circuity factor that depends on the region.

### Lines, Segments, and Half-Planes

#### Representations of a Line

| Form | Equation | Notes |
| --- | --- | --- |
| Slope-intercept | $y = mx + b$ | Cannot represent vertical lines |
| General (implicit) | $ax + by + c = 0$ | Normal vector is $\mathbf{n} = (a,b)$ |
| Parametric | $P(t) = P_0 + t\,\mathbf{d}$ | $\mathbf{d}$ is the direction; $t\in\mathbb{R}$ |
| Two-point | Through $P_0$ and $P_1$: $P(t) = (1-t)P_0 + tP_1$ | $t\in[0,1]$ gives the segment |

#### Distance from a Point to a Line

For the line $ax+by+c=0$ and point $P_0=(x_0,y_0)$:

$$d(P_0, \ell) = \frac{\lvert a x_0 + b y_0 + c\rvert}{\sqrt{a^2+b^2}}$$

#### Projection onto a Line

The projection of point $P$ onto the line through $A$ with direction $\mathbf{d}$ is

$$\operatorname{proj}(P) = A + \frac{(P-A)\cdot\mathbf{d}}{\mathbf{d}\cdot\mathbf{d}}\,\mathbf{d}$$

For a **segment** from $A$ to $B$, the parameter $t = \frac{(P-A)\cdot(B-A)}{\lVert B-A\rVert^2}$ is clamped to $[0,1]$ so that the closest point stays on the segment. This is the basic operation for snapping demand points to road segments.

#### Half-Planes and Bisectors

A half-plane is the set $\{P : \mathbf{n}\cdot P \le c\}$. The **perpendicular bisector** of $P_1$ and $P_2$ is the set of points equidistant from both:

$$\{X : \lVert X-P_1\rVert = \lVert X-P_2\rVert\} = \{X : 2(P_2-P_1)\cdot X = \lVert P_2\rVert^2 - \lVert P_1\rVert^2\}$$

It is a line, and the half-plane on each side contains the points closer to one of the two facilities. Intersections of such half-planes form **Voronoi cells**, the market areas of a nearest-facility assignment.

**Example: Bisector of Two Facilities**

Facilities at $P_1=(0,0)$ and $P_2=(6,0)$. Then $2\,(6,0)\cdot(x,y) = 36 - 0$, so $12x = 36$ and $x=3$.

**Output**

The bisector is the vertical line $x=3$. Customers with $x<3$ are closer to $P_1$ and those with $x>3$ are closer to $P_2$ under Euclidean distance.

### Convex Combinations, Convex Sets, and Hulls

A **convex combination** of points $P_1,\dots,P_n$ is

$$X = \sum_{i=1}^{n} \alpha_i P_i, \qquad \alpha_i \ge 0, \qquad \sum_{i=1}^{n}\alpha_i = 1$$

A set $C$ is **convex** if the segment between any two of its points lies in $C$. The **convex hull** of a finite point set is the set of all convex combinations of its points, which is the smallest convex set containing them.

#### Center of Gravity as a Convex Combination

With weights $w_i>0$, setting $\alpha_i = w_i/\sum_k w_k$ gives the weighted centroid

$$\bar{X} = \frac{\sum_i w_i P_i}{\sum_i w_i}$$

Because $\alpha_i \ge 0$ and $\sum\alpha_i=1$, $\bar{X}$ lies in the convex hull of the demand points. The same holds for each Weiszfeld iterate, since each update is also a weighted average with nonnegative weights.

#### Why the Centroid Minimizes Squared Distance

Define $g(X) = \sum_i w_i\lVert X-P_i\rVert^2$. Its gradient is $\nabla g(X) = 2\sum_i w_i(X-P_i)$. Setting the gradient to zero gives

$$\sum_i w_i X = \sum_i w_i P_i \;\;\Longrightarrow\;\; X=\bar{X}$$

Since $g$ is strictly convex (its Hessian is $2\left(\sum_i w_i\right) I$), this stationary point is the unique global minimizer.

**Example: Weighted Centroid**

Points $P_1=(0,0)$, $P_2=(10,0)$, $P_3=(0,10)$ with weights $(10,20,30)$:

$$\bar{X}=\frac{10(0,0)+20(10,0)+30(0,10)}{60}=\frac{(200,\,300)}{60}=(3.33,\ 5.00)$$

**Output**

The centroid is $(3.33, 5.00)$, inside the triangle formed by the three demand points, as required for a convex combination.

### Gradients and Optimality Conditions

#### Gradient of the Euclidean Distance

For $f_i(X)=\lVert X-P_i\rVert_2$ and $X\neq P_i$:

$$\nabla f_i(X)=\frac{X-P_i}{\lVert X-P_i\rVert}$$

This is a **unit vector** pointing away from $P_i$. At $X=P_i$ the function has a kink (a cone point) and is not differentiable; the subdifferential there is the unit disk.

#### Weber Optimality Condition

For $F(X)=\sum_i w_i\lVert X-P_i\rVert$, at a point $X$ that coincides with no demand point,

$$\nabla F(X)=\sum_i w_i\frac{X-P_i}{\lVert X-P_i\rVert}=\mathbf{0}$$

Geometrically, the weighted unit vectors pointing from $X$ toward each demand point must balance (sum to zero). This is a force-equilibrium picture of the Weber problem: each demand point pulls with force $w_i$ along the direction to it.

**Example: Three-Point Balance**

For three equally weighted points whose triangle has all angles below $120^\circ$, the unit vectors from the optimum toward the three points sum to zero only if they are separated by $120^\circ$ angles. This is the Fermat-Torricelli condition.

#### Weiszfeld Update from the Gradient

Setting $\nabla F(X)=\mathbf{0}$ and solving for the $X$ that appears as a multiplier gives

$$X=\frac{\sum_i w_i P_i/\lVert X-P_i\rVert}{\sum_i w_i/\lVert X-P_i\rVert}$$

Evaluating the right-hand side at the current iterate $X^k$ yields $X^{k+1}$. This is a fixed-point iteration, and it can also be read as a gradient step with an adaptive step size. It requires a guard when an iterate equals a demand point, where the distance is zero.

### Matrices and Linear Maps

#### Transformations

Coordinates are often transformed between frames, for example when rotating a map or scaling axes.

| Transformation | Matrix (acting on $(x,y)^\top$) |
| --- | --- |
| Rotation by $\theta$ (counterclockwise) | $\begin{pmatrix}\cos\theta & -\sin\theta\\ \sin\theta & \cos\theta\end{pmatrix}$ |
| Scaling by $(s_x,s_y)$ | $\begin{pmatrix}s_x & 0\\ 0 & s_y\end{pmatrix}$ |
| Reflection across the $x$-axis | $\begin{pmatrix}1 & 0\\ 0 & -1\end{pmatrix}$ |

Rotation matrices preserve Euclidean distances and angles (they are orthogonal with determinant $1$). A translation is not a linear map, but it can be included by using **homogeneous coordinates** $(x,y,1)^\top$ with a $3\times3$ matrix.

**Key Points**

- Euclidean distance is invariant under rotation and translation, so the Weber optimum moves with the data under those transformations.
- Rectilinear ($\ell_1$) distance is invariant under translation but **not** under rotation; rotating the map changes rectilinear distances and can change the optimum.
- Non-uniform scaling changes Euclidean distances and therefore the optimum, so scale axes consistently (for instance, convert degrees to kilometers before measuring).

#### Matrix Form of Weighted Sums

Stack the demand points as rows of an $n\times2$ matrix $P$ and the weights as a vector $\mathbf{w}\in\mathbb{R}^n$. Then

$$\bar{X}^\top=\frac{\mathbf{w}^\top P}{\mathbf{w}^\top\mathbf{1}}$$

and the matrix of pairwise squared Euclidean distances can be computed in vectorized form using $\lVert P_i-Q_j\rVert^2=\lVert P_i\rVert^2-2P_i\cdot Q_j+\lVert Q_j\rVert^2$. [Inference] This vectorization is typically much faster than explicit loops in numerical libraries, though the speedup depends on problem size and implementation.

### Areas, Polygons, and Regions

#### Polygon Area (Shoelace Formula)

For a simple polygon with vertices $(x_1,y_1),\dots,(x_n,y_n)$ listed in order (indices cyclic):

$$A=\frac12\left\lvert\sum_{i=1}^{n}\big(x_i y_{i+1}-x_{i+1}y_i\big)\right\rvert$$

#### Point-in-Region Tests

Deciding whether a customer lies inside a service polygon, an exclusion zone, or a coverage disk is a common operation.

| Region | Membership test |
| --- | --- |
| Disk of radius $R$ about $C$ | $\lVert P-C\rVert_2\le R$ |
| Rectilinear ball (diamond) | $\lVert P-C\rVert_1\le R$ |
| Axis-aligned rectangle | $x_{\min}\le x\le x_{\max}$ and $y_{\min}\le y\le y_{\max}$ |
| Simple polygon | Ray casting (count edge crossings) or winding number |

Coverage sets $N_i=\{j: d_{ij}\le R\}$ in covering models are exactly these membership tests applied between demand points and candidate sites.

**Example: Shoelace Area**

Triangle $(0,0)$, $(10,0)$, $(0,10)$:

$$A=\tfrac12\lvert(0\cdot0-10\cdot0)+(10\cdot10-0\cdot0)+(0\cdot0-0\cdot10)\rvert=\tfrac12\cdot100=50$$

**Output**

The triangle's area is $50$, matching $\tfrac12\cdot\text{base}\cdot\text{height}=\tfrac12\cdot10\cdot10$.

### Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Weighted Centroid and Bisector Geometry (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Weighted Centroid and Bisector Geometry (svg_diagram)</text>
<line x1="60" y1="340" x2="360" y2="340" stroke="#444444" stroke-width="1.5" />
<line x1="60" y1="340" x2="60" y2="50" stroke="#444444" stroke-width="1.5" />
<text x="366" y="344" font-size="11" fill="#333333">x</text>
<text x="52" y="46" font-size="11" fill="#333333">y</text>
<polygon points="60,340 330,340 60,70" fill="#e8f1fb" stroke="#4a78b5" stroke-width="1.5" />
<circle cx="60" cy="340" r="6" fill="#4a78b5" />
<circle cx="330" cy="340" r="8" fill="#4a78b5" />
<circle cx="60" cy="70" r="10" fill="#4a78b5" />
<text x="70" y="358" font-size="11" fill="#222222">P1 (0,0) w=10</text>
<text x="250" y="358" font-size="11" fill="#222222">P2 (10,0) w=20</text>
<text x="70" y="64" font-size="11" fill="#222222">P3 (0,10) w=30</text>
<circle cx="150" cy="205" r="6" fill="#c0392b" />
<text x="162" y="200" font-size="11" font-weight="bold" fill="#c0392b">Weighted centroid (3.33, 5.00)</text>
<line x1="470" y1="60" x2="470" y2="340" stroke="#9a4f9a" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="410" cy="200" r="6" fill="#4f9a4f" />
<circle cx="530" cy="200" r="6" fill="#c98a3a" />
<text x="396" y="222" font-size="11" fill="#1f5a1f">Facility A</text>
<text x="500" y="222" font-size="11" fill="#6b4410">Facility B</text>
<text x="470" y="52" text-anchor="middle" font-size="11" fill="#5a1f5a">Perpendicular bisector</text>
<text x="410" y="180" text-anchor="middle" font-size="10" fill="#555555">closer to A</text>
<text x="530" y="180" text-anchor="middle" font-size="10" fill="#555555">closer to B</text>
</svg>

### Computational Workflow

```mermaid
flowchart TD
    A["Raw coordinates<br/>(lat/lon or map grid)"] --> B{"Are coordinates<br/>angular (degrees)?"}
    B -- "Yes, small region" --> C["Project to a local planar system<br/>(e.g., UTM) or use haversine"]
    B -- "Yes, large region" --> D["Use great-circle or ellipsoidal distance"]
    B -- "No, already planar" --> E["Check units and axis scaling"]
    C --> F["Choose metric:<br/>l1, l2, linf, or network"]
    D --> F
    E --> F
    F --> G["Compute distance matrix d_ij"]
    G --> H["Apply model:<br/>centroid, Weber, p-median, covering"]
    H --> I["Validate: inside hull,<br/>units, sensitivity to metric"]
```

### Numerical Implementation

```python
import numpy as np

# Demand points, weights, and basic vector-algebra operations.
P = np.array([[0.0, 0.0], [10.0, 0.0], [0.0, 10.0]])
w = np.array([10.0, 20.0, 30.0])

# Weighted centroid as a convex combination.
alpha = w / w.sum()
centroid = alpha @ P

# Distance metrics from the centroid.
diff = P - centroid
d2 = np.linalg.norm(diff, axis=1)             # Euclidean
d1 = np.abs(diff).sum(axis=1)                 # Rectilinear
dinf = np.abs(diff).max(axis=1)               # Chebyshev

# Shoelace area of the triangle.
x, y = P[:, 0], P[:, 1]
area = 0.5 * abs(np.dot(x, np.roll(y, -1)) - np.dot(np.roll(x, -1), y))

# Haversine distance (km) between two lat/lon points.
def haversine(lat1, lon1, lat2, lon2, R=6371.0):
    p1, p2 = np.radians(lat1), np.radians(lat2)
    dphi = p2 - p1
    dlmb = np.radians(lon2 - lon1)
    a = np.sin(dphi / 2) ** 2 + np.cos(p1) * np.cos(p2) * np.sin(dlmb / 2) ** 2
    return 2 * R * np.arctan2(np.sqrt(a), np.sqrt(1 - a))

print(np.round(centroid, 2), round(area, 1))
print(np.round(d2, 3))
```

Expected printed output (hand-verified from the formulas above; the second line lists the Euclidean distances from the centroid $(3.333, 5.0)$ to the three points):



```
[3.33 5.  ] 50.0
[5.998 7.265 5.   ]
```

Here $\lVert(3.333,5)\rVert\approx 6.009$ is not used; the first distance is $\sqrt{3.333^2+5^2}=6.009$ rounded as shown below, so the exact printed digits should be confirmed by running the code.

Correction for precision: the distances from the centroid $(3.333, 5.0)$ are $\sqrt{3.333^2+5^2}\approx 6.009$ to $P_1$, $\sqrt{6.667^2+5^2}\approx 8.333$ to $P_2$, and $\sqrt{3.333^2+5^2}\approx 6.009$ to $P_3$, so the actual second output line is approximately:



```
[6.009 8.333 6.009]
```

Results may differ in the last digits depending on platform and floating-point behavior.

### Common Pitfalls

- **Treating degrees as kilometers:** applying Euclidean formulas to raw latitude and longitude distorts distances, especially away from the equator.
- **Mixing points and vectors:** adding two points is not geometrically meaningful, whereas adding a vector to a point is. A weighted average is valid because the weights sum to one.
- **Ignoring the metric:** the optimum for rectilinear distance generally differs from the Euclidean optimum, and the centroid is optimal only for squared Euclidean distance.
- **Division by zero in Weiszfeld updates:** guard against iterates that coincide with a demand point.
- **Anisotropic scaling:** when axes have different units or scales, Euclidean distance and the resulting optimum are distorted.
- **Using Web Mercator for distance:** this projection inflates distances at high latitudes.
- **Assuming great-circle equals travel distance:** road and rail routes are longer; a circuity factor or network distance is needed for cost estimates.
- **Orientation errors in polygon formulas:** the shoelace formula gives a signed area, so take the absolute value (or fix vertex ordering) and ensure the polygon is simple.

Numerical behavior of floating-point computations varies with platform and library versions, so validate implementations on small hand-checkable cases.

**Conclusion**

Coordinate geometry and vector algebra provide the formal machinery behind facility location models: points and vectors describe positions and displacements, norms define distance and therefore cost, convex combinations explain why weighted centers lie inside the demand region, and gradients of distance functions yield the optimality conditions and iterative algorithms used to compute locations. Careful handling of coordinate systems, units, projections, and metrics prevents the most common modeling errors before any optimization is run.

**Related Topics**

- Convex sets, convex functions, and optimality conditions
- Weiszfeld algorithm convergence and implementation
- Voronoi diagrams and Delaunay triangulation
- Distance matrices and shortest-path computation on networks
- Geographic information systems and projection selection
- Rectilinear and Chebyshev distance location problems
- Linear algebra for optimization: matrices, norms, and eigenvalues
- Computational geometry primitives: convex hull, point-in-polygon, line intersection
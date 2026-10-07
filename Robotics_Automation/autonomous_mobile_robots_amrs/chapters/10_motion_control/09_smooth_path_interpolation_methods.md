## Smooth Path Interpolation Methods


### Overview

**Smooth path interpolation** is the process of converting a discrete, often jagged sequence of waypoints or grid cells into a continuous geometric curve with prescribed smoothness properties (continuity of tangent, curvature, and possibly curvature rate). For an Autonomous Mobile Robot (AMR), the output of a global planner (A*, Dijkstra, RRT*, lattice or grid-based planners) is typically a polyline with sharp corners, uneven point spacing, and heading discontinuities that a nonholonomic vehicle cannot follow exactly. Interpolation and smoothing fix this so the path is **kinematically feasible, comfortable, and trackable**.

Two related but distinct operations are commonly combined:

| Operation | Passes through the waypoints? | Purpose |
| --- | --- | --- |
| **Interpolation** | Yes, exactly | Reproduce a known route (e.g., a taught path or fixed aisle graph) as a smooth curve |
| **Approximation / smoothing** | No, only near them (within tolerance) | Remove planner artifacts, reduce curvature, relax tight corners |

**Key Points**

- The relevant continuity classes are: $C^0$ / $G^0$ (positions join), $C^1$ / $G^1$ (tangent direction continuous, so heading is continuous), $C^2$ / $G^2$ (curvature continuous, so steering or yaw rate is continuous), and $C^3$ (curvature rate continuous, so jerk-related quantities are bounded).
- A differential-drive or car-like robot needs at least $G^1$ paths; car-like robots need $G^2$ so the steering angle does not jump; high-quality tracking benefits from bounded curvature rate.
- Smoothness is only one requirement: the smoothed path must also respect the **minimum turning radius**, remain **collision-free**, stay close to the original route, and be **cheap to compute** (often at planning rates of several hertz).
- The geometric path is then handed to a **velocity/acceleration profile generator** and a **trajectory tracking controller**.

### Continuity Definitions

**Parametric continuity** ($C^k$) requires the derivatives of the parametric curve $\mathbf{p}(u)$ to match at joints up to order $k$:

$$\mathbf{p}^{(m)}(u_j^-)=\mathbf{p}^{(m)}(u_j^+),\qquad m=0,\dots,k$$

**Geometric continuity** ($G^k$) is weaker: the curve *geometry* (tangent direction, curvature) is continuous, but parametric derivatives may differ by a scale factor. For path following, $G^k$ is usually sufficient since the speed profile is assigned separately.

**Curvature** of a planar parametric curve $\mathbf{p}(u)=[x(u),y(u)]^T$:

$$\kappa(u)=\frac{x'(u)\,y''(u)-y'(u)\,x''(u)}{\left(x'(u)^2+y'(u)^2\right)^{3/2}}$$

**Heading** (tangent angle): $\theta(u)=\operatorname{atan2}(y'(u),\,x'(u))$.

**Robot feasibility constraints on the geometry:**

$$|\kappa(s)|\le\kappa_{max}=\frac{1}{R_{min}},\qquad \left|\frac{d\kappa}{ds}\right|\le\sigma_{max}$$

where $s$ is arc length, $R_{min}=\ell/\tan\delta_{max}$ for a car-like platform (wheelbase $\ell$, steering limit $\delta_{max}$), and $\sigma_{max}$ is set by the steering-rate limit and speed ($\sigma_{max}\approx\dot\delta_{max}/(\ell v\sec^2\delta)$ for a bicycle model).

### Method Taxonomy

```mermaid
flowchart TD
    A[Smooth path generation] --> B[Interpolating curves: pass through points]
    A --> C[Approximating curves: near points]
    A --> D[Optimization-based smoothing]
    A --> E[Constructive primitives: geometric building blocks]
    B --> B1[Linear + blending]
    B --> B2[Lagrange / Newton polynomial]
    B --> B3[Hermite / cubic Hermite / PCHIP]
    B --> B4[Cubic spline: natural, clamped, not-a-knot]
    B --> B5[Quintic spline]
    B --> B6[Catmull-Rom]
    C --> C1[Bezier curves]
    C --> C2[B-splines / NURBS]
    C --> C3[Moving-average / Gaussian filtering]
    D --> D1[Gradient-descent smoothing: CHOMP-like, Hybrid A*]
    D --> D2[Quadratic-program smoothing]
    D --> D3[Elastic band / TEB]
    E --> E1[Dubins paths]
    E --> E2[Reeds-Shepp paths]
    E --> E3[Clothoid / Euler-spiral transitions]
    E --> E4[Polynomial spirals]
```

### Preprocessing of Raw Paths

Before interpolation, raw planner output usually needs conditioning:

1. **Deduplication and outlier removal**: remove coincident or nearly coincident points (spacing below a threshold), which produce degenerate tangents and infinite curvature.
2. **Shortcutting / pruning**: remove redundant collinear points or run a line-of-sight shortcut check (e.g., Bresenham or costmap ray casting) to reduce zig-zag from grid planners.
3. **Uniform resampling by arc length**: many downstream algorithms assume even spacing, e.g., $\Delta s=0.05$–$0.2$ m [Inference: typical, application dependent].
4. **Cusp detection**: for planners that permit reversing (Reeds–Shepp, Hybrid A*), split the path at direction changes; each segment is smoothed independently since a cusp is a legitimate tangent discontinuity.
5. **Parameterization choice**: use cumulative chord length for spline parameterization (avoids loops from uniform-parameter interpolation):

$$u_0=0,\qquad u_i=\sum_{k=1}^{i}\|\mathbf{p}_k-\mathbf{p}_{k-1}\|$$

Centripetal parameterization ($\Delta u_i=\|\mathbf{p}_i-\mathbf{p}_{i-1}\|^{\alpha}$ with $\alpha=0.5$) gives better behavior for unevenly spaced points (avoids cusps and self-intersections, in particular for Catmull–Rom).

### Polynomial and Spline Interpolation

#### Lagrange (global) polynomial interpolation

A single polynomial of degree $n$ through $n+1$ points:

$$P(u)=\sum_{i=0}^{n}\mathbf{p}_i\,L_i(u),\qquad L_i(u)=\prod_{j\ne i}\frac{u-u_j}{u_i-u_j}$$

**Not recommended for paths**: high-degree polynomials exhibit **Runge's phenomenon** (large oscillations between nodes, especially with equispaced points), and changing one waypoint alters the entire curve (no locality).

#### Cubic Hermite interpolation

On each segment $[u_i,u_{i+1}]$ with $h_i=u_{i+1}-u_i$, given positions $\mathbf{p}_i,\mathbf{p}_{i+1}$ and tangents (derivatives) $\mathbf{m}_i,\mathbf{m}_{i+1}$, with $t=(u-u_i)/h_i$:

$$\mathbf{p}(t)=h_{00}(t)\,\mathbf{p}_i+h_{10}(t)\,h_i\mathbf{m}_i+h_{01}(t)\,\mathbf{p}_{i+1}+h_{11}(t)\,h_i\mathbf{m}_{i+1}$$



$$h_{00}=2t^3-3t^2+1,\; h_{10}=t^3-2t^2+t,\; h_{01}=-2t^3+3t^2,\; h_{11}=t^3-t^2$$

The curve is $C^1$ provided the tangents are shared between adjacent segments. Tangents may be specified (for example, from known headings), estimated from neighbors (finite-difference tangent), or chosen by a rule (Catmull–Rom, monotone PCHIP). Curvature is generally discontinuous at the joints.

#### Catmull–Rom splines

A local cubic interpolant in which the tangent at $\mathbf{p}_i$ is derived from its neighbors:

$$\mathbf{m}_i=\tau\,(\mathbf{p}_{i+1}-\mathbf{p}_{i-1})\quad(\tau=0.5\text{ for the standard case, uniform parameterization})$$

The **centripetal** variant computes the tangents with the knot intervals $\Delta u_i=\|\mathbf{p}_{i+1}-\mathbf{p}_i\|^{0.5}$, which prevents cusps and self-intersection within a segment. The curve is $C^1$, local (moving one point affects only four segments), and passes through every control point, making it convenient for editing taught paths, but its curvature is discontinuous and not bounded.

#### Cubic spline interpolation ($C^2$)

A **cubic spline** is a piecewise cubic function that is $C^2$ at every interior knot. For the scalar function $S(u)$ with knots $u_0<\dots<u_n$, on each interval:

$$S_i(u)=a_i+b_i(u-u_i)+c_i(u-u_i)^2+d_i(u-u_i)^3$$

Conditions: interpolation $S_i(u_i)=y_i$, $S_i(u_{i+1})=y_{i+1}$; continuity of $S'$ and $S''$ at interior knots. Writing the second derivatives $M_i=S''(u_i)$ leads to a **tridiagonal system**:

$$h_{i-1}M_{i-1}+2(h_{i-1}+h_i)M_i+h_iM_{i+1}=6\left(\frac{y_{i+1}-y_i}{h_i}-\frac{y_i-y_{i-1}}{h_{i-1}}\right)$$

solved in $O(n)$ by the Thomas algorithm. Two extra conditions are required at the ends:

| Boundary condition | Definition | Use |
| --- | --- | --- |
| **Natural** | $S''(u_0)=S''(u_n)=0$ | No information available; may under-curve the ends |
| **Clamped (complete)** | Specified end tangents $S'(u_0)=v_0$, $S'(u_n)=v_n$ | Robot start/goal headings known; recommended for AMRs |
| **Not-a-knot** | Third derivative continuous at the 2nd and $(n-1)$th knots | Good default when no end data exist |
| **Periodic** | $S,S',S''$ equal at both ends | Closed loops (patrol routes) |

For a 2D path, **fit $x(u)$ and $y(u)$ as two independent splines** using the chord-length parameter $u$. The result is $C^2$ in the parametric sense.

**Properties**

- Cubic splines minimize the integral of squared second derivative (the "bending energy") among all $C^2$ interpolants: $\int (S'')^2\,du$. This is an appealing "least curvature" property in the parametric setting.
- They are **global**: moving one waypoint changes the whole curve, though the influence decays geometrically away from it.
- They can overshoot or oscillate near abrupt changes in point spacing or direction; the resulting curvature peaks can violate $\kappa_{max}$, so a post-check (and possibly re-smoothing with lower curvature) is required.

**Example** (Python: clamped cubic spline path with curvature evaluation):

```python
import numpy as np
from scipy.interpolate import CubicSpline

def chord_length_param(pts):
    d = np.linalg.norm(np.diff(pts, axis=0), axis=1)
    return np.concatenate([[0.0], np.cumsum(d)])

def spline_path(waypoints, start_heading=None, end_heading=None, ds=0.05):
    pts = np.asarray(waypoints, float)
    u = chord_length_param(pts)
    if start_heading is not None and end_heading is not None:
        # Clamped: dx/du = cos(theta), dy/du = sin(theta) at the ends (unit speed in u)
        bc_x = ((1, np.cos(start_heading)), (1, np.cos(end_heading)))
        bc_y = ((1, np.sin(start_heading)), (1, np.sin(end_heading)))
    else:
        bc_x = bc_y = 'not-a-knot'
    sx = CubicSpline(u, pts[:, 0], bc_type=bc_x)
    sy = CubicSpline(u, pts[:, 1], bc_type=bc_y)

    uu = np.arange(0.0, u[-1], ds)
    uu = np.append(uu, u[-1])
    x, y = sx(uu), sy(uu)
    dx, dy = sx(uu, 1), sy(uu, 1)
    ddx, ddy = sx(uu, 2), sy(uu, 2)
    theta = np.arctan2(dy, dx)
    kappa = (dx*ddy - dy*ddx) / np.maximum((dx**2 + dy**2)**1.5, 1e-9)
    return np.column_stack([x, y, theta, kappa])

wps = [(0, 0), (3, 0.2), (5, 2), (5.5, 5), (8, 6.5)]
path = spline_path(wps, start_heading=0.0, end_heading=0.4)
print(f"Points: {len(path)}, max |kappa| = {np.abs(path[:, 3]).max():.2f} 1/m "
      f"(min radius {1/np.abs(path[:, 3]).max():.2f} m)")
```

**Output** (representative; exact values depend on the waypoints):

```plaintext
Points: ~200, max |kappa| = ~0.6-1.2 1/m (min radius ~0.8-1.6 m)
```

**Key Points**

- After sampling, verify $|\kappa|\le\kappa_{max}$; if violated, increase waypoint spacing, remove sharp waypoints, or apply an optimization smoother.
- For clamped conditions on a parametric spline, note that the derivative magnitude in the chord-length parameter is not exactly 1; scale the boundary derivatives by the local chord speed (approximately 1 for chord-length parameterization, though not exact).

#### Quintic splines ($C^4$ possible; commonly used as $C^2$ Hermite)

A quintic Hermite segment uses position, velocity (first derivative), and acceleration (second derivative) at both ends, giving $C^2$ continuity when neighbors share these values. With normalized $t\in[0,1]$:

$$\mathbf{p}(t)=\sum_{k=0}^{5}\mathbf{c}_kt^k$$

Choosing end accelerations equal to a specified curvature (through $\ddot{\mathbf{p}}=\kappa\,\dot s^2\,\mathbf{n}+\ddot s\,\mathbf{t}$) lets a designer explicitly control curvature at the joints. Quintic segments are popular for lane-change and docking maneuvers and as local "smoothing patches" at path corners.

#### Monotone and shape-preserving interpolants (PCHIP)

The **Piecewise Cubic Hermite Interpolating Polynomial** picks tangents so the interpolant is monotone where the data are monotone, avoiding overshoot; it is $C^1$ (not $C^2$). It is helpful for 1D profiles (speed schedules) and, in paths, where overshoot beyond corridor boundaries is unacceptable.

### Bézier Curves

A degree-$n$ **Bézier curve** with control points $\mathbf{P}_0,\dots,\mathbf{P}_n$:

$$\mathbf{B}(t)=\sum_{i=0}^{n}\binom{n}{i}(1-t)^{n-i}t^i\,\mathbf{P}_i,\qquad t\in[0,1]$$

**Properties**

- Endpoints are interpolated: $\mathbf{B}(0)=\mathbf{P}_0$, $\mathbf{B}(1)=\mathbf{P}_n$.
- End tangents point along the first/last control-polygon edges: $\mathbf{B}'(0)=n(\mathbf{P}_1-\mathbf{P}_0)$, $\mathbf{B}'(1)=n(\mathbf{P}_n-\mathbf{P}_{n-1})$.
- **Convex hull property**: the curve lies inside the convex hull of its control points; this is useful for collision-free guarantees (if the hull is in free space, the curve is too).
- The derivative is again a Bézier curve of degree $n-1$: $\mathbf{B}'(t)=n\sum_{i=0}^{n-1}\binom{n-1}{i}(1-t)^{n-1-i}t^i(\mathbf{P}_{i+1}-\mathbf{P}_i)$.
- Evaluation is numerically stable via **De Casteljau's algorithm** (repeated linear interpolation).
- Curvature at the ends depends on the first three control points:

$$\kappa(0)=\frac{n-1}{n}\,\frac{\|(\mathbf{P}_1-\mathbf{P}_0)\times(\mathbf{P}_2-\mathbf{P}_1)\|}{\|\mathbf{P}_1-\mathbf{P}_0\|^3}$$

**Corner smoothing with a cubic or quintic Bézier.** To round a corner at vertex $\mathbf{V}$ between segments arriving from $\mathbf{A}$ and leaving toward $\mathbf{C}$, place the curve's endpoints at distance $d$ back and forward along the two segments, and set intermediate control points on the segments to enforce tangent continuity ($G^1$); using a quintic with additional control points allows curvature continuity ($G^2$) with the straight segments (zero curvature at the endpoints).

**Piecewise Bézier paths** join segments with continuity conditions:

- $C^0$: last control point of segment $k$ equals first of segment $k+1$.
- $C^1$: $\mathbf{P}_{n-1}^{(k)},\mathbf{P}_n^{(k)}=\mathbf{P}_0^{(k+1)},\mathbf{P}_1^{(k+1)}$ collinear and equally spaced (scaled by degree).
- $G^2$: additionally match curvature by placing the third control points accordingly.

**Example** (Python: cubic Bézier corner rounding with the maximum curvature checked numerically):

```python
import numpy as np

def bezier(P, n_pts=100):
    P = np.asarray(P, float)
    t = np.linspace(0, 1, n_pts)[:, None]
    n = len(P) - 1
    from math import comb
    B = sum(comb(n, i) * (1 - t)**(n - i) * t**i * P[i] for i in range(n + 1))
    dB = sum(comb(n-1, i) * (1 - t)**(n-1-i) * t**i * n * (P[i+1] - P[i]) for i in range(n))
    ddB = sum(comb(n-2, i) * (1 - t)**(n-2-i) * t**i * n*(n-1) * (P[i+2] - 2*P[i+1] + P[i])
              for i in range(n - 1))
    kappa = (dB[:, 0]*ddB[:, 1] - dB[:, 1]*ddB[:, 0]) / np.maximum(
        (dB[:, 0]**2 + dB[:, 1]**2)**1.5, 1e-9)
    return B, kappa

def round_corner(A, V, C, d):
    """Cubic Bezier replacing the corner at V; returns control points."""
    A, V, C = map(lambda p: np.asarray(p, float), (A, V, C))
    u1 = (A - V) / np.linalg.norm(A - V)          # from the corner back toward A
    u2 = (C - V) / np.linalg.norm(C - V)          # from the corner toward C
    P0, P3 = V + u1 * d, V + u2 * d
    # Control handles at ~2/3 of the way to the corner give a tight but smooth blend
    P1, P2 = P0 + (V - P0) * (2/3), P3 + (V - P3) * (2/3)
    return [P0, P1, P2, P3]

ctrl = round_corner(A=(0, 0), V=(5, 0), C=(5, 5), d=1.5)
curve, kappa = bezier(ctrl)
print(f"Max curvature: {np.abs(kappa).max():.3f} 1/m -> min radius {1/np.abs(kappa).max():.2f} m")
```

**Output** (representative for a 90° corner with $d=1.5$ m):

```plaintext
Max curvature: ~0.8-1.0 1/m -> min radius ~1.0-1.3 m
```

**Key Points**

- The corner-cut distance $d$ directly controls the minimum radius: larger $d$ gives a gentler turn but deviates farther from the original vertex. Choose $d$ from $R_{min}$ and the turn angle.
- Bézier curves are approximating, not interpolating, at interior control points, which is desired for corner rounding (the path is intentionally pulled away from the vertex).
- The maximum-curvature location is not closed-form for higher degrees; sample and bound it numerically, or use subdivision.

### B-Splines and NURBS

#### B-splines

A degree-$p$ **B-spline** with control points $\mathbf{P}_i$ ($i=0..n$) and a non-decreasing knot vector $\{u_0,\dots,u_{n+p+1}\}$:

$$\mathbf{C}(u)=\sum_{i=0}^{n}N_{i,p}(u)\,\mathbf{P}_i$$

Basis functions by the **Cox–de Boor recursion**:

$$N_{i,0}(u)=\begin{cases}1&u_i\le u<u_{i+1}\\0&\text{otherwise}\end{cases},\qquad
N_{i,p}(u)=\frac{u-u_i}{u_{i+p}-u_i}N_{i,p-1}(u)+\frac{u_{i+p+1}-u}{u_{i+p+1}-u_{i+1}}N_{i+1,p-1}(u)$$

**Properties**

- **Local support**: each basis function is nonzero over $p+1$ knot spans, so moving one control point affects only $p+1$ spans: crucial for online replanning and local edits.
- **Continuity**: $C^{p-m}$ at a knot of multiplicity $m$. A cubic ($p=3$) B-spline with simple knots is $C^2$; a quintic is $C^4$.
- **Convex hull property**: each curve span lies within the convex hull of $p+1$ consecutive control points (a *strong* convex hull property: tighter than for Bézier curves). This allows conservative collision checking and enforcement of corridor constraints directly on control points.
- **Derivative curve** is a B-spline of degree $p-1$ with control points $\mathbf{Q}_i=\dfrac{p}{u_{i+p+1}-u_{i+1}}(\mathbf{P}_{i+1}-\mathbf{P}_i)$, so bounds on control-point differences bound velocity, acceleration, and jerk (via successive differences), giving *convex, linear* feasibility conditions.
- **Uniform B-splines** (equally spaced knots) have constant basis matrices and cheap evaluation; the cubic uniform B-spline segment is:

$$\mathbf{C}(t)=\frac{1}{6}\begin{bmatrix}1&t&t^2&t^3\end{bmatrix}\begin{bmatrix}1&4&1&0\\-3&0&3&0\\3&-6&3&0\\-1&3&-3&1\end{bmatrix}\begin{bmatrix}\mathbf{P}_{i}\\\mathbf{P}_{i+1}\\\mathbf{P}_{i+2}\\\mathbf{P}_{i+3}\end{bmatrix}$$

**B-spline as an interpolator.** Because B-splines approximate, to *interpolate* points $\mathbf{D}_k$ at parameters $\bar u_k$, solve the linear system $\sum_iN_{i,p}(\bar u_k)\mathbf{P}_i=\mathbf{D}_k$ for the control points (banded matrix). With a clamped knot vector (first and last knots repeated $p+1$ times), the curve passes through the first and last control points and is tangent to the end control-polygon legs.

**B-spline as a smoother (least-squares approximation).** Given many noisy points, fit fewer control points minimizing:

$$\min_{\mathbf{P}}\ \sum_k\|\mathbf{C}(\bar u_k)-\mathbf{D}_k\|^2+\lambda\int\|\mathbf{C}''(u)\|^2\,du$$

The smoothing parameter $\lambda$ trades fidelity for fairness (the penalized-spline form; also called a **smoothing spline** when the knots are at the data points).

#### NURBS

**Non-Uniform Rational B-Splines** add weights $w_i$:

$$\mathbf{C}(u)=\frac{\sum_{i}N_{i,p}(u)\,w_i\,\mathbf{P}_i}{\sum_{i}N_{i,p}(u)\,w_i}$$

NURBS can represent **exact conic sections** (circular arcs), which matters when a path mixes straight segments and constant-radius arcs. For most AMR smoothing, non-rational B-splines suffice; NURBS mainly appear where CAD-defined geometry or exact arcs are required.

**Example** (Python: B-spline smoothing with SciPy `splprep`, then curvature check):

```python
import numpy as np
from scipy.interpolate import splprep, splev

def bspline_smooth(waypoints, smoothing=0.5, degree=3, ds=0.05):
    pts = np.asarray(waypoints, float)
    # s = smoothing factor: 0 interpolates; larger values allow larger deviation
    tck, u = splprep([pts[:, 0], pts[:, 1]], k=degree, s=smoothing)
    # Dense evaluation, then arc-length resample
    uu = np.linspace(0, 1, 2000)
    x, y = splev(uu, tck)
    dx, dy = splev(uu, tck, der=1)
    ddx, ddy = splev(uu, tck, der=2)
    kappa = (dx*ddy - dy*ddx) / np.maximum((dx**2 + dy**2)**1.5, 1e-9)
    seg = np.hypot(np.diff(x), np.diff(y))
    s = np.concatenate([[0.0], np.cumsum(seg)])
    s_new = np.arange(0.0, s[-1], ds)
    xs, ys, ks = (np.interp(s_new, s, a) for a in (x, y, kappa))
    th = np.arctan2(np.gradient(ys), np.gradient(xs))
    return np.column_stack([xs, ys, th, ks])

# Zig-zag grid-planner path
zig = [(0,0),(1,0),(1,1),(2,1),(2,2),(3,2),(3,3),(4,3),(4,4),(5,4)]
path = bspline_smooth(zig, smoothing=1.0)
print(f"Length: {path.shape[0]*0.05:.2f} m, max |kappa|={np.abs(path[:,3]).max():.2f} 1/m")
```

**Output** (representative; a larger `smoothing` lowers curvature but drifts further from the input points):

```plaintext
Length: ~7.0 m, max |kappa|= ~0.5-1.0 1/m
```

**Key Points**

- B-splines give local control, guaranteed continuity, and linear-constraint-friendly derivatives: the preferred representation for optimization-based trajectory smoothing (control points as decision variables).
- The `s` parameter in SciPy's `splprep` is a target for the sum of squared residuals: choose it relative to the acceptable deviation (e.g., $s\approx m\,\epsilon^2$ for $m$ points and tolerance $\epsilon$) [Inference: rule of thumb].
- When using approximating splines, verify collision-freeness of the *resulting* curve, not just of the input points.

### Clothoid (Euler Spiral) and Continuous-Curvature Paths

A **clothoid** is a curve whose curvature varies linearly with arc length:

$$\kappa(s)=\kappa_0+\sigma s,\qquad \theta(s)=\theta_0+\kappa_0s+\tfrac12\sigma s^2$$

Position follows from the Fresnel-type integrals:

$$x(s)=x_0+\int_0^s\cos\theta(\xi)\,d\xi,\qquad y(s)=y_0+\int_0^s\sin\theta(\xi)\,d\xi$$

Clothoids join straight segments (zero curvature) to circular arcs (constant curvature) **with continuous curvature ($G^2$)**, with a curvature rate $\sigma$ bounded by the steering-rate limit. A standard **line–clothoid–arc–clothoid–line** turn:

| Segment | Curvature | Length |
| --- | --- | --- |
| Entry clothoid | $0\to\kappa_{max}$ (rate $\sigma_{max}$) | $L_s=\kappa_{max}/\sigma_{max}$ |
| Circular arc | $\kappa_{max}$ (constant) | $R\,(\Delta\phi-2\theta_s)$ |
| Exit clothoid | $\kappa_{max}\to0$ | $L_s$ |

where the heading change consumed by each clothoid is $\theta_s=\dfrac{\kappa_{max}^2}{2\sigma_{max}}=\dfrac{L_s\kappa_{max}}{2}$, and $\Delta\phi$ is the total turning angle. If $\Delta\phi<2\theta_s$, the full arc is not reached and the turn is made of two clothoids only (a "clothoid pair") with peak curvature $\kappa_{peak}=\sqrt{\sigma_{max}\Delta\phi}$.

**Corner smoothing with clothoids.** For a corner of interior turning angle $\Delta\phi$ between two straight segments, the tangent distance (from the vertex to the start of the transition) is:

$$T=\left(R+p\right)\tan\frac{\Delta\phi}{2}+q$$

with the **shift** $p$ and **offset** $q$ of the clothoid transition determined by the Fresnel integrals evaluated at $s=L_s$. The transition therefore begins at distance $T$ before the vertex and ends symmetrically after it.

**Key Points**

- Guarantees continuous curvature and bounded steering rate, which car-like robots require to be trackable without steering discontinuities.
- Fresnel integrals have no closed-form elementary antiderivative; evaluate with numerical routines (`scipy.special.fresnel`) or polynomial/series approximations.
- The intrinsic (curvature-as-function-of-arclength) description makes speed profiling straightforward: $v\le\sqrt{a_{lat}/|\kappa(s)|}$ evaluated analytically.

**Example** (Python: generate a clothoid pair for a symmetric turn using numerical integration):

```python
import numpy as np

def clothoid_turn(total_turn, k_max, sigma_max, ds=0.01):
    """Line-clothoid-arc-clothoid-line turn (turn angle in rad, left turn).
    Returns arrays x, y, theta, kappa starting at the origin with heading 0."""
    theta_s = k_max**2 / (2*sigma_max)                       # heading consumed by one clothoid
    if total_turn >= 2*theta_s:                              # full clothoid-arc-clothoid
        Ls = k_max / sigma_max
        L_arc = (total_turn - 2*theta_s) / k_max
        k_peak = k_max
    else:                                                    # clothoid pair, reduced peak
        k_peak = np.sqrt(sigma_max * total_turn)
        Ls = k_peak / sigma_max
        L_arc = 0.0
    L = 2*Ls + L_arc
    s = np.arange(0.0, L + ds, ds)
    kappa = np.where(s < Ls, sigma_max * s,
             np.where(s < Ls + L_arc, k_peak,
                      np.maximum(k_peak - sigma_max*(s - Ls - L_arc), 0.0)))
    theta = np.concatenate([[0.0], np.cumsum(0.5*(kappa[1:] + kappa[:-1]) * ds)])
    x = np.concatenate([[0.0], np.cumsum(np.cos(0.5*(theta[1:] + theta[:-1])) * ds)])
    y = np.concatenate([[0.0], np.cumsum(np.sin(0.5*(theta[1:] + theta[:-1])) * ds)])
    return x, y, theta, kappa

x, y, th, k = clothoid_turn(total_turn=np.pi/2, k_max=1.0, sigma_max=0.5)
print(f"Turn length: {len(x)*0.01:.2f} m, final heading: {np.degrees(th[-1]):.1f} deg, "
      f"max curvature: {k.max():.2f} 1/m")
```

**Output** (analytic check: $\theta_s=1/(2\cdot0.5)=1$ rad, so $2\theta_s=2$ rad > $\pi/2$; the clothoid-pair case applies with $\kappa_{peak}=\sqrt{0.5\cdot\pi/2}\approx0.89$):

```plaintext
Turn length: ~3.5 m, final heading: 90.0 deg, max curvature: ~0.89 1/m
```

### Dubins and Reeds–Shepp Paths

These are **constructive primitives** giving shortest feasible paths for a bounded-curvature vehicle between two poses:

- **Dubins paths** (forward-only): the shortest path between two oriented poses $(x,y,\theta)$ under $|\kappa|\le1/R_{min}$ is one of six words built from left arcs (L), right arcs (R), and straight segments (S): LSL, RSR, LSR, RSL, RLR, LRL.
- **Reeds–Shepp paths** (forward and reverse): extend the set to 48 word types (in the classical enumeration reducible to 46) including cusps, applicable to vehicles that can reverse (for example, parking).

They are $G^1$ (tangent-continuous) but **curvature-discontinuous** (curvature jumps between $0$ and $\pm1/R_{min}$), so they may need a clothoid-based ("continuous-curvature", CC) variant such as **CC Dubins/Reeds–Shepp** paths for accurate steering-rate-limited tracking. They are used as analytic *steering functions* in RRT*, Hybrid A*, and lattice planners, and to connect key poses (for example, docking approach).

**Key Points**

- Extremely fast (closed form, microseconds), ideal as edge generators inside sampling-based planners.
- The minimum-turning-radius guarantee holds by construction.
- Curvature discontinuities call for steering-rate-limited variants or a post-smoothing step.

### Optimization-Based Smoothing

When the input path comes from a grid or sampling planner, a general optimization smoother can trade smoothness, deviation, and clearance explicitly.

#### Weighted quadratic (least-squares) smoothing

For a discretized path $\mathbf{x}_i=[x_i,y_i]^T$, $i=0..N$ with fixed endpoints, minimize:

$$J=w_s\sum_i\|\mathbf{x}_{i+1}-2\mathbf{x}_i+\mathbf{x}_{i-1}\|^2+w_d\sum_i\|\mathbf{x}_i-\mathbf{x}_i^{ref}\|^2$$

The first term is a discrete second-difference (an approximation to curvature $\times\Delta s^2$) and the second keeps the path near the original. This is a **quadratic program** with a banded Hessian, so the solution has the closed form $(w_sK^TK+w_dI)\mathbf{X}=w_d\mathbf{X}^{ref}$ per coordinate (with $K$ the second-difference operator), solvable in $O(N)$.

#### Gradient-based smoothing with obstacle and curvature terms (Hybrid A*/CHOMP-like)

Add a curvature-violation penalty and a clearance term:

$$J=w_s\sum_i\|\Delta^2\mathbf{x}_i\|^2+w_\kappa\sum_i\max\left(0,\ \kappa_i-\kappa_{max}\right)^2+w_o\sum_i\max\left(0,\ d_{safe}-d_{obs}(\mathbf{x}_i)\right)^2+w_d\sum_i\|\mathbf{x}_i-\mathbf{x}_i^{ref}\|^2$$

with the discrete curvature $\kappa_i\approx\dfrac{\Delta\phi_i}{\|\Delta\mathbf{x}_i\|}$, where $\Delta\phi_i$ is the heading change at vertex $i$. The gradient of the obstacle term uses the distance field's gradient, $\nabla d_{obs}$ (from an ESDF/Voronoi field); minimize by gradient descent or conjugate gradient, as in the Hybrid A* path-smoothing step.

**Example** (Python: iterative gradient smoother with an obstacle term):

```python
import numpy as np

def smooth_path(path, dist_grad, dist_fn, w_s=0.25, w_d=0.1, w_o=0.3,
                d_safe=0.6, kappa_max=1.0, w_k=0.5, iters=300, step=0.5):
    """path: (N,2); dist_fn(p)->distance to nearest obstacle; dist_grad(p)->gradient (unit-ish)."""
    x = np.asarray(path, float).copy()
    ref = x.copy()
    for _ in range(iters):
        g = np.zeros_like(x)
        # Smoothness: gradient of ||x_{i+1} - 2 x_i + x_{i-1}||^2 (interior points)
        lap = x[2:] - 2*x[1:-1] + x[:-2]
        g[1:-1] += -2*w_s*lap * 2                       # own-term contribution
        g[:-2]  +=  2*w_s*lap * 1                       # neighbor contributions
        g[2:]   +=  2*w_s*lap * 1
        # Data term
        g += 2*w_d*(x - ref)
        # Clearance term
        for i in range(1, len(x)-1):
            d = dist_fn(x[i])
            if d < d_safe:
                g[i] += -2*w_o*(d_safe - d)*dist_grad(x[i])
        # Curvature-violation term (turning angle per unit length)
        for i in range(1, len(x)-1):
            a, b = x[i]-x[i-1], x[i+1]-x[i]
            la, lb = np.linalg.norm(a), np.linalg.norm(b)
            dphi = np.arccos(np.clip(a @ b / (la*lb + 1e-12), -1, 1))
            k = dphi / (0.5*(la + lb) + 1e-12)
            if k > kappa_max:
                g[i] += w_k*(k - kappa_max)*(a/(la+1e-12) - b/(lb+1e-12))   # pull vertex inward
        g[0] = g[-1] = 0.0                              # endpoints fixed
        x -= step * g
    return x
```

[Inference: the gradient expressions above are simplified for illustration; production implementations use analytic gradients of the curvature and obstacle terms, line search or L-BFGS, and re-check collision-freeness after each accepted step.]

#### B-spline trajectory optimization (control-point formulation)

Represent the path as a uniform B-spline and treat control points as decision variables:

$$\min_{\mathbf{P}}\ \ w_s\sum\|\mathbf{P}_{i+2}-2\mathbf{P}_{i+1}+\mathbf{P}_i\|^2+w_c\,J_{clear}(\mathbf{P})+w_d\sum\|\mathbf{P}_i-\mathbf{P}_i^{0}\|^2$$



$$\text{s.t. }\ \|\mathbf{P}_{i+1}-\mathbf{P}_i\|\le\tfrac{v_{max}\Delta t}{1},\ \ \|\mathbf{P}_{i+2}-2\mathbf{P}_{i+1}+\mathbf{P}_i\|\le a_{max}\Delta t^2$$

This exploits the convex-hull and derivative-control-point properties of B-splines to enforce dynamic limits by *linear (or norm) constraints on control points*, giving efficient, guaranteed-feasible local replanners (used in quadrotor and ground-robot planners such as EGO-Planner-style pipelines [Inference: architectures vary between implementations]).

#### Elastic-band-style smoothing

The **elastic band** (Quinlan–Khatib) applies an *internal contraction force* (shortens and straightens the path) and an *external repulsive force* from obstacles to each waypoint, iterating until equilibrium. It underlies TEB (which adds time and kinematic constraints).

### Moving-Average and Filtering Approaches

For fast, low-cost smoothing:

- **Moving average / Gaussian kernel** on the coordinates:



  $$\tilde{\mathbf{x}}_i=\sum_{j=-m}^{m}w_j\,\mathbf{x}_{i+j},\qquad w_j=\frac{e^{-j^2/(2\sigma^2)}}{\sum_ke^{-k^2/(2\sigma^2)}}$$
- **Savitzky–Golay filter**: fits local polynomials, preserving peaks better than plain averaging and providing smooth derivatives.
- **Chaikin's corner-cutting**: repeatedly replace each segment by two points at 1/4 and 3/4 of it; converges to a quadratic B-spline ($C^1$). Cheap and robust but the curve *shrinks* at each iteration and does not pass through the waypoints.

**Caveats.** Filters shrink curvature inward at corners (corner cutting), moving the path toward obstacles. They also alter path length and do not offer explicit feasibility guarantees, so a collision re-check and curvature check are mandatory.

### Choosing a Method

| Method | Continuity | Interpolates? | Local edits | Guarantees curvature bound | Typical use |
| --- | --- | --- | --- | --- | --- |
| Polyline (no smoothing) | $C^0$ | Yes | Yes | No | Baseline / holonomic slow robots |
| Catmull–Rom | $C^1$ | Yes | Yes (4 segments) | No | Taught routes, editing tools |
| Cubic spline | $C^2$ | Yes | No (global) | No (verify) | Smooth global route through fixed waypoints |
| Quintic Hermite | $C^2$ | Yes | Yes | Controllable | Docking, lane-change segments |
| Bézier corner blend | $G^1$/$G^2$ | Endpoints only | Yes | By construction (choose $d$) | Grid-path corner rounding |
| B-spline (LSQ) | $C^{p-1}$ | Approximate | Yes | Post-check / constrained | Smoothing noisy planner output |
| Clothoid transitions | $G^2$ | Segment ends | Yes | Yes (via $\sigma_{max}$, $\kappa_{max}$) | Car-like vehicles, high speed |
| Dubins / Reeds–Shepp | $G^1$ | Endpoints | N/A | Yes ($R_{min}$) | Planner steering functions, parking |
| Optimization smoother | Depends | No | No | With curvature term / constraints | Clutter, tight tolerance, clearance |
| Filters (Gaussian, Chaikin) | $C^1$–$C^2$ | No | Yes | No | Cheap post-processing |

**Selection guidance**

1. **Differential-drive AMR in indoor aisles at low speed:** a $C^1$/$G^1$ path suffices; Bézier corner blending or B-spline smoothing with a curvature check is usually enough.
2. **Car-like or high-speed AMR:** use clothoid transitions or curvature-constrained optimization to keep the curvature continuous and rate-limited.
3. **Taught or fixed routes:** interpolating cubic/quintic splines preserve the intended geometry (with verification against $\kappa_{max}$).
4. **Cluttered environments with tight tolerances:** optimization-based smoothing with clearance terms, or B-spline optimization with convex-hull collision guarantees.
5. **Reversing maneuvers:** Reeds–Shepp segments (with cusp handling) plus local smoothing per forward/reverse segment.

### Feasibility Verification and Post-Processing

After any smoothing step, run a checker over the sampled path:

1. **Curvature bound:** $\max|\kappa|\le\kappa_{max}$; if violated, locally increase the smoothing radius, replace the offending corner with a larger-radius arc, or enlarge the corner-cut distance.
2. **Curvature-rate bound:** $\max|\kappa'|\le\sigma_{max}$ (for steering-rate limits).
3. **Collision check:** sweep the *robot footprint* (not just the centerline) along the curve using the costmap or a signed distance field, with heading from the tangent.
4. **Deviation bound:** $\max_i\text{dist}(\mathbf{x}_i^{smooth},\ \text{original path})\le\epsilon_{dev}$ so the route stays inside the intended corridor.
5. **Length/quality metrics:** total length, mean and maximum $|\kappa|$, integral of $\kappa^2$ (bending energy), and integral of $(\kappa')^2$.
6. **Resample** to uniform arc length (e.g., 0.05 m) with computed heading and curvature attached to each pose for the tracker and the velocity profiler.

**Curvature-limited speed hand-off.** The output curvature array feeds directly into the speed limit $v_{lim}(s)=\sqrt{a_{lat,max}/|\kappa(s)|}$ used by the velocity profile generator.

### Discrete Curvature Estimation

Estimating curvature from sampled points must be robust to noise:

| Estimator | Formula | Notes |
| --- | --- | --- |
| **Menger curvature** (three points) | $\kappa_i=\dfrac{2\left|(\mathbf{x}_i-\mathbf{x}_{i-1})\times(\mathbf{x}_{i+1}-\mathbf{x}_{i})\right|}{\|\mathbf{x}_i-\mathbf{x}_{i-1}\|\,\|\mathbf{x}_{i+1}-\mathbf{x}_{i}\|\,\|\mathbf{x}_{i+1}-\mathbf{x}_{i-1}\|}$ | Exact for points on a circle; noisy for close spacing |
| **Heading difference** | $\kappa_i\approx\dfrac{\theta_{i+1}-\theta_{i}}{\Delta s}$ (wrapped angle) | Simple; sensitive to heading noise |
| **Spline derivative** | Analytic $\kappa(u)$ from the fitted spline | Smooth and accurate when the fit is good |
| **Sliding circle fit** | Least-squares circle over a window | Robust to noise; window-size dependent |

Use a spacing of at least a few times the position noise level to avoid curvature spikes, or compute analytically from the fitted curve.

### Implementation in ROS 2 / Nav2

- **Nav2 smoothers.** Nav2 includes a `nav2_smoother` server with plugins to refine the global plan before it reaches the controller, for example the **Simple Smoother** (a gradient-descent smoother balancing smoothness and fidelity), a **Savitzky–Golay smoother**, and the **Constrained Smoother** (an optimization-based smoother handling minimum radius and clearance from costmap) [Inference: plugin names and parameters follow recent Nav2 releases; verify against the installed version].
- **Planner-integrated smoothing.** The Smac Hybrid-A* and State Lattice planners produce kinematically feasible ($R_{min}$-respecting) paths by construction using Dubins/Reeds–Shepp motion primitives, optionally smoothed afterward; the NavFn and Theta* planners produce rougher paths that benefit more from an explicit smoother.
- **Controller interaction.** Smoother paths reduce oscillation for path-tracking controllers (Regulated Pure Pursuit, MPPI, and others): lower curvature noise leads to lower steering activity.

Illustrative smoother configuration:

```yaml
smoother_server:
  ros__parameters:
    smoother_plugins: ["simple_smoother", "sg_filter"]
    simple_smoother:
      plugin: "nav2_smoother::SimpleSmoother"
      tolerance: 1.0e-10
      max_its: 1000
      do_refinement: true
    sg_filter:
      plugin: "nav2_smoother::SavitzkyGolaySmoother"
      do_refinement: true
      refinement_num: 2
```

Illustrative Smac planner configuration (hybrid-A* with a smoothing pass):

```yaml
planner_server:
  ros__parameters:
    planner_plugins: ["GridBased"]
    GridBased:
      plugin: "nav2_smac_planner/SmacPlannerHybrid"
      minimum_turning_radius: 0.8
      motion_model_for_search: "DUBIN"     # or REEDS_SHEPP
      angle_quantization_bins: 72
      allow_unknown: true
      smooth_path: true
```

### Common Problems and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Curvature spikes, jerky steering | Duplicate/close waypoints; noisy curvature estimate | Deduplicate; resample uniformly; compute curvature analytically |
| Path cuts through obstacles after smoothing | Approximating smoother shrinks corners; no clearance term | Collision re-check; add clearance term; constrain deviation |
| Spline overshoots or loops between waypoints | Uniform parameterization with uneven spacing | Use chord-length or centripetal parameterization |
| Cusps or self-intersections (Catmull–Rom) | Uniform parameterization | Centripetal Catmull–Rom |
| Violates minimum turning radius | Corner cut too tight; global spline unconstrained | Larger corner-cut distance; clothoid/arc transitions; curvature-constrained optimization |
| Oscillating tracking on the smoothed path | Curvature discontinuities ($G^1$ only) | Use $G^2$ (clothoid/quintic) transitions; lower controller gains |
| Path drifts far from the original route | Smoothing weight too high or smoothing factor too large | Increase the data-term weight; bound the deviation |
| Slow computation | Global optimization on dense points | Decimate first; use banded/sparse solvers; smooth locally within a horizon |
| Heading flips at reversals | Smoothing across a cusp | Split at cusps; smooth each direction segment separately |
| End headings not matched | Natural/not-a-knot boundary conditions | Use clamped conditions with the start/goal headings |

### Validation Workflow

1. **Geometric unit tests:** confirm continuity at joints (position, tangent, curvature) to numerical tolerance; verify curvature formulas against known circles and lines.
2. **Constraint checks:** compute $\max|\kappa|$, $\max|\kappa'|$, deviation from the original path, and clearance for a battery of test paths (S-curves, U-turns, tight corridors, sharp corners, noisy grid paths).
3. **Property/regression tests:** randomize waypoints and confirm no self-intersection, monotone arc length, and bounded curvature after processing.
4. **Closed-loop tests:** run the tracker in simulation on smoothed vs. raw paths; compare cross-track error, steering-rate activity, and completion time.
5. **Timing:** measure smoothing latency on the target CPU (planning-rate budget) and check worst-case behavior for long paths.
6. **Hardware trials:** verify actual tracking and passenger/payload comfort on smoothed paths through narrow gaps and tight turns.

**Metrics:** max/mean $|\kappa|$, bending energy $\int\kappa^2ds$, max $|\kappa'|$, path length increase, maximum deviation from the input path, minimum clearance, computation time, and tracking error when followed by the controller.

**Conclusion**

Smooth path interpolation converts planner output into curves a real vehicle can drive: continuous in heading, bounded in curvature, and close to the intended route. The toolbox spans interpolating splines (cubic and quintic) for fixed routes, Bézier and B-spline blending for corner rounding and noisy grid paths, clothoid transitions for curvature-continuous and steering-rate-limited motion, Dubins/Reeds–Shepp primitives as analytic steering functions, and optimization-based smoothers that trade smoothness, deviation, and clearance explicitly. The method choice depends on platform kinematics and speed, whether the waypoints must be interpolated exactly, and how tightly the environment constrains the path. Regardless of method, robust pipelines precondition the raw path (deduplicate, resample, split at cusps), verify curvature, curvature-rate, deviation, and footprint clearance after smoothing, and pass the resulting curvature-annotated path to the velocity profiler and tracking controller.

**Related Topics**

- Clothoid and continuous-curvature path planning (CC Dubins, CC Reeds–Shepp)
- B-spline trajectory optimization and convex-hull collision constraints
- Hybrid A*, state-lattice planners, and motion primitives
- Nav2 smoother server (Simple, Savitzky–Golay, Constrained Smoother)
- Velocity and acceleration profile generation
- Trajectory tracking control and Regulated Pure Pursuit
- Elastic bands, TEB, and time-parameterized optimization
- Signed distance fields (ESDF) and gradient-based clearance
- Minimum-snap and polynomial trajectory generation
- Curvature estimation and path quality metrics
- Voronoi-based roadmaps and clearance-aware planning
- Reeds–Shepp paths for reversing and parking maneuvers
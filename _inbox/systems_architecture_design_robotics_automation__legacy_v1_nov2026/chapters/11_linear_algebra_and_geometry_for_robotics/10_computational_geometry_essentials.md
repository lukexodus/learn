## Computational Geometry Essentials


### Overview

**Computational Geometry** is the study of algorithms and data structures for solving geometric problems: representing points, segments, polygons, and polyhedra, and answering questions about their intersection, containment, proximity, and arrangement. In Robotics & Automation, these primitives underpin collision checking, motion planning, mapping, perception, path smoothing, workspace analysis, grasp planning, and CAD/CAM toolpath generation.

This reference covers the primitives and algorithms most frequently used in robotic systems, with emphasis on numerical robustness and on how each technique maps to a system-architecture concern (latency, precision, and failure modes).

**Key Points**

- Nearly all planar predicates reduce to the sign of a small determinant, most importantly the **orientation test**.
- Floating-point error can make geometric predicates inconsistent; robust systems use tolerances, exact/adaptive arithmetic, or integer coordinates.
- Algorithm choice is driven by input size $n$ and output size $h$ (output-sensitive algorithms such as Chan's or Jarvis march can beat $O(n \log n)$ when $h$ is small).
- Spatial indexing (k-d trees, BVHs, grids) converts $O(n)$ or $O(n^2)$ queries into roughly $O(\log n)$ in typical cases; worst-case behavior depends on data distribution.
- Robotics workloads are usually **dynamic** (moving obstacles, streaming sensors), so incremental and cached structures matter as much as asymptotic bounds.

### Geometric Primitives and Representations

| Primitive | Common Representation | Notes |
| --- | --- | --- |
| **Point** | $(x, y)$ or $(x, y, z)$ vector | Also used as a position vector relative to a frame. |
| **Line** | Point + direction, or implicit $ax + by + c = 0$ | Implicit form gives signed distance directly when $(a,b)$ is normalized. |
| **Segment** | Two endpoints | Parametric $P(t) = A + t(B - A)$, $t \in [0,1]$. |
| **Ray** | Origin + direction | Used in raycasting and lidar simulation. |
| **Plane** | Normal $\mathbf{n}$ and offset $d$: $\mathbf{n} \cdot \mathbf{x} = d$ | Point-normal form. |
| **Polygon** | Ordered vertex list | Convention: counter-clockwise (CCW) for outer boundary. |
| **Polyhedron / Mesh** | Vertex array + index (face) array | Triangle meshes dominate collision and rendering. |
| **Convex set** | Half-space intersection or vertex hull | Enables fast GJK/SAT queries. |
| **Axis-aligned bounding box (AABB)** | Min and max corners | Cheapest overlap test. |
| **Oriented bounding box (OBB)** | Center, axes, half-extents | Tighter fit, costlier test. |
| **Occupancy grid / Voxel grid** | Regular cell array | Common sensor-fusion output. |
| **Signed distance field (SDF)** | Scalar field storing distance to surface | Enables gradient-based planners. |

### Vector Operations: Dot and Cross Products

For vectors $\mathbf{a}, \mathbf{b} \in \mathbb{R}^n$, the **dot product** is:

$$\mathbf{a} \cdot \mathbf{b} = \sum_{i=1}^{n} a_i b_i = \|\mathbf{a}\|\|\mathbf{b}\|\cos\theta$$

It gives projection length, angle, and orthogonality tests ($\mathbf{a} \cdot \mathbf{b} = 0$ means perpendicular).

In 3D, the **cross product** is:

$$\mathbf{a} \times \mathbf{b} = (a_y b_z - a_z b_y,\; a_z b_x - a_x b_z,\; a_x b_y - a_y b_x)$$

Its magnitude equals the parallelogram area, $\|\mathbf{a} \times \mathbf{b}\| = \|\mathbf{a}\|\|\mathbf{b}\|\sin\theta$, and its direction is normal to both inputs by the right-hand rule.

In 2D, the **scalar cross product** (the $z$-component) is:

$$\mathbf{a} \times \mathbf{b} = a_x b_y - a_y b_x$$

Its sign indicates whether $\mathbf{b}$ lies counter-clockwise (positive) or clockwise (negative) of $\mathbf{a}$.

### The Orientation Predicate

Given points $A$, $B$, $C$ in the plane, the orientation is the sign of:

$$\text{orient}(A,B,C) = (B_x - A_x)(C_y - A_y) - (B_y - A_y)(C_x - A_x)$$

- Positive: $A \rightarrow B \rightarrow C$ turns **left** (CCW).
- Negative: turns **right** (CW).
- Zero: the three points are **collinear**.

Twice the signed area of triangle $ABC$ equals this value. Nearly every 2D algorithm below (segment intersection, convex hull, point-in-polygon, triangulation) is built on this predicate, so its numerical behavior determines the robustness of the entire stack.

### Segment Intersection

Two segments $AB$ and $CD$ properly intersect when $C$ and $D$ lie on opposite sides of line $AB$ and $A$ and $B$ lie on opposite sides of line $CD$. Collinear and endpoint-touching cases require explicit handling.

**Example**

```python
from typing import Tuple

Point = Tuple[float, float]


def orient(a: Point, b: Point, c: Point) -> float:
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


def sign(x: float, eps: float = 1e-12) -> int:
    return 0 if abs(x) <= eps else (1 if x > 0 else -1)


def on_segment(a: Point, b: Point, p: Point) -> bool:
    """Assumes p is collinear with a-b; checks bounding-box containment."""
    return (min(a[0], b[0]) <= p[0] <= max(a[0], b[0]) and
            min(a[1], b[1]) <= p[1] <= max(a[1], b[1]))


def segments_intersect(a: Point, b: Point, c: Point, d: Point) -> bool:
    o1 = sign(orient(a, b, c))
    o2 = sign(orient(a, b, d))
    o3 = sign(orient(c, d, a))
    o4 = sign(orient(c, d, b))

    if o1 != o2 and o3 != o4:
        return True  # proper intersection
    # Collinear / touching special cases
    if o1 == 0 and on_segment(a, b, c): return True
    if o2 == 0 and on_segment(a, b, d): return True
    if o3 == 0 and on_segment(c, d, a): return True
    if o4 == 0 and on_segment(c, d, b): return True
    return False


print(segments_intersect((0, 0), (4, 4), (0, 4), (4, 0)))   # crossing
print(segments_intersect((0, 0), (1, 1), (2, 2), (3, 3)))   # collinear, disjoint
print(segments_intersect((0, 0), (2, 2), (2, 2), (3, 0)))   # touching endpoint
```

**Output**

```text
True
False
True
```

The tolerance `eps = 1e-12` is an absolute value chosen for illustration; a robust implementation scales the tolerance to the magnitude of the coordinates [Inference].

For $n$ segments, the naive all-pairs test is $O(n^2)$. The **Bentley–Ottmann sweep line** algorithm reports all $k$ intersections in $O((n + k)\log n)$ time.

### Point-in-Polygon Tests

**Ray casting (even-odd rule).** Cast a ray from the query point and count edge crossings; an odd count means inside. Complexity is $O(n)$ per query for an $n$-vertex polygon.

**Winding number.** Sum the signed angle (or signed crossings) the polygon boundary subtends around the point; a nonzero winding number means inside. It handles self-intersecting polygons more predictably than even-odd, because the two rules classify some regions differently.

**Convex polygons.** For a CCW convex polygon, a point is inside if it lies on the left of (or on) every edge. With binary search over the fan from one vertex, the query takes $O(\log n)$.

```python
def point_in_polygon(pt, poly):
    """Even-odd ray casting. Boundary points are implementation-defined."""
    x, y = pt
    inside = False
    n = len(poly)
    for i in range(n):
        x1, y1 = poly[i]
        x2, y2 = poly[(i + 1) % n]
        if (y1 > y) != (y2 > y):
            x_cross = x1 + (y - y1) * (x2 - x1) / (y2 - y1)
            if x < x_cross:
                inside = not inside
    return inside


square = [(0, 0), (4, 0), (4, 4), (0, 4)]
print(point_in_polygon((2, 2), square))
print(point_in_polygon((5, 2), square))
```

**Output**

```text
True
False
```

### Polygon Area and Centroid

For a simple polygon with vertices $(x_i, y_i)$, $i = 0,\dots,n-1$ (indices modulo $n$), the **shoelace formula** gives the signed area:

$$A = \frac{1}{2}\sum_{i=0}^{n-1}\left(x_i y_{i+1} - x_{i+1} y_i\right)$$

$A > 0$ for CCW ordering and $A < 0$ for CW. The centroid is:

$$C_x = \frac{1}{6A}\sum_{i=0}^{n-1}(x_i + x_{i+1})(x_i y_{i+1} - x_{i+1} y_i)$$



$$C_y = \frac{1}{6A}\sum_{i=0}^{n-1}(y_i + y_{i+1})(x_i y_{i+1} - x_{i+1} y_i)$$

Applications include footprint area estimation, zone coverage planning, and computing the support polygon center for legged-robot stability.

### Convex Hull

The **convex hull** of a point set is the smallest convex polygon (or polyhedron) containing all points. It is used to bound obstacles, to compute support polygons, and as a preprocessing step for collision queries.

| Algorithm | Dimension | Time Complexity | Notes |
| --- | --- | --- | --- |
| **Graham scan** | 2D | $O(n \log n)$ | Sort by angle, stack-based. |
| **Andrew's monotone chain** | 2D | $O(n \log n)$ | Sort by $x$; robust and simple. |
| **Jarvis march (gift wrapping)** | 2D | $O(nh)$ | Output-sensitive; good when hull is small. |
| **Chan's algorithm** | 2D | $O(n \log h)$ | Output-sensitive, optimal. |
| **QuickHull** | 2D/3D+ | Average $O(n \log n)$, worst $O(n^2)$ | Practical; used in Qhull. |

**Example**

```python
def convex_hull(points):
    """Andrew's monotone chain. Returns hull vertices in CCW order."""
    pts = sorted(set(points))
    if len(pts) <= 2:
        return pts

    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])

    lower = []
    for p in pts:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], p) <= 0:
            lower.pop()
        lower.append(p)

    upper = []
    for p in reversed(pts):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], p) <= 0:
            upper.pop()
        upper.append(p)

    return lower[:-1] + upper[:-1]


pts = [(0, 0), (2, 0), (1, 1), (2, 2), (0, 2), (1, 3), (1, 0.5)]
print(convex_hull(pts))
```

**Output**

```text
[(0, 0), (2, 0), (2, 2), (1, 3), (0, 2)]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 340" width="520" height="340" font-family="sans-serif" font-size="13">
<title>Convex Hull of a Point Set (svg_diagram)</title>
<text x="260" y="24" text-anchor="middle" font-size="16" font-weight="bold">Convex Hull of a Point Set (svg_diagram)</text>
<polygon points="100,280 300,280 300,120 200,60 100,120" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<circle cx="100" cy="280" r="5" fill="#dc2626" />
<circle cx="300" cy="280" r="5" fill="#dc2626" />
<circle cx="300" cy="120" r="5" fill="#dc2626" />
<circle cx="200" cy="60" r="5" fill="#dc2626" />
<circle cx="100" cy="120" r="5" fill="#dc2626" />
<circle cx="200" cy="200" r="5" fill="#334155" />
<circle cx="200" cy="230" r="5" fill="#334155" />
<circle cx="160" cy="160" r="5" fill="#334155" />

<text x="330" y="150" fill="`#dc2626`">Hull vertices (red)</text>

<text x="330" y="175" fill="`#334155`">Interior points (dark)</text>

<text x="330" y="200" fill="`#1d4ed8`">Hull boundary (blue)</text>

</svg>

### Distance Queries

**Point to line.** For line through $A$ with unit direction $\hat{\mathbf{d}}$, the distance from $P$ is:

$$d = \|(P - A) \times \hat{\mathbf{d}}\|$$

**Point to segment.** Project $P$ onto the segment's line, clamp the parameter $t$ to $[0,1]$, and measure the distance to the clamped point:

$$t = \text{clamp}\!\left(\frac{(P-A)\cdot(B-A)}{\|B-A\|^2},\, 0,\, 1\right), \quad d = \|P - (A + t(B-A))\|$$

**Point to plane.** With unit normal $\hat{\mathbf{n}}$ and plane equation $\hat{\mathbf{n}}\cdot\mathbf{x} = d_0$, the signed distance is $\hat{\mathbf{n}}\cdot P - d_0$.

**Closest pair of points.** Divide and conquer solves it in $O(n \log n)$.

**Nearest neighbor.** k-d trees, ball trees, or grids answer queries in approximately $O(\log n)$ for low dimensions. Performance degrades as dimension grows (the "curse of dimensionality"), which matters for configuration-space planning in high-DOF robots.

### Collision Detection Fundamentals

Collision checking is typically structured in two phases:

1. **Broad phase.** Cheaply eliminate pairs that cannot collide, using AABBs, spatial hashing, uniform grids, sweep-and-prune, or bounding volume hierarchies (BVH).
2. **Narrow phase.** Exact or fine-grained tests on surviving candidate pairs.

```mermaid
flowchart LR
    A[Scene: N objects] --> B[Broad Phase<br/>AABB / BVH / Spatial Hash]
    B -->|candidate pairs| C[Narrow Phase<br/>SAT / GJK / Mesh-Mesh]
    C -->|contact info| D[Result: collision flag,<br/>penetration depth, distance]
    B -->|culled pairs| E[No collision]
    D --> F[Planner / Controller / Safety Monitor]
```

**Bounding volumes**

| Volume | Overlap Test Cost | Tightness | Typical Use |
| --- | --- | --- | --- |
| **Sphere** | Very low | Low | Coarse robot-link approximation |
| **AABB** | Very low | Low to moderate | Broad phase |
| **OBB** | Moderate | Moderate to high | Link/obstacle hierarchies |
| **Capsule** | Low | Moderate | Robot links, human limbs |
| **k-DOP** | Moderate | High | BVH nodes |
| **Convex hull** | Higher | High | Narrow phase with GJK |

**AABB overlap test.** Two AABBs overlap if and only if their intervals overlap on every axis:

$$\forall i:\; \min_i^{A} \le \max_i^{B} \;\wedge\; \min_i^{B} \le \max_i^{A}$$

**Separating Axis Theorem (SAT).** Two convex shapes are disjoint if and only if there exists an axis on which their projections do not overlap. For convex polygons, candidate axes are the edge normals; for 3D convex polyhedra, the face normals of both shapes plus the cross products of edge pairs.

**GJK (Gilbert–Johnson–Keerthi).** An iterative algorithm that determines whether two convex sets intersect (and computes the distance when they do not) using only a **support function** $s_A(\mathbf{d}) = \arg\max_{\mathbf{x}\in A}\mathbf{x}\cdot\mathbf{d}$. It operates on the **Minkowski difference** $A \ominus B = \{a - b : a \in A, b \in B\}$: the shapes intersect if and only if the origin lies inside $A \ominus B$. **EPA (Expanding Polytope Algorithm)** extends GJK to compute penetration depth and direction.

**Example: 2D SAT for convex polygons**

```python
import math


def edge_normals(poly):
    normals = []
    n = len(poly)
    for i in range(n):
        x1, y1 = poly[i]
        x2, y2 = poly[(i + 1) % n]
        ex, ey = x2 - x1, y2 - y1
        length = math.hypot(ex, ey)
        normals.append((-ey / length, ex / length))
    return normals


def project(poly, axis):
    dots = [p[0] * axis[0] + p[1] * axis[1] for p in poly]
    return min(dots), max(dots)


def sat_collide(poly_a, poly_b):
    for axis in edge_normals(poly_a) + edge_normals(poly_b):
        min_a, max_a = project(poly_a, axis)
        min_b, max_b = project(poly_b, axis)
        if max_a < min_b or max_b < min_a:
            return False  # found a separating axis
    return True


box1 = [(0, 0), (2, 0), (2, 2), (0, 2)]
box2 = [(1, 1), (3, 1), (3, 3), (1, 3)]
box3 = [(5, 5), (6, 5), (6, 6), (5, 6)]
print(sat_collide(box1, box2))
print(sat_collide(box1, box3))
```

**Output**

```text
True
False
```

The example requires both polygons to be convex and non-degenerate (no zero-length edges).

### Bounding Volume Hierarchies and Spatial Indexing

| Structure | Partitioning | Build Cost | Typical Query | Best For |
| --- | --- | --- | --- | --- |
| **Uniform grid / spatial hash** | Fixed cells | $O(n)$ | $O(1)$ average per cell | Evenly distributed, dynamic objects |
| **Quadtree / Octree** | Recursive space subdivision | $O(n \log n)$ | About $O(\log n)$ | Occupancy maps, LiDAR clouds (OctoMap-style) |
| **k-d tree** | Recursive axis-aligned median splits | $O(n \log n)$ | About $O(\log n)$ nearest neighbor (low dimension) | Static point clouds, ICP correspondence search |
| **BVH (AABB tree)** | Recursive object grouping | $O(n \log n)$ | About $O(\log n)$ | Mesh collision, raycasting |
| **R-tree** | Balanced tree of bounding rectangles | $O(n \log n)$ | About $O(\log n)$ | Geospatial and map queries |

Query costs are typical-case figures; worst-case behavior depends on data distribution and tree quality [Unverified for any specific dataset].

For **dynamic scenes**, BVHs are refit (bounding volumes updated bottom-up) each frame for deforming objects and rebuilt when quality degrades. This tradeoff is a core architectural decision for real-time collision services.

### Triangulation, Voronoi Diagrams, and Delaunay Triangulation

**Polygon triangulation.** Any simple polygon with $n$ vertices can be triangulated into $n - 2$ triangles. Ear clipping runs in $O(n^2)$ in its simple form; Chazelle proved a linear-time algorithm exists, though it is rarely used in practice because of its complexity.

**Delaunay triangulation.** For a point set, the Delaunay triangulation maximizes the minimum angle among all triangulations and satisfies the **empty circumcircle property**: no point lies strictly inside the circumcircle of any triangle. Standard algorithms (incremental, divide and conquer, Fortune's sweep) run in $O(n \log n)$.

**Voronoi diagram.** The Voronoi diagram partitions the plane into cells, where each cell contains all locations closer to one site than to any other. It is the **dual graph** of the Delaunay triangulation.

**Robotics uses**

- **Generalized Voronoi diagrams (GVD)** of the free space yield roadmaps that maximize clearance from obstacles.
- **Delaunay-based meshing** builds navigation meshes and terrain models from sparse elevation samples.
- **Coverage and sensor placement** use Voronoi cells to assign regions to robots (Lloyd's algorithm for centroidal Voronoi tessellations).

### Minkowski Sums and Configuration-Space Obstacles

For a translating rigid robot $R$ and obstacle $O$, the **configuration-space obstacle** is:

$$C_{\text{obs}} = O \oplus (-R) = \{\, o - r : o \in O,\, r \in R \,\}$$

where $\oplus$ is the Minkowski sum and $R$ is defined relative to its reference point. This converts the problem of moving a shape among obstacles into moving a **point** among inflated obstacles. For convex polygons with $m$ and $n$ vertices, the Minkowski sum is convex with at most $m + n$ vertices and can be computed in $O(m + n)$ time by merging edge sequences sorted by angle. For nonconvex shapes, decomposition into convex parts is typically used first. Rotation adds a dimension to the configuration space (for a planar rigid robot, $SE(2)$), and exact C-space construction becomes considerably more expensive.

### Transformations and Homogeneous Coordinates

Robotic geometry is expressed across multiple coordinate frames. A rigid transformation in 3D uses a rotation matrix $R \in SO(3)$ and translation $\mathbf{t} \in \mathbb{R}^3$. In homogeneous coordinates:

$$T = \begin{bmatrix} R & \mathbf{t} \\ \mathbf{0}^\top & 1 \end{bmatrix}, \qquad \begin{bmatrix}\mathbf{p}' \\ 1\end{bmatrix} = T\begin{bmatrix}\mathbf{p} \\ 1\end{bmatrix}$$

Transforms compose by matrix multiplication, and the inverse is:

$$T^{-1} = \begin{bmatrix} R^\top & -R^\top\mathbf{t} \\ \mathbf{0}^\top & 1 \end{bmatrix}$$

A rotation matrix satisfies $R^\top R = I$ and $\det R = 1$. Numerical drift in long compositions can violate orthonormality; re-orthonormalize periodically (for example via SVD or quaternion normalization).

**Example**

```python
import numpy as np


def make_T(yaw: float, t: np.ndarray) -> np.ndarray:
    c, s = np.cos(yaw), np.sin(yaw)
    T = np.eye(4)
    T[:3, :3] = np.array([[c, -s, 0],
                          [s,  c, 0],
                          [0,  0, 1]])
    T[:3, 3] = t
    return T


def invert_T(T: np.ndarray) -> np.ndarray:
    R, t = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T
    Ti[:3, 3] = -R.T @ t
    return Ti


T_world_base = make_T(np.pi / 2, np.array([1.0, 2.0, 0.0]))
p_base = np.array([1.0, 0.0, 0.0, 1.0])
p_world = T_world_base @ p_base
p_back = invert_T(T_world_base) @ p_world

print(np.round(p_world, 6))
print(np.round(p_back, 6))
```

**Output**

```text
[1. 3. 0. 1.]
[1. 0. 0. 1.]
```

### Raycasting and Ray-Primitive Intersections

Raycasting simulates range sensors (LiDAR, depth cameras), tests line-of-sight, and picks objects. A ray is $\mathbf{r}(t) = \mathbf{o} + t\,\mathbf{d}$, $t \ge 0$.

**Ray–plane.** With plane $\mathbf{n}\cdot\mathbf{x} = d_0$:

$$t = \frac{d_0 - \mathbf{n}\cdot\mathbf{o}}{\mathbf{n}\cdot\mathbf{d}}$$

valid when $\mathbf{n}\cdot\mathbf{d} \ne 0$ (ray not parallel to the plane) and $t \ge 0$.

**Ray–sphere.** Substituting the ray into $\|\mathbf{x} - \mathbf{c}\|^2 = r^2$ gives a quadratic in $t$ with discriminant $\Delta = b^2 - 4ac$; $\Delta < 0$ means a miss.

**Ray–triangle.** The **Möller–Trumbore** algorithm computes the intersection using barycentric coordinates without precomputing the plane equation, and is standard for mesh raycasting.

**Ray–AABB (slab method).** Intersect the ray with each pair of axis-aligned slabs and take the overlap of the resulting $t$-intervals; commonly used to traverse BVHs.

### Numerical Robustness

Geometric algorithms are notoriously sensitive to floating-point error, because a wrong predicate result can create topologically inconsistent output (for example, a hull that is not convex, or a triangulation with overlapping triangles).

| Technique | Description | Trade-off |
| --- | --- | --- |
| **Epsilon tolerances** | Treat values within $\varepsilon$ of zero as zero. | Simple, but inconsistent across scale; can break transitivity. |
| **Relative tolerances** | Scale $\varepsilon$ by input magnitude. | Better across scales; still heuristic. |
| **Adaptive exact predicates** | Use error bounds; fall back to exact arithmetic only when needed (Shewchuk's predicates). | Robust with modest average cost. |
| **Integer / fixed-point coordinates** | Snap inputs to a grid so predicates are exact within range. | Requires bounded range and quantization. |
| **Rational arithmetic (CGAL exact kernels)** | Exact arithmetic on rationals. | Correct but slower. |
| **Symbolic perturbation** | Break degeneracies consistently. | Adds implementation complexity. |

**Common degeneracies to test for:** collinear points, duplicate points, zero-length segments, coincident edges, and near-parallel rays and planes.

**Robotics-specific guidance**

- Define a **safety margin** (inflation radius) instead of relying on zero-distance collision boundaries; this absorbs sensor noise and localization error.
- Use consistent units and frames; mixing meters and millimeters is a frequent source of tolerance bugs.
- Prefer single-precision only where profiling and error analysis justify it; verify behavior on the target hardware [Inference].

### Robotics and Automation Applications

| Application | Geometric Tools Used |
| --- | --- |
| **Collision-free motion planning (RRT, PRM)** | Collision detection (BVH, GJK), nearest neighbor (k-d tree), Minkowski sums |
| **Mobile-robot navigation** | Occupancy grids, inflation, visibility graphs, Voronoi roadmaps |
| **SLAM and point-cloud registration** | k-d tree correspondence, plane and line fitting, transformations |
| **Grasp planning** | Convex hulls, friction cones, contact-point geometry |
| **Legged and humanoid stability** | Support polygon (convex hull of contacts), centroid, point-in-polygon |
| **Coverage path planning** | Polygon decomposition (boustrophedon, trapezoidal), offsetting |
| **Sensor simulation** | Raycasting, mesh intersection |
| **CNC and additive manufacturing** | Polygon offsetting, slicing, toolpath generation |
| **Human-robot safety** | Distance queries, capsule approximations, speed-and-separation monitoring |
| **Multi-robot coverage** | Voronoi partitions, Lloyd relaxation |

### Libraries and Tooling

| Library | Language | Focus |
| --- | --- | --- |
| **CGAL** | C++ | Comprehensive, exact-arithmetic computational geometry |
| **FCL (Flexible Collision Library)** | C++ | Collision and distance queries |
| **Bullet / Coal (successor lineage of HPP-FCL)** | C++ | Collision and physics |
| **Eigen** | C++ | Linear algebra and geometry (transforms, quaternions) |
| **Shapely / GEOS** | Python / C++ | 2D polygon operations |
| **SciPy `scipy.spatial`** | Python | Convex hull (Qhull), Delaunay, Voronoi, k-d tree |
| **Open3D / PCL** | Python, C++ | Point clouds and meshes |
| **trimesh** | Python | Mesh loading, ray queries, proximity |
| **Qhull** | C | Convex hull, Delaunay, Voronoi in $n$ dimensions |

Library capabilities and maintenance status change over time and should be verified against current documentation [Unverified].

### Architectural Considerations

- **Geometry as a service.** Encapsulate collision and distance queries behind a stable interface so planners, safety monitors, and simulators share one implementation and one set of tolerances.
- **Frame management.** Centralize transform lookup and time-stamped frame trees to avoid inconsistent coordinate conventions.
- **Determinism.** For safety-relevant checks, prefer deterministic algorithms and fixed iteration limits; document behavior under degenerate input.
- **Latency budgets.** Planning loops may issue thousands of collision queries per second; profile the broad phase first, as it typically dominates query volume [Inference].
- **Caching and incrementality.** Reuse BVHs for static geometry, and refit rather than rebuild for moving parts.
- **Conservative approximation.** Use bounding volumes that over-approximate the true shape, so the system errs toward reporting a collision rather than missing one.
- **Validation.** Build a regression suite of degenerate and adversarial cases (collinear points, tiny features, huge coordinate ranges).

### Common Pitfalls

- Using an unscaled absolute epsilon with inputs of widely varying magnitude.
- Assuming a polygon's vertex order (CW vs. CCW) without checking the sign of the shoelace area.
- Applying SAT or GJK to nonconvex shapes without decomposing them into convex parts.
- Forgetting that ray-segment "touching" cases require explicit inclusion or exclusion rules.
- Rebuilding spatial indexes every frame when refitting would suffice.
- Compounding rotation matrices without re-orthonormalization.
- Treating a k-d tree as efficient in high-dimensional configuration spaces.

**Conclusion**

Computational geometry supplies the mathematical and algorithmic base for robotic perception, planning, and safety. A small set of ideas carries most of the load: the orientation predicate, convex hulls, distance queries, two-phase collision detection, spatial indexing, and rigid transformations. Robust systems pair these algorithms with careful numerical practice (scaled tolerances or exact predicates), conservative geometric approximations, and well-defined service boundaries so that geometry logic is consistent across planning, control, and safety layers.

**Related Topics**

- Rigid Body Transformations and the Special Euclidean Group $SE(3)$
- Quaternions and Rotation Representations
- Configuration Space and Motion Planning Algorithms
- Sampling-Based Planners (RRT, PRM) and Collision Checking
- Signed Distance Fields and Occupancy Mapping
- Point Cloud Registration (ICP) and Nearest-Neighbor Search
- Visibility Graphs and Voronoi Roadmaps
- Polygon Offsetting and Coverage Path Planning
- Convex Optimization for Trajectory Planning with Geometric Constraints
- Numerical Robustness and Exact Geometric Computation
## Collision Checking and Geometry Representations


Collision checking answers a single question for a planner, controller or safety monitor: given a robot configuration and a model of the world, do any two geometries that should not touch overlap, or come closer than an allowed margin? Almost every planning, navigation and manipulation component calls this query thousands to millions of times per plan, so the choice of geometry representation, broad-phase structure and narrow-phase algorithm largely determines both correctness and speed. This reference covers geometry representations, the collision pipeline, algorithms (GJK, EPA, SAT), distance and penetration queries, continuous collision detection, environment representations (point clouds, voxels, octrees, SDFs), library choices (FCL, Bullet, Coal, libccd, Eigen/CGAL-style tooling), configuration, and engineering practices.

**Key Points**

- A collision query is usually a two-phase pipeline: a **broad phase** prunes object pairs using bounding volumes, and a **narrow phase** runs exact or near-exact tests on the surviving pairs.
- Geometry choice is a trade-off between fidelity and speed. Primitives and convex decompositions are fast, while raw non-convex meshes are slow and can be unreliable.
- Separate **collision geometry** from **visual geometry**. Collision models should be simplified, convex or primitive wherever possible.
- **Discrete** checks test sampled configurations only and can miss thin obstacles between samples. **Continuous** checks test swept volumes or motions and are more expensive.
- Distance queries (signed distance, nearest points) enable optimization-based planners and safety margins, but cost more than boolean overlap tests.
- Library APIs, default parameters and performance characteristics change between versions. Verify against the version you pin.

---

### Problem Formulation

Let a robot with configuration $q \in \mathcal{C}$ have links $L_1,\dots,L_m$, each with a collision geometry $G_i$ placed in the world by forward kinematics $T_i(q) \in SE(3)$. The environment contains geometries $E_1,\dots,E_k$ with fixed or updating poses. A configuration is collision-free if

$$\forall (i,j) \in \mathcal{P}_{check}: \ T_i(q)\,G_i \ \cap\ E_j = \emptyset$$

where $\mathcal{P}_{check}$ is the set of pairs that are checked, which excludes pairs disabled by an **allowed collision matrix** (for example adjacent links that always touch at a joint).

The **signed distance** between two shapes $A$ and $B$ is

$$sd(A,B) = \begin{cases} \min_{a\in A,\,b\in B} \lVert a-b \rVert & A\cap B=\emptyset \\ -\,\text{penetration depth} & A\cap B \neq \emptyset \end{cases}$$

Here, penetration depth is the minimum translation distance that separates the shapes. A safety margin $d_{safe}$ turns the boolean test into

$$sd(A,B) \ge d_{safe}$$

For motion between two configurations $q_0$ and $q_1$ with a straight-line interpolation $q(s) = (1-s)\,q_0 + s\,q_1$, the motion is valid only if every $s \in [0,1]$ is valid. Discrete checking samples $s$, and continuous checking reasons about the entire interval.

---

### Geometry Representations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Geometry Representation Spectrum (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Geometry Representation Spectrum (svg_diagram)</text>
<line x1="40" y1="52" x2="740" y2="52" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="40" y="44" fill="#111111">Fast, coarse</text>
<text x="740" y="44" text-anchor="end" fill="#111111">Accurate, expensive</text>
<rect x="30" y="70" width="130" height="120" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="95" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Primitives</text>
<text x="95" y="114" text-anchor="middle" fill="#111111">Sphere</text>
<text x="95" y="132" text-anchor="middle" fill="#111111">Box</text>
<text x="95" y="150" text-anchor="middle" fill="#111111">Capsule</text>
<text x="95" y="168" text-anchor="middle" fill="#111111">Cylinder, Cone</text>
<rect x="175" y="70" width="130" height="120" rx="8" fill="#e6f4ea" stroke="#2e8b57" />
<text x="240" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Convex Hull</text>
<text x="240" y="114" text-anchor="middle" fill="#111111">Single convex mesh</text>
<text x="240" y="132" text-anchor="middle" fill="#111111">Support function</text>
<text x="240" y="150" text-anchor="middle" fill="#111111">GJK compatible</text>
<rect x="320" y="70" width="130" height="120" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="385" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Convex Decomp.</text>
<text x="385" y="114" text-anchor="middle" fill="#111111">Set of convex parts</text>
<text x="385" y="132" text-anchor="middle" fill="#111111">V-HACD, CoACD</text>
<text x="385" y="150" text-anchor="middle" fill="#111111">Approximates concave</text>
<rect x="465" y="70" width="130" height="120" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="530" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Triangle Mesh</text>
<text x="530" y="114" text-anchor="middle" fill="#111111">BVH (AABB, OBB)</text>
<text x="530" y="132" text-anchor="middle" fill="#111111">Exact surface</text>
<text x="530" y="150" text-anchor="middle" fill="#111111">Needs watertight care</text>
<rect x="610" y="70" width="140" height="120" rx="8" fill="#fde8e8" stroke="#c94a4a" />
<text x="680" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Sensor Data</text>
<text x="680" y="114" text-anchor="middle" fill="#111111">Point cloud</text>
<text x="680" y="132" text-anchor="middle" fill="#111111">Voxel / Octree</text>
<text x="680" y="150" text-anchor="middle" fill="#111111">Depth image, SDF</text>
<rect x="30" y="215" width="720" height="120" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="390" y="238" text-anchor="middle" font-weight="bold" fill="#111111">Typical Role</text>
<text x="390" y="262" text-anchor="middle" fill="#111111">Robot links: primitives, convex hulls and decompositions</text>
<text x="390" y="284" text-anchor="middle" fill="#111111">Known static workcell: simplified meshes with BVHs</text>
<text x="390" y="306" text-anchor="middle" fill="#111111">Unknown, sensed world: octrees, voxel grids, SDFs, point clouds</text>
</svg>

#### Analytic Primitives

| Primitive | Parameters | Notes |
| --- | --- | --- |
| Sphere | radius | Cheapest overlap test, a distance between centers compared to a radius sum |
| Box | half extents | Axis-aligned or oriented, common for tables, fixtures, bins |
| Capsule | radius, length | A segment swept by a sphere, a standard model for robot links |
| Cylinder | radius, length | Used for tools and pipes |
| Cone | radius, length | Less common, supported by most libraries |
| Plane / Half-space | normal, offset | Unbounded floors and walls, supported by some libraries |
| Ellipsoid | three radii | Supported in some libraries, usually handled through the convex machinery |

Primitives have closed-form or highly optimized tests, and they have analytic support functions that GJK can use. They are the preferred representation wherever the shape is roughly captured.

#### Convex Shapes

A set $K$ is convex if for any $a,b\in K$ the segment between them lies in $K$. Convex shapes are defined by a **support function**

$$h_K(d) = \max_{x\in K}\ d^\top x$$

which returns the extreme point of the shape in direction $d$. Algorithms like GJK only need this function, which is why they work uniformly across spheres, boxes, capsules, convex hulls and even implicit shapes.

#### Convex Decomposition

A non-convex mesh can be approximated by a union of convex parts. Commonly used tools include V-HACD and CoACD. Considerations:

- More parts give a tighter fit but more pairwise tests.
- Decompositions are approximate, so they can be slightly larger or smaller than the original mesh depending on the tool and parameters.
- A convex decomposition is usually produced offline and stored as part of the robot description, not computed at runtime.

#### Triangle Meshes and Bounding Volume Hierarchies

A triangle mesh stores vertices and triangle indices. For collision, it is wrapped in a **bounding volume hierarchy (BVH)** so most triangles are rejected early.

| Bounding volume | Test cost | Tightness | Notes |
| --- | --- | --- | --- |
| Sphere | very low | loose | Cheap but wasteful on elongated shapes |
| AABB | very low | moderate | Fast to update, poor fit for rotated objects |
| OBB | moderate | tight | Better fit, costlier overlap test (SAT-based) |
| k-DOP | moderate | tight | Direction-set tradeoffs |
| RSS / OBBRSS | moderate | tight | Used for distance queries in FCL |

Non-convex meshes are the slowest and often the least robust representation. Some libraries require watertight, consistently oriented meshes for correct inside/outside or penetration results, and a triangle soup gives only surface contact information.

#### Environment Representations from Sensors

| Representation | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Point cloud | Raw 3D samples | Simple, direct from sensors | No volume, thin-gap leakage, large |
| Voxel grid | Uniform occupancy cells | Constant-time lookup, simple | Memory grows as $O(n^3)$ with resolution |
| Octree (OctoMap) | Hierarchical occupancy with probabilistic updates | Memory-efficient, handles unknown space | Resolution limited by leaf size, tree traversal overhead |
| Voxel hashing | Sparse blocks in a hash table | Scales to large scenes | More complex implementation |
| Depth image | Per-pixel range from the sensor viewpoint | Very fast for GPU checking | View-dependent, occlusion holes |
| Signed distance field (SDF) | Grid or hash of signed distances | Gives distance and gradient directly | Updating from sensors is costly, memory heavy |
| ESDF | Euclidean SDF in free space, from an occupancy map | Planner-friendly gradients | Needs incremental update algorithms |

An occupancy cell with log-odds update uses

$$L(n \mid z_{1:t}) = L(n \mid z_{1:t-1}) + L(n \mid z_t)$$

where $L(p)=\log\frac{p}{1-p}$. Cells are classified as occupied, free or unknown using thresholds, and treating **unknown** cells as obstacles or as free is a safety-relevant policy decision.

---

### Collision Detection Pipeline

```mermaid
flowchart TD
    A[Joint configuration q] --> B[Forward kinematics: link poses]
    B --> C[Update collision object transforms]
    C --> D[Broad phase: AABB overlap pruning]
    D --> E{Candidate pairs}
    E --> F[Filter by Allowed Collision Matrix]
    F --> G[Narrow phase: exact test per pair]
    G --> H{Query type}
    H -->|Boolean| I[In collision? yes / no]
    H -->|Distance| J[Signed distance + nearest points]
    H -->|Contact| K[Contacts: point, normal, depth]
    H -->|Continuous| L[Time of impact in 0..1]
```

#### Broad Phase

The broad phase reduces $O(N^2)$ pair tests. Common structures:

| Method | Idea | Typical fit |
| --- | --- | --- |
| Sweep and prune | Sort AABB intervals along axes, keep overlaps | Many objects with temporal coherence |
| Dynamic AABB tree | Hierarchical tree updated incrementally | General-purpose, handles moving objects |
| Spatial hashing / uniform grid | Hash AABBs into cells | Uniformly sized objects |
| Interval tree | Interval overlap queries along an axis | Used in FCL's `SaP`-style managers |

FCL exposes several broadphase managers (for example `DynamicAABBTreeCollisionManager`, `NaiveCollisionManager`, `SSaPCollisionManager`, `IntervalTreeCollisionManager`, `SpatialHashingCollisionManager`), and the best choice depends on the number and distribution of objects.

#### Narrow Phase Algorithms

| Algorithm | Purpose | Requirements |
| --- | --- | --- |
| **GJK** (Gilbert–Johnson–Keerthi) | Distance or overlap between two convex shapes | Support function per shape |
| **EPA** (Expanding Polytope Algorithm) | Penetration depth and direction after GJK reports overlap | Initial simplex enclosing the origin |
| **SAT** (Separating Axis Theorem) | Overlap test between convex polytopes, OBBs | Candidate axes from faces and edge pairs |
| **MPR / XenoCollide** | Overlap and penetration with a simpler implementation | Support function and an interior point |
| Triangle–triangle tests | Exact mesh–mesh intersection | Used at BVH leaves |
| BVH traversal | Simultaneous descent of two hierarchies | Bounding-volume overlap test |

##### GJK

GJK works on the **Minkowski difference**

$$A \ominus B = \{\, a-b \ :\ a\in A,\ b\in B \,\}$$

Shapes $A$ and $B$ overlap if and only if the origin lies inside $A\ominus B$. The support function of the difference is

$$h_{A\ominus B}(d) = h_A(d) - h_B(-d)$$

GJK iteratively builds a simplex (point, segment, triangle, tetrahedron) inside $A\ominus B$, moving it toward the origin. It terminates when the origin is enclosed (overlap) or when no progress is possible (the closest distance is the norm of the closest point on the simplex).

**Example**

A compact, illustrative sketch of the loop in Python with NumPy. It omits degeneracy handling, tolerance management, and nearest-simplex routines that a production implementation needs:

```python
import numpy as np

def support_sphere(center, radius):
    def h(d):
        n = np.linalg.norm(d)
        return center + (radius * d / n if n > 0 else 0.0)
    return h

def support_box(center, half):
    def h(d):
        return center + np.sign(d) * half   # sign(0) = 0 is fine for a sketch
    return h

def minkowski_support(hA, hB, d):
    return hA(d) - hB(-d)

def gjk_overlap(hA, hB, max_iter=64):
    d = np.array([1.0, 0.0, 0.0])
    simplex = [minkowski_support(hA, hB, d)]
    d = -simplex[0]
    for _ in range(max_iter):
        if np.linalg.norm(d) < 1e-12:
            return True                      # origin on the simplex: contact
        p = minkowski_support(hA, hB, d)
        if np.dot(p, d) < 0:
            return False                     # support point did not pass the origin
        simplex.append(p)
        contains, simplex, d = do_simplex(simplex)   # reduce simplex, update direction
        if contains:
            return True
    return False                             # iteration cap: inconclusive, treat per policy
```

`do_simplex` is the simplex-reduction step (line, triangle and tetrahedron cases) and is intentionally left out of this sketch.

**Output**

For two unit spheres whose centers are 1.5 apart, the function reports overlap, and for centers 2.5 apart it reports no overlap (the result follows directly from the sphere support functions).

##### EPA

If GJK reports overlap, EPA grows a polytope inside $A\ominus B$ until it finds the face closest to the origin. The distance to that face is the penetration depth and its normal gives the direction. EPA can be numerically fragile for nearly degenerate configurations, so libraries use tolerances and iteration limits.

##### SAT for Convex Polytopes

Two convex polytopes are disjoint if and only if some axis separates their projections. For polyhedra, candidate axes are the face normals of both shapes plus the cross products of every edge pair, giving up to $F_A + F_B + E_A E_B$ axes. A separating axis proves no collision, and no separating axis proves overlap.

#### Query Types

| Query | Returns | Typical use |
| --- | --- | --- |
| Boolean collision | yes / no | Fast validity check inside sampling-based planners |
| Contact | points, normals, depths | Resolving penetration, simulation, grasp analysis |
| Distance | minimum distance, nearest points | Margins, optimization costs, clearance maximization |
| Signed distance | distance or negative depth | Gradient-based trajectory optimization |
| Continuous | time of impact (TOI) | Swept motion validation between configurations |
| Ray / raycast | first hit along a ray | Sensors, visibility, picking |

---

### Discrete vs Continuous Collision Checking

Discrete checking samples configurations along a motion at some resolution $\delta$. If an obstacle is thinner than the distance the robot travels between samples, the sample set can step over it and miss the collision (tunnelling).

A conservative sampling bound for a robot link at radius $r_{max}$ from its joint axis with joint limits on speed gives a displacement bound per step

$$\Delta x \le \sum_{j} r_j\, \lvert \Delta q_j \rvert$$

where $r_j$ is the maximum distance from joint $j$'s axis to any point on the downstream links. Choosing $\delta$ so that $\Delta x$ is smaller than the smallest obstacle thickness or the safety margin gives an informal guarantee for straight-line joint interpolation.

Continuous collision detection (CCD) instead tests the swept volume or solves for a time of impact. Typical approaches:

| Approach | Description | Trade-off |
| --- | --- | --- |
| Dense discrete sampling | Many closely spaced discrete checks | Simple, cost scales with resolution |
| Adaptive subdivision | Subdivide the interval until a distance bound proves safety | Efficient where margins are large |
| Conservative advancement | Advance time by distance divided by a motion bound | Provably safe steps, requires velocity bounds |
| Swept volume | Union of shapes along the motion | Memory heavy, complex for articulated robots |
| Linearized or screw-motion CCD | Assume rigid-body screw motion between poses | Exact for that motion model, approximation for joint-space interpolation |

Conservative advancement advances by

$$\Delta t = \frac{d(t)}{v_{max}}$$

where $d(t)$ is the current separation distance and $v_{max}$ bounds the relative approach speed of any two points of the shapes. The step is safe because no points can close more than $d(t)$ in that time.

---

### Libraries and Frameworks

| Library | Language | Highlights |
| --- | --- | --- |
| **FCL** (Flexible Collision Library) | C++ | Primitives, meshes, octomap, broadphase managers, distance and continuous queries, default in MoveIt |
| **Coal** (successor/fork lineage of HPP-FCL) | C++ / Python | FCL-derived, faster GJK variants, used in Pinocchio-based robotics stacks |
| **Bullet** (collision module) | C++ | Mature broadphase, convex-convex and GJK-EPA, used in simulation and in Tesseract's Bullet contact managers |
| **libccd** | C | Small GJK/MPR/EPA implementation, FCL used it for convex-convex |
| **ODE** | C++ | Simulation-oriented collision with trimesh support |
| **CGAL** | C++ | Exact geometry predicates, robust but not real-time oriented |
| **Eigen / Open3D / PCL** | C++ / Python | Point cloud tools, KD-trees, voxel filters, mesh processing |
| **trimesh / python-fcl** | Python | Prototyping and offline mesh preparation |

Which library is best depends on the workload, such as many small queries, large meshes, distance gradients, or GPU needs, and published speed comparisons are scenario-dependent.

#### Collision Checking in Robotics Frameworks

- **MoveIt:** the planning scene wraps a collision environment with selectable detectors (FCL by default, Bullet and hybrid variants available in recent releases). It supports allowed collision matrices, attached objects (grasped items move with the gripper), and octomap-based sensor data.
- **Tesseract:** `tesseract_collision` provides discrete and continuous contact managers backed by Bullet and FCL, selected through plugin configuration, along with collision margin data and contact result filtering.
- **Nav2 (2D):** collision checking is done against costmap cells using the robot footprint, either as a polygon or a circle, with inscribed and circumscribed radii defining cost thresholds.

---

### Robot Model Preparation

#### URDF Collision Geometry

URDF links can carry separate `<visual>` and `<collision>` blocks. A recommended pattern is a detailed mesh for visualization and simplified geometry for collision.

**Example**

```xml
<link name="forearm_link">
  <visual>
    <geometry>
      <mesh filename="package://my_robot/meshes/visual/forearm.dae"/>
    </geometry>
  </visual>
  <collision>
    <origin xyz="0 0 0.15" rpy="0 0 0"/>
    <geometry>
      <capsule radius="0.05" length="0.30"/>
    </geometry>
  </collision>
  <collision>
    <geometry>
      <mesh filename="package://my_robot/meshes/collision/forearm_hull.stl"/>
    </geometry>
  </collision>
</link>
```

Note that the core URDF specification supports `box`, `cylinder`, `sphere` and `mesh` shapes, and the `capsule` element is not part of the core specification. Some consumers and extensions accept capsules, others do not, so check your toolchain before depending on it. A common portable alternative is a cylinder plus spheres or a convex mesh.

Multiple `<collision>` elements per link are allowed, and the link's collision geometry is the union of them. Support for multiple collision elements in downstream tools is generally good but should be verified.

#### SRDF Allowed Collision Matrix

Self-collision checking would report constant false positives for adjacent links, so the SRDF disables pairs that cannot collide or always touch.

```xml
<disable_collisions link1="base_link" link2="shoulder_link" reason="Adjacent"/>
<disable_collisions link1="shoulder_link" link2="upper_arm_link" reason="Adjacent"/>
<disable_collisions link1="base_link" link2="forearm_link" reason="Never"/>
```

The reasons `Adjacent`, `Never`, `Default` and `User` document why a pair was disabled. Tools such as the MoveIt Setup Assistant compute the matrix by sampling random configurations, so it should be reviewed because a sampling-derived matrix can miss rarely occurring collisions [Inference].

#### Mesh Preparation Checklist

- Reduce triangle count (decimation) while preserving silhouette-critical features.
- Prefer convex hulls or convex decompositions for links with complex geometry.
- Check that meshes are manifold and consistently oriented when the library expects it.
- Confirm units (meters), scale and coordinate frames. A mesh authored in millimeters and loaded as meters is a common failure mode.
- Keep collision meshes slightly conservative (inflated) when the model is an approximation of the real part.
- Store collision meshes separately from visual meshes and version them with the robot description.

#### Convex Hull and Decomposition Example

**Example**

```python
import trimesh

mesh = trimesh.load("forearm_visual.stl")
hull = mesh.convex_hull
hull.export("forearm_hull.stl")

# Rough check: how much volume the hull adds beyond the original mesh
print("volume ratio:", hull.volume / mesh.volume)
```

**Output**

The ratio is mesh-dependent. A value near 1.0 means the hull is a tight fit. A large ratio means the hull overstates the shape, and a convex decomposition is likely a better choice for that link.

---

### Distance, Margins and Padding

| Concept | Meaning | Use |
| --- | --- | --- |
| Collision margin / padding | Inflates geometries by a fixed amount | Absorbs modelling error and tracking error |
| Safety distance | Minimum allowed separation | Enforced by optimization or by validity checks |
| Contact threshold | Distance below which contacts are reported | Controls the volume of contact data returned |
| Link padding in planners | Per-link inflation | Conservative approximations of unmodelled geometry |

Margins are a modelling choice and not a guarantee. They compensate for known uncertainties (calibration error, sensor noise, controller tracking error), and the amount needed should be derived from measured error, not assumed.

#### Distance-Based Cost for Optimization

Gradient-based trajectory optimizers (TrajOpt, CHOMP) use a hinge-style collision cost:

$$c_{coll}(q) = \sum_{(i,j)} \max\bigl(0,\ d_{safe} - sd_{ij}(q)\bigr)$$

The gradient with respect to joint angles uses the contact normal $n$ and the Jacobian $J_p$ of the witness point $p$ on the robot link:

$$\nabla_q\, sd = n^\top J_p(q)$$

This is why optimization-based planners require **signed distance queries with witness points and normals**, not just boolean results.

---

### Sensor-Based Collision Checking

#### Octomap in the Planning Scene

A depth camera feeds a point cloud, which is inserted into an octree by ray casting. Cells between the sensor and each hit are marked free and the hit cell is marked occupied.

```yaml
# sensors_3d.yaml (MoveIt-style occupancy map updater; keys vary by release)
sensors:
  - default_sensor
default_sensor:
  sensor_plugin: occupancy_map_monitor/PointCloudOctomapUpdater
  point_cloud_topic: /camera/depth/points
  max_range: 2.0
  point_subsample: 1
  padding_offset: 0.03
  padding_scale: 1.0
  filtered_cloud_topic: filtered_cloud
```

The `padding_offset` and `padding_scale` parameters are used to filter out points that belong to the robot's own body so the robot is not detected as an obstacle. The exact parameter names and the plugin namespace depend on the MoveIt release.

#### Practical Concerns

- **Self-filtering:** remove points that fall on the robot's own links, using the current robot state and a small padding.
- **Resolution vs. latency:** finer octree resolution improves fidelity but increases update and query time.
- **Unknown space:** decide whether unobserved regions are treated as free, occupied or "avoid when possible".
- **Dynamic obstacles:** a static map lags behind moving objects, so a clearing step or a time-decayed occupancy model is needed.
- **Sensor timing:** transform data with the correct time-stamped robot state, otherwise self-filtering fails during fast motion.

#### GPU and Vectorized Checking

For high query volumes, such as batch trajectory evaluation or reinforcement learning, GPU-based approaches represent the robot as a set of spheres and the environment as a signed distance field or depth image, then evaluate thousands of configurations in parallel. Sphere approximations of the robot are conservative and simple to parallelize, at the cost of fidelity. Results depend on the hardware and the scene [Unverified for any particular system].

---

### Performance Engineering

#### Where Time Goes

| Cost source | Mitigation |
| --- | --- |
| Forward kinematics per query | Cache link transforms, update only changed branches |
| Too many candidate pairs | Allowed collision matrix, broad-phase manager, collision groups |
| Complex narrow phase | Simplified geometry, convex decomposition, BVH quality |
| Distance (vs boolean) queries | Use boolean checks in validity, distance only where needed |
| Memory allocation per query | Reuse request and result objects |
| Scene updates | Batch updates, avoid rebuilding BVHs per frame |
| Cloning scenes for threads | Use snapshot or copy-on-write patterns, one checker per thread |

#### Cheap-to-Expensive Cascade

A common design is a cascade of progressively accurate checks:

1. Bounding sphere or AABB test for the whole robot.
2. Coarse model (spheres or capsules) per link.
3. Detailed model (convex or mesh) only when the coarse check is inconclusive.

A conservative coarse model is used to **accept** only when it proves separation, so false negatives are not introduced. A fast path that answers "collision" from a coarse model but "free" only from the detailed model can preserve correctness while saving time.

#### Thread Safety

Collision managers hold mutable state (cached AABBs, tree nodes), so sharing one manager across threads is typically unsafe. A planner that evaluates states in parallel should use one clone of the collision environment per worker thread. The exact guarantees depend on the library and version.

---

### Engineering Practices

#### Wrap the Checker Behind an Interface

Keeping planners independent of a specific library enables testing, benchmarking and replacement.

**Example**

```python
from dataclasses import dataclass
from typing import Protocol, Sequence

@dataclass(frozen=True)
class ContactInfo:
    link_a: str
    link_b: str
    distance: float                 # negative when penetrating
    point_a: tuple[float, float, float]
    point_b: tuple[float, float, float]
    normal: tuple[float, float, float]

class CollisionChecker(Protocol):
    def is_valid(self, q: Sequence[float]) -> bool: ...
    def min_distance(self, q: Sequence[float]) -> float: ...
    def contacts(self, q: Sequence[float], threshold: float) -> list[ContactInfo]: ...
    def motion_valid(self, q0: Sequence[float], q1: Sequence[float]) -> bool: ...
    def clone(self) -> "CollisionChecker": ...      # per-thread copy

def motion_valid_discrete(checker, q0, q1, step):
    n = max(2, int(max(abs(a - b) for a, b in zip(q0, q1)) / step) + 1)
    for i in range(n):
        s = i / (n - 1)
        q = [(1 - s) * a + s * b for a, b in zip(q0, q1)]
        if not checker.is_valid(q):
            return False
    return True
```

The `step` here is a joint-space step, and it should be chosen from the displacement bound discussed in the continuous-checking section, not a single constant for all joints.

#### Test Strategy

- **Golden scenes:** small hand-built scenes with known answers (touching boxes, spheres at exact distances, a thin wall between two configurations).
- **Property tests:** symmetry of the query, $sd(A,B)=sd(B,A)$, invariance under rigid transformation of both shapes, and monotonicity under inflation.
- **Cross-library validation:** compare boolean results and distances from two libraries on the same scene, and investigate disagreements.
- **Regression recording:** log failing queries (robot state plus scene) so they can be replayed.
- **Tolerance tests:** shapes exactly touching or within numerical epsilon, since libraries differ in how they treat touching as collision.

#### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Planner reports start in collision | Missing allowed-collision pairs, over-inflated geometry, wrong frame for an attached object |
| Robot passes through thin obstacle | Discrete step too large, no continuous check |
| Spurious collisions with the robot's own body in point clouds | Self-filter padding too small or stale transforms |
| Very slow queries | Raw high-resolution meshes used for collision, rebuilt BVH each query |
| Disagreement between libraries | Different treatment of touching contact, tolerances or mesh orientation |
| Penetration depth looks wrong for a mesh | Non-watertight or flipped-normal mesh, or a non-convex shape passed to a convex-only algorithm |
| Held object collides with the gripper | Object not attached, or its collision pairs not disabled with the fingers |
| Collision results change across runs | Floating-point differences, unstable ordering in broadphase, or concurrent mutation |

#### Safety Considerations

A model-based collision check is only as accurate as the model and the state estimate it uses. It does not replace certified safety functions such as safety-rated monitored stop, speed and separation monitoring, or force limiting, and it does not account for unmodelled objects, people entering the workspace, or calibration drift. Margins, padding and conservative geometry reduce risk but do not guarantee safety on physical hardware.

---

### Worked Example: Checking a Mesh Environment with FCL

This C++ template shows the object-creation and query pattern with FCL. Header paths and type names differ between FCL versions (older releases use `fcl::CollisionObject` with `Scalar` template arguments or `fcl::CollisionObjectd`), so verify against your installed version [Unverified against any specific release].

**Example**

```cpp
#include <fcl/fcl.h>
#include <memory>

int main()
{
  // A box obstacle at x = 0.6
  auto box_geom = std::make_shared<fcl::Boxd>(0.2, 0.2, 0.2);
  fcl::Transform3d box_tf = fcl::Transform3d::Identity();
  box_tf.translation() = fcl::Vector3d(0.6, 0.0, 0.0);
  fcl::CollisionObjectd box(box_geom, box_tf);

  // A capsule standing in for a robot link
  auto link_geom = std::make_shared<fcl::Capsuled>(0.05, 0.4);   // radius, length
  fcl::Transform3d link_tf = fcl::Transform3d::Identity();
  link_tf.translation() = fcl::Vector3d(0.35, 0.0, 0.0);
  fcl::CollisionObjectd link(link_geom, link_tf);

  // Boolean collision query
  fcl::CollisionRequestd col_req;
  col_req.num_max_contacts = 1;
  fcl::CollisionResultd col_res;
  fcl::collide(&link, &box, col_req, col_res);

  // Distance query
  fcl::DistanceRequestd dist_req;
  dist_req.enable_nearest_points = true;
  fcl::DistanceResultd dist_res;
  double d = fcl::distance(&link, &box, dist_req, dist_res);

  std::printf("collides: %d, distance: %.4f\n", col_res.isCollision(), d);
  return 0;
}
```

**Output**

The result depends on the exact capsule orientation and placement. With the capsule's axis along its default local axis and its extent overlapping the box, a boolean result of `1` is expected, and the distance query for overlapping objects follows the library's convention for negative or zero values, which differs between FCL versions and shape pairs.

Broadphase usage for many objects:

```cpp
fcl::DynamicAABBTreeCollisionManagerd manager;
std::vector<fcl::CollisionObjectd*> objects = /* robot links + environment */;
manager.registerObjects(objects);
manager.setup();

struct Data { fcl::CollisionRequestd req; fcl::CollisionResultd res; } data;
manager.collide(&data, [](fcl::CollisionObjectd* a, fcl::CollisionObjectd* b, void* d) {
  auto* data = static_cast<Data*>(d);
  fcl::collide(a, b, data->req, data->res);
  return data->res.isCollision();     // returning true stops the traversal early
});
```

In a real system the callback would also consult the allowed collision matrix before running the narrow phase.

---

### Choosing a Representation

| Situation | Reasonable choice |
| --- | --- |
| Robot links | Capsules, boxes or convex hulls, with convex decomposition for concave links |
| Known workcell fixtures | Boxes and simplified convex meshes |
| Large static scenery | Simplified mesh with BVH, or primitives where possible |
| Unknown or changing scene seen by a depth camera | Octree or voxel map, optionally an ESDF for planning |
| Optimization-based planning needing gradients | Distance queries on convex shapes, or an SDF of the environment |
| Very high query throughput | Sphere-approximated robot with a GPU SDF or depth-image check |
| Mobile robot navigation | 2D costmap with a footprint polygon or circle |
| Held object | Attached collision geometry that moves with the end effector |

Validate the choice with a benchmark on representative scenes and report both query time and false-positive and false-negative rates against a high-fidelity reference model.

---

**Conclusion**

Collision checking combines a geometry model, a spatial acceleration structure and a narrow-phase algorithm into a service that planners depend on constantly. Primitives and convex shapes keep queries fast and robust, meshes need BVHs and clean topology, and sensor-derived worlds need occupancy or distance-field representations with explicit policies for unknown space. Discrete checking is simple but can tunnel through thin obstacles, while continuous checking and distance-based margins give stronger guarantees at higher cost. Isolating the checker behind an interface, preparing collision geometry deliberately, and testing against known scenes keep the system correct as models, libraries and sensors change.

**Related Topics**

- GJK, EPA and MPR implementation details and numerical robustness
- Convex decomposition algorithms (V-HACD, CoACD) and their parameters
- Bounding volume hierarchy construction (SAH, OBB trees) and refitting for deformable objects
- Continuous collision detection and swept-volume computation
- Signed distance fields and ESDF construction (voxblox, nvblox-style systems)
- OctoMap, voxel hashing and probabilistic occupancy mapping
- Self-collision matrix generation and verification
- Costmap-based collision checking and footprint modelling for mobile robots
- Proximity monitoring and speed-and-separation monitoring for collaborative robots
- GPU-accelerated and sphere-based collision checking for batch planning
- Collision-aware inverse kinematics and trajectory optimization
- Simulation contact models and physics engine collision pipelines
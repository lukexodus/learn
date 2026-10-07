## Broad-Phase and Narrow-Phase Collision Detection

### The Two-Stage Architecture

Collision detection in physics engines is universally structured as a two-stage pipeline: a fast, approximate **broad phase** that quickly eliminates the vast majority of body pairs that clearly cannot be colliding, followed by a slower, exact **narrow phase** that performs precise geometric intersection tests only on the much smaller set of candidate pairs the broad phase identifies as potentially in contact. This two-stage architecture, introduced briefly under the role of a physics engine in a simulation pipeline and under GPU-accelerated physics simulation, exists because naively testing every possible pair of bodies in a scene for exact geometric intersection scales as $O(n^2)$ with the number of bodies $n$ — computationally prohibitive for scenes with more than a small number of objects, making an efficient pre-filtering stage essential for real-time performance.

```mermaid
flowchart TD
    A["All body pairs in scene: O(n^2) naive pairs"] --> B["Broad Phase: fast, approximate spatial filtering"]
    B --> C["Small set of candidate pairs (potentially colliding)"]
    C --> D["Narrow Phase: exact geometric intersection test"]
    D --> E["Confirmed contacts with precise contact points, normals, penetration depth"]
    E --> F["Passed to constraint solver for contact/friction resolution"]
```

### Broad-Phase Techniques

**Key Points**

- Broad-phase algorithms operate on simplified proxy geometry — almost universally **axis-aligned bounding boxes (AABBs)** or bounding spheres enclosing each body's true (often more complex) collision geometry — since testing overlap between simple bounding volumes is computationally far cheaper than testing overlap between the actual detailed collision shapes, and a body pair whose bounding volumes do not overlap can be immediately and safely excluded from any possibility of true geometric intersection.
- **Spatial partitioning / uniform grids**: The simulated space is divided into a regular grid of cells, and each body is assigned to the cell(s) its bounding volume overlaps; only bodies sharing a cell are considered candidate pairs — this approach is simple to implement and performs well for scenes with roughly uniform body density and size, but can degrade for scenes with highly non-uniform object sizes or clustering (a common weakness of fixed-cell-size grids, sometimes addressed with hierarchical or adaptive grid variants).
- **Bounding Volume Hierarchies (BVH)**: Bodies' bounding volumes are organized into a tree structure (commonly a binary tree), where each internal node's bounding volume encloses all of its children's bounding volumes — candidate pair identification proceeds by traversing this tree and pruning entire subtrees whose bounding volume does not overlap the region of interest, avoiding the need to test every individual body pair directly and instead eliminating many pairs simultaneously via a single higher-level bounding volume rejection.
- **Sort-and-sweep (sweep and prune)**: Bodies' bounding volume extents along one or more coordinate axes are sorted, and overlap along each axis is determined by scanning the sorted list for interval overlaps — candidate pairs are those overlapping along all tested axes simultaneously; this technique is particularly effective when body positions change relatively little between consecutive timesteps (a common characteristic of physically simulated motion), since the previous timestep's sorted order is already nearly correct and requires only a small number of adjustments (a property sometimes called "temporal coherence" exploitation) rather than a full re-sort each timestep.

### Narrow-Phase Techniques

**Key Points**

- Narrow-phase collision detection takes the (typically much smaller) set of candidate pairs surviving broad-phase filtering and performs exact geometric intersection tests against each pair's true, detailed collision geometry — determining not merely *whether* two shapes overlap, but the specific **contact points**, **contact normal** (direction of separation), and **penetration depth** needed by the constraint solver (as covered under constraint solvers and iterative methods) to compute an appropriate contact response.
- **GJK (Gilbert-Johnson-Keerthi) algorithm**: An iterative algorithm for determining whether two convex shapes intersect, and if not, computing the minimum distance between them, by operating on the **Minkowski difference** of the two shapes (a derived shape whose origin-containment directly indicates intersection) without requiring the shapes to be decomposed into simpler primitives — GJK is widely used specifically because it operates generically on any convex shape representable via a support function (a function returning the shape's furthest point in a given direction), making it broadly applicable across differently-shaped convex collision geometry without shape-specific code paths.
- **SAT (Separating Axis Theorem)**: States that two convex shapes are not intersecting if and only if there exists some axis along which their projections do not overlap — practical SAT-based algorithms test a specific, geometrically-determined set of candidate separating axes (typically each shape's face normals, plus cross products of edge pairs for polyhedra) and conclude no intersection exists as soon as any single separating axis is found, or conclude intersection (and compute penetration depth as the axis of minimum overlap) if no separating axis exists among all candidates tested.
- **Non-convex geometry handling**: Since both GJK and SAT are fundamentally formulated for convex shapes, non-convex collision geometry (an L-shaped object, a complex mesh with concavities) is conventionally handled via **convex decomposition** — breaking the non-convex shape into a set of convex sub-pieces at model preprocessing time, then performing narrow-phase testing between each relevant pair of convex sub-pieces rather than attempting to test the non-convex shape directly, since no simple analog of GJK/SAT exists for general non-convex-to-non-convex intersection testing directly.

### Collision Geometry Simplification for Narrow-Phase Efficiency

**Key Points**

- As introduced under material properties and touched on across scene description formats, a body's **collision geometry** (used for physics/contact purposes) is frequently a deliberately simplified proxy shape distinct from its **visual geometry** (used for rendering) — a detailed, high-polygon-count visual mesh is commonly approximated by a much simpler collision shape (a box, sphere, capsule, or convex hull, or a small set of such primitives) specifically because narrow-phase intersection testing cost scales with collision geometry complexity, and using the full visual mesh directly for physics would impose unnecessary computational cost without a corresponding gain in simulation-relevant accuracy for most applications.
- **Convex hulls** — the smallest convex shape fully enclosing a given set of points or a given mesh — are a common middle ground between overly simple primitives (boxes, spheres) and the full original mesh, since a convex hull can be computed automatically from an arbitrary mesh and is directly compatible with GJK/SAT-style convex narrow-phase algorithms, though a convex hull necessarily loses any concave detail present in the original shape (filling in any indentations or holes), a tradeoff acceptable for many collision purposes but not for scenarios where an object's concave features are functionally important to correct contact behavior (a container meant to hold something inside a concavity, for instance, would require explicit convex decomposition rather than a single enclosing convex hull that would erase the very concavity meant to hold the contained object).

### Contact Manifold Generation and Persistence

**Key Points**

- Narrow-phase detection between two bodies in resting or sliding contact (as opposed to a single instantaneous collision point) typically must identify multiple simultaneous contact points forming a **contact manifold** — for instance, a box resting flat on a plane genuinely contacts the plane at (in principle) all points across its bottom face, but is typically represented computationally by a small, fixed number of representative contact points (often the box's four bottom corners) sufficient to correctly constrain the box's relative rotation as well as its translation, since a single contact point alone cannot prevent a resting box from rotating unrealistically about that single point.
- Many engines implement **contact persistence** or **contact caching** across consecutive timesteps — recognizing when a given contact manifold between two specific bodies is likely to be largely the same as the previous timestep's (since body positions typically change only slightly between timesteps under normal simulation conditions) and reusing or incrementally updating the previous timestep's contact information rather than recomputing the full narrow-phase geometric test from scratch — this connects directly to the **warm-starting** technique covered under constraint solvers, since persistent contact identities across timesteps are precisely what allows warm-starting to carry over previously-computed impulse values to the correct corresponding contact in the current timestep. [Inference: the specific implementation details of contact persistence and caching vary by engine, though the general technique and its connection to warm-starting is a widely used pattern]

### Practical Performance Considerations

**Example**

A simulated scene containing a robot manipulator, a table, and several small objects on the table illustrates the practical value of the two-stage pipeline: broad-phase spatial partitioning immediately excludes obviously non-interacting pairs (the robot's base link and a small object on the far side of the table, whose bounding volumes are nowhere near each other) without any detailed geometric computation, leaving only a handful of genuinely proximate candidate pairs (the manipulator's end-effector and the object it is currently reaching toward, or adjacent objects on the table) for the more expensive narrow-phase GJK or SAT-based exact intersection testing — without this filtering, every one of potentially dozens of bodies in the scene would require exact geometric testing against every other body each timestep, the vast majority of which would trivially return "no intersection" at substantial wasted computational cost.

**Key Points**

- Broad-phase and narrow-phase performance both benefit from the same collision-geometry-simplification principles discussed above and under material properties — simpler collision proxies reduce cost at both stages, though the specific techniques applicable differ (bounding-volume approximation and spatial partitioning at the broad-phase stage, versus convex decomposition and primitive simplification at the narrow-phase stage) — meaning collision-geometry authoring decisions made early in a model's preparation (as covered under scene description languages) have direct, compounding performance consequences throughout the entire collision detection pipeline.
- The choice and tuning of broad-phase and narrow-phase algorithms is generally considered a less visible but equally consequential engineering decision compared to the more commonly discussed constraint-solving and integration topics covered elsewhere in this course, since a poorly performing collision detection stage can dominate a simulation's total computational cost even when the constraint solver and integrator themselves are efficiently implemented — collision detection performance is frequently the actual bottleneck in complex scenes with many bodies, rather than the dynamics computation itself. [Inference: whether collision detection or dynamics computation dominates total cost in any specific scene depends on that scene's particular body count, geometry complexity, and contact density, though the general point that collision detection cost should not be assumed negligible is a widely recognized consideration in physics engine performance analysis]

**Conclusion**

The broad-phase/narrow-phase two-stage architecture is a foundational structural pattern underlying virtually all real-time collision detection, trading the impossibility of exhaustively testing every body pair at full geometric precision for a tiered filtering approach that concentrates expensive exact computation only where it is actually needed. Understanding both stages — spatial partitioning and bounding-volume techniques for broad-phase filtering, and GJK/SAT-based exact intersection testing (with convex decomposition for non-convex geometry) for narrow-phase resolution — is essential groundwork for the contact response, friction, and constraint-solving topics that depend directly on the contact information this pipeline produces.

**Related Topics**

- Discrete versus continuous collision detection (tunneling and time-of-impact considerations)
- Constraint solvers and iterative methods (consuming contact manifold output)
- GPU-accelerated physics simulation principles (parallelizing broad/narrow phase)
- Material properties relevant to simulation (collision geometry simplification)
- Convex decomposition algorithms for non-convex collision shapes
- Contact persistence, warm-starting, and solver performance
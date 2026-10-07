## Bounding Volume Hierarchies and Spatial Partitioning

### Overview

Broad-phase collision detection must reduce the naive $O(n^2)$ pairwise test count across $n$ objects in a simulated scene to something tractable at real-time rates. Bounding volume hierarchies (BVHs) and spatial partitioning structures are the two dominant families of acceleration structures used to prune object pairs before expensive narrow-phase geometric tests (GJK, SAT, mesh-mesh intersection) run. Both exploit spatial locality: objects far apart in space cannot be colliding, so a structure that answers "what's near me" quickly avoids testing distant pairs.

This distinction matters throughout robotics and digital-twin simulation: physics engines (Bullet, PhysX, MuJoCo, Rapier), robot motion planners (OMPL's collision checking layer), and real-time rendering/simulation hybrids all rely on one or both structures.

### Key Points

- **BVH**: object-centric hierarchy. Each node wraps a bounding volume (AABB, sphere, OBB, or k-DOP) enclosing a subset of scene geometry. Leaves hold actual primitives.
- **Spatial partitioning**: space-centric decomposition. The scene's volume itself is divided into disjoint or overlapping regions (grid cells, octree cells, BSP half-spaces), and objects are assigned to regions.
- The practical difference: BVHs adapt to object distribution (dense clusters get deep subtrees; sparse regions get shallow ones), while uniform grids adapt to *query* patterns but waste memory in empty space unless spatially hashed.
- Both are **broad-phase** structures — they output candidate pairs `(A, B)` that *might* collide, deferring exact geometric resolution to narrow-phase.

### Bounding Volume Hierarchies

A BVH is a tree where each internal node's volume encloses the union of its children's volumes. Standard traversal for a pairwise query against another BVH (or a ray) descends only into subtrees whose volumes overlap the query, pruning entire branches.

#### Volume Types

| Volume | Overlap Test Cost | Tightness | Typical Use |
| --- | --- | --- | --- |
| Sphere | Very low (compare center distance to radius sum) | Loose | Fast rough culling |
| AABB (Axis-Aligned Bounding Box) | Low (per-axis interval overlap) | Moderate | Most common default |
| OBB (Oriented Bounding Box) | Higher (SAT, up to 15 axes in 3D) | Tight | Elongated/rotated rigid bodies |
| k-DOP (Discrete Oriented Polytope) | Moderate (k/2 axis-interval tests) | Tunable | Static scenery, terrain |

AABB overlap in 3D is simply three interval checks:

$$\text{overlap}(A,B) = \bigwedge_{i \in \{x,y,z\}} \left( A_{\min,i} \le B_{\max,i} \; \wedge \; B_{\min,i} \le A_{\max,i} \right)$$

This $O(1)$ test is why AABB trees dominate in practice — the tightness lost versus OBB is usually outweighed by test-cost savings, especially since a cheap AABB rejection avoids ever running the expensive narrow-phase check.

#### Construction Strategies

**Top-down (most common)**: recursively partition a set of primitives.

1. Compute the bounding volume of all primitives in the current set.
2. If the set size is below a leaf threshold, stop and store primitives in the leaf.
3. Choose a split axis (commonly the axis of greatest extent, via the covariance matrix's dominant eigenvector, or simply the longest AABB axis).
4. Partition primitives into two subsets (median split, spatial midpoint split, or **Surface Area Heuristic (SAH)**).
5. Recurse on each subset.

**Surface Area Heuristic (SAH)** is the standard for high-quality static BVHs (e.g., ray tracing, static collision meshes). It estimates traversal cost as:

$$C(\text{split}) = C_{\text{trav}} + \frac{SA(L)}{SA(P)} N_L C_{\text{isect}} + \frac{SA(R)}{SA(P)} N_R C_{\text{isect}}$$

where $SA$ is surface area, $N_L, N_R$ are primitive counts in each side, and $C_{\text{trav}}, C_{\text{isect}}$ are relative traversal/intersection costs. The split minimizing $C$ is chosen, typically by binning candidate split planes along each axis rather than testing every possible split exactly (an $O(n \log n)$ approximation instead of $O(n^2)$).

**Bottom-up**: start with leaf-per-primitive and greedily merge nearest pairs (agglomerative clustering). Produces good tree quality but is more expensive to build; less common for real-time rebuilds.

**Bounding Volume Hierarchies for dynamic scenes**: full rebuilds every frame are wasteful when only a few bodies move. Two standard approaches:

- **Refit**: keep tree topology fixed, recompute (refit) each internal node's volume bottom-up from updated leaf volumes. $O(n)$, cheap, but tree quality degrades over time as objects move relative to their original spatial clustering.
- **Incremental insertion/removal with rotation** (as in Bullet's `btDbvt` and Box2D's dynamic tree): a dynamic AABB tree where each leaf has a *fattened* AABB (padded by a velocity-scaled margin) so that small motions don't require reinsertion. When a leaf's true AABB escapes its fattened bound, it is removed and reinserted using a cost-based insertion heuristic (minimizing surface-area growth), followed by local tree rotations to restore balance — analogous to AVL tree rebalancing.

#### Pairwise BVH Traversal

To find all colliding pairs between two BVHs (or self-collision within one BVH), traversal proceeds as a synchronized recursive descent:

```mermaid
flowchart TD
    A["traverse(nodeA, nodeB)"] --> B{"Volumes overlap?"}
    B -- No --> Z["Prune: return"]
    B -- Yes --> C{"Both leaves?"}
    C -- Yes --> D["Emit candidate pair narrow-phase"]
    C -- No --> E{"nodeA is leaf?"}
    E -- Yes --> F["traverse(nodeA, nodeB.left)
traverse(nodeA, nodeB.right)"]
    E -- No --> G{"nodeB is leaf?"}
    G -- Yes --> H["traverse(nodeA.left, nodeB)
traverse(nodeA.right, nodeB)"]
    G -- No --> I["Descend larger volume first
(heuristic for fewer tests)"]
```

For self-collision (single BVH against itself), the same recursion applies with the additional rule that a node is never tested against itself and each unordered pair `(i, j)` is visited once by always recursing with `i`'s subtree index less than `j`'s.

### Spatial Partitioning Structures

#### Uniform Grid

The scene is divided into fixed-size cells of edge length $h$. Each object is inserted into every cell its bounding volume overlaps (or just its centroid cell, depending on scheme). Query: to find neighbors of object $A$, only check objects in $A$'s cell and adjacent cells.

- Insertion: $O(1)$ amortized per object (assuming bounded object size relative to $h$).
- Query: $O(k)$ where $k$ is objects in the neighborhood, largely independent of total scene size $n$ — the main advantage over BVH's $O(\log n)$ traversal.
- Cell size $h$ should be tuned close to the average object diameter; too small wastes memory on empty cells, too large defeats pruning (many objects per cell).
- **Spatial hashing** replaces a dense 3D array with a hash table keyed by cell coordinates, avoiding the memory blowup of large or unbounded worlds:

$$\text{hash}(x, y, z) = \left( (x \cdot p_1) \oplus (y \cdot p_2) \oplus (z \cdot p_3) \right) \bmod \text{tableSize}$$

with $p_1, p_2, p_3$ large primes (a scheme popularized by Teschner et al. for SPH/particle collision). This is standard in particle-based simulation (SPH fluids, granular media, cloth) where object counts are large and uniform in size.

#### Octree (3D) / Quadtree (2D)

Recursively subdivides space into 8 (or 4) equal octants when a cell exceeds a primitive-count or depth threshold. Unlike a uniform grid, cell size adapts to local density — sparse regions stay coarse, dense regions subdivide further.

- **Loose octrees**: each cell's effective bound is enlarged (typically ×2) beyond its geometric octant, so objects near a boundary don't need to be duplicated across neighboring cells or bumped up to a parent — this significantly simplifies dynamic object updates at a small query-cost tradeoff.
- Common in large open-world digital twins and outdoor robotics simulation (terrain, vegetation, static infrastructure) where density varies drastically across the map.

#### Sort-and-Sweep (Sweep and Prune)

Rather than partitioning space explicitly, this method exploits temporal coherence in dynamic scenes. For each axis, maintain a sorted list of interval endpoints (min/max projections of each object's AABB).

1. Project all AABBs onto the x-axis (and optionally y, z) as intervals.
2. Sort endpoints; since objects move small amounts frame-to-frame, an already-sorted list needs only near-$O(n)$ insertion-sort passes to re-sort (exploiting frame coherence).
3. Sweep the sorted list, maintaining an "active set" — overlapping intervals on this axis are candidate pairs.
4. Intersect candidate sets across axes (a pair must overlap on all tested axes to be a true AABB overlap).

This is the classical broad-phase in Bullet (`btAxisSweep3`) and many production engines because it degrades gracefully to near-linear cost under high temporal coherence, which is the common case in physics-stepped simulation (objects don't teleport between frames).

### Comparison and Selection Criteria

| Criterion | BVH (AABB tree) | Uniform Grid | Octree | Sweep and Prune |
| --- | --- | --- | --- | --- |
| Best for | Mixed static/dynamic scenes, ray casting reuse | Uniform-density particle systems | Highly non-uniform density, large worlds | High frame-coherence dynamic scenes |
| Update cost (small motion) | $O(\log n)$ refit/reinsert | $O(1)$ per object | $O(\log n)$ typical | Near $O(n)$ via coherent sort |
| Memory | Moderate (tree nodes) | Can be high (or use hashing) | Moderate (adaptive) | Low (just interval lists) |
| Query for "all pairs" | Native via dual traversal | Requires cell-adjacency scan | Native via dual traversal | Native via sweep |
| Handles wildly varying object sizes | Yes | Poorly (fixed cell size) | Yes | Yes |

In practice, production physics engines often **combine** structures: a dynamic AABB tree (BVH) or sweep-and-prune for broad-phase pair generation across the whole scene, with per-object BVHs (built once for static/rigid meshes) used at the narrow-phase level to accelerate triangle-triangle or triangle-primitive tests within a single object's mesh.

### Example: Minimal Dynamic AABB Tree (Conceptual Pseudocode)

```python
class Node:
    def __init__(self):
        self.aabb = None       # fattened AABB
        self.left = self.right = self.parent = None
        self.object_id = None  # set only on leaves

def insert_leaf(root, leaf):
    if root is None:
        return leaf
    node = root
    while not is_leaf(node):
        # Cost heuristic: pick child minimizing surface-area increase
        cost_left = surface_area(union(node.left.aabb, leaf.aabb))
        cost_right = surface_area(union(node.right.aabb, leaf.aabb))
        node = node.left if cost_left < cost_right else node.right
    return create_internal_node(node, leaf)  # splits the found leaf slot

def query_overlaps(root, query_aabb, results):
    stack = [root]
    while stack:
        node = stack.pop()
        if node is None or not overlap(node.aabb, query_aabb):
            continue
        if is_leaf(node):
            results.append(node.object_id)
        else:
            stack.append(node.left)
            stack.append(node.right)
```

The fattened AABB (padding each leaf's true bound by a margin, often scaled by velocity) is what allows the tree to skip reinsertion for most frames — a leaf is only removed and reinserted when its true bound escapes the fattened one, amortizing update cost across many simulation steps.

### Related Topics

- Narrow-phase collision detection (GJK, EPA, SAT)
- Signed distance fields for continuous collision detection
- Continuous collision detection (CCD) and conservative advancement
- Spatial hashing for SPH and granular material simulation
- k-d trees for nearest-neighbor queries in robot path planning
- Broad-phase parallelization on GPU (LBVH construction via Morton codes)
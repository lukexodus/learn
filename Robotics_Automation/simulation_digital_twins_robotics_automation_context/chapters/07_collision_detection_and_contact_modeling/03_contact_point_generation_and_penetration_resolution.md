## Contact Point Generation and Penetration Resolution

### Overview

Once broad-phase and narrow-phase collision detection determine that two convex shapes intersect, a physics engine needs more than a boolean "colliding" flag: it needs a **contact manifold** — a small set of points, a normal direction, and a penetration depth — sufficient to compute the impulses or forces that push the bodies apart and prevent tunneling. This step bridges pure geometric intersection testing and the constraint/impulse solver that produces physically plausible motion.

### Key Points

- A **contact manifold** is the data package passed to the solver: contact points, a shared normal, penetration depth per point, and (for friction) tangent directions.
- Single-point contacts are insufficient for stable stacking — flat-on-flat contact (e.g., a box resting on a table) needs 3–4 points to prevent rotational drift.
- Penetration resolution is typically split into two complementary mechanisms: **positional correction** (moving bodies apart) and **velocity-level impulse resolution** (removing closing velocity along the normal), because solving penetration purely at the velocity level tends to leak energy or fail to converge for resting contact.
- Algorithms differ by shape representation: **GJK/EPA** for general convex polytopes, **SAT-based clipping** for polytopes with well-defined faces (boxes, convex hulls), and specialized analytic routines for primitives (sphere-sphere, sphere-plane, capsule-capsule).

### Contact Point Generation

#### From GJK to EPA

The Gilbert-Johnson-Keerthi (GJK) algorithm determines whether two convex shapes intersect by working in Minkowski difference space: shapes $A$ and $B$ overlap if and only if the origin lies inside $A \ominus B = \{a - b : a \in A, b \in B\}$. GJK terminates with a simplex (up to a tetrahedron in 3D) enclosing the origin when shapes overlap, but this simplex alone doesn't give a usable contact normal or penetration depth.

The **Expanding Polytope Algorithm (EPA)** takes over from that terminating simplex:

1. Initialize a polytope from GJK's final simplex (a tetrahedron in 3D).
2. Find the polytope face closest to the origin.
3. Support-map in the direction of that face's normal to find a new Minkowski-difference point.
4. If the new point doesn't expand the polytope significantly beyond the closest face's distance, terminate — that face's normal and distance are the contact normal and penetration depth.
5. Otherwise, insert the new point, re-triangulate the polytope (removing faces visible from the new point, as in incremental convex hull construction), and repeat.

$$\text{penetration depth} = \min_{\text{face} \in \text{polytope}} \text{dist}(O, \text{face})$$

EPA gives a single deepest-penetration point and normal — sufficient for the solver's normal impulse, but a single point is unstable for resting/stacking contact since it doesn't constrain rotation about that point.

#### SAT-Based Face/Edge Clipping (Polytope Manifolds)

For shapes with explicit face-edge-vertex structure (boxes, convex hulls), the Separating Axis Theorem (SAT) is used both to detect collision *and* to directly produce a full contact manifold, which is why it remains dominant for rigid polytope collision in engines like Box2D, Bullet's `btBoxBoxDetector`, and PhysX's convex-convex path.

1. **Find minimum penetration axis**: test all face normals of $A$, all face normals of $B$, and (in 3D) all cross products of edge pairs $(e_A \times e_B)$ as candidate separating axes. If any axis fully separates the projected intervals, the shapes don't collide. Otherwise, the axis with the *smallest* overlap is the contact normal.
2. **Identify reference and incident faces**: the face (on whichever body owns the minimum-penetration axis) most anti-parallel to the normal is the **reference face**; the most anti-parallel face on the other body is the **incident face**.
3. **Sutherland-Hodgman clipping**: clip the incident face's polygon against the four (or $n$) side planes of the reference face, discarding vertices outside the reference face's boundary and interpolating new vertices at clip-plane crossings.
4. **Keep points below the reference face**: of the clipped polygon's vertices, retain only those with negative signed distance (i.e., penetrating) into the reference face — these become the final contact manifold, typically producing 2–4 points for box-box or box-hull contact.

```mermaid
flowchart TD
    A["SAT axis test face normals + edge cross products"] --> B{"Separating axis found?"}
    B -- Yes --> C["No collision: exit"]
    B -- No --> D["Select minimum-overlap axis as contact normal"]
    D --> E["Identify reference face (axis owner) and incident face (other body)"]
    E --> F["Clip incident face polygon against reference face side planes (Sutherland-Hodgman)"]
    F --> G["Discard clipped points with positive distance from reference face"]
    G --> H["Emit contact manifold: points + shared normal + per-point penetration depth"]
```

#### Manifold Reduction

Clipping can produce more points than the solver needs (e.g., 6–8 for complex hull-hull contact). Most engines reduce to a maximum of 4 points using a heuristic that preserves the polygon's extreme points along orthogonal axes, minimizing loss of rotational constraint stability while bounding solver cost.

#### Manifold Persistence (Warm Starting)

Rebuilding the manifold from scratch every frame discards information the solver could reuse. Contact persistence tracks points across frames using proximity/ID matching (feature IDs from clipping, or nearest-point matching by distance threshold), allowing:

- **Warm starting**: seed the solver with the previous frame's accumulated impulse for a matched point, dramatically improving convergence speed for resting contacts.
- **Point lifetime management**: a point is dropped from the manifold once separation exceeds a threshold or the matched feature no longer exists.

### Penetration Resolution

Penetration is resolved through two largely independent mechanisms, both usually present in a modern rigid-body solver.

#### Velocity-Level: Sequential Impulses

The dominant real-time method (Box2D, Bullet, PhysX default, Rapier) is **Sequential Impulses (SI)**, an iterative Gauss-Seidel-style solver first popularized by Erin Catto. For each contact point, the normal-direction velocity constraint requires the relative normal velocity to be non-negative after resolution:

$$v_n' = (v_B + \omega_B \times r_B - v_A - \omega_A \times r_A) \cdot \hat{n} \ge 0$$

The corrective impulse magnitude along the normal:

$$\lambda_n = -\frac{(1 + e)\, v_n}{\frac{1}{m_A} + \frac{1}{m_B} + \hat{n} \cdot \left[ (I_A^{-1}(r_A \times \hat{n})) \times r_A + (I_B^{-1}(r_B \times \hat{n})) \times r_B \right]}$$

where $e$ is the coefficient of restitution. The solver iterates over all contact points (and friction constraints) multiple times per step (commonly 4–10 velocity iterations), clamping accumulated normal impulse to non-negative ($\lambda_n \ge 0$, since contacts can only push, never pull) and clamping friction impulse to the Coulomb cone $|\lambda_t| \le \mu \lambda_n$.

#### Positional-Level: Baumgarte Stabilization vs. Split Impulse / NGS

Velocity-only resolution alone tends to let bodies sink into each other over time (numerical drift accumulates because a purely velocity-based correction only prevents *further* penetration, not existing penetration). Two standard fixes:

**Baumgarte stabilization** folds a fraction of the penetration depth into the velocity bias term:

$$b = \frac{\beta}{\Delta t} \max(0, \text{penetration} - \text{slop})$$

added to the target relative velocity, where $\beta \in [0.1, 0.3]$ typically and `slop` is a small allowed overlap (e.g., 0.5–1cm) to prevent jitter from resolving penetration too aggressively every frame. The drawback: this bias is a real velocity injected into the system, which can add spurious energy ("popping" out of deep penetration too fast).

**Split Impulse / Nonlinear Gauss-Seidel (NGS) position correction** decouples the two problems entirely, which is why it's preferred in Bullet and Box2D's more recent solvers:

1. Solve velocity constraints normally (no positional bias mixed in) to get a physically clean post-collision velocity.
2. In a separate pass, directly adjust body **positions and orientations** (not velocities) using a small number of pseudo-velocity iterations solely to remove interpenetration, then discard these pseudo-velocities before the next frame.

This separation avoids the energy-injection problem of Baumgarte while still solving the drift issue, at the cost of an extra solver pass per step.

#### Continuous Collision Detection Handoff

Deep, high-speed penetration (tunneling) is a related but distinct failure mode — discrete-step contact generation assumes shapes are already overlapping at the start of the step, which fails for fast-moving thin objects. That case is handled upstream by continuous collision detection (conservative advancement, sub-stepping, or swept-shape queries) rather than by the contact manifold pipeline described here; the two are usually chained, with CCD determining time-of-impact and the standard manifold pipeline running at that clamped sub-step.

### Comparison of Manifold Generation Approaches

| Approach | Shape Requirements | Points Produced | Typical Use |
| --- | --- | --- | --- |
| EPA (from GJK) | Any convex shape (support function) | 1 (deepest point) | General convex-convex fallback, curved shapes |
| SAT + clipping | Polytopes with faces (boxes, hulls) | 2–4 (full manifold) | Box-box, hull-hull, most rigid-body engines |
| Analytic (sphere-sphere, sphere-plane, capsule-capsule) | Specific primitive pairs | 1 (usually sufficient by shape symmetry) | Primitive-heavy scenes (particles, capsule-based characters) |

### Example: Sequential Impulse Pseudocode (Single Contact Point)

```python
def resolve_contact(A, B, point, normal, penetration, restitution, mu, dt, slop=0.005, beta=0.2):
    rA = point - A.position
    rB = point - B.position

    rel_vel = (B.velocity + cross(B.angular_velocity, rB)) \
            - (A.velocity + cross(A.angular_velocity, rA))
    vn = dot(rel_vel, normal)

    # Baumgarte bias term (or route through a separate NGS position pass instead)
    bias = (beta / dt) * max(0.0, penetration - slop)

    k = (1/A.mass + 1/B.mass
         + dot(normal, cross(A.inv_inertia @ cross(rA, normal), rA))
         + dot(normal, cross(B.inv_inertia @ cross(rB, normal), rB)))

    lambda_n = max(0.0, -(1 + restitution) * vn + bias) / k

    impulse = lambda_n * normal
    A.apply_impulse(-impulse, rA)
    B.apply_impulse(impulse, rB)
    return lambda_n  # store for warm-starting and friction clamp next iteration
```

[Inference] Exact solver iteration counts, `slop` values, and $\beta$ coefficients vary significantly by engine and are typically exposed as tunable simulation parameters rather than fixed constants — production values should be validated against the specific physics engine's documentation rather than assumed from this general treatment.

### Related Topics

- Friction modeling and the Coulomb friction cone in the solver
- Continuous collision detection and conservative advancement
- Warm starting and solver convergence in iterative constraint solvers
- Restitution models and coefficient-of-restitution limitations
- Soft-contact / penalty-based contact models as an alternative to impulse solvers
- Joint constraints and unified constraint-solver architectures (contacts as inequality constraints)
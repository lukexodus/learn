## Grasp Quality Metrics and Analytical Grasp Synthesis


### Overview

**Grasp synthesis** is the problem of choosing contact locations (and, for multi-fingered hands, hand configuration) on an object so that the resulting grasp can hold the object against expected disturbances. **Grasp quality metrics** are scalar functions that rank candidate grasps. **Analytical grasp synthesis** derives grasps from geometric and mechanical models (contact models, friction, wrench spaces) rather than from data-driven learning.

For end-effectors and tooling, these methods answer practical design and planning questions:

- Where should two-finger parallel jaws contact a part so it does not slip or rotate?
- How much grip force is needed for a given payload and acceleration?
- Which finger placements give the best resistance to unknown disturbance directions?
- Does a candidate finger pad geometry and friction material produce a stable grasp?

The analytical pipeline is:

1. Model the object (geometry, mass, center of mass) and the contacts (type, friction).
2. Build the **grasp map** relating contact forces to object wrenches.
3. Test **force closure** (or form closure).
4. Score the grasp with a **quality metric**.
5. Search or optimize over contact placements subject to reachability and hand constraints.

### Core Concepts and Refresher Terms

- **Wrench:** the 6-vector $w = (f, \tau) \in \mathbb{R}^6$ combining force and torque acting on a rigid body (in the planar case, $w = (f_x, f_y, \tau) \in \mathbb{R}^3$).
- **Coulomb friction cone:** the set of contact forces satisfying $\|f_t\| \le \mu f_n$, with $f_n \ge 0$ the normal component, $f_t$ the tangential component, and $\mu$ the friction coefficient. The half-angle of the cone is $\alpha = \arctan\mu$.
- **Force closure:** a grasp property meaning the contacts can, through admissible (friction-cone-bound, non-negative normal) contact forces, resist an arbitrary external wrench on the object.
- **Form closure:** a stronger property in which the object is immobilized by contact geometry alone, independent of friction.
- **Convex hull:** the smallest convex set containing a set of points; here, of contact wrenches.
- **Minkowski sum:** the set $A \oplus B = \{a + b : a \in A, b \in B\}$, used to combine per-contact wrench sets.

### Contact Models

| Model | Transmitted force components | Typical use | Wrench-basis size per contact (3D) |
| --- | --- | --- | --- |
| Frictionless point contact | Normal only | Form-closure analysis, idealized bounds | 1 |
| Point contact with friction (PCWF) | Normal plus 2 tangential (within cone) | Rigid fingertips, hard jaws on hard parts | 3 (cone) |
| Soft-finger contact | PCWF plus torsional moment about normal | Rubber or compliant pads | 4 (cone with torsion limit) |

**Soft-finger torsion limit.** A common model bounds the torsional moment by $|\tau_n| \le \gamma f_n$, where $\gamma$ is a torsional friction coefficient with units of length. This lets a pad resist rotation about the contact normal, which is why pad-type fingertips are more stable than hard point contacts for pinch grasps.

**Friction cone linearization.** Optimization solvers commonly approximate the circular cone by an inscribed pyramid with $m$ edges. The $j$-th edge force at contact $i$, with unit normal $n_i$ and tangent basis $t_i, o_i$, is

$$f_{ij} = n_i + \mu\left(\cos\tfrac{2\pi j}{m}\, t_i + \sin\tfrac{2\pi j}{m}\, o_i\right), \quad j = 1, \dots, m$$

Any admissible contact force is a non-negative combination of the edge vectors. A finer discretization (larger $m$) approximates the cone more accurately at greater computational cost. An inscribed pyramid underestimates the true capability, so it is conservative.

### The Grasp Map

For $k$ contacts, the contact force at contact $i$ expressed in its local frame is $f_i$. The wrench that it applies to the object, expressed in the object frame, is

$$w_i = G_i f_i, \qquad G_i = \begin{bmatrix} R_i \\ [p_i]_\times R_i \end{bmatrix} B_i$$

where:

- $p_i$ is the contact position in the object frame
- $R_i$ is the rotation from the contact frame to the object frame
- $[p_i]_\times$ is the skew-symmetric cross-product matrix of $p_i$
- $B_i$ selects the force components transmitted by the contact model (for PCWF, $B_i = I_{3\times3}$, and for the frictionless point contact, $B_i$ picks only the normal component)

Stacking all contacts gives the **grasp map** $G = [G_1 \; \cdots \; G_k]$, so that the total wrench on the object is

$$w = G f, \qquad f = (f_1, \dots, f_k)$$

With the admissible force set $\mathcal{F} = \{f : f_i \in \text{FC}_i\}$ where $\text{FC}_i$ is the friction cone at contact $i$, the set of wrenches the grasp can generate is

$$\mathcal{W} = \{\, Gf : f \in \mathcal{F} \,\}$$

Force closure is equivalent to $\mathcal{W}$ containing a neighborhood of the origin, i.e. the origin lies in the **interior** of $\mathcal{W}$.

### Force Closure and Form Closure

**Necessary and sufficient test (linearized cones).** Let $W_{edge}$ be the matrix whose columns are all the edge wrenches $G_i f_{ij}$. A grasp is force closure if and only if (a) $W_{edge}$ has rank equal to the wrench-space dimension (6 in 3D, 3 in the plane) and (b) there exists a strictly positive combination of the edge wrenches that sums to zero. Equivalently, the convex hull of the edge wrenches contains the origin in its interior.

**Minimum contact counts (well-established results):**

| Setting | Frictionless (form closure) | With friction (force closure) |
| --- | --- | --- |
| Planar, general object | 4 contacts | 2 contacts (if the contact line lies inside both friction cones) |
| Spatial (3D), general object | 7 contacts | 3 contacts (PCWF) |
| Special (e.g. some symmetric bodies) | Fewer possible | Fewer possible |

In general, $n+1$ frictionless contacts are necessary for form closure of a body with $n$ degrees of freedom, and $n+1$ is sufficient for most objects, with exceptions for some surfaces of revolution.

**Two-contact planar antipodal condition.** A planar grasp with two frictional point contacts at $p_1$ and $p_2$, with inward unit normals $n_1$ and $n_2$, is force closure if the line connecting the contacts lies inside both friction cones. With $\alpha = \arctan\mu$ and $d = (p_2 - p_1)/\|p_2 - p_1\|$:

$$\angle(d, \, n_1) \le \alpha, \qquad \angle(-d, \, n_2) \le \alpha$$

This is the **antipodal grasp** condition, and it is the basis of many parallel-jaw grasp planners. It is also the reason that high-friction jaw pads widen the set of feasible grasp pairs.

**Practical caveat.** Force closure is a binary property under rigid-body and Coulomb assumptions. It says nothing about how much disturbance a grasp tolerates, which is what quality metrics address. Real contacts are compliant, and friction coefficients vary with surface condition, so binary tests should be paired with safety margins.

### Grasp Quality Metrics

Quality metrics fall into two families: **contact-point-based** (geometry only) and **wrench-space-based** (geometry, friction, and force limits).

#### Contact-Point-Based Metrics

These are cheap and useful for pruning candidates.

| Metric | Definition | Intuition |
| --- | --- | --- |
| Area of the grasp polygon (planar contacts) | Area of the polygon spanned by contact points | Larger support polygon resists tipping and rotation |
| Distance from the centroid or center of mass | $\|c - \bar{p}\|$ where $\bar{p}$ is the mean of the contact points | Grasps close to the center of mass reduce gravitational torque |
| Antipodal angle error | $\max(\angle(d,n_1), \angle(-d,n_2))$ | Smaller error means more margin inside the friction cones |
| Contact-normal alignment | Angles between contact normals and the grasp axis | Encodes how close the grasp is to pure squeeze |

#### Wrench-Space Metrics

**Setup.** To make wrench-space comparison meaningful, bound the contact forces. Two standard normalizations are:

- **$L_1$ (sum) bound:** $\sum_i f_{n,i} \le 1$, modeling a limited total grip effort (for example one shared actuator).
- **$L_\infty$ (max) bound:** $f_{n,i} \le 1$ for each $i$, modeling independent identical finger actuators.

The **grasp wrench space (GWS)** is the set of wrenches producible under the chosen bound, and it is a convex set. For the $L_1$ bound it is the convex hull of the primitive edge wrenches:

$$\text{GWS}_{L_1} = \operatorname{ConvexHull}\left(\bigcup_{i=1}^{k}\{\, G_i f_{ij} \,\}_{j=1}^{m}\right)$$

For the $L_\infty$ bound it is the Minkowski sum of the per-contact hulls:

$$\text{GWS}_{L_\infty} = \bigoplus_{i=1}^{k} \operatorname{ConvexHull}\left(\{\, G_i f_{ij} \,\}_{j=1}^{m} \cup \{0\}\right)$$

**Ferrari-Canny epsilon metric ($\epsilon$).** The most widely used metric is the radius of the largest origin-centered ball contained in the GWS:

$$\epsilon = \min_{\|u\|=1} \; \max_{w \in \text{GWS}} \; u^\top w \;=\; \min_{\text{facets}} \; d_{facet}$$

where $d_{facet}$ is the distance from the origin to each facet of the convex hull. The value $\epsilon > 0$ if and only if the grasp is force closure (origin strictly interior). Interpretation: $\epsilon$ is the magnitude of the **worst-case** external wrench that the grasp can resist, given the force bound. It is a guaranteed-robust measure, since it considers the least favourable disturbance direction.

**Volume metric ($v$).** The volume of the GWS:

$$v = \operatorname{Vol}(\text{GWS})$$

This measures the overall size of the set of resistible wrenches, an average-case indicator. It is less conservative than $\epsilon$ but can hide a very weak direction when the set is elongated.

**Task-oriented metric.** When a task's expected disturbance wrenches are known (for example the set of accelerations and tool reaction loads during a process), define a **task wrench space (TWS)** $\mathcal{T}$ and score the grasp by the largest scale factor $s$ such that $s\,\mathcal{T} \subseteq \text{GWS}$:

$$q_{task} = \max\{\, s \ge 0 : s\,\mathcal{T} \subseteq \text{GWS} \,\}$$

Values $q_{task} \ge 1$ mean the grasp can resist the full task wrench set at unit force budget. This connects the abstract metric to a real payload, and force budgets can be scaled to physical grip forces afterwards.

**Wrench-space unit consistency.** Force and torque have different units, so distances in wrench space depend on a characteristic length $\ell$ used to scale torque components: $w = (f, \tau/\ell)$. Common choices are the object's radius of gyration or the maximum distance from the center of mass to any surface point. Quality values are not comparable across different $\ell$, so document the choice. This is a known limitation of the $\epsilon$ metric (it is not invariant to the choice of reference frame and length scale).

#### Other Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Minimum singular value of $G$ | $\sigma_{min}(G)$ | Distance to a degenerate (rank-deficient) grasp map; larger is better conditioned |
| Grasp isotropy | $\sigma_{min}(G) / \sigma_{max}(G)$ | Uniformity of wrench transmission across directions |
| Manipulability ellipsoid volume | $\sqrt{\det(G G^\top)}$ | Overall wrench-generation capability of a grasp (unbounded, so use with force limits) |
| Internal force capability | Dimension and size of $\ker G \cap \mathcal{F}$ | Ability to squeeze without moving the object (necessary for firm holds) |
| Slip margin | $\min_i \left( \mu f_{n,i} - \|f_{t,i}\| \right)$ under a given load | Direct safety margin against sliding at the current load |
| Robust epsilon (uncertainty-aware) | Expected or worst-case $\epsilon$ over perturbations of contacts and friction | Robustness to pose and friction uncertainty |

**Comparison of principal metrics**

| Aspect | Epsilon ($\epsilon$) | Volume ($v$) | Task-oriented ($q_{task}$) | $\sigma_{min}(G)$ |
| --- | --- | --- | --- | --- |
| Considers friction | Yes | Yes | Yes | No |
| Considers force limits | Yes | Yes | Yes | No |
| Worst-case or average | Worst-case | Average-like | Task-specific | Geometric conditioning |
| Needs task info | No | No | Yes | No |
| Computational cost | Convex hull (moderate to high in 6D) | Convex hull volume (moderate to high) | Hull plus containment test | Low (SVD) |
| Main weakness | Frame and length dependent; conservative | Can hide weak directions | Requires modeling the task | Ignores friction |

### Computing the Epsilon Metric

**Convex-hull approach.** Build the primitive wrenches, compute the hull, and take the minimum signed distance from the origin to the hull facets. The hull is in 6D for spatial grasps (3D for planar grasps), and hull complexity grows quickly with the number of primitive wrenches ($k \cdot m$), so use modest $m$ (for instance 8 to 16) and a Qhull-style implementation.

**Linear-program approach.** For a single direction $u$, the support function $h(u) = \max_w u^\top w$ over the GWS is a linear program. For the $L_1$ bound with edge-wrench matrix $W$, $h(u) = \max_j u^\top W_{:,j}$, which reduces to a column search. The epsilon metric is then $\min_u h(u)$, a non-convex minimization in general, so the hull-facet method is preferred for exactness.

**Force-optimization approach (for a given load).** Given an external wrench $w_{ext}$ to resist, find contact forces $f$ that satisfy equilibrium and friction constraints while minimizing the maximum normal force. This is a convex problem (linear program with a polyhedral cone, or a second-order cone program with exact cones):

$$\min_{f,\, t} \; t \quad \text{s.t.} \quad G f = -w_{ext},\;\; f_{n,i} \le t,\;\; \|f_{t,i}\| \le \mu f_{n,i},\;\; f_{n,i} \ge 0$$

The optimal $t$ is the smallest per-finger squeeze force needed. Infeasibility indicates that the grasp cannot balance $w_{ext}$ within the friction limits regardless of force magnitude.

### Analytical Grasp Synthesis Methods

#### 1. Antipodal Parallel-Jaw Synthesis

For two-finger parallel-jaw grippers, the process is:

1. Sample surface point pairs, or find pairs whose connecting line lies along the jaw closing direction.
2. Compute the surface normals at both points.
3. Keep pairs that satisfy the antipodal condition with margin (for example use a reduced friction angle $\alpha' = 0.8\alpha$ as a safety factor).
4. Check jaw width limits, jaw opening, and collision between gripper body and the object or environment.
5. Rank by a metric such as epsilon, distance to center of mass, or antipodal angle error.

This is computationally light and is the default for bin-picking and part-handling with parallel grippers.

#### 2. Independent Contact Regions (ICRs)

Rather than a single point set, compute for each finger a **region** on the object surface such that a grasp with each finger placed anywhere within its region is force closure. Advantages for tooling:

- tolerance to positioning error of the robot and to pose-estimation error
- direct mapping to an allowed placement tolerance in millimetres
- convenient for choosing pad size and shape

A common construction, for a planar polygon with two contacts, intersects friction-cone-derived regions. For the general case, ICRs can be computed by shrinking regions until every combination of contact placements within them still passes the force-closure test, at which point the largest such regions are selected.

#### 3. Form-Closure Synthesis for Fixtures and Clamps

Form closure is used in workholding, where frictional reliance is undesirable. For polygonal planar parts, four frictionless contacts can immobilize the object if their normals positively span the planar wrench space $\mathbb{R}^3$. The test:

$$\exists\, \lambda_i > 0 : \sum_i \lambda_i w_i = 0 \quad \text{and} \quad \operatorname{rank}[w_1, \dots, w_k] = 3$$

Fixture design uses this criterion to place locators and clamps, and the epsilon metric (with frictionless contacts) quantifies how firmly the fixture holds.

#### 4. Optimization-Based Synthesis

Formulate grasp synthesis as a constrained optimization over contact positions and forces:

$$\max_{p_1,\dots,p_k \in \partial\mathcal{O}} \; Q(p_1,\dots,p_k) \quad \text{s.t.} \quad \text{reachability, collision-free, joint limits}$$

with $\partial\mathcal{O}$ the object surface and $Q$ a quality metric. Approaches:

- **Sampling plus ranking:** sample many contact sets, filter by feasibility, rank by $Q$. Simple and parallelizable.
- **Gradient-based local search:** parametrize surface points and refine locally from good samples. The objective is generally non-convex and non-smooth (hull facets change), so results depend on initialization.
- **Simulated annealing and evolutionary methods:** useful for non-smooth objectives, at higher evaluation cost.
- **Mixed-integer or convex relaxations:** for polyhedral objects with finite candidate contact faces.

#### 5. Multi-Fingered Hand Synthesis

Multi-fingered grasp synthesis adds hand kinematics and joint-space limits:

- **Hand Jacobian and joint torque limits:** contact forces are limited by joint torques through $\tau_{joint} = J_h^\top f_{contact}$, with $J_h$ the hand Jacobian (block-diagonal across fingers). Torque limits become linear constraints on $f$.
- **Grasp matrix and hand Jacobian combined:** the object-level motion and force relationships are

$$G^\top \dot{x}_{obj} = J_h \dot{q} \;\; (\text{rolling-free rigid contact, no slip}), \qquad \tau = J_h^\top f$$

- **Eigengrasp and synergy reduction:** search in a low-dimensional space of coordinated joint motions rather than the full joint space, which shrinks the search dramatically [Inference: the accuracy of a reduced basis depends on the hand and the training set for the synergies].
- **Pre-shape then close:** choose a hand pre-shape (power, precision, lateral pinch), align to the object, then simulate finger closure to find contacts and evaluate the resulting grasp with the metrics above.

### Grasp Taxonomy for Tooling Decisions

| Grasp type | Contact style | Strengths | Typical tooling |
| --- | --- | --- | --- |
| Precision pinch (fingertip) | Small contacts, soft fingers | Dexterity, small parts | Parallel micro-grippers, fingertip pads |
| Power grasp (enveloping) | Multiple contacts, palm and fingers | High load capacity, robustness to uncertainty | Adaptive fingers, wrapping hands |
| Parallel-jaw external grasp | Two antipodal contacts | Simple, fast | Standard parallel grippers |
| Internal (expanding) grasp | Contacts on inner walls | For hollow parts | Expanding mandrels, inside-grip jaws |
| Vacuum/suction | Distributed pressure contact | Flat, sealed surfaces | Suction cups (wrench model is a distributed patch) |
| Form-closure fixture grasp | Geometry-locked | Immobilization independent of friction | Custom jaws, nests, V-blocks |

Power grasps tend to have larger $\epsilon$ and greater tolerance to uncertainty, while precision grasps trade robustness for control over object pose.

### Required Grip Force for Parallel-Jaw Grippers

A practical, closed-form use of the friction model. For a two-jaw gripper holding a payload of mass $m$ with $n_c$ contact surfaces (usually 2, each pad pressing with normal force $F_g$), friction coefficient $\mu$, and combined acceleration of the payload $a$ (including gravity direction):

$$F_g \;\ge\; \frac{m\,(g + a)\, S}{n_c\, \mu}$$

where $S \ge 1$ is a safety factor (values of 2 or more are commonly used, and larger for uncertain friction or shock loading). The form of the load direction matters:

- **Force-fit friction grip** (payload load is tangent to the pads, as when the gripper holds a part from the side with the jaw axis horizontal): use the formula above.
- **Loads with a moment arm.** If the center of mass is offset by a distance $e$ from the line between the contact centers, the gravity torque $m g e$ must also be resisted. With soft-finger or area contacts, the torsional capacity $\gamma F_g$ per contact contributes to this, and the required force increases. For point contacts with no torsional capacity, the part will rotate about the jaw axis until its center of mass is beneath it, so grasp near the center of mass or use pads with area.
- **Form-fit jaws** (prismatic or V-shaped) can reduce the friction demand, since a normal-force component of the jaw geometry supports part of the load. The exact factor depends on the jaw geometry.

**Example.** A 1.2 kg part is held by two pads ($n_c = 2$), $\mu = 0.4$, vertical acceleration of $a = 5\ \text{m/s}^2$ during motion, and $S = 2$:

$$F_g \ge \frac{1.2 \times (9.81 + 5.0) \times 2}{2 \times 0.4} \approx 44.4\ \text{N}$$

Real friction values for a specific pad and part material vary widely with contamination, temperature, and contact pressure, so the value above is illustrative and should be verified experimentally.

### Workflow Diagram

```mermaid
flowchart TD
    A[Object model: geometry, mass, CoM, friction] --> B[Sample candidate contact sets]
    B --> C[Compute normals, contact frames, grasp map G]
    C --> D{Force closure test}
    D -->|No| B
    D -->|Yes| E[Compute quality metrics: epsilon, volume, sigma_min, task q]
    E --> F[Apply feasibility filters: jaw width, reachability, collisions]
    F --> G[Rank grasps and select best]
    G --> H[Compute required grip force via force optimization]
    H --> I[Execute grasp and verify with sensing]
    I --> J{Slip or failure detected}
    J -->|Yes| K[Update friction estimate, regrasp or adjust force]
    J -->|No| L[Proceed with task]
    K --> B
```

### Planar Grasp Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300" width="520" height="300" font-family="sans-serif" font-size="12">
<text x="260" y="22" text-anchor="middle" font-size="14" font-weight="bold">Antipodal Contact and Friction Cones (svg_diagram)</text>
<polygon points="160,80 360,70 380,220 150,230" fill="#e8e0d0" stroke="#333" stroke-width="1.5" />
<text x="260" y="160" text-anchor="middle" fill="#555">Object</text>
<circle cx="155" cy="155" r="5" fill="#c0392b" />
<circle cx="370" cy="145" r="5" fill="#c0392b" />
<text x="120" y="150" fill="#c0392b">p1</text>
<text x="383" y="150" fill="#c0392b">p2</text>
<line x1="155" y1="155" x2="370" y2="145" stroke="#1f4e9c" stroke-dasharray="6,4" stroke-width="1.5" />
<text x="262" y="138" fill="#1f4e9c">contact line d</text>
<polygon points="155,155 75,105 75,205" fill="#f5b7b1" fill-opacity="0.6" stroke="#c0392b" />
<text x="60" y="255" fill="#c0392b">friction cone at p1</text>
<polygon points="370,145 450,95 450,195" fill="#f5b7b1" fill-opacity="0.6" stroke="#c0392b" />
<text x="385" y="255" fill="#c0392b">friction cone at p2</text>
<line x1="155" y1="155" x2="105" y2="155" stroke="#2c7a3f" stroke-width="2" />
<line x1="370" y1="145" x2="420" y2="145" stroke="#2c7a3f" stroke-width="2" />
<text x="260" y="285" text-anchor="middle" fill="#2c7a3f">Force closure if contact line lies inside both cones</text>
</svg>

### Implementation Example

The following Python script computes the Ferrari-Canny epsilon and volume metrics for a planar grasp with frictional point contacts. It builds the primitive edge wrenches with a linearized friction cone, forms the convex hull, and reports whether the grasp is force closure. It uses NumPy and SciPy (`scipy.spatial.ConvexHull` wraps Qhull). Torque is scaled by a characteristic length.

```python
import numpy as np
from scipy.spatial import ConvexHull

def planar_edge_wrenches(points, normals, mu, char_len):
    """
    points:  (k,2) contact positions in the object frame (origin at CoM)
    normals: (k,2) inward unit normals (pointing into the object)
    Returns the primitive wrenches (2 per contact for a planar cone),
    each as (fx, fy, tau/char_len).
    """
    wrenches = []
    for p, n in zip(points, normals):
        n = n / np.linalg.norm(n)
        t = np.array([-n[1], n[0]])                # tangent
        for s in (+1.0, -1.0):                     # two cone edges
            f = n + s * mu * t
            f = f / np.linalg.norm(f)              # unit normal-bounded scaling
            tau = p[0] * f[1] - p[1] * f[0]        # 2D cross product p x f
            wrenches.append([f[0], f[1], tau / char_len])
    return np.array(wrenches)

def grasp_quality(points, normals, mu, char_len=1.0):
    W = planar_edge_wrenches(np.asarray(points, float),
                             np.asarray(normals, float), mu, char_len)
    # Rank check: the wrenches must span R^3
    if np.linalg.matrix_rank(W, tol=1e-9) < 3:
        return {"force_closure": False, "epsilon": 0.0, "volume": 0.0}
    try:
        hull = ConvexHull(W)
    except Exception:
        return {"force_closure": False, "epsilon": 0.0, "volume": 0.0}
    # Qhull facet equations: a.x + b <= 0 inside; distance of origin = -b
    offsets = hull.equations[:, -1]                # b for each facet
    origin_inside = np.all(offsets < -1e-12)
    epsilon = float(np.min(-offsets)) if origin_inside else 0.0
    return {"force_closure": bool(origin_inside),
            "epsilon": epsilon,
            "volume": float(hull.volume)}

# --- Example: rectangular part 60 x 40 mm, three contacts ---
# Note: with two contacts the wrenches span only a lower-dimensional
# subspace in this L1 formulation with unit-magnitude edges, so a third
# contact is used to illustrate a full-rank planar grasp.
pts = np.array([[-0.030,  0.000],    # left face, mid-height
                [ 0.030,  0.010],    # right face, slightly high
                [ 0.000, -0.020]])   # bottom face
nrm = np.array([[ 1.0, 0.0],         # inward normals
                [-1.0, 0.0],
                [ 0.0, 1.0]])

for mu in (0.1, 0.3, 0.6):
    res = grasp_quality(pts, nrm, mu, char_len=0.035)
    print(f"mu={mu:.1f}  closure={res['force_closure']}  "
          f"epsilon={res['epsilon']:.4f}  volume={res['volume']:.4f}")
```

**Output** (illustrative only; exact numbers depend on the normalization, cone discretization, and characteristic length chosen):

```text
mu=0.1  closure=True  epsilon=0.0xxx
mu=0.3  closure=True  epsilon=0.1xxx
mu=0.6  closure=True  epsilon=0.2xxx
```

Trends to expect (qualitative): epsilon and volume increase as $\mu$ increases, because the friction cones widen and the wrench space grows. If contacts are moved so that the cones no longer positively span the wrench space (for example all three contacts on nearly parallel faces), the hull no longer encloses the origin and `force_closure` becomes `False`.

**Implementation notes**

- The script normalizes each edge force to unit magnitude, which corresponds to a bound on total force magnitude rather than on the normal component alone. A more standard convention scales edges to unit normal component (as in the earlier cone-edge formula). Either is acceptable as long as it is applied consistently, because $\epsilon$ values are only comparable within one convention.
- For 3D grasps, replace the planar cross product with $p \times f$, use the 6D wrench $(f, \tau/\ell)$, and use $m \ge 8$ cone edges per contact. Qhull in 6D with hundreds of points can be slow, so a specialized library or sampling-based approximation may be preferred.
- Established libraries and simulators exist for analytical grasp analysis (for example GraspIt!, and the grasp-analysis tools in robotics toolboxes). Their features and APIs vary by version, so consult current documentation.

### Robustness, Uncertainty, and Practical Corrections

Analytical metrics assume exact geometry and friction. Real systems need margins:

| Uncertainty | Effect on the grasp | Handling |
| --- | --- | --- |
| Object pose error | Contacts land at unintended points, normals differ | Use ICRs, evaluate $\epsilon$ over perturbed contacts, use compliant or self-centering jaws |
| Friction coefficient variation | Cone width changes | Design with a lower bound $\mu_{min}$, and validate by pull or slip tests |
| Center-of-mass error | Unexpected gravity torque | Include CoM uncertainty bounds in the task wrench set |
| Contact compliance | Effective contact area and torsional capacity differ from rigid model | Use soft-finger models, calibrate pad stiffness |
| Dynamic loads | Inertial wrenches exceed static assumptions | Include peak acceleration in the task wrench space, add safety factor |
| Sensor noise in normals | Antipodal test errors | Smooth surface estimates, require angular margin |

A common robust score is the expected or minimum quality over sampled perturbations $\delta$ of contact positions and friction:

$$Q_{robust} = \mathbb{E}_{\delta}\left[\epsilon(\text{grasp} + \delta)\right] \quad \text{or} \quad \min_{\delta}\, \epsilon(\text{grasp} + \delta)$$

The expectation form is a Monte Carlo estimate, and the minimum form is more conservative. [Inference] Which is preferable depends on the cost of failure and on how well the perturbation distribution matches reality.

### Relation to Learned Grasp Planners

Modern data-driven planners often use analytical metrics (such as $\epsilon$ or antipodal margin) to **label** simulated grasps for training, or use analytical synthesis as a candidate generator followed by a learned ranker. Analytical methods provide interpretability, physically grounded guarantees under stated assumptions, and no need for training data, but they depend on accurate models and can be slower for complex objects. Learned methods handle partial observations and unknown objects but offer weaker guarantees. Hybrid pipelines are common in practice.

### Design Checklist

- Choose a contact model (PCWF or soft-finger) that matches the pad hardware.
- Use a conservative friction value from measurements, with a safety factor on grip force.
- Confirm force closure with margin (reduced friction angle, ICRs) before ranking by quality.
- Document the metric convention (force bound type, cone discretization, torque length scale).
- Rank grasps using a task-relevant metric (task wrench space) when the loads are known.
- Filter by jaw stroke, reachability, and collisions before final selection.
- Compute the minimum required grip force by optimization, and confirm it is within actuator and part-damage limits.
- Validate with physical slip and drop tests under peak acceleration.
- Monitor grasp state at runtime (finger position, motor current, tactile or slip sensing) and re-grasp on failure.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Planner reports force closure but part slips | Friction overestimated; dynamic loads not modeled | Use measured lower-bound $\mu$; include inertial wrenches; increase safety factor |
| Part rotates about the jaw axis | Contact near or on the axis with no torsional capacity, CoM offset | Move contacts closer to CoM; use larger or soft pads; add form-fit jaws |
| Epsilon differs between tools or runs | Different torque length scale, force bound, or cone discretization | Standardize conventions and report them |
| Hull computation fails or is slow | Degenerate (low-rank) wrench set, too many primitives in 6D | Check rank, reduce cone edges, add contacts, use sampling-based estimate |
| High-quality grasp not executable | Ignored jaw stroke, collision, or reachability | Apply feasibility filters before or during ranking |
| Grasp fails after small pose error | Metric evaluated only at nominal pose | Use ICRs or robust metric over perturbations |
| Delicate part damaged | Grip force set only from slip requirement | Bound force by part strength; use softer pads or wider contact area |

**Key Points**

- Analytical grasp synthesis builds on the contact model, the grasp map $w = Gf$, and the force-closure test that the origin lies in the interior of the wrench set.
- Force closure is binary. Quality metrics such as the Ferrari-Canny $\epsilon$ (worst-case resistible wrench), the volume metric, task-oriented scores, and $\sigma_{min}(G)$ rank grasps.
- Metric values depend on conventions (force normalization, torque length scale, cone discretization), so compare only within a consistent convention.
- Antipodal analysis is the workhorse for parallel-jaw grippers. Independent contact regions add tolerance to placement error, and form closure supports fixtures and clamps.
- Required grip force follows from friction and load, $F_g \ge m(g+a)S/(n_c\mu)$ for a simple friction grip, but measured friction and dynamic loads must be verified experimentally.
- Real systems require robustness margins for pose, friction, and CoM uncertainty, plus runtime monitoring and re-grasp strategies.

**Conclusion**

Grasp quality metrics and analytical grasp synthesis turn contact mechanics into quantitative tools for choosing where and how hard to grip. By modeling contacts and friction, constructing the grasp wrench space, and scoring it with worst-case, average, or task-specific metrics, engineers can select finger placements, specify pad materials, and size grip forces before a gripper touches a part. Reliable deployment combines these analytical results with conservative friction estimates, uncertainty-aware evaluation, feasibility filtering, and sensing-based verification.

**Related Topics**

- Independent contact regions and robust grasp planning under pose uncertainty
- Soft-finger and compliant contact modeling, including torsional friction
- Task-oriented grasp planning and task wrench space construction
- Multi-fingered hand kinematics, hand Jacobian, and synergy-based synthesis
- Fixture design and form-closure workholding
- Force optimization for grasp force distribution (LP, SOCP, and QP formulations)
- Tactile sensing and slip detection for grasp monitoring
- Data-driven grasp synthesis and analytical-metric labeling of datasets
- Suction and hybrid grasp modeling with distributed contact wrenches
- Regrasping, in-hand manipulation, and grasp stability under dynamic loads
## Workspace and Reachability Analysis


### Overview and Motivation

The **workspace** of a robot is the set of end-effector (tool center point, TCP) poses that the mechanism can attain. **Reachability analysis** is the family of methods that compute, approximate, query, and optimize that set, usually under real constraints such as joint limits, collisions, payload, and task requirements.

Workspace analysis matters at several stages of a robotics project:

- **Robot selection:** choose a model or kinematic architecture whose reach envelope covers the task.
- **Workcell layout:** decide where to place the base, fixtures, conveyors, and parts.
- **Motion planning feasibility:** pre-filter goals that no inverse kinematics (IK) solver can achieve.
- **Mechanism design:** tune link lengths, joint ranges, and offsets to maximize useful reach.
- **Runtime checks:** reject or re-project infeasible commands in teleoperation, grasp planning, and task planners.

**Key Points**

- Workspace is a property of the forward kinematics map and the constraint set, not of the controller.
- Reaching a position and reaching a full pose (position and orientation) are different questions with very different answers.
- Boundaries of the workspace correspond to kinematic singularities, so workspace and singularity analysis are tightly linked.
- Practical workspace is a strict subset of the theoretical workspace once limits and collisions apply.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| Joint space $\mathcal{Q}$ | Set of admissible joint vectors $q \in \mathbb{R}^n$ after joint limits |
| Task space | Space of end-effector poses, usually $SE(3)$ for spatial tasks or $SE(2)$ for planar ones |
| Reachable workspace $W_R$ | Positions the TCP can attain with at least one orientation |
| Dexterous workspace $W_D$ | Positions the TCP can attain with every orientation in a specified set (often all of $SO(3)$) |
| Constant-orientation workspace $W_C(R)$ | Positions reachable while holding a fixed orientation $R$ |
| Orientation workspace $W_O(p)$ | Orientations attainable at a fixed position $p$ |
| Practical (usable) workspace | Reachable set after joint limits, self-collision, environment collision, payload, and accuracy constraints |
| Reachability map | Discretized representation of the workspace storing a per-cell quality measure |
| Inverse reachability map | Representation of the set of base poses from which a given end-effector pose is reachable |

The following inclusion holds by definition: $W_D \subseteq W_R$. For many arms with fewer than six degrees of freedom (DoF), $W_D$ is empty or degenerate when the full orientation set is required.

```mermaid
flowchart LR
    A["Joint space Q"] -->|"forward kinematics f(q)"| B["Task space SE(3)"]
    B --> C["Reachable workspace"]
    C -->|"subset"| D["Dexterous workspace"]
    C -->|"slice at fixed R"| E["Constant-orientation workspace"]
    C -->|"apply constraints"| F["Practical workspace"]
    F --> G["Joint limits, collisions, payload, accuracy"]
```

---

### Mathematical Formulation

Let the forward kinematics map be

$$f : \mathcal{Q} \subseteq \mathbb{R}^n \rightarrow SE(3), \qquad q \mapsto T(q) = \begin{bmatrix} R(q) & p(q) \\ 0 & 1 \end{bmatrix}$$

The reachable workspace is the image of the position part:

$$W_R = \{\, p \in \mathbb{R}^3 \mid \exists\, q \in \mathcal{Q} : p = p(q) \,\}$$

The orientation workspace at a position $p$ is:

$$W_O(p) = \{\, R \in SO(3) \mid \exists\, q \in \mathcal{Q} : p(q) = p,\ R(q) = R \,\}$$

The dexterous workspace for a target orientation set $\mathcal{R}$ is:

$$W_D(\mathcal{R}) = \{\, p \in W_R \mid \mathcal{R} \subseteq W_O(p) \,\}$$

A common scalar summary is the **reachability index** at a position $p$ (the fraction of sampled orientations that are attainable):

$$I_R(p) = \frac{\left|\{\, R_k \in \mathcal{R}_{s} : R_k \in W_O(p) \,\}\right|}{\left|\mathcal{R}_{s}\right|} \in [0,1]$$

Here $\mathcal{R}_s$ is a finite sample of orientations. The index is 0 outside $W_R$ and 1 on $W_D$ (up to sampling resolution).

---

### Boundaries, Singularities, and Topology

#### Jacobian Rank and Workspace Boundaries

For a map $f$ with Jacobian $J(q)$, interior points of the image are regular values, so points on the boundary of the workspace image must come from configurations where $J$ loses rank. For a non-redundant arm where $J$ is square, boundary candidates satisfy:

$$\det J(q) = 0$$

For redundant arms, use the rank condition on the $m \times n$ Jacobian:

$$\det\left(J(q)\,J(q)^{T}\right) = 0$$

**Important caveat:** singular configurations are *necessary* but not *sufficient* conditions for boundary points. Some singular images lie in the interior of the workspace, producing internal singular surfaces rather than true boundaries.

#### Boundary Types

- **External boundary:** separates reachable from unreachable space (for example, the fully stretched arm).
- **Internal boundary or void:** a hole inside the workspace (for example, the unreachable region near the base of a 2R arm when links differ in length).
- **Joint-limit boundary:** produced by limits rather than by singularities.
- **Cusps and nodes:** points where branches of the boundary meet, relevant to cuspidal robots.

#### Aspects and Connectivity

The IK solution set splits into **aspects**, which are connected regions of joint space free of singularities. Two IK solutions in different aspects cannot be connected without crossing a singularity. A robot is **cuspidal** if it can change IK solution branches without crossing a singularity (studied by Wenger and others). For cuspidal robots, "reachable" does not imply "reachable along a continuous singularity-free path from the current configuration."

---

### Analytic Workspaces of Canonical Architectures

#### Planar 2R Arm

Link lengths $l_1, l_2$ with unlimited joint ranges give an annulus:

$$|l_1 - l_2| \le \sqrt{x^2 + y^2} \le l_1 + l_2$$

Its Jacobian determinant is

$$\det J = l_1 l_2 \sin\theta_2$$

so singularities occur at $\theta_2 = 0$ (outer boundary) and $\theta_2 = \pm\pi$ (inner boundary). For $l_1 = 1.0$ and $l_2 = 0.6$:

- Outer radius is $1.6$ and inner radius is $0.4$.
- Area is $\pi(1.6^2 - 0.4^2) = 2.4\pi \approx 7.54$ in squared length units.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 480" width="520" height="480" role="img">
<title>2R Planar Arm Workspace (svg_diagram)</title>
<text x="260" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">2R Planar Arm Workspace (svg_diagram)</text>
<line x1="70" y1="235" x2="430" y2="235" stroke="currentColor" stroke-opacity="0.35" stroke-width="1" />
<line x1="250" y1="55" x2="250" y2="415" stroke="currentColor" stroke-opacity="0.35" stroke-width="1" />
<path d="M 90 235 a 160 160 0 1 0 320 0 a 160 160 0 1 0 -320 0 Z M 210 235 a 40 40 0 1 0 80 0 a 40 40 0 1 0 -80 0 Z" fill="#4c8bf5" fill-opacity="0.25" fill-rule="evenodd" stroke="#4c8bf5" stroke-width="2" />
<text x="250" y="66" text-anchor="middle" font-size="12" fill="currentColor">outer boundary: theta2 = 0 (arm stretched)</text>
<text x="250" y="239" text-anchor="middle" font-size="11" fill="currentColor">void</text>
<line x1="250" y1="235" x2="326.6" y2="170.7" stroke="#e8590c" stroke-width="5" stroke-linecap="round" />
<line x1="326.6" y1="170.7" x2="326.6" y2="110.7" stroke="#2f9e44" stroke-width="5" stroke-linecap="round" />
<circle cx="250" cy="235" r="6" fill="currentColor" />
<circle cx="326.6" cy="170.7" r="5" fill="currentColor" />
<circle cx="326.6" cy="110.7" r="5" fill="#c92a2a" />
<text x="274" y="182" font-size="12" fill="currentColor">l1</text>
<text x="334" y="144" font-size="12" fill="currentColor">l2</text>
<rect x="60" y="428" width="14" height="10" fill="#4c8bf5" fill-opacity="0.35" stroke="#4c8bf5" />
<text x="82" y="437" font-size="12" fill="currentColor">Reachable region: 0.4 &lt;= r &lt;= 1.6 (l1 = 1.0, l2 = 0.6, full joint ranges)</text>
<text x="60" y="456" font-size="12" fill="currentColor">Inner boundary (void edge): theta2 = +/- pi (arm folded)</text>
<text x="60" y="474" font-size="12" fill="currentColor">Sample configuration shown: q1 = 40 deg, q2 = 50 deg</text>
</svg>

Because the 2R arm has only two DoF, it cannot control the three planar pose variables $(x, y, \phi)$, so its dexterous workspace over all end-effector orientations is empty.

#### Planar 3R Arm

With full joint ranges and link lengths $l_1, l_2, l_3$, the position workspace is again an annulus:

$$r_{\max} = l_1 + l_2 + l_3, \qquad r_{\min} = \max\left(0,\ 2\,l_{\max} - (l_1 + l_2 + l_3)\right)$$

The extra DoF lets the arm control orientation $\phi$. The dexterous workspace is a smaller annulus whose outer radius is reduced, because full orientation control at a point requires the wrist-side links to fold back without hitting the boundary.

#### Spatial 3-DoF Articulated Arm (RRR, Shoulder-Elbow)

For shoulder-to-elbow length $l_2$ and elbow-to-wrist length $l_3$ with unrestricted joints and no offsets, the wrist-center workspace is a spherical shell centered at the shoulder:

$$|l_2 - l_3| \le \|p_w - p_s\| \le l_2 + l_3, \qquad V = \tfrac{4}{3}\pi\left(R^3 - r^3\right)$$

For $l_2 = 0.425$ and $l_3 = 0.392$, the ideal volume is approximately $2.28\ \text{m}^3$. Real joint limits, base occlusion, and link thickness reduce this considerably.

#### Wrist-Partitioned 6R Arms

For a 6-DoF arm with a spherical wrist (three wrist axes intersecting at a point), kinematics decouple:

1. The first three joints position the **wrist center** $p_w$. Its workspace is the 3-DoF arm workspace above.
2. The wrist joints provide orientation at any reachable wrist center, subject to wrist joint limits and singularities (for example, wrist alignment when the middle wrist joint is at zero).
3. A tool offset $d_t$ along the tool axis shifts the TCP away from $p_w$, so TCP reachability is smaller than wrist-center reachability for many orientations.

This decoupling gives a fast, analytic IK-based reachability test for the position part. Arms with offset (non-spherical) wrists, such as many collaborative robots, do not decouple this way, and numerical or closed-form-by-model methods are used instead.

#### Other Common Architectures

| Architecture | Reachable workspace shape (idealized) |
| --- | --- |
| Cartesian / gantry (PPP) | Rectangular box |
| Cylindrical (RPP) | Hollow cylinder segment |
| Spherical (RRP) | Hollow spherical shell segment |
| SCARA (RRP + wrist roll) | Annular sector extruded along the vertical axis |
| Articulated 6R | Approximately a spherical shell with voids and limit-induced cut-outs |

---

### Performance Measures Over the Workspace

Reachability alone says nothing about how *well* a pose can be attained. Quality measures are evaluated per configuration and aggregated per workspace region.

**Yoshikawa manipulability** (velocity transmission volume):

$$w(q) = \sqrt{\det\left(J(q)\,J(q)^{T}\right)}$$

For the planar 2R arm, $w = l_1 l_2 |\sin\theta_2|$, which vanishes at the workspace boundaries.

**Condition number** and **local conditioning index**:

$$\kappa(J) = \frac{\sigma_{\max}(J)}{\sigma_{\min}(J)}, \qquad \text{LCI} = \frac{1}{\kappa(J)} \in [0, 1]$$

An LCI of 1 means isotropic transmission. Mixed units in $J$ (meters per radian for translation, unitless for rotation) make $\kappa$ of the full $6 \times n$ Jacobian dimensionally inconsistent, so analysts often use only the position block or normalize with a characteristic length.

**Global conditioning index** (Gosselin and Angeles) over a workspace region $W$:

$$\text{GCI} = \frac{\int_W \frac{1}{\kappa(J)}\, dW}{\int_W dW}$$

**Dexterity index:** fraction of sampled orientations attainable at a position, equivalent to the reachability index $I_R(p)$ defined above.

**Other practical measures:**

- Distance to the nearest joint limit (joint-limit margin).
- Minimum distance to singularity (for example, $\sigma_{\min}(J)$).
- Static force capacity or payload capacity (depends on the torque model).
- Distance to collision (clearance).

---

### Computational Methods

| Method | Idea | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Forward sampling (Monte Carlo) | Sample $q$ uniformly, apply forward kinematics, aggregate poses | Simple, any kinematic structure, no IK needed | Non-uniform task-space density, needs many samples for 6D coverage, holes from sparse sampling |
| Grid discretization with IK test | Test each cell or pose with an IK solver | Accurate per-pose answer, uniform coverage | Expensive, numeric IK can give false negatives |
| Jacobian-based boundary tracing | Solve $\det J = 0$ and map to task space | Exact boundary geometry, small output | Complex for 6-DoF, finding all roots is hard, includes internal singular surfaces |
| Geometric / analytic | Closed-form shell and sphere intersections | Exact, fast | Only for special architectures |
| Interval analysis | Subdivide the space and certify cells | Guaranteed inner and outer bounds | Computationally heavy, scales poorly with DoF |
| Convex hull / alpha shape | Wrap sampled points | Compact envelope representation | Convex hull overestimates for non-convex workspaces, alpha shape needs tuning |
| Learned models | Train a classifier or implicit function on samples | Fast queries once trained | [Inference] Accuracy near boundaries depends on training data, no formal guarantees |

#### Forward Sampling: Density Bias

For uniform joint-space sampling, the density of image points in task space is proportional to $1/|\det J|$ where $J$ is square. The density therefore grows without bound near singular boundaries and is comparatively sparse in well-conditioned interior regions. Occupancy-based volume estimates computed this way must account for this, either by using enough samples that every cell is hit or by switching to IK-based verification.

#### IK-Based Reachability

For a target pose $T^*$, the pose is reachable if there exists $q \in \mathcal{Q}$ with $f(q) = T^*$. Options:

- **Analytic IK:** exact and fast when available (wrist-partitioned arms, planar arms).
- **Numerical IK (damped least squares, Newton-Raphson, or optimization-based):** general but local. A failure can mean "unreachable" or "converged to a local minimum," so multiple random restarts are standard.
- **Redundant arms:** the IK existence test must also respect joint limits and collision constraints, turning it into constrained optimization.

---

### Parallel Manipulators

For a parallel mechanism with legs $i = 1, \dots, m$, leg $i$ connects base anchor $b_i$ to platform anchor $a_i$ (expressed in the platform frame). For a platform pose $(p, R)$, the leg vector and length are:

$$\ell_i = p + R\,a_i - b_i, \qquad \rho_i = \|\ell_i\|$$

Actuator stroke limits $\rho_{\min,i} \le \rho_i \le \rho_{\max,i}$ combine into the constraint

$$\rho_{\min,i} \le \|p - c_i(R)\| \le \rho_{\max,i}, \qquad c_i(R) = b_i - R\,a_i$$

Thus, for a **fixed orientation** $R$, the constant-orientation workspace is the intersection of $m$ spherical shells centered at the points $c_i(R)$. For planar mechanisms such as 3-RPR, the shells become circular annuli.

Additional constraints that shrink the workspace of parallel robots:

- Passive joint angle limits (spherical or universal joints).
- Leg-to-leg and leg-to-platform interference.
- **Parallel (type II) singularities**, where the platform gains uncontrolled motion, often inside the nominal workspace.

Workspace of parallel robots is usually computed by discretizing position (and orientation) and testing constraints per pose, by geometric intersection for constant orientation, or by interval analysis for guaranteed results. Parallel robots have non-trivial dependence on orientation, so reporting the workspace together with the orientation range (inclusive versus total orientation workspace) is essential.

---

### Mobile Manipulators and Base Placement

For an arm on a mobile base, the question becomes: from which base poses is a given set of end-effector goals reachable?

**Inverse reachability map:** given a reachability map expressed relative to the base frame, a goal pose $T_g$ in the world frame yields candidate base poses by composing the inverse of each reachable relative pose with the goal:

$$T_{\text{base}} = T_g \, \left(T_{\text{rel}}\right)^{-1}, \qquad T_{\text{rel}} \in \text{reachable set}$$

Typical use:

1. Precompute a reachability map for the arm in its own base frame.
2. For each task goal, transform the map to obtain a distribution over base poses.
3. Intersect or rank base poses over several goals, then filter by navigability and collision.
4. Hand the best candidates to the navigation stack.

---

### Practical Constraints

- **Joint limits:** often the dominant factor reducing the workspace of real arms. Joint limits can also create disconnected workspace regions.
- **Self-collision:** the arm body blocks its own folded configurations, enlarging the central void.
- **Environment collision:** tables, fixtures, and walls cut away reachable regions. Reachability should be recomputed per workcell, not once per robot.
- **Tool geometry:** end effectors with offsets or large bodies change both the TCP location and the collision envelope.
- **Payload:** torque limits shrink the usable region at extended reach. Rated payload is typically specified at a reference extension, and behavior at the boundary varies by manufacturer.
- **Accuracy and repeatability:** error amplification near singularities makes boundary poses unsuitable for precision tasks even when kinematically reachable.
- **Orientation requirements:** tasks such as drilling, welding, or grasping from above need specific approach directions, so the relevant set is a task-specific slice of the workspace.

---

### System Architecture of a Reachability Analysis Service

A reusable reachability component in a robotics software stack usually separates model loading, sampling, evaluation, storage, and query.

```mermaid
flowchart TD
    M["Robot model: URDF or DH parameters"] --> L["Limits: joints, collisions, tool, payload"]
    L --> S["Sampling: joint-space or task-space grid"]
    S --> E["Evaluation: FK, IK, Jacobian metrics"]
    E --> V["Aggregation: voxel map, reachability index"]
    V --> Q["Query: is pose reachable, best base pose"]
    V --> R["Reports: envelope, heat map, coverage"]
    Q --> W["Workcell design decisions"]
    R --> W
    W -->|"revise layout or robot"| M
```

**Design guidance:**

- Store maps as sparse voxel grids or octrees keyed by integer voxel indices. Dense arrays are wasteful, since the reachable region is a thin shell in a larger bounding box.
- Keep the map in the robot base frame and apply rigid transforms at query time. This makes the same map reusable across mounting poses.
- Persist the map together with the robot model hash, joint limits, tool transform, and sampling parameters so stale maps are detectable.
- Expose a query API such as `is_reachable(pose)`, `reachability_index(position)`, and `best_base_poses(goals)`, and keep sampling code separate from query code.
- Treat map-based answers as heuristics for pre-filtering. Confirm final feasibility with the real IK solver and collision checker before commanding motion.

---

### Implementation Examples

All examples use NumPy (and SciPy for one helper). Behavior may vary with library versions, and parameters should be tuned for the robot and task at hand.

#### Example 1: Analytic Workspace Mask for a Planar 2R Arm with Joint Limits

```python
import numpy as np

def wrap(a):
    """Wrap angles into [-pi, pi)."""
    return (a + np.pi) % (2 * np.pi) - np.pi

def reachable_mask_2r(X, Y, l1, l2, q1_lim, q2_lim):
    """
    Boolean mask of grid points reachable by a planar 2R arm.
    Limits must lie within [-pi, pi] for the wrapped comparison to be valid.
    """
    r2 = X**2 + Y**2
    c2 = (r2 - l1**2 - l2**2) / (2 * l1 * l2)
    feasible = np.abs(c2) <= 1.0              # inside the annulus
    c2 = np.clip(c2, -1.0, 1.0)

    mask = np.zeros_like(X, dtype=bool)
    for sign in (+1.0, -1.0):                 # two elbow branches
        q2 = sign * np.arccos(c2)
        q1 = np.arctan2(Y, X) - np.arctan2(l2 * np.sin(q2), l1 + l2 * np.cos(q2))
        q1w, q2w = wrap(q1), wrap(q2)
        in_limits = (
            (q1w >= q1_lim[0]) & (q1w <= q1_lim[1]) &
            (q2w >= q2_lim[0]) & (q2w <= q2_lim[1])
        )
        mask |= feasible & in_limits
    return mask

l1, l2 = 1.0, 0.6
dx = 0.005
xs = np.arange(-2.0, 2.0, dx)
X, Y = np.meshgrid(xs, xs)

full = reachable_mask_2r(X, Y, l1, l2, (-np.pi, np.pi), (-np.pi, np.pi))
print("area, full ranges  :", full.sum() * dx**2)   # approaches 2.4*pi ~ 7.54 as dx -> 0

limited = reachable_mask_2r(
    X, Y, l1, l2,
    q1_lim=(-np.pi / 2, np.pi / 2),
    q2_lim=(0.0, np.deg2rad(150)),
)
print("area, limited      :", limited.sum() * dx**2)
```

#### Example 2: Serial Chain Model, Vectorized Forward Kinematics, and Jacobian

```python
import numpy as np
from scipy.spatial import cKDTree

def dh_matrix(a, alpha, d, theta):
    ca, sa = np.cos(alpha), np.sin(alpha)
    ct, st = np.cos(theta), np.sin(theta)
    return np.array([
        [ct, -st * ca,  st * sa, a * ct],
        [st,  ct * ca, -ct * sa, a * st],
        [0.0,      sa,       ca,      d],
        [0.0,     0.0,      0.0,    1.0],
    ])

class SerialChain:
    """All-revolute chain described by standard DH rows (a, alpha, d, theta_offset)."""
    def __init__(self, dh_params, q_min, q_max):
        self.dh = np.asarray(dh_params, dtype=float)
        self.q_min = np.asarray(q_min, dtype=float)
        self.q_max = np.asarray(q_max, dtype=float)
        self.n = len(self.dh)

    def fk_frames(self, q):
        T = np.eye(4)
        frames = [T.copy()]
        for (a, alpha, d, off), qi in zip(self.dh, q):
            T = T @ dh_matrix(a, alpha, d, qi + off)
            frames.append(T.copy())
        return frames

    def fk(self, q):
        return self.fk_frames(q)[-1]

    def jacobian(self, q):
        frames = self.fk_frames(q)
        p_e = frames[-1][:3, 3]
        J = np.zeros((6, self.n))
        for i in range(self.n):                # revolute axis i is z of frame i
            z = frames[i][:3, 2]
            p = frames[i][:3, 3]
            J[:3, i] = np.cross(z, p_e - p)
            J[3:, i] = z
        return J

def yoshikawa(J):
    return float(np.sqrt(max(np.linalg.det(J @ J.T), 0.0)))

def fk_batch(chain, Q):
    """Vectorized FK for an (N, n) array of joint vectors -> (N, 4, 4)."""
    N = Q.shape[0]
    T = np.broadcast_to(np.eye(4), (N, 4, 4)).copy()
    for i, (a, alpha, d, off) in enumerate(chain.dh):
        th = Q[:, i] + off
        ct, st = np.cos(th), np.sin(th)
        ca, sa = np.cos(alpha), np.sin(alpha)
        A = np.zeros((N, 4, 4))
        A[:, 0, 0] = ct;  A[:, 0, 1] = -st * ca; A[:, 0, 2] = st * sa;  A[:, 0, 3] = a * ct
        A[:, 1, 0] = st;  A[:, 1, 1] = ct * ca;  A[:, 1, 2] = -ct * sa; A[:, 1, 3] = a * st
        A[:, 2, 1] = sa;  A[:, 2, 2] = ca;       A[:, 2, 3] = d
        A[:, 3, 3] = 1.0
        T = T @ A
    return T

# UR5-style standard DH parameters (model-specific values; verify against the datasheet).
# Sampling [-pi, pi] covers the same geometry as +/-2*pi for unlimited revolute joints.
ur5_like = SerialChain(
    dh_params=[( 0.0,      np.pi / 2, 0.089159, 0.0),
               (-0.425,    0.0,       0.0,      0.0),
               (-0.39225,  0.0,       0.0,      0.0),
               ( 0.0,      np.pi / 2, 0.10915,  0.0),
               ( 0.0,     -np.pi / 2, 0.09465,  0.0),
               ( 0.0,      0.0,       0.0823,   0.0)],
    q_min=[-np.pi] * 6,
    q_max=[ np.pi] * 6,
)
```

#### Example 3: Voxel Reachability Map with Directional Reachability Index

This map stores, per voxel, the fraction of sampled tool approach directions (the tool $z$-axis) that were hit. It ignores roll about the approach axis, a common simplification for symmetric tools.

```python
def fibonacci_sphere(n):
    i = np.arange(n) + 0.5
    phi = np.arccos(1 - 2 * i / n)
    theta = np.pi * (1 + 5 ** 0.5) * i
    return np.stack([np.cos(theta) * np.sin(phi),
                     np.sin(theta) * np.sin(phi),
                     np.cos(phi)], axis=1)

def reachability_map(chain, n_samples=2_000_000, voxel=0.1, n_dirs=32,
                     chunk=200_000, seed=0):
    """
    Returns (centers, index): voxel centers in the base frame and the fraction
    of approach-direction bins observed in each voxel.
    """
    assert n_dirs <= 256
    SHIFT = 512                                   # voxel indices must fit in 10 bits
    rng = np.random.default_rng(seed)
    tree = cKDTree(fibonacci_sphere(n_dirs))
    seen = np.empty(0, dtype=np.int64)

    for _ in range(0, n_samples, chunk):
        Q = rng.uniform(chain.q_min, chain.q_max, size=(chunk, chain.n))
        T = fk_batch(chain, Q)
        vox = np.floor(T[:, :3, 3] / voxel).astype(np.int64) + SHIFT
        assert vox.min() >= 0 and vox.max() < 1024
        _, d = tree.query(T[:, :3, 2])            # nearest direction bin of tool z-axis
        key = ((((vox[:, 0] \<\< 10) | vox[:, 1]) << 10 | vox[:, 2]) << 8) | d.astype(np.int64)
        seen = np.union1d(seen, np.unique(key))   # unique (voxel, direction) pairs

    vkeys, cnt = np.unique(seen \>\> 8, return_counts=True)
    vz = vkeys & 1023
    vy = (vkeys >> 10) & 1023
    vx = (vkeys >> 20) & 1023
    centers = (np.stack([vx, vy, vz], axis=1) - SHIFT + 0.5) * voxel
    return centers, cnt / n_dirs

centers, index = reachability_map(ur5_like)
print("occupied voxels:", len(centers))
print("max / mean reachability index:", index.max(), index.mean())
```

**Sampling budget:** the number of (voxel, direction) cells scales as roughly (workspace volume divided by voxel volume) multiplied by `n_dirs`. A reachability index computed from too few samples underestimates true coverage. Increase `n_samples`, enlarge `voxel`, or reduce `n_dirs` until the index stops changing, or switch to IK-based verification.

#### Example 4: IK-Based Reachability Test (Damped Least Squares with Restarts)

```python
def pose_error(T_cur, T_des):
    """6-vector [position error, orientation error as axis*angle in the base frame]."""
    e_p = T_des[:3, 3] - T_cur[:3, 3]
    R_err = T_des[:3, :3] @ T_cur[:3, :3].T
    cos_t = np.clip((np.trace(R_err) - 1.0) / 2.0, -1.0, 1.0)
    theta = np.arccos(cos_t)
    if theta < 1e-9:
        e_o = np.zeros(3)
    else:   # numerically ill-conditioned as theta approaches pi; acceptable for a teaching example
        axis = np.array([R_err[2, 1] - R_err[1, 2],
                         R_err[0, 2] - R_err[2, 0],
                         R_err[1, 0] - R_err[0, 1]]) / (2.0 * np.sin(theta))
        e_o = axis * theta
    return np.concatenate([e_p, e_o])

def ik_dls(chain, T_des, q0, iters=200, lam=0.05, tol_p=1e-4, tol_o=1e-3):
    q = q0.copy()
    for _ in range(iters):
        e = pose_error(chain.fk(q), T_des)
        if np.linalg.norm(e[:3]) < tol_p and np.linalg.norm(e[3:]) < tol_o:
            return q, True
        J = chain.jacobian(q)
        dq = J.T @ np.linalg.solve(J @ J.T + lam**2 * np.eye(6), e)
        q = np.clip(q + dq, chain.q_min, chain.q_max)
    return q, False

def is_reachable(chain, T_des, restarts=10, rng=None):
    rng = rng or np.random.default_rng()
    for _ in range(restarts):
        q0 = rng.uniform(chain.q_min, chain.q_max)
        q, ok = ik_dls(chain, T_des, q0)
        if ok:
            return True, q
    return False, None

# Self-consistency check: a pose generated by FK must be found reachable.
rng = np.random.default_rng(1)
q_true = rng.uniform(ur5_like.q_min, ur5_like.q_max)
T_goal = ur5_like.fk(q_true)
ok, q_found = is_reachable(ur5_like, T_goal, restarts=20, rng=rng)
print("reachable:", ok)
```

**Output**

- Example 1 prints a full-range area approaching $2.4\pi \approx 7.54$ as the grid step shrinks, and a smaller area when limits are applied (exact values depend on `dx`).
- Example 3 prints the number of occupied voxels and index statistics. These values depend on the sampling budget, voxel size, direction bins, and DH parameters, so they are not fixed constants.
- Example 4 should print `reachable: True` for a pose produced by forward kinematics. A `False` result for such a pose indicates solver non-convergence, not unreachability, which illustrates why restarts are needed.

---

### Validation and Common Pitfalls

- **Compare against ground truth:** check computed envelopes against manufacturer reach diagrams and, where possible, against measurements on the physical robot. [Inference] Simulation and datasheet envelopes can differ because of joint-limit conventions, tool definitions, and rounding.
- **Frame and convention errors:** DH conventions (standard versus modified), tool-frame offsets, and base-frame placement are frequent sources of silently wrong maps.
- **Rotation sampling:** uniform sampling of Euler angles over-samples near gimbal poles. Use approach-direction sphere sampling (as above) or low-discrepancy sampling of $SO(3)$.
- **Treating the sampled hull as the workspace:** the convex hull of reachable points fills internal voids and concave regions, overstating usable reach.
- **False negatives from numerical IK:** always use multiple restarts, and consider analytic IK where it exists.
- **Singularity proximity:** a pose that is formally reachable but within a small neighborhood of a singularity may be unusable for control or precision.
- **Stale maps:** recompute after any change to joint limits, tool, mounting, or environment.
- **Discretization effects:** very thin reachable regions (for example, near $r_{\min}$ or $r_{\max}$) can vanish at coarse voxel sizes.

---

**Key Points**

- Workspace is the image of the forward kinematics map over the admissible joint set. Boundaries arise from singularities and joint limits.
- Distinguish reachable, dexterous, constant-orientation, and practical workspaces, since they answer different questions.
- Quality measures (manipulability, condition number, global conditioning index) complement binary reachability.
- Sampling-based maps are general but biased and sparse. IK-based tests are accurate but cost more. Analytic methods are exact only for special architectures.
- Parallel mechanisms reduce to intersections of spherical shells for a fixed orientation, plus singularity and interference constraints.
- For mobile manipulators, inverse reachability maps convert goal poses into candidate base poses.
- Treat map results as pre-filters, and confirm with real IK and collision checking.

**Conclusion**

Workspace and reachability analysis connects the geometry of a mechanism to practical engineering decisions: which robot to buy, where to mount it, and which goals a planner should even attempt. A sound approach combines analytic insight (annuli, shells, singular boundaries) with computational maps (voxel grids, reachability indices, inverse reachability) and validates the result against constraints and measurements from the real system.

**Related Topics**

- Forward and inverse kinematics (analytic and numerical solvers)
- Jacobian analysis, singularities, and manipulability ellipsoids
- Redundancy resolution and null-space optimization
- Cuspidal robots and IK solution branch connectivity
- Kinematic design optimization of link lengths and joint ranges
- Collision checking and signed distance fields for practical workspaces
- Capability maps and inverse reachability maps for mobile manipulation
- Grasp reachability and task-space region planning
- Parallel robot singularity analysis and interval-based workspace computation
- Workcell layout optimization and base placement
- Reachability tooling in robotics frameworks (for example, MoveIt and ROS-Industrial reachability packages; features vary by version)
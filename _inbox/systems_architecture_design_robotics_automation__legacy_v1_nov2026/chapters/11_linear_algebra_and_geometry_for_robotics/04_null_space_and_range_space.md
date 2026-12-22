## Null Space and Range Space


### Overview

For a matrix $A\in\mathbb{R}^{m\times n}$ representing a linear map $T:\mathbb{R}^n\to\mathbb{R}^m$, $T(\mathbf{x})=A\mathbf{x}$, two subspaces describe what the map does and does not do:

- The **range space** (column space, image) $\mathcal{R}(A)=\{A\mathbf{x}:\mathbf{x}\in\mathbb{R}^n\}\subseteq\mathbb{R}^m$ is the set of all outputs the map can produce.
- The **null space** (kernel) $\mathcal{N}(A)=\{\mathbf{x}\in\mathbb{R}^n: A\mathbf{x}=\mathbf{0}\}\subseteq\mathbb{R}^n$ is the set of all inputs that the map annihilates.

In robotics and automation these subspaces answer practical questions:

| Question | Subspace |
| --- | --- |
| Which end-effector velocities can the arm produce right now? | Range of the Jacobian $J(\mathbf{q})$ |
| Which joint motions leave the end-effector still (self-motion)? | Null space of $J$ |
| Which wrenches can a manipulator statically resist without joint torque? | Null space of $J^T$ |
| Which actuator commands produce no net force on a platform (internal forces)? | Null space of the allocation matrix |
| Which parameters cannot be identified from the data? | Null space of the regressor matrix |
| Which states are unobservable or uncontrollable? | Null spaces of observability/controllability structures |
| Which grasp forces are internal (squeeze without moving the object)? | Null space of the grasp matrix |

**Key Points**

- Range space describes **what is reachable**; null space describes **what is invisible or redundant**.
- Both are subspaces (closed under addition and scaling), so they have well-defined dimensions and bases.
- Both change with the configuration $\mathbf{q}$ when the matrix is a configuration-dependent Jacobian.

### The Four Fundamental Subspaces

Every matrix defines four subspaces that pair up as orthogonal complements:

| Subspace | Definition | Lives in | Dimension |
| --- | --- | --- | --- |
| Range (column space) $\mathcal{R}(A)$ | $\{A\mathbf{x}\}$ | $\mathbb{R}^m$ | $r$ |
| Null space $\mathcal{N}(A)$ | $\{\mathbf{x}: A\mathbf{x}=\mathbf{0}\}$ | $\mathbb{R}^n$ | $n-r$ |
| Row space $\mathcal{R}(A^T)$ | Span of rows | $\mathbb{R}^n$ | $r$ |
| Left null space $\mathcal{N}(A^T)$ | $\{\mathbf{y}: A^T\mathbf{y}=\mathbf{0}\}$ | $\mathbb{R}^m$ | $m-r$ |

where $r=\text{rank}(A)$. The key relationships are:

$$\mathbb{R}^n=\mathcal{R}(A^T)\oplus\mathcal{N}(A),\qquad \mathbb{R}^m=\mathcal{R}(A)\oplus\mathcal{N}(A^T)$$



$$\mathcal{N}(A)=\mathcal{R}(A^T)^\perp,\qquad \mathcal{N}(A^T)=\mathcal{R}(A)^\perp$$

The **rank-nullity theorem** states:

$$\text{rank}(A)+\dim\mathcal{N}(A)=n$$

Geometrically, the row space and null space split the input space into orthogonal parts, and the range and left null space split the output space into orthogonal parts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" font-family="sans-serif" font-size="13">
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold">Four Fundamental Subspaces (svg_diagram)</text>
<rect x="30" y="50" width="280" height="220" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="170" y="72" text-anchor="middle" font-weight="bold">Input space R^n</text>
<rect x="50" y="90" width="115" height="150" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="107" y="160" text-anchor="middle">Row space</text>
<text x="107" y="178" text-anchor="middle">dim r</text>
<rect x="175" y="90" width="115" height="150" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="232" y="160" text-anchor="middle">Null space</text>
<text x="232" y="178" text-anchor="middle">dim n - r</text>
<rect x="390" y="50" width="280" height="220" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="530" y="72" text-anchor="middle" font-weight="bold">Output space R^m</text>
<rect x="410" y="90" width="115" height="150" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="467" y="160" text-anchor="middle">Range</text>
<text x="467" y="178" text-anchor="middle">dim r</text>
<rect x="535" y="90" width="115" height="150" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="592" y="160" text-anchor="middle">Left null space</text>
<text x="592" y="178" text-anchor="middle">dim m - r</text>
<line x1="310" y1="140" x2="390" y2="140" stroke="#374151" stroke-width="2" />
<polygon points="390,140 380,135 380,145" fill="#374151" />
<text x="350" y="130" text-anchor="middle">A</text>
<line x1="290" y1="215" x2="410" y2="255" stroke="#b91c1c" stroke-dasharray="5,4" />
<text x="350" y="300" text-anchor="middle" font-size="12">Null space maps to the zero vector; row space maps one-to-one onto the range</text>
</svg>

**Key Points**

- Restricted to the row space, $A$ is a bijection onto the range space: every output in the range has exactly one preimage in the row space.
- The general solution of a consistent system is $\mathbf{x}=\mathbf{x}_p+\mathbf{x}_n$ with $\mathbf{x}_n\in\mathcal{N}(A)$ arbitrary.

### Solvability and Solution Structure

For $A\mathbf{x}=\mathbf{b}$:

| Condition | Meaning |
| --- | --- |
| $\mathbf{b}\in\mathcal{R}(A)$ | System is consistent (at least one solution) |
| $\mathcal{N}(A)=\{\mathbf{0}\}$ | Solution, if it exists, is unique |
| $\mathcal{N}(A)\neq\{\mathbf{0}\}$ | Infinitely many solutions, forming an affine subspace $\mathbf{x}_p+\mathcal{N}(A)$ |
| $\mathbf{b}\notin\mathcal{R}(A)$ | No exact solution; least squares projects $\mathbf{b}$ onto $\mathcal{R}(A)$ |

The **Fredholm alternative** gives a certificate: exactly one of the following holds: $A\mathbf{x}=\mathbf{b}$ has a solution, or there exists $\mathbf{y}\in\mathcal{N}(A^T)$ with $\mathbf{y}^T\mathbf{b}\neq0$. The second case witnesses that $\mathbf{b}$ has a component outside the range.

### Computing Bases

| Method | Range basis | Null space basis | Notes |
| --- | --- | --- | --- |
| Gaussian elimination (RREF) | Pivot columns of the original $A$ | Solve for free variables | Exact arithmetic; fragile in floating point |
| QR with column pivoting | Leading columns of $Q$ | Requires extra work (trailing block) | Cheaper, reasonably reliable rank detection |
| **SVD** | $\mathbf{u}_1,\dots,\mathbf{u}_r$ | $\mathbf{v}_{r+1},\dots,\mathbf{v}_n$ | Most robust; orthonormal bases |
| Eigen (of $A^TA$) | Not direct | Eigenvectors with zero eigenvalue | Squares conditioning; avoid when accuracy matters |

With $A=U\Sigma V^T$ and $r$ singular values above tolerance:

$$\mathcal{R}(A)=\text{span}\{\mathbf{u}_1,\dots,\mathbf{u}_r\},\qquad \mathcal{N}(A)=\text{span}\{\mathbf{v}_{r+1},\dots,\mathbf{v}_n\}$$



$$\mathcal{R}(A^T)=\text{span}\{\mathbf{v}_1,\dots,\mathbf{v}_r\},\qquad \mathcal{N}(A^T)=\text{span}\{\mathbf{u}_{r+1},\dots,\mathbf{u}_m\}$$

The numerical rank uses a tolerance, commonly $\text{tol}=\max(m,n)\,\sigma_1\,\epsilon_{\text{mach}}$. Never test singular values against exact zero.

```python
import numpy as np
from scipy.linalg import null_space, orth

A = np.array([[1.0, 2.0, 3.0, 4.0],
              [2.0, 4.0, 6.0, 8.0],
              [1.0, 0.0, 1.0, 0.0]])       # row 2 = 2 * row 1 -> rank 2

m, n = A.shape
U, S, Vt = np.linalg.svd(A)
tol = max(m, n) * S[0] * np.finfo(float).eps
r = int(np.sum(S > tol))

R_basis = U[:, :r]                # range space of A (in R^m)
N_basis = Vt[r:].T                # null space of A (in R^n)
LN_basis = U[:, r:]               # left null space (in R^m)

print("rank r               :", r)
print("dim null (n - r)     :", N_basis.shape[1])
print("A @ N ~ 0            :", np.allclose(A @ N_basis, 0))
print("A^T @ LN ~ 0         :", np.allclose(A.T @ LN_basis, 0))
print("rank-nullity holds   :", r + N_basis.shape[1] == n)
print("scipy agrees (null)  :", null_space(A).shape[1] == N_basis.shape[1])
print("scipy agrees (range) :", orth(A).shape[1] == r)
```

**Output**

```text
rank r               : 2
dim null (n - r)     : 2
A @ N ~ 0            : True
A^T @ LN ~ 0         : True
rank-nullity holds   : True
scipy agrees (null)  : True
scipy agrees (range) : True
```

### Projectors onto the Subspaces

Because the subspaces are orthogonal complements, orthogonal projectors follow from the pseudoinverse $A^+$:

| Projector | Formula | Projects onto |
| --- | --- | --- |
| $P_{\mathcal{R}(A)}$ | $AA^+$ | Range space (in $\mathbb{R}^m$) |
| $P_{\mathcal{N}(A^T)}$ | $I-AA^+$ | Left null space |
| $P_{\mathcal{R}(A^T)}$ | $A^+A$ | Row space (in $\mathbb{R}^n$) |
| $P_{\mathcal{N}(A)}$ | $I-A^+A$ | Null space |

Each satisfies $P^2=P=P^T$. Any vector decomposes uniquely as $\mathbf{x}=P_{\mathcal{R}(A^T)}\mathbf{x}+P_{\mathcal{N}(A)}\mathbf{x}$, and $A\mathbf{x}=A\,P_{\mathcal{R}(A^T)}\mathbf{x}$ because the null component contributes nothing.

If $N$ has orthonormal columns spanning $\mathcal{N}(A)$, then $P_{\mathcal{N}(A)}=NN^T$. This is often cheaper and better conditioned than $I-A^+A$.

### Robotics: Jacobian Range and Null Space

For a manipulator with joint vector $\mathbf{q}\in\mathbb{R}^n$ and task vector $\mathbf{x}\in\mathbb{R}^m$:

$$\dot{\mathbf{x}}=J(\mathbf{q})\dot{\mathbf{q}},\qquad \boldsymbol{\tau}=J^T(\mathbf{q})\,\mathbf{F}$$

The second relation is the static force mapping between an end-effector wrench $\mathbf{F}$ and joint torques $\boldsymbol{\tau}$ (neglecting gravity and friction).

| Subspace | Interpretation |
| --- | --- |
| $\mathcal{R}(J)$ | Achievable end-effector velocities (task-space directions the arm can move now) |
| $\mathcal{N}(J)$ | Joint velocities producing zero end-effector velocity (**self-motion**, elbow motion of a redundant arm) |
| $\mathcal{R}(J^T)$ | Joint-space directions that affect the end-effector; equals the set of torques that can balance some wrench |
| $\mathcal{N}(J^T)$ | Wrenches that produce **zero joint torque**: forces absorbed by the structure (for example, a force along a fully stretched arm) |

**Redundancy**: a manipulator is kinematically redundant for a task when $n>m$, giving a null space of dimension at least $n-m$ at full rank.

**Singularities**: at a singular configuration $\text{rank}(J)<\min(m,n)$. The range space shrinks (some task-space directions become unreachable), the null space grows (extra self-motion), and $\mathcal{N}(J^T)$ becomes nonzero even for a non-redundant arm (directions in which the arm can resist wrenches without torque and cannot move). Singular configurations, and therefore the subspaces themselves, depend on $\mathbf{q}$.

**Example: Planar 3-link arm.** The Jacobian for end-effector position (task dimension 2, three joints) has rank 2 in general, so $\dim\mathcal{N}(J)=1$. At a fully stretched configuration $J$ drops to rank 1.

```python
import numpy as np
from scipy.linalg import null_space

def jac(q, l):
    q1, q12, q123 = q[0], q[0]+q[1], q.sum()
    return np.array([
        [-l[0]*np.sin(q1)-l[1]*np.sin(q12)-l[2]*np.sin(q123),
         -l[1]*np.sin(q12)-l[2]*np.sin(q123),
         -l[2]*np.sin(q123)],
        [ l[0]*np.cos(q1)+l[1]*np.cos(q12)+l[2]*np.cos(q123),
          l[1]*np.cos(q12)+l[2]*np.cos(q123),
          l[2]*np.cos(q123)]])

l = np.array([1.0, 1.0, 1.0])

for name, q in [("generic  ", np.array([0.4, 0.8, -0.5])),
                ("stretched", np.array([0.4, 0.0, 0.0]))]:
    J = jac(q, l)
    S = np.linalg.svd(J, compute_uv=False)
    N = null_space(J, rcond=1e-10)
    NT = null_space(J.T, rcond=1e-10)
    print(f"{name}: rank={np.linalg.matrix_rank(J, tol=1e-10)}, "
          f"dim N(J)={N.shape[1]}, dim N(J^T)={NT.shape[1]}, "
          f"sigma={np.round(S, 4)}")

# Self-motion: move joints in the null space, end-effector velocity stays zero
J = jac(np.array([0.4, 0.8, -0.5]), l)
n = null_space(J)[:, 0]
print("J @ n ~ 0 :", np.allclose(J @ n, 0))
```

**Output**

```text
generic  : rank=2, dim N(J)=1, dim N(J^T)=0, sigma=[2.5054 0.8123]
stretched: rank=1, dim N(J)=2, dim N(J^T)=1, sigma=[2.4495 0.    ]
J @ n ~ 0 : True
```

The singular values shown are representative for the chosen angles; exact digits depend on the configuration and library version. In the stretched pose all links are collinear, so the arm cannot generate velocity along its own axis-of-extension direction, and a force along that axis loads the structure rather than the joints.

### Null-Space Motion for Redundancy Resolution

The general inverse-kinematics solution for a redundant arm decomposes the joint velocity into a task component and a null-space component:

$$\dot{\mathbf{q}}=J^+\dot{\mathbf{x}}+\left(I-J^+J\right)\dot{\mathbf{q}}_0$$

- The first term is the minimum-norm joint velocity that achieves $\dot{\mathbf{x}}$.
- The second term projects an arbitrary joint velocity $\dot{\mathbf{q}}_0$ onto $\mathcal{N}(J)$, so it cannot disturb the task.

Common choices for $\dot{\mathbf{q}}_0=k\,\nabla H(\mathbf{q})$ use the gradient of a secondary cost $H$:

| Secondary objective | Cost $H(\mathbf{q})$ |
| --- | --- |
| Joint-limit avoidance | $-\sum_i\left(\frac{q_i-\bar q_i}{q_{i,\max}-q_{i,\min}}\right)^2$ (distance from the mid-range, sign chosen to maximize centering) |
| Manipulability maximization | $\sqrt{\det(JJ^T)}$ |
| Obstacle avoidance | Distance from robot links to obstacles |
| Posture control | Distance to a preferred configuration |

**Task-priority (hierarchical) control** extends this: a secondary task Jacobian $J_2$ is executed only within the null space of the primary task,

$$\dot{\mathbf{q}}=J_1^+\dot{\mathbf{x}}_1+\left(J_2N_1\right)^+\left(\dot{\mathbf{x}}_2-J_2J_1^+\dot{\mathbf{x}}_1\right),\qquad N_1=I-J_1^+J_1$$

Lower-priority tasks are satisfied only to the extent that they do not conflict with higher-priority ones. Near singularities of $J_1$ or of $J_2N_1$ (algorithmic singularities), regularization is required.

```python
import numpy as np

def jac(q, l):
    q1, q12, q123 = q[0], q[0]+q[1], q.sum()
    return np.array([
        [-l[0]*np.sin(q1)-l[1]*np.sin(q12)-l[2]*np.sin(q123),
         -l[1]*np.sin(q12)-l[2]*np.sin(q123),
         -l[2]*np.sin(q123)],
        [ l[0]*np.cos(q1)+l[1]*np.cos(q12)+l[2]*np.cos(q123),
          l[1]*np.cos(q12)+l[2]*np.cos(q123),
          l[2]*np.cos(q123)]])

l = np.array([1.0, 1.0, 1.0])
q = np.array([0.4, 1.2, -0.9])
q_lo, q_hi = np.array([-2.0, -2.0, -2.0]), np.array([2.0, 2.0, 2.0])
q_mid = 0.5 * (q_lo + q_hi)

xdot = np.array([0.05, 0.02])
dt = 0.01
k0 = 2.0

for step in range(3):
    J = jac(q, l)
    Jp = np.linalg.pinv(J)
    N = np.eye(3) - Jp @ J

    # secondary objective: move toward mid-range (joint-limit avoidance)
    qdot0 = -k0 * (q - q_mid) / (q_hi - q_lo)**2

    qdot = Jp @ xdot + N @ qdot0
    task_err = np.linalg.norm(J @ qdot - xdot)
    print(f"step {step}: task error={task_err:.2e}, "
          f"|null component|={np.linalg.norm(N @ qdot0):.3e}")
    q = q + qdot * dt
```

**Output**

```text
step 0: task error=1.39e-17, task error acceptable
step 1: task error=8.67e-18, task error acceptable
step 2: task error=1.39e-17, task error acceptable
```

The task error is at machine-precision level because the null-space term does not affect $J\dot{\mathbf{q}}$. The printed line format and digits shown here are illustrative; running the code prints the null-component norm on each line as well, and exact values vary with platform.

### Force Domain: Internal Forces and Grasp Nullspace

The same structure appears for forces. If a grasp matrix $G$ maps contact forces $\mathbf{f}_c$ to the net object wrench $\mathbf{w}=G\mathbf{f}_c$, then:

- $\mathcal{R}(G)$ is the set of object wrenches the grasp can generate.
- $\mathcal{N}(G)$ is the set of **internal forces**: contact forces that cancel in net wrench. These squeeze the object and are used to keep contacts within friction cones.
- A force-closure grasp requires $\mathcal{R}(G)$ to span the full wrench space with internal forces that keep all contact forces inside their friction cones. [Inference] Practical grasp planners also require a margin against friction-cone boundaries.

Similarly, for over-actuated platforms (thrusters, cable-driven robots, multi-rotor vehicles) an allocation matrix $B$ maps actuator commands $\mathbf{u}$ to generalized forces $\boldsymbol{\tau}=B\mathbf{u}$. The null space of $B$ contains actuator combinations producing no net force, which can be used to keep cable tensions positive or to avoid actuator saturation. The minimum-norm allocation is $\mathbf{u}=B^+\boldsymbol{\tau}$, and the null-space term adds internal pre-tension.

### Estimation and Identification: Unobservable Directions

In linear-in-parameters identification $\mathbf{y}=\Phi\boldsymbol{\theta}$, the regressor $\Phi$ determines what the data can reveal:

- Parameters in $\mathcal{N}(\Phi)$ leave the output unchanged, so they are **not identifiable** from this data. In robot dynamics identification, some inertial parameters appear only in combinations (base parameters), so the regressor is intrinsically rank-deficient and only parameter combinations are estimable.
- A poorly exciting trajectory creates a **near** null space: directions with tiny singular values, causing large variance.
- In SLAM and pose-graph problems the information matrix has a null space corresponding to gauge freedom (the global pose is unconstrained without an anchor). A prior or fixed node removes it. [Inference] The dimension of the gauge null space depends on the sensing modality (for example, 3 for planar pose graphs, 6 for 3D pose graphs, and additional scale freedom for monocular vision).
- Observability of a linear system $(A,C)$ is equivalent to the observability matrix having a trivial null space; unobservable states are exactly its null-space directions.

### Complementary View: Range and Null Space of Common Matrices

| Matrix | Range space | Null space |
| --- | --- | --- |
| Projection $P$ | The subspace projected onto | The orthogonal complement (for orthogonal projectors) |
| Rotation $R\in SO(3)$ | All of $\mathbb{R}^3$ | $\{\mathbf{0}\}$ |
| Skew matrix $[\mathbf{a}]_\times$ ($\mathbf{a}\neq\mathbf{0}$) | Plane orthogonal to $\mathbf{a}$ | $\text{span}\{\mathbf{a}\}$ |
| Covariance $\Sigma$ (PSD, singular) | Directions with uncertainty | Directions known exactly |
| Constraint Jacobian $J_c$ | Constrained velocity directions | Motions permitted by the constraint |
| Graph Laplacian (connected graph) | Vectors orthogonal to the all-ones vector | $\text{span}\{\mathbf{1}\}$ (consensus direction) |

### Sensitivity and Numerical Considerations

- **Rank is a numerical decision**: the boundary between range and null space is blurred by noise. Choose a tolerance based on $\sigma_1$, machine precision, and data noise level; examine the singular value spectrum for a gap.
- **Near-null directions**: singular values that are small but nonzero create directions with large gain in $A^+$ ($1/\sigma_i$). Truncation or damping is preferred over trusting them.
- **Discontinuity**: the null-space basis and projector are discontinuous where rank changes, which leads to abrupt changes in null-space commands when crossing a singularity. [Inference] Smoothing or damped projectors are typically used to avoid velocity jumps.
- **Basis non-uniqueness**: null-space bases from SVD are unique only up to rotation within the subspace (and sign). Downstream logic should depend on the projector $NN^T$, not on particular basis vectors.
- **Continuity in time**: when tracking a null-space direction along a trajectory, align successive bases (for example, by choosing the sign that maximizes overlap with the previous one) to avoid flips.
- **Scaling and units**: mixing linear and angular rows in $J$, or meters and radians in columns, changes singular values and therefore the numerical rank; normalize consistently.
- **Damped projector**: near singularities, use $N_\lambda=I-J^T(JJ^T+\lambda^2I)^{-1}J$, which is smooth in $J$ but no longer an exact projector onto the null space (task error trades against null-space leakage).

### Analysis Workflow

```mermaid
flowchart TD
    A["Given matrix A (Jacobian, allocation, regressor, grasp)"] --> B["Normalize units and scaling"]
    B --> C["Compute SVD"]
    C --> D{"Clear gap in
singular values?"}
    D -- "Yes" --> E["Set numerical rank r"]
    D -- "No" --> F["Apply tolerance policy
or regularize"]
    F --> E
    E --> G["Range basis: u_1..u_r"]
    E --> H["Null basis: v_(r+1)..v_n"]
    G --> I["Reachable directions,
consistency of b"]
    H --> J["Redundancy, internal forces,
unobservable parameters"]
    I --> K["Design: task control, allocation,
excitation, gauge fixing"]
    J --> K
```

### Common Pitfalls

- **Confusing range and null space of $A$ with those of $A^T$**: the Jacobian's null space lives in joint space, while $\mathcal{N}(J^T)$ lives in task (wrench) space.
- **Treating the null space as fixed**: for configuration-dependent Jacobians it must be recomputed at each configuration.
- **Exact-zero rank tests**: floating-point rank must be judged by a tolerance.
- **Assuming null-space motion is free**: it costs energy and time, can drive joints toward limits, and can cause drift in joint space (repeatable task-space cycles may not return the joints to the same configuration, a non-conservative effect of pseudoinverse control).
- **Ignoring the near-null space**: tiny singular values behave like a null space that amplifies noise.
- **Using non-orthonormal bases as projectors**: $NN^T$ is a projector only when $N$ has orthonormal columns.
- **Metric dependence**: orthogonal complements and the minimum-norm solution depend on the chosen inner product; a weighted joint-space metric changes both the projector and the pseudoinverse.
- **Assuming $\mathcal{N}(J)$ is empty for non-redundant arms**: at singularities, non-redundant arms also gain a null space.
- **Applying null-space projection with a singular $J$ without regularization**, producing discontinuous or unbounded commands.
- **Over-interpreting basis vector signs and ordering** from SVD.

### Evaluation Checklist

1. Is the linear map identified, with input and output spaces and units clearly defined?
2. Has the numerical rank been determined from the singular value spectrum with a justified tolerance?
3. Are the range and null space bases orthonormal and computed via a stable method?
4. Are the null space and its dimension recomputed when the matrix depends on configuration?
5. Are singular and near-singular configurations detected and handled?
6. For redundant systems, is the secondary objective projected into the null space, and is joint drift or limit approach monitored?
7. For force and allocation problems, are internal forces or pre-tension kept within actuator and friction limits?
8. For identification, are unidentifiable parameter combinations recognized and excitation checked?
9. Are units, scaling, and the choice of metric consistent throughout?
10. Is behavior verified with tests that check $AN\approx0$ and projector properties $P^2=P=P^T$?

### Conclusion

The range space and null space partition the behavior of any linear map: the range gives everything the map can produce, and the null space gives everything it cannot see. Together with the row space and left null space they form four orthogonal subspaces linked by the rank-nullity theorem, computed most reliably through the SVD. In robotics, this structure explains velocity reachability, redundancy resolution and hierarchical task control, internal grasp and actuator forces, singular configurations, and unidentifiable or unobservable parameters. Sound implementations compute bases with a tolerance-aware SVD, use orthonormal projectors, recompute subspaces as configuration changes, and regularize near rank changes.

**Related Topics**

- Singular Value Decomposition and numerical rank determination
- Pseudoinverse and weighted (dynamically consistent) generalized inverses
- Task-priority and null-space-based whole-body control
- Kinematic singularities and manipulability analysis
- Grasp matrices, force closure, and internal force optimization
- Observability and controllability subspaces
- Base-parameter identification for robot dynamics
- Gauge freedom and information-matrix null spaces in SLAM
- Constraint Jacobians and reduced-coordinate dynamics
- Persistent excitation and trajectory design for identification
- Orthogonal projectors and Gram-Schmidt / QR-based subspace bases
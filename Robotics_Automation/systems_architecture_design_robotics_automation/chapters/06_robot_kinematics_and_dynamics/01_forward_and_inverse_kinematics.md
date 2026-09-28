## Forward and Inverse Kinematics


### Definition and Scope

Kinematics describes the geometric relationship between a robot's joint configuration and the position/orientation (pose) of its end-effector or other points of interest, without reference to the forces or torques that produce motion. Forward kinematics computes end-effector pose from known joint values; inverse kinematics computes the joint values required to achieve a desired end-effector pose — the two are, in a well-defined sense, inverse problems of each other, but differ substantially in mathematical tractability and solution structure.

**Key Points**

- Forward kinematics is a direct, always well-defined function evaluation: given joint angles, end-effector pose follows uniquely from the robot's known geometry
- Inverse kinematics is generally a much harder problem: solutions may not exist (unreachable pose), may not be unique (multiple joint configurations achieving the same pose), and for many manipulator geometries has no closed-form solution
- Both are purely geometric relationships — they say nothing about how quickly or with what torque the robot moves between configurations, which is the domain of dynamics

---

### 1. Forward Kinematics

#### 1.1 Core Concept

Forward kinematics (FK) computes the pose of the end-effector (or any specified link) as an explicit function of the joint variables $q = [q_1, q_2, \ldots, q_n]^T$:

$$T_{end}^{base} = f(q_1, q_2, \ldots, q_n)$$

where $T_{end}^{base}$ is the 4×4 homogeneous transformation matrix expressing the end-effector's pose relative to the robot's base frame. Because this is a direct forward evaluation of a composition of known geometric transformations, FK always has a unique solution for any given set of joint values, computable in closed form for any serial manipulator regardless of its specific joint configuration or degree of freedom count.

#### 1.2 Homogeneous Transformation Matrices

Each rigid-body transformation (rotation plus translation) between consecutive links is represented as a 4×4 homogeneous matrix:

$$T = \begin{bmatrix} R & p \\ 0 & 1 \end{bmatrix}$$

where $R$ is a 3×3 rotation matrix and $p$ is a 3×1 translation vector. The end-effector pose relative to the base is obtained by chaining (matrix-multiplying) the individual link transformations:

$$T_{end}^{base} = T_1^{base} \, T_2^1 \, T_3^2 \cdots T_{end}^{n}$$

This chaining property — that composing rigid transformations is simply matrix multiplication — is the core mathematical mechanism underlying all forward kinematics computation, regardless of the specific parameterization convention used to define each individual link transformation.

#### 1.3 Denavit-Hartenberg (DH) Parameters

The standard, widely-taught convention for systematically defining each link's transformation using exactly four parameters per joint: link length $a_i$, link twist $\alpha_i$, link offset $d_i$, and joint angle $\theta_i$ (the last being the variable joint parameter for a revolute joint, with $d_i$ instead variable for a prismatic joint). Each link transformation is expressed as a product of four elementary rotations/translations:

$$T_i^{i-1} = \text{Rot}_z(\theta_i)\,\text{Trans}_z(d_i)\,\text{Trans}_x(a_i)\,\text{Rot}_x(\alpha_i)$$

DH parameters provide a minimal, systematic parameterization (exactly 4 parameters per joint, versus the 6 that would be needed for a fully general rigid transformation), at the cost of specific frame-assignment convention rules that must be followed consistently (there are, notably, two commonly used DH conventions — "standard" and "modified" DH — which assign frames slightly differently and are not interchangeable without care).

#### 1.4 Product of Exponentials (POE) Formulation

An alternative, increasingly preferred formulation expressing each joint's contribution via the matrix exponential of its twist (screw axis):

$$T_{end}^{base}(q) = e^{[\mathcal{S}_1]q_1} e^{[\mathcal{S}_2]q_2} \cdots e^{[\mathcal{S}_n]q_n} \, M$$

where $\mathcal{S}_i$ is the screw axis of joint $i$ expressed in the base frame at the robot's home (zero) configuration, $[\mathcal{S}_i]$ is its corresponding 4×4 matrix representation (element of $\mathfrak{se}(3)$), and $M$ is the end-effector's home-configuration pose. The POE formulation avoids DH's somewhat arbitrary per-link frame-assignment convention (all screw axes are defined directly in a single fixed reference frame), generally simplifying both derivation and coordinate-frame bookkeeping, particularly for robots with non-standard joint geometries. [Unverified: relative prevalence of DH vs. POE conventions varies by academic tradition, industry, and specific robotics toolchain]

**Example**

For a 2-link planar manipulator with link lengths $L_1, L_2$ and joint angles $\theta_1, \theta_2$, forward kinematics for the end-effector position reduces to the well-known closed-form expression:

$$x = L_1\cos\theta_1 + L_2\cos(\theta_1 + \theta_2), \qquad y = L_1\sin\theta_1 + L_2\sin(\theta_1 + \theta_2)$$

directly derivable either by chaining two DH-parameterized transformations or, equivalently, by straightforward planar trigonometry — illustrating that for simple geometries, forward kinematics reduces to elementary geometric reasoning even without invoking the general DH or POE machinery.

---

### 2. Inverse Kinematics

#### 2.1 Core Concept and Difficulty

Inverse kinematics (IK) solves for joint values $q$ given a desired end-effector pose $T_{desired}$:

$$q = f^{-1}(T_{desired})$$

Unlike forward kinematics, this inverse problem is generally nonlinear, may have zero, one, finitely many, or infinitely many solutions, and for many manipulator geometries admits no closed-form (analytical) solution at all — necessitating numerical iterative methods in the general case.

#### 2.2 Solution Multiplicity and Existence

- **No Solution (Unreachable Pose):** The desired pose lies outside the manipulator's reachable workspace, determined by link lengths and joint range limits.
- **Unique Solution:** Occurs for specific manipulator geometries and target poses, though genuinely unique-everywhere IK solutions are uncommon for typical multi-DOF serial manipulators.
- **Multiple (Finite) Solutions:** The common case for typical 6-DOF industrial manipulator geometries — e.g., "elbow up" vs. "elbow down" configurations, or "shoulder left" vs. "shoulder right" — where several distinct joint configurations achieve the identical end-effector pose.
- **Infinite Solutions (Redundancy):** Arises when the manipulator has more degrees of freedom than strictly required for the task (a "kinematically redundant" manipulator, e.g., a 7-DOF arm performing a 6-DOF pose task), producing a continuous family of valid joint configurations (a "self-motion manifold") for a single target pose.

#### 2.3 Analytical (Closed-Form) IK

For manipulators satisfying specific structural conditions — most notably, having three consecutive revolute joint axes intersecting at a common point (a "spherical wrist"), which is a design feature deliberately included in many industrial 6-DOF manipulators specifically to enable closed-form IK — the inverse kinematics problem can be decoupled into a position sub-problem (solved via geometric/trigonometric reasoning, as in the 2-link example above extended to 3D) and an orientation sub-problem (solved via the wrist's known geometry), each individually tractable in closed form. Where available, closed-form IK is strongly preferred in practice for its computational speed, determinism (all valid solution branches identified reliably), and lack of iterative-convergence concerns.

#### 2.4 Numerical (Iterative) IK

For manipulators lacking the structural conditions enabling closed-form solution (including most kinematically redundant manipulators, and increasingly common non-spherical-wrist designs), IK is solved iteratively, typically via Newton-Raphson-style methods operating on the manipulator Jacobian:

- **Jacobian Transpose Method:** Updates joint values in the direction $\Delta q = \alpha J^T e$, where $e$ is the pose error and $\alpha$ is a step size — computationally cheap (no matrix inversion) but generally converges more slowly and less precisely than pseudo-inverse-based methods.
- **Jacobian Pseudo-Inverse Method:** Updates via $\Delta q = J^+ e$, where $J^+ = J^T(JJ^T)^{-1}$ (for a redundant or square well-conditioned Jacobian) is the Moore-Penrose pseudo-inverse, providing a least-squares-optimal joint update but becoming numerically ill-conditioned near kinematic singularities (where $J$ loses rank).
- **Damped Least Squares (Levenberg-Marquardt) Method:** $\Delta q = J^T(JJ^T + \lambda^2 I)^{-1}e$, adding a damping term $\lambda$ that trades some tracking accuracy for substantially improved numerical stability near singularities, generally the preferred standard method for robust numerical IK given its favorable behavior in the ill-conditioned regions where the pure pseudo-inverse method degrades.
- **Cyclic Coordinate Descent (CCD):** A geometrically-motivated iterative method that adjusts one joint at a time to reduce end-effector position error, without requiring explicit Jacobian computation — simple to implement and computationally cheap per iteration, widely used in real-time applications (e.g., animation, games) with less stringent accuracy/convergence-guarantee requirements than industrial robotic control.

**Key Points**

- Closed-form IK, where available (typically via spherical-wrist manipulator design), is preferred for speed and completeness (finding all solution branches); numerical IK is the necessary fallback for redundant or non-spherical-wrist manipulators
- Numerical IK methods converge to a local solution near the current joint configuration/initial guess, generally cannot guarantee finding a globally optimal or all valid solutions, and require special handling near kinematic singularities
- Kinematic redundancy is often deliberately exploited (via the self-motion manifold's extra degrees of freedom) to satisfy secondary objectives — obstacle avoidance, joint-limit avoidance, manipulability maximization — while still achieving the primary end-effector pose target

---

### 3. The Manipulator Jacobian

#### 3.1 Definition

The manipulator Jacobian $J(q)$ relates joint velocities to end-effector spatial velocity (linear and angular):

$$\dot{x} = J(q)\,\dot{q}$$

where $\dot{x} \in \mathbb{R}^6$ is the end-effector's spatial velocity (linear velocity plus angular velocity) and $\dot{q} \in \mathbb{R}^n$ is the joint velocity vector. The Jacobian is central to velocity-level kinematics, numerical IK (as above), singularity analysis, and force/torque relationships (via its transpose, connecting end-effector wrench to joint torque: $\tau = J^T F$, a relationship also used in force/torque sensing and impedance control).

#### 3.2 Kinematic Singularities

Configurations where the Jacobian loses rank (its determinant, for a square Jacobian, becomes zero) — at a singularity, the manipulator loses the ability to produce end-effector velocity in at least one spatial direction regardless of joint velocity, and (dually) small end-effector velocity demands near a singularity can require disproportionately large (in the limit, infinite) joint velocities. Singularity avoidance/handling is essential for both safe real-time control (avoiding commanded joint velocities that exceed actuator capability) and for numerical IK stability, motivating damped least-squares and related regularization approaches.

---

### 4. Kinematics Computation Pipeline Diagram

```mermaid
flowchart TD
    A[Joint Values q] --> B[Forward Kinematics: Chain Transformations]
    B --> C[End-Effector Pose T_end]
    D[Desired Pose T_desired] --> E{Closed-Form IK Available?}
    E -->|Yes, e.g. Spherical Wrist| F[Analytical Decoupled Solve: Position + Orientation]
    E -->|No, or Redundant Manipulator| G[Numerical Iterative IK]
    G --> H[Compute Jacobian J at Current q]
    H --> I[Compute Pose Error e = T_desired - T_current]
    I --> J[Update: Delta q via Pseudo-Inverse or Damped Least Squares]
    J --> K[Apply Update: q = q + Delta q]
    K --> B
    B --> L{Converged?}
    L -->|No| H
    L -->|Yes| M[Joint Solution q]
    F --> M
```

---

### 5. Serial Manipulator Chain and Coordinate Frames (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<title>Serial Manipulator Link Chain with Joint Frames (svg_diagram)</title>
<rect x="10" y="10" width="680" height="300" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Forward Kinematics: Chained Link Transforms (svg_diagram)</text>
<circle cx="100" cy="250" r="8" fill="#333333" />
<text x="100" y="280" font-size="11" text-anchor="middle" font-family="sans-serif">base frame</text>
<line x1="100" y1="250" x2="250" y2="150" stroke="#1f6f9f" stroke-width="4" />
<circle cx="250" cy="150" r="7" fill="#1f6f9f" />
<text x="250" y="130" font-size="11" text-anchor="middle" font-family="sans-serif">joint 1 (θ1)</text>
<text x="175" y="220" font-size="10" text-anchor="middle" font-family="sans-serif">T1</text>
<line x1="250" y1="150" x2="420" y2="180" stroke="#5cb85c" stroke-width="4" />
<circle cx="420" cy="180" r="7" fill="#5cb85c" />
<text x="420" y="160" font-size="11" text-anchor="middle" font-family="sans-serif">joint 2 (θ2)</text>
<text x="335" y="150" font-size="10" text-anchor="middle" font-family="sans-serif">T2</text>
<line x1="420" y1="180" x2="560" y2="100" stroke="#d9534f" stroke-width="4" />
<circle cx="560" cy="100" r="7" fill="#d9534f" />
<text x="590" y="90" font-size="11" text-anchor="middle" font-family="sans-serif">end-effector</text>
<text x="490" y="120" font-size="10" text-anchor="middle" font-family="sans-serif">T3</text>

<text x="350" y="280" font-size="12" text-anchor="middle" font-family="sans-serif">T_end = T1 · T2 · T3 (forward kinematics: direct chain)</text>

<text x="350" y="300" font-size="12" text-anchor="middle" font-family="sans-serif">Given T_end, solve for θ1, θ2, ... (inverse kinematics: generally harder)</text>

</svg>

---

### 6. Comparative Summary

| Aspect | Forward Kinematics | Inverse Kinematics |
| --- | --- | --- |
| Input | Joint values $q$ | Desired end-effector pose $T$ |
| Output | End-effector pose | Joint values |
| Solution existence | Always exists (unique) | May not exist (unreachable pose) |
| Solution uniqueness | Always unique | Often multiple, sometimes infinite (redundant) |
| Solution method | Direct evaluation (matrix chain) | Closed-form (if spherical wrist) or numerical iteration |
| Computational cost | Low, fixed | Low (closed-form) to moderate/variable (iterative) |

**Conclusion**

Forward kinematics provides a direct, always-solvable mapping from joint values to end-effector pose via chained rigid-body transformations (parameterized through DH conventions or the increasingly favored Product of Exponentials formulation), while inverse kinematics — the practically essential problem of determining joint values for a desired pose — is substantially harder, admitting closed-form solutions only for structurally favorable manipulator geometries (notably spherical-wrist designs) and otherwise requiring numerical iterative methods built on the manipulator Jacobian, with damped least-squares approaches providing the standard robust behavior near kinematic singularities. Understanding both the geometric chain (FK) and the Jacobian-based velocity relationship underlying numerical IK is foundational to virtually all subsequent robot motion planning, control, and dynamics topics.

**Related Topics**

- Denavit-Hartenberg parameter assignment and standard vs. modified DH conventions
- Product of Exponentials (POE) formulation and screw theory foundations
- Manipulator Jacobian computation and kinematic singularity analysis
- Redundancy resolution and null-space secondary objective optimization
- Damped least-squares (Levenberg-Marquardt) numerical IK implementation
- Workspace analysis: reachable and dexterous workspace determination
- Closed-form IK for spherical-wrist 6-DOF industrial manipulator geometries
- Velocity kinematics and the relationship between Jacobian and force/torque transmission
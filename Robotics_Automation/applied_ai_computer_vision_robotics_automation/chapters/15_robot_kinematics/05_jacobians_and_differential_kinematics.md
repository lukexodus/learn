## Jacobians and Differential Kinematics


### Overview

While forward kinematics maps joint positions to end-effector pose, differential kinematics maps joint **velocities** to end-effector **velocity** via the manipulator Jacobian — a matrix of partial derivatives that linearizes the (generally nonlinear) forward kinematics function at a given configuration. The Jacobian is foundational to velocity control, force/torque relationships, numerical inverse kinematics, and singularity analysis.

### The Manipulator Jacobian

**Key Points**

- Relates joint velocity $\dot{q} \in \mathbb{R}^n$ to end-effector spatial velocity (linear + angular) $\dot{x} \in \mathbb{R}^6$:

$$\dot{x} = J(q)\dot{q}$$

- $J(q) \in \mathbb{R}^{6 \times n}$ is configuration-dependent (a function of the current joint angles $q$), unlike a fixed linear transformation
- The end-effector spatial velocity is typically decomposed as:

$$\dot{x} = \begin{bmatrix} v \\ \omega \end{bmatrix} = \begin{bmatrix} J_v \\ J_\omega \end{bmatrix} \dot{q}$$

where $v \in \mathbb{R}^3$ is linear velocity, $\omega \in \mathbb{R}^3$ is angular velocity, $J_v$ is the linear velocity sub-Jacobian, and $J_\omega$ is the angular velocity sub-Jacobian

### Geometric Jacobian Construction

For a serial manipulator with revolute and/or prismatic joints, each column of the Jacobian is derived from the joint's axis and position in the current configuration.

**For a revolute joint $i$:**

$$J_i = \begin{bmatrix} z_{i-1} \times (p_{ee} - p_{i-1}) \\ z_{i-1} \end{bmatrix}$$

**For a prismatic joint $i$:**

$$J_i = \begin{bmatrix} z_{i-1} \\ 0 \end{bmatrix}$$

where $z_{i-1}$ is the joint's rotation/translation axis (expressed in the base frame, derived from the forward kinematics chain up to joint $i$), $p_{ee}$ is the end-effector position, and $p_{i-1}$ is the position of joint $i$'s frame origin.

**Key Points**

- Each column $J_i$ describes how the end-effector's spatial velocity changes per unit velocity of joint $i$ alone, with all other joints held fixed
- This construction requires the forward kinematics solution at the current configuration (to obtain each $z_{i-1}$ and $p_{i-1}$), so the Jacobian is typically computed alongside or immediately after an FK evaluation
- Distinct from the **analytical Jacobian**, which relates joint velocities to the time-derivative of a specific orientation parameterization (e.g., Euler angle rates) rather than angular velocity directly — the two are related by a transformation matrix but are not interchangeable, and conflating them is a common source of subtle control bugs

### Jacobian Transpose and Force Relationships

**Key Points**

- The Jacobian transpose relates end-effector forces/torques (wrench) $F \in \mathbb{R}^6$ to equivalent joint torques $\tau \in \mathbb{R}^n$, via the principle of virtual work:

$$\tau = J^T(q) \, F$$

- This relationship underlies impedance control and force-control schemes, where a desired end-effector force/torque profile is converted directly into joint-level torque commands without needing to invert the Jacobian

### Kinematic Singularities

**Key Points**

- A singularity occurs at configurations where $J(q)$ loses rank (i.e., $\det(J) = 0$ for a square Jacobian, or $J$ loses full row rank in the general case), meaning some direction of end-effector velocity becomes instantaneously unachievable regardless of joint velocity magnitude
- Common singularity types: **boundary singularities** (arm fully outstretched, at the edge of its workspace), **wrist singularities** (spherical wrist axes become aligned, e.g., joint 4 and joint 6 axes coincide in many 6-DOF industrial arm designs), and **elbow/shoulder singularities** (specific to individual arm geometries)
- Near a singularity, the Jacobian's condition number grows large, meaning small end-effector velocity commands require disproportionately large joint velocities — a practically significant issue since it can command physically unrealizable or dangerously fast joint motions from an innocuous-looking Cartesian velocity command

#### Manipulability Measure

A common scalar metric for "distance" from singularity:

$$w = \sqrt{\det(J J^T)}$$

- $w \to 0$ as the manipulator approaches a singularity; $w$ is maximized at well-conditioned configurations, and is frequently used as an optimization objective in redundant manipulator null-space control to bias the arm away from singular configurations during task execution

### Jacobian Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300">
\<style\>
.cell { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1; }
.hdrcell { fill: #4a6fa5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.hdrtxt { font-family: sans-serif; font-size: 12px; fill: white; font-weight: bold; }
.sub { font-family: sans-serif; font-size: 11px; fill: #b8860b; }
\</style\>
<rect class="hdrcell" x="40" y="20" width="700" height="35" />
<text class="hdrtxt" x="390" y="43" text-anchor="middle">Jacobian J(q) ∈ R^(6×n) — maps joint velocities to end-effector spatial velocity</text>
<rect class="cell" x="40" y="70" width="700" height="90" />
<text class="label" x="60" y="95">Linear velocity rows (J_v ∈ R^(3×n))</text>
<text class="sub" x="60" y="115">Column i (revolute): z_(i-1) × (p_ee - p_(i-1))</text>
<text class="sub" x="60" y="135">Column i (prismatic): z_(i-1)</text>
<rect class="cell" x="40" y="170" width="700" height="90" />
<text class="label" x="60" y="195">Angular velocity rows (J_ω ∈ R^(3×n))</text>
<text class="sub" x="60" y="215">Column i (revolute): z_(i-1)</text>
<text class="sub" x="60" y="235">Column i (prismatic): 0</text>

<text class="label" x="60" y="285">v = J_v · q̇ ω = J_ω · q̇ [v;ω] = J(q) · q̇</text>

</svg>

### Differential Kinematics in Numerical IK

```mermaid
flowchart TD
    A[Current joint configuration q_k] --> B[Compute FK: get z_i-1 and p_i-1 per joint]
    B --> C[Construct Jacobian J_qk column by column]
    C --> D[Compute pose error e_k = x_desired - FK_qk]
    D --> E{Near singularity? Check condition number}
    E -->|Yes| F[Apply damped least-squares pseudoinverse]
    E -->|No| G[Apply standard pseudoinverse J+]
    F --> H[Compute joint update: delta_q = J+_damped * e_k]
    G --> I[Compute joint update: delta_q = J+ * e_k]
    H --> J[q_k+1 = q_k + delta_q]
    I --> J
    J --> K{Converged?}
    K -->|No| A
    K -->|Yes| L[Solution joint configuration]
```

### Analytical vs. Geometric Jacobian

| Aspect | Geometric Jacobian | Analytical Jacobian |
| --- | --- | --- |
| Angular velocity representation | True angular velocity $\omega$ | Time-derivative of orientation parameterization (e.g., Euler rates) |
| Singularities | Only kinematic (physical) singularities | Includes both kinematic singularities and representation singularities (e.g., gimbal lock, if Euler angles used) |
| Typical use | Velocity control, force control | Task-space trajectory tracking with explicit orientation parameterization |

### Practical Considerations

- **Numerical differentiation vs. analytical formula**: while $J(q)$ can in principle be estimated via finite-difference perturbation of the FK function, this is computationally wasteful and numerically noisier than using the closed-form geometric construction above, which is standard practice in production robotics code
- **Real-time recomputation**: since $J(q)$ depends on the current configuration, it must be recomputed at every control cycle in velocity or force control loops — this is computationally cheap (same order of complexity as FK) but must be correctly synchronized with the joint state used to compute it, since a stale Jacobian paired with a current joint-velocity command produces control error proportional to how much the configuration has changed
- **Redundancy resolution**: for redundant manipulators ($n > 6$), the pseudoinverse solution $\dot{q} = J^+\dot{x}$ is only one particular solution; the general solution family is $\dot{q} = J^+\dot{x} + (I - J^+J)\dot{q}_0$, where the second term (projected onto the Jacobian's null space) allows arbitrary secondary joint motion $\dot{q}_0$ that does not affect end-effector velocity — commonly used to bias the arm toward manipulability, joint-limit avoidance, or obstacle avoidance while still tracking the primary task

### Example

For a 2-link planar arm with link lengths $L_1, L_2$ and joint angles $\theta_1, \theta_2$, the geometric Jacobian for end-effector linear velocity is:

$$J_v = \begin{bmatrix} -L_1\sin\theta_1 - L_2\sin(\theta_1+\theta_2) & -L_2\sin(\theta_1+\theta_2) \\ L_1\cos\theta_1 + L_2\cos(\theta_1+\theta_2) & L_2\cos(\theta_1+\theta_2) \end{bmatrix}$$

This matrix loses rank (singularity) when $\theta_2 = 0°$ or $\theta_2 = 180°$ — the fully extended or fully folded arm configurations, where the end-effector cannot instantaneously move in the direction along the arm's current extension.

### Conclusion

The Jacobian is the linearized bridge between joint-space and task-space velocities (and, via its transpose, forces), underpinning velocity control, force control, numerical inverse kinematics, and singularity analysis. Understanding its construction, its relationship to manipulability, and the distinction between geometric and analytical forms is necessary for implementing robust real-time manipulator control, particularly near singular configurations where naive velocity-based control becomes numerically unstable.

### Related Topics

- Inverse kinematics: analytical and numerical methods
- Kinematic singularities and manipulability optimization
- Redundant manipulator null-space control
- Impedance and force control using Jacobian transpose
- Denavit-Hartenberg parameterization
- Screw theory and spatial velocity representations
- Damped least-squares (Levenberg-Marquardt) methods for singularity-robust control
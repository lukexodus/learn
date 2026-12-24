## Forward and Inverse Kinematic Models


### Overview

Forward and inverse kinematics form the mathematical foundation connecting an Autonomous Mobile Robot's (AMR's) internal actuator/joint states to its physical pose in the world. **Forward kinematics (FK)** computes resulting position/velocity/pose from known actuator inputs. **Inverse kinematics (IK)** computes the actuator inputs required to achieve a desired pose or motion. These models generalize across the mobile base itself (wheel/track speeds → chassis velocity) and any onboard articulated mechanisms (manipulator arms, camera gimbals, articulated legs).

### Forward Kinematics: General Formulation

**Key Points**

- Forward kinematics maps a vector of actuator states $\mathbf{q} = [q_1, q_2, \ldots, q_n]^T$ (joint angles, wheel speeds, etc.) to a pose or velocity output $\mathbf{x}$ in task space (chassis frame or world frame).
- For a mobile base, this is typically expressed at the **velocity level** via a kinematic Jacobian: $\dot{\mathbf{x}} = J(\mathbf{q})\,\dot{\mathbf{q}}$, where $\dot{\mathbf{q}}$ is the vector of actuator rates (wheel angular velocities) and $\dot{\mathbf{x}}$ is the resulting chassis velocity $(v_x, v_y, \omega_z)$.
- For an articulated arm/manipulator, forward kinematics is typically expressed at the **position level** via a chain of homogeneous transformation matrices, one per joint, following the Denavit-Hartenberg (DH) convention or a modern product-of-exponentials formulation.

### Homogeneous Transformation Chains (Denavit-Hartenberg)

For a serial kinematic chain of $n$ joints, each joint $i$ contributes a $4\times4$ homogeneous transform $T_i^{i-1}$ relating link frame $i$ to link frame $i-1$, parameterized by DH parameters $(\theta_i, d_i, a_i, \alpha_i)$:

$$T_i^{i-1} = \begin{bmatrix} \cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\ \sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\ 0 & \sin\alpha_i & \cos\alpha_i & d_i \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

The end-effector pose relative to the base frame is the accumulated product of all joint transforms:

$$T_n^0 = T_1^0 \, T_2^1 \, T_3^2 \cdots T_n^{n-1}$$

**Key Points**

- $\theta_i$ is the variable for a revolute joint (the DOF being solved for); $d_i$ is the variable for a prismatic (sliding) joint. The remaining parameters are fixed by the mechanical link geometry.
- This chain-of-transforms formulation is exact and unambiguous given correct link geometry, and is the standard method implemented in robotics middleware (e.g., ROS's `tf2`/URDF-based forward kinematics, KDL, MoveIt).
- Forward kinematics for a serial chain is **always well-defined and unique** — given joint angles, there is exactly one resulting end-effector pose. This is the key asymmetry versus inverse kinematics, discussed below.

### Inverse Kinematics: General Formulation

**Key Points**

- Inverse kinematics solves for $\mathbf{q}$ given a desired task-space pose or velocity $\mathbf{x}_{\text{des}}$ — the inverse problem is fundamentally harder than forward kinematics because it is often **non-unique** (multiple joint configurations can produce the same end-effector pose) and can be **unsolvable** (the desired pose lies outside the reachable workspace).
- **Analytical (closed-form) IK**: derives explicit trigonometric equations for $\mathbf{q}$ directly from the geometry, as used in the 3-DOF leg example and Ackermann per-wheel angle calculations. Fast, deterministic, and exact, but only tractable for kinematically simple chains (typically ≤6 DOF with special geometric structure, e.g., a spherical wrist).
- **Numerical (iterative) IK**: solves via iterative optimization (e.g., Jacobian pseudoinverse, Damped Least Squares/Levenberg-Marquardt, or Cyclic Coordinate Descent) when no closed-form solution exists — common for redundant manipulators (more DOF than task-space dimensions) or complex chains.

### Velocity-Level Inverse Kinematics (Jacobian Method)

The differential relationship between joint velocities and task-space velocities is given by the Jacobian $J(\mathbf{q})$:

$$\dot{\mathbf{x}} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

For a **square, non-singular** Jacobian (DOF count matches task-space dimension exactly), the inverse kinematics velocity solution is:

$$\dot{\mathbf{q}} = J^{-1}(\mathbf{q})\,\dot{\mathbf{x}}$$

For a **redundant** system (more joints than task DOF, e.g., a 7-DOF arm performing 6-DOF pose control), the **Moore-Penrose pseudoinverse** provides a minimum-norm least-squares solution:

$$\dot{\mathbf{q}} = J^{+}(\mathbf{q})\,\dot{\mathbf{x}} + (I - J^{+}J)\,\mathbf{z}$$

where $J^+ = J^T(JJ^T)^{-1}$ (for a wide/fat Jacobian), and the null-space term $(I - J^+J)\mathbf{z}$ allows secondary objectives (e.g., joint-limit avoidance, obstacle avoidance) to be optimized without disturbing the primary task, for any arbitrary vector $\mathbf{z}$.

**Key Points**

- Near a **kinematic singularity** (where $J$ loses rank), $J^{-1}$ or $J^+$ produces numerically unstable, very large joint velocity commands for small task-space velocity requests — a critical practical failure mode.
- **Damped Least Squares (DLS)** is the standard mitigation: $\dot{\mathbf{q}} = J^T(JJ^T + \lambda^2 I)^{-1}\dot{\mathbf{x}}$, trading exact tracking accuracy near singularities for numerical stability, controlled via damping factor $\lambda$.

### Forward/Inverse Kinematics for Mobile Base Drive Systems

The FK/IK framework applies directly to wheeled/tracked drive kinematics already covered in this chapter — the mobile base drive is a special case where the "task space" is chassis velocity $(v_x, v_y, \omega_z)$ and the "joint space" is wheel angular velocities.

| Drive type | FK direction | IK direction | Jacobian character |
| --- | --- | --- | --- |
| Differential drive | Wheel speeds → chassis $(v, \omega)$ | Chassis $(v,\omega)$ → wheel speeds | Square, invertible |
| Ackermann/bicycle | $(v, \delta)$ → chassis $(\dot x, \dot y, \dot\theta)$ | Desired curvature → $\delta$ | Nonlinear, not a simple linear Jacobian |
| Mecanum (4-wheel) | 4 wheel speeds → chassis $(v_x,v_y,\omega_z)$, via pseudoinverse | Chassis $(v_x,v_y,\omega_z)$ → 4 wheel speeds | Rectangular (over-determined), pseudoinverse required |
| 3-DOF leg | Joint angles → foot position | Foot position → joint angles | Square (3×3), closed-form via law of cosines |

This table illustrates that the **mecanum forward-kinematics pseudoinverse** and a **redundant-manipulator inverse-kinematics pseudoinverse** are mathematically the same underlying tool (Moore-Penrose pseudoinverse) applied to structurally similar over/under-determined linear systems, despite arising in seemingly different locomotion contexts.

### System Diagram: FK/IK Relationship

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Forward vs. Inverse Kinematics (svg_diagram)</text>
<rect x="60" y="100" width="200" height="80" rx="10" fill="#eef2ff" stroke="#333" stroke-width="2" />
<text x="160" y="135" text-anchor="middle" font-size="13">Joint/actuator space</text>
<text x="160" y="155" text-anchor="middle" font-size="12">q (angles, wheel speeds)</text>
<rect x="440" y="100" width="200" height="80" rx="10" fill="#eef2ff" stroke="#333" stroke-width="2" />
<text x="540" y="135" text-anchor="middle" font-size="13">Task space</text>
<text x="540" y="155" text-anchor="middle" font-size="12">x (pose, chassis velocity)</text>
<path d="M260,125 L440,125" stroke="#1f6feb" stroke-width="3" marker-end="url(#arrowfk)" />
<text x="350" y="115" text-anchor="middle" font-size="12" fill="#1f6feb">Forward Kinematics: x = f(q)</text>
<path d="M440,160 L260,160" stroke="#e05d44" stroke-width="3" marker-end="url(#arrowik)" />
<text x="350" y="185" text-anchor="middle" font-size="12" fill="#e05d44">Inverse Kinematics: q = f⁻¹(x)</text>
<text x="350" y="240" text-anchor="middle" font-size="11" fill="#555">FK: always well-defined and unique</text>

<text x="350" y="260" text-anchor="middle" font-size="11" fill="#555">IK: may be non-unique, singular, or unreachable</text>

</svg>

### Worked Example: 2-DOF Planar Arm IK

**Example**

Given: a 2-DOF planar arm with link lengths $l_1 = 0.3\ \text{m}$, $l_2 = 0.25\ \text{m}$, desired end-effector position $(x,y) = (0.4, 0.2)$.

Distance to target: $r = \sqrt{x^2+y^2} = \sqrt{0.16+0.04} = \sqrt{0.20} \approx 0.447\ \text{m}$

Elbow angle via law of cosines:

$$\theta_2 = \arccos\left(\frac{r^2 - l_1^2 - l_2^2}{2\,l_1\,l_2}\right) = \arccos\left(\frac{0.20 - 0.09 - 0.0625}{2 \times 0.3 \times 0.25}\right) = \arccos\left(\frac{0.0475}{0.15}\right) \approx \arccos(0.317) \approx 71.5°$$

Shoulder angle:

$$\theta_1 = \arctan2(y,x) - \arctan2\left(l_2\sin\theta_2,\ l_1+l_2\cos\theta_2\right)$$



$$\theta_1 \approx \arctan2(0.2, 0.4) - \arctan2(0.25\times0.949,\ 0.3+0.25\times0.317)$$



$$\theta_1 \approx 26.57° - \arctan2(0.237, 0.379) \approx 26.57° - 32.03° \approx -5.46°$$

**Output**

The solved configuration is approximately $\theta_1 \approx -5.46°$, $\theta_2 \approx 71.5°$ — this is the "elbow-up" solution branch (positive $\theta_2$); the "elbow-down" branch ($\theta_2 \approx -71.5°$) is an equally valid alternate solution reaching the identical end-effector position, illustrating IK's characteristic non-uniqueness even in this simple 2-DOF case.

### Numerical IK Iteration Sketch

```mermaid
flowchart TD
    A[Desired task-space pose x_des] --> B[Initialize q with current/seed joint values]
    B --> C[Compute current pose x via forward kinematics]
    C --> D[Compute error: e = x_des minus x]
    D --> E{Error below tolerance?}
    E -->|No| F[Compute Jacobian J at current q]
    F --> G[Solve delta_q via pseudoinverse or damped least squares]
    G --> H[Update q: q = q + delta_q]
    H --> C
    E -->|Yes| I[Return solved joint configuration q]
```

### Practical Implementation Notes

**Key Points**

- Closed-form analytical IK is strongly preferred when available (as in most mobile-base drive kinematics and simple 3-DOF legs) due to determinism, speed, and absence of convergence/local-minima issues inherent to iterative numerical methods.
- Numerical IK solvers (commonly used via libraries such as KDL, TRAC-IK, or IKFast-generated code in ROS-based AMR manipulator stacks) are necessary for higher-DOF or non-standard kinematic chains, but require careful handling of joint limits, singularities, and multiple solution branches.
- [Inference] Convergence speed and solution quality of numerical IK solvers can vary substantially with initial seed value and solver configuration, and is generally not guaranteed to find a global optimum for highly redundant or constrained chains.
- Real-time control loops (e.g., a manipulator arm mounted on an AMR performing pick-and-place while the base is in motion) frequently require IK to be solved at the servo control rate (often 100s of Hz to 1+ kHz), which strongly favors closed-form or well-tuned fast-converging numerical methods over general-purpose optimization.

**Related Topics**

- Ackermann steering kinematics
- Omnidirectional and mecanum wheel kinematics
- Legged locomotion fundamentals (3-DOF leg IK)
- Jacobian singularities and manipulability analysis
- Denavit-Hartenberg parameterization and URDF modeling
- Damped Least Squares and numerical IK solver tuning
- Whole-body control for mobile manipulation
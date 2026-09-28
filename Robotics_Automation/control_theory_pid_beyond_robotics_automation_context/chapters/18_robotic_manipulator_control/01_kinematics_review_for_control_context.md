## Kinematics Review for Control Context


### Overview

Manipulator control design relies on kinematic relationships that describe the geometric mapping between joint-space variables (joint angles/displacements) and task-space variables (end-effector position and orientation), independent of the forces or torques that produce motion. This reference reviews the kinematic concepts most directly relevant to control system design — forward kinematics, the Jacobian, inverse kinematics, and singularities — as the geometric foundation upon which joint-space, task-space, and force-based manipulator controllers are built.

### Forward Kinematics

Forward kinematics computes the end-effector pose (position and orientation) given the joint variables:

$$\mathbf{x} = f(\mathbf{q})$$

where $\mathbf{q} = [q_1, q_2, \dots, q_n]^T$ is the joint-space vector (joint angles for revolute joints, displacements for prismatic joints) and $\mathbf{x}$ represents end-effector pose, typically as position $\mathbf{p}\in\mathbb{R}^3$ plus orientation (represented via rotation matrices, Euler angles, or quaternions).

**Key Points:**

- The standard systematic method for deriving $f(\mathbf{q})$ for serial-link manipulators is the **Denavit-Hartenberg (DH) convention**, which assigns a coordinate frame to each link using four parameters per joint (link length, link twist, link offset, joint angle), producing a chain of homogeneous transformation matrices $T_i^{i-1}(q_i)$ whose product gives the end-effector pose relative to the base frame.
- Forward kinematics is a well-defined, single-valued function: a given joint configuration $\mathbf{q}$ always maps to exactly one end-effector pose $\mathbf{x}$ — this uniqueness is what makes forward kinematics computationally straightforward relative to its inverse.

### The Jacobian Matrix

The **manipulator Jacobian** $J(\mathbf{q})$ relates joint velocities to end-effector velocities:

$$\dot{\mathbf{x}} = J(\mathbf{q})\dot{\mathbf{q}}$$

where $\dot{\mathbf{x}} = [\dot{\mathbf{p}}^T, \boldsymbol{\omega}^T]^T \in \mathbb{R}^6$ typically stacks linear velocity and angular velocity, and $J(\mathbf{q}) \in \mathbb{R}^{6\times n}$ for an $n$-joint manipulator.

```mermaid
flowchart LR
    A["Joint velocities: q_dot"] -->|"J(q)"| B["End-effector velocity: x_dot"]
    B -->|"J(q)^-1 or pseudoinverse"| A
    C["Joint torques: tau"] -->|"J(q)^T"| D["End-effector wrench: F"]
```

**Key Points:**

- The Jacobian is **configuration-dependent**: $J(\mathbf{q})$ changes as the manipulator moves through joint space, unlike a fixed linear mapping — this configuration dependence is central to why manipulator control is inherently a nonlinear control problem even when individual joint actuators might otherwise be treated with simpler linear control techniques.
- The **transpose relationship** $\boldsymbol{\tau} = J(\mathbf{q})^T\mathbf{F}$ (relating joint torques to an equivalent end-effector force/torque wrench) is the foundation of force-based and impedance/admittance control schemes, since it provides the mapping needed to convert a desired task-space force into the corresponding joint-space torque command without needing to invert the Jacobian.
- For a manipulator where the number of joints $n$ equals the task-space dimension (6 for full spatial pose), a square Jacobian is generally invertible except at singularities; for redundant manipulators ($n > 6$) or under-actuated task requirements ($n < 6$ desired task dimensions), the pseudoinverse $J^+(\mathbf{q})$ is used instead.

### Kinematic Singularities

A **kinematic singularity** occurs at joint configurations where the Jacobian loses rank (becomes less than full rank), meaning certain end-effector velocity directions become momentarily unachievable regardless of joint velocity magnitude.

$$\det(J(\mathbf{q})) = 0 \quad \text{(for a square Jacobian)}$$

**Key Points:**

- Near a singularity, achieving a desired end-effector velocity in the lost direction(s) requires disproportionately large (in the limit, infinite) joint velocities — a critical practical concern for velocity-based and resolved-rate control schemes, which compute joint velocity commands via $\dot{\mathbf{q}} = J^{-1}(\mathbf{q})\dot{\mathbf{x}}_{desired}$ and can command physically unrealizable or dangerously large joint speeds near singular configurations.
- Singularities are classified as **boundary singularities** (occurring at the edge of the manipulator's reachable workspace, e.g., fully extended arm) and **interior singularities** (occurring within the reachable workspace, e.g., wrist alignment singularities in many 6-DOF industrial arm designs) — interior singularities are generally of greater practical concern since they can be encountered during normal operation rather than only at extreme reach.
- Control strategies for operating near singularities include **damped least-squares (Levenberg-Marquardt-style) inverse kinematics**, which trades some tracking accuracy for bounded joint velocity commands by regularizing the Jacobian inverse: $\dot{\mathbf{q}} = J^T(JJ^T+\lambda^2I)^{-1}\dot{\mathbf{x}}$, where $\lambda$ is a damping factor.

### Inverse Kinematics

Inverse kinematics computes joint variables that achieve a desired end-effector pose:

$$\mathbf{q} = f^{-1}(\mathbf{x})$$

**Key Points:**

- Unlike forward kinematics, inverse kinematics is generally **not a single-valued function**: a given end-effector pose may correspond to zero, one, finitely many, or (for redundant manipulators) infinitely many joint configurations — this multiplicity (or non-existence) of solutions is a fundamentally different mathematical character from forward kinematics' uniqueness.
- **Closed-form (analytical) inverse kinematics** exists for manipulators with specific favorable geometric structures (e.g., a spherical wrist, where the last three joint axes intersect at a common point, allowing position and orientation sub-problems to be decoupled and solved algebraically) — this is the preferred approach when available, since it provides exact solutions without iterative computation.
- **Numerical (iterative) inverse kinematics** methods — commonly Jacobian-based approaches such as the Jacobian transpose method or damped least-squares — are used when closed-form solutions are unavailable or impractical to derive, iteratively refining a joint configuration estimate to reduce end-effector pose error, at the cost of requiring iteration (and therefore not guaranteed to converge within a fixed, bounded computation time in all cases) compared to closed-form solutions.
- For **redundant manipulators** ($n$ joints exceeding the task-space dimension needed), the inverse kinematics problem admits a null space of solutions for any achievable end-effector pose; this redundancy is often deliberately exploited in control design (e.g., using the null space to simultaneously satisfy secondary objectives like joint-limit avoidance or obstacle avoidance, while the primary task achieves the desired end-effector pose) — a topic developed further in redundancy resolution control schemes.

### Worked Example: Forward Kinematics and Jacobian for a 2-Link Planar Arm

```python
import numpy as np

def forward_kinematics_2link(q1, q2, l1, l2):
    """Forward kinematics for a 2-link planar revolute manipulator."""
    x = l1*np.cos(q1) + l2*np.cos(q1+q2)
    y = l1*np.sin(q1) + l2*np.sin(q1+q2)
    return np.array([x, y])

def jacobian_2link(q1, q2, l1, l2):
    """Analytical Jacobian for a 2-link planar revolute manipulator."""
    J = np.array([
        [-l1*np.sin(q1) - l2*np.sin(q1+q2), -l2*np.sin(q1+q2)],
        [ l1*np.cos(q1) + l2*np.cos(q1+q2),  l2*np.cos(q1+q2)]
    ])
    return J

l1, l2 = 1.0, 0.8
q1, q2 = np.radians(30), np.radians(45)

pos = forward_kinematics_2link(q1, q2, l1, l2)
J = jacobian_2link(q1, q2, l1, l2)

print(f"End-effector position: {pos}")
print(f"Jacobian:\n{J}")
print(f"det(J) = {np.linalg.det(J):.4f}")

# Check for singularity: det(J) = 0 when q2 = 0 or q2 = pi (arm fully extended/folded)
q2_singular = 0.0
J_singular = jacobian_2link(q1, q2_singular, l1, l2)
print(f"\nAt q2 = 0 (fully extended): det(J) = {np.linalg.det(J_singular):.6f}")

# Damped least-squares inverse near singularity
damping = 0.05
x_dot_desired = np.array([0.1, 0.0])
J_pinv_damped = J_singular.T @ np.linalg.inv(J_singular @ J_singular.T + damping**2*np.eye(2))
q_dot = J_pinv_damped @ x_dot_desired
print(f"Damped-least-squares joint velocity near singularity: {q_dot}")
```

**Output** [numerical values depend on the specific link lengths and joint angles]: for the general configuration ($q_2=45°$), `det(J)` is nonzero, confirming a non-singular configuration where the standard Jacobian inverse is well-defined; at $q_2=0$ (fully extended arm), `det(J)` evaluates to (or very near) zero, confirming the expected boundary singularity, and the damped least-squares computation still produces a finite, bounded joint velocity command despite the singular Jacobian — illustrating the practical value of damping near singular configurations.

### Relevance to Manipulator Control Design

```mermaid
flowchart TD
    A["Kinematics"] --> B["Joint-Space Control: uses q directly, avoids inverse kinematics online"]
    A --> C["Task-Space (Operational-Space) Control: requires Jacobian, often inverse kinematics"]
    A --> D["Resolved-Rate/Velocity Control: uses J^-1 or J^+ directly"]
    A --> E["Force/Impedance Control: uses J^T for torque-wrench mapping"]
    A --> F["Redundancy Resolution: uses Jacobian null space"]
```

**Key Points:**

- **Joint-space control** (controlling each joint to track a desired joint trajectory) generally requires only forward kinematics (to verify/visualize the resulting end-effector path) and does not require inverse kinematics to be solved online during control execution, since desired joint trajectories are typically precomputed.
- **Task-space (operational-space) control** (directly commanding end-effector behavior) requires the Jacobian at minimum, and frequently inverse kinematics as well, since desired task-space trajectories must ultimately be converted into joint-space commands — making Jacobian computation and singularity handling directly relevant to the control loop's real-time computation, not merely an offline planning step.
- The Jacobian transpose relationship $\boldsymbol{\tau}=J^T\mathbf{F}$ underlies computed-torque and operational-space control formulations, connecting this kinematic review directly to the dynamic control methods built on top of it.

### Related Topics

- Forward and Inverse Dynamics of Manipulators
- Computed Torque Control
- Operational-Space (Task-Space) Control
- Redundancy Resolution and Null-Space Control
- Denavit-Hartenberg Convention and Homogeneous Transformations
- Singularity Avoidance and Damped Least-Squares Inverse Kinematics
- Model Reference Adaptive Control (linear-in-parameters manipulator dynamics)
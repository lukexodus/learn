## Forward and Inverse Kinematics

### Overview

Kinematics describes the geometric relationship between a robot's joint configuration and the position/orientation (pose) of its end-effector, without regard to the forces or torques causing motion. Forward and inverse kinematics are the two complementary problems underlying virtually all robot motion planning, programming, and control — including the collaborative-specific behaviors (compliant motion, hand-guiding, trajectory limiting) that depend on accurate real-time pose computation.

### Forward Kinematics (FK)

**Definition**: Given a set of joint values (angles for revolute joints, displacements for prismatic joints), compute the resulting position and orientation of the end-effector in a reference (base) coordinate frame.

**Mathematical formulation**: For a serial manipulator with $n$ joints, forward kinematics computes the end-effector pose $T_{0}^{n}$ as the product of successive homogeneous transformation matrices between adjacent links:

$$T_0^n = T_0^1(q_1) \cdot T_1^2(q_2) \cdots T_{n-1}^n(q_n)$$

where $q_i$ is the joint variable for joint $i$, and each $T_{i-1}^i$ is a $4\times4$ homogeneous transformation matrix (combining rotation and translation) parameterized by that joint's motion.

**Denavit-Hartenberg (DH) convention**: The most widely used systematic method for defining each link's transformation, using four parameters per joint: link length $a_i$, link twist $\alpha_i$, link offset $d_i$, and joint angle $\theta_i$. Each transformation is expressed as:

$$T_{i-1}^i = \text{Rot}_z(\theta_i) \cdot \text{Trans}_z(d_i) \cdot \text{Trans}_x(a_i) \cdot \text{Rot}_x(\alpha_i)$$

**Key properties**:

- Forward kinematics is a **deterministic, closed-form computation** — given joint values, there is exactly one resulting end-effector pose.
- It is computationally efficient (a fixed sequence of matrix multiplications) and forms the basis for real-time pose tracking, which collaborative robots require continuously to relate joint-space sensor readings (encoders, torque sensors) to Cartesian-space safety boundaries.
- Forward kinematics alone does not indicate whether a given joint configuration is reachable within joint limits or free of self-collision — those checks are separate.

### Inverse Kinematics (IK)

**Definition**: Given a desired end-effector pose, compute the joint values that achieve it — the inverse problem to forward kinematics.

**Key properties**:

- Inverse kinematics is generally **not unique**: a given end-effector pose may be achievable by multiple joint configurations (elbow-up versus elbow-down solutions, wrist-flip configurations), zero configurations (pose is unreachable), or — for kinematically redundant manipulators (more degrees of freedom than the task requires) — infinitely many configurations.
- **Closed-form (analytical) solutions** exist for many common 6-DOF industrial and collaborative arm geometries, particularly those satisfying the **Pieper criterion** (three consecutive joint axes intersecting at a common point, typically the wrist), which decouples the position and orientation sub-problems and allows direct algebraic solution.
- **Numerical (iterative) solutions** are required for manipulators without closed-form solvability, or when additional constraints (joint limits, obstacle avoidance, redundancy resolution) must be incorporated. Common numerical approaches include:
  - **Jacobian-based methods** (e.g., Jacobian transpose, damped least-squares/Levenberg-Marquardt), which iteratively adjust joint values based on the local linear relationship between joint velocity and end-effector velocity.
  - **Optimization-based methods**, formulating IK as minimizing pose error subject to joint limit and collision-avoidance constraints.
  - **Cyclic Coordinate Descent (CCD)** and related heuristic methods, common in real-time applications such as gaming and some robotics contexts, valued for computational simplicity over guaranteed optimality.

### The Jacobian: Bridging Position and Velocity

The **manipulator Jacobian** $J(q)$ relates joint velocities to end-effector velocity (linear and angular):

$$\dot{x} = J(q)\,\dot{q}$$

where $\dot{x}$ is the 6-dimensional end-effector velocity twist (linear + angular) and $\dot{q}$ is the vector of joint velocities. The Jacobian is central to:

- **Numerical IK solvers**, which use $J(q)$ to iteratively refine joint estimates toward a target pose.
- **Singularity analysis**: configurations where $J(q)$ loses rank (becomes singular) correspond to loss of one or more end-effector motion directions — a critical consideration for both trajectory planning and collaborative safety, since near-singular configurations can produce large joint velocities for small Cartesian motions.
- **Force/torque relationships** via the Jacobian transpose, connecting end-effector forces to joint torques — directly relevant to the torque-sensing feedback used in compliant and force-limited collaborative control.

### Relevance to Collaborative Robotics

- **Real-time pose monitoring for safety**: Speed and Separation Monitoring and dynamic safety-zone systems require continuous forward-kinematics computation to relate joint encoder readings to the robot's actual Cartesian-space extent, particularly for links other than just the end-effector.
- **Hand-guiding and admittance control**: When an operator physically guides a cobot, the controller must solve IK in real time to translate a sensed Cartesian force/displacement at the end-effector into corresponding joint motions, typically via the Jacobian-based velocity relationship rather than full position-level IK at each control cycle.
- **Redundancy exploitation for safety**: Kinematically redundant cobots (7-DOF arms such as the KUKA LBR iiwa) have a null space of joint motions that do not affect end-effector pose, which can be exploited to reposition the robot's elbow away from a human operator without disturbing the task — a capability unavailable to non-redundant 6-DOF arms.
- **Singularity avoidance near humans**: Because near-singular configurations can produce unexpectedly large or unpredictable joint motions for small commanded end-effector changes, singularity-aware trajectory planning is particularly important in collaborative contexts where unpredictable motion near a human is a safety concern, not merely a performance issue.

### Worked Example: 2-DOF Planar Arm

Consider a simple 2-link planar arm with link lengths $l_1$, $l_2$ and joint angles $\theta_1$, $\theta_2$.

**Forward kinematics**:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2)$$



$$y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2)$$

**Inverse kinematics** (analytical, via law of cosines):

$$\theta_2 = \pm\arccos\left(\frac{x^2+y^2-l_1^2-l_2^2}{2l_1l_2}\right)$$



$$\theta_1 = \arctan2(y,x) - \arctan2\left(l_2\sin\theta_2,\; l_1+l_2\cos\theta_2\right)$$

The $\pm$ in the $\theta_2$ solution reflects the two-fold non-uniqueness (elbow-up versus elbow-down) characteristic of IK even in this minimal example.

### Comparison Table

| Aspect | Forward Kinematics | Inverse Kinematics |
| --- | --- | --- |
| Input | Joint values | Desired end-effector pose |
| Output | End-effector pose | Joint values |
| Uniqueness | Always unique | Often non-unique (0, finite, or infinite solutions) |
| Computation | Direct, closed-form | Closed-form (specific geometries) or iterative/numerical |
| Computational cost | Low, fixed | Variable; higher for numerical methods |
| Typical use | Safety monitoring, sensor-to-Cartesian mapping | Trajectory planning, teach-pendant Cartesian jogging |

### Diagram: FK/IK Relationship

```mermaid
flowchart LR
    JointSpace["Joint Space<br/>(q1, q2, ..., qn)"]
    CartesianSpace["Cartesian Space<br/>(End-effector pose: position + orientation)"]

    JointSpace -->|"Forward Kinematics<br/>(unique, closed-form)"| CartesianSpace
    CartesianSpace -->|"Inverse Kinematics<br/>(often non-unique, may need<br/>numerical solving)"| JointSpace

    JointSpace -.->|Jacobian J(q)| Velocity["Velocity Relationship<br/>ẋ = J(q)·q̇"]
    Velocity -.-> CartesianSpace
```

### Key Points

- Forward kinematics maps joint space to Cartesian space uniquely and efficiently; inverse kinematics performs the reverse mapping and is generally non-unique, sometimes requiring numerical solution.
- The Pieper criterion determines whether a manipulator's IK admits a closed-form analytical solution, which most common 6-DOF industrial and collaborative arm designs satisfy by design.
- The Jacobian matrix is the mathematical bridge connecting joint-space and Cartesian-space velocities and forces, underlying both numerical IK solvers and force/torque-based collaborative control.
- Kinematic redundancy (extra DOF beyond the task's requirement) provides a null space that collaborative robots can exploit for safety-relevant repositioning without affecting task execution — a capability specific to redundant manipulators.
- Singularities are not merely a performance concern but a safety-relevant one in collaborative contexts, since near-singular configurations can produce disproportionately large joint motions.

### Related Topics

- Degrees of Freedom and Workspace Analysis
- Coordinate Frames and Transformations
- Redundant Manipulators and Null-Space Control
- Robot Dynamics and Equations of Motion
- Impedance Control Fundamentals
- Admittance Control Fundamentals
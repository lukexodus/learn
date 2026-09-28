## Forward and Inverse Kinematics Concepts


### Overview

Kinematics is the study of motion without regard to the forces causing it — in robotics, specifically the mathematical relationship between a robot's joint configuration (its joint angles/positions) and the resulting position and orientation (pose) of its links in space. Forward kinematics (FK) computes pose from known joint values; inverse kinematics (IK) computes the joint values needed to achieve a desired pose — the inverse problem, which is generally harder, sometimes has multiple solutions, and sometimes has none at all. Both concepts are foundational to everything from `robot_state_publisher`'s transform computation to arm manipulation planning in `MoveIt`.

### Forward Kinematics

Given a kinematic chain (a sequence of links connected by joints, as described in URDF) and the current value of every joint, forward kinematics computes the pose of any link relative to any other link — most commonly, the pose of an end-effector relative to a fixed base frame.

```mermaid
flowchart LR
    A["base_link (fixed)"] -->|joint_1 angle theta_1| B[link_1]
    B -->|joint_2 angle theta_2| C[link_2]
    C -->|joint_3 angle theta_3| D["end_effector"]
    D --> E["FK: pose of end_effector relative to base_link"]
```

Mathematically, FK is computed by chaining the individual transform matrices contributed by each joint (its `<origin>` offset composed with its current rotation/translation, per URDF's joint definition) via matrix multiplication:

$$T_{base \to ee} = T_1(\theta_1) \cdot T_2(\theta_2) \cdot T_3(\theta_3) \cdots T_n(\theta_n)$$

Each $T_i(\theta_i)$ is a 4x4 homogeneous transformation matrix combining rotation and translation for joint $i$'s current value $\theta_i$. This is exactly the computation `robot_state_publisher` performs continuously as new `/joint_states` messages arrive, to produce the `tf2` transform tree — forward kinematics is not merely a manipulator-arm concept, but the general mechanism underlying every link's pose computation in any articulated robot model.

### Forward Kinematics: Always Solvable, Always Unique

A defining property of FK: for any given set of joint values, there is exactly **one** resulting pose — the computation is deterministic and always has a unique solution, since it is simply function evaluation (chained matrix multiplication) rather than an equation that must be solved.

### Inverse Kinematics

Given a desired end-effector pose, inverse kinematics computes the joint values that would produce that pose — the mathematically harder, inverse direction of the same relationship.

```mermaid
flowchart LR
    A["Desired end_effector pose"] --> B[IK Solver]
    B --> C{Solution exists?}
    C -->|Yes, possibly multiple| D["theta_1, theta_2, theta_3, ..."]
    C -->|No, pose unreachable| E["No solution - outside workspace or singular"]
```

### Why IK Is Harder Than FK

Three properties distinguish IK from FK and explain why IK generally requires more sophisticated algorithms:

1. **Multiple solutions may exist** — a given end-effector pose may be reachable via more than one joint configuration (e.g., "elbow up" vs. "elbow down" configurations for a simple 2-link planar arm reaching the same point)
2. **No solution may exist** — a desired pose may simply be outside the robot's reachable workspace, or the robot may lack sufficient degrees of freedom to achieve an arbitrary orientation at that position
3. **The relationship is generally nonlinear** — the trigonometric relationships between joint angles and Cartesian pose mean IK cannot typically be solved via straightforward linear algebra alone, especially for chains with more than a few joints

### Analytical vs. Numerical IK Solutions

**Analytical (closed-form) solutions** — derived by solving the kinematic equations symbolically for a specific robot's geometry, yielding explicit formulas for joint angles given a target pose. Fast and exact where available, but only tractable for kinematic chains with specific, often simplified geometric properties (e.g., certain 6-DOF arms with intersecting wrist axes admit well-known closed-form solutions).

**Numerical (iterative) solutions** — approaches such as the Jacobian-based methods (e.g., Jacobian transpose, Jacobian pseudo-inverse, damped least-squares/Levenberg-Marquardt) or optimization-based solvers that iteratively adjust joint values, converging toward a pose that satisfies (or approximately satisfies) the target. Generally applicable to arbitrary kinematic chains, including redundant manipulators (more joints than strictly needed for the task's degrees of freedom), but computationally more expensive per solve and not guaranteed to converge to a global solution from an arbitrary starting configuration.

### The Jacobian

The kinematic Jacobian $J$ relates joint velocities to end-effector velocity:

$$\dot{x} = J(\theta) \cdot \dot{\theta}$$

where $\dot{x}$ is the end-effector's linear/angular velocity and $\dot{\theta}$ is the vector of joint velocities. Numerical IK methods commonly invert (or pseudo-invert, for non-square Jacobians arising from redundant manipulators) this relationship to iteratively step joint values toward a target pose — one of several standard formulations underlying widely-used IK solver libraries (e.g., KDL's IK solvers, or plugin-based solvers used within `MoveIt`).

### Singularities

A **kinematic singularity** is a joint configuration where the Jacobian loses rank — certain directions of end-effector motion become momentarily unachievable regardless of joint velocity, and numerically, the Jacobian becomes non-invertible (or ill-conditioned) at or near that configuration. Near a singularity, small desired end-effector motions can require disproportionately large (or infinite, in the exact limit) joint velocity commands — a practically important failure mode for IK-driven control, since naive Jacobian-inverse-based control can produce erratic or dangerous joint motion near singular configurations without explicit handling (damped least-squares methods are a common mitigation).

### Degrees of Freedom and Redundancy

A manipulator with exactly 6 independent joints can, in a non-singular configuration, achieve an arbitrary reachable position and orientation (6 DOF: 3 translational + 3 rotational) — the minimum required for full 6-DOF pose control. A manipulator with **more** than 6 joints is termed **kinematically redundant**: for a given 6-DOF target pose, a continuous family of joint configurations may satisfy it, giving the IK solver additional freedom to optimize for secondary objectives (obstacle avoidance, joint-limit avoidance, minimizing motion) beyond merely reaching the target pose.

### FK/IK Relationship Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">FK vs IK (svg_diagram)</text>
<rect x="20" y="45" width="260" height="50" class="box" />
<text x="30" y="65" class="txt">Joint values (theta_1..theta_n)</text>
<text x="30" y="80" class="txt">Always known, well-defined</text>
<rect x="340" y="45" width="280" height="50" class="box" />
<text x="350" y="65" class="txt">End-effector pose (x, y, z, orientation)</text>
<text x="350" y="80" class="txt">Unique result of FK</text>
<line x1="280" y1="70" x2="340" y2="70" stroke="#38bdf8" />
<text x="285" y="63" class="txt">FK (deterministic, unique) -&gt;</text>
<line x1="340" y1="90" x2="280" y2="90" stroke="#38bdf8" />
<text x="290" y="108" class="txt">&lt;- IK (may be multiple, none, or nonlinear)</text>
<rect x="20" y="150" width="600" height="35" class="box" />
<text x="30" y="173" class="txt">Jacobian J(theta): relates joint velocities to end-effector velocity</text>
<rect x="20" y="195" width="600" height="35" class="box" />
<text x="30" y="218" class="txt">Singularity: Jacobian loses rank, some motions become momentarily unachievable</text>
<rect x="20" y="240" width="600" height="30" class="box" />
<text x="30" y="260" class="txt">Redundant manipulator (&gt;6 DOF): family of IK solutions for one target pose</text>
</svg>

### Common Pitfalls

- Assuming every target pose has an IK solution — a pose outside the robot's reachable workspace, or requiring an orientation the manipulator's geometry cannot achieve, has no solution regardless of solver sophistication
- Using a naive Jacobian-inverse IK approach near a singularity without damping, producing erratic or excessively large joint velocity commands from a small change in target pose
- Assuming an analytical (closed-form) IK solution exists for an arbitrary kinematic chain — closed-form solutions require specific geometric properties (e.g., certain wrist configurations) not present in all manipulator designs, necessitating numerical solvers instead
- Ignoring joint limits when interpreting an IK solution — a mathematically valid solution to the pure kinematic equations may require a joint angle outside that joint's physical `<limit>` bounds, making it an invalid solution for the actual robot
- Conflating "no IK solution found" (a numerical solver failing to converge, possibly due to a poor initial guess or local minimum) with "no IK solution exists" (the pose is genuinely unreachable) — iterative solvers can fail to find an existing solution depending on starting configuration and solver parameters, distinct from the pose being fundamentally infeasible

[Inference] The specific IK solver algorithm, convergence behavior, and default parameters used by any given ROS2-integrated tool (KDL-based solvers, `MoveIt`'s configurable IK plugin architecture) vary by which solver plugin is configured, so claims about convergence guarantees or performance for a specific manipulator should be verified against the actual solver plugin in use rather than assumed generic to "IK" as a whole.

**Related Topics**

- MoveIt IK Plugin Architecture and Solver Selection
- Jacobian-Based Velocity Control and Damped Least-Squares
- Kinematic Singularities and Manipulability Measures
- Redundant Manipulator Null-Space Optimization
- URDF Fundamentals and Kinematic Chain Structure
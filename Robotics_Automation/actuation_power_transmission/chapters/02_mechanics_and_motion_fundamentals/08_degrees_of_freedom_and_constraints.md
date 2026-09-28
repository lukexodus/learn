## Degrees of Freedom and Constraints


### Overview

Degrees of freedom (DOF) and constraints describe the independent ways a mechanical body or system can move, and the geometric restrictions that limit that motion. This framework underlies mechanism design, actuator placement, and the determination of how many actuators a system requires to achieve fully controlled motion — a foundational consideration before any force, torque, or kinematic analysis can proceed.

### Definition of Degrees of Freedom

A **degree of freedom** is an independent parameter required to fully specify the position and orientation of a body. A single unconstrained rigid body in three-dimensional space possesses six degrees of freedom: three translational (along the x, y, and z axes) and three rotational (about the x, y, and z axes). In planar (two-dimensional) analysis, a rigid body possesses three degrees of freedom: two translational (x, y) and one rotational (about the axis perpendicular to the plane).

$$\text{DOF}_{3D, free\ body} = 6 \qquad \text{DOF}_{2D, free\ body} = 3$$

```mermaid
flowchart TD
    A["Free Rigid Body in 3D<br/>(svg_diagram)"] --> B["3 Translational DOF<br/>(x, y, z)"]
    A --> C["3 Rotational DOF<br/>(roll, pitch, yaw)"]
    B --> D["Total: 6 DOF"]
    C --> D
```

### Constraints and DOF Reduction

A **constraint** is a geometric restriction imposed by a joint, support, or contact that removes one or more degrees of freedom from a body. Each constraint eliminates exactly as many degrees of freedom as the number of motion directions it restricts. Common joint types and their constraint counts (in 3D):

- **Revolute (pin/hinge) joint**: allows rotation about one axis only; removes 5 DOF, leaving 1 rotational DOF.
- **Prismatic (slider) joint**: allows translation along one axis only; removes 5 DOF, leaving 1 translational DOF.
- **Cylindrical joint**: allows both rotation and translation along a single common axis; removes 4 DOF, leaving 2 DOF (1 rotational + 1 translational).
- **Spherical (ball) joint**: allows rotation about all three axes but no translation; removes 3 DOF, leaving 3 rotational DOF.
- **Fixed (rigid/welded) joint**: allows no relative motion at all; removes all 6 DOF.
- **Planar joint**: allows translation within a plane plus rotation about the axis normal to that plane; removes 3 DOF, leaving 3 DOF (2 translational + 1 rotational, within the plane).

### Mobility Equations (Gruebler/Kutzbach Criterion)

For a mechanism composed of multiple rigid links connected by joints, the overall system mobility (number of independent DOF for the entire mechanism) can be calculated using the **Gruebler equation** (planar mechanisms):

$$M = 3(n - 1) - 2j_1 - j_2$$

where $n$ is the total number of links (including the fixed ground link), $j_1$ is the number of full (single-DOF) joints such as pins and sliders, and $j_2$ is the number of half (two-DOF) joints such as cam-follower or gear-tooth contacts. The spatial (3D) analog is the **Kutzbach criterion**:

$$M = 6(n-1) - \sum_{i=1}^{j} (6 - f_i)$$

where $f_i$ is the number of DOF permitted by joint $i$. A calculated mobility of $M = 1$ indicates a mechanism with a single independent input required to fully define its configuration (a common target for actuated linkages, where one actuator drives a determinate motion); $M = 0$ indicates a structure (no independent motion possible, i.e., statically rigid); $M > 1$ indicates a mechanism requiring multiple independent actuator inputs to achieve fully controlled, non-redundant motion.

```mermaid
flowchart LR
    A["Calculate Mobility M"] --> B{M = ?}
    B -->|"M = 0"| C["Structure<br/>(no motion possible)"]
    B -->|"M = 1"| D["Single-DOF Mechanism<br/>(one actuator sufficient)"]
    B -->|"M > 1"| E["Multi-DOF Mechanism<br/>(multiple actuators required<br/>for full control)"]
```

### Actuated vs. Passive Degrees of Freedom

In actuator system design, a critical distinction exists between the total kinematic DOF of a mechanism and the number of **actuated DOF** — the subset of degrees of freedom directly driven by an actuator. A mechanism's remaining DOF, if any, are termed **passive** or **underactuated** DOF, which move as a consequence of the actuated DOF and the mechanism's geometric constraints (as in a four-bar linkage, where actuating one link fully determines the motion of the coupler and output links through the linkage's geometric constraints, per the Gruebler mobility of 1).

- **Fully actuated systems**: the number of independent actuators equals the mechanism's total DOF, allowing arbitrary independent control of every DOF (subject to actuator force/torque limits).
- **Underactuated systems**: fewer actuators than total DOF, where some motion emerges from dynamics, constraints, or passive elements (springs, dampers) rather than direct actuator control — common in legged robotics, cable-driven mechanisms, and systems prioritizing weight/cost reduction over full independent controllability.
- **Overactuated (redundant) systems**: more actuators than strictly required to achieve the target DOF, used intentionally for fault tolerance, load sharing, or achieving performance (speed, force) beyond what a single actuator per DOF could provide.

### Constraint Types: Holonomic vs. Non-Holonomic

- **Holonomic constraints**: can be expressed purely as algebraic equations relating position coordinates (and possibly time), effectively and permanently reducing the number of independent position variables needed to describe the system. Most rigid joint constraints (pin joints, fixed supports) are holonomic.
- **Non-holonomic constraints**: involve velocity relationships that cannot be integrated into an equivalent position-only constraint, meaning the constraint reduces feasible instantaneous velocity directions without permanently reducing the number of position coordinates needed to describe configuration. A classic example is a wheel rolling without slipping, where the no-slip condition constrains velocity but does not prevent the wheel from reaching any position/orientation combination through an appropriate path.

[Inference] Non-holonomic constraints are less commonly emphasized in basic actuator/transmission sizing (which typically deals with holonomic joint constraints such as gears, shafts, and linkages) but become significant in mobile robotics and wheeled/tracked vehicle actuation system design, where steering and drive constraints are inherently non-holonomic.

### Overconstraint and Statically Indeterminate Systems

When a mechanism includes more constraints than are kinematically necessary to achieve its intended mobility, it is termed **overconstrained**, and the resulting negative or zero mobility calculated by the Gruebler/Kutzbach equation may not reflect actual achievable motion if the redundant constraints happen to be geometrically compatible (as in certain symmetric mechanisms). Overconstrained systems are closely related to statically indeterminate structural systems, since excess constraints similarly introduce more reaction unknowns than available independent equilibrium equations, often requiring elastic deformation compatibility analysis to resolve internal loads.

### System-Level Framing

**Key Points**

- A free rigid body has 6 DOF in 3D space (3 translational, 3 rotational) or 3 DOF in planar analysis; every joint or constraint added removes a specific, quantifiable number of these DOF depending on joint type.
- The Gruebler/Kutzbach mobility criterion provides a systematic method for determining how many independent actuator inputs a mechanism requires for fully determinate, non-redundant motion — a critical early-stage check before actuator placement decisions are made.
- The distinction between actuated and passive DOF determines whether a system is fully actuated, underactuated, or overactuated, each representing a different design philosophy trading off controllability, weight, cost, and fault tolerance.
- Holonomic constraints (most rigid joints) permanently reduce configuration-space dimensionality, while non-holonomic constraints (rolling without slipping) restrict feasible velocities without reducing reachable configurations — a distinction most relevant to mobile/wheeled actuation systems.
- Overconstrained mechanisms, like statically indeterminate structures, contain more constraints than strictly necessary for their intended motion, requiring careful geometric or compliance-based analysis to avoid binding or excessive internal stress.

### Illustrative Example

A planar four-bar linkage consists of 4 links (including the fixed ground link) connected by 4 revolute (pin) joints, with no half-joints present. Applying the Gruebler equation:

$$M = 3(n-1) - 2j_1 - j_2 = 3(4-1) - 2(4) - 0 = 9 - 8 = 1$$

This confirms the well-known result that a standard four-bar linkage has exactly 1 DOF, meaning a single actuator (driving any one of the three moving links) fully determines the motion of the entire mechanism, with the remaining two moving links following as passive DOF constrained by the linkage geometry.

If a fifth link and fifth revolute joint were added to convert this into a five-bar linkage (5 links total, 5 revolute joints):

$$M = 3(5-1) - 2(5) - 0 = 12 - 10 = 2$$

This five-bar linkage requires 2 independent actuator inputs to achieve fully determinate motion — [Inference] a common configuration intentionally used in certain planar robotic manipulators (five-bar parallel mechanisms) precisely because it provides 2-DOF planar positioning control with both actuators mounted on the fixed ground link, though the specific actuator placement and mechanism proportions would require additional design analysis beyond the mobility calculation alone.

**Related Topics**

- Gruebler and Kutzbach Mobility Equations for Mechanism Design
- Fully Actuated vs. Underactuated Robotic Systems
- Four-Bar and Five-Bar Linkage Kinematics
- Holonomic vs. Non-Holonomic Constraints in Mobile Robotics
- Joint Types and Constraint Classification (Revolute, Prismatic, Spherical)
- Overconstrained Mechanisms and Compliance Analysis
- Actuator Placement Strategy in Multi-DOF Mechanisms
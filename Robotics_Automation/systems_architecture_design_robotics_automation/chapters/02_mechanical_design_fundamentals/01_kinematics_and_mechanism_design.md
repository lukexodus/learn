## Kinematics and Mechanism Design


### Definition and Scope

Kinematics is the branch of mechanics that describes the motion of points, bodies, and systems of bodies (position, velocity, acceleration) without reference to the forces that cause that motion. Mechanism design is the applied engineering discipline of synthesizing physical linkages, joints, and constraint arrangements that produce a desired kinematic behavior. In robotics and automation systems architecture, kinematics and mechanism design form the primary mechanical engineering content within the physical architecture: they translate a required functional motion (e.g., "position the end effector at a target pose") into a specific physical arrangement of links and joints capable of realizing it.

**Key Points**

- Kinematics is concerned purely with **geometry of motion**; the study of the forces and torques producing that motion is the separate discipline of dynamics.
- A **mechanism** is an assembly of rigid links connected by joints that constrains relative motion in a defined way, converting an input motion (e.g., a motor's rotation) into a desired output motion (e.g., a gripper's linear closing motion).
- **Degrees of freedom (DOF)** quantify the number of independent parameters needed to fully specify a mechanism's configuration, and are a foundational metric for both mechanism synthesis and robot manipulator design.
- Kinematic analysis is typically divided into **forward kinematics** (computing end-effector pose from joint variables) and **inverse kinematics** (computing joint variables required to achieve a desired end-effector pose).

### Degrees of Freedom and Mobility

The number of independent motions a mechanism can execute is formally computed using the Kutzbach/Grübler mobility criterion, a standard tool for mechanism synthesis:

$$M = 3(n-1) - 2j_1 - j_2$$

Where $M$ is the mobility (degrees of freedom) of a planar mechanism, $n$ is the total number of links (including the fixed/ground link), $j_1$ is the number of lower pairs (joints allowing one relative DOF, such as revolute or prismatic joints), and $j_2$ is the number of higher pairs (joints allowing two relative DOF, such as a cam-follower contact). For spatial (3D) mechanisms, the general form is:

$$M = 6(n-1) - \sum_{i=1}^{j} (6 - f_i)$$

Where $j$ is the total number of joints and $f_i$ is the number of DOF permitted by joint $i$.

**Example**

A standard six-axis industrial robot arm (e.g., a typical articulated welding robot) consists of six revolute joints in series, each contributing exactly one DOF, giving $M = 6$ — the minimum number of DOF required to position and orient a rigid end effector (3 DOF for position, 3 DOF for orientation) at an arbitrary pose within its workspace, which is why six-axis is the most common configuration for general-purpose industrial manipulators.

### Joint Types

| Joint Type | Symbol | DOF | Relative Motion Permitted |
| --- | --- | --- | --- |
| Revolute (R) | ⊙ | 1 | Rotation about a single axis |
| Prismatic (P) | ▭ | 1 | Translation along a single axis |
| Cylindrical (C) | ⊚ | 2 | Rotation + translation along the same axis |
| Spherical (S) | ● | 3 | Rotation about all three axes (ball joint) |
| Universal (U) | ✕ | 2 | Rotation about two perpendicular axes |
| Planar | ▱ | 3 | Translation in a plane + rotation about the normal |

Revolute and prismatic joints (both lower pairs with a single DOF) are the dominant joint types in serial robot manipulator design, since their motion is fully constrained and straightforward to actuate with a rotary or linear actuator respectively.

### Forward Kinematics

Forward kinematics computes the position and orientation of a mechanism's end effector as a function of its joint variables. For serial-link manipulators, this is standardly formulated using Denavit-Hartenberg (D-H) parameters, which assign a consistent coordinate frame to each link and express the transformation between consecutive frames using four parameters.

$$T_i^{i-1} = \text{Rot}_{z}(\theta_i) \cdot \text{Trans}_{z}(d_i) \cdot \text{Trans}_{x}(a_i) \cdot \text{Rot}_{x}(\alpha_i)$$

Where $\theta_i$ is the joint angle, $d_i$ is the link offset, $a_i$ is the link length, and $\alpha_i$ is the link twist. The overall end-effector pose relative to the base frame is obtained by chaining these transformations:

$$T_n^{0} = T_1^{0} \cdot T_2^{1} \cdots T_n^{n-1}$$

```mermaid
flowchart LR
    J["Joint Variables<br/>(θ1, θ2, ..., θn)"] --> DH["D-H Transformation Chain<br/>T1·T2·...·Tn"]
    DH --> P["End-Effector Pose<br/>(position + orientation)"]
```

### Inverse Kinematics

Inverse kinematics (IK) solves the reverse problem: given a desired end-effector pose, compute the joint variable values required to achieve it. Unlike forward kinematics, which has a unique closed-form solution, inverse kinematics is generally more difficult because solutions may be non-unique (multiple joint configurations achieving the same pose), non-existent (the target pose lies outside the reachable workspace), or require numerical rather than closed-form methods.

- **Closed-form (analytical) solutions** — exist for manipulators with specific geometric properties (e.g., a spherical wrist, where the last three joint axes intersect at a single point), decoupling the position and orientation sub-problems and allowing direct algebraic solution.
- **Numerical (iterative) solutions** — required for manipulators without closed-form-friendly geometry, typically using methods such as the Jacobian transpose method, Jacobian pseudoinverse method, or Cyclic Coordinate Descent (CCD), which iteratively refine an initial joint configuration guess toward the target pose.
- **Redundancy and null-space motion** — when a manipulator has more DOF than strictly required for the task (e.g., a 7-DOF arm performing a 6-DOF pose task), infinite joint-space solutions exist for a given end-effector pose, and the extra DOF can be exploited for secondary objectives (e.g., obstacle avoidance, joint-limit avoidance) via null-space projection.

### The Jacobian and Velocity Kinematics

The manipulator Jacobian $J(\theta)$ relates joint velocities to end-effector velocity, forming the bridge between kinematics and motion control:

$$\dot{x} = J(\theta)\,\dot{\theta}$$

Where $\dot{x}$ is the end-effector's linear and angular velocity vector, and $\dot{\theta}$ is the vector of joint velocities. The Jacobian is also central to identifying **singularities** — configurations where $J(\theta)$ loses rank, causing the manipulator to lose one or more DOF of achievable end-effector motion regardless of joint velocity magnitude, a critical consideration for both mechanism design (avoiding workspace regions dominated by singularities) and motion control.

### Mechanism Synthesis

Mechanism synthesis is the design process of selecting link lengths, joint types, and their arrangement to produce a specified motion, typically categorized into three synthesis problem types:

- **Function generation** — designing a mechanism so that output motion follows a specified functional relationship to input motion (e.g., a cam profile producing a specific follower displacement curve).
- **Path generation** — designing a mechanism so that a specific point on a coupler link traces a desired path (e.g., a four-bar linkage tracing an approximately straight line over part of its cycle).
- **Motion generation** — designing a mechanism so that a rigid body (not just a single point) passes through a specified sequence of positions and orientations.

**Example**

A four-bar linkage — the simplest closed-loop mechanism with one DOF (by the Kutzbach criterion, with $n=4$, $j_1=4$, giving $M=1$) — is commonly used in robotic gripper designs to convert a single rotary actuator input into a parallel-jaw closing motion at the gripper fingers. Mechanism synthesis here involves selecting the four link lengths such that the coupler point (the gripper finger attachment) traces the desired approximately-linear closing path across the actuator's rotation range, illustrating path generation synthesis applied to a practical robotics mechanism.

### Common Mechanism Types in Robotics and Automation

```mermaid
flowchart TD
    M["Common Mechanisms"]
    M --> FB["Four-Bar Linkage<br/>(grippers, parallel motion)"]
    M --> CAM["Cam-Follower<br/>(timed, non-uniform motion profiles)"]
    M --> GEAR["Gear Trains<br/>(speed/torque conversion)"]
    M --> PS["Parallel/Serial Manipulator<br/>Kinematic Chains"]
    M --> SC["Scotch Yoke / Slider-Crank<br/>(rotary-to-linear conversion)"]
```

- **Serial kinematic chains** — links connected end-to-end in an open chain (e.g., a standard articulated robot arm), offering a large workspace and simple forward kinematics at the cost of accumulated joint error and lower stiffness/payload capacity.
- **Parallel kinematic mechanisms** — multiple kinematic chains connecting a common base to a common end effector in parallel (e.g., a Stewart platform or Delta robot), offering higher stiffness and payload-to-weight ratio at the cost of a more restricted workspace and more complex kinematics (often having straightforward inverse kinematics but difficult forward kinematics — the reverse of the typical serial-manipulator situation).
- **Cam-follower mechanisms** — convert rotary input motion into a precisely timed, arbitrary displacement profile at the follower, common in high-speed automated packaging and assembly machinery where a repeatable, non-uniform motion cycle is required.
- **Gear trains** — provide speed reduction/torque multiplication and directional changes between an actuator and a driven joint, a critical mechanism design element covered further under transmission design.

### Kinematics in the Systems Architecture Context

Kinematic analysis and mechanism synthesis occur during detailed component design at the bottom of the V-model's left leg, realizing the physical architecture allocation established earlier (e.g., allocating the *Actuate Arm Joints* function to a specific serial kinematic chain of revolute joints). Kinematic performance parameters — reachable workspace, singularity locations, positioning repeatability — become verifiable requirements traced back through the requirements engineering hierarchy to system-level functional requirements (e.g., a required reach envelope or positioning accuracy).

### Common Pitfalls

- **Confusing kinematics with dynamics**: specifying a mechanism based only on desired motion (kinematics) without analyzing the forces and torques (dynamics) required to actually produce that motion under load, leading to actuator undersizing discovered only during detailed design or testing.
- **Ignoring singularities during design**: designing a manipulator's link geometry without analyzing where Jacobian singularities occur within the intended workspace, resulting in loss of controllable motion in regions the application actually requires.
- **Over-constraining a mechanism**: specifying more constraints (joints) than the required DOF calls for, which the Kutzbach criterion would flag as $M \leq 0$, often causing binding, excessive internal stress, or manufacturing-tolerance sensitivity in the physical mechanism. [Inference: the practical severity of over-constraint depends on manufacturing tolerances and material compliance, which can sometimes accommodate small deviations from ideal DOF calculations.]
- **Neglecting workspace/singularity trade-offs in parallel mechanisms**: selecting a parallel kinematic architecture for its stiffness advantages without adequately accounting for its typically restricted and more complex-shaped workspace relative to a serial architecture.

**Next Steps**

- Denavit-Hartenberg parameter convention and forward kinematics implementation
- Inverse kinematics solution methods (analytical and numerical/iterative)
- Manipulator Jacobian, singularities, and velocity kinematics
- Dynamics and torque/force analysis (Newton-Euler and Lagrangian formulations)
- Workspace analysis and reachability
- Parallel kinematic mechanism design (Delta robots, Stewart platforms)
- Transmission design: gear trains, belts, and torque/speed conversion
- Actuator selection and sizing based on kinematic/dynamic requirements
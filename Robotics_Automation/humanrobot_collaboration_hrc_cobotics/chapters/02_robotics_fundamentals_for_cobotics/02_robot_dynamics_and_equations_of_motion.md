## Robot Dynamics and Equations of Motion

### Overview

While kinematics describes the geometric relationship between joint values and end-effector pose, dynamics describes the relationship between forces/torques and motion — how a robot actually moves in response to applied joint torques, gravity, external forces, and its own inertial properties. Dynamics is the mathematical foundation for torque control, compliant behavior, and the force-limiting strategies central to safe collaborative operation.

### The General Equations of Motion

For an $n$-joint serial manipulator, the dynamics are governed by the manipulator equation of motion, most commonly expressed in the **Lagrangian form**:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q) + F(\dot{q}) = \tau + \tau_{ext}$$

where:

- $q, \dot{q}, \ddot{q}$ are joint position, velocity, and acceleration vectors,
- $M(q)$ is the $n \times n$ symmetric, positive-definite **mass/inertia matrix**, configuration-dependent,
- $C(q,\dot{q})\dot{q}$ represents **Coriolis and centrifugal torques**, arising from velocity-coupling between joints,
- $G(q)$ is the **gravity torque vector**, configuration-dependent,
- $F(\dot{q})$ represents **friction** (viscous and Coulomb) at the joints,
- $\tau$ is the vector of applied joint torques (from actuators),
- $\tau_{ext}$ represents external torques resulting from contact forces (e.g., human contact, task forces) mapped from Cartesian to joint space via the Jacobian transpose: $\tau_{ext} = J^T(q) F_{ext}$.

### Derivation Approaches

**Lagrangian mechanics**: Derives the equations of motion from the system's kinetic energy $K(q,\dot{q})$ and potential energy $P(q)$, via the Lagrangian $L = K - P$ and the Euler-Lagrange equation:

$$\frac{d}{dt}\left(\frac{\partial L}{\partial \dot{q}_i}\right) - \frac{\partial L}{\partial q_i} = \tau_i$$

This approach is conceptually systematic and well-suited to symbolic derivation and analysis, though computationally less efficient for real-time use in its direct symbolic form.

**Newton-Euler formulation**: An alternative recursive approach that propagates velocities and accelerations outward from the base to the end-effector (forward recursion), then propagates forces and torques inward from the end-effector to the base (backward recursion). This method is computationally more efficient — with complexity linear in the number of joints, $O(n)$ — and is the standard approach used in real-time robot controllers for computed-torque and inverse-dynamics control.

### Forward vs. Inverse Dynamics

- **Inverse dynamics**: Given desired joint positions, velocities, and accelerations, compute the required joint torques $\tau$. This is the computation performed continuously by a robot controller to determine motor commands that will produce a desired trajectory, and is the direction most commonly solved in real-time control.
- **Forward dynamics**: Given applied joint torques, compute the resulting joint accelerations (and, through integration, velocities and positions). This is the direction required for **physics-based simulation**, since simulating a robot's response to control inputs (or external disturbances) requires predicting resulting motion from applied torques.

### Key Dynamic Properties Relevant to Collaborative Robotics

- **Reflected inertia and back-drivability**: A robot's perceived inertia at the end-effector — how much resistance a human feels when pushing on it — depends on the mass matrix $M(q)$ and the actuator's own reflected inertia (amplified by gear reduction ratios). High gear ratios increase torque output but also increase reflected inertia, making the joint harder to back-drive by external force; this is a central design trade-off in collaborative robot actuator selection, and one reason many collaborative arms use lower gear ratios or direct-drive/quasi-direct-drive joints in some links to preserve back-drivability.
- **Gravity compensation**: Because $G(q)$ can be computed from the known kinematic and mass properties of the arm, many collaborative robot controllers actively compensate for gravity torque, so an operator manually moving the arm (hand-guiding) does not need to fight the arm's own weight — the sensed force then more purely reflects the operator's intended input.
- **Friction modeling**: Joint friction (particularly in harmonic-drive or cycloidal gear transmissions common in cobots) is often nonlinear and difficult to model precisely; inaccurate friction compensation degrades the fidelity of torque-based force sensing and compliant control, which is why some collaborative designs favor dedicated torque sensors at the joint output rather than relying solely on motor current as a torque proxy.
- **External force estimation**: Collaborative safety and compliant control depend on distinguishing intended external contact force ($\tau_{ext}$) from the robot's own dynamic torques. This is typically achieved either through direct joint torque sensing (comparing measured torque to the model-predicted torque for the commanded motion) or through momentum-observer techniques that estimate external torque from the residual between expected and actual dynamic behavior.

### Momentum-Based Collision Detection

A widely used technique in collaborative robotics for detecting unexpected contact (collision) without dedicated force/torque sensors at every joint is the **generalized momentum observer**, which estimates external joint torque $\hat\tau_{ext}$ from the discrepancy between the robot's expected dynamic behavior (from the known model) and its actual measured motion, using the generalized momentum $p = M(q)\dot{q}$:

$$\hat\tau_{ext} = K_0\left(p(t) - \int_0^t\left(\tau + \hat\tau_{ext} - C^T(q,\dot{q})\dot{q} - G(q)\right)dt' - p(0)\right)$$

where $K_0$ is an observer gain matrix. This residual signal can trigger a safety-rated stop or a compliant reaction when it exceeds a threshold, without requiring a dedicated force/torque sensor at the point of contact — [Inference] though sensor-based detection generally offers faster and more spatially precise contact localization where cost and design permit its inclusion.

### Diagram: Torque Flow in Dynamics-Based Control

```mermaid
flowchart TD
    Desired["Desired trajectory<br/>q_d, q̇_d, q̈_d"] --> ID["Inverse Dynamics<br/>M(q)q̈ + C(q,q̇)q̇ + G(q)"]
    ID --> TauCmd["Commanded torque τ"]
    TauCmd --> Actuator["Joint actuators"]
    Actuator --> Robot["Robot motion<br/>(actual q, q̇, q̈)"]
    Robot --> Sensors["Joint torque/position sensors"]
    Sensors --> Observer["Momentum Observer /<br/>Torque comparison"]
    Observer --> TauExt["Estimated external torque τ_ext"]
    TauExt -->|exceeds threshold| SafetyReaction["Safety-rated stop or<br/>compliant reaction"]
    Sensors -.feedback.-> ID
```

### Practical Implications for System Design

- **Model accuracy directly affects safety performance**: Since collision detection via momentum observers depends on comparing actual behavior to a dynamic model prediction, inaccuracies in mass, inertia, or friction parameters degrade detection sensitivity and can cause false negatives (missed contact) or false positives (nuisance stops).
- **Payload changes affect dynamics, not just kinematics**: Adding an end-effector or workpiece changes the effective mass matrix $M(q)$ and gravity torque $G(q)$ at the wrist, which most commercial cobot controllers require the operator to specify (payload mass, center of mass, inertia) so the dynamic model — and therefore force sensing and collision detection — remains accurate.
- **Computational efficiency matters for real-time control**: Because inverse dynamics must typically be computed within a control loop running at hundreds of hertz to several kilohertz, the $O(n)$ efficiency of the Newton-Euler recursive formulation over naive symbolic Lagrangian computation is a practical necessity, not merely an academic preference.

### Key Points

- Robot dynamics relates joint torques to motion via the mass/inertia matrix, Coriolis/centrifugal terms, gravity, friction, and external forces — the equation of motion that underlies all torque-based robot control.
- Inverse dynamics (torque from desired motion) is the direction typically solved in real-time control; forward dynamics (motion from applied torque) is the direction required for physics simulation.
- Reflected inertia and back-drivability are dynamics-derived properties directly shaping collaborative robot actuator design, since high gear reduction improves torque output at the cost of making a joint harder to move by external force.
- Momentum-observer-based collision detection allows contact detection without dedicated sensors at every point of possible contact, but its performance depends critically on the accuracy of the underlying dynamic model — including correctly specified payload parameters.

### Related Topics

- Forward and Inverse Kinematics
- Torque-Controlled Joint Design
- Series Elastic Actuators and Variable Stiffness Actuation
- Impedance Control Fundamentals
- Collision Detection and Reaction Strategies
- Physical Human-Robot Interaction (pHRI) Safety Control
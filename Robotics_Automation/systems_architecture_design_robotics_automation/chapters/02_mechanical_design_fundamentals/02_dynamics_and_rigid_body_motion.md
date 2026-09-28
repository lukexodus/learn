## Dynamics and Rigid Body Motion


### Definition and Scope

Dynamics is the branch of mechanics concerned with the relationship between motion and the forces and torques that cause it, extending kinematics (which describes motion geometrically, without reference to cause) by incorporating mass, inertia, and applied loads. Rigid body dynamics specifically treats each body in a mechanism as non-deformable, allowing motion and loading to be fully described by the body's mass properties and the kinematic relationships established during mechanism design. In robotics and automation systems architecture, dynamics analysis is what translates a kinematically valid motion trajectory into the actuator torque, force, and power requirements needed to actually execute it — directly determining actuator sizing, structural loading, and control system design.

**Key Points**

- Dynamics answers **"what forces and torques are required to produce (or result from) a given motion?"**, extending kinematics' purely geometric description of motion.
- A **rigid body** is idealized as non-deformable, meaning all points on the body maintain fixed relative distances; this simplification is valid for most robotic links but breaks down for compliant or flexible-link mechanisms.
- The two standard formulations for deriving equations of motion in robotics are the **Newton-Euler formulation** (force/torque balance, recursive) and the **Lagrangian formulation** (energy-based, systematic for complex multi-body systems).
- Dynamics analysis directly informs **actuator selection and sizing**, structural design margins, and the design of motion control systems, closing the loop from kinematic mechanism design to a physically realizable, controllable system.

### Rigid Body Mass Properties

Before dynamic analysis can proceed, each rigid body's mass distribution must be characterized:

- **Mass** ($m$) — total mass of the body.
- **Center of mass (CoM)** — the point at which the body's mass can be considered concentrated for translational dynamics purposes.
- **Moment of inertia tensor** ($I$) — describes how the body's mass is distributed relative to rotation about each axis, governing rotational (angular) dynamics.

$$I = \begin{bmatrix} I_{xx} & -I_{xy} & -I_{xz} \\ -I_{xy} & I_{yy} & -I_{yz} \\ -I_{xz} & -I_{yz} & I_{zz} \end{bmatrix}$$

Where the diagonal terms are moments of inertia about each axis and the off-diagonal terms are products of inertia; for a body with a principal axis frame aligned to its geometric symmetry, the off-diagonal terms vanish, simplifying subsequent dynamic calculations.

### Newton-Euler Formulation

The Newton-Euler approach applies Newton's second law (translational) and Euler's rotational equation (rotational) to each rigid body individually, propagating forces and torques recursively through a mechanism's kinematic chain.

$$F = m\,a_{CoM}$$



$$\tau = I\,\dot{\omega} + \omega \times (I\,\omega)$$

Where $F$ is the net force on the body, $a_{CoM}$ is the linear acceleration of its center of mass, $\tau$ is the net torque about the center of mass, $I$ is the moment of inertia tensor, and $\omega$ is the angular velocity (with the $\omega \times (I\omega)$ term capturing gyroscopic coupling effects for asymmetric rotating bodies).

For serial-link manipulators, the standard computational approach is the **Recursive Newton-Euler Algorithm (RNEA)**, performed in two passes:

```mermaid
flowchart TD
    subgraph Forward["Forward Pass (base to end effector)"]
        F1["Propagate link velocities<br/>and accelerations outward"]
    end
    subgraph Backward["Backward Pass (end effector to base)"]
        B1["Propagate forces and torques<br/>inward, solving for joint torques"]
    end
    Forward --> Backward
    Backward --> Out["Joint Torques τ<br/>(actuator requirement)"]
```

The forward pass propagates joint velocities and accelerations from the base link outward to the end effector (using the kinematic relationships established via D-H parameters), and the backward pass propagates the resulting inertial forces and any external loads (e.g., a payload at the end effector) back toward the base, solving at each joint for the torque required to produce the commanded motion. RNEA is computationally efficient — its cost scales linearly with the number of links — making it the standard method for real-time inverse dynamics computation in robot controllers.

### Lagrangian Formulation

The Lagrangian formulation derives equations of motion from the system's total kinetic and potential energy, expressed as a function of generalized coordinates (typically the joint variables $q$), avoiding the need to explicitly track internal constraint forces between links.

$$L(q, \dot{q}) = K(q, \dot{q}) - P(q)$$

Where $K$ is total kinetic energy and $P$ is total potential energy of the system, both expressed in terms of the generalized coordinates $q$ and their velocities $\dot{q}$. The equations of motion follow from the Euler-Lagrange equation:

$$\tau_i = \frac{d}{dt}\left(\frac{\partial L}{\partial \dot{q}_i}\right) - \frac{\partial L}{\partial q_i}$$

For a serial-link manipulator, this yields the standard closed-form manipulator dynamics equation:

$$\tau = M(q)\,\ddot{q} + C(q, \dot{q})\,\dot{q} + G(q)$$

Where $M(q)$ is the mass/inertia matrix (configuration-dependent), $C(q, \dot{q})\dot{q}$ represents Coriolis and centrifugal force terms, and $G(q)$ represents gravitational torque contributions. This form is the standard basis for model-based motion control strategies, since each term can be individually computed and compensated for in a control law.

| Formulation | Basis | Computational Character | Typical Use |
| --- | --- | --- | --- |
| Newton-Euler (RNEA) | Force/torque balance, recursive | Efficient, linear in number of links; numerically direct | Real-time inverse dynamics in robot controllers |
| Lagrangian | Energy-based, generalized coordinates | Systematic derivation; yields explicit symbolic equations of motion | Control law design, symbolic/analytical study, simulation model derivation |

### Forward vs Inverse Dynamics

Analogous to the forward/inverse distinction in kinematics, dynamics analysis has two complementary problems:

- **Inverse dynamics** — given a desired motion trajectory ($q$, $\dot{q}$, $\ddot{q}$), compute the joint torques $\tau$ required to produce it; this is the standard real-time computation performed within a robot's motion controller (typically via RNEA) and is also the basis for actuator sizing during mechanism design.
- **Forward dynamics** — given applied joint torques $\tau$, compute the resulting motion ($\ddot{q}$, and by integration, $\dot{q}$ and $q$); this is the standard computation performed in physics-based simulation environments to predict how a mechanism will actually move under a given actuation profile.

### Dynamic Effects Relevant to Robotic Mechanisms

- **Inertial coupling** — motion of one joint in a serial chain induces reactive torque requirements at other joints, captured by the off-diagonal terms of $M(q)$; this coupling is why joint torque requirements cannot be computed independently per joint and must account for the full kinematic chain's configuration.
- **Coriolis and centrifugal effects** — velocity-dependent forces arising from the $C(q,\dot{q})\dot{q}$ term, becoming significant at higher operating speeds and requiring compensation in high-speed or high-precision motion control.
- **Gravitational loading** — configuration-dependent torque from gravity acting on each link's mass, captured by $G(q)$; this term is present even at zero velocity and is a primary driver of static holding-torque requirements for actuator sizing.
- **Payload and external force effects** — an end-effector payload or externally applied force (e.g., contact force during an assembly task) adds directly to the torque balance at each joint via the Jacobian transpose relationship $\tau_{ext} = J^T F_{ext}$, connecting back to the manipulator Jacobian introduced during kinematic analysis.

### Dynamics in Actuator Sizing

**Example**

Sizing the shoulder joint actuator of a six-axis articulated robot arm requires computing the worst-case torque across the arm's full range of motion and payload conditions, combining all dynamic effects: the static gravitational torque from the fully extended arm and maximum-rated payload (typically dominant at low speed), the inertial torque required for maximum specified joint acceleration, and Coriolis/centrifugal contributions at maximum specified joint velocity. The actuator (motor plus any gear reduction) must be sized to deliver at least this worst-case combined torque with adequate margin, directly tracing back to a system-level payload and acceleration requirement established during requirements engineering, and forming a verifiable performance requirement checked during subsystem-level integration and verification per the V-model.

### Dynamics in the Systems Architecture Context

Dynamic analysis sits within detailed component design on the V-model's left leg, following kinematic mechanism synthesis: once a mechanism's geometry and joint arrangement are established, dynamics analysis determines the loads that geometry must actually carry and the actuator specifications required to drive it. Dynamic performance parameters (achievable acceleration under rated payload, maximum sustained torque, structural loading) become verifiable requirements, typically confirmed through a combination of analysis (simulation-based forward/inverse dynamics) and physical test (instrumented load testing) as verification methods.

### Common Pitfalls

- **Sizing actuators from kinematics alone**: selecting actuator torque/power ratings based only on desired velocity/acceleration profiles without incorporating gravitational, inertial, and Coriolis/centrifugal torque contributions, leading to underpowered actuators discovered only during physical testing or field operation.
- **Neglecting configuration-dependence**: assuming a single worst-case torque value is valid across the entire workspace, when in fact $M(q)$ and $G(q)$ vary significantly with joint configuration, requiring analysis across the full range of motion rather than at a single nominal pose.
- **Ignoring payload dynamic effects**: sizing actuators for a payload's static weight alone while neglecting the additional inertial torque the payload's own mass and inertia contribute during acceleration, which can substantially exceed the static holding-torque requirement at high acceleration rates.
- **Treating links as perfectly rigid when they are not**: applying rigid-body dynamics assumptions to mechanisms with significant structural compliance (e.g., long, slender links or lightweight lightweight-optimized arms), where flexible-body effects can introduce vibration and positioning errors not captured by a rigid-body model. [Inference: the threshold at which flexible-body effects become significant is highly design-dependent, varying with link geometry, material stiffness, and operating speed.]

**Next Steps**

- Recursive Newton-Euler Algorithm (RNEA) implementation details
- Lagrangian dynamics derivation for multi-link serial manipulators
- Actuator selection and sizing methodology
- Flexible-body and compliant mechanism dynamics
- Model-based motion control (computed-torque control, feedforward compensation)
- Structural analysis and Finite Element Analysis (FEA) for load-bearing components
- Simulation environments for forward dynamics (physics engines, multi-body simulation)
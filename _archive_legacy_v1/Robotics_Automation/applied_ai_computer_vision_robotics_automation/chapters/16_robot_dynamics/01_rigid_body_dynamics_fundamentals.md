## Rigid Body Dynamics Fundamentals


### Overview

Rigid body dynamics describes the relationship between forces/torques acting on a rigid body and the resulting motion (accelerations), extending kinematics — which describes motion without regard to its causes — to include mass, inertia, and the forces that produce observed motion. This forms the physical foundation for robot dynamics: computing required actuator torques to produce desired motion (inverse dynamics) or predicting resulting motion given applied torques (forward dynamics).

### Newton-Euler Equations

The fundamental equations governing rigid body motion, combining translational (Newton) and rotational (Euler) dynamics.

**Newton's Second Law (Translational)**

$$F = m\dot{v} = ma$$

where $F$ is net force, $m$ is mass, $v$ is linear velocity of the center of mass, and $a$ is linear acceleration.

**Euler's Equation (Rotational)**

$$\tau = I\dot{\omega} + \omega \times (I\omega)$$

where $\tau$ is net torque about the center of mass, $I$ is the inertia tensor, $\omega$ is angular velocity, and the cross-product term captures gyroscopic coupling between rotation about different axes.

**Key Points**

- The gyroscopic term $\omega \times (I\omega)$ vanishes only when $\omega$ is aligned with a principal axis of inertia (or when $I$ is isotropic, e.g., a sphere), meaning general 3D rotational dynamics are coupled and nonlinear even absent external torques
- These equations describe a *single* rigid body; a multi-link robot is a chain of rigid bodies connected by joints, each satisfying its own Newton-Euler equations, coupled through the joint constraint forces/torques between adjacent links

### The Inertia Tensor

**Key Points**

- Characterizes how mass is distributed relative to an axis of rotation, generalizing scalar moment of inertia (used in 2D/planar problems) to a full 3×3 symmetric matrix for 3D rotation:

$$I = \begin{bmatrix} I_{xx} & -I_{xy} & -I_{xz} \\ -I_{xy} & I_{yy} & -I_{yz} \\ -I_{xz} & -I_{yz} & I_{zz} \end{bmatrix}$$

- Diagonal terms ($I_{xx}, I_{yy}, I_{zz}$) are moments of inertia about each axis; off-diagonal terms are products of inertia, which are nonzero unless the chosen axes align with the body's **principal axes** (the orientation in which the inertia tensor is diagonal)
- The inertia tensor is frame-dependent: it must be expressed consistently in a single reference frame (typically the body's own frame, since the tensor is constant in that frame as the body rotates, whereas it would vary with time if expressed in a fixed world frame)
- **Parallel axis theorem** relates the inertia tensor about the center of mass to the inertia tensor about a parallel axis through another point, used when combining inertias of multiple rigid sub-components into a single composite body

### Equations of Motion for Multi-Link Manipulators

For an $n$-joint serial manipulator, the coupled dynamics of all links are compactly expressed as:

$$\tau = M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q)$$

**Key Points**

- $M(q) \in \mathbb{R}^{n \times n}$: the **mass/inertia matrix**, symmetric and positive-definite, capturing how joint accelerations at each joint relate to required torques, including cross-coupling between joints (accelerating one joint affects the torque required at others)
- $C(q,\dot{q})\dot{q}$: **Coriolis and centrifugal terms**, capturing velocity-dependent effects (e.g., an outstretched arm rotating rapidly experiences centrifugal effects that must be counteracted by joint torques even at constant joint velocity)
- $G(q)$: **gravity terms**, the configuration-dependent torque required to hold the manipulator stationary against gravity alone
- This is the manipulator-level generalization of the single-body Newton-Euler equations, and reduces to them directly for a single-link "manipulator"

### Forward vs. Inverse Dynamics

**Key Points**

- **Inverse dynamics**: given desired joint positions, velocities, and accelerations ($q, \dot{q}, \ddot{q}$), compute the required joint torques $\tau$ — directly evaluable from the equation of motion above, and computationally efficient (typically solved via the recursive Newton-Euler algorithm, $O(n)$ in the number of links)
- **Forward dynamics**: given applied joint torques $\tau$, compute resulting joint accelerations $\ddot{q}$ — requires inverting the mass matrix, $\ddot{q} = M(q)^{-1}[\tau - C(q,\dot{q})\dot{q} - G(q)]$, and is used for physics simulation (predicting how a robot moves under given torque commands or external disturbances)
- Inverse dynamics is the more common real-time control computation (used in computed-torque and feedforward control schemes), while forward dynamics is primarily used in simulation

### Recursive Newton-Euler Algorithm (RNEA)

The standard efficient method for computing inverse dynamics, avoiding explicit construction of the full $M(q)$, $C(q,\dot{q})$, $G(q)$ matrices.

**Key Points**

- **Outward recursion** (base to end-effector): propagates link velocities and accelerations along the kinematic chain, computing each link's linear/angular velocity and acceleration from the previous link's values plus the joint's own motion
- **Inward recursion** (end-effector to base): propagates forces and torques backward along the chain, computing each joint's required torque from the link's own inertial forces (via Newton-Euler) plus the force/torque transmitted from the next link outward
- **Key Points**: achieves $O(n)$ computational complexity (linear in the number of links), making it suitable for real-time control loops even for manipulators with many joints, in contrast to naive matrix-based formulations that scale less favorably

### RNEA Two-Pass Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.out { font-family: sans-serif; font-size: 11px; fill: #2e7d32; font-weight: bold; }
.in { font-family: sans-serif; font-size: 11px; fill: #c62828; font-weight: bold; }
\</style\>
<rect class="node" x="30" y="60" width="120" height="45" />
<text class="label" x="90" y="87" text-anchor="middle">Base</text>
<rect class="node" x="220" y="60" width="120" height="45" />
<text class="label" x="280" y="87" text-anchor="middle">Link 1</text>
<rect class="node" x="410" y="60" width="120" height="45" />
<text class="label" x="470" y="87" text-anchor="middle">Link 2</text>
<rect class="node" x="600" y="60" width="120" height="45" />
<text class="label" x="660" y="87" text-anchor="middle">Link n</text>
<line x1="150" y1="82" x2="220" y2="82" stroke="#2e7d32" stroke-width="2" marker-end="url(#ao)" />
<line x1="340" y1="82" x2="410" y2="82" stroke="#2e7d32" stroke-width="2" marker-end="url(#ao)" />
<line x1="530" y1="82" x2="600" y2="82" stroke="#2e7d32" stroke-width="2" marker-end="url(#ao)" />
<text class="out" x="350" y="45" text-anchor="middle">Pass 1 (outward): propagate velocity, acceleration</text>
<line x1="600" y1="150" x2="530" y2="150" stroke="#c62828" stroke-width="2" marker-end="url(#ai)" />
<line x1="410" y1="150" x2="340" y2="150" stroke="#c62828" stroke-width="2" marker-end="url(#ai)" />
<line x1="220" y1="150" x2="150" y2="150" stroke="#c62828" stroke-width="2" marker-end="url(#ai)" />
<text class="in" x="350" y="185" text-anchor="middle">Pass 2 (inward): propagate force, torque -&gt; joint torques</text>
</svg>

### Dynamics Computation Flow

```mermaid
flowchart TD
    A[Joint positions, velocities, desired accelerations] --> B[Outward recursion: compute link velocities and accelerations]
    B --> C[Compute inertial force/torque on each link via Newton-Euler]
    C --> D[Inward recursion: propagate joint forces/torques base-ward]
    D --> E[Extract joint torque tau_i from each joint's force balance]
    E --> F[Full joint torque vector tau = M*qddot + C*qdot + G]
    F --> G{Forward or inverse dynamics needed?}
    G -->|Inverse: given qddot, solve tau| H[Torque command for control]
    G -->|Forward: given tau, solve qddot| I[Invert mass matrix M for simulation]
```

### Practical Considerations

- **Model accuracy dependency**: inverse dynamics-based control (computed-torque control, feedforward gravity/Coriolis compensation) is only as accurate as the underlying inertial parameters (mass, center of mass, inertia tensor per link); [Inference] parameter identification errors translate directly into torque-tracking error, though the practical sensitivity varies with manipulator speed and configuration
- **Friction and non-rigid effects**: the Newton-Euler/Lagrangian formulation above assumes ideal rigid bodies and frictionless joints; real manipulators require additional friction models (viscous, Coulomb, Stribeck) and sometimes joint/link flexibility terms layered onto the rigid-body equations for accurate real-world torque prediction
- **Simulation stability**: forward dynamics integration (for physics simulation) requires numerical integration of the resulting acceleration over time; stiff dynamics (e.g., very different link masses/inertias, or near-singular mass matrices) can produce numerical instability requiring careful integrator selection and small time steps

### Example

For a single pendulum link (mass $m$, length $l$, rotating about a fixed pivot under gravity $g$), the equation of motion reduces to the classic scalar form:

$$ml^2\ddot{\theta} + mgl\sin\theta = \tau$$

Here $M(q) = ml^2$ (constant, since it's a single link with no configuration-dependent cross-coupling), $C(q,\dot{q})\dot{q} = 0$ (no Coriolis effect in a single-DOF system), and $G(q) = mgl\sin\theta$ (the gravity torque, which varies with the pendulum's angle from vertical).

### Conclusion

Rigid body dynamics — via the Newton-Euler equations and their efficient recursive computation — provides the physical model connecting joint torques to resulting motion, forming the basis for both physics simulation (forward dynamics) and model-based control strategies like computed-torque control (inverse dynamics). Understanding the structure of the manipulator equation of motion ($M$, $C$, $G$ terms) clarifies why manipulator control must account for configuration-dependent inertia, velocity-dependent coupling, and gravity compensation simultaneously, rather than treating each joint as an independent single-DOF system.

### Related Topics

- Lagrangian mechanics formulation of robot dynamics
- Recursive Newton-Euler algorithm implementation details
- Computed-torque and feedforward dynamic control
- Friction modeling (Coulomb, viscous, Stribeck effects)
- Forward dynamics simulation and numerical integration methods
- Inertial parameter identification for manipulators
- Floating-base dynamics for mobile/legged robots
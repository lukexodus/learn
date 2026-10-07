## Rigid Body Dynamics and Equations of Motion

### Overview

Rigid body dynamics extends the purely geometric relationships of kinematics — coordinate frames, forward/inverse kinematics, and workspace already established — by introducing forces, torques, mass, and inertia to describe *how* a robot moves under applied actuator effort and external loads, rather than merely describing *what* configurations are geometrically possible. The equations of motion derived from rigid body dynamics are what actually connect a robot's control software commands (torques or forces) to its resulting physical motion, making this the essential link between the kinematic chain's geometry and the control system architectures that command it.

### Rigid Body Assumptions and Fundamentals

#### Definition and Characteristics

A rigid body is an idealized solid object whose shape does not deform under applied forces — all points within it maintain fixed relative distances — allowing its motion to be fully described by the motion of a single reference point plus its orientation, rather than requiring a description of every point's individual motion.

**Key Points**

- **Mass properties**: Every rigid body is characterized by its mass $m$, the location of its center of mass, and its inertia tensor $I$ (a $3\times3$ symmetric matrix describing how mass is distributed relative to the center of mass, governing rotational resistance to angular acceleration about each axis).
- **Newton-Euler equations**: The motion of a single rigid body is governed by two coupled vector equations: Newton's equation for translational motion, $F = m\,a$ (net force equals mass times linear acceleration of the center of mass), and Euler's equation for rotational motion, $\tau = I\dot\omega + \omega \times (I\omega)$ (net torque equals the rate of change of angular momentum, including a coupling term from the body's own rotation).
- **Rigidity assumption limitation**: Real robot links do exhibit some structural compliance (flexing) under load, which the rigid body assumption neglects; this is typically acceptable for stiff, well-designed structures but becomes a significant source of modeling error for lightweight, compliant, or high-speed mechanisms.

**Example**

A single rotating link with mass concentrated at its far end (a simplified pendulum-like model) has its rotational dynamics governed by $\tau = I\dot\omega$, where $I = m l^2$ for a point mass $m$ at distance $l$ from the rotation axis — directly showing how the equations of motion depend on both the applied torque and the body's mass distribution.

### Equations of Motion for Kinematic Chains

#### The Manipulator Equation

For a serial chain of rigid bodies (as in a robotic manipulator), the combined dynamics of all links, coupled through the joints, are compactly expressed in the standard manipulator equation of motion:

$$M(\theta)\ddot\theta + C(\theta, \dot\theta)\dot\theta + G(\theta) = \tau$$

**Key Points**

- **Mass/inertia matrix $M(\theta)$**: A configuration-dependent, symmetric positive-definite matrix capturing the combined inertial properties of all links as "seen" at each joint; it couples joint accelerations across the whole chain (accelerating one joint requires torque that depends on the position of all other joints).
- **Coriolis and centrifugal term $C(\theta,\dot\theta)\dot\theta$**: Captures velocity-dependent coupling forces arising from the relative motion between links — forces present even at zero acceleration whenever multiple joints are moving simultaneously, analogous to (but generally more complex than) the Coriolis and centrifugal terms in classical rotating-frame mechanics.
- **Gravity term $G(\theta)$**: The configuration-dependent torque required at each joint purely to counteract gravity's effect on the manipulator's own mass distribution, vanishing only at specific configurations (e.g., a fully vertical link produces no gravity torque about its own axis).
- **Joint torque/force $\tau$**: The vector of torques (revolute joints) or forces (prismatic joints) actually applied by the actuators, which the control software (as discussed in relation to control system architecture) must compute or command to achieve desired motion.

**Example**

For the earlier 2-link planar arm, the full manipulator equation expands each of $M(\theta)$, $C(\theta,\dot\theta)$, and $G(\theta)$ as explicit trigonometric functions of $\theta_1$ and $\theta_2$; even in this simple 2-DOF case, $M(\theta)$ has off-diagonal terms showing that angular acceleration of joint 2 induces a coupled torque requirement at joint 1, illustrating the general principle that joints in a kinematic chain cannot be treated as dynamically independent.

#### Forward and Inverse Dynamics

**Key Points**

- **Inverse dynamics**: Given a desired joint trajectory ($\theta(t)$, $\dot\theta(t)$, $\ddot\theta(t)$), inverse dynamics computes the joint torques $\tau$ required to produce that motion, by direct substitution into the manipulator equation — computationally efficient and commonly solved via the recursive Newton-Euler algorithm, which propagates velocities and accelerations outward along the chain and forces/torques back inward.
- **Forward dynamics**: Given applied joint torques $\tau$, forward dynamics computes the resulting joint accelerations $\ddot\theta = M(\theta)^{-1}\left[\tau - C(\theta,\dot\theta)\dot\theta - G(\theta)\right]$, requiring inversion of the mass matrix — computationally more expensive than inverse dynamics and central to physical simulation, where a system's motion must be predicted forward in time from applied forces.
- **Use in control**: Inverse dynamics is the computational core of model-based control strategies such as computed-torque control and feedforward gravity/friction compensation, where the controller uses the dynamics model directly to compute the torques needed for a desired trajectory, rather than relying purely on feedback error correction.

### Comparison of Forward and Inverse Dynamics

| Aspect | Inverse Dynamics | Forward Dynamics |
| --- | --- | --- |
| Input | Desired trajectory $(\theta, \dot\theta, \ddot\theta)$ | Applied torques $\tau$ |
| Output | Required joint torques $\tau$ | Resulting joint accelerations $\ddot\theta$ |
| Computational cost | Lower (no matrix inversion; recursive algorithm) | Higher (requires $M(\theta)^{-1}$) |
| Typical use | Model-based control, feedforward torque computation | Physics simulation, predicting motion under given forces |

### Illustration: Manipulator Equation Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" font-family="sans-serif">
<text x="350" y="26" font-size="16" font-weight="bold" text-anchor="middle">Manipulator Equation of Motion (svg_diagram)</text>
<rect x="40" y="70" width="150" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="115" y="100" font-size="12" text-anchor="middle" font-weight="bold">M(θ) θ̈</text>
<text x="115" y="120" font-size="10" text-anchor="middle">Inertial coupling</text>

<text x="210" y="110" font-size="18" text-anchor="middle">+</text>

<rect x="230" y="70" width="180" height="70" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="2" />
<text x="320" y="100" font-size="12" text-anchor="middle" font-weight="bold">C(θ,θ̇) θ̇</text>
<text x="320" y="120" font-size="10" text-anchor="middle">Coriolis/centrifugal</text>

<text x="420" y="110" font-size="18" text-anchor="middle">+</text>

<rect x="440" y="70" width="150" height="70" rx="8" fill="#e6fcf5" stroke="#0ca678" stroke-width="2" />
<text x="515" y="100" font-size="12" text-anchor="middle" font-weight="bold">G(θ)</text>
<text x="515" y="120" font-size="10" text-anchor="middle">Gravity torque</text>

<text x="610" y="110" font-size="18" text-anchor="middle">=</text>

<rect x="630" y="70" width="55" height="70" rx="8" fill="#f3f0ff" stroke="#7048e8" stroke-width="2" />
<text x="657" y="100" font-size="12" text-anchor="middle" font-weight="bold">τ</text>
<text x="657" y="120" font-size="9" text-anchor="middle">Applied</text>
<line x1="115" y1="140" x2="115" y2="180" stroke="#3b5bdb" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="115" y="200" font-size="9" text-anchor="middle">depends on link mass,</text>
<text x="115" y="213" font-size="9" text-anchor="middle">inertia tensor, geometry</text>
<line x1="320" y1="140" x2="320" y2="180" stroke="#e8590c" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="320" y="200" font-size="9" text-anchor="middle">nonzero only when</text>
<text x="320" y="213" font-size="9" text-anchor="middle">multiple joints move</text>
<line x1="515" y1="140" x2="515" y2="180" stroke="#0ca678" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="515" y="200" font-size="9" text-anchor="middle">vanishes at specific</text>
<text x="515" y="213" font-size="9" text-anchor="middle">configurations only</text>

<text x="350" y="270" font-size="11" text-anchor="middle">Inverse dynamics: solve for τ given desired θ, θ̇, θ̈</text>

<text x="350" y="288" font-size="11" text-anchor="middle">Forward dynamics: solve for θ̈ given applied τ (requires M⁻¹)</text>

</svg>

### Dynamics Computation Flow

```mermaid
flowchart TD
    A["Kinematic chain geometry
    (from DH parameters / homogeneous transforms)"] --> B["Mass properties per link
    (mass, center of mass, inertia tensor)"]
    B --> C["Manipulator equation
    M(θ)θ̈ + C(θ,θ̇)θ̇ + G(θ) = τ"]
    C -->|"Given desired θ, θ̇, θ̈"| D["Inverse Dynamics
    (Recursive Newton-Euler)"]
    D --> E["Required joint torques τ"]
    C -->|"Given applied τ"| F["Forward Dynamics
    (requires M⁻¹)"]
    F --> G["Resulting joint accelerations θ̈"]
```

### Relevance to Modular and Agile Robotic Design

**Key Points**

- In a modular robot, each module's mass, center of mass, and inertia tensor are properties that, like DH parameters for kinematics, can in principle be published as part of the module's interface specification, allowing the composite $M(\theta)$, $C(\theta,\dot\theta)$, and $G(\theta)$ terms for an assembled configuration to be computed automatically via the same recursive algorithms used for purpose-built manipulators.
- Because $M(\theta)$ is configuration-dependent and couples across the entire chain, adding or removing a module at any point in a modular assembly changes the dynamic behavior (required torques, achievable accelerations) at every other joint in the chain, not merely at the point of modification — an important caveat for agile, iterative hardware development where module configurations may change frequently between design iterations.

### Common Pitfalls

- **Neglecting velocity-dependent coupling terms**: Approximating a fast-moving, multi-joint manipulator's dynamics using only the inertia and gravity terms (ignoring $C(\theta,\dot\theta)\dot\theta$) can produce significant control error at high speeds, since Coriolis and centrifugal effects grow with the square of joint velocity.
- **Confusing rigid-body dynamics with kinematics**: Applying purely kinematic reasoning (position/velocity relationships) to questions that fundamentally require force/torque analysis (e.g., "how much torque does this joint need to hold this payload against gravity") is a common conceptual error for those newly transitioning from kinematics to dynamics.
- **Underestimating unmodeled dynamics**: Friction, actuator dynamics, and structural compliance are frequently omitted from the idealized rigid-body manipulator equation for tractability. [Inference] In practice, these unmodeled effects are widely reported as a leading source of discrepancy between predicted and actual torque requirements, particularly at low speeds where friction dominates and at high speeds where structural flexibility becomes significant, though the specific magnitude is implementation- and hardware-dependent.

### Conclusion

Rigid body dynamics and the resulting manipulator equation of motion provide the essential force-and-torque-level description of robot behavior that pure kinematics cannot supply: while kinematics answers "where" and "how fast," dynamics answers "how much force or torque is required" to achieve that motion, accounting for inertia, velocity-coupling, and gravity effects across the entire kinematic chain. This equation of motion is the direct input to model-based control strategies and physical simulation, and — particularly in modular robotic systems — must be recomputed whenever the physical configuration of the system changes, since dynamic coupling extends across the entire chain rather than remaining local to any single modified joint.

**Related Topics**

- Recursive Newton-Euler algorithm implementation details
- Lagrangian formulation of manipulator dynamics as an alternative to Newton-Euler
- Computed-torque and feedforward control strategies
- Friction modeling (Coulomb, viscous, Stribeck) in robotic joints
- Structural compliance and flexible-link dynamics modeling
- Physics engine implementations of forward dynamics for simulation
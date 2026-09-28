## Newtonian Mechanics for Robotic Systems


### Purpose and Context

Newtonian mechanics provides the foundational free-body-diagram-based methodology for deriving the equations of motion (EOM) of robotic systems — from single-link actuators to multi-link manipulators and mobile platforms. In control system design, these EOM are the "plant" that a controller (PID or otherwise) must regulate. Unlike Lagrangian mechanics, which derives EOM from energy functions, the Newtonian approach works directly with forces, torques, and accelerations on each rigid body, making it more intuitive for simple systems but considerably more algebraically complex for systems with many coupled bodies.

### Core Physical Laws

**Newton's Second Law (Translational)**

$$\sum \mathbf{F} = m\mathbf{a} = m\ddot{\mathbf{x}}$$

For a rigid body of mass $m$, the net external force vector equals mass times linear acceleration.

**Euler's Second Law (Rotational analogue)**

$$\sum \boldsymbol{\tau} = I\boldsymbol{\alpha} + \boldsymbol{\omega} \times (I\boldsymbol{\omega})$$

where $I$ is the moment of inertia tensor, $\boldsymbol{\alpha}$ is angular acceleration, and $\boldsymbol{\omega}$ is angular velocity. The cross-product term is the **gyroscopic/Coriolis coupling** and vanishes only for pure planar rotation about a principal axis, where the equation reduces to the familiar scalar form:

$$\tau = I\alpha$$

**[Inference]** For most introductory robotics courses covering single-link or planar 2-link arms, the scalar form is sufficient and the full tensor equation is deferred to advanced dynamics coursework.

### Free-Body Diagram Methodology

The Newton-Euler approach to deriving a robot's EOM follows a systematic procedure:

1. **Isolate each rigid body** (link) in the kinematic chain
2. **Identify all external forces/torques**: gravity, actuator torque/force, joint reaction forces, contact/friction forces, applied disturbances
3. **Apply Newton's second law** for translational motion of the link's center of mass
4. **Apply Euler's equation** for rotational motion about the center of mass
5. **Apply constraint equations** relating adjacent links (joint constraints — revolute or prismatic)
6. **Eliminate internal reaction forces** through substitution, propagating from the outermost link inward (or via the recursive Newton-Euler algorithm for serial manipulators)

### Worked Example: Single-Link Rotational Actuator (DC Motor + Arm)

This is the canonical control-theory example bridging Newtonian mechanics directly to a transfer function.

Consider a rigid arm of moment of inertia $J$, driven by torque $\tau(t)$, with viscous friction coefficient $b$ opposing angular velocity $\dot{\theta}$:

$$J\ddot{\theta} + b\dot{\theta} = \tau(t)$$

This is a direct application of $\sum \tau = I\alpha$, where the friction term $-b\dot\theta$ is one of the "external torques" from step 2 above.

**Laplace transform** (zero initial conditions):

$$Js^2\Theta(s) + bs\Theta(s) = T(s)$$



$$\frac{\Theta(s)}{T(s)} = \frac{1}{s(Js+b)}$$

This transfer function — an integrator cascaded with a first-order lag — is the standard plant model used throughout introductory PID design examples for angular position control.

If gravity acts on the arm at angle $\theta$ from horizontal with center-of-mass distance $\ell$ and mass $m$, an additional nonlinear restoring torque appears:

$$J\ddot{\theta} + b\dot{\theta} + mg\ell\cos\theta = \tau(t)$$

This nonlinear term is why single-link "pendulum arm" control problems require either linearization about an operating point or nonlinear control techniques — a direct illustration of where pure Newtonian derivation exposes control-relevant nonlinearity.

### Worked Example: Two-Link Planar Manipulator (Coupling Illustration)

For a 2-link arm, the Newton-Euler method reveals **inertial coupling** between joints — a phenomenon central to why multi-DOF robots cannot be controlled as independent single-input-single-output loops without compensation.

The resulting EOM take the general manipulator form:

$$M(\theta)\ddot{\theta} + C(\theta,\dot\theta)\dot\theta + G(\theta) = \tau$$

where:

- $M(\theta)$ — mass/inertia matrix (configuration-dependent; **off-diagonal terms represent inertial coupling** between joints)
- $C(\theta,\dot\theta)\dot\theta$ — Coriolis and centrifugal force vector (quadratic in velocity)
- $G(\theta)$ — gravity vector

**[Inference]** This matrix form is more commonly derived via the Lagrangian (energy) method in practice because the Newtonian approach requires explicitly tracking internal joint reaction forces between links, which grows combinatorially complex beyond 2–3 links — but the underlying physics and resulting matrix structure are identical regardless of derivation method.

### Recursive Newton-Euler Algorithm (RNEA)

For serial-chain manipulators with $n$ links, the standard efficient computational form has two passes:

**Outward pass** (link 1 to $n$): propagate velocities and accelerations from base to end-effector using the kinematic chain.

$$\boldsymbol{\omega}_{i} = \boldsymbol{\omega}_{i-1} + \dot\theta_i \hat{z}_{i-1}$$



$$\boldsymbol{\alpha}_i = \boldsymbol{\alpha}_{i-1} + \ddot\theta_i \hat z_{i-1} + \boldsymbol{\omega}_i \times \dot\theta_i \hat z_{i-1}$$

**Inward pass** (link $n$ to 1): propagate forces and torques from end-effector back to base, solving for required joint actuator torques.

$$\mathbf{f}_i = \mathbf{f}_{i+1} + m_i \mathbf{a}_{c,i}$$



$$\boldsymbol{\tau}_i = \boldsymbol{\tau}_{i+1} + \mathbf{f}_i \times \mathbf{r}_i + I_i\boldsymbol{\alpha}_i + \boldsymbol{\omega}_i \times (I_i \boldsymbol{\omega}_i)$$

This algorithm has $O(n)$ computational complexity in the number of links, making it the standard method for real-time inverse dynamics computation in robot controllers (as opposed to symbolic Lagrangian derivation, which produces closed-form but computationally heavier expressions).

### Diagram: Newton-Euler Derivation Flow

```mermaid
flowchart TD
    A[Isolate rigid body / link] --> B[Draw free body diagram]
    B --> C[Identify external forces and torques]
    C --> D[Apply F = m a to center of mass]
    C --> E[Apply tau = I alpha about center of mass]
    D --> F[Apply joint constraint equations]
    E --> F
    F --> G[Eliminate internal reaction forces]
    G --> H[Equations of motion: M theta_ddot + C theta_dot + G = tau]
    H --> I[Laplace transform for linear/linearized case]
    I --> J[Transfer function: plant model for controller design]
```

### Relevance to Control System Design

| Newtonian mechanics output | Control theory usage |
| --- | --- |
| Linear/linearized EOM | Transfer function derivation (Laplace domain) |
| Mass/inertia matrix $M(\theta)$ | State-space plant model, feedforward compensation |
| Nonlinear terms ($C$, $G$) | Justification for gain-scheduling, feedback linearization, or nonlinear control |
| Friction/damping coefficients | Determines open-loop pole locations, informs PID gain tuning |
| Joint coupling (off-diagonal $M$) | Motivates decentralized vs. centralized/MIMO control architecture choice |

### Linearization for Control Design

Since most classical control techniques (PID, root locus, frequency response) assume linear time-invariant (LTI) plants, nonlinear Newtonian EOM are typically linearized about an equilibrium/operating point $(\theta_0, \dot\theta_0)$ using a first-order Taylor expansion:

$$\delta\ddot\theta \approx -\frac{\partial G}{\partial \theta}\bigg|_{\theta_0} \delta\theta - \frac{b}{J}\delta\dot\theta + \frac{1}{J}\delta\tau$$

This linearized model is what actually gets converted into the transfer function used for classical PID tuning; the validity of the resulting controller is bounded by how far the system operates from $\theta_0$. Behavior may vary significantly if the robot operates over a wide range of configurations, which is a primary motivation for adaptive or gain-scheduled control in robotic manipulators.

**Related Topics**

- Lagrangian mechanics and energy-based EOM derivation
- State-space representation of robotic manipulator dynamics
- Linearization and Jacobian linearization about equilibrium points
- Denavit-Hartenberg convention and forward kinematics
- Inverse dynamics and computed-torque control
- Coriolis and centrifugal force compensation in multi-link systems
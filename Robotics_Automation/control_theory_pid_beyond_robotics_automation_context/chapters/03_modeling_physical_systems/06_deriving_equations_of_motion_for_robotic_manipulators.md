## Deriving Equations of Motion for Robotic Manipulators


### Purpose and Context

This topic synthesizes the individual-link mechanics established previously (Newtonian mechanics for robotic systems, moments of inertia, DC motor actuation) into the general systematic methodology for deriving the coupled, nonlinear equations of motion (EOM) of a multi-link serial robotic manipulator. Unlike the single-link and simple mechanical/electrical systems treated so far, an $n$-link manipulator produces a **matrix differential equation** with configuration-dependent coefficients — this is the standard plant model underlying inverse dynamics, computed-torque control, and trajectory tracking in robotics.

### The General Manipulator Equation

For an $n$-degree-of-freedom serial manipulator with joint variables $\mathbf{q} = [q_1, q_2, \ldots, q_n]^T$ (each $q_i$ a joint angle for revolute joints or displacement for prismatic joints), the equations of motion take the standard form:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) + F(\dot{\mathbf{q}}) = \boldsymbol{\tau}$$

| Term | Name | Description |
| --- | --- | --- |
| $M(\mathbf{q})$ | Mass/inertia matrix | $n\times n$, symmetric positive definite; configuration-dependent |
| $C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}}$ | Coriolis and centrifugal terms | Quadratic in joint velocities |
| $G(\mathbf{q})$ | Gravity vector | Configuration-dependent gravitational loading |
| $F(\dot{\mathbf{q}})$ | Friction terms | Viscous ($b\dot q$) and/or Coulomb friction |
| $\boldsymbol{\tau}$ | Joint torque/force vector | Actuator inputs |

This structure is the central object of study in manipulator dynamics — every downstream control technique (computed torque, feedback linearization, adaptive control) is built by manipulating this equation.

### Two Derivation Methodologies

There are two standard, mathematically equivalent approaches to deriving this equation:

**1. Newton-Euler (recursive, force-based)**: applies $\sum F = ma$ and $\sum\tau = I\alpha$ to each link individually via free-body diagrams, propagating velocities/accelerations outward and forces/torques inward along the kinematic chain. Computationally efficient ($O(n)$), well-suited to numerical/real-time implementation, but requires explicit bookkeeping of internal joint reaction forces between links.

**2. Lagrangian (energy-based)**: derives EOM from the system's total kinetic and potential energy using the Euler-Lagrange equation, without needing to track internal constraint forces at all. Produces the $M$, $C$, $G$ structure directly and symbolically, at the cost of higher computational complexity for large $n$.

**[Inference]** In practice, symbolic derivation for documentation or controller synthesis is most often done via the Lagrangian method for its algebraic transparency, while real-time inverse dynamics computation on physical robot controllers uses the recursive Newton-Euler algorithm for its computational efficiency — both are standard, and the choice is an implementation trade-off rather than a difference in underlying physics.

### Lagrangian Derivation Procedure

**Step 1 — Define the Lagrangian:**

$$\mathcal{L}(\mathbf{q},\dot{\mathbf{q}}) = K(\mathbf{q},\dot{\mathbf{q}}) - P(\mathbf{q})$$

where $K$ is total kinetic energy and $P$ is total potential energy of the system.

**Step 2 — Compute total kinetic energy** by summing over all links, using each link's linear and angular velocity (obtained from forward kinematics/Jacobians):

$$K = \sum_{i=1}^{n}\left(\frac{1}{2}m_i \mathbf{v}_{c_i}^T\mathbf{v}_{c_i} + \frac{1}{2}\boldsymbol{\omega}_i^T I_i\boldsymbol{\omega}_i\right)$$

This can be shown to always reduce to the quadratic form $K = \frac{1}{2}\dot{\mathbf{q}}^TM(\mathbf{q})\dot{\mathbf{q}}$, which is precisely how the mass matrix $M(\mathbf{q})$ is formally defined.

**Step 3 — Compute total potential energy** (gravitational, and elastic if joint springs are present):

$$P = \sum_{i=1}^n m_i g h_i(\mathbf{q})$$

where $h_i(\mathbf{q})$ is the height of link $i$'s center of mass, a function of joint configuration.

**Step 4 — Apply the Euler-Lagrange equation** for each joint $i$:

$$\frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot q_i}\right) - \frac{\partial \mathcal{L}}{\partial q_i} = \tau_i, \qquad i = 1,\ldots,n$$

Carrying out this differentiation for all $n$ joints and collecting terms systematically produces the $M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = \boldsymbol{\tau}$ form directly, with:

$$G_i(\mathbf{q}) = \frac{\partial P}{\partial q_i}$$

### Worked Example: Two-Link Planar Manipulator

Consider a 2-link planar arm with link masses $m_1, m_2$ concentrated at each link's end (point-mass simplification), link lengths $\ell_1,\ell_2$, joint angles $q_1, q_2$ (both revolute), moving in a vertical plane under gravity $g$.

**Forward kinematics of the second link's mass position:**

$$x_2 = \ell_1\cos q_1 + \ell_2\cos(q_1+q_2), \qquad y_2 = \ell_1\sin q_1 + \ell_2\sin(q_1+q_2)$$

Differentiating and forming the kinetic energy, then applying the Euler-Lagrange equation (a standard, extensively documented derivation), yields the mass matrix:

$$M(\mathbf{q}) = \begin{bmatrix} m_1\ell_1^2 + m_2(\ell_1^2+\ell_2^2+2\ell_1\ell_2\cos q_2) & m_2(\ell_2^2+\ell_1\ell_2\cos q_2)\\ m_2(\ell_2^2+\ell_1\ell_2\cos q_2) & m_2\ell_2^2\end{bmatrix}$$

The **off-diagonal terms** ($m_2\ell_1\ell_2\cos q_2$ appearing in both $M_{12}$ and $M_{21}$) are the direct mathematical manifestation of **inertial coupling** between the two joints: accelerating joint 2 induces a reaction on joint 1 and vice versa, a phenomenon entirely absent from single-link analysis and central to why independent-joint PID control degrades in performance for fast, coupled multi-link motion.

The Coriolis/centrifugal matrix (standard result for this configuration):

$$C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} = \begin{bmatrix} -m_2\ell_1\ell_2\sin q_2\, (2\dot q_1\dot q_2+\dot q_2^2)\\ m_2\ell_1\ell_2\sin q_2\,\dot q_1^2\end{bmatrix}$$

Gravity vector:

$$G(\mathbf{q}) = \begin{bmatrix}(m_1+m_2)g\ell_1\cos q_1 + m_2g\ell_2\cos(q_1+q_2)\\ m_2g\ell_2\cos(q_1+q_2)\end{bmatrix}$$

### Key Structural Properties (Relevant to Control Design)

- **$M(\mathbf{q})$ is always symmetric and positive definite** — a consequence of kinetic energy being a positive quadratic form; this guarantees $M^{-1}$ always exists, which is essential for computed-torque control (which requires inverting $M$).
- **Skew-symmetry property**: $\dot M(\mathbf{q}) - 2C(\mathbf{q},\dot{\mathbf{q}})$ is always skew-symmetric under the standard (Christoffel-symbol) definition of $C$ — a property exploited in Lyapunov-based stability proofs for nonlinear manipulator controllers.
- **$C$ is not unique**: multiple valid matrix factorizations of the Coriolis/centrifugal terms exist for a given physical system; the skew-symmetry property above holds specifically for the standard Christoffel-symbol construction.

### Diagram: Derivation Workflow

```mermaid
flowchart TD
    A[Define generalized coordinates q] --> B[Forward kinematics: link positions/orientations as functions of q]
    B --> C[Compute linear and angular velocity of each link via Jacobians]
    C --> D[Total kinetic energy K = sum of per-link KE]
    D --> E[Express K in quadratic form: derive M of q]
    B --> F[Total potential energy P: gravitational plus elastic]
    F --> G[Derive gravity vector G of q]
    D --> H[Apply Euler-Lagrange equation per joint]
    G --> H
    H --> I[Collect terms: M q_ddot + C q_dot + G = tau]
    I --> J[Add friction/damping terms F of q_dot]
    J --> K[Final manipulator equation of motion]
```

### Linearization for Classical Control

Since $M$, $C$, $G$ are nonlinear (trigonometric) functions of $\mathbf{q}$, classical PID and transfer-function techniques require linearization about an operating point $\mathbf{q}_0$ (commonly a fixed pose or along a nominal trajectory):

$$M(\mathbf{q}_0)\delta\ddot{\mathbf{q}} + \left[\frac{\partial(C\dot{\mathbf{q}})}{\partial\dot{\mathbf{q}}}\right]_{0}\delta\dot{\mathbf{q}} + \left[\frac{\partial G}{\partial \mathbf{q}}\right]_0\delta\mathbf{q} \approx \delta\boldsymbol{\tau}$$

This produces a **coupled linear MIMO system**, in contrast to the decoupled SISO transfer functions derived for single-link systems — motivating either (a) decentralized PID per joint with the coupling terms treated as disturbances to be rejected, or (b) full MIMO state-space/computed-torque control that explicitly cancels the nonlinear terms.

### Common Pitfalls

- **Neglecting distributed mass in favor of point-mass simplification** without justification: real links have distributed inertia requiring the full $I_i$ tensor and parallel-axis-corrected inertia terms, not just point masses at the link tips.
- **Incorrect Coriolis matrix construction**: $C$ derived via careless differentiation may fail the skew-symmetry property, which signals an algebraic error, since the true physical $C$ (via Christoffel symbols) always satisfies it.
- **Applying single-link transfer function intuition directly to multi-link systems**: ignoring $M$'s off-diagonal coupling terms leads to inaccurate control design for fast or heavily loaded multi-DOF motion — a common conceptual error when generalizing prematurely from single-link results.
- **[Unverified]** Joint flexibility (non-rigid transmission, common in harmonic-drive-actuated robots) is not captured by the rigid-body EOM above and requires an extended flexible-joint dynamic model; the significance of this omission depends on the specific actuator/transmission hardware.

**Related Topics**

- Newtonian mechanics for robotic systems (single-link Newton-Euler foundation)
- Mechanical rotational systems and moments of inertia (per-link inertia modeling)
- Computed-torque control and feedback linearization
- Recursive Newton-Euler algorithm (efficient numerical inverse dynamics)
- State-space representation of nonlinear MIMO systems
- Trajectory planning and inverse kinematics for manipulators
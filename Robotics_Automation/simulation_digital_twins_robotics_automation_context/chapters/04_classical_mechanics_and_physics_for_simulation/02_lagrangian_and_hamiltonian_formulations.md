## Lagrangian and Hamiltonian Formulations


### Motivation: Beyond Newtonian Vector Mechanics

Newtonian mechanics, formulated with explicit force vectors ($\vec{F} = m\vec{a}$), becomes cumbersome for systems with constraints (joints restricting relative motion, contact surfaces limiting movement) since constraint forces must be explicitly identified and included in the force balance. Lagrangian and Hamiltonian mechanics are reformulations of classical mechanics built on energy quantities rather than force vectors, allowing constraints to be handled through choice of coordinates rather than explicit constraint-force bookkeeping. Both formulations are mathematically equivalent to Newtonian mechanics — they produce identical predictions — but offer computational and conceptual advantages for articulated multi-body systems such as robotic manipulators.

### Generalized Coordinates

Both formulations begin by describing a system's configuration using **generalized coordinates** $q = (q_1, q_2, \ldots, q_n)$ — a minimal set of independent variables that fully specify the system's configuration, where $n$ is the number of degrees of freedom. For a robotic arm with revolute joints, the generalized coordinates are simply the joint angles, automatically satisfying joint constraints by construction, since any value of the joint angles produces a kinematically valid configuration.

**Key Points**

- This is the essential advantage over maximal-coordinate Newtonian formulations: a serial-chain manipulator with $n$ revolute joints requires only $n$ generalized coordinates, rather than $6 \times (\text{number of links})$ Cartesian coordinates with explicit joint-constraint equations.
- Generalized coordinates need not have units of length — they may be angles, or any parametrization that uniquely determines configuration.

### The Lagrangian Formulation

The **Lagrangian** $L$ is defined as the difference between kinetic energy $T$ and potential energy $V$, expressed as a function of generalized coordinates $q$ and generalized velocities $\dot{q}$:

$$L(q, \dot{q}) = T(q, \dot{q}) - V(q)$$

The equations of motion follow from the **Euler-Lagrange equation**, derived from Hamilton's principle of stationary action (the actual path taken by a system extremizes the integral of $L$ over time):

$$\frac{d}{dt}\left(\frac{\partial L}{\partial \dot{q}_i}\right) - \frac{\partial L}{\partial q_i} = Q_i$$

Where $Q_i$ represents generalized non-conservative forces (e.g., actuator torques, friction) not captured by the potential energy term $V$.

**Key Points**

- One Euler-Lagrange equation exists per degree of freedom, yielding a system of $n$ coupled second-order ordinary differential equations.
- Conservative forces (gravity, ideal springs) are folded into $V(q)$ and do not appear explicitly on the right-hand side; only forces that cannot be derived from a potential (motor torques, dissipative friction) appear as $Q_i$.

**Example**

For a single-link pendulum with generalized coordinate $\theta$ (angle from vertical), mass $m$ concentrated at distance $l$ from the pivot, kinetic energy $T = \frac{1}{2}ml^2\dot{\theta}^2$ and potential energy $V = -mgl\cos\theta$:

$$L = \frac{1}{2}ml^2\dot{\theta}^2 + mgl\cos\theta$$

Applying the Euler-Lagrange equation with no external torque ($Q = 0$):

$$ml^2\ddot{\theta} + mgl\sin\theta = 0$$

This recovers the standard nonlinear pendulum equation directly from energy expressions, without explicitly tracking the constraint force along the rigid rod connecting the mass to the pivot — that constraint force does no work in the direction of allowed motion and is automatically eliminated by the choice of $\theta$ as the generalized coordinate.

### The Euler-Lagrange Equation for Robotic Manipulators

For an $n$-link articulated manipulator, the Euler-Lagrange formulation yields the standard **manipulator equation of motion**, ubiquitous in robotics control literature:

$$M(q)\ddot{q} + C(q, \dot{q})\dot{q} + G(q) = \tau$$

Where:

- $M(q)$ is the **mass/inertia matrix**, symmetric and positive-definite, encoding how joint accelerations relate to the distribution of mass across all links (configuration-dependent, since link positions relative to each other change with joint angles).
- $C(q, \dot{q})\dot{q}$ represents **Coriolis and centrifugal forces**, arising from the velocity-dependent, configuration-dependent coupling between joints.
- $G(q)$ is the **gravity vector**, the configuration-dependent torque required to counteract gravitational potential energy.
- $\tau$ is the vector of applied generalized (joint) torques/forces.

**Key Points**

- This equation is the direct foundation for **computed torque control** and other model-based robot control schemes, which invert this relationship to compute the joint torques needed to achieve a desired acceleration.
- $M(q)$ must be recomputed at every configuration during simulation or control, since it depends on $q$; efficient recursive algorithms (e.g., the Composite Rigid Body Algorithm) are used in practice rather than naive re-derivation of the Lagrangian at each timestep.
- The structure of this equation (specifically, the relationship between $\dot{M}(q)$ and $C(q,\dot{q})$) satisfies a skew-symmetry property that is frequently exploited in stability proofs for adaptive and robust robot controllers. [Inference: exploiting this property is a controls-design technique rather than a universal requirement, relevant primarily when constructing Lyapunov-based stability arguments]

### The Hamiltonian Formulation

The **Hamiltonian formulation** re-expresses the same dynamics using **generalized momenta** $p_i = \frac{\partial L}{\partial \dot{q}_i}$ instead of generalized velocities, via a Legendre transform of the Lagrangian:

$$H(q, p) = \sum_i p_i \dot{q}_i - L(q, \dot{q})$$

For most mechanical systems without velocity-dependent potentials, $H$ equals total mechanical energy $T + V$, expressed in terms of $(q, p)$ rather than $(q, \dot{q})$.

The equations of motion become **Hamilton's canonical equations**, a system of first-order ODEs (rather than the Lagrangian formulation's second-order ODEs):

$$\dot{q}_i = \frac{\partial H}{\partial p_i}, \qquad \dot{p}_i = -\frac{\partial H}{\partial q_i} + Q_i$$

**Key Points**

- Converting second-order Euler-Lagrange equations into first-order Hamiltonian equations doubles the number of state variables (from $(q, \dot{q})$ to $(q, p)$, each of dimension $n$) but produces a form more directly compatible with standard first-order numerical ODE solvers.
- The **phase space** $(q, p)$ — rather than configuration-velocity space $(q, \dot{q})$ — is the natural setting for Hamiltonian mechanics, and has particular geometric structure (a symplectic manifold) that underlies specialized numerical integration methods.

```mermaid
flowchart TD
    A["Newtonian Mechanics (F = ma, explicit constraint forces)"] --> B["Generalized Coordinates q"]
    B --> C["Lagrangian L = T - V"]
    C --> D["Euler-Lagrange Equations (2nd-order ODEs in q)"]
    C --> E["Legendre Transform: p = dL/dq_dot"]
    E --> F["Hamiltonian H(q,p)"]
    F --> G["Hamilton's Canonical Equations (1st-order ODEs in q,p)"]
    D --> H["Manipulator Equation: M(q)q_ddot + C(q,q_dot)q_dot + G(q) = tau"]
```

### Symplectic Integration and Simulation Relevance

The Hamiltonian formulation's phase-space structure motivates **symplectic integrators** — numerical integration schemes (e.g., symplectic Euler, leapfrog/Verlet integration) specifically designed to preserve the geometric (symplectic) structure of Hamiltonian flow.

**Key Points**

- Symplectic integrators do not generally conserve energy exactly at each timestep, but they bound the energy error to remain oscillatory rather than accumulating a systematic drift over long integration times — a property standard non-symplectic integrators (e.g., naive Euler methods) do not share, since those exhibit systematic energy gain or loss that grows with simulated time.
- This property makes symplectic methods particularly valuable for long-duration simulations (e.g., extended reinforcement learning training rollouts, or long-horizon locomotion simulation) where accumulated energy drift would otherwise produce visibly non-physical behavior over time. [Inference: the practical significance of this property scales with simulation duration and is less relevant for short-horizon, frequently-reset simulation episodes]
- Semi-implicit (symplectic) Euler integration, widely used in real-time physics engines for its low cost and improved stability over explicit Euler, is a low-order member of this same symplectic integrator family, connecting the theoretical Hamiltonian framework directly to practices already common in real-time rigid body simulation.

### Lagrangian vs. Newton-Euler in Practice

| Aspect | Newtonian / Newton-Euler | Lagrangian |
| --- | --- | --- |
| Formulation basis | Force/torque vectors per body | Scalar energy functions |
| Constraint handling | Explicit constraint forces or maximal-coordinate solvers | Implicit, via choice of generalized coordinates |
| Coordinate count | 6 per rigid body (maximal) or per-joint (recursive Newton-Euler) | Exactly $n$ = degrees of freedom |
| Derivation effort for complex systems | Can become unwieldy with many constraint forces | Systematic, scales via differentiation of scalar $L$ |
| Computational implementation | Recursive Newton-Euler is often more efficient for direct simulation | Symbolic/algorithmic derivation of $M(q)$, $C(q,\dot q)$, $G(q)$ often required |

**Key Points**

- In practice, robotics software rarely derives $M(q)$, $C(q,\dot{q})$, and $G(q)$ by direct symbolic differentiation of the Lagrangian for real-time use; instead, the **recursive Newton-Euler algorithm** is commonly used to compute equivalent dynamics quantities more efficiently, despite the Lagrangian framework being the conceptual and often pedagogical basis for the manipulator equation's structure.
- The choice between formulations in a given simulator is largely an implementation detail invisible to the end user; both are mathematically equivalent routes to the same equations of motion, and the practical distinction matters primarily for algorithm designers rather than for simulation end-users configuring existing engines. [Inference: the degree to which this is "invisible" depends on whether the user needs to derive custom dynamics models versus using an existing engine's built-in solver]

**Conclusion**

The Lagrangian formulation provides the systematic, constraint-free derivation underlying the standard manipulator equation of motion central to robot dynamics and control theory, while its Hamiltonian counterpart reframes the same physics in first-order phase-space form, motivating the symplectic integration schemes that give real-time physics engines their characteristic long-term numerical stability. Both formulations are mathematically interchangeable with Newtonian mechanics; their value lies in computational tractability for constrained, multi-body articulated systems rather than in predicting different physical outcomes.

**Related Topics**

- Recursive Newton-Euler and Articulated Body Algorithms
- Computed torque and model-based robot control
- Symplectic vs. non-symplectic numerical integrators
- Constraint forces and Lagrange multipliers in maximal-coordinate systems
- Poisson brackets and canonical transformations
- Energy-based (passivity) control design for robotic systems
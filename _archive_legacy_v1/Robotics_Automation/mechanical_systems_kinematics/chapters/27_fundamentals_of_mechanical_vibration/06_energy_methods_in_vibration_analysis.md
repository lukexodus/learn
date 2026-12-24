## Energy Methods in Vibration Analysis


### Overview

Energy methods provide an alternative to direct application of Newton's second law for deriving equations of motion and estimating natural frequencies of vibrating systems. These methods are based on the principle of conservation of energy (for conservative, undamped systems) or on work-energy balance (for systems with external forces or dissipation), and are particularly powerful for systems with complex kinematic constraints, distributed mass and elasticity, or multiple interconnected rigid bodies, where direct force-summation approaches become cumbersome.

### Key Points

- **Conservation of energy** states that for an undamped, unforced system, total mechanical energy (kinetic + potential) remains constant throughout the motion.
- **Rayleigh's method** applies the principle that maximum kinetic energy equals maximum potential energy in simple harmonic motion, yielding natural frequency directly.
- **Lagrange's equation** provides a systematic, coordinate-based procedure for deriving equations of motion for systems with multiple degrees of freedom or complex constraints.
- Energy methods are especially advantageous for systems involving **rigid-body rotation**, **rolling without slipping**, or **distributed mass**, where free-body force diagrams become complex.

### Principle of Conservation of Energy

For an undamped, conservative single degree of freedom (SDOF) system undergoing free vibration, the sum of kinetic energy $T$ and potential energy $V$ remains constant at every instant:

$$T + V = \text{constant}$$

Differentiating with respect to time (since the derivative of a constant is zero):

$$\dfrac{d}{dt}(T + V) = 0$$

This single equation, when expanded for a specific system, yields the governing equation of motion directly — without needing to draw free-body diagrams or sum forces explicitly.

### Example: Simple Spring-Mass System via Energy Conservation

For a mass $m$ on a spring of stiffness $k$, displaced by $x(t)$ from equilibrium:

$$T = \dfrac{1}{2}m\dot{x}^2, \qquad V = \dfrac{1}{2}kx^2$$

Applying $\dfrac{d}{dt}(T+V) = 0$:

$$m\dot{x}\ddot{x} + kx\dot{x} = 0$$

Dividing through by $\dot{x}$ (valid for $\dot{x} \neq 0$):

$$m\ddot{x} + kx = 0$$

This recovers the same equation of motion obtained via Newton's second law, confirming the equivalence of the two approaches for this simple case, while illustrating the general energy-based procedure.

### Rayleigh's Method

Rayleigh's method exploits the fact that, for undamped simple harmonic motion, kinetic energy and potential energy are **out of phase** — kinetic energy is maximum when potential energy is zero (at the equilibrium position, where velocity is maximum) and potential energy is maximum when kinetic energy is zero (at maximum displacement, where velocity is zero). Since total energy is conserved:

$$T_{max} = V_{max}$$

**General procedure:**

1. Assume the system vibrates in simple harmonic motion: $x(t) = X\sin(\omega_n t)$, with an assumed consistent deflection (mode) shape for distributed systems.
2. Express kinetic energy in terms of $\dot{x}$, then substitute the maximum velocity $\dot{x}_{max} = X\omega_n$ to obtain $T_{max}$ in terms of $\omega_n^2$.
3. Express potential energy in terms of $x$, then substitute maximum displacement $X$ to obtain $V_{max}$.
4. Set $T_{max} = V_{max}$ and solve for $\omega_n^2$.

This method is especially useful when a system's mass is **distributed** rather than lumped (such as a spring with non-negligible mass, or a beam vibrating with its own self-mass), since it allows an approximate but often highly accurate equivalent lumped-parameter natural frequency to be obtained without solving the full partial differential equation governing the continuous system.

### Example: Spring with Distributed Mass (Rayleigh's Method)

Consider a spring of mass $m_s$ and stiffness $k$, fixed at one end and carrying a lumped mass $m$ at the free end. Assume the velocity of each spring element varies linearly from zero at the fixed end to $\dot{x}$ at the free end (a reasonable approximation of the true mode shape).

For a spring element at distance $\xi$ from the fixed end (spring length $L$), the velocity is $\dot{x}(\xi/L)$, so the kinetic energy of the spring is:

$$T_{spring} = \int_0^L \dfrac{1}{2}\left(\dfrac{m_s}{L}\right)\left(\dot{x}\dfrac{\xi}{L}\right)^2 d\xi = \dfrac{1}{2}\dot{x}^2 \dfrac{m_s}{L^3}\int_0^L \xi^2\, d\xi = \dfrac{1}{2}\dot{x}^2\dfrac{m_s}{L^3}\cdot\dfrac{L^3}{3} = \dfrac{1}{2}\left(\dfrac{m_s}{3}\right)\dot{x}^2$$

Total kinetic energy (spring plus end mass):

$$T = \dfrac{1}{2}m\dot{x}^2 + \dfrac{1}{2}\left(\dfrac{m_s}{3}\right)\dot{x}^2 = \dfrac{1}{2}\left(m + \dfrac{m_s}{3}\right)\dot{x}^2$$

Potential energy (spring only, lumped mass assumed rigid):

$$V = \dfrac{1}{2}kx^2$$

Setting $T_{max} = V_{max}$ with $\dot{x}_{max} = X\omega_n$:

$$\dfrac{1}{2}\left(m + \dfrac{m_s}{3}\right)(X\omega_n)^2 = \dfrac{1}{2}kX^2$$



$$\omega_n^2 = \dfrac{k}{m + \dfrac{m_s}{3}}$$

This classic result — that **one-third of the spring's mass** should be added to the end mass in the equivalent lumped model — is a standard application of Rayleigh's method and demonstrates its power in approximating distributed-mass effects without full continuum analysis.

### Rayleigh's Method for Beam Vibration (Assumed Shape Function)

For a continuous beam, Rayleigh's method requires assuming a deflection shape function $\psi(\xi)$ satisfying the beam's geometric boundary conditions, typically chosen as the static deflection shape under a representative load (e.g., self-weight or a unit end load), since this closely approximates the true fundamental mode shape.

$$\omega_n^2 = \dfrac{\displaystyle\int_0^L EI\left(\psi''(\xi)\right)^2 d\xi}{\displaystyle\int_0^L \rho A \left(\psi(\xi)\right)^2 d\xi}$$

This is the **Rayleigh quotient**, and it is a well-established mathematical property that this quotient always yields a value **greater than or equal to** the true fundamental natural frequency squared, with equality achieved only if the assumed shape function exactly matches the true fundamental mode shape. This makes Rayleigh's method inherently an **upper-bound approximation** technique.

**[Inference]** The accuracy of the Rayleigh quotient result depends directly on how closely the assumed shape function resembles the true mode shape; using the static deflection curve under self-weight typically gives excellent accuracy (often within 1-2%) for common beam configurations, though this level of accuracy is not guaranteed for arbitrary or poorly chosen assumed shapes.

### Lagrange's Equation

For systems with multiple degrees of freedom, complex constraints, or non-Cartesian generalized coordinates, **Lagrange's equation** provides a systematic energy-based framework for deriving equations of motion, avoiding the need to explicitly identify constraint forces (such as normal reactions or internal rod tensions) that do no net work.

The Lagrangian is defined as:

$$\mathcal{L} = T - V$$

For a system with generalized coordinate $q_i$ and generalized non-conservative force $Q_i$ (e.g., damping or external forcing), Lagrange's equation is:

$$\dfrac{d}{dt}\left(\dfrac{\partial T}{\partial \dot{q}_i}\right) - \dfrac{\partial T}{\partial q_i} + \dfrac{\partial V}{\partial q_i} = Q_i$$

For a purely conservative system (no damping, no external forcing), $Q_i = 0$, and the equation simplifies using the Lagrangian directly:

$$\dfrac{d}{dt}\left(\dfrac{\partial \mathcal{L}}{\partial \dot{q}_i}\right) - \dfrac{\partial \mathcal{L}}{\partial q_i} = 0$$

**Procedure:**

1. Select an appropriate generalized coordinate (or coordinates) $q_i$ that fully describes the system's configuration.
2. Write expressions for total kinetic energy $T$ and total potential energy $V$ in terms of $q_i$ and $\dot{q}_i$.
3. Form the Lagrangian $\mathcal{L} = T - V$ (or work with $T$ and $V$ separately if non-conservative forces are present).
4. Apply the Lagrange equation for each generalized coordinate to obtain the corresponding equation of motion.

### Example: Simple Pendulum via Lagrange's Equation

For a simple pendulum of length $L$ and bob mass $m$, using angular displacement $\theta$ as the generalized coordinate:

$$T = \dfrac{1}{2}mL^2\dot{\theta}^2, \qquad V = mgL(1-\cos\theta)$$



$$\dfrac{\partial T}{\partial \dot{\theta}} = mL^2\dot{\theta}, \qquad \dfrac{d}{dt}\left(\dfrac{\partial T}{\partial \dot{\theta}}\right) = mL^2\ddot{\theta}$$



$$\dfrac{\partial T}{\partial \theta} = 0, \qquad \dfrac{\partial V}{\partial \theta} = mgL\sin\theta$$

Substituting into Lagrange's equation:

$$mL^2\ddot{\theta} + mgL\sin\theta = 0$$



$$\ddot{\theta} + \dfrac{g}{L}\sin\theta = 0$$

For small oscillations ($\sin\theta \approx \theta$), this reduces to the familiar linear form:

$$\ddot{\theta} + \dfrac{g}{L}\theta = 0 \quad \Rightarrow \quad \omega_n = \sqrt{\dfrac{g}{L}}$$

This example illustrates a key advantage of Lagrange's method: the constraint force (the string tension) never appears in the derivation, since it does no work along the direction of allowed motion (perpendicular to the string) — a significant simplification compared to a direct Newton's-law free-body approach, which would require explicitly resolving and eliminating this tension force.

### Diagram: Comparison of Energy-Method Approaches

```mermaid
flowchart TD
    A[Vibration analysis problem] --> B{System type?}
    B -- Simple SDOF, lumped parameters --> C[Direct energy conservation: d/dt of T+V = 0]
    B -- Distributed mass or approximate mode shape needed --> D[Rayleigh's Method: T_max = V_max]
    B -- Multiple DOF or complex constraints --> E[Lagrange's Equation using generalized coordinates]
    C --> F[Obtain equation of motion directly]
    D --> G[Obtain approximate natural frequency, upper-bound estimate]
    E --> H[Obtain full set of coupled equations of motion]
    F --> I[Solve for omega_n and time response]
    G --> I
    H --> J[Proceed to eigenvalue analysis for multi-DOF natural frequencies and mode shapes]
```

### Worked Example: Rigid Rod Pendulum (Compound Pendulum) via Energy Method

A uniform rigid rod of mass $m$ and length $L$ pivots freely about one end. Using angular displacement $\theta$ from vertical as the coordinate, with mass moment of inertia about the pivot $I_O = \frac{1}{3}mL^2$:

$$T = \dfrac{1}{2}I_O\dot{\theta}^2 = \dfrac{1}{2}\left(\dfrac{1}{3}mL^2\right)\dot{\theta}^2 = \dfrac{1}{6}mL^2\dot{\theta}^2$$

The center of mass rises by $\frac{L}{2}(1-\cos\theta)$, so:

$$V = mg\dfrac{L}{2}(1-\cos\theta)$$

Applying $\dfrac{d}{dt}(T+V) = 0$:

$$\dfrac{1}{3}mL^2\ddot{\theta} + mg\dfrac{L}{2}\sin\theta = 0$$



$$\ddot{\theta} + \dfrac{3g}{2L}\sin\theta = 0$$

For small oscillations:

$$\omega_n = \sqrt{\dfrac{3g}{2L}}$$

This result is obtained directly from energy balance without needing to resolve pivot reaction forces, again highlighting the practical advantage of energy methods for rigid-body rotational systems.

### Advantages and Limitations of Energy Methods

**Advantages:**

- Constraint forces (tensions, normal reactions, pivot reactions) that do no work are automatically eliminated from the analysis.
- Naturally suited to systems with rolling constraints, rigid-body rotation, or multiple interconnected bodies.
- Rayleigh's method provides fast, reasonably accurate natural frequency estimates for distributed-mass systems without solving full partial differential equations.
- Lagrange's method scales systematically to multi-degree-of-freedom systems, providing a consistent procedural framework regardless of system complexity.

**Limitations:**

- Direct energy conservation and basic Rayleigh's method are best suited to conservative (undamped, unforced) systems; extensions to include damping and forcing (via Lagrange's equation with generalized non-conservative forces $Q_i$) require additional care in correctly formulating the generalized force terms.
- Rayleigh's method accuracy depends entirely on the quality of the assumed mode shape; a poorly chosen shape function can produce a natural frequency estimate with meaningful error, even though it remains a rigorous upper bound.
- **[Inference]** For highly complex or nonlinear systems, energy methods may still require numerical evaluation of energy integrals or numerical solution of the resulting equations of motion, meaning the "simplification" energy methods offer is primarily in the derivation stage rather than necessarily in the final solution stage.

### Conclusion

Energy methods — spanning direct energy conservation, Rayleigh's method, and Lagrange's equation — offer a powerful and often more elegant alternative to direct Newtonian force analysis for deriving equations of motion and estimating natural frequencies in vibrating systems. Their principal strength lies in bypassing the need to explicitly resolve constraint forces and in providing a systematic, coordinate-based procedure that scales naturally from simple SDOF systems to complex multi-body and distributed-mass systems. Rayleigh's method, in particular, remains one of the most practical engineering tools for quickly estimating natural frequency in systems where an exact continuum solution would otherwise be required.

**Related Topics**

- Natural frequency calculation methods (direct, static deflection, Dunkerley's approximation)
- Free undamped vibration of single degree of freedom systems
- Multi-degree-of-freedom systems and generalized coordinates
- Continuous system vibration and mode shape determination
- Virtual work and D'Alembert's principle in dynamics
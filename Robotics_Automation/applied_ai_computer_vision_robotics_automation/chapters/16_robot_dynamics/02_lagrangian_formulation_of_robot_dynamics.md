## Lagrangian Formulation of Robot Dynamics

### Overview

The Lagrangian formulation derives the equations of motion for a manipulator from energy expressions (kinetic and potential energy) rather than directly balancing forces and torques as in the Newton-Euler approach. While computationally less efficient for real-time evaluation, the Lagrangian method is often more systematic to derive by hand for complex multi-body systems, since it works directly with scalar energy functions rather than vector force/torque balances at each link, and naturally handles constrained systems and arbitrary (non-Cartesian) generalized coordinates.

### Generalized Coordinates

**Key Points**

- The Lagrangian formulation operates on **generalized coordinates** $q = [q_1, ..., q_n]$ — any set of variables that uniquely parameterize the system's configuration, not necessarily Cartesian positions. For a serial manipulator, these are naturally the joint variables (angles for revolute joints, displacements for prismatic joints)
- This generality is a key advantage: the same formulation applies whether the system is a serial arm, a closed-loop parallel mechanism, or a mobile base, as long as a valid set of generalized coordinates describing the configuration is chosen

### The Lagrangian Function

Defined as the difference between total kinetic energy $K$ and total potential energy $P$:

$$L(q, \dot{q}) = K(q, \dot{q}) - P(q)$$

**Key Points**

- $K(q, \dot{q})$ is generally a quadratic function of the generalized velocities $\dot{q}$, with configuration-dependent coefficients: $K = \frac{1}{2}\dot{q}^TM(q)\dot{q}$, where $M(q)$ is the same mass/inertia matrix appearing in the Newton-Euler formulation
- $P(q)$ depends only on configuration (typically gravitational potential energy, $P = \sum_i m_i g h_i(q)$, summed over each link's center of mass height as a function of joint configuration)

### Euler-Lagrange Equations

The equations of motion are obtained by applying the Euler-Lagrange equation to each generalized coordinate:

$$\tau_i = \frac{d}{dt}\left(\frac{\partial L}{\partial \dot{q}_i}\right) - \frac{\partial L}{\partial q_i}$$

**Key Points**

- This produces one scalar differential equation per generalized coordinate (per joint), which collectively reduce to the identical manipulator equation of motion obtained via Newton-Euler:

$$\tau = M(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q)$$

- The Lagrangian and Newton-Euler formulations are mathematically equivalent — they produce the same $M(q)$, $C(q,\dot{q})$, and $G(q)$ terms for a given manipulator — differing only in the derivation approach and, significantly, in computational efficiency when evaluated numerically

### Deriving the Mass Matrix from Kinetic Energy

**Key Points**

- Total kinetic energy is the sum of each link's translational and rotational kinetic energy: $K = \sum_i \left(\frac{1}{2}m_iv_{ci}^Tv_{ci} + \frac{1}{2}\omega_i^TI_i\omega_i\right)$, where $v_{ci}$ is the center-of-mass velocity of link $i$ and $\omega_i$ is its angular velocity
- Each link's velocity depends on joint velocities through the forward kinematics chain (specifically, through per-link Jacobians relating joint velocities to that link's center-of-mass velocity and angular velocity), so kinetic energy expressed in terms of $\dot{q}$ takes the quadratic form above with $M(q)$ constructed from these per-link Jacobians
- This construction highlights why $M(q)$ is inherently configuration-dependent: the per-link Jacobians (and hence each link's velocity contribution per unit joint velocity) change with the manipulator's current pose

### Deriving Coriolis/Centrifugal Terms

**Key Points**

- The Coriolis and centrifugal terms $C(q,\dot{q})$ arise from the configuration-dependence of $M(q)$ itself — specifically, from the derivative $\frac{d}{dt}(M(q)\dot{q})$ in the Euler-Lagrange equation producing both an $M(q)\ddot{q}$ term and additional velocity-dependent terms from the chain rule applied to $M(q)$'s dependence on $q$
- A standard construction expresses elements of $C(q,\dot{q})$ via **Christoffel symbols** derived from partial derivatives of $M(q)$:

$$c_{ijk} = \frac{1}{2}\left(\frac{\partial M_{kj}}{\partial q_i} + \frac{\partial M_{ki}}{\partial q_j} - \frac{\partial M_{ij}}{\partial q_k}\right)$$

- [Inference] This symbolic derivation is generally more tractable for hand analysis or symbolic computation software than deriving equivalent Coriolis terms directly from the Newton-Euler vector recursion, though both ultimately yield identical numerical results for a given manipulator

### Lagrangian vs. Newton-Euler Comparison

| Aspect | Lagrangian | Newton-Euler (Recursive) |
| --- | --- | --- |
| Derivation basis | Scalar energy functions | Vector force/torque balance per link |
| Derivation clarity for complex systems | Often more systematic, especially for closed-loop/constrained systems | Requires careful per-link force/torque bookkeeping |
| Numerical evaluation complexity | $O(n^4)$ naive; can be optimized but generally less efficient | $O(n)$ via recursive algorithm |
| Typical use | Symbolic derivation, textbook analysis, offline model generation | Real-time control computation |
| Physical interpretability | Energy-based, less directly tied to individual joint forces | Directly yields joint torques/forces at each link |

### Lagrangian Derivation Flow

```mermaid
flowchart TD
    A[Choose generalized coordinates q] --> B[Express each link position/orientation as function of q]
    B --> C[Differentiate to get link velocities as function of q, qdot]
    C --> D[Compute total kinetic energy K = sum of per-link kinetic energies]
    D --> E[Compute total potential energy P = sum of per-link gravitational PE]
    E --> F[Form Lagrangian L = K - P]
    F --> G[Apply Euler-Lagrange equation per generalized coordinate]
    G --> H[Extract M(q), C(q,qdot), G(q) terms symbolically]
    H --> I[Equation of motion: tau = M*qddot + C*qdot + G]
```

### Energy-Based Derivation Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.op { fill: #fdeecd; stroke: #b8860b; stroke-width: 1.5; }
.out { fill: #e6f4ea; stroke: #2e7d32; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
\</style\>
<rect class="node" x="20" y="30" width="160" height="50" />
<text class="label" x="100" y="60" text-anchor="middle">Kinetic Energy K(q,q̇)</text>
<rect class="node" x="20" y="160" width="160" height="50" />
<text class="label" x="100" y="190" text-anchor="middle">Potential Energy P(q)</text>
<rect class="op" x="290" y="95" width="160" height="50" />
<text class="label" x="370" y="125" text-anchor="middle">Lagrangian L = K − P</text>
<rect class="op" x="540" y="95" width="180" height="50" />
<text class="label" x="630" y="118" text-anchor="middle">Euler-Lagrange</text>
<text class="label" x="630" y="135" text-anchor="middle" font-size="10">d/dt(∂L/∂q̇) − ∂L/∂q</text>
<line x1="180" y1="55" x2="290" y2="110" stroke="#555" stroke-width="1.5" marker-end="url(#al)" />
<line x1="180" y1="185" x2="290" y2="130" stroke="#555" stroke-width="1.5" marker-end="url(#al)" />
<line x1="450" y1="120" x2="540" y2="120" stroke="#555" stroke-width="1.5" marker-end="url(#al)" />
<rect class="out" x="290" y="200" width="280" height="45" />
<text class="label" x="430" y="227" text-anchor="middle">τ = M(q)q̈ + C(q,q̇)q̇ + G(q)</text>
<line x1="630" y1="145" x2="430" y2="200" stroke="#555" stroke-width="1.5" marker-end="url(#al)" />
</svg>

### Practical Considerations

- **Symbolic computation tools**: for manipulators beyond 2-3 links, hand-derivation of the Lagrangian equations becomes unwieldy; symbolic math software (e.g., MATLAB Symbolic Toolbox, SymPy-based robotics libraries) is standard practice for deriving and simplifying the resulting $M(q)$, $C(q,\dot{q})$, $G(q)$ expressions before conversion to efficient numerical code
- **Choice of formulation in practice**: production real-time control systems overwhelmingly use the recursive Newton-Euler algorithm for online torque computation due to its superior computational efficiency; the Lagrangian formulation is primarily valuable during the *model derivation* stage (deriving the symbolic structure of the dynamics) rather than for repeated real-time evaluation
- **Constrained systems**: for closed kinematic chains (parallel manipulators) or systems with additional holonomic constraints, the Lagrangian formulation extends naturally via **Lagrange multipliers**, adding constraint-force terms to the equations of motion — a more direct extension than reformulating the Newton-Euler per-link force balance to account for closed-loop constraint forces

### Example

For the same single pendulum (mass $m$, length $l$, angle $\theta$ from vertical) as in the Newton-Euler treatment:

$$K = \frac{1}{2}ml^2\dot{\theta}^2, \quad P = -mgl\cos\theta$$



$$L = \frac{1}{2}ml^2\dot{\theta}^2 + mgl\cos\theta$$

Applying the Euler-Lagrange equation:

$$\frac{\partial L}{\partial \dot{\theta}} = ml^2\dot{\theta}, \quad \frac{d}{dt}\left(\frac{\partial L}{\partial \dot{\theta}}\right) = ml^2\ddot{\theta}, \quad \frac{\partial L}{\partial \theta} = -mgl\sin\theta$$



$$\tau = ml^2\ddot{\theta} - (-mgl\sin\theta) = ml^2\ddot{\theta} + mgl\sin\theta$$

This matches the Newton-Euler result exactly, confirming the equivalence of both formulations for this simple case.

### Conclusion

The Lagrangian formulation provides an energy-based, generalized-coordinate approach to deriving manipulator dynamics that is mathematically equivalent to the Newton-Euler formulation but often more systematic for symbolic derivation, particularly for complex or constrained multi-body systems. In practice, it is primarily used during offline model derivation, with the resulting equations subsequently evaluated online via the more computationally efficient recursive Newton-Euler algorithm for real-time control.

### Related Topics

- Rigid body dynamics fundamentals (Newton-Euler formulation)
- Recursive Newton-Euler algorithm for real-time torque computation
- Christoffel symbols and mass matrix differentiation
- Lagrange multipliers for constrained/closed-chain dynamics
- Computed-torque control using dynamic models
- Symbolic dynamics derivation tools (MATLAB, SymPy-based frameworks)
- Floating-base and legged robot dynamics extensions
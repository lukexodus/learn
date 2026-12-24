## Energy Methods and Conservation Principles


### Energy as an Alternative to Force-Based Analysis

Energy methods analyze mechanical systems through scalar quantities (kinetic energy, potential energy, work, power) rather than vector force and torque quantities. Because energy is scalar, energy-based analysis often simplifies problems that would otherwise require careful vector bookkeeping — particularly for systems with complex constraint geometry, since energy quantities can be summed directly without needing to resolve directional components. Energy methods also underlie the Lagrangian formulation of mechanics, and provide widely used validation and stability tools for simulation and control engineering, independent of whether a full Lagrangian derivation is performed.

### Kinetic Energy

**Kinetic energy** quantifies energy associated with motion. For a point mass with velocity $\vec{v}$:

$$T = \frac{1}{2}mv^2$$

For a rigid body with both translational and rotational motion, kinetic energy has two additive components — translational kinetic energy of the center of mass, and rotational kinetic energy about the center of mass:

$$T = \frac{1}{2}mv_{cm}^2 + \frac{1}{2}\vec{\omega}^T I \vec{\omega}$$

Where $I$ is the inertia tensor and $\vec{\omega}$ is angular velocity.

**Key Points**

- This decomposition (translational plus rotational, both about the center of mass) is a specific consequence of choosing the center of mass as the reference point; kinetic energy computed about an arbitrary reference point requires an additional cross term, making the center-of-mass decomposition the standard and most convenient choice.
- For an articulated multi-body system (e.g., a robot arm), total kinetic energy is the sum of each link's kinetic energy, but because each link's velocity depends on the velocities and positions of all preceding joints in the kinematic chain, the resulting expression is a quadratic form in joint velocities involving the configuration-dependent mass matrix $M(q)$ introduced in the Lagrangian formulation: $T = \frac{1}{2}\dot{q}^T M(q) \dot{q}$.

### Potential Energy

**Potential energy** represents stored energy associated with a body's position or configuration, defined such that the force derivable from it is conservative (path-independent work). The most common form in robotics simulation is **gravitational potential energy**:

$$V_g = mgh$$

Where $h$ is height relative to an arbitrary reference level (only differences in $V$ are physically meaningful, since the reference level is a free choice).

**Elastic potential energy**, relevant for springs, compliant joints, and deformable contact models, is commonly modeled with a linear (Hookean) spring law:

$$V_e = \frac{1}{2}kx^2$$

Where $k$ is the spring stiffness and $x$ is displacement from the spring's natural (unstretched) length.

**Key Points**

- A force is **conservative** if and only if it can be derived as the negative gradient of a scalar potential function: $\vec{F} = -\nabla V$. Gravity and ideal spring forces satisfy this; friction and other dissipative forces do not, since friction's direction depends on velocity (motion history) rather than position alone, making it impossible to express as a function of position only.
- Because non-conservative forces cannot be written as $-\nabla V$, they must be included as explicit generalized forces $Q_i$ in the Euler-Lagrange equation rather than folded into the potential energy term, directly connecting this concept to the Lagrangian mechanics formulation.

### Work-Energy Theorem

The **work-energy theorem** relates the net work done on a body to its change in kinetic energy:

$$W_{net} = \Delta T = T_{final} - T_{initial}$$

Where work is defined as the line integral of force along the path of motion:

$$W = \int \vec{F} \cdot d\vec{r}$$

**Key Points**

- This theorem holds regardless of whether the forces involved are conservative or non-conservative — it is a direct consequence of Newton's second law integrated over displacement, making it one of the most general energy relationships available, applicable even to systems experiencing friction or other dissipation.
- For rotational motion, an analogous **work-energy theorem** relates net torque work ($W = \int \vec{\tau} \cdot d\vec{\theta}$) to the change in rotational kinetic energy, directly paralleling the translational case.

### Conservation of Mechanical Energy

For a system subject only to conservative forces (no friction, no external non-conservative work input), total mechanical energy — the sum of kinetic and potential energy — remains constant over time:

$$T + V = \text{constant} \quad \text{(conservative system)}$$

More generally, when non-conservative forces (friction, actuator work, external disturbances) are present, the correct energy balance becomes:

$$\Delta T + \Delta V = W_{nc}$$

Where $W_{nc}$ is the net work done by non-conservative forces — negative for dissipative friction (removing mechanical energy, typically converting it to heat) and positive when an external non-conservative force (such as a motor) actively injects energy into the system.

**Key Points**

- Conservation of mechanical energy is a special case, not a universal law — real systems, including virtually all robotic mechanisms (which include both friction and actuator work), do not conserve mechanical energy in isolation, though the *total* energy (mechanical plus thermal, etc.) always obeys the broader first law of thermodynamics.
- In simulation, energy conservation (for idealized frictionless, unactuated test cases) serves as a valuable **diagnostic tool**: a simulated system that gains energy over time when it should be conservative typically indicates a numerical integration instability rather than a modeled physical effect, since numerical schemes with poor stability properties can inject spurious energy purely from discretization error. [Inference: this diagnostic assumes the system under test genuinely has no active energy-injecting elements, since a mislabeled or partially-modeled actuator could also explain apparent energy gain]

### Conservation of Momentum

Related conservation principles apply to linear and angular momentum, each holding under specific force/torque conditions rather than universally:

- **Linear momentum** $\vec{p} = m\vec{v}$ is conserved for an isolated system (zero net external force), a direct consequence of Newton's third law applied to internal forces between parts of the system, since internal action-reaction force pairs cancel when summed over the whole system.
- **Angular momentum** $\vec{L} = I\vec{\omega}$ is conserved for an isolated system experiencing zero net external torque about the reference point, independently of whether linear momentum is separately conserved.

**Example**

Two rigid bodies colliding in the absence of external forces (an idealized isolated collision) conserve total linear momentum before and after the collision, regardless of whether the collision is elastic (kinetic energy also conserved) or inelastic (kinetic energy is not conserved, converted partly to heat, sound, or permanent deformation) — this distinction is precisely what separates elastic from inelastic collision models in a physics engine's collision response, since momentum conservation alone does not uniquely determine outcome without an additional assumption (such as a coefficient of restitution) governing the kinetic energy lost.

**Key Points**

- The **coefficient of restitution** $e$ (ranging from 0 for a perfectly inelastic collision to 1 for a perfectly elastic collision) parametrizes how much relative velocity is preserved across a collision, and is a standard configurable parameter in physics engine contact models precisely because pure momentum conservation under-determines collision outcome.
- Momentum conservation, unlike mechanical energy conservation, holds even in the presence of friction and inelastic deformation *during* the interaction, provided no external force acts on the combined system — the distinction between what is and is not conserved under which conditions is a frequent source of confusion and worth stating explicitly when validating simulation behavior.

### Energy Methods in Numerical Integration

```mermaid
flowchart TD
    A["Ideal Isolated Conservative System"] --> B["Continuous-time: exact energy conservation"]
    A --> C["Discretized (simulated) system"]
    C --> D{"Integrator type?"}
    D -->|Non-symplectic e.g. naive Euler| E["Systematic energy drift over time"]
    D -->|Symplectic e.g. semi-implicit Euler, Verlet| F["Bounded, oscillatory energy error, no long-term drift"]
```

**Key Points**

- This connects directly to the Hamiltonian mechanics framework: symplectic integrators are specifically designed to respect the geometric structure underlying energy conservation, giving them favorable long-term energy behavior relative to naive integration schemes, even though neither generally conserves energy exactly at each discrete timestep.
- Robotics simulation engineers frequently use short energy-conservation test cases (e.g., a frictionless pendulum or an unconstrained rotating rigid body with no applied torques) as a validation step when implementing or verifying a new dynamics engine or custom physics code, since deviation from expected conservation under these idealized conditions isolates numerical or modeling bugs from the added complexity of contact and friction.

### Power and Actuator Energy Budgeting

**Power** is the time rate of energy transfer or work:

$$P = \frac{dW}{dt} = \vec{F} \cdot \vec{v} \quad \text{(translational)}, \qquad P = \vec{\tau} \cdot \vec{\omega} \quad \text{(rotational)}$$

**Key Points**

- Actuator power limits (a physical constraint of real motors) are commonly incorporated into simulated actuator models by capping the product of commanded torque and joint velocity, rather than the torque alone — a torque within the actuator's rated torque limit may still be infeasible at high joint velocity if it would exceed the actuator's rated power. [Inference: whether a given simulation framework enforces this coupled constraint by default, versus only a simple independent torque limit, is implementation-specific and should be verified against the target tool]
- Energy-based analysis of actuator work over a task trajectory (integrating power over time) is a standard technique for estimating a robot's energy consumption or battery life requirements during trajectory planning, distinct from the moment-to-moment force/torque analysis used for feasibility or control.

**Related Topics**

- Lagrangian and Hamiltonian formulations in depth
- Coefficient of restitution and collision response models
- Symplectic vs. non-symplectic numerical integration
- Passivity-based control and energy-shaping methods
- Elastic potential energy in compliant/soft contact models
- Thermodynamic energy dissipation in friction and inelastic collisions
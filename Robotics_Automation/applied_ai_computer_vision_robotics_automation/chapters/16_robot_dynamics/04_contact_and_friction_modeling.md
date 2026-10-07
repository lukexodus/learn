## Contact and Friction Modeling


### Overview

Contact and friction modeling addresses the forces arising when a robot interacts physically with its environment or itself — a robot foot touching ground, a gripper contacting an object, or friction within a joint's own actuator/transmission. These effects are fundamentally more difficult to model accurately than the rigid-body inertial dynamics covered by the Newton-Euler/Lagrangian formulations, since contact is inherently non-smooth (forces can appear or vanish discontinuously as contact is made or broken) and friction models involve empirical parameters that vary with surface conditions.

### Joint Friction Models

Friction internal to a robot's own joints (from bearings, seals, gear transmissions) opposes joint motion and must be compensated for or modeled in accurate dynamics.

#### Viscous Friction

$$\tau_{friction} = B\dot{q}$$

- **Key Points**: friction torque proportional to joint velocity, with $B$ the viscous friction coefficient; the simplest friction model, reasonably accurate for well-lubricated joints at moderate-to-high velocities, but does not capture friction behavior near zero velocity

#### Coulomb Friction

$$\tau_{friction} = \tau_c \, \text{sign}(\dot{q})$$

- **Key Points**: constant-magnitude friction opposing the direction of motion, independent of velocity magnitude; introduces a discontinuity at $\dot{q}=0$ (the sign function is undefined at exactly zero velocity), which is a common source of numerical difficulty in simulation and a source of "stick" behavior in real hardware (a joint requiring torque to exceed $\tau_c$ before it begins moving from rest)

#### Combined Coulomb-Viscous Model

$$\tau_{friction} = \tau_c \, \text{sign}(\dot{q}) + B\dot{q}$$

- **Key Points**: the standard combined empirical model used in most practical manipulator dynamics identification, capturing both the velocity-independent "breakaway" resistance and the velocity-proportional component

#### Stribeck Effect

- **Key Points**: at very low velocities near zero, many real joints exhibit friction that *decreases* with increasing velocity from a higher static value, before the standard Coulomb-viscous behavior takes over at higher speeds — a non-monotonic friction-velocity relationship named the Stribeck effect
- [Inference] This effect is generally attributed to a transition between boundary lubrication (surfaces in near-direct contact) and fluid lubrication regimes as relative velocity increases, though the precise magnitude and velocity range of the effect is highly dependent on the specific joint's lubrication and surface characteristics
- Full Stribeck models add an exponentially-decaying term to the Coulomb-viscous model to capture this near-zero-velocity behavior, at the cost of additional empirical parameters that must be identified per-joint

### Friction-Velocity Relationship (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
\<style\>
.axis { stroke: #333; stroke-width: 1.5; }
.curve { fill: none; stroke: #4a6fa5; stroke-width: 2.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.small { font-family: sans-serif; font-size: 10px; fill: #444; }
\</style\>
<line class="axis" x1="350" y1="20" x2="350" y2="300" />
<line class="axis" x1="50" y1="160" x2="650" y2="160" />
<text class="label" x="655" y="165">q̇ (velocity)</text>
<text class="label" x="355" y="18">τ_friction</text>
<path class="curve" d="M 350,60 L 380,140 Q 420,175 460,155 Q 550,110 650,60" />
<path class="curve" d="M 350,260 L 320,180 Q 280,145 240,165 Q 150,210 50,260" />

<text class="small" x="360" y="55">Stribeck region (decreasing)</text>

<text class="small" x="460" y="145">Coulomb + viscous (rising)</text>

<text class="small" x="130" y="215">Symmetric for negative velocity</text>

<line x1="345" y1="60" x2="345" y2="260" stroke="#c62828" stroke-width="1" stroke-dasharray="3,2" />
<text class="small" x="290" y="285">Breakaway torque at q̇=0</text>
</svg>

### Contact Modeling

**Key Points**

- Contact between a robot and its environment (or between robot links, self-collision) introduces constraint forces that are **unilateral** — a contact can only push, never pull (a surface cannot exert negative normal force to hold two bodies together), distinguishing contact constraints from the bilateral joint constraints in a manipulator's own kinematic chain
- Contact is fundamentally a **complementarity problem**: either the contact gap is zero and normal force is non-negative, or the contact gap is positive and normal force is exactly zero — the two conditions are mutually exclusive but the system doesn't know in advance which applies at a given instant, requiring specialized numerical solution methods rather than direct algebraic substitution

#### Normal Contact Force Models

- **Rigid contact / hard constraint**: assumes zero interpenetration, solving directly for the normal force required to maintain the constraint (common in analytical contact mechanics and some simulators)
- **Compliant contact (penalty method)**: models contact as a stiff spring-damper, allowing small interpenetration in exchange for a smooth, continuous force law:

$$F_n = k \cdot \delta + c \cdot \dot{\delta}$$

where $\delta$ is interpenetration depth, $k$ is contact stiffness, $c$ is contact damping — widely used in physics simulators for its numerical simplicity, at the cost of requiring careful stiffness/damping tuning (too stiff causes numerical instability with practical timesteps, too soft causes unrealistic sinking/bounce)

#### Friction Contact Models (Coulomb Friction Cone)

**Key Points**

- Tangential (frictional) contact force is bounded by the normal force via the Coulomb friction model: $\|F_t\| \le \mu F_n$, where $\mu$ is the coefficient of friction
- This defines a **friction cone**: the set of all physically valid combined normal+tangential contact force vectors forms a cone in force space, with half-angle $\arctan(\mu)$
- **Stick vs. slip**: when required tangential force to prevent relative sliding stays within the friction cone, the contact "sticks" (no relative motion); when required force would exceed the cone, the contact "slips," with actual friction force clamped to the cone boundary $\mu F_n$ in the direction opposing relative sliding velocity
- [Inference] Static and kinetic (sliding) friction coefficients are often modeled as distinct values ($\mu_s > \mu_k$ typically), reflecting the common observation that breaking static friction requires more force than sustaining sliding motion, though the practical significance of this distinction varies by application and surface pairing

### Friction Cone Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 400">
\<style\>
.surface { stroke: #333; stroke-width: 2; }
.cone { fill: #d5e5f9; fill-opacity: 0.6; stroke: #2e5a8c; stroke-width: 1.5; }
.force { stroke: #c62828; stroke-width: 2; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
\</style\>
<line class="surface" x1="50" y1="350" x2="450" y2="350" />
<text class="label" x="30" y="370">Contact surface</text>
<polygon class="cone" points="250,350 150,150 350,150" />
<text class="label" x="255" y="140">Friction cone (half-angle = arctan μ)</text>
<line x1="250" y1="350" x2="250" y2="180" class="force" marker-end="url(#fnh)" />
<text class="label" x="255" y="175">F_n (normal)</text>
<line x1="250" y1="350" x2="180" y2="330" class="force" />
<text class="label" x="120" y="325">F_t (tangential, within cone = sticking)</text>
</svg>

### Contact Resolution Flow

```mermaid
flowchart TD
    A[Detect potential contact: gap distance near zero] --> B{Contact gap <= 0?}
    B -->|No| C[No contact force applied]
    B -->|Yes| D[Compute normal force via chosen model: rigid constraint or penalty spring-damper]
    D --> E[Compute required tangential force to prevent slip]
    E --> F{Required tangential force within friction cone?}
    F -->|Yes: sticking| G[Apply computed tangential force directly]
    F -->|No: slipping| H[Clamp tangential force to cone boundary, opposing slip direction]
    G --> I[Combine normal + tangential into full contact wrench]
    H --> I
    I --> J[Apply contact wrench in dynamics equations]
```

### Practical Considerations

- **Simulation vs. real-world friction identification**: friction/contact parameters ($\mu$, $B$, $\tau_c$, contact stiffness/damping) used in simulation are typically estimated from limited empirical testing or manufacturer datasheets; [Inference] discrepancies between simulated and real-world friction/contact behavior are a commonly cited contributor to the "sim-to-real gap" in robotics, particularly for tasks involving delicate manipulation or locomotion where contact forces dominate task success
- **Numerical solvers for contact**: complementarity-based contact resolution (as opposed to simple penalty methods) generally requires specialized solvers (e.g., linear complementarity problem/LCP solvers, or more general nonlinear complementarity formulations), which are more computationally expensive per timestep than penalty methods but avoid penalty methods' stiffness-tuning tradeoffs and unrealistic interpenetration
- **Friction compensation in control**: joint-level friction models (Coulomb-viscous, Stribeck) are commonly used as feedforward compensation terms in manipulator control, subtracting the estimated friction torque from the commanded torque to improve tracking accuracy, particularly important for precise low-speed motion where friction effects are proportionally most significant relative to inertial torques

### Example

For a robotic gripper attempting to hold a smooth object via friction alone (no form closure), with coefficient of friction $\mu = 0.4$ between gripper pad and object:

- To support the object's weight $mg$ against gravity using only two opposing friction contact points, each contact must provide sufficient tangential (friction) force, requiring the normal (gripping) force $F_n$ at each contact to satisfy $2\mu F_n \ge mg$, i.e., $F_n \ge \frac{mg}{2\mu}$
- Given $m = 0.5$ kg and $\mu = 0.4$: $F_n \ge \frac{0.5 \times 9.81}{2 \times 0.4} \approx 6.13$ N minimum grip force per contact, before adding any safety margin for uncertain friction coefficients or dynamic disturbances during handling

### Conclusion

Contact and friction modeling addresses the non-smooth, empirically-parameterized forces that arise whenever a robot physically interacts with its environment or experiences internal joint friction, fundamentally distinct in character from the smooth, deterministic rigid-body inertial dynamics covered by Newton-Euler/Lagrangian formulations. Accurate handling of unilateral contact constraints, the Coulomb friction cone, and joint friction models (Coulomb-viscous-Stribeck) is essential for both realistic physics simulation and effective real-world manipulation/locomotion control, particularly given the persistent challenge of accurately identifying and transferring friction/contact parameters between simulated and real environments.

### Related Topics

- Rigid body dynamics fundamentals and joint torque computation
- Grasp analysis and force/form closure
- Legged robot locomotion and ground contact dynamics
- Sim-to-real transfer challenges in robotics
- Complementarity problem formulations and LCP solvers
- Impedance and admittance control for compliant interaction
- Tactile sensing for contact force estimation
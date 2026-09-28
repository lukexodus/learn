## Series Elastic Actuators

### Overview

A series elastic actuator (SEA) is an actuator architecture that deliberately introduces a compliant (elastic) element in series between a motor/transmission assembly and the load, rather than treating compliance as an unwanted side effect to be eliminated. This intentional compliance enables accurate force/torque sensing via simple deflection measurement, provides passive shock absorption, and improves safety in human-robot interaction, at the cost of reduced position control bandwidth compared to a rigid (non-elastic) geared or direct-drive actuator.

### Core Architecture

A series elastic actuator places a spring (or spring-like compliant structure) between the transmission output and the load, such that all force/torque transmitted to the load must pass through — and deflect — this elastic element.

```mermaid
graph LR
    Motor["Motor"] --> Gearbox["Transmission (gearbox/harmonic/cycloidal)"]
    Gearbox --> Spring["Series Elastic Element (spring)"]
    Spring -->|deflection ∝ force| Load["Load / Joint Output"]
    DeflSensor["Deflection Sensor"] -.measures.-> Spring
    DeflSensor -.feedback.-> Controller["Force/Torque Controller"]
    Controller --> Motor
```

By Hooke's Law, the elastic element's deflection is directly proportional to the transmitted force/torque:

$$F = k \cdot x \qquad \text{or} \qquad \tau = k_\theta \cdot \theta$$

where $k$ (or $k_\theta$) is the spring's linear (or torsional) stiffness, and $x$ (or $\theta$) is the measured deflection. This relationship converts the (traditionally difficult) problem of direct force/torque sensing into a much simpler position/deflection sensing problem, typically solved with a standard encoder or potentiometer measuring the relative displacement across the spring.

### Key Points

- **Force/torque sensing without a dedicated load cell or strain-gauge torque sensor:** the spring itself acts as the force transducer, since force is inferred from measured deflection and known spring stiffness rather than measured directly, which is often lower-cost and more robust than strain-gauge-based sensing.
- **Mechanical low-pass filtering of shock loads:** the spring absorbs and smooths sudden impact forces (e.g., a legged robot's foot strike, or accidental collision with a human) before they reach the transmission and motor, protecting both the mechanism and, in human-robot interaction, the person.
- **Reduced reflected inertia impact during collision:** because the spring decouples the motor/transmission's inertia from the load during the brief timescale of an impact, an SEA-equipped joint presents a lower effective collision impedance than an equivalent rigid geared joint — a key safety benefit in collaborative and legged robotics.
- **Reduced position control bandwidth:** the added compliance between motor and load introduces a resonant mode (the "spring-mass" dynamics between actuator-side and load-side inertia) that fundamentally limits how fast and stiff the position control loop can be made without exciting oscillation — this is the central design trade-off of the SEA architecture.

### Elastic Element Design Considerations

| Design Parameter | Effect |
| --- | --- |
| Higher spring stiffness ($k$) | Higher position bandwidth, less force sensing resolution (less deflection per unit force), less shock absorption |
| Lower spring stiffness ($k$) | Lower position bandwidth, higher force sensing resolution, more shock absorption/compliance |
| Spring linearity | Nonlinear springs complicate the force-from-deflection calculation but can be used deliberately to give variable effective stiffness across the range of motion |
| Spring placement (before vs. after transmission) | Placing the spring after (output-side of) the transmission — the standard SEA configuration — means the spring sees the full load-side force/torque directly, generally preferred for direct load force sensing |

[Inference] Spring stiffness selection in a given SEA design is fundamentally a bandwidth-versus-sensing-resolution-versus-safety trade-off whose optimal point depends on the specific application's required control bandwidth and safety requirements; there is no universal stiffness value applicable across all SEA designs.

### Dynamic Model of an SEA Joint

A series elastic actuator is commonly modeled as a two-inertia system coupled by a spring (and, in practice, some damping):

$$J_m \ddot{\theta}_m = \tau_{motor} - k_\theta(\theta_m - \theta_l) - b\dot{\theta}_m$$



$$J_l \ddot{\theta}_l = k_\theta(\theta_m - \theta_l) - \tau_{external}$$

where $J_m$ and $J_l$ are the motor(+transmission)-side and load-side inertias respectively, $\theta_m$ and $\theta_l$ are their respective angular positions, and $k_\theta$ is the series spring's torsional stiffness. This two-inertia, spring-coupled system exhibits a resonant frequency:

$$\omega_{res} = \sqrt{k_\theta \left(\frac{1}{J_m} + \frac{1}{J_l}\right)}$$

which represents a fundamental bandwidth ceiling: position control loop bandwidth must generally remain well below $\omega_{res}$ to avoid exciting this resonance, unless active damping/resonance-compensation control techniques are employed.

### Force Control Loop Structure

Because the elastic element provides a direct, linear force-to-deflection relationship, SEAs commonly use a **nested control architecture**: an inner, high-bandwidth force control loop (using spring deflection as the force feedback signal) is wrapped by an outer, lower-bandwidth position or impedance control loop.

```mermaid
graph TD
    PosRef["Position/Impedance Reference"] --> OuterLoop["Outer Position/Impedance Loop"]
    OuterLoop --> ForceRef["Force Reference"]
    ForceRef --> InnerLoop["Inner Force Loop (uses spring deflection feedback)"]
    InnerLoop --> Motor["Motor Command"]
    Motor --> Actuator["SEA Mechanism"]
    Actuator -->|deflection| InnerLoop
    Actuator -->|joint position| OuterLoop
```

### Comparative Summary vs. Rigid Actuation

| Property | Series Elastic Actuator | Rigid Geared Actuator |
| --- | --- | --- |
| Force/torque sensing | Inherent via spring deflection | Requires dedicated torque sensor (or current-based estimation) |
| Position control bandwidth | Lower (limited by spring resonance) | Higher (no added compliance) |
| Shock/impact tolerance | High (spring absorbs transients) | Lower (impact transmitted directly to transmission/motor) |
| Collision safety (human interaction) | Improved (lower effective collision impedance) | Requires software-based collision detection/limiting |
| Mechanical complexity | Higher (added spring element and deflection sensor) | Lower |
| Backdrivability | Improved by the spring's inherent compliance | Governed solely by transmission ratio/friction |

### Typical Applications

- Legged robot joints, where the elastic element absorbs foot-strike impact loads and enables more natural, energy-efficient gait dynamics (some designs deliberately tune spring stiffness to store and return energy analogous to biological tendons).
- Collaborative robot arms, where reduced collision impedance and inherent force sensing support safe operation in shared human workspaces without relying solely on software torque limiting.
- Force-controlled and impedance-controlled manipulation tasks (e.g., assembly, polishing) where accurate, low-noise force feedback is more valuable than maximum position bandwidth.
- Prosthetic and exoskeleton actuators, where compliance improves comfort, safety, and natural interaction dynamics with the human wearer. [Unverified] Specific stiffness and damping targets for prosthetic/exoskeleton SEAs are highly application- and biomechanics-specific and are typically derived from human gait/force data rather than generic mechanical design rules.

### Example: Resonant Frequency Calculation

Given a motor-side reflected inertia $J_m = 0.05\ \text{kg·m}^2$, load-side inertia $J_l = 0.5\ \text{kg·m}^2$, and series spring torsional stiffness $k_\theta = 500\ \text{N·m/rad}$:

$$\omega_{res} = \sqrt{500\left(\frac{1}{0.05} + \frac{1}{0.5}\right)} = \sqrt{500 \times 22} = \sqrt{11000} \approx 104.9\ \text{rad/s} \approx 16.7\ \text{Hz}$$

This resonant frequency of approximately 16.7 Hz indicates the position control loop for this joint should generally be designed with a closed-loop bandwidth well below this value to avoid exciting the spring-coupled resonant mode, unless the controller specifically incorporates resonance damping compensation.

**Related Topics**

- Two-inertia resonant system control and active damping/resonance compensation techniques
- Impedance control and variable stiffness actuation for physical human-robot interaction
- Direct drive vs. geared actuation trade-offs (SEA as a hybrid response to their respective limitations)
- Torque sensing methods in robotic joints (strain-gauge flange sensors vs. spring-deflection sensing)
- Energy storage and return in legged robot locomotion (tuned series elasticity for gait efficiency)
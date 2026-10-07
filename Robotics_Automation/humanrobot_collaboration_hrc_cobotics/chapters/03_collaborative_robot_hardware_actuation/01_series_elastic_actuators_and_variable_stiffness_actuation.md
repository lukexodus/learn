## Series Elastic Actuators and Variable Stiffness Actuation

### Overview

Series Elastic Actuators (SEA) and Variable Stiffness Actuators (VSA) represent two related but distinct approaches to introducing intentional mechanical compliance into robot joints, in contrast to traditional rigid, high-gain position-controlled actuation. Both approaches trade some positioning precision and bandwidth for improved safety, force sensing capability, and shock tolerance — properties central to enabling safe physical interaction in collaborative robots.

### Series Elastic Actuators (SEA)

**Core concept**: An SEA introduces a deliberate elastic element (typically a spring) in series between the motor/gearbox output and the joint's load — that is, between the actuator and the link it drives — rather than the traditional rigid coupling. The spring's deflection under load provides a direct, easily measurable relationship between spring compression and transmitted torque.

**Operating principle**:

- Torque is estimated from spring deflection via Hooke's law: $\tau = k \cdot \Delta\theta$, where $k$ is the spring's known stiffness constant and $\Delta\theta$ is the measured angular deflection across the elastic element.
- This provides **inherent torque sensing** without requiring a separate, often expensive, strain-gauge-based torque sensor — the spring itself serves as both a compliant element and a sensing mechanism.
- The elastic element also provides **passive shock absorption**: sudden impacts (such as unexpected contact with a human or obstacle) are partially absorbed by spring compression before being transmitted to the rigid drivetrain, reducing peak transmitted force and protecting both the mechanism and whatever it contacted.

**Trade-offs**:

- **Reduced control bandwidth**: The added compliance lowers the achievable closed-loop position control bandwidth compared to a rigid, direct-drive joint, since the spring introduces an additional dynamic mode between motor and load.
- **Reduced positioning precision under load**: Because the link position now depends on both motor position and spring deflection (which varies with load), pure position control accuracy can degrade under varying external force compared to a rigid joint.
- **Design trade-off in spring stiffness**: A softer spring (lower $k$) improves force sensing resolution and shock absorption but further reduces bandwidth and precision; a stiffer spring behaves closer to a rigid joint but sacrifices some of the compliance benefit. This trade-off is central to SEA design and is application-dependent.

### Variable Stiffness Actuators (VSA)

**Core concept**: A VSA extends the SEA concept by making the joint's mechanical stiffness itself **actively adjustable** in real time, typically through a second motor or mechanism that changes the effective spring constant or pre-tension of the elastic element, independent of the joint's position-control motor.

**Motivation**: A fixed-stiffness SEA represents a single point on the safety-versus-precision trade-off curve. A VSA allows the robot to dynamically select where on that trade-off curve to operate based on the current task phase or context:

- **High stiffness** during precise positioning tasks (e.g., part insertion) where accuracy matters more than compliance.
- **Low stiffness** during phases of anticipated or higher-risk human proximity, maximizing shock absorption and force-limiting safety margin.
- **Task-adaptive stiffness modulation**, potentially varying stiffness continuously through a single motion (e.g., stiff during free-space travel, compliant during final approach to contact).

**Common VSA mechanisms**:

- **Antagonistic actuation**: Two motors acting against each other through nonlinear springs, where their relative pre-tension determines effective joint stiffness (conceptually inspired by antagonistic muscle pairs in biological joints).
- **Mechanically adjustable transmission ratio**: A separate stiffness-adjustment motor changes the effective lever arm or pivot point of the elastic element, altering the effective spring constant without requiring two independently driven output motors.

**Trade-offs**: VSA mechanisms add mechanical complexity, weight, and cost (typically requiring an additional actuator and associated control) beyond a fixed-stiffness SEA, and the added components can themselves be sources of maintenance concern or points of failure — [Inference] which is likely a significant reason VSA has remained more prevalent in robotics research platforms than in widely deployed commercial cobots, where fixed-stiffness SEA or torque-controlled joints without dedicated series elasticity have generally dominated commercial designs.

### Comparison: Rigid, SEA, and VSA Joints

| Property | Rigid Joint | Series Elastic Actuator (SEA) | Variable Stiffness Actuator (VSA) |
| --- | --- | --- | --- |
| Torque sensing | Requires separate sensor | Inherent via spring deflection | Inherent via spring deflection |
| Shock absorption | None (transmitted directly) | Passive, fixed-stiffness | Passive, adjustable stiffness |
| Control bandwidth | High | Reduced | Reduced, variable |
| Positioning precision under load | High | Reduced | Adjustable |
| Mechanical complexity | Low | Moderate | High |
| Typical deployment | Traditional industrial robots | Many commercial/research cobots | Primarily research platforms |

### Diagram: SEA Architecture

```mermaid
flowchart LR
    Motor["Motor"] --> Gearbox["Gearbox<br/>(reduction)"]
    Gearbox --> Spring["Elastic Element<br/>(spring, known stiffness k)"]
    Spring --> Link["Output Link<br/>(joint/end-effector side)"]

    Spring -.deflection Δθ.-> Sensor["Deflection Sensor"]
    Sensor -.-> TorqueEst["Estimated Torque<br/>τ = k·Δθ"]
    TorqueEst -.feedback.-> Controller["Torque/Impedance Controller"]
    Controller -.command.-> Motor

    ExtForce["External contact force"] -.applies to.-> Link
    Link -.compresses.-> Spring
```

### Relevance to Collaborative Robotics

- **Foundational to force-limited operation**: SEA's inherent torque sensing directly supports Power and Force Limiting collaborative safety methods, providing continuous torque feedback without the cost and complexity of dedicated torque sensors at every joint, though many commercial designs use both approaches in combination.
- **Passive safety as a first line of defense**: Because spring compliance responds to impact within milliseconds — faster than any active control loop can react — SEA provides a passive, physics-based safety margin that complements (rather than replaces) active collision detection and force-limiting control.
- **Historical lineage**: SEA-based compliant joint design traces to mid-1990s robotics research and was further developed in lightweight-arm research programs (such as the DLR lightweight arm lineage) that directly informed commercial torque-controlled collaborative arms such as the KUKA LBR iiwa.
- **VSA as an emerging refinement**: [Inference] While VSA has not achieved the commercial prevalence of fixed-stiffness SEA or non-elastic torque-controlled joints, ongoing research interest suggests it may see broader adoption as manufacturing costs for the additional actuation and control complexity decrease, particularly for applications requiring both high-precision and high-compliance phases within a single task.

### Key Points

- Series Elastic Actuators introduce a deliberate spring element between motor and load, providing inherent torque sensing (via spring deflection) and passive shock absorption, at the cost of reduced control bandwidth and positioning precision under load.
- Variable Stiffness Actuators extend SEA by making joint stiffness itself actively adjustable, allowing dynamic trade-off between precision (high stiffness) and compliance/safety margin (low stiffness) based on task context.
- SEA's torque-sensing capability directly underlies many force-limited collaborative safety implementations, providing safety-relevant feedback without necessarily requiring separate dedicated torque sensors.
- VSA mechanisms add meaningful mechanical complexity and cost, which has kept the technology more prevalent in research platforms than in widely deployed commercial collaborative robots, though this may shift as the technology matures.

### Related Topics

- Torque-Controlled Joint Design
- Robot Dynamics and Equations of Motion
- Impedance Control Fundamentals
- Variable Impedance and Stiffness Control
- Power and Force Limiting (PFL) Techniques
- KUKA LBR iiwa and Sensitive Robotics
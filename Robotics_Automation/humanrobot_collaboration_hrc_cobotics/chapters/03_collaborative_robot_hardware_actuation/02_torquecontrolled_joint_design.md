## Torque-Controlled Joint Design

### Overview

Torque-controlled joint design refers to the mechanical, electrical, and control architecture that allows a robot joint to regulate the torque it applies (or the torque it senses being applied to it) rather than strictly regulating its position. This is the foundational hardware capability behind compliant, safe, and physically interactive robot behavior, and it is the primary differentiator between a traditional industrial manipulator joint and a collaborative robot (cobot) joint.

In a torque-controlled joint, the actuator, transmission, and sensing elements are co-designed so that the joint's output torque can be measured directly or estimated accurately, and then commanded in closed loop. This stands in contrast to purely position-controlled joints, where high gear reduction ratios and stiff servo loops make the joint effectively "blind" to external forces unless those forces are large enough to cause a position error.

### Why Torque Control Matters for HRC

**Key Points**

- Physical human-robot interaction requires the robot to respond compliantly to unexpected contact, rather than fighting against it with high positional stiffness.
- Torque sensing at the joint level enables collision detection, force-limited motion, and safety-rated monitored stopping without relying solely on external skin sensors or vision.
- ISO/TS 15066 (the technical specification supplementing ISO 10218 for collaborative robots) defines power- and force-limiting (PFL) as one of four collaborative operation modes, and torque-controlled joints are the primary mechanism used to satisfy PFL requirements.
- Torque control allows implementation of active compliance (impedance/admittance control) at the joint or Cartesian level, letting the robot "feel" contact rather than merely detect it after the fact.

### Core Architectural Approaches

There are three dominant architectures for achieving torque-controlled behavior at the joint level.

#### 1. Series Elastic Actuation (SEA)

A compliant element (typically a spring, or an engineered flexible structure) is deliberately placed between the motor/gearbox output and the joint's load. Torque is inferred by measuring the deflection of this known-stiffness element.

$$\tau = k \cdot \Delta\theta$$

where $k$ is the elastic element's stiffness constant and $\Delta\theta$ is the measured angular deflection across the element.

**Key Points**

- The elastic element acts as a mechanical low-pass filter, protecting the gearbox and motor from shock loads and reducing reflected inertia felt at the output.
- Torque bandwidth is inherently limited by the spring's mechanical properties — softer springs give better torque resolution and safety margin but reduce achievable control bandwidth and positional accuracy.
- Common in research platforms (e.g., MIT's early humanoid work, various compliant manipulator arms) and some commercial cobots use SEA-derived principles in their joint modules.

#### 2. Torque Sensing via Strain Gauges (Direct Joint Torque Sensors)

A strain-gauge-instrumented structural element (often a specially machined flexure or the output flange itself) is placed at the joint output, and torque is computed from the measured strain.

$$\tau = E \cdot \epsilon \cdot \frac{I}{c}$$

where $E$ is the material's Young's modulus, $\epsilon$ is measured strain, $I$ is the section's area moment of inertia, and $c$ is the distance from the neutral axis to the outer fiber.

**Key Points**

- Offers higher bandwidth than SEA because the sensing element is stiffer, at the cost of lower resolution for very small torques.
- Requires careful thermal compensation, since strain gauge readings drift with temperature; most commercial implementations use bridge configurations (typically full Wheatstone bridges) to cancel common-mode thermal and bending effects.
- This approach is used in several widely cited collaborative robot arms that integrate a torque sensor directly at each joint output, between the gearbox and the link.

#### 3. Motor Current / Model-Based Torque Estimation

No dedicated physical torque sensor is used. Instead, motor phase current is measured and combined with a dynamic model of the robot (including friction and gearbox behavior) to estimate joint torque.

$$\hat{\tau}_{motor} = K_t \cdot i_q$$

where $K_t$ is the motor's torque constant and $i_q$ is the quadrature-axis current in a field-oriented control scheme.

The estimated motor-side torque is then related to joint-side torque through the gearbox model:

$$\tau_{joint} = \eta \cdot N \cdot \hat{\tau}_{motor} - \tau_{friction}(\dot{\theta}, \theta)$$

where $\eta$ is transmission efficiency, $N$ is the gear ratio, and $\tau_{friction}$ is a friction model term (often Coulomb + viscous, sometimes with a Stribeck term for low-velocity behavior).

**Key Points**

- Lowest cost and mechanically simplest option, since it requires no additional sensor at the joint.
- Accuracy is fundamentally limited by gearbox friction and backlash, which are difficult to model precisely and vary with wear, temperature, and load direction; this is the main reason many cobot manufacturers still prefer dedicated torque sensors for safety-critical PFL compliance. [Inference: the degree of accuracy degradation is manufacturer- and gearbox-specific and not universally quantified.]
- Frequently used as a supplementary or redundant channel alongside a dedicated torque sensor, rather than as the sole torque-sensing mechanism, in safety-rated systems.

### Transmission Considerations

The choice of transmission element strongly affects how well torque can be controlled.

| Transmission Type | Backdrivability | Torque Ripple | Typical Use |
| --- | --- | --- | --- |
| Harmonic (strain wave) gearing | Low–Moderate | Moderate (wave generator induced) | Most cobot joints; high ratio in compact package |
| Cycloidal gearing | Low | Low–Moderate | High-torque industrial-grade cobot joints |
| Planetary gearing | Moderate | Low | Lower-ratio joints, some SEA designs |
| Direct-drive / low-ratio | High | Very low | Research platforms, some torque-critical wrist joints |

**Key Points**

- Backdrivability (the ability to move the output shaft by applying torque at the output, without motor assistance) is essential for passive compliance and is inversely related to gear ratio for most transmission types.
- Harmonic drives, while extremely common in cobots for their compactness and zero-backlash properties, introduce torque ripple due to the flex-spline's elliptical wave generator motion; this ripple must often be compensated in the torque control loop.
- Higher gear ratios amplify motor-side torque resolution error when reflected to the joint, since sensor noise and friction nonlinearities are also scaled by (or hidden within) the same ratio.

### Control Loop Structure

A typical torque-controlled joint runs a nested control architecture:

```mermaid
flowchart TD
    A[Desired Joint Torque tau_d] --> B[Torque Control Loop]
    B --> C[Motor Current Command]
    C --> D[Motor + Gearbox + Elastic Element]
    D --> E[Torque Sensor / Strain Gauge]
    E --> F[Measured Torque tau_m]
    F --> B
    D --> G[Joint Output / Link]
    G --> H[External Contact / Human Interaction]
    H --> D
```

**Key Points**

- The inner loop (motor current) typically runs at the highest frequency (often tens of kHz for FOC current loops).
- The torque loop wraps around the current loop, running at a slower but still high rate (commonly 1–10 kHz depending on the platform).
- An outer impedance or admittance loop may sit above the torque loop, converting a desired Cartesian or joint stiffness/damping behavior into torque commands — this is where "virtual spring-damper" behavior for HRC is implemented.
- Closed-loop torque control stability is sensitive to sensor noise and structural resonance; many implementations include a disturbance observer (DOB) to reject unmodeled dynamics and improve torque tracking without measured-noise amplification. [Inference: DOB usage varies by manufacturer and is not universal across all commercial torque-controlled joints.]

### Illustration: Series Elastic Actuator Joint Cross-Section (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Series Elastic Actuator Joint Cross-Section (svg_diagram)</text>
<rect x="40" y="140" width="90" height="60" fill="#6b7280" stroke="#1f2937" stroke-width="2" />
<text x="85" y="175" text-anchor="middle" font-size="12" fill="white">Motor</text>
<rect x="150" y="150" width="70" height="40" fill="#9ca3af" stroke="#1f2937" stroke-width="2" />
<text x="185" y="174" text-anchor="middle" font-size="11" fill="black">Gearbox</text>
<rect x="240" y="130" width="30" height="80" fill="#f59e0b" stroke="#1f2937" stroke-width="2" />
<path d="M 255 130 L 245 145 L 265 155 L 245 165 L 265 175 L 245 185 L 255 210" fill="none" stroke="#1f2937" stroke-width="2" />
<text x="255" y="225" text-anchor="middle" font-size="11" fill="black">Elastic</text>
<text x="255" y="238" text-anchor="middle" font-size="11" fill="black">Element</text>
<circle cx="310" cy="170" r="10" fill="#ef4444" />
<circle cx="310" cy="170" r="4" fill="#7f1d1d" />
<text x="310" y="200" text-anchor="middle" font-size="10" fill="black">Position</text>
<text x="310" y="212" text-anchor="middle" font-size="10" fill="black">Sensor A</text>
<rect x="350" y="150" width="80" height="40" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="390" y="174" text-anchor="middle" font-size="11" fill="white">Output</text>
<text x="390" y="187" text-anchor="middle" font-size="10" fill="white">Flange</text>
<circle cx="450" cy="170" r="10" fill="#ef4444" />
<circle cx="450" cy="170" r="4" fill="#7f1d1d" />
<text x="450" y="200" text-anchor="middle" font-size="10" fill="black">Position</text>
<text x="450" y="212" text-anchor="middle" font-size="10" fill="black">Sensor B</text>
<rect x="490" y="145" width="120" height="50" fill="#10b981" stroke="#1f2937" stroke-width="2" />
<text x="550" y="165" text-anchor="middle" font-size="11" fill="white">Link / Load</text>
<text x="550" y="180" text-anchor="middle" font-size="10" fill="white">(External Contact)</text>
<path d="M 40 260 L 610 260" stroke="#1f2937" stroke-width="1" stroke-dasharray="4,2" />
<text x="325" y="278" text-anchor="middle" font-size="11" fill="#374151">Δθ = θ_B − θ_A → τ = k · Δθ</text>
<path d="M 130 170 L 150 170" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow)" />
<path d="M 220 170 L 240 170" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow)" />
<path d="M 270 170 L 300 170" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow)" />
<path d="M 320 170 L 350 170" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow)" />
<path d="M 430 170 L 440 170" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow)" />
<path d="M 460 170 L 490 170" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow)" />
</svg>

### Practical Example: Estimating Required Sensor Resolution

Consider a joint required to detect a minimum contact force of 50 N at a link length of 0.3 m from the joint axis, per ISO/TS 15066 quasi-static contact force limits for a given body region.

Minimum detectable torque:

$$\tau_{min} = F_{min} \cdot r = 50 \, \text{N} \times 0.3 \, \text{m} = 15 \, \text{N·m}$$

If the joint's rated maximum torque is 150 N·m, the torque sensor must resolve at least:

$$\text{Resolution ratio} = \frac{\tau_{min}}{\tau_{max}} = \frac{15}{150} = 10\%\ \text{of full scale}$$

In practice, safety-rated designs typically demand resolution well below this threshold (often 1% of full scale or finer) to leave margin for noise, filtering latency, and worst-case detection delay. [Inference: exact required margins depend on the specific risk assessment and applicable safety standard clauses for the deployment.]

### Common Design Trade-offs

**Key Points**

- **Stiffness vs. sensitivity:** A stiffer transmission/sensing path gives better positional accuracy and control bandwidth but reduces torque sensing resolution and natural compliance.
- **Cost vs. safety redundancy:** Dedicated torque sensors add bill-of-materials cost but are generally preferred for safety-rated PFL applications over pure current-based estimation.
- **Bandwidth vs. filtering:** Aggressive filtering of noisy torque signals improves stability but introduces phase lag, which can degrade collision-detection response time — a critical parameter for collaborative safety.
- **Thermal drift management:** Strain-gauge-based sensors require temperature compensation circuitry or software calibration routines to maintain accuracy across a robot's operating temperature range.

### Related Topics / Next Steps

- Impedance and Admittance Control Architectures
- Collision Detection and Reaction Strategies in Collaborative Robots
- Harmonic Drive Dynamics and Torque Ripple Compensation
- ISO/TS 15066 Power and Force Limiting Thresholds by Body Region
- Field-Oriented Control (FOC) for Precision Torque Regulation
- Disturbance Observer Design for Robotic Joint Control
- Safety-Rated Monitored Stop and Speed and Separation Monitoring
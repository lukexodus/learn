## Joint Torque Sensing in Robotic Manipulators

### Overview

Joint torque sensing measures the actual torque transmitted at a robot's joint (typically between the actuator/gearbox output and the link) rather than inferring it indirectly from motor current. Direct torque sensing enables high-fidelity torque control, collision detection, and compliant/force-controlled behaviors, and is a defining feature of modern collaborative and force-controlled robotic manipulators.

### Motivation: Why Not Just Use Motor Current?

**Key Points**

- Motor current is proportional to motor torque (via the torque constant $K_t$: $\tau_{motor} = K_t \cdot I$), but the torque delivered at the joint output differs from motor torque due to gearbox friction, backlash, and nonlinear transmission losses—especially significant in harmonic drives and high-ratio gearboxes common in robot arms.
- Current-based torque estimation cannot capture externally applied torques (e.g., a collision or contact force) with the fidelity needed for safe human-robot interaction or fine force control, since friction and stiction in the transmission mask small torque disturbances.
- Direct joint torque sensing, placed as close as possible to the load-bearing structure, bypasses transmission nonlinearities and provides a more accurate and lower-latency torque signal for closed-loop control.

### Strain-Gauge-Based Torque Sensors

The dominant approach: a compliant or rigid structural element instrumented with strain gauges (typically in a full-bridge configuration) positioned between the actuator output and the driven link.

**Rigid (Reaction Torque) Sensors**

A stiff structural element (e.g., a flanged disc or spoked wheel) with gauges bonded to sense torsional shear strain, used where minimal added compliance is acceptable.

**Key Points**

- Gauges are typically oriented at ±45° to the disc's radial axis to align with the directions of maximum principal shear strain under pure torsion, following the same shear-strain-sensing principle used in shear beam load cells.
- High stiffness minimizes any impact on the joint's positioning accuracy and control bandwidth, but yields a smaller strain signal for a given torque, requiring higher-gain amplification and careful noise management.

`(svg_diagram)` — Spoked reaction torque sensor with 45° gauge orientation:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 300 300">
<title>Spoked Torque Sensor Disc (svg_diagram)</title>
<circle cx="150" cy="150" r="120" fill="none" stroke="#555" stroke-width="3" />
<circle cx="150" cy="150" r="40" fill="#999" />
<g stroke="#333" stroke-width="6">
<line x1="150" y1="110" x2="150" y2="70" />
<line x1="150" y1="190" x2="150" y2="230" />
<line x1="110" y1="150" x2="70" y2="150" />
<line x1="190" y1="150" x2="230" y2="150" />
</g>
<g stroke="#b5651d" stroke-width="4">
<line x1="140" y1="80" x2="160" y2="100" />
<line x1="140" y1="220" x2="160" y2="200" />
<line x1="80" y1="140" x2="100" y2="160" />
<line x1="220" y1="140" x2="200" y2="160" />
</g>
<text x="95" y="60" font-size="10" fill="#333">Gauge (45°)</text>
<text x="150" y="155" font-size="11" fill="#fff" text-anchor="middle">Hub</text>
<text x="55" y="280" font-size="10" fill="#333">Outer flange (mounted to link)</text>
</svg>

**Compliant (Series-Elastic) Torque Sensors**

An intentionally compliant structural element (spring, flexure, or torsion bar) of known, calibrated stiffness placed in series between the actuator and the link, with strain gauges measuring the resulting deflection.

**Key Points**

- Because the element's stiffness $k$ is known and calibrated, torque is derived from the standard torsional spring relationship: $\tau = k \cdot \theta$, where $\theta$ is the measured angular deflection (often measured optically/magnetically rather than purely via strain, in encoder-based series-elastic designs).
- This forms the physical basis of Series Elastic Actuators (SEA), which trade a small amount of position/torque control bandwidth for inherent mechanical compliance, shock tolerance, and naturally low mechanical output impedance—valuable for safe physical human-robot interaction.
- Lower stiffness increases strain signal magnitude for a given torque (improving signal-to-noise ratio) at the cost of reduced control bandwidth and positioning stiffness, representing a core design tradeoff in SEA-based joints.

### Signal Path and Bridge Configuration

**Key Points**

- Torque sensors typically use full-bridge configurations (four active gauges) for maximum sensitivity and inherent temperature compensation, following the same bridge principles as general strain gauge sensing.
- Rotating joints require either slip rings, rotary transformers, or wireless telemetry to transmit the bridge signal from the rotating sensing element to stationary signal conditioning electronics—an added system-level complexity not present in static load cells.
- [Inference] Many modern integrated joint torque sensors instead mount the strain-sensing element and its signal conditioning electronics together in the non-rotating housing/output flange interface, avoiding the need for slip rings, though the specific mechanical arrangement is manufacturer-specific.

```mermaid
flowchart TD
    A[External/Load Torque at Joint] --> B[Compliant or Rigid Sensing Element]
    B --> C[Strain Gauge Full Bridge]
    C --> D[Instrumentation Amplifier]
    D --> E[ADC]
    E --> F[Joint Controller: Torque Feedback Loop]
    F -->|Commanded Motor Current| G[Actuator]
    G --> A
```

### Control Applications

**Key Points**

- Direct joint torque feedback enables torque control loops (as opposed to pure position control), allowing the manipulator to regulate contact force or comply with external forces rather than rigidly tracking a trajectory regardless of resistance.
- Collision and contact detection: a sudden discrepancy between expected torque (from the dynamic model) and measured torque signals unexpected contact, enabling rapid safety stops or compliant reaction—a standard safety mechanism in collaborative robots.
- Gravity and dynamic compensation: joint torque sensing allows a controller to directly measure and compensate for gravitational and inertial torque components rather than relying purely on an inverse dynamics model, improving robustness to model uncertainty (e.g., unknown payload mass).

### Alternative and Complementary Approaches

**Key Points**

- Some manipulators estimate joint torque indirectly via a combination of motor current sensing and a calibrated friction/transmission model, avoiding the cost and mechanical complexity of dedicated torque sensors, at the expense of reduced fidelity for small or fast torque transients.
- Magnetoelastic and optical torque sensing (measuring induced magnetic permeability change or optical pattern displacement under torsion, respectively) exist as strain-gauge alternatives; [Unverified] their prevalence in commercial robotic joints relative to strain-gauge-based sensors varies significantly by manufacturer and is not standardized across the industry.
- Whole-body external force estimation using only joint position/velocity and a full dynamic model (without any dedicated torque sensor) is used in some lower-cost or simpler manipulators, though this generally provides lower bandwidth and accuracy than dedicated joint torque sensing.

**Related Topics**

- Strain Gauge Principles and Configurations
- Series Elastic Actuators and Compliant Joint Design
- Six-Axis Force/Torque Sensors for Robotic Wrists
- Collision Detection and Safe Human-Robot Interaction
- Inverse Dynamics and Gravity Compensation Control
- Rotary Encoders and Angular Position Sensing
- Slip Rings and Rotary Signal Transmission
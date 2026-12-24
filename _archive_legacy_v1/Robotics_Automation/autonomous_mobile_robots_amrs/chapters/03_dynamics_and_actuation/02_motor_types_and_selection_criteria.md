## Motor Types and Selection Criteria


### Overview

Motor selection is a foundational actuation decision for Autonomous Mobile Robots (AMRs), directly determining achievable speed, torque, precision, efficiency, and overall drivetrain cost/complexity. This section covers the principal motor technologies used in AMR drive and manipulation systems, and the key criteria for matching a motor to a given application's requirements, building on the torque-sizing methodology introduced under rigid body dynamics earlier in this chapter.

### Brushed DC Motors

**Key Points**

- Use mechanical brushes and a commutator to periodically reverse current direction in the rotor windings, producing continuous rotation from a simple DC voltage input.
- **Advantages**: low cost, simple drive electronics (a basic H-bridge suffices), well-understood control (speed roughly proportional to applied voltage, torque roughly proportional to current).
- **Disadvantages**: brush wear limits service life and introduces maintenance requirements, brush arcing generates electrical noise (relevant for nearby sensitive electronics), and higher friction/lower efficiency compared to brushless designs at equivalent size.
- Primarily found in lower-cost or hobbyist AMR platforms, or in non-critical auxiliary actuation (e.g., simple linear actuators), rather than as primary drive motors in commercial-grade AMRs.

### Brushless DC Motors (BLDC)

**Key Points**

- Replace mechanical commutation with electronic commutation: a motor controller energizes stator windings in a sequence determined by rotor position (sensed via Hall-effect sensors or back-EMF sensing in sensorless designs), eliminating brushes entirely.
- **Advantages**: higher efficiency, higher power density (more torque/power per unit mass and volume), longer service life (no brush wear), lower electrical noise, and better high-speed performance than equivalent brushed motors.
- **Disadvantages**: requires more complex drive electronics (an electronic speed controller/motor controller implementing the commutation logic) and generally higher unit cost than a comparable brushed motor.
- BLDC motors are the dominant choice for primary drive actuation in modern commercial AMRs, given their favorable combination of efficiency, power density, and reliability/longevity — particularly important for continuously-operating fleet vehicles where downtime and maintenance cost are significant operational concerns.

### Stepper Motors

**Key Points**

- Rotate in fixed angular increments ("steps") in direct response to discrete electrical pulses, providing inherent **open-loop positional control** without necessarily requiring an encoder for basic position tracking (though closed-loop/"servo" stepper variants with integrated encoders exist for higher-precision or higher-reliability applications).
- **Advantages**: precise, repeatable positioning without feedback in typical open-loop use, good low-speed torque, straightforward control (pulse count directly corresponds to angular displacement).
- **Disadvantages**: prone to **missed steps** (loss of synchronization between commanded and actual position) under excessive load, rapid acceleration demand, or resonance conditions — a failure mode largely absent in properly-tuned closed-loop servo systems; generally lower efficiency and lower top speed/power density than equivalent BLDC motors.
- Common in AMR applications requiring precise, moderate-speed positioning without necessarily demanding high dynamic performance — e.g., some gripper/end-effector actuation, sensor pan/tilt mechanisms, or lower-speed linear actuators — but less common as primary high-speed drive motors for the mobile base itself.

### Servo Motors (as a System Category)

**Key Points**

- "Servo motor" refers not to a distinct motor winding technology but to a **motor plus integrated closed-loop feedback and control system** (typically position and/or velocity feedback via encoder, with an integrated or paired controller performing continuous error correction) — the underlying motor is commonly a BLDC or brushed DC design packaged with this feedback/control layer.
- **Key Points**: provides high positioning accuracy and dynamic responsiveness, actively resists external disturbance/load changes (unlike an open-loop stepper), but at higher cost and complexity than an equivalent open-loop motor.
- Widely used in AMR manipulator arms, precision-required joints, and any application demanding both dynamic performance and stall/missed-step immunity.

### Motor Type Comparison Table

| Property | Brushed DC | Brushless DC (BLDC) | Stepper (open-loop) | Servo (closed-loop system) |
| --- | --- | --- | --- | --- |
| Efficiency | Lower | High | Moderate | Depends on base motor |
| Power density | Moderate | High | Lower | Depends on base motor |
| Positional accuracy (open-loop) | Low (requires external encoder) | Low (requires external encoder) | High (until step loss) | N/A — inherently closed-loop |
| Maintenance | Higher (brush wear) | Lower | Lower | Lower–moderate |
| Control complexity | Low | Moderate–high | Low–moderate | High |
| Typical AMR role | Low-cost/auxiliary | Primary drive motor | Precision auxiliary actuation | Manipulator joints, precision axes |
| Relative unit cost | Low | Moderate | Low–moderate | Higher |

### Key Sizing Parameters

**Key Points**

- **Rated torque / continuous torque**: the torque a motor can sustain indefinitely without exceeding thermal limits — this, not peak/stall torque, should govern sizing for continuously-loaded applications such as sustained AMR driving.
- **Peak / stall torque**: the maximum momentary torque available (often several times the continuous rating), relevant for short-duration demands such as initial acceleration from rest or momentary obstacle traversal, but not sustainable without motor overheating.
- **Rated speed** and the associated **torque-speed curve**: motor torque generally decreases as speed increases (approximately linearly for DC-type motors, from stall torque at zero speed to zero torque at no-load speed) — this curve must be checked against the full required operating range, not just a single design point.
- **Voltage and current (power) rating**: must match available battery/power-supply voltage and the motor controller's current handling capability; undersized power electronics is a common practical constraint independent of the motor's own torque/speed capability.
- **KV rating** (for BLDC motors, in RPM per volt) characterizes the motor's speed-per-voltage constant, informing the trade-off between higher speed/lower torque (high KV) and lower speed/higher torque (low KV) for a given supply voltage, prior to any gearbox reduction.

### Torque-Speed Curve Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">DC Motor Torque–Speed Curve (svg_diagram)</text>
<line x1="80" y1="320" x2="620" y2="320" stroke="#333" stroke-width="2" />
<line x1="80" y1="320" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="620" y="345" text-anchor="end" font-size="12">Speed (RPM)</text>
<text x="55" y="70" font-size="12">Torque</text>

<line x1="80" y1="90" x2="580" y2="300" stroke="#1f6feb" stroke-width="3" />

<text x="95" y="80" font-size="11">Stall torque</text>

<text x="560" y="330" font-size="11">No-load speed</text>


<rect x="80" y="90" width="150" height="60" fill="#e05d44" fill-opacity="0.15" />
<text x="90" y="165" font-size="11" fill="#e05d44">Peak/short-duration zone</text>
<rect x="230" y="150" width="250" height="110" fill="#1f6feb" fill-opacity="0.1" />
<text x="250" y="270" font-size="11" fill="#1f6feb">Continuous-rated operating zone</text>

<circle cx="350" cy="200" r="6" fill="#333" />
<text x="360" y="195" font-size="11">Typical design operating point</text>
</svg>

### Gearbox and Reduction Ratio Considerations

**Key Points**

- Most AMR drive motors operate through a **gearbox** (reduction gear train), since raw motor output speed is typically far higher and torque far lower than what's needed at the wheel — gearing trades speed for torque at a ratio equal to the gear reduction (ideal, lossless case): $\tau_{\text{out}} = N \cdot \tau_{\text{in}}$, $\omega_{\text{out}} = \omega_{\text{in}}/N$, where $N$ is the reduction ratio.
- Gearbox efficiency (typically 70–95% depending on gear type — spur, planetary, worm, harmonic) introduces power loss that must be accounted for in overall drivetrain sizing; worm gearboxes offer high reduction and self-locking behavior (useful for holding position without power) but generally at markedly lower efficiency than planetary designs.
- Reflected inertia (the motor's effective inertia as seen from the load side) scales with $N^2$ for the gearbox reduction, meaning high reduction ratios can make the motor's own rotor inertia dominate the perceived load dynamics — a relevant consideration for high-bandwidth, dynamically-demanding control applications (e.g., fast manipulator joints) more than for typical steady-state AMR driving.

### Worked Example: Motor Selection from Torque Requirement

**Example**

Given: from the rigid-body dynamics torque calculation established earlier in this chapter, a required continuous wheel torque of $1.92\ \text{N·m}$ at a wheel speed corresponding to $150\ \text{RPM}$ at target AMR speed. Available candidate BLDC motor: rated continuous torque $0.16\ \text{N·m}$ at its native (ungeared) output, rated speed $3000\ \text{RPM}$.

Required gear reduction ratio to meet torque demand (ignoring gearbox losses for this initial estimate):

$$N = \frac{\tau_{\text{required}}}{\tau_{\text{motor}}} = \frac{1.92}{0.16} = 12$$

Resulting output speed at motor's rated speed:

$$\omega_{\text{out}} = \frac{3000}{12} = 250\ \text{RPM}$$

**Output**

A 12:1 reduction ratio delivers the required 1.92 N·m continuous torque while providing 250 RPM output speed — comfortably above the 150 RPM target operating speed, giving headroom for acceleration transients and confirming this motor/gearbox combination as a viable candidate; a final selection would additionally apply a safety margin (commonly 20–50% above calculated continuous torque) and verify the gearbox's own efficiency and continuous torque rating are not themselves the limiting factor.

### Motor Selection Decision Flow

```mermaid
flowchart TD
    A[Required continuous torque and speed at wheel/joint] --> B[Add safety margin]
    B --> C{Application priority}
    C -->|Continuous high-duty driving| D[BLDC motor, primary candidate]
    C -->|Precise open-loop positioning, lower duty| E[Stepper motor, primary candidate]
    C -->|High dynamic accuracy under load| F[Servo system: BLDC or brushed plus closed-loop control]
    C -->|Cost-constrained, low duty| G[Brushed DC motor, primary candidate]
    D --> H[Select gear reduction ratio N]
    E --> H
    F --> H
    G --> H
    H --> I[Verify torque-speed curve covers full operating range]
    I --> J[Verify power electronics current/voltage rating matches motor]
    J --> K[Finalize motor and gearbox selection]
```

### Practical Selection Criteria Summary

**Key Points**

- **Duty cycle**: continuous-duty AMR drive applications should size to continuous torque rating, not stall/peak torque; intermittent, short-burst applications (e.g., a gripper actuation) can potentially exploit higher peak torque ratings for brief periods.
- **Environmental factors**: ingress protection (dust/moisture) rating, operating temperature range, and vibration/shock tolerance are especially relevant for outdoor or industrial AMR deployments, and can eliminate otherwise-suitable motor candidates on packaging/environmental grounds alone.
- **Feedback requirements**: applications needing precise position or velocity feedback (for closed-loop kinematic/dynamic control, as covered elsewhere in this curriculum) require an integrated or add-on encoder — a criterion independent of the underlying motor winding technology, but directly affecting total actuator cost and complexity.
- **Total cost of ownership**: unit cost is only one factor; maintenance frequency (brush replacement, gearbox servicing), expected service life, and downtime cost for fleet-operated AMRs often favor higher-upfront-cost BLDC/planetary-gearbox combinations over cheaper but higher-maintenance alternatives, particularly at commercial deployment scale.

**Related Topics**

- Rigid body dynamics for mobile robots (torque requirement derivation)
- Gearbox types and efficiency characteristics (spur, planetary, harmonic, worm)
- Motor controller and electronic speed controller (ESC) design
- Encoder types and feedback sensing for closed-loop motor control
- Battery and power electronics sizing for AMR drivetrains
- Computed-torque and model-based feedback control
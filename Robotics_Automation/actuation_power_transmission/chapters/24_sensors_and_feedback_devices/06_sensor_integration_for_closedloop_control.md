## Sensor Integration for Closed-Loop Control


### Purpose and Scope

Sensor integration for closed-loop control addresses how position, velocity, torque/force, and other feedback devices are combined with controllers and actuators to form a functioning control system, rather than treating each sensor as an isolated measurement device. This encompasses control loop architecture (how multiple feedback signals are nested or combined), signal conditioning and communication interfaces, sensor placement and mounting considerations, and the practical issues (noise, latency, synchronization) that determine whether a theoretically sound control design performs reliably in an actual machine.

### Basic Closed-Loop Control Structure

**Feedback Loop Fundamentals**

A closed-loop (feedback) control system continuously compares a measured process variable (obtained from a sensor) against a desired setpoint, computes an error signal, and applies a corrective control action through an actuator to drive the error toward zero:

$$e(t) = r(t) - y(t)$$

Where $r(t)$ is the reference (setpoint) command, $y(t)$ is the measured feedback (sensor output), and $e(t)$ is the resulting error signal fed into the controller (commonly a PID or more advanced control algorithm) to generate the actuator command.

**Open-Loop vs. Closed-Loop Contrast**

An open-loop system commands an actuator without measuring the actual resulting output, relying entirely on the accuracy of the actuator's known response (e.g., a stepper motor assumed to move exactly the commanded number of steps); closed-loop control instead directly measures the actual achieved position, velocity, force, or other variable, correcting for disturbances, load variation, and actuator imperfections that an open-loop system cannot detect or compensate for.

### Cascaded (Nested) Control Loop Architecture

Many motion control systems, particularly servo drives, use a cascaded (nested) multi-loop architecture rather than a single feedback loop, with each inner loop operating at a faster update rate than the loop that surrounds it:

- **Current (Torque) Loop (Innermost, Fastest)**: Regulates motor current, and therefore motor torque, using direct current sensor feedback; typically the fastest loop, often updating at tens of kHz, since motor electrical time constants require rapid current regulation for stable, responsive torque control.
- **Velocity Loop (Middle)**: Regulates motor/load speed using tachometer, resolver-derived, or encoder-derived velocity feedback, with its output serving as the current loop's torque command; typically updates at a rate slower than the current loop but faster than the position loop.
- **Position Loop (Outermost, Slowest)**: Regulates the actual mechanical position using encoder, resolver, or other position sensor feedback, with its output serving as the velocity loop's speed command; typically the slowest of the three loops, since mechanical position changes occur on a slower timescale than the electrical current dynamics of the motor.

This cascaded structure allows each loop to be tuned somewhat independently, with the well-regulated behavior of each inner loop simplifying the design and tuning of the loop surrounding it — a key reason cascaded architectures remain the dominant approach in commercial servo drives despite the availability of more integrated (single-loop, state-space) control design alternatives.

### Sensor-to-Controller Signal Path Considerations

**Signal Conditioning Requirements**

Each sensor type imposes specific signal conditioning needs that must be integrated into the overall control system design: encoders require quadrature decoding (or serial protocol decoding for absolute types), resolvers require a resolver-to-digital converter, strain-gauge-based torque/force sensors require bridge excitation and amplification, and analog sensors (potentiometers, some Hall sensors, tachogenerators) require appropriate analog-to-digital conversion with adequate resolution and sample rate for the control loop's needs.

**Communication Interface Selection**

- **Direct Analog/Digital Wiring**: Simplest interface (raw quadrature pulses, analog voltage), suitable for single-axis or simple systems but scaling poorly in cabling complexity for multi-axis machines.
- **Point-to-Point Digital Protocols (SSI, proprietary encoder buses)**: Reduce cabling relative to parallel signals while providing digital noise immunity, common for absolute encoder and resolver-replacement digital position feedback.
- **Industrial Fieldbus and Real-Time Ethernet (EtherCAT, PROFINET, CANopen, SERCOS)**: Integrate sensor feedback directly into a shared, often deterministic, communication network alongside actuator commands and other machine I/O, increasingly the standard approach in modern multi-axis industrial machines due to reduced cabling, centralized diagnostics, and simplified system-wide synchronization.

**Synchronization and Latency**

In multi-axis or multi-sensor systems, ensuring that feedback samples from different sensors (or from a sensor and the corresponding actuator command) are properly time-aligned is critical; unsynchronized sampling introduces effective phase lag or timing error between control loop variables, degrading control stability and performance, particularly in coordinated multi-axis motion (e.g., robotic arms, CNC multi-axis contouring) where relative timing between axes' feedback directly affects path accuracy. Real-time industrial Ethernet protocols specifically address this through hardware-level synchronized sampling (distributed clock mechanisms) across all networked sensor/drive nodes.

### Sensor Placement and Mounting Considerations

**Direct (Load-Side) vs. Indirect (Motor-Side) Feedback**

- **Motor-Side (Indirect) Feedback**: The position/velocity sensor is mounted on the motor shaft itself, measuring motor rotation rather than the actual load position directly; simpler to integrate (often built into the motor package) but subject to measurement error from any compliance, backlash, or wind-up in the transmission (gearbox, belt, coupling) between the motor and the actual load.
- **Load-Side (Direct) Feedback**: The sensor is mounted directly on (or as close as practical to) the actual load or output member being controlled, measuring true load position/velocity without transmission-induced error; provides more accurate control of the actual controlled variable but adds mechanical integration complexity and cost, and can introduce control stability challenges if the transmission compliance between motor and load creates a lightly damped resonance within the feedback loop's bandwidth (a classic dual-mass resonance problem in servo systems using load-side feedback through a compliant coupling).

**Environmental and Mounting Robustness**

Sensor selection and mounting must account for the specific environmental conditions at the sensor location: vibration levels, temperature extremes, exposure to contamination (dust, oil, coolant, moisture), and available mounting space, directly informing the choice between, for example, an optical encoder (higher resolution, more contamination-sensitive) and a magnetic or resolver-based alternative (more robust, potentially lower native resolution) at a given feedback location.

### Sensor Fusion and Redundancy

**Combining Multiple Sensor Types**

Some control systems combine feedback from more than one sensor type to obtain performance characteristics neither sensor alone could provide — for example, combining a coarse but robust absolute position sensor with a higher-resolution incremental sensor, or fusing accelerometer/IMU data with encoder position feedback (via a state estimator such as a Kalman filter) to improve dynamic response estimation or reject sensor-specific noise characteristics.

**Redundant Sensing for Safety-Critical Systems**

Safety-critical applications (aerospace flight control actuators, industrial safety-rated axes, some automotive systems) commonly employ redundant, often dissimilar, sensors measuring the same variable, with a voting or cross-checking algorithm comparing the redundant readings to detect a faulty sensor and, depending on the system's safety architecture, either switch to a remaining functional sensor or command a safe shutdown state upon detecting disagreement beyond an acceptable tolerance.

### Noise, Filtering, and Practical Signal Integrity

- **Electrical Noise Sources**: Motor drive switching (PWM) noise, electromagnetic interference from nearby high-power cabling, and ground loop effects are common practical noise sources affecting sensor signal integrity, particularly for low-level analog signals such as strain gauge bridge outputs or unshielded analog sensor connections.
- **Shielding and Cable Practices**: Twisted-pair and shielded cabling, differential signaling (as used in RS-422 quadrature encoder outputs), and careful grounding practices are standard mitigation approaches for maintaining sensor signal integrity in industrial electrical environments.
- **Digital Filtering**: Software-implemented filtering (moving average, low-pass digital filters, or more advanced observer-based estimation) is commonly applied to sensor feedback within the control algorithm to reduce noise-induced control action chatter, balanced against the filtering-induced phase lag's negative effect on achievable control loop bandwidth and stability margin — a fundamental trade-off in practical control loop tuning.

### Example

A CNC machining center's rotary axis uses a cascaded servo control architecture: an inner current loop regulated at high update rate using motor phase current sensors, a middle velocity loop using resolver-derived velocity feedback from a motor-mounted resolver, and an outer position loop using a separate, higher-accuracy load-side absolute encoder mounted directly on the rotary table rather than on the motor shaft — specifically chosen because the gearbox between motor and table introduces enough backlash and compliance that motor-side position feedback alone would not achieve the machining accuracy required at the table itself. The load-side encoder communicates over an EtherCAT interface, providing the hardware-synchronized sampling necessary to coordinate this axis's motion precisely with the machine's other simultaneously moving axes during contoured cutting paths.

### Cascaded Servo Control Loop with Sensor Integration

```mermaid
flowchart TD
    A[Position Command] --> B[Position Loop Controller]
    B --> C[Velocity Command]
    C --> D[Velocity Loop Controller]
    D --> E[Current/Torque Command]
    E --> F[Current Loop Controller]
    F --> G[Motor Drive Output]
    G --> H[Motor and Mechanical Load]
    H --> I[Load-Side Position Sensor]
    H --> J[Motor-Side Velocity Sensor - Resolver/Tachometer]
    H --> K[Current Sensor]
    I --> B
    J --> D
    K --> F
```

### Key Points

- Closed-loop control continuously compares sensor feedback against a setpoint to correct for disturbances and actuator imperfections that open-loop control cannot address.
- Cascaded (nested) current-velocity-position loop architecture, with each inner loop faster than the one surrounding it, is the dominant structure in servo motion control systems.
- Communication interface choice (direct wiring, point-to-point digital, or industrial fieldbus/real-time Ethernet) affects cabling complexity, noise immunity, and multi-axis synchronization capability.
- Load-side (direct) feedback improves true output accuracy over motor-side (indirect) feedback but introduces transmission-compliance-related control stability considerations that motor-side feedback avoids.
- Sensor fusion and redundant sensing address performance and safety requirements that a single sensor cannot satisfy alone, at the cost of additional system complexity.

**Related Topics**

- PID and advanced control algorithm design for cascaded servo loops
- Dual-mass resonance and compliant transmission control stability challenges
- Real-time industrial Ethernet protocols (EtherCAT, PROFINET, SERCOS) for motion control
- Kalman filtering and state estimation for sensor fusion
- Functional safety and redundant sensor architectures in motion control
- Incremental/absolute encoders, resolvers, and torque/force sensors as loop feedback elements
## Servo Systems and Motor Drivers


### Definition and Scope

A servo system is a closed-loop motion control system that continuously compares a motor's actual position, velocity, or torque against a commanded reference value and adjusts drive current or voltage to minimize the error between them. A motor driver (or amplifier) is the power electronics stage that converts a low-power control signal into the higher-power current/voltage waveform required to actually drive a motor's windings. Together, servo systems and motor drivers form the electromechanical control layer that operationalizes a selected motor (DC, brushless, or stepper, as covered in the prior item) into a precisely commandable actuator — directly implementing the control-loop concepts introduced conceptually under adaptive automation and feeding position/velocity/torque data into the higher-level dynamics-informed motion control strategies referenced throughout this chapter.

**Key Points**

- A servo system operates as a **closed-loop feedback control system**, continuously measuring actual motor state (position, velocity, or torque) and adjusting drive output to track a commanded reference.
- A motor driver's core function is **power conversion and commutation execution**: converting logic-level control signals into motor-appropriate current/voltage waveforms, and for brushless motors, performing the electronic commutation function described previously.
- Servo control is commonly implemented as a **nested (cascaded) control loop structure** — an inner current loop, a middle velocity loop, and an outer position loop — each operating at progressively lower bandwidth than the loop it contains.
- Motor driver topology (linear vs. switching/PWM) and control strategy (trapezoidal, sinusoidal/FOC commutation for BLDC motors) directly affect achievable torque smoothness, efficiency, and dynamic performance.

### The Nested Servo Control Loop Structure

```mermaid
flowchart TD
    Pcmd["Position Command"] --> Ploop["Position Loop<br/>(outer, lowest bandwidth)"]
    Ploop -->|velocity command| Vloop["Velocity Loop<br/>(middle bandwidth)"]
    Vloop -->|current/torque command| Iloop["Current Loop<br/>(inner, highest bandwidth)"]
    Iloop -->|PWM drive signal| Driver["Motor Driver<br/>(power stage)"]
    Driver --> Motor["Motor"]
    Motor -->|position feedback| Ploop
    Motor -->|velocity feedback| Vloop
    Motor -->|current feedback| Iloop
```

- **Current (torque) loop** — the innermost, fastest loop, regulating motor winding current to match a commanded torque reference (since torque is proportional to current via $\tau = K_t \cdot I$, as established in the prior motor discussion); typically implemented with the highest achievable bandwidth because current dynamics are the fastest-responding physical quantity in the chain.
- **Velocity loop** — the middle loop, regulating motor speed by commanding an appropriate current-loop reference, operating at a bandwidth below the current loop to avoid destabilizing interaction between the nested loops.
- **Position loop** — the outermost, typically slowest loop, regulating motor (or joint) position by commanding an appropriate velocity reference, closing the overall positioning control objective established by higher-level motion planning.

Each loop is nested inside the next, with the design principle that each outer loop's bandwidth must be set meaningfully lower than its inner loop's bandwidth (a common guideline is roughly a 3–10× separation) to maintain stability and avoid the loops fighting each other's corrective action.

### PID Control in Servo Loops

Each loop in the nested structure is commonly implemented using a Proportional-Integral-Derivative (PID) controller, computing a correction based on the error between commanded and measured value:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

Where $e(t)$ is the instantaneous error (commanded minus measured value), and $K_p$, $K_i$, $K_d$ are the proportional, integral, and derivative gains respectively. The proportional term provides immediate correction proportional to current error; the integral term eliminates steady-state error by accumulating past error over time; the derivative term provides damping by responding to the rate of change of error, improving transient response and stability margin. Velocity and current loops are frequently implemented with simpler PI (proportional-integral, omitting the derivative term) control, since derivative action on an already-noisy differentiated signal (velocity derived from position, or current sensing noise) can amplify measurement noise rather than improve performance.

**Example**

Tuning the position loop for a robot joint requires accounting for the transmission characteristics established during drivetrain design: a harmonic drive's torsional compliance (its "wind-up" under load) introduces a resonant mode between the motor and the joint load that limits how aggressively the position loop's gains can be set before the system becomes oscillatory or unstable — directly connecting the mechanical transmission properties covered earlier to the achievable servo control performance, and illustrating why servo tuning cannot be treated as a purely electrical/control problem independent of the mechanical drivetrain design.

### Motor Driver Topologies

- **Linear amplifiers** — regulate output current/voltage using transistors operating in their linear (non-switching) region, producing very low electrical noise and smooth output but dissipating significant power as heat (low efficiency), generally limited to lower-power applications where output cleanliness is prioritized over efficiency.
- **PWM (switching) amplifiers** — regulate average output current/voltage by rapidly switching transistors fully on or off (Pulse Width Modulation) and controlling the on/off duty cycle, achieving much higher efficiency than linear amplifiers (since switching transistors dissipate little power in either state) at the cost of introducing switching-frequency electrical noise and ripple current, generally requiring filtering considerations and careful PWM frequency selection relative to motor electrical time constant. PWM/switching topology is the dominant choice in modern robotics motor drivers due to its efficiency advantage, particularly relevant given the thermal management considerations introduced during drivetrain and dynamics discussions.

### BLDC Commutation Strategies in Motor Drivers

For brushless DC motors, the motor driver additionally performs the electronic commutation function, with two common strategies offering different torque smoothness and complexity trade-offs:

- **Trapezoidal (six-step) commutation** — energizes motor phases in discrete steps based on coarse rotor position feedback (commonly from three Hall-effect sensors), producing a trapezoidal current waveform; simpler to implement and computationally lighter, but produces torque ripple (periodic variation in output torque as commutation steps occur) that can be undesirable in precision positioning or smooth-motion applications.
- **Field-Oriented Control (FOC) / sinusoidal commutation** — continuously modulates phase currents in a sinusoidal pattern synchronized precisely to rotor position (typically requiring higher-resolution position feedback, such as an encoder or resolver, and more computationally intensive real-time control), producing smooth, ripple-free torque output and generally higher efficiency at a given operating point; the standard choice for precision robotic joint actuation where smooth, ripple-free torque directly benefits positioning accuracy and control quality.

```mermaid
flowchart LR
    subgraph Trap["Trapezoidal Commutation"]
        T1["Coarse position feedback<br/>(Hall sensors)"] --> T2["Discrete 6-step<br/>phase switching"]
        T2 --> T3["Torque ripple present"]
    end
    subgraph FOC["Field-Oriented Control (FOC)"]
        F1["Precise position feedback<br/>(encoder/resolver)"] --> F2["Continuous sinusoidal<br/>phase current modulation"]
        F2 --> F3["Smooth, low-ripple torque"]
    end
```

### Feedback Devices Supporting Servo Control

Servo loop performance depends directly on the quality and resolution of the position/velocity feedback device providing measurement data to close each loop:

- **Incremental encoders** — provide relative position/velocity information via a pulse count, requiring a homing/referencing routine at startup to establish absolute position (relevant to the step-loss and re-referencing considerations discussed for stepper motors).
- **Absolute encoders** — provide a unique position reading at every angle without requiring a homing routine, at generally higher cost than incremental equivalents.
- **Resolvers** — analog, electromagnetically-based position sensors offering high reliability in harsh environments (vibration, temperature extremes, contamination) at the cost of requiring more complex signal conditioning (resolver-to-digital conversion) than digital encoders.
- **Hall-effect sensors** — provide coarse rotor position information sufficient for trapezoidal commutation and basic velocity estimation, but insufficient resolution for high-precision position loop feedback or FOC commutation on their own.

Feedback device selection directly affects achievable servo loop bandwidth and precision, and connects back to the backlash and positioning-accuracy budget considerations established during tolerancing and GD&T: a feedback device mounted after a compliant or backlash-prone transmission stage measures only motor-side position, not actual joint-side position, a distinction with direct implications for closed-loop positioning accuracy that must be accounted for in overall system error budgeting.

### Servo Systems in the Systems Architecture Context

Servo system and motor driver design sits at the interface between the mechanical actuation chain (motor, drivetrain, and their combined torque-speed and compliance characteristics established in prior items) and the higher-level motion control and software architecture covered in subsequent chapters. The achievable servo bandwidth, positioning accuracy, and torque smoothness established here become verifiable subsystem-level performance requirements, tested via instrumented measurement (the "Test" verification method from the requirements engineering taxonomy) during subsystem integration and verification per the V-model, and any electrical interface between the motor driver and the higher-level motion controller (command protocol, feedback signal format, power supply requirements) requires formal specification via an ICD, consistent with the interface discipline established under system boundaries and interfaces.

### Common Pitfalls

- **Tuning servo loops without accounting for mechanical compliance**: setting position or velocity loop gains based on an idealized rigid-drivetrain assumption, without accounting for the torsional compliance of the actual selected transmission (e.g., harmonic drive wind-up), risking oscillation, instability, or unnecessarily conservative (low-performance) gain settings discovered only during physical commissioning.
- **Mismatching feedback device resolution to control loop requirements**: selecting a feedback device (e.g., a coarse Hall-sensor-only configuration) inadequate for the intended commutation strategy or position-loop precision requirement, such as attempting FOC commutation without sufficiently high-resolution position feedback.
- **Neglecting current loop bandwidth limitations**: designing outer velocity or position loop gains without regard to the actual achievable current loop bandwidth (itself limited by motor electrical time constant and driver switching frequency), violating the nested-loop bandwidth-separation principle and risking loop interaction instability.
- **Underestimating motor driver thermal design requirements**: sizing motor driver power electronics based only on nominal continuous current without accounting for peak/transient current demands (e.g., during high-acceleration dynamic maneuvers established via dynamics analysis) or ambient thermal conditions from the operating environment, risking thermal shutdown or component damage under worst-case operating conditions. [Inference: the specific thermal margin required depends heavily on driver component selection, enclosure thermal design, and duty cycle, and is generally validated through manufacturer thermal derating data and, where critical, physical thermal testing.]
- **Ignoring the distinction between motor-side and joint-side feedback**: treating motor-shaft-mounted encoder feedback as equivalent to actual joint output position when a compliant or backlash-prone transmission separates the two, leading to closed-loop position control that is accurate at the motor but not necessarily at the actual joint or end effector.

**Next Steps**

- Field-Oriented Control (FOC) implementation and space-vector PWM
- PID tuning methodologies and loop-shaping techniques for nested servo loops
- Encoder and resolver interface electronics and signal processing
- Motor driver thermal design and current/power derating
- Dual-feedback (motor-side plus joint-side) control architectures for compliant transmissions
- Real-time motion controller architecture and communication with servo drives
- Functional safety considerations for motor driver design (safe torque off, safe stop functions)
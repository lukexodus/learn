## Servo Amplifier Architectures


### Definition and Role

A servo amplifier (servo drive) is the power electronic and control subsystem that interfaces between a motion controller's command signal and a servo motor, converting a low-power reference command into the regulated current, voltage, and switching waveforms required to drive the motor while closing one or more internal feedback control loops. Servo amplifier architecture encompasses both the power stage topology (building on H-bridge or multi-phase inverter principles) and the control electronics layer that implements current, velocity, and (optionally) position regulation, command interfacing, and protective functions.

### Functional Block Structure

**Power Supply Stage**

- Converts incoming AC line power (single or three-phase) to a regulated DC bus voltage through a rectifier stage (diode bridge or, in higher-performance designs, an active front-end rectifier), with bus capacitance providing energy storage to buffer the pulsed current demands of PWM motor switching and to absorb regenerative energy returned during braking.
- **Active Front-End (Regenerative) Supplies**: Use actively switched rectification (rather than passive diode rectification) to allow bidirectional power flow, enabling regenerative braking energy to be returned to the AC line rather than dissipated in a braking resistor, and additionally providing improved input current waveform quality (reduced harmonic distortion) compared to a simple diode bridge rectifier.
- **Braking Resistor (Dynamic Braking) Circuit**: In non-regenerative (diode-rectified) supplies, a switched braking resistor dissipates excess bus voltage energy returned during motor deceleration, preventing the DC bus voltage from rising to a damaging level when the motor's kinetic energy is converted back to electrical energy faster than the load/system can otherwise absorb it.

**Power Output Stage**

- The switching power stage (H-bridge for brushed DC servo motors, three-phase inverter for brushless AC/BLDC servo motors) that directly drives the motor windings, following the same fundamental topology principles as general motor drivers but typically engineered to tighter tolerances (lower switching distortion, higher bandwidth current control) appropriate for precision servo positioning applications.

**Control Electronics Layer**

- Implements the cascaded current/velocity/position control loops (or a subset thereof, depending on the amplifier's operating mode), processes feedback sensor signals (encoder, resolver, Hall sensors), executes commutation algorithms for brushless motors, and manages protective functions (overcurrent, overvoltage, overtemperature, following-error monitoring).
- Modern servo amplifiers typically implement this layer using a dedicated DSP or a combination of a microcontroller and an FPGA, with the FPGA often handling the highest-speed, most timing-critical functions (PWM generation, high-frequency current sampling and control) while the microcontroller/DSP manages the outer, slower control loops, communication, and higher-level logic.

### Operating Modes (Command Interface Architecture)

**Torque (Current) Mode**

- The servo amplifier accepts an external torque/current command (analog voltage or digital value) and regulates only the innermost current loop internally, leaving velocity and position control to an external motion controller; used where the external controller needs direct, low-latency torque control (e.g., some force-controlled or torque-critical applications, or when the external controller implements its own outer velocity/position loops).

**Velocity Mode**

- The amplifier accepts an external velocity command and closes both the current and velocity loops internally, with an external controller (or simple analog reference) providing only the velocity setpoint; position control, if required, is handled by an outer loop external to the amplifier itself.

**Position Mode**

- The amplifier closes all three loops (current, velocity, and position) internally, accepting a position command (via pulse/direction signals, analog reference, or a digital motion command over a fieldbus) directly and handling the complete cascaded control internally; this is the most self-contained operating mode and is common in simpler, single-axis motion applications or where the amplifier itself provides adequate path/profile generation capability.

**Selection Considerations**

[Inference] The choice among these modes generally reflects where the system architect wants control loop closure to occur and how tightly multiple axes must be coordinated: multi-axis coordinated motion (robotics, CNC machining requiring simultaneous, precisely interpolated multi-axis paths) commonly favors torque or velocity mode with the position loop closed centrally in a master motion controller (allowing tightly synchronized multi-axis interpolation), while simpler single-axis or loosely coordinated applications more often use position-mode amplifiers with the position loop closed locally at each drive, reducing the real-time computational and communication burden on the central controller.

### Commutation and Motor Type Support

**Brushed DC Servo Amplifiers**

- Use a single H-bridge power stage; commutation is inherently handled by the motor's mechanical brush/commutator assembly, so the amplifier's control electronics need only regulate current/voltage polarity and magnitude without any electronic commutation algorithm.

**Brushless (BLDC/PMSM) Servo Amplifiers**

- Use a three-phase inverter power stage and must implement electronic commutation, either six-step trapezoidal commutation (simpler, using Hall sensor feedback, generally used in lower-performance or cost-sensitive applications) or sinusoidal field-oriented control (more complex, using continuous rotor angle feedback from an encoder or resolver, providing smoother torque and better dynamic performance, and now the dominant approach in mid-to-high-performance servo amplifier products).
- **Field-Oriented Control (FOC) Implementation**: Transforms measured three-phase motor currents into a rotating reference frame aligned with rotor flux (via Clarke and Park transformations), enabling independent control of torque-producing and flux-producing current components analogous to the naturally decoupled armature/field control of a DC motor, and forming the standard internal control structure of modern sinusoidal-commutation brushless servo amplifiers.

### Feedback Interface Support

Servo amplifiers must interface with whichever position/velocity feedback device the servo motor uses, and many commercial amplifier products support multiple feedback interface types to accommodate different motor and system requirements:

- Incremental quadrature encoder interfaces (with or without an index/Z channel)
- Absolute encoder interfaces (SSI, or proprietary/standardized digital absolute encoder protocols)
- Resolver interfaces (requiring an integrated resolver-to-digital converter function)
- Combination/multi-format feedback interfaces increasingly implemented in a single amplifier product line to reduce the number of distinct drive variants a manufacturer must offer

### Command and Communication Interfaces

- **Analog Reference (±10V)**: A traditional, simple analog voltage command interface (commonly for torque or velocity mode) still widely supported for compatibility with legacy motion controllers and simple analog control schemes.
- **Pulse/Direction (Step/Dir)**: A digital interface using a pulse train (representing incremental position commands) and a separate direction signal, common for simpler position-mode servo applications, particularly where the amplifier is intended as a drop-in upgrade replacement for a stepper motor driver.
- **Digital Fieldbus/Real-Time Ethernet (EtherCAT, PROFINET, SERCOS, CANopen)**: The dominant modern interface for multi-axis industrial servo systems, carrying position/velocity/torque commands, feedback data, and diagnostic/configuration information over a shared, often deterministic, network connecting the central motion controller to multiple servo amplifiers.

### Protective and Diagnostic Functions

- **Overcurrent/Overvoltage Protection**: Hardware and firmware monitoring of bus voltage and phase current to trigger a fault shutdown before damaging the power stage or motor.
- **Overtemperature Protection**: Monitoring of power semiconductor junction/case temperature (and often motor winding temperature, via a thermistor or similar sensor integrated into the motor) to prevent thermal damage under sustained overload conditions.
- **Following Error Monitoring**: In position-mode operation, continuous comparison of commanded versus actual (feedback) position, triggering a fault if the following error exceeds a configured threshold, indicating the servo system's inability to track the commanded motion profile (due to mechanical binding, excessive load, or a control tuning problem).
- **Safe Torque Off (STO) and Functional Safety Integration**: Many modern servo amplifiers integrate hardware-level functional safety features (such as Safe Torque Off, which reliably prevents the power stage from generating motor torque through a safety-rated hardware path independent of the amplifier's normal control firmware), increasingly required or strongly preferred in industrial machinery safety system design to meet relevant machinery safety standards.

### Example

A six-axis industrial robot arm uses six servo amplifiers, each operating in torque mode with field-oriented control of a three-phase PMSM servo motor, feedback provided by a multi-turn absolute encoder on each axis to avoid any homing requirement at power-up. All six amplifiers communicate with a central robot motion controller over an EtherCAT network, which closes the velocity and position loops centrally for all six axes simultaneously — a torque-mode, centrally-coordinated architecture specifically chosen over individually self-contained position-mode amplifiers because precise, simultaneously interpolated multi-axis path control (required for accurate tool-tip trajectory following) demands that the position and velocity loop closure for all axes remain tightly synchronized within a single central controller rather than distributed independently across six separate local position loops.

### Servo Amplifier Functional Architecture

```mermaid
flowchart TD
    A[AC Line Input] --> B[Rectifier / Power Supply Stage]
    B --> C[DC Bus with Capacitor Energy Storage]
    C --> D[Power Output Stage: H-Bridge or Three-Phase Inverter]
    D --> E[Servo Motor]
    E --> F[Feedback Device: Encoder, Resolver, or Hall Sensors]
    F --> G[Control Electronics: Current/Velocity/Position Loops]
    G --> D
    H[External Command Interface] --> G
    H -.Analog, Pulse/Dir, or Fieldbus.-> G
    C -.Regenerative Energy.-> I[Active Front-End or Braking Resistor]
```

### Key Points

- A servo amplifier combines a power supply stage, a power output stage (H-bridge or three-phase inverter), and a control electronics layer implementing cascaded current/velocity/position loops.
- Operating mode (torque, velocity, or position) determines which control loops are closed internally by the amplifier versus externally by a central motion controller, with mode selection driven largely by multi-axis coordination requirements.
- Brushless servo amplifiers require electronic commutation, implemented as either six-step trapezoidal or sinusoidal field-oriented control (FOC), with FOC dominant in modern mid-to-high-performance products.
- Modern industrial servo amplifiers increasingly communicate over real-time Ethernet/fieldbus protocols, supplanting analog and simple pulse/direction interfaces in multi-axis coordinated systems.
- Protective functions (overcurrent, overvoltage, overtemperature, following-error, and integrated functional safety features like Safe Torque Off) are essential architectural elements alongside the core control functions.

**Related Topics**

- Field-oriented control algorithm structure and Clarke/Park transformations
- Motor driver topologies: H-bridge and three-phase inverter power stages
- Real-time industrial Ethernet protocols for multi-axis servo coordination
- Regenerative braking and active front-end power supply design
- Functional safety standards and Safe Torque Off implementation
- Sensor integration for closed-loop control (feedback device interfacing)
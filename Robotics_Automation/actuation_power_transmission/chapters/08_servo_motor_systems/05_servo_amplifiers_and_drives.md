## Servo Amplifiers and Drives


### Overview

A servo amplifier (or servo drive) is the power electronics and control module that executes the cascaded position, velocity, and current control loops developed under Closed-Loop Position Control and Closed-Loop Velocity and Torque Control, converting a commanded reference and feedback signals (per Feedback Devices for Servo Control) into the switched motor drive waveform. This document surveys servo amplifier internal architecture, command interfacing, protective functions, and selection criteria, consolidating and extending the drive-electronics concepts introduced across Variable Frequency Drives and Electronic Speed Controllers into the servo-specific context.

### Position in the Overall Servo System

**Key Points**

- The servo amplifier sits between the motion controller (which generates trajectory/position commands, per Closed-Loop Position Control) and the servo motor itself, housing the actual current, velocity, and (in many implementations) position control loop execution along with the power inverter stage.
- Some system architectures locate the position loop in a separate, higher-level motion controller while the servo amplifier executes only the velocity and current loops internally (receiving a velocity command from the external motion controller); other architectures integrate all three loops within the amplifier itself, receiving only a final target position or full trajectory profile from the higher-level controller — the specific division of loop execution varies by manufacturer and system architecture rather than following a single universal convention.
- Regardless of exactly where the position loop is executed, the servo amplifier always contains, at minimum, the current loop and power inverter stage, since these must operate at the highest bandwidth and are therefore impractical to execute anywhere but within the amplifier module directly adjacent to the motor.

### Power Stage Architecture

**Key Points**

- For PMSM/brushless servo motors (the dominant modern servo motor type per Servo Motor Construction and Types), the power stage is a three-phase inverter bridge structurally identical to the VFD inverter stage described under Variable Frequency Drives — a diode or active-front-end rectifier producing a DC bus, followed by an IGBT or MOSFET three-phase switching bridge synthesizing the commanded sinusoidal phase voltages via SVPWM.
- For brushed DC servo motors, the power stage is a single H-bridge (structurally similar to the stepper H-bridge described under Stepper Driver Circuits, though driving a continuously rotating armature rather than switched stepper phases), regulating armature voltage/current via PWM chopping.
- **DC bus configuration**: servo drives in multi-axis systems are frequently configured with a shared DC bus across several axis amplifiers, allowing regenerative braking energy from a decelerating axis (per the regenerative braking discussion under Variable Frequency Drives) to be directly consumed by another accelerating axis on the same bus, improving overall system energy efficiency relative to independent, isolated single-axis drives.

### Diagram: Servo Amplifier Architecture

```mermaid
flowchart LR
    A[Motion Controller /<br/>Trajectory Command] --> B[Servo Amplifier]
    B --> C[Position Loop<br/>if implemented in amplifier]
    C --> D[Velocity Loop]
    D --> E[Current Loop]
    E --> F[Power Inverter Stage]
    F --> G[Servo Motor]
    H[Feedback Device:<br/>Encoder, Resolver, or Magnetic] --> C
    H --> D
    I[Current Sensing] --> E
    J[Shared or Isolated DC Bus] --> F
```

### Command Interfaces Between Motion Controller and Servo Amplifier

**Key Points**

- **Analog velocity/torque command** (±10V typical): a legacy but still-used interface where the motion controller outputs an analog voltage directly proportional to commanded velocity or torque, with the servo amplifier's internal loops (velocity and current, or current alone) handling the rest — simple but susceptible to analog signal noise and offset drift over cable runs.
- **Step/direction interface**: borrowed from the stepper motor command scheme described under Stepper Driver Circuits, some servo amplifiers accept step/direction pulses as a position command interface, treating each pulse as an incremental position target — allowing servo motors to be used as drop-in replacements for stepper motors in systems designed around that command scheme, gaining closed-loop reliability while retaining interface compatibility.
- **Digital fieldbus interfaces**: real-time industrial Ethernet protocols (e.g., EtherCAT, PROFINET, EtherNet/IP) and legacy fieldbuses (e.g., CANopen, Profibus) provide high-bandwidth, low-latency digital communication for position, velocity, or torque commands along with rich status/diagnostic feedback, the dominant interface architecture in modern multi-axis industrial motion control systems.
- **Integrated motion control**: some servo amplifiers include onboard trajectory generation (per the profile types discussed under Closed-Loop Position Control) and can execute a stored motion program or respond to simple high-level motion commands (move-to-position, move-at-velocity) received over a digital interface, reducing the real-time computational burden on the external motion controller.

### Protective and Diagnostic Functions

**Key Points**

- **Overcurrent and overtorque protection**: monitors current loop feedback against configured limits, protecting the power stage and motor windings from damage during mechanical jams, excessive load, or control instability — structurally analogous to the overcurrent protection described for ESCs under Electronic Speed Controllers and VFDs under Variable Frequency Drives.
- **Overspeed protection**: monitors velocity feedback against a configured maximum, triggering a fault response if exceeded, protecting both the motor (mechanical overspeed limits, back-EMF exceeding drive voltage rating) and the driven mechanism.
- **Following error (excessive position error) monitoring**: as introduced under Closed-Loop Position Control, sustained or excessive following error can indicate a mechanical fault (jam, coupling failure), inadequate torque margin, or control instability; servo amplifiers commonly monitor this directly and trigger a fault response when a configured following-error threshold is exceeded, providing a servo-specific fault detection capability with no direct stepper equivalent given the stepper's typical lack of continuous position comparison (per Open-Loop vs Closed-Loop Stepper Control).
- **Feedback device fault detection**: loss of encoder/resolver signal, disconnected feedback cable, or internal feedback device fault codes (in digital absolute encoders providing diagnostic data, per Feedback Devices for Servo Control) are monitored and trigger a safe-stop response, since loss of valid feedback fundamentally invalidates the closed-loop control assumption underlying servo operation.
- **Thermal protection**: temperature sensing on the power stage and, in many designs, the motor itself (via an embedded thermal sensor) triggers current derating or shutdown to prevent thermal damage during sustained high-load operation.
- **Safe Torque Off (STO) and other functional safety features**: many modern servo amplifiers incorporate certified safety functions (per relevant functional safety standards) allowing torque-producing current to be reliably and verifiably removed from the motor in response to a safety input, without necessarily removing main power to the drive — a standard requirement in machine safety system design for equipment incorporating servo-driven axes.

### Diagram: Servo Amplifier Fault Detection Overview

```mermaid
flowchart TD
    A[Servo Amplifier Monitoring] --> B[Overcurrent / Overtorque]
    A --> C[Overspeed]
    A --> D[Following Error Threshold]
    A --> E[Feedback Device Fault]
    A --> F[Thermal Limit]
    A --> G[Safety Input / STO]
    B --> H[Fault Response:<br/>Current Limit, Shutdown, or Safe Stop]
    C --> H
    D --> H
    E --> H
    F --> H
    G --> H
```

### Multi-Axis Coordination Considerations

**Key Points**

- Multi-axis servo systems (CNC machines, robotics, coordinated gantries) typically employ one servo amplifier per axis, with all amplifiers synchronized via a shared real-time fieldbus (e.g., EtherCAT, per the digital fieldbus interfaces above) to ensure coordinated trajectory execution across axes, essential for maintaining accurate path/contour following as noted under the following-error discussion in Closed-Loop Position Control.
- Shared DC bus configurations (noted above) additionally provide system-level energy efficiency benefits in multi-axis systems where different axes' motion profiles (accelerating versus decelerating) overlap in time, allowing direct energy transfer between axes rather than requiring each axis's braking energy to be dissipated or independently regenerated to the utility supply.

### Selection Criteria for Servo Amplifiers

**Key Points**

- **Current and power rating**: must meet or exceed the motor's rated and peak current/torque requirements with adequate margin, following the same sizing logic discussed for ESCs under Electronic Speed Controllers, adapted to the higher-performance, closed-loop context of servo applications.
- **Feedback device compatibility**: must support the specific feedback device type and communication protocol used (incremental quadrature, absolute serial protocol, or resolver with R/DC conversion, per Feedback Devices for Servo Control).
- **Command interface compatibility**: must match the motion controller's available output (analog, step/direction, or digital fieldbus), with digital fieldbus interfaces generally preferred in modern multi-axis systems for the bandwidth, diagnostic richness, and synchronization benefits noted above.
- **Control loop architecture and tuning flexibility**: availability of auto-tuning (per Closed-Loop Position Control), feedforward compensation options, and configurable filter structures for feedback noise or mechanical resonance mitigation are relevant differentiators for demanding high-performance applications.
- **Functional safety certification**: required wherever machine safety standards mandate certified safety functions (such as STO) integrated into the drive, a standard requirement in most industrial machinery incorporating servo axes accessible to personnel.

### Application Guidance

**Key Points**

- Select servo amplifiers with digital fieldbus interfaces (EtherCAT or equivalent) as the default for modern multi-axis industrial systems requiring synchronized, coordinated motion and rich diagnostic feedback.
- Consider step/direction-interface-compatible servo amplifiers specifically where retrofitting closed-loop reliability into an existing stepper-based system architecture (per Open-Loop vs Closed-Loop Stepper Control) is the objective, minimizing controller-side integration changes.
- Evaluate shared DC bus configurations for multi-axis systems with overlapping acceleration/deceleration profiles to capture energy efficiency benefits beyond what independent single-axis regenerative braking alone would achieve.
- Verify functional safety certification requirements early in system design, since retrofitting certified safety functions after initial amplifier selection can be costly or infeasible.

**Related Topics**

- Closed-Loop Position Control
- Closed-Loop Velocity and Torque Control
- Feedback Devices for Servo Control
- Servo Motor Construction and Types
- Variable Frequency Drives
- Electronic Speed Controllers
- Multi-Axis Coordinated Motion Control
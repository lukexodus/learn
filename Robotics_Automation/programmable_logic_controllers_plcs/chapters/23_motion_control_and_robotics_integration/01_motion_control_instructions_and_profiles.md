## Motion Control Instructions and Profiles


### Overview

Motion control instructions and profiles govern how a PLC or motion controller commands the position, velocity, and acceleration of servo drives, stepper motors, and actuators over time. Unlike simple discrete on/off actuator control, motion control involves coordinated, time-dependent trajectories that must respect mechanical limits, achieve precise positioning, and often synchronize multiple axes. This document covers the standard motion instruction sets, motion profile types, and coordination models used in PLC-based motion control.

### Motion Control Architecture Context

**Key Points**

- **Integrated motion control**: Motion control instructions execute within the PLC's own program scan (e.g., Rockwell's Integrated Motion on EtherNet/IP, Siemens' Technology Objects in TIA Portal), sharing the PLC's programming environment and typically synchronized to the PLC's task execution.
- **Dedicated motion controller**: A separate, specialized motion controller or motion coordinator handles trajectory generation and axis coordination, communicating with the PLC over a fieldbus or standard I/O for supervisory coordination, common in high-axis-count or ultra-high-precision applications.
- **Drive-based motion**: Some motion profiles execute directly within an intelligent servo drive's own firmware (e.g., point-to-point moves triggered by discrete PLC outputs), with the PLC issuing simple start/target commands rather than generating the full trajectory itself.

### PLCopen Motion Control Function Blocks

Much of modern PLC motion programming follows the **PLCopen Motion Control** specification, a vendor-neutral standard defining a common set of function blocks for motion instructions, implemented (with vendor-specific naming variations) across major platforms:

| Function Block (PLCopen naming) | Purpose |
| --- | --- |
| MC_Power | Enables/disables the drive's power stage |
| MC_Home | Executes a homing sequence to establish absolute position reference |
| MC_MoveAbsolute | Moves the axis to a specified absolute position |
| MC_MoveRelative | Moves the axis by a specified relative distance from its current position |
| MC_MoveVelocity | Commands continuous motion at a specified velocity (no target position) |
| MC_Stop | Commands a controlled stop, disabling further motion commands until reset |
| MC_Halt | Commands a controlled stop while permitting subsequent motion commands |
| MC_TouchProbe | Captures the axis position at the moment of a specified trigger event (e.g., sensor input) |
| MC_GearIn / MC_GearOut | Engages/disengages an electronic gearing relationship between a slave and master axis |
| MC_CamTableSelect / MC_CamIn | Selects and engages an electronic camming profile mapping master position to slave position |

[Unverified] Exact function block names, parameter sets, and available instructions differ by vendor implementation of the PLCopen specification (e.g., Beckhoff TwinCAT, Siemens TO_PositioningAxis-based instructions, Rockwell Motion Instructions); consult the specific platform's motion instruction reference for exact syntax and parameters.

### Vendor-Specific Instruction Naming (Illustrative Comparison)

| Function | Rockwell (Studio 5000) | Siemens (TIA Portal) | Beckhoff (TwinCAT) |
| --- | --- | --- | --- |
| Absolute move | MAM (Motion Axis Move) | MC_MoveAbsolute | MC_MoveAbsolute |
| Relative move | MAM (relative mode) | MC_MoveRelative | MC_MoveRelative |
| Jog/velocity move | MAJ (Motion Axis Jog) | MC_MoveVelocity | MC_MoveVelocity |
| Homing | MAH (Motion Axis Home) | MC_Home | MC_Home |
| Stop | MAS (Motion Axis Stop) | MC_Stop | MC_Stop |
| Electronic gearing | MAG (Motion Axis Gear) | MC_GearIn | MC_GearIn |

[Unverified] Instruction mnemonics and exact behavior can vary across firmware/software versions within the same vendor; verify against the current version-specific instruction reference before implementation.

### Motion Profile Types

#### 1. Trapezoidal Velocity Profile

- Velocity increases linearly (constant acceleration) to a target cruise velocity, holds constant, then decreases linearly (constant deceleration) to stop.
- Simple to calculate and widely supported as a default profile type, but produces a discontinuous acceleration (a "jerk" at each transition point) that can induce mechanical vibration or wear at high speeds.

#### 2. S-Curve (Jerk-Limited) Profile

- Acceleration itself ramps smoothly rather than changing instantaneously, producing a continuous, smoother velocity transition (S-shaped velocity curve) at the cost of a typically longer or more complex move profile calculation.
- Reduces mechanical stress, vibration, and settling time compared to trapezoidal profiles, commonly preferred for precision positioning or when handling fragile/sensitive payloads.

#### 3. Triangular Profile

- Occurs when the target distance is too short to reach the commanded cruise velocity before deceleration must begin — acceleration transitions directly to deceleration without a constant-velocity phase.
- Represents an edge case of the trapezoidal profile calculation rather than a separately configured profile type in most implementations.

### Motion Profile Comparison Diagram (Velocity vs. Time)

```mermaid
graph LR
    subgraph Trapezoidal["Trapezoidal Profile (svg_diagram)"]
        direction LR
        T1["Accel: linear ramp"] --> T2["Cruise: constant velocity"] --> T3["Decel: linear ramp"]
    end
    subgraph SCurve["S-Curve Profile (svg_diagram)"]
        direction LR
        S1["Accel: smooth ramp-in/out"] --> S2["Cruise: constant velocity"] --> S3["Decel: smooth ramp-in/out"]
    end
```

Note: represented here as a comparative flow per this workflow's diagram formatting rules rather than an actual velocity-time plot; refer to vendor motion documentation for graphical velocity-time curves.

### Multi-Axis Coordination Models

**Key Points**

- **Electronic gearing (MC_GearIn/GearOut)**: A slave axis's velocity is continuously derived from a master axis's velocity according to a defined gear ratio, emulating a mechanical gearbox relationship without physical linkage — commonly used for synchronized conveyor sections or rotary knife applications.
- **Electronic camming (MC_CamTableSelect/CamIn)**: A slave axis's position is mapped to a master axis's position through a defined, often non-linear, cam profile table, replacing mechanical cam-and-follower mechanisms — common in packaging and labeling machinery requiring complex, repeatable motion relationships.
- **Coordinated multi-axis interpolation**: Multiple axes move together along a defined path (linear or circular interpolation) such that the resulting combined motion traces a specific geometric trajectory, foundational to CNC-style and robotic path control.
- **Master-slave vs. virtual master**: A slave axis can be geared/cammed to a physical master axis's actual encoder feedback, or to a "virtual master" — a software-generated reference position with no physical axis — allowing synchronized motion profiles independent of any single physical axis's real-time behavior.

### Homing Methods

Establishing an absolute position reference is a prerequisite for absolute positioning moves:

| Homing Method | Description |
| --- | --- |
| Home switch | Axis moves toward a dedicated home limit switch, then indexes to a defined offset |
| Home switch + marker pulse | Combines home switch detection with the servo encoder's marker/index pulse for higher repeatability |
| Hard stop (torque-based) | Axis moves against a mechanical hard stop until a torque/current threshold is detected, then sets home at that position |
| Absolute encoder | No physical homing move required — the encoder itself retains absolute position reference even after power loss, provided the encoder and its battery/retention mechanism remain functional |

### Motion Instruction Execution Flow (Point-to-Point Move)

```mermaid
flowchart TD
    A["MC_Power: Enable drive"] --> B{"Axis Homed?"}
    B -- No --> C["MC_Home: Execute homing sequence"]
    C --> D["Homing Complete, Position Reference Established"]
    B -- Yes --> D
    D --> E["MC_MoveAbsolute or MC_MoveRelative: Issue move command"]
    E --> F{"Profile Type"}
    F -- Trapezoidal --> G["Linear accel/cruise/decel"]
    F -- S-Curve --> H["Jerk-limited accel/cruise/decel"]
    G --> I["Move Complete / InPosition = True"]
    H --> I
```

### Key Motion Parameters

- **Velocity**: The commanded or maximum cruise speed for a move, typically specified in engineering units per unit time (mm/s, revolutions/min, etc.) rather than raw encoder counts, when the axis has been properly scaled.
- **Acceleration / Deceleration**: The rate of velocity change during the ramp phases, directly affecting move time and mechanical stress.
- **Jerk**: The rate of change of acceleration, relevant specifically to S-curve profile configuration, limiting how abruptly acceleration itself changes.
- **Position tolerance / InPosition window**: The allowable deviation from the commanded target position within which the axis is considered to have successfully completed the move.
- **Following error**: The real-time difference between commanded and actual position during a move, monitored to detect mechanical binding, insufficient torque, or drive faults.

### Error Handling in Motion Control

**Key Points**

- **Fault propagation**: A drive fault (overcurrent, overtemperature, following error exceeded) typically triggers an immediate motion stop and must be explicitly acknowledged/reset (often via a dedicated reset function block or HMI action) before further motion commands are accepted.
- **Instruction interlocking**: Motion function blocks commonly require confirmation of a prior step's completion (e.g., MC_Power's status output, or MC_Home's "Done" output) before issuing dependent subsequent commands, preventing commands from being issued to an unready axis.
- **Software/hardware limit switches**: Independent of the motion profile's target position, software-configured travel limits and physical hardware limit switches provide layered protection against over-travel, with hardware limits typically wired to remove drive power directly rather than relying solely on software logic.

### Common Pitfalls

- **Key Points**
  - Issuing a move command before confirming the axis has completed homing, resulting in motion referenced to an undefined or incorrect position.
  - Using a trapezoidal profile for a high-precision or vibration-sensitive application where an S-curve profile would reduce mechanical stress and improve settling time.
  - Failing to configure appropriate software/hardware travel limits independent of the commanded move's target position, risking over-travel if a positioning error occurs.
  - Not accounting for following error thresholds appropriate to the application's load and speed, causing nuisance faults or, conversely, masking genuine mechanical binding issues.
  - Assuming vendor-neutral PLCopen instruction names map identically across platforms without verifying the specific parameter set and behavior differences documented for the target vendor's implementation.

### Related Topics

- Robotics Integration with PLC Systems
- PID Control Loop Tuning and Diagnostics
- Digital Twins in Automation Systems
- Virtual Commissioning and PLC Simulation
- Safety Instrumented Systems and IEC 61511
- Servo Drive Selection and Sizing
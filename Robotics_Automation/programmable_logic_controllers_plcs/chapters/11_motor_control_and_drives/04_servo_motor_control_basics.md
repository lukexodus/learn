## Servo Motor Control Basics

### Overview

Servo motor control provides precise, dynamic control of position, velocity, and torque through a closed-loop feedback system combining a servo motor, a dedicated servo drive (amplifier), and a position/velocity feedback device. Servo systems are the standard choice for applications requiring high accuracy, fast dynamic response, and tight coordination between multiple axes — distinguishing them from the fixed or simply variable speed control provided by contactor-based starters or standard VFDs.

### Servo System Architecture

```mermaid
flowchart LR
    A[PLC / Motion Controller] -->|Position/Velocity Command| B[Servo Drive]
    B -->|Power: Variable Voltage/Frequency| C[Servo Motor]
    C -->|Mechanical Output| D[Load / Mechanism]
    C -->|Feedback: Encoder/Resolver| B
    B -->|Status, Actual Position/Velocity| A
```

A servo system forms a continuous closed loop: the controller issues a motion command, the drive energizes the motor accordingly, the feedback device reports actual motor position/velocity back to the drive (and often the controller), and the drive continuously adjusts output based on the difference between commanded and actual state — the **following error** or **position error**.

### Servo Motor Types

**AC brushless servo motors (permanent magnet synchronous motors, PMSM):** The dominant modern servo motor type. Permanent magnets are mounted on the rotor, and the drive electronically commutates current in the stator windings based on rotor position feedback, eliminating the brushes and commutator of older DC servo designs and their associated wear and maintenance requirements.

**DC servo motors (brushed):** Historically common, using mechanical brushes and a commutator to switch current direction in rotor windings. Largely superseded in new industrial designs by brushless AC servo motors due to brush wear, maintenance requirements, and lower achievable performance, though [Inference] brushed DC servos likely remain in service in older installed equipment and certain simple/cost-sensitive applications.

**Linear servo motors:** Produce direct linear force/motion without a rotary-to-linear mechanical conversion (ball screw, belt, rack-and-pinion), offering very high speed and precision for applications where the mechanical backlash and compliance of a conversion mechanism would limit performance, at typically higher cost and more complex thermal management.

### Feedback Devices

Servo systems require high-resolution position/velocity feedback, most commonly:

- **Incremental encoders:** Covered in the encoders topic; require a homing sequence but offer high resolution at lower cost.
- **Absolute encoders (single-turn or multi-turn):** Provide immediate position knowledge at power-up, increasingly standard on modern servo systems to eliminate homing requirements after power loss.
- **Resolvers:** Electromechanical devices producing sine/cosine analog signals proportional to shaft angle; more robust to extreme temperature and vibration than optical encoders but requiring more complex signal conditioning (a resolver-to-digital converter) to derive a usable position value.

### The Cascaded Control Loop Structure

Servo drives typically implement three nested (cascaded) PID-style control loops operating at different update rates, from innermost (fastest) to outermost (slowest):

```mermaid
flowchart TD
    A[Position Command] --> B[Position Loop]
    B -->|Velocity Command Output| C[Velocity Loop]
    C -->|Torque/Current Command Output| D[Current/Torque Loop]
    D -->|Motor Winding Current| E[Servo Motor]
    E -->|Actual Position Feedback| B
    E -->|Actual Velocity Feedback| C
    E -->|Actual Current Feedback| D
```

- **Current (torque) loop:** Innermost and fastest (typically tens of microseconds to low hundreds of microseconds update rate), regulates motor winding current to produce the commanded torque.
- **Velocity loop:** Middle loop, regulates motor speed by adjusting the torque command based on the difference between commanded and actual velocity.
- **Position loop:** Outermost and typically slowest of the three, regulates position by adjusting the velocity command based on position error.

This cascaded structure allows each loop to be tuned somewhat independently, with the current loop's fast response providing a stable foundation for the velocity loop, which in turn provides a stable foundation for the position loop.

### Key Performance Concepts

**Following error (position error):** The instantaneous difference between commanded and actual position. Some following error is inherent to any real closed-loop system responding to a changing command; excessive following error indicates either insufficient tuning, insufficient torque capability for the demanded acceleration, or a mechanical problem (binding, excessive friction, backlash).

**Settling time:** The time required for the motor to reach and remain within a specified tolerance band of the commanded final position after a move completes, relevant to how quickly a subsequent process step (e.g., a pick-and-place cycle) can begin.

**Torque-speed curve:** Describes the maximum continuous and peak (intermittent) torque a servo motor can produce across its speed range; operating within the continuous torque curve avoids thermal overload, while brief excursions into the peak torque region (typically for acceleration) are permitted for limited duration.

**Inertia ratio:** The ratio of load inertia (reflected through any gearing/mechanical transmission) to motor rotor inertia. A high inertia ratio (heavy load relative to a comparatively small servo motor) makes the system more difficult to tune for stable, well-damped response and is a key sizing consideration during system design, independent of whether the motor has sufficient torque in steady state.

$$\text{Inertia Ratio} = \frac{J_{load,reflected}}{J_{motor}}$$

[Inference] While a commonly cited rule of thumb suggests keeping inertia ratio at or below approximately 10:1 for straightforward tuning, achievable ratios depend heavily on the specific drive's tuning algorithm sophistication and the required dynamic performance, so this should be treated as a general guideline rather than a strict limit applicable to every application.

### Tuning

Servo drive tuning adjusts the proportional, integral, and derivative (and often feedforward) gains of the cascaded control loops to achieve stable, accurate, and appropriately responsive motion without instability (oscillation) or excessive following error.

- **Auto-tuning:** Most modern servo drives offer an automated tuning routine that commands a test motion sequence and calculates appropriate gain values based on measured system response, providing a reasonable starting point for many applications.
- **Manual tuning:** Fine-tuning beyond auto-tune results, or tuning for applications with unusual dynamics (e.g., resonant mechanical structures), typically requires adjusting gains iteratively while observing step response, following error, and any audible/visible oscillation.
- **Feedforward control:** Supplementing feedback-based (reactive) control with a feedforward term calculated directly from the commanded trajectory (e.g., velocity feedforward, acceleration/torque feedforward) can substantially reduce following error compared to feedback correction alone, since feedforward anticipates the required control effort rather than reacting only after an error has developed.

### PLC and Motion Controller Integration

**Standalone servo drive with PLC discrete/analog interface:** Simple point-to-point moves or velocity control via discrete inputs (e.g., move-to-preset-position triggers) or an analog velocity/torque command — adequate for simple single-axis applications without complex coordinated motion requirements.

**Motion controller / PLC with integrated motion function blocks:** Modern PLC platforms commonly provide standardized motion control function blocks (often following the **PLCopen motion control specification**, e.g., `MC_Power`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveVelocity`, `MC_Stop`) that abstract servo drive communication details behind a consistent programming interface across compliant drive/controller combinations.

**Networked motion buses:** Real-time industrial Ethernet protocols designed specifically for motion control — such as EtherCAT, SERCOS III, and Profinet IRT (Isochronous Real-Time) — provide the deterministic, low-latency, tightly synchronized communication cycle times required to coordinate multiple servo axes (e.g., for electronic gearing, camming, or coordinated multi-axis path motion) from a central motion controller.

```mermaid
flowchart LR
    A[Motion Controller/PLC] -->|EtherCAT: Cyclic Position/Velocity Commands| B[Servo Drive Axis 1]
    A -->|EtherCAT: Cyclic Position/Velocity Commands| C[Servo Drive Axis 2]
    A -->|EtherCAT: Cyclic Position/Velocity Commands| D[Servo Drive Axis N]
    B --> E[Servo Motor 1]
    C --> F[Servo Motor 2]
    D --> G[Servo Motor N]
```

### Example: PLCopen-Style Motion Function Block Sequence (Pseudocode)



```
// Pseudocode: basic axis enable and absolute move sequence
MC_Power(Axis := Axis1, Enable := TRUE);
IF MC_Power.Status THEN
    MC_Home(Axis := Axis1, Execute := HomeCommand);
    IF MC_Home.Done THEN
        MC_MoveAbsolute(Axis := Axis1, Execute := MoveCommand, 
                         Position := TargetPosition, Velocity := MoveVelocity);
    END_IF;
END_IF;
```

### Servo vs. Stepper vs. Standard VFD/Induction Motor

| Aspect | Servo Motor System | Stepper Motor System | VFD + Induction Motor |
| --- | --- | --- | --- |
| Feedback | Closed-loop (standard) | Typically open-loop (closed-loop steppers exist) | Open-loop (scalar) or closed-loop (vector with encoder) |
| Positioning accuracy | High | Moderate to high, degrades if steps are lost | Not applicable for pure speed control; positioning requires added feedback |
| Dynamic response | High (fast acceleration, high bandwidth) | Moderate | Lower, especially in scalar mode |
| Torque at zero/low speed | High, full torque available | Moderate, can stall under excessive load | Low in scalar mode without special starting technique |
| Relative cost | Higher | Lower | Lowest for comparable power rating |
| Typical application | Robotics, precision positioning, coordinated multi-axis motion | Simple, cost-sensitive indexing where occasional step loss is tolerable | General-purpose variable-speed pumps, fans, conveyors |

### Common Application Areas

- Robotic arm joint actuation
- CNC machine axis control
- Pick-and-place and packaging equipment requiring precise, repeatable positioning
- Coordinated multi-axis motion (electronic camming/gearing) replacing mechanical line shafts
- Web tension control and registration in printing/converting equipment

**Related Topics:**

- Incremental and Absolute Encoders
- Variable Frequency Drive Fundamentals
- PLCopen Motion Control Function Blocks
- EtherCAT and Real-Time Industrial Ethernet for Motion
- PID Control Theory and Tuning Methods
- Electronic Gearing and Camming Applications
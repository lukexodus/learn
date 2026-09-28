## Integrating Industrial Robots with PLCs


### Overview

Integrating industrial robots with PLCs establishes the communication and control relationship between a PLC-based automation cell and one or more robot controllers, coordinating robot motion with surrounding process equipment (conveyors, sensors, other actuators). Unlike the PLC-internal coordinated motion covered in multi-axis motion control, this integration typically involves two independent control systems — the PLC and the robot's own dedicated controller — communicating over a shared network or I/O interface rather than one system computing the other's kinematics directly.

### Division of Responsibility Between PLC and Robot Controller

**Key Points**

- **Robot controller responsibility**: Executes the robot's own kinematic computation (forward/inverse kinematics), path planning between taught or programmed points, joint-level servo control, and robot-specific safety functions (e.g., joint limit monitoring, singularity avoidance).
- **PLC responsibility**: Supervises the overall cell sequence — coordinating the robot with conveyors, part-presence sensors, grippers/end-effectors (where not directly controlled by the robot itself), safety interlocks, and other cell equipment — and typically issues high-level commands to the robot (program/routine selection, start, target index) rather than low-level joint commands.
- **Shared responsibility boundary**: The specific division varies by architecture — some integrations have the PLC issue only simple discrete start/stop signals to a robot running a self-contained program, while more tightly integrated architectures exchange richer data (target coordinates, part identification data, real-time status) over a structured communication interface.

### Common Integration Architectures

#### 1. Discrete I/O Handshaking

- The simplest integration method: the PLC and robot controller exchange a defined set of discrete digital signals (part-ready, cycle-start, robot-busy, cycle-complete, fault) via hardwired I/O or a remote I/O block.
- Low implementation complexity and high reliability due to simplicity, but limited to simple sequencing without rich data exchange (e.g., cannot easily pass a specific target coordinate or part-specific offset without additional signal encoding schemes).

#### 2. Fieldbus/Industrial Ethernet Communication

- The PLC and robot controller communicate over a shared industrial network (EtherNet/IP, Profinet, EtherCAT, or a robot-vendor-specific protocol), exchanging structured data (status words, target positions, recipe/part data) beyond simple discrete signals.
- Common implementation pattern: the robot controller acts as an adapter/slave device on the PLC's fieldbus, with the PLC's scanner/master polling and writing to defined data areas (analogous to standard I/O module data exchange) mapped to robot-specific status and command registers.

#### 3. PLC-Integrated Robot Control (Kinematic Transformation)

- As referenced in coordinated multi-axis motion control, some PLC/motion platforms provide built-in kinematic transformation function blocks supporting common robot kinematic structures (SCARA, Delta, articulated arm), allowing the PLC itself to directly control the robot's servo axes without a separate dedicated robot controller.
- This architecture blurs the PLC/robot-controller boundary entirely, appropriate for simpler robot mechanisms (particularly Delta and SCARA robots in pick-and-place applications) where a full dedicated robot controller's advanced path-planning and programming environment may be unnecessary overhead.
- [Unverified] Which specific robot kinematic structures, maximum axis counts, and performance characteristics are supported by a given PLC platform's integrated kinematics feature varies significantly by vendor and product generation; verify against current vendor documentation for the specific application's requirements.

### Integration Architecture Comparison Diagram

```mermaid
flowchart TD
    subgraph DiscreteIO["Discrete I/O Handshaking"]
        PLC1["PLC"] <-->|"Hardwired/Remote I/O signals"| RC1["Robot Controller"]
    end
    subgraph Fieldbus["Fieldbus Communication"]
        PLC2["PLC - Scanner/Master"] <-->|"EtherNet/IP, Profinet, structured data"| RC2["Robot Controller - Adapter/Slave"]
    end
    subgraph Integrated["PLC-Integrated Kinematics"]
        PLC3["PLC with Kinematic Transformation"] -->|"Direct servo axis control"| AXES["Robot Servo Axes"]
    end
```

### Data Typically Exchanged Between PLC and Robot Controller

| Data Category | Direction | Example |
| --- | --- | --- |
| Cycle control signals | PLC to robot | Start cycle, program/routine select, reset fault |
| Status feedback | Robot to PLC | Cycle complete, robot busy, fault active, at-home position |
| Part/recipe data | PLC to robot | Part type identifier, target position offset, quality parameters |
| Position/vision data | PLC to robot (or vision system to both) | Part location detected by a vision system, passed to the robot for pick offset adjustment |
| Safety status | Bidirectional | Safety zone status, e-stop state, safety-rated speed/separation monitoring status |

### Robot Programming and PLC Interaction Models

**Key Points**

- **Fixed program selection**: The robot runs one of several pre-taught programs, selected by the PLC via a coded set of discrete signals or a fieldbus register value, suited to applications with a limited, well-defined set of part variants.
- **Parametric/offset-based programming**: The robot executes a single flexible program whose target positions are adjusted at runtime based on data passed from the PLC (e.g., conveyor tracking position, vision-detected part offset), suited to applications with variable part placement or conveyor tracking requirements.
- **Conveyor tracking**: The robot's controller synchronizes its motion to a moving conveyor's real-time position (often fed via an encoder signal shared with or independently read by the robot controller), allowing pick/place operations without stopping the conveyor — a specialized coordinated-motion capability generally handled within the robot controller rather than the PLC.

### Safety Integration Considerations

**Key Points**

- **Independent safety-rated e-stop circuits**: Robot cell safety (perimeter guarding, light curtains, safety mats, e-stop circuits) is typically implemented through a safety PLC or dedicated safety relay system independent of, but interlocked with, both the standard PLC and the robot controller — consistent with functional safety practice under IEC 61511/ISO 13849 principles.
- **Safety-rated speed and separation monitoring**: Collaborative robot applications may use safety-rated monitored stop or speed/separation monitoring functions (where the robot and/or an external safety system reduces robot speed or stops motion based on human proximity), requiring careful safety system design distinct from standard cycle-control logic.
- **Robot-specific safety zones**: Many robot controllers support software-configurable safety zones (restricting the robot's reachable workspace or triggering safe stops when a zone boundary is approached), which must be coordinated with the cell's overall safety architecture rather than treated as a substitute for physical guarding where physical guarding is otherwise required.
- **Dual-channel safety signal wiring**: Safety-critical interlock signals between the PLC/safety system and the robot controller (e-stop, safety gate status) are typically wired using dual-channel, cross-monitored circuits per applicable safety standard requirements rather than single-channel standard I/O.

### Example: Discrete I/O Handshake Sequence (Conceptual)

```mermaid
sequenceDiagram
    participant PLC
    participant Robot as Robot Controller

    PLC->>Robot: Part_Ready = TRUE
    Robot->>PLC: Robot_Ready = TRUE
    PLC->>Robot: Cycle_Start = TRUE (pulse)
    Robot->>PLC: Robot_Busy = TRUE
    Note over Robot: Robot executes pick-and-place program
    Robot->>PLC: Cycle_Complete = TRUE
    Robot->>PLC: Robot_Busy = FALSE
    PLC->>Robot: Part_Ready = FALSE (reset for next cycle)
```

Note: rendered here as a plaintext-fenced sequence description per this workflow's diagram formatting rules; the underlying notation follows standard sequence-diagram syntax.

### Fieldbus Integration Example (Conceptual, EtherNet/IP)

```plaintext
1. Configure the robot controller as an EtherNet/IP adapter (slave) device in the PLC's 
   I/O configuration, using the robot vendor's supplied EDS file to define the input/output 
   data structure.
2. Map robot status words (busy, fault, cycle-complete, current program number) into the 
   PLC's input data table.
3. Map PLC command words (cycle-start, program-select, fault-reset, target-offset X/Y/Z) 
   into the robot's expected output data table.
4. Implement PLC-side logic to sequence cycle-start commands only when robot status 
   indicates Ready = TRUE and Fault = FALSE.
5. Implement fault-handling logic to detect robot fault status and trigger an appropriate 
   PLC-side alarm/response rather than continuing to issue cycle commands to a faulted robot.
```

### Common Pitfalls

- **Key Points**
  - Issuing a cycle-start command to the robot without first confirming its ready/not-busy/not-faulted status, potentially corrupting the robot's current motion sequence or causing an unexpected fault.
  - Relying on discrete I/O handshaking for applications that genuinely require richer data exchange (part-specific offsets, recipe data), leading to convoluted signal-encoding workarounds instead of adopting a fieldbus-based integration.
  - Treating the robot controller's own safety zone configuration as a substitute for required physical guarding, rather than as a complementary layer within the overall cell safety architecture.
  - Wiring safety-critical interlock signals between PLC and robot controller as standard single-channel I/O rather than the dual-channel, cross-monitored circuits required for safety-rated functions.
  - Assuming a PLC-integrated kinematics feature can substitute for a dedicated robot controller in applications requiring complex path planning, multiple coordinate frame transformations, or advanced robot-specific programming capability beyond the PLC platform's supported scope.

### Related Topics

- Coordinated Multi-Axis Motion Control
- Motion Control Instructions and Profiles
- Safety Instrumented Systems and IEC 61511
- Virtual Commissioning and PLC Simulation
- Digital Twins in Automation Systems
- Access Control and Authentication for PLCs
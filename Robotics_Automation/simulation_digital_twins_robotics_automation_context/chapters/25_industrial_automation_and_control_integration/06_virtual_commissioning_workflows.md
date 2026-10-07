## Virtual Commissioning Workflows


### Definition and Scope

Virtual commissioning (VC) is the practice of validating and debugging the control logic, mechanical behavior, and process sequencing of an automated system using a simulated (virtual) model of the plant before the physical equipment is built, installed, or powered on. The controller — typically a Programmable Logic Controller (PLC), Distributed Control System (DCS), or robot controller — runs its actual or near-actual control program against a simulated plant model rather than physical hardware.

The core objective is to shift error discovery left in the project timeline: logic errors, race conditions, safety interlock gaps, and cycle-time bottlenecks are found and corrected in simulation, where iteration is cheap, rather than during on-site commissioning, where iteration is expensive and often blocks other trades.

### Position in the Automation Project Lifecycle

Virtual commissioning sits between mechanical/electrical design and physical commissioning:

1. Concept and mechanical design (CAD layout, kinematics)
2. Control system design (I/O lists, logic specification)
3. **Virtual commissioning** (this stage)
4. Physical installation
5. Physical commissioning (on-site startup)
6. Production ramp-up

By validating logic in stage 3, the on-site window in stage 5 is reduced to hardware-specific issues (sensor alignment, wiring faults, mechanical tolerances) rather than logic debugging.

### Core Architectural Patterns

There are three principal architectures for connecting a control system to a simulation, distinguished by which parts are real versus simulated.

#### Software-in-the-Loop (SIL)

The controller itself is emulated in software (e.g., a soft-PLC or a simulated CPU running the same compiled logic), and the plant is also simulated. No physical controller hardware is involved.

- **Key Points**
  - Fastest to set up; no physical I/O wiring required
  - Useful very early in the project, often before final I/O lists are frozen
  - Timing behavior may diverge from the real PLC scan cycle since the emulator runs on a general-purpose OS/CPU rather than deterministic real-time hardware [Inference]

#### Hardware-in-the-Loop (HIL)

The physical controller hardware (real PLC, real robot controller) runs the actual control program, but its I/O is connected not to real sensors and actuators but to a simulation that emulates their electrical and behavioral signatures in real time.

- **Key Points**
  - Preserves the real controller's scan cycle, interrupt handling, and I/O timing characteristics
  - Requires an I/O interface layer (real or simulated fieldbus, e.g., PROFINET, EtherCAT, or hardwired I/O simulation racks) between controller and simulation host
  - Considered the closest fidelity to physical commissioning for control-timing-sensitive behavior

#### Emulation via Digital Twin Connection

A hybrid form where a high-fidelity 3D digital twin (built in tools such as Siemens Process Simulate, NX Mechatronics Concept Designer, Emulate3D, or Visual Components) is connected to either an emulated or physical controller through a standard industrial protocol (OPC UA, PROFINET, EtherNet/IP).

```mermaid
flowchart LR
    subgraph Controller Side
        A[Real or Emulated PLC/Robot Controller]
        B[Control Logic Program]
    end
    subgraph Simulation Side
        C[3D Mechanical / Kinematic Model]
        D[Sensor and Actuator Behavior Model]
        E[Physics Engine]
    end
    A -->|Digital Outputs / Motion Commands| F[Communication Interface: OPC UA, PROFINET, EtherCAT]
    F --> D
    D --> E
    E --> C
    C -->|Sensor States, Position Feedback| F
    F -->|Digital Inputs / Encoder Feedback| A
    B --- A
```

### Signal Mapping and I/O Tagging

A prerequisite for any VC workflow is a validated I/O mapping table that binds simulation model signals to controller tags. This table typically includes:

| Field | Description |
| --- | --- |
| Signal Name | Human-readable identifier (e.g., `Conveyor1_MotorRun`) |
| Controller Tag | PLC/DCS address or symbolic tag |
| Simulation Object | The 3D model component or kinematic joint it drives |
| Data Type | BOOL, INT, REAL, etc. |
| Direction | Input to controller / Output from controller |
| Update Rate | Cycle time or event-driven |

Mismatches or omissions in this table are among the most common sources of VC project delay, since simulation behavior silently diverges from intended control logic when a signal is mis-mapped. [Inference]

### Fidelity Levels of the Plant Model

Virtual commissioning models are commonly built at different fidelity tiers depending on project phase and goal:

- **Kinematic-only models**: geometry and joint motion, no physics (collision detection only). Sufficient for reachability and cycle-time studies.
- **Kinetostatic/dynamic models**: incorporate mass, inertia, and force interactions — needed for validating gripper forces, conveyor jams, or part-drop scenarios.
- **Sensor-accurate models**: simulate photoeye beam-breaks, proximity switch trigger distances, and vision-system fields of view with geometric accuracy sufficient to validate PLC logic timing against sensor state changes.
- **Behavioral/process models**: simulate material flow, batching, and recipe-driven sequencing for process industries (distinct from discrete manufacturing cell models).

Higher fidelity increases confidence in the validation but also increases model-build effort and simulation runtime; project teams typically select the minimum fidelity sufficient to validate the specific control behaviors of concern for that phase. [Inference]

### Workflow Stages

#### 1. Requirements and Scope Definition

Define which subsystems and control sequences will be validated (e.g., full cell cycle, safety interlocks, fault-recovery sequences) and to what fidelity.

#### 2. Model Construction

Build or import the 3D mechanical model (often from existing CAD via STEP/JT import), define kinematic joints, and attach behavior scripts or physics properties.

#### 3. Controller Integration

Connect the control program — either the actual compiled PLC project or an emulated equivalent — to the simulation via the chosen architecture (SIL/HIL) and the signal mapping table.

#### 4. Logic Validation Passes

Run the control sequence against the simulated plant, exercising:

- Normal-cycle operation
- Fault injection (sensor failure, actuator stall, e-stop activation)
- Edge cases (part jams, double-part detection, empty-buffer conditions)
- Safety interlock verification (light curtains, guard-door interlocks, safety-rated I/O)

#### 5. Timing and Cycle-Time Analysis

Measure simulated cycle time against the target takt time; identify bottleneck stations.

#### 6. Defect Logging and Iteration

Log discrepancies between expected and observed behavior; correct control logic or model behavior; re-run.

#### 7. Sign-off and Handoff to Physical Commissioning

Once validation criteria are met, the validated control program (unchanged in the case of HIL) is deployed to the physical controller for on-site commissioning, ideally requiring only I/O verification and minor tuning.

```mermaid
flowchart TD
    A[Requirements and Scope Definition] --> B[Model Construction]
    B --> C[Controller Integration]
    C --> D[Logic Validation Passes]
    D --> E[Timing and Cycle-Time Analysis]
    E --> F{Defects Found?}
    F -->|Yes| G[Defect Logging and Correction]
    G --> D
    F -->|No| H[Sign-off]
    H --> I[Deploy to Physical Controller]
    I --> J[Physical Commissioning]
```

### Communication Protocols Commonly Used

- **OPC UA**: platform-independent, widely used for simulation-to-controller data exchange due to its structured address space and vendor neutrality
- **PROFINET / EtherCAT / EtherNet/IP**: used in HIL setups where the simulation host emulates a fieldbus device or the physical network is bridged into the simulation environment
- **Shared-memory or socket-based custom interfaces**: used in SIL setups where both controller emulator and simulation run on the same or networked general-purpose computers

### Example: Conveyor-Diverter Cell (SIL Illustration)

A simplified illustrative case: a conveyor line with a pneumatic diverter that routes parts to one of two downstream lanes based on a vision-system classification signal.

**Example**

Simulation signals:

- `PhotoEye1_Detect` (BOOL, input to controller): true when a part crosses the eye
- `VisionClass_Result` (INT, input to controller): 0 = lane A, 1 = lane B
- `DiverterSolenoid_Cmd` (BOOL, output from controller): commands diverter actuation

Control logic pseudocode:



```
IF PhotoEye1_Detect = TRUE THEN
    IF VisionClass_Result = 1 THEN
        DiverterSolenoid_Cmd := TRUE
    ELSE
        DiverterSolenoid_Cmd := FALSE
    END_IF
END_IF
```

In the simulation model, `PhotoEye1_Detect` is driven by a virtual beam-break sensor tied to part geometry passing a defined 3D plane, and `DiverterSolenoid_Cmd` drives a kinematic joint animating the diverter's physical position. Running this against the simulated conveyor allows verification that diverter timing correctly matches part transit time before the part reaches the diverter — a timing relationship that is difficult to validate on paper but straightforward to observe in simulation.

### Common Pitfalls

- **Signal mapping drift**: engineering changes to the physical I/O list after the simulation model is built, without corresponding updates to the mapping table
- **Over-idealized sensor models**: simulated sensors that trigger with perfect geometric precision, masking real-world issues like sensor misalignment tolerance or false-triggering from reflective surfaces
- **Timing mismatch in SIL**: soft-PLC emulators that do not reproduce the deterministic scan-cycle jitter of real hardware, potentially masking race conditions that would appear physically [Inference]
- **Scope creep in model fidelity**: building excessively detailed physics models for control logic validation, which increases build cost without adding validation value for logic-focused test goals

### Related Topics

- Hardware-in-the-loop (HIL) test bench architecture
- OPC UA information modeling for plant integration
- Digital twin synchronization and drift correction
- PLC/DCS emulator platforms (soft-PLC environments)
- Robot offline programming and reachability studies
- Safety-rated I/O simulation and functional safety validation (IEC 61508 / ISO 13849 context)
- Discrete-event simulation for cycle-time and throughput analysis
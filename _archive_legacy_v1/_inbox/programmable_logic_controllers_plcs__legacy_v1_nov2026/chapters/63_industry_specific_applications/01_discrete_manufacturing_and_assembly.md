## Discrete Manufacturing and Assembly


Discrete manufacturing produces distinct, countable items (engine blocks, circuit boards, appliances, vehicles, packaged goods) that can be individually identified, tracked, and often disassembled back into components. Assembly is the sequence of operations that joins parts and subassemblies into a finished product. PLCs are the standard real-time controllers for these operations: they sequence machine motions, interlock safety devices, coordinate material flow, read sensors and vision results, command drives and robots, and exchange data with higher-level systems (HMI, SCADA, MES, ERP). This reference covers the architecture, control strategies, programming patterns, safety, data integration, and lifecycle practices specific to discrete manufacturing and assembly.

**Key Points**

- Discrete control is dominated by **event-driven, sequential, and timing-critical logic** (position sensors, part presence, cycle completion), unlike continuous processes dominated by analog loops.
- The core performance measures are **cycle time, throughput, changeover time, first-pass yield, and OEE** (Overall Equipment Effectiveness).
- Machines are usually structured as a **hierarchy of equipment modules** (cell, station, device), each with a defined **state model** (for example, one aligned with the ISA-88 / PackML concept of states and modes).
- **Motion control** (servo axes, drives, robots) and **machine vision** are tightly integrated into the PLC program, often over deterministic industrial Ethernet.
- **Machine safety** (guarding, E-stops, light curtains, safe motion) is implemented with certified safety devices and logic, and it is separate from the standard control logic.
- **Traceability and quality data** (serial numbers, torque results, test results) are core requirements, particularly in automotive, aerospace, medical device, and electronics sectors.
- Specific standards, editions, and regulatory obligations vary by region, industry, and machine type. Confirm the applicable ones for the project.

### Terminology and Refreshers

| Term | Meaning |
| --- | --- |
| Station | A physical location in a line where one or more operations are performed on a part |
| Cell | A group of machines or stations working together on a part family |
| Takt time | The pace of production required to meet customer demand, $T_{takt} = T_{available} / D$ |
| Cycle time | The actual time one station takes to complete its operation on one part |
| Dwell | A period during which a part is held stationary in a station |
| Indexing | Stepwise advancement of parts between stations, commonly on rotary or linear transfer systems |
| Pallet / carrier | A fixture that holds a part and travels through the line, often with an RFID tag |
| Poka-yoke | Mistake-proofing devices or logic that prevent incorrect assembly |
| Changeover | The process of switching a line from one product variant to another |
| OEE | Availability × Performance × Quality |
| PackML | A state model and tag standard (ISA-TR88.00.02) for machine states and modes, developed originally for packaging machinery and used more widely |
| MES | Manufacturing Execution System: the software layer managing work orders, tracking, and genealogy |
| Genealogy | The recorded history linking a finished product to its components, process data, and operator or machine |
| Safety integrity (PL / SIL) | Quantified reliability categories for safety functions, expressed as Performance Level (ISO 13849-1) or Safety Integrity Level (IEC 62061 / IEC 61508) |

### Characteristics of Discrete Manufacturing

| Aspect | Discrete manufacturing | Continuous process (for contrast) |
| --- | --- | --- |
| Product | Countable units | Bulk material |
| Dominant signals | Digital I/O, positions, counts | Analog flows, temperatures, pressures |
| Control style | Sequencing, interlocking, motion | Regulatory PID control |
| Timing | Millisecond-level events common | Seconds to minutes |
| Changeover | Frequent, variant-driven | Less frequent, recipe-driven |
| Quality | Per-unit inspection and test | Sample-based or analyzer-based |
| Traceability | Serial and lot genealogy | Batch or lot records |
| Typical performance metric | OEE, takt, yield | Yield, quality variance, throughput |

### Typical Applications

| Sector | Representative operations |
| --- | --- |
| Automotive | Body welding, powertrain assembly, painting handling, final assembly, torque tightening, leak and end-of-line test |
| Electronics | SMT pick-and-place, soldering, conformal coating, functional test, labeling |
| Appliances | Press operations, subassembly, foaming, final assembly, run test |
| Medical devices | Cleanroom assembly, dispensing, inspection, serialization, validation-controlled processes |
| Aerospace | Fastening, drilling, sealing, inspection with strict documentation |
| Consumer goods and packaging | Filling, capping, labeling, case packing, palletizing |
| Machine building | Custom special-purpose machines and test rigs |
| Metalworking | CNC tending, stamping, machining cells, deburring, washing |

### Manufacturing Layouts and Their Control Implications

```mermaid
flowchart LR
    A["Raw parts and components"] --> B["Feeding and orientation"]
    B --> C["Station 1: Position and clamp"]
    C --> D["Station 2: Join (press, weld, screw, glue)"]
    D --> E["Station 3: Inspect (vision, gauging)"]
    E --> F{"Pass?"}
    F -- "Yes" --> G["Station 4: Mark and label"]
    F -- "No" --> H["Reject and rework path"]
    G --> I["End-of-line test"]
    I --> J["Pack and palletize"]
    H --> K["Rework station"]
    K --> E
```

| Layout | Description | Control considerations |
| --- | --- | --- |
| Inline (synchronous) transfer | All stations advance together on a common index | A single master sequence, simple interlocks, line speed limited by slowest station |
| Asynchronous (pallet) conveyor | Pallets move independently between stations | Per-pallet tracking, buffer management, diverter and stopper control |
| Rotary indexing table | Stations arranged around a rotating table | Index drive control, position verification, station-ready handshakes |
| Robotic cell | One or more robots tend or perform operations | Robot-PLC handshake, safety zone interlocks, program selection |
| Flexible manufacturing system (FMS) | Multiple machines linked by automated material handling | Scheduling interface to MES, tool and program management |
| Manual and collaborative assembly | Operators assisted by guided tools and error-proofing | Pick-to-light, torque tool integration, operator interface, safety for people near the machine |
| Continuous-motion assembly | Products move continuously while operations are performed | Position-synchronized motion (electronic cam, gearing), accurate encoder tracking |

### Control Architecture

#### Hierarchical Structure

| Level | Typical systems | Function |
| --- | --- | --- |
| Enterprise (Level 4) | ERP | Orders, inventory, planning |
| Operations (Level 3) | MES, quality, historian | Work order execution, genealogy, dispatching |
| Supervisory (Level 2) | SCADA, line HMI | Line status, alarms, recipe management |
| Control (Level 1) | PLCs, motion controllers, robot controllers | Real-time sequencing and motion |
| Field (Level 0) | Sensors, actuators, drives, vision cameras, RFID | Sensing and actuation |

This level model is derived from the ISA-95 / Purdue reference model. Actual architectures vary.

```mermaid
flowchart TD
    ERP["ERP: orders and inventory"] --> MES["MES: work orders, genealogy, quality"]
    MES --> SCADA["Line SCADA / HMI"]
    SCADA --> LC["Line controller PLC"]
    LC --> S1["Station PLC 1"]
    LC --> S2["Station PLC 2"]
    LC --> RB["Robot controller"]
    LC --> VS["Vision system"]
    S1 --> IO1["Remote I/O: sensors, valves"]
    S2 --> DR["Drives and servo axes"]
    S2 --> SAF["Safety controller"]
    LC --> RF["RFID readers"]
```

#### Network and Communication

| Need | Typical technologies | Notes |
| --- | --- | --- |
| Controller-to-controller and I/O | Industrial Ethernet protocols (for example PROFINET, EtherNet/IP, EtherCAT, Modbus TCP) | Deterministic cyclic exchange, device diagnostics |
| Motion synchronization | Real-time Ethernet with synchronized clocks | Required for coordinated multi-axis motion |
| Device-level I/O | IO-Link for smart sensors and actuators | Parameter storage and diagnostics down to the sensor |
| Safety communication | Safety protocols over standard networks (for example PROFIsafe, CIP Safety, FSoE) | Black-channel safety, separate certification |
| Vision and RFID | Ethernet, serial, or fieldbus | Result handshake with the PLC |
| MES / database | OPC UA, SQL, MQTT, or vendor-specific connectors | Data exchange outside the real-time domain |

The specific protocols, certified devices, and performance depend on the vendor ecosystem. Verify the capabilities with the platform documentation.

### Machine State Model (PackML-Style)

A consistent state model gives each machine the same behavior and tags, which simplifies HMIs, OEE calculation, and integration.

| State type | Examples |
| --- | --- |
| Wait states | Idle, Stopped, Held, Suspended, Complete |
| Acting states | Starting, Execute, Holding, Unholding, Suspending, Unsuspending, Completing, Resetting, Stopping, Aborting, Clearing |
| Dual states | Aborted |

Typical machine modes include **Production, Maintenance, and Manual**, and the available commands (Start, Stop, Hold, Reset, Abort) depend on the current state.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting: Reset
    Resetting --> Idle: Reset complete
    Idle --> Starting: Start
    Starting --> Execute: Start complete
    Execute --> Completing: Production complete
    Completing --> Complete: Complete done
    Complete --> Resetting: Reset
    Execute --> Holding: Hold
    Holding --> Held: Hold done
    Held --> Unholding: Unhold
    Unholding --> Execute: Unhold done
    Execute --> Stopping: Stop
    Stopping --> Stopped: Stop done
    Execute --> Aborting: Abort or fault
    Aborting --> Aborted: Abort done
    Aborted --> Clearing: Clear
    Clearing --> Stopped: Clear done
```

The above is a simplified view of the PackML-style model. Exact transitions and naming should follow the adopted standard or project template.

### PLC Programming Patterns for Discrete Machines

#### Language Selection

| Language (IEC 61131-3) | Typical use in discrete manufacturing |
| --- | --- |
| Ladder Diagram (LD) | Interlocks, simple sequencing, maintenance-friendly logic |
| Function Block Diagram (FBD) | Signal processing, reusable function blocks |
| Structured Text (ST) | Algorithms, data handling, state machines, communications |
| Sequential Function Chart (SFC) | Step-based sequences, easily visualized |
| Instruction List (IL) | Deprecated in the third edition of the standard, rarely used for new work |

Many projects combine languages, using ST or SFC for the sequence, FBD or LD for device logic, and LD for diagnostics and interlocks. Language availability varies by platform.

#### Common Software Structure

| Layer | Contents |
| --- | --- |
| Machine/line coordination | State model, mode manager, line start and stop, alarms summary |
| Station/unit sequencing | Per-station step sequences and handshakes |
| Equipment modules | Cylinders, conveyors, motors, servo axes, grippers (reusable function blocks) |
| Device I/O layer | Mapping of raw I/O to tags, scaling, diagnostics |
| Communication layer | MES, vision, RFID, robot, and HMI interfaces |
| Safety program | Separate, protected, and certified safety logic |

Structure the project so that each equipment module is a **reusable, tested function block** with a consistent interface (commands, status, faults, configuration parameters). This reduces engineering time and defects, particularly in machine families.

#### Example: Pneumatic Cylinder Function Block

A double-acting cylinder with two end-position sensors is the most common discrete actuator. The function block below includes movement timeout detection, a sensor consistency check, and a fault latch. Syntax follows IEC 61131-3 Structured Text, and details vary by platform.

```iecst
FUNCTION_BLOCK FB_Cylinder
VAR_INPUT
    CmdExtend   : BOOL;     (* request extend *)
    CmdRetract  : BOOL;     (* request retract *)
    SensExt     : BOOL;     (* extended position sensor *)
    SensRet     : BOOL;     (* retracted position sensor *)
    Enable      : BOOL;     (* permissive from sequence and safety *)
    Reset       : BOOL;     (* fault reset *)
    MoveTimeout : TIME := T#2s;
END_VAR
VAR_OUTPUT
    ValveExt    : BOOL;     (* solenoid to extend *)
    ValveRet    : BOOL;     (* solenoid to retract *)
    IsExtended  : BOOL;
    IsRetracted : BOOL;
    Fault       : BOOL;
    FaultCode   : INT;      (* 0=none, 1=timeout, 2=both sensors active *)
END_VAR
VAR
    tmrExt  : TON;
    tmrRet  : TON;
    rReset  : R_TRIG;
END_VAR

rReset(CLK := Reset);

(* Sensor plausibility: both end sensors active is invalid *)
IF SensExt AND SensRet THEN
    Fault := TRUE;
    FaultCode := 2;
END_IF;

(* Move timeouts *)
tmrExt(IN := ValveExt AND NOT SensExt, PT := MoveTimeout);
tmrRet(IN := ValveRet AND NOT SensRet, PT := MoveTimeout);
IF tmrExt.Q OR tmrRet.Q THEN
    Fault := TRUE;
    FaultCode := 1;
END_IF;

(* Fault reset on rising edge, only if the cause is gone *)
IF rReset.Q AND NOT (SensExt AND SensRet) THEN
    Fault := FALSE;
    FaultCode := 0;
END_IF;

(* Valve control: retract takes priority; both off on fault or no enable *)
IF Enable AND NOT Fault THEN
    ValveRet := CmdRetract;
    ValveExt := CmdExtend AND NOT CmdRetract;
ELSE
    ValveExt := FALSE;
    ValveRet := FALSE;
END_IF;

IsExtended  := SensExt AND NOT SensRet;
IsRetracted := SensRet AND NOT SensExt;
END_FUNCTION_BLOCK
```

The behavior on a fault (valves de-energized) depends on the valve type (single or double solenoid, spring return, or center position) and the safe state required by the risk assessment. Confirm the intended failure state with the mechanical design.

#### Example: Station Sequence as a State Machine

A press-fit station: part arrives, clamp, press down, verify force and displacement, release, signal complete.

```iecst
TYPE E_PressStep :
(
    S_IDLE := 0,
    S_WAIT_PART := 10,
    S_CLAMP := 20,
    S_PRESS := 30,
    S_VERIFY := 40,
    S_RELEASE := 50,
    S_DONE := 60,
    S_FAULT := 99
);
END_TYPE

FUNCTION_BLOCK FB_PressStation
VAR_INPUT
    AutoRun      : BOOL;
    PartPresent  : BOOL;
    ClampClosed  : BOOL;
    ClampOpen    : BOOL;
    PressAtDepth : BOOL;
    PressHome    : BOOL;
    Force_N      : REAL;
    ForceMin_N   : REAL := 800.0;
    ForceMax_N   : REAL := 1200.0;
    ResetFault   : BOOL;
END_VAR
VAR_OUTPUT
    CmdClamp     : BOOL;
    CmdPressDown : BOOL;
    ResultOK     : BOOL;
    ResultNOK    : BOOL;
    StationDone  : BOOL;
    Step         : E_PressStep := S_IDLE;
END_VAR
VAR
    tmrStep : TON;
    StepTimeout : TIME := T#5s;
END_VAR

tmrStep(IN := (Step <> S_IDLE AND Step <> S_DONE AND Step <> S_FAULT), PT := StepTimeout);
IF tmrStep.Q THEN
    Step := S_FAULT;
END_IF;

CASE Step OF
    S_IDLE:
        CmdClamp := FALSE; CmdPressDown := FALSE;
        StationDone := FALSE; ResultOK := FALSE; ResultNOK := FALSE;
        IF AutoRun THEN Step := S_WAIT_PART; END_IF;

    S_WAIT_PART:
        IF PartPresent THEN Step := S_CLAMP; END_IF;

    S_CLAMP:
        CmdClamp := TRUE;
        IF ClampClosed THEN Step := S_PRESS; END_IF;

    S_PRESS:
        CmdPressDown := TRUE;
        IF PressAtDepth THEN Step := S_VERIFY; END_IF;

    S_VERIFY:
        (* Force evaluated at end of stroke; real systems often evaluate a force-displacement curve *)
        ResultOK  := (Force_N >= ForceMin_N) AND (Force_N <= ForceMax_N);
        ResultNOK := NOT ResultOK;
        CmdPressDown := FALSE;
        Step := S_RELEASE;

    S_RELEASE:
        IF PressHome THEN
            CmdClamp := FALSE;
            IF ClampOpen THEN Step := S_DONE; END_IF;
        END_IF;

    S_DONE:
        StationDone := TRUE;
        IF NOT PartPresent THEN Step := S_IDLE; END_IF;

    S_FAULT:
        CmdPressDown := FALSE;
        CmdClamp := FALSE;
        IF ResetFault THEN Step := S_IDLE; END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

The example uses a step timeout as a generic supervision mechanism. Real projects assign step-specific timeouts, record the fault cause, and manage the part status (OK, NOK, rework) with the pallet or part data record.

### Part and Pallet Tracking

Tracking links each part to its data record as it moves between stations.

| Method | Description | Trade-offs |
| --- | --- | --- |
| Shift register / queue | PLC moves a record through an array at each index | Simple, but fragile after a jam or manual removal |
| RFID-based | Tag on the pallet read at each station | Robust identification, requires hardware and read verification |
| Barcode / DataMatrix | Code on the part scanned by a reader or camera | Part-level traceability, readability depends on marking quality |
| Position-based tracking | Encoder tracking along a continuous conveyor | Needed for in-motion processing |
| MES-managed | MES holds the state and instructs the PLC | Depends on network and MES availability |

**Typical part record fields:** serial number, product variant, recipe ID, station results, process values (torque, force, leak rate), timestamps, operator ID, and pass/fail/rework flags.

Design for **recovery**: on a power loss, a jam, or an operator removal, the tracking data must be re-synchronized with the physical parts (for example, by re-reading RFID tags or requiring a controlled clear of the line). Retentive data must be configured appropriately, and its behavior after power loss and program download should be tested.

### Motion Control and Robotics

#### Servo and Drive Control

| Motion type | Application examples |
| --- | --- |
| Point-to-point positioning | Pick-and-place, indexing, linear actuators |
| Velocity control | Conveyors, feed rollers |
| Electronic gearing | Following a master axis (for example, a rotary knife or labeler) |
| Electronic camming | Non-linear coordinated motion (flying shears, cartoning) |
| Interpolated multi-axis motion | Gantries, pick and place with coordinated paths |
| Torque control | Screwdriving, press-fit, tension control |

Motion function blocks are often based on the PLCopen Motion Control specification, which defines standard blocks such as power, home, move absolute, move relative, move velocity, gear in, and cam in. Block names and capabilities depend on the platform.

**Example: Position resolution**

For a servo axis driving a ball screw with lead $p$ and an encoder with $N$ counts per motor revolution, and a gear ratio $G$ (motor revolutions per screw revolution), the position resolution at the load is:

$$\Delta x = \frac{p}{N \cdot G}$$

With $p = 10\ \text{mm}$, $N = 4{,}194{,}304$ counts per revolution ($2^{22}$), and $G = 1$:

$$\Delta x = \frac{10}{4{,}194{,}304} \approx 2.4 \times 10^{-6}\ \text{mm}$$

Mechanical backlash, compliance, and sensor accuracy limit achievable accuracy far more than encoder resolution does.

**Example: Required motor speed**

To move a load at linear speed $v = 600\ \text{mm/s}$ with a 10 mm lead:

$$n = \frac{v}{p} \cdot 60 = \frac{600}{10} \cdot 60 = 3600\ \text{rpm}$$

Confirm that this speed is within the motor, drive, and mechanical limits.

#### PLC-Robot Integration

| Integration approach | Description |
| --- | --- |
| Discrete I/O handshake | Start, program number, done, fault signals over wired or fieldbus I/O |
| Fieldbus data exchange | Structured command and status data cyclically exchanged |
| PLC-driven robot control | Some platforms allow robot motion programmed from the PLC environment |
| Robot-driven cell | The robot controller sequences the cell, and the PLC handles peripherals and safety |

A robust handshake includes: request, acknowledge, busy, done, error code, and watchdog or heartbeat. Define who owns the cell mode, how recovery after a stop is performed, and what happens to a part in the gripper at an emergency stop.

### Machine Vision and Inspection

| Task | Typical PLC interaction |
| --- | --- |
| Presence/absence | Trigger camera, read OK/NOK result |
| Measurement/gauging | Read measured value, compare with tolerance, store result |
| Code reading (barcode, DataMatrix, OCR) | Receive string, validate format, link to part record |
| Guidance (robot vision) | Receive coordinates, apply calibration and offsets |
| Surface inspection | Receive defect classification and location |

Key design points:

- **Trigger timing:** The part must be stable, correctly illuminated, and at the right position when the trigger fires. Use a hardware trigger or encoder-based trigger for moving parts.
- **Result handshake:** Trigger, busy, result-ready, result-valid. Time out if no result arrives.
- **Job (recipe) selection:** The PLC selects the camera program by product variant. Confirm the active job in the result.
- **Fail-safe handling of vision faults:** A missing result should be treated as a fail, and never as a pass.

### Torque Tightening, Dispensing, Testing, and Process Tools

| Process | Controller interaction | Data recorded |
| --- | --- | --- |
| Torque/angle tightening | PLC selects program, starts tool, reads OK/NOK | Final torque, angle, program ID, time stamp |
| Press-fit | Force and displacement curves with window checks | Peak force, final position, curve |
| Leak test | Test cycle with pressure decay or flow measurement | Leak rate, pressure, test time |
| Dispensing/gluing | Volume or flow control, bead inspection | Dispensed volume, pressure, time |
| Welding | Weld controller schedule selection, interlock with fixtures | Weld parameters, fault codes |
| Electrical end-of-line test | Test equipment control and data collection | Measured values, limits, result |
| Marking/labeling | Content from MES or PLC, verification with a scanner | Printed content, verification result |

Process tools commonly have their own controllers. The PLC acts as a coordinator: it selects the program, enables the tool, handles part-present interlocks, and logs the result, while the tool's controller makes the process judgment.

### Machine Safety

Machine safety protects people from the hazards of moving machinery, pressing, cutting, robotics, and stored energy.

#### Process

1. **Risk assessment** of the machine for all lifecycle phases (operation, setting, maintenance, cleaning, fault clearing). General principles are described in ISO 12100.
2. **Risk reduction** in order: inherently safe design, safeguarding and complementary protective measures, then information for use.
3. **Safety function specification** with required performance level (PL) or SIL.
4. **Design and verification** of the safety-related control system and **validation** of the implemented safety functions.

#### Common Safety Functions and Devices

| Function | Typical devices |
| --- | --- |
| Emergency stop | E-stop pushbuttons, pull cords, with a safety relay or safety PLC |
| Guard door monitoring | Interlock switches (with or without guard locking), non-contact coded sensors |
| Area protection | Light curtains, laser scanners |
| Two-hand control | Two-hand control devices |
| Enabling devices | Three-position enabling switches for setup and teach modes |
| Safe motion monitoring | Safe torque off (STO), safe stop, safely limited speed, safe position (drive-integrated) |
| Pressure and energy isolation | Safety valves, dump valves, lockable isolation |
| Muting and bypass | Controlled and time-limited, with indication |

#### Design Principles

- Safety functions are executed in **certified safety controllers or relays**, with safety I/O and safety protocol, separate from standard logic. Standard logic can read the safety status but must not be able to override it.
- Use **redundancy and diagnostics** appropriate to the required PL or SIL (for example, dual-channel inputs with discrepancy monitoring).
- **Reset** of a safety function should be deliberate and require a separate, monitored action.
- A restart after an emergency stop must not occur automatically.
- Document **stopping time and distance** and verify the positions of guards and detection devices accordingly.
- **Validate** safety functions by test on the finished machine, and re-validate after any change to the safety program or related hardware.

**Safety distance for a light curtain**

For a light curtain with a detection capability $d$, ISO 13855 provides the general form:

$$S = (K \times T) + C$$

where $S$ is the minimum distance from the hazard to the detection zone (mm), $K$ is the approach speed constant (commonly 2000 mm/s for walking speed in the basic form, with other values and conditions in the standard), $T$ is the total system stopping time (s), and $C$ is an additional distance related to the detection capability.

**Example**

For $K = 2000\ \text{mm/s}$, $T = 0.30\ \text{s}$, and $C = 8\,(d - 14)$ with $d = 30\ \text{mm}$ (formula applicable for detection capabilities up to 40 mm in ISO 13855):

$$C = 8\,(30 - 14) = 128\ \text{mm}$$



$$S = (2000 \times 0.30) + 128 = 728\ \text{mm}$$

This is an illustrative calculation. The applicable constants, minimum values, and conditions depend on the edition of the standard, the detection capability, the approach direction, and the application. Use the current standard and manufacturer guidance for the real design.

#### Safety Response Time Estimate

$$T_{stop} = T_{sensor} + T_{logic} + T_{comm} + T_{output} + T_{machine}$$

where each term is the response of the sensing device, safety logic, communication path, output device, and the machine's own stopping time. The measured machine stop time must be used in the safety distance calculation, and it should be periodically re-verified because brakes and pneumatics wear.

### Operator Interface, Modes, and Recovery

| Function | Considerations |
| --- | --- |
| Mode selection | Production, manual (jog), maintenance, and setup, with access control and restricted motions in manual modes |
| Station status | Clear indication of state, active step, and what the station is waiting for |
| Fault messages | Specific text (what failed, where, suggested action), with fault history |
| Manual controls | Individual actuator controls with permissives that prevent collisions |
| Recipe/variant selection | Validation of values, confirmation, and audit trail |
| Part handling prompts | Pick-to-light, display of next operation, confirmation of operator actions |
| Recovery and re-homing | Guided procedures after stops, with checks that the machine is clear before restart |
| Counters and KPIs | Good count, reject count, cycle time, downtime reason |

Well-designed **diagnostics** reduce downtime. Each interlock or wait condition should be visible on the HMI, so that a technician can see why the machine is not advancing without opening the PLC program.

### Recipes, Variants, and Fast Changeover

Many lines produce multiple variants on the same equipment. A recipe holds the parameters that differ by variant.

| Recipe content | Examples |
| --- | --- |
| Positions and offsets | Servo target positions, gripper settings |
| Process parameters | Torque targets, press force limits, dwell times |
| Tool and program selection | Robot programs, vision jobs, torque programs |
| Mechanical settings | Guide rail positions (motorized or verified by sensors) |
| Quality limits | Acceptance windows |

Practices for changeover:

- Verify that the **correct tooling and mechanical setup** are installed (sensors, identification, or interlocked confirmation) before production starts.
- Use **automatic changeover** with motorized adjustments where the volume justifies it.
- Store recipes in a controlled location (PLC data blocks, MES, or a recipe management system), with version and approval status.
- Confirm that the recipe values were **actually applied** (read-back), and not only written.
- The first parts after changeover are commonly held for inspection (first-article approval).

**Changeover time:**

$$T_{CO} = T_{last\ good\ part\ of\ A} \rightarrow T_{first\ good\ part\ of\ B}$$

This is measured from the last good part of the previous product to the first good part of the next product. It includes mechanical changes, program selection, warm-up, adjustment, and first-article approval.

### Performance Metrics: Takt, Cycle Time, OEE

#### Takt Time

$$T_{takt} = \frac{T_{available}}{D_{customer}}$$

**Example:** A line runs 7.5 hours (27,000 s) of planned production time per shift, and demand is 900 units per shift:

$$T_{takt} = \frac{27{,}000}{900} = 30\ \text{s per unit}$$

Each station's cycle time (including transfer) must be below 30 s, with margin for stoppages.

#### Line Balancing

For a line with station cycle times $T_i$, the bottleneck defines the line cycle time. A common balance measure is:

$$\eta_{balance} = \frac{\sum_{i=1}^{n} T_i}{n \cdot \max(T_i)}$$

**Example:** Four stations with cycle times 24, 27, 30, and 21 s:

$$\eta_{balance} = \frac{24 + 27 + 30 + 21}{4 \times 30} = \frac{102}{120} = 0.85$$

The line is 85% balanced, and Station 3 is the bottleneck.

#### OEE

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}} \qquad P = \frac{T_{ideal} \cdot N_{total}}{T_{run}} \qquad Q = \frac{N_{good}}{N_{total}}$$

**Example:** A line has 480 min planned production time, 60 min of downtime, an ideal cycle time of 0.5 min per unit, 800 units produced, and 776 good units.

$$A = \frac{420}{480} = 0.875$$



$$P = \frac{0.5 \times 800}{420} = 0.952$$



$$Q = \frac{776}{800} = 0.970$$



$$OEE = 0.875 \times 0.952 \times 0.970 \approx 0.808 = 80.8\%$$

The PLC contributes by supplying accurate state times (from the machine state model), counts of good and bad parts, and standardized downtime reason codes.

| OEE loss category | Example causes | PLC data needed |
| --- | --- | --- |
| Availability loss | Breakdowns, changeovers, material starvation | State and reason codes with timestamps |
| Performance loss | Slow cycles, micro-stops | Actual cycle time versus ideal |
| Quality loss | Scrap and rework | Result per part, reject reason |

### Material Flow and Handling

| Element | Control considerations |
| --- | --- |
| Conveyors | Zone accumulation, anti-collision, speed matching, jam detection |
| Stoppers and diverters | Position verification and timing to avoid part damage |
| Feeders and orientation | Bowl and linear feeders, level sensors, jam recovery |
| Lifts and transfers | Interlocks to prevent collisions and double entry |
| AGVs/AMRs | Interface handshakes for load and unload, safety zones |
| Buffers and queues | Count management, starvation and blockage logic |
| Palletizing | Stack pattern, layer sensing, pallet exchange |
| Kitting and sequencing | Part presence verification, correct sequence to the line |

**Buffer sizing** helps decouple stations with different reliability. A rough estimate of the buffer needed to cover a downstream stoppage of duration $t_{stop}$ at an upstream rate $r$ (units per second) is:

$$N_{buffer} \approx r \cdot t_{stop}$$

For $r = 0.033\ \text{units/s}$ (one unit every 30 s) and a 5-minute (300 s) downstream stop, $N_{buffer} \approx 10$ units. Actual buffer sizing also considers recovery speed and space, and is often done by simulation.

### Quality, Traceability, and Poka-Yoke

- **Interlock the process on data:** A station should not process a part if the previous station's result is NOK, if required upstream operations are missing, or if the part variant does not match the station setup.
- **Verify before value-add:** Confirm the correct component (barcode, vision, or sensor), then perform the operation.
- **Error-proofing sensors:** Presence, orientation, and completeness checks.
- **Locking out and routing NOK parts:** Reject gates, divert paths, quarantine locations with logic that prevents re-entry without authorization.
- **Calibration and gauge management:** Track the valid calibration status of torque tools, gauges, and test equipment, and block production when they are out of date (where the process demands it).
- **Genealogy:** Record the component lots or serial numbers consumed, the machine and tool IDs, and the process results against the finished serial number.
- **Data integrity:** Ensure that records are time stamped from a synchronized source, protected from unauthorized modification, and retained per the applicable requirement (for example, product liability or regulatory retention periods).

### Integration with MES and Higher-Level Systems

| Function | Data exchanged |
| --- | --- |
| Work order download | Product ID, quantity, variant, recipe |
| Part release/validation | "May this serial number be processed here?" |
| Result reporting | Pass/fail, measured values, timestamps |
| Component consumption | Material lot and serial numbers |
| Machine status and downtime | State, reason codes, counts |
| Alarms and events | Fault code, time, duration |
| Tool/program management | Version control of programs and recipes |

Design considerations:

- **Decoupling:** Production should continue safely (or stop gracefully, depending on policy) if the MES connection is lost, with a defined buffering and replay mechanism for data.
- **Handshake and acknowledgment:** Do not assume a message was received. Use confirmed transactions and sequence numbers.
- **Time synchronization:** Use a common time source (for example, NTP or PTP, depending on accuracy needs).
- **Data volume and rate:** Avoid loading the PLC scan with excessive messaging, and use dedicated communication processors or asynchronous tasks where appropriate.

### Alarm Management and Diagnostics

| Practice | Description |
| --- | --- |
| Alarm classification | Separate alarms (needs action) from warnings and events (information) |
| First-out detection | Identify the first fault in a chain, since later alarms may be consequences |
| Specific messages | State the cause, the location, and the corrective action |
| Suppression of consequential alarms | Prevent alarm floods when a primary condition is active |
| Timestamping | PLC-level timestamps for accurate sequence-of-events analysis |
| Maintenance counters | Cycle counts for cylinders, valves, and tools to schedule preventive maintenance |
| Remote diagnostics | Secured connections, with approvals for access |

### Cybersecurity and Access Control

- Segment the control network from enterprise networks with managed firewalls or industrial DMZs, in line with the site policy and the adopted standard (for example, IEC 62443).
- Disable unused ports and services, and use role-based access for engineering and HMI functions.
- Control removable media and engineering laptop use.
- Back up programs and configurations to a controlled repository, with version control.
- Protect remote access with multi-factor authentication and logging, and with approval workflows for vendor access.
- Consider **supply-chain and OEM considerations**: machine builders may deliver machines with default credentials, open remote access, or unmanaged switches that must be addressed at commissioning.

### Commissioning, Testing, and Maintenance

| Phase | Activities |
| --- | --- |
| Design review | Review functional specification, I/O list, safety concept, state model, and interfaces |
| Offline testing | Simulation of station logic, scan time estimation |
| FAT | Test with real controllers and simulated or real mechanical parts, safety verification |
| Installation | Wiring checks, pneumatic and hydraulic checks, network configuration |
| SAT / commissioning | I/O checks, axis homing and tuning, sequence tests, robot and vision calibration, safety validation |
| Ramp-up | Gradually increasing the speed and volume, process capability studies |
| Handover | Documentation, backups, training, spare parts, and maintenance plans |
| Continuous improvement | Analysis of downtime data, micro-stops, and cycle-time reductions |

**Typical test cases**

| Test | Expected result |
| --- | --- |
| Sensor failure (cylinder end position stuck on) | Fault detected within the timeout, a specific alarm raised |
| E-stop during cycle | Safe state reached within the measured stop time, restart requires reset and explicit start |
| Power loss mid-cycle | Safe state on restore, tracking data recovered or the line cleared in a controlled procedure |
| Communication loss to MES | Defined behavior (continue with buffering, or stop) |
| Wrong variant pallet | Rejected by the station before processing |
| Jam in conveyor | Detected, with an accumulation of parts handled without damage |
| Recipe change | Values applied and read back, and the first article held |

### Practical Example: Reject Management and Counters (Structured Text)

This example shows part-result handling, with a shift register that tracks the result for each station position and a count of good and bad parts for OEE. It is a simplified illustration. Production systems usually use structured part records rather than a single integer result.

```iecst
FUNCTION_BLOCK FB_ResultTracker
VAR_INPUT
    IndexComplete : BOOL;      (* pulse: line indexed one position *)
    StationResult : INT;       (* 0=none, 1=OK, 2=NOK for the part now at this station *)
    PartAtEnd     : BOOL;      (* a part exits the last position *)
    ResetCounters : BOOL;
END_VAR
VAR_OUTPUT
    GoodCount  : DINT;
    BadCount   : DINT;
    RejectGate : BOOL;         (* TRUE: divert part at exit *)
END_VAR
VAR
    Results : ARRAY[0..5] OF INT;   (* positions 0..5 *)
    i       : INT;
    rIndex  : R_TRIG;
END_VAR

rIndex(CLK := IndexComplete);

IF rIndex.Q THEN
    (* A part leaving the last position is evaluated before the shift *)
    IF PartAtEnd THEN
        IF Results[5] = 1 THEN
            GoodCount := GoodCount + 1;
            RejectGate := FALSE;
        ELSE
            (* NOK or unknown result is treated as reject *)
            BadCount := BadCount + 1;
            RejectGate := TRUE;
        END_IF;
    END_IF;

    (* Shift results forward *)
    FOR i := 5 TO 1 BY -1 DO
        Results[i] := Results[i - 1];
    END_FOR;
    Results[0] := 0;
END_IF;

(* Merge a station result into the current position, NOK is never overwritten by OK *)
IF StationResult = 2 THEN
    Results[2] := 2;
ELSIF StationResult = 1 AND Results[2] <> 2 THEN
    Results[2] := 1;
END_IF;

IF ResetCounters THEN
    GoodCount := 0;
    BadCount := 0;
END_IF;
END_FUNCTION_BLOCK
```

The design principle is that **an unknown or missing result is handled as a reject**, and a NOK is never overwritten by a later OK. Counter data must be retentive or stored externally if the counts must survive a power loss.

### Practical Example: OEE Calculation from Exported Event Data

The following Python script computes OEE from a CSV of machine state intervals and part counts. It requires `pandas`, and assumes columns `state`, `duration_s` (state log) and the summary values supplied as arguments. Adapt it to the actual data format.

```python
import pandas as pd

RUN_STATES = {"Execute"}
# Planned production time covers all states except planned non-production, which is excluded here
EXCLUDED_STATES = {"Planned_Break", "Planned_Maintenance"}

def oee(state_csv, ideal_cycle_s, total_count, good_count):
    df = pd.read_csv(state_csv)
    df = df[~df["state"].isin(EXCLUDED_STATES)]

    planned_s = df["duration_s"].sum()
    run_s = df.loc[df["state"].isin(RUN_STATES), "duration_s"].sum()

    availability = run_s / planned_s
    performance = (ideal_cycle_s * total_count) / run_s
    quality = good_count / total_count

    return availability, min(performance, 1.0), quality

if __name__ == "__main__":
    A, P, Q = oee("state_log.csv", ideal_cycle_s=30.0, total_count=800, good_count=776)
    print(f"Availability: {A:.3f}")
    print(f"Performance : {P:.3f}")
    print(f"Quality     : {Q:.3f}")
    print(f"OEE         : {A * P * Q:.3f}")
```

**Output**

```text
Availability: 0.875
Performance : 0.952
Quality     : 0.970
OEE         : 0.808
```

The output is illustrative and matches the worked example above. Performance above 1.0 usually indicates an incorrect ideal cycle time or counting error, so the script caps it and the data should be investigated. Results depend on how states are defined and logged.

### Illustration: Station Control Interfaces

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" role="img">
<title>Discrete Assembly Station Control Interfaces (svg_diagram)</title>
<rect x="0" y="0" width="860" height="340" fill="#ffffff" />
<text x="430" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Discrete Assembly Station Control Interfaces (svg_diagram)</text>
<rect x="320" y="120" width="220" height="110" rx="8" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="430" y="160" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1f3a6e">Station PLC</text>
<text x="430" y="182" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1f3a6e">State model, sequence,</text>
<text x="430" y="198" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1f3a6e">equipment modules, tracking</text>
<rect x="30" y="50" width="170" height="50" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="115" y="80" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Sensors and cylinders</text>
<rect x="30" y="130" width="170" height="50" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="115" y="160" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Servo drives</text>
<rect x="30" y="210" width="170" height="50" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="115" y="240" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Vision, RFID, tools</text>
<rect x="30" y="280" width="170" height="40" rx="6" fill="#fdeaea" stroke="#c0392b" stroke-width="2" />
<text x="115" y="305" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#c0392b">Safety controller</text>
<rect x="660" y="50" width="170" height="50" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="745" y="80" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">HMI / operator panel</text>
<rect x="660" y="130" width="170" height="50" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="745" y="160" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">Robot controller</text>
<rect x="660" y="210" width="170" height="50" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="745" y="240" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">MES / line controller</text>
<line x1="200" y1="75" x2="318" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="200" y1="155" x2="318" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="200" y1="235" x2="318" y2="195" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="200" y1="300" x2="318" y2="215" stroke="#c0392b" stroke-width="2" marker-end="url(#a1)" />
<line x1="540" y1="150" x2="658" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="540" y1="165" x2="658" y2="155" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="540" y1="195" x2="658" y2="235" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />

<text x="430" y="280" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">Safety path is independent of standard logic</text>

</svg>

### Design Guidelines and Best Practices

- **Standardize** state models, naming, function blocks, HMI faceplates, and alarm structures across machines to reduce engineering and training effort.
- **Separate** safety logic from standard logic, and keep the safety program minimal, documented, and validated.
- **Design for diagnosis:** show wait conditions, interlock status, and timeout causes on the HMI.
- **Supervise every motion:** each actuator command should have a timeout and a feedback check, with a defined response.
- **Design recovery first:** consider jam recovery, mid-cycle stops, and power-loss restart during the design stage.
- **Treat missing data as failure:** unknown results, missing reads, and timeouts must never be interpreted as pass.
- **Control scan time:** keep time-critical tasks short and deterministic, and move heavy data handling to slower tasks or dedicated processors.
- **Use simulation and virtual commissioning** where available, to test logic and layout before installation.
- **Control change:** use version control for programs, recipes, safety configurations, and robot or vision programs, with approval workflows and backups.
- **Collect data purposefully:** capture the data needed for OEE, traceability, and maintenance, with consistent timestamps and reason codes.
- **Plan for maintainability:** use clear comments, consistent structure, and documentation, and train maintenance staff.

### Common Pitfalls

- Mixing standard and safety functions, or letting standard logic reset safety faults.
- Sequences without timeouts, which stall silently and give no diagnostic.
- Tracking data that can drift out of sync with physical parts after a jam or power loss.
- Treating a missing vision, RFID, or tool result as a pass.
- Hard-coded positions and parameters that make changeovers slow and error-prone.
- Relying on cycle-time assumptions that ignore transfer, handshake, and communication delays.
- Overloading the PLC with logging and MES messaging inside the main scan.
- Inadequate manual mode design, leading to collisions or unsafe maintenance.
- Failing to re-validate safety functions or re-verify stop times after modifications and wear.
- Undocumented robot, vision, and drive configurations that are not backed up.
- Alarm floods that hide the root cause.
- Ignoring cybersecurity for machines delivered with default settings or open remote access.

**Conclusion**

Discrete manufacturing and assembly place distinctive demands on PLC systems: fast event-driven sequencing, tight coordination with motion, robots, vision, and process tools, strict machine safety, and rich per-part data for quality and traceability. Reliable solutions are built from standardized state models and reusable equipment modules, supervised actuation with clear diagnostics, independent certified safety functions, robust tracking and recovery, and well-defined interfaces to MES and enterprise systems. Quantitative measures such as takt time, line balance, and OEE guide design and improvement, and disciplined commissioning, change control, and cybersecurity keep the system dependable over its lifecycle.

**Related Topics**

- Machine state models and PackML implementation
- Motion control with PLCopen function blocks
- Robot-PLC integration and safety zones
- Machine vision integration and result handling
- Machine safety standards (ISO 12100, ISO 13849-1, IEC 62061) and safety PLC programming
- RFID and barcode traceability systems
- Recipe management and fast changeover techniques
- OEE measurement, downtime reason coding, and continuous improvement
- MES integration and OPC UA information models
- Virtual commissioning and digital twins for assembly lines
- Conveyor and material handling control
- Industrial network design for machine lines (PROFINET, EtherNet/IP, EtherCAT)
- Predictive maintenance and condition monitoring in discrete manufacturing
- Cybersecurity for machine builders and OEM-delivered equipment
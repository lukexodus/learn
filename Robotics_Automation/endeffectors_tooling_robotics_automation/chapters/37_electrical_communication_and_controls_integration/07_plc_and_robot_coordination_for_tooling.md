## PLC and Robot Coordination for Tooling


### Overview

An end-effector is only useful when its actuation, feedback, power, and safety state are coordinated with robot motion and the rest of the cell. Two controllers are usually involved. The **robot controller** owns motion, kinematics, tool frames, and payload data. The **PLC (Programmable Logic Controller)** owns cell sequencing, interlocks, I/O diagnostics, recipes, and supervisory communication. Coordinating them for tooling means deciding who commands what, who confirms what, how both sides agree on the tool's state, and what happens when something fails.

This topic covers architecture, communication, signal and handshake design, tool actuation sequencing, automatic tool changer (ATC) coordination, timing, safety integration, fault recovery, and commissioning.

**Key Points**

- Tool coordination is a protocol problem: commands, confirmations, timeouts, and fault states must be explicit on both controllers.
- Give every physical actuator a single owner. Two controllers driving one valve is a classic source of intermittent faults.
- Use level-based command/acknowledge handshakes with timeouts rather than bare pulses.
- Confirm tool state from feedback sensors (vacuum, grip position, lock sensors), never from the command alone.
- Tool identity, tool center point (TCP), and payload data must change together with the physical tool.
- Safety functions (E-stop, guard monitoring, safe tool-changer lock monitoring) belong in a safety-rated path, separate from standard handshake signals.
- Timing is dominated by PLC scan time, fieldbus update rate, valve response, and signal filtering. Budget it explicitly.

### Roles and Responsibilities

| Function | PLC | Robot controller | Notes |
| --- | --- | --- | --- |
| Path and motion | Usually not involved | Owner | Exception: PLC-based robot control (PLCopen motion) |
| Tool open/close command | Often the actuator driver | Often the requester | Can be reversed in robot-master designs |
| Tool feedback (vacuum, grip, presence) | Monitors, filters, evaluates | Consumes confirmation | Raw signals may be wired to either side |
| ATC lock/unlock | Typically owner of lock valves and permissives | Requests, positions at the stand | Interlocks should live where sensors are wired |
| Tool ID | Reads and validates | Selects TCP/payload | Both should agree before production motion |
| Cell sequence, recipes | Owner | Executes program for the recipe | Part number selects robot program and tool |
| Safety logic | Safety controller | Robot safety controller | Separate from standard logic |
| Alarms and HMI | Owner | Contributes fault codes | Single alarm presentation to operators |

### Architecture Patterns

| Pattern | Description | Strengths | Weaknesses | Typical use |
| --- | --- | --- | --- | --- |
| PLC-master | PLC sequences the cell and calls robot programs by number. PLC drives tool valves and reads tool sensors. | Central logic, unified diagnostics, easy recipe changes | More handshake traffic, latency on tool actions | Multi-station lines, multi-robot cells |
| Robot-master | Robot program drives tool I/O directly. PLC supervises and handles peripherals. | Low latency, simple, path-synchronized triggers | Fragmented diagnostics, tool logic duplicated per robot | Single-robot cells, simple pick-and-place |
| Hybrid | Robot controller drives tool outputs that must be path-synchronous. PLC monitors feedback, owns the ATC, and arbitrates modes. | Balances speed and supervision | Needs clear ownership rules per signal | Most production cells with ATC |
| PLC-integrated robot control | Robot kinematics run on the PLC or motion controller. Tool control is native PLC logic. | One engineering environment, no handshake | Platform-specific, less common for general industrial arms | Machine-integrated robots, delta/SCARA in packaging |

In all patterns the **tool actuation owner** (the controller whose output module drives the valve or drive) should be documented per signal.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>PLC and Robot Cell Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#0f172a">PLC and Robot Cell Control Architecture (svg_diagram)</text>
<rect x="280" y="50" width="200" height="40" rx="6" fill="#f1f5f9" stroke="#334155" />
<text x="380" y="75" text-anchor="middle" fill="#0f172a">HMI / MES / SCADA</text>
<path d="M380,90 V115 M160,115 H600 M160,115 V150 M600,115 V150" stroke="#334155" fill="none" marker-end="url(#arr)" />
<text x="392" y="109" font-size="11" fill="#334155">Plant network (OPC UA / Ethernet)</text>
<rect x="60" y="150" width="200" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="160" y="175" text-anchor="middle" font-weight="bold" fill="#0f172a">PLC (Cell Controller)</text>
<text x="160" y="195" text-anchor="middle" font-size="11" fill="#0f172a">Sequencing · Interlocks</text>
<text x="160" y="211" text-anchor="middle" font-size="11" fill="#0f172a">Diagnostics · Recipes</text>
<rect x="500" y="150" width="200" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="600" y="175" text-anchor="middle" font-weight="bold" fill="#0f172a">Robot Controller</text>
<text x="600" y="195" text-anchor="middle" font-size="11" fill="#0f172a">Motion · TCP / Payload</text>
<text x="600" y="211" text-anchor="middle" font-size="11" fill="#0f172a">Tool Programs · Triggers</text>
<path d="M260,185 H500" stroke="#334155" fill="none" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="380" y="176" text-anchor="middle" font-size="11" fill="#334155">Industrial Ethernet fieldbus</text>
<text x="380" y="203" text-anchor="middle" font-size="11" fill="#334155">Cyclic I/O · handshake · tool ID</text>
<rect x="20" y="270" width="170" height="50" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="105" y="292" text-anchor="middle" font-weight="bold" fill="#0f172a">Safety Controller</text>
<text x="105" y="308" text-anchor="middle" font-size="11" fill="#0f172a">E-stop · Guards · Safe I/O</text>
<path d="M105,220 V270" stroke="#334155" fill="none" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="113" y="250" font-size="11" fill="#334155">Safe fieldbus</text>
<rect x="215" y="270" width="200" height="50" rx="6" fill="#f1f5f9" stroke="#334155" />
<text x="315" y="292" text-anchor="middle" font-weight="bold" fill="#0f172a">Tool Stand I/O</text>
<text x="315" y="308" text-anchor="middle" font-size="11" fill="#0f172a">Remote I/O · presence sensors</text>
<path d="M240,220 V270" stroke="#334155" fill="none" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="248" y="250" font-size="11" fill="#334155">Remote I/O</text>
<rect x="500" y="270" width="200" height="50" rx="6" fill="#f1f5f9" stroke="#334155" />
<text x="600" y="292" text-anchor="middle" font-weight="bold" fill="#0f172a">Arm-Mounted I/O</text>
<text x="600" y="308" text-anchor="middle" font-size="11" fill="#0f172a">IO-Link · Valve Terminal</text>
<path d="M600,220 V270" stroke="#334155" fill="none" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="608" y="250" font-size="11" fill="#334155">Robot-side I/O</text>
<rect x="500" y="355" width="200" height="50" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="600" y="377" text-anchor="middle" font-weight="bold" fill="#0f172a">Tool Changer + End-Effector</text>
<text x="600" y="393" text-anchor="middle" font-size="11" fill="#0f172a">Valves · Sensors · Tool ID</text>
<path d="M600,320 V355" stroke="#334155" fill="none" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="608" y="342" font-size="11" fill="#334155">Utilities / signals</text>
<path d="M105,320 V335 H470 V205 H500" stroke="#b45309" stroke-dasharray="5,4" fill="none" marker-end="url(#arr)" />
<text x="115" y="352" font-size="11" fill="#b45309">Safety signals to robot safety inputs (dual-channel)</text>
</svg>

### Communication Layers and Protocols

#### Fieldbus and Network Options

| Protocol | Typical role in tooling | Notes |
| --- | --- | --- |
| PROFINET (RT/IRT) | PLC (IO-Controller) to robot (IO-Device), remote I/O, valve terminals | Configured with GSDML device description files; cycle time commonly in the low-millisecond range |
| EtherNet/IP (CIP) | PLC (scanner) to robot (adapter), I/O blocks, grippers | Configured with EDS files or add-on profiles; update rate set by Requested Packet Interval (RPI) |
| EtherCAT | Tight motion/tool I/O, servo grippers, PLC-integrated robots | Uses ESI files; very short cycle times possible |
| Modbus TCP | Simple electric grippers, sensors, third-party devices | Polled and non-deterministic; avoid for safety or timing-critical signals |
| IO-Link | Tool-side sensors, vacuum generators, electric grippers, tool ID via smart devices | Point-to-point, cable-light, good for dress-pack limits |
| CC-Link IE, others | Regional PLC ecosystems | Similar patterns |
| PROFIsafe, CIP Safety, FSoE | Safe signals (E-stop, safe tool lock monitoring) | Safety protocols layered on the same physical network |
| OPC UA | Supervisory data, diagnostics, MES integration | Not for hard-real-time handshakes |

Hardwired I/O is still common between PLC and robot for a small set of critical signals. Robot controllers usually offer both discrete I/O and fieldbus options, and the choice depends on the vendor model and cell design.

#### Data Handling Considerations

- **Byte and word order:** Different PLC and robot platforms may use different endianness for 16/32-bit integers and floating-point values. Verify with a known test value (for example, send `0x1234` and read it back on the other side).
- **Consistency:** A multi-bit value (tool ID, program number, setpoint) may be updated across multiple I/O cycles. Use a *data valid* strobe, or a parity/complement scheme, to prevent reading a half-updated value.
- **Failure behavior:** Configure what each device does to its outputs when communication drops (hold last value, set to zero, or a defined fail-safe state). Holding the last value silently is dangerous unless a heartbeat watchdog exists.
- **Heartbeat/watchdog:** Each side toggles a bit at a fixed interval $T_{hb}$ and monitors the other side's toggle. A common rule of thumb is a watchdog timeout $T_{wd} \ge 3\,T_{hb}$.
- **Update-rate matching:** The robot's I/O scan and the PLC's scan are asynchronous. Command pulses must be longer than the slowest scanning element (see the pulse-width rule in the timing section).

### Signal Design

#### Direction and Naming

Ambiguous signal direction is a common commissioning problem. Define every signal from a single declared perspective and encode it in the name. A simple convention is:

`<Source>2<Destination>_<Function>_<Type>`, for example `R2P_Grip_Cmd` (robot to PLC) and `P2R_Grip_Ack` (PLC to robot).

Keep a single I/O mapping table that lists, for each signal: name, direction, data type, physical or fieldbus address on both controllers, active level, and the owner of the underlying actuator or sensor.

#### Signal Categories

| Category | Examples | Typical form |
| --- | --- | --- |
| Commands | Grip, release, lock ATC, unlock ATC, start tool program | Level bits from requester |
| Confirmations | Gripped, released, locked, unlocked, tool ready | Level bits from executor |
| Status | Tool present, part present, vacuum OK, air pressure OK | Level bits |
| Identity | Tool ID, part type | Group I/O or structured data |
| Mode | Auto, manual, teach, reduced speed | Level bits |
| Faults | Tool fault, handshake timeout, fault code | Bit plus integer code |
| Supervision | Heartbeats, cycle-complete counters | Toggle bits, counters |

**Example**

A minimal signal list for a cell with a vacuum gripper and an ATC (robot perspective):

| Signal | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `R2P_Heartbeat` | Robot to PLC | BOOL toggle | Robot alive |
| `P2R_Heartbeat` | PLC to Robot | BOOL toggle | PLC alive |
| `R2P_Grip_Cmd` | Robot to PLC | BOOL level | Request vacuum on |
| `R2P_Release_Cmd` | Robot to PLC | BOOL level | Request release (blow-off) |
| `P2R_Gripped_Ack` | PLC to Robot | BOOL level | Vacuum confirmed above threshold |
| `P2R_Released_Ack` | PLC to Robot | BOOL level | Tool open, no residual vacuum |
| `R2P_AtStand` | Robot to PLC | BOOL level | Robot within stand zone |
| `R2P_TC_Lock_Req` | Robot to PLC | BOOL level | Request ATC lock |
| `R2P_TC_Unlock_Req` | Robot to PLC | BOOL level | Request ATC unlock |
| `P2R_TC_Locked` | PLC to Robot | BOOL level | Locked sensors confirmed |
| `P2R_TC_Unlocked` | PLC to Robot | BOOL level | Unlocked sensors confirmed |
| `P2R_ToolID` | PLC to Robot | USINT (group I/O) | Identified tool |
| `R2P_ToolDataActive` | Robot to PLC | USINT | Echo of the active tool data set |
| `P2R_ToolReady` | PLC to Robot | BOOL level | Tool locked, ID valid, echo matches |
| `P2R_Tool_Fault` | PLC to Robot | BOOL level | Latched tool fault |
| `P2R_FaultCode` | PLC to Robot | INT | Diagnostic code |

### Handshake Patterns

#### Four-Phase Command/Acknowledge

A **four-phase handshake** is a request/acknowledge protocol in which both the command and the acknowledge return to zero before the next cycle. It is robust against missed pulses because each state change is held until the other side responds.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Four-Phase Command-Acknowledge Handshake (svg_diagram)</title>
<rect width="760" height="270" fill="#ffffff" />
<text x="20" y="24" font-size="15" font-weight="bold" fill="#0f172a">Four-Phase Command-Acknowledge Handshake (svg_diagram)</text>
<text x="260" y="52" text-anchor="middle" font-size="11" fill="#0f172a">1: CMD=1</text>
<text x="360" y="52" text-anchor="middle" font-size="11" fill="#0f172a">2: ACK=1</text>
<text x="460" y="52" text-anchor="middle" font-size="11" fill="#0f172a">3: CMD=0</text>
<text x="560" y="52" text-anchor="middle" font-size="11" fill="#0f172a">4: ACK=0</text>
<path d="M260,58 V215 M360,58 V215 M460,58 V215 M560,58 V215" stroke="#94a3b8" stroke-dasharray="4,4" fill="none" />
<text x="20" y="100" font-weight="bold" fill="#0f172a">CMD (Robot → PLC)</text>
<text x="20" y="190" font-weight="bold" fill="#0f172a">ACK (PLC → Robot)</text>
<polyline points="190,110 260,110 260,80 460,80 460,110 700,110" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<polyline points="190,200 360,200 360,170 560,170 560,200 700,200" fill="none" stroke="#15803d" stroke-width="2.5" />
<path d="M260,140 H360" stroke="#334155" fill="none" marker-start="url(#arr2)" marker-end="url(#arr2)" />
<text x="310" y="134" text-anchor="middle" font-size="11" fill="#334155">T_resp</text>
<text x="20" y="245" fill="#0f172a">Robot aborts and raises a fault if ACK is not seen within T_timeout.</text>
<text x="20" y="262" fill="#0f172a">PLC clears ACK only after CMD returns to 0.</text>
</svg>

Rules for robust handshakes:

1. **Level, not pulse:** The requester holds the command until it sees the acknowledge.
2. **Timeout on every wait:** Each robot-side wait for an acknowledge has a bounded timeout, and the timeout produces a defined fault, not an infinite wait.
3. **Return-to-zero:** The executor clears its acknowledge only after the command is cleared, so a new request cannot be mistaken for a stale acknowledge.
4. **Mutual exclusion:** Commands that must not be active together (grip and release, lock and unlock) are rejected by the executor and flagged as a fault.
5. **Pulse-width rule of thumb:** If a pulse command is unavoidable, hold it for at least $T_{pulse} \ge 2\,\max(T_{scan},\,T_{bus}) + T_{filter}$, where $T_{scan}$ is the PLC scan time, $T_{bus}$ is the fieldbus update time, and $T_{filter}$ is any input filter time on the receiving side.
6. **Multi-bit data:** Present the data, then raise a *data valid* strobe, and wait for an acknowledge before changing the data.

### Tool Actuation Sequencing

#### Tool Types and Coordination Needs

| Tool type | Commands | Feedback | Coordination notes |
| --- | --- | --- | --- |
| Pneumatic parallel gripper | Open, close (single or dual solenoid) | Open/closed position sensors | Verify the state matches the command. A part-present result comes from the closed-position window |
| Vacuum gripper | Vacuum on, blow-off | Vacuum pressure threshold (switch or IO-Link analog) | Filter feedback. Release verification should confirm vacuum has decayed |
| Electric/servo gripper | Position, force, speed setpoints, go command | In-position, part detected, fault | Use a setpoint-strobe handshake. Parameters must be stable before the strobe |
| Screwdriving tool | Program number, start | Cycle complete, OK/NOK, torque/angle result | Robot waits for complete and OK before retract. NOK triggers a retry or reject policy |
| Spot welding gun | Weld schedule, start | Weld complete, weld fault | Usually coordinated through the weld controller. Tip dress and electrode wear counters |
| Dispensing tool | Start/stop, program | Flow OK, pressure OK | Path-synchronous triggering is usually robot-side. PLC supervises material level and flow |
| Deburring/machining spindle | Speed, enable | Speed reached, load | Compliance and force data may reside on the tool controller |
| Quick-change/ATC | Lock, unlock | Locked, unlocked, coupled, tool ID | See the ATC section |

#### Gripper State Machine

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> Gripping: CMD_GRIP and permissives OK
    Gripping --> Gripped: Grip confirmed
    Gripping --> Fault: Grip timeout
    Gripping --> Releasing: Command withdrawn
    Gripped --> Releasing: CMD_RELEASE or CMD_GRIP cleared
    Gripped --> Fault: Grip lost
    Releasing --> Open: Blow-off complete
    Fault --> Open: Reset and robot command cleared
```

#### PLC-Side Implementation (Structured Text)

The function block below implements a vacuum gripper with debounced confirmation, grip timeout, part-loss detection, and a timed blow-off. Behavior varies by PLC vendor, runtime, and scan configuration; validate timing on the target hardware.

```iecst
FUNCTION_BLOCK FB_VacuumGripper
VAR_INPUT
    CmdGrip      : BOOL;  // Level command from robot
    CmdRelease   : BOOL;  // Level command from robot
    VacuumRaw    : BOOL;  // Pressure switch or IO-Link threshold
    EnableOK     : BOOL;  // Permissive: auto mode, air OK, tool locked
    Reset        : BOOL;  // Fault reset
END_VAR
VAR_OUTPUT
    ValveVacuum  : BOOL;
    ValveBlowOff : BOOL;
    AckGripped   : BOOL;  // To robot
    AckReleased  : BOOL;  // To robot
    Fault        : BOOL;
    FaultCode    : INT;   // 0 none, 1 grip timeout, 2 part lost
END_VAR
VAR
    State        : INT := 0;
    tVacConfirm  : TON;
    tGripTimeout : TON;
    tVacLoss     : TON;
    tBlowOff     : TON;
    rtReset      : R_TRIG;
END_VAR
VAR CONSTANT
    S_OPEN      : INT := 0;
    S_GRIPPING  : INT := 10;
    S_GRIPPED   : INT := 20;
    S_RELEASING : INT := 30;
    S_FAULT     : INT := 90;
END_VAR

rtReset(CLK := Reset);
tVacConfirm(IN := VacuumRaw, PT := T#20MS);                          // debounce
tVacLoss(IN := (State = S_GRIPPED) AND NOT VacuumRaw, PT := T#60MS); // tolerate dips
tGripTimeout(IN := (State = S_GRIPPING), PT := T#1500MS);
tBlowOff(IN := (State = S_RELEASING), PT := T#150MS);

CASE State OF
    S_OPEN:
        ValveVacuum := FALSE;  ValveBlowOff := FALSE;
        AckGripped := FALSE;   AckReleased := NOT VacuumRaw;
        IF CmdGrip AND NOT CmdRelease AND EnableOK THEN
            State := S_GRIPPING;
        END_IF

    S_GRIPPING:
        ValveVacuum := TRUE;   ValveBlowOff := FALSE;
        AckReleased := FALSE;
        IF tVacConfirm.Q THEN
            State := S_GRIPPED;
        ELSIF tGripTimeout.Q THEN
            FaultCode := 1;  State := S_FAULT;
        ELSIF NOT CmdGrip THEN
            State := S_RELEASING;
        END_IF

    S_GRIPPED:
        ValveVacuum := TRUE;   ValveBlowOff := FALSE;
        AckGripped := TRUE;
        IF CmdRelease OR NOT CmdGrip THEN
            State := S_RELEASING;
        ELSIF tVacLoss.Q THEN
            FaultCode := 2;  State := S_FAULT;
        END_IF

    S_RELEASING:
        ValveVacuum := FALSE;  ValveBlowOff := TRUE;
        AckGripped := FALSE;
        IF tBlowOff.Q THEN
            State := S_OPEN;
        END_IF

    S_FAULT:
        ValveVacuum := FALSE;  ValveBlowOff := FALSE;
        AckGripped := FALSE;   AckReleased := FALSE;
        IF rtReset.Q AND NOT CmdGrip THEN
            FaultCode := 0;  State := S_OPEN;
        END_IF
END_CASE

Fault := (State = S_FAULT);
```

Design notes:

- The debounce filter (20 ms) and the part-loss delay (60 ms) are example values. Tune them against actual vacuum build-up and acceleration-induced dips.
- Whether the vacuum valve should stay energized or de-energize on a fault depends on the risk assessment. A fault that follows part loss already has no vacuum, but a fault caused by another condition (for example, communication loss) may need the part held.
- In `S_OPEN`, `AckReleased` is gated by the vacuum signal, so a part stuck to the cup will not report "released".

#### Robot-Side Implementation

Generic pseudocode:



```
PROCEDURE Tool_Grip(timeout_ms)
    CLEAR R2P_Release_Cmd
    SET   R2P_Grip_Cmd
    WAIT  P2R_Gripped_Ack = ON  FOR timeout_ms
    IF timed out THEN
        CLEAR R2P_Grip_Cmd
        RAISE_FAULT "GRIP_TIMEOUT"
    END IF
END PROCEDURE
```

Illustrative KUKA KRL form (syntax and timer usage vary by controller and software version):

```krl
DEF Tool_Grip()
  $OUT[21] = FALSE              ; Release command off
  $OUT[20] = TRUE               ; Grip command on
  $TIMER[1] = 0
  $TIMER_STOP[1] = FALSE
  WAIT FOR ($IN[20] OR $TIMER[1] > 1500)
  $TIMER_STOP[1] = TRUE
  IF NOT $IN[20] THEN
    $OUT[20] = FALSE
    ; raise application fault / user message here
  ENDIF
END
```

Illustrative FANUC TP form (timeout duration is governed by the system variable `$WAITTMOUT`):



```
 1:  DO[20:GripCmd]=ON ;
 2:  DO[21:RelCmd]=OFF ;
 3:  WAIT DI[20:Gripped]=ON TIMEOUT,LBL[900] ;
 4:  END ;
 5:  LBL[900] ;
 6:  DO[20:GripCmd]=OFF ;
 7:  UALM[1] ;
```

### Automatic Tool Changer Coordination

#### Feedback and Interlock Sensors

A pneumatic or electric ATC typically provides locked/unlocked sensors, a coupled/plate-seated sensor, and optional signal-module connection monitoring. Stands provide tool-in-stand sensors.

| Locked sensor | Unlocked sensor | Interpretation |
| --- | --- | --- |
| 1 | 0 | Locked (valid) |
| 0 | 1 | Unlocked (valid) |
| 0 | 0 | In transition, or fault if it persists beyond the discrepancy time |
| 1 | 1 | Sensor or wiring fault. Treat as a fault |

#### Interlock Matrix (PLC-Enforced)

| Action | Required permissives |
| --- | --- |
| Lock ATC | Robot in the stand zone, master and tool plate coupled/seated, no active fault, lock air available |
| Unlock ATC | Robot in the stand zone and stationary, tool-in-stand sensor active, tool outputs de-energized (grip released, utilities vented per tool design), no part held unless the design explicitly allows it |
| Enable tool utilities (air, power) | ATC locked and verified, tool ID read and valid |
| Allow production motion | Tool ID equals the recipe's expected tool, robot echo of tool data matches, no tool fault |

Most commercial tool changers are designed to remain mechanically locked on loss of air or power, but this is design- and vendor-specific. Confirm with the manufacturer's documentation and the risk assessment.

#### Tool Identification

| Method | Strengths | Weaknesses |
| --- | --- | --- |
| Binary-coded ID pins on the changer module | Simple, deterministic, no protocol | Limited ID count, wiring cost, no tool data |
| RFID tag read at the changer | Many IDs, can hold serial number and cycle counters | Read time, cost, antenna alignment |
| IO-Link smart device on the tool | Rich identity and diagnostics | Requires an IO-Link master and parameter handling |
| Proximity pattern on the tool | Very low cost | Easy to misconfigure, limited coding space |

#### Tool Change Sequence

```mermaid
sequenceDiagram
    autonumber
    participant R as Robot Controller
    participant P as PLC
    participant T as Tool Changer and Tool
    R->>P: AtStand=1 and TC_Lock_Req=1
    P->>P: Evaluate permissives
    P->>T: Energize lock valve
    T-->>P: Locked sensor=1 and Unlocked sensor=0
    P->>T: Enable utilities and read Tool ID
    P-->>R: TC_Locked=1 and ToolID=n
    R->>R: Activate tool data for ToolID n
    R->>P: ToolDataActive=n and TC_Lock_Req=0
    P->>P: Compare ToolID with ToolDataActive and recipe
    P-->>R: ToolReady=1
    R->>R: Leave stand and resume production
```

The unlock/drop sequence mirrors this flow: the robot reaches the stand, the PLC verifies tool-in-stand and de-energized outputs, then releases the lock and confirms `TC_Unlocked` before the robot retracts.

#### Tool Data Hand-Off

When the physical tool changes, the robot must also change its **tool frame (TCP)**, **payload (mass and center of gravity)**, and any tool-specific collision or speed settings. Typical mechanisms by platform (names vary by software version):

| Platform | Tool frame | Payload |
| --- | --- | --- |
| FANUC | `UTOOL_NUM`, tool frame setup | Payload schedule (`PAYLOAD[n]`) |
| KUKA | `$TOOL` | `$LOAD` |
| ABB | `tooldata` | `loaddata`, with `GripLoad` |
| Universal Robots | `set_tcp()` | `set_payload()` |

The PLC publishes the `ToolID`. The robot maps the ID to a tool data set, activates it, and echoes the active tool data number back. The PLC enables production only when the identified tool, the echoed data set, and the recipe all agree. An incorrect payload can lead to wrong dynamics, false collision detections, or inaccurate path tracking.

### Timing and Latency Engineering

#### Latency Model

The command latency from a robot output change to a tool actuator response is the sum of the serial segments:

$$t_{cmd} = t_{R,out} + t_{bus,1} + t_{PLC} + t_{bus,2} + t_{valve}$$

The PLC term is not constant. Because input sampling and output update are asynchronous to the robot's output change, the PLC contribution lies anywhere between roughly zero and two scan times:

$$0 \le t_{PLC} \lesssim 2\,T_{scan}$$

Position error for a path-synchronous action at robot speed $v$ is:

$$\Delta x = v \cdot t_{latency}$$

A constant latency can often be compensated by shifting the trigger point earlier along the path. What cannot be compensated is the **jitter**:

$$\Delta x_{jitter} = v\,(t_{max} - t_{min})$$

**Example**

Illustrative values ([Inference]: typical component latencies. Measure on actual hardware):

| Segment | Symbol | Example value |
| --- | --- | --- |
| Robot output update | $t_{R,out}$ | 4 ms |
| Fieldbus transfer, robot to PLC | $t_{bus,1}$ | 2 ms |
| PLC processing (worst case $2\,T_{scan}$, with $T_{scan}=5$ ms) | $t_{PLC}$ | 10 ms |
| Fieldbus transfer, PLC to valve terminal | $t_{bus,2}$ | 2 ms |
| Valve switching | $t_{valve}$ | 10 ms |
| **Command latency (worst case)** | $t_{cmd}$ | **28 ms** |

At $v = 1.5\ \text{m/s}$, the worst-case latency yields $\Delta x = 1.5 \times 0.028 = 0.042\ \text{m}$, or 42 mm. The jitter across a 10 ms PLC variation is $1.5 \times 0.010 = 0.015\ \text{m}$, or 15 mm.

The confirmation path adds vacuum build-up (for example, 80 ms), the input filter (20 ms), and the return transfers (about 2 + 10 + 2 + 4 ms), giving a total of roughly 146 ms from command to robot-side confirmation in this example. This is why cycle-time-critical cells often start the robot's retract only after confirmation, while keeping the approach as fast as possible.

#### Path-Synchronized Triggering

For actions that must happen at a path position (pre-opening a gripper, starting dispensing, firing a tool), most robot controllers offer path-synchronous output triggers: for example KUKA `TRIGGER`, ABB `TriggIO`, and FANUC condition-based or distance-based DO. These bypass the PLC and the fieldbus for the trigger itself. A common hybrid design is:

- The robot controller drives time-critical tool outputs directly (low latency, low jitter).
- The PLC monitors the resulting feedback (vacuum, position) and enforces interlocks, faults, and diagnostics.

When this is done, the ownership rule must still hold: the robot-side output, not the PLC, is the actuator owner for that signal, and the PLC must not also drive it.

### Modes, Ownership, and Recipes

**Single point of actuation.** Choose one controller to drive each valve or drive output. In manual or teach mode, the robot pendant's gripper buttons should send a request through the same path the program uses (a command signal to the actuator owner), gated by a PLC-issued permission such as `P2R_ManualTool_Enable`. This keeps interlocks active in every mode.

**Mode coordination.** The PLC and robot mode states (auto, manual, teach, reduced speed) must be exchanged and consistent. Many cells align high-level states with a standard machine state model such as PackML (for example Idle, Execute, Held, Aborted) so that start, hold, and abort have the same meaning on both sides.

**Recipe handling.** A part-number or recipe change typically drives:

- Robot program selection, through a program-number interface (for example FANUC PNS, KUKA Cell.src-style program selection, or equivalent), or through a "start program N" handshake.
- Required tool ID.
- Tool parameters: vacuum threshold, grip force/position, screw program, weld schedule.
- Validation: the PLC rejects a start request if the loaded tool does not match the recipe's tool.

### Safety Integration

Tool-related safety functions must be implemented in a safety-rated architecture, not through the standard handshake.

- **Safety signals:** E-stop, guard interlocks, enabling devices, and safe tool-changer lock monitoring (where required) should be on dual-channel or safe-fieldbus paths evaluated by a safety controller or the robot's safety controller.
- **Safe state of tool functions:** Define what each actuator does on loss of power, air, or communication. Examples: ATC remains locked, gripper retains the part, or the tool releases. This is a risk-assessment decision. Spring-return valves, check valves, and self-locking mechanisms are typical hardware measures.
- **Robot motion with an unlocked tool:** Prevent robot motion when the ATC is not verified locked, normally through a safe lock-monitoring input to the safety function.
- **Collaborative operation:** For force- or speed-limited collaborative modes, end-effector geometry, gripping force, and part hazards must be part of the risk assessment, and tool state (for example, part held) can change the allowed safety parameters.
- **Standards to consult:** ISO 10218-1 and ISO 10218-2 (robot and robot-system safety; check the current editions applicable to your jurisdiction), ISO/TS 15066 for collaborative operation (verify status against the current editions), ISO 13849-1 and IEC 62061 for safety-related control performance, IEC 61131-3 for PLC programming, and ISO 11593 for automatic end-effector exchange systems terminology and characteristics.
- **Separation of concerns:** A handshake bit must never be the only protection against a hazard. Standard logic can request actions, but safety logic must independently ensure the hazardous condition cannot occur.

### Fault Handling and Recovery

| Fault | Typical detection | Typical response |
| --- | --- | --- |
| Grip timeout | No confirmation within the timeout | Stop approach or retract, release, retry up to a limit, then alarm |
| Part lost during transport | Confirmation dropped after filter time | Controlled stop, flag the part as dropped, operator recovery |
| Release not confirmed | Residual vacuum or closed-position sensor | Retry blow-off, then alarm. Do not retract with a stuck part |
| ATC sensor discrepancy | Both or neither sensor active beyond the allowed time | Inhibit motion, require manual inspection |
| Tool ID mismatch | ID differs from the recipe or from the robot's tool echo | Block production motion, request a tool change |
| Handshake timeout | No acknowledge within the timeout | Latch fault with code, return signals to a safe state |
| Heartbeat loss | No toggle within the watchdog time | Stop motion, de-energize non-safety outputs per the defined safe state |
| Air or pressure loss | Pressure switch | Hold or stop per the safe-state design, alarm |

**Restart after interruption.** After an E-stop, power cycle, or mode change, the true physical tool state may differ from the program's expectation. Good practice:

1. Store tool ID, lock state, and part-held flags in retentive memory, but treat them as claims.
2. On startup, verify them against sensors (locked/unlocked, tool ID, vacuum, part presence).
3. Offer explicit recovery choices on the HMI (for example *complete cycle with part* or *clear part and home*), each gated by permissives.

### Diagnostics and Commissioning

**Commissioning steps**

1. Verify power, air, and network topology. Load device description files (GSDML, EDS, ESI) and assign device names/addresses.
2. Perform a loop check for every signal, from the physical device through the PLC and fieldbus to the robot variable, and back. Check polarity, data type, and byte order.
3. Test each tool in isolation (manual mode with interlocks active) and record actuation and confirmation times.
4. Run the handshake in slow motion: inject faults (disconnect a sensor, block a cylinder, remove air) and confirm each timeout and fault code.
5. Run tool-change cycles without a part, then with parts, at increasing speed.
6. Verify heartbeat loss and fieldbus failure behavior by pulling a cable.

**Diagnostics worth building in**

- Time-stamped event log of handshake events.
- Cycle counters per tool (grip cycles, ATC cycles) for maintenance scheduling.
- Measured command-to-confirmation time per grip. A rising trend may indicate leaks, clogged filters, or a degrading valve. Alarm thresholds (for example a fixed percentage over baseline) should be set from observed data.
- Display of the I/O mapping and live bit state on the HMI, since technicians use it for troubleshooting.

**Virtual commissioning.** PLC simulators and robot offline simulators can be connected (through OPC UA, simulated fieldbus, or vendor co-simulation interfaces) so handshake logic is tested before hardware exists. Vendor tooling and support vary, so check which combinations your PLC and robot platforms support.

### Common Pitfalls

1. **Ambiguous signal direction or naming:** Define a perspective and a naming convention and keep one master I/O list.
2. **Pulse commands lost between scans:** Use level commands with acknowledges.
3. **No timeouts:** A missing sensor then freezes the cycle indefinitely.
4. **Two owners for one output:** Intermittent actuation and hard-to-debug behavior.
5. **Confirming from the command rather than from feedback:** The robot moves with a tool that has not actually closed or locked.
6. **No debounce, or too much:** Nuisance faults versus slow cycles. Tune filters per tool.
7. **Stale tool data:** TCP and payload not updated after a tool change.
8. **Retentive state trusted blindly after restart:** Re-verify with sensors.
9. **Byte-order and data-consistency errors:** Test with known values and use data-valid strobes.
10. **Silent communication loss:** Holding last values without a heartbeat watchdog.
11. **Dress-pack limits:** Too many discrete signals through the arm. Consider IO-Link or arm-mounted remote I/O.
12. **Ignoring safe-state design:** Undefined behavior on power, air, or network loss.

### Conclusion

Effective PLC and robot coordination for tooling comes from a few consistent practices: clear ownership of every actuator, level-based handshakes with timeouts, feedback-based confirmation, synchronized tool identity and tool data, safety functions kept in a safety-rated path, and explicit fault and restart behavior. Latency and jitter should be measured and budgeted, and the hybrid pattern (robot drives path-synchronous outputs, PLC supervises and interlocks) is often the best balance in production cells.

### Related Topics

**Related Topics**

- Fieldbus configuration for robot cells (PROFINET, EtherNet/IP, EtherCAT device setup)
- IO-Link integration for grippers, vacuum generators, and smart tool sensors
- Tool changer selection, utilities pass-through, and stand design
- Safety architecture for robot cells (safety PLCs, PROFIsafe, CIP Safety, FSoE)
- Collaborative robot end-effector risk assessment and force/speed limiting
- Electric and servo gripper control and parameter handling
- Vacuum gripper sizing, feedback thresholds, and release strategies
- Path-synchronous I/O and on-the-fly tool triggering
- PLCopen motion and PLC-based robot control
- Virtual commissioning and digital twins for tooling
- OPC UA for robotics and machinery data exchange
- Predictive maintenance for end-effectors and tool changers
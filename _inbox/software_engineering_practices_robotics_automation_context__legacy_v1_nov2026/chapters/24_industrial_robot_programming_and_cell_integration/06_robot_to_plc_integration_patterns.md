## Robot to PLC Integration Patterns


### Overview

A robot cell is usually controlled by two cooperating controllers. The **PLC** owns the cell: sequencing, interlocks, conveyors, fixtures, safety logic, HMI and upstream communication (MES/SCADA). The **robot controller** owns motion: trajectory planning, kinematics, servo loops and tool/application processes. An integration pattern defines **who commands whom, over what medium, with what data, and under what handshake rules**.

Choosing the pattern is an architectural decision. It determines determinism, commissioning effort, vendor lock-in, diagnosability and how failures propagate.

**Key Points**

- Treat the PLC/robot boundary as an interface contract (signals, data types, timing, ownership, fault behavior), not as ad hoc I/O wiring.
- The majority of production cells use PLC as master, robot as slave (job-select or command/response), with the robot executing pre-taught or pre-programmed routines.
- Safety signals are always a separate, certified channel, never mixed into the standard data handshake.
- Every command needs a way to confirm acceptance and completion, and every link needs a heartbeat/watchdog.

### Architecture Reference

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>Robot to PLC Cell Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Robot to PLC Cell Architecture (svg_diagram)</text>
<rect x="30" y="70" width="190" height="130" rx="8" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="125" y="98" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Cell PLC</text>
<text x="125" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Sequencing / interlocks</text>
<text x="125" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Recipe / job manager</text>
<text x="125" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Handshake FB</text>
<text x="125" y="176" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HMI / MES gateway</text>
<rect x="540" y="70" width="190" height="130" rx="8" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="635" y="98" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Robot Controller</text>
<text x="635" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Motion / kinematics</text>
<text x="635" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Job / program execution</text>
<text x="635" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Signal mapping</text>
<text x="635" y="176" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Tool I/O</text>
<rect x="290" y="95" width="180" height="80" rx="8" fill="#fff4e0" stroke="#e8710a" stroke-width="2" />
<text x="380" y="122" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Industrial Ethernet</text>
<text x="380" y="141" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PROFINET / EtherNet/IP /</text>
<text x="380" y="157" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">EtherCAT / Modbus TCP</text>
<line x1="220" y1="135" x2="290" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="290" y1="150" x2="220" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="135" x2="540" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="540" y1="150" x2="470" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="290" y="260" width="180" height="80" rx="8" fill="#fde8e8" stroke="#c5221f" stroke-width="2" />
<text x="380" y="288" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Safety Channel</text>
<text x="380" y="307" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">E-stop, gates, light curtains</text>
<text x="380" y="323" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Hardwired or safety fieldbus</text>
<line x1="290" y1="300" x2="125" y2="300" stroke="#c5221f" stroke-width="2" />
<line x1="125" y1="300" x2="125" y2="200" stroke="#c5221f" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="300" x2="635" y2="300" stroke="#c5221f" stroke-width="2" />
<line x1="635" y1="300" x2="635" y2="200" stroke="#c5221f" stroke-width="2" marker-end="url(#arr)" />
<rect x="30" y="360" width="700" height="40" rx="6" fill="#f3f3f3" stroke="#888888" stroke-width="1" />
<text x="380" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Field devices: grippers, sensors, conveyors, fixtures, vision (on PLC I/O, robot I/O, or both)</text>
</svg>

### Fundamental Design Decisions

Every integration answers five questions. The patterns below are different combinations of the answers.

| Decision | Options |
| --- | --- |
| **Master of the cell** | PLC master (most common); robot master (robot-centric cells, standalone); peer/cooperative |
| **Granularity of command** | Discrete start/stop; program/job number; parameterized command; motion setpoints streamed |
| **Transport** | Hardwired I/O; fieldbus cyclic I/O; acyclic/explicit messaging; sockets, OPC UA, REST |
| **Handshake style** | Level-based; pulse/strobe; toggle; sequence-counter echo |
| **Where logic lives** | Robot program (taught/RAPID/KRL/TP); PLC (function blocks, motion library); split |

### Pattern 1: Hardwired Discrete I/O

Digital inputs and outputs wired point to point between PLC I/O cards (or a remote I/O island) and the robot controller's I/O.

**Typical use:** Small cells, retrofits, simple pick/place cycles, and safety-related signals.

**Strengths**

- Simple, easy to troubleshoot with a multimeter.
- Deterministic, with no protocol stack or configuration files.
- Vendor-neutral.

**Weaknesses**

- Wiring cost and signal count grow quickly. Eight program-select bits plus handshake signals is already a sizable terminal block.
- No rich data such as part IDs, offsets or error codes.
- Limited diagnostics: you see a bit, not a reason.

**Example signal set (minimal):**

| Direction | Signal | Meaning |
| --- | --- | --- |
| PLC → Robot | `Cycle_Start` | Start the selected cycle (pulse) |
| PLC → Robot | `Reset` | Acknowledge/clear faults |
| PLC → Robot | `Part_Present` | Pick station has a part |
| Robot → PLC | `Ready` | Robot in remote mode, no fault, safe to command |
| Robot → PLC | `Busy` | Cycle executing |
| Robot → PLC | `Cycle_Done` | Cycle completed |
| Robot → PLC | `Fault` | Robot in fault state |

### Pattern 2: Fieldbus Cyclic I/O (Process Image Exchange)

The robot controller appears as a **device/adapter/slave** on an industrial Ethernet network. The PLC (the **controller/scanner/master**) exchanges fixed-size input and output data blocks with it on a cyclic schedule. The robot side exposes the I/O as mapped signals and group signals.

**Common protocols**

| Protocol | Role of robot | Config artifact | Notes |
| --- | --- | --- | --- |
| PROFINET IO | IO-Device | GSDML file | Typical with Siemens PLCs. RT class is common; IRT is rarely needed for robot I/O. |
| EtherNet/IP | Adapter (implicit Class 1) | EDS file, Add-On Profile | Typical with Rockwell PLCs. Configure the Requested Packet Interval (RPI) per connection. |
| EtherCAT | Slave (when supported) | ESI file | Used with Beckhoff and other EtherCAT masters. Very fast cycles, but not all robot controllers support slave mode. |
| Modbus TCP | Server | Register map | Simple and universal, but not deterministic. Watch word order and endianness. |
| CC-Link IE Field | Remote station | CSP+ profile | Common in Mitsubishi environments. |

Cycle times are vendor- and configuration-dependent. As a rough guide [Inference], PROFINET RT and EtherNet/IP robot I/O commonly run in the low single-digit to tens of milliseconds, which is adequate for handshakes but not for servo-level control.

**Data consistency.** A 32-bit value split across two 16-bit words can be read half-updated (torn read) unless the module is configured for consistency over the full length, or a handshake guarantees the data is stable before it is read. Use a "data valid" signal or a sequence counter instead of assuming atomicity.

**Endianness and word order.** Siemens S7 uses big-endian byte order. Rockwell Logix uses little-endian. Modbus registers are big-endian per register, but 32-bit and floating-point word order varies by device. Always verify with a known test value (for example, send `123456` and `1.5`) before building logic on it.

### Pattern 3: Program / Job Selection

The PLC selects *which* pre-built robot program or routine to run by writing a number on a group of signals and then issuing a strobe or start. The robot executes the selected program and reports status. Most major vendors offer a standard interface for this.

**FANUC (UOP, user operator panel signals).** The PLC drives UOP inputs (`UI`) such as start, fault reset, hold, cycle stop, and the program-selection group. Selection uses either **RSR** (Robot Service Request, one request bit per program) or **PNS** (Program Number Select, a binary number latched by `PNSTROBE`, then `PROD_START`). The robot reports through UOP outputs such as `CMDENBL` (commands accepted), `SYSRDY`, `PROGRUN`, `PAUSED`, `FAULT`, `SNACK` (PNS acknowledge).

**KUKA (external automatic interface).** Inputs such as `$EXT_START`, `$MOVE_ENABLE`, `$CONF_MESS`, `$DRIVES_ON`/`$DRIVES_OFF`, plus program-number inputs and the program-number-valid/request signals. The `CELL.SRC` program receives the program number, decodes it in a `CASE` structure and calls the matching routine. Outputs include `$PRO_ACT`, `$IN_HOME`, `$ROB_CAL`, `$PERI_RDY`, `$APPL_RUN`.

**ABB (RAPID with system I/O).** System inputs can map to Start, Stop, Motors On and Start at Main, while the application typically uses group inputs (`GI`) and group outputs (`GO`) for job number and status, in a main loop that dispatches routines.

**Universal Robots.** Typically uses configurable digital I/O and fieldbus registers read by a URScript/Polyscope program, or PLC-triggered program load/play via the Dashboard Server [verify the interface supported by your software version].

Exact signal names, indices and behavior vary by controller generation and software version; always consult the vendor's interface manual.

**Strengths:** Robot logic remains with the robot programmer, the PLC interface is small, and robot programs can be taught or tuned without a PLC change.

**Weaknesses:** Parameters (positions, offsets) have to live somewhere. Either they are hard-coded or taught on the robot, or you need Pattern 5.

### Pattern 4: Level and Pulse Handshakes

The simplest request/acknowledge handshake uses two signals per transaction.

1. PLC raises `Request` (level).
2. Robot performs the action and raises `Ack`/`Done`.
3. PLC drops `Request`.
4. Robot drops `Ack`/`Done`.

**Why a four-phase handshake?** Each side proves it saw the other's state change, so it tolerates unequal scan and interpreter cycle times. Pulse-based signals (for example, a 100 ms start pulse) are shorter but fail if the receiver polls more slowly than the pulse width.

**Rule of thumb:** a pulse must be longer than the slowest of (PLC scan, network update, robot signal-polling cycle), including jitter.

### Pattern 5: Mailbox / Command-Response with Structured Data

For anything beyond job numbers (offsets, pallet indices, part types, speeds), use a structured **mailbox** in the cyclic process image. Typically one UDT/struct is written by the PLC and another is written by the robot. Both are mapped into contiguous byte ranges.

**Sequence-counter echo handshake.** The PLC increments `CmdSeq` after the command data is stable. The robot echoes the received number in `AckSeq` when it accepts the command and in `DoneSeq` when it completes. The PLC knows a command is complete when `DoneSeq = CmdSeq`. This removes the stale-bit and clear-order races of level handshakes.

```mermaid
sequenceDiagram
    participant P as PLC
    participant R as Robot Controller
    P->>P: Write JobNo, Params
    P->>R: CmdSeq = n (after data stable)
    R->>R: Latch JobNo, Params
    R-->>P: AckSeq = n
    R->>R: Execute job
    R-->>P: Result = code
    R-->>P: DoneSeq = n (written last)
    P->>P: DoneSeq == CmdSeq, so read Result
    P->>P: Next command: CmdSeq = n+1
```

**Example data layout** (illustrative):

| Offset | Name | Type | Dir | Description |
| --- | --- | --- | --- | --- |
| 0 | `Ctrl.Enable` | BOOL | PLC→R | Enable remote operation |
| 0 | `Ctrl.Reset` | BOOL | PLC→R | Fault reset (edge) |
| 2 | `JobNo` | INT | PLC→R | Requested job |
| 4 | `CmdSeq` | UINT | PLC→R | Command sequence (0 = none) |
| 6 | `PlcHeartbeat` | UINT | PLC→R | Incrementing counter |
| 8 | `Param[0..5]` | REAL ×6 | PLC→R | Job parameters, such as X/Y/Z/A/B/C offsets |
| 0 | `Stat.Ready` | BOOL | R→PLC | Remote, drives on, no fault |
| 0 | `Stat.InAuto` | BOOL | R→PLC | Automatic mode |
| 0 | `Stat.Fault` | BOOL | R→PLC | Fault active |
| 2 | `AckSeq` | UINT | R→PLC | Last accepted command |
| 4 | `DoneSeq` | UINT | R→PLC | Last completed command |
| 6 | `Result` | INT | R→PLC | 0 = OK, otherwise error code |
| 8 | `ActiveJob` | INT | R→PLC | Job currently executing |
| 10 | `RobotHeartbeat` | UINT | R→PLC | Incrementing counter |
| 12 | `ErrorCode` | DINT | R→PLC | Controller error number |

**Example PLC-side handshake (IEC 61131-3 Structured Text):**

```iecst
TYPE UDT_PlcToRobot :
STRUCT
    Enable       : BOOL;
    Reset        : BOOL;
    JobNo        : INT;
    CmdSeq       : UINT;
    PlcHeartbeat : UINT;
    Param        : ARRAY[0..5] OF REAL;
END_STRUCT
END_TYPE

TYPE UDT_RobotToPlc :
STRUCT
    Ready          : BOOL;
    InAuto         : BOOL;
    Fault          : BOOL;
    AckSeq         : UINT;
    DoneSeq        : UINT;
    Result         : INT;
    ActiveJob      : INT;
    RobotHeartbeat : UINT;
    ErrorCode      : DINT;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_RobotJob
VAR_INPUT
    xExecute    : BOOL;           // rising edge starts a job
    iJobNo      : INT;
    tAckTimeout : TIME := T#2S;
    tDoneTimeout: TIME := T#60S;
END_VAR
VAR_IN_OUT
    stToRobot   : UDT_PlcToRobot;
    stFromRobot : UDT_RobotToPlc;
END_VAR
VAR_OUTPUT
    xBusy    : BOOL;
    xDone    : BOOL;
    xError   : BOOL;
    iErrorId : INT;               // 1 not ready, 2 ack timeout, 3 done timeout, 4 robot result <> 0
END_VAR
VAR
    eState   : INT := 0;
    rtExec   : R_TRIG;
    tonAck   : TON;
    tonDone  : TON;
    uiSeq    : UINT := 0;
END_VAR

rtExec(CLK := xExecute);
tonAck (IN := (eState = 30), PT := tAckTimeout);
tonDone(IN := (eState = 40), PT := tDoneTimeout);

CASE eState OF
    0:  // IDLE
        xBusy := FALSE;
        IF rtExec.Q THEN
            xDone := FALSE; xError := FALSE; iErrorId := 0;
            IF stFromRobot.Ready AND stFromRobot.InAuto AND NOT stFromRobot.Fault THEN
                eState := 20;
            ELSE
                iErrorId := 1; xError := TRUE; eState := 90;
            END_IF
        END_IF;

    20: // PUBLISH COMMAND (data first, then sequence number)
        xBusy := TRUE;
        stToRobot.JobNo := iJobNo;
        uiSeq := uiSeq + 1;
        IF uiSeq = 0 THEN uiSeq := 1; END_IF;   // 0 is reserved for "no command"
        stToRobot.CmdSeq := uiSeq;
        eState := 30;

    30: // WAIT FOR ACCEPTANCE
        IF stFromRobot.AckSeq = uiSeq THEN
            eState := 40;
        ELSIF tonAck.Q THEN
            iErrorId := 2; xError := TRUE; eState := 90;
        END_IF;

    40: // WAIT FOR COMPLETION
        IF stFromRobot.DoneSeq = uiSeq THEN
            IF stFromRobot.Result = 0 THEN
                xDone := TRUE; eState := 50;
            ELSE
                iErrorId := 4; xError := TRUE; eState := 90;
            END_IF;
        ELSIF tonDone.Q THEN
            iErrorId := 3; xError := TRUE; eState := 90;
        ELSIF stFromRobot.Fault THEN
            iErrorId := 4; xError := TRUE; eState := 90;
        END_IF;

    50: // DONE: hold until the caller drops xExecute
        xBusy := FALSE;
        IF NOT xExecute THEN eState := 0; END_IF;

    90: // ERROR: hold until the caller drops xExecute
        xBusy := FALSE;
        IF NOT xExecute THEN eState := 0; END_IF;
END_CASE;
```

**Example robot-side routine (ABB RAPID-style, illustrative):**



```
MODULE PlcInterface
    VAR num nLastSeq := 0;

    PROC main()
        VAR num nSeq;
        VAR num nJob;
        VAR num nResult;

        WHILE TRUE DO
            WaitUntil GInput(gi_CmdSeq) <> nLastSeq;
            nSeq := GInput(gi_CmdSeq);          ! read once, reuse the value
            IF nSeq <> 0 THEN
                nJob := GInput(gi_JobNo);       ! latch before acknowledging
                SetGO go_AckSeq, nSeq;
                nResult := RunJob(nJob);
                SetGO go_Result, nResult;       ! result before DoneSeq
                SetGO go_DoneSeq, nSeq;         ! DoneSeq is the valid marker
            ENDIF;
            nLastSeq := nSeq;
        ENDWHILE
    ENDPROC

    FUNC num RunJob(num job)
        TEST job
        CASE 1: Pick_Station_A; RETURN 0;
        CASE 2: Place_Station_B; RETURN 0;
        DEFAULT: RETURN 99;                      ! unknown job
        ENDTEST
    ENDFUNC
ENDMODULE
```

Other vendors implement the same logic with their own languages (KRL, Karel/TP, URScript, INFORM, and so on). The structure (latch, ack, execute, result, done) is vendor-independent. Behavior of group-signal atomicity across the fieldbus can vary by controller and configuration, which is why `DoneSeq` is written last and treated as the validity marker.

### Pattern 6: PLC-Centric Motion Control

The PLC (or a PC-based controller) runs the kinematics and motion planning, and the robot's drives are driven as axes or through a vendor-neutral interface.

**Variants**

- **Native PLC robotics libraries.** Examples include kinematic transformation packages in PC-based control platforms and robot-integration function libraries for specific PLC families. The robot's motion is commanded from PLC code using standardized motion blocks.
- **PLCopen Motion Control.** Part 4 of the PLCopen standard defines coordinated motion blocks (for example, linear and circular moves in Cartesian space) for kinematic groups [feature support varies by vendor library].
- **Robot as an axis group.** The controller exposes axis-level interfaces over a real-time fieldbus.

**Strengths:** One programming environment, one diagnostic surface, tight synchronization with conveyors, vision and other axes, and no separate robot dialect to maintain.

**Weaknesses:** Requires a supported combination of PLC and robot, so lock-in is higher. The robot's built-in application packages (for example, vendor welding or palletizing features) may not be usable. Safety certification of the combined system needs care.

### Pattern 7: Message-Based and Service Interfaces

For rich or less time-critical data, use a message channel in addition to (or instead of) cyclic I/O.

| Mechanism | Typical use | Notes |
| --- | --- | --- |
| **TCP/UDP sockets** | Vision results, offsets, recipe download | Define a framed message format (length, type, payload, checksum) and handle partial reads. |
| **OPC UA** | Cell-to-supervisory data, structured variables, methods | Supports typed information models. Robotics companion specifications exist [adoption by vendors varies]. |
| **Acyclic/explicit messaging** | Parameter read/write, diagnostics | PROFINET record data, EtherNet/IP explicit (Class 3/UCMM) messages. |
| **REST / web services** | Status, program control, configuration | Vendor-specific, for example controller web-service APIs. |
| **Streaming motion interfaces** | Real-time path corrections, external guidance | Vendor options such as external guided motion or real-time sensor interfaces. Needs hard timing budgets. |
| **MQTT** | Telemetry to IT systems | Not a control path. |

**Guideline:** use cyclic I/O for control-critical handshakes and state, and use message channels for bulk data and configuration. Never make a safety or interlock decision depend on a socket message.

### Pattern 8: Hybrid (Recommended Default for New Cells)

A pragmatic reference design combines:

1. **Hardwired/safety fieldbus** for E-stop, safeguarding and enabling.
2. **Cyclic mailbox** (Pattern 5) for commands, status, heartbeat and small parameters.
3. **Message channel** (Pattern 7) for vision data, recipes and diagnostics.
4. **Robot-resident routines** (Pattern 3 style) for motion detail.

### Mode, Ownership and Permissives

A frequent source of commissioning problems is ambiguity about who is in control. Define it explicitly.

```mermaid
stateDiagram-v2
    [*] --> LocalManual
    LocalManual --> LocalAuto: Key switch to Auto
    LocalAuto --> RemoteReady: Remote enabled and no faults
    RemoteReady --> RemoteRunning: Valid command from PLC
    RemoteRunning --> RemoteReady: Job complete
    RemoteRunning --> Faulted: Robot or PLC fault
    RemoteReady --> Faulted: Heartbeat lost
    Faulted --> LocalAuto: Reset and recovery
    LocalAuto --> LocalManual: Key switch to Manual
    RemoteRunning --> Held: Hold or cycle stop
    Held --> RemoteRunning: Resume
```

**Permissives the PLC should check before issuing a command**

- Robot in remote/external automatic mode, drives on, no active fault.
- Robot at a known safe position (home or in a "clear" zone) when required.
- Cell guarding closed and safety circuit healthy (read from the safety system, not assumed).
- Tool state known (gripper open/closed confirmed by sensors).
- No conflicting request from another station (shared-zone arbitration).

### Timing and Determinism

End-to-end latency from a PLC output change to the PLC seeing the robot's response is the sum of every stage in the loop. A simplified worst-case model:

$$T_{e2e}^{worst} = T_{scan} + RPI_{out} + T_{poll} + T_{exec} + RPI_{in} + T_{scan}$$

where $T_{scan}$ is the PLC scan time, $RPI_{out}$ and $RPI_{in}$ are the network update intervals in each direction, $T_{poll}$ is the robot's signal-polling or interpreter latency, and $T_{exec}$ is the time to process the request up to the point the status changes.

**Watchdog sizing.** For a heartbeat with period $T_{hb}$, choose a timeout $T_{wd}$ such that:

$$T_{wd} \ge k \cdot T_{hb}, \quad k \ge 3$$

and $T_{hb}$ itself must exceed the worst-case $T_{e2e}^{worst}$ plus jitter, otherwise a healthy link is reported as lost. The factor $k$ is a common engineering practice rather than a standard requirement; tune it to your network quality.

**Practical guidance**

- Do not build interlocks that depend on a single PLC scan seeing a short pulse from the robot.
- Keep PLC cycle time and network update interval consistent with the fastest handshake you need.
- Use consistent data blocks for related values (status plus error code).
- Measure real latency in commissioning (loop-back test) rather than trusting configured values, since actual behavior depends on controller load and configuration.

### Heartbeat, Watchdog and Fault Handling

**Heartbeat.** Each side increments a counter every $T_{hb}$. The peer declares the link lost if the counter does not change within $T_{wd}$.

**Define the safe reaction for each failure**

| Failure | PLC reaction | Robot reaction |
| --- | --- | --- |
| Robot heartbeat lost | Stop issuing commands, raise alarm, hold cell in safe state | Continue or stop current motion per configuration |
| PLC heartbeat lost | Alarm | Complete or stop motion safely, then drop `Ready` and refuse new commands |
| Command timeout | Abort the transaction, raise alarm, require operator acknowledgment | Abort at a safe point if cancel is supported |
| Robot fault | Interlock the cell, show error code | Fault state, wait for reset |
| Network disconnect | Treat as heartbeat loss | Fieldbus-fault reaction configured in the controller |

**Recovery design.** Define what happens on restart. The robot may be mid-program and out of home position, and the PLC may have lost its state. Provide a recovery handshake such as `RequestHome`, `RecoverToSafe` or `AbortJob`, and keep the PLC's state machine restartable from any state.

**Error reporting.** Return a structured result: a numeric code (cell-defined) plus the robot controller's native error number, and map them to HMI text in the PLC. Avoid a single generic fault bit.

### Safety Integration

Safety is a separate concern from the functional handshake.

- **Hardwired safety.** E-stop and guard-interlock circuits wired to the robot's dedicated safety inputs, typically dual-channel.
- **Safety fieldbus.** PROFIsafe (over PROFINET), CIP Safety (over EtherNet/IP) and Fail Safe over EtherCAT (FSoE) carry safety data on the same cable as standard data, using a certified protocol layer. Both PLC and robot controller must support the same safety protocol.
- **Safety functions on the robot.** Safe speed, safe zones, safe tool orientation and so on are configured in the robot's safety controller and validated per the applicable standards (for example, ISO 10218 for industrial robots and ISO 13849 / IEC 62061 for safety control systems).
- **Rules.** Never use a standard (non-safety) signal to implement a protective function. Never let the PLC's functional "Enable" bypass a safety circuit. Treat "robot in safe position" signals used as safety inputs as safety-rated.

Safety design requires a documented risk assessment and competent validation; this reference is not a substitute for it.

### Protocol Selection Guide

| Need | Suggested pattern |
| --- | --- |
| Few operations, tiny budget, retrofit | Hardwired I/O (Pattern 1) |
| Standard cell, one PLC family, reuse robot programs | Fieldbus I/O with job select (Patterns 2 and 3) |
| Parameterized tasks, offsets, diagnostics | Mailbox with sequence echo (Pattern 5) |
| Vision-guided picking | Mailbox for control plus message channel for poses (Patterns 5 and 7) |
| Tight multi-axis synchronization, single engineering tool | PLC-centric motion (Pattern 6) |
| IT/MES integration | OPC UA or message channel at the cell supervisor, not directly into robot motion |

### Design Guidelines and Anti-Patterns

**Guidelines**

- Version the interface: include an interface revision field in the mailbox and verify it on connect.
- Keep one writer per signal or struct. Never let both sides write the same bit.
- Write data before the command trigger, and write the result before the done marker.
- Prefer sequence-echo over bit-clear races for anything beyond trivial handshakes.
- Reserve a value (such as 0) for "no command" and an error range for unknown commands.
- Document byte layout, endianness, units (mm vs. m, degrees vs. radians) and coordinate frames in one interface specification.
- Provide simulation/bypass modes in both controllers for commissioning.

**Anti-patterns**

- Using a fault or "busy" bit with no timeout on the waiting side.
- Relying on pulses shorter than the update cycle.
- Reusing bits inside a word for both directions or both owners.
- Mixing safety and functional signals in the same group.
- Encoding positions as scaled integers without documenting the scale factor and frame.
- Hard-coding robot programs by index with no unknown-job error response.
- Treating configured update times as measured performance.

### Commissioning and Testing

1. **Configuration check.** Load the correct GSDML/EDS/ESI, device names/IP addresses, and verify the process image sizes match on both sides.
2. **Signal loop-back.** Toggle each bit and group from one side, confirm on the other, including byte order and word order with known test values.
3. **Single-step handshake test.** Run the mailbox sequence manually using force tables or a test HMI page.
4. **Fault injection.** Pull the network cable, stop the heartbeat, trigger a robot fault mid-job, and verify the documented reactions.
5. **Timing measurement.** Record worst-case round-trip time over a representative production run.
6. **Soak test.** Run thousands of cycles and watch for sequence-counter rollover, stale-data errors and drifting timeouts.
7. **Offline/virtual commissioning.** Use PLC simulation and the robot vendor's offline simulator or a digital twin to test logic before hardware is available [fidelity of simulated fieldbus behavior varies by tool].

### Cybersecurity Considerations

- Segment the cell network (for example, per IEC 62443 zones and conduits) and limit routable access to the robot controller.
- Disable unused services (web servers, FTP, remote-control ports) on the robot controller.
- Where available, use secured variants of protocols (OPC UA security modes, CIP Security) and restrict who can load programs or change I/O configuration.
- Treat all message-channel inputs as untrusted: validate lengths, ranges and job numbers before acting.

**Conclusion**

Robot-to-PLC integration is fundamentally interface design. The most robust cells keep safety on a certified path, use cyclic I/O for state and handshakes, use a sequence-echo mailbox for parameterized commands, add message channels only for bulk or non-critical data, and enforce heartbeats, timeouts and defined recovery behavior on both sides. Choosing the simplest pattern that satisfies the data, timing and maintenance requirements minimizes commissioning risk and long-term cost.

**Related Topics**

- PROFINET, EtherNet/IP and EtherCAT device configuration (GSDML, EDS, ESI)
- Functional safety for robot cells (ISO 10218, ISO 13849, PROFIsafe, CIP Safety, FSoE)
- PLCopen Motion Control and kinematic function blocks
- OPC UA companion specifications for robotics
- Vision-guided robotics data exchange and frame calibration
- Virtual commissioning and digital twins for robot cells
- Cell-level state machines (ISA-88 / PackML)
- Industrial network security (IEC 62443)
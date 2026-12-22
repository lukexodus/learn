## Collaborative Robot Integration


### Overview

A **collaborative robot (cobot)** is an industrial manipulator designed so that, with the correct safety configuration and risk assessment, it can work in a shared space with people without a conventional guard fence. A **PLC** (Programmable Logic Controller) normally acts as the cell-level coordinator. It sequences the machine, handles process I/O, and exchanges commands and status with the cobot controller.

The cobot is not "safe" by itself. Safety is a property of the **complete application**: robot, end-effector, workpiece, layout, speeds, and the human tasks performed nearby. Integration therefore covers three parallel concerns:

1. **Functional integration**: communication, handshakes, data scaling, and sequencing between PLC and cobot.
2. **Safety integration**: safety functions, safety-rated signals, validation, and risk assessment.
3. **Lifecycle integration**: commissioning, diagnostics, cybersecurity, and maintenance.

**Key Points**

- Collaborative operation is defined by the application, not by the robot's marketing label.
- The PLC and the cobot each own different parts of the sequence. The interface between them must be explicitly specified (who commands, who acknowledges, what happens on failure).
- Safety signals must stay separate from standard process data unless a certified safety protocol (for example PROFIsafe, CIP Safety, FSoE) carries them.
- Behavior, signal names, and limits vary by vendor, model, and firmware version. Always confirm against the manufacturer's documentation.

### Collaborative Operation Modes

Robot safety standards (ISO 10218 and, historically, ISO/TS 15066) define four collaborative operating modes. Several can be combined in one application.

| Mode | Abbreviation | Principle | Typical PLC / safety-system role |
| --- | --- | --- | --- |
| Safety-rated monitored stop | SMS | Robot stops when a person enters the collaborative space and stays stopped (power available) until the person leaves | Safety PLC or scanner outputs a safeguard-stop signal to the cobot; the standard PLC handles restart logic |
| Hand guiding | HG | Operator moves the robot by hand through a guiding device with an enabling device and E-stop | PLC gates the mode (for example, only in teach or setup state); the safety function itself stays in the cobot safety controller |
| Speed and separation monitoring | SSM | Robot speed is reduced or the robot stops according to the measured distance to a person | Safety scanner zones switch cobot safety parameter sets or trigger stops; PLC adapts cycle behavior |
| Power and force limiting | PFL | Contact is allowed, but forces and pressures stay below biomechanical limits | Mostly configured inside the cobot safety controller; PLC supplies speed or payload context |

### Integration Architectures

There are several ways to divide responsibility between the PLC and the cobot controller.

**1. PLC as cell master, cobot as intelligent peripheral (most common).**

The PLC sends commands such as a job number, target index, and enable. The cobot runs pre-programmed routines and reports status. This is the simplest option to maintain and works with any cobot brand.

**2. Cobot as cell master, PLC as I/O peripheral.**

The cobot program drives the sequence and the PLC handles surrounding machinery (conveyors, door locks, fixtures). This is common for small cells with a single robot.

**3. Peer-to-peer or hybrid.**

Both controllers hold part of the sequence and synchronize through a handshake. This is common in machine tending, where the CNC or machine PLC and the cobot alternate control.

**4. PLC-native robot motion.**

Some PLC platforms run kinematics directly (for example PLCopen motion Part 4, vendor kinematics libraries, or robot integrator libraries). Path planning then lives in the PLC and the robot is a servo mechanism. This offers tight synchronization with conveyors and other axes, but it depends on the robot vendor exposing a real-time interface and on the PLC vendor supporting it.

**5. Vertical integration through OPC UA.**

The OPC UA Robotics companion specification (OPC 40010-1) standardizes how robot controllers expose state, axes, and tools to higher-level clients. Typical use is monitoring and supervisory commands rather than hard real-time control.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Cobot Cell Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="450" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Cobot Cell Architecture (svg_diagram)</text>
<rect x="100" y="40" width="170" height="50" rx="6" fill="#e8f0fe" stroke="#3a5ba0" />
<text x="185" y="70" text-anchor="middle" fill="#1a1a1a">HMI / SCADA</text>
<rect x="480" y="40" width="170" height="50" rx="6" fill="#e8f0fe" stroke="#3a5ba0" />
<text x="565" y="70" text-anchor="middle" fill="#1a1a1a">MES / OPC UA Client</text>
<rect x="290" y="150" width="170" height="56" rx="6" fill="#dff5e1" stroke="#2f7d3a" />
<text x="375" y="173" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Standard PLC</text>
<text x="375" y="190" text-anchor="middle" fill="#1a1a1a">(cell sequencing)</text>
<rect x="560" y="150" width="190" height="56" rx="6" fill="#fde2e2" stroke="#b02a2a" />
<text x="655" y="173" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Safety PLC / Controller</text>
<text x="655" y="190" text-anchor="middle" fill="#1a1a1a">(safety functions)</text>
<rect x="30" y="285" width="150" height="50" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="105" y="307" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Cobot Controller</text>
<text x="105" y="323" text-anchor="middle" fill="#1a1a1a">+ Arm</text>
<rect x="230" y="285" width="150" height="50" rx="6" fill="#efe6fa" stroke="#6a45a0" />
<text x="305" y="315" text-anchor="middle" fill="#1a1a1a">Vision System</text>
<rect x="430" y="285" width="150" height="50" rx="6" fill="#fde2e2" stroke="#b02a2a" />
<text x="505" y="307" text-anchor="middle" fill="#1a1a1a">Laser Scanner /</text>
<text x="505" y="323" text-anchor="middle" fill="#1a1a1a">Light Curtain</text>
<rect x="630" y="285" width="150" height="50" rx="6" fill="#fde2e2" stroke="#b02a2a" />
<text x="705" y="307" text-anchor="middle" fill="#1a1a1a">E-Stop / Enabling</text>
<text x="705" y="323" text-anchor="middle" fill="#1a1a1a">Devices</text>
<rect x="30" y="380" width="150" height="46" rx="6" fill="#fff4d6" stroke="#a07a00" />
<text x="105" y="407" text-anchor="middle" fill="#1a1a1a">Gripper / Tool I/O</text>
<line x1="330" y1="150" x2="230" y2="90" stroke="#3a5ba0" stroke-width="2" />
<line x1="420" y1="150" x2="520" y2="90" stroke="#3a5ba0" stroke-width="2" />
<line x1="340" y1="206" x2="115" y2="285" stroke="#2f7d3a" stroke-width="2" />
<text x="50" y="245" fill="#1a1a1a" font-size="11">PROFINET / EtherNet/IP /</text>
<text x="50" y="259" fill="#1a1a1a" font-size="11">EtherCAT / Modbus TCP</text>
<line x1="375" y1="206" x2="320" y2="285" stroke="#6a45a0" stroke-width="2" />
<line x1="460" y1="178" x2="560" y2="178" stroke="#2f7d3a" stroke-width="2" />
<text x="510" y="170" text-anchor="middle" fill="#1a1a1a" font-size="11">non-safety data</text>
<line x1="640" y1="206" x2="520" y2="285" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<line x1="700" y1="206" x2="705" y2="285" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<path d="M 600 206 L 600 268 L 60 268 L 60 285" fill="none" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<text x="430" y="262" text-anchor="middle" fill="#1a1a1a" font-size="11">safety path: PROFIsafe / CIP Safety / FSoE or hardwired dual-channel</text>
<line x1="105" y1="335" x2="105" y2="380" stroke="#a07a00" stroke-width="2" />
<text x="115" y="362" fill="#1a1a1a" font-size="11">tool I/O</text>
<line x1="250" y1="415" x2="290" y2="415" stroke="#2f7d3a" stroke-width="2" />
<text x="300" y="419" fill="#1a1a1a" font-size="11">solid = standard communication</text>
<line x1="250" y1="437" x2="290" y2="437" stroke="#b02a2a" stroke-width="2" stroke-dasharray="6,4" />
<text x="300" y="441" fill="#1a1a1a" font-size="11">dashed = safety-rated signals</text>
</svg>

### Communication Interfaces

| Interface | Typical use | Determinism | Notes (typical, varies by device) |
| --- | --- | --- | --- |
| Discrete digital I/O | Start, stop, job select, simple handshakes | Hardware-fast | Simple and robust, but limited signal count; each bit needs wiring |
| PROFINET (RT) | Cyclic process data exchange with Siemens-style PLCs | Cyclic, typically 1 to 10 ms | Requires a GSDML file and a unique device name |
| EtherNet/IP (implicit I/O) | Cyclic data with Rockwell-style PLCs | Cyclic, typically 5 to 20 ms | Requires an EDS file; assembly instances define data layout |
| EtherCAT | Tight coupling with motion-centric PLC platforms | Cyclic, often 1 ms or faster | Requires an ESI file; often used when the PLC runs motion |
| Modbus TCP | Simple register exchange | Polled, non-deterministic | Easy to implement, but no built-in handshake semantics |
| OPC UA | Supervisory commands, diagnostics, data logging | Non-real-time | Useful for MES and analytics; apply security policies |
| Vendor socket or RTDE-style interfaces | Rich telemetry and scripting | Vendor-dependent | Useful for pose streaming; check the vendor's documented rates |
| Safety fieldbus (PROFIsafe, CIP Safety, FSoE) | Safety signals over standard network cabling | Safety-rated with watchdog | Needs a safety-capable PLC and a certified device |

### Process Data Design

A well-designed interface is **small, explicit, and handshake-based**. Avoid "level-triggered" commands whose meaning depends on timing.

**Example: Process image layout (illustrative)**

PLC to Cobot (outputs):

| Byte | Type | Signal | Notes |
| --- | --- | --- | --- |
| 0.0 | BOOL | Enable | Request cobot readiness |
| 0.1 | BOOL | Start | Resume or start program |
| 0.2 | BOOL | Pause | Pause program |
| 0.3 | BOOL | ResetFault | Edge-triggered |
| 0.4 | BOOL | JobStrobe | Handshake: command valid |
| 0.5 | BOOL | JobDoneAck | Handshake: done received |
| 0.7 | BOOL | Heartbeat | Toggled by PLC |
| 2 to 3 | INT | JobId | Routine to execute |
| 4 to 5 | INT | TargetIdx | Pallet slot or fixture index |
| 6 to 9 | DINT | OffsetX | 0.01 mm units |
| 10 to 13 | DINT | OffsetY | 0.01 mm units |
| 14 to 17 | DINT | OffsetZ | 0.01 mm units |
| 18 to 21 | DINT | OffsetRz | 0.001 degree units |
| 22 to 23 | INT | SpeedOverride | Percent |

Cobot to PLC (inputs):

| Byte | Type | Signal | Notes |
| --- | --- | --- | --- |
| 0.0 | BOOL | Ready | Powered, brakes released, idle |
| 0.1 | BOOL | Running | Program executing |
| 0.2 | BOOL | Paused | Program paused |
| 0.3 | BOOL | ProtectiveStop | Safeguard or contact stop active |
| 0.4 | BOOL | Fault | Non-recoverable without reset |
| 0.5 | BOOL | JobAck | Handshake: command accepted |
| 0.6 | BOOL | JobDone | Handshake: job completed |
| 0.7 | BOOL | HeartbeatEcho | Mirrors PLC heartbeat |
| 1.0 | BOOL | ReducedMode | Reduced-speed safety configuration active |
| 1.1 | BOOL | HandGuiding | Freedrive active |
| 2 to 3 | INT | ActiveJobId | Currently running routine |
| 4 to 5 | INT | FaultCode | Vendor or custom code |

**Key Points for data design**

- Use **scaled integers** (for example 0.01 mm) rather than REAL when the fieldbus or module has endianness or float-format ambiguity. Some interfaces handle REAL natively; confirm per device.
- Pose conventions differ between vendors (rotation vector versus Euler angle sets, units, frame definitions). Document the convention for every pose exchanged.
- Write data first, then assert the strobe in a **later scan**, so the cobot never samples the strobe before the data.
- Never encode safety functions in standard process-image bits.

### Handshake and State Machine

The PLC and cobot exchange commands through a four-phase (request, acknowledge, complete, acknowledge) handshake. Every signal is released after the partner confirms it, which makes the exchange tolerant of scan-time differences and brief communication glitches.

```mermaid
sequenceDiagram
    participant PLC
    participant COBOT
    PLC->>COBOT: Write JobId and TargetIdx
    PLC->>COBOT: JobStrobe = 1
    COBOT->>PLC: JobAck = 1 (job accepted)
    PLC->>COBOT: JobStrobe = 0
    COBOT->>PLC: JobAck = 0
    Note over COBOT: Executing motion
    COBOT->>PLC: JobDone = 1
    PLC->>COBOT: JobDoneAck = 1
    COBOT->>PLC: JobDone = 0
    PLC->>COBOT: JobDoneAck = 0
```

The cobot's own operating states should be reflected in the status word so the PLC can make decisions without guessing.

```mermaid
stateDiagram-v2
    [*] --> PowerOff
    PowerOff --> Idle: Power on and brake release
    Idle --> Running: Start and job accepted
    Running --> Idle: Job done
    Running --> ProtectiveStop: Safeguard or contact
    ProtectiveStop --> Running: Cleared and resume
    Running --> Fault: Error
    ProtectiveStop --> Fault: Unrecoverable
    Fault --> Idle: Reset
```

### PLC Programming Pattern

**Example**

The following IEC 61131-3 Structured Text implements the data types, a heartbeat watchdog, a job-execution function block using the four-phase handshake, and a palletizing sequence. Process-image mapping syntax is vendor-specific; `stCmd` and `stSts` are assumed to be mapped to the cobot's output and input modules.

```pascal
TYPE E_JobStep :
(
    STEP_IDLE := 0,
    STEP_SEND := 10,
    STEP_STROBE := 15,
    STEP_WAIT_ACK := 20,
    STEP_WAIT_ACK_CLEAR := 30,
    STEP_WAIT_DONE := 40,
    STEP_WAIT_DONE_CLEAR := 50,
    STEP_COMPLETE := 90,
    STEP_ERROR := 99
);
END_TYPE

TYPE E_JobError :
(
    JE_NONE := 0,
    JE_NOT_READY := 1,
    JE_ACK_TIMEOUT := 2,
    JE_DONE_TIMEOUT := 3,
    JE_COBOT_FAULT := 4,
    JE_COMM_LOST := 5
);
END_TYPE

TYPE ST_CobotCmd :
STRUCT
    bEnable      : BOOL;
    bStart       : BOOL;
    bPause       : BOOL;
    bResetFault  : BOOL;
    bJobStrobe   : BOOL;
    bJobDoneAck  : BOOL;
    bHeartbeat   : BOOL;
    iJobId       : INT;
    iTargetIdx   : INT;
    diOffsetX    : DINT;   // 0.01 mm
    diOffsetY    : DINT;   // 0.01 mm
    diOffsetZ    : DINT;   // 0.01 mm
    diOffsetRz   : DINT;   // 0.001 deg
    iSpeedOvr    : INT;    // percent
END_STRUCT
END_TYPE

TYPE ST_CobotSts :
STRUCT
    bReady          : BOOL;
    bRunning        : BOOL;
    bPaused         : BOOL;
    bProtectiveStop : BOOL;
    bFault          : BOOL;
    bJobAck         : BOOL;
    bJobDone        : BOOL;
    bHeartbeatEcho  : BOOL;
    bReducedMode    : BOOL;
    bHandGuiding    : BOOL;
    iActiveJobId    : INT;
    iFaultCode      : INT;
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_CobotHeartbeat
VAR_INPUT
    bEcho    : BOOL;
    tToggle  : TIME := T#500MS;
    tTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    bHeartbeat : BOOL;
    bCommOk    : BOOL;
END_VAR
VAR
    tonToggle    : TON;
    tonWatch     : TON;
    bEchoPrev    : BOOL;
    bEchoChanged : BOOL;
END_VAR

// Generate a toggling heartbeat
tonToggle(IN := NOT tonToggle.Q, PT := tToggle);
IF tonToggle.Q THEN
    bHeartbeat := NOT bHeartbeat;
END_IF

// Watchdog: the echo must change at least once per tTimeout
bEchoChanged := (bEcho <> bEchoPrev);
bEchoPrev    := bEcho;
tonWatch(IN := NOT bEchoChanged, PT := tTimeout);
bCommOk := NOT tonWatch.Q;
```

```pascal
FUNCTION_BLOCK FB_CobotJob
VAR_INPUT
    bExecute     : BOOL;
    iJobId       : INT;
    iTargetIdx   : INT;
    bCommOk      : BOOL;
    tAckTimeout  : TIME := T#2S;
    tDoneTimeout : TIME := T#30S;
END_VAR
VAR_IN_OUT
    stCmd : ST_CobotCmd;
    stSts : ST_CobotSts;
END_VAR
VAR_OUTPUT
    bBusy  : BOOL;
    bDone  : BOOL;
    bError : BOOL;
    eError : E_JobError;
END_VAR
VAR
    eStep   : E_JobStep := STEP_IDLE;
    rtExec  : R_TRIG;
    tonAck  : TON;
    tonDone : TON;
END_VAR

rtExec(CLK := bExecute);

// Release the block once Execute has dropped after completion or error
IF NOT bExecute AND (eStep = STEP_COMPLETE OR eStep = STEP_ERROR) THEN
    bDone  := FALSE;
    bError := FALSE;
    eError := JE_NONE;
    eStep  := STEP_IDLE;
END_IF

// Timers: the done timer restarts after a protective stop is cleared
tonAck(IN := (eStep = STEP_WAIT_ACK), PT := tAckTimeout);
tonDone(IN := (eStep = STEP_WAIT_DONE) AND NOT stSts.bProtectiveStop,
        PT := tDoneTimeout);

// Global supervision while a job is active
IF bBusy THEN
    IF stSts.bFault THEN
        stCmd.bJobStrobe  := FALSE;
        stCmd.bJobDoneAck := FALSE;
        eError := JE_COBOT_FAULT;
        bError := TRUE;
        bBusy  := FALSE;
        eStep  := STEP_ERROR;
    ELSIF NOT bCommOk THEN
        stCmd.bJobStrobe  := FALSE;
        stCmd.bJobDoneAck := FALSE;
        eError := JE_COMM_LOST;
        bError := TRUE;
        bBusy  := FALSE;
        eStep  := STEP_ERROR;
    END_IF
END_IF

CASE eStep OF

    STEP_IDLE:
        IF rtExec.Q THEN
            bDone  := FALSE;
            bError := FALSE;
            eError := JE_NONE;
            IF stSts.bReady AND NOT stSts.bProtectiveStop
               AND NOT stSts.bFault AND bCommOk THEN
                bBusy := TRUE;
                eStep := STEP_SEND;
            ELSE
                eError := JE_NOT_READY;
                bError := TRUE;
                eStep  := STEP_ERROR;
            END_IF
        END_IF

    STEP_SEND:
        // Write data first; assert the strobe in the next scan
        stCmd.iJobId     := iJobId;
        stCmd.iTargetIdx := iTargetIdx;
        eStep := STEP_STROBE;

    STEP_STROBE:
        stCmd.bJobStrobe := TRUE;
        eStep := STEP_WAIT_ACK;

    STEP_WAIT_ACK:
        IF stSts.bJobAck THEN
            stCmd.bJobStrobe := FALSE;
            eStep := STEP_WAIT_ACK_CLEAR;
        ELSIF tonAck.Q THEN
            stCmd.bJobStrobe := FALSE;
            eError := JE_ACK_TIMEOUT;
            bError := TRUE;
            bBusy  := FALSE;
            eStep  := STEP_ERROR;
        END_IF

    STEP_WAIT_ACK_CLEAR:
        IF NOT stSts.bJobAck THEN
            eStep := STEP_WAIT_DONE;
        END_IF

    STEP_WAIT_DONE:
        IF stSts.bJobDone THEN
            stCmd.bJobDoneAck := TRUE;
            eStep := STEP_WAIT_DONE_CLEAR;
        ELSIF tonDone.Q THEN
            eError := JE_DONE_TIMEOUT;
            bError := TRUE;
            bBusy  := FALSE;
            eStep  := STEP_ERROR;
        END_IF

    STEP_WAIT_DONE_CLEAR:
        IF NOT stSts.bJobDone THEN
            stCmd.bJobDoneAck := FALSE;
            bDone := TRUE;
            bBusy := FALSE;
            eStep := STEP_COMPLETE;
        END_IF

    STEP_COMPLETE:
        ; // Wait for Execute to drop

    STEP_ERROR:
        ; // Wait for Execute to drop; fault reset is handled elsewhere

END_CASE
```

```pascal
PROGRAM PRG_Palletizing
VAR
    stCmd   : ST_CobotCmd;   // mapped to cobot output image
    stSts   : ST_CobotSts;   // mapped from cobot input image
    fbHb    : FB_CobotHeartbeat;
    fbPick  : FB_CobotJob;
    fbPlace : FB_CobotJob;
    iStep   : INT := 0;
    iPalletIdx : INT := 1;
    bPartPresent : BOOL;     // from conveyor sensor
    bPalletFull  : BOOL;
    bAlarmReset  : BOOL;
    diVisX, diVisY, diVisRz : DINT;  // vision correction, scaled integers
END_VAR
VAR CONSTANT
    cPalletSlots : INT := 12;
    cJobPick  : INT := 1;
    cJobPlace : INT := 2;
END_VAR

fbHb(bEcho := stSts.bHeartbeatEcho);
stCmd.bHeartbeat := fbHb.bHeartbeat;
stCmd.bEnable    := TRUE;

CASE iStep OF
    0:  // Wait for part and free pallet slot
        IF bPartPresent AND NOT bPalletFull AND stSts.bReady THEN
            stCmd.diOffsetX  := diVisX;
            stCmd.diOffsetY  := diVisY;
            stCmd.diOffsetRz := diVisRz;
            iStep := 10;
        END_IF

    10: // Pick job
        IF fbPick.bDone THEN
            iStep := 20;
        END_IF

    20: // Place job
        IF fbPlace.bDone THEN
            iPalletIdx := iPalletIdx + 1;
            IF iPalletIdx > cPalletSlots THEN
                bPalletFull := TRUE;
                iPalletIdx  := 1;
            END_IF
            iStep := 0;
        END_IF

    900: // Fault: wait for operator reset and cobot readiness
        IF bAlarmReset AND stSts.bReady THEN
            iStep := 0;
        END_IF
END_CASE

fbPick(bExecute := (iStep = 10), iJobId := cJobPick, iTargetIdx := 0,
       bCommOk := fbHb.bCommOk, stCmd := stCmd, stSts := stSts);
fbPlace(bExecute := (iStep = 20), iJobId := cJobPlace, iTargetIdx := iPalletIdx,
        bCommOk := fbHb.bCommOk, stCmd := stCmd, stSts := stSts);

IF fbPick.bError OR fbPlace.bError THEN
    iStep := 900;
END_IF
```

**Output**

An illustrative timing trace of one successful job (values are examples; real timings depend on network cycle time, PLC scan time, and cobot program latency):

| Time (s) | PLC action | Cobot status | Job FB step |
| --- | --- | --- | --- |
| 0.000 | Execute rises | Ready = 1 | IDLE to SEND |
| 0.010 | JobId and TargetIdx written | Ready = 1 | STROBE |
| 0.020 | JobStrobe = 1 | Ready = 1 | WAIT_ACK |
| 0.045 | JobStrobe = 0 | JobAck = 1 | WAIT_ACK_CLEAR |
| 0.070 | Waiting | JobAck = 0, Running = 1 | WAIT_DONE |
| 4.200 | JobDoneAck = 1 | JobDone = 1 | WAIT_DONE_CLEAR |
| 4.230 | JobDoneAck = 0 | JobDone = 0 | COMPLETE (Done = 1) |

**Key Points**

- The block remains tolerant of a protective stop during motion. The done timer restarts after the stop clears rather than aborting the job [Inference: whether this is the desired policy depends on the process; some applications should abort and re-home instead].
- Strobes are released on timeout and on faults, so stale commands cannot trigger unintended motion after recovery.
- Fault reset and restart logic belong to a supervised sequence, not to this block, so that restart conditions can be tied to operator action and a safety-rated reset.

### Safety Integration

#### Governing Standards

| Standard | Relevance |
| --- | --- |
| ISO 12100 | General risk assessment and risk reduction methodology |
| ISO 10218-1 and ISO 10218-2 | Safety requirements for industrial robots (robot and integration/application). The 2025 editions are reported to incorporate collaborative-operation requirements previously published in ISO/TS 15066; verify the edition applicable to your project and jurisdiction |
| ISO/TS 15066 | Collaborative robot guidance, including biomechanical limit values for PFL (technical specification; its status relative to the newer ISO 10218 editions should be confirmed) |
| ISO 13849-1 and IEC 62061 | Functional safety design of safety-related control functions (performance level or SIL) |
| ISO 13855 and ISO 13857 | Positioning of safeguards relative to approach speeds and safety distances |
| IEC 60204-1 | Electrical equipment of machines, including emergency stop |
| IEC 62443 | Industrial cybersecurity |
| ANSI/RIA R15.06 and RIA TR R15.806 | North American adoption of ISO 10218 and guidance for testing collaborative applications |

Regional legal frameworks (for example the EU Machinery Directive and its successor Machinery Regulation) define how these standards are applied for conformity. Confirm the regulation currently in force for your region.

#### Safety Functions and Signal Mapping

| Function | Typical trigger | Cobot-side input or output | Standard PLC role |
| --- | --- | --- | --- |
| Emergency stop | E-stop button | Dual-channel E-stop input | Monitors status only |
| Safeguard stop | Scanner zone breach, light curtain, door | Dual-channel safeguard-stop input | Observes stop state; handles resume logic |
| Reduced mode | Person detected in a warning zone | Reduced-mode input switches safety parameter set | Adjusts cycle expectations |
| Enabling device | Three-position switch in teach or hand guiding | Enabling input | Gates teach modes |
| Safety-rated outputs | Cobot in reduced mode, stopped, or in zone | Dual-channel safety outputs | May use them for lamps or interlocks |
| Safety parameter checksum | Configuration integrity | Reported by controller | Logs or verifies checksum after changes |

**Key Points**

- Cobot safety controllers commonly offer safety-rated limits on joint position, TCP speed, TCP force, momentum, and power, plus configurable safety planes. A typical rating is performance level d, category 3, but this varies by vendor and model.
- A standard PLC output **must not** be the only means of stopping the robot for a safety purpose.
- Changes to safety parameters usually require a new validation and a recorded configuration checksum.

#### Speed and Separation Monitoring Distance

The minimum protective separation distance can be expressed as follows (simplified form based on the ISO 13855 and ISO/TS 15066 approach):

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where:

- $S_h = v_h \cdot (T_r + T_s)$ is the distance the human travels during the system reaction and robot stopping times
- $S_r = v_r \cdot T_r$ is the distance the robot travels during the reaction time
- $S_s$ is the robot's stopping distance
- $C$ is the intrusion distance, covering reach into the detection zone before detection
- $Z_d$ is the sensor position uncertainty
- $Z_r$ is the robot position uncertainty

**Example**

Illustrative values only (not for design use):

| Parameter | Value |
| --- | --- |
| Human approach speed $v_h$ | 1.6 m/s |
| Reaction time $T_r$ | 0.1 s |
| Robot stopping time $T_s$ | 0.2 s |
| Robot speed toward person $v_r$ | 0.5 m/s |
| Stopping distance $S_s$ | 0.05 m |
| Intrusion distance $C$ | 0.12 m |
| $Z_d$ | 0.10 m |
| $Z_r$ | 0.05 m |

$$S_h = 1.6 \cdot (0.1 + 0.2) = 0.48 \text{ m}$$



$$S_r = 0.5 \cdot 0.1 = 0.05 \text{ m}$$



$$S_p = 0.48 + 0.05 + 0.05 + 0.12 + 0.10 + 0.05 = 0.85 \text{ m}$$

**Output**

The scanner's protective field must trigger when a person is at least 0.85 m from the hazard under these assumptions. Real values must come from measured stopping data, the sensor's certified specifications, and the standard edition in use.

#### Power and Force Limiting Speed Estimate

For transient contact between a robot and a body region, the maximum permissible relative speed can be estimated as:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{k \cdot \mu}}$$

with the two-body reduced mass:

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}, \qquad M = \frac{m_R}{2} + m_L$$

where $F_{max}$ is the permissible force for the body region, $k$ is that region's effective spring constant, $m_H$ is the effective mass of the human body region, $m_R$ is the robot's moving mass, and $m_L$ is the payload mass.

**Example**

Illustrative values only: $F_{max} = 140$ N, $k = 75000$ N/m, $m_H = 2.0$ kg, $m_R = 6$ kg, $m_L = 2$ kg.

$$M = \frac{6}{2} + 2 = 5 \text{ kg}$$



$$\mu = \left(\frac{1}{2.0} + \frac{1}{5}\right)^{-1} = 1.43 \text{ kg}$$



$$v_{rel,max} = \frac{140}{\sqrt{75000 \cdot 1.43}} \approx 0.43 \text{ m/s}$$

Actual body-region limits come from the biomechanical tables in the applicable standard, and compliance is verified by **measurement** with a calibrated force and pressure measuring device, not by calculation alone. Sharp tools, pinch points, and rigid or heavy workpieces can make PFL unachievable regardless of the calculated speed.

#### Zone-Based Speed Control Pattern

A common SSM-style implementation uses a safety laser scanner with multiple fields connected to a safety controller:

| Zone | Condition | Safety controller action | Standard PLC behavior |
| --- | --- | --- | --- |
| Outer warning | Person approaching | Signals cobot reduced mode | Slows conveyor feed; shows HMI notice |
| Inner protective | Person within the protective separation distance | Safeguard stop to cobot | Waits; sequence holds |
| Clear | No person | Restores full-speed safety set | Resumes after restart condition |

The restart behavior (automatic or manual reset) is a **risk-assessment decision**. Automatic restart after a safeguard stop is only permissible where the assessment supports it.

### Hand Guiding and Teaching

Hand guiding lets an operator physically move the arm to teach waypoints. Integration points include:

- A **guiding device** near the end-effector with an enabling device and an E-stop within reach.
- Safety-rated monitored speed during guiding.
- The PLC placing the cell in a defined **teach state**: conveyors inhibited, automatic cycle disabled, and the mode visible on the HMI.
- Stored waypoints are managed by the cobot program, but the PLC passes only job IDs and offsets. This keeps robot positions out of the PLC and avoids duplicate sources of truth.

### Vision, Tooling, and Peripheral Integration

| Peripheral | Common connection | Integration notes |
| --- | --- | --- |
| Electric gripper | Tool I/O (digital or serial) or fieldbus | Use position and grip-detect feedback, not just open/close commands; account for gripper force in the PFL assessment |
| Vacuum gripper | Digital I/O | Monitor vacuum level; hazards remain if a part drops |
| Force/torque sensor | Tool communication or fieldbus | Enables compliance and insertion tasks; do not treat it as a safety function unless certified |
| Vision system | Ethernet to PLC or to cobot | Camera calibration and hand-eye transformation must be documented; send corrections as offsets in a defined frame |
| Conveyor or fixture | PLC I/O | Interlock with cobot job states so that motion cannot start while a fixture is moving |

**Key Points**

- Decide whether vision corrections are applied by the PLC (passed as offsets) or inside the cobot program (cobot reads the camera). Keep one owner.
- Validate frame definitions after any mechanical change to camera or fixture positions.

### Throughput and Cycle Time

Collaborative speed limits reduce throughput relative to a fenced industrial robot. A simple estimate is:

$$T_c = T_{pick} + T_{transfer} + T_{place} + T_{return}$$



$$\text{Throughput} = \frac{3600}{T_c} \text{ parts/hour}$$

**Example**

A 0.6 m transfer each way with 0.8 s pick and 0.8 s place:

| TCP speed | $T_{transfer}$ | $T_{return}$ | $T_c$ | Throughput |
| --- | --- | --- | --- | --- |
| 0.25 m/s | 2.4 s | 2.4 s | 6.4 s | 562.5 parts/h |
| 0.50 m/s | 1.2 s | 1.2 s | 4.0 s | 900 parts/h |

This ignores acceleration limits and blending, and is only a first approximation. The speed actually permitted by the risk assessment is the governing value.

### Commissioning Workflow

1. **Risk assessment first.** Identify tasks, hazards, contact scenarios, tool and workpiece hazards, and chosen collaborative modes.
2. **Network configuration.** Install the device description file (GSDML, EDS, or ESI), assign the device name or IP address, and verify cyclic data exchange.
3. **Process image verification.** Force each status bit from the cobot and each command bit from the PLC, and confirm byte order, scaling, and bit positions.
4. **Handshake testing.** Test normal operation, plus timeout and fault injection (cable pulled, cobot powered down, protective stop mid-motion).
5. **Safety configuration.** Set safety parameters, record checksums, and wire and verify safety inputs and outputs, including test pulses where applicable.
6. **Safety function verification.** Verify each function (stop distance measurement, zone switching, reduced mode, E-stop) against its design value.
7. **Collaborative validation.** For PFL, measure contact force and pressure at representative body regions and speeds; for SSM, measure actual stopping distance and system reaction time.
8. **Documentation and release.** Record the risk assessment, configuration checksums, validation results, and operating instructions, and apply the required conformity process.

### Diagnostics and Fault Handling

- Map cobot fault codes to PLC alarm texts so operators see actionable messages.
- Distinguish **protective stops** (recoverable, expected in collaborative work) from **faults** (require reset or intervention) in the status word.
- Log protective-stop counts. Frequent stops indicate layout or parameter issues and degrade OEE.
- Define a **recovery procedure**: which jobs may be resumed, which require homing, and who may authorize restart.
- Provide a **watchdog** (heartbeat) in both directions, so loss of either controller is detected and the safe state is defined.

### Cybersecurity

- Place the cobot on the cell's control network segment behind a firewall or industrial DMZ.
- Disable unused services and ports on the cobot controller (remote scripting, file transfer, web interfaces) when they are not needed.
- Use authenticated, encrypted OPC UA connections for supervisory access.
- Protect the safety configuration with passwords and lock it after validation; log any change.
- Apply a defined patch and backup procedure. Firmware updates can change behavior, so re-verify interface and safety functions after updates.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating "cobot" as "no risk assessment needed" | Non-compliant, potentially unsafe cell | Perform and document a full application risk assessment |
| Ignoring end-effector and workpiece hazards | Injury from sharp or heavy payloads | Include tool and workpiece in the assessment; use shields or limit speeds |
| Level-triggered commands without handshake | Missed or duplicated jobs | Use the four-phase handshake |
| Mismatched units or frames | Collisions or missed picks | Document units, frames, and rotation conventions per signal |
| Strobe asserted in the same cycle as data | Cobot reads stale data | Delay the strobe by one scan |
| No heartbeat | Silent communication loss | Implement bidirectional watchdog |
| Automatic restart without assessment | Unexpected motion near people | Define restart logic from the risk assessment |
| Changing the payload or tool without updating cobot settings | Wrong force and speed limits, invalid validation | Control changes; revalidate after any payload or tool change |
| Relying on calculated limits only | Non-verified contact forces | Measure with a calibrated device |

### Conclusion

Successful collaborative robot integration combines a clean, handshake-based PLC interface with a risk-driven safety design. The PLC sequences the process and supervises communication, the cobot executes motions and enforces its safety-rated limits, and a safety controller or certified safety network joins the safeguards to the robot. Validation through measurement, not assumption, confirms that the finished application behaves as intended. Behavior, parameters, and standards editions vary by vendor and jurisdiction, so always verify against current manufacturer documentation and applicable regulations.

**Related Topics**

- Risk assessment methodology for robotic applications (ISO 12100)
- Safety PLC programming and safety function design (ISO 13849-1, IEC 62061)
- PROFIsafe, CIP Safety, and FSoE safety protocols
- OPC UA Robotics companion specification (OPC 40010-1)
- PLCopen motion control for robotics and kinematics libraries
- Machine vision calibration and hand-eye transformation
- Safety laser scanner configuration and zone design
- Force and pressure measurement for collaborative validation
- Mobile manipulators and AMR-cobot integration
- Industrial network segmentation and IEC 62443 security
- Digital twin and offline simulation of cobot cells
- OEE tracking and predictive maintenance for robotic cells
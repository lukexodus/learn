## Device Faceplate Blocks for Motors, Valves, and Drives


### Overview

A **device faceplate block** is a standardized PLC function block (FB) that fully encapsulates the control, interlocking, supervision, and operator interaction logic of one field device class (a motor, a valve, or a variable frequency drive) and exposes a standardized data interface that an HMI **faceplate** (a pop-up operator screen) can bind to directly.

The term has two halves that must be designed together:

| Half | Location | Role |
| --- | --- | --- |
| **Device block** | PLC | Executes the logic, owns the outputs, produces status and alarms |
| **Faceplate** | HMI/SCADA | Displays the device state and lets the operator send commands, change modes, and edit parameters |
| **Interface structures** | Shared contract | UDTs/structs (Cmd, Cfg, Sts, Interlock) that both halves agree on |

Because every motor, valve, and drive in the plant uses the same block and the same faceplate, operators see one consistent behavior and engineers maintain one library. This is sometimes called a **control module** in ISA-88 terminology, or a *typical* or *device object* in vendor libraries.

### Role in a Layered Program Architecture

```mermaid
flowchart TD
    HMI[HMI Faceplate: operator commands and status display] <--> DB[Device Interface Structures: Cmd, Cfg, Sts]
    SEQ[Sequence / Equipment Module] --> DB
    DB <--> FB[Device Faceplate Block: FB_Motor, FB_Valve, FB_Drive]
    INT[Interlocks and Permissives] --> FB
    FB --> MAP[I/O Mapping Layer]
    MAP --> IO[Physical I/O and Fieldbus]
    IO --> MAP
    MAP --> FB
    FB --> ALM[Alarm and Event Generation]
```

The device block sits between the **requesters** (operator, sequence, automatic control) and the **hardware mapping layer**. It arbitrates requests, applies safety interlocks, drives outputs, and reports status.

### Core Design Principles

- **Single owner of outputs.** The device block is the only code that writes the device's output. All other code submits *requests*.
- **Request arbitration.** Operator, sequence, and automatic requests are resolved inside the block according to the active mode.
- **Interlocks always win.** Safety and process interlocks override any request and force the device to a safe state.
- **Standardized interface.** Every device of the same class uses identical Cmd/Cfg/Sts structures, so one faceplate serves all instances.
- **Fail-safe defaults.** On fault, loss of feedback, or invalid configuration, the device goes to a defined safe state (for example a motor stops, a spring-return valve returns to its fail position).
- **No hidden dependencies.** All inputs arrive through the interface, not through direct references to global tags.

### Control Modes and Request Arbitration

Most faceplate blocks implement a small, uniform mode model:

| Mode | Source of start/stop or open/close requests | Typical use |
| --- | --- | --- |
| **Manual** (HMI) | Operator buttons on the faceplate | Operator takes direct control |
| **Auto** | Sequence or process logic | Normal production operation |
| **Maintenance / Local** | Local selector or maintenance override | Commissioning, repair, jogging |
| **Out of Service** | None; device is disabled | Equipment removed from operation |

Interlock handling remains active in every mode except where a documented, authorized bypass exists (see *Interlocks and Bypass* below).

```mermaid
stateDiagram-v2
    [*] --> Manual
    Manual --> Auto : Operator selects Auto and no fault
    Auto --> Manual : Operator selects Manual
    Manual --> Maintenance : Maintenance selected
    Auto --> Maintenance : Maintenance selected
    Maintenance --> Manual : Maintenance cleared
    Manual --> OutOfService : OOS selected (device stopped)
    Auto --> OutOfService : OOS selected (device stopped)
    OutOfService --> Manual : OOS cleared
```

Mode changes that alter output behavior should be restricted to safe conditions (for example, switching to Out of Service only while the device is stopped). Exact policy is a project decision.

### Standardized Interface Structures

#### Shared Types

```iecst
TYPE E_DevMode :
(
    Manual       := 0,
    Auto         := 1,
    Maintenance  := 2,
    OutOfService := 3
);
END_TYPE

TYPE E_DevState :
(
    Stopped  := 0,
    Starting := 1,
    Running  := 2,
    Stopping := 3,
    Faulted  := 4,
    Disabled := 5
);
END_TYPE
```

#### Command Structure (HMI and Sequence to Device)

```iecst
TYPE ST_DevCmd :
STRUCT
    // Operator (HMI) requests
    bHmiStart    : BOOL;
    bHmiStop     : BOOL;
    bHmiReset    : BOOL;
    eHmiModeReq  : E_DevMode;
    bHmiModeSet  : BOOL;       // Pulse to apply eHmiModeReq

    // Automatic (sequence / control logic) requests
    bAutoStart   : BOOL;       // Level-type request: TRUE = run
    bAutoStop    : BOOL;

    // Speed command (drives only, engineering units)
    rHmiSpeedSP  : REAL;
    rAutoSpeedSP : REAL;
END_STRUCT
END_TYPE
```

HMI commands are normally momentary: the HMI sets a bit and the PLC block must detect the rising edge and clear (acknowledge) the bit. Without this, a stuck command bit can re-trigger on the next scan or mode change.

#### Configuration Structure

```iecst
TYPE ST_MotorCfg :
STRUCT
    tStartTimeout   : TIME := T#3S;
    tStopTimeout    : TIME := T#3S;
    bHasRunFeedback : BOOL := TRUE;
    bHasOverload    : BOOL := TRUE;
    bHasLocalSel    : BOOL := FALSE;
    nMaxStartsPerHr : UINT := 6;
    bAutoResetEn    : BOOL := FALSE;   // Fault auto-reset permitted
END_STRUCT
END_TYPE
```

#### Status Structure (Device to HMI)

```iecst
TYPE ST_DevSts :
STRUCT
    eMode         : E_DevMode;
    eState        : E_DevState;
    bRunning      : BOOL;
    bFault        : BOOL;
    bWarning      : BOOL;
    bInterlocked  : BOOL;
    nFaultCode    : UINT;
    nWarnCode     : UINT;
    nInterlockBits: DWORD;       // Which interlock conditions are active
    rActualSpeed  : REAL;        // Drives only
    udiRunSecs    : UDINT;
    udiStartCount : UDINT;
END_STRUCT
END_TYPE
```

Keeping `nFaultCode` and `nInterlockBits` in the status lets the HMI display *why* a device is not running without needing separate tags.

### Motor Faceplate Block

A motor block typically handles a contactor-started (DOL) motor with optional run feedback, overload, and local selector.

#### Behavior Summary

1. Resolve the request according to mode (Manual uses HMI, Auto uses sequence).
2. Gate the request through interlocks and permissives.
3. Drive the output command.
4. Supervise feedback: fail-to-start and fail-to-stop timers.
5. Latch faults; require a reset command to clear them.
6. Accumulate run hours and start count.

#### Example Implementation

```iecst
FUNCTION_BLOCK FB_MotorDevice
VAR_INPUT
    stCfg         : ST_MotorCfg;
    bInterlockOK  : BOOL;        // TRUE = process permissives satisfied
    bSafetyOK     : BOOL;        // TRUE = safety circuit healthy (reported, not bypassed)
    bRunFeedback  : BOOL;
    bOverloadOK   : BOOL;        // TRUE = overload healthy
END_VAR
VAR_IN_OUT
    stCmd         : ST_DevCmd;   // IN_OUT so the block can acknowledge pulse commands
END_VAR
VAR_OUTPUT
    bRunCmd       : BOOL;
    stSts         : ST_DevSts;
END_VAR
VAR
    eMode         : E_DevMode := E_DevMode.Manual;
    bRunReq       : BOOL;
    bLatchedFlt   : BOOL;
    nFault        : UINT;
    fbStartTmr    : TON;
    fbStopTmr     : TON;
    fbRunSecs     : TON;
    fbHmiStartEdge: R_TRIG;
    fbHmiStopEdge : R_TRIG;
    fbHmiRstEdge  : R_TRIG;
    fbRunCmdEdge  : R_TRIG;
    udiStarts     : UDINT;
    udiRunSecs    : UDINT;
END_VAR

// ---- Edge detection on momentary HMI commands ----
fbHmiStartEdge(CLK := stCmd.bHmiStart);
fbHmiStopEdge (CLK := stCmd.bHmiStop);
fbHmiRstEdge  (CLK := stCmd.bHmiReset);

// ---- Mode selection (only while stopped for OOS) ----
IF stCmd.bHmiModeSet THEN
    IF stCmd.eHmiModeReq <> E_DevMode.OutOfService OR NOT bRunCmd THEN
        eMode := stCmd.eHmiModeReq;
    END_IF
    stCmd.bHmiModeSet := FALSE;      // Acknowledge pulse
END_IF

// ---- Request arbitration ----
CASE eMode OF
    E_DevMode.Manual, E_DevMode.Maintenance:
        IF fbHmiStartEdge.Q THEN
            bRunReq := TRUE;
        ELSIF fbHmiStopEdge.Q THEN
            bRunReq := FALSE;
        END_IF

    E_DevMode.Auto:
        bRunReq := stCmd.bAutoStart AND NOT stCmd.bAutoStop;

    E_DevMode.OutOfService:
        bRunReq := FALSE;
END_CASE

// Acknowledge HMI pulses
stCmd.bHmiStart := FALSE;
stCmd.bHmiStop  := FALSE;

// ---- Interlock gating: interlocks always override requests ----
IF NOT bInterlockOK OR NOT bSafetyOK OR bLatchedFlt THEN
    bRunReq := FALSE;
END_IF

bRunCmd := bRunReq;

// ---- Feedback supervision ----
fbStartTmr(IN := bRunCmd AND NOT bRunFeedback AND stCfg.bHasRunFeedback,
           PT := stCfg.tStartTimeout);
fbStopTmr (IN := NOT bRunCmd AND bRunFeedback AND stCfg.bHasRunFeedback,
           PT := stCfg.tStopTimeout);

IF fbStartTmr.Q THEN
    bLatchedFlt := TRUE; nFault := 1;
ELSIF fbStopTmr.Q THEN
    bLatchedFlt := TRUE; nFault := 2;
ELSIF stCfg.bHasOverload AND NOT bOverloadOK THEN
    bLatchedFlt := TRUE; nFault := 3;
END_IF

IF bLatchedFlt THEN
    bRunCmd := FALSE;
    bRunReq := FALSE;
END_IF

// ---- Fault reset ----
IF fbHmiRstEdge.Q AND (NOT stCfg.bHasOverload OR bOverloadOK) THEN
    bLatchedFlt := FALSE;
    nFault := 0;
END_IF
stCmd.bHmiReset := FALSE;

// ---- Statistics ----
fbRunCmdEdge(CLK := bRunCmd);
IF fbRunCmdEdge.Q THEN
    udiStarts := udiStarts + 1;
END_IF
fbRunSecs(IN := bRunCmd AND (bRunFeedback OR NOT stCfg.bHasRunFeedback), PT := T#1S);
IF fbRunSecs.Q THEN
    udiRunSecs := udiRunSecs + 1;
    fbRunSecs(IN := FALSE);          // Restart the 1 s interval
END_IF

// ---- Status ----
stSts.eMode          := eMode;
stSts.bRunning       := bRunCmd AND (bRunFeedback OR NOT stCfg.bHasRunFeedback);
stSts.bFault         := bLatchedFlt;
stSts.nFaultCode     := nFault;
stSts.bInterlocked   := NOT bInterlockOK OR NOT bSafetyOK;
stSts.udiStartCount  := udiStarts;
stSts.udiRunSecs     := udiRunSecs;

IF eMode = E_DevMode.OutOfService THEN
    stSts.eState := E_DevState.Disabled;
ELSIF bLatchedFlt THEN
    stSts.eState := E_DevState.Faulted;
ELSIF bRunCmd AND NOT stSts.bRunning THEN
    stSts.eState := E_DevState.Starting;
ELSIF stSts.bRunning THEN
    stSts.eState := E_DevState.Running;
ELSIF NOT bRunCmd AND bRunFeedback THEN
    stSts.eState := E_DevState.Stopping;
ELSE
    stSts.eState := E_DevState.Stopped;
END_IF
```

Notes on this sketch:

- Run-hour accumulation here counts one-second ticks in a simplified way; production code often uses a system clock or a dedicated runtime accumulator, and accuracy depends on how consistently the block is called.
- `nMaxStartsPerHr` and `bAutoResetEn` are declared in the configuration but not enforced above; a production block adds a rolling start-count window and an auto-reset retry counter.
- Behavior of timers when a block is skipped (not called) varies by platform, so the block must be called every scan.

**Output** (illustrative trace in Auto mode, with run feedback arriving 1.2 s after the command and a 3 s start timeout):

| Time | bAutoStart | bInterlockOK | bRunCmd | bRunFeedback | eState |
| --- | --- | --- | --- | --- | --- |
| 0.0 s | FALSE | TRUE | FALSE | FALSE | Stopped |
| 1.0 s | TRUE | TRUE | TRUE | FALSE | Starting |
| 2.2 s | TRUE | TRUE | TRUE | TRUE | Running |
| 6.0 s | TRUE | FALSE | FALSE | TRUE | Stopping |
| 6.5 s | TRUE | FALSE | FALSE | FALSE | Stopped |

### Valve Faceplate Block

Valves differ from motors in that position matters, so the interface and supervision are different.

#### Common Valve Types

| Type | Outputs | Feedback | Fail position |
| --- | --- | --- | --- |
| On/off, single solenoid, spring return | 1 | Optional open/closed limits | Spring defines (open or closed) |
| On/off, double solenoid | 2 (open, close) | Open/closed limits | Holds last position |
| Motorized (actuator) | Open drive, close drive | Open/closed limits, torque switches | Holds last position |
| Modulating (control valve) | Analog position command | Analog position feedback | Positioner defines |

A single **FB_ValveDevice** can cover on/off variants through configuration, while a modulating valve usually deserves its own template because its signal structure differs [Inference: this follows the general guideline to split blocks when I/O structure genuinely differs].

#### Valve Configuration and Status

```iecst
TYPE ST_ValveCfg :
STRUCT
    tTravelTimeOpen  : TIME := T#10S;
    tTravelTimeClose : TIME := T#10S;
    bHasOpenLimit    : BOOL := TRUE;
    bHasClosedLimit  : BOOL := TRUE;
    bSingleSolenoid  : BOOL := TRUE;   // TRUE = one output, de-energize returns to rest
    bFailOpen        : BOOL := FALSE;  // Rest position when de-energized (single solenoid)
END_STRUCT
END_TYPE

TYPE E_ValvePos :
(
    Unknown   := 0,
    Closed    := 1,
    Opening   := 2,
    Open      := 3,
    Closing   := 4,
    Discrepancy := 5      // Limits disagree (both active) or position lost
);
END_TYPE
```

#### Valve Logic Concepts

- **Position determination.** Derive `E_ValvePos` from the limit switches and the active command. Both limits TRUE at once is a **discrepancy** (wiring or switch fault).
- **Travel-time supervision.** After an open command, the open limit must arrive within `tTravelTimeOpen`; otherwise raise a fault.
- **Command arbitration.** Same Manual/Auto/Maintenance model as motors.
- **Fail-safe handling.** For a single-solenoid, spring-return valve, the safe state is de-energized output. The block must not hold the output energized when an interlock or fault is active.

```iecst
FUNCTION_BLOCK FB_ValveDevice
VAR_INPUT
    stCfg         : ST_ValveCfg;
    bInterlockOK  : BOOL;
    bLimitOpen    : BOOL;
    bLimitClosed  : BOOL;
END_VAR
VAR_IN_OUT
    stCmd         : ST_DevCmd;   // bHmiStart = Open request, bHmiStop = Close request
END_VAR
VAR_OUTPUT
    bOpenOut      : BOOL;
    bCloseOut     : BOOL;
    ePos          : E_ValvePos;
    bFault        : BOOL;
    nFaultCode    : UINT;
END_VAR
VAR
    eMode         : E_DevMode := E_DevMode.Manual;
    bOpenReq      : BOOL;
    fbOpenTmr     : TON;
    fbCloseTmr    : TON;
    fbOpenEdge    : R_TRIG;
    fbCloseEdge   : R_TRIG;
    fbResetEdge   : R_TRIG;
    bLatchedFlt   : BOOL;
END_VAR

fbOpenEdge (CLK := stCmd.bHmiStart);
fbCloseEdge(CLK := stCmd.bHmiStop);
fbResetEdge(CLK := stCmd.bHmiReset);

// ---- Arbitration (Manual/Auto shown; other modes omitted for brevity) ----
IF eMode = E_DevMode.Auto THEN
    bOpenReq := stCmd.bAutoStart;
ELSE
    IF fbOpenEdge.Q THEN
        bOpenReq := TRUE;
    ELSIF fbCloseEdge.Q THEN
        bOpenReq := FALSE;
    END_IF
END_IF
stCmd.bHmiStart := FALSE;
stCmd.bHmiStop  := FALSE;

// ---- Interlock: fail to the configured safe position ----
IF NOT bInterlockOK OR bLatchedFlt THEN
    bOpenReq := stCfg.bFailOpen;
END_IF

// ---- Outputs ----
IF stCfg.bSingleSolenoid THEN
    bOpenOut  := bOpenReq;
    bCloseOut := FALSE;
ELSE
    bOpenOut  := bOpenReq;
    bCloseOut := NOT bOpenReq;
END_IF

// ---- Travel-time supervision ----
fbOpenTmr (IN := bOpenReq AND NOT bLimitOpen AND stCfg.bHasOpenLimit,
           PT := stCfg.tTravelTimeOpen);
fbCloseTmr(IN := NOT bOpenReq AND NOT bLimitClosed AND stCfg.bHasClosedLimit,
           PT := stCfg.tTravelTimeClose);

IF fbOpenTmr.Q THEN
    bLatchedFlt := TRUE; nFaultCode := 11;       // Failed to open
ELSIF fbCloseTmr.Q THEN
    bLatchedFlt := TRUE; nFaultCode := 12;       // Failed to close
ELSIF bLimitOpen AND bLimitClosed THEN
    bLatchedFlt := TRUE; nFaultCode := 13;       // Limit discrepancy
END_IF

// ---- Reset ----
IF fbResetEdge.Q THEN
    bLatchedFlt := FALSE;
    nFaultCode := 0;
END_IF
stCmd.bHmiReset := FALSE;

bFault := bLatchedFlt;

// ---- Position status ----
IF bLimitOpen AND bLimitClosed THEN
    ePos := E_ValvePos.Discrepancy;
ELSIF bLimitOpen THEN
    ePos := E_ValvePos.Open;
ELSIF bLimitClosed THEN
    ePos := E_ValvePos.Closed;
ELSIF bOpenReq THEN
    ePos := E_ValvePos.Opening;
ELSIF NOT bOpenReq THEN
    ePos := E_ValvePos.Closing;
ELSE
    ePos := E_ValvePos.Unknown;
END_IF
```

In this sketch the block treats the `bFailOpen` flag as the target position while interlocked or faulted. Whether a fault should drive a valve to its fail position or hold position is a process-safety decision, so the policy should come from the project's design basis, not from the template default. The mode-change handling shown for the motor is omitted here for brevity.

### Drive (VFD) Faceplate Block

A drive block extends the motor concept with speed control, drive-specific status, and a communication interface to the drive.

#### Interface Differences

| Aspect | Contactor motor | VFD / drive |
| --- | --- | --- |
| Start/stop | Contactor output | Control word via fieldbus or hardwired run command |
| Speed | None | Setpoint (rpm, Hz, or %) and actual speed |
| Feedback | Aux contact | Status word, actual speed, current, fault code |
| Faults | Overload, feedback timeout | Drive fault codes, communication loss |
| Extra parameters | Timeouts | Min/max speed, ramp times, direction |

#### Speed Setpoint Handling

The block selects the speed source by mode, clamps it, and optionally rate-limits it before sending to the drive:

$$SP_{out} = \min\left(SP_{max},\ \max\left(SP_{min},\ SP_{request}\right)\right)$$

where $SP_{request}$ comes from the HMI in Manual or from the process logic in Auto. If the drive's own ramp handles acceleration, the PLC may send the clamped value directly; if the PLC implements the ramp, the per-scan step is:

$$\Delta SP_{scan} = \frac{SP_{max} - SP_{min}}{t_{ramp}} \cdot T_{scan}$$

with $t_{ramp}$ the configured ramp time and $T_{scan}$ the elapsed time since the previous block call. Using a fixed scan-time assumption is a simplification; measure the actual elapsed time or call the block from a periodic task.

```iecst
TYPE ST_DriveCfg :
STRUCT
    rSpeedMin        : REAL := 0.0;      // Engineering units (for example Hz)
    rSpeedMax        : REAL := 50.0;
    tStartTimeout    : TIME := T#10S;
    tCommLossTimeout : TIME := T#2S;
    bPlcRamp         : BOOL := FALSE;
    tRamp            : TIME := T#10S;
END_STRUCT
END_TYPE

TYPE ST_DriveIO :
STRUCT
    // Control word bits sent to the drive (layout is drive/profile specific)
    bRunCmd      : BOOL;
    bResetCmd    : BOOL;
    rSpeedSP     : REAL;
    // Status from the drive
    bReady       : BOOL;
    bRunning     : BOOL;
    bDriveFault  : BOOL;
    nDriveFault  : UINT;
    rActualSpeed : REAL;
    bCommOK      : BOOL;
END_STRUCT
END_TYPE
```

The bit layout of control and status words depends on the drive manufacturer and communication profile (for example a standard drive profile versus a vendor-specific one). Consult the drive's documentation; a mapping layer should translate between the drive's raw words and `ST_DriveIO` so the device block stays hardware-independent.

```iecst
FUNCTION_BLOCK FB_DriveDevice
VAR_INPUT
    stCfg        : ST_DriveCfg;
    bInterlockOK : BOOL;
    stDriveIn    : ST_DriveIO;       // Status values received from the drive
END_VAR
VAR_IN_OUT
    stCmd        : ST_DevCmd;
END_VAR
VAR_OUTPUT
    stDriveOut   : ST_DriveIO;       // Command values to send to the drive
    stSts        : ST_DevSts;
END_VAR
VAR
    eMode        : E_DevMode := E_DevMode.Manual;
    bRunReq      : BOOL;
    rSpeedReq    : REAL;
    rSpeedLimited: REAL;
    fbStartTmr   : TON;
    fbCommTmr    : TON;
    fbHmiStartEdge : R_TRIG;
    fbHmiStopEdge  : R_TRIG;
    fbHmiRstEdge   : R_TRIG;
    bLatchedFlt  : BOOL;
    nFault       : UINT;
END_VAR

fbHmiStartEdge(CLK := stCmd.bHmiStart);
fbHmiStopEdge (CLK := stCmd.bHmiStop);
fbHmiRstEdge  (CLK := stCmd.bHmiReset);

// ---- Arbitration ----
IF eMode = E_DevMode.Auto THEN
    bRunReq   := stCmd.bAutoStart AND NOT stCmd.bAutoStop;
    rSpeedReq := stCmd.rAutoSpeedSP;
ELSE
    IF fbHmiStartEdge.Q THEN bRunReq := TRUE;
    ELSIF fbHmiStopEdge.Q THEN bRunReq := FALSE;
    END_IF
    rSpeedReq := stCmd.rHmiSpeedSP;
END_IF
stCmd.bHmiStart := FALSE;
stCmd.bHmiStop  := FALSE;

// ---- Interlock, comm, and fault gating ----
fbCommTmr(IN := NOT stDriveIn.bCommOK, PT := stCfg.tCommLossTimeout);

IF NOT bInterlockOK OR bLatchedFlt OR fbCommTmr.Q THEN
    bRunReq := FALSE;
END_IF

// ---- Clamp speed (guard against inverted limits) ----
IF stCfg.rSpeedMax <= stCfg.rSpeedMin THEN
    bLatchedFlt := TRUE; nFault := 30;       // Invalid configuration
    rSpeedLimited := 0.0;
ELSE
    rSpeedLimited := MIN(stCfg.rSpeedMax, MAX(stCfg.rSpeedMin, rSpeedReq));
END_IF

// ---- Drive commands ----
stDriveOut.bRunCmd  := bRunReq AND stDriveIn.bReady;
stDriveOut.rSpeedSP := rSpeedLimited;

// ---- Supervision ----
fbStartTmr(IN := stDriveOut.bRunCmd AND NOT stDriveIn.bRunning,
           PT := stCfg.tStartTimeout);

IF stDriveIn.bDriveFault THEN
    bLatchedFlt := TRUE; nFault := 100 + stDriveIn.nDriveFault;  // Drive-originated fault
ELSIF fbCommTmr.Q THEN
    bLatchedFlt := TRUE; nFault := 31;                            // Communication loss
ELSIF fbStartTmr.Q THEN
    bLatchedFlt := TRUE; nFault := 32;                            // Drive failed to run
END_IF

// ---- Reset ----
stDriveOut.bResetCmd := fbHmiRstEdge.Q AND bLatchedFlt;
IF fbHmiRstEdge.Q AND NOT stDriveIn.bDriveFault THEN
    bLatchedFlt := FALSE;
    nFault := 0;
END_IF
stCmd.bHmiReset := FALSE;

// ---- Status ----
stSts.eMode        := eMode;
stSts.bRunning     := stDriveIn.bRunning;
stSts.bFault       := bLatchedFlt;
stSts.nFaultCode   := nFault;
stSts.rActualSpeed := stDriveIn.rActualSpeed;
stSts.bInterlocked := NOT bInterlockOK;
```

Several details deserve attention in real systems:

- **Stop method.** A drive may stop by ramp-down, coast, or quick stop. Expose this as a configuration item and document how it maps to the drive's parameters.
- **Safe torque off / safety functions.** The block may *report* the state of a hardwired or safety-rated stop, but it must not substitute for it. Safety functions belong in the safety program or hardware, not in standard logic.
- **Drive fault codes.** Offset the drive's native code into a reserved range (as shown with `100 + code`) so the HMI can distinguish PLC-originated and drive-originated faults [Inference: the offset scheme is a design convention, not a standard].
- **Communication loss.** Decide whether a communication timeout should stop the drive or let it continue on its last setpoint, and configure the drive's own communication-fault behavior to match.

### Interlocks and Bypass

Interlocks prevent a device from operating under unsafe or damaging conditions (for example, a pump running dry or a valve opening against a closed discharge).

| Concept | Description |
| --- | --- |
| **Permissive** | Condition required *before* start (for example suction valve open) |
| **Interlock** | Condition that must stay true *while running*; loss stops the device |
| **Trip** | Interlock loss that latches a fault requiring reset |
| **Bypass** | Authorized, logged override of a specific interlock |

Recommended practices:

- Present interlocks as a bit-field (`nInterlockBits`) so each condition can be named on the faceplate.
- Keep **safety** interlocks (personnel and equipment protection, e-stop) out of the bypass mechanism; they belong in the safety system.
- If bypass of process interlocks is allowed, require a privileged action, time-limit it, display it prominently, and log it. [Inference: these safeguards reflect common industrial practice rather than one governing standard; follow the site's operating procedures.]

```iecst
// Example: building a named interlock bit-field in the calling program
dwInterlocks := 0;
IF NOT Map_SuctionValveOpen  THEN dwInterlocks := dwInterlocks OR 16#0001; END_IF
IF Map_TankLevelLowLow       THEN dwInterlocks := dwInterlocks OR 16#0002; END_IF
IF Map_DischargePressureHigh THEN dwInterlocks := dwInterlocks OR 16#0004; END_IF

bInterlockOK := (dwInterlocks AND NOT dwBypassMask) = 0;
```

The faceplate can then decode each bit to display, for example, "Suction valve not open".

### Alarm and Event Generation

Each device block should raise a consistent set of alarms tied to its fault codes.

| Alarm source | Example condition | Typical priority |
| --- | --- | --- |
| Fail to start | No feedback within timeout | High |
| Fail to stop | Feedback persists after stop | High |
| Overload / drive fault | Protection device tripped | High |
| Position discrepancy (valve) | Both limits active | Medium |
| Communication loss (drive) | Heartbeat or bus status lost | High |
| Warning (start limit near) | Starts per hour approaching limit | Low |

Alarm handling guidelines:

- Generate alarms from **status bits** in the device structure so the HMI/SCADA alarm engine can subscribe by tag.
- Use a **shared fault-code table** so alarm texts are defined once.
- Include the device instance name and area in alarm metadata.
- Avoid chattering alarms by latching faults in the block and using on-delay or hysteresis for analog-derived conditions.

### HMI Faceplate Design Considerations

The PLC block and the faceplate form one deliverable. Typical faceplate pages:

| Page | Contents |
| --- | --- |
| **Overview** | State, mode, running/stopped/fault indication, primary start/stop (open/close) controls |
| **Interlocks** | List of interlock and permissive conditions with active/inactive indication |
| **Configuration** | Timeouts, limits, feature options (access restricted) |
| **Maintenance** | Run hours, start count, counters, maintenance mode controls |
| **Trends / Alarms** | Linked historical data and alarm history |

Design rules that improve usability and safety:

- **Consistent layout and symbols** across all device types.
- **Role-based access.** Commands, mode changes, bypasses, and configuration edits require appropriate privilege levels.
- **Command confirmation** for hazardous actions (for example start of large equipment), as defined by site standards.
- **Show state, not only commands.** Display "why": interlock active, fault code, mode.
- **Momentary command handling.** The HMI writes a pulse; the PLC detects the edge and clears the bit. Document which side clears it and how a lost acknowledgment is handled.

```mermaid
sequenceDiagram
    participant Op as Operator
    participant H as HMI Faceplate
    participant D as Cmd Structure (PLC memory)
    participant B as FB_MotorDevice
    participant F as Field Device
    Op->>H: Press Start
    H->>D: bHmiStart := TRUE
    B->>D: Detect rising edge, read bHmiStart
    B->>D: Clear bHmiStart (acknowledge)
    B->>B: Arbitrate mode, check interlocks
    B->>F: bRunCmd := TRUE
    F-->>B: Run feedback
    B->>D: Update stSts (Running)
    D-->>H: Status refresh
    H-->>Op: Display Running
```

### Implementation Patterns Across Platforms

Names and mechanisms vary by vendor, and behavior may vary by software version, so confirm details in the platform documentation.

| Platform | Device block mechanism | Faceplate binding |
| --- | --- | --- |
| IEC 61131-3 / CODESYS-style | `FUNCTION_BLOCK` in a library with UDT interface | Visualization frames or SCADA bound to instance structures |
| Siemens TIA Portal | FB with instance DB or multi-instance; PLC data types; library types | WinCC faceplates (faceplate types with tag interface to PLC data types) |
| Rockwell Studio 5000 Logix | Add-On Instruction with Cmd/Cfg/Sts UDT parameters | FactoryTalk View Global Objects or add-on graphics tied to the AOI tag structure |
| Others | Vendor "typical" or "control module" libraries | Vendor HMI faceplate libraries |

When adopting a vendor-supplied library (for example a manufacturer's process or drive objects), treat it as a starting point: review its mode model, fault codes, and retentivity behavior against project standards before deployment.

### Scan-Cycle and Execution Considerations

- **Call every scan.** Timers and edge detection depend on consistent execution. Do not wrap the call in a conditional.
- **Consistent order.** Call the device block *after* the sequence or interlock logic that feeds it and *before* the I/O mapping that writes outputs, so changes propagate within one scan [Inference: ordering reduces latency; exact timing depends on the task structure].
- **Call rate.** Use a periodic task when ramps or timers assume a fixed interval.
- **Memory.** Each instance holds its own data. Total memory grows with the instance count: $M_{total} = \sum_{i=1}^{N} M_i$. Verify against controller capacity.
- **Multi-task access.** If the HMI or another task writes to the Cmd structure asynchronously, consider the platform's data-consistency behavior for structures larger than the atomic access size. Handle this per platform documentation.

### Testing Strategy

1. **Unit tests per block** with scripted inputs: start/stop, mode changes, interlock loss, feedback timeout, overload, reset.
2. **Parameter-matrix tests** covering optional features (with/without feedback, single versus double solenoid, comm timeout values).
3. **Boundary tests**: inverted speed limits, zero timeouts, simultaneous open and close commands, both limit switches active.
4. **Fail-safe verification**: confirm outputs reach the defined safe state on interlock loss, fault, loss of power, and (where applicable) communication loss.
5. **HMI integration test**: verify that every faceplate command and status bit maps to the correct structure member and that pulse commands are acknowledged.
6. **Simulation**: use the hardware abstraction layer to substitute simulated feedback, then run a factory acceptance test against the same block that will be deployed.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Multiple writers to a device output | Output flickers or follows scan order | Route all requests through the device block's Cmd structure |
| Unacknowledged HMI pulses | Device restarts unexpectedly after reset or mode change | Clear command bits in the PLC after edge detection |
| Interlocks overridable by operator mode | Device runs unsafe in Manual | Gate every mode through interlocks; separate and restrict bypass |
| Safety logic placed in the device block | Safety function depends on standard program integrity | Implement safety in the safety program or hardware |
| Missing fail-safe state | Valve or drive remains energized on fault | Define and test safe state for every fault path |
| Faceplate and block drift | HMI shows wrong bits after a library update | Version the block and faceplate together; test the pair |
| Hard-coded timeouts | Block unusable across equipment sizes | Move timing into the configuration structure |
| Alarm flooding | Many consequential alarms on a single trip | Raise the root-cause alarm; suppress or flag consequential ones |
| Drive control word assumptions | Wrong bits driven on a different drive | Isolate profile mapping in a separate layer |
| Skipped block calls | Stale timers and outputs | Call every scan; gate with inputs |

### Exercises

1. Extend `FB_MotorDevice` to enforce `nMaxStartsPerHr` using a rolling one-hour window, adding a warning code when the count reaches 80 percent of the limit and a fault when it is exceeded.
2. Design `ST_ValveCmd`, `ST_ValveCfg`, and `ST_ValveSts` for a modulating control valve with analog position command and feedback, including a deviation alarm when position error exceeds a configured band for a configured time.
3. Write a mapping routine that converts a vendor drive's raw status word into `ST_DriveIO`, documenting which bits are assumed and where the manufacturer's documentation must be consulted.
4. Define a 16-bit interlock bit assignment for a transfer pump (suction valve open, tank level, discharge pressure, downstream valve position, and others), and describe how the faceplate decodes each bit.
5. Create a test table for `FB_ValveDevice` covering open, close, interlock during travel, both limits active, and travel timeout, listing the expected `ePos`, outputs, and fault code for each case.

**Key Points**

- A device faceplate block combines PLC logic, a standardized Cmd/Cfg/Sts interface, and a matching HMI faceplate, so every motor, valve, or drive behaves and displays consistently.
- The device block is the sole owner of its outputs; operator, sequence, and automatic logic submit requests that the block arbitrates by mode.
- Interlocks and fail-safe states take priority over every mode; safety functions belong in the safety system, not in the standard device block.
- Motors, valves, and drives share a common structure (modes, states, faults, interlocks) but differ in supervision: feedback timers, travel-time and limit logic, and speed/communication handling respectively.
- Momentary HMI commands require edge detection and acknowledgment inside the PLC to avoid repeated or stuck actions.
- Parameters (timeouts, limits, hardware options) belong in a validated configuration structure with safe defaults.
- Consistent fault codes, interlock bit-fields, and alarm metadata let one faceplate and one alarm scheme serve the whole plant.
- Verify vendor-specific details (instance data handling, library updates, drive profiles) against platform documentation; behavior may vary by version.

**Conclusion**

Device faceplate blocks turn individual motors, valves, and drives into predictable, self-supervising control modules with a uniform operator interface. By centralizing arbitration, interlocking, supervision, and alarm generation in one tested block per device class, and by tying it to a standardized HMI faceplate through shared structures, a project reduces engineering effort, improves commissioning speed, and gives operators and maintenance staff a single mental model for every device. Success depends on disciplined interface design, explicit fail-safe behavior, careful handling of operator commands, and joint versioning and testing of the PLC block and its faceplate.

**Related Topics**

- Function Block instance data and multi-instance design
- User-Defined Types for Cmd/Cfg/Sts interfaces
- Add-On Instructions (Rockwell) and Library Types (Siemens)
- HMI/SCADA faceplate engineering and tag binding
- Alarm management and rationalization (priorities, suppression, shelving)
- Interlock and permissive design patterns
- Drive communication profiles and fieldbus integration
- Modulating valve and PID control module templates
- Safety PLC integration and safe stop functions
- ISA-88 control module and equipment module design
- Library versioning and change management
- Unit testing and simulation of PLC device blocks
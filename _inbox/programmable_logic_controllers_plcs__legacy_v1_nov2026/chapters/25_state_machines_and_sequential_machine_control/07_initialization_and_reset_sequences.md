## Initialization and Reset Sequences


### Overview

**Initialization** is the controlled process that brings a PLC and its machine from an undefined condition (power just applied, mode just changed to RUN, program just downloaded) to a known, safe, ready condition. **Reset** is the controlled return of a program element or the whole machine to a defined state after a stop, fault or abnormal event.

Both rest on the **state machine**: a program structure in which the controller occupies exactly one defined state at a time and moves between states only when defined transition conditions are true. A well-designed machine has a defined initial state, a defined way to get back to it, and a defined way to detect that it has ended up somewhere invalid.

Two related terms are used throughout:

- **Interlock:** a condition that prevents or stops an action because it would be unsafe or damaging.
- **Retentive memory:** memory whose contents survive a power cycle or a STOP-to-RUN transition, as opposed to non-retentive memory, which is re-initialized.

The core principle is that **initialization establishes what is true, and reset restores what is true.** Neither should ever start motion by itself. Starting is always a separate, deliberate operator or supervisory action.

### The Scope of "Reset"

"Reset" means different things at different levels. Mixing them is a common cause of unsafe or confusing behavior.

| Reset type | Scope | Typical trigger | What it does | What it must not do |
| --- | --- | --- | --- | --- |
| **Controller cold start** | Entire CPU | Power-up, "reset to origin" command | Initializes all variables to initial values, including retentive ones (vendor-dependent) | Be used as a routine operating reset |
| **Controller warm start** | Entire CPU | Power-up, STOP-to-RUN (vendor-dependent) | Keeps retentive data, re-initializes the rest | Assume non-retentive data survived |
| **Program first-scan initialization** | Application data | First scan after a restart | Sets defaults, validates retained data, requests machine initialization | Run lengthy loops that risk a scan-time watchdog fault |
| **Sequence reset** | One state machine | Operator reset, fault recovery, mode change | Returns step to IDLE and clears step-owned commands | Leave latched outputs energized |
| **Fault reset** | Latched fault conditions | Operator reset pushbutton | Clears latched faults whose causes are gone | Clear a fault whose cause is still present |
| **Alarm acknowledge** | Annunciation | Operator acknowledge | Silences horn, marks the alarm as seen | Clear the underlying condition |
| **Safety reset** | Safety functions | Dedicated reset device | Re-arms the safety output after the hazard is removed | Be performed by the standard (non-safety) program |
| **Machine reset / recovery** | Mechanical state | Operator command after stop or fault | Homes axes and actuators, validates position | Run without collision-aware ordering |
| **Drive or device fault reset** | One drive or field device | Command from the PLC | Clears the device's own fault latch | Be repeated automatically in a loop |
| **Batch or production reset** | Counters, order data | Operator or MES command | Clears production totals | Occur implicitly with a fault reset |

**Key Points**

- A reset should be the *smallest* action that restores the required state.
- Fault reset, safety reset and machine recovery are three separate actions that normally happen in a defined order.
- "Acknowledge" means "I have seen this." "Reset" means "clear this latched condition because its cause is gone."

### PLC Startup Types and Memory Behavior

#### Restart Categories

IEC 61131-3 defines two restart types. Vendors add variations, so confirm exact behavior in the documentation for the controller in use.

| Restart type | Retentive variables | Non-retentive variables | Typical use |
| --- | --- | --- | --- |
| **Warm restart** | Keep their values | Re-initialized to declared initial values | Normal power-up, STOP-to-RUN |
| **Cold restart** | Re-initialized | Re-initialized | Commissioning, recovery from corrupted data |
| **Hot start / continue** (some platforms) | All values kept, execution continues where it stopped | Kept | Brief STOP, debugging |

Behavior may vary: some platforms treat a STOP-to-RUN transition as a warm restart, while others continue with all values intact (so initial-value declarations do not execute again). Never assume that an initial value of `TRUE` guarantees a first-scan flag unless the platform's restart behavior is verified.

#### What to Retain

Retaining the wrong data is a major source of startup defects. A sequence step that was retained across a power loss describes a world that no longer exists, because the machine may have been moved by hand or by gravity while unpowered.

| Data | Retain? | Rationale |
| --- | --- | --- |
| Production counters, batch totals | Yes | Business data; losing it has cost |
| Recipes, setpoints, parameters | Yes (persistent storage) | Operator-entered; validate on load |
| Calibration data, axis offsets | Yes (persistent storage) | Expensive to recreate |
| Sequence step number | Normally no | Physical state may not match |
| Output commands | No | Must start from a known off state |
| Timers, edge-detect memory | No | Meaningless after power loss |
| Mode selection | No | Re-read from the selector |
| Latched fault history (log) | Yes | Diagnostic value |
| "Was running when power failed" flag | Yes | Drives recovery decisions |
| Axis "homed" status, incremental encoder | No | Position reference lost at power-off |
| Axis "homed" status, absolute encoder | Conditional | Valid only if the encoder retains position |

Many controllers store retentive data in battery-backed RAM, nonvolatile RAM or flash. Flash-based persistence has a finite write-cycle life [vendor-specific], so persistent data should be written on change or at orderly events, never every scan.

#### First-Scan Detection

IEC 61131-3 has no standard first-scan flag. Common mechanisms:

| Platform | First-scan mechanism (verify against current documentation) |
| --- | --- |
| Any IEC 61131-3 runtime | A non-retentive `BOOL` declared `:= TRUE` and set `FALSE` at the end of the program (valid only if the restart re-initializes it) |
| CODESYS | Variable initial-value pattern; online reset commands (warm, cold, origin) define which data is re-initialized |
| Beckhoff TwinCAT 3 | `_TaskInfo[GETCURTASKINDEXEX()].FirstCycle` (task info must be enabled in the task configuration); `PERSISTENT` data with the persistent-data function blocks |
| Siemens TIA Portal | Startup organization blocks (for example OB 100) run once on the STOP-to-RUN transition; retentivity is configured per tag or data block element. Legacy S7-300/400 had separate warm (OB 100), hot (OB 101) and cold (OB 102) restart blocks |
| Rockwell Logix 5000 | `S:FS` first-scan status bit. Tag values are generally retained across power cycles, so non-retentive data must be initialized explicitly in logic. The controller performs a prescan on entering Run mode |
| Mitsubishi | `SM402` (one-scan ON after RUN, iQ-R/Q series), `M8002` (FX series) |
| Omron Sysmac / CJ | `P_First_Run` and `P_First_Cycle` system variables; `A200.11` first-cycle flag on CJ/CS |

### Startup Phases

A robust startup runs as an ordered series of checks, each of which must pass before the next begins. Each check has a **timeout** so that a missing prerequisite produces a diagnosable fault, not a silent hang.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 480" width="820" height="480" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Startup and Reset Phases (svg_diagram)</title>
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold">Startup and Reset Phases (svg_diagram)</text>

<text x="20" y="50" font-style="italic" fill="#555">Row 1: controller and application startup</text>

<rect x="20" y="60" width="170" height="90" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="105" y="82" text-anchor="middle" font-weight="bold">1. Power-up</text>
<text x="105" y="102" text-anchor="middle">CPU boot, self-test,</text>
<text x="105" y="118" text-anchor="middle">outputs held off</text>
<rect x="220" y="60" width="170" height="90" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="305" y="82" text-anchor="middle" font-weight="bold">2. Memory restore</text>
<text x="305" y="102" text-anchor="middle">Retentive data loaded,</text>
<text x="305" y="118" text-anchor="middle">non-retentive defaults</text>
<rect x="420" y="60" width="170" height="90" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="505" y="82" text-anchor="middle" font-weight="bold">3. First scan</text>
<text x="505" y="102" text-anchor="middle">Validate data, detect</text>
<text x="505" y="118" text-anchor="middle">power-loss, request init</text>
<rect x="620" y="60" width="170" height="90" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="705" y="82" text-anchor="middle" font-weight="bold">4. Device readiness</text>
<text x="705" y="102" text-anchor="middle">Fieldbus, I/O, drives,</text>
<text x="705" y="118" text-anchor="middle">air and power OK</text>
<line x1="190" y1="105" x2="220" y2="105" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="390" y1="105" x2="420" y2="105" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="590" y1="105" x2="620" y2="105" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<path d="M705,150 L705,200 L105,200 L105,250" fill="none" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />

<text x="20" y="240" font-style="italic" fill="#555">Row 2: readiness gates</text>

<rect x="20" y="250" width="170" height="90" rx="6" fill="#fdf2d9" stroke="#b07a00" />
<text x="105" y="272" text-anchor="middle" font-weight="bold">5. Input plausibility</text>
<text x="105" y="292" text-anchor="middle">No contradictory</text>
<text x="105" y="308" text-anchor="middle">sensor combinations</text>
<rect x="220" y="250" width="170" height="90" rx="6" fill="#fdf2d9" stroke="#b07a00" />
<text x="305" y="272" text-anchor="middle" font-weight="bold">6. Safety ready</text>
<text x="305" y="292" text-anchor="middle">Safety system reports</text>
<text x="305" y="308" text-anchor="middle">ready after its own reset</text>
<rect x="420" y="250" width="170" height="90" rx="6" fill="#f3e8fb" stroke="#6a2c91" />
<text x="505" y="272" text-anchor="middle" font-weight="bold">7. Reset and homing</text>
<text x="505" y="292" text-anchor="middle">Operator reset edge,</text>
<text x="505" y="308" text-anchor="middle">ordered recovery to home</text>
<rect x="620" y="250" width="170" height="90" rx="6" fill="#d9f2d9" stroke="#1b5e20" />
<text x="705" y="272" text-anchor="middle" font-weight="bold">8. Ready</text>
<text x="705" y="292" text-anchor="middle">Idle, waiting for a</text>
<text x="705" y="308" text-anchor="middle">separate Start command</text>
<line x1="190" y1="295" x2="220" y2="295" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="390" y1="295" x2="420" y2="295" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="590" y1="295" x2="620" y2="295" stroke="#444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="305" y1="340" x2="305" y2="400" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowred)" />
<line x1="505" y1="340" x2="505" y2="400" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowred)" />
<rect x="200" y="400" width="420" height="55" rx="6" fill="#fde8e8" stroke="#b71c1c" />
<text x="410" y="422" text-anchor="middle" font-weight="bold">Initialization fault</text>
<text x="410" y="440" text-anchor="middle">Timeout, implausible input, homing failure, device lost.</text>
<text x="410" y="452" text-anchor="middle" font-size="11">Outputs safe, cause annunciated, reset restarts at phase 1.</text>
</svg>

#### Initialization Time Budget

The total time before a machine is ready is the sum of its phases:

$$t_{init} = t_{boot} + t_{net} + t_{drv} + t_{op} + t_{home}$$

where $t_{boot}$ is controller boot, $t_{net}$ is fieldbus and I/O start-up, $t_{drv}$ is drive and utility readiness, $t_{op}$ is operator response (waiting for the reset action) and $t_{home}$ is homing and recovery. Fieldbus device start-up can take seconds, so I/O must not be judged invalid until the device reports that it is ready.

When several actuators can move simultaneously without collision, homing time is the longest individual time. When they must move in a collision-avoiding order, it is the sum:

$$t_{home,par} = \max_i(t_i), \qquad t_{home,seq} = \sum_i t_i$$

For a station with $t_{Z} = 0.6\ \text{s}$, $t_{X} = 0.8\ \text{s}$ and $t_{G} = 0.4\ \text{s}$, sequential homing takes $1.8\ \text{s}$ and parallel homing takes $0.8\ \text{s}$. The parallel figure is valid only if no axis motion can collide with another.

#### Initialization State Machine

```mermaid
stateDiagram-v2
    [*] --> PowerUp
    PowerUp --> WaitDevices : outputs off, memory restored
    WaitDevices --> CheckInputs : devices and utilities ready
    WaitDevices --> InitFault : device timeout
    CheckInputs --> WaitSafety : inputs plausible
    CheckInputs --> InitFault : implausible too long
    WaitSafety --> AwaitReset : safety ready
    AwaitReset --> Homing : operator reset edge
    AwaitReset --> WaitSafety : safety lost
    Homing --> Ready : homing done
    Homing --> InitFault : homing fault or timeout
    Homing --> WaitSafety : safety lost
    Ready --> WaitSafety : safety lost
    Ready --> InitFault : device lost
    InitFault --> PowerUp : reset edge
```

**Key Points**

- Each gate has a timeout, so a missing prerequisite produces a specific fault code.
- Loss of safety readiness at any point after it was obtained returns the machine to the safety wait state.
- Entering the Ready state requires an operator reset edge, and leaving it for production requires a separate Start.

### Output and Device Power-Up States

Before the first scan has run, the physical machine is already in some state. Outputs must be designed for that.

| Device type | Behavior to account for |
| --- | --- |
| **Controller outputs in STOP** | Many controllers default to outputs off, but some allow hold-last-state or user-defined substitute values. Know the configured behavior. |
| **Single-solenoid, spring-return valve** | De-energizing returns it to its default position. The deenergized position is the effective power-off state of the actuator. |
| **Double-solenoid or detented valve** | Holds its last position with both coils off. After power-up the PLC does not know the position until feedback confirms it. Never energize both coils together. |
| **Drives and servos** | Start in a disabled or safe-torque-off condition. They need an enable sequence and their own fault reset. |
| **Analog outputs** | Typically go to zero or a configured substitute value on stop. |
| **Pneumatic and hydraulic stored energy** | Vertical axes may drift under gravity when pressure is lost. Position at power-up may differ from position at power-down. |

Design rules:

1. At power-up, treat actuator positions as **unknown** until feedback proves otherwise.
2. Drive all outputs from a single arbitration point (a device control block), so that initialization, sequence and manual logic cannot fight over the same output.
3. Choose valve types so the de-energized state is the safe state wherever practical.
4. Document, per device, whether a fault or reset **holds** or **drops** its output. Risk assessment decides. For example, a clamp holding a part may need to hold, while a motion output usually drops.

### Input Validation and Plausibility

Before the first sequence runs, inputs should be checked for physical consistency.

| Check | Example | Typical response |
| --- | --- | --- |
| Contradictory sensors | Cylinder reports both extended and retracted | Fault after a short debounce time |
| Impossible combinations | Door closed and door open both TRUE | Fault, force the more restrictive interpretation |
| Stuck-on input at start | Part sensor already TRUE with no part present | Warn or fault, depending on process |
| Sensor in transition | Neither limit switch TRUE | Valid, because the cylinder may be mid-stroke. Not a fault by itself |
| Invalid fieldbus data | I/O module not yet ready | Wait, not fault, until the readiness timeout |

A plausibility fault is raised only after the condition persists for a short time ($T_{plaus}$, often 1 to 3 seconds depending on the sensor and stroke), because inputs can be momentarily inconsistent while actuators move.

### Implementation in Structured Text

The following IEC 61131-3 Structured Text examples work together: a first-scan program, an initialization sequencer, a homing sequence, a fault latch, and a sequencer reset. Syntax details (function names, constant declarations) vary by vendor and runtime.

**Example**

#### First-Scan Program with Power-Loss Detection

This program detects whether the machine was running when power was lost, using a retained flag that is set during production and cleared at an orderly stop.

```iecst
PROGRAM PRG_Startup
VAR
    xFirstScan     : BOOL := TRUE;   // Non-retentive: TRUE after every restart that re-initializes it
END_VAR
VAR RETAIN
    xWasRunning    : BOOL;           // Set while producing, cleared on orderly stop
    udiBootCount   : UDINT;
END_VAR
VAR_OUTPUT
    xInitRequest   : BOOL;           // Requests a full machine initialization
    xPowerLossFlag : BOOL;           // Machine was running when power failed
END_VAR

IF xFirstScan THEN
    udiBootCount   := udiBootCount + 1;
    xPowerLossFlag := xWasRunning;   // Preserve the evidence before clearing it
    xWasRunning    := FALSE;
    xInitRequest   := TRUE;          // All motion stays blocked until initialization completes

    // Validate retained recipe data here (range checks, checksum), falling back to defaults
END_IF;

// ... remaining application calls ...

xFirstScan := FALSE;                 // Last statement of the program
```

Elsewhere in the program, `xWasRunning` is set to `TRUE` when the machine begins producing and to `FALSE` on an orderly stop. If `xPowerLossFlag` is `TRUE` at startup, the machine requires recovery (not a plain restart), and the event is logged.

#### Initialization Sequencer

```iecst
FUNCTION_BLOCK FB_MachineInit
VAR_INPUT
    xIoHealthy       : BOOL;   // Fieldbus devices and I/O modules report healthy
    xDrivesReady     : BOOL;
    xUtilitiesOk     : BOOL;   // Air, hydraulics, power
    xInputsPlausible : BOOL;   // No contradictory sensor combinations
    xSafetyReady     : BOOL;   // Status from the safety system (information only)
    xResetPB         : BOOL;
    xHomingDone      : BOOL;
    xHomingFault     : BOOL;
END_VAR
VAR_OUTPUT
    iState        : INT := 0;
    xStartHoming  : BOOL;
    xMachineReady : BOOL;
    xInitFault    : BOOL;
    iFaultCode    : INT;       // 1=devices, 2=inputs, 3=homing fault, 4=homing timeout, 5=device lost, 99=invalid state
END_VAR
VAR CONSTANT
    ST_POWER_UP     : INT := 0;
    ST_WAIT_DEVICES : INT := 10;
    ST_CHECK_INPUTS : INT := 20;
    ST_WAIT_SAFETY  : INT := 30;
    ST_AWAIT_RESET  : INT := 40;
    ST_HOMING       : INT := 50;
    ST_READY        : INT := 60;
    ST_FAULT        : INT := 900;
END_VAR
VAR
    rtReset   : R_TRIG;
    tDevWd    : TON;
    tPlausWd  : TON;
    tHomeWd   : TON;
END_VAR

rtReset(CLK := xResetPB);        // Edge-triggered: a held button never re-triggers

tDevWd(IN   := (iState = ST_WAIT_DEVICES), PT := T#10S);
tPlausWd(IN := (iState = ST_CHECK_INPUTS) AND NOT xInputsPlausible, PT := T#2S);
tHomeWd(IN  := (iState = ST_HOMING), PT := T#30S);

// Safety readiness lost after it was obtained: return to the safety wait state
IF ((iState = ST_AWAIT_RESET) OR (iState = ST_HOMING) OR (iState = ST_READY))
   AND NOT xSafetyReady THEN
    iState := ST_WAIT_SAFETY;
END_IF;

CASE iState OF
    ST_POWER_UP:
        iFaultCode := 0;
        iState := ST_WAIT_DEVICES;

    ST_WAIT_DEVICES:
        IF xIoHealthy AND xDrivesReady AND xUtilitiesOk THEN
            iState := ST_CHECK_INPUTS;
        ELSIF tDevWd.Q THEN
            iFaultCode := 1;
            iState := ST_FAULT;
        END_IF;

    ST_CHECK_INPUTS:
        IF xInputsPlausible THEN
            iState := ST_WAIT_SAFETY;
        ELSIF tPlausWd.Q THEN
            iFaultCode := 2;
            iState := ST_FAULT;
        END_IF;

    ST_WAIT_SAFETY:
        IF xSafetyReady THEN
            iState := ST_AWAIT_RESET;
        END_IF;

    ST_AWAIT_RESET:
        IF rtReset.Q THEN             // Deliberate operator action required
            iState := ST_HOMING;
        END_IF;

    ST_HOMING:
        IF xHomingDone THEN
            iState := ST_READY;
        ELSIF xHomingFault THEN
            iFaultCode := 3;
            iState := ST_FAULT;
        ELSIF tHomeWd.Q THEN
            iFaultCode := 4;
            iState := ST_FAULT;
        END_IF;

    ST_READY:
        IF NOT (xIoHealthy AND xDrivesReady AND xUtilitiesOk) THEN
            iFaultCode := 5;
            iState := ST_FAULT;
        END_IF;

    ST_FAULT:
        IF rtReset.Q THEN             // Restart the whole initialization so every gate is re-checked
            iState := ST_POWER_UP;
        END_IF;

ELSE
    iFaultCode := 99;                 // Corrupted or invalid state value
    iState := ST_FAULT;
END_CASE;

xStartHoming  := (iState = ST_HOMING);   // Level output: drops automatically if homing is aborted
xMachineReady := (iState = ST_READY);
xInitFault    := (iState = ST_FAULT);
END_FUNCTION_BLOCK
```

Notable design points:

- Outputs such as `xStartHoming` are **derived from the state**, not latched, so any state change clears them in the same scan.
- The `ELSE` branch of the `CASE` catches an invalid state value.
- A fault reset restarts the *entire* initialization, so every gate is re-verified.

#### Homing Sequence with Collision-Aware Ordering

This sequence recovers a pick-and-place station with a vertical (Z) cylinder and a horizontal (X) cylinder. The rule is that **X may move only while Z is up**, so Z is raised first.

```iecst
FUNCTION_BLOCK FB_StationHoming
VAR_INPUT
    xStart        : BOOL;   // Level: TRUE while homing is requested
    xReleasePart  : BOOL;   // Parameter: open the gripper during homing
    xZUpFb        : BOOL;
    xZDownFb      : BOOL;
    xXRetFb       : BOOL;
    xXExtFb       : BOOL;
    xGripOpenFb   : BOOL;
END_VAR
VAR_OUTPUT
    xZUpCmd       : BOOL;   // Demand signals, passed to device control blocks
    xXRetractCmd  : BOOL;
    xGripOpenCmd  : BOOL;
    xDone         : BOOL;
    xFault        : BOOL;
    iStep         : INT;
END_VAR
VAR
    tStepWd       : TON;
    iPrevStep     : INT;
    xStepChanged  : BOOL;
END_VAR

// Detect a step change since the previous scan so the watchdog restarts on every new step
xStepChanged := (iStep <> iPrevStep);
iPrevStep    := iStep;
tStepWd(IN := (iStep > 0) AND (iStep < 100) AND NOT xStepChanged, PT := T#5S);

IF NOT xStart THEN
    iStep := 0;                         // Request removed: abort and return to idle
ELSIF tStepWd.Q THEN
    iStep := 900;                       // Step took too long
END_IF;

CASE iStep OF
    0:   // IDLE
        xDone  := FALSE;
        xFault := FALSE;
        IF xStart THEN iStep := 10; END_IF;

    10:  // Raise Z first
        IF xZUpFb AND NOT xZDownFb THEN iStep := 20; END_IF;

    20:  // Retract X, permitted now that Z is confirmed up
        IF xXRetFb AND NOT xXExtFb THEN
            IF xReleasePart THEN iStep := 30; ELSE iStep := 40; END_IF;
        END_IF;

    30:  // Open the gripper
        IF xGripOpenFb THEN iStep := 40; END_IF;

    40:  // Verify the complete home pose
        IF xZUpFb AND xXRetFb AND NOT xZDownFb AND NOT xXExtFb THEN
            iStep := 100;
        END_IF;

    100: // DONE: commands stay asserted so the station holds its home pose
        xDone := TRUE;

    900: // FAULT: outputs drop; the policy per device is a risk-assessment decision
        xFault := TRUE;
END_CASE;

// Commands are derived from the step, so any step change clears them in the same scan
xZUpCmd      := (iStep >= 10) AND (iStep <= 100);
xXRetractCmd := (iStep >= 20) AND (iStep <= 100);
xGripOpenCmd := xReleasePart AND (iStep >= 30) AND (iStep <= 100);
END_FUNCTION_BLOCK
```

The watchdog uses a change-detection flag captured at the start of each scan. Comparing the step against a value stored at the *end* of the scan would leave the timer running across step changes.

#### Fault Latch with Cause-Cleared Reset

```iecst
FUNCTION_BLOCK FB_FaultLatch
VAR_INPUT
    xCondition : BOOL;    // TRUE while the fault cause is present
    xReset     : BOOL;    // Operator reset
END_VAR
VAR_OUTPUT
    xLatched   : BOOL;    // Fault is active until reset
    xClearable : BOOL;    // Cause is gone, a reset will now succeed (drives an HMI hint)
END_VAR
VAR
    rtReset : R_TRIG;
END_VAR

rtReset(CLK := xReset);
xClearable := xLatched AND NOT xCondition;

IF xCondition THEN
    xLatched := TRUE;                       // The condition always wins over a simultaneous reset
ELSIF rtReset.Q THEN
    xLatched := FALSE;                      // Reset works only once the cause has cleared
END_IF;
END_FUNCTION_BLOCK
```

#### Sequence Reset and Invalid-State Recovery

```iecst
// Inside any station sequencer
VAR CONSTANT
    STEP_MAX : INT := 100;
END_VAR

IF xResetSequence OR (iStep < 0) OR (iStep > STEP_MAX) THEN
    iStep             := 0;       // IDLE
    xCycleInterrupted := TRUE;    // Cleared only by a successful homing
    xStopAtEnd        := FALSE;   // Clear hidden state flags explicitly
    xStepGo           := FALSE;
    // Step-owned commands are derived from iStep, so they clear in the same scan
END_IF;
```

#### Readiness Checklist for the HMI

A priority-ordered checklist reports the first missing condition so the operator sees why the machine is not ready.

```iecst
VAR
    aReady        : ARRAY[1..6] OF BOOL;
    iFirstNotReady: INT;
    i             : INT;
END_VAR

aReady[1] := xIoHealthy;
aReady[2] := xDrivesReady;
aReady[3] := xUtilitiesOk;
aReady[4] := xInputsPlausible;
aReady[5] := xSafetyReady;
aReady[6] := xHomed;

iFirstNotReady := 0;
FOR i := 1 TO 6 DO
    IF NOT aReady[i] THEN
        iFirstNotReady := i;      // The HMI maps this index to a message
        EXIT;
    END_IF;
END_FOR;
```

### Escalating Stop and Reset Flow

The PackML state model (ISA-TR88.00.02, from OMAC) is a widely used reference for stop and reset behavior. It separates abnormal conditions from normal operation and defines explicit commands to climb back out. A simplified view of the path through Abort, Clear, Reset and Start:

```mermaid
stateDiagram-v2
    [*] --> Aborted : power-up, implementation-defined
    Aborted --> Clearing : Clear command
    Clearing --> Stopped : state complete
    Stopped --> Resetting : Reset command
    Resetting --> Idle : state complete
    Idle --> Starting : Start command
    Starting --> Execute : state complete
    Execute --> Stopping : Stop command
    Stopping --> Stopped : state complete
    Execute --> Aborting : Abort command or fault
    Aborting --> Aborted : state complete
    Stopped --> Aborting : Abort command
    Idle --> Aborting : Abort command
```

| Command | From | Via | To | Purpose |
| --- | --- | --- | --- | --- |
| **Abort** | Almost any state | Aborting | Aborted | Fastest safe shutdown, outputs per fault policy |
| **Clear** | Aborted | Clearing | Stopped | Clear faults whose causes are gone |
| **Reset** | Stopped | Resetting | Idle | Home, recover and prepare for production |
| **Start** | Idle | Starting | Execute | Begin production |
| **Stop** | Execute (and others) | Stopping | Stopped | Orderly stop |

The state set is richer in the full standard (Holding, Held, Suspending, Suspended and others). Verify the state names, commands and mode numbering against the edition in use before adopting them.

**Key Points**

- Each command moves one step up the ladder: Clear (faults), Reset (mechanical state), Start (production).
- The operator cannot skip a rung. A Start is refused unless the machine is in Idle.
- Abort is always available, and no reset is required to enter it.

### Fault Reset Logic

#### Rules for a Safe Reset

1. **Edge-triggered:** act on the rising edge of the reset signal so a stuck or held button cannot re-reset faults repeatedly.
2. **Cause must be gone:** a reset never clears a fault whose condition is still present.
3. **Reset is not Start:** the machine goes to a stopped or idle state, and never directly into motion.
4. **Mode-aware:** permit reset only in modes where it is safe, and show the operator why a reset was refused.
5. **Source-aware:** a local reset may be unrestricted, while a remote (SCADA or MES) reset requires a safe context [Inference: many sites restrict remote resets of safety-related faults to avoid unobserved restarts].
6. **No auto-reset loops:** automatic retry is allowed only for defined transient faults, with a retry limit and a lockout after the limit is reached.
7. **Fault history survives:** clearing a latched fault must not erase the log entry.

#### Acknowledge Versus Reset

| Action | Effect | Clears the condition? |
| --- | --- | --- |
| Acknowledge | Silences the audible alarm, changes the display state to "seen" | No |
| Reset | Clears the latched state after the cause has gone | Yes, only if the cause is gone |

#### Reset Order After a Safety Stop

A common order after an emergency stop or guard-open event:

1. Remove the hazard and close guards.
2. **Safety reset** via the dedicated reset device (acts on the safety system, not the standard program).
3. **Fault acknowledge and reset** in the standard program.
4. **Drive and device fault reset** (for example, an axis reset command).
5. **Machine reset and homing** to a known pose.
6. **Start**, as a separate command.

Whether the operator must re-select Manual for recovery is a design decision that should be defined explicitly for each machine.

### Motion Axes

Axes add specific initialization concerns.

| Topic | Guidance |
| --- | --- |
| **Incremental encoders** | Position reference is lost at power-off. Home on every power-up before position-dependent motion. |
| **Absolute encoders** | Position survives power-off, but multi-turn data held by a battery or capacitor can be lost. Validate the reference before trusting it. |
| **Homing methods** | Home switch search, index-pulse search, hard-stop search, or set-position for absolute devices. Drive-profile and PLCopen function blocks expose these as selectable homing modes. |
| **Search speed and watchdog** | Search at reduced speed with a timeout longer than the worst-case travel time |
| **Homing order** | Raise or retract axes that could collide first, in an order set by the machine geometry |
| **Axis state machine** | PLCopen motion control defines axis states such as Disabled, Standstill, Homing, ErrorStop and Stopping. A reset command moves an axis from ErrorStop back to Standstill (or Disabled if power is off) |

The worst-case homing search time, with travel length $L$ and search speed $v_s$, is:

$$t_{search,max} = \frac{L}{v_s}, \qquad T_{wd} = k \cdot t_{search,max}$$

For $L = 600\ \text{mm}$ and $v_s = 50\ \text{mm/s}$, $t_{search,max} = 12\ \text{s}$. With a margin factor of $k = 1.5$, $T_{wd} = 18\ \text{s}$. [Inference] A margin of roughly 1.25 to 2 is a common rule of thumb, and the right value depends on the machine's variability and acceptable detection delay.

A typical servo axis recovery sequence is: enable power, reset any axis error, set reduced limits, search for the home reference, back off to a defined position, verify the position against a second reference, and set the `homed` status.

### Recovery Strategies

After a stop or fault mid-cycle, the controller must decide how to resume.

| Strategy | Description | Use when | Risk |
| --- | --- | --- | --- |
| **Restart from home** | Home everything, begin a new cycle | Always safe if homing is collision-free | Scrap or lost product in process |
| **Resume from step** | Continue from the interrupted step | All position feedback unambiguously identifies the process state | Wrong if anything moved while stopped |
| **Reverse the sequence** | Unwind completed steps in reverse | Home position cannot be reached directly (for example, a part blocks the path) | Complex logic, extra testing |
| **Go to safe position** | Move to a parking pose | Hazardous to remain at the stop position | Collision risk if feedback is incomplete |
| **Manual recovery** | Operator clears the machine in Manual mode, then re-homes | Jams, mechanical damage, unknown states | Relies on operator action and interlocks staying active |

Default to restart-from-home. Choose resume-from-step only when sensor feedback can verify the physical state before motion.

### Mode Interactions

Operating modes (Manual, Semi-automatic, Automatic) decide who commands the actuators. Initialization and reset interact with them as follows:

- **Power-up defaults to Manual**, and mode selection never starts motion.
- Reset and homing run only after the safety and device gates are passed, whatever the selected mode.
- Entering Manual from an automatic mode aborts the sequence and sets a **cycle-interrupted** flag, which only a successful homing clears. Automatic cannot restart until then.
- Interlocks stay active in every mode, including during reset and homing.
- Mode selection, reset and Start are three separate operator actions.

### Standards Context

- **IEC 61131-3:** defines warm and cold restart semantics, retentive and non-retentive variables, and initial values.
- **PackML (ISA-TR88.00.02):** defines Abort, Clear, Reset and Start commands and their associated states.
- **PLCopen Motion Control:** defines the axis state model and function blocks for power, homing and axis reset.
- **ISO 13849-1, IEC 62061 and IEC 60204-1:** set requirements on restart prevention and reset of safety functions. In general, restoring a stop circuit must not by itself restart the machine, and the reset device must be positioned so the operator can see the hazard zone. Verify the clauses and the edition applicable to the machine.
- **ISA-18.2:** defines alarm management concepts, including the distinction between acknowledgment and reset.

### Safety Considerations

- **The standard program cannot perform a safety reset.** The reset of a safety function belongs to the safety system (safety PLC or safety relay) through a dedicated reset device. The standard program only reads the safety system's status output.
- **No automatic safety restart** unless the risk assessment explicitly permits it.
- **Initialization must not defeat interlocks.** Weakening interlocks during startup or recovery for convenience is a frequent source of incidents. If an exception is necessary, make it explicit, time-limited, logged and safety-reviewed.
- **Stored energy:** after power-up, assume vertical loads and pressurized lines may hold energy until feedback proves otherwise.
- **Behavior may vary:** required behavior depends on the machine type, regional regulations and the risk assessment. Treat these patterns as design starting points, not compliance guarantees.

### Diagnostics and Logging

Initialization problems are hard to reproduce, so capture evidence at the time.

- Log **why** the controller restarted: power loss (retained "was running" flag set), STOP-to-RUN, download, or fault.
- Log the **initialization phase and fault code** at which a failure occurred, with a timestamp.
- Count boots and unexpected restarts, and expose the counts on a diagnostics page.
- Record the **first-out** fault, which is the first fault in a cascade, since later faults are usually consequences.
- Show the initialization state, the first missing readiness condition and the next required operator action on the HMI.
- Log every reset command with the user, source and result (accepted or refused, and why).

### Testing and Commissioning

Build a test matrix covering at least the following:

1. **Cold power-up** with the machine at home, mid-cycle and in an unknown state.
2. **Power loss at each sequence step**, then restart and recovery.
3. **STOP-to-RUN transition** without power loss, checking which data survived.
4. **Program download** during operation, followed by restart behavior.
5. **Missing prerequisite at each gate** (device offline, no air, drive fault) and the resulting timeout and fault code.
6. **Contradictory sensor combinations** at start-up, and the plausibility fault.
7. **Safety loss during each initialization state**, confirming the return to the safety wait state.
8. **Reset held down,** confirming edge-triggered behavior.
9. **Reset with the cause still present,** confirming the fault stays latched.
10. **Reset and Start pressed together,** confirming Start is refused until the machine is Ready.
11. **Homing failures:** blocked actuator, missing feedback, watchdog timeout, loss of air during homing.
12. **Retained data corruption:** an out-of-range recipe and an invalid step value, confirming fallback to defaults.
13. **Output states** during STOP, power-up and fault, verified on actual hardware.
14. **Repeated fault and reset cycles,** confirming no automatic restart loop and no residual latched state.

### Process Example

A pick-and-place station is powered up with the guards closed and the operator pressing Reset when prompted. No part is in the gripper (`xReleasePart` is `FALSE`).

**Output**

Normal startup trace:

| Time (s) | Event | Init state | Homing step | Z up cmd | X retract cmd |
| --- | --- | --- | --- | --- | --- |
| 0.0 | Power applied, first scan, outputs off, retained data restored | 0, then 10 | 0 | 0 | 0 |
| 1.8 | Fieldbus, drives and air reported ready | 20 | 0 | 0 | 0 |
| 1.9 | Inputs plausible | 30 | 0 | 0 | 0 |
| 2.1 | Safety system reports ready | 40 | 0 | 0 | 0 |
| 9.3 | Operator presses Reset | 50 | 10 | 1 | 0 |
| 9.9 | Z-up feedback received | 50 | 20 | 1 | 1 |
| 10.7 | X-retracted feedback, pose verified | 50, then 60 | 100 | 1 | 1 |
| 10.7 | Machine ready, waits for a separate Start | 60 | 100 | 1 | 1 |

Failure trace, with the air supply lost during homing:

| Time (s) | Event | Init state | Homing step | Z up cmd | X retract cmd |
| --- | --- | --- | --- | --- | --- |
| 9.3 | Operator presses Reset | 50 | 10 | 1 | 0 |
| 14.3 | No Z-up feedback within the 5 s step watchdog | 50 | 900 | 0 | 0 |
| 14.3 | Homing fault propagated, fault code 3 | 900 | 900 | 0 | 0 |
| 20.0 | Air restored, operator presses Reset | 0, then 10 | 0 | 0 | 0 |
| 21.5 | Gates pass again, waits for Reset | 40 | 0 | 0 | 0 |

The second Reset in the failure trace restarts the whole initialization. A fresh reset edge is still required to begin homing again, so a button that was held through the fault cannot trigger motion.

### Common Pitfalls

- **Assuming a first-scan flag fires after every restart.** On platforms where STOP-to-RUN continues with values intact, a `:= TRUE` flag does not re-arm.
- **Retaining the sequence step.** The retained step may describe a pose the machine no longer occupies.
- **Latched step-owned outputs.** Outputs set by a SET/latch instruction survive a step reset. Derive them from the step instead.
- **Level-triggered reset.** A stuck or held button then re-clears faults continuously or masks a recurring problem.
- **Reset that clears a still-active fault.** The fault reappears immediately or, worse, is hidden.
- **Reset implying Start.** Operators are surprised by unexpected motion.
- **Judging fieldbus I/O before it is ready.** This produces spurious faults at every startup.
- **Skipping collision-aware homing order.** Parallel homing saves time and can crash axes.
- **No timeout on a startup gate.** The machine hangs in a state with no diagnostic.
- **Heavy loops in the first scan.** A long initialization loop can trip the scan-time watchdog. Spread work across scans using a state machine.
- **Hidden flags left set.** Step-mode, stop-at-end and cycle-interrupted flags that are not cleared by reset cause hard-to-reproduce behavior.
- **Writing persistent data every scan.** This wears flash-backed storage on some platforms.
- **Safety reset through the standard program.** A standard output is not a safety-rated reset path.
- **Unlimited automatic retries.** A fault that can be repeatedly cleared by the program hides a genuine failure and may re-energize a hazard.

**Key Points**

- Initialize in ordered, time-limited gates, and require a deliberate operator reset and a separate Start.
- Treat all actuator positions as unknown until feedback proves them.
- Derive outputs from state so that a reset clears them in the same scan.
- Make reset edge-triggered, cause-aware and visible to the operator.
- Keep safety reset in the safety system, and keep interlocks active throughout initialization and recovery.
- Retain business data and calibration, and avoid retaining anything that describes transient physical state.

**Conclusion**

Initialization and reset sequences define how a machine moves from an unknown state to a verified ready state, and how it returns there after something goes wrong. The reliable approach is an explicit initialization state machine whose gates (devices, inputs, safety, operator reset, homing) each have a timeout and a fault code. Combine it with careful retentive-data choices, outputs derived from state, collision-aware recovery and edge-triggered, cause-aware fault reset. Keeping the safety reset in the safety system, keeping interlocks active in every phase and requiring a separate Start produce a machine that is predictable and diagnosable to commission and operate.

**Related Topics**

- Home position detection and referencing methods for incremental and absolute encoders
- PackML state model implementation, including Holding, Suspending and Resetting states
- Retentive and persistent data management, and recipe validation with checksums
- Device control blocks and output arbitration across modes
- Alarm management, first-out detection and ISA-18.2 acknowledgment practices
- Safety-rated reset devices and restart prevention under ISO 13849-1 and IEC 60204-1
- PLCopen Motion Control axis states, homing function blocks and axis reset
- Online change, program download and their effect on state machine variables
- Fieldbus start-up behavior and device readiness diagnostics
- HMI design for initialization progress and recovery guidance
- Simulation and fault-injection testing of startup and recovery logic
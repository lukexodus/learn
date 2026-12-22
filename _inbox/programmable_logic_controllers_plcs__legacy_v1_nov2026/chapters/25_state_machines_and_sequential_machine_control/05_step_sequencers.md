## Step Sequencers

A **step sequencer** is a control structure that executes an ordered list of *steps*. Exactly one step is active at a time, each step turns a defined set of outputs on, and the sequencer advances to the next step only when that step's *transition condition* becomes true. Step sequencers are a disciplined special case of the **finite state machine (FSM)**, a model made of states, transitions, and outputs. They are the standard way to control cyclic machines such as pick-and-place units, presses, washers, filling lines, and batch processes. This reference covers core concepts, scan-cycle behavior, six implementation patterns (step counter, table-driven, shift register, drum instruction, seal-in, SFC), timing, operating modes, branching, fault handling, diagnostics, and commissioning, using one worked application.

### Core Concepts

| Element | Meaning | Typical PLC realization |
| --- | --- | --- |
| Step | A stage of the process in which a defined set of outputs is active | An integer index, a bit in a word, or an SFC step |
| Transition | The condition that ends the current step and activates the next | A Boolean expression (sensor, timer, comparison, operator command) |
| Action | What the machine does during a step | Output assignments derived from the active step |
| Step index | A number identifying the active step | `INT` register (for example `nStep`) |
| Initial step | The step active at startup and after a completed cycle or reset | Step 0 ("IDLE" or "HOME") |
| Cycle | One complete pass through the step list | Step 0 back to step 0 |
| Step time | Time elapsed since the current step became active | A `TON` timer reset on every step entry |
| Fault step | A held safe condition that requires an operator reset | A dedicated step (for example 99) outside the normal list |

**Step sequencer vs. general state machine**

- A general FSM is an arbitrary graph. A step sequencer is mostly a *chain* (often a closed loop) with a small number of branches and abort paths.
- Step sequencers are usually documented as a numbered step table. This maps naturally to a drum table, a `CASE` statement, or an SFC.
- Everything that applies to FSM robustness (one active state, single writer, timeouts, fault state) applies equally to step sequencers.

### Step Completion Types

A transition is the condition that declares a step *finished*. Choosing the right kind is the most important design decision for each step.

| Completion type | Condition example | Use | Risk if misused |
| --- | --- | --- | --- |
| Position feedback | A cylinder limit switch is made | Pneumatic and hydraulic motion | Needs a timeout; a failed sensor stalls the step |
| Time (dwell) | A timer elapses | Settling, curing, gripper close without a sensor | No proof that the physical action happened |
| Analog threshold | Level, temperature, or pressure reaches a setpoint | Process control | Noise causes chatter; use hysteresis or a filter |
| Counter | A part or pulse count reaches a target | Repeat loops, counted dispensing | Count loss after power-down |
| Operator confirmation | A pushbutton or HMI acknowledgement | Manual load or unload, inspection | Step waits indefinitely by design |
| Handshake | A "ready" or "done" bit from another machine | Multi-station coordination | Deadlock if both sides wait for each other |

**Key Points**

- Prefer **feedback-based** transitions, with a watchdog timeout, over pure time-based ones. Time proves only that time passed.
- A step that waits for something external should always have a timeout, except steps that wait for an operator by design.

### Scan Cycle Considerations

A PLC executes its program cyclically: read inputs, solve logic, write outputs. Exact behavior (immediate I/O, event tasks, task priorities) varies by platform and configuration.

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{ovh}$$

Consequences for sequencers:

1. **Minimum step duration is one scan.** The machine cannot reliably react to an input pulse shorter than $T_{scan}$ unless it is latched in hardware or captured by an interrupt or fast input.
2. **Assignments take effect immediately within the scan.** A statement or rung evaluated later in the same scan sees the values written earlier.
3. **The cascade problem.** If one rung moves from step 3 to step 4 and a later rung tests "step 4 and condition," the sequencer can advance several steps in one scan, so the intermediate step's outputs never appear.
4. **The unguarded increment problem.** An `ADD nStep,1` or `nStep := nStep + 1` that executes on every scan while its rung is true advances the sequencer every scan, not once. Use explicit destination assignment, or a one-shot (edge) trigger.

**Next-step buffering** is the recommended remedy. All transition logic reads the committed step register and writes only a separate `nNext` register. One commit statement then copies `nNext` into `nStep`. Because transitions never see each other's results, at most one transition occurs per scan, regardless of rung or statement order.

### Reference Application: Pick-and-Place Transfer Unit

All patterns below implement the same machine so they can be compared directly.

**Process description:** A vertical cylinder (Z) lowers a gripper onto a part at the pick position. The gripper closes, the Z cylinder raises, a horizontal cylinder (X) extends to the place position, Z lowers, the gripper opens, Z raises, and X retracts to home. All cylinders are single-solenoid, spring-return valves: energized = down, closed, or extended. Any step that takes too long, or an open stop circuit, drives the sequencer to a fault step that requires an operator reset.

**I/O list (illustrative tag names)**

| Tag | Direction | Description |
| --- | --- | --- |
| `xStart` | Input | Start pushbutton (normally open) |
| `xCycleStop` | Input | Request to stop after the current cycle |
| `xReset` | Input | Fault reset pushbutton (normally open) |
| `xStopHealthy` | Input | Stop circuit wired normally closed: TRUE = healthy |
| `xPartPresent` | Input | Part detected at the pick position |
| `xZUp_LS` / `xZDown_LS` | Input | Z cylinder end-position sensors |
| `xXRet_LS` / `xXExt_LS` | Input | X cylinder end-position sensors |
| `xZDown_SV` | Output | Z-down solenoid valve |
| `xGrip_SV` | Output | Gripper-close solenoid valve |
| `xXExt_SV` | Output | X-extend solenoid valve |
| `xFaultLamp` | Output | Fault indicator |

The gripper has no closed-position sensor, so the grip and release steps use short dwell timers.

**Step table** (dense step numbers 0 to 8; the fault step is 99). Nominal times are illustrative.

| Step | Name | Outputs active | Exit condition | Nominal time | Timeout |
| --- | --- | --- | --- | --- | --- |
| 0 | IDLE | none | Cycle requested AND home AND part present AND stop healthy | n/a | none |
| 1 | PICK_DN | `xZDown_SV` | `xZDown_LS` | 1.0 s | 2 s |
| 2 | GRIP | `xZDown_SV`, `xGrip_SV` | Dwell 0.5 s | 0.5 s | dwell (not a fault) |
| 3 | PICK_UP | `xGrip_SV` | `xZUp_LS` | 1.0 s | 2 s |
| 4 | EXTEND | `xGrip_SV`, `xXExt_SV` | `xXExt_LS` | 1.5 s | 3 s |
| 5 | PLACE_DN | `xZDown_SV`, `xGrip_SV`, `xXExt_SV` | `xZDown_LS` | 1.0 s | 2 s |
| 6 | RELEASE | `xZDown_SV`, `xXExt_SV` | Dwell 0.5 s | 0.5 s | dwell (not a fault) |
| 7 | PLACE_UP | `xXExt_SV` | `xZUp_LS` | 1.0 s | 2 s |
| 8 | RETRACT | none | `xXRet_LS` | 1.5 s | 3 s |
| 99 | FAULT | `xFaultLamp` | Reset edge AND stop healthy | n/a | none |

**Step flow diagram**

```mermaid
stateDiagram-v2
    [*] --> S0_IDLE
    S0_IDLE --> S1_PICK_DN : CycleReq AND Home AND PartPresent AND StopHealthy
    S1_PICK_DN --> S2_GRIP : ZDown_LS
    S2_GRIP --> S3_PICK_UP : Dwell 0.5 s
    S3_PICK_UP --> S4_EXTEND : ZUp_LS
    S4_EXTEND --> S5_PLACE_DN : XExt_LS
    S5_PLACE_DN --> S6_RELEASE : ZDown_LS
    S6_RELEASE --> S7_PLACE_UP : Dwell 0.5 s
    S7_PLACE_UP --> S8_RETRACT : ZUp_LS
    S8_RETRACT --> S0_IDLE : XRet_LS
    S1_PICK_DN --> S99_FAULT : Stop open OR Timeout
    S2_GRIP --> S99_FAULT : Stop open
    S3_PICK_UP --> S99_FAULT : Stop open OR Timeout
    S4_EXTEND --> S99_FAULT : Stop open OR Timeout
    S5_PLACE_DN --> S99_FAULT : Stop open OR Timeout
    S6_RELEASE --> S99_FAULT : Stop open
    S7_PLACE_UP --> S99_FAULT : Stop open OR Timeout
    S8_RETRACT --> S99_FAULT : Stop open OR Timeout
    S99_FAULT --> S0_IDLE : Reset edge AND StopHealthy
```

**Output pattern per step** (the "drum" view of the same table):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" role="img" aria-label="Output pattern per step for the pick-and-place sequencer">
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Pick-and-Place Output Pattern per Step (svg_diagram)</text>
<g font-family="sans-serif" font-size="13" fill="currentColor" text-anchor="middle">
<text x="165" y="56">S0</text><text x="235" y="56">S1</text><text x="305" y="56">S2</text><text x="375" y="56">S3</text><text x="445" y="56">S4</text><text x="515" y="56">S5</text><text x="585" y="56">S6</text><text x="655" y="56">S7</text><text x="725" y="56">S8</text>
</g>
<g stroke="currentColor" stroke-opacity="0.25" stroke-width="1">
<line x1="130" y1="64" x2="130" y2="214" /><line x1="200" y1="64" x2="200" y2="214" /><line x1="270" y1="64" x2="270" y2="214" /><line x1="340" y1="64" x2="340" y2="214" /><line x1="410" y1="64" x2="410" y2="214" /><line x1="480" y1="64" x2="480" y2="214" /><line x1="550" y1="64" x2="550" y2="214" /><line x1="620" y1="64" x2="620" y2="214" /><line x1="690" y1="64" x2="690" y2="214" /><line x1="760" y1="64" x2="760" y2="214" />
</g>
<g font-family="sans-serif" font-size="13" fill="currentColor" text-anchor="end">
<text x="120" y="95">xZDown_SV</text><text x="120" y="145">xGrip_SV</text><text x="120" y="195">xXExt_SV</text>
</g>
<g fill="#3b5ba5" fill-opacity="0.75" stroke="#3b5ba5" stroke-width="1.5">
<rect x="200" y="78" width="140" height="24" rx="3" />
<rect x="480" y="78" width="140" height="24" rx="3" />
<rect x="270" y="128" width="280" height="24" rx="3" />
<rect x="410" y="178" width="280" height="24" rx="3" />
</g>
<g font-family="sans-serif" font-size="10" fill="currentColor" text-anchor="middle">
<text x="165" y="234">IDLE</text><text x="235" y="234">PICK_DN</text><text x="305" y="234">GRIP</text><text x="375" y="234">PICK_UP</text><text x="445" y="234">EXTEND</text><text x="515" y="234">PLACE_DN</text><text x="585" y="234">RELEASE</text><text x="655" y="234">PLACE_UP</text><text x="725" y="234">RETRACT</text>
</g>
</svg>

### Pattern 1: Step Counter with Next-Step Buffering (Recommended)

The active step is held in an `INT` register. Transition logic computes `nNext` from the committed `nStep`. A single commit statement updates `nStep`. Timers, entry detection, and outputs run after the commit, so they all see a consistent step.

**Execution order**

1. Initialization, edge detection, and cycle-request logic
2. Transitions: `nNext := f(nStep, inputs, timer flags)`
3. Global fault overrides (evaluated last, so they take priority)
4. Commit: `nStep := nNext` (the only writer)
5. Entry detection and the step timer (called every scan)
6. Outputs derived from `nStep` only (Moore style: outputs depend only on the active step)

**Example**

Declarations:

```pascal
TYPE E_SeqFault :
(
    NONE          := 0,
    ESTOP         := 1,
    STEP_TIMEOUT  := 2,
    ILLEGAL_STEP  := 3
) INT;
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_PickPlaceSeq
VAR_INPUT
    xStart        : BOOL;   // Start pushbutton (normally open)
    xCycleStop    : BOOL;   // Finish the current cycle, then stop
    xReset        : BOOL;   // Fault reset pushbutton (normally open)
    xContinuous   : BOOL;   // TRUE = auto-repeat, FALSE = single cycle
    xStepMode     : BOOL;   // TRUE = operator must authorize each transition
    xStepAdv      : BOOL;   // Step-advance pushbutton (normally open)
    xStopHealthy  : BOOL;   // Stop circuit wired NC: TRUE = healthy
    xPartPresent  : BOOL;
    xZUp_LS       : BOOL;
    xZDown_LS     : BOOL;
    xXRet_LS      : BOOL;
    xXExt_LS      : BOOL;
END_VAR
VAR_OUTPUT
    xZDown_SV     : BOOL;
    xGrip_SV      : BOOL;
    xXExt_SV      : BOOL;
    xFaultLamp    : BOOL;
    nStep         : INT;          // committed (current) step
    eFault        : E_SeqFault;   // active fault cause
    nFaultStep    : INT;          // step that was active when the fault occurred
    tStepTime     : TIME;         // elapsed time in the current step
    udiCycles     : UDINT;        // completed cycle counter
END_VAR
VAR
    xInit         : BOOL := TRUE;
    nNext, nPrev, nFrom : INT;
    xEntry, xHome, xCycleReq, xAdvLatch, xAdvOK, xTimeoutFault : BOOL;
    eFaultReq     : E_SeqFault;
    tPreset       : TIME;
    tmrStep       : TON;          // one shared step timer
    fbStartEdge, fbResetEdge, fbAdvEdge : R_TRIG;
END_VAR
VAR CONSTANT
    STEP_IDLE := 0;  STEP_PICK_DN := 1;  STEP_GRIP := 2;
    STEP_PICK_UP := 3;  STEP_EXTEND := 4;  STEP_PLACE_DN := 5;
    STEP_RELEASE := 6;  STEP_PLACE_UP := 7;  STEP_RETRACT := 8;
    STEP_FAULT := 99;
END_VAR
```

(Typed constant declarations such as `STEP_IDLE : INT := 0;` are safer on platforms that do not infer the type. Syntax varies by vendor.)

Body:

```pascal
// ===== A. Initialization, input conditioning, cycle request =====
IF xInit THEN
    nStep := STEP_IDLE;  nNext := STEP_IDLE;
    nPrev := STEP_IDLE;  nFrom := STEP_IDLE;
    eFault := E_SeqFault.NONE;
    xInit := FALSE;
END_IF

fbStartEdge(CLK := xStart);          // edge detectors run every scan
fbResetEdge(CLK := xReset);
fbAdvEdge(CLK := xStepAdv);

xHome := xZUp_LS AND xXRet_LS AND (NOT xZDown_LS) AND (NOT xXExt_LS);

// Cycle request: set by Start, cleared by cycle-stop, fault, or after one cycle in single-cycle mode
IF fbStartEdge.Q AND xStopHealthy AND (nStep = STEP_IDLE) THEN
    xCycleReq := TRUE;
END_IF
IF xCycleStop OR (nStep = STEP_FAULT)
   OR ((NOT xContinuous) AND xEntry AND (nStep = STEP_PICK_DN)) THEN
    xCycleReq := FALSE;              // xEntry here still holds the previous scan's value
END_IF

// Step-mode authorization: an advance press authorizes the next transition until the step changes
IF fbAdvEdge.Q THEN xAdvLatch := TRUE; END_IF
xAdvOK := (NOT xStepMode) OR xAdvLatch;

// ===== B. Transition logic (reads nStep, writes nNext) =====
nNext     := nStep;                  // default: stay
eFaultReq := E_SeqFault.NONE;

CASE nStep OF
    STEP_IDLE:
        IF xCycleReq AND xHome AND xPartPresent AND xStopHealthy AND xAdvOK THEN
            nNext := STEP_PICK_DN;
        END_IF
    STEP_PICK_DN:
        IF xZDown_LS AND xAdvOK THEN nNext := STEP_GRIP; END_IF
    STEP_GRIP:
        IF tmrStep.Q AND xAdvOK THEN nNext := STEP_PICK_UP; END_IF      // dwell
    STEP_PICK_UP:
        IF xZUp_LS AND xAdvOK THEN nNext := STEP_EXTEND; END_IF
    STEP_EXTEND:
        IF xXExt_LS AND xAdvOK THEN nNext := STEP_PLACE_DN; END_IF
    STEP_PLACE_DN:
        IF xZDown_LS AND xAdvOK THEN nNext := STEP_RELEASE; END_IF
    STEP_RELEASE:
        IF tmrStep.Q AND xAdvOK THEN nNext := STEP_PLACE_UP; END_IF     // dwell
    STEP_PLACE_UP:
        IF xZUp_LS AND xAdvOK THEN nNext := STEP_RETRACT; END_IF
    STEP_RETRACT:
        IF xXRet_LS AND xAdvOK THEN nNext := STEP_IDLE; END_IF
    STEP_FAULT:
        IF fbResetEdge.Q AND xStopHealthy THEN
            eFault := E_SeqFault.NONE;
            nNext  := STEP_IDLE;
        END_IF
ELSE
    eFaultReq := E_SeqFault.ILLEGAL_STEP;   // undefined step value
END_CASE

// Global fault overrides: evaluated after the CASE so they take priority
xTimeoutFault := tmrStep.Q AND (nStep <> STEP_GRIP) AND (nStep <> STEP_RELEASE);

IF (eFaultReq = E_SeqFault.NONE) AND (nStep <> STEP_IDLE) AND (nStep <> STEP_FAULT) THEN
    IF NOT xStopHealthy THEN
        eFaultReq := E_SeqFault.ESTOP;
    ELSIF xTimeoutFault THEN
        eFaultReq := E_SeqFault.STEP_TIMEOUT;
    END_IF
END_IF

IF eFaultReq <> E_SeqFault.NONE THEN
    eFault     := eFaultReq;
    nFaultStep := nStep;
    nNext      := STEP_FAULT;
END_IF

// ===== C. Commit (the only statement that writes nStep after initialization) =====
nStep := nNext;

// ===== D. Entry detection and step timer =====
xEntry := (nStep <> nPrev);
IF xEntry THEN
    nFrom     := nPrev;
    xAdvLatch := FALSE;
END_IF
nPrev := nStep;

CASE nStep OF
    STEP_PICK_DN, STEP_PICK_UP, STEP_PLACE_DN, STEP_PLACE_UP:
        tPreset := T#2S;
    STEP_EXTEND, STEP_RETRACT:
        tPreset := T#3S;
    STEP_GRIP, STEP_RELEASE:
        tPreset := T#500MS;           // dwell steps
ELSE
    tPreset := T#0S;                  // IDLE, FAULT, illegal: timer idle
END_CASE

// IN is FALSE on the entry scan, which restarts the timer from zero
tmrStep(IN := (NOT xEntry) AND (tPreset > T#0S), PT := tPreset);
tStepTime := tmrStep.ET;

// ===== E. Outputs (Moore: functions of nStep only; each output assigned once) =====
xZDown_SV  := (nStep = STEP_PICK_DN) OR (nStep = STEP_GRIP)
              OR (nStep = STEP_PLACE_DN) OR (nStep = STEP_RELEASE);
xGrip_SV   := (nStep >= STEP_GRIP)   AND (nStep <= STEP_PLACE_DN);
xXExt_SV   := (nStep >= STEP_EXTEND) AND (nStep <= STEP_PLACE_UP);
xFaultLamp := (nStep = STEP_FAULT);

// Count one completed cycle on the RETRACT -> IDLE transition
IF xEntry AND (nStep = STEP_IDLE) AND (nFrom = STEP_RETRACT) THEN
    udiCycles := udiCycles + 1;
END_IF
```

The range comparisons (`>=`, `<=`) for `xGrip_SV` and `xXExt_SV` depend on the numeric ordering of steps. If steps are later inserted or reordered, revisit them. Explicit equality lists are more robust against edits, at the cost of longer expressions.

**Equivalent ladder representation**

```plaintext
|--[ ]--     normally-open contact          |--[/]--    normally-closed contact
|--( )       output coil                    [EQU a,b]   equal    [NEQ a,b]  not equal
[MOV s -> d] move                           [TON name PRE x]  on-delay timer

Rung B0   Default: stay in current step
|--[MOV nStep -> nNext]

Rung B1   IDLE -> PICK_DN
|--[EQU nStep,0]--[ ]CycleReq--[ ]Home--[ ]PartPresent--[ ]StopHealthy--[ ]AdvOK--[MOV 1 -> nNext]

Rung B2   PICK_DN -> GRIP
|--[EQU nStep,1]--[ ]ZDown_LS--[ ]AdvOK--[MOV 2 -> nNext]

Rung B3   GRIP -> PICK_UP (dwell)
|--[EQU nStep,2]--[ ]T_Step.DN--[ ]AdvOK--[MOV 3 -> nNext]

   ... Rungs B4 to B9 follow the same form for steps 3 to 8 and the fault reset ...

Rung B10  Global fault (placed last: last write wins)
|--[NEQ nStep,0]--[NEQ nStep,99]--[/]StopHealthy--[MOV 99 -> nNext]

Rung C1   Commit
|--[MOV nNext -> nStep]

Rung E1   ZDown_SV
|--[EQU nStep,1]--+--( )ZDown_SV
|--[EQU nStep,2]--+
|--[EQU nStep,5]--+
|--[EQU nStep,6]--+
```

In ladder, later rungs overwrite earlier writes to `nNext`, which is why the global fault rung comes last.

**Why this works**

- **One transition per scan.** Every transition reads `nStep`, which changes only in the commit statement.
- **The timer is called unconditionally.** A timer function block that is skipped (for example inside a `CASE` branch) stops updating and keeps stale values. Driving `IN` from the entry flag restarts it cleanly on each step.
- **No inherited time.** On the entry scan `IN` is FALSE, so `Q` is FALSE and `ET` is zero. A new step never inherits the previous step's elapsed time.
- **Faults cannot be overwritten.** `nFaultStep` and `eFault` are written only from outside the IDLE and FAULT steps.
- **Illegal values are caught.** The `ELSE` branch routes any undefined `nStep` to FAULT instead of stalling silently.

**Output: one normal cycle**

| Event | `nStep` | Outputs ON |
| --- | --- | --- |
| Power-up initialization | 0 (IDLE) | none |
| Start pressed, home, part present | 1 (PICK_DN) | `xZDown_SV` |
| `xZDown_LS` made | 2 (GRIP) | `xZDown_SV`, `xGrip_SV` |
| 0.5 s dwell elapsed | 3 (PICK_UP) | `xGrip_SV` |
| `xZUp_LS` made | 4 (EXTEND) | `xGrip_SV`, `xXExt_SV` |
| `xXExt_LS` made | 5 (PLACE_DN) | `xZDown_SV`, `xGrip_SV`, `xXExt_SV` |
| `xZDown_LS` made | 6 (RELEASE) | `xZDown_SV`, `xXExt_SV` |
| 0.5 s dwell elapsed | 7 (PLACE_UP) | `xXExt_SV` |
| `xZUp_LS` made | 8 (RETRACT) | none |
| `xXRet_LS` made | 0 (IDLE) | none (`udiCycles` incremented) |

**Output: timeout fault**

| Event | `nStep` | `eFault` | `nFaultStep` | Outputs ON |
| --- | --- | --- | --- | --- |
| Step 1 active, air supply lost, Z never reaches bottom | 1 | NONE | 0 | `xZDown_SV` |
| 2 s elapse, `tmrStep.Q` becomes TRUE | 99 (FAULT) | STEP_TIMEOUT | 1 | `xFaultLamp` |
| Operator presses reset, stop healthy | 0 (IDLE) | NONE | 1 (retained for logging) | none |

### Pattern 2: Table-Driven (Drum-Style) Sequencer

The step logic is moved into a data table. A generic engine reads the active row, applies its output pattern, and checks its transition condition. Adding or changing steps means editing data, not logic.

**Table layout** (dense indices are required because the step number is the array index)

| Index | Name | Output word (bit 2 = X, bit 1 = Grip, bit 0 = Z) | Condition ID | Timeout | Dwell |
| --- | --- | --- | --- | --- | --- |
| 0 | IDLE | `16#0000` | 1 (start permit) | none | no |
| 1 | PICK_DN | `16#0001` | 2 (`xZDown_LS`) | 2 s | no |
| 2 | GRIP | `16#0003` | 3 (step timer done) | 0.5 s | yes |
| 3 | PICK_UP | `16#0002` | 4 (`xZUp_LS`) | 2 s | no |
| 4 | EXTEND | `16#0006` | 5 (`xXExt_LS`) | 3 s | no |
| 5 | PLACE_DN | `16#0007` | 2 (`xZDown_LS`) | 2 s | no |
| 6 | RELEASE | `16#0005` | 3 (step timer done) | 0.5 s | yes |
| 7 | PLACE_UP | `16#0004` | 4 (`xZUp_LS`) | 2 s | no |
| 8 | RETRACT | `16#0000` | 6 (`xXRet_LS`) | 3 s | no |

**Example**

```pascal
TYPE ST_Step :
STRUCT
    wOutputs : WORD;   // output bit pattern for this step
    nCondId  : INT;    // index of the transition condition
    tTimeout : TIME;   // watchdog or dwell preset; T#0S = no timer
    xDwell   : BOOL;   // TRUE: timer expiry is the normal exit, not a fault
END_STRUCT
END_TYPE
```

```pascal
VAR CONSTANT
    LAST_STEP : INT := 8;
END_VAR
VAR
    aStep : ARRAY[0..8] OF ST_Step := [
        (wOutputs := 16#0000, nCondId := 1, tTimeout := T#0S,    xDwell := FALSE),
        (wOutputs := 16#0001, nCondId := 2, tTimeout := T#2S,    xDwell := FALSE),
        (wOutputs := 16#0003, nCondId := 3, tTimeout := T#500MS, xDwell := TRUE),
        (wOutputs := 16#0002, nCondId := 4, tTimeout := T#2S,    xDwell := FALSE),
        (wOutputs := 16#0006, nCondId := 5, tTimeout := T#3S,    xDwell := FALSE),
        (wOutputs := 16#0007, nCondId := 2, tTimeout := T#2S,    xDwell := FALSE),
        (wOutputs := 16#0005, nCondId := 3, tTimeout := T#500MS, xDwell := TRUE),
        (wOutputs := 16#0004, nCondId := 4, tTimeout := T#2S,    xDwell := FALSE),
        (wOutputs := 16#0000, nCondId := 6, tTimeout := T#3S,    xDwell := FALSE)
    ];
    axCond : ARRAY[1..6] OF BOOL;
    wOut   : WORD;
END_VAR
```

Engine (the same commit, entry, and timer structure as the step-counter pattern surrounds it):

```pascal
// Condition flags computed once per scan
axCond[1] := xCycleReq AND xHome AND xPartPresent AND xStopHealthy;
axCond[2] := xZDown_LS;
axCond[3] := tmrStep.Q;
axCond[4] := xZUp_LS;
axCond[5] := xXExt_LS;
axCond[6] := xXRet_LS;

// Transition: guard the array index BEFORE using it
nNext := nStep;
IF (nStep >= 0) AND (nStep <= LAST_STEP) THEN
    IF axCond[aStep[nStep].nCondId] AND xAdvOK THEN
        IF nStep = LAST_STEP THEN nNext := 0; ELSE nNext := nStep + 1; END_IF
    END_IF
    // Watchdog from the table: dwell steps exit normally, others fault
    IF tmrStep.Q AND (NOT aStep[nStep].xDwell) THEN
        eFaultReq := E_SeqFault.STEP_TIMEOUT;
    END_IF
ELSIF nStep <> STEP_FAULT THEN
    eFaultReq := E_SeqFault.ILLEGAL_STEP;
END_IF

// Timer preset from the table
IF (nStep >= 0) AND (nStep <= LAST_STEP) THEN
    tPreset := aStep[nStep].tTimeout;
ELSE
    tPreset := T#0S;
END_IF

// Outputs from the table
IF (nStep >= 0) AND (nStep <= LAST_STEP) THEN
    wOut := aStep[nStep].wOutputs;
ELSE
    wOut := 16#0000;
END_IF
xZDown_SV := wOut.0;      // partial bit access; some platforms need (wOut AND 16#0001) <> 0
xGrip_SV  := wOut.1;
xXExt_SV  := wOut.2;
```

Array initializer syntax, struct literals, and partial bit access syntax vary by platform. Verify them in the vendor documentation.

**Trade-offs**

- The table doubles as documentation and can be reviewed against the step table line by line.
- Recipe-driven machines can load alternative tables at runtime.
- The engine is written and tested once.
- Out-of-range indices can cause a runtime fault on some controllers, so always bounds-check before indexing.
- Conditions are less visible than in a `CASE`, so reviewers must cross-reference the table and the condition list.
- Branches and loops need extra columns (for example an alternate-next index) or logic outside the table.

### Pattern 3: Shift-Register Ring Sequencer

A one-hot ring uses one bit per step in a word. A single `1` circulates: each transition shifts it one position. Step *n* is active when bit *n* is set.

**Example**

```pascal
VAR
    wRing   : WORD := 16#0001;   // bit 0 = IDLE
    xTrans  : BOOL;
END_VAR

// Conditions selected by the active bit
xTrans := (wRing.0 AND xStartPermit)
       OR (wRing.1 AND xZDown_LS)
       OR (wRing.2 AND tmrStep.Q)
       OR (wRing.3 AND xZUp_LS)
       OR (wRing.4 AND xXExt_LS)
       OR (wRing.5 AND xZDown_LS)
       OR (wRing.6 AND tmrStep.Q)
       OR (wRing.7 AND xZUp_LS)
       OR (wRing.8 AND xXRet_LS);

IF xTrans AND xAdvOK THEN
    IF wRing.8 THEN
        wRing := 16#0001;            // wrap around to IDLE
    ELSE
        wRing := SHL(wRing, 1);
    END_IF
END_IF

// Outputs from bits
xZDown_SV := wRing.1 OR wRing.2 OR wRing.5 OR wRing.6;
xGrip_SV  := wRing.2 OR wRing.3 OR wRing.4 OR wRing.5;
xXExt_SV  := wRing.4 OR wRing.5 OR wRing.6 OR wRing.7;
```

`xStartPermit` stands for the conjunction of cycle request, home, part present, and stop healthy.

**Ladder equivalent:** A bit-shift-left instruction (named BSL on some platforms) operates on a bit array with a control structure. It is typically edge-triggered on the rung transition, so the advance condition is built from the active step's transition and passed through a one-shot. Instruction names, parameters, and trigger behavior vary by vendor.

**Integrity check:** A ring word is valid only when exactly one bit is set. Any other value is an illegal state and must go to FAULT:

$$w \neq 0 \;\land\; (w \;\&\; (w-1)) = 0$$

In ST this needs integer conversion because bit-string types do not support arithmetic in strict IEC code:

```pascal
xRingValid := (wRing <> 16#0000) AND
              ((wRing AND UINT_TO_WORD(WORD_TO_UINT(wRing) - 1)) = 16#0000);
```

**Trade-offs**

- It is compact, and active-step indication is visible as a bit pattern.
- It is a natural fit for ladder.
- Branches and fault steps are awkward: a fault is not a position on the ring.
- It is retentive-sensitive. A corrupted word can hold two bits or none, so the integrity check is mandatory.
- Edits that insert steps shift all bit assignments.

### Pattern 4: Drum Instructions (SQO, SQI, SQC)

Some platforms provide **sequencer** or **drum** instructions that emulate an electromechanical drum controller. A table of words has one row per step, and a position counter selects the active row. On each advance, the sequencer outputs the selected row, through a mask, to an output word. Allen-Bradley platforms use the instructions SQO (sequencer output), SQI (sequencer input), and SQC (sequencer compare). Mitsubishi, Omron, and other vendors provide comparable drum instructions. Names, parameters, position numbering, and end-of-table behavior vary by vendor, so verify them.

**Typical parameters (generic)**

| Parameter | Meaning |
| --- | --- |
| File / table | Array of words, one row per step |
| Mask | Bits of the destination that the instruction is allowed to change |
| Destination | Output word that receives the masked row |
| Control | Structure holding position, length, enable and done bits |
| Length | Number of steps |
| Advance trigger | Usually a false-to-true transition of the rung condition |

**Example (generic notation)**

```plaintext
Rung D1   Step-complete detection for the active step
|--[ ]Step_Complete--[ONS]--[ ]Advance_Pulse

Rung D2   Drum output
|--[ ]Advance_Pulse--[SQO Table=Drum_Tbl Mask=16#0007 Dest=Out_Word Control=Drum_CTL Length=9]

Rung D3   Step-complete (condition) selection by position
|--[EQU Drum_CTL.POS,1]--[ ]ZDown_LS--+--( )Step_Complete
|--[EQU Drum_CTL.POS,2]--[ ]T_Dwell.DN-+
|--[EQU Drum_CTL.POS,3]--[ ]ZUp_LS----+
   ... one branch per step ...
```

Some platforms reserve a position 0 as a start-up row, and the position handling at the last row and at reset varies. Verify before relying on step numbering.

**Trade-offs**

- It is very compact for fixed, linear output patterns, and the table is easy to edit.
- Branching, retries, timeouts, and fault handling must be built around the instruction.
- The transition conditions still need external logic, as in the third rung above.
- The instruction advances only on its trigger, so a missed trigger leaves the sequencer waiting. Add a timeout supervisor.

### Pattern 5: Seal-In Step Ladder

The classic relay-style sequencer gives each step a coil that is energized by its entry condition OR its own contact, and dropped by the next step's coil.

**Boolean form** (`·` = AND, `+` = OR, `/` = NOT; `Xn` = coil for step *n*):

```plaintext
X0 = ( FirstScan + X8·XRet_LS + X0 ) · /X1 · /Fault
X1 = ( X0·StartPermit + X1 ) · /X2 · /Fault
X2 = ( X1·ZDown_LS + X2 ) · /X3 · /Fault
 ...
Xn = ( X(n-1)·Cond(n-1) + Xn ) · /X(n+1) · /Fault
X8 = ( X7·ZUp_LS + X8 ) · /X0 · /Fault
```

**Ladder form of one step**

```plaintext
Rung  X2 (GRIP)
|--[ ]X1--[ ]ZDown_LS--+--[/]X3--[/]Fault--( )X2
|                      |
|--[ ]X2---------------+
```

**Rung ordering:** Place the rungs in descending order (X8 first, X0 last). Each step's rung then sees its successor already set in the same scan and drops cleanly. At the wrap-around from X8 to X0, X8 and X0 can both be true for one scan because X0 is evaluated last. Outputs must tolerate this overlap, or the step-counter pattern with buffering should be used instead.

**Trade-offs**

- It is intuitive for electricians and fail-safe on power loss when coils are non-retentive, since all steps drop and the first-scan bit re-enters step 0.
- A mistake in a single rung can silently create two active steps. An integrity check on the step coils is recommended.
- Large sequences become long and hard to audit.

### Pattern 6: Sequential Function Chart (SFC)

**Sequential Function Chart (SFC)** is the IEC 61131-3 language for sequences, derived from GRAFCET (IEC 60848). A program is drawn as *steps* (boxes) connected by *transitions* (bars). Each step has associated *actions*, and each transition has a Boolean condition.

**Elements**

- **Initial step:** the step active at startup (drawn with a double border).
- **Step flags:** `StepName.X` is TRUE while the step is active. `StepName.T` holds the elapsed time since activation.
- **Selection branch (divergence/convergence):** exactly one path is taken, selected by mutually exclusive transition conditions.
- **Simultaneous branch:** several paths run in parallel and synchronize at a join, which waits for all of them to finish.
- **Jumps:** transitions to a named step, used for loops and returns.

**Action qualifiers**

| Qualifier | Meaning |
| --- | --- |
| N | Non-stored: active only while the step is active |
| S | Set (stored): remains active after the step ends until reset |
| R | Reset: deactivates a stored action |
| L | Time-limited: active for a fixed time after activation |
| D | Time-delayed: starts a fixed time after activation |
| P | Pulse: active for one execution on activation |
| SD / DS / SL | Combinations of stored with delayed or limited |

**Example: the pick-and-place cycle in SFC form**

| Step | Action(s) with qualifier | Transition to next |
| --- | --- | --- |
| S0 IDLE (initial) | none | `CycleReq AND Home AND PartPresent AND StopHealthy` |
| S1 PICK_DN | `ZDown` (S) | `xZDown_LS` |
| S2 GRIP | `Grip` (S) | `S2.T >= T#500MS` |
| S3 PICK_UP | `ZDown` (R) | `xZUp_LS` |
| S4 EXTEND | `XExt` (S) | `xXExt_LS` |
| S5 PLACE_DN | `ZDown` (S) | `xZDown_LS` |
| S6 RELEASE | `Grip` (R) | `S6.T >= T#500MS` |
| S7 PLACE_UP | `ZDown` (R) | `xZUp_LS` |
| S8 RETRACT | `XExt` (R) | `xXRet_LS`, then jump to S0 |

Stored actions persist until explicitly reset, so an abort or fault must reset every stored action (or the project must use non-stored actions with explicit step lists). Otherwise outputs can remain on after the sequencer leaves the step that set them.

**Considerations**

- Timeout supervision is not built into SFC. Add a timer on `StepName.T` for each waiting step and route it to a fault.
- Execution details vary by platform: for example how many transitions can fire in one scan, and the order of action execution. Verify them in the vendor documentation [Unverified for any specific vendor].
- Online monitoring shows the active step highlighted graphically, which many technicians find easier than reading registers.

### Pattern Comparison

| Pattern | Step storage | Branching | Scan-order sensitive | Online visibility | Best for |
| --- | --- | --- | --- | --- | --- |
| Step counter with buffering | `INT` | Easy (any `nNext`) | No | Step number and name | General machine sequences |
| Table-driven | `INT` index plus table | Needs extra columns | No (with buffering) | Index and table row | Long, regular sequences, recipes |
| Shift-register ring | Bit pattern in a word | Awkward | Yes | Bit pattern | Short linear ladder sequences |
| Drum instruction | Position counter | Poor | Trigger dependent | Position counter | Fixed output patterns |
| Seal-in ladder | One coil per step | Moderate | Yes | Energized coils | Small relay-style sequences |
| SFC | Vendor-managed | Native selection and parallel | Vendor dependent | Graphical | Long sequences with parallel paths |

### Branching, Looping, and Skipping Steps

A step counter handles non-linear flow cleanly because each transition assigns an explicit destination:

**Example**

```pascal
// Selection branch: inspection result decides the path
STEP_INSPECT:
    IF xInspectDone THEN
        IF xPartOK THEN
            nNext := STEP_PLACE_GOOD;
        ELSE
            nNext := STEP_PLACE_REJECT;
        END_IF
    END_IF

// Repeat loop: perform the same step N times
STEP_DRILL:
    IF xDrillDone THEN
        nHoles := nHoles + 1;                 // evaluated once per transition
        IF nHoles >= nHolesRequired THEN
            nNext := STEP_CLEAR;
        ELSE
            nNext := STEP_INDEX;              // jump back to index to next position
        END_IF
    END_IF
```

**Rules for branching**

- Guards on a selection branch must be **mutually exclusive**, or an explicit priority (for example `IF ... ELSIF`) must resolve conflicts.
- Never use `nStep + 1` for destinations in a program that may be edited. Use named constants.
- A loop counter must be updated exactly once per pass, in the transition that leaves the looping step. Put it inside the transition so it runs only when the transition fires, not on every scan.
- **Parallel paths** are best implemented as separate sequencers (each with its own step register) plus a *join bit* that the parent waits for. Do not let two sequencers write the same register.
- **Skipping steps** (for example a recipe that omits grip) can be implemented as an alternate destination in the transition or as a "skip" flag column in a table-driven design.

### Step Timing, Timeouts, and Cycle Monitoring

**Cycle time and throughput**

$$T_{cycle} = \sum_{i=1}^{N} t_i$$

For the nominal times in the step table, the step times sum to 8.0 s, so a machine that restarts immediately would achieve about

$$\text{parts per hour} = \frac{3600}{T_{cycle}} = \frac{3600}{8.0} = 450$$

Waiting time in IDLE, operator actions, and scan-related latency lower the real figure [Inference].

**Watchdog preset selection**

$$PT_i = k \cdot t_{nominal,i}, \qquad k \approx 1.5 \text{ to } 2$$

A smaller $k$ detects failures sooner but risks nuisance faults when real timing drifts. A larger $k$ is tolerant but lets a failing machine run longer before it stops. Keep presets in an HMI-editable parameter structure, not hard-coded.

**Detection latency.** The timer is evaluated after the commit and its output is read by the transition logic on the next scan, so a timeout is typically declared within about

$$t_{detect} \approx PT + (1 \text{ to } 2) \cdot T_{scan}$$

of the step entry. This is an estimate that depends on the program structure and task configuration [Inference].

**Dwell vs. watchdog.** A timer that ends a step normally (dwell) and a timer that supervises a step (watchdog) must be distinguished in the logic, as the dwell exclusion in the fault override above does. A single shared timer works because only one step is active at a time.

**Step-time statistics (drift monitoring).** Record the actual time of each completed step. An exponentially weighted moving average can track the trend for step *i*:

$$\bar{t}_{i,n} = \bar{t}_{i,n-1} + \alpha \,(t_{i,n} - \bar{t}_{i,n-1}), \qquad 0 < \alpha \le 1$$

A warning when $t_{i,n}$ exceeds the average by a chosen margin (for example 30 percent) can reveal wear, leaks, or degrading sensors before a hard timeout occurs. The smoothing factor and warning margin are tuning choices, not standards [Inference].

**Sensor debounce.** An on-delay on a noisy limit switch before it is used as a transition condition avoids false step completion:

```pascal
fbDebounce(IN := xZDown_Raw, PT := T#30MS);
xZDown_LS := fbDebounce.Q;
```

### Operating Modes and Step Control

| Mode | Advance rule | Typical use |
| --- | --- | --- |
| Auto, continuous | Transitions fire as soon as conditions are true; the cycle restarts automatically | Production |
| Single cycle | One pass through the steps, then the cycle request is cleared | Setup, first-article runs |
| Step-by-step | A transition requires its condition AND an operator authorization | Commissioning, troubleshooting |
| Manual / jog | The sequencer is held in IDLE; separate interlocked logic drives outputs | Maintenance |
| Homing | A dedicated sequence drives actuators to home using sensor feedback | Recovery after a fault or power loss |

**Command bits and their meaning**

- **Start:** requests a cycle (accepted only in IDLE with a healthy stop circuit).
- **Cycle stop:** finish the current cycle, then return to IDLE and wait.
- **Hold (pause):** two common meanings exist, and they must be defined explicitly. *Hold at step boundary* lets the current step finish and blocks the next transition. *Immediate hold* freezes outputs immediately. Immediate hold with single-solenoid spring-return valves lets the actuators return to rest, which may be unsafe.
- **Abort / stop:** goes to the fault step (or a controlled stop step) according to the risk assessment.
- **Reset:** clears the fault and returns to IDLE only when the fault cause has cleared.

In step-by-step mode, an advance press authorizes the next transition. The authorization is latched and cleared when the step changes, so a press made slightly before the condition is true is not lost. Whether to allow pre-authorization is a design choice and should be documented for operators.

**Key Points**

- Gate all transitions through one "advance permitted" signal so that mode behavior is defined in a single place.
- Keep manual outputs and sequence outputs in separate sections and select between them by mode, so one output is never driven from two places.

### Interlocks and Permissives

A sequencer decides what *should* happen next. **Interlocks** independently decide what is *permitted* (for example, the X axis may move only while the Z axis is up). Keeping them separate means a sequencer bug cannot, by itself, command an unsafe motion.

- Implement interlocks as conditions on the output command or on the transition into a step.
- With single-solenoid valves that *hold* a position by staying energized, interlock the *change* of command, not the held state. De-energizing a held output to satisfy an interlock would let the spring return the actuator.
- Interlocks that protect people are safety functions. They require safety-rated devices and logic, as described below.

### Fault Handling and Recovery

- Define a **safe output pattern** for the fault step. In the example, all outputs de-energize, so the gripper opens and may drop the part. Whether to open, hold, or use a different valve type depends on the application's risk assessment.
- Require an **explicit operator reset**, and block it while the cause persists (here `xStopHealthy` must be TRUE).
- Capture **first-out data**: the fault cause (`eFault`) and the step that was active (`nFaultStep`) at the moment of the fault. Do not overwrite them while in the fault step.
- Choose a **recovery strategy** deliberately:

| Strategy | Description | Advantage | Risk or cost |
| --- | --- | --- | --- |
| Reset to IDLE | The operator restores the machine manually, then the sequence restarts at step 0 | Simplest | Relies on the operator to restore a safe starting condition |
| Automatic homing | A separate sequence drives actuators to known positions | Repeatable and fast | Extra logic; must consider a part held in the gripper |
| Resume interrupted step | Re-enter the step stored in `nFaultStep` after the cause is cleared | Little lost production | Valid only if actuators and outputs match the step and the resumed motion is safe |
| Retentive step | The step register survives power loss | Continues after a power cycle | Risk of unexpected motion on restart |

- **Standard PLC sequencer logic is not a safety function.** Emergency stops, guarding, and light curtains require safety-rated devices and logic designed to standards such as ISO 13849-1 or IEC 62061. The sequencer should *monitor* those circuits, not replace them.

### Initialization and Power-Cycle Behavior

- Force a known initial step using a first-execution flag (`xInit : BOOL := TRUE`, cleared after the first pass) or a platform-specific first-scan bit or startup block. Names and behavior vary by vendor.
- Decide whether the step register is **retentive**. A retentive register resumes mid-sequence after power returns, which risks unexpected motion. A non-retentive register restarts at step 0, which may leave a part in the gripper or an actuator extended. Many designs restart in IDLE or FAULT and require homing.
- Initialize the "previous step" register to the initial step. Otherwise the first scan reports a spurious step-entry event.
- After a program download or a STOP-to-RUN transition, confirm that the step register holds a valid value. The `ELSE` branch of the `CASE` or the one-hot integrity check provides this range check.

### Diagnostics and HMI

- Display the step number, a **step name** (via lookup), the **time in step**, the **expected time**, `eFault`, and `nFaultStep`.
- Provide a **"waiting for" message** for each step. This is one of the most valuable diagnostic features because it tells the technician exactly which condition the sequencer is waiting for.

**Example**

```pascal
FUNCTION F_WaitingFor : STRING(40)
VAR_INPUT
    nStepIn : INT;
END_VAR

CASE nStepIn OF
    0:  F_WaitingFor := 'Start, home, part present';
    1:  F_WaitingFor := 'Z cylinder at bottom';
    2:  F_WaitingFor := 'Grip dwell timer';
    3:  F_WaitingFor := 'Z cylinder at top';
    4:  F_WaitingFor := 'X cylinder extended';
    5:  F_WaitingFor := 'Z cylinder at bottom';
    6:  F_WaitingFor := 'Release dwell timer';
    7:  F_WaitingFor := 'Z cylinder at top';
    8:  F_WaitingFor := 'X cylinder retracted';
    99: F_WaitingFor := 'Operator reset';
ELSE
    F_WaitingFor := 'Undefined step';
END_CASE
```

- **Log step changes** (timestamp, `nFrom`, new `nStep`) in a ring buffer for post-mortem analysis.
- Do not allow the HMI to write the step register directly in production. If a "jump to step" function is needed for commissioning, route it through a protected, key-switch-enabled command that the transition logic consumes.

### Testing and Commissioning

1. **Review against the step table.** Each row must map to one transition, one set of outputs, and one timeout. Confirm there are no extra or missing rows.
2. **Dry-run with actuators disabled** (or valves disconnected). Force or simulate sensor inputs to walk through every step. Confirm that outputs match the table exactly.
3. **Test every timeout** by withholding the expected sensor, and confirm a transition to FAULT within the preset plus detection latency.
4. **Test the stop circuit** in every step, including IDLE and FAULT.
5. **Test illegal conditions:** both limit switches of one cylinder true, Start held during reset, a sensor stuck true or false, and an absent part.
6. **Inject an illegal step value** in a test environment and confirm that the machine goes to FAULT.
7. **Test every mode and every mode change,** including a switch from auto to step-by-step in the middle of a cycle.
8. **Test power cycling** in every step against the retentive or non-retentive decision.
9. **Measure coverage** of transitions exercised:

$$C_{trans} = \frac{T_{exercised}}{T_{total}}$$

Aim for full step and transition coverage before commissioning. Use online monitoring to watch `nStep`, `nNext`, and the timer elapsed value, and confirm that exactly one transition occurs per scan.

### Common Pitfalls

- **Unguarded increment:** `nStep := nStep + 1` or an `ADD` instruction that runs every scan advances the sequencer repeatedly.
- **Same-scan cascades:** separate `IF` statements or rungs that each test and write the step register can skip steps. Use one `CASE` or next-step buffering.
- **Missing timeouts:** the machine hangs silently while waiting for a failed sensor.
- **Timers called conditionally:** a timer inside a branch freezes when the branch is inactive. Call it every scan and drive `IN` from the step.
- **Edge detectors not called every scan:** they miss edges.
- **Multiple writers to the step register or an output:** assign each from exactly one place.
- **Reliance on step ordering in range comparisons:** inserting a step silently changes output behavior.
- **Out-of-range array index** in table-driven designs: bounds-check before indexing.
- **Stored SFC actions left set after an abort:** outputs remain on without an active step.
- **Time-only steps used where feedback exists:** the sequence continues even though the physical action failed.
- **Fault reset while the cause persists:** the machine faults again immediately, or worse, restarts into a hazard.
- **Retentive step register without a recovery plan:** the machine can move unexpectedly after power returns.
- **Dead steps:** a step with no exit under some input combination.

### Design Checklist

- Step table and flow diagram written before coding.
- Named constants or an enumeration for every step, with a documented numbering scheme.
- Next-step buffering (or an equivalent single-writer scheme), with one transition per scan.
- Feedback-based transitions with a watchdog timeout, and dwell steps documented as such.
- Fault step with safe outputs, first-out capture, and an explicit reset.
- Initialization, plus a range or integrity check on the step register.
- Outputs derived from the step only, each assigned in exactly one place.
- Operating modes with a single, documented advance rule.
- Interlocks kept separate from the sequence logic.
- HMI shows step number, name, time in step, "waiting for" text, fault cause, and fault origin.
- Safety functions implemented in safety-rated hardware or logic.
- Test plan covering every step, transition, timeout, mode, and the stop circuit.

**Key Points**

- A step sequencer executes an ordered list of steps with one active step, feedback-based transitions, and outputs derived from the active step.
- Next-step buffering gives deterministic, one-transition-per-scan behavior regardless of rung or statement order.
- Step counters, table-driven tables, rings, drum instructions, seal-in coils, and SFC all implement the same idea, with different trade-offs in readability, branching support, and scan-order sensitivity.
- Every waiting step needs a watchdog timeout, and every sequencer needs a fault step, a reset policy, and a defined power-up behavior.
- Diagnostics such as "waiting for" messages, time in step, and first-out fault data reduce downtime far more than their programming cost.

**Conclusion**

Choose the pattern to match the machine and the people who maintain it. A step counter with next-step buffering is a sound default for most cyclic machines, with a table-driven variant for long or recipe-driven sequences and SFC for sequences with parallel paths. Seal-in coils, rings, and drum instructions suit short, linear sequences. In every case, write the step table first, map each row to one transition and one output pattern, add timeouts and a fault step, and test every transition and timeout on the real hardware. Timer semantics, array syntax, SFC execution rules, and drum instruction behavior vary by platform, so confirm them against the target controller's documentation.

**Related Topics**

- Sequential Function Chart (SFC) and GRAFCET
- State machines in Ladder Diagram and Structured Text
- Drum and sequencer instructions (SQO, SQI, SQC and vendor equivalents)
- Manual/Auto mode management and interlocking
- Homing and recovery sequences
- Alarm handling and first-out annunciation
- Parallel sequences, joins, and inter-machine handshaking
- Recipe-driven and table-driven sequencing
- Safety-rated logic and monitoring of safety circuits (ISO 13849-1, IEC 62061)
- HMI step visualization and step-through commissioning tools
- Simulation and automated testing of PLC sequences
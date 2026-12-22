## State Machines in Structured Text

A **finite state machine (FSM)** models a controller as a finite set of *states*, the *transitions* between them, and the *actions* performed in each state. **Structured Text (ST)** is the high-level, Pascal-like textual language of IEC 61131-3. Its `CASE`, `IF`, and loop constructs, typed variables, and function blocks make it well suited to FSMs, especially large or data-rich ones. This reference covers state representation, the `CASE` statement, three structuring patterns, timeouts, fault handling, table-driven and object-oriented variants, hierarchy, diagnostics, and testing, using one complete worked example.

### Why Structured Text Suits State Machines

**Strengths**

- The `CASE` statement maps one-to-one onto "if in state X, do Y." The state table in the specification and the code have nearly identical structure.
- Enumerated types (where supported) give states readable names and compile-time type checking.
- Text diffs cleanly in version control, so code review and change tracking are straightforward.
- Arrays, structures, loops, and functions allow data-driven FSMs and compact diagnostics.
- A large state count costs only more lines, not more screen area.

**Limitations**

- Online "power flow" monitoring is less intuitive than in a graphical language. Technicians must read variable values instead.
- Tooling for monitoring structured text varies by vendor.
- Teams whose maintenance staff work only in ladder may find ST harder to troubleshoot.
- Syntax details (semicolons after `END_CASE`, enumeration support, case-selector types, object-oriented features) differ by platform. Verify them in the vendor documentation.

### Finite State Machine Fundamentals

| Element | Meaning | Structured Text realization |
| --- | --- | --- |
| State | A distinct condition of the machine with a defined set of outputs | An enumeration value or integer code held in one variable |
| Transition | A directed change from one state to another | An assignment to the next-state variable inside an `IF` |
| Guard condition | Boolean expression that must hold for a transition to fire | The `IF` condition |
| Action (output) | What the machine does while in, entering, or leaving a state | Assignments in an output section or entry/exit blocks |
| Initial state | State entered at startup or after reset | Initialization block executed once |
| Fault state | State holding a safe condition until an operator reset | A dedicated state with a guarded exit |

**Moore vs. Mealy**

- **Moore machine:** outputs depend only on the current state, $y = g(s)$. This is the recommended style because outputs cannot glitch with input noise.
- **Mealy machine:** outputs depend on state and inputs, $y = g(s, x)$. It is occasionally used for single-scan pulses but is harder to verify.

**Properties of a well-formed FSM**

- Exactly one active state at any time. A single state variable guarantees this by construction.
- Determinism: at most one transition fires per evaluation, with explicit priority when several guards could be true.
- Completeness: every state defines behavior for every input combination, including "stay."
- Recoverability: every state can reach a safe or idle state, and an undefined state value is routed to a fault.

### State Representation

#### Enumerated Types

IEC 61131-3 defines **enumerated data types**: a named list of values whose identifiers are used instead of magic numbers. A typical declaration (CODESYS / TwinCAT style) with an explicit base type follows. Syntax and base-type support vary by platform.

```pascal
TYPE E_FillState :
(
    IDLE     := 0,
    POSITION := 10,
    FILL     := 20,
    SETTLE   := 30,
    RELEASE  := 40,
    FAULT    := 90
) INT;
END_TYPE

TYPE E_FillFault :
(
    NONE          := 0,
    ESTOP         := 1,
    STEP_TIMEOUT  := 2,
    ILLEGAL_STATE := 3
) INT;
END_TYPE
```

Sparse codes (0, 10, 20, ...) let new states be inserted later without renumbering and keep the numeric value meaningful on an HMI.

#### Integer Constants (Portable Fallback)

If a platform lacks user-defined enumerations, use named integer constants. This loses compile-time type checking but keeps the code readable.

```pascal
VAR CONSTANT
    ST_IDLE     : INT := 0;
    ST_POSITION : INT := 10;
    ST_FILL     : INT := 20;
    ST_SETTLE   : INT := 30;
    ST_RELEASE  : INT := 40;
    ST_FAULT    : INT := 90;
END_VAR
```

#### Comparison

| Approach | Compile-time checking | Readability | HMI-friendly | Portability |
| --- | --- | --- | --- | --- |
| Enumeration | Strong | High | Numeric value shown, name via lookup | Varies by vendor |
| Named `INT` constants | None | Medium to high | Direct | Very high |
| Bare literals | None | Poor | Direct | Very high (not recommended) |
| One BOOL per state | None | Medium | Direct | Very high, but mutual exclusion is not guaranteed |

A single state variable cannot hold two values at once, so the "exactly one active state" property is guaranteed by construction. This is a key advantage over one-bit-per-state encodings.

### The CASE Statement

`CASE` selects one branch based on an integer-compatible or enumerated selector.

```pascal
CASE eState OF
    E_FillState.IDLE:                       // single label
        ;
    E_FillState.POSITION, E_FillState.FILL: // list of labels
        ;
    10..19:                                  // range of integer labels (integer selectors)
        ;
ELSE
    ;                                        // any value not matched above
END_CASE
```

**Semantics relevant to state machines**

- Exactly one branch executes per evaluation, or the `ELSE` branch if no label matches.
- IEC 61131-3 `CASE` has **no fall-through**. Unlike in C, no `break` is needed or available.
- Always include an `ELSE` branch that treats an unrecognized state as a fault. This covers memory corruption, a bad download, or an out-of-range write from an HMI.
- Label values must be constants (literals, constants, or enumeration members).

**Key Points**

- A single `CASE` over the state variable executes at most one transition per evaluation.
- A second `CASE` or independent `IF` that reads the state variable after a first block has changed it can cause a same-scan cascade (see below).

### Scan Cycle Considerations

A PLC executes a program cyclically: read inputs, execute logic, write outputs. Exact behavior (immediate I/O, task priorities, event tasks) varies by platform and configuration.

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{ovh}$$

Consequences for state machines:

1. **Minimum state dwell is one scan.** The machine cannot reliably react to an input pulse shorter than $T_{scan}$ unless it is latched in hardware or captured by an interrupt or fast input.
2. **ST assignments take effect immediately** within the scan. Any later statement that reads a variable sees the value just written.
3. **A state machine is a function evaluated once per scan.** Each scan should perform at most one transition per machine.

**The same-scan cascade problem.** This code can advance two states in one scan:

```pascal
IF eState = E_FillState.IDLE AND xStart THEN
    eState := E_FillState.POSITION;
END_IF
IF eState = E_FillState.POSITION AND xBottleInPlace THEN   // sees the NEW state
    eState := E_FillState.FILL;                            // IDLE -> POSITION -> FILL in one scan
END_IF
```

The intermediate state's outputs never appear, and its entry logic never runs. Three remedies exist:

- Use a single `CASE` (or one `IF ... ELSIF` chain) so only one branch can run.
- Use **next-state buffering** (the recommended pattern below), where all transitions read the committed state and write only a separate `NextState` variable.
- Intentionally allow multi-step advancement only where it is documented and harmless. This is rare.

### Execution Order of the Recommended Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 480" role="img" aria-label="Execution order of a Structured Text state machine function block">
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Structured Text State Machine Execution Order (svg_diagram)</text>
<rect x="60" y="45" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">A. Initialization (once) and input conditioning (edges, debounce)</text>
<rect x="60" y="115" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="146" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">B. Transitions: NextState = f(State, inputs, timer flags)</text>
<rect x="60" y="185" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="216" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">C. Commit: State := NextState (single writer)</text>
<rect x="60" y="255" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="286" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">D. Entry detection and step timer (called every scan)</text>
<rect x="60" y="325" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="356" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">E. Outputs: defaults first, then outputs = g(State) (Moore)</text>
<rect x="60" y="395" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="426" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">Output image written to physical outputs by the runtime</text>
<line x1="330" y1="97" x2="330" y2="113" stroke="#3b5ba5" stroke-width="2" marker-end="url(#stArr)" />
<line x1="330" y1="167" x2="330" y2="183" stroke="#3b5ba5" stroke-width="2" marker-end="url(#stArr)" />
<line x1="330" y1="237" x2="330" y2="253" stroke="#3b5ba5" stroke-width="2" marker-end="url(#stArr)" />
<line x1="330" y1="307" x2="330" y2="323" stroke="#3b5ba5" stroke-width="2" marker-end="url(#stArr)" />
<line x1="330" y1="377" x2="330" y2="393" stroke="#3b5ba5" stroke-width="2" marker-end="url(#stArr)" />
<path d="M600,421 L650,421 L650,71 L602,71" fill="none" stroke="#3b5ba5" stroke-width="2" marker-end="url(#stArr)" />
<text x="662" y="250" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(90 662 250)" text-anchor="middle">next scan</text>
</svg>

### Reference Application: Bottle Filling Station

All patterns below use this machine.

**Process description:** An operator presses Start. A conveyor runs until a sensor detects a bottle at the filling position. The fill valve opens until a flow totalizer reaches the target volume. A short settle dwell lets the nozzle drip. The conveyor then runs again until the bottle leaves the exit zone, and the machine returns to idle. A stop-circuit opening or any step that takes too long drives the machine to a fault state that requires an operator reset.

**I/O list (illustrative tag names)**

| Tag | Direction | Description |
| --- | --- | --- |
| `xStart` | Input | Start pushbutton (normally open) |
| `xReset` | Input | Fault reset pushbutton (normally open) |
| `xStopHealthy` | Input | Stop circuit wired normally closed, so TRUE = healthy |
| `xBottleInPlace` | Input | Bottle detected at filling position |
| `xBottleClear` | Input | Bottle has left the exit zone |
| `rFilledVolume` | Input | Flow totalizer, mL |
| `rTargetVolume` | Parameter | Fill setpoint, mL |
| `xConveyor` | Output | Conveyor motor contactor |
| `xFillValve` | Output | Fill valve solenoid |
| `xFlowReset` | Output | Zeroes the flow totalizer while TRUE |
| `xFaultLamp` | Output | Fault indicator |

**State table**

| State | Code | Outputs active | Exit condition | Next | Timer meaning |
| --- | --- | --- | --- | --- | --- |
| IDLE | 0 | none | Start edge AND stop healthy | POSITION | none |
| POSITION | 10 | `xConveyor`, `xFlowReset` | `xBottleInPlace` | FILL | 10 s timeout |
| FILL | 20 | `xFillValve` | `rFilledVolume >= rTargetVolume` | SETTLE | 15 s timeout |
| SETTLE | 30 | none | Dwell elapsed | RELEASE | 1 s dwell (not a fault) |
| RELEASE | 40 | `xConveyor` | `xBottleClear` | IDLE | 5 s timeout |
| FAULT | 90 | `xFaultLamp` | Reset edge AND stop healthy | IDLE | none |

Any of POSITION, FILL, SETTLE, or RELEASE goes to FAULT when the stop circuit opens. POSITION, FILL, and RELEASE also go to FAULT on timeout.

**State diagram**

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> POSITION : Start edge AND StopHealthy
    POSITION --> FILL : BottleInPlace
    FILL --> SETTLE : Volume reached
    SETTLE --> RELEASE : Dwell elapsed
    RELEASE --> IDLE : BottleClear
    POSITION --> FAULT : Stop open OR Timeout
    FILL --> FAULT : Stop open OR Timeout
    SETTLE --> FAULT : Stop open
    RELEASE --> FAULT : Stop open OR Timeout
    FAULT --> IDLE : Reset edge AND StopHealthy
```

### Pattern 1: Single CASE with Direct State Assignment

The simplest pattern writes the state variable directly inside each `CASE` branch. Outputs are set in the same branch.

**Example**

```pascal
// Defaults: every output is OFF unless a branch turns it ON
xConveyor := FALSE;
xFillValve := FALSE;

CASE eState OF
    E_FillState.IDLE:
        IF fbStartEdge.Q THEN
            eState := E_FillState.POSITION;
        END_IF

    E_FillState.POSITION:
        xConveyor := TRUE;
        IF xBottleInPlace THEN
            eState := E_FillState.FILL;
        END_IF

    E_FillState.FILL:
        xFillValve := TRUE;
        IF rFilledVolume >= rTargetVolume THEN
            eState := E_FillState.SETTLE;
        END_IF

    // ... remaining states ...
ELSE
    eState := E_FillState.FAULT;
END_CASE
```

**Characteristics**

- It is compact and readable for short, linear sequences.
- Only one branch runs per evaluation, so no cascade occurs within this `CASE`.
- Outputs are written before the transition test, so a state's outputs are applied for the scan in which it exits. In the example, `xFillValve` is still TRUE in the scan where FILL exits. The output image is written after the program, so the valve closes one scan later than a "state-derived" scheme might suggest. This is acceptable only if one scan of overshoot is harmless.
- Global transitions (stop circuit, timeouts) must be repeated in every branch or added after the `CASE`, where they can conflict with the branch result.
- Entry and exit actions are awkward because the branch has no notion of "first scan in this state."

Use this pattern for small, non-safety-relevant sequences. For machines with faults, timeouts, and entry actions, use Pattern 2.

### Pattern 2: Next-State Buffering (Recommended)

Transitions read the committed state `eState` and write only `eNext`. One commit statement copies `eNext` into `eState`. Entry detection, timers, and outputs run after the commit, so they see a consistent state.

**Benefits**

- Transition logic cannot cascade because it never sees its own result.
- Global overrides (faults) can be placed after the per-state logic, and "last write wins" gives clear priority.
- `eState` has a single writer, which simplifies debugging and review.
- A one-scan entry flag enables clean entry actions.

#### Declarations

```pascal
FUNCTION_BLOCK FB_FillStation
VAR_INPUT
    xStart         : BOOL;   // Start pushbutton (normally open)
    xReset         : BOOL;   // Fault reset pushbutton (normally open)
    xStopHealthy   : BOOL;   // Stop circuit, wired NC: TRUE = healthy
    xBottleInPlace : BOOL;   // Bottle at filling position
    xBottleClear   : BOOL;   // Bottle has left exit zone
    rFilledVolume  : REAL;   // Totalizer, mL (zeroed while xFlowReset is TRUE)
    rTargetVolume  : REAL;   // Setpoint, mL
END_VAR
VAR_OUTPUT
    xConveyor      : BOOL;
    xFillValve     : BOOL;
    xFlowReset     : BOOL;
    xFaultLamp     : BOOL;
    eState         : E_FillState;   // committed (current) state
    eFault         : E_FillFault;   // active fault cause
    eFaultOrigin   : E_FillState;   // state that was active when the fault occurred
    tTimeInState   : TIME;          // elapsed time in current step
    udiBottlesDone : UDINT;         // completed bottle counter
END_VAR
VAR
    xInit          : BOOL := TRUE;  // first-execution flag
    eNext          : E_FillState;   // computed next state
    ePrev          : E_FillState;   // state at end of previous scan
    eFrom          : E_FillState;   // state we most recently came from
    xEntry         : BOOL;          // TRUE for exactly one scan after a state change
    eFaultReq      : E_FillFault;   // fault request raised this scan
    xStepTimeout   : BOOL;
    tTimeout       : TIME;          // preset for the current state
    fbStartEdge    : R_TRIG;
    fbResetEdge    : R_TRIG;
    tmrState       : TON;           // one shared step timer
END_VAR
```

#### Body

**Example**

```pascal
// ===== A. Initialization and input conditioning =====
IF xInit THEN
    eState := E_FillState.IDLE;
    eNext  := E_FillState.IDLE;
    ePrev  := E_FillState.IDLE;
    eFrom  := E_FillState.IDLE;
    eFault := E_FillFault.NONE;
    xInit  := FALSE;
END_IF

fbStartEdge(CLK := xStart);     // edge detectors are called every scan
fbResetEdge(CLK := xReset);

// ===== B. Transition logic (reads eState, writes eNext) =====
eNext     := eState;                 // default: stay
eFaultReq := E_FillFault.NONE;

CASE eState OF
    E_FillState.IDLE:
        IF fbStartEdge.Q AND xStopHealthy THEN
            eNext := E_FillState.POSITION;
        END_IF

    E_FillState.POSITION:
        IF xBottleInPlace THEN
            eNext := E_FillState.FILL;
        END_IF

    E_FillState.FILL:
        IF rFilledVolume >= rTargetVolume THEN
            eNext := E_FillState.SETTLE;
        END_IF

    E_FillState.SETTLE:
        IF tmrState.Q THEN               // dwell elapsed
            eNext := E_FillState.RELEASE;
        END_IF

    E_FillState.RELEASE:
        IF xBottleClear THEN
            eNext := E_FillState.IDLE;
        END_IF

    E_FillState.FAULT:
        IF fbResetEdge.Q AND xStopHealthy THEN
            eFault := E_FillFault.NONE;
            eNext  := E_FillState.IDLE;
        END_IF

ELSE
    eFaultReq := E_FillFault.ILLEGAL_STATE;   // undefined state value
END_CASE

// Global (supervisory) transitions: evaluated after the CASE so they take priority
xStepTimeout := tmrState.Q AND (eState <> E_FillState.SETTLE);   // SETTLE's timer is a dwell

IF eFaultReq = E_FillFault.NONE THEN
    IF (eState <> E_FillState.IDLE) AND (eState <> E_FillState.FAULT) THEN
        IF NOT xStopHealthy THEN
            eFaultReq := E_FillFault.ESTOP;
        ELSIF xStepTimeout THEN
            eFaultReq := E_FillFault.STEP_TIMEOUT;
        END_IF
    END_IF
END_IF

IF eFaultReq <> E_FillFault.NONE THEN
    eFault       := eFaultReq;
    eFaultOrigin := eState;
    eNext        := E_FillState.FAULT;
END_IF

// ===== C. Commit (the only statement that writes eState after initialization) =====
eState := eNext;

// ===== D. Entry detection and step timer =====
xEntry := (eState <> ePrev);
IF xEntry THEN
    eFrom := ePrev;
END_IF
ePrev := eState;

CASE eState OF
    E_FillState.POSITION: tTimeout := T#10S;
    E_FillState.FILL:     tTimeout := T#15S;
    E_FillState.SETTLE:   tTimeout := T#1S;
    E_FillState.RELEASE:  tTimeout := T#5S;
ELSE
    tTimeout := T#0S;                     // IDLE, FAULT, illegal: timer idle
END_CASE

// IN is FALSE on the entry scan, which restarts the timer from zero
tmrState(IN := (NOT xEntry) AND (tTimeout > T#0S), PT := tTimeout);
tTimeInState := tmrState.ET;

// ===== E. Outputs (Moore: functions of eState only) =====
xConveyor  := FALSE;                      // defaults first, so nothing sticks ON
xFillValve := FALSE;
xFlowReset := FALSE;
xFaultLamp := FALSE;

CASE eState OF
    E_FillState.POSITION:
        xConveyor  := TRUE;
        xFlowReset := TRUE;               // zero the totalizer before filling
    E_FillState.FILL:
        xFillValve := TRUE;
    E_FillState.RELEASE:
        xConveyor  := TRUE;
    E_FillState.FAULT:
        xFaultLamp := TRUE;
END_CASE

// Entry action: count one completed bottle on the RELEASE -> IDLE transition
IF xEntry AND (eState = E_FillState.IDLE) AND (eFrom = E_FillState.RELEASE) THEN
    udiBottlesDone := udiBottlesDone + 1;
END_IF
```

**Why this works**

- **One transition per scan.** Every transition in Section B reads `eState`, which changes only in Section C.
- **Timers are called unconditionally.** A timer function block must execute every scan to update. If it were called inside a `CASE` branch, it would stop executing when that branch became inactive and keep stale values. Calling it outside, with `IN` driven by state, resets it automatically.
- **Entry flag aligns with outputs.** `xEntry` is computed after the commit, so it is TRUE during the same scan in which the new state's outputs first take effect.
- **The timer cannot misfire on entry.** On the entry scan `IN` is FALSE, so `Q` is FALSE and `ET` is zero. The new state therefore never inherits the previous step's elapsed time.
- **Defaults-first outputs.** Setting all outputs FALSE and then overriding avoids "stuck ON" outputs when a state is left. Each output is assigned in exactly one place.
- **The `ELSE` branch catches illegal states.** An out-of-range value goes to FAULT instead of stalling.

**Output: one normal cycle**

| Step | Event | `eState` | Outputs ON |
| --- | --- | --- | --- |
| 1 | Power-up, initialization | IDLE | none |
| 2 | Start pressed, stop healthy | POSITION | `xConveyor`, `xFlowReset` |
| 3 | `xBottleInPlace` becomes TRUE | FILL | `xFillValve` |
| 4 | `rFilledVolume` reaches `rTargetVolume` | SETTLE | none |
| 5 | Dwell of 1 s elapses | RELEASE | `xConveyor` |
| 6 | `xBottleClear` becomes TRUE | IDLE | none (`udiBottlesDone` incremented) |

**Output: timeout fault**

| Step | Event | `eState` | `eFault` | Outputs ON |
| --- | --- | --- | --- | --- |
| 1 | Machine in FILL, valve open, flow meter fails (no volume counted) | FILL | NONE | `xFillValve` |
| 2 | 15 s elapse, `tmrState.Q` becomes TRUE | FAULT | STEP_TIMEOUT | `xFaultLamp` |
| 3 | `eFaultOrigin` holds FILL for maintenance | FAULT | STEP_TIMEOUT | `xFaultLamp` |
| 4 | Operator presses reset with stop healthy | IDLE | NONE | none |

### Timers, Timeouts, and Dwell Steps

**Per-step timeout (watchdog).** Every state that waits for a field device needs a timeout, because a failed sensor, jammed actuator, or lost air supply would otherwise leave the machine waiting forever.

**Detection latency.** In the architecture above, the timer is evaluated in Section D and its output is consumed by the transition logic on the following scan. Detection therefore occurs approximately

$$t_{detect} \approx PT + (1 \text{ to } 2) \cdot T_{scan}$$

after the state was entered (the exact figure depends on when the timer's elapsed value crosses the preset relative to the scan boundaries, so treat this as an estimate [Inference]). Choose presets with this margin in mind.

**Preset selection.** Use measured cycle times plus margin:

$$PT = k \cdot T_{nominal}, \quad k \approx 1.5 \text{ to } 2$$

Keep presets in a parameter structure editable from the HMI rather than hard-coded.

**Shared timer vs. per-state timers.** One shared `TON`, reset on every entry, is compact because only one state is active at a time. Per-state timers help when a state needs two independent timing functions (for example, a warning at 80% of the timeout and a fault at 100%).

**Dwell steps.** A state may exist only to wait, such as SETTLE above. Modeling a delay as its own state is clearer than burying it in a transition guard. Document whether a state's timer represents a fault or a normal delay, as the global timeout logic above does by excluding SETTLE.

**Sensor debounce.** Use a `TON` on a noisy input before it is used as a guard:

```pascal
fbDebounce(IN := xBottleInPlaceRaw, PT := T#50MS);
xBottleInPlace := fbDebounce.Q;
```

### Fault Handling and Recovery

- Define a **safe output pattern** for the fault state. In the example, all process outputs de-energize. Whether actuators should release or hold depends on the application's risk assessment.
- Require an **explicit operator reset** to leave FAULT, and block the reset while the cause persists (here, `xStopHealthy` must be TRUE).
- Capture **first-out information.** `eFaultOrigin` stores the state active when the fault was raised, and `eFault` stores the cause. A later scan inside FAULT never overwrites them, because fault requests are evaluated only outside IDLE and FAULT.
- Decide whether recovery returns to IDLE or to a dedicated **homing/recovery state** that drives actuators to a known position. Returning directly to IDLE, as in this example, assumes the operator restores the machine to a safe starting condition.
- Route any illegal state value to FAULT through the `ELSE` branch.
- Standard PLC state-machine logic is **not a safety function**. Emergency stops, guarding, and light curtains require safety-rated devices and safety-rated logic designed to standards such as ISO 13849-1 or IEC 62061. The ST state machine should monitor those circuits, not replace them.

### Initialization and Power-Cycle Behavior

- A portable **first-execution flag** (`xInit : BOOL := TRUE`, cleared after the first pass) initializes the state without relying on a vendor-specific first-scan bit. Platform-specific first-scan signals and startup organization blocks also exist. Verify their names and behavior in vendor documentation.
- Decide whether state is **retentive** across power loss. Retentive state resumes mid-sequence, which risks resuming into unsafe motion. Non-retentive state restarts at IDLE, which may leave a part in the machine. Many designs restart to IDLE or FAULT and require a recovery procedure.
- Set `ePrev` equal to the initial state during initialization. Otherwise the first scan reports a spurious entry event.
- After a program download or a STOP-to-RUN transition, confirm that the state variable holds a valid value. The `ELSE` branch of the `CASE` provides this range check.

### Pattern 3: Table-Driven State Machines

When a machine has many states and transitions, or the transitions should be configurable, the logic can be moved into a data table. A generic engine then evaluates the table.

**Concept**

- Each row holds a source state, a destination state, and the index of a pre-computed condition.
- Condition flags are computed once per scan into a BOOL array.
- The engine scans the rows in order and fires the first match, which makes row order the priority.

**Example**

```pascal
TYPE ST_Transition :
STRUCT
    eFrom   : E_FillState;
    eTo     : E_FillState;
    nCondId : INT;           // index into the condition array
END_STRUCT
END_TYPE
```

```pascal
VAR CONSTANT
    TRANS_COUNT : INT := 5;
END_VAR
VAR
    axCond : ARRAY[1..5] OF BOOL;
    aTrans : ARRAY[1..5] OF ST_Transition := [
        (eFrom := E_FillState.IDLE,     eTo := E_FillState.POSITION, nCondId := 1),
        (eFrom := E_FillState.POSITION, eTo := E_FillState.FILL,     nCondId := 2),
        (eFrom := E_FillState.FILL,     eTo := E_FillState.SETTLE,   nCondId := 3),
        (eFrom := E_FillState.SETTLE,   eTo := E_FillState.RELEASE,  nCondId := 4),
        (eFrom := E_FillState.RELEASE,  eTo := E_FillState.IDLE,     nCondId := 5)
    ];
    i : INT;
END_VAR
```

```pascal
// Condition flags computed once per scan from the committed state and inputs
axCond[1] := fbStartEdge.Q AND xStopHealthy;
axCond[2] := xBottleInPlace;
axCond[3] := rFilledVolume >= rTargetVolume;
axCond[4] := tmrState.Q;
axCond[5] := xBottleClear;

// Engine: first matching row wins; table order is priority
eNext := eState;
FOR i := 1 TO TRANS_COUNT DO
    IF (aTrans[i].eFrom = eState) AND axCond[aTrans[i].nCondId] THEN
        eNext := aTrans[i].eTo;
        EXIT;
    END_IF
END_FOR
```

(Array and structure initializer syntax varies by platform. Verify it in vendor documentation.)

**Trade-offs**

- It is compact and easy to extend, and the table doubles as documentation.
- The engine is written and tested once.
- Conditions are less visible in the code, so reviewers must cross-reference the table and the condition list.
- Faults and wildcards ("from any state") need either dedicated rows with a wildcard marker or a separate global block as in Pattern 2.

### Pattern 4: Object-Oriented State Machines

IEC 61131-3 Edition 3 and some platforms (for example CODESYS and TwinCAT 3) support function-block **methods** and **interfaces**. Support and syntax vary by vendor and version, and some platforms lack these features entirely. The **State pattern** places each state's behavior in its own function block that implements a common interface:

```pascal
INTERFACE I_State
    METHOD Execute : I_State    // runs the state, returns the next state object
END_INTERFACE
```

```pascal
FUNCTION_BLOCK FB_StateFill IMPLEMENTS I_State
// Execute returns THIS^ to stay in the state,
// or a reference to another state object to transition.
```

The machine holds an `I_State` reference to the current state and calls `Execute` every scan.

**Benefits and costs**

- Each state is isolated, which suits very large machines and reusable libraries.
- Behavior is easy to unit test.
- Online monitoring of "which state is active" requires a debugger view of the reference, so many teams also maintain an integer `eState` for the HMI.
- The approach is heavier than a `CASE` for small machines.

### Hierarchical and Parallel State Machines

Real machines combine several FSMs.

- A **mode machine** (Off, Manual, Auto, Fault) gates a **sequence machine** such as the filling cycle. In Manual, the sequence machine is held in IDLE and outputs are driven through separate interlocked logic.
- **Parallel machines** control independent stations. Each has its own state variable and communicates through handshake bits (`Station1_Done`, `Station2_Ready`) instead of reading each other's state.
- **Sub-state machines** refine a large state. A parent state such as `PROCESSING` enables a child FSM that reports completion with a single done bit.

**State-count benefit.** Modeling two independent machines with $N_1$ and $N_2$ states as one flat FSM needs up to $N_1 \times N_2$ states. Two separate machines need only $N_1 + N_2$:

$$N_{flat} \le N_1 \cdot N_2 \qquad N_{separate} = N_1 + N_2$$

**Example: mode machine gating the sequence machine**

```pascal
CASE eMode OF
    E_Mode.AUTO:
        fbFill(xStart := xAutoStart, xReset := xReset, (* ... other inputs ... *));
    E_Mode.MANUAL:
        // The sequence FB is not called; manual logic drives outputs directly
        ManualControl();
    E_Mode.OFF:
        ;
END_CASE
```

Calling a function block only in some branches freezes its internal timers and edge detectors while the branch is inactive. For a sequence machine that is deliberately idle in other modes, hold it in IDLE through an explicit enable input instead, and call the instance every scan.

**Rule:** Keep each machine's state variable writable only by its own logic. Other logic should request changes through command bits.

### Diagnostics and HMI

- Expose the numeric state, a **state name string**, the **time in state** (`tTimeInState`), `eFault`, and `eFaultOrigin`.
- Provide a lookup function for state names:

```pascal
FUNCTION F_StateName : STRING(20)
VAR_INPUT
    eIn : E_FillState;
END_VAR

CASE eIn OF
    E_FillState.IDLE:     F_StateName := 'IDLE';
    E_FillState.POSITION: F_StateName := 'POSITION';
    E_FillState.FILL:     F_StateName := 'FILL';
    E_FillState.SETTLE:   F_StateName := 'SETTLE';
    E_FillState.RELEASE:  F_StateName := 'RELEASE';
    E_FillState.FAULT:    F_StateName := 'FAULT';
ELSE
    F_StateName := 'UNDEFINED';
END_CASE
```

- Log state changes using `xEntry`, `eFrom`, and the new `eState`, with a timestamp, into a ring buffer for post-mortem analysis.
- Do not allow the HMI to write the state variable directly in production. If a "jump to step" function is needed for commissioning, route it through a protected, key-switch-enabled command that the transition logic consumes.

### Testing and Commissioning

1. **Review against the state table.** Each row of the table maps to one `CASE` branch and one output assignment. Confirm there are no extra or missing rows.
2. **Simulate inputs.** Force or script inputs to drive each transition, with actuators disconnected or outputs disabled.
3. **Check every timeout** by withholding the expected sensor and confirming a transition to FAULT within the preset plus latency.
4. **Test the stop circuit** in every state, including IDLE and FAULT.
5. **Test illegal combinations,** such as Start held during a fault reset, or a sensor that never changes.
6. **Inject an illegal state value** (for example by forcing `eState` to an unused number in a test environment) and confirm FAULT.
7. **Verify power-cycle behavior** in each state against the retentive or non-retentive decision.
8. **Measure coverage.** Track which transitions were exercised during testing:

$$C_{trans} = \frac{T_{exercised}}{T_{total}}$$

Aim for full state coverage and full transition coverage before commissioning. Automated test harnesses, simulation, and unit-test frameworks (availability varies by platform) can drive the function block with scripted inputs and assert the resulting states.

### Common Pitfalls

- **Same-scan cascades:** Separate `IF` blocks that each test and write the state variable. Use one `CASE`, an `ELSIF` chain, or next-state buffering.
- **Timers inside branches:** Calling a `TON` only within a `CASE` branch freezes it when the branch is inactive. Call timers unconditionally and drive `IN` from state.
- **Edge detectors not called every scan:** `R_TRIG` and `F_TRIG` must execute every scan or they miss edges.
- **Multiple writers to the state variable:** Allow one commit statement, plus initialization.
- **Outputs written from several places:** Assign each output once, with defaults first.
- **Missing `ELSE` branch:** An undefined state value silently stalls the machine.
- **Missing timeouts:** The machine hangs in a waiting state with no indication.
- **Momentary inputs:** A push button shorter than one scan can be missed. Use a latched request or hardware latching.
- **Magic numbers:** Literals like `20` make the code unreadable. Use enumerations or named constants.
- **Dead states:** A state with no exit under some input combination. Review the state table for completeness.
- **Resetting while the cause persists:** Block the fault reset until the fault cause has cleared.
- **Retentive state surprises:** Declaring the state variable retentive without a recovery strategy can resume mid-sequence into unsafe motion.

### Design Checklist

- State table and diagram written before coding.
- States defined as an enumeration or named constants, with sparse codes.
- A single `CASE` or buffered transitions, with one transition per scan.
- Single writer for the state variable and for each output.
- Timers and edge detectors called every scan, never conditionally.
- Timeout on every waiting state, and the dwell steps documented.
- Fault state with safe outputs, first-out capture, and explicit reset.
- Initialization and an `ELSE` branch that catches illegal states.
- Outputs derived from state only (Moore), with defaults first.
- HMI shows state, state name, time in state, fault cause, and fault origin.
- Safety functions implemented in safety-rated hardware or logic, not in the FSM.
- Test plan covering every state, every transition, every timeout, and the stop circuit.

**Key Points**

- A state machine in ST is one state variable, one `CASE` per concern, and clearly separated sections for transitions, commit, timers, and outputs.
- Next-state buffering guarantees at most one transition per scan, regardless of statement order.
- Function blocks such as timers and edge detectors must execute every scan. Drive them from state instead of calling them inside branches.
- Defaults-first, single-assignment outputs make Moore-style behavior simple to verify.
- Table-driven and object-oriented structures scale to large machines but add indirection. Choose them deliberately.
- Timeouts, an explicit fault state, first-out capture, and an `ELSE` branch turn a basic sequencer into a robust machine controller.

**Conclusion**

Choose the structure to match the machine. A short, linear sequence can use a single `CASE` with direct assignment. Machines with faults, timeouts, and entry actions are better served by the next-state-buffered architecture, which keeps transitions, state update, timers, and outputs in a fixed, reviewable order. Table-driven and object-oriented designs are worth considering for large or reusable machines. In every case, specify the FSM on paper first, then map each row of the state table to exactly one transition and each state's outputs to exactly one output branch. Behavior details such as timer semantics, enumeration syntax, and first-scan handling vary by platform, so confirm them against the target controller's documentation and test on the actual hardware.

**Related Topics**

- Sequential Function Chart (SFC) and GRAFCET
- State machines in Ladder Diagram and Function Block Diagram
- Object-oriented programming in IEC 61131-3 (methods, interfaces, inheritance)
- Manual/Auto mode management and interlocking
- Alarm handling, first-out annunciation, and fault recovery sequences
- Parallel and hierarchical state machines with handshaking
- Retentive memory and restart strategies
- Safety-rated logic and monitoring of safety circuits (ISO 13849-1, IEC 62061)
- HMI state visualization and step-through commissioning tools
- Simulation, unit testing, and coverage analysis of PLC state machines
## State Machines in ST


### Introduction and Motivation

A **finite state machine (FSM)** is a behavioral model in which a system is always in exactly one of a finite number of **states**, and moves between states when defined **transition conditions** become true. In PLC programming, FSMs are the standard way to implement sequential control: machine start-up and shutdown, batch processes, pick-and-place cycles, packaging indexers, motor start-up supervision, and communication protocols.

Structured Text (ST) is the IEC 61131-3 high-level textual language, with `IF`, `CASE`, `FOR`, `WHILE`, and `REPEAT` constructs. It suits state machines because:

- The `CASE ... OF` statement maps directly onto "one branch per state."
- Enumerated types (where supported) give states readable names.
- Transition logic can be written as compact conditional expressions instead of dense rung networks.
- The code diffs cleanly in version control and can be reviewed line by line.

**Key Points**

- A state machine makes the *sequence* of the process explicit and makes illegal sequences impossible by construction.
- Exactly one state is active at any time, so there is no ambiguity about "where the machine is."
- A well-structured ST state machine separates **transition logic**, **state update**, and **output logic**.
- Behavior depends on the PLC scan cycle, so the design must account for scan-based execution.
- Implementation details (enumerations, timers, retentive memory, OOP features) vary between vendors and firmware versions. Verify them against the documentation of your target runtime.

---

### Core Concepts

#### Terminology

| Term | Meaning |
| --- | --- |
| **State** | A stable condition of the machine, such as `IDLE`, `FILLING`, or `FAULT`. |
| **Initial state** | The state the machine enters at start-up or after reset. It should be a safe state. |
| **Transition** | A change from one state to another. |
| **Guard condition** | The Boolean expression that must be true for a transition to fire. |
| **Event** | A momentary occurrence (such as a rising edge on a start button) that can trigger a transition. |
| **Action** | Behavior performed by the machine: setting outputs, resetting counters, starting timers. |
| **Entry action** | An action performed once when a state is entered. |
| **Exit action** | An action performed once when a state is left. |
| **Do (continuous) action** | An action performed on every scan while the state is active. |
| **Terminal state** | A state with no outgoing transitions. These are rare in cyclic PLC programs. |

#### Formal Definition

An FSM can be written as the tuple:

$$M = (S, I, O, \delta, \lambda, s_0)$$

where $S$ is the finite set of states, $I$ the set of input combinations, $O$ the set of output combinations, $s_0 \in S$ the initial state, and $\delta$ the **transition function**:

$$\delta : S \times I \rightarrow S$$

#### Moore vs. Mealy Machines

The two classic formulations differ in how outputs are derived.

**Moore machine:** outputs depend only on the current state.

$$\lambda_{Moore} : S \rightarrow O$$

**Mealy machine:** outputs depend on the current state and the current inputs.

$$\lambda_{Mealy} : S \times I \rightarrow O$$

| Property | Moore | Mealy |
| --- | --- | --- |
| Output depends on | State only | State and inputs |
| Output glitches from input noise | Unlikely | More likely |
| Number of states needed | Usually more | Usually fewer |
| Typical PLC usage | Valve and motor commands per state | Rare, for conditional pulses on transitions |
| Readability | High | Moderate |

Most industrial ST state machines are Moore-style: a state commands a fixed set of outputs. This is the recommended default because outputs are predictable and easy to verify.

---

### The PLC Scan Cycle and State Machines

**Refresher:** A PLC executes its program cyclically. Each **scan** reads physical inputs into an input image, executes the user program from top to bottom, then writes the output image to physical outputs. The duration of one scan is $T_{scan}$.

This cyclic execution has direct consequences for state machine design:

1. **The state machine is evaluated once per scan.** If the code runs in a periodic task, each evaluation corresponds to one task period.
2. **Latency accumulates across cascaded transitions.** If a process traverses $k$ states, each advanced by one transition per scan, the minimum time to traverse them is approximately:

$$t_{traverse} \approx k \cdot T_{scan}$$

3. **Timer-based dwell has scan-level jitter.** For an on-delay timer with preset $PT$, the actual dwell $t_{actual}$ typically satisfies:

$$PT \le t_{actual} \le PT + T_{scan}$$

The exact bound varies with the runtime's timer implementation and update timing.

4. **Never block.** An ST state machine must never use `WHILE` or `REPEAT` loops to *wait* for a physical event. The scan would stall, and the watchdog would fault the CPU. Waiting is implemented by remaining in a state across many scans.

```mermaid
flowchart TD
    A[Start of scan] --> B[Read inputs into input image]
    B --> C[Execute edge detectors and timers]
    C --> D[Evaluate transitions for current state]
    D --> E[Update state register]
    E --> F[Compute outputs from new state]
    F --> G[Write output image to outputs]
    G --> A
```

---

### Representing States

#### Option 1: Integer Constants

The simplest representation is an integer state variable plus named constants:

```iecst
VAR CONSTANT
    STATE_IDLE    : INT := 0;
    STATE_RUNNING : INT := 10;
    STATE_FAULT   : INT := 90;
END_VAR

VAR
    nState : INT := STATE_IDLE;
END_VAR
```

This works on every platform. The compiler cannot, however, detect assignment of an invalid value such as `nState := 7`.

#### Option 2: Enumerated Types

An **enumeration** (`TYPE ... : (...) END_TYPE`) defines a named set of values. It is more readable and often type-checked:

```iecst
TYPE E_MotorState :
(
    MS_STOPPED  := 0,
    MS_STARTING := 10,
    MS_RUNNING  := 20,
    MS_STOPPING := 30,
    MS_FAULTED  := 90
) INT;
END_TYPE
```

Leaving gaps between values (0, 10, 20, ...) is a common convention. It leaves room to insert states later without renumbering, and the numbers remain stable for HMI displays and logs.

> **Portability note:** Enumeration syntax and scoping differ between vendors. In some environments enumeration members must be accessed with a qualifier (for example `E_MotorState.MS_STOPPED`), and some support attributes that force qualified access. Prefixing member names (such as `MS_`) avoids name collisions across enumerations on every platform.

#### Vendor Support Overview

| Platform family | Typical approach | Notes |
| --- | --- | --- |
| CODESYS-based runtimes | Native `TYPE ... (...)` enumerations | Base type and qualified-access attributes are available. |
| Beckhoff TwinCAT 3 | Native enumerations | Also supports OOP extensions (methods, interfaces). |
| Siemens SCL (TIA Portal) | Often `INT` or `DINT` with constants | Enumeration support is historically limited. Check your TIA Portal and firmware version. |
| Rockwell Studio 5000 (ST) | `DINT` state tag with constants | Native IEC enumerations are not traditionally available. Behavior is version-dependent. |

#### Selecting the State Variable Type

- Use a type with a defined size (`INT`, `DINT`, or an enumeration with an explicit base type) so the state can be mapped to HMIs, historians, and communication tags.
- Avoid `BOOL`-per-state ("one-hot" bit flags) in ST unless required. It creates the risk of multiple simultaneously active states.

---

### The CASE Statement

**Refresher:** The ST `CASE` statement evaluates an integer or enumeration expression and executes the branch whose selector matches. An optional `ELSE` branch handles unmatched values.

```iecst
CASE nState OF
    0:
        // single value
    1, 3:
        // multiple values
    5..8:
        // a range
ELSE
    // none matched, which is the ideal place for a safe fallback
END_CASE
```

**Key Points**

- Always include an `ELSE` branch. For a state machine, `ELSE` should drive the machine to a defined fault or safe state, because it can only execute if the state variable is corrupted or an enumeration has been extended without updating the logic.
- Only one branch executes per evaluation. This naturally supports "one state active at a time."
- Branch selectors must be constants, not variables.

---

### Three-Block Architecture

A robust ST state machine separates three responsibilities:

1. **Next-state logic (transition block):** examines the current state and inputs and computes the *next* state without changing outputs.
2. **State register (state update):** copies the next state into the state variable in exactly one place.
3. **Output logic:** derives outputs from the state variable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 280" width="840" height="280" role="img">
<title>Three-Block State Machine Structure (svg_diagram)</title>
<text x="420" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Three-Block State Machine Structure (svg_diagram)</text>
<rect x="10" y="110" width="110" height="60" rx="6" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" />
<text x="65" y="136" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Inputs</text>
<text x="65" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">sensors, cmds</text>
<rect x="170" y="110" width="160" height="60" rx="6" fill="#dbe9fb" stroke="#333333" stroke-width="1.5" />
<text x="250" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Block 1: Next-State</text>
<text x="250" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CASE state + guards</text>
<rect x="380" y="110" width="140" height="60" rx="6" fill="#fdebc8" stroke="#333333" stroke-width="1.5" />
<text x="450" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Block 2: State</text>
<text x="450" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">eState := eNext</text>
<rect x="570" y="110" width="140" height="60" rx="6" fill="#d8f0d8" stroke="#333333" stroke-width="1.5" />
<text x="640" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Block 3: Outputs</text>
<text x="640" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">outputs := f(eState)</text>
<rect x="750" y="110" width="80" height="60" rx="6" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" />
<text x="790" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Outputs</text>
<line x1="120" y1="140" x2="168" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="330" y1="140" x2="378" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="520" y1="140" x2="568" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="710" y1="140" x2="748" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M450,170 L450,235 L250,235 L250,172" fill="none" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="350" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">current state fed back</text>
<path d="M65,110 L65,55 L640,55 L640,108" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="350" y="48" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Mealy only (optional): inputs also feed output logic</text>
</svg>

**Why separate the blocks?**

- Outputs are written in **one** place, so there is no risk of conflicting assignments from different states.
- The state variable changes in **one** place, which makes it simple to log or trace transitions.
- Transition logic can be reviewed against the transition table without output code in the way.
- Entry and exit detection (comparing the next state to the current state) becomes trivial.

---

### Designing a State Machine

Design on paper (or in a diagramming tool) before writing code.

#### Design Procedure

1. **List the operating states.** Name them by *condition*, not by action ("FILLING", not "OPEN_VALVE").
2. **Identify the initial and safe states.**
3. **Define the outputs for each state** (a Moore output table).
4. **Define every transition** with its source state, guard condition, and destination state.
5. **Assign priorities** when several guards can be true in the same scan.
6. **Define abnormal paths**: timeouts, abort, emergency stop, fault, and reset.
7. **Verify completeness**: every state should have a defined exit, and every fault should have a path to a safe state.
8. **Implement, simulate, and test every transition.**

#### Output Table (Moore Style)

| State | Inlet valve | Outlet valve | Fault lamp |
| --- | --- | --- | --- |
| `FS_IDLE` | 0 | 0 | 0 |
| `FS_FILLING` | 1 | 0 | 0 |
| `FS_SETTLING` | 0 | 0 | 0 |
| `FS_DISCHARGING` | 0 | 1 | 0 |
| `FS_FAULT` | 0 | 0 | 1 |

#### Transition Table

| From | Guard condition | To | Priority |
| --- | --- | --- | --- |
| `FS_IDLE` | Start edge AND NOT level-high | `FS_FILLING` | 1 |
| `FS_FILLING` | Stop | `FS_IDLE` | 1 |
| `FS_FILLING` | Fill timeout | `FS_FAULT` | 2 |
| `FS_FILLING` | Level-high | `FS_SETTLING` | 3 |
| `FS_SETTLING` | Stop | `FS_IDLE` | 1 |
| `FS_SETTLING` | Settle timer done | `FS_DISCHARGING` | 2 |
| `FS_DISCHARGING` | Stop OR level-low | `FS_IDLE` | 1 |
| `FS_FAULT` | Reset edge | `FS_IDLE` | 1 |

Priority is implemented in ST by the order of an `IF ... ELSIF ...` chain, with the highest-priority guard tested first.

---

### Example: Batch Fill Station

This example implements a tank filling sequence as a reusable function block. It uses the three-block architecture, an enumeration, a fill-timeout watchdog, edge detection, entry detection, and a fault state.

**Example**

```mermaid
stateDiagram-v2
    [*] --> FS_IDLE
    FS_IDLE --> FS_FILLING : Start edge AND NOT LevelHigh
    FS_FILLING --> FS_SETTLING : LevelHigh
    FS_FILLING --> FS_IDLE : Stop
    FS_FILLING --> FS_FAULT : Fill timeout
    FS_SETTLING --> FS_DISCHARGING : Settle timer done
    FS_SETTLING --> FS_IDLE : Stop
    FS_DISCHARGING --> FS_IDLE : LevelLow OR Stop
    FS_FAULT --> FS_IDLE : Reset edge
```

**State enumeration:**

```iecst
TYPE E_FillState :
(
    FS_IDLE        := 0,
    FS_FILLING     := 10,
    FS_SETTLING    := 20,
    FS_DISCHARGING := 30,
    FS_FAULT       := 90
) INT;
END_TYPE
```

**Function block declaration:**

```iecst
FUNCTION_BLOCK FB_FillStation
VAR_INPUT
    bStart        : BOOL;                 // start pushbutton or command
    bStop         : BOOL;                 // stop/abort command
    bLevelHigh    : BOOL;                 // high-level sensor
    bLevelLow     : BOOL;                 // low-level sensor
    bFaultReset   : BOOL;                 // fault acknowledge
    tSettleTime   : TIME := T#5S;
    tFillTimeout  : TIME := T#60S;
END_VAR
VAR_OUTPUT
    bInletValve   : BOOL;
    bOutletValve  : BOOL;
    bFaultLamp    : BOOL;
    eStateOut     : E_FillState;          // for HMI and diagnostics
    nFaultCode    : INT;                  // 0 = none, 1 = fill timeout, 99 = invalid state
    udCycleCount  : UDINT;                // number of fill cycles started
END_VAR
VAR
    eState        : E_FillState := FS_IDLE;
    eStatePrev    : E_FillState := FS_IDLE;
    eNext         : E_FillState := FS_IDLE;
    bStateEntry   : BOOL;
    rtStart       : R_TRIG;
    rtReset       : R_TRIG;
    tonFillWdg    : TON;
    tonSettle     : TON;
END_VAR
```

**Function block body:**

```iecst
// ---------------------------------------------------------
// Pre-processing: edges, entry detection, timers
// (all executed every scan, regardless of the active state)
// ---------------------------------------------------------
rtStart(CLK := bStart);
rtReset(CLK := bFaultReset);

bStateEntry := (eState <> eStatePrev);   // TRUE for the first scan in a new state
eStatePrev  := eState;

tonFillWdg(IN := (eState = FS_FILLING),  PT := tFillTimeout);
tonSettle (IN := (eState = FS_SETTLING), PT := tSettleTime);

IF bStateEntry AND (eState = FS_FILLING) THEN
    udCycleCount := udCycleCount + 1;    // entry action
END_IF

// ---------------------------------------------------------
// Block 1: next-state logic
// ---------------------------------------------------------
eNext := eState;                         // default: stay in the current state

CASE eState OF

    FS_IDLE:
        IF rtStart.Q AND NOT bLevelHigh THEN
            eNext := FS_FILLING;
        END_IF

    FS_FILLING:
        IF bStop THEN
            eNext := FS_IDLE;
        ELSIF tonFillWdg.Q THEN
            nFaultCode := 1;
            eNext := FS_FAULT;
        ELSIF bLevelHigh THEN
            eNext := FS_SETTLING;
        END_IF

    FS_SETTLING:
        IF bStop THEN
            eNext := FS_IDLE;
        ELSIF tonSettle.Q THEN
            eNext := FS_DISCHARGING;
        END_IF

    FS_DISCHARGING:
        IF bStop OR bLevelLow THEN
            eNext := FS_IDLE;
        END_IF

    FS_FAULT:
        IF rtReset.Q THEN
            nFaultCode := 0;
            eNext := FS_IDLE;
        END_IF

ELSE
    // Undefined state value: fail to a known condition
    nFaultCode := 99;
    eNext := FS_FAULT;
END_CASE

// ---------------------------------------------------------
// Block 2: state register (single point of state change)
// ---------------------------------------------------------
eState := eNext;

// ---------------------------------------------------------
// Block 3: output logic (Moore: outputs depend on state only)
// ---------------------------------------------------------
bInletValve  := (eState = FS_FILLING);
bOutletValve := (eState = FS_DISCHARGING);
bFaultLamp   := (eState = FS_FAULT);
eStateOut    := eState;
```

**Explanation of the design choices**

| Technique | Purpose |
| --- | --- |
| `eNext := eState` before the `CASE` | Guarantees a defined next state even if no guard is true. |
| `R_TRIG` on start and reset | Converts a held button into a single event so the machine does not re-trigger unintentionally. |
| Timers called outside the `CASE` | Ensures timers are evaluated every scan so they reset immediately when the state is left. |
| `bStateEntry` | Gives a one-scan flag for entry actions such as counting cycles. |
| `ELSE` branch driving to `FS_FAULT` | Handles corrupted or undefined state values. |
| `IF/ELSIF` priority ordering | Makes stop have priority over timeout, and timeout priority over normal completion. |
| Single assignment `eState := eNext` | Gives one place to add tracing, logging, or exit actions. |

**Output**

A sample trace of the station for a normal cycle with a 10 ms scan, assuming the settle time elapses before the next row:

| Scan | Inputs | eState (end of scan) | Inlet | Outlet | Comment |
| --- | --- | --- | --- | --- | --- |
| 1 | none | `FS_IDLE` | 0 | 0 | Waiting for start. |
| 2 | Start edge | `FS_FILLING` | 1 | 0 | Transition fires and the inlet valve opens in the same scan. |
| 3...n | none | `FS_FILLING` | 1 | 0 | Fill-timeout watchdog is timing. |
| n+1 | LevelHigh | `FS_SETTLING` | 0 | 0 | Inlet closes and the settle timer starts. |
| n+2...m | none | `FS_SETTLING` | 0 | 0 | Waiting for `tSettleTime`. |
| m+1 | Settle timer Q | `FS_DISCHARGING` | 0 | 1 | Outlet opens. |
| m+2...p | none | `FS_DISCHARGING` | 0 | 1 | Draining. |
| p+1 | LevelLow | `FS_IDLE` | 0 | 0 | Cycle complete. |

Exact scan-by-scan results depend on the runtime's task configuration, timer implementation, and I/O update behavior.

---

### Entry, Exit, and Do Actions

A transition-based model often needs actions tied to *entering* or *leaving* a state, not just to being in it.

#### Entry Actions

Detect entry by comparing the current state to the state recorded on the previous scan:

```iecst
bStateEntry := (eState <> eStatePrev);
eStatePrev  := eState;

IF bStateEntry THEN
    CASE eState OF
        FS_FILLING:  nRetryCount := 0;
        FS_FAULT:    bAlarmLatched := TRUE;
    END_CASE
END_IF
```

#### Exit Actions

Detect exit by comparing the next state to the current state *before* the state register update:

```iecst
bStateExit := (eNext <> eState);

IF bStateExit THEN
    CASE eState OF
        FS_FILLING:  fVolumeAtExit := fVolumeActual;
        FS_FAULT:    bAlarmLatched := FALSE;
    END_CASE
END_IF

eState := eNext;
```

#### Do Actions

Continuous actions (for example, integrating a flow signal while filling) can be placed in the output block or in a `CASE` branch of the transition block and execute on every scan while the state is active.

**Key Points**

- Keep entry and exit actions *idempotent* where possible, in case of unexpected re-entry after a fault.
- Do not place entry-only actions inside a transition guard `IF`, because they would execute even if the transition is later overridden by a higher-priority one.

---

### Timers in State Machines

#### Why Timers Behave Differently Inside a CASE

**Refresher:** The `TON` (on-delay) timer function block starts timing when its `IN` input goes TRUE and sets `Q` after the preset time `PT` has elapsed. It resets when `IN` goes FALSE, but it only updates when its instance is *called*.

If a `TON` instance is called only inside a `CASE` branch, then once the state changes the branch is no longer executed and the timer instance is no longer called. Its internal state (and its `Q` output) may be left stale. Depending on the runtime, the next entry into the state can produce an immediate false "done" or an incorrect elapsed time. This behavior varies by platform.

#### Recommended Pattern: Call Timers Every Scan

```iecst
// Outside the CASE, called every scan:
tonSettle(IN := (eState = FS_SETTLING), PT := tSettleTime);
```

When the machine leaves `FS_SETTLING`, `IN` goes FALSE and the timer resets on the next call.

#### Alternative: One Shared State Timer

A single timer can be restarted on each state entry. The preset is selected per state:

```iecst
CASE eState OF
    FS_SETTLING: tCurrentPT := tSettleTime;
    FS_FILLING:  tCurrentPT := tFillTimeout;
ELSE
    tCurrentPT := T#0S;
END_CASE

tonState(IN := (eState <> FS_IDLE) AND NOT bStateEntry, PT := tCurrentPT);
```

The `NOT bStateEntry` term forces the timer to reset for one scan on every state entry. A shared timer reduces memory use but couples all states to one timing resource. Per-purpose timers are generally easier to maintain.

#### State Watchdogs

For every state that waits for a physical event (valve feedback, cylinder position, sensor change), add a **timeout transition** to a fault state. Without it, a failed sensor leaves the machine waiting forever, indistinguishable from normal operation.

---

### Fault Handling, Reset, and Abort

#### Global Transitions

Some conditions (emergency stop status, a critical alarm, an operator abort) can apply from *any* state. Two common implementations:

**Pattern A: Pre-empt before the CASE** by overriding the state:

```iecst
IF bCriticalAlarm AND (eState <> FS_FAULT) THEN
    nFaultCode := 2;
    eState := FS_FAULT;
END_IF

CASE eState OF
    // ... normal state logic ...
END_CASE
```

**Pattern B: Override the computed next state** after the `CASE` block:

```iecst
IF bCriticalAlarm AND (eNext <> FS_FAULT) THEN
    nFaultCode := 2;
    eNext := FS_FAULT;
END_IF
eState := eNext;
```

Pattern B keeps the single point of state change and is usually preferred.

#### Fault Latching and Reset

- Faults should typically be **latched** in the fault state until an explicit, edge-triggered reset is received.
- The reset transition should only fire if the *cause* of the fault has cleared, or it will bounce straight back into `FS_FAULT`.
- Record the fault code at the moment of the transition so that diagnostics survive the state change.

> **Safety note:** A state machine in standard PLC logic is a *functional* sequence controller. It does not replace a certified safety function. Emergency stop, guard interlocks, and other safety functions must be implemented with appropriately rated safety hardware or a safety-rated controller. The state machine can monitor safety status signals and respond to them.

---

### Initialization and Power Cycles

#### Start-up Behavior

On a cold start, variables are initialized to their declared initial values, so declaring `eState : E_FillState := FS_IDLE;` produces a defined start state. On a warm restart, retentive variables keep their last values while non-retentive variables are reinitialized. The exact semantics of cold, warm, and hot restarts differ across vendors.

#### Retentive vs. Non-Retentive States

| Strategy | Description | Risk |
| --- | --- | --- |
| **Non-retentive state** (recommended default) | The machine always starts from `IDLE` or an `INIT` state after a power cycle. | Requires operator re-start of an interrupted process. |
| **Retentive state** | The machine resumes at the stored state after power return. | Physical process may have changed during the outage, such as products moved or valves drifted. Resuming may be unsafe. |

If resumption is required, add an explicit **recovery state** that checks the physical condition of the machine (positions, levels, interlocks) before re-entering the stored sequence step.

---

### Table-Driven State Machines

For machines with many states and events, a **data table** of transitions can replace long `CASE` logic. The table is data, and a small generic engine looks up transitions.

**Example**

```iecst
TYPE E_MotorState :
(
    MS_STOPPED  := 0,
    MS_STARTING := 1,
    MS_RUNNING  := 2,
    MS_STOPPING := 3,
    MS_FAULTED  := 4
) INT;
END_TYPE

TYPE E_MotorEvent :
(
    EV_NONE        := 0,
    EV_START_CMD   := 1,
    EV_STOP_CMD    := 2,
    EV_FEEDBACK_OK := 3,
    EV_TIMEOUT     := 4,
    EV_FAULT       := 5,
    EV_RESET       := 6
) INT;
END_TYPE

TYPE ST_Transition :
STRUCT
    eFrom  : E_MotorState;
    eEvent : E_MotorEvent;
    eTo    : E_MotorState;
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_MotorSupervisor
VAR_INPUT
    bStartCmd    : BOOL;
    bStopCmd     : BOOL;
    bRunFeedback : BOOL;
    bTimeout     : BOOL;
    bMotorFault  : BOOL;
    bResetCmd    : BOOL;
END_VAR
VAR_OUTPUT
    bContactor   : BOOL;
    eStateOut    : E_MotorState;
END_VAR
VAR CONSTANT
    cTableSize : INT := 10;
END_VAR
VAR
    eState   : E_MotorState := MS_STOPPED;
    eEvent   : E_MotorEvent := EV_NONE;
    i        : INT;
    aTable   : ARRAY[1..10] OF ST_Transition :=
    [
        (eFrom := MS_STOPPED,  eEvent := EV_START_CMD,   eTo := MS_STARTING),
        (eFrom := MS_STARTING, eEvent := EV_FEEDBACK_OK, eTo := MS_RUNNING),
        (eFrom := MS_STARTING, eEvent := EV_TIMEOUT,     eTo := MS_FAULTED),
        (eFrom := MS_STARTING, eEvent := EV_FAULT,       eTo := MS_FAULTED),
        (eFrom := MS_RUNNING,  eEvent := EV_STOP_CMD,    eTo := MS_STOPPING),
        (eFrom := MS_RUNNING,  eEvent := EV_FAULT,       eTo := MS_FAULTED),
        (eFrom := MS_STOPPING, eEvent := EV_TIMEOUT,     eTo := MS_STOPPED),
        (eFrom := MS_STOPPING, eEvent := EV_FAULT,       eTo := MS_FAULTED),
        (eFrom := MS_FAULTED,  eEvent := EV_RESET,       eTo := MS_STOPPED),
        (eFrom := MS_STOPPED,  eEvent := EV_FAULT,       eTo := MS_FAULTED)
    ];
END_VAR

// --- Event generation (priority-ordered: at most one event per scan) ---
eEvent := EV_NONE;
IF bMotorFault THEN
    eEvent := EV_FAULT;
ELSIF bResetCmd THEN
    eEvent := EV_RESET;
ELSIF bStopCmd THEN
    eEvent := EV_STOP_CMD;
ELSIF bTimeout THEN
    eEvent := EV_TIMEOUT;
ELSIF bRunFeedback AND (eState = MS_STARTING) THEN
    eEvent := EV_FEEDBACK_OK;
ELSIF bStartCmd THEN
    eEvent := EV_START_CMD;
END_IF

// --- Generic transition engine ---
IF eEvent <> EV_NONE THEN
    FOR i := 1 TO cTableSize DO
        IF (aTable[i].eFrom = eState) AND (aTable[i].eEvent = eEvent) THEN
            eState := aTable[i].eTo;
            EXIT;
        END_IF
    END_FOR
END_IF

// --- Outputs ---
bContactor := (eState = MS_STARTING) OR (eState = MS_RUNNING);
eStateOut  := eState;
```

**Trade-offs**

| Aspect | `CASE`-based | Table-driven |
| --- | --- | --- |
| Readability for small machines | High | Moderate |
| Adding a transition | Edit code | Add a table row |
| Generic reuse of the engine | Low | High |
| Complex guards (analog comparisons) | Direct | Must be reduced to events first |
| Review against a transition table | Manual | Table maps nearly 1:1 |
| Scan-time cost | Constant, small | Grows with table size ([Inference] negligible for tens of rows, but measure on the target controller) |

The lookup loop is bounded by a constant, so it does not risk the scan watchdog. Timer, edge, and guard conditions still have to be converted into events by the event-generation block.

---

### Hierarchical and Parallel State Machines

#### Hierarchical (Nested) State Machines

A **hierarchical state machine** places a sub-machine inside a state of a parent machine. This prevents the state explosion that occurs when mode logic (manual or auto) is multiplied by sequence logic in a flat machine.

**Example**

```iecst
TYPE E_Mode :
(
    MODE_OFF    := 0,
    MODE_MANUAL := 1,
    MODE_AUTO   := 2,
    MODE_ESTOP  := 9
) INT;
END_TYPE

TYPE E_AutoSeq :
(
    SEQ_INIT   := 0,
    SEQ_HOMING := 10,
    SEQ_RUN    := 20,
    SEQ_DONE   := 30
) INT;
END_TYPE
```

```iecst
// Parent-level override: status of the safety circuit (monitoring only)
IF NOT bSafetyCircuitOK THEN
    eMode := MODE_ESTOP;
END_IF

CASE eMode OF

    MODE_OFF:
        eAutoSeq := SEQ_INIT;                  // reset the sub-machine
        IF bSafetyCircuitOK AND bAutoSelected THEN
            eMode := MODE_AUTO;
        ELSIF bSafetyCircuitOK AND bManualSelected THEN
            eMode := MODE_MANUAL;
        END_IF

    MODE_MANUAL:
        eAutoSeq := SEQ_INIT;
        // manual jog logic here
        IF NOT bManualSelected THEN
            eMode := MODE_OFF;
        END_IF

    MODE_AUTO:
        // ---- child state machine ----
        CASE eAutoSeq OF
            SEQ_INIT:
                IF bStartPB THEN eAutoSeq := SEQ_HOMING; END_IF
            SEQ_HOMING:
                IF bAxisHomed THEN eAutoSeq := SEQ_RUN; END_IF
            SEQ_RUN:
                IF bCycleComplete THEN eAutoSeq := SEQ_DONE; END_IF
            SEQ_DONE:
                eAutoSeq := SEQ_INIT;
        ELSE
            eAutoSeq := SEQ_INIT;
        END_CASE
        // ---- parent transition out of AUTO ----
        IF NOT bAutoSelected THEN
            eMode := MODE_OFF;
        END_IF

    MODE_ESTOP:
        eAutoSeq := SEQ_INIT;
        IF bSafetyCircuitOK AND bResetPB THEN
            eMode := MODE_OFF;
        END_IF

ELSE
    eMode := MODE_ESTOP;
END_CASE
```

**Key Points**

- The child machine only executes while the parent is in the owning state.
- When the parent leaves that state, the child is **explicitly reset** to its initial state. Otherwise it can resume mid-sequence on the next entry.
- Parent transitions (mode changes) have priority over child transitions.

#### Parallel (Concurrent) State Machines

Independent subsystems (for example, a conveyor, a stacker, and a labeler) each get their own state machine instance, executed every scan. Coordination is done through well-defined **handshake signals** (Booleans such as `bReadyToReceive` and `bPartPresent`) or status outputs, never by letting one machine write another machine's state variable directly.

```iecst
fbInfeedConveyor(  bEnable := bAutoRunning, bDownstreamReady := fbStacker.bReadyForPart );
fbStacker(         bEnable := bAutoRunning, bPartAvailable   := fbInfeedConveyor.bPartAtEnd );
fbLabeler(         bEnable := bAutoRunning, bPartAvailable   := fbStacker.bPartReleased );
```

---

### Object-Oriented Approaches

Where the runtime supports the IEC 61131-3 third-edition object-oriented extensions (methods, properties, interfaces, inheritance), state machines can be encapsulated more cleanly. Support and syntax vary by vendor and version.

#### Centralized Transition Method

A private method that performs all state changes gives a single place for logging and transition counting:

```iecst
FUNCTION_BLOCK FB_Conveyor
VAR
    eState           : E_ConvState := CS_STOPPED;
    ePrevState       : E_ConvState := CS_STOPPED;
    udTransitionCount: UDINT;
END_VAR
```

```iecst
METHOD PRIVATE GoTo
VAR_INPUT
    eTarget : E_ConvState;
END_VAR

IF eTarget <> eState THEN
    ePrevState        := eState;
    eState            := eTarget;
    udTransitionCount := udTransitionCount + 1;
END_IF
```

Transition code then reads `GoTo(eTarget := CS_RUNNING);` rather than assigning the state directly.

#### State Pattern via Interfaces

In the classic **State design pattern**, each state is a function block implementing a common interface (for example `I_State` with `Execute()`), and the context holds a reference to the active state object. This removes the large `CASE` statement and isolates state logic, at the cost of more objects, more indirection, and a steeper learning curve for maintenance staff. Many PLC projects use the simple `CASE` approach for this reason.

---

### State Machines vs. SFC vs. Ladder

| Aspect | ST state machine | Sequential Function Chart (SFC) | Ladder (LD) sequencing |
| --- | --- | --- | --- |
| Representation | Text, `CASE` | Graphical steps and transitions | Latched rung bits, often one bit per step |
| Parallel branches | Manual (multiple machines) | Built-in simultaneous divergence | Manual |
| Visual process overview | Needs a separate diagram | Excellent | Poor for long sequences |
| Illegal multiple active steps | Prevented by a single state variable | Possible in parallel branches by design | Easy to create accidentally |
| Fault and abort handling | Explicit, flexible | Depends on vendor features | Often scattered |
| Version control diffs | Excellent | Vendor-dependent | Vendor-dependent |
| Best fit | Complex guards, mode logic, generic reusable blocks | Linear and parallel batch sequences | Small and simple sequences |

SFC and ST state machines are conceptually close. An SFC step corresponds to a state, and an SFC transition corresponds to a guarded transition. ST state machines are often chosen when SFC is unavailable, when the team prefers text-based review, or when the logic is dominated by complex conditions.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using a chain of independent `IF` statements instead of `CASE` | Several states can appear active, and one scan can fall through multiple transitions. | Use a single `CASE` on one state variable. |
| Missing `ELSE` in the `CASE` | Corrupted state value produces undefined behavior. | Route `ELSE` to a fault or safe state. |
| Assigning outputs inside multiple `CASE` branches | Last-write-wins surprises, stuck outputs after a state change, double assignments. | Use a dedicated output block derived from the state. |
| Timers called only inside a state branch | Stale timer state, wrong elapsed times on re-entry (behavior varies by runtime). | Call timers every scan with `IN` tied to the state. |
| Using level signals as events | A held button repeatedly triggers transitions. | Use edge detection (`R_TRIG`/`F_TRIG`). |
| No timeout on waiting states | A failed sensor blocks the process silently. | Add a watchdog transition to a fault state. |
| `WHILE` or `FOR` loops used to wait for I/O | Scan-time overrun and CPU watchdog fault. | Stay in the state across scans. |
| Writing the state variable from multiple places | Race-like logic errors and untraceable transitions. | Use a single state register assignment or a `GoTo` method. |
| Unintended multi-step progression in one scan | Output pulses and sensor-handshake steps get skipped. | Allow at most one transition per scan unless fall-through is deliberate. |
| Resuming a retentive state after power loss without validation | Unsafe restart of mechanisms. | Start in `IDLE` or add a recovery state that verifies conditions. |
| Magic numbers (`nState := 3`) | Unreadable and error-prone. | Use an enumeration or named constants. |
| Resetting the fault while the cause persists | Immediate re-fault loop. | Gate the reset transition on cause-cleared conditions. |
| Not resetting a child machine when the parent exits | Child resumes mid-sequence. | Explicitly reinitialize the child on parent state exit or entry. |

#### Deliberate Fall-Through (Advanced and Generally Discouraged)

If a design genuinely requires several transitions within one scan (for example, a transient "decision" state with no dwell), evaluate the machine repeatedly with a bounded loop:

```iecst
FOR iPass := 1 TO 3 DO                 // bounded pass count
    ePrevPass := eState;
    CASE eState OF
        // ... transition logic ...
    END_CASE
    IF eState = ePrevPass THEN
        EXIT;                          // stable, so stop iterating
    END_IF
END_FOR
```

Keep the pass count bounded, and document the intent clearly. In most designs, a decision state that dwells for one scan is simpler and safer.

---

### Testing and Diagnostics

#### Test Strategy

A state machine is highly testable because its behavior is fully described by states and transitions.

1. **State coverage:** every state is entered at least once.
2. **Transition coverage:** every transition in the transition table fires at least once.
3. **Negative testing:** invalid inputs and illegal combinations do not produce unintended transitions.
4. **Fault injection:** simulate sensor failures, timeouts, and communication loss.
5. **Boundary testing:** verify behavior at timer limits and during simultaneous inputs (stop and start in the same scan).
6. **Restart testing:** power cycle in every state and confirm the defined recovery behavior.

Transition coverage can be tracked as:

$$C_{trans} = \frac{N_{exercised}}{N_{total}} \times 100\%$$

where $N_{exercised}$ is the number of distinct transitions that fired during testing and $N_{total}$ is the number defined in the transition table. A target of 100% is typical for sequence-critical logic.

#### Sample Test Case Table

| ID | Starting state | Stimulus | Expected next state | Expected outputs |
| --- | --- | --- | --- | --- |
| T1 | `FS_IDLE` | Start edge, level-high FALSE | `FS_FILLING` | Inlet = 1 |
| T2 | `FS_IDLE` | Start edge, level-high TRUE | `FS_IDLE` | All = 0 |
| T3 | `FS_FILLING` | Level-high TRUE | `FS_SETTLING` | Inlet = 0 |
| T4 | `FS_FILLING` | Hold for more than `tFillTimeout` | `FS_FAULT` | Fault lamp = 1, code = 1 |
| T5 | `FS_FILLING` | Stop and level-high in the same scan | `FS_IDLE` | All = 0 (stop wins) |
| T6 | `FS_FAULT` | Reset edge | `FS_IDLE` | Fault lamp = 0 |
| T7 | Any | State forced to an undefined value | `FS_FAULT` | Code = 99 |

#### Runtime Diagnostics

- **Expose the state value** (such as `eStateOut`) to the HMI as both a number and a text via a lookup, so operators and maintenance personnel see *where* the machine is.
- **Expose time-in-state** (for example, the elapsed time of the active timer) to help identify slow steps.
- **Log transitions** with a timestamp, previous state, new state, and triggering condition. A small circular buffer (ring buffer) in the controller is often enough for post-mortem analysis.
- **Add a "waiting for" indicator** showing which guard condition currently blocks the transition (for example, "waiting for LevelHigh"). This is one of the most valuable diagnostic aids for maintenance teams.

```iecst
CASE eState OF
    FS_FILLING:  sWaitingFor := 'Level high sensor';
    FS_SETTLING: sWaitingFor := 'Settle timer';
    FS_FAULT:    sWaitingFor := 'Operator reset';
ELSE
    sWaitingFor := '';
END_CASE
```

---

### Best Practices

- **Design first.** Draw a state diagram and a transition table before coding.
- **Name states for the condition**, not the action, and use a consistent prefix per machine.
- **Use enumerations** where the platform supports them. Otherwise, use named constants, never literal numbers.
- **Follow the three-block structure:** next-state logic, one state register, separate output logic.
- **Default to a safe state.** Initialize to `IDLE`, and make the `ELSE` branch of the `CASE` fail safe.
- **Call timers and edge detectors every scan**, outside the state branches.
- **Add a timeout to every state that waits on the physical world.**
- **Define priorities explicitly** with ordered `IF/ELSIF` chains, and document them in the transition table.
- **Keep one writer per variable.** Only the output block writes outputs, and only the state register writes the state.
- **Encapsulate** each machine in a function block with clear interfaces, so multiple instances can be reused.
- **Coordinate parallel machines with handshake signals**, never by direct state manipulation.
- **Expose diagnostics:** state number, state name, time in state, and the "waiting for" reason.
- **Keep safety functions in safety-rated hardware or logic**, and use the standard-logic state machine for sequencing and monitoring.
- **Test every transition,** including aborts, faults, simultaneous inputs, and restart in every state.
- **Verify platform-specific behavior** (enumeration scoping, timer update semantics, retentive restart rules) in the documentation and on the target controller.

---

### Practice Exercises

1. **Traffic light controller:** Implement a four-state machine (`RED`, `RED_AMBER`, `GREEN`, `AMBER`) using a single shared timer with a different preset per state. Add a flashing-amber "night mode" entered through a global transition.
2. **Motor with star-delta starting:** Design states `STOPPED`, `STAR`, `TRANSITION`, `DELTA`, and `FAULT`. Include a dwell timer for the star phase and a break-before-make delay between the star and delta contactors.
3. **Pick-and-place cycle:** Build a machine with `HOME`, `DESCEND`, `GRIP`, `ASCEND`, `TRAVEL`, `RELEASE`, `RETURN`. Add a timeout on each cylinder movement that leads to a latched fault.
4. **Table-driven refactor:** Convert the batch fill station to a table-driven design, and compare the code size and readability of the two implementations.
5. **Hierarchical extension:** Add a `MANUAL` mode to the fill station parent machine with jog buttons for both valves, ensuring the automatic sequence resets whenever the mode changes.

---

**Conclusion**

ST state machines provide a disciplined, readable structure for sequential PLC control. A single state variable, a `CASE` statement with a defensive `ELSE`, a three-block structure (next-state logic, state register, output logic), scan-aware timer handling, and explicit fault paths together yield programs that are predictable, testable, and maintainable. Hierarchical decomposition, table-driven engines, and object-oriented encapsulation extend the same fundamentals to larger machines. Platform differences in enumerations, timers, restart behavior, and OOP support should always be verified against the target runtime's documentation.

**Related Topics**

- Enumerated types and structured data types (`STRUCT`, `ARRAY`) in ST
- Edge detection function blocks (`R_TRIG`, `F_TRIG`) and timer function blocks (`TON`, `TOF`, `TP`)
- Sequential Function Chart (SFC) programming and SFC-to-ST translation
- Function blocks, methods, and interfaces for reusable machine modules
- PackML state model and machine mode management
- Alarm management and fault handling design
- Retentive memory and restart behavior (cold, warm, and hot start)
- Safety-rated logic and the separation of standard and safety functions
- Simulation and automated unit testing of PLC code
- HMI integration of state, diagnostics, and operator prompts
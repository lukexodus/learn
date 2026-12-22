## Finite State Machine Concepts


### Overview

A **finite state machine (FSM)** is a behavioral model in which a system can be in exactly one of a finite number of **states** at any moment. The system changes from one state to another through **transitions**, which fire when defined conditions (**events** or **guards**) become true. Each state may produce **actions** (outputs).

PLCs are well suited to FSMs because their cyclic scan model naturally evaluates "current state plus current inputs" once per scan and produces "next state plus outputs." Machine sequences, batch phases, start-up and shutdown routines, and device supervision (a motor that is Stopped, Starting, Running, or Faulted) are all common FSM applications.

| Concept | Definition | PLC example |
| --- | --- | --- |
| **State** | A stable condition of the machine with defined behavior | `Filling`, `Heating`, `Faulted` |
| **Transition** | A change from one state to another | `Filling` to `Heating` |
| **Event** | An occurrence that can trigger a transition | Level switch makes, start button pressed |
| **Guard (condition)** | A Boolean expression that must be true for a transition to fire | `bLevelHigh AND NOT bFault` |
| **Action** | Output behavior associated with a state or transition | Open valve, start timer |
| **Initial state** | State entered at startup or reset | `Idle` |
| **Final state** | Optional terminal state (common in batch or one-shot sequences) | `Complete` |
| **Current state variable** | Memory element holding the active state | `eState : E_FillState` |

### Why Use State Machines in PLCs

- **Explicit behavior.** Every operating condition is a named state, so the program documents the process.
- **Mutual exclusivity.** Only one state is active, which removes many conflicting-output bugs found in latch/unlatch ladder logic.
- **Predictable sequencing.** Transitions are the only way to move between states, making the order of operations controlled and reviewable.
- **Easier troubleshooting.** The current state value tells a technician exactly where the machine is and what it is waiting for.
- **Systematic testing.** States and transitions form a finite checklist for test coverage.
- **Scalability.** Adding a step means adding a state and its transitions, without rewriting unrelated logic.

### Formal Definition

A deterministic finite state machine is commonly defined as a 5-tuple:

$$M = (S, \Sigma, \delta, s_0, F)$$

where:

- $S$ is the finite set of states,
- $\Sigma$ is the finite set of input conditions (the input alphabet),
- $\delta : S \times \Sigma \to S$ is the transition function,
- $s_0 \in S$ is the initial state,
- $F \subseteq S$ is the set of final (accepting) states, which may be empty for continuously running control systems.

For control applications that also produce outputs, an output function is added. The two classical forms are the Moore and Mealy machines described below.

### Moore and Mealy Machines

| Property | Moore machine | Mealy machine |
| --- | --- | --- |
| Output depends on | Current state only | Current state and current inputs |
| Output function | $\lambda : S \to O$ | $\lambda : S \times \Sigma \to O$ |
| Output timing | Changes only when the state changes | Can change immediately when an input changes |
| Typical state count | Usually more states | Usually fewer states |
| Glitch susceptibility | Lower (outputs follow state) | Higher (outputs follow inputs) |

$$\text{Moore: } y(t) = \lambda\big(s(t)\big) \qquad \text{Mealy: } y(t) = \lambda\big(s(t),\, x(t)\big)$$

Most PLC sequences are written in a **Moore style**: outputs are assigned based on the active state, which makes the output behavior stable and easy to read. Mealy-style behavior appears when an output is gated by an input inside a state (for example, "in `Running`, the alarm output follows a sensor").

### State Diagrams

A **state diagram** shows states as nodes and transitions as labeled arrows. Design the diagram before writing code.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling : bStart AND bInterlockOK
    Filling --> Heating : bLevelHigh
    Filling --> Faulted : tFillTimeout elapsed
    Heating --> Draining : bTempReached
    Heating --> Faulted : bOverTemp
    Draining --> Idle : bLevelLow
    Draining --> Faulted : tDrainTimeout elapsed
    Faulted --> Idle : bReset AND NOT bFaultActive
    Filling --> Idle : bStop
    Heating --> Idle : bStop
    Draining --> Idle : bStop
```

Elements to specify for each diagram:

1. All states, with the initial state marked.
2. Every transition, with its guard condition.
3. The actions performed in each state (outputs, timers started).
4. Fault and abort paths, which are often forgotten.

### State Tables

A **state transition table** lists, for each state, what happens on each relevant condition. It is useful for checking completeness.

| Current state | Condition | Next state | Outputs in current state |
| --- | --- | --- | --- |
| Idle | `bStart AND bInterlockOK` | Filling | All off |
| Filling | `bLevelHigh` | Heating | Inlet valve open |
| Filling | Fill timeout | Faulted | Inlet valve open |
| Filling | `bStop` | Idle | Inlet valve open |
| Heating | `bTempReached` | Draining | Heater on |
| Heating | `bOverTemp` | Faulted | Heater on |
| Draining | `bLevelLow` | Idle | Drain valve open |
| Faulted | `bReset AND NOT bFaultActive` | Idle | All off, alarm on |

Checking the table for **completeness** (every state handles every relevant event) and **determinism** (no two transitions from one state can fire at the same time unless priority is defined) is a standard design review step.

### Types of State Machine Behavior

| Type | Description | PLC use |
| --- | --- | --- |
| **Deterministic** | For each state and input, exactly one next state | Standard in control programs |
| **Event-driven** | Transitions triggered by edges or discrete events | Pushbuttons, sensor edges, messages |
| **Condition-driven (level)** | Transitions triggered by sustained conditions | Level reached, temperature above setpoint |
| **Time-driven** | Transitions triggered by elapsed time | Dwell times, timeouts |
| **Hierarchical (nested)** | States contain sub-states | Unit state machine with phase sub-machines |
| **Concurrent (parallel)** | Several state machines run at once | Independent devices within a machine |

### Implementing a State Machine: Core Pattern

The widely used PLC pattern uses a state variable, a `CASE` structure, and a clean separation of three concerns: **transition logic**, **output logic**, and **housekeeping** (timers, edge detection).

#### State Enumeration

```iecst
TYPE E_FillState :
(
    Idle     := 0,
    Filling  := 1,
    Heating  := 2,
    Draining := 3,
    Faulted  := 4
);
END_TYPE
```

Use an enumeration (or named constants) instead of bare numbers so the code documents itself. Platform support for enumerations varies, and where they are unavailable named integer constants serve the same purpose.

#### Function Block with Single CASE

```iecst
FUNCTION_BLOCK FB_FillProcess
VAR_INPUT
    bStart        : BOOL;
    bStop         : BOOL;
    bReset        : BOOL;
    bInterlockOK  : BOOL;
    bLevelHigh    : BOOL;
    bLevelLow     : BOOL;
    bTempReached  : BOOL;
    bOverTemp     : BOOL;
END_VAR
VAR_OUTPUT
    bInletValve   : BOOL;
    bHeater       : BOOL;
    bDrainValve   : BOOL;
    bAlarm        : BOOL;
    eState        : E_FillState := E_FillState.Idle;
END_VAR
VAR
    fbStateTmr    : TON;
    tFillTimeout  : TIME := T#60S;
    tDrainTimeout : TIME := T#90S;
    ePrevState    : E_FillState := E_FillState.Idle;
    bStateEntry   : BOOL;
END_VAR

// ---- Housekeeping: detect state entry (first scan in a new state) ----
bStateEntry := (eState <> ePrevState);
ePrevState  := eState;

// ---- Global transition: a stop request or lost interlock overrides all running states ----
IF eState <> E_FillState.Faulted AND eState <> E_FillState.Idle THEN
    IF bStop THEN
        eState := E_FillState.Idle;
    ELSIF NOT bInterlockOK THEN
        eState := E_FillState.Faulted;
    END_IF
END_IF

// ---- Timer: runs while in a timed state, restarts on state entry ----
fbStateTmr(IN := (eState = E_FillState.Filling) OR (eState = E_FillState.Draining)
                 AND NOT bStateEntry,
           PT := T#600S);

// ---- Transition logic ----
CASE eState OF

    E_FillState.Idle:
        IF bStart AND bInterlockOK THEN
            eState := E_FillState.Filling;
        END_IF

    E_FillState.Filling:
        IF bLevelHigh THEN
            eState := E_FillState.Heating;
        ELSIF fbStateTmr.ET >= tFillTimeout THEN
            eState := E_FillState.Faulted;
        END_IF

    E_FillState.Heating:
        IF bOverTemp THEN
            eState := E_FillState.Faulted;
        ELSIF bTempReached THEN
            eState := E_FillState.Draining;
        END_IF

    E_FillState.Draining:
        IF bLevelLow THEN
            eState := E_FillState.Idle;
        ELSIF fbStateTmr.ET >= tDrainTimeout THEN
            eState := E_FillState.Faulted;
        END_IF

    E_FillState.Faulted:
        IF bReset AND bInterlockOK AND NOT bOverTemp THEN
            eState := E_FillState.Idle;
        END_IF

ELSE
    eState := E_FillState.Faulted;     // Illegal state value: fail safe
END_CASE

// ---- Output logic (Moore style: outputs depend on the state only) ----
bInletValve := (eState = E_FillState.Filling);
bHeater     := (eState = E_FillState.Heating);
bDrainValve := (eState = E_FillState.Draining);
bAlarm      := (eState = E_FillState.Faulted);
```

Important notes on this sketch:

- The shared timer's `IN` expression is a simplified illustration. Because `AND` binds more tightly than `OR` in IEC 61131-3, the expression is evaluated as `(Filling) OR (Draining AND NOT bStateEntry)`. Production code commonly uses a dedicated timer per state, or restarts one timer explicitly on state entry. Treat the shared-timer form as a teaching simplification.
- The global stop/interlock check runs before the `CASE`, so it takes priority on the scan where it applies, and the `CASE` then evaluates the new state. Whether you want that same-scan cascade is a design decision.
- Timer behavior details (for example, how `ET` behaves after `IN` goes false) are defined by the standard `TON` semantics but should be confirmed on the target platform.

**Output** (illustrative trace for one normal cycle; one row per scan event, times approximate):

| Event | eState after scan | bInletValve | bHeater | bDrainValve | bAlarm |
| --- | --- | --- | --- | --- | --- |
| Power-up | Idle | 0 | 0 | 0 | 0 |
| `bStart` pressed, interlocks OK | Filling | 1 | 0 | 0 | 0 |
| `bLevelHigh` becomes TRUE | Heating | 0 | 1 | 0 | 0 |
| `bTempReached` becomes TRUE | Draining | 0 | 0 | 1 | 0 |
| `bLevelLow` becomes TRUE | Idle | 0 | 0 | 0 | 0 |

The example executes one transition per scan from the `CASE`, because the state variable is updated and the output section reads the final value after the `CASE` completes.

### Execution Model in the PLC Scan Cycle

```mermaid
flowchart TD
    A[Start of scan: read inputs into image] --> B[Evaluate global overrides: stop, faults, interlocks]
    B --> C[Evaluate transitions: CASE on current state]
    C --> D[Update state variable]
    D --> E[Generate outputs from state]
    E --> F[Write outputs]
    F --> A
```

Key execution properties:

- The state machine evaluates **once per scan** when its block is called. The maximum reaction time of the machine is therefore bounded by the scan or task period plus I/O update time.
- If the state variable is modified in several places, the result depends on the order of statements. Keep **one section** responsible for state changes.
- Using the I/O process image gives the FSM a consistent snapshot of inputs for the whole evaluation on most platforms; exact behavior varies by vendor and configuration.

### Transition Design

#### Transition Types

| Transition type | Trigger | Example |
| --- | --- | --- |
| **Condition (level)** | Boolean stays true | `bLevelHigh` |
| **Edge-triggered** | Rising or falling edge | Start pushbutton pressed |
| **Timed** | Timer elapsed | Dwell time of 30 s completed |
| **Count-based** | Counter reached | Fifth cycle completed |
| **Message / handshake** | Signal from another machine | Downstream "ready" bit |
| **Global (any-state)** | Applies from several states | E-stop, fault, abort, mode change |

#### Edge versus Level Triggers

A **level** guard remains true across many scans, so a state that waits on a level can fall straight through multiple states if the next state's guard is already true. An **edge** guard fires for one scan only. Use edges for operator pushbuttons and one-shot events, and levels for process conditions that persist. A momentary command that is not edge-detected can re-trigger after a state change.

```iecst
fbStartEdge(CLK := bStartPB);

CASE eState OF
    E_FillState.Idle:
        IF fbStartEdge.Q AND bInterlockOK THEN
            eState := E_FillState.Filling;
        END_IF
END_CASE
```

#### Transition Priority

When several guards from one state can be true simultaneously, the program must define which wins. In an `IF / ELSIF` chain, the order of the branches defines priority. Place safety and fault conditions first, normal progress second, and optional or convenience conditions last.

```iecst
E_FillState.Heating:
    IF bOverTemp THEN                  // Highest priority: protection
        eState := E_FillState.Faulted;
    ELSIF bStop THEN                   // Operator request
        eState := E_FillState.Idle;
    ELSIF bTempReached THEN            // Normal progress
        eState := E_FillState.Draining;
    END_IF
```

#### Race Conditions and Transition Conflicts

Two failure patterns appear in practice:

- **Overlapping guards without priority.** Two transitions are both valid, and the winner depends on code order that nobody documented.
- **Unintended cascade.** After a transition, the new state's guard is immediately true, so the machine runs through several states in one scan or several consecutive scans before an operator could observe it. Insert a "must remain for at least one scan" rule or a minimum dwell when this is undesirable.

### Actions and Outputs

Actions can be attached at different points in a state's life:

| Action type | When it runs | Typical use |
| --- | --- | --- |
| **Entry action** | Once, on entering the state | Reset a timer, clear a counter, send a one-shot command |
| **State (do) action** | Every scan while in the state | Hold an output on, run a control loop |
| **Exit action** | Once, on leaving the state | Stop a motor ramp, release a resource |
| **Transition action** | When a specific transition fires | Log an event, increment a batch counter |

Entry actions are detected by comparing the current state with the previous scan's state:

```iecst
IF eState <> ePrevState THEN
    // Entry/exit detection point: eState is the new state, ePrevState the old one
    CASE eState OF
        E_FillState.Filling:   nFillCount := nFillCount + 1;   // entry action
        E_FillState.Faulted:   nFaultCount := nFaultCount + 1;
    END_CASE
END_IF
ePrevState := eState;
```

#### Output Assignment Strategies

| Strategy | Description | Strength | Risk |
| --- | --- | --- | --- |
| **Outputs set inside each state branch** | Each state assigns its outputs | Compact | Outputs left TRUE when state changes if not cleared |
| **Central output section after the CASE** | Outputs computed from `eState` in one place | One writer, no stuck outputs | Slightly more text |
| **Default-then-override** | Clear all outputs at top, set the active ones in the state | Prevents stale outputs | Requires discipline |

The central output section is the recommended approach, and it enforces the single-writer principle.

### Common State Machine Structures in PLC Programming

| Structure | Typical implementation | Notes |
| --- | --- | --- |
| **Integer or enumeration with CASE** | Structured Text | Most readable for many states |
| **Latched ladder steps** | One coil per state, with seal-in and interlocking | Familiar to maintenance personnel; error-prone to extend |
| **Sequential Function Chart (SFC)** | Steps and transitions graphically | Native IEC 61131-3 language for sequential control |
| **Table-driven** | Transition data in an array, one generic engine | Compact and data-configurable; harder to debug |
| **Object-oriented (state pattern)** | One method or block per state | Available where IEC 61131-3 object-oriented extensions are supported |

SFC steps map directly to FSM states, and SFC transitions to FSM transitions. SFC also supports parallel branches (concurrent states) and step-level actions with qualifiers (such as N, S, R, L, D, P) defined in the standard. Support level and behavior details vary by platform and version.

#### Ladder Logic Pattern (One Coil per State)

A ladder implementation uses one bit per state. Each step latches on a transition and unlatches the previous step, ensuring a single active step. Conceptually:

```plaintext
Step_Idle     : (Step_Idle OR Reset_Cond) AND NOT Step_Filling   -> coil Step_Idle
Step_Filling  : ((Step_Idle AND Start_Cond) OR Step_Filling) AND NOT Step_Heating AND NOT Fault -> coil Step_Filling
Step_Heating  : ((Step_Filling AND LevelHigh) OR Step_Heating) AND NOT Step_Draining AND NOT Fault -> coil Step_Heating
```

This pattern is valid but needs care: ensure an **initial step** is set on first scan, exactly one step bit is TRUE at any time, and a fault path exists. A supervisory check that counts active step bits is a useful diagnostic.

```iecst
nActiveSteps := BOOL_TO_INT(bStep_Idle) + BOOL_TO_INT(bStep_Filling)
              + BOOL_TO_INT(bStep_Heating) + BOOL_TO_INT(bStep_Draining);
bStateError  := (nActiveSteps <> 1);
```

### Hierarchical and Concurrent State Machines

Large machines are composed of several cooperating FSMs.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Running : Start
    Running --> Stopped : Stop
    Running --> Faulted : Fault
    Faulted --> Stopped : Reset
    state Running {
        [*] --> Filling
        Filling --> Heating : LevelHigh
        Heating --> Draining : TempReached
        Draining --> [*] : LevelLow
    }
```

| Pattern | Idea | Benefit |
| --- | --- | --- |
| **Superstate / substate** | A parent state contains a child machine active only while the parent is active | Common transitions (stop, fault) are written once on the parent |
| **Unit and phase machines** | A unit-level machine (Stopped, Running, Faulted) commands lower-level phase machines | Mirrors ISA-88 style structure |
| **Concurrent machines** | Independent FSMs per device or subsystem, run in parallel | Avoids a combinatorial explosion of states |
| **Command interface** | Higher-level machine issues commands, lower-level machine reports status | Clean layering and testability |

**State explosion** occurs when independent conditions are combined into one machine. A machine with $n$ independent two-state subsystems would need $2^n$ combined states, whereas $n$ separate machines need only $2n$ states:

$$\text{Combined states} = \prod_{i=1}^{n} |S_i| \qquad \text{Separate machines} = \sum_{i=1}^{n} |S_i|$$

Splitting into concurrent or hierarchical machines is therefore a standard strategy for keeping state counts manageable.

### Handling Faults, Abort, and Recovery

Robust FSMs plan for abnormal conditions explicitly.

| Concern | Practice |
| --- | --- |
| **Fault state** | A dedicated state that drives all outputs to a defined safe condition |
| **Fault latching** | The fault remains until an operator reset **and** the cause is cleared |
| **Abort / stop** | A global transition from any running state to a safe state |
| **Hold** | Optional pause that preserves progress for later resume (common in batch) |
| **Timeouts** | Every state that waits for a physical event has a supervision timer |
| **Illegal state value** | `ELSE` branch of the `CASE` forces a safe state |
| **Recovery path** | Defined and tested route from Faulted back to Idle or a resumable state |

Safety-rated stop functions (emergency stop, safe torque off, and so on) must be implemented in the safety system or dedicated safety hardware. The standard FSM may monitor their status, but must not replace them.

### Startup, Restart, and State Retention

A design decision is what the machine does after a power cycle or controller restart:

| Policy | Behavior | When appropriate |
| --- | --- | --- |
| **Reset to initial state** | State variable returns to `Idle` | Most machines; safest default |
| **Retain and resume** | State and key data retained across power loss | Long batches, where restart policy and process safety allow |
| **Retain and require operator confirmation** | State restored but machine held until acknowledged | Compromise for processes with resume value |

If the state variable is retentive, outputs must still be re-derived from the restored state and the real field conditions, and the process must be verified as safe before motion or heating resumes. Retentivity behavior differs by platform, so verify how and when retained memory is initialized.

### Timers and Supervision in States

- **Dwell timers** keep a state active for a minimum time (for example a 30 s soak).
- **Timeout timers** detect that an expected condition never occurred (valve did not reach its limit switch).
- A timer for a state should **start on entry and reset on exit**. Using the state-entry detection shown earlier, or a separate timer instance per state, avoids carry-over of elapsed time from the previous state.
- Wait for the supervised condition and the timeout in the **same state** so the transition priorities are visible in one place.

Elapsed time in a state can be expressed simply as:

$$t_{state} = t_{now} - t_{entry}$$

and a timeout transition fires when $t_{state} \ge t_{timeout}$.

### Debugging and Observability

- Expose the **state number or name** to the HMI so operators and technicians can see where the machine is waiting.
- Add a **"waiting for" status** that names the guard blocking the next transition (for example "Waiting for level high").
- Record the **previous state** and the **time in state**.
- Log state changes with a timestamp for post-incident analysis (event buffer or data log).
- Use the platform's **online monitoring** to watch the state variable and the guard bits together.
- Provide a **manual step or single-step mode** (restricted by privilege) for commissioning, with all interlocks still active.

### Testing State Machines

A finite structure makes systematic testing possible:

1. **State coverage.** Drive the machine into every state at least once.
2. **Transition coverage.** Exercise every transition, including fault and abort paths.
3. **Guard boundary tests.** Test each guard just before and just after it becomes true.
4. **Priority tests.** Make two competing guards true simultaneously and confirm the documented priority.
5. **Illegal input tests.** Force the state variable to an invalid value (in simulation) and confirm the fail-safe branch.
6. **Timeout tests.** Block the expected condition and confirm the timeout transition and fault.
7. **Restart tests.** Cycle power or restart in each state and verify the documented restart behavior.
8. **Mode change tests.** Switch modes during each state and confirm safe behavior.

The minimum number of test cases to cover every transition at least once equals the number of transitions in the machine. A machine with $|S|$ states and an average of $k$ outgoing transitions per state has about $|S| \cdot k$ transitions.

### Worked Example: Pallet Wrapper Cycle

**Requirement:** After a pallet is detected, the wrapper clamps the pallet, rotates for a set number of turns, cuts the film, and releases the pallet. Any fault stops motion and requires reset.

**States:** `Idle`, `Clamping`, `Wrapping`, `Cutting`, `Releasing`, `Faulted`.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Clamping : bPalletPresent AND bStartReq
    Clamping --> Wrapping : bClamped
    Clamping --> Faulted : clamp timeout
    Wrapping --> Cutting : nTurns >= nTurnsSP
    Wrapping --> Faulted : film break OR drive fault
    Cutting --> Releasing : bCutDone
    Cutting --> Faulted : cut timeout
    Releasing --> Idle : bUnclamped
    Releasing --> Faulted : release timeout
    Faulted --> Idle : bReset AND NOT bAnyFault
```

```iecst
FUNCTION_BLOCK FB_Wrapper
VAR_INPUT
    bStartReq, bPalletPresent, bClamped, bUnclamped : BOOL;
    bCutDone, bFilmBreak, bDriveFault, bReset       : BOOL;
    bTurnPulse    : BOOL;       // One pulse per table revolution
    nTurnsSP      : UINT;
END_VAR
VAR_OUTPUT
    bClampCmd, bTableRun, bCutCmd, bAlarm : BOOL;
    eState        : E_WrapState;
END_VAR
VAR
    fbTurnEdge    : R_TRIG;
    nTurns        : UINT;
    fbStepTmr     : TON;
    ePrev         : E_WrapState;
END_VAR

fbTurnEdge(CLK := bTurnPulse);

// State entry: reset counters and restart supervision timer
IF eState <> ePrev THEN
    nTurns := 0;
END_IF
ePrev := eState;

fbStepTmr(IN := (eState = E_WrapState.Clamping)
             OR (eState = E_WrapState.Cutting)
             OR (eState = E_WrapState.Releasing),
          PT := T#10S);

IF eState = E_WrapState.Wrapping AND fbTurnEdge.Q THEN
    nTurns := nTurns + 1;
END_IF

CASE eState OF
    E_WrapState.Idle:
        IF bStartReq AND bPalletPresent THEN eState := E_WrapState.Clamping; END_IF

    E_WrapState.Clamping:
        IF fbStepTmr.Q THEN eState := E_WrapState.Faulted;
        ELSIF bClamped THEN eState := E_WrapState.Wrapping; END_IF

    E_WrapState.Wrapping:
        IF bFilmBreak OR bDriveFault THEN eState := E_WrapState.Faulted;
        ELSIF nTurns >= nTurnsSP THEN eState := E_WrapState.Cutting; END_IF

    E_WrapState.Cutting:
        IF fbStepTmr.Q THEN eState := E_WrapState.Faulted;
        ELSIF bCutDone THEN eState := E_WrapState.Releasing; END_IF

    E_WrapState.Releasing:
        IF fbStepTmr.Q THEN eState := E_WrapState.Faulted;
        ELSIF bUnclamped THEN eState := E_WrapState.Idle; END_IF

    E_WrapState.Faulted:
        IF bReset AND NOT bFilmBreak AND NOT bDriveFault THEN eState := E_WrapState.Idle; END_IF

ELSE
    eState := E_WrapState.Faulted;
END_CASE

bClampCmd := (eState = E_WrapState.Clamping) OR (eState = E_WrapState.Wrapping)
          OR (eState = E_WrapState.Cutting);
bTableRun := (eState = E_WrapState.Wrapping);
bCutCmd   := (eState = E_WrapState.Cutting);
bAlarm    := (eState = E_WrapState.Faulted);
```

Design observations on this example:

- The `E_WrapState` enumeration is assumed to be declared with the six states.
- The clamp output stays on across `Clamping`, `Wrapping`, and `Cutting`, which the central output section expresses directly, with no latching.
- The shared step timer is simplified: because a transition from `Clamping` straight to another timed state such as `Cutting` is not possible here (they are separated by `Wrapping`), the timer drops between uses. If two timed states were adjacent, the timer would need an explicit restart on entry or separate instances.
- The `Faulted` state de-energizes the clamp, which may drop the pallet's retention force. Whether that is acceptable is a process safety decision, so check the fail-safe policy for each output.

### Design Checklist

| Check | Question |
| --- | --- |
| **Initial state** | Is the power-up and reset state defined and safe? |
| **Completeness** | Does every state handle every relevant event, including stop and fault? |
| **Determinism** | Are overlapping guards resolved by documented priority? |
| **Exits** | Can the machine always leave every state (no deadlock)? |
| **Timeouts** | Does every state waiting on a physical event have a timeout? |
| **Illegal values** | Does the `CASE` have a fail-safe `ELSE`? |
| **Single writer** | Is the state variable changed in exactly one block or section? |
| **Output ownership** | Are outputs assigned in one place, derived from state? |
| **Restart** | Is the behavior after power loss defined and tested? |
| **Observability** | Can an operator or technician see the state and the reason for waiting? |

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| State variable written in several places | Unpredictable transitions that depend on code order | Confine all state changes to one section |
| Outputs left on after a state change | Valve or motor stuck on | Derive outputs centrally from the state |
| Missing fault or abort path | Machine stuck, or continues in unsafe condition | Add global transitions and a Faulted state |
| No timeout on a wait state | Machine hangs without an alarm | Supervise every wait with a timer |
| Level trigger on a pushbutton | Repeated or unintended transitions | Use edge detection for operator commands |
| State explosion | Dozens of combined states, hard to review | Split into concurrent or hierarchical machines |
| Magic numbers for states | Unreadable code, wrong state values | Use enumerations or named constants |
| Timer not reset on state entry | Elapsed time carries over from a previous state | Restart the timer on entry or use one per state |
| Unintended cascade through states | Steps skipped within one or a few scans | Edge triggers, minimum dwell, or feedback confirmation |
| Retained state without validation | Dangerous restart after power loss | Re-validate field conditions before resuming |
| No illegal-state handling | Unknown behavior after memory corruption | `ELSE` branch forcing a safe state |
| Safety functions inside the FSM | Safety depends on standard program integrity | Keep safety logic in the safety system |

### Exercises

1. Draw the state diagram and state table for a three-stage conveyor start-up (downstream conveyor first, then upstream) with a stop sequence in reverse order. Include a fault state and its reset condition.
2. Convert the `FB_FillProcess` example to use one timer instance per timed state, and remove the need for the entry-detection workaround.
3. Add a **Hold** state to the filling process that pauses the sequence from `Filling` or `Heating`, preserves the progress, and resumes into the same state when released.
4. Identify two guards in a machine of your choice that can be true simultaneously, and write the transition code with an explicit priority order and a comment justifying it.
5. For a machine with five independent two-state subsystems, compute the state count of a combined machine and the count when modeled as five separate machines, and describe how the five machines communicate.
6. Write a test plan table for `FB_Wrapper` covering every transition, listing the input conditions to apply and the expected state and outputs.

**Key Points**

- A finite state machine has a finite set of states, one active at a time, with transitions triggered by guard conditions and outputs associated with states.
- PLC scan-based execution suits FSMs: each scan evaluates the current state and inputs, updates the state, and then generates outputs.
- Moore-style outputs (derived from the state alone) are the most common and most predictable approach in PLC programs.
- Design with a state diagram and state table first, checking completeness (every event handled) and determinism (priorities defined).
- Use edge triggers for momentary commands and level triggers for process conditions, and define transition priority with fault and safety conditions first.
- Assign outputs in one central section based on the state variable, and change the state variable in exactly one place.
- Every waiting state needs a timeout, every machine needs a defined fault state, and the `CASE` needs a fail-safe branch for illegal values.
- Split large machines into hierarchical or concurrent FSMs to avoid state explosion.
- Define and test startup, restart, and retention behavior explicitly, and keep safety-rated functions in the safety system.
- Implementation options include `CASE` in structured text, one-coil-per-state ladder, and Sequential Function Chart; syntax and feature support vary by platform and version.

**Conclusion**

Finite state machines give PLC programmers a disciplined way to describe sequential behavior: the machine is always in exactly one named state, moves only through defined transitions, and produces outputs that follow directly from the state. Combined with careful transition priority, timeout supervision, explicit fault handling, and centralized output logic, the pattern yields programs that are easier to read, test, troubleshoot, and extend than collections of latched bits. The same concepts apply across languages and vendors, while specific syntax, retentivity, and SFC support should be confirmed in the target platform's documentation.

**Related Topics**

- Sequential Function Chart (SFC) steps, transitions, and action qualifiers
- State machine implementation with CASE statements in structured text
- Ladder logic step sequencers and one-coil-per-state patterns
- Hierarchical and concurrent state machines
- ISA-88 and PackML state models for unit and machine control
- Fault handling, abort, hold, and restart strategies
- Timers, supervision, and watchdogs inside states
- Table-driven and data-driven state machine engines
- Object-oriented state patterns in IEC 61131-3 Edition 3
- Testing, simulation, and coverage analysis for sequential logic
- HMI integration for state display and manual step modes
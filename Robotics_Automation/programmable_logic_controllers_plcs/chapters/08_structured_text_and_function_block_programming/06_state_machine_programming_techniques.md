## State Machine Programming Techniques


### Overview

State machine programming is a design technique in which a system's behavior is modeled as a finite set of discrete states, with well-defined conditions governing transitions between them. While Sequential Function Chart provides a graphical, purpose-built language for expressing step-based sequences, equivalent state-machine behavior can also be implemented directly in Structured Text (or Ladder Diagram) using explicit state variables and conditional logic — an approach frequently used when finer control over transition logic, integration with non-sequential calculations, or platform constraints make a hand-coded state machine preferable to a graphical SFC chart.

### The Core State Machine Pattern

**Structure**

A state machine implementation centers on an integer (or enumerated) variable representing the current state, combined with a `CASE` structure that executes the logic appropriate to whichever state is currently active, and explicit assignment statements within each state's logic that update the state variable when a transition condition is met.



```
CurrentState : INT := 0;  (* 0=Idle, 1=Filling, 2=Mixing, 3=Discharging, 4=Fault *)

CASE CurrentState OF

    0: (* Idle *)
        MotorRun := FALSE;
        InletValve := FALSE;
        IF StartCommand THEN
            CurrentState := 1;
        END_IF;

    1: (* Filling *)
        InletValve := TRUE;
        IF LevelHigh THEN
            InletValve := FALSE;
            CurrentState := 2;
        END_IF;

    2: (* Mixing *)
        MotorRun := TRUE;
        MixTimer(IN := TRUE, PT := T#5m);
        IF MixTimer.Q THEN
            MotorRun := FALSE;
            CurrentState := 3;
        END_IF;

    3: (* Discharging *)
        OutletValve := TRUE;
        IF LevelLow THEN
            OutletValve := FALSE;
            CurrentState := 0;
        END_IF;

    4: (* Fault *)
        MotorRun := FALSE;
        InletValve := FALSE;
        OutletValve := FALSE;
        IF FaultAcknowledged THEN
            CurrentState := 0;
        END_IF;

END_CASE;

(* Global fault check, applied regardless of current state *)
IF AnyFaultCondition AND (CurrentState <> 4) THEN
    CurrentState := 4;
END_IF;
```

**Key Points**

- Each `CASE` branch corresponds directly to one conceptual state, containing both the actions performed while that state is active and the conditional logic that determines when and to which state the machine transitions next.
- Placing a global, state-independent fault check after the main `CASE` structure — capable of forcing `CurrentState` to the fault state from any current state — mirrors the fault-branch pattern used in graphical SFC design, without requiring the fault condition to be individually checked within every single state's branch.
- Using named constants or an enumerated type (`TYPE MachineStates : (Idle, Filling, Mixing, Discharging, Fault); END_TYPE`) instead of raw integer literals for state values significantly improves code readability and reduces the risk of using an incorrect numeric value by mistake. [Inference — general coding-style best practice]

### Comparison: Hand-Coded State Machine vs. SFC

| Aspect | Hand-Coded ST State Machine | Sequential Function Chart |
| --- | --- | --- |
| Visual representation | Textual only; state structure not graphically visible | Graphical steps/transitions provide visual sequence overview |
| Flexibility for complex conditional logic within a state | High — arbitrary ST logic available directly within each state | Requires embedding ST/other language within action blocks |
| Ease of tracing active state at runtime for troubleshooting | Requires inspecting the state variable's current value directly | Active step is often directly, visually highlighted by the programming environment |
| Fault/interrupt handling | Explicit, flexible, but must be manually implemented consistently | Native support via selection branches, established design patterns |
| Best suited for | Complex calculations combined with state logic, platforms without strong SFC support, algorithmically complex transition logic | Primarily sequential, step-based processes benefiting from visual clarity and operator/commissioning readability |

**Key Points**

- The choice between a hand-coded ST state machine and a graphical SFC chart is often a matter of platform capability, team convention, and the relative importance of visual traceability versus flexibility for embedding complex conditional logic — both approaches are functionally capable of representing equivalent sequential behavior, and some platforms internally compile SFC charts down to an execution model conceptually similar to a hand-coded state machine, even though the two are authored very differently. [Inference — general implementation characteristic, exact internal execution model is platform-dependent]

### Entry and Exit Actions Within a State

**Behavior**

Some state machine implementations distinguish between actions that should execute only once, at the moment a state is first entered (entry actions), actions that execute continuously while the state remains active, and actions that should execute only once, upon leaving the state (exit actions) — a pattern directly analogous to SFC's Pulse (P) qualifier for entry actions and Pulse-on-exit (P0) for exit actions.

**Implementation Pattern Using an Edge Detector**



```
PreviousState : INT := -1;

IF CurrentState <> PreviousState THEN
    (* Entry action for the newly-entered state *)
    CASE CurrentState OF
        1: FillStartTimestamp := CurrentTime;
        2: MixCycleCount := MixCycleCount + 1;
    END_CASE;
END_IF;

(* ... main state CASE structure executes here ... *)

PreviousState := CurrentState;  (* update at end of scan for next scan's comparison *)
```

**Key Points**

- Detecting the state transition itself (comparing the current state against the previous scan's state value) is the standard technique for implementing genuine entry/exit-once behavior in a hand-coded state machine, since a plain `CASE` structure alone re-executes its branch's logic every scan the state remains active, with no inherent distinction between the first scan in a state and subsequent scans.

### Handling Timed Transitions Within States

**Key Points**

- Because a hand-coded state machine does not have SFC's built-in step-active-time (`.T`) convenience, timed transitions within a state typically require an explicit timer Function Block instance called within that state's `CASE` branch, with its `IN` input tied to the state's active condition and its `Q` output checked as part of the transition condition — as demonstrated by `MixTimer` in the core pattern example above.
- Care must be taken that a timer instance used within one state branch is not inadvertently also called (and thus potentially reset, for a non-retentive TON) from logic associated with a different state, since the timer's `IN` input driving its behavior is determined entirely by however the surrounding ST code invokes it each scan.

### Diagram: State Transition Flow

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling: StartCommand
    Filling --> Mixing: LevelHigh
    Mixing --> Discharging: MixTimer.Q
    Discharging --> Idle: LevelLow
    Idle --> Fault: AnyFaultCondition
    Filling --> Fault: AnyFaultCondition
    Mixing --> Fault: AnyFaultCondition
    Discharging --> Fault: AnyFaultCondition
    Fault --> Idle: FaultAcknowledged
```

### Design Considerations

**Key Points**

- Keeping the state variable's possible values, and the meaning of each value, clearly documented (ideally via an enumerated type rather than bare integer literals) is particularly important in hand-coded state machines, since — unlike SFC, where each step has an explicit graphical name — the state variable's numeric or symbolic values are the only representation of the machine's defined states.
- A hand-coded state machine's `CASE`-based structure generally maps naturally to encapsulation within a Function Block, allowing the same state-machine logic pattern to be instantiated multiple times for structurally similar equipment, exactly as with any other reusable Function Block design.
- As with any use of `CASE`, ensuring every reachable state value is explicitly handled (or that an `ELSE` branch provides sensible default/fault behavior for an unexpected state value) guards against undefined behavior if the state variable is ever corrupted or set to an unanticipated value through some other, unintended code path.

### Common Errors and Pitfalls

**Key Points**

- **Missing global fault-check consistency**: Implementing the fault-check condition separately and inconsistently within each individual state branch, rather than as a single, consistently-applied post-`CASE` check, risks some states inadvertently omitting proper fault detection.
- **Timer instance shared incorrectly across states**: Using one timer instance across multiple different state branches without carefully controlling its `IN` input can produce unexpected accumulation or reset behavior when the active state changes.
- **Missing entry-action edge detection**: Placing logic intended to execute only once upon entering a state directly within the main `CASE` branch without an entry-edge check causes that logic to incorrectly re-execute every scan the state remains active.
- **Unhandled or undefined state values**: Failing to include an `ELSE` branch (or otherwise ensure every state value is explicitly handled) in the main `CASE` structure leaves the machine's behavior undefined if the state variable ever holds an unexpected value.
- **Raw integer literals instead of named constants**: Using unlabeled numeric literals for state values throughout the code, rather than named constants or an enumerated type, significantly increases the risk of using an incorrect value and reduces overall code readability. [Inference — general coding-style best practice]

**Next Steps**

- Sequential Function Chart Design Patterns
- Structured Text Syntax and Control Structures
- Creating and Using User-Defined Function Blocks
- Loops and Conditional Statements in Structured Text
- On-Delay, Off-Delay, and Retentive Timers
- Fault Handling and Diagnostic Program Structuring
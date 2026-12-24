## Sequential Function Chart Steps, Transitions, and Actions


Sequential Function Chart (SFC) is a graphical language defined in IEC 61131-3 for structuring a control program as a set of **steps**, **transitions**, and **actions**. SFC is derived from GRAFCET (IEC 60848) and is used to organize sequential and batch-style processes. Rather than expressing logic itself, SFC provides an organizational framework: each step's behavior is written in another IEC language (Ladder Diagram, Function Block Diagram, Structured Text, or Instruction List), and each transition condition is a Boolean expression.

**Important note:** Vendor implementations differ in supported qualifiers, step flags, simultaneous-branch limits, and execution details. Behavior described here follows the IEC 61131-3 model and may vary by vendor, runtime, and firmware.

### Core Concepts

| Element | Purpose | Graphical form |
| --- | --- | --- |
| Step | Represents a state of the process; active or inactive | Rectangle (double-bordered for the initial step) |
| Transition | Boolean condition controlling the move from one step to the next | Short horizontal bar across a directed link |
| Action | Set of operations performed while (or when) a step is active | Rectangle attached to the right of a step |
| Directed link | Vertical connection defining flow, normally top to bottom | Line, optionally with arrows |
| Branch (selection) | Choose one of several paths | Single horizontal line |
| Branch (simultaneous) | Execute several paths in parallel | Double horizontal line |



```
===MERMAID_DIAGRAM===
flowchart TD
    S0[[Init step S0]] --> T1{T1: Start_PB}
    T1 --> S1[Step S1: Fill]
    S1 --> T2{T2: Level_High}
    T2 --> S2[Step S2: Heat]
    S2 --> T3{T3: Temp_OK}
    T3 --> S3[Step S3: Drain]
    S3 --> T4{T4: Level_Low}
    T4 --> S0
```

### Steps

A step is in one of two states: **active** or **inactive**. The set of currently active steps defines the **state** (marking) of the SFC.

#### Step Types

- **Initial step**: Active when the SFC is first started or reset. Each SFC must have exactly one initial step (per SFC network, in the standard's model).
- **Ordinary step**: Inactive at start; becomes active when the preceding transition fires.

#### Step Flags

Every step has implicit variables that can be read in transition conditions and actions.

| Variable | Type | Meaning |
| --- | --- | --- |
| `Step.X` | BOOL | TRUE while the step is active |
| `Step.T` | TIME | Time elapsed since the step became active |

In the standard, these are accessed as `StepName.X` and `StepName.T`. Some vendors provide differently named flags (for example, `S1_active`, `S1_time`) [Unverified: naming varies by vendor].

**Key Points**

- A step becomes active when the preceding transition fires and remains active until the following transition fires.
- `Step.T` is reset to zero on each activation.
- Step names must be unique within the POU.

### Transitions

A transition connects one or more preceding steps to one or more succeeding steps. It **fires** when both conditions hold:

1. All immediately preceding steps are active.
2. The associated transition condition evaluates to TRUE.

Firing deactivates all preceding steps and activates all succeeding steps.

$$fire(T) = \Bigl(\bigwedge_{s \in pred(T)} s.X\Bigr) \wedge cond(T)$$

#### Ways to Define a Transition Condition

| Method | Description |
| --- | --- |
| Boolean variable or expression | Directly attached, for example `Start_PB AND NOT Fault` |
| Ladder Diagram network | Contacts leading to the transition |
| Function Block Diagram network | Logic blocks producing a Boolean result |
| Structured Text expression | Assignment of a Boolean to the transition name |
| Instruction List | List ending with a Boolean result in CR |
| Named transition | A separately declared transition (`TRANSITION ... FROM ... TO ... END_TRANSITION`) |
| Literal TRUE | Unconditional transition (fires as soon as preceding steps are active) |

#### Timed Transition Example



```
(* Structured Text condition *)
TRANSITION T2 FROM S1 TO S2 :=
    Level_High AND (S1.T >= T#3s);
END_TRANSITION
```

**Key Points**

- Transition conditions should be free of side effects.
- A transition is evaluated only when its preceding steps are active.
- Fast conditions can be missed if they are TRUE for less than one scan and the SFC is evaluated only once per scan; use latched signals where needed.

### Actions

An **action** is any collection of operations: a Boolean variable, an LD network, an FBD network, a set of ST statements, or an IL list. Actions are associated with steps through **action blocks**.

#### Action Block Structure

Each action block row contains:

| Field | Description |
| --- | --- |
| Qualifier | Determines when the action is executed |
| Action name | The action, or a Boolean variable, being controlled |
| Indicator variable (optional) | Boolean set by the action to signal completion or status |

#### Action Qualifiers

| Qualifier | Name | Behavior |
| --- | --- | --- |
| `N` | Non-stored | Executed while the step is active |
| `S` | Set (stored) | Action set when step activates; remains until reset |
| `R` | Reset | Terminates a stored action |
| `L` | Time-limited | Active for a fixed time, or until the step deactivates, whichever comes first |
| `D` | Time-delayed | Starts after a delay if the step is still active |
| `P` | Pulse | Executes once, on step activation |
| `SD` | Stored and time-delayed | Starts after a delay and stays set even if the step deactivates |
| `DS` | Delayed and stored | Starts after a delay only if the step is still active, then stays set |
| `SL` | Stored and time-limited | Set on activation and runs for a limited time |
| `P1` | Pulse (rising edge) | Executes once on step activation |
| `P0` | Pulse (falling edge) | Executes once on step deactivation |

The qualifiers `L`, `D`, `SD`, `DS`, and `SL` require a time argument, for example `L T#10s`.



```
===MERMAID_DIAGRAM===
sequenceDiagram
    participant Step as Step S1
    participant N as Action N
    participant S as Action S
    participant P as Action P
    Step->>N: Activate: N runs
    Step->>S: Activate: S latches
    Step->>P: Activate: single pulse
    Note over Step: Step stays active
    N-->>N: Continues while step active
    Step->>N: Deactivate: N stops
    S-->>S: Remains until an R action
```

#### Action Control Behavior

- An action controlled by qualifier `N` is executed **continuously** while the step is active, including one final execution when the step deactivates (in the standard's model, actions execute once after deactivation to allow proper reset) [Unverified: final-execution semantics differ between vendors].
- A stored action (`S`) remains in force until a matching `R` action for the same action name executes.

### SFC Structural Patterns

#### Sequence

Steps and transitions alternate in a strict chain:



```
S0 -- T1 -- S1 -- T2 -- S2 -- T3 -- S0
```

#### Selection Divergence and Convergence

One of several paths is chosen. Transition conditions are attached below the horizontal line.



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[Step S1] --> TA{Cond A}
    S1 --> TB{Cond B}
    TA --> SA[Step SA]
    TB --> SB[Step SB]
    SA --> TC{Cond C}
    SB --> TD{Cond D}
    TC --> S2[Step S2]
    TD --> S2
```

- If more than one condition is TRUE simultaneously, the standard leaves the priority to the implementation unless it is defined explicitly [Unverified: many systems evaluate left to right].
- To guarantee exclusivity, include negations or use explicit priority in the conditions:

$$Cond_B' = Cond_B \wedge \overline{Cond_A}$$

#### Simultaneous (Parallel) Divergence and Convergence

A single transition activates several steps at once. The convergence transition fires only when all incoming steps are active.



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[Step S1] --> T1{T1}
    T1 --> P1[Step P1: Conveyor]
    T1 --> P2[Step P2: Cooling]
    P1 --> T2{T2: all done}
    P2 --> T2
    T2 --> S2[Step S2]
```

Firing condition for convergence:

$$fire(T2) = P1.X \wedge P2.X \wedge cond(T2)$$

#### Jumps and Loops

A jump directs flow to a named step without a drawn link, useful for loops and returning to the initial step.

### Execution Model

The standard defines a strict evaluation sequence for one SFC evaluation cycle:

1. Determine which transitions are **enabled** (all preceding steps active).
2. Evaluate the conditions of enabled transitions.
3. Fire all transitions whose conditions are TRUE; deactivate preceding steps and activate succeeding steps.
4. Execute the actions of all active steps (per their qualifiers).



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Start of SFC evaluation] --> B[Find enabled transitions]
    B --> C[Evaluate conditions]
    C --> D{Condition TRUE?}
    D -- Yes --> E[Fire: deactivate old, activate new steps]
    D -- No --> F[No state change]
    E --> G[Execute active step actions]
    F --> G
    G --> H[End of evaluation]
```

**Key Points**

- The standard permits only one firing per transition per evaluation, so a step cannot be traversed and re-entered within a single evaluation of a sequence.
- The scan cycle interleaves SFC evaluation with the normal program flow; the SFC is typically evaluated once per scan of its POU.
- Vendor runtimes may evaluate transitions before or after action execution [Unverified: order differs between implementations].

### Worked Example 1: Tank Fill, Heat, and Drain

Process: fill a tank, heat to setpoint, hold for 10 seconds, and drain.

| Step | Actions | Next transition |
| --- | --- | --- |
| `S0_Idle` (initial) | Valve_In = 0, Heater = 0, Valve_Out = 0 | `Start_PB AND Tank_Empty` |
| `S1_Fill` | `N` Valve_In | `Level_High` |
| `S2_Heat` | `N` Heater | `Temp_OK` |
| `S3_Hold` | `N` Heater (with control) | `S3_Hold.T >= T#10s` |
| `S4_Drain` | `N` Valve_Out | `Level_Low` (returns to `S0_Idle`) |

Structured Text form of the action for `S2_Heat`:



```
ACTION Heat_Control:
    Heater := Temp_PV < Temp_SP;
END_ACTION
```

Structured Text-style representation of the whole chart (IEC textual SFC):



```
INITIAL_STEP S0_Idle:
END_STEP

STEP S1_Fill:
    Fill_Action(N);
END_STEP

STEP S2_Heat:
    Heat_Control(N);
END_STEP

STEP S3_Hold:
    Heat_Control(N);
END_STEP

STEP S4_Drain:
    Drain_Action(N);
END_STEP

TRANSITION FROM S0_Idle TO S1_Fill := Start_PB AND Tank_Empty; END_TRANSITION
TRANSITION FROM S1_Fill TO S2_Heat := Level_High; END_TRANSITION
TRANSITION FROM S2_Heat TO S3_Hold := Temp_OK; END_TRANSITION
TRANSITION FROM S3_Hold TO S4_Drain := S3_Hold.T >= T#10S; END_TRANSITION
TRANSITION FROM S4_Drain TO S0_Idle := Level_Low; END_TRANSITION
```

**Output**

| Time | Condition change | Active step | Outputs |
| --- | --- | --- | --- |
| t0 | Idle | S0_Idle | All off |
| t1 | Start_PB pressed | S1_Fill | Valve_In on |
| t2 | Level_High TRUE | S2_Heat | Heater controlled |
| t3 | Temp_OK TRUE | S3_Hold | Heater controlled, timer running |
| t3 + 10 s | `S3_Hold.T >= 10 s` | S4_Drain | Valve_Out on |
| t4 | Level_Low TRUE | S0_Idle | All off |

### Worked Example 2: Qualifier Usage



```
STEP S1_Start:
    Motor_Run(S);          (* Latches motor on *)
    Start_Pulse(P);        (* One-shot pulse at entry *)
    Start_Lamp(N);         (* On only while step is active *)
    Ramp_Up(L, T#5s);      (* Limited to first 5 seconds *)
END_STEP

STEP S9_Stop:
    Motor_Run(R);          (* Unlatches motor *)
END_STEP
```

Behavior:

| Action | Qualifier | Behavior across S1_Start and S9_Stop |
| --- | --- | --- |
| Motor_Run | `S` then `R` | On from S1_Start entry until S9_Stop is executed |
| Start_Pulse | `P` | One execution at S1_Start activation |
| Start_Lamp | `N` | On only during S1_Start |
| Ramp_Up | `L T#5s` | On up to 5 s, or until S1_Start ends |

### Worked Example 3: Parallel Branch with Synchronization

Two operations, drilling and clamping verification, run simultaneously. The sequence continues only when both complete.



```
INITIAL_STEP S0_Ready:
END_STEP

STEP S1_Drill:
    Drill_Action(N);
END_STEP

STEP S2_Verify:
    Verify_Action(N);
END_STEP

STEP S3_Release:
    Release_Action(N);
END_STEP

TRANSITION FROM S0_Ready TO (S1_Drill, S2_Verify) := Start_Cmd; END_TRANSITION
TRANSITION FROM (S1_Drill, S2_Verify) TO S3_Release := Drill_Done AND Verify_OK; END_TRANSITION
TRANSITION FROM S3_Release TO S0_Ready := Released; END_TRANSITION
```

### Comparing SFC With Other Languages

| Aspect | SFC | Ladder / FBD | Structured Text | Instruction List |
| --- | --- | --- | --- | --- |
| Purpose | Sequence organization | Combinational and control logic | Algorithms and data handling | Low-level logic |
| Contains logic | Delegates to other languages | Yes | Yes | Yes |
| State representation | Explicit (active steps) | Implicit (variables) | Implicit (variables, CASE) | Implicit |
| Strength | Clear process flow and diagnostics | Familiar electrical style | Compact algorithms | Compact code |

### Design Guidelines

- Keep each step focused on one distinct process state.
- Ensure every path returns to the initial step or a defined terminal state.
- Use timeouts (`Step.T`) on steps waiting for field signals, routing to a fault step if exceeded.
- Avoid actions that write the same variable from several unrelated steps without qualifiers (`S`/`R`) or a clear ownership rule, since conflicting writes are implementation-dependent.
- Use latched or edge-detected signals for transition conditions that may be shorter than one scan.
- Reset the SFC to the initial step on mode changes, emergency stop, or fault recovery using the vendor's reset mechanism.
- Document each transition condition, not only each step.

### Common Pitfalls

- **Missed pulses**: a transition condition that is TRUE for less than a scan is never seen.
- **Non-exclusive selections**: overlapping conditions in a selection branch produce implementation-defined behavior.
- **Unbalanced parallel branches**: if a parallel branch is not properly synchronized, tokens (active steps) can accumulate or a branch can remain active indefinitely.
- **Actions with side effects in transitions**: transition conditions should only read data.
- **Stored actions never reset**: forgetting the matching `R` leaves outputs energized after the process moves on.
- **Assuming portability**: qualifier support, step flags, and simultaneous-branch behavior vary across vendors.

### Vendor Notes

| Vendor / Environment | Notes [Unverified: version dependent] |
| --- | --- |
| CODESYS | Supports IEC SFC with extended step flags and qualifiers |
| Siemens (S7-GRAPH) | Uses its own sequencer model with supervision and interlocks rather than pure IEC SFC |
| Rockwell (Studio 5000) | SFC supports step-level actions with `N`, `L`, `P`, `S`, `R`, and others; transition and action logic in ST or Ladder |
| Beckhoff TwinCAT | Follows the IEC model with additional implicit flags |

**Conclusion**

SFC structures a program around steps (states), transitions (guarded moves), and actions (qualified operations). Its strength lies in making the process sequence explicit, easy to diagnose, and separable from the underlying logic. Correct use depends on understanding step activation rules, action qualifiers, selection and parallel branching, and the scan-based evaluation model, while remaining aware that vendor implementations diverge in details.

### Related Topics

- Action qualifiers and time-based qualifier arguments in depth
- Selection and simultaneous branches, and synchronization patterns
- SFC error handling, fault steps, and reset strategies
- Implementing SFC-style sequencers using Structured Text `CASE` statements
- GRAFCET (IEC 60848) versus IEC 61131-3 SFC
- Debugging and online monitoring of SFC programs
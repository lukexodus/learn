## State Transition Diagrams


### Overview

A **state transition diagram** (also called a *state diagram*, *state chart*, or *state machine diagram*) is a graphical model of a **finite state machine (FSM)**. An FSM is a system that is in exactly one of a finite set of **states** at any moment and moves between states through **transitions** triggered by events or conditions. The diagram draws states as nodes and transitions as labeled arrows, so the full behavior of a sequence can be read, reviewed, and tested before any code is written.

In PLC work the diagram is a design and documentation tool that sits between the process description ("fill, heat, drain") and the program (a `CASE` statement, an SFC, or a ladder step sequencer). A good diagram serves several audiences:

| Audience | What the diagram gives them |
| --- | --- |
| Process / mechanical engineer | A check that the sequence matches the intended process |
| PLC programmer | A precise specification to implement |
| Commissioning and maintenance | A map of where the machine is and what it is waiting for |
| Tester / reviewer | A finite list of states and transitions to cover |
| Operator trainer | A readable description of normal and abnormal behavior |

### Core Notation Elements

| Element | Typical symbol | Meaning | PLC example |
| --- | --- | --- | --- |
| **State** | Rounded rectangle (or circle in classical notation) with a name | A stable condition with defined behavior | `Stopped`, `Running` |
| **Initial pseudostate** | Filled black dot with an arrow to the first state | Where the machine starts after power-up or reset | Arrow to `Idle` |
| **Final state** | Dot inside a circle (bull's-eye) | Terminal state of a one-shot sequence | `Complete` |
| **Transition** | Arrow from source state to target state | A permitted change of state | `Filling` to `Heating` |
| **Event** | Text on the arrow | An occurrence that triggers evaluation | `bStartPB` rising edge |
| **Guard** | Boolean in square brackets | Must be true for the transition to fire | `[bInterlockOK]` |
| **Action (effect)** | Text after a slash `/` | Behavior executed when the transition fires | `/ nBatchCount := nBatchCount + 1` |
| **Entry / exit / do action** | Text inside the state box | Run on entering, leaving, or while in the state | `entry / start timer` |
| **Self-transition** | Arrow that loops back to the same state | Leaves and re-enters the state (re-triggers entry/exit actions) | Restart a dwell timer |
| **Composite (super) state** | State containing a nested diagram | Groups sub-states under a parent | `Running` containing `Filling`, `Heating` |
| **Orthogonal regions** | Dashed line dividing a state | Concurrent sub-machines active at the same time | Conveyor and diverter logic |
| **Choice (decision)** | Small diamond | Branches on guards evaluated at that moment | Level OK vs. level low |
| **Fork / join** | Thick bar | Splits into or merges parallel paths | Start two devices together |
| **History** | Circle containing H | Remembers the last active sub-state | Resume after a Hold |

### Transition Label Syntax

The most widely used label form (from UML and Harel statecharts) is:

```plaintext
event [guard] / action
```

Every part is optional. Reading it left to right: "when *event* occurs, *if* guard is true, change state and perform *action*."

| Label | Interpretation |
| --- | --- |
| `bStart [bInterlockOK]` | On the start event, if interlocks are healthy, take the transition |
| `[bLevelHigh]` | No explicit event; fires whenever the condition is true on a scan |
| `after 30 s` | Time-based event; fires once the state has been active for 30 s |
| `[bTempReached] / open drain valve` | Guard plus a transition action |
| `bReset [NOT bFaultActive]` | Reset command accepted only when the cause has cleared |

In a scan-based PLC, "event" and "guard" are both evaluated as Boolean expressions each scan, so the distinction is mostly a matter of **intent**:

- An **event** is momentary, such as a pushbutton edge. Implement it with an edge detector (for example `R_TRIG`).
- A **guard** is a persistent condition, such as a level switch or interlock status. Implement it as a plain Boolean.

Mixing the two without thought is a common source of repeated or missed transitions.

### Notation Families

Several notations describe the same underlying FSM concept. Knowing the differences prevents confusion when reading vendor documents and standards.

| Notation | Visual style | Output representation | Typical use |
| --- | --- | --- | --- |
| **Classical Moore diagram** | Circles; output written inside the circle | Output depends on the state only | Digital design, textbook FSMs |
| **Classical Mealy diagram** | Circles; arrows labeled `input / output` | Output depends on state and input | Compact protocol and logic machines |
| **UML / Harel statechart** | Rounded rectangles; `event [guard] / action` labels; nesting, regions, history | Entry, exit, do, and transition actions | Software and control design, hierarchical machines |
| **IEC 61131-3 SFC** | Boxes (steps) joined by transition bars with conditions; parallel branches | Actions attached to steps with qualifiers | Native PLC sequential programming |
| **Flowchart-style step diagram** | Boxes and decision diamonds | Actions inside boxes | Informal sequence description |

**Mapping to SFC.** A step corresponds to a state, a transition condition corresponds to a guard, and divergence/convergence blocks correspond to choice and fork/join. SFC action qualifiers (such as N for non-stored, S for set, R for reset, L for time-limited, D for delayed) are defined by the standard; support level and details vary by platform and version.

**Moore versus Mealy in a diagram.** A Moore machine writes outputs in the **state**; a Mealy machine writes outputs on the **transition**. The output relations are:

$$\text{Moore: } y(t) = \lambda\big(s(t)\big) \qquad \text{Mealy: } y(t) = \lambda\big(s(t),\, x(t)\big)$$

where $s(t)$ is the current state, $x(t)$ the current inputs, and $y(t)$ the outputs. Most PLC diagrams are Moore-style because state-derived outputs are stable and easy to review. UML-style transition actions (`/ action`) are Mealy-like and are best reserved for one-shot actions such as incrementing a counter.

### Reading a Diagram: A Worked Example

The diagram below describes a contactor-started motor with run-feedback supervision. It is shown first as a rendered-style Mermaid source (as plain text), then as an inline SVG.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting : start request [permissive OK]
    Starting --> Running : run feedback received
    Starting --> Faulted : start timeout
    Running --> Stopping : stop request or interlock lost
    Running --> Faulted : feedback lost or overload
    Stopping --> Stopped : feedback dropped
    Stopping --> Faulted : stop timeout
    Faulted --> Stopped : reset [cause cleared]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 400" width="920" height="400" role="img">
<title>Motor Control State Transition Diagram (svg_diagram)</title>
<rect x="0" y="0" width="920" height="400" fill="#ffffff" />
<text x="460" y="20" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Motor Control State Transition Diagram (svg_diagram)</text>

<circle cx="30" cy="135" r="8" fill="#111111" />
<line x1="38" y1="135" x2="70" y2="135" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />

<rect x="70" y="110" width="120" height="50" rx="10" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="130" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Stopped</text>
<text x="130" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">output off</text>
<rect x="310" y="110" width="120" height="50" rx="10" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="370" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Starting</text>
<text x="370" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">output on, timer</text>
<rect x="550" y="110" width="120" height="50" rx="10" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="610" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Running</text>
<text x="610" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">output on</text>
<rect x="310" y="260" width="120" height="50" rx="10" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="370" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Stopping</text>
<text x="370" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">output off, timer</text>
<rect x="770" y="260" width="120" height="50" rx="10" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="830" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Faulted</text>
<text x="830" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">output off, alarm</text>

<line x1="190" y1="135" x2="310" y2="135" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="250" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">start request</text>
<text x="250" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">[permissive OK]</text>

<line x1="430" y1="135" x2="550" y2="135" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="490" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">run feedback</text>

<line x1="580" y1="160" x2="430" y2="275" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="530" y="215" font-family="Arial, sans-serif" font-size="11" fill="#111111">stop request</text>
<text x="530" y="228" font-family="Arial, sans-serif" font-size="11" fill="#111111">or interlock lost</text>

<line x1="310" y1="275" x2="170" y2="160" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="250" y="242" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">feedback dropped</text>

<line x1="670" y1="150" x2="790" y2="260" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="745" y="196" font-family="Arial, sans-serif" font-size="11" fill="#111111">overload or</text>
<text x="745" y="209" font-family="Arial, sans-serif" font-size="11" fill="#111111">feedback lost</text>

<path d="M 370 110 C 370 30, 850 30, 850 258" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="610" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">start timeout</text>

<path d="M 830 310 L 830 365 L 100 365 L 100 162" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="465" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">reset [cause cleared]</text>
</svg>

**How to read it**

1. Follow the initial dot to `Stopped`. After power-up the motor is off.
2. A start request with permissives satisfied moves the machine to `Starting`, where the output is energized and a supervision timer runs.
3. Run feedback moves it to `Running`. If feedback never arrives, the timeout route leads to `Faulted`.
4. A stop request or lost interlock moves it to `Stopping`, which waits for feedback to drop.
5. `Faulted` can be left only through a reset, and only when the cause has cleared.

### Transition Table Derived from the Diagram

Numbering transitions links the diagram to code comments, test cases, and change records.

| ID | From | To | Event / guard | Priority | Action |
| --- | --- | --- | --- | --- | --- |
| T1 | (initial) | Stopped | Power-up or reset | Highest | Clear outputs and commands |
| T2 | Stopped | Starting | Start request AND permissive OK | 2 | Start supervision timer |
| T3 | Starting | Running | Run feedback received | 3 | None |
| T4 | Starting | Faulted | Start timeout | 1 | Latch fault code |
| T5 | Running | Stopping | Stop request OR interlock lost | 2 | None |
| T6 | Running | Faulted | Feedback lost OR overload | 1 | Latch fault code |
| T7 | Stopping | Stopped | Feedback dropped | 3 | None |
| T8 | Stopping | Faulted | Stop timeout | 1 | Latch fault code |
| T9 | Faulted | Stopped | Reset AND cause cleared | 1 | Clear fault code |

When two transitions leave the same state, the **priority** column states which wins if both guards are true on the same scan. Protection transitions take the lowest number (highest priority). For example, `T4` outranks `T3` so that a timeout is never masked by a late feedback glitch (the design decision is yours; the table makes it explicit).

### Process for Drawing a State Transition Diagram

```mermaid
flowchart TD
    A[Describe the process behavior in words] --> B[List the stable conditions as candidate states]
    B --> C[Name states with nouns or participles: Filling, Stopped]
    C --> D[Identify the initial state and safe state]
    D --> E[For each state list exits: normal, stop, fault, timeout]
    E --> F[Write guards and events on each arrow]
    F --> G[Define actions: entry, do, exit, transition]
    G --> H[Check completeness, determinism, reachability]
    H --> I{Review passed?}
    I -- No --> E
    I -- Yes --> J[Number transitions and freeze the diagram]
    J --> K[Implement and test against the diagram]
```

**Choosing states.** A state should represent a period during which the machine is *waiting for something* or *doing something continuous*. Useful questions:

- Does the machine behave differently in this condition than in the neighboring ones? If so, it is probably a separate state.
- Does it need a timer or a physical event to leave? If so, it belongs in a distinct state.
- Is the "state" really just a flag that modifies behavior (for example, "high-speed selected")? If so, it may be a variable inside a state rather than a state of its own.

**Naming conventions.**

- Name states for the condition, not the action that creates it (`Heating`, not `StartHeater`).
- Keep names short and unique, since they become enumeration members.
- Use identical naming across all machines in a project so diagrams and code stay predictable.

### Layout Conventions That Aid Readability

| Convention | Reason |
| --- | --- |
| Place the initial state at the top-left | Reading order matches normal flow |
| Flow normal operation left to right (or top to bottom) | The "happy path" is visible at a glance |
| Place `Faulted`, `Hold`, and `Aborted` at the bottom or right | Abnormal paths are visually separate |
| Avoid crossing arrows where possible | Fewer misreads |
| Label every arrow | Unlabeled arrows are ambiguous |
| Use color sparingly and consistently | Fault states red, normal running green, for example; never rely on color alone |
| Limit a single diagram to roughly a dozen states | Larger machines should be split hierarchically (the limit is a convention) |

### Hierarchical (Nested) Diagrams

When many states share the same exit conditions, drawing every arrow becomes cluttered. A **composite state** groups related sub-states, and a transition drawn from the composite's border applies to every sub-state inside it.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Running : start
    Running --> Stopped : stop
    Running --> Faulted : fault
    Faulted --> Stopped : reset
    state Running {
        [*] --> Filling
        Filling --> Heating : level high
        Heating --> Draining : temperature reached
        Draining --> [*] : level low
    }
```

Here, `stop` and `fault` are drawn once on `Running` instead of three times (once per sub-state). The benefits:

- **Fewer arrows**: common transitions appear once.
- **Clear scope**: sub-states exist only while the parent is active.
- **Natural layering**: a unit-level machine commands phase-level machines.

In code, a composite state is typically a second `CASE` (or a nested function block) that executes only while the parent state is active, and whose sub-state variable is reset by the parent's entry action.

### Concurrent (Orthogonal) Regions

When two independent aspects of a machine change at the same time, drawing them as one machine multiplies states. A diagram can instead show **orthogonal regions**, each with its own current state, separated by a dashed line.

```mermaid
stateDiagram-v2
    [*] --> Operating
    state Operating {
        [*] --> ConvStopped
        ConvStopped --> ConvRunning : start conveyor
        ConvRunning --> ConvStopped : stop conveyor
        --
        [*] --> DiverterHome
        DiverterHome --> DiverterActive : item to divert
        DiverterActive --> DiverterHome : divert complete
    }
```

If $n$ independent machines have $|S_i|$ states each, the combined machine would need the product of the state counts, while separate regions need only the sum:

$$\text{Combined} = \prod_{i=1}^{n} |S_i| \qquad \text{Separate regions} = \sum_{i=1}^{n} |S_i|$$

For example, three independent two-state subsystems need $2^3 = 8$ combined states but only $3 \times 2 = 6$ states drawn as separate regions. In a PLC each region is usually its own state variable, evaluated in the same scan.

### Choice, Fork, Join, and History

| Construct | Behavior | Typical PLC implementation |
| --- | --- | --- |
| **Choice** | Guards are evaluated at the moment the branch is reached; exactly one outgoing arrow is taken | `IF / ELSIF / ELSE` after a transition is selected |
| **Fork** | One transition splits into simultaneous paths | Set several region state variables in the same scan |
| **Join** | Wait for all incoming paths to finish before continuing | Transition guard is the AND of "region done" flags |
| **Shallow history** | Re-enter a composite state at its last active direct sub-state | Save the sub-state variable when leaving; restore on re-entry |
| **Deep history** | Restore the full nested state configuration | Save every nested level's state variable |

```mermaid
stateDiagram-v2
    state level_check \<\<choice\>\>
    [*] --> Draining
    Draining --> level_check : drain step complete
    level_check --> Idle : level low
    level_check --> Draining : level not low yet
    level_check --> Faulted : timeout elapsed
```

A **history** mechanism is needed whenever a machine must *resume* rather than restart, for example returning from a `Hold` state to the exact step that was interrupted:

```iecst
// Save and restore the sub-state around a Hold (shallow history)
CASE eUnitState OF
    E_UnitState.Running:
        IF bHoldReq THEN
            eSavedStep  := eStep;               // remember where we were
            eUnitState  := E_UnitState.Hold;
        END_IF

    E_UnitState.Hold:
        IF bResumeReq AND bInterlockOK THEN
            eStep       := eSavedStep;          // restore the step
            eUnitState  := E_UnitState.Running;
        END_IF
END_CASE
```

Whether resuming mid-step is safe (for example, whether a heater should re-energize immediately) is a process-safety decision. The diagram should state the resume rule explicitly.

### State Actions in the Diagram

Actions are written inside the state box or on the arrow:

```plaintext
┌──────────────────────────────┐
│ Heating                      │
│ entry / reset step timer     │
│ do    / heater := TRUE       │
│ exit  / heater := FALSE      │
└──────────────────────────────┘
```

| Action | Runs | Scan-based implementation |
| --- | --- | --- |
| **entry** | Once when the state is entered | Compare current state with the previous-scan state |
| **do** | Every scan while in the state | Output section derived from the state variable |
| **exit** | Once when the state is left | Same comparison, acting on the *previous* state |
| **transition action** | When the specific transition fires | Statement placed inside the transition branch |

Entry and exit detection pattern:

```iecst
IF eState <> ePrevState THEN
    // Exit actions for ePrevState
    CASE ePrevState OF
        E_State.Heating: bRampDownReq := TRUE;
    END_CASE
    // Entry actions for eState
    CASE eState OF
        E_State.Filling: nFillCount := nFillCount + 1;
    END_CASE
    ePrevState := eState;
END_IF
```

Where the platform supports it, the standard timer and edge function blocks used for entry-time resets behave according to IEC 61131-3 semantics, but confirm timer reset behavior on the target platform.

### From Diagram to Code

Each diagram element has a direct implementation counterpart:

| Diagram element | Code construct |
| --- | --- |
| State set | Enumeration type (`TYPE E_MotorState : (...)`) |
| Current state | One enumeration variable per machine (or region) |
| Initial state | Initial value of the variable and a first-scan/reset assignment |
| Transition | Assignment to the state variable inside the source state's branch |
| Guard | Boolean expression in the `IF` condition |
| Event | Rising/falling edge detector output |
| Priority | Order of `IF / ELSIF` branches |
| State action (do) | Central output section derived from the state variable |
| Timer-based event | `TON` instance with `IN` driven by "state is X" |
| Illegal state | `ELSE` branch of the `CASE` forcing a safe state |

Implementation of the motor diagram above:

```iecst
TYPE E_MotorState :
(
    Stopped  := 0,
    Starting := 1,
    Running  := 2,
    Stopping := 3,
    Faulted  := 4
);
END_TYPE

FUNCTION_BLOCK FB_MotorSeq
VAR_INPUT
    bStartReq     : BOOL;    // Edge-detected inside the block
    bStopReq      : BOOL;
    bResetReq     : BOOL;
    bPermissive   : BOOL;
    bInterlockOK  : BOOL;
    bRunFeedback  : BOOL;
    bOverloadOK   : BOOL;
END_VAR
VAR_OUTPUT
    bRunCmd       : BOOL;
    bAlarm        : BOOL;
    eState        : E_MotorState := E_MotorState.Stopped;
END_VAR
VAR
    fbStartEdge   : R_TRIG;
    fbResetEdge   : R_TRIG;
    fbStartTmr    : TON;
    fbStopTmr     : TON;
END_VAR

fbStartEdge(CLK := bStartReq);
fbResetEdge(CLK := bResetReq);

// Supervision timers: each runs only in its own state
fbStartTmr(IN := (eState = E_MotorState.Starting), PT := T#3S);
fbStopTmr (IN := (eState = E_MotorState.Stopping), PT := T#3S);

CASE eState OF

    E_MotorState.Stopped:
        // T2
        IF fbStartEdge.Q AND bPermissive AND bInterlockOK AND bOverloadOK THEN
            eState := E_MotorState.Starting;
        END_IF

    E_MotorState.Starting:
        IF fbStartTmr.Q THEN                                // T4 (priority 1)
            eState := E_MotorState.Faulted;
        ELSIF bRunFeedback THEN                             // T3
            eState := E_MotorState.Running;
        END_IF

    E_MotorState.Running:
        IF NOT bOverloadOK OR NOT bRunFeedback THEN         // T6 (priority 1)
            eState := E_MotorState.Faulted;
        ELSIF bStopReq OR NOT bInterlockOK THEN             // T5
            eState := E_MotorState.Stopping;
        END_IF

    E_MotorState.Stopping:
        IF fbStopTmr.Q THEN                                 // T8 (priority 1)
            eState := E_MotorState.Faulted;
        ELSIF NOT bRunFeedback THEN                         // T7
            eState := E_MotorState.Stopped;
        END_IF

    E_MotorState.Faulted:
        IF fbResetEdge.Q AND bOverloadOK THEN               // T9
            eState := E_MotorState.Stopped;
        END_IF

ELSE
    eState := E_MotorState.Faulted;                         // Illegal value: fail safe
END_CASE

// Central output section (Moore style)
bRunCmd := (eState = E_MotorState.Starting) OR (eState = E_MotorState.Running);
bAlarm  := (eState = E_MotorState.Faulted);
```

Notes on this sketch:

- Because the timers are driven by "state equals X", each one drops when the state changes, which restarts its elapsed time on the next entry.
- The `bRunFeedback` loss check in `Running` assumes feedback is wired. A configuration option would disable it for motors without feedback.
- Behavior of the timer outputs when the block is not called every scan can vary by platform, so call the block unconditionally.

**Output** (illustrative trace for a normal start, run, and stop; one row per event, times approximate):

| Event | eState after scan | bRunCmd | bAlarm |
| --- | --- | --- | --- |
| Power-up | Stopped | FALSE | FALSE |
| Start pressed, permissives OK | Starting | TRUE | FALSE |
| Run feedback arrives (1.2 s later) | Running | TRUE | FALSE |
| Stop pressed | Stopping | FALSE | FALSE |
| Feedback drops | Stopped | FALSE | FALSE |

### Verifying a Diagram: Completeness, Determinism, Reachability

A diagram is reviewed against a few formal properties before coding.

#### Determinism

If state $s$ has outgoing guards $g_1, g_2, \dots, g_m$, then for the machine to be unambiguous, no two guards may be true together unless a priority is declared:

$$g_i \wedge g_j \equiv \text{FALSE} \quad \text{for all } i \neq j$$

When overlap is unavoidable (a timeout and a feedback arriving on the same scan), the diagram must state which wins, and the `IF / ELSIF` order must match.

#### Completeness

For every state, some behavior must be defined for every input combination. In scan-based control, "no guard true" is normally interpreted as "stay in the current state", which is acceptable as long as it is intended and a timeout exists for states that wait on physical events:

$$\bigvee_{i=1}^{m} g_i \;\vee\; g_{stay} \equiv \text{TRUE}$$

#### Reachability and Liveness

- **Every state is reachable** from the initial state; an unreachable state is dead code or a missing transition.
- **Every state can be left** through at least one path; a state with no exit (other than a deliberate terminal state) is a deadlock.
- **A safe state is reachable from every state**, typically through a fault or abort transition.

A simple tool is the **transition matrix**, where row = source and column = target, and each cell holds the transition ID (blank means no direct transition):

| From \ To | Stopped | Starting | Running | Stopping | Faulted |
| --- | --- | --- | --- | --- | --- |
| **Stopped** |  | T2 |  |  |  |
| **Starting** |  |  | T3 |  | T4 |
| **Running** |  |  |  | T5 | T6 |
| **Stopping** | T7 |  |  |  | T8 |
| **Faulted** | T9 |  |  |  |  |

Reading the matrix:

- A **column with no entries** (other than the initial state's) is an unreachable state.
- A **row with no entries** is a state with no exit.
- The number of drawn transitions $|T|$ is bounded for a simple diagram (one arrow per ordered state pair) by:

$$|T| \le |S|^2$$

Real PLC diagrams are far sparser; a very dense matrix often signals that a hierarchical structure would simplify the design.

### Testing from the Diagram

The diagram directly yields a test plan:

| Coverage level | Requirement | Count (example machine) |
| --- | --- | --- |
| **State coverage** | Every state is entered at least once | 5 states |
| **Transition coverage** | Every transition fires at least once | 9 transitions |
| **Priority coverage** | Each pair of overlapping guards is tested with both true | One test per overlap |
| **Illegal-state test** | Force an invalid state value (in simulation) and confirm the safe response | 1 test |
| **Restart test** | Cycle power in each state and verify the defined restart behavior | 5 tests |

A minimal transition-coverage test sequence for the motor example might be: `T1, T2, T3, T5, T7` (normal cycle), then `T2, T4, T9` (start timeout and reset), then `T2, T3, T6, T9` (feedback lost while running), then `T2, T3, T5, T8, T9` (stop timeout). Together these exercise all nine transitions.

### Tools for Creating Diagrams

| Tool / format | Strength | Note |
| --- | --- | --- |
| Text-based diagram languages (Mermaid, PlantUML) | Diagrams live in version control as text and render on demand | Rendering support varies by documentation platform |
| General drawing tools (for example diagrams in office or web drawing apps) | Flexible layout | Binary or XML files diff poorly |
| PLC IDE SFC editor | Diagram is the executable program | Notation limited to SFC conventions |
| Model-based design tools | Code generation from the model | Generated code and tooling vary by vendor [Inference] |

Keeping a diagram in plain text next to the source code reduces drift between documentation and implementation.

### Documenting Diagrams

A complete state diagram package includes:

1. **The diagram** with every transition numbered.
2. **The transition table** (ID, source, target, guard, priority, action).
3. **A state description table** (purpose, outputs, timers, supervision) for each state.
4. **A signal list** defining every guard and output signal used.
5. **Restart and fault policy** (what happens after power loss, on fault, on abort).
6. **A version and change log**, so the diagram and code can be matched.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Unlabeled or vaguely labeled arrows | Implementers guess the condition | Label every arrow with event, guard, and action |
| Missing fault and abort paths | Machine stuck or unsafe on abnormal events | Add transitions to a defined safe state from every state |
| States named after actions or outputs | Confusion between state and command | Name states for conditions (`Heating`), not commands |
| Overlapping guards with no priority | Behavior depends on undocumented code order | Declare priority in the table and match the code order |
| No timeout on a waiting state | Machine hangs silently | Add a timeout transition for every wait on a physical event |
| Diagram too large | Unreadable, hidden inconsistencies | Use composite states or separate machines |
| Diagram and code out of sync | Review passes but code differs | Number transitions, reference IDs in code, update both together |
| Treating flags as states | State explosion | Keep flags as variables when they only modify behavior |
| Level used where an edge is intended | Repeated triggers after re-entry | Use edge detection for momentary commands |
| Omitted initial state or reset behavior | Undefined state after power-up | Mark the initial state and define the restart policy |
| Safety functions drawn as ordinary transitions | Safety depends on standard program integrity | Implement safety-rated functions in the safety system and only monitor their status in the diagram |

### Exercises

1. Draw a state transition diagram for a gate that opens on a request, stays open for a configurable time, and closes, with a fault if the open or closed limit switch is not reached within a travel time. Number the transitions and produce the transition table.
2. Build the transition matrix for your gate diagram and use it to confirm that every state is reachable and has an exit.
3. Redraw the five-state motor diagram using a composite `Active` state containing `Starting` and `Running`, and show how a single `stop` transition replaces the separate arrows.
4. Identify two guards in a diagram of your choice that can be true on the same scan. Rewrite the diagram labels to show the priority, and write the matching `IF / ELSIF` code.
5. Add a `Hold` state with shallow history to the fill-heat-drain machine, and describe in a sentence what the resume rule should be for the heater.
6. Write a test plan table that covers every transition of the motor example, listing the input conditions to apply and the expected state and outputs after each step.
7. Compute the state count for a machine with four independent three-state subsystems drawn (a) as one combined machine and (b) as four orthogonal regions.

**Key Points**

- A state transition diagram models a machine as a finite set of states, with arrows for transitions labeled `event [guard] / action`, an initial state, and optional final states.
- The same FSM can be drawn in several notations (classical Moore/Mealy, UML/Harel statecharts, IEC 61131-3 SFC); PLC designs usually favor Moore-style, state-derived outputs.
- Draw the diagram before coding, then number transitions and derive a transition table with explicit priorities.
- Verify determinism (no unresolved overlapping guards), completeness (every state handles the relevant events), and reachability (no dead states, no deadlocks, a safe state reachable from everywhere).
- Hierarchy, orthogonal regions, choice, fork/join, and history keep large diagrams manageable and avoid state explosion.
- Map each element to code directly: enumeration for states, `CASE` for transitions, branch order for priority, edge detectors for events, timers for timeouts, a central section for outputs, and an `ELSE` branch for illegal states.
- Include fault, timeout, abort, and restart behavior in the diagram itself; keep safety-rated functions in the safety system.
- Keep the diagram, transition table, and code synchronized through transition IDs, and use the diagram to generate the test plan.

**Conclusion**

State transition diagrams turn sequential machine behavior into a precise, reviewable artifact. Naming each stable condition, labeling every transition with its trigger, guard, and action, and checking the result for determinism, completeness, and reachability catches most logic errors before any code runs. Because each element maps cleanly onto an enumeration, a `CASE` branch, a timer, or an SFC step, the diagram also becomes the specification for implementation and testing. The notation details and available tools differ across platforms and organizations, so adopt a single project convention and keep the diagram under version control with the code.

**Related Topics**

- Finite state machine concepts: Moore and Mealy machines
- State machine implementation with `CASE` statements in structured text
- Sequential Function Chart (SFC) steps, transitions, and action qualifiers
- Ladder logic step sequencers and one-coil-per-state patterns
- Hierarchical and concurrent state machines
- ISA-88 and PackML state models
- State tables and transition matrices
- Fault handling, hold, abort, and restart strategies
- Timers and supervision within states
- Table-driven state machine engines
- Testing and simulation of sequential logic
- HMI integration for state display and step diagnostics
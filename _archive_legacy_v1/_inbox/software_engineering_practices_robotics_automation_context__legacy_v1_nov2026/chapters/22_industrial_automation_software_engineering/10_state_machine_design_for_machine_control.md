## State Machine Design for Machine Control


A finite state machine (FSM) is a model in which a system occupies exactly one of a finite set of states at any time and moves between states in response to events or conditions. In machine control, an FSM makes the sequence of a machine explicit: what the equipment is doing, what it is waiting for, what it must do when something fails, and which outputs are legal in each situation. This reference covers FSM theory, a design workflow, implementation patterns in IEC 61131-3 Structured Text (ST), event and fault handling, hierarchical composition, machine modes (PackML), timing analysis, testing, and a complete worked example. Syntax details (enumeration scoping, struct initialization, interface null checks) vary between CODESYS, TwinCAT 3, Siemens TIA Portal, and Rockwell Studio 5000, so verify against your target runtime.

---

### Fundamentals of Finite State Machines

#### Formal definition

A deterministic FSM is a tuple:

$$M = (S,\ \Sigma,\ \delta,\ s_0,\ \lambda)$$

- $S$ is the finite set of states.
- $\Sigma$ is the set of input events or input conditions.
- $\delta : S \times \Sigma \rightarrow S$ is the transition function.
- $s_0 \in S$ is the initial state.
- $\lambda$ is the output function.

The output function distinguishes two classical models:

| Model | Output Depends On | Formal Form | Machine-Control Implication |
| --- | --- | --- | --- |
| Moore | Current state only | $\lambda : S \rightarrow O$ | Outputs are stable and glitch-free; the preferred default for actuators |
| Mealy | Current state and current input | $\lambda : S \times \Sigma \rightarrow O$ | Reacts one scan earlier, but outputs can change with input noise; suited to one-shot actions such as counters or log entries |

A practical PLC state machine is usually Moore-style for actuator outputs, with Mealy-style actions only at transitions (increment a counter, latch a fault code).

#### Key terms

- **State**: a condition of the machine that persists over time and during which a defined set of outputs and behaviors applies (for example `CLAMPING`).
- **Event / condition**: a trigger such as a sensor edge, a command, or a timer expiry.
- **Transition**: a change from a source state to a target state.
- **Guard**: a Boolean condition that must be TRUE for a transition to fire.
- **Action**: behavior executed on entry to a state, while in a state, on exit, or during a transition.
- **Run-to-completion**: each evaluation step fully processes the current inputs (at most one transition) before the next step begins. A PLC scan gives this semantics naturally.

#### Properties every control FSM should satisfy

| Property | Meaning | How to Achieve It |
| --- | --- | --- |
| Determinism | For a given state and inputs, exactly one transition fires | Prioritize guards in an explicit order (`IF`/`ELSIF` chain) |
| Completeness | Behavior is defined for every (state, input) combination | Default branch: ignore explicitly or go to a fault state |
| Reachability | Every state can be reached from the initial state | Review the diagram or table; test each transition |
| Recoverability | A path exists from every state to a safe, known state | Global fault and abort transitions; a defined recovery sequence |
| Liveness | The machine cannot wait forever on a condition that may never occur | A timeout on every state that waits for a physical event |
| Single active state | Exactly one state is active | Use an enumeration variable rather than independent flags |

The completeness requirement implies a table of $|S| \times |\Sigma|$ (state, event) pairs, each with a defined result, even if the result is "no change."

---

### Why State Machines Suit Machine Control

A PLC executes cyclically: it reads inputs, runs logic, and writes outputs, repeating every scan. Logic cannot block and wait, so a sequence ("extend the clamp, wait for confirmation, then lower the stamp") must be expressed as persistent state that is re-evaluated every scan. The state variable is that memory.

Benefits over ad-hoc latching logic (chains of set/reset coils and flags):

- **Explicit sequence**: the current step is a single readable value that can be shown on an HMI and logged.
- **Bounded behavior**: illegal combinations (two steps active at once) cannot exist when one enumeration encodes the state.
- **Local reasoning**: each state defines its own outputs and exits, so reviewers can check one state at a time.
- **Testability**: a state machine can be driven through every transition by scripting inputs.
- **Diagnosability**: "stuck in `CLAMPING` for 2 s" points directly to the failing condition.

State machines are not ideal for purely combinational logic (interlocks, scaling) or for continuous control (PID), which stay as functions or function blocks that the state machine commands.

---

### Design Workflow

1. **Identify the physical actuators and sensors.** List each output, each feedback, and the physical positions or conditions they represent.
2. **Define the process steps** as stable conditions of the machine, not momentary events. A state should last long enough to have a meaningful output set and a measurable completion condition.
3. **List events and guards.** Each transition has a source state, a trigger, and a guard.
4. **Assign outputs to states** (Moore style) in a state-to-output table.
5. **Define abnormal paths.** For every state, ask: what if the expected feedback never arrives, arrives early, or disappears? What if the permissive is lost? What if the operator commands stop?
6. **Choose timeouts** for each waiting state. A rule of thumb, which is process-dependent, is $T_{timeout} = \alpha \cdot T_{nominal,max}$ with a margin factor $\alpha$ of roughly 1.5 to 3. [Inference: choose the factor from commissioning measurements, not from a fixed rule.]
7. **Define the fault policy**: which outputs go where, what the latch and reset rules are, and how the machine recovers.
8. **Document** with a diagram and a transition table, then implement and test every transition.

**Example** (state-to-output and transition table fragment for a clamp step):

| From | Event / Guard | To | Action on Transition |
| --- | --- | --- | --- |
| `IDLE` | Start request AND part present AND at home | `CLAMPING` | None |
| `CLAMPING` | Clamped feedback | `STAMPING` | None |
| `CLAMPING` | Time in state ≥ timeout | `FAULTED` | Latch fault code 1 |
| `FAULTED` | Reset AND permissive OK | `RECOVERING` | Clear fault code |

---

### Modeling Notations

| Notation | Form | Strengths | Limits |
| --- | --- | --- | --- |
| State transition diagram | Nodes and arrows | Intuitive; good for review | Becomes cluttered beyond roughly 10 to 12 states |
| State transition table | Matrix or list of (from, event, to) | Complete; machine-checkable | Less intuitive; large for many events |
| Statechart (Harel) / UML state machine | Hierarchical, with concurrency, entry/exit actions | Controls state explosion | Needs translation for PLC platforms |
| SFC (IEC 61131-3) / GRAFCET (IEC 60848) | Steps, transitions, actions, parallel branches | Native PLC sequencing; shows active steps online | Parallel and abort handling can be awkward; diffing is harder |
| PackML state model | Standardized machine states and commands | Common vocabulary across machines | Targets packaging-style machines; may need adaptation |

---

### Per-Scan Structure of a State Machine

A robust implementation divides each evaluation into ordered phases so that transitions, entry detection, timers, and outputs never race each other.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="100%" role="img" aria-label="Per-scan evaluation phases of a PLC state machine">
<title>State Machine Evaluation per Scan (svg_diagram)</title>
<rect x="0" y="0" width="780" height="250" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">State Machine Evaluation per Scan (svg_diagram)</text>
<rect x="20" y="60" width="140" height="90" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="90" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">1. Sample</text>
<text x="90" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Read inputs</text>
<text x="90" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Edge detection</text>
<text x="90" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Latch commands</text>
<rect x="172" y="60" width="140" height="90" rx="6" fill="#e0e7ff" stroke="#4338ca" stroke-width="1.5" />
<text x="242" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">2. Transitions</text>
<text x="242" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Global guards first</text>
<text x="242" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">CASE on state</text>
<text x="242" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">At most one change</text>
<rect x="324" y="60" width="140" height="90" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="394" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">3. Entry and Timers</text>
<text x="394" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Detect state change</text>
<text x="394" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Reset state timer</text>
<text x="394" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Log history</text>
<rect x="476" y="60" width="140" height="90" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="546" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">4. Outputs</text>
<text x="546" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Derive from new state</text>
<text x="546" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Output interlocks</text>
<text x="546" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Single writer</text>
<rect x="628" y="60" width="140" height="90" rx="6" fill="#fde2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="698" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">5. Publish</text>
<text x="698" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">State enum to HMI</text>
<text x="698" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Fault code</text>
<text x="698" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Counters</text>
<line x1="160" y1="105" x2="170" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrFsm)" />
<line x1="312" y1="105" x2="322" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrFsm)" />
<line x1="464" y1="105" x2="474" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrFsm)" />
<line x1="616" y1="105" x2="626" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#arrFsm)" />
<path d="M698,150 L698,205 L90,205 L90,152" fill="none" stroke="#444444" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrFsm)" />
<text x="394" y="226" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Next scan: state, timers, and latched data persist in the function block instance</text>
</svg>

**Ordering rationale:**

- Transitions are evaluated before outputs, so outputs always reflect the state the machine is in at the end of the scan. The state change and the output change occur in the same scan.
- Timers are called unconditionally every scan, because a timer that is not called does not progress on most runtimes.
- Outputs are written in one place only, so no two branches can conflict.

---

### Implementation Techniques

| Technique | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| `CASE` on an enumeration (ST) | State variable plus `CASE` block for transitions and a separate output block | Readable, diff-friendly, one active state by construction, easy to test | Large machines need hierarchy to stay manageable |
| Transition table | Data-driven table of (from, event, to) interpreted by a generic engine | Compact, reviewable, machine-checkable | Guards with complex logic need an event-generation layer |
| SFC / GRAFCET | Graphical steps and transitions | Shows the active step online; natural for linear sequences | Abort/reset logic can sprawl; text diffs are poor |
| Ladder step bits | One rung per step with set/reset logic | Familiar to electricians | Multiple or zero active steps are possible; difficult to verify |
| Object-oriented state pattern | One function block per state implementing a common interface | Open for extension; each state encapsulated | Requires IEC 61131-3 3rd edition OOP; more instances |
| Model-generated code | Code produced from a statechart or UML tool (for example via PLCopen XML import) | Model and code stay consistent | Tool chain dependency; generated code can be hard to hand-tune |

Where Ladder step bits are used, add an integrity check that exactly one step bit is active. Otherwise a missed reset can leave two steps running or none.

#### State encoding

- Use a **named enumeration** (for example `E_StampState`), not raw integers. This avoids magic numbers and makes HMI mapping and logging explicit.
- Assign **stable numeric values** to enumeration members, because the numbers are exposed to HMI, historian, and log files, and renumbering silently changes their meaning.
- Keep a **single owner** of the state variable. Only the machine's own transition block writes it.

#### The three-block `CASE` pattern

1. **Transition block**: decides the next state. Writes only the state variable and Mealy-style latches (fault code, counters).
2. **Entry/timer block**: detects state changes and manages the time-in-state timer.
3. **Output block**: derives outputs from the state. Writes each output exactly once.

---

### Entry, Exit, and Do Actions and State Timers

PLC `CASE` blocks run every scan, so "do" behavior happens naturally. Entry and exit actions need explicit detection.

**Entry detection**: compare the current state with the state at the end of the previous scan.

```iecst
bEntry     := (eState <> eStatePrev);   // TRUE only on the first scan in a new state
eStatePrev := eState;
```

**Time in state**: a TON timer whose input is FALSE during the entry scan restarts the elapsed time from zero.

```iecst
tonState(IN := NOT bEntry, PT := T#1H);  // ET saturates at PT, so PT must exceed every timeout used
tInState := tonState.ET;
```

Transitions then compare `tInState` against a configured timeout. Because the transition block runs before the timer update, transition logic reads the elapsed time from the previous scan, which is a deterministic one-scan lag.

**Exit actions** are typically implemented by performing the cleanup on the transition itself (Mealy-style) or on the entry of the next state. A single exit action placed on every outgoing transition is error-prone, so prefer entry actions of the target state when possible.

---

### Event and Command Handling

#### Edge versus level commands

| Command Type | Example | Handling |
| --- | --- | --- |
| One-shot event | Operator "Reset" or "Start" button | Detect the rising edge (`R_TRIG`); accept only in states where it is meaningful |
| Level request | "Run" request from a parent module | Evaluated while in a state that consumes it; withdrawn by the requester |

Edge-detected events can be missed if the state that consumes them is not active during the scan in which the edge occurs. A level request avoids this because it remains TRUE until consumed. When a one-shot must be held, latch it and clear it explicitly when consumed or when its validity ends.

#### Command priority and global transitions

Some conditions override the current state regardless of where the sequence is:

- permissive loss (energy not OK)
- abort or stop commands
- critical fault

Evaluate these global transitions before the state-specific `CASE`, so they have priority and cannot be shadowed by a state branch.

```iecst
IF (NOT bEnergyOk) AND (eState <> SS_IDLE) AND (eState <> SS_FAULTED) THEN
    wFaultCode := 16#0010;
    eState     := SS_FAULTED;
ELSE
    CASE eState OF
        // state-specific transitions
    END_CASE
END_IF
```

#### Guard ordering inside a state

Inside a state, order guards from most critical to least: invariants and faults first, then progress, then timeout. A fault that coincides with the completion condition is then handled as a fault.

#### Handshakes between state machines

When two machines exchange requests, use a four-phase handshake so neither side can miss a signal:

1. Requester sets `Request`.
2. Responder sets `Acknowledge` once it has accepted the request.
3. Requester clears `Request`.
4. Responder clears `Acknowledge` and becomes ready again.

Each side's state machine has a state for each wait (for example `WAIT_ACK`, `WAIT_ACK_CLEAR`), with a timeout on each to avoid a permanent deadlock.

---

### Fault Handling and Recovery

#### Fault policy decisions

| Question | Common Options |
| --- | --- |
| What do outputs do in the fault state? | De-energize (spring-return actuators), hold last position, or drive to a safe position. The choice is process-specific. |
| Is the fault latched? | Normally yes: it persists until an explicit reset, so transient faults are not lost. |
| What clears a fault? | Operator reset after the cause is removed, and an enabling permissive. |
| What happens after reset? | A recovery state that returns equipment to a known position, then idle. Never an automatic resumption of production. |
| Is retry allowed? | Optionally, with a bounded retry counter before escalation. |

#### Recovery state

A reset should not jump directly into the middle of the sequence. A dedicated `RECOVERING` state verifies or drives the equipment to its home position and exits only when home feedback confirms it. This prevents unintended motion immediately after reset and gives a defined re-entry point.

#### Bounded retry

```iecst
// Inside a state that waits for a feedback signal
IF bFeedback THEN
    uiRetries := 0;
    eState    := SS_NEXT;
ELSIF tInState >= stCfg.tStepTimeout THEN
    IF uiRetries < stCfg.uiMaxRetries THEN
        uiRetries := uiRetries + 1;
        eState    := SS_RETRY;      // re-attempt action, then return to the waiting state
    ELSE
        wFaultCode := 16#0001;
        eState     := SS_FAULTED;
    END_IF
END_IF
```

Retries should be limited to actions that are physically safe to repeat, and each retry is counted and reported, since masked repeated failures hide equipment degradation.

#### First-out and fault codes

Latch the first fault code only. In a cascade, later faults are consequences. A shared fault-code catalog (code, severity, text, recommended action) lets a central alarm manager present root cause first.

---

### Hierarchical and Concurrent State Machines

#### State explosion

Modeling independent subsystems in one flat machine multiplies state counts. For $n$ independent (orthogonal) subsystems with $s_i$ states each:

$$|S_{flat}| = \prod_{i=1}^{n} s_i \qquad \text{versus} \qquad |S_{modular}| = \sum_{i=1}^{n} s_i$$

For four independent cylinders of four states each, the flat model has $4^4 = 256$ states while four separate machines have $4 \times 4 = 16$. Hierarchy and concurrency avoid this explosion.

#### Hierarchical structure

- A **superstate** groups substates that share common transitions (for example, every substate of `EXECUTE` leaves on `Abort`).
- A **child machine** runs only while its parent is in the relevant state.
- **Abort and fault propagation** goes both ways: a parent state change forces children to a safe state, and a child fault is reported upward so the parent can react.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Execute : start and permissive ok
    Execute --> Stopping : stop request
    Stopping --> Stopped : all stations idle
    Execute --> Aborted : any station fault or permissive lost
    Stopping --> Aborted : any station fault or permissive lost
    Aborted --> Stopped : reset and faults cleared
    state Execute {
        [*] --> A_Idle
        A_Idle --> A_Cycle : part present
        A_Cycle --> A_Idle : cycle done
        --
        [*] --> B_Idle
        B_Idle --> B_Cycle : part present
        B_Cycle --> B_Idle : cycle done
    }
```

**Implementation in a PLC**: each child is a function block instance called every scan by the parent. The parent controls it through its inputs (a run request level, a permissive, a reset) and reads its state and fault status. The parent never writes the child's internal state variable.

---

### Machine Modes and the PackML State Model

A **mode** selects how the machine operates (for example producing, maintenance, manual) and determines which states, commands, and interlock conditions apply. A **state** is where the machine is within the current mode. Treat them as orthogonal: a mode-by-state matrix defines which commands are accepted in each combination.

PackML (ISA-TR88.00.02) defines a standardized state model, command set, and mode set for machines, originally for packaging. Its 17 states are Stopped, Resetting, Idle, Starting, Execute, Completing, Complete, Holding, Held, Unholding, Suspending, Suspended, Unsuspending, Stopping, Aborting, Aborted, and Clearing. The model separates:

- **Acting states** (ending in *-ing*, such as Starting or Stopping), which perform work and exit when a "state complete" condition occurs.
- **Waiting states** (Idle, Held, Complete, Stopped, Aborted, Suspended), which hold until a command arrives.

Typical commands are Reset, Start, Stop, Hold, Unhold, Suspend, Unsuspend, Abort, Clear, and a state-complete event. The principal benefits are a common vocabulary across machines and consistent HMI/SCADA integration. Machines with no need for the full model commonly adopt a subset, retaining the Stopped/Execute/Aborted semantics.

---

### Table-Driven State Machines

In a table-driven design, transitions are data. A small generic engine scans a bounded table, which keeps the engine deterministic (a `FOR` loop with a constant bound).

```iecst
TYPE E_St : (S_IDLE := 0, S_RUN := 1, S_HOLD := 2, S_FAULT := 3) UINT;
END_TYPE

TYPE E_Ev : (EV_NONE := 0, EV_START := 1, EV_HOLD := 2, EV_RESUME := 3, EV_FAULT := 4, EV_RESET := 5) UINT;
END_TYPE

TYPE ST_Trans :
STRUCT
    eFrom  : E_St;
    eEvent : E_Ev;
    eTo    : E_St;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_TableFsm
VAR_INPUT
    eEvent : E_Ev;                         // one event per scan, already priority-resolved
END_VAR
VAR_OUTPUT
    eState : E_St := S_IDLE;
END_VAR
VAR
    aTable : ARRAY[1..6] OF ST_Trans;
    bInit  : BOOL;
    i      : INT;
END_VAR

IF NOT bInit THEN
    aTable[1].eFrom := S_IDLE;  aTable[1].eEvent := EV_START;  aTable[1].eTo := S_RUN;
    aTable[2].eFrom := S_RUN;   aTable[2].eEvent := EV_HOLD;   aTable[2].eTo := S_HOLD;
    aTable[3].eFrom := S_HOLD;  aTable[3].eEvent := EV_RESUME; aTable[3].eTo := S_RUN;
    aTable[4].eFrom := S_RUN;   aTable[4].eEvent := EV_FAULT;  aTable[4].eTo := S_FAULT;
    aTable[5].eFrom := S_HOLD;  aTable[5].eEvent := EV_FAULT;  aTable[5].eTo := S_FAULT;
    aTable[6].eFrom := S_FAULT; aTable[6].eEvent := EV_RESET;  aTable[6].eTo := S_IDLE;
    bInit := TRUE;
END_IF

IF eEvent <> EV_NONE THEN
    FOR i := 1 TO 6 DO
        IF (aTable[i].eFrom = eState) AND (aTable[i].eEvent = eEvent) THEN
            eState := aTable[i].eTo;
            EXIT;                           // first match wins: determinism by table order
        END_IF
    END_FOR
END_IF
```

Events not matched by any row are ignored, which is the explicit "ignore" completeness policy. Some runtimes support array-of-struct initializers, which would remove the init block, but the syntax is vendor-specific. The design requires an upstream layer that turns raw inputs into one prioritized event per scan.

---

### Object-Oriented State Pattern

On runtimes supporting IEC 61131-3 3rd edition features (for example CODESYS and TwinCAT 3), each state can be a function block implementing a common interface. A context block holds the current state and performs transitions.

```iecst
INTERFACE I_State
    METHOD OnEntry
    END_METHOD
    METHOD Run : I_State      // returns the state to execute next; itself to stay
    END_METHOD
    METHOD OnExit
    END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_StateContext
VAR
    ipCurrent : I_State;
    ipNext    : I_State;
END_VAR

IF ipCurrent <> 0 THEN
    ipNext := ipCurrent.Run();
    IF (ipNext <> 0) AND (ipNext <> ipCurrent) THEN
        ipCurrent.OnExit();
        ipCurrent := ipNext;
        ipCurrent.OnEntry();
    END_IF
END_IF
```

Constraints for PLC use:

- State function blocks are instantiated statically at declaration time, with no dynamic allocation, to preserve determinism.
- Calling a method through an unassigned interface reference is a runtime error on most platforms, so null-check before calling. The null-check syntax is vendor-specific.
- Methods and interface declaration layouts are stored differently in different IDEs.

---

### Worked Example: Clamp-and-Stamp Station

A pneumatic station clamps a part with a clamp cylinder, lowers a stamp cylinder, holds for a dwell time, retracts the stamp, then releases the part. Both cylinders are single-acting with spring return: valve energized means extend, de-energized means retract. Each cylinder has end-position sensors.

#### State diagram

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Clamping : start request and part present and at home
    Clamping --> Stamping : clamped feedback
    Stamping --> Dwell : stamp down feedback
    Dwell --> Retracting : dwell time elapsed
    Retracting --> Releasing : stamp up feedback
    Releasing --> Idle : released feedback
    Clamping --> Faulted : timeout
    Stamping --> Faulted : timeout or clamp lost
    Dwell --> Faulted : clamp lost
    Retracting --> Faulted : timeout
    Releasing --> Faulted : timeout
    Faulted --> Recovering : reset and permissive ok
    Recovering --> Idle : home reached
    Recovering --> Faulted : timeout
```

A global transition (not drawn, to keep the diagram readable) sends every state except `Idle` and `Faulted` to `Faulted` with a permissive-loss code when the safety layer's permissive drops.

#### State-to-output table

| State | Clamp Valve | Stamp Valve | Waiting For |
| --- | --- | --- | --- |
| `IDLE` | OFF | OFF | Start request, part present, at home |
| `CLAMPING` | ON | OFF | Clamped feedback |
| `STAMPING` | ON | ON (requires clamped feedback) | Stamp-down feedback |
| `DWELL` | ON | ON (requires clamped feedback) | Dwell time |
| `RETRACTING` | ON | OFF | Stamp-up feedback |
| `RELEASING` | OFF | OFF | Released feedback |
| `FAULTED` | OFF | OFF | Reset |
| `RECOVERING` | OFF | OFF | Home position reached |

De-energizing both valves in `FAULTED` is valid here because the cylinders spring-return. Equipment with different safe positions needs a different fault output policy.

#### Types

```iecst
TYPE E_StampState :
(
    SS_IDLE       := 0,
    SS_CLAMPING   := 1,
    SS_STAMPING   := 2,
    SS_DWELL      := 3,
    SS_RETRACTING := 4,
    SS_RELEASING  := 5,
    SS_FAULTED    := 6,
    SS_RECOVERING := 7
) UINT;
END_TYPE

TYPE ST_StampCfg :
STRUCT
    tStepTimeout : TIME := T#2S;     // max time any waiting state may take
    tDwell       : TIME := T#500MS;  // stamp hold time
END_STRUCT
END_TYPE

TYPE ST_StateLogEntry :
STRUCT
    eState    : E_StampState;        // state that was left
    tDuration : TIME;                // time spent in that state
END_STRUCT
END_TYPE
```

#### Function block

```iecst
FUNCTION_BLOCK FB_StampStation
VAR_INPUT
    bStart       : BOOL;   // level-sensitive cycle request, consumed in IDLE
    bReset       : BOOL;   // fault reset request (rising edge accepted)
    bEnergyOk    : BOOL;   // permissive from the safety layer (read-only status)
    bPartPresent : BOOL;
    bClampedFb   : BOOL;
    bReleasedFb  : BOOL;
    bStampDownFb : BOOL;
    bStampUpFb   : BOOL;
END_VAR
VAR_OUTPUT
    bClampValve  : BOOL;
    bStampValve  : BOOL;
    eState       : E_StampState := SS_IDLE;
    wFaultCode   : WORD;
    udiCycles    : UDINT;
END_VAR
VAR_IN_OUT
    stCfg        : ST_StampCfg;
END_VAR
VAR
    rtReset      : R_TRIG;
    tonState     : TON;
    tInState     : TIME;
    eStatePrev   : E_StampState := SS_IDLE;
    bEntry       : BOOL;
    bAtHome      : BOOL;
    aHistory     : ARRAY[0..15] OF ST_StateLogEntry;
    uiHead       : UINT;
END_VAR

// ---- 1. Sample: edge detection and derived conditions ----
rtReset(CLK := bReset);
bAtHome := bReleasedFb AND bStampUpFb;

// ---- 2. Transitions (global guard first, then per-state) ----
IF (NOT bEnergyOk) AND (eState <> SS_IDLE) AND (eState <> SS_FAULTED) THEN
    wFaultCode := 16#0010;                         // permissive lost
    eState     := SS_FAULTED;
ELSE
    CASE eState OF
        SS_IDLE:
            IF bStart AND bEnergyOk AND bPartPresent AND bAtHome THEN
                eState := SS_CLAMPING;
            END_IF

        SS_CLAMPING:
            IF bClampedFb THEN
                eState := SS_STAMPING;
            ELSIF tInState >= stCfg.tStepTimeout THEN
                wFaultCode := 16#0001;             // clamp did not close
                eState     := SS_FAULTED;
            END_IF

        SS_STAMPING:
            IF NOT bClampedFb THEN
                wFaultCode := 16#0006;             // clamp lost during stamping
                eState     := SS_FAULTED;
            ELSIF bStampDownFb THEN
                eState := SS_DWELL;
            ELSIF tInState >= stCfg.tStepTimeout THEN
                wFaultCode := 16#0002;             // stamp did not reach down position
                eState     := SS_FAULTED;
            END_IF

        SS_DWELL:
            IF NOT bClampedFb THEN
                wFaultCode := 16#0006;
                eState     := SS_FAULTED;
            ELSIF tInState >= stCfg.tDwell THEN
                eState := SS_RETRACTING;
            END_IF

        SS_RETRACTING:
            IF bStampUpFb THEN
                eState := SS_RELEASING;
            ELSIF tInState >= stCfg.tStepTimeout THEN
                wFaultCode := 16#0003;             // stamp did not retract
                eState     := SS_FAULTED;
            END_IF

        SS_RELEASING:
            IF bReleasedFb THEN
                udiCycles := udiCycles + 1;        // Mealy-style action on transition
                eState    := SS_IDLE;
            ELSIF tInState >= stCfg.tStepTimeout THEN
                wFaultCode := 16#0004;             // clamp did not open
                eState     := SS_FAULTED;
            END_IF

        SS_FAULTED:
            IF rtReset.Q AND bEnergyOk THEN
                wFaultCode := 16#0000;
                eState     := SS_RECOVERING;
            END_IF

        SS_RECOVERING:
            IF bAtHome THEN
                eState := SS_IDLE;
            ELSIF tInState >= stCfg.tStepTimeout THEN
                wFaultCode := 16#0005;             // home not reached
                eState     := SS_FAULTED;
            END_IF
    END_CASE
END_IF

// ---- 3. Entry detection, history log, state timer (called every scan) ----
bEntry := (eState <> eStatePrev);
IF bEntry THEN
    aHistory[uiHead].eState    := eStatePrev;      // state just left
    aHistory[uiHead].tDuration := tInState;        // time spent there
    uiHead := (uiHead + 1) MOD 16;
END_IF
eStatePrev := eState;
tonState(IN := NOT bEntry, PT := T#1H);            // ET saturates at PT
tInState := tonState.ET;

// ---- 4. Outputs derived from the (new) state ----
bClampValve := (eState = SS_CLAMPING) OR (eState = SS_STAMPING)
            OR (eState = SS_DWELL)    OR (eState = SS_RETRACTING);

// Output interlock as defense in depth: never extend the stamp without a clamped part
bStampValve := ((eState = SS_STAMPING) OR (eState = SS_DWELL)) AND bClampedFb;
```

**Design notes:**

- The cycle request `bStart` is a level. A rising-edge start would be silently lost if the part sensor was not yet TRUE at the instant of the edge, and the requester would have to re-issue the request. Level-sensitive requests must be withdrawn by their owner when no further cycles are wanted.
- A cycle in progress completes even if `bStart` is withdrawn, because only `IDLE` reads it. This gives a graceful stop for free.
- Fault checks precede progress checks in each state, so a clamp loss that coincides with stamp-down feedback is treated as a fault.
- Reset leads to `RECOVERING`, not directly to production, and a pending start request cannot launch a cycle until the station is verified at home.
- The `aHistory` ring buffer records the last 16 states left and the time spent in each, which helps diagnose slow or stuck steps.
- This block is standard-control logic. Guarding, emergency stop, and protective functions belong to a certified safety function (for example under ISO 13849-1 or IEC 61508), which provides `bEnergyOk` as a read-only permissive.

**Example** (nominal cycle, with the default configuration and a task cycle of 10 ms):

| Time (approx.) | Input Change | State After | Clamp Valve | Stamp Valve |
| --- | --- | --- | --- | --- |
| 0 ms | `bStart` TRUE, part present, at home | `CLAMPING` | ON | OFF |
| 300 ms | `bClampedFb` TRUE | `STAMPING` | ON | ON |
| 700 ms | `bStampDownFb` TRUE | `DWELL` | ON | ON |
| 1200 ms | Dwell time elapsed | `RETRACTING` | ON | OFF |
| 1500 ms | `bStampUpFb` TRUE | `RELEASING` | ON to OFF | OFF |
| 1800 ms | `bReleasedFb` TRUE | `IDLE` | OFF | OFF |

**Output**: the clamp valve de-energizes when the state changes from `RETRACTING` to `RELEASING`. The cycle counter increments on the `RELEASING` to `IDLE` transition. If `bClampedFb` never arrives within `tStepTimeout`, the state becomes `FAULTED`, `wFaultCode` is `16#0001`, and both valves are OFF. Actual timings depend on the pneumatics and the task cycle.

---

### Composing State Machines: Machine-Level Supervisor

A supervisor machine controls multiple station machines using a small state model. It issues level requests, reads child states, and propagates faults upward.

```iecst
TYPE E_MachineState : (MS_STOPPED := 0, MS_EXECUTE := 1, MS_STOPPING := 2, MS_ABORTED := 3) UINT;
END_TYPE

FUNCTION_BLOCK FB_StampMachine
VAR_INPUT
    bStartCmd : BOOL;
    bStopCmd  : BOOL;
    bResetCmd : BOOL;
    bEnergyOk : BOOL;
END_VAR
VAR_OUTPUT
    eState    : E_MachineState := MS_STOPPED;
END_VAR
VAR_IN_OUT
    stCfg     : ST_StampCfg;
END_VAR
VAR
    rtStart    : R_TRIG;
    rtReset    : R_TRIG;
    fbStationA : FB_StampStation;
    fbStationB : FB_StampStation;
    bAnyFault  : BOOL;
    bAllIdle   : BOOL;
    bClearing  : BOOL;
END_VAR

rtStart(CLK := bStartCmd);
rtReset(CLK := bResetCmd);
bAnyFault := (fbStationA.eState = SS_FAULTED) OR (fbStationB.eState = SS_FAULTED);
bAllIdle  := (fbStationA.eState = SS_IDLE)    AND (fbStationB.eState = SS_IDLE);

CASE eState OF
    MS_STOPPED:
        IF rtStart.Q AND bEnergyOk AND NOT bAnyFault THEN
            eState := MS_EXECUTE;
        END_IF

    MS_EXECUTE:
        IF bAnyFault OR NOT bEnergyOk THEN
            eState := MS_ABORTED;
        ELSIF bStopCmd THEN
            eState := MS_STOPPING;                 // withdraw requests; in-flight cycles finish
        END_IF

    MS_STOPPING:
        IF bAnyFault OR NOT bEnergyOk THEN
            eState := MS_ABORTED;
        ELSIF bAllIdle THEN
            eState := MS_STOPPED;
        END_IF

    MS_ABORTED:
        IF rtReset.Q THEN
            bClearing := TRUE;                     // remember the reset until children clear
        END_IF
        IF bClearing AND bEnergyOk AND NOT bAnyFault THEN
            bClearing := FALSE;
            eState    := MS_STOPPED;
        END_IF
END_CASE

// Children are called every scan; the parent controls them only through inputs
fbStationA(bStart := (eState = MS_EXECUTE), bReset := bResetCmd,
           bEnergyOk := bEnergyOk, stCfg := stCfg
           /* part and feedback inputs wired here per the station contract */);
fbStationB(bStart := (eState = MS_EXECUTE), bReset := bResetCmd,
           bEnergyOk := bEnergyOk, stCfg := stCfg
           /* part and feedback inputs wired here per the station contract */);
```

Because the parent reads children before calling them, it sees child status from the previous scan (one-scan latency). This ordering should be the same across a library so that behavior is predictable. The parent never writes a child's state variable. It controls children only through their inputs, which keeps each machine the sole owner of its state.

---

### Timing and Determinism Analysis

**Reaction time.** An input change that occurs just after the input scan is not seen until the next scan, and the resulting output change is written at the end of that scan. The worst-case latency from input change to output change is approximately:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

**Chain latency.** Each transition fires at most once per scan because the `CASE` evaluates one branch. A sequence of $k$ consecutive states therefore needs at least $k\,T_{scan}$ even if every condition is already TRUE. A sequence cycle time is bounded below by:

$$T_{cycle} \ge \sum_{i=1}^{k} T_{act,i} + k\,T_{scan}$$

where $T_{act,i}$ is the physical action time of step $i$. The scan-time cost is negligible for slow processes but matters in high-speed machines, where the state machine may be moved to a faster task.

**Design implications:**

- Run a state machine entirely within one task. Do not call the same instance from two tasks.
- If two tasks exchange multi-word state data, use a handshake or sequence counter to avoid reading a partially written structure. Mechanisms vary by platform.
- Avoid loops that wait for physical events. Waiting is a state with a timeout.
- Keep dwell and timeout resolution consistent with the scan time: a timeout shorter than a few scan cycles cannot be resolved reliably.

---

### Initialization, Power Cycles, and Retention

| Situation | Recommended Behavior |
| --- | --- |
| Cold start / first download | Initial state is the safe idle state with outputs OFF |
| Warm start / power restore | State variables are usually non-retentive; derive the state from sensor positions, or go through a recovery state |
| Stop-to-run transition of the CPU | Define whether state is preserved; test it explicitly |
| Online change | Behavior of instance data during online changes is platform-specific; verify before using it on a running machine |

A common practice is to retain only counters and product-tracking data, and to re-derive the machine state from feedback signals after a restart. Restoring a mid-sequence state from retained memory can be unsafe if the physical equipment moved while the controller was off. Retention behavior is platform-specific, so test it.

---

### Diagnostics and HMI Exposure

- Publish the **state enumeration** and the **fault code** in a status structure. Map enumeration values to HMI text through a lookup, not through hard-coded numbers in the screen.
- Publish **time in state** so operators and maintenance staff can see that a step is slower than normal.
- Keep a **state history ring buffer** (as in the worked example) and, where available, forward transitions to an event log with timestamps.
- Maintain **cycle counters** and **per-step duration statistics** (minimum, maximum, average) to support predictive maintenance. Rising step duration often precedes a timeout fault.
- Provide an HMI-visible **reason for waiting**: for example, in `IDLE`, show which start condition is missing (no part, not at home, permissive not OK). This cuts troubleshooting time.

---

### Verification and Testing

#### Coverage metrics

Define state coverage and transition coverage:

$$C_S = \frac{|S_{visited}|}{|S|} \qquad C_T = \frac{|T_{exercised}|}{|T|}$$

A minimum acceptance target is $C_S = 1$ and $C_T = 1$, covering every state and every transition, including every timeout and fault path. Higher assurance adds tests for every (state, event) pair in the completeness table, so that "ignored" events are verified to be ignored.

#### Unit test pattern

Because the station block has no direct hardware access, it can be driven with simulated inputs. The test below checks that a missing clamp feedback produces a clamp timeout fault. It is framework-agnostic; test frameworks such as TcUnit (TwinCAT) or the CODESYS Test Manager provide assertion helpers and reporting.

```iecst
PROGRAM PRG_Test_ClampTimeout
VAR
    fbDut     : FB_StampStation;
    stCfg     : ST_StampCfg;
    bStartIn  : BOOL;
    iStep     : INT;
    tonWait   : TON;
    bPass     : BOOL;
    bFinished : BOOL;
END_VAR

// Device under test is called unconditionally every scan; clamp feedback is never asserted
fbDut(bStart := bStartIn, bReset := FALSE, bEnergyOk := TRUE,
      bPartPresent := TRUE, bClampedFb := FALSE, bReleasedFb := TRUE,
      bStampDownFb := FALSE, bStampUpFb := TRUE, stCfg := stCfg);

tonWait(IN := (iStep = 2), PT := T#300MS);

CASE iStep OF
    0:  // arrange
        stCfg.tStepTimeout := T#200MS;
        stCfg.tDwell       := T#50MS;
        bStartIn := TRUE;
        iStep := 1;

    1:  // act: the station must begin clamping
        IF fbDut.eState = SS_CLAMPING THEN
            iStep := 2;
        END_IF

    2:  // assert after the timeout has had time to expire
        IF tonWait.Q THEN
            bPass := (fbDut.eState = SS_FAULTED)
                 AND (fbDut.wFaultCode = 16#0001)
                 AND (NOT fbDut.bClampValve);
            bFinished := TRUE;
            iStep := 3;
        END_IF

    3:  ; // hold the result
END_CASE
```

#### Test categories

| Category | Examples |
| --- | --- |
| Nominal | Full cycle completes; counters increment |
| Timeouts | Each waiting state, with its feedback withheld |
| Invariant violations | Clamp feedback lost during stamping; feedback present while expected absent |
| Global transitions | Permissive lost in every active state |
| Reset and recovery | Reset blocked while permissive is absent; recovery timeout; start request pending during reset |
| Illegal inputs | Start while not at home; reset in a non-faulted state |
| Boundary timing | Feedback arriving in the same scan as a timeout expiry |

#### Beyond unit tests

- **Simulation and virtual commissioning**: couple the state machine to a plant model (real PLC, soft-PLC, or emulator) to test sequences and faults without hardware.
- **Model checking** (for example with tools that translate the transition table into a formal model): verify properties such as "from every state, `FAULTED` or `IDLE` is reachable" and "the stamp valve is never ON while the clamp feedback is FALSE." [Inference: tooling support for IEC 61131-3 varies, so many teams verify the transition table rather than the compiled program.]
- **Property checks at runtime**: assert invariants (for example, exactly one step active in a bit-per-step sequencer) and fault if violated.
- **Review**: diff the transition table against the specification, because most state-machine defects are missing transitions rather than wrong ones.

---

### Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| Boolean flag per step with independent set/reset | Multiple or zero active steps; hidden race conditions | One enumeration state variable |
| Integer state with magic numbers | Opaque code; HMI mapping breaks on renumbering | Named enumeration with stable values |
| Outputs written inside transition branches | Multiple writers; stale outputs after a transition | Derive outputs in one block from the state |
| Waiting state without a timeout | Permanent stall with no diagnostic | Timeout and fault path on every waiting state |
| Fault reset jumps back into the sequence | Unexpected machine motion after reset | Recovery state; require a new start request |
| Edge-only commands consumed in one state | Missed event if the edge occurs in another state | Latched or level requests with explicit clearing |
| Timers called inside `CASE` branches only | Timers do not reset or progress as intended | Call timers every scan, outside the `CASE` |
| Parent writes the child's state variable | Broken encapsulation; unpredictable behavior | Control children through inputs only |
| Blocking `WHILE`/`FOR` loops waiting on inputs | Scan overrun and watchdog fault | States with timeouts |
| One monolithic machine for the entire line | State explosion; untestable | Hierarchy: a supervisor plus per-equipment machines |
| Safety function implemented as a state in standard logic | Not certifiable; fails with a program fault | Certified safety logic, with a read-only permissive into standard logic |
| Multiple transitions chained in one scan unintentionally | Skipped states and missed entry actions | `CASE` with one branch per scan; no fall-through |

---

### Design Review Checklist

- Is each state a stable, named condition with a defined output set?
- Is there exactly one writer of the state variable and of each output?
- Does every waiting state have a timeout and a defined fault exit?
- Are fault checks ordered before progress checks?
- Is there a global transition for permissive loss and for abort or stop?
- Is the fault latched, with a first-out code, and cleared only by an explicit reset?
- Does reset lead to a recovery state rather than directly into production?
- Is behavior defined for every (state, event) pair, including "ignore"?
- Are commands edge-detected or level-sensitive on purpose, and are missed events impossible?
- Are timers called unconditionally every scan?
- Are the state enumeration, fault code, and time in state exposed for diagnostics?
- Is initialization behavior defined for cold start, warm start, and download, and tested?
- Has every transition been exercised in simulation or on the machine?
- Is safety logic separate from this state machine?

---

### Platform Notes

| Concern | Siemens TIA Portal | Rockwell Studio 5000 | Beckhoff TwinCAT 3 | CODESYS |
| --- | --- | --- | --- | --- |
| Text state machine | SCL with `CASE` | Structured Text with `CASE` | Structured Text with `CASE` | Structured Text with `CASE` |
| Graphical sequencing | S7-GRAPH (availability depends on CPU and version) | SFC routines | SFC | SFC |
| ISA-88 phase / state model support | Library or custom implementation | Phase Manager (verify availability for your controller and version) | PackML libraries or custom | PackML libraries or custom |
| Object-oriented state pattern | Limited in classic projects [verify for your version] | Not available in the standard Logix model | Supported | Supported |
| Reusable machine block | FB with instance DB | Add-On Instruction | Function block | Function block |

All platforms allow the enumeration-plus-`CASE` pattern described here, which is the most portable approach. Behavior details such as retention, online change, and SFC action qualifiers differ, so verify them for your target.

---

**Key Points**

- A control state machine uses one named enumeration as the single source of truth for the sequence, with explicit transitions, guards, and outputs derived from the state.
- Separate the per-scan phases: sample inputs, evaluate transitions, update entry detection and timers, derive outputs, and publish status. Call timers unconditionally every scan.
- Prefer Moore-style outputs for actuators, with Mealy-style actions limited to counters and fault latching on transitions.
- Give every waiting state a timeout and a fault path, and order guards so that faults take priority over progress.
- Evaluate global transitions (permissive loss, abort, stop) before state-specific logic.
- Latch faults, record the first-out code, and route reset through a recovery state so the machine never restarts into motion unexpectedly.
- Use hierarchy and concurrency (a supervisor plus per-equipment machines, or PackML-style models) to avoid state explosion, and control children only through inputs.
- Choose edge or level commands deliberately, and use handshakes between machines.
- Test state and transition coverage, including all timeouts and fault paths, and expose state, time in state, and fault codes for diagnostics.
- Keep safety functions in a certified safety layer, and treat its output as a read-only permissive. Retention, online change, and tooling behavior vary by platform and firmware, so verify them against your platform's documentation.

**Conclusion**

State machine design turns a cyclic, non-blocking PLC runtime into a predictable sequencing engine. Explicit states, deterministic transitions, timeouts, a disciplined fault and recovery policy, and hierarchical composition make machine behavior reviewable, diagnosable, and testable. Applied consistently across a library of equipment blocks and a supervisory machine, these practices scale from a single cylinder station to full production lines, and they enable simulation-based validation before a machine is ever powered on.

**Related Topics**

- PackML State Model, Modes, and Tag Structures
- GRAFCET (IEC 60848) and Sequential Function Chart Programming
- Statecharts and Hierarchical State Machine Modeling
- ISA-88 Batch Control: Phases, Operations, and Procedures
- Fault Handling, Alarm Management (ISA-18.2 / IEC 62682), and First-Out Detection
- Unit Testing and Simulation for PLC Code (TcUnit, CODESYS Test Manager)
- Formal Verification and Model Checking of Control Logic
- Virtual Commissioning and Digital Twins
- Functional Safety Programming (IEC 61508, ISO 13849-1)
- Inter-Machine Handshake and Coordination Protocols
- Real-Time Task Scheduling and Scan-Time Analysis
- Object-Oriented Programming in IEC 61131-3
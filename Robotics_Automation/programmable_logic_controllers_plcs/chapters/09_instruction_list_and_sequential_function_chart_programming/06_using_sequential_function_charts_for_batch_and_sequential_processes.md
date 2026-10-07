## Using Sequential Function Charts for Batch and Sequential Processes


Sequential Function Chart (SFC) is the IEC 61131-3 graphical language that organizes a control program into **steps** (states that are active or inactive), **transitions** (Boolean conditions that move activity between steps), and **actions** (operations performed by active steps, each written in LD, FBD, ST, or IL). Because SFC makes process order explicit, it is a natural fit for **sequential processes** (machines that repeat a fixed cycle of operations) and **batch processes** (recipe-driven production of finite quantities of material). This topic covers how to model these processes in SFC, how to structure phases and operating modes, how to handle recipes, faults, and holds, and how the ISA-88 batch model relates to SFC.

**Important note:** The rules below follow the IEC 61131-3 model and the ISA-88 (IEC 61512) batch concepts. Vendor implementations differ in step flags, qualifier support, reset mechanisms, and evaluation order, so behavior may vary by vendor, runtime, and firmware.

### Why SFC Suits Sequential and Batch Control

| Characteristic of the process | How SFC addresses it |
| --- | --- |
| Ordered operations with defined completion criteria | Step-transition alternation makes order and completion conditions explicit |
| Time-dependent phases (soak, hold, dwell) | `Step.T` implicit timer and time-based qualifiers |
| Alternative paths (quality result, recipe options) | Selection (alternative) branches |
| Concurrent operations (heat while agitating) | Parallel (simultaneous) branches with synchronization |
| Need for diagnostics ("where is the process stuck?") | Active step identifies the exact state and the awaited transition |
| Recipe variation without code change | Parameterized actions and transition setpoints |

**Key Points**

- SFC organizes *sequence*; the logic inside steps and transitions is written in other languages.
- The active step and the transition it awaits form a built-in diagnostic: the process is waiting on exactly that condition.
- SFC is most valuable when the process is state-driven rather than continuously regulated.

### Modeling a Sequential Process

#### Process Decomposition

1. List the distinct **states** of the equipment (idle, filling, heating, holding, draining).
2. For each state, define the **outputs** that apply while it is active.
3. For each move between states, define the **transition condition**, preferably based on sensor feedback rather than assumed durations.
4. Identify **alternatives** (decisions) and **concurrency** (operations that overlap).
5. Define the **initial step**, the **return path**, and **fault handling**.

#### General Step Pattern

Each step should represent one stable condition of the equipment:

$$\text{Step} = (\text{entry condition},\ \text{actions while active},\ \text{exit condition})$$

The transition firing rule is:

$$fire(T) = \Bigl(\bigwedge_{s \in pred(T)} s.X\Bigr) \wedge cond(T)$$



```
===MERMAID_DIAGRAM===
flowchart TD
    S0[[S0 Idle]] --> T1{T1: Start AND Ready}
    T1 --> S1[S1 Fill]
    S1 --> T2{T2: Level_High OR S1.T >= Fill_Timeout}
    T2 --> S2[S2 Heat]
    S2 --> T3{T3: Temp_OK}
    T3 --> S3[S3 Hold]
    S3 --> T4{T4: S3.T >= Hold_Time}
    T4 --> S4[S4 Drain]
    S4 --> T5{T5: Level_Low}
    T5 --> S0
```

### Timeouts and Supervision

A transition that waits for a field signal can wait forever if the device fails. A standard pattern is to add a **timeout branch** to every waiting step, routing to a fault step:

$$cond(T_{normal}) = Level\_High$$



$$cond(T_{fault}) = \overline{Level\_High} \wedge (S1.T \ge T_{timeout})$$



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[S1 Fill] --> TN{Level_High}
    S1 --> TF{NOT Level_High AND S1.T >= T#60s}
    TN --> S2[S2 Heat]
    TF --> SF[SF Fault: Fill timeout]
    SF --> TR{Operator_Reset}
    TR --> S0[[S0 Idle]]
```

**Key Points**

- Supervision timers are compared against `Step.T`, which restarts each time the step activates [Unverified: flag naming varies by vendor].
- Selection conditions must be mutually exclusive, so the fault branch includes the negation of the normal condition.
- Fault steps should place outputs in a safe state and wait for an explicit reset.

### Action Qualifiers in Batch Sequences

Batch sequences often need outputs that persist across steps (a pump that runs through several phases) as well as outputs tied to a single step.

| Qualifier | Typical batch use |
| --- | --- |
| `N` | Valve open only while the step is active |
| `S` / `R` | Start an agitator in one step, stop it several steps later |
| `L` | Limit a dosing pulse to a fixed duration |
| `D` | Start an action after a settling delay |
| `P` | One-shot event such as incrementing a batch counter on entry |
| `P0` | One-shot on step exit, such as logging a phase completion |

Example step definitions:



```
STEP S1_Charge:
    Inlet_Valve(N);            (* Open only during this step *)
    Agitator(S);               (* Start agitator; remains on *)
    Batch_Count_Inc(P);        (* One pulse on entry *)
END_STEP

STEP S6_Discharge:
    Outlet_Valve(N);
    Agitator(R);               (* Stop agitator *)
END_STEP
```

A stored action (`S`) without a matching reset (`R`) leaves the output energized after the sequence moves on, so every `S` needs a defined reset path, including fault and abort paths.

### Worked Example 1: Simple Batch Reactor Cycle

Process: charge a reactor with product A, heat to temperature, hold for a fixed time, cool, and discharge.

| Step | Actions | Transition to next |
| --- | --- | --- |
| `S0_Idle` (initial) | All outputs off | `Start_Cmd AND Reactor_Empty` |
| `S1_ChargeA` | `N` Valve_A, `S` Agitator | `Weight >= Target_A` |
| `S2_Heat` | `N` Heater | `Temp >= Temp_SP` |
| `S3_Hold` | `N` Heater_Control | `S3_Hold.T >= Hold_Time` |
| `S4_Cool` | `N` Cooling_Valve | `Temp <= Cool_Temp` |
| `S5_Discharge` | `N` Outlet_Valve, `R` Agitator | `Reactor_Empty` (returns to `S0_Idle`) |

Textual SFC representation:



```
INITIAL_STEP S0_Idle:
END_STEP

STEP S1_ChargeA:
    Valve_A(N);
    Agitator(S);
END_STEP

STEP S2_Heat:
    Heater(N);
END_STEP

STEP S3_Hold:
    Heater_Control(N);
END_STEP

STEP S4_Cool:
    Cooling_Valve(N);
END_STEP

STEP S5_Discharge:
    Outlet_Valve(N);
    Agitator(R);
END_STEP

TRANSITION FROM S0_Idle TO S1_ChargeA := Start_Cmd AND Reactor_Empty; END_TRANSITION
TRANSITION FROM S1_ChargeA TO S2_Heat := Weight >= Target_A; END_TRANSITION
TRANSITION FROM S2_Heat TO S3_Hold := Temp >= Temp_SP; END_TRANSITION
TRANSITION FROM S3_Hold TO S4_Cool := S3_Hold.T >= Hold_Time; END_TRANSITION
TRANSITION FROM S4_Cool TO S5_Discharge := Temp <= Cool_Temp; END_TRANSITION
TRANSITION FROM S5_Discharge TO S0_Idle := Reactor_Empty; END_TRANSITION
```

**Output**

| Event | Active step | Key outputs |
| --- | --- | --- |
| Idle | `S0_Idle` | None |
| Start accepted | `S1_ChargeA` | Valve_A on, Agitator latched on |
| Target weight reached | `S2_Heat` | Heater on, Agitator on |
| Temperature reached | `S3_Hold` | Heater controlled, hold timer running |
| Hold time elapsed | `S4_Cool` | Cooling on, Agitator on |
| Cool temperature reached | `S5_Discharge` | Outlet on, Agitator off |
| Reactor empty | `S0_Idle` | None |

### Worked Example 2: Recipe-Driven Parameters

Rather than duplicating the chart for each product, use **recipe parameters** as variables referenced by transitions and actions.



```
TYPE Recipe_T :
STRUCT
    Target_A    : REAL;    (* kg *)
    Temp_SP     : REAL;    (* degC *)
    Hold_Time   : TIME;
    Cool_Temp   : REAL;    (* degC *)
END_STRUCT
END_TYPE

VAR
    Recipes      : ARRAY[1..20] OF Recipe_T;
    Active       : Recipe_T;
    Recipe_Sel   : INT;
END_VAR
```

Load the active recipe only while the sequence is idle, so parameters do not change mid-batch:



```
IF S0_Idle.X AND Load_Recipe_Cmd THEN
    Active := Recipes[Recipe_Sel];
END_IF;
```

Transitions then reference `Active.Target_A`, `Active.Temp_SP`, and so on. A common design rule is to copy the recipe into a working structure at batch start, which protects an in-progress batch from edits to the master recipe.

### Parallel Operations in Batch Processing

Batch equipment frequently performs several operations at once, such as heating while agitating, or filling two tanks simultaneously. A **parallel branch** activates several steps with one transition and synchronizes them with a convergence transition:

$$fire(T_{sync}) = \bigwedge_{i=1}^{n} L_i.X \wedge cond(T_{sync})$$



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[S1 Prepare] --> T1{T1: Start}
    T1 --> P1[P1 Heat to setpoint]
    T1 --> P2[P2 Charge additive]
    P1 --> W1[W1 Heat done - wait]
    P2 --> W2[W2 Additive done - wait]
    W1 --> T2{T2: sync}
    W2 --> T2
    T2 --> S2[S2 React]
```

Each branch ends in a wait step so that early finishers rest until all branches arrive. Parallel branches should avoid writing the same output; otherwise, conflicting writes are implementation-dependent.

### Operating Modes, Hold, and Abort

Real batch and sequential systems must handle interruption. A common approach is a state model with defined operator commands.

| State | Meaning |
| --- | --- |
| Idle | Waiting for start |
| Running | Executing the sequence |
| Holding / Held | Sequence paused in a safe condition |
| Restarting | Resuming from a hold |
| Stopping / Stopped | Controlled termination |
| Aborting / Aborted | Immediate safe shutdown |
| Complete | Sequence finished normally |

This resembles the ISA-88 procedural state model [Unverified: exact state names and transitions differ between ISA-88 editions and vendor libraries].

#### Implementing Hold in SFC

Two common approaches:

1. **Freeze on hold**: gate every transition with `NOT Hold_Cmd`, so no step advances while held. Actions continue or are safe-stated by a separate hold action.
2. **Explicit hold step**: a selection branch to a hold step, and a return path to the interrupted step.

For approach 1:

$$cond'(T_i) = cond(T_i) \wedge \overline{Hold\_Cmd}$$

For abort, use a mechanism that forces the SFC to a defined step regardless of the active step. Many vendors provide an SFC reset flag or override for this [Unverified: mechanism and name vary by vendor]. Where none exists, an abort step reachable from every step (drawn as a jump from a global abort condition) is the fallback, at the cost of many drawn links.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Idle] --> B[Running]
    B --> C[Holding]
    C --> D[Held]
    D --> E[Restarting]
    E --> B
    B --> F[Complete]
    B --> G[Stopping]
    G --> H[Stopped]
    B --> I[Aborting]
    C --> I
    D --> I
    I --> J[Aborted]
    F --> A
    H --> A
    J --> A
```

### ISA-88 and SFC

ISA-88 (IEC 61512) separates batch control into a **procedural model** (what to do) and a **physical model** (equipment).

| ISA-88 level | Description | SFC mapping |
| --- | --- | --- |
| Procedure | Overall production strategy | Supervisory sequence or batch manager |
| Unit procedure | Ordered set of operations on one unit | Top-level SFC per unit |
| Operation | Independent processing activity (react, clean) | Macro-step or sub-SFC |
| Phase | Smallest procedural element that accomplishes a process task | Individual SFC or state-machine block with standard interface |
| Equipment module / control module | Physical equipment and basic control | FBs for valves, motors, PID loops |

A **phase** is often implemented as a reusable function block with standard commands (Start, Hold, Restart, Stop, Abort) and status outputs (Running, Held, Complete, Failed). Higher-level SFCs sequence phases by issuing commands and waiting on status.

**Key Points**

- Keep phases self-contained, with a standard command and status interface.
- Sequence phases in a higher-level SFC; keep equipment logic in control modules.
- SFC can implement recipe procedure logic, but full ISA-88 compliance requires more than SFC alone, including recipe management and batch reporting [Unverified: depends on the batch system used].

### Structuring Large Sequences

| Technique | Purpose |
| --- | --- |
| Hierarchy (sequence calls sub-sequence) | Reduce diagram size; separate unit-level and phase-level logic |
| Standard phase blocks | Reuse the same logic across units |
| Common fault and hold handling | Consistent behavior across sequences |
| Naming conventions | Step names describing the process state, for example `S20_Heat_To_SP` |
| Step numbering with gaps | Room to insert steps later |

In IEC 61131-3 SFC, action blocks can call other SFC-based POUs, and some vendors allow one SFC to control another through step flags or explicit commands [Unverified: capability varies].

### Implementation Alternatives

| Approach | Best suited for | Considerations |
| --- | --- | --- |
| Native SFC editor | Clear visual sequences, commissioning support | Vendor-specific extensions reduce portability |
| Structured Text `CASE` state machine | Simple single-active-step sequences | Parallel branches need extra state variables |
| Step-flag Ladder or ST | Parallel branches, legacy platforms | More code; discipline needed for consistent updates |
| Vendor batch sequencer | Recipe-heavy batch plants | Behavior differs from pure IEC SFC |

A Structured Text `CASE` example for a single-thread sequence:



```
CASE State OF
    0: (* Idle *)
        IF Start_Cmd AND Reactor_Empty THEN
            State := 10;
        END_IF;
    10: (* Charge A *)
        Valve_A := TRUE;
        Agitator := TRUE;
        IF Weight >= Active.Target_A THEN
            Valve_A := FALSE;
            State := 20;
        END_IF;
    20: (* Heat *)
        Heater := TRUE;
        IF Temp >= Active.Temp_SP THEN
            Heater := FALSE;
            State := 30;
        END_IF;
    30: (* Hold *)
        Hold_Timer(IN := TRUE, PT := Active.Hold_Time);
        IF Hold_Timer.Q THEN
            Hold_Timer(IN := FALSE);
            State := 40;
        END_IF;
    40: (* Discharge *)
        Outlet_Valve := TRUE;
        Agitator := FALSE;
        IF Reactor_Empty THEN
            Outlet_Valve := FALSE;
            State := 0;
        END_IF;
END_CASE;
```

This form assigns outputs within each state and clears them on exit, so fault handling must ensure outputs return to a safe state when the state variable is forced to a fault value.

### Testing and Commissioning

- Simulate the sequence by forcing transition conditions in order, checking that each step activates the expected outputs.
- Test every alternative branch, including the timeout and fault branches.
- Test hold, restart, and abort from *every* step, verifying safe output states.
- Verify behavior after power loss: decide whether the sequence restarts at the initial step, resumes, or requires operator intervention [Unverified: retentive behavior of step states depends on the vendor and configuration].
- Use the online display of active steps and elapsed step times to identify which transition is blocking.
- Record actual step durations during commissioning to set realistic supervision timeouts.

### Design Guidelines

- Base transitions on sensor feedback wherever possible; use time only when it is a real process requirement (soak time, settling delay).
- Add a timeout and fault branch to every step that waits on field equipment.
- Ensure every stored action has a reset on the normal, fault, hold, and abort paths.
- Make selection conditions mutually exclusive and include a default path.
- Give parallel branches wait steps and synchronize them with a single convergence transition.
- Load and lock recipe parameters at batch start.
- Keep transition conditions free of side effects.
- Define safe output states for every step and for power-up.
- Use hierarchical structure and standard phase interfaces for large plants.

### Common Pitfalls

- **Stored actions never reset**: outputs remain energized after the process moves on or after a fault.
- **Time-only transitions**: sequences advance on assumed durations even when the equipment has not finished.
- **Missing timeouts**: the sequence stalls indefinitely on a failed sensor with no alarm.
- **Overlapping selections**: multiple branch conditions TRUE at once give implementation-dependent results.
- **Unsynchronized parallel branches**: activity accumulates or branches run out of step.
- **Recipe edits mid-batch**: parameters change while transitions still reference them.
- **No abort path**: an emergency condition cannot force the sequence to a safe state.
- **Undefined restart behavior**: unpredictable resumption after power cycle.
- **Assuming portability**: qualifier behavior, reset mechanisms, and branch evaluation differ across CODESYS, Rockwell, Beckhoff, and Siemens tools [Unverified: version dependent].

**Conclusion**

SFC provides an explicit, diagnosable structure for sequential machines and batch processes: steps represent equipment states, transitions encode completion criteria, and qualified actions drive outputs. Effective designs rely on feedback-based transitions with supervision timeouts, mutually exclusive selections, synchronized parallel branches, recipe parameters loaded at batch start, and well-defined hold, stop, and abort behavior. Layering SFC over standard phase blocks aligns the implementation with ISA-88 concepts while keeping equipment logic reusable and testable.

### Related Topics

- SFC steps, transitions, and actions
- Parallel and alternative branching in SFC
- Action qualifiers and step time flags
- GRAFCET notation and origins
- ISA-88 (IEC 61512) batch control models
- Recipe management and parameter handling in PLCs
- Hold, abort, and fault handling strategies
- Structured Text state machines for sequential control
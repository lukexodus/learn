## Sequential Function Chart Programming


### Overview

Sequential Function Chart (SFC) is a graphical language defined in IEC 61131-3 for structuring the **sequential behavior** of a control program. It is derived from Grafcet (IEC 60848), itself rooted in Petri-net theory. An SFC does not describe how individual outputs are computed. It describes **in which order** actions occur and **under which conditions** the process advances. The detailed logic inside each step or transition is written in another IEC 61131-3 language: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), or, in older tools, Instruction List (IL).

In Cyber-Physical Systems (CPS) and Industry 4.0, SFC is the standard way to model batch processes, machine cycles, start-up and shut-down procedures, and any process that moves through discrete phases. Its main benefit is a direct, reviewable mapping from a process description (a flow diagram or a Grafcet specification) to executable code.

SFC runs inside the PLC **scan cycle**: inputs are copied to an input image, the SFC evaluates transitions and executes active-step actions, and results are copied to the output image. The SFC evaluation order, therefore, is part of the program's observable timing behavior.

**Key Points**

- An SFC consists of **steps**, **transitions**, **directed links**, and **actions**.
- Exactly one **initial step** is active at start-up. Other steps are active only after a transition fires.
- A **transition** fires when its preceding step(s) are active **and** its condition is TRUE.
- **Divergences and convergences** model alternative paths (selection) and concurrent paths (simultaneous).
- Actions are attached to steps through **action qualifiers** that control when and for how long they execute.
- IEC 61131-3 standardizes the core semantics, while editors, the handling of action execution order, and some qualifier details vary by vendor.

---

### SFC Fundamentals

#### Graphical Elements

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>SFC Elements: Steps, Transitions, and Actions (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">SFC Elements: Steps, Transitions, and Actions (svg_diagram)</text>
<rect x="150" y="50" width="70" height="46" fill="#fff" stroke="#34495e" stroke-width="2" />
<rect x="156" y="56" width="58" height="34" fill="#fff" stroke="#34495e" stroke-width="2" />
<text x="185" y="78" text-anchor="middle" font-weight="bold">S0</text>
<text x="300" y="78" text-anchor="start" font-size="11" fill="#555">Initial step (double border)</text>
<line x1="185" y1="96" x2="185" y2="130" stroke="#000" stroke-width="2" />
<line x1="170" y1="130" x2="200" y2="130" stroke="#c0392b" stroke-width="4" />
<text x="215" y="134" fill="#c0392b" font-size="11">T0: Start_PB AND Ready</text>
<line x1="185" y1="130" x2="185" y2="170" stroke="#000" stroke-width="2" />
<rect x="150" y="170" width="70" height="40" fill="#fff" stroke="#34495e" stroke-width="2" />
<text x="185" y="195" text-anchor="middle" font-weight="bold">S1</text>
<text x="300" y="195" text-anchor="start" font-size="11" fill="#555">Regular step</text>
<line x1="220" y1="190" x2="260" y2="190" stroke="#000" stroke-width="2" />
<rect x="260" y="170" width="60" height="40" fill="#f9e79f" stroke="#7d6608" stroke-width="2" />
<text x="275" y="194" text-anchor="middle" font-size="11">N</text>
<rect x="320" y="170" width="150" height="40" fill="#f9e79f" stroke="#7d6608" stroke-width="2" />
<text x="395" y="194" text-anchor="middle" font-size="11">Fill_Valve</text>
<text x="490" y="194" fill="#555" font-size="11">Action block: qualifier + action name</text>
<line x1="185" y1="210" x2="185" y2="250" stroke="#000" stroke-width="2" />
<line x1="170" y1="250" x2="200" y2="250" stroke="#c0392b" stroke-width="4" />
<text x="215" y="254" fill="#c0392b" font-size="11">T1: Level_Hi</text>
<line x1="185" y1="250" x2="185" y2="290" stroke="#000" stroke-width="2" />
<rect x="150" y="290" width="70" height="40" fill="#fff" stroke="#34495e" stroke-width="2" />
<text x="185" y="315" text-anchor="middle" font-weight="bold">S2</text>
<line x1="185" y1="330" x2="185" y2="370" stroke="#000" stroke-width="2" />
<line x1="170" y1="370" x2="200" y2="370" stroke="#c0392b" stroke-width="4" />
<text x="215" y="374" fill="#c0392b" font-size="11">T2: Done (loop back to S0)</text>
<text x="380" y="405" text-anchor="middle" font-size="11" fill="#555">Steps (boxes), transitions (bars with conditions), links (lines), actions (qualifier + name)</text>
</svg>

| Element | Symbol | Meaning |
| --- | --- | --- |
| **Step** | Rectangle | A state of the sequence. It is **active** or **inactive** |
| **Initial step** | Double-bordered rectangle | The step that is active at start-up or after an SFC reset |
| **Transition** | Short horizontal bar | A condition that, when TRUE with all predecessor steps active, moves activity to the successor steps |
| **Link** | Directed line | Connects steps and transitions. Default direction is top to bottom |
| **Action block** | Box beside a step | Qualifier, action name, and optional indicator variable |
| **Divergence / convergence** | Single or double horizontal line | Splits or joins the flow into alternative or parallel branches |
| **Jump** | Arrow with target step name | Transfers flow to another step without drawing a long link |

#### Step Variables

Each step automatically exposes status variables, commonly named as follows (naming follows the standard, and tools may expose them with slight differences):

| Variable | Type | Meaning |
| --- | --- | --- |
| `StepName.X` | BOOL | TRUE while the step is active |
| `StepName.T` | TIME | Elapsed time since the step became active |

These variables allow conditions such as `S2.T >= T#10s` for timed transitions, without an explicit timer instance.

```iecst
// Transition condition written in Structured Text
S2.T >= T#10s AND Level_OK
```

#### Transition Conditions

A transition condition is a Boolean expression, expressed in one of these forms:

- A **Boolean variable** or expression.
- A **ladder network** or **FBD network** that evaluates to TRUE or FALSE.
- A **named transition** with a body in ST or another language.
- `TRUE` for an unconditional transition (the step is left after one evaluation cycle).

**Key Points**

- Conditions should be **side-effect free**. Never assign outputs inside a transition condition.
- Transitions test **state and sensor conditions**, while steps execute **actions**.

---

### SFC Execution Semantics

The SFC execution rules are the Grafcet evolution rules, adapted by IEC 61131-3.

#### Evolution Rules

1. **Initial situation**: the initial step is active, and all other steps are inactive.
2. **Enabling**: a transition is **enabled** when all immediately preceding steps are active.
3. **Firing**: an enabled transition **fires** when its condition is TRUE.
4. **Evolution**: firing **deactivates** all preceding steps and **activates** all following steps, simultaneously.
5. **Simultaneous firing**: multiple transitions that are simultaneously fireable fire at the same time (in the same evaluation).
6. **Activation priority**: if a step is simultaneously activated and deactivated, it remains active.

```mermaid
flowchart TD
    A[Start of SFC evaluation] --> B[Evaluate all enabled transitions]
    B --> C{Transition enabled AND condition TRUE?}
    C -- Yes --> D[Deactivate predecessor steps, activate successor steps]
    C -- No --> E[Keep current steps active]
    D --> F[Execute actions of active steps per qualifiers]
    E --> F
    F --> G[Return to scan cycle: output scan, housekeeping]
```

#### Interaction with the Scan Cycle

- Most implementations evaluate transitions and fire **at most one level of evolution per scan** per path. A step that becomes active in scan $k$ has its actions executed in scan $k$ or $k+1$, depending on the tool [Unverified for any given toolchain; verify in the vendor documentation].
- A transition that is TRUE in the same scan the successor step activates does **not** cause the successor to be skipped. Each step is active for at least one scan.
- The **minimum step duration** is therefore one scan (or one task period), so any hardware response faster than the scan time cannot be sequenced reliably by SFC alone.

**Key Points**

- Sequencing rate is bounded by the **task period** of the task executing the SFC.
- All "simultaneous" activity is simultaneous at the logical level. Physical outputs change at the output scan.

---

### Branching: Selection and Simultaneous Sequences

#### Selection Divergence and Convergence (Alternative Paths)

A **single** horizontal line splits the flow into alternative branches. Each branch begins with its own transition. Exactly one branch should be taken.



```
        [ S1 ]
|
    --------------        (single line: selection divergence)
|            |
   T_A          T_B
|            |
  [ S2 ]       [ S3 ]
|            |
    --------------        (single line: selection convergence)
|
        [ S4 ]
```

- Transitions out of a divergence should be **mutually exclusive**, since an overlap leads to ambiguous behavior. The standard defines a left-to-right priority in some editions, while vendors differ, so enforce exclusivity explicitly in the conditions.
- Use selection for **mode choices** (manual or automatic), **product variants**, and **error branches**.

#### Simultaneous Divergence and Convergence (Parallel Paths)

A **double** horizontal line starts or joins **concurrent** branches.



```
        [ S1 ]
|
         T_P
|
    ==============        (double line: simultaneous divergence)
|            |
  [ S2 ]       [ S3 ]
|            |
  [ S4 ]       [ S5 ]
|            |
    ==============        (double line: simultaneous convergence)
|
         T_J
|
        [ S6 ]
```

- After the transition `T_P` fires, **S2 and S3 become active together**.
- The convergence transition `T_J` is enabled only when **both** `S4` and `S5` are active. The faster branch waits in its last step.
- Use simultaneous branches for **independent subprocesses** (filling while heating), or parallel machine axes.

```mermaid
flowchart TD
    S1[S1] --> TP{{T_P}}
    TP --> S2[S2: Fill]
    TP --> S3[S3: Heat]
    S2 --> S4[S4: Fill complete]
    S3 --> S5[S5: At temperature]
    S4 --> TJ{{T_J: both branches complete}}
    S5 --> TJ
    TJ --> S6[S6: Mix]
```

#### Jumps and Loops

A **jump** moves the flow to a named step, which creates loops, restarts, or skips.



```
 [ S5 ]
|
  T_END
|
  >> S0        (jump back to the initial step)
```

**Key Points**

- Parallel branches must be **balanced**: every simultaneous divergence needs a matching convergence, and jumping into or out of a parallel branch is **not allowed** in well-formed SFC.
- Avoid unreachable steps and "dead" loops. Verify that every step has a path to a transition.
- Unbalanced or malformed graphs are a leading cause of **stuck sequences** and **multiple-token** confusion.

---

### Actions and Action Qualifiers

#### Action Blocks

An **action** is a named block of code (LD, FBD, ST, or IL), or a Boolean variable, associated with a step through an **action block** containing a **qualifier** and an optional **time** value.

| Qualifier | Name | Behavior |
| --- | --- | --- |
| **N** | Non-stored | Action executes while the step is active |
| **S** | Set (stored) | Action is set when the step activates and **remains active** until reset |
| **R** | Reset | Terminates a stored (S) action |
| **L** | Time limited | Action executes while the step is active, for at most time $T$ |
| **D** | Time delayed | Action starts after time $T$ has elapsed, if the step is still active |
| **P** | Pulse | Action executes once, on step activation |
| **SD** | Stored and time delayed | Action is set after delay $T$, then remains until reset |
| **DS** | Delayed and stored | Action is set after delay $T$ only if the step is still active, then remains until reset |
| **SL** | Stored and time limited | Action is set on step activation and stays active for time $T$ |
| **P1** | Pulse (rising edge) | Executes once when the step activates |
| **P0** | Pulse (falling edge) | Executes once when the step deactivates |

The standard defines an **action control** function that evaluates qualifiers every scan. `P1` and `P0` are the standard's explicit pulse qualifiers, and `P` is commonly treated as equivalent to `P1`.

**Example**



```
Step S2 "FILLING" with actions:
   N    Fill_Valve        (valve open while step active)
   L    Alarm_Horn  T#5s  (horn sounds up to 5 s)
   D    Check_Level T#2s  (level check starts after 2 s in step)
   S    Pump_Latch        (stored, must be reset elsewhere)
   P1   Log_Start         (one-shot on entry)
```

Behavior:

- `Fill_Valve` follows the step status exactly.
- `Alarm_Horn` stops after 5 s, even if the step stays active.
- `Check_Level` begins 2 s after entry and runs while the step stays active.
- `Pump_Latch` stays TRUE after the step exits, until another step applies an `R` action to it.
- `Log_Start` runs for a single scan.

**Key Points**

- Stored actions (`S`, `SD`, `DS`, `SL`) **survive step deactivation**, so they require a deliberate reset. Forgetting the reset is a classic cause of outputs left on.
- Time qualifiers use the elapsed time of the step. Resolution is bounded by the task period.
- Many users prefer `N` actions with **explicit set/reset on every output** for easy traceability, and keep stored actions limited to cases where they are really needed.

#### Action Content

Action bodies are ordinary code:

```iecst
// Action: Fill_Valve (Structured Text body)
Fill_Valve_Out := TRUE;
```

```iecst
// Action: Check_Level (Structured Text body)
IF Level_Pct < 20.0 THEN
    Low_Level_Fault := TRUE;
END_IF;
```

#### Action Execution Order

Within one step, multiple actions execute in a **defined sequence**, and the standard states that when a stored action is reset in the same cycle, the reset takes effect at the end. The relative execution order of **actions from different active steps** is implementation-dependent. Never write code in which two actions assign the same variable with conflicting values, because the last write wins and the order is not portable.

---

### Programming SFC in Practice

#### Textual Representation (Standard SFC Textual Form)

IEC 61131-3 also defines a textual representation of SFC, which some tools use for import and export.

```iecst
PROGRAM Filler
VAR
    Start_PB, Level_Hi, Done : BOOL;
    Fill_Valve               : BOOL;
END_VAR

INITIAL_STEP S0:
END_STEP

STEP S1:
    Fill_A(N);
END_STEP

STEP S2:
END_STEP

TRANSITION FROM S0 TO S1
    := Start_PB;
END_TRANSITION

TRANSITION FROM S1 TO S2
    := Level_Hi;
END_TRANSITION

TRANSITION FROM S2 TO S0
    := Done;
END_TRANSITION

ACTION Fill_A:
    Fill_Valve := TRUE;
END_ACTION

END_PROGRAM
```

Most engineering tools use proprietary graphical editors rather than this textual form, and import/export fidelity varies [Unverified for any given toolchain].

#### Emulating SFC in Structured Text

Where SFC is unavailable, the same logic is commonly emulated with an enumerated state and a `CASE` statement.

```iecst
TYPE E_Step : (S0_IDLE, S1_FILL, S2_DRAIN); END_TYPE

PROGRAM Filler_ST
VAR
    Step       : E_Step := S0_IDLE;
    Start_PB   : BOOL;
    Level_Hi   : BOOL;
    Level_Lo   : BOOL;
    Fill_Valve : BOOL;
    Drain_Valve: BOOL;
END_VAR

// Transitions
CASE Step OF
    S0_IDLE:
        IF Start_PB THEN Step := S1_FILL; END_IF;
    S1_FILL:
        IF Level_Hi THEN Step := S2_DRAIN; END_IF;
    S2_DRAIN:
        IF Level_Lo THEN Step := S0_IDLE; END_IF;
END_CASE;

// Actions (N-qualifier equivalent): outputs follow step status
Fill_Valve  := (Step = S1_FILL);
Drain_Valve := (Step = S2_DRAIN);
END_PROGRAM
```

Separating **transition logic** from **action (output) logic** reproduces the SFC discipline: every output is assigned in exactly one place, and the outputs always reflect the current step.

---

### Worked Example: Batch Reactor Sequence

**Example**

**Requirements**

- Start with a pushbutton while the reactor is ready.
- Fill the tank until the high-level switch trips.
- In parallel, heat to a setpoint and run an agitator for a fixed time.
- When both branches finish, drain until the low-level switch trips.
- On an over-temperature fault, abort to a safe step from any active step.
- Return to idle on reset.

**SFC structure**

```mermaid
flowchart TD
    S0([S0 IDLE initial]) --> T0{{T0: Start_PB AND Ready}}
    T0 --> S1[S1 FILL]
    S1 --> T1{{T1: Level_Hi}}
    T1 --> PAR{{Simultaneous divergence}}
    PAR --> S2[S2 HEAT]
    PAR --> S3[S3 AGITATE]
    S2 --> T2{{T2: Temp_C >= SP}}
    S3 --> T3{{T3: S3.T >= Mix_Time}}
    T2 --> S4[S4 HEAT DONE]
    T3 --> S5[S5 AGITATE DONE]
    S4 --> JOIN{{Simultaneous convergence}}
    S5 --> JOIN
    JOIN --> T4{{T4: TRUE}}
    T4 --> S6[S6 DRAIN]
    S6 --> T5{{T5: Level_Lo}}
    T5 --> S7[S7 DONE]
    S7 --> T6{{T6: Reset}}
    T6 --> S0
```

**Step and action table**

| Step | Action | Qualifier | Description |
| --- | --- | --- | --- |
| S0 IDLE | `All_Off` | N | All outputs de-energized |
| S1 FILL | `Fill_Valve` | N | Open fill valve while filling |
| S2 HEAT | `Heater` | N | Heater on while heating |
| S3 AGITATE | `Agitator` | N | Agitator runs |
| S3 AGITATE | `Mix_Timer_Log` | P1 | Log the start of mixing once |
| S6 DRAIN | `Drain_Valve` | N | Drain valve open |
| S7 DONE | `Batch_Complete_Lamp` | N | Indicator on |

**Transition table**

| Transition | Condition |
| --- | --- |
| T0 | `Start_PB AND Ready` |
| T1 | `Level_Hi` |
| T2 | `Temp_C >= Temp_SP` |
| T3 | `S3.T >= T#30s` |
| T4 | `TRUE` (after convergence) |
| T5 | `Level_Lo` |
| T6 | `Reset` |

**Abort handling.** Over-temperature is handled by an **abort mechanism**, because drawing a transition from every step to an ABORT step clutters the chart. Common approaches:

1. **Global abort via a parallel supervisor**: a separate program or SFC monitors faults and forces the main SFC to a safe state using the tool's SFC control flags (for example, an SFC reset or `SFCReset`-style flag).
2. **Per-step abort transitions**: explicit transitions to an `ABORT` step. This is clear but verbose.

SFC control flags (reset, pause, force step) are **vendor-specific extensions** and not fully standardized, so check the target platform's documentation.

```iecst
// Supervisor logic (Structured Text) executed every scan, independent of the SFC
IF Temp_C > Temp_Max OR NOT Sensor_OK THEN
    Fault_Latched := TRUE;
END_IF;

// Hard-wired safe state for outputs, applied after the SFC actions
IF Fault_Latched THEN
    Fill_Valve  := FALSE;
    Heater      := FALSE;
    Agitator    := FALSE;
    Drain_Valve := FALSE;
END_IF;

IF Reset AND NOT Fault_Latched_Condition THEN
    Fault_Latched := FALSE;
END_IF;
```

**Output / behavior**

1. In S0, all outputs are off. A start command with the reactor ready fires T0.
2. S1 opens the fill valve until `Level_Hi` fires T1.
3. The simultaneous divergence activates S2 (heat) and S3 (agitate) together.
4. If heating finishes first, S4 waits for the agitator to finish after 30 s (and vice versa).
5. When both S4 and S5 are active, the convergence enables T4, which fires immediately to S6.
6. S6 drains until `Level_Lo`, then S7 signals completion and waits for `Reset`.
7. Any over-temperature condition forces all outputs off through the supervisor, regardless of the active step.

**Conclusion**: SFC captures the sequence structure (fill, then parallel heat and agitate, then drain) in a form that process and automation engineers can review together, while the final output-override stage guarantees a defined safe state. The override stage is a **process-protection measure**, not a personnel-safety function.

---

### Design Methodology

#### From Specification to SFC

1. **Define the process phases**, ideally from a P&ID, a flow description, or a Grafcet specification.
2. **List the steps** (states in which the process stays for a period).
3. **Define the transition conditions** from sensors, timers, operator inputs, and interlocks.
4. **Identify parallelism** and decide where simultaneous branches are justified.
5. **Assign actions** and qualifiers to steps, and document each output's single writer.
6. **Design exception paths**: aborts, holds, emergency states, restart, and manual or automatic transitions.
7. **Simulate** the sequence offline, including fault and edge cases.

#### Hierarchy and Modularity

- Large SFC programs are decomposed into **sub-sequences**, either by hierarchical SFCs (an action that itself contains an SFC, supported in some tools) or by separate SFC programs coordinated by state variables.
- Equipment-level sequences (a single valve or motor) belong in function blocks, and phase-level sequences (fill, heat, mix) belong in SFC.
- Standardized models such as **ISA-88 (IEC 61512)** for batch (procedure, unit procedure, operation, phase) and **PackML (ISA-TR88.00.02)** for packaging machines define state models into which SFC maps naturally.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: Start
    Starting --> Execute: Starting complete
    Execute --> Completing: Cycle complete
    Completing --> Complete: Completing done
    Complete --> Resetting: Reset
    Resetting --> Idle: Resetting done
    Execute --> Holding: Hold
    Holding --> Held: Holding done
    Held --> Unholding: Unhold
    Unholding --> Execute: Unholding done
    Execute --> Stopping: Stop
    Stopping --> Stopped: Stopping done
    Stopped --> Resetting: Reset
    Execute --> Aborting: Abort
    Aborting --> Aborted: Aborting done
    Aborted --> Clearing: Clear
    Clearing --> Stopped: Clearing done
```

The diagram shows a simplified subset of a PackML-style state model, where each state would be implemented as an SFC step or sub-sequence. The full model contains additional transitions (for example, abort being available from most states). The details are defined in the PackML specification.

---

### Timing Considerations

For a step with a time-limited or time-delayed qualifier, the actual time resolution is limited by the task period $T_{task}$:

$$\Delta t_{actual} \in [\,T_{set},\; T_{set} + T_{task}\,)$$

That is, a 2 s delay can be observed anywhere between 2 s and 2 s plus one task period, since the elapsed time is evaluated only when the SFC is evaluated.

The **sequence latency** through $n$ consecutive steps whose transition conditions are already TRUE is at least:

$$T_{seq,min} \approx n \cdot T_{task}$$

because each step is active for at least one evaluation. For time-critical sequencing (for example, high-speed packaging), use faster tasks, motion-control function blocks, or hardware-based sequencing, and keep SFC at the supervisory level.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Sequence stuck in a step | Transition condition never becomes TRUE (sensor fault, wrong polarity) | Add timeout transitions and diagnostics, and verify tag polarity |
| Output left on after leaving a step | Stored (`S`) action without a matching `R` | Reset stored actions explicitly, or prefer `N` actions |
| Parallel branches never rejoin | One branch stuck, or unbalanced divergence and convergence | Keep structures well-formed and add branch timeouts |
| Multiple branches taken unintentionally | Selection transitions not mutually exclusive | Make conditions exclusive, or add explicit priority |
| Unexpected restart behavior after power loss | Retained step state resumes an old sequence | Define cold and warm start handling, and reset to the initial step if appropriate |
| Conflicting output values | Same output written in several actions | Assign each output in exactly one action or location |
| Timer-based transition fires early or late | Step time `.T` resolution bounded by task period | Use a suitable task period and allow for $T_{task}$ tolerance |
| Chart too large to read | All logic in one SFC | Decompose into sub-sequences and equipment function blocks |
| Transition with side effects | Outputs assigned in transition code | Keep conditions side-effect free, and move assignments into actions |
| Difficulty forcing or testing steps | No test mode | Add commissioning features: manual step, hold, and step-force flags (vendor-specific) |

**Debugging tools**: online display of active steps (highlighted), step-time monitoring, transition condition evaluation, step forcing (use with extreme caution since it bypasses interlocks and can create hazards), and trace or logging of step history.

---

### Best Practices

- Use **meaningful step names** that describe the *state* (such as `FILLING`) rather than an action verb or a number.
- Keep **transitions as state conditions**, not output assignments, and keep them free of side effects.
- Assign each output in **exactly one place**, and prefer `N` qualifiers with clear start and end conditions.
- Make every stored action **resettable** and document where it is reset.
- Add **timeouts** to waiting steps to detect failed sensors or actuators.
- Include **abort, hold, and restart** logic in the design from the beginning, and define the safe state for each output.
- Keep parallel structures **balanced**, and avoid jumping into or out of parallel branches.
- Define **start-up behavior** explicitly: initial step, retained state, and any required operator confirmation.
- Do not implement **personnel-safety functions** (emergency stop, light curtains, guard interlocks) in standard SFC. Use safety-rated hardware and logic per applicable standards (for example IEC 62061 and ISO 13849).
- Document the chart with the process specification, and keep SFC under **version control**.
- Use SFC for **sequencing** and combine it with ST, FBD, or LD for the logic inside actions and transitions.
- Exchange projects between tools through **PLCopen XML** where supported, noting that graphical layout, qualifiers, and vendor-specific SFC flags may not transfer perfectly [Unverified for any given toolchain].

**Key Points**

- SFC provides **structure** for sequential control, while the other IEC 61131-3 languages provide the **logic** within it.
- Correct design depends on understanding **evolution rules**, **branching semantics**, **action qualifiers**, and **scan or task timing**.
- Vendor implementations differ in action execution order, SFC control flags, hierarchical SFC, graph-validity checking, and import/export behavior, even though IEC 61131-3 and Grafcet provide the common foundation. Behavior may vary by platform and firmware version.

---

**Related Topics**

- Grafcet (IEC 60848) specification language
- Petri nets and formal verification of sequential control
- Ladder Diagram programming
- Function Block Diagram programming
- Structured Text programming
- IEC 61131-3 data types, variables, and Program Organization Units
- State machine design and the PackML state model
- ISA-88 (IEC 61512) batch control and phase-based design
- Task configuration, scheduling, and timing analysis
- PLCopen XML exchange and motion control blocks
- Safety logic and functional safety (IEC 61508, IEC 62061, ISO 13849)
- Simulation, testing, and version control for PLC projects
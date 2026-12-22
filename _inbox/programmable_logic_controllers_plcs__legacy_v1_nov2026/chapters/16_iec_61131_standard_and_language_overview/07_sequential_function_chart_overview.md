## Sequential Function Chart Overview


### Purpose and Scope

**Sequential Function Chart (SFC)** is one of the programming languages defined in IEC 61131-3. It structures a control program as a set of **steps** (machine states) connected by **transitions** (conditions for moving between states), with **actions** (the actual control logic) attached to the steps.

SFC is not a replacement for Ladder Diagram (LD), Function Block Diagram (FBD), or Structured Text (ST). It is an **organizational layer** that decides *which* logic runs and *when*, while the logic itself is written in LD, FBD, ST, or as simple Boolean assignments.

SFC suits processes that are inherently sequential:

- Batch processing (fill, heat, mix, drain)
- Machine cycles (clamp, drill, retract, unclamp)
- Start-up and shutdown procedures
- Material handling and packaging lines
- Any process that can be described as "do A until condition X, then do B"

### Position within IEC 61131-3

IEC 61131-3 defines the following languages and elements:

| Element | Type | Notes |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical | Relay-style logic |
| Function Block Diagram (FBD) | Graphical | Data-flow logic |
| Structured Text (ST) | Textual | Pascal-like high-level language |
| Instruction List (IL) | Textual | Assembly-like; deprecated in the third edition |
| **Sequential Function Chart (SFC)** | Graphical / textual | Structuring and sequencing element |

The standard treats SFC as a set of **common elements** that can be used inside a Program or Function Block body. An SFC network lives inside a POU (Program Organization Unit), and each action or transition condition can be written in any supported language. Support level and exact dialect vary by vendor.

### Origins: Petri Nets and GRAFCET

SFC descends from two earlier formalisms:

- **Petri nets**, a mathematical model of concurrent systems built from places, transitions, and tokens.
- **GRAFCET** (standardized as IEC 60848), a French-originated specification language for sequential control. SFC adopts its step/transition graphical vocabulary but is a programming language with defined execution semantics. GRAFCET is primarily a specification language.

The Petri net analogy is useful: the set of active steps is the "marking" of the chart.

$$M' = \left(M \setminus {}^{\bullet}t\right) \cup t^{\bullet}$$

Here $M$ is the set of currently active steps, ${}^{\bullet}t$ is the set of steps immediately preceding transition $t$, and $t^{\bullet}$ is the set of steps immediately following it. A transition $t$ can fire only when ${}^{\bullet}t \subseteq M$ and its condition evaluates to TRUE.

### Core Building Blocks

#### Steps

A **step** represents a stable state of the controlled process.

- **Initial step**: exactly one per SFC network, drawn with a double-line border. It is active when the network starts or is reset.
- **Regular step**: drawn with a single border. It is inactive until a transition activates it.
- Each step has a unique name.

The standard defines two implicit variables for every step (names follow the step name):

| Variable | Type | Meaning |
| --- | --- | --- |
| `StepName.X` | BOOL | TRUE while the step is active (the step flag) |
| `StepName.T` | TIME | Elapsed time since the step became active |

Some vendors expose these under slightly different names or syntax. For example, CODESYS-based systems use `StepName.x` and `StepName.t`. Check your platform documentation.

#### Transitions

A **transition** is drawn as a short horizontal bar across a directed link. It has a **transition condition**, a Boolean expression that can be:

- A Boolean variable or expression written inline
- A named transition body written in ST, LD, or FBD
- The literals `TRUE` or `FALSE` (an unconditional or permanently blocked transition)
- A timing test using the step's elapsed time, such as `S2_Mix.T >= T#10s`

A transition is **enabled** when all steps immediately preceding it are active. It **fires** when it is enabled and its condition is TRUE.

When a transition fires:

1. All immediately preceding steps are deactivated.
2. All immediately following steps are activated.
3. The elapsed time of the newly activated steps starts from zero.

#### Directed Links

Directed links connect steps to transitions and transitions to steps. By default, flow runs top to bottom. Links that run upward, such as loops, are normally drawn with an arrow. A step is never linked directly to another step, and a transition is never linked directly to another transition. They always alternate.

#### Actions and Action Blocks

An **action** is the control logic executed in association with a step. Actions can be:

- A **Boolean variable** (for example, an output coil), set TRUE while the action is active and FALSE otherwise.
- A **named action body** written in LD, FBD, or ST.
- A set of statements written directly under a step in the textual representation.

An **action block** attached to a step has up to four fields:

| Field | Content |
| --- | --- |
| a | Action qualifier (N, S, R, L, D, P, and so on) |
| b | Action name (a Boolean variable or a named action) |
| c | Optional Boolean indicator variable, set when the action is active |
| d | Duration (for the timed qualifiers L, D, SD, DS, SL) |

One step can have several action blocks, and one action can be associated with several steps.

### Action Qualifiers

The qualifier controls *when* an action runs relative to the step's activation.

| Qualifier | Name | Behavior |
| --- | --- | --- |
| (none) / N | Non-stored | Executes while the step is active |
| R | Overriding Reset | Stops a stored action (S, SD, DS, SL) |
| S | Set (Stored) | Starts when the step activates and continues until reset by R |
| L | Time Limited | Starts at activation and ends after the duration or when the step deactivates, whichever comes first |
| D | Time Delayed | Starts after the delay, if the step is still active, and continues until the step deactivates |
| P | Pulse | Executes once, on step activation |
| SD | Stored and Time Delayed | Starts after the delay and continues until reset, even if the step has deactivated |
| DS | Delayed and Stored | Starts after the delay (if the step is still active) and continues until reset |
| SL | Stored and Time Limited | Starts at activation and continues for the specified duration, even if the step deactivates |
| P1 | Pulse (rising edge) | Executes once on step activation (third edition) |
| P0 | Pulse (falling edge) | Executes once on step deactivation (third edition) |

Timed qualifiers (L, D, SD, DS, SL) require a duration literal such as `T#5s`. Not every vendor implements every qualifier.

**Key distinction**: **N** actions follow the step's lifetime automatically, so the output turns off when the step ends. **S** actions persist until an explicit **R**. Stored actions are powerful but are a common source of "stuck output" bugs.

### Sequence Structures

SFC supports four basic structures.

| Structure | Graphical Form | Meaning |
| --- | --- | --- |
| Linear sequence | Step → Transition → Step … | One active step at a time |
| Selection divergence / convergence | Single horizontal line, one transition per branch | Exactly one branch is taken (alternative paths) |
| Simultaneous divergence / convergence | Double horizontal line | All branches activate together and run in parallel; convergence waits for all |
| Jump / loop | Arrow to a named step | Returns to or skips to another step |

```mermaid
flowchart TD
    subgraph LIN["Linear Sequence"]
        L1["Step A"] --> LT1{{"T1"}} --> L2["Step B"]
    end
    subgraph SEL["Selection Divergence"]
        S0["Step X"] --> SA{{"Ta"}}
        S0 --> SB{{"Tb"}}
        SA --> SX1["Step Y1"]
        SB --> SX2["Step Y2"]
        SX1 --> SM["Step Z"]
        SX2 --> SM
    end
    subgraph PAR["Simultaneous Divergence"]
        P0["Step M"] ==> PT{{"T_fork"}}
        PT ==> P1["Branch 1 step"]
        PT ==> P2["Branch 2 step"]
        P1 ==> PJ{{"T_join"}}
        P2 ==> PJ
        PJ ==> P3["Step N"]
    end
```

**Selection branch rules**

- Each branch begins with a transition. Their conditions should be **mutually exclusive**.
- If more than one condition is TRUE at once, the outcome depends on the evaluation priority. The standard describes left-to-right evaluation as the default, and some platforms allow an explicit priority attribute. Behavior may vary by vendor.

**Simultaneous branch rules**

- Divergence is a single transition that activates multiple steps.
- Convergence is a single transition that is enabled only when *all* converging branches have an active last step.
- Jumping into or out of the middle of a parallel branch is prohibited or unsafe, and most tools flag it as an error.

### Execution Model

The standard defines the rules for step activation, transition firing, and action execution. The exact scheduling relative to the PLC scan is implementation dependent. A typical model is shown below.

```mermaid
flowchart TD
    A["Start of scan"] --> B["Read inputs"]
    B --> C{"Any enabled transition with TRUE condition?"}
    C -- "Yes" --> D["Fire transition: deactivate preceding steps, activate following steps"]
    C -- "No" --> E["Keep current active steps"]
    D --> E
    E --> F["Execute actions of active steps, plus final execution for just-deactivated steps"]
    F --> G["Write outputs"]
    G --> A
```

Key execution rules:

1. At start-up (or on an SFC reset), only the initial step is active.
2. A transition fires at most once per evaluation of the chart. Platforms differ, so a step that becomes active in a scan generally stays active for at least one full scan.
3. Multiple enabled transitions in unrelated parts of the chart (such as separate parallel branches) can fire in the same evaluation.
4. When a step deactivates, its non-stored actions are executed one final time with the action marked inactive, which is how Boolean outputs are reset to FALSE.
5. Stored actions (S, SD, DS, SL) continue until their reset or time-out condition occurs, independent of step state.

A practical consequence is a lower bound on the time to traverse a purely sequential chain of $N$ steps:

$$T_{seq,min} \geq N \cdot T_{scan}$$

where $T_{scan}$ is the PLC scan time. This assumes one transition fires per scan along the chain. [Inference] The bound can differ on platforms that evaluate cascaded transitions within one scan.

### Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 600" width="640" height="600" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="640" height="600" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222">SFC Anatomy: Batch Sequence (svg_diagram)</text>
<rect x="116" y="46" width="128" height="48" fill="#ffffff" stroke="#222" stroke-width="2" />
<rect x="120" y="50" width="120" height="40" fill="#e8f0fe" stroke="#222" stroke-width="2" />
<text x="180" y="75" text-anchor="middle" fill="#222">S0_Idle (initial)</text>
<line x1="180" y1="94" x2="180" y2="130" stroke="#222" stroke-width="2" />
<line x1="160" y1="130" x2="200" y2="130" stroke="#222" stroke-width="4" />
<text x="212" y="134" fill="#222">T1: StartPB AND NOT HighLevel</text>
<line x1="180" y1="130" x2="180" y2="170" stroke="#222" stroke-width="2" />
<rect x="120" y="170" width="120" height="40" fill="#e8f0fe" stroke="#222" stroke-width="2" />
<text x="180" y="195" text-anchor="middle" fill="#222">S1_Fill</text>
<rect x="240" y="170" width="40" height="40" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="260" y="195" text-anchor="middle" fill="#222">N</text>
<rect x="280" y="170" width="130" height="40" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="345" y="195" text-anchor="middle" fill="#222">FillValve</text>
<line x1="180" y1="210" x2="180" y2="250" stroke="#222" stroke-width="2" />
<line x1="160" y1="250" x2="200" y2="250" stroke="#222" stroke-width="4" />
<text x="212" y="254" fill="#222">T2: HighLevel</text>
<line x1="180" y1="250" x2="180" y2="290" stroke="#222" stroke-width="2" />
<rect x="120" y="290" width="120" height="40" fill="#e8f0fe" stroke="#222" stroke-width="2" />
<text x="180" y="315" text-anchor="middle" fill="#222">S2_Mix</text>
<rect x="240" y="290" width="40" height="40" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="260" y="315" text-anchor="middle" fill="#222">N</text>
<rect x="280" y="290" width="130" height="40" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="345" y="315" text-anchor="middle" fill="#222">Mixer</text>
<line x1="180" y1="330" x2="180" y2="370" stroke="#222" stroke-width="2" />
<line x1="160" y1="370" x2="200" y2="370" stroke="#222" stroke-width="4" />
<text x="212" y="374" fill="#222">T3: S2_Mix.T &gt;= T#10s</text>
<line x1="180" y1="370" x2="180" y2="410" stroke="#222" stroke-width="2" />
<rect x="120" y="410" width="120" height="40" fill="#e8f0fe" stroke="#222" stroke-width="2" />
<text x="180" y="435" text-anchor="middle" fill="#222">S3_Drain</text>
<rect x="240" y="410" width="40" height="40" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="260" y="435" text-anchor="middle" fill="#222">N</text>
<rect x="280" y="410" width="130" height="40" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="345" y="435" text-anchor="middle" fill="#222">DrainValve</text>
<line x1="180" y1="450" x2="180" y2="490" stroke="#222" stroke-width="2" />
<line x1="160" y1="490" x2="200" y2="490" stroke="#222" stroke-width="4" />
<text x="212" y="494" fill="#222">T4: LowLevel</text>
<path d="M180 490 L180 520 L60 520 L60 70 L118 70" fill="none" stroke="#222" stroke-width="2" marker-end="url(#arr)" />
<text x="20" y="545" fill="#222">Jump back to S0_Idle</text>
<text x="20" y="575" font-size="12" fill="#444">Double border = initial step | Bar = transition | Right box = action block (qualifier | action)</text>
</svg>

### Worked Example: Batch Mixing Sequence

**Example**

**Process description**: A tank is filled until a high-level switch trips, the contents are mixed for 10 seconds, then the tank is drained until a low-level switch indicates empty. The cycle then returns to idle and waits for the next start command.

| Step | Active Actions | Exit Transition |
| --- | --- | --- |
| S0_Idle (initial) | None | `StartPB AND NOT HighLevel` |
| S1_Fill | `FillValve` (N) | `HighLevel` |
| S2_Mix | `Mixer` (N) | `S2_Mix.T >= T#10s` |
| S3_Drain | `DrainValve` (N) | `LowLevel` |

#### Textual SFC Representation (IEC 61131-3 Syntax)

The standard defines a textual form of SFC. Support in commercial tools varies, so treat this as the reference syntax.

```iecst
INITIAL_STEP S0_Idle:
END_STEP

STEP S1_Fill:
    FillValve(N);
END_STEP

STEP S2_Mix:
    Mixer(N);
END_STEP

STEP S3_Drain:
    DrainValve(N);
    BatchCounter(P);
END_STEP

TRANSITION T1 FROM S0_Idle TO S1_Fill :=
    StartPB AND NOT HighLevel;
END_TRANSITION

TRANSITION T2 FROM S1_Fill TO S2_Mix :=
    HighLevel;
END_TRANSITION

TRANSITION T3 FROM S2_Mix TO S3_Drain :=
    S2_Mix.T >= T#10s;
END_TRANSITION

TRANSITION T4 FROM S3_Drain TO S0_Idle :=
    LowLevel;
END_TRANSITION

ACTION BatchCounter:
    BatchCount := BatchCount + 1;
END_ACTION
```

In this example, `FillValve`, `Mixer`, and `DrainValve` are Boolean output variables used directly as actions. `BatchCounter` is a named action written in ST, executed once with the **P** (pulse) qualifier when `S3_Drain` activates.

#### Equivalent State Machine in Structured Text

Where a platform lacks SFC support, or as a portable fallback, the same logic can be implemented with a state variable and a `CASE` statement.

```iecst
PROGRAM BatchSequence
VAR_INPUT
    StartPB   : BOOL;
    HighLevel : BOOL;
    LowLevel  : BOOL;
    EStop     : BOOL;
END_VAR
VAR_OUTPUT
    FillValve  : BOOL;
    Mixer      : BOOL;
    DrainValve : BOOL;
END_VAR
VAR CONSTANT
    ST_IDLE  : INT := 0;
    ST_FILL  : INT := 10;
    ST_MIX   : INT := 20;
    ST_DRAIN : INT := 30;
END_VAR
VAR
    State    : INT := 0;
    MixTimer : TON;
END_VAR

// --- Transition evaluation: at most one transition per scan ---
CASE State OF
    ST_IDLE:  IF StartPB AND NOT HighLevel THEN State := ST_FILL;  END_IF
    ST_FILL:  IF HighLevel                 THEN State := ST_MIX;   END_IF
    ST_MIX:   IF MixTimer.Q                THEN State := ST_DRAIN; END_IF
    ST_DRAIN: IF LowLevel                  THEN State := ST_IDLE;  END_IF
END_CASE

// --- Global override (abort to idle) ---
IF EStop THEN
    State := ST_IDLE;
END_IF

// --- Step timer (equivalent of StepName.T) ---
MixTimer(IN := (State = ST_MIX), PT := T#10s);

// --- Non-stored (N) actions derived from the state ---
FillValve  := (State = ST_FILL);
Mixer      := (State = ST_MIX);
DrainValve := (State = ST_DRAIN);
END_PROGRAM
```

**Output**

Expected behavior for a normal cycle (timings are illustrative and depend on scan time and process dynamics):

| Time | Event | State | Outputs ON |
| --- | --- | --- | --- |
| t0 | Idle, waiting | S0_Idle | none |
| t1 | Start pressed, tank not full | S1_Fill | FillValve |
| t2 | HighLevel TRUE | S2_Mix | Mixer |
| t2 + 10 s | Mix timer elapsed | S3_Drain | DrainValve |
| t3 | LowLevel TRUE | S0_Idle | none |

### Comparison with Other IEC 61131-3 Languages

| Aspect | SFC | LD | FBD | ST |
| --- | --- | --- | --- | --- |
| Primary role | Sequencing and state structure | Discrete logic | Signal/data flow | Algorithms, math |
| Handles "what state am I in" | Natively | Needs manual latching | Needs manual latching | Needs manual state variables |
| Parallel flows | Native (simultaneous branches) | Rungs run every scan | Networks run every scan | Manual |
| Typical content of actions | Written in LD, FBD, or ST | n/a | n/a | n/a |
| Online diagnostics | Active step highlighted | Power-flow highlighting | Value display | Variable monitoring |
| Best for | Batch, machine cycles, startup/shutdown | Interlocks, simple logic | Loops, analog processing | Calculations, data handling |

### Design Guidelines

1. **One step per distinct machine state.** If you cannot describe what the machine is doing in a step, the step is probably too coarse or too fine.
2. **Make selection conditions mutually exclusive.** Do not depend on branch order or priority to resolve overlap.
3. **Prefer N-qualified actions for outputs.** Outputs turn off automatically when the step exits, which gives predictable behavior.
4. **Use S/R pairs deliberately.** Whenever an `S` action is used, identify the step that holds the matching `R`, including abort and fault paths.
5. **Add timeout transitions** to every step that waits on a physical event (sensor, operator, or process value). Route timeouts to a fault or recovery step.
6. **Design a reset path.** Define how the chart returns to the initial step after an abort, an E-stop recovery, or a mode change.
7. **Keep transition conditions simple.** Complex logic belongs in a named transition body or an interlock routine.
8. **Avoid driving the same output from multiple unrelated places.** If several steps legitimately use the same output, rely on the SFC's action association rather than separate rungs elsewhere in the program.
9. **Use hierarchical decomposition.** Break large sequences into several SFC POUs (for example, one per equipment unit) coordinated by a supervisory sequence.
10. **Document each step** with a short description of its purpose, entry conditions, and expected duration.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Overlapping selection conditions | Unpredictable or vendor-dependent branch choice | Make conditions exclusive or assign explicit priority |
| Parallel branch never completes | Convergence transition never becomes enabled (deadlock) | Add timeouts or an abort transition on each branch |
| Stored action without reset | Output stays on after the sequence ends | Pair every S with an R, including in abort paths |
| Transition conditions depending on the output they cause | Race conditions or chattering | Use sensor feedback or step timers |
| Jumping into a parallel branch | Invalid or ambiguous marking | Keep jumps within the same branch or to a common step |
| Using SFC for pure combinational logic | Unnecessary complexity | Use LD, FBD, or ST |
| Assuming multiple transitions fire in one scan | Timing errors on cascaded steps | Verify the platform's evaluation rule and design with a one-transition-per-scan assumption |
| Treating SFC as a safety function | Inadequate integrity for hazardous operations | Implement safety functions in certified safety logic; SFC may only coordinate normal operation |

### Vendor Implementation Notes

SFC support is broadly available, but dialects differ. Behavior may vary by vendor, firmware, and version, so verify against current documentation.

| Platform | Notes |
| --- | --- |
| CODESYS and derivatives (for example, TwinCAT 3) | Implements SFC with implicit step flags (`.x`) and elapsed time (`.t`). Actions and transitions can be written in any supported language. |
| Rockwell Studio 5000 Logix Designer | Provides an SFC editor with steps, transitions, and actions, typically with actions written in ST. Qualifier handling follows its own conventions. |
| Siemens | The IEC-style SFC concept is commonly associated with S7-GRAPH, which uses its own step-and-transition model. It is not a strict implementation of the IEC textual syntax. |
| Mitsubishi MELSEC | Offers an SFC-style sequence language (MELSAP) with its own conventions. |

[Unverified] Exact support for every qualifier (especially P1, P0, and the stored/timed combinations), the textual SFC syntax, and macro-step features differs across products and versions.

### Key Points

- SFC structures a program as **steps, transitions, and actions**, forming a directed graph with a defined set of active steps.
- An SFC network has **exactly one initial step**, and steps and transitions always alternate.
- A transition fires when all preceding steps are active **and** its condition is TRUE. Preceding steps deactivate and following steps activate.
- **Action qualifiers** (N, S, R, L, D, P, SD, DS, SL, P1, P0) control timing and persistence of actions.
- **Selection branches** pick one path, **simultaneous branches** run all paths and re-join only when all are complete.
- Step flags (`.X`) and elapsed times (`.T`) allow transitions and external logic to react to sequence state.
- SFC orchestrates other languages. It does not replace them.
- Execution timing relative to the scan, priority rules, and qualifier support are **implementation dependent**.

### Conclusion

Sequential Function Chart gives PLC programmers a structured, state-oriented way to express ordered and parallel process behavior. By separating *sequencing* (steps and transitions) from *control logic* (actions), SFC produces programs that are easier to read, commission, and diagnose than equivalent latch-heavy ladder code. Its strengths show in batch, assembly, and start-up/shutdown applications, provided designers observe good practices around exclusive conditions, qualifier use, timeouts, and reset handling.

### Related Topics

**Related Topics**

- GRAFCET (IEC 60848) fundamentals and its relationship to SFC
- Action qualifier behavior in depth (stored, timed, and pulse actions)
- Parallel branch design, synchronization, and deadlock analysis
- Transition priority and selection branch evaluation order
- Implementing state machines in Structured Text (CASE-based and enumerated types)
- SFC evaluation order relative to the PLC scan cycle
- Mode management (automatic, manual, semi-automatic) in sequential control
- Error handling and recovery sequences in SFC
- Hierarchical sequence design and equipment-phase models (ISA-88 concepts)
- Vendor-specific SFC editors and debugging (online step monitoring, forcing steps)
- Testing and simulation of sequential programs

**Next Steps**

- Practice converting a written process description into a step/transition table, then into an SFC.
- Implement the batch example in your target PLC environment and observe active-step highlighting online.
- Extend the example with a fault step, a timeout transition, and an abort-to-idle path.
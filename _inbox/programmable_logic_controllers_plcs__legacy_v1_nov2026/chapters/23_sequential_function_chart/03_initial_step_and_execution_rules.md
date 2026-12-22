## Initial Step and Execution Rules

### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language for structuring a PLC program as a sequence of states. It has four building blocks:

- **Steps** are the states of the machine. A step is either active or inactive.
- **Transitions** are Boolean conditions that allow control to move from one step to the next.
- **Actions** are the logic or outputs attached to a step through an action block with a qualifier.
- **Directed links** are the lines that connect steps and transitions. They run top to bottom unless an arrow shows otherwise.

Every SFC begins in a defined starting situation, which is established by the **initial step**. It then evolves according to a fixed set of **rules of evolution** (execution rules) that decide which transitions may fire and which steps become active or inactive. This reference covers both, with formal definitions, examples, scan-by-scan behavior, vendor notes, and pitfalls.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Always verify against the documentation of the target controller.

---

### Initial Step

#### Definition and Graphical Representation

The initial step is the step that is **active when the SFC is initialized**. It defines the starting state of the sequence.

- It is drawn as a rectangle with a **double border**.
- It is the only step that is active before any transition has fired.
- It normally represents the idle, home, or safe state of the machine or process.

| Property | Initial step | Normal step |
| --- | --- | --- |
| Border | Double | Single |
| State at initialization | Active (`X = TRUE`) | Inactive (`X = FALSE`) |
| Elapsed time `T` at initialization | `T#0s`, starts counting | `T#0s`, not counting |
| Can have actions | Yes | Yes |
| Typical role | Idle, reset, safe state | Process phase |
| Textual keyword | `INITIAL_STEP` | `STEP` |

**(svg_diagram)** The following diagram shows a cyclic SFC whose last transition returns control to the initial step.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 470" width="460" height="470" role="img" aria-labelledby="sfcTitle">
<title id="sfcTitle">Cyclic SFC with Initial Step (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Cyclic SFC with Initial Step (svg_diagram)</text>

<rect x="106" y="76" width="108" height="48" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="110" y="80" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="160" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S0 Idle</text>
<text x="228" y="104" font-family="sans-serif" font-size="11" fill="currentColor">initial step</text>

<line x1="160" y1="124" x2="160" y2="160" stroke="currentColor" stroke-width="2" />
<line x1="145" y1="160" x2="175" y2="160" stroke="currentColor" stroke-width="4" />
<text x="185" y="164" font-family="sans-serif" font-size="12" fill="currentColor">T1: Start_PB AND NOT Fault</text>
<line x1="160" y1="160" x2="160" y2="200" stroke="currentColor" stroke-width="2" />

<rect x="110" y="200" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="160" y="225" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S1 Fill</text>
<line x1="160" y1="240" x2="160" y2="280" stroke="currentColor" stroke-width="2" />
<line x1="145" y1="280" x2="175" y2="280" stroke="currentColor" stroke-width="4" />
<text x="185" y="284" font-family="sans-serif" font-size="12" fill="currentColor">T2: Level_High</text>
<line x1="160" y1="280" x2="160" y2="320" stroke="currentColor" stroke-width="2" />

<rect x="110" y="320" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="160" y="345" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S2 Drain</text>
<line x1="160" y1="360" x2="160" y2="400" stroke="currentColor" stroke-width="2" />
<line x1="145" y1="400" x2="175" y2="400" stroke="currentColor" stroke-width="4" />
<text x="185" y="404" font-family="sans-serif" font-size="12" fill="currentColor">T3: Level_Low</text>

<path d="M160,400 L160,440 L50,440 L50,50 L160,50 L160,74" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
</svg>

#### Activation at Initialization

The initial step becomes active when the program organization unit (POU) that contains the SFC is initialized. For a program this happens at start-up. For a function block it happens when the instance is initialized. Depending on the controller, this can be a cold start, a warm start, or a download.

- **Cold start:** all variables take their initial values and the initial step is set active. All other steps are inactive.
- **Warm start or restart:** behavior depends on whether the SFC state is retained. The standard allows implementations to decide whether step states are retentive, so the SFC may resume in the step it was in before power loss, or restart at the initial step.
- **Step flags are variables:** a step has a Boolean flag (`StepName.X`) and an elapsed-time variable (`StepName.T`). At initialization the initial step's `X` is `TRUE` and its `T` starts from `T#0s`.

#### Number of Initial Steps

IEC 61131-3 defines the initial situation of an SFC network by its initial step and expects **one initial step per SFC network**. Several steps can still be active at once after a parallel divergence.

Some programming tools differ: a few allow additional initial steps, and some treat the topmost step as the initial one. Vendor-dependent behavior is listed in the vendor table below. A network without an initial step is typically reported as an error or warning at compile time.

#### Role and Design Guidelines

The initial step is more than a starting marker. It is the place where the sequence is anchored.

- **Idle or home state:** the machine waits here for a start command.
- **Safe state:** outputs that must be off in a safe condition are reset here.
- **Cycle anchor:** most cyclic sequences end with a jump or link back to the initial step.
- **Recovery point:** a reset command, fault acknowledgment, or mode change typically forces control back to the initial step.

Design recommendations:

1. Make sure every path through the chart can eventually return to the initial step, either by a loop-back link or a jump.
2. Make the start transition conditions explicit, and include permissives such as "no fault" and "safe to start".
3. Use stored actions (`S`) in the sequence and reset them with `R` in the initial step, or use non-stored Boolean actions (`N`) that reset themselves when the step deactivates.
4. Do not leave the initial step without an exit path.

#### Initial Step Actions

An initial step may have actions, like any other step. Typical uses are resetting stored outputs, clearing counters, and clearing latched flags. The following example resets stored outputs in the initial step.

```iecst
INITIAL_STEP Idle:
    Pump_Run(R);
    Alarm_Lamp(R);
    Batch_Count(R);
END_STEP

STEP Start_Pump:
    Pump_Run(S);
END_STEP
```

Here `Pump_Run(S)` stores the output on, and the initial step explicitly resets it every time control returns there.

#### Step Flag and Elapsed Time

Each step exposes two standard variables. In the standard they are declared implicitly. Syntax and naming may differ in vendor tools.

| Variable | Type | Meaning |
| --- | --- | --- |
| `StepName.X` | BOOL | `TRUE` while the step is active |
| `StepName.T` | TIME | Time since the step was last activated |

- On each activation the elapsed time is reset to `T#0s` and counts while the step is active.
- The elapsed time is typically used in transition conditions, for example `Fill.T >= T#10s` as a timeout.
- The behavior of `T` while a step is inactive, whether it holds its last value or is cleared, may vary by implementation.

---

### Execution Rules

The rules of evolution define how an SFC moves from one situation to the next. They are phrased in terms of **enabled** transitions and **cleared** (fired) transitions.

#### Formal Notation

Let:

- $X_s$ be the active flag of step $s$.
- $\text{Pre}(t)$ be the set of steps immediately before transition $t$ (connected by directed links).
- $\text{Post}(t)$ be the set of steps immediately after transition $t$.
- $C_t$ be the Boolean transition condition of $t$.
- $\text{Out}(s)$ be the transitions that follow step $s$.
- $\text{In}(s)$ be the transitions that precede step $s$.

The initial situation is:

$$X_s(0) = \begin{cases} 1 & \text{if } s \text{ is the initial step} \\ 0 & \text{otherwise} \end{cases}$$

A transition is **enabled** when all its preceding steps are active:

$$E_t = \bigwedge_{s \in \text{Pre}(t)} X_s$$

A transition is **cleared (fired)** when it is enabled and its condition is true:

$$F_t = E_t \wedge C_t$$

The next state of a step, with activation having priority over deactivation, is:

$$X_s^{+} = \Big( X_s \wedge \neg \bigvee_{t \in \text{Out}(s)} F_t \Big) \vee \bigvee_{t \in \text{In}(s)} F_t$$

#### The Rules of Evolution

1. **Initial situation.** The initial step is active at initialization. All other steps are inactive.
2. **Enabling.** A transition is enabled when *all* immediately preceding steps linked to it are active.
3. **Clearing.** An enabled transition is cleared when its transition condition is `TRUE`. The condition is evaluated as a level, not as an edge.
4. **Deactivation and activation.** Clearing a transition deactivates all its immediately preceding steps and activates all its immediately following steps.
5. **Simultaneous clearing.** Several transitions that can be cleared at the same time are cleared together, within the capabilities of the PLC.
6. **Activation priority.** If a step is deactivated and activated simultaneously, activation has priority, so the step stays active.
7. **Non-zero timing.** Transition clearing and step activity take non-zero time in practice, even though they are conceptually instantaneous. A step stays active for at least one evaluation cycle.

#### Consequences of the Rules

- **Conditions are evaluated only when the transition is enabled.** A condition that is `TRUE` while the preceding step is inactive has no effect. When the preceding step later becomes active, a still-true condition fires on the first evaluation. Conditions are therefore not latched, but they can fire immediately.
- **Step–transition alternation.** Steps are never directly linked to steps, and transitions are never directly linked to transitions. Links always alternate between them.
- **Safe evolution.** Because a step cannot be activated twice at once, an SFC that obeys the alternation rule and uses proper divergence and convergence stays "safe", meaning at most one token per step.

#### Evolution Through Branch Structures

| Structure | Graphical form | Evolution |
| --- | --- | --- |
| **Sequence** | Step, transition, step | One step deactivates and the next activates when the transition fires |
| **Selective divergence (OR)** | Single line splits into several, each with its own transition | Exactly one branch is selected, whose condition is true. If more than one is true, the outcome depends on the evaluation priority |
| **Selective convergence (OR)** | Several branches rejoin into one step | Whichever branch is active leaves through its own transition into the common step |
| **Parallel divergence (AND)** | Double horizontal line after one transition | The single transition fires and activates all branch steps together |
| **Parallel convergence (AND)** | Double horizontal line before one transition | The transition is enabled only when *all* branch end steps are active |
| **Jump** | Arrow with a step name | Control continues at the named step, for example back to the initial step |

Selective divergence is where implementations differ most. The standard expects that the conditions are mutually exclusive or that evaluation priority is defined, and many tools evaluate left to right. The most portable approach is to write conditions that cannot be true together, for example by adding `AND NOT` terms explicitly.

**(svg_diagram not used here, Mermaid shown)** The following diagram shows a parallel divergence, a parallel convergence, and a return to the initial step.

```mermaid
flowchart TD
    S0[["S0 Idle (initial step)"]]
    T1(["T1 Start_PB - parallel divergence"])
    S1["S1 Fill"]
    S2["S2 Heat"]
    T2(["T2 Level_OK"])
    T3(["T3 Temp_OK"])
    S3["S3 Fill_Done"]
    S4["S4 Heat_Done"]
    T4(["T4 parallel convergence - needs S3 and S4 active"])
    S5["S5 Discharge"]
    T5(["T5 Tank_Empty"])

    S0 --> T1
    T1 --> S1
    T1 --> S2
    S1 --> T2 --> S3
    S2 --> T3 --> S4
    S3 --> T4
    S4 --> T4
    T4 --> S5 --> T5 --> S0
```

#### Evaluation Order and the Scan Model

The standard describes evolution logically and leaves the exact scheduling to the implementation. Most PLC runtimes use a cyclic model like this:

1. Read inputs and update the process image.
2. For every active step, check the transitions that follow it.
3. Clear the enabled transitions whose condition is true. Deactivate their preceding steps and activate their following steps, applying activation priority.
4. Execute the action blocks of the active steps, applying qualifiers.
5. Perform the final execution for actions of steps that were just deactivated, so that non-stored Boolean actions can go `FALSE`.
6. Write outputs.

[Inference] Many runtimes advance each active path by at most one step per scan, even when the next transition's condition is already true. Under that model, traversing $n$ consecutive steps takes at least:

$$t_{\text{traverse}} \approx n \cdot t_{\text{scan}}$$

Check the target runtime's documentation before relying on this for timing.

#### Action Execution and Qualifiers

Actions are executed according to their qualifier and the activity of their step.

| Qualifier | Meaning | Behavior |
| --- | --- | --- |
| `N` | Non-stored | Active while the step is active |
| `S` | Set (stored) | Set when the step activates, and stays set until reset |
| `R` | Reset | Overrides a stored action |
| `L` | Time-limited | Active for a maximum time after activation |
| `D` | Time-delayed | Starts after a delay if the step is still active |
| `P` | Pulse | One execution on activation |
| `SD` | Stored and delayed | Set after the delay, then stays set |
| `DS` | Delayed and stored | Delay must elapse while the step is active, then stored |
| `SL` | Stored and time-limited | Set on activation, resets after the time limit |
| `P1` / `P0` | Pulse on rising / falling edge | One execution on step activation / deactivation |

A Boolean action with the `N` qualifier follows the step flag, so it turns `FALSE` automatically when the step deactivates. This makes it the safest way to drive outputs that must be off in the initial step. The `S` qualifier keeps an output on until an `R` action clears it, so an initial step that resets stored outputs is the usual way to guarantee a safe idle state.

---

### Examples

#### Example: Textual SFC with an Initial Step

The following tank sequence uses the standard textual SFC form with Boolean action variables. Support for this textual form, and its exact syntax, varies by tool. Many vendors only provide a graphical editor.

```iecst
PROGRAM TankSequence
  VAR_INPUT
    Start_PB   : BOOL;
    Fault      : BOOL;
    Level_High : BOOL;
    Level_Low  : BOOL;
  END_VAR
  VAR_OUTPUT
    Inlet_Valve : BOOL;
    Drain_Valve : BOOL;
  END_VAR

  INITIAL_STEP Idle:
  END_STEP

  STEP Fill:
    Inlet_Valve(N);
  END_STEP

  STEP Drain:
    Drain_Valve(N);
  END_STEP

  TRANSITION T1 FROM Idle TO Fill := Start_PB AND NOT Fault; END_TRANSITION
  TRANSITION T2 FROM Fill TO Drain := Level_High; END_TRANSITION
  TRANSITION T3 FROM Drain TO Idle := Level_Low; END_TRANSITION
END_PROGRAM
```

Because both valves are driven by non-stored Boolean actions, they are `FALSE` whenever `Idle` is active. This gives a safe idle state without any explicit reset code.

#### Example: Parallel Branch Transition Condition with Step Flags

A transition can also use step flags and timers. This example adds a timeout to `Fill`.

```iecst
TRANSITION T2 FROM Fill TO Drain :=
    Level_High OR (Fill.T >= T#30s);
END_TRANSITION
```

#### Example: Preventing Restart While the Button Is Held

Because transition conditions are level-sensitive, holding `Start_PB` when control returns to `Idle` would restart the cycle at once. An edge detector avoids this.

```iecst
VAR
    StartEdge : R_TRIG;
END_VAR

StartEdge(CLK := Start_PB);

TRANSITION T1 FROM Idle TO Fill :=
    StartEdge.Q AND NOT Fault;
END_TRANSITION
```

**Output**

Scan-by-scan trace of the tank sequence. This assumes a runtime that advances one transition per scan, and shows the active step after each scan's evolution.

| Scan | Start_PB | Fault | Level_High | Level_Low | Active step | Event |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 1 | Idle | Initialization: `Idle.X = TRUE`, `Idle.T` starts at `T#0s` |
| 1 | 0 | 0 | 0 | 1 | Idle | T1 enabled, condition `FALSE` |
| 2 | 1 | 0 | 0 | 1 | Fill | T1 cleared: Idle deactivated, Fill activated, `Inlet_Valve` on |
| 3 | 0 | 0 | 0 | 1 | Fill | T2 enabled, condition `FALSE` |
| 4 | 0 | 0 | 1 | 0 | Drain | T2 cleared: `Inlet_Valve` off, `Drain_Valve` on |
| 5 | 0 | 0 | 1 | 0 | Drain | T3 enabled, condition `FALSE` |
| 6 | 0 | 0 | 0 | 1 | Idle | T3 cleared: `Drain_Valve` off, control returns to the initial step |

---

### Vendor Implementations and Initialization Controls

The following table summarizes common tools. Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Initial step | Step flag and time | Initialization and reset control |
| --- | --- | --- | --- |
| CODESYS / TwinCAT 3 | Set via "Initial step" property, double border | `Step.x`, `Step.t` (IEC steps) | Implicit flags such as `SFCInit`, `SFCReset`, `SFCPause`, `SFCQuit` |
| Rockwell Studio 5000 (Logix) | First step of the chart acts as the start step | `.X`, `.T` and related members | SFC reset instruction and the chart's restart options |
| Siemens S7-GRAPH | Initial step in the sequencer | Step status in the block's interface | `INIT_SQ` parameter returns the sequencer to its initial step |

In CODESYS-style runtimes, `SFCInit` typically forces the chart to its initial step and holds it there while the flag is `TRUE`, whereas `SFCReset` restarts and continues. Verify exact semantics for the target version.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Sequence runs through several steps immediately | Transition conditions already `TRUE` when the step activates | Use edge detection, step-time conditions, or conditions that depend on the step's own outputs |
| Cycle restarts by itself | Start condition still `TRUE` on return to the initial step | Use a rising-edge start, or require the button to be released |
| Output stays on after leaving a step | Stored action (`S`) never reset, or non-Boolean action body that writes `TRUE` | Add an `R` action in the initial step, or use `N` Boolean actions |
| Chart never starts | No initial step, or initial step has no exit transition | Define exactly one initial step and a start transition |
| Chart stuck in a parallel branch | Convergence requires all branches, one branch never completes | Check each branch end step and add timeouts or fault transitions |
| Wrong branch selected | Several selective-divergence conditions true together | Make the conditions mutually exclusive |
| Behavior differs after power cycle | Retentive versus non-retentive SFC state | Check the retention settings and add an explicit initialization strategy |

---

### Best Practices

1. Use one initial step and give it a descriptive name such as `Idle` or `Home`.
2. Make the initial step a safe state, with outputs off or reset.
3. Guarantee that every path can return to the initial step, and add a reset or fault path.
4. Keep transition conditions free of side effects.
5. Prefer mutually exclusive conditions in selective divergences.
6. Use edge detection for operator commands, and step timers for timeouts.
7. Handle faults with explicit transitions rather than relying on unspecified evaluation order.
8. Document the initialization and retention behavior assumed for the target controller.

---

**Key Points**

- The initial step is the double-bordered step that is active at initialization and defines the idle or safe starting state of the SFC.
- A transition is enabled when all its preceding steps are active, and it is cleared when it is enabled and its condition is true.
- Clearing a transition deactivates all preceding steps and activates all following steps, and activation wins if a step is both activated and deactivated at once.
- Transition conditions are level-sensitive and are only evaluated while the transition is enabled, so a condition that is already true fires immediately.
- Step flags (`.X`) and step times (`.T`) are available for use in conditions and actions.
- Non-stored Boolean actions reset themselves on step deactivation, while stored actions need an explicit reset, typically in the initial step.
- Scheduling details, retention, and initialization controls are implementation-dependent and should be checked in the vendor documentation.

**Conclusion**

The initial step and the rules of evolution are the foundation of reliable SFC programming. The initial step guarantees a known, safe starting state, and the rules guarantee that the chart evolves in a predictable way: transitions fire only when enabled and true, steps are deactivated and activated together, and activation takes priority. Combined with careful condition design, edge detection, and an explicit return to the initial step, they make sequences that are deterministic, easy to debug, and safe to restart.

**Related Topics**

- Steps, Step Flags, and Step Elapsed Time
- Transitions and Transition Conditions
- Actions, Action Blocks, and Qualifiers
- Selective Branching and Priority Evaluation
- Parallel Branching and Synchronization
- Jumps, Loops, and Cyclic Sequences
- SFC Initialization, Reset, and Retentive Behavior
- Error Handling and Fault Recovery in SFC
- Vendor SFC Control Flags (`SFCInit`, `SFCReset`, `INIT_SQ`)
- Converting a Sequential Process Description into an SFC
## Steps, Transitions, and Actions


### Definition and Purpose

**Sequential Function Chart (SFC)** is an IEC 61131-3 graphical language for describing the sequential behavior of a control program. An SFC is built from three core element types:

- **Step**: a state of the sequence, which is either active or inactive.
- **Transition**: a condition that, when true while its preceding step(s) are active, moves control to the following step(s).
- **Action**: a unit of logic (Boolean variable, ST, LD, FBD, or an IL body in older editions) that is executed or enabled according to a **qualifier** while the step it belongs to is active.

SFC is derived from the Grafcet / GRAFCET model (IEC 60848) and from Petri-net concepts. It suits batch sequences, machine cycles, start-up and shutdown procedures, and any process that moves through distinct phases.

IEC 61131-3 defines SFC as an **organizing structure** for a POU body. The step, transition, and action bodies are written in the other languages. A **Program Organization Unit (POU)** is the standard unit of code: a program, function block, or function.

**Key Points**

- A step answers "what state are we in", a transition answers "when do we leave it", and an action answers "what do we do while we are in it".
- The chart evolves by firing transitions. Between firings, the set of active steps is stable.
- Actions are separate from steps. A step is a state marker, and the action associations (with qualifiers) define the behavior.
- The standard defines SFC semantics, but editors, optional features, execution details, and step flag names differ by platform and version. Verify them in the manufacturer's documentation.

---

### Core Elements

| Element | Graphical form | Role | Key attributes |
| --- | --- | --- | --- |
| Initial step | Double-bordered box | Starting state after initialization or restart | Exactly one per chart (per SFC network) |
| Step | Single-bordered box | A state of the sequence | Name, step flag `.X`, elapsed time `.T` |
| Transition | Short horizontal bar on a vertical link | Condition for moving between steps | Name and a Boolean condition |
| Directed link | Vertical line (arrow optional) | Defines flow from step to transition to step | Normally top to bottom |
| Action association | Block attached to the right of a step | Binds an action to a step with a qualifier | Qualifier, action name, optional indicator variable |
| Divergence / convergence | Single or double horizontal lines | Branching and joining (alternative or parallel) | Selection or simultaneous sequences |
| Jump | Arrow to a step name | Returns or skips to another step | Used instead of long link lines |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" font-family="sans-serif" font-size="12">
<title>Basic SFC Anatomy (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Basic SFC Anatomy (svg_diagram)</text>
<rect x="150" y="40" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="155" y="45" width="90" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="200" y="65" text-anchor="middle" font-weight="bold" fill="currentColor">S_INIT</text>
<text x="262" y="65" fill="currentColor" font-size="11">initial step (double border)</text>
<line x1="200" y1="80" x2="200" y2="120" stroke="currentColor" stroke-width="1.5" />
<line x1="185" y1="120" x2="215" y2="120" stroke="currentColor" stroke-width="3" />
<text x="225" y="124" fill="currentColor" font-size="11">T1: xStartCmd AND xReady</text>
<line x1="200" y1="120" x2="200" y2="160" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowS)" />
<rect x="150" y="160" width="100" height="40" rx="0" fill="none" stroke="currentColor" stroke-width="2" />
<text x="200" y="185" text-anchor="middle" font-weight="bold" fill="currentColor">S_FILL</text>
<line x1="250" y1="180" x2="300" y2="180" stroke="currentColor" stroke-width="1.5" />
<rect x="300" y="165" width="50" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="325" y="185" text-anchor="middle" fill="currentColor">N</text>
<rect x="350" y="165" width="130" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="415" y="185" text-anchor="middle" fill="currentColor">A_OpenInlet</text>
<line x1="250" y1="190" x2="260" y2="190" stroke="currentColor" stroke-width="0" />
<text x="490" y="185" fill="currentColor" font-size="11">action association: qualifier + action</text>
<line x1="200" y1="200" x2="200" y2="240" stroke="currentColor" stroke-width="1.5" />
<line x1="185" y1="240" x2="215" y2="240" stroke="currentColor" stroke-width="3" />
<text x="225" y="244" fill="currentColor" font-size="11">T2: rLevel &gt;= 80.0</text>
<line x1="200" y1="240" x2="200" y2="280" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowS)" />
<rect x="150" y="280" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="200" y="305" text-anchor="middle" font-weight="bold" fill="currentColor">S_HEAT</text>
<line x1="250" y1="300" x2="300" y2="300" stroke="currentColor" stroke-width="1.5" />
<rect x="300" y="285" width="50" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="325" y="305" text-anchor="middle" fill="currentColor">N</text>
<rect x="350" y="285" width="130" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="415" y="305" text-anchor="middle" fill="currentColor">A_HeaterCtrl</text>
<line x1="200" y1="320" x2="200" y2="360" stroke="currentColor" stroke-width="1.5" />
<line x1="185" y1="360" x2="215" y2="360" stroke="currentColor" stroke-width="3" />
<text x="225" y="364" fill="currentColor" font-size="11">T3: S_HEAT.T &gt;= T#10m</text>
<line x1="200" y1="360" x2="200" y2="400" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowS)" />
<rect x="150" y="400" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="200" y="425" text-anchor="middle" font-weight="bold" fill="currentColor">S_DRAIN</text>
<line x1="250" y1="420" x2="300" y2="420" stroke="currentColor" stroke-width="1.5" />
<rect x="300" y="405" width="50" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="325" y="425" text-anchor="middle" fill="currentColor">N</text>
<rect x="350" y="405" width="130" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="415" y="425" text-anchor="middle" fill="currentColor">A_OpenDrain</text>
<line x1="200" y1="440" x2="200" y2="470" stroke="currentColor" stroke-width="1.5" />
<line x1="185" y1="470" x2="215" y2="470" stroke="currentColor" stroke-width="3" />
<text x="225" y="474" fill="currentColor" font-size="11">T4: rLevel &lt;= 5.0</text>
<polyline points="200,470 200,495 90,495 90,60 150,60" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowS)" />
<text x="96" y="510" fill="currentColor" font-size="11">link back to S_INIT (jump)</text>
</svg>

---

### Steps

#### Definition and States

A step is the basic unit of state in an SFC. At any instant, a step is **active** or **inactive**. The set of all active steps is the **marking** (or situation) of the chart.

| Property | Description |
| --- | --- |
| Step name | Unique identifier within the POU, used in transitions and jumps |
| Step flag (`stepname.X`) | Boolean that is TRUE while the step is active |
| Step elapsed time (`stepname.T`) | Time since the step became active, of type `TIME` |
| Initial step | Active at program start, and at chart reset (cold start or explicit reset) |

The `.X` and `.T` names are defined by IEC 61131-3. Many tools also allow step-level options such as minimum or maximum dwell supervision (monitoring), which are vendor-specific.

**Key Points**

- Use `stepname.X` in other logic to read the state. Do not write to it from outside the chart.
- `stepname.T` is reset when the step is (re)activated and runs while the step is active. Its behavior on deactivation is platform-defined, so do not rely on it after the step ends.
- A chart must contain at least one initial step. A parallel branch structure has one active step per branch.

#### Step Naming and Numbering

A step name should describe a **state**, not an action: `S_FILLING`, `S_WAIT_TEMP`, `S_ALARM_HOLD`. Where a step triggers several actions, the name still describes the state of the equipment or batch phase. Typical conventions use a prefix (`S_` or `Step_`) and a number or short phrase.

#### Initial Step Behavior

The initial step is active after the SFC is initialized (cold start, or a forced reset). It usually represents a safe, idle state and often holds off-state actions.

| Platform behavior | Typical result |
| --- | --- |
| Cold start | Initial step active, others inactive |
| Warm start with retention | Active steps restored if the SFC is retentive, otherwise reset to the initial step |
| Online change | Steps and chart state may be preserved or reinitialized, depending on the tool |

Restart behavior depends on the platform and configuration, so confirm it in the documentation and test it.

---

### Transitions

#### Definition

A **transition** connects one or more preceding steps to one or more following steps. It has a **condition** (also called transition condition) whose value is TRUE or FALSE.

A transition is **enabled** when all its immediately preceding steps are active. An enabled transition **fires** when its condition is TRUE. Firing deactivates all preceding steps and activates all following steps, in one atomic evolution.

$$\text{fire}(t) \iff \Big(\bigwedge_{s \in \text{pre}(t)} X_s\Big)\ \wedge\ C_t$$

where $X_s$ is the active flag of step $s$, $\text{pre}(t)$ is the set of preceding steps, and $C_t$ is the transition condition.

#### Ways to Define a Transition Condition

| Method | Description | Notes |
| --- | --- | --- |
| Boolean expression in ST | Directly written expression such as `rLevel >= 80.0 AND xPumpOk` | Compact and readable |
| LD or FBD network | A graphical network whose output is the condition | Visible logic flow |
| Named transition (action-like body) | A transition with its own POU-like body, which can be reused | Tool-specific feature |
| Boolean variable | A single flag set elsewhere | Simplest, but moves logic out of the chart |
| Time condition | `S_HEAT.T >= T#10m` | Uses step time |

#### Rules for Good Transition Conditions

1. A transition condition must be **purely evaluative**. Do not put side effects (assignments, function calls that change state) in it. The standard treats the condition as an expression whose evaluation should not change process state.
2. Write conditions in terms of **process facts** (level, position, feedback), not in terms of commands issued by the same step. Waiting for feedback is more robust than assuming success.
3. Include **timeouts and fault exits** so a step cannot wait forever.
4. Prefer **level conditions** over edge conditions for state-based transitions. Use an edge detector (`R_TRIG`) only when the sequence truly reacts to an event, such as a button press, and call the detector every scan outside the chart if the tool requires it.
5. Make **exclusive conditions** truly exclusive in alternative branches, or specify priority explicitly.
6. Avoid transitions whose condition is always TRUE or always FALSE. An always-TRUE transition moves on every scan, and an always-FALSE one deadlocks the chart.

#### Transition Types of Behavior

| Type | Example condition | Typical use |
| --- | --- | --- |
| Process-event | `rLevel >= 80.0` | Move on when a measured value is reached |
| Feedback | `xValveOpenFb` | Confirm a device actually acted |
| Time-based | `S_HEAT.T >= T#10m` | Dwell or soak times |
| Operator-event | `xNextStepBtn` (edge) | Manual stepping |
| Fault | `xTripActive` | Exit to a safe or abort step |
| Combined | `S_WAIT.T >= T#30s OR xManualSkip` | Timeout or override |

**Example: Transition conditions in Structured Text**

```iecst
// T2: level reached, valve closed confirmation, and no alarm active
rLevel >= 80.0 AND xInletClosedFb AND NOT xLevelAlarm

// T3: soak time elapsed
S_HEAT.T >= T#10m

// T_Abort: any fault
xEstopOk = FALSE OR xHeaterOvertemp
```

The condition is an expression returning a BOOL. The tool shows the transition's name or condition text next to the bar.

---

### Evolution Rules

The IEC 61131-3 SFC evolution rules (derived from GRAFCET) are the basis of the behavior. The rules below summarize them. Platform implementations may differ in detail.

| Rule | Description |
| --- | --- |
| 1. Initial situation | The initial step(s) are active, all others are inactive |
| 2. Enabling | A transition is enabled when all its immediate preceding steps are active |
| 3. Firing | An enabled transition fires when its condition is TRUE, and it must fire |
| 4. Evolution | Firing deactivates all immediate preceding steps and activates all immediate following steps simultaneously |
| 5. Simultaneous firing | Several transitions that are enabled and TRUE at the same time fire at the same time |
| 6. Activation priority | If a step would be both deactivated and activated by simultaneous firing, it stays active |

In an implementation, the controller evaluates transitions in each cycle and fires those that qualify. Most runtimes advance a step by **at most one transition per scan along a path** (a step that becomes active in this scan evaluates its outgoing transition in the next scan). The exact scan-level evolution depends on the runtime, so test and verify it.

```mermaid
stateDiagram-v2
    [*] --> S_INIT
    S_INIT --> S_FILL : T1 start command and ready
    S_FILL --> S_HEAT : T2 level reached
    S_HEAT --> S_DRAIN : T3 soak time elapsed
    S_DRAIN --> S_INIT : T4 level low
    S_FILL --> S_ABORT : fault
    S_HEAT --> S_ABORT : fault
    S_ABORT --> S_INIT : reset and healthy
```

#### Scan-Level Evolution

```mermaid
flowchart TD
    A["Start of SFC evaluation"] --> B["Evaluate all transition conditions"]
    B --> C["Fire enabled and TRUE transitions: deactivate pre-steps, activate post-steps"]
    C --> D["Update step flags .X and step times .T"]
    D --> E["Execute actions according to qualifiers"]
    E --> F["End of SFC evaluation, rest of program continues"]
```

Because a newly active step normally evaluates its outgoing transition in the following scan, a step whose transition is already TRUE is active for **at least one scan**. Actions with a pulse qualifier or a step-entry behavior therefore still run once.

---

### Actions

#### Definition

An **action** is a block of logic. It can be a Boolean variable, or a body written in **ST, LD, FBD** (and IL in earlier editions). An action is **not** the same as a step. An action is **associated** with a step through an **action association** that includes a **qualifier**.

An action can be associated with more than one step, and a step can have several actions. Each action association is independent.

#### Action Association Structure

| Field | Meaning |
| --- | --- |
| Qualifier | Defines when the action is active relative to step activity |
| Action name | The action (Boolean variable or named action body) |
| Indicator variable (optional) | Boolean output that shows the action's activity |
| Duration (for time qualifiers) | `TIME` value for L, D, SD, DS, SL |

#### Action Types

| Type | Form | Behavior |
| --- | --- | --- |
| Boolean action | A Boolean variable | The variable is set or cleared according to the qualifier. Typical for direct output control |
| Named action body | A POU-like body in ST, LD, or FBD | The body is executed according to the qualifier |
| Inline action (tool-specific) | Body written directly in the step in some tools | Not portable |

---

### Action Qualifiers

IEC 61131-3 defines a set of qualifiers.

| Qualifier | Name | Behavior |
| --- | --- | --- |
| (none) / N | Non-stored | Active while the step is active |
| S | Set (stored) | Becomes active when the step activates and **stays** active until a reset (R) |
| R | Reset | Deactivates a stored (S, SD, DS, SL) action |
| L | Time limited | Active from step activation for a defined duration, or until the step deactivates, whichever comes first |
| D | Time delayed | Starts after a defined delay from step activation, and ends when the step deactivates (if the step is still active when the delay expires) |
| P | Pulse | Executes once, at step activation (one scan, or one execution) |
| SD | Stored and time delayed | After a delay from step activation (if the step is still active at the end of the delay), the action becomes active and is stored |
| DS | Delayed and stored | After a delay, the action becomes active and stored, **provided the step is still active at the end of the delay** |
| SL | Stored and time limited | Action starts at step activation, is stored, and ends after the defined duration |
| P1 | Pulse (rising edge) | Executes once when the step becomes active |
| P0 | Pulse (falling edge) | Executes once when the step becomes inactive |

The set `N, R, S, L, D, P, SD, DS, SL` is the core set defined in IEC 61131-3. `P1` and `P0` were added in later editions as explicit rising- and falling-edge pulse qualifiers. Editor support differs by tool, so verify which qualifiers the platform supports.

#### Qualifier Behavior Example (Timeline)

Assume a step becomes active at $t=0$ and inactive at $t=10\ \text{s}$. Qualifier times are 3 s for the delay and 4 s for the time limit.

| Qualifier | Action active during | Note |
| --- | --- | --- |
| N | 0 to 10 s | Follows the step |
| S | 0 s until a later R | Stored, outlasts the step |
| L (4 s) | 0 to 4 s | Limited by the duration |
| D (3 s) | 3 to 10 s | Delayed start, ends with the step |
| P | One scan at 0 s | Single execution at activation |
| SD (3 s) | 3 s until a later R | Stored after delay, if the step is still active at 3 s |
| SL (4 s) | 0 to 4 s | Stored and time-limited, independent of step deactivation |

**Output** (hand-derived from the qualifier definitions; platform timing resolution is the scan period)

If the step lasted only 2 s instead (inactive at $t=2\ \text{s}$), then D (3 s) would **never** become active because the step ended before the delay expired.

#### Qualifier Selection Guide

| Need | Suggested qualifier |
| --- | --- |
| Output on while in the state (valve open, motor running) | N |
| Output must stay set across following steps, reset later by another step | S with R in a later step |
| Pulse command, such as a one-scan start request | P |
| Run for a fixed time regardless of step length | L or SL |
| Wait before starting the action, only if the step lasts | D |
| Counting entries to a step | P (action increments a counter) |
| Cleanup on exit from a state | P0 where supported, or an action on the next step |

#### Stored Actions and Safety

Stored actions (S, SD, DS, SL) remain active after their step ends, so they must be reset explicitly. A frequent defect is a stored output that stays on after an abort, because the abort path never executes the R qualifier. For this reason, every **abort** and **initial** step should reset every stored action. Prefer N with a clean state-based design where possible.

---

### Action Execution Details

#### Action Control and Execution Order

For each action, the runtime derives an **action flag** (the "active" signal) from the qualifier and the step state, and then executes the action body when the flag is TRUE.

Typical per-scan order within an SFC (IEC 61131-3 recommends this structure, but platform order can vary):

1. Evaluate transitions and fire them.
2. Update step flags `.X` and times `.T`.
3. Evaluate action control (qualifier logic).
4. Execute active action bodies.
5. Execute the action of a **deactivated** step one final time, so that its action sees the deactivation (a last execution with the flag FALSE). This feature is commonly described in the standard so that an action can clean up. Support and exact behavior vary by implementation.

#### Last-Scan Execution on Deactivation

When a Boolean variable is the action, the runtime clears it on deactivation. When a body is the action, the body may run once with its active flag FALSE, allowing it to reset internal outputs.

**Example: Action body with clean-up in ST**

```iecst
// Action: A_HeaterCtrl (named action body in ST)
// Executed while associated step is active (qualifier N)
// Runs a final time when the step deactivates (platform dependent)

IF S_HEAT.X THEN
    xHeaterCmd := rTemp < rSp - 0.5;
ELSE
    xHeaterCmd := FALSE;     // clean-up on deactivation
END_IF
```

#### Multiple Writers to One Output

If two active steps (in parallel branches, or an action associated with two steps) write the same output, the result depends on action execution order. Write each physical output from **one place** only, typically a single output-gating block outside the SFC that combines flags set by actions.

**Key Points**

- A common structure: SFC actions set **command flags** (internal Booleans), and a separate program section combines these flags with interlocks and writes the physical outputs.
- Writing an output directly from several actions or from outside the chart creates order-dependent behavior.
- Treat the action as "what the step requests", and the interlock and output layer as "what is allowed to happen".

---

### Complete Worked Example: Tank Batch Sequence

**Requirements**

1. Wait in the initial step until start is commanded and the tank is ready.
2. Open the inlet valve and fill until the level reaches 80 %.
3. Heat for a 10-minute soak, controlling the heater around a setpoint.
4. Drain until the level falls to 5 %.
5. Return to the initial step.
6. On any fault, go to an abort step that closes all outputs and requires a reset.

**Step, action, and transition table**

| Step | Actions (qualifier) | Outgoing transition |
| --- | --- | --- |
| S_INIT (initial) | `A_AllOff` (N) | T1: `xStartCmd AND xReady` to S_FILL |
| S_FILL | `A_OpenInlet` (N) | T2: `rLevel >= 80.0` to S_HEAT. T_F1: `xFault` to S_ABORT |
| S_HEAT | `A_HeaterCtrl` (N), `A_Agitator` (N) | T3: `S_HEAT.T >= T#10m` to S_DRAIN. T_F2: `xFault` to S_ABORT |
| S_DRAIN | `A_OpenDrain` (N) | T4: `rLevel <= 5.0` to S_INIT. T_F3: `xFault` to S_ABORT |
| S_ABORT | `A_AllOff` (N), `A_Alarm` (N) | T5: `xResetCmd AND xHealthy` to S_INIT |

**Example: SFC chart in textual form**

```plaintext
INITIAL_STEP S_INIT:
    A_AllOff(N);
END_STEP

TRANSITION T1 FROM S_INIT TO S_FILL := xStartCmd AND xReady;
END_TRANSITION

STEP S_FILL:
    A_OpenInlet(N);
END_STEP

TRANSITION T2 FROM S_FILL TO S_HEAT := rLevel >= 80.0;
END_TRANSITION
TRANSITION T_F1 FROM S_FILL TO S_ABORT := xFault;
END_TRANSITION

STEP S_HEAT:
    A_HeaterCtrl(N);
    A_Agitator(N);
END_STEP

TRANSITION T3 FROM S_HEAT TO S_DRAIN := S_HEAT.T >= T#10m;
END_TRANSITION
TRANSITION T_F2 FROM S_HEAT TO S_ABORT := xFault;
END_TRANSITION

STEP S_DRAIN:
    A_OpenDrain(N);
END_STEP

TRANSITION T4 FROM S_DRAIN TO S_INIT := rLevel <= 5.0;
END_TRANSITION
TRANSITION T_F3 FROM S_DRAIN TO S_ABORT := xFault;
END_TRANSITION

STEP S_ABORT:
    A_AllOff(N);
    A_Alarm(N);
END_STEP

TRANSITION T5 FROM S_ABORT TO S_INIT := xResetCmd AND xHealthy;
END_TRANSITION
```

The block above follows the structure defined by IEC 61131-3 textual SFC, in simplified teaching syntax. Real textual SFC syntax (and its availability) varies by platform, so treat it as illustrative.

**Example: Action bodies and output gating in Structured Text**

```iecst
// Action bodies set command FLAGS only (internal Booleans)

// A_AllOff
xCmdInlet  := FALSE;
xCmdDrain  := FALSE;
xCmdHeater := FALSE;
xCmdAgit   := FALSE;

// A_OpenInlet
xCmdInlet := TRUE;

// A_HeaterCtrl (hysteresis control)
IF rTemp < (rTempSp - 1.0) THEN
    xCmdHeater := TRUE;
ELSIF rTemp > (rTempSp + 1.0) THEN
    xCmdHeater := FALSE;
END_IF

// A_Agitator
xCmdAgit := TRUE;

// A_OpenDrain
xCmdDrain := TRUE;

// ---- Output gating (outside the SFC, one writer per output) ----
xInletValve  := xCmdInlet  AND xInletIlkOk;
xDrainValve  := xCmdDrain  AND xDrainIlkOk;
xHeater      := xCmdHeater AND xHeaterIlkOk AND NOT xFault;
xAgitator    := xCmdAgit   AND xAgitIlkOk;
```

Because each flag is written by a step's N-qualified actions, a flag returns to its default only if some action clears it. A simple, robust approach is to **clear all command flags at the beginning of every scan** (in the code that runs before the SFC), so a flag stays TRUE only while an active step's action sets it. The tool's evaluation order between that clearing and the SFC actions must be confirmed. Alternatively, use the `A_AllOff` pattern above, or place a clear in each action.

**Output** (hand-derived execution trace, assuming a 100 ms scan, level rising 1 %/s during fill)

| Time | Active step | Transition fired | `xCmdInlet` | `xCmdHeater` | Note |
| --- | --- | --- | --- | --- | --- |
| 0 s | S_INIT | none | 0 | 0 | Idle |
| 5 s | S_INIT to S_FILL | T1 | 1 | 0 | Start and ready both TRUE |
| 80 s | S_FILL to S_HEAT | T2 | 0 | hysteresis | Level 80 %, inlet clears |
| 680 s | S_HEAT to S_DRAIN | T3 | 0 (drain 1) | 0 | 10 min soak elapsed |
| 755 s | S_DRAIN to S_INIT | T4 | 0 | 0 | Level 5 % |

---

### Branching Structures

Basic steps, transitions, and actions combine with **divergences and convergences**.

| Structure | Graphic | Behavior |
| --- | --- | --- |
| Sequence | Step, transition, step | Linear progression |
| Selection divergence (alternative) | Single horizontal line, a transition under each branch | One branch is chosen, whichever transition becomes TRUE |
| Selection convergence | Single line joining branches, each with a transition above | Rejoins into one step |
| Simultaneous divergence (parallel) | Double horizontal line | After one transition, all branches activate at the same time |
| Simultaneous convergence | Double line joining branches | The following transition is enabled only when **all** joined branch steps are active |
| Jump | Arrow to a named step | Skips or loops without drawing a long link |

```mermaid
flowchart TD
    A["S_PREP"] --> T1{"T1 recipe A?"}
    T1 -->|"alternative branch 1"| B1["S_MIX_A"]
    T1 -->|"alternative branch 2"| B2["S_MIX_B"]
    B1 --> J["S_CHECK"]
    B2 --> J
    J --> TP{"T_par start parallel"}
    TP --> P1["S_HEAT (branch 1)"]
    TP --> P2["S_AGITATE (branch 2)"]
    P1 --> TJ{"T_join: both done"}
    P2 --> TJ
    TJ --> E["S_DISCHARGE"]
```

**Rules for branches**

1. In a selection divergence, make transition conditions **mutually exclusive**. If more than one is TRUE, the tool resolves it by a defined or left-to-right priority, which varies by platform. Do not rely on it.
2. In a simultaneous branch, every branch must **reach its end step** before the convergence transition can fire. Use step flags or timeouts to avoid a branch that never completes.
3. Each simultaneous branch should handle its own faults and an abort path.
4. A selection divergence from a parallel branch back into the main flow must follow the structural rules of the standard (balanced structure), or the chart can deadlock or leave stray active steps. Many editors reject unbalanced structures.

---

### Step Time and Supervision

`stepname.T` supports dwell-time conditions and supervision.

| Use | Example |
| --- | --- |
| Soak time | `S_HEAT.T >= T#10m` |
| Timeout fault | `S_FILL.T >= T#5m AND rLevel < 80.0` leads to S_ABORT |
| Minimum dwell | `S_PURGE.T >= T#5s AND xPurgeOk` |
| Pacing | Delay between machine cycle steps |

$$T_{\text{timeout}} \ge T_{\text{normal,max}} + T_{\text{margin}}$$

Pick the timeout from the longest normal step duration plus a margin, not from the average. A timeout that is too tight causes nuisance aborts, and one that is too long delays fault response.

**Example: Supervised wait with feedback and timeout**

```iecst
// T_ok: valve confirmed open
xValveOpenFb

// T_timeout: valve did not confirm within allowed time
S_OPEN_VALVE.T >= T#8s AND NOT xValveOpenFb
```

The second transition leads to a fault step. The first leads to the next sequence step. When both are TRUE in one scan, make the order or exclusivity explicit.

---

### Manual, Reset, and Restart Handling

| Concern | Typical practice |
| --- | --- |
| Reset to initial | A reset flag or call forces the chart to the initial step. Many tools provide a flag (such as an SFC reset or initialization flag), but the name varies by platform |
| Hold / pause | Add a hold transition to a hold step, or gate step actions with a hold flag. Do not stop the scan |
| Manual stepping | Use an operator command as a transition condition (with edge detection and an enable) |
| Power-fail restart | Decide whether the chart is retentive. Resuming mid-sequence can restart outputs unexpectedly, so a documented policy is needed |
| Abort | All steps can transition to an abort step, which resets stored actions and requires an explicit reset |
| Mode change | Define the entry step for each mode, and clear actions when leaving a mode |

SFC state is **memory**, so process conditions and the chart can disagree after a restart, a force, an online change, or a manual intervention. A robust design includes a recovery path, such as a transition from any unexpected step back to a safe step, or a re-initialization procedure.

---

### Implementation Alternatives

Where SFC is not available, or a team prefers text, the same behavior can be built as a state machine.

**Example: Equivalent `CASE` state machine in ST**

```iecst
// iState: 0 = INIT, 1 = FILL, 2 = HEAT, 3 = DRAIN, 9 = ABORT
// tonSoak is called every scan, outside the CASE

tonSoak(IN := (iState = 2), PT := T#10m);

IF xFault AND iState <> 9 THEN
    iState := 9;
END_IF

CASE iState OF
    0: // INIT
        xCmdInlet := FALSE; xCmdDrain := FALSE; xCmdHeater := FALSE;
        IF xStartCmd AND xReady THEN iState := 1; END_IF

    1: // FILL
        xCmdInlet := TRUE;
        IF rLevel >= 80.0 THEN xCmdInlet := FALSE; iState := 2; END_IF

    2: // HEAT
        xCmdHeater := rTemp < rTempSp;
        IF tonSoak.Q THEN xCmdHeater := FALSE; iState := 3; END_IF

    3: // DRAIN
        xCmdDrain := TRUE;
        IF rLevel <= 5.0 THEN xCmdDrain := FALSE; iState := 0; END_IF

    9: // ABORT
        xCmdInlet := FALSE; xCmdDrain := FALSE; xCmdHeater := FALSE;
        IF xResetCmd AND xHealthy THEN iState := 0; END_IF
END_CASE
```

| Feature | SFC | `CASE` state machine |
| --- | --- | --- |
| Visual representation | Native, readable by operators and maintenance staff | Text only, unless documented separately |
| Parallel branches | Native | Needs several state variables |
| Qualifier semantics | Built in (N, S, L, D, P) | Hand-coded |
| Online monitoring of active step | Native highlight in most tools | Watch the state variable |
| Portability | Subject to vendor SFC support | Portable ST |
| Strictness | Evolution rules enforced by the runtime | Discipline of the programmer |

---

### Testing and Commissioning

1. **Walk the chart.** Force or simulate each transition condition in sequence, and check that exactly the expected step is active at each point.
2. **Check every action.** Confirm the output or flag state in each step, including after the step deactivates (stored actions, last-scan clean-up).
3. **Check every qualifier.** For L, D, SD, DS, and SL, test a step shorter and longer than the qualifier time.
4. **Test fault exits.** Trigger a fault in each step, and verify the abort step, output states, and reset path.
5. **Test timeouts.** Block the expected feedback, and confirm the timeout transition and alarm.
6. **Test simultaneous branches.** Complete the branches in each possible order, and verify the convergence.
7. **Test restart.** Cycle power in each step, and compare with the documented restart policy.
8. **Test reset and recovery.** Verify that the chart can return to the initial step from every step.
9. **Check single writers.** Use the tool's cross-reference to confirm every output has one writer.
10. **Record the results** with the version of the project and of the libraries.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Side effects inside a transition condition | Hidden state change, order-dependent behavior | Make conditions pure expressions |
| No timeout on a waiting step | The sequence hangs on a missing feedback | Add a timeout transition to a fault step |
| Stored action (S) never reset | Output stays on after abort or restart | Reset in the initial and abort steps |
| Two actions write the same output | Result depends on execution order | One writer per output, with flags and a gating layer |
| Selection branch conditions not exclusive | Unpredictable branch chosen | Make conditions mutually exclusive or define priority |
| Parallel branch with no completion path | The convergence never fires | Give each branch a defined end and a fault path |
| Using `.T` after the step ended | Value is platform-dependent | Read `.T` only while the step is active |
| Delay qualifier D on a short step | Action never starts | Compare step duration with qualifier time |
| Edge detector inside a skipped region | A missed edge | Call edge detectors every scan, outside the chart where needed |
| Unprotected restart | Outputs resume in an unexpected state | Define the retention policy and test it |
| Logic hidden in actions that reads another action's output | Hard-to-follow dependencies | Keep actions simple, pass data through named variables |
| Large, flat chart | Unreadable and hard to test | Split into sub-sequences or separate SFC POUs per phase |

---

### Vendor Considerations

Features and syntax vary by platform and version, so verify them in the manufacturer's documentation.

| Aspect | Siemens (S7-GRAPH, TIA Portal) | Rockwell (Studio 5000) | CODESYS |
| --- | --- | --- | --- |
| SFC availability | S7-GRAPH (separate language, specific block type) | SFC routine type | SFC as a POU implementation language |
| Step and transition model | Steps with interlock and supervision conditions, transitions with permanent instructions | Steps and transitions with action bodies and qualifiers | Steps, transitions, and actions with IEC qualifiers |
| Action language | Actions inside the step (S7-GRAPH syntax) | Structured Text for actions and transitions | ST, LD, FBD, and other languages |
| Step flags | Block-specific status data | `.X` and `.T`-style step tags | `.x` and `.t` per the standard (`SFCFlags` for control) |
| Qualifiers | S7-GRAPH uses its own action types | IEC-style qualifiers (N, S, R, L, D, P, and others) | N, S, R, L, D, P, SD, DS, SL |

---

### Standards and Related Frameworks

- **IEC 61131-3** defines the SFC language, its elements, evolution rules, and qualifiers.
- **IEC 60848 (GRAFCET)** defines the GRAFCET specification language from which SFC is derived, with its own graphical and semantic rules.
- **IEC 61512 / ISA-88** define batch control models (procedures, unit procedures, operations, phases) that are commonly implemented as SFC charts.
- **PLCopen coding guidelines** give naming and structure recommendations for SFC.
- **IEC 61508 and IEC 61511** apply where SFC logic implements safety functions, and may restrict language constructs and require additional verification.
- **ISA-5.2** gives binary logic diagram conventions used to specify interlocks that gate SFC outputs.

**Conclusion**

An SFC describes a sequence as steps (states), transitions (conditions that move control), and actions (qualified behavior performed while a step is active). Reliable charts use pure transition conditions, process-feedback transitions with timeouts and fault exits, qualifiers chosen deliberately with every stored action reset, a single writer per output through a flag-and-gating layer, and a defined behavior for restart, reset, and abort. Because SFC features, step flags, qualifier support, and evaluation order vary by vendor and version, confirm them in the platform documentation and test the sequence step by step.

**Related Topics**

- SFC branching: selection and simultaneous divergence/convergence structures
- Sequence design for batch control (ISA-88 phases and equipment modules)
- Action qualifiers and time-limited actions in depth
- Step supervision, timeouts, and fault handling patterns
- Abort, hold, and restart strategies for sequences
- Interlocking SFC outputs with permissive and trip logic
- Implementing SFC-style sequences with `CASE` state machines
- Hierarchical and sub-sequence SFC design
- Testing and simulation of sequential control logic
- GRAFCET (IEC 60848) modeling and its relation to SFC
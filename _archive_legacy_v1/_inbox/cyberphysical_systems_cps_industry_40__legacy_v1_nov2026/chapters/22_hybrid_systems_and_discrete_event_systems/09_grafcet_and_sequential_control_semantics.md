## GRAFCET and Sequential Control Semantics


### Overview

**GRAFCET** (GRAphe Fonctionnel de Commande des Étapes et Transitions) is a graphical specification language for the **sequential behavior of control systems**. It originated in France in the 1970s, was standardized as **IEC 60848** (the specification language for sequential function-chart-like descriptions), and was later revised and aligned with the international vocabulary of **IEC 60848:2013** (GRAFCET specification language for sequential control systems). It is closely related to, but distinct from, **Sequential Function Chart (SFC)** in IEC 61131-3, which is a *programming* language derived from GRAFCET. GRAFCET is a **specification** language: it describes *what* the control behavior must be, independent of implementation technology (PLC, relay logic, microcontroller, soft PLC, or IEC 61499 function blocks).

In Cyber-Physical Systems (CPS) and Industry 4.0, GRAFCET and its sequential semantics are used to:

- Specify the **sequential logic of machines and process units** (pick-and-place, packaging, batch steps, start-up and shutdown sequences)
- Provide a **vendor-neutral intermediate model** between functional requirements and PLC code (IEC 61131-3 SFC, Structured Text, Ladder)
- Structure **operating modes** (automatic, manual, error handling) through hierarchical and partial GRAFCETs
- Support **formal verification** by translating GRAFCET to automata, Petri nets, or timed automata
- Document behavior for **modular and reconfigurable production** (plug-and-produce modules each with a GRAFCET interface)
- Serve as a basis for **model-based and automated code generation** and virtual commissioning with digital twins

**Key Points**

- GRAFCET describes **steps** (states, active or inactive), **transitions** (with **receptivities**, i.e., Boolean/temporal conditions), and **actions** associated with steps.
- Its semantics is **synchronous and event-driven at the level of evaluation cycles**: all firable transitions fire *simultaneously*, then step activity and outputs are updated.
- It is related to **safe (1-bounded) interpreted Petri nets**, but with distinct rules (for example, evaluation order, forcing orders, and stored versus continuous actions).
- GRAFCET (IEC 60848) is a specification language, whereas SFC (IEC 61131-3) is a PLC programming language with its own implementation-oriented semantics; the two differ in important details.

---

### Basic Elements

#### Steps

A **step** is a stable state of the sequential behavior. It is drawn as a square with a number (or name). At any time, a step is either **active** or **inactive**.

| Step type | Notation | Meaning |
| --- | --- | --- |
| **Initial step** | Double-bordered square | Active at initialization |
| **Ordinary step** | Single-bordered square | Inactive at initialization |
| **Enclosing / macro step** | Square with a $\ast$ or double bars (macro-step) | Represents an expansion (sub-GRAFCET) |

The **step variable** $X_i$ (or $X_{\text{name}}$) is a Boolean that is `TRUE` while step $i$ is active. $X_i$ can be used in transition conditions and action conditions, which is how steps are cross-referenced.

#### Transitions and Receptivities

A **transition** connects steps and is drawn as a short horizontal bar. It carries a **receptivity** $R$, a Boolean expression of:

- Input variables (sensor states)
- Step variables ($X_i$)
- **Edge events**: rising edge $\uparrow a$, falling edge $\downarrow a$
- **Temporal conditions**: $t_1/X_i/t_2$ (the delay $t_1$ elapsed since step $i$ became active), written for example as `5s/X3`
- Counters and comparisons (for example, `[#parts >= 10]`)
- Combinations via AND ($\cdot$), OR ($+$), NOT ($\overline{\ \ }$)

A transition is **enabled** if all of its immediately preceding steps are active. An enabled transition is **fireable (clearable)** if its receptivity is true. A fireable transition **must fire** (the "firing is mandatory" rule; there is no optional firing).

#### Firing Rule (Transition Clearing)

When a transition is **cleared (fires)**:

1. All its immediately preceding steps are **deactivated**.
2. All its immediately following steps are **activated**.

$$\text{Enabled}(T)=\bigwedge_{s\in{}^\bullet T}X_s,\qquad \text{Cleared}(T)=\text{Enabled}(T)\wedge R_T$$

Several transitions that are simultaneously fireable are cleared **simultaneously** (synchronous semantics), after which the new set of active steps determines the situation. If a step is both deactivated and activated by simultaneously cleared transitions, it **remains active**.

#### Actions and Outputs

Actions (outputs) are associated with steps via **action boxes** and are of two main kinds:

| Action type | Meaning |
| --- | --- |
| **Continuous action** | The output variable holds its assigned value **only while** the associated step is active (and any condition is true) |
| **Stored action** | The assignment is performed on a specific event (activation, deactivation, or an event $\uparrow a$) and **persists** until another assignment overrides it |

**Conditional actions** attach a condition $C$ to an action: the assignment is effective only while $X_i\cdot C$ is true.

**Forcing and stored actions on events (IEC 60848 notation):**

- **Assignment on activation** $\uparrow X_i$: executed once when step $i$ becomes active
- **Assignment on deactivation** $\downarrow X_i$: executed once when step $i$ becomes inactive
- **Assignment on event** $\uparrow a$ (while the step is active): executed on an edge of an input variable
- **Delayed and limited actions**: `D` (delayed activation), `L` (time-limited), analogous to timer-based qualifiers

For a continuous action on variable $Q$ with a single contributing step $i$:

$$Q=X_i\cdot C$$

For a variable with multiple contributing steps, the output is the **logical OR** of the conditions of all continuous actions assigning `TRUE` (for Boolean variables, the "assign 1" rule); conflicts between different assigned values must be avoided by the specifier or resolved by explicit priorities.

---

### Structures

#### Sequence, Selection, and Parallelism

| Structure | Description | Semantics |
| --- | --- | --- |
| **Linear sequence** | Step → transition → step … | One active step at a time |
| **Divergence (OR / selection)** | One step followed by several transitions, each leading to a different branch | One branch is chosen when its receptivity is true; **mutual exclusivity** should be ensured by receptivities (or by explicit priority conditions) |
| **Convergence (OR)** | Multiple branches rejoin before a single step | No synchronization needed |
| **AND divergence (parallelism)** | Double horizontal line after a single transition | After the transition fires, all parallel branches are activated simultaneously |
| **AND convergence (synchronization)** | Double horizontal line before a single transition | The transition is enabled only when **all** preceding steps are active (rendezvous) |
| **Loop / jump** | Arrow back to an earlier step | Cyclic operation |

Selection divergence with overlapping receptivities causes **nondeterminism** in the specification: the standard requires receptivities to be defined so that conflicts do not occur (or an explicit priority is specified in the receptivity, for example $R_1\cdot\overline{R_2}$).

#### Hierarchical Structuring

| Mechanism | Description |
| --- | --- |
| **Partial GRAFCET** | A sub-sequence of the overall specification, handled as a unit; may be forced as a whole |
| **Macro-step** | A step that stands for a complete GRAFCET with an *input step* and an *output step*; the macro-step is active while its expansion is not finished |
| **Enclosing step** | A step that encloses a set of **enclosed steps** (a sub-GRAFCET); the enclosed steps are active only while the enclosing step is active, and activation of the enclosing step triggers the enclosed initial steps |
| **Forcing order** | A command from one (partial) GRAFCET that **imposes** a specific situation on another, bypassing normal transitions |
| **Gradual / simultaneous forcing** | Forcing to a given step set (for example, `GRAFCET 2 { 0 }` forces the initial situation) |

**Forcing orders** are the key mechanism for **operating modes and emergency handling**: a "Safety/Mode" GRAFCET forces a "Production" GRAFCET into a defined situation (for example, the stop state) and forces it back to a restart situation. A forcing order has **priority over normal transition clearing** while it is asserted.

#### Hierarchy Diagram

```mermaid
flowchart TD
    M[Mode GRAFCET: Stop, Auto, Manual, Emergency] -- "forcing order {init}" --> P[Production GRAFCET: sequence of machine steps]
    M -- "forcing order {stop situation}" --> P
    E[Error GRAFCET: fault detection and acknowledge] -- "forcing order" --> P
    P -- "step variables X_i" --> D[Diagnostics and HMI]
    P -- "continuous and stored actions" --> A[Actuators and outputs]
    S[Sensors and inputs] --> P
```

---

### Formal Evaluation Semantics

#### Evaluation Cycle

The standard defines GRAFCET's behavior through an **evaluation cycle** (conceptually instantaneous) that consists of ordered phases. A common formulation:

1. **Collect inputs**: sample all input variables and compute edge detections relative to the previous cycle.
2. **Determine firable transitions** (receptivity true and transition enabled).
3. **Forcing orders** evaluated; they take precedence over normal clearing for the controlled partial GRAFCETs.
4. **Clear all firable transitions simultaneously** (deactivate preceding steps, activate following steps), producing a new situation.
5. **Evaluate actions** (continuous, stored, event-triggered) for the new situation, updating outputs and internal variables.
6. **Stabilization**: if internal variable updates make further transitions firable (because receptivities depend on internal variables or step variables), repeat the evaluation until a **stable situation** is reached (no further transition is firable) or a loop is detected.

A **situation** is the set of active steps (a "marking"). The behavior is a sequence of situations; the transition from one to the next is a **clearing of one or more transitions simultaneously**.

#### Stability and the Single Clearing Rule

A **stable situation** is one in which no transition is firable. Between two external changes (input variable changes or timer expiry), GRAFCET evolves through a sequence of **unstable situations** until reaching a stable one; internal events (such as stored assignments or step-variable-dependent receptivities) can produce multiple consecutive clearings within what is semantically one instant. The specification must avoid **infinite unstable evolution** (a loop of instantaneous clearings, analogous to Zeno-like cycling at zero time), for example by never defining a closed loop of transitions with receptivities that remain `TRUE` independent of any step-duration or input event.

$$\text{Situation}_{k+1}=\big(\text{Situation}_k\setminus\textstyle\bigcup_{T\ \text{cleared}}{}^\bullet T\big)\ \cup\ \bigcup_{T\ \text{cleared}}T^\bullet$$

(with the convention that a step both deactivated and reactivated in the same clearing remains active.)

#### Correspondence with Petri Nets

A GRAFCET without hierarchy, forcing, or stored-action subtleties corresponds to a **safe (1-bounded) interpreted Petri net**:

| GRAFCET | Petri net |
| --- | --- |
| Step | Place (token = active) |
| Transition | Transition |
| Receptivity | Guard (condition on inputs/events/timers) |
| Initial step | Initially marked place |
| AND divergence / convergence | Fork / join transitions |
| Simultaneous clearing of all firable transitions | **Maximal-step semantics** (all enabled and condition-true transitions fire together), unlike the interleaving semantics of ordinary Petri nets |

The **maximal-step (synchronous) firing rule** is the principal semantic difference from classical interleaving Petri net analysis; verification tools must model it explicitly (for example, by computing steps as maximal sets of conflict-free simultaneously firable transitions, with priorities for conflicts).

[Inference] When selection branches have non-exclusive receptivities, the standard's conflict-avoidance requirement means the specification is considered ill-formed rather than nondeterministic in a useful sense; verification should flag such cases.

---

### Timing and Events

#### Temporal Conditions

- $t_1/X_i/t_2$: true $t_1$ after step $i$ became active, and for $t_2$ after... (the general form defines a delay and a retention time). The common usage is the **delay form** `t/X_i`: becomes true after $t$ time units of continuous activity of step $i$.
- **Timers restart** when the associated step is reactivated, which is the typical behavior of the `t/X_i` form (specified by the semantics of step activity duration).

#### Edge Detection

Rising edge $\uparrow a$ is true for exactly one evaluation cycle when $a$ changes from 0 to 1; falling edge $\downarrow a$ likewise. In a real PLC, edge detection compares the current scan input with the previous scan's stored value, so **two edges within one scan cycle can be lost**; the specification should state the assumed input event model (and the implementation should guarantee debouncing and a scan-time shorter than the minimum event spacing).

#### Event vs Level Receptivities

A receptivity that is purely level-based (for example, a sensor value) may be true the instant the transition becomes enabled and fire immediately; an edge-based receptivity requires a *new* event after enabling. This distinction explains many differences between a "same-looking" GRAFCET and its PLC implementation.

---

### Actions in Detail

#### Continuous Actions

Continuous action on output $Q$ in step $i$ with condition $C$:

$$Q=X_i\cdot C$$

The output is effective only while the step is active and $C$ is true. If several steps assign the same Boolean output, $Q=\sum_j X_j\cdot C_j$ (OR). This is often how a valve or motor command is specified as active across multiple steps.

#### Stored Actions

A stored action assigns a value to a variable at an event and **keeps it** until changed:

| Notation | Event | Effect |
| --- | --- | --- |
| $\uparrow X_i$ then $V:=v$ | On activation of step $i$ | $V$ takes value $v$ and persists |
| $\downarrow X_i$ then $V:=v$ | On deactivation of step $i$ | Assignment at exit |
| $\uparrow a$ then $V:=v$ (while step $i$ active) | On input edge | Event-driven assignment |

Counter updates (`C := C + 1`) are typically stored actions on activation of a step, executed once per activation.

#### Action Conflicts and Output Ownership

If two active steps in parallel branches assign **different values** to the same variable, behavior is ambiguous (a **write conflict**). Good practice: assign each output from a single sequence (single-writer principle), or combine outputs through an explicit coordination step.

---

### Operating Modes and Forcing

#### Typical Mode Architecture

A well-structured machine specification separates:

1. **Mode/Supervisory GRAFCET** (for example, states: Stopped, Initialization, Automatic, Manual, Emergency Stop, Error)
2. **Production GRAFCET(s)** (the machine sequence)
3. **Auxiliary GRAFCETs** (initialization, cycle-end, fault acknowledgement)

The supervisory GRAFCET uses **forcing orders** to command the production GRAFCET into states such as "initial situation," "frozen" (freeze order, which holds the current situation), or "stop position." This corresponds to concepts in **GEMMA** (Guide d'Étude des Modes de Marche et d'Arrêt), a French methodology that classifies machine run and stop modes (A: stop procedures, F: run procedures, D: failure procedures) and maps naturally onto a Mode GRAFCET.

| Forcing type | Effect |
| --- | --- |
| **Force to a specific situation** | Imposes a defined set of active steps |
| **Freeze (maintain)** | Holds the current situation; no transition clearing in the partial GRAFCET |
| **Force to initial** | Returns to the initial situation (restart) |

#### Error Handling Patterns

- **Fault-detection GRAFCET** continuously evaluates fault conditions and, when one occurs, forces the production GRAFCET to a safe situation.
- **Return-to-sequence** after fault repair uses a separate recovery GRAFCET or a stored-state pattern (store the last active step and force back to it when safe).
- Safety functions that must be independent of the control sequence are implemented in a separate **safety-rated** system (for example, safety PLC, STO functions), not only in GRAFCET.

---

### Relationship to IEC 61131-3 SFC

| Aspect | GRAFCET (IEC 60848) | SFC (IEC 61131-3) |
| --- | --- | --- |
| Purpose | **Specification** language, implementation-independent | **Programming** language for PLCs |
| Semantics | Synchronous; all firable transitions clear simultaneously; stable-situation evaluation | Implementation-defined details; transitions evaluated in a defined order within the scan; token-based step activation |
| Actions | Continuous and stored actions with event-based notation | **Action blocks with qualifiers** (N, S, R, L, D, P, SD, DS, SL) |
| Hierarchy | Partial GRAFCET, macro-steps, enclosing steps, forcing orders | Action blocks can call SFC; subcharts via implementation-specific mechanisms |
| Forcing | Native forcing orders | Typically implemented by vendor extensions or external logic |
| Timing | Temporal conditions $t/X_i$ | Step timers `step.T`, timer function blocks in transitions |

[Inference] Because the two languages differ in evaluation semantics and in the available constructs, a GRAFCET specification is usually **translated** (manually or by code generation) into SFC, Structured Text, or Ladder, and the translation should be validated against the specification (for example, by simulation or model checking).

**SFC action qualifiers (IEC 61131-3):**

| Qualifier | Meaning |
| --- | --- |
| **N** | Non-stored (active while step active) |
| **S / R** | Set (stored) / Reset |
| **L** | Time-limited |
| **D** | Time-delayed |
| **P** | Pulse (on step activation) |
| **SD / DS / SL** | Stored and delayed / delayed and stored / stored and limited |

---

### Implementation in PLC Code

#### Direct Translation Pattern (Structured Text)

A robust implementation separates **(1) input conditioning, (2) transition evaluation, (3) step update, (4) action output** within one scan, with a stable-situation iteration if needed.



```
(* Step memory: X0 initial, X1..X3 sequence *)
VAR
    X : ARRAY[0..3] OF BOOL;      (* step variables *)
    init_done : BOOL;
    T1, T2, T3 : BOOL;            (* transition clear flags *)
    tmr_s2 : TON;                 (* timer for 5 s / X2 *)
    start_edge : R_TRIG;
END_VAR

(* 0. Initialization on first scan *)
IF NOT init_done THEN
    X[0] := TRUE; X[1] := FALSE; X[2] := FALSE; X[3] := FALSE;
    init_done := TRUE;
END_IF;

(* 1. Input conditioning *)
start_edge(CLK := start_btn);
tmr_s2(IN := X[2], PT := T#5s);

(* 2. Evaluate all transitions on the CURRENT situation (synchronous semantics) *)
T1 := X[0] AND start_edge.Q AND part_present;
T2 := X[1] AND clamp_closed;
T3 := X[2] AND tmr_s2.Q;
T4 := X[3] AND at_home;

(* 3. Update all steps simultaneously using the cleared-transition flags *)
X[0] := (X[0] AND NOT T1) OR T4;
X[1] := (X[1] AND NOT T2) OR T1;
X[2] := (X[2] AND NOT T3) OR T2;
X[3] := (X[3] AND NOT T4) OR T3;

(* 4. Actions (continuous): outputs depend on the NEW situation *)
clamp_cmd   := X[1];
press_cmd   := X[2];
retract_cmd := X[3];
```

Computing all transition flags from the same snapshot of $X$ before updating any step reproduces the **simultaneous clearing** rule; updating steps in place sequentially (a common mistake) lets a token **run through several steps in one scan**, which differs from the specified behavior.

#### Implementation Concerns

- **One-step-per-scan vs stabilization**: Specification may require multiple clearings within an instant; decide whether to iterate evaluation until stable (with a loop bound) or accept one clearing per scan and ensure the scan period is negligible.
- **Edge events**: Use rising/falling edge function blocks on conditioned (debounced) inputs.
- **Output ownership**: Write each output from one location, to avoid last-writer-wins effects.
- **Initialization and restart**: Ensure that exactly the initial steps are active after power-up or after a forcing order; avoid dead (no active step) or duplicated tokens.
- **Safety**: Safety interlocks should not depend solely on the sequence logic.
- **Verification**: Compare the implementation against the GRAFCET with simulation and, where feasible, formal verification.

#### Using Standard Languages and Tools

| Tool/standard | Role |
| --- | --- |
| **IEC 61131-3 SFC, ST, LD** | Target implementation languages |
| **IEC 61499 function blocks** | Distributed implementation; the **ECC (Execution Control Chart)** of a basic function block resembles a state machine |
| **CODESYS, TIA Portal (S7-GRAPH), TwinCAT, Studio 5000** | Environments with SFC/GRAPH support |
| **GRAFCET editors/simulators (for example, tools for IEC 60848 modeling)** | Specification and simulation; availability varies |
| **Petri net / model-checking tools (TINA, UPPAAL, nuXmv, PNML-based tools)** | Verification after translation |

[Unverified] Specific tool names, vendor SFC dialects, and feature support (for example, partial support for forcing orders or macro-steps) change across versions; consult each tool's current documentation.

---

### Verification and Analysis

#### Translation to Formal Models

| Target model | Use |
| --- | --- |
| **Safe Petri net (maximal-step semantics)** | Reachability, deadlock, boundedness |
| **Finite automaton / Kripke structure** | LTL/CTL model checking (nuXmv, SPIN) |
| **Timed automata** | Temporal conditions $t/X_i$; real-time properties (UPPAAL) |
| **Synchronous languages (Lustre, Esterel, SCADE)** | Natural fit for synchronous evaluation semantics; compilation to verified code |
| **Supervisory-control plant/spec models** | Combine GRAFCET sequences with supervisors synthesized from safety requirements |

#### Typical Properties

| Property | Formulation |
| --- | --- |
| **Safety (mutual exclusion of outputs)** | $\square\,\neg(\text{valve\_open}\wedge\text{valve\_close})$ |
| **Interlock** | $\square\,(X_{\text{press}}\rightarrow\text{guard\_closed})$ |
| **Reachability of all steps** | Each step is active in some reachable situation (no dead steps) |
| **Absence of deadlock** | Always a firable transition eventually, or a legitimate stable waiting situation |
| **Cyclic liveness** | $\square\,\Diamond\,X_0$ (the sequence returns to the initial step) |
| **Single-token consistency** | In a linear sequence, exactly one step active ($\sum X_i=1$) |
| **Bounded response** | After start request, the cycle completes within $T$ time units (timed verification) |

**Structural checks specific to GRAFCET:**

- Non-exclusive selection branches (ambiguous conflict)
- Unreachable steps or transitions (dead branches)
- Parallel branches that do not resynchronize (accumulating or lost tokens)
- Closed loops of instantaneous transitions (unbounded unstable evolution)
- Conflicting writes to one output from simultaneously active steps

**Example (Python: step-semantics simulator with simultaneous clearing)**

```python
from dataclasses import dataclass, field

@dataclass
class Grafcet:
    steps: set                     # all step names
    init: set                      # initially active steps
    transitions: list              # (name, preset set, postset set, receptivity(fn(state)->bool))
    active: set = field(default_factory=set)

    def __post_init__(self):
        self.active = set(self.init)

    def cycle(self, inputs, max_stabilize=20):
        """One evaluation cycle: clear all firable transitions simultaneously,
        repeat until a stable situation is reached (or the bound is hit)."""
        history = []
        for _ in range(max_stabilize):
            state = {**inputs, **{f"X_{s}": (s in self.active) for s in self.steps}}
            firable = [t for t in self.transitions
                       if t[1] <= self.active and t[3](state)]
            if not firable:
                return self.active, history          # stable situation
            deact = set().union(*[t[1] for t in firable])
            act = set().union(*[t[2] for t in firable])
            self.active = (self.active - deact) | act   # step reactivated in same clearing stays active
            history.append([t[0] for t in firable])
        raise RuntimeError("Unstable evolution: possible infinite instantaneous loop")

g = Grafcet(
    steps={"S0", "S1", "S2", "S3"},
    init={"S0"},
    transitions=[
        ("T1", {"S0"}, {"S1"}, lambda s: s["start"] and s["part"]),
        ("T2", {"S1"}, {"S2"}, lambda s: s["clamped"]),
        ("T3", {"S2"}, {"S3"}, lambda s: s["pressed"]),
        ("T4", {"S3"}, {"S0"}, lambda s: s["home"]),
    ],
)

inputs = dict(start=True, part=True, clamped=False, pressed=False, home=False)
print("After start:", sorted(g.cycle(inputs)[0]))
inputs.update(clamped=True)
print("After clamp:", sorted(g.cycle(inputs)[0]))
inputs.update(pressed=True)
print("After press:", sorted(g.cycle(inputs)[0]))
inputs.update(home=True)
print("After home :", sorted(g.cycle(inputs)[0]))
```

**Output**

Qualitative expectation (behavior follows the simplified semantics coded above): the active set evolves `S0 → S1 → S2 → S3 → S0` as the corresponding inputs become true, each cycle clearing exactly the firable transitions simultaneously. If receptivities of consecutive transitions were all `True` with no waiting condition, the evaluation would continue within one cycle until the stabilization bound raises an error, illustrating the unstable-loop hazard. This is a conceptual simulator that omits temporal conditions, edge events, forcing orders, and stored-action semantics.

---

### Worked Example: Pick-and-Press Cell

**Description.** A part is detected, a clamp closes, a press cycles down and up for 5 s, the clamp opens, and the cell returns to the start. A mode GRAFCET can force the production GRAFCET to the initial situation on emergency stop.

| Step | Action | Transition to next | Receptivity |
| --- | --- | --- | --- |
| **X0 (initial)** | None (idle) | T1 | $\uparrow\text{start}\cdot\text{part\_present}$ |
| **X1 Clamp** | Continuous: `clamp_cmd` | T2 | `clamp_closed` |
| **X2 Press** | Continuous: `press_down` | T3 | `5s/X2` |
| **X3 Retract** | Continuous: `press_up` | T4 | `press_at_top` |
| **X4 Release** | Stored on exit: `clamp_cmd := 0` (or continuous clamp removed) | T5 | `clamp_open` |
| back to X0 |  |  |  |

```mermaid
stateDiagram-v2
    [*] --> X0
    X0 --> X1 : T1 start_edge AND part_present
    X1 --> X2 : T2 clamp_closed
    X2 --> X3 : T3 5s after X2 active
    X3 --> X4 : T4 press_at_top
    X4 --> X0 : T5 clamp_open
    note right of X1
        continuous: clamp_cmd = X1
    end note
    note right of X2
        continuous: press_down = X2
    end note
    note right of X3
        continuous: press_up = X3
    end note
```

**Mode interaction.** A mode GRAFCET with steps `Run` and `E-Stop` asserts a forcing order `Production{X0}` while in `E-Stop`; because the forcing has priority over normal clearing, the production GRAFCET remains in X0 (all actions inactive) until the order is released, after which the cell restarts normally. Whether the cell should instead hold its current situation (freeze) depends on safety analysis; releasing outputs on stop is typically specified separately and independent of sequence logic.

---

### Illustration: Evaluation Cycle and Simultaneous Clearing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">GRAFCET Evaluation Cycle (svg_diagram)</text>

<rect x="30" y="50" width="120" height="50" fill="#cfe3f5" stroke="#1f77b4" stroke-width="2" />
<text x="90" y="72" text-anchor="middle" font-weight="bold">1. Inputs</text>
<text x="90" y="90" text-anchor="middle">sample, edges</text>
<rect x="180" y="50" width="130" height="50" fill="#e0f0e0" stroke="#2ca02c" stroke-width="2" />
<text x="245" y="72" text-anchor="middle" font-weight="bold">2. Firable T</text>
<text x="245" y="90" text-anchor="middle">enabled AND R true</text>
<rect x="340" y="50" width="130" height="50" fill="#ffe0b3" stroke="#ff7f0e" stroke-width="2" />
<text x="405" y="72" text-anchor="middle" font-weight="bold">3. Forcing</text>
<text x="405" y="90" text-anchor="middle">priority orders</text>
<rect x="500" y="50" width="110" height="50" fill="#f0d9f0" stroke="#9467bd" stroke-width="2" />
<text x="555" y="72" text-anchor="middle" font-weight="bold">4. Clear</text>
<text x="555" y="90" text-anchor="middle">all at once</text>

<line x1="150" y1="75" x2="180" y2="75" stroke="#444" stroke-width="2" />
<polygon points="180,75 172,70 172,80" fill="#444" />
<line x1="310" y1="75" x2="340" y2="75" stroke="#444" stroke-width="2" />
<polygon points="340,75 332,70 332,80" fill="#444" />
<line x1="470" y1="75" x2="500" y2="75" stroke="#444" stroke-width="2" />
<polygon points="500,75 492,70 492,80" fill="#444" />

<rect x="340" y="150" width="130" height="50" fill="#fdf1dc" stroke="#ff7f0e" stroke-width="2" />
<text x="405" y="172" text-anchor="middle" font-weight="bold">5. Actions</text>
<text x="405" y="190" text-anchor="middle">update outputs</text>
<rect x="180" y="150" width="130" height="50" fill="#fbe3e3" stroke="#d62728" stroke-width="2" />
<text x="245" y="172" text-anchor="middle" font-weight="bold">6. Stable?</text>
<text x="245" y="190" text-anchor="middle">else repeat 2-5</text>
<line x1="555" y1="100" x2="555" y2="175" stroke="#444" stroke-width="2" />
<line x1="555" y1="175" x2="470" y2="175" stroke="#444" stroke-width="2" />
<polygon points="470,175 478,170 478,180" fill="#444" />
<line x1="340" y1="175" x2="310" y2="175" stroke="#444" stroke-width="2" />
<polygon points="310,175 318,170 318,180" fill="#444" />

<path d="M 245 150 C 245 120, 245 115, 245 100" fill="none" stroke="#d62728" stroke-width="2" stroke-dasharray="5,4" />
<polygon points="245,100 240,108 250,108" fill="#d62728" />
<text x="300" y="130" fill="#d62728">not stable: re-evaluate</text>

<line x1="245" y1="200" x2="245" y2="250" stroke="#444" stroke-width="2" />
<polygon points="245,250 240,242 250,242" fill="#444" />
<text x="245" y="270" text-anchor="middle">Stable situation: wait for next input change</text>
<text x="320" y="310" text-anchor="middle" fill="#555">Simultaneous clearing: compute all firable transitions on one snapshot, then update steps.</text>
</svg>

---

### Workflow for Sequential Control Design with GRAFCET

```mermaid
flowchart TD
    A[Collect functional requirements and I/O list] --> B[Define operating modes, e.g., GEMMA-style]
    B --> C[Specify Mode GRAFCET and Production GRAFCET structure]
    C --> D[Define steps, transitions, receptivities, actions]
    D --> E[Check structure: exclusive selections, resynchronized parallels, single-writer outputs]
    E --> F[Simulate specification against scenarios]
    F --> G{Formal verification needed?}
    G -- Yes --> H[Translate to Petri net, automaton, or timed automaton and model-check]
    G -- No --> I[Review with domain experts]
    H --> I
    I --> J[Generate or write IEC 61131-3 code with explicit scan semantics]
    J --> K[Test in simulation, virtual commissioning, then hardware-in-the-loop]
    K --> L[Maintain: update spec, regenerate or re-verify code]
```

---

### Industry 4.0 Application Contexts

- **Modular production (plug-and-produce)**: Each module exposes a GRAFCET-style state interface; the module's sequence is specified once and reused. Interfaces such as the **Module Type Package (MTP, VDI/VDE/NAMUR 2658)** describe module services whose state machines (for example, the PackML-style or MTP service state model) are conceptually similar to hierarchical GRAFCET modes.
- **PackML and ISA-88**: PackML state models (Idle, Starting, Execute, Held, Stopping, Aborted, and others) correspond to a **Mode/state GRAFCET**; ISA-88 recipe procedures (phases, operations, unit procedures) map to hierarchical sequential structure.
- **Virtual commissioning and digital twins**: GRAFCET specifications are executed against plant simulation models to validate sequences before commissioning.
- **Model-based code generation**: GRAFCET models are transformed into IEC 61131-3 or IEC 61499 code, preserving the specified semantics.
- **Reconfigurable manufacturing**: Replacing a station modifies one partial GRAFCET; forcing orders and interface variables isolate the change.
- **Automatic quality and traceability**: Step variables serve as events for MES/OPC UA reporting (for example, cycle-start/complete events and cycle times).
- **Safety integration**: GRAFCET specifies functional sequences; safety logic (emergency stop, safe torque off, light curtains) is implemented in certified safety controllers, with GRAFCET acting only on the non-safety-critical sequencing.
- **Process and batch industries**: Start-up/shutdown, cleaning-in-place, and batch phase sequences expressed as GRAFCETs with temporal and event transitions.

---

### Common Pitfalls

- **Confusing GRAFCET with SFC**: The semantics differ (synchronous clearing, forcing orders, evaluation of stored actions); a direct visual copy into an SFC editor may not preserve behavior.
- **Sequential in-place updates in code**: Updating steps one by one lets activity propagate through several steps in one scan; compute all transition flags first, then update steps.
- **Non-exclusive selection receptivities**: Branches that can both be true produce ambiguous or nondeterministic behavior; add priority terms (for example, $R_1\cdot\overline{R_2}$).
- **Unsynchronized parallel branches**: Missing AND convergence leaves orphan tokens and "ghost" active steps.
- **Instantaneous loops**: A cycle of transitions that are always firable leads to unstable evolution; require an input event, a timer, or a waiting step.
- **Output write conflicts**: Multiple steps writing different values to one output create last-writer-wins behavior; use single-writer outputs.
- **Using level-sensitive conditions where edges are intended**: A sensor already true when a step activates can cause an immediate transition; use edge conditions or a waiting step when needed.
- **Timers that do not restart**: Temporal conditions must restart on step reactivation; verify the implemented timer reset behavior.
- **Missing or incorrect initialization**: After power-up or a forcing order, ensure exactly the intended set of steps is active.
- **Ignoring scan-cycle effects**: Lost edges, input jitter, and simultaneous events differ from the idealized instantaneous model; define the event assumptions and debounce inputs.
- **Embedding safety only in the sequence**: Safety functions require independent, certified implementation and verification; the sequence logic alone is insufficient.
- **Over-large flat charts**: Without hierarchy (partial GRAFCETs, macro-steps), specifications become unreadable; structure by mode and function.
- **Skipping verification after translation**: Correct specifications can be mistranslated; test and, where possible, formally check the generated code against the specification.

---

### Design Checklist

1. List inputs, outputs, and operating modes; determine which behaviors belong to mode management versus production sequences.
2. Draft the **Mode GRAFCET** (stop, initialization, automatic, manual, emergency, error) and define the forcing orders it issues.
3. Draft one **Production GRAFCET** per independent sequence; use macro-steps or enclosing steps for repeated sub-sequences.
4. For every transition, write an explicit receptivity (level, edge, or temporal) and ensure selection branches are mutually exclusive.
5. Pair every AND divergence with a matching AND convergence; verify token consistency.
6. Assign each output to a single sequence; document continuous versus stored actions and reset conditions for stored assignments.
7. Check for instantaneous loops and ensure a waiting condition exists on every cycle.
8. Specify initialization, restart, and fault-recovery situations explicitly, including what happens to outputs on stop.
9. Simulate with normal, fault, and edge-case scenarios; where needed, translate to a formal model and check safety, deadlock-freedom, and bounded-response properties.
10. Implement with explicit synchronous evaluation semantics, test via virtual commissioning and hardware-in-the-loop, and keep the specification and code synchronized under change management.

---

**Conclusion**

GRAFCET is a specification language for sequential control built on steps, transitions with receptivities, and actions, with synchronous semantics in which all firable transitions clear simultaneously and evaluation repeats until a stable situation is reached. Hierarchy (partial GRAFCETs, macro-steps, enclosing steps) and forcing orders support operating modes, emergency handling, and modular design, while its close relationship to safe interpreted Petri nets enables formal analysis. It differs from IEC 61131-3 SFC in purpose and in evaluation details, so translation to PLC code must preserve simultaneous clearing, edge and timing behavior, and output ownership. In CPS and Industry 4.0, GRAFCET supports vendor-neutral specification, modular and reconfigurable production, virtual commissioning, and code generation, with safety functions kept in certified, independent implementations. Exact notation details, tool support, and implementation behavior vary by standard edition, tool, and platform, so consult the current standard and tool documentation.

**Next Steps**

- Specify a pick-and-press cell as a Production GRAFCET plus a Mode GRAFCET with forcing orders, then implement it in Structured Text using the snapshot-then-update pattern.
- Translate the same GRAFCET into a safe Petri net with maximal-step semantics and check deadlock-freedom and cyclic liveness in a model checker.
- Add temporal conditions and verify a bounded-response property with a timed-automata model.
- Compare the behavior of an equivalent IEC 61131-3 SFC against the GRAFCET specification on the same input scenarios and document any divergences.
- Map a PackML-style state model onto a hierarchical GRAFCET and generate the corresponding PLC skeleton.

**Related Topics**

- Petri Net Analysis and Control
- Supervisory Control Theory
- Discrete Event System Theory
- IEC 61131-3 Sequential Function Chart and Structured Text
- IEC 61499 Function Blocks and Execution Control Charts
- GEMMA Operating Mode Methodology
- PackML and ISA-88 State Models
- Synchronous Languages (Lustre, Esterel, SCADE)
- Timed Automata and Real-Time Verification
- Virtual Commissioning and Digital Twins
- Module Type Package (MTP) and Modular Automation
- Formal Verification of PLC Programs
- Model-Based Code Generation for Automation
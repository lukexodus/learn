## SFC Versus State Machine Approaches


### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. A **step** is a state that is either active or inactive. A **transition** is a Boolean condition that passes control from its preceding steps to its following steps. An **action** is the logic attached to a step through a qualifier such as `N` (non-stored), `S` (set), or `P1` (pulse on activation). Each step also exposes an implicit flag `StepName.X` (active) and an elapsed-time variable `StepName.T`.

A **state machine** (finite state machine, FSM) is a model in which a system is always in exactly one of a finite set of states. Inputs cause transitions between states, and outputs depend on the current state, on the inputs, or on both. In PLC programs, state machines are usually written by hand in Structured Text (a `CASE` statement over an enumeration), in Ladder Diagram (one latch bit per state), or in Function Block Diagram.

Both approaches model sequential behavior, and many programs could be written either way. The practical question is which one fits the problem, the team, and the target platform. This reference covers the formal models behind each approach, their structural differences, implementation patterns, state-count growth with concurrency, scan behavior, testing and maintenance, hybrid architectures, selection criteria, and common errors.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Verify it against the documentation of the target controller.

Neither approach is a safety function. Protection of people and equipment must be implemented with a safety-rated architecture that acts independently of the sequencing logic, whichever approach is used.

---

### Formal Models

#### Finite State Machine

A Mealy-type FSM is defined by:

$$M = (S, I, O, \delta, \lambda, s_0)$$

- $S$ is the finite set of states and $s_0 \in S$ is the initial state.
- $I$ is the set of input combinations and $O$ is the set of output combinations.
- $\delta : S \times I \to S$ is the next-state function.
- $\lambda : S \times I \to O$ is the output function.

At each evaluation the machine computes:

$$s^{+} = \delta(s, i) \qquad o = \lambda(s, i)$$

A **Moore** machine has outputs that depend only on the state, $o = \lambda(s)$. Moore outputs are the usual choice in PLC code because they change only when the state changes, which avoids output glitches caused by input noise.

#### Sequential Function Chart

SFC derives from GRAFCET and is closely related to **Petri nets**. Its state is a **marking**, which is the set of active steps:

$$\mathcal{M} \subseteq \text{Steps}$$

A transition $t$ with preceding steps $\text{Pre}(t)$, following steps $\text{Post}(t)$, and condition $C_t$ is enabled and cleared according to:

$$E_t = \bigwedge_{s \in \text{Pre}(t)} X_s \qquad F_t = E_t \wedge C_t$$

When $F_t$ is true, the steps in $\text{Pre}(t)$ are deactivated and the steps in $\text{Post}(t)$ are activated. Activation has priority over deactivation if a step would be both.

#### Relationship Between the Two

The two models are related in a precise way.

- An SFC with **one active step at a time** (no parallel branches) is an ordinary state machine in which each step is a state. The marking is a single element of the step set. In hardware terms it is a **one-hot encoded** FSM.
- An SFC with **parallel branches** has several steps active at once, so the marking is a *set*. The equivalent flat FSM needs one state per reachable marking, which can be far larger.
- A state machine written with a `CASE` statement can model concurrency only by running several state variables side by side (concurrent or orthogonal regions), which reproduces the behavior of an SFC parallel structure by hand.

Richer state-machine formalisms also exist. **Harel statecharts** and **UML state machines** add hierarchy (nested states), orthogonal regions (concurrency), history, and entry and exit actions. They remove many of the limitations of flat FSMs, and a hierarchical state machine with orthogonal regions can express whatever an SFC can. [Inference] Most PLC tools offer neither statecharts nor UML state machines natively, so hierarchy and concurrency in a state machine are usually built by convention.

---

### Structural Comparison

| Aspect | SFC | State machine (`CASE` over an enumeration) |
| --- | --- | --- |
| **State representation** | Set of active steps (marking) | Single enumerated value per machine |
| **Concurrency** | Built in, through parallel divergence and convergence | Built by hand, with several state variables and a coordinator |
| **Synchronization** | Parallel convergence waits for all branches automatically | Explicit test of all region states |
| **Transitions** | Drawn between steps, each with its own condition | Written as `IF` conditions inside each state's branch |
| **Actions** | Action blocks with qualifiers (`N`, `S`, `R`, `L`, `D`, `P1`, `P0`, and others) | Written in the state's branch, or in a separate output section |
| **Entry and exit actions** | `P1` and `P0` qualifiers | Detect a state change with a previous-state variable |
| **Step timers** | Implicit `Step.T` | Explicit `TON` instances or a timestamp variable |
| **Initial state** | Initial step with a double border | Initial value of the state variable |
| **Loops and jumps** | Jump elements and alternative branches | Assign any state from any state |
| **Hierarchy** | Not defined by the standard (tool-specific sub-charts) | By convention, with nested `CASE` or separate function blocks |
| **Visual form** | Graphical, flow-like | Text, or a table, or a diagram generated from code |
| **Language support** | IEC 61131-3 language, but tool support varies | Any language that has an enumeration or integer |
| **Online monitoring** | Active steps highlighted in the editor | State variable displayed, often as an enumeration name |
| **Illegal states** | Possible impossible markings after forcing or edits | Possible out-of-range values (the `ELSE` branch catches them) |
| **Runtime control flags** | Tool-specific flags such as `SFCInit`, `SFCPause`, `INIT_SQ` | Written explicitly, under programmer control |
| **Portability** | Depends on SFC editor and runtime semantics | High, because it uses ordinary code constructs |

---

### State-Count Growth with Concurrency

The main quantitative argument for SFC is how the model size grows when a process has independent parallel activities.

Suppose a process has $k$ independent parallel branches, and branch $i$ has $n_i$ local states.

- A **flat FSM** needs one state for every combination of local states:

$$N_{\text{flat}} = \prod_{i=1}^{k} n_i$$

- An **SFC** (or a set of concurrent regions) needs only the local states themselves:

$$N_{\text{SFC}} = \sum_{i=1}^{k} n_i$$

| Branches $k$ | States per branch $n$ | Flat FSM $n^k$ | SFC or concurrent regions $nk$ |
| --- | --- | --- | --- |
| 2 | 3 | 9 | 6 |
| 2 | 5 | 25 | 10 |
| 3 | 3 | 27 | 9 |
| 3 | 4 | 64 | 12 |
| 4 | 4 | 256 | 16 |

This is the well-known **state explosion** of flat state machines. The transitions grow the same way, because each combined state needs its own set of transitions. For a process with little or no concurrency, $k = 1$ and both approaches have the same size, so this argument does not favor SFC.

[Inference] In practice, many of the combined states are unreachable or immediately left, so the real flat FSM is smaller than the product. The product is an upper bound, and it still shows why flat state machines become hard to maintain as independent activities are added.

(svg_diagram) The following drawing compares a flat FSM for two parallel branches of three states each with the equivalent SFC.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img" aria-labelledby="explTitle">
<title id="explTitle">Flat FSM Versus SFC State Count (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Flat FSM Versus SFC State Count (svg_diagram)</text>
<text x="30" y="52" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Flat FSM: 3 x 3 = 9 combined states</text>

<text x="110" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">B1</text>
<text x="190" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">B2</text>
<text x="270" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">B3</text>
<text x="40" y="112" font-family="sans-serif" font-size="11" fill="currentColor">A1</text>
<text x="40" y="162" font-family="sans-serif" font-size="11" fill="currentColor">A2</text>
<text x="40" y="212" font-family="sans-serif" font-size="11" fill="currentColor">A3</text>

<rect x="70" y="90" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="110" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A1,B1</text>
<rect x="150" y="90" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="190" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A1,B2</text>
<rect x="230" y="90" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="270" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A1,B3</text>
<rect x="70" y="140" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="110" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A2,B1</text>
<rect x="150" y="140" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="190" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A2,B2</text>
<rect x="230" y="140" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="270" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A2,B3</text>
<rect x="70" y="190" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="110" y="212" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A3,B1</text>
<rect x="150" y="190" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="190" y="212" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A3,B2</text>
<rect x="230" y="190" width="80" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="270" y="212" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A3,B3</text>
<text x="30" y="252" font-family="sans-serif" font-size="11" fill="currentColor">Each cell needs its own outgoing transitions.</text>

<text x="400" y="52" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">SFC: 3 + 3 = 6 steps</text>

<line x1="480" y1="84" x2="620" y2="84" stroke="currentColor" stroke-width="2" />
<line x1="480" y1="89" x2="620" y2="89" stroke="currentColor" stroke-width="2" />

<line x1="480" y1="89" x2="480" y2="100" stroke="currentColor" stroke-width="2" />
<rect x="440" y="100" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="480" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A1</text>
<line x1="480" y1="130" x2="480" y2="144" stroke="currentColor" stroke-width="2" />
<line x1="468" y1="144" x2="492" y2="144" stroke="currentColor" stroke-width="4" />
<line x1="480" y1="144" x2="480" y2="156" stroke="currentColor" stroke-width="2" />
<rect x="440" y="156" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="480" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A2</text>
<line x1="480" y1="186" x2="480" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="468" y1="200" x2="492" y2="200" stroke="currentColor" stroke-width="4" />
<line x1="480" y1="200" x2="480" y2="212" stroke="currentColor" stroke-width="2" />
<rect x="440" y="212" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="480" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">A3</text>

<line x1="620" y1="89" x2="620" y2="100" stroke="currentColor" stroke-width="2" />
<rect x="580" y="100" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">B1</text>
<line x1="620" y1="130" x2="620" y2="144" stroke="currentColor" stroke-width="2" />
<line x1="608" y1="144" x2="632" y2="144" stroke="currentColor" stroke-width="4" />
<line x1="620" y1="144" x2="620" y2="156" stroke="currentColor" stroke-width="2" />
<rect x="580" y="156" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">B2</text>
<line x1="620" y1="186" x2="620" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="608" y1="200" x2="632" y2="200" stroke="currentColor" stroke-width="4" />
<line x1="620" y1="200" x2="620" y2="212" stroke="currentColor" stroke-width="2" />
<rect x="580" y="212" width="80" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">B3</text>

<line x1="480" y1="242" x2="480" y2="256" stroke="currentColor" stroke-width="2" />
<line x1="620" y1="242" x2="620" y2="256" stroke="currentColor" stroke-width="2" />
<line x1="480" y1="256" x2="620" y2="256" stroke="currentColor" stroke-width="2" />
<line x1="480" y1="261" x2="620" y2="261" stroke="currentColor" stroke-width="2" />
<text x="400" y="296" font-family="sans-serif" font-size="11" fill="currentColor">Branches evolve independently, and the convergence waits for A3 and B3.</text>
<text x="20" y="338" font-family="sans-serif" font-size="11" fill="currentColor">The gap widens as branches or states per branch are added: the product grows much faster than the sum.</text>
</svg>

---

### Implementing a State Machine in PLC Code

#### The Enumeration and `CASE` Pattern

The most portable and readable form uses an enumeration for the state and a `CASE` statement for the logic. The syntax of enumerations varies slightly by tool.

```iecst
TYPE E_State : (ST_IDLE, ST_FILL, ST_HEAT, ST_DRAIN, ST_FAULT); END_TYPE

FUNCTION_BLOCK FB_Sequence
  VAR_INPUT
    Start_PB, Level_High, Temp_OK, Level_Low, Ack_PB : BOOL;
  END_VAR
  VAR_OUTPUT
    Inlet_Valve, Heater, Drain_Valve, Fault_Lamp : BOOL;
    State : E_State := ST_IDLE;
  END_VAR
  VAR
    StartEdge  : R_TRIG;
    StateTimer : TON;
    Prev_State : E_State := ST_IDLE;
    Entered    : BOOL;       // TRUE for exactly one scan after a state change
  END_VAR

  StartEdge(CLK := Start_PB);

  // Entry detection
  Entered    := (State <> Prev_State);
  Prev_State := State;

  // The timer restarts whenever the state changes
  StateTimer(IN := NOT Entered, PT := T#60s);

  // Transitions only: one transition per scan
  CASE State OF
    ST_IDLE:
        IF StartEdge.Q AND Level_Low THEN State := ST_FILL; END_IF;
    ST_FILL:
        IF Level_High THEN State := ST_HEAT;
        ELSIF StateTimer.Q THEN State := ST_FAULT; END_IF;
    ST_HEAT:
        IF Temp_OK THEN State := ST_DRAIN;
        ELSIF StateTimer.Q THEN State := ST_FAULT; END_IF;
    ST_DRAIN:
        IF Level_Low THEN State := ST_IDLE; END_IF;
    ST_FAULT:
        IF Ack_PB THEN State := ST_IDLE; END_IF;
  ELSE
    State := ST_FAULT;       // illegal value: go to the fault state
  END_CASE;

  // Outputs: a separate Moore-style section, decoded from the state
  Inlet_Valve := (State = ST_FILL);
  Heater      := (State = ST_HEAT);
  Drain_Valve := (State = ST_DRAIN);
  Fault_Lamp  := (State = ST_FAULT);
END_FUNCTION_BLOCK
```

Key conventions:

1. **Separate transition logic from output logic.** The `CASE` block only changes the state. The outputs are decoded afterwards from the state, in one place. This gives Moore behavior and avoids two sections writing the same output.
2. **Detect entry with a previous-state variable.** This gives the same effect as a `P1` action in SFC, a one-scan pulse when a state is entered.
3. **Always provide an `ELSE` branch** that moves an invalid state value to a fault or safe state.
4. **One state variable, one writer.** Only the state machine block assigns the state variable.

#### One Transition per Scan

Because the `CASE` is evaluated once per scan, a single state machine makes at most one transition per scan, provided no state's branch is written as a sequence of independent `IF` blocks that each read and update the same variable. The following anti-pattern cascades through several states in one scan:

```iecst
// Anti-pattern: later IF blocks see the state written by earlier ones
IF State = ST_IDLE AND StartEdge.Q THEN State := ST_FILL; END_IF;
IF State = ST_FILL AND Level_High  THEN State := ST_HEAT; END_IF;   // may run in the same scan
IF State = ST_HEAT AND Temp_OK     THEN State := ST_DRAIN; END_IF;  // and this one too
```

If all conditions are already true, this code runs through several states in a single scan and skips the outputs of the intermediate states. A `CASE` statement, or a `Next_State` variable that is committed at the end of the scan, avoids the problem.

#### Ladder Diagram and Step-Bit Implementation

In tools without enumerations or Structured Text, a state machine is built with one latch bit per state, which is the one-hot form of the same model:

$$X_s^{+} = \Big( X_s \wedge \neg \bigvee_{t \in \text{Out}(s)} F_t \Big) \vee \bigvee_{t \in \text{In}(s)} F_t$$

Here $\text{Out}(s)$ is the set of transitions leaving state $s$, $\text{In}(s)$ is the set entering it, and $F_t$ is the firing condition of $t$. All $F_t$ values must be computed from the old state bits before any bit is updated, otherwise the chain advances several states in one scan. This step-bit pattern is exactly the evolution rule of SFC written as logic, which shows how closely the two approaches are related.

#### Concurrent State Machines

To model concurrency with state machines, use one state variable per independent activity plus a coordinating machine, as described in the example below. Each region is simple, and the combined behavior is the same as an SFC parallel structure. The cost is that synchronization, such as "wait until both regions are done", must be written explicitly.

---

### Example: The Same Process in Both Approaches

A tank must fill and heat **at the same time** after a start command. When both are complete, it drains and returns to idle. This process has two independent activities, so it exercises the main difference between the approaches.

#### SFC Implementation

The textual SFC syntax shown here varies by tool, and many tools offer only the graphical editor. Treat it as a structural illustration.

```iecst
PROGRAM Batch_SFC
  VAR_INPUT
    Start_PB, Level_OK, Temp_OK, Tank_Empty, Fault : BOOL;
  END_VAR
  VAR_OUTPUT
    Inlet_Valve, Heater, Drain_Valve : BOOL;
  END_VAR
  VAR
    StartEdge : R_TRIG;
  END_VAR

  StartEdge(CLK := Start_PB);

  INITIAL_STEP Idle:       END_STEP
  STEP Fill:               END_STEP
  STEP Heat:               END_STEP
  STEP Fill_Done:          END_STEP     // waiting step, no actions
  STEP Heat_Done:          END_STEP     // waiting step, no actions
  STEP Drain:              END_STEP

  TRANSITION T1  FROM Idle TO (Fill, Heat) := StartEdge.Q AND NOT Fault; END_TRANSITION   // parallel divergence
  TRANSITION T2A FROM Fill TO Fill_Done    := Level_OK;                  END_TRANSITION
  TRANSITION T2B FROM Heat TO Heat_Done    := Temp_OK;                   END_TRANSITION
  TRANSITION T3  FROM (Fill_Done, Heat_Done) TO Drain := TRUE;           END_TRANSITION   // parallel convergence
  TRANSITION T4  FROM Drain TO Idle        := Tank_Empty;                END_TRANSITION

  // Outputs written in one place, from step flags
  Inlet_Valve := Fill.X;
  Heater      := Heat.X;
  Drain_Valve := Drain.X;
END_PROGRAM
```

The parallel behavior, the wait for both branches, and the single return to `Idle` are all carried by the chart structure. No coordination code is needed.

#### State Machine Implementation with Concurrent Regions

```iecst
TYPE E_Master : (M_IDLE, M_RUN, M_DRAIN); END_TYPE
TYPE E_Fill   : (F_OFF, F_FILLING, F_DONE); END_TYPE
TYPE E_Heat   : (H_OFF, H_HEATING, H_DONE); END_TYPE

FUNCTION_BLOCK FB_Batch_FSM
  VAR_INPUT
    Start_PB, Level_OK, Temp_OK, Tank_Empty, Fault : BOOL;
  END_VAR
  VAR_OUTPUT
    Inlet_Valve, Heater, Drain_Valve : BOOL;
  END_VAR
  VAR
    Master    : E_Master := M_IDLE;
    FillSt    : E_Fill   := F_OFF;
    HeatSt    : E_Heat   := H_OFF;
    StartEdge : R_TRIG;
  END_VAR

  StartEdge(CLK := Start_PB);

  // Master machine is evaluated first. It reads the region states from the previous scan.
  CASE Master OF
    M_IDLE:  IF StartEdge.Q AND NOT Fault THEN Master := M_RUN; END_IF;
    M_RUN:   IF (FillSt = F_DONE) AND (HeatSt = H_DONE) THEN Master := M_DRAIN; END_IF;
    M_DRAIN: IF Tank_Empty THEN Master := M_IDLE; END_IF;
  ELSE
    Master := M_IDLE;
  END_CASE;

  // Fill region. It reads the master state, which may have just changed in this scan.
  CASE FillSt OF
    F_OFF:     IF Master = M_RUN THEN FillSt := F_FILLING; END_IF;
    F_FILLING: IF Level_OK THEN FillSt := F_DONE; END_IF;
    F_DONE:    IF Master <> M_RUN THEN FillSt := F_OFF; END_IF;
  ELSE
    FillSt := F_OFF;
  END_CASE;

  // Heat region
  CASE HeatSt OF
    H_OFF:     IF Master = M_RUN THEN HeatSt := H_HEATING; END_IF;
    H_HEATING: IF Temp_OK THEN HeatSt := H_DONE; END_IF;
    H_DONE:    IF Master <> M_RUN THEN HeatSt := H_OFF; END_IF;
  ELSE
    HeatSt := H_OFF;
  END_CASE;

  // Outputs, written in one place
  Inlet_Valve := (FillSt = F_FILLING);
  Heater      := (HeatSt = H_HEATING);
  Drain_Valve := (Master = M_DRAIN);
END_FUNCTION_BLOCK
```

Observations:

- The program now has **three** state variables and **nine** states in total, but only seven combined behaviors matter. The explicit `F_DONE` and `H_DONE` states and the master's test of both are the hand-written equivalent of the SFC waiting steps and the parallel convergence.
- The **evaluation order** of the regions matters, because the regions read the master's updated state within the same scan, while the master reads the regions' states from the previous scan. This ordering dependence is invisible in the SFC drawing and must be documented in the code.
- A flat single-variable alternative would need states for each combination of fill and heat status, which is the product growth described earlier.

**Output**

Scan-by-scan trace of the state machine version. The scan time is 100 ms, and each CASE block makes at most one transition per scan. Master is evaluated before the regions.

| Scan | Time | Inputs that changed | Master | FillSt | HeatSt | Inlet | Heater | Drain | Comment |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0.0 s | none | `M_IDLE` | `F_OFF` | `H_OFF` | 0 | 0 | 0 | Initialization |
| 1 | 0.1 s | `Start_PB = 1` | `M_RUN` | `F_FILLING` | `H_HEATING` | 1 | 1 | 0 | Master moves, regions see it in the same scan |
| 2 | 0.2 s | `Start_PB = 0` | `M_RUN` | `F_FILLING` | `H_HEATING` | 1 | 1 | 0 | Both activities in progress |
| 20 | 2.0 s | `Level_OK = 1` | `M_RUN` | `F_DONE` | `H_HEATING` | 0 | 1 | 0 | Fill region finishes, heating continues |
| 35 | 3.5 s | `Temp_OK = 1` | `M_RUN` | `F_DONE` | `H_DONE` | 0 | 0 | 0 | Master still sees `H_HEATING` from the previous scan |
| 36 | 3.6 s | none | `M_DRAIN` | `F_OFF` | `H_OFF` | 0 | 0 | 1 | Master sees both done, regions reset in the same scan |
| 80 | 8.0 s | `Tank_Empty = 1` | `M_IDLE` | `F_OFF` | `H_OFF` | 0 | 0 | 0 | Cycle complete |

The SFC version produces the same external behavior. [Inference] It may take different numbers of scans for the same transitions, for example if the runtime clears at most one transition per path per scan, so exact scan counts vary by runtime.

---

### Execution and Scan Behavior

| Topic | SFC | State machine |
| --- | --- | --- |
| **Who defines evaluation order** | The runtime. Order of active steps and branches is implementation-dependent | The programmer, through the order of code in the block |
| **Transitions per scan** | Implementation-dependent. Many runtimes clear at most one transition per path per scan | At most one per `CASE`, if written correctly |
| **Simultaneous transitions** | Parallel branches advance independently in the same scan | Each region advances in its own `CASE` block |
| **Action execution at deactivation** | Defined through the final execution of the action, with qualifier-dependent details | Whatever the programmer writes, such as exit detection with a previous-state variable |
| **Timer semantics** | `Step.T` resets on activation. Behavior while inactive varies by runtime | Explicit and visible. Choose a `TON`, a retentive timer, or an accumulator |
| **Self-transition** | Restart behavior of a step that returns to itself is implementation-dependent | Explicit, because the programmer decides what re-entry means |
| **Determinism across platforms** | Depends on SFC runtime semantics | High, because plain code behaves the same on any IEC 61131-3 platform |

A useful way to put it is that SFC gives the programmer **less control but less to write**, while a hand-built state machine gives **full control and full responsibility**. [Inference] When a program must behave identically on several different PLC brands, the explicit state machine usually has an advantage, because it does not depend on vendor-specific SFC scheduling.

---

### Maintainability, Testing, and Diagnostics

#### Readability

- **SFC** is easy to read for people who think in process stages, because the drawing mirrors the sequence. Operators, process engineers, and programmers can discuss the same picture.
- **State machines** are easy to read for programmers when the number of states is small and the `CASE` structure is regular. For large machines, a state table or a diagram generated from the code is helpful. [Inference] A drawing that is maintained separately from the code tends to drift out of date, so keep it under the same change control.

#### Testing

Both approaches can be tested systematically by treating states and transitions as coverage targets.

| Coverage goal | Meaning | Number of tests |
| --- | --- | --- |
| **State coverage** | Visit every state at least once | At least the number of states $N$ |
| **Transition coverage** | Fire every transition at least once | At least the number of transitions $E$ |
| **Fault injection** | Inject each fault in each state | Roughly states times fault types |
| **Concurrency coverage** | Cover orderings of branch completion (A before B, B before A, simultaneous) | At least $k!$ orderings for $k$ branches, fewer if some orderings are equivalent |

For a flat FSM, $N$ and $E$ grow as the product of the branch sizes, so the test effort grows with them. For SFC or concurrent regions, the local transitions grow with the sum, but the **interleavings** of branch completion still need to be tested, because the interaction between branches is not shown by the local state counts.

#### Online Diagnostics

- **SFC editors** typically highlight the active steps, which gives an immediate picture of the marking and of where the sequence is waiting. This is a strong advantage during commissioning and fault finding.
- **State machines** show a single enumerated value, which is easy to read, but for concurrent regions the technician must read several variables. A common practice is to expose the state values and a "waiting for" text on the HMI.

#### Version Control and Review

- Text-based state machines produce readable differences in version control and are easy to review.
- [Inference] SFC projects are often stored in tool-specific formats, so differences may be harder to read, although many tools can export to text or XML. Check the tool's support before relying on diff-based review.

#### Modification Effort

| Change | SFC | State machine |
| --- | --- | --- |
| Insert a step in a simple sequence | Insert a step and a transition in the drawing | Add an enumeration value and edit the neighboring branches |
| Add a parallel activity | Add a branch between the divergence and convergence | Add a region and update the coordinator's completion test |
| Add a fault path from every step | Add a transition per step, or use a runtime flag | Add a common check before the `CASE`, or one `IF` per state |
| Reorder stages | Redraw the links | Edit the next-state assignments in several branches |
| Add a mode (manual, auto, hold) | Mode permissives on transitions, or a supervisor chart | Add a mode machine that gates the sequence machine |

---

### Hierarchy and Modularity

Large sequences need structure. Neither approach gives much structure by itself in the standard, so the usual techniques are as follows.

| Technique | SFC | State machine |
| --- | --- | --- |
| **Sub-sequence** | A step that starts a child chart and waits for its exit step flag | A state that enables a child machine and waits for its done state |
| **Reusable unit** | A function block with an SFC body | A function block with a `CASE` body |
| **Supervisor and worker** | A supervisor chart commands process charts | A mode machine commands sequence machines |
| **Common interface** | Start, Hold, Restart, Stop, Abort, Reset commands and a state output | The same commands and a state output |
| **Parameterization** | Recipe or configuration values as inputs | The same |

A **standard command and state interface** makes the two styles interchangeable at the boundary. For example, a phase block can expose Idle, Running, Complete, Holding, Held, Stopping, Stopped, Aborting, and Aborted states and accept Start, Hold, Restart, Stop, Abort, and Reset commands, regardless of how it is implemented inside. Many batch and machine-state conventions use exactly this pattern, and it is typically implemented as a state machine, while the sequence that *uses* such blocks is typically an SFC. [Inference] Which layers use which style varies by industry and by vendor library.

---

### Hybrid Architectures

In practice, most well-structured programs use **both** approaches, each at the layer where it fits.

| Layer | Typical choice | Reason |
| --- | --- | --- |
| **Machine or unit mode** (Stopped, Starting, Running, Holding, Aborting, and similar) | State machine | Many commands from anywhere, must react in every state, few concurrent activities |
| **Production sequence** (the ordered stages of a cycle) | SFC | Ordered stages, waits, parallel branches, timeouts |
| **Reusable phase or function** | State machine function block | Uniform interface, reacts to commands, portable |
| **Device control** (valves, motors, drives) | Function blocks with small state machines | Local interlocks, feedback supervision, fault latching |
| **Safety** | Safety-rated system | Independent of sequence logic |

(Mermaid) The following diagram shows a typical hybrid architecture.

```mermaid
flowchart TD
    OP["Operator and HMI commands"]
    MODE["Mode state machine - Stopped, Starting, Running, Holding, Aborting"]
    SEQ["Production sequence - SFC with parallel branches and timeouts"]
    PH1["Phase block A - state machine with standard commands"]
    PH2["Phase block B - state machine with standard commands"]
    DEV["Device function blocks - valves, motors, drives"]
    OUT["Output stage - interlocks applied last"]
    SAFE["Safety-rated system - independent path"]

    OP --> MODE
    MODE -->|"enable, hold, abort"| SEQ
    SEQ -->|"start requests"| PH1
    SEQ -->|"start requests"| PH2
    PH1 --> DEV
    PH2 --> DEV
    DEV --> OUT
    SAFE -.->|"acts on equipment directly"| OUT
```

The reasoning behind this split is that **modes and commands** are about reacting to events from anywhere at any time, which is what state machines do well, while **sequences** are about "do this, then that, in parallel with the other thing", which is what SFC does well.

---

### Selection Guide

| Question | Favors SFC | Favors state machine |
| --- | --- | --- |
| Does the process have **parallel independent activities**? | Yes, especially two or more | No, a single thread of activity |
| Is the logic mainly **ordered stages** that people describe as "then"? | Yes | No, it is mainly **reacting to commands and events** |
| Must **non-programmers** review or discuss the logic? | Yes, the drawing is accessible | Only if a diagram is generated and kept current |
| Does the target PLC have **good SFC support**? | Yes, and its semantics are understood | No, or SFC support is limited |
| Must the code be **portable across PLC brands**? | Only if SFC behavior is verified on each | Yes, plain `CASE` code is highly portable |
| Do you need **precise control over scan-level behavior**? | No | Yes |
| Is the machine very **small and simple** (a handful of states)? | Either works | Often simpler and lighter |
| Does the machine need **many exits from every state** (stop, abort, hold)? | Needs per-step transitions or a runtime flag | A common check in front of the `CASE` is natural |
| Is **online step visualization** important for commissioning? | Yes | Possible, but needs HMI or watch tables |
| Is **text-based version control and review** a priority? | Check the tool's export | Yes, natural |
| Will it be **maintained by electricians** who know Ladder? | The drawing is easy to follow | The step-bit form in Ladder is familiar |
| Is **regulatory traceability** to a specification needed? | SFC maps directly to GRAFCET specifications | Possible with careful naming |

**Rules of thumb:**

1. A single thread of states with many event-driven exits is a state machine.
2. Ordered stages with parallel activities and synchronization points are an SFC.
3. When in doubt, use a state machine for the **outer** layer (modes and commands) and an SFC for the **inner** layer (sequence).

---

### Migration Between Approaches

Converting a program from one style to the other is common, for example when moving a project to a platform with different SFC support.

| Direction | Procedure | Difficulties |
| --- | --- | --- |
| **SFC to state machine (no parallel branches)** | Each step becomes an enumeration value. Each transition becomes a branch in the source state's `CASE` entry. Qualified actions become output decoding and entry detection | `L`, `D`, `SD`, and similar qualifiers need explicit timers. Initial and stored action behavior must be reproduced |
| **SFC to state machine (with parallel branches)** | One region per branch, a coordinator for divergence and convergence | Evaluation order between regions must be decided and documented. The convergence test must wait for all end states |
| **State machine to SFC** | Each enumeration value becomes a step, each branch becomes a transition | Remove cascades. Combined states may need to be split into parallel branches to reduce size |
| **Ladder step-bit to SFC** | Each state bit becomes a step | Check that latch and reset logic is equivalent, and fix scan-order assumptions |

Whichever direction is used, **write a transition-level test list before converting** and run it against both versions. Equivalence of behavior in every state and under every fault is the acceptance criterion.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| State machine skips several states in one scan | Independent `IF` blocks reading and writing the same state variable | Use a single `CASE`, or compute `Next_State` and commit it once per scan |
| Concurrent regions behave differently after a code reorder | Regions read each other's state in the same scan, so order matters | Document the order, or snapshot all region states at the start of the scan |
| Flat state machine grows out of control | Independent activities combined into one state variable | Split into concurrent regions, or use SFC parallel branches |
| Output conflict between two blocks | Two sections write the same output | Write every output from one place, decoded from the state |
| Timer fires early after a state is re-entered | Timer not restarted on entry | Reset the timer on state entry, with an entry-detection variable |
| SFC behaves differently on another PLC | Different scan scheduling, retention, or restart semantics | Verify on the target runtime, or use an explicit state machine where exact behavior matters |
| SFC chart stuck after parallel branch fault | Convergence waits for a branch that never finishes | Give each branch a timeout and abort the whole structure together |
| Invalid state after an online edit or memory corruption | No handling of out-of-range values | Add an `ELSE` branch that goes to a fault state, and monitor the SFC marking |
| Cannot tell where the machine is waiting | State shown only as a number | Use enumeration names and a "waiting for" text on the HMI |
| Team disagrees about which style to use | No architecture guideline | Define layers (modes, sequences, phases, devices) and assign a style to each |
| Spec and code diverge | Diagram or table not maintained | Keep the diagram or specification under the same version control and update it first |

---

### Best Practices

1. **Choose by problem shape.** Concurrency and ordered stages favor SFC, and event-driven reaction with many exits favors state machines.
2. **Use a layered architecture.** Put modes and commands in a state machine, sequences in SFC, and devices in function blocks.
3. **Write each output in one place**, decoded from states or step flags, never from several sections.
4. **Guarantee one transition per scan per machine**, with a single `CASE` or a committed `Next_State`.
5. **Handle illegal states**, with an `ELSE` branch in a state machine and a marking check in an SFC.
6. **Model concurrency structurally.** Use SFC parallel branches or separate regions, and do not multiply state variables into a flat product.
7. **Give every wait a timeout**, in either style, and keep timeout and event conditions mutually exclusive.
8. **Standardize the command and state interface** of reusable blocks, so the implementation style behind it can change.
9. **Make state names meaningful** and expose them on the HMI.
10. **Keep specifications, diagrams, and code linked**, and update the specification first.
11. **Verify runtime-specific SFC behavior** (transitions per scan, timers, retention, control flags) on the target controller before relying on it.
12. **Test states, transitions, faults, and branch-completion orderings**, and run the same test list before and after any conversion.
13. **Do not treat either approach as a safety function.** Implement protective functions in a safety-rated system and review the design against applicable standards.

---

**Key Points**

- A **state machine** has exactly one current state per machine. An **SFC** has a *marking*, a set of active steps, so it supports concurrency directly.
- An SFC without parallel branches is a one-hot state machine. A flat FSM for $k$ parallel branches needs about $\prod n_i$ states, while an SFC needs about $\sum n_i$.
- Hand-written state machines in Structured Text give full control, high portability, and text-based review, but concurrency, synchronization, entry actions, and timers must be written explicitly.
- SFC gives readable process-stage drawings, built-in parallelism, qualifiers, step timers, and online step display, but its scan semantics and control flags are implementation-dependent.
- Use a single `CASE` or a committed next-state variable, so each machine makes at most one transition per scan.
- Concurrent state machines depend on the **evaluation order** between regions, which must be documented.
- The best structure is usually a **hybrid**: state machines for modes, commands, and reusable phases, and SFC for the production sequence.
- Test states, transitions, faults, and the orderings of branch completion, whichever approach is used.
- Neither approach is a safety function. Protection of people and equipment belongs in a safety-rated architecture.

**Conclusion**

SFC and state machines are two views of the same underlying idea: a controller moves between well-defined situations in response to conditions. SFC adds a graphical form and a built-in model of concurrency, which makes it a strong fit for ordered stages, parallel branches, and synchronization. State machines written in plain code give precise control, portability, and an easy way to react to commands from any state, which makes them a strong fit for modes, phases, and devices. Because the flat state count grows as a product for independent activities and as a sum when concurrency is modeled structurally, the size of the problem is often what decides the choice. Most robust programs combine both, each at the layer where it fits, with a clear command and state interface between the layers, explicit handling of illegal states and timeouts, and testing that covers every state, transition, fault, and completion ordering. Details such as scan scheduling, retention, and control flags are implementation-dependent and should be verified for the target controller.

**Related Topics**

- Initial Step and Execution Rules
- Alternative and Parallel Branches
- Jumps and Loops
- Step Timers and Step Flags
- Manual Override in SFC
- Error and Abort Handling in SFC
- GRAFCET Relationship
- SFC for Batch and Sequential Processes
- Structured Text State Machines and Step-Bit Implementations
- Hierarchical State Machines and Statecharts
- PackML and Machine State Models
- IEC 61499 Execution Control Charts
- Petri Nets and Control Verification
- Testing and Simulation of Sequential Control Logic
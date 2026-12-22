## GRAFCET Relationship


### Overview

**GRAFCET** (GRAphe Fonctionnel de Commande des Étapes et Transitions, "function chart for control of steps and transitions") is a graphical specification language for the behavior of sequential control systems. It originated in France in the 1970s and was standardized internationally as **IEC 60848**. A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. SFC is derived from GRAFCET, and the two share a common ancestry, a common visual vocabulary, and a common core evolution model. They are nevertheless **different languages with different purposes**.

The most useful summary is this:

- **GRAFCET** is a *specification* language. It describes *what* a control system must do, independent of implementation technology. It can describe the behavior of a controller, a part of a plant, or even a non-electronic system.
- **SFC** is a *programming* language. It describes *how* a PLC executes a sequence, within the constraints of a cyclic scan, declared variables, and a vendor runtime.

This reference covers the history, the shared core, the formal differences, the mapping from GRAFCET to SFC, the GRAFCET features that have no direct SFC equivalent, vendor positioning, and the practical workflow of going from a GRAFCET specification to a PLC program.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Standard editions and clause details change over time, so verify the content below against the current published editions of IEC 60848 and IEC 61131-3.

---

### History and Standards Lineage

| Period | Development | Significance |
| --- | --- | --- |
| 1970s | GRAFCET developed in France (AFCET working group, with contributions from industry and academia, drawing on earlier work on Petri nets) | First graphical, step-and-transition notation for sequential control |
| 1977 | GRAFCET adopted as a French standard (NF C03-190, 1982 edition is commonly cited) | National standardization |
| 1988 | IEC 848 published, "Preparation of function charts for control systems" | International standard for GRAFCET |
| 1993 | IEC 61131-3 first edition includes **SFC** as one of the PLC programming languages | GRAFCET concepts adapted for PLC programming |
| 2002 | IEC 60848 second edition, renumbered from IEC 848, extended the language | GRAFCET specification language grows beyond the original core |
| 2013 | IEC 61131-3 third edition revises SFC (for example, clarified step and action semantics, additional action control features) | SFC continues to evolve independently |
| 2013 | IEC 60848 third edition | Further revision of the GRAFCET specification language |

[Unverified] Exact years and edition details of national and international standards vary between sources, so confirm against the publications themselves when citing.

**Family relationship in one line:** Petri nets (mathematical foundation) influenced GRAFCET (specification), and GRAFCET influenced SFC (PLC programming).

(Mermaid) The following diagram shows the lineage and the role of each language.

```mermaid
flowchart TD
    PN["Petri nets - mathematical model of concurrent systems"]
    GR["GRAFCET (IEC 60848) - specification language for control behavior"]
    SFC["SFC (IEC 61131-3) - PLC programming language"]
    IMPL["PLC runtime - cyclic scan, variables, vendor tools"]
    SPEC["Functional specification - what the system must do"]

    PN -->|"influenced"| GR
    GR -->|"derived into"| SFC
    SPEC -->|"expressed in"| GR
    GR -->|"translated to"| SFC
    SFC -->|"executed by"| IMPL
```

---

### The Shared Core

Both languages are built on the same four ideas.

| Concept | GRAFCET term | SFC term | Shared meaning |
| --- | --- | --- | --- |
| State | Step | Step | A state that is either active or inactive |
| Initial state | Initial step (double border) | Initial step (double border) | Active at initialization |
| Change of state | Transition with a transition condition (receptivity) | Transition with a transition condition | Fires when the preceding steps are active and the condition is true |
| Behavior | Action associated with a step | Action block with a qualifier | What the system does while a step is active |
| Choice | Divergence of OR (single horizontal line) | Alternative branch (sequence selection) | Exactly one path is taken |
| Concurrency | Divergence of AND (double horizontal line) | Parallel branch (simultaneous sequences) | All paths run together |
| Alternation | Step and transition always alternate | Step and transition always alternate | Links connect a step to a transition and a transition to a step |

The core evolution rules are conceptually the same in both languages:

1. The initial situation is defined by the initial steps.
2. A transition is **enabled** when all its preceding steps are active.
3. An enabled transition is **cleared** when its transition condition is `TRUE`.
4. Clearing a transition deactivates all its preceding steps and activates all its following steps.
5. Transitions that can be cleared at the same time are cleared together.
6. Activation has priority over deactivation when a step would be both.

Using the same notation as the SFC rules, with $X_s$ as the active flag of step $s$, $\text{Pre}(t)$ and $\text{Post}(t)$ as the steps before and after transition $t$, and $C_t$ as its condition:

$$E_t = \bigwedge_{s \in \text{Pre}(t)} X_s \qquad F_t = E_t \wedge C_t$$

The graphical conventions also match: rectangles for steps, a double border for the initial step, a short bar across the link for a transition, a single horizontal line for OR structures, and a double horizontal line for AND structures.

---

### Specification Versus Implementation

The difference in purpose explains most of the differences in the languages.

| Aspect | GRAFCET (IEC 60848) | SFC (IEC 61131-3) |
| --- | --- | --- |
| **Purpose** | Specify the required behavior | Program a PLC |
| **Audience** | Designers, process engineers, and programmers | PLC programmers |
| **Implementation technology** | Independent: PLC, relay, pneumatic, software, or manual | PLC runtime only |
| **Time model** | Ideal, event-driven, with no scan | Cyclic scan with finite scan time |
| **Variables** | Input, output, and internal variables are conceptual | Declared, typed variables with defined scope |
| **Actions** | Described by what they do, with action types such as continuous, stored, and conditional | Action blocks with qualifiers (`N`, `S`, `R`, `L`, `D`, `P` and others) |
| **Data typing** | None required | Strongly typed (`BOOL`, `INT`, `TIME`, and so on) |
| **Programming content of actions** | Textual or symbolic description | Executable code in ST, LD, FBD, or IL |
| **Level of detail** | Can describe system, subsystem, and component levels | Single program organization unit |
| **Standard** | IEC 60848 | IEC 61131-3 |
| **Executable by itself** | No | Yes |

The key practical consequence: **a GRAFCET is not a program, and an SFC is not a specification.** A GRAFCET can contain constructs that a PLC cannot run directly, and an SFC contains implementation details (variable declarations, scan behavior, action qualifiers with executable bodies) that a specification does not need.

---

### Structural Differences

#### Step Activity and Variables

- In GRAFCET, the activity of a step is a Boolean variable, commonly written $X_n$ for step $n$, and the time since the step became active is expressed in transition conditions with a duration notation such as `t1/X5/10s` (a delay of 10 seconds after step 5 became active).
- In SFC, the step flag is `StepName.X` and the elapsed time is `StepName.T`.

The two are conceptually equivalent: the GRAFCET delay notation becomes a comparison on the step timer.

$$\text{GRAFCET:}\ t_1/X_5/10\text{s} \quad \Longleftrightarrow \quad \text{SFC:}\ \texttt{Step5.T >= T\#10s}$$

[Inference] Timing semantics at the edges, for example whether the comparison is inclusive and how much scan jitter is added, are specified differently in the two worlds. GRAFCET assumes ideal time, while an SFC implementation adds up to one scan time of jitter.

#### Actions

GRAFCET describes actions by their effect and classifies them by how they relate to the step.

| GRAFCET action type | Meaning | Closest SFC qualifier |
| --- | --- | --- |
| **Continuous** action | Output holds while the step is active (and an optional condition holds) | `N` (non-stored) |
| **Conditional** continuous action | Output holds while the step is active and a condition is true | `N` action with a Boolean combination of the condition |
| **Stored (set) action** on activation | Output is set when the step activates and remains set | `S` (set), with `R` (reset) to clear |
| **Stored action** on deactivation | Output is set when the step deactivates | `P0` (pulse on deactivation) used with a set |
| **Stored action** on event | Output is set on a specified event | `P1`, `P0`, or conditional set logic |
| **Delayed** action | Starts after a delay since activation | `D` (time-delayed) |
| **Limited** action | Active only for a maximum time | `L` (time-limited) |
| **Forced** assignment | Value forced by a forcing order | No direct equivalent. Use control flags or program logic |

[Inference] The mapping is approximate. GRAFCET defines stored actions through **assignment** notation (for example, `A := 1` on a stated event), which gives finer control than SFC's qualifier set. A faithful translation sometimes needs extra logic.

#### Transition Conditions (Receptivities)

- GRAFCET writes a transition condition as a Boolean expression of input variables, step activities, and timing, and also allows **event** notation such as rising and falling edges of variables (for example, `↑a` for a rising edge of `a`).
- SFC transition conditions are Boolean expressions evaluated as **levels**. Edge detection must be built explicitly with `R_TRIG` or `F_TRIG`, or with the edge notation of the programming language used in the condition.

This is a frequent translation trap: a GRAFCET condition written as an edge becomes an `R_TRIG` instance in the PLC program.

```iecst
// GRAFCET: transition condition ↑Start_PB AND NOT Fault
VAR
    StartEdge : R_TRIG;
END_VAR

StartEdge(CLK := Start_PB);

TRANSITION T1 FROM Idle TO Run := StartEdge.Q AND NOT Fault; END_TRANSITION
```

---

### Features Specific to GRAFCET

Several GRAFCET constructs have no one-to-one counterpart in standard SFC. In practice they are translated into program logic or vendor-specific features.

| GRAFCET feature | Description | Typical SFC realization |
| --- | --- | --- |
| **Macro-steps** | A step that stands for an entire GRAFCET with its own entry and exit steps | A separate SFC (or action block with its own chart) invoked by the parent step |
| **Enclosing steps** | A step that encloses a partial GRAFCET that is active while the enclosing step is active | Subchart enabled by the step flag, or a nested action chart |
| **Forcing orders** | Orders such as force to a situation, freeze, or initialize that act on a partial GRAFCET from another | Control flags (for example `SFCInit`, `SFCPause`) or explicit transitions |
| **Partial GRAFCETs and hierarchy** | The specification is divided into several GRAFCETs that coordinate | Several SFC charts or a supervisor chart and process charts |
| **Source and sink transitions** | Transitions with no preceding step (source) or no following step (sink) | Usually modeled with an auxiliary step, as standard SFC requires steps on both sides |
| **Event-driven transition conditions** | Conditions expressed on events (edges) | `R_TRIG` and `F_TRIG` instances |
| **Compass of timing notation** | Delay notation `t1/Xn/time` | Step timer comparison |
| **Non-electronic implementation** | Can specify pneumatic, hydraulic, or manual systems | Not applicable to PLC code |
| **Synchronization through step activity** | Conditions can reference step activity of other GRAFCETs | Reading `Chart.Step.X` flags where the tool allows |

**Macro-steps.** In GRAFCET, a macro-step expands into a macro-expansion that has a single input step and a single output step. The macro-step is considered active from when the input step is activated until the output step is reached. The parent sequence continues only after the macro-expansion has completed. A faithful SFC implementation commonly uses:

1. A step in the parent chart that starts a child chart.
2. A transition in the parent that waits for the child's final step flag.

```iecst
// Parent chart waits for the child chart's exit step
TRANSITION T_AfterMacro FROM Run_Macro TO Next := Child_Chart.Exit_Step.X; END_TRANSITION
```

[Inference] Whether a step can directly instantiate and control another SFC, and how the child's initialization is coordinated, depends on the tool. Many tools handle it through function block instances with their own SFC bodies.

**Forcing orders.** GRAFCET provides a formal way for one GRAFCET to force another into a stated situation or to freeze it. In SFC, the equivalents are tool-specific flags and program logic. This reference uses the common names below. Verify exact semantics for each version.

| GRAFCET forcing concept | Typical vendor-specific equivalent |
| --- | --- |
| Initialize a GRAFCET to its initial situation | `SFCInit` (CODESYS-style), `INIT_SQ` (S7-GRAPH) |
| Freeze (hold) a GRAFCET | `SFCPause` (CODESYS-style), a hold permissive on every transition |
| Force a partial GRAFCET to a given situation | Explicit transitions from a recovery step, or tool-specific forcing facilities |

---

### Features Specific to SFC

SFC adds implementation features that a specification language does not need.

| SFC feature | Description |
| --- | --- |
| **Action qualifiers** | `N`, `S`, `R`, `L`, `D`, `P`, `SD`, `DS`, `SL`, `P1`, `P0` with timed and pulse variants |
| **Implicit step variables** | `StepName.X` and `StepName.T` declared automatically |
| **Executable action bodies** | Actions written in ST, LD, FBD, or IL |
| **Transition priority attribute** | Optional priority to order competing transitions in a selective divergence in the textual form |
| **Typed variable scope** | Variables belong to a program organization unit, function block, or global scope |
| **Runtime control flags** | Tool-defined flags such as `SFCInit`, `SFCReset`, `SFCPause`, `SFCError`, `SFCQuit` |
| **Retention behavior** | Defined by the PLC implementation (cold start, warm start, retained marking) |
| **Scan-cycle execution model** | Evolution and actions are evaluated within the cyclic scan |

Because SFC has to run on real hardware, some scheduling questions that GRAFCET leaves abstract become concrete: how many transitions can clear per scan, in what order active steps are evaluated, and how actions at deactivation are executed. Those answers are largely implementation-dependent.

---

### Mapping a GRAFCET to an SFC

The translation is mostly mechanical for the shared core, and requires design decisions for the specific features.

| GRAFCET element | SFC translation | Notes |
| --- | --- | --- |
| Initial step | `INITIAL_STEP` | Same graphical convention |
| Step | `STEP` | Same |
| Transition and condition | `TRANSITION ... FROM ... TO ... := condition;` | Convert edge events into `R_TRIG` or `F_TRIG` |
| OR divergence and convergence | Alternative branch | Keep conditions exclusive, or set priorities |
| AND divergence and convergence | Parallel branch | Same bracket rules |
| Continuous action | Action with `N` qualifier | Boolean action follows the step flag |
| Stored action | Action with `S` and `R` qualifiers | Reset in the initial step or on abort |
| Delayed action | Action with `D` qualifier |  |
| Time-limited action | Action with `L` qualifier |  |
| Timing notation `t/Xn/d` | `Step.T >= d` | Add scan-time jitter allowance |
| Macro-step | Child chart or function block with its own SFC | Parent waits on the child's exit step |
| Forcing order | Control flag or explicit transitions | Tool-specific |
| Source or sink transition | Add an auxiliary step | Standard SFC requires a step on both sides of a transition |

(svg_diagram) The following drawing shows the same sequence in specification form and in SFC form, with the translation steps annotated.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img" aria-labelledby="mapTitle">
<title id="mapTitle">GRAFCET to SFC Mapping (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">GRAFCET to SFC Mapping (svg_diagram)</text>

<text x="40" y="52" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">GRAFCET (specification)</text>

<rect x="40" y="70" width="104" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="44" y="74" width="96" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="92" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">0</text>
<line x1="92" y1="114" x2="92" y2="148" stroke="currentColor" stroke-width="2" />
<line x1="77" y1="148" x2="107" y2="148" stroke="currentColor" stroke-width="4" />
<text x="114" y="152" font-family="sans-serif" font-size="11" fill="currentColor">up-edge a</text>
<line x1="92" y1="148" x2="92" y2="182" stroke="currentColor" stroke-width="2" />
<rect x="44" y="182" width="96" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="92" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">1</text>
<line x1="140" y1="200" x2="170" y2="200" stroke="currentColor" stroke-width="2" />
<rect x="170" y="188" width="90" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="215" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Motor on</text>
<line x1="92" y1="218" x2="92" y2="252" stroke="currentColor" stroke-width="2" />
<line x1="77" y1="252" x2="107" y2="252" stroke="currentColor" stroke-width="4" />
<text x="114" y="256" font-family="sans-serif" font-size="11" fill="currentColor">t1/X1/5s</text>
<line x1="92" y1="252" x2="92" y2="286" stroke="currentColor" stroke-width="2" />
<rect x="44" y="286" width="96" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="92" y="309" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">2</text>
<line x1="92" y1="322" x2="92" y2="356" stroke="currentColor" stroke-width="2" marker-end="url(#marr)" />
<text x="104" y="366" font-family="sans-serif" font-size="11" fill="currentColor">return to 0</text>

<line x1="300" y1="200" x2="380" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#marr)" />
<text x="305" y="190" font-family="sans-serif" font-size="11" fill="currentColor">translate</text>

<text x="410" y="52" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">SFC (program)</text>

<rect x="410" y="70" width="124" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="414" y="74" width="116" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="472" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Idle</text>
<line x1="472" y1="114" x2="472" y2="148" stroke="currentColor" stroke-width="2" />
<line x1="457" y1="148" x2="487" y2="148" stroke="currentColor" stroke-width="4" />
<text x="494" y="152" font-family="sans-serif" font-size="11" fill="currentColor">AEdge.Q (R_TRIG)</text>
<line x1="472" y1="148" x2="472" y2="182" stroke="currentColor" stroke-width="2" />
<rect x="414" y="182" width="116" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="472" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Run</text>
<line x1="530" y1="200" x2="556" y2="200" stroke="currentColor" stroke-width="2" />
<rect x="556" y="188" width="120" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="616" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">N: Motor</text>
<line x1="472" y1="218" x2="472" y2="252" stroke="currentColor" stroke-width="2" />
<line x1="457" y1="252" x2="487" y2="252" stroke="currentColor" stroke-width="4" />
<text x="494" y="256" font-family="sans-serif" font-size="11" fill="currentColor">Run.T &gt;= T#5s</text>
<line x1="472" y1="252" x2="472" y2="286" stroke="currentColor" stroke-width="2" />
<rect x="414" y="286" width="116" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="472" y="309" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Done</text>
<line x1="472" y1="322" x2="472" y2="356" stroke="currentColor" stroke-width="2" marker-end="url(#marr)" />
<text x="484" y="366" font-family="sans-serif" font-size="11" fill="currentColor">jump to Idle</text>
<text x="20" y="404" font-family="sans-serif" font-size="11" fill="currentColor">Edge event becomes R_TRIG, delay notation becomes a step timer comparison, continuous action becomes an N action.</text>
</svg>

---

### Worked Example: From Specification to Program

**Specification (GRAFCET, described in text).** A press waits for a start edge, then runs a motor for 5 seconds, then waits for the part to clear and returns to the waiting state. The motor must run only while the press step is active, and the cycle must not restart while the start button is held.

GRAFCET description:

| Element | Content |
| --- | --- |
| Step 0 (initial) | Waiting |
| Transition 0 to 1 | Rising edge of `Start_PB` AND NOT `Fault` |
| Step 1 | Continuous action: `Motor := 1` |
| Transition 1 to 2 | `t1/X1/5s` |
| Step 2 | No action. Wait for the part to clear |
| Transition 2 to 0 | `Part_Clear` |

**Translation to SFC.** Each shared-core element maps directly. The rising edge becomes an `R_TRIG`, the delay becomes `Run.T >= T#5s`, and the continuous action becomes an `N` action.

```iecst
PROGRAM Press
  VAR_INPUT
    Start_PB   : BOOL;
    Fault      : BOOL;
    Part_Clear : BOOL;
  END_VAR
  VAR_OUTPUT
    Motor : BOOL;
  END_VAR
  VAR
    StartEdge : R_TRIG;
  END_VAR

  StartEdge(CLK := Start_PB);

  INITIAL_STEP Idle: END_STEP          // GRAFCET step 0
  STEP Run:          Motor(N); END_STEP // GRAFCET step 1, continuous action
  STEP Clear:        END_STEP          // GRAFCET step 2

  TRANSITION T01 FROM Idle  TO Run   := StartEdge.Q AND NOT Fault; END_TRANSITION
  TRANSITION T12 FROM Run   TO Clear := Run.T >= T#5s;             END_TRANSITION
  TRANSITION T20 FROM Clear TO Idle  := Part_Clear;                END_TRANSITION
END_PROGRAM
```

Notes on the translation decisions:

- The GRAFCET did not say what happens on a fault during step 1. A specification should say, and an implementation must handle it. Adding the fault, abort, and recovery logic is **implementation work that extends the specification**, not a mechanical translation.
- The GRAFCET assumed ideal time, so the 5-second delay is exact. The SFC delay is 5 seconds plus up to one scan time of jitter.
- The textual SFC syntax shown here varies by tool, and many tools offer only the graphical editor. Treat the code as a structural illustration.

**Output**

Scan-by-scan trace of the translated program, assuming a 100 ms scan time and a runtime that clears at most one transition per path per scan.

| Scan | Time | Inputs | Active step | `Motor` | Comment |
| --- | --- | --- | --- | --- | --- |
| 0 | 0.0 s | none | `Idle` | 0 | Initial situation, as in GRAFCET step 0 |
| 1 | 0.1 s | `Start_PB = 1` | `Run` | 1 | Rising edge fires T01, `Run.T` starts |
| 2 | 0.2 s | `Start_PB = 1` (held) | `Run` | 1 | No new edge. Held button has no effect |
| 51 | 5.1 s | none | `Run` | 1 | `Run.T` has reached 5 s, T12 can clear |
| 52 | 5.2 s | none | `Clear` | 0 | T12 cleared, `Motor` off through the `N` action |
| 60 | 6.0 s | `Part_Clear = 1` | `Idle` | 0 | T20 cleared, ready for a new start edge |

---

### Semantic Differences That Affect Behavior

| Topic | GRAFCET (specification model) | SFC (execution model) | Practical consequence |
| --- | --- | --- | --- |
| **Time** | Ideal. Evolution takes zero time | Scan-based, with at least one scan per evolution | Rapid sequences take scan time per transition |
| **Simultaneous clearing** | All clearable transitions clear at once, and the new situation is stable before the next evolution | Implementation-dependent. Many runtimes clear at most one transition per path per scan | A chain of already-true transitions may take several scans |
| **Action execution at deactivation** | Defined through assignment on event, with explicit notation | Final execution of the action, details by qualifier and runtime | Pulse and stored behavior at deactivation vary |
| **Stable situation** | The model evolves until no further transition can clear before outputs are considered | Outputs are written at the end of the scan | Intermediate marking may never appear on outputs |
| **Conflicting assignments** | Specified by rules on priority and by the actions of the active steps | Last writer in the scan wins, and order is implementation-dependent | Write each output from one place |
| **Edge conditions** | First-class event notation | Must be built with `R_TRIG` or `F_TRIG` | Easy to forget when translating |
| **Forcing and hierarchy** | Formal forcing orders and macro-steps | Tool flags and subcharts | Translation requires design choices |
| **Initialization** | Initial situation defined explicitly | Cold and warm start behavior is implementation-dependent | Restart behavior must be designed and tested |

The *stable situation* point is the most important conceptual difference. In GRAFCET, after an input change, the chart evolves repeatedly through every transition that can clear until it reaches a stable situation, and only then are the actions of that situation considered. In SFC, evolution and action execution are interleaved with the scan, so transient steps can be visible to outputs for one scan. [Inference] Specifications that rely on a step being "skipped instantly" should be implemented so that the chart does not drive outputs from transient steps, for example by using the output stage pattern with step flags rather than per-step actions.

---

### Vendor and Tool Positioning

Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Relationship to GRAFCET | Notes |
| --- | --- | --- |
| IEC 61131-3 SFC (standard) | Derived from GRAFCET. Not identical | Defines steps, transitions, actions, qualifiers, and branches for PLC execution |
| Siemens S7-GRAPH | Strongly GRAFCET-influenced. Often described as a GRAFCET-style sequencer | Adds operating modes, supervision, and interlock conditions per step. Not an exact GRAFCET implementation |
| CODESYS / TwinCAT 3 | IEC 61131-3 SFC with extensions | Offers control flags such as `SFCInit`, `SFCPause`, and step-by-step debugging |
| Rockwell Studio 5000 (Logix) | SFC editor in the IEC 61131-3 family | Verify available members and restart options by controller version |
| Dedicated GRAFCET editors | Specification and sometimes simulation | Some environments let engineers draw GRAFCET to IEC 60848 and generate or document PLC code. [Unverified] Feature sets, including whether code generation is offered, vary by product |
| Simulation and verification tools | Allow checking the GRAFCET before coding | Useful for finding deadlocks and unreachable steps early |

[Inference] In regions where GRAFCET is taught as the standard design notation, particularly in parts of continental Europe, it is common to specify in GRAFCET and then implement in SFC, Ladder Diagram, or Structured Text. In other regions, engineers often write SFC directly without a separate GRAFCET stage.

---

### Implementation Paths from a GRAFCET Specification

A GRAFCET does not have to become an SFC program. The same specification can be implemented in several PLC languages.

| Path | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **SFC** | Direct translation to steps, transitions, and actions | Closest structural match, easy to trace back to the specification | Tool support and runtime behavior vary |
| **Ladder Diagram** | Each step becomes a latch bit. Transitions set and reset the bits | Runs on any PLC, familiar to electricians | Marking is spread across rungs and is harder to read |
| **Structured Text with a state variable** | A `CASE` statement over a step number | Compact, version-control friendly | Parallel branches need extra structure |
| **Function Block Diagram** | Step logic as blocks | Visual, modular | Less natural for large sequences |
| **Hybrid** | SFC for the sequence, ST or LD for the action bodies | Common in practice | Requires conventions |

#### Step-Bit Implementation of a GRAFCET (Language-Independent Pattern)

Many tools without SFC support use the **step-bit pattern**, which implements the GRAFCET evolution rules directly. With $X_s$ the step bit, $F_t$ the firing condition, and the activation-priority rule:

$$X_s^{+} = \Big( X_s \wedge \neg \bigvee_{t \in \text{Out}(s)} F_t \Big) \vee \bigvee_{t \in \text{In}(s)} F_t$$

```iecst
// Structured Text step-bit pattern for the press example
VAR
    X_Idle, X_Run, X_Clear : BOOL;
    F01, F12, F20          : BOOL;
    StartEdge              : R_TRIG;
    FirstScan              : BOOL := TRUE;
    RunTimer               : TON;
END_VAR

StartEdge(CLK := Start_PB);
RunTimer(IN := X_Run, PT := T#5s);

// Firing conditions: enabled AND condition
F01 := X_Idle  AND StartEdge.Q AND NOT Fault;
F12 := X_Run   AND RunTimer.Q;
F20 := X_Clear AND Part_Clear;

// Step update, computed from the previous values, with initialization
IF FirstScan THEN
    X_Idle := TRUE;  X_Run := FALSE;  X_Clear := FALSE;
    FirstScan := FALSE;
ELSE
    X_Idle  := (X_Idle  AND NOT F01) OR F20;
    X_Run   := (X_Run   AND NOT F12) OR F01;
    X_Clear := (X_Clear AND NOT F20) OR F12;
END_IF;

// Output stage
Motor := X_Run;
```

All three firing conditions are computed from the **old** step bits before any step bit is updated, which preserves the "simultaneous clearing" rule. Updating a step bit and then using it to compute a following transition within the same scan would let the chart run several steps in one scan and break that rule.

---

### Verification and Documentation Value

Keeping a GRAFCET alongside the SFC has practical benefits.

- **Traceability.** Each SFC step and transition can reference the GRAFCET step and transition number it implements.
- **Review.** Process engineers can review the GRAFCET without reading PLC code.
- **Test planning.** Each transition becomes a test case, and each step becomes an expected state.
- **Formal checks.** A specification-level chart can be checked for deadlock, unreachable steps, and conflicting assignments before implementation. Because GRAFCET is closely related to Petri nets, analysis techniques from that field can be applied. [Inference] Tool support for such analysis varies, and some checks are done manually.
- **Change control.** Changes are made in the specification first, then propagated to the program.

A useful convention is to name SFC steps with the GRAFCET step number as a prefix, for example `S01_Run` and `S02_Clear`, and to put the transition number in the transition name, for example `T01_12`.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Program restarts a cycle when the button is held | GRAFCET edge condition translated as a level | Use `R_TRIG` for every GRAFCET event condition |
| Delay is slightly longer than specified | Scan-time jitter added to the ideal delay | Allow tolerance, or choose a delay that includes the margin |
| Outputs glitch for one scan | Transient step drives outputs through its action | Drive outputs from step flags in an output stage, or avoid transient steps |
| Macro-step has no direct counterpart in the tool | Standard SFC lacks macro-steps | Implement as a child chart or function block and wait on its exit step |
| Source or sink transition rejected by the editor | SFC requires steps on both sides of a transition | Add an auxiliary step |
| Forcing order does not translate | No standard SFC forcing facility | Use `SFCInit`, `SFCPause`, `INIT_SQ`, or explicit recovery transitions, and verify semantics |
| Specification and program disagree after maintenance | Program changed without updating the GRAFCET | Keep the GRAFCET under version control and update it first |
| Stored action behaves differently from specification | Approximate mapping between assignment actions and qualifiers | Re-read the GRAFCET assignment semantics, and add explicit logic if needed |
| Several steps run in one scan in a hand-built step-bit version | Step bits updated and re-used within the same scan | Compute all firing conditions from old values before updating any step bit |
| Behavior differs on a different PLC | Different scan, retention, or evaluation-order semantics | Use portable constructs and document runtime assumptions |
| Confusion between "GRAFCET" and "SFC" in a team | The terms are used interchangeably | Agree on terminology: GRAFCET specifies, SFC programs |

---

### Best Practices

1. Treat **GRAFCET as the specification** and **SFC as one possible implementation**, and keep the two documents linked.
2. Translate the **shared core** (steps, transitions, branches, continuous actions) directly, and make explicit design decisions for macro-steps, forcing orders, and stored-action semantics.
3. Convert every GRAFCET **event condition** into explicit edge detection.
4. Express GRAFCET **delay notation** as step timer comparisons, and allow for scan-time jitter.
5. Add the parts a specification may leave out: **fault handling, abort, recovery, mode management, and power-restart behavior**.
6. Write each physical output **in one place**, using step flags, so that transient steps and conflicting assignments do not cause glitches.
7. Preserve **traceability** through naming conventions that carry the GRAFCET step and transition numbers.
8. Verify the GRAFCET for **deadlock and unreachable steps** before coding where tools or manual review allow.
9. Document **runtime-specific behavior** of the target controller, such as transitions per scan, retention, and control flag semantics.
10. Confirm details against the **current editions** of IEC 60848 and IEC 61131-3, because the two standards evolve independently.
11. Remember that neither language provides a safety function. Protection of people and equipment belongs in a safety-rated architecture.

---

**Key Points**

- **GRAFCET** (IEC 60848) is a *specification* language, independent of implementation technology. **SFC** (IEC 61131-3) is a *PLC programming* language derived from it.
- The two share the same core: steps, an initial step, transitions with conditions, actions, OR structures (alternative branches), AND structures (parallel branches), and the same evolution rules.
- GRAFCET assumes ideal time and a stable-situation model. SFC runs in a cyclic scan, so evolution takes scan time and transient steps can be visible to outputs.
- GRAFCET has event notation, macro-steps, enclosing steps, forcing orders, and formal timing notation that map to `R_TRIG`/`F_TRIG`, child charts, tool flags, and step timer comparisons in SFC.
- SFC adds action qualifiers, typed variables, implicit `.X` and `.T` step variables, and runtime control flags that a specification language does not define.
- Translation of the shared core is mostly mechanical. Macro-steps, forcing orders, edge events, and stored actions need explicit design decisions.
- A GRAFCET can be implemented in SFC, Ladder Diagram, Structured Text, or Function Block Diagram, including through the language-independent step-bit pattern.
- Keeping the GRAFCET alongside the program gives traceability, easier review, test planning, and a basis for formal checks.

**Conclusion**

GRAFCET and SFC are close relatives with different jobs. GRAFCET describes what a sequential control system must do in an implementation-neutral way, and SFC turns a sequence into something a PLC can execute. Because both rest on the same steps, transitions, branches, and evolution rules, a GRAFCET specification translates into an SFC program with little friction for the shared core. The care goes into the differences: ideal versus scan-based time, event versus level conditions, macro-steps and forcing orders without a standard SFC counterpart, and the fault, abort, and recovery behavior that a specification often leaves open. Engineers who keep the two views distinct, link them through naming and version control, and verify runtime-specific behavior on the target controller get programs that are traceable, testable, and faithful to the original intent.

**Related Topics**

- Initial Step and Execution Rules
- Alternative and Parallel Branches
- Jumps and Loops
- Step Timers and Step Flags
- Actions, Action Blocks, and Qualifiers
- Manual Override in SFC
- Error and Abort Handling in SFC
- IEC 60848 GRAFCET Specification Language
- Petri Nets and Control Verification
- Structured Text State Machines and Step-Bit Implementations
- Hierarchical and Modular SFC Design
- Siemens S7-GRAPH Sequencer Configuration
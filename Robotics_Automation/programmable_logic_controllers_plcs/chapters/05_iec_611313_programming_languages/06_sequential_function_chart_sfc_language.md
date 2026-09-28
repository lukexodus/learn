## Sequential Function Chart (SFC) Language

### Overview

Sequential Function Chart (SFC) is one of the five programming languages defined in the IEC 61131-3 standard for programmable logic controllers. Unlike the other four languages, which are used to express computational or logical statements, SFC is a graphical organizational language used to structure a program's execution as a sequence of steps and transitions. Its theoretical basis derives from Grafcet (Graphe Fonctionnel de Commande Etape/Transition), a French specification developed in the early 1980s for describing the behavior of sequential control systems.

SFC is typically used at the top level of a control program to coordinate the overall sequence of operations, while the detailed logic within each step is often written in another IEC 61131-3 language such as Ladder Diagram (LD), Structured Text (ST), or Function Block Diagram (FBD).

### Core Elements

**Steps**

A step represents a stable state of the system during which specific actions may be executed. Steps are drawn as rectangles connected vertically by directed links.

- **Initial Step**: Every SFC must have at least one initial step, denoted by a double-bordered rectangle. This is the step that is active when the chart begins execution (e.g., on PLC power-up or program start).
- **Active/Inactive State**: At any point in time, a step is either active or inactive. Only active steps have their associated actions evaluated or executed.
- **Step Flags**: Most implementations expose a boolean variable (commonly named `X` or accessed via `.X` on the step) indicating whether a step is currently active, along with an associated timer value (commonly `.T`) indicating elapsed time since the step became active.

**Transitions**

A transition is a horizontal bar placed on the link between two steps, associated with a transition condition — a Boolean expression that, when true, permits control to pass from the preceding step(s) to the succeeding step(s).

- The transition condition may be written in any of the IEC 61131-3 languages (commonly ST or LD, expressed as a simple Boolean network).
- A transition "fires" only when: (1) all steps immediately preceding it are active, and (2) its associated condition evaluates to true.
- Firing a transition simultaneously deactivates the preceding step(s) and activates the succeeding step(s).

**Actions**

Actions are the operations performed while a step is active. Actions are attached to steps via an action block — a small rectangle to the right of the step containing a qualifier and a reference to the action's logic (which may be an ST statement, a call to a function block, or a Boolean coil).

**Directed Links**

Links connect steps to transitions and transitions to steps, and by convention flow from top to bottom. Reverse flow (e.g., in a loop back to an earlier step) requires an explicit arrowhead on the link.

### Action Qualifiers

IEC 61131-3 defines a standard set of action qualifiers that determine the timing behavior of an action relative to its step's activation state:

| Qualifier | Name | Behavior |
| --- | --- | --- |
| N | Non-stored | Active only while the step is active |
| S | Set (Stored) | Activated and remains active until explicitly reset (R) |
| R | Reset | Terminates a stored action |
| L | Time Limited | Active for a specified duration, then deactivates automatically |
| D | Time Delayed | Activation is delayed by a specified duration after the step becomes active |
| P | Pulse | Executed exactly once, on the rising edge of step activation |
| SD | Stored and Time Delayed | Combination of S and D |
| DS | Delayed and Stored | Combination of D and S |
| SL | Stored and Time Limited | Combination of S and L |
| P1 | Pulse (rising edge) | Equivalent to P; executed once on activation |
| P0 | Pulse (falling edge) | Executed exactly once when the step becomes inactive |

**Key Points**

- Qualifiers `L`, `D`, `SD`, `DS`, and `SL` require an associated time constant (e.g., `T#5s`).
- The `S`/`R` pair allows an action to persist across multiple steps or even after the originating step deactivates, which is essential for actions like maintaining an output (e.g., a motor running) across several sequence states.
- Without an explicit qualifier in some vendor implementations, the default behavior is equivalent to `N`.

### Sequence Structures

**Single Sequence**

A linear progression of steps and transitions with no branching — each step has exactly one preceding and one succeeding transition.

**Selection (Divergence/Convergence) — OR Branching**

Represents alternative paths, only one of which will execute, based on which transition condition becomes true first.

- Drawn as multiple transitions branching from a single horizontal line beneath a step (divergence), converging later to a single horizontal line above a common step (convergence).
- The transition conditions on parallel branches at a selection divergence should be mutually exclusive to ensure deterministic, unambiguous behavior; if multiple conditions are simultaneously true, most implementations select the leftmost-satisfied branch by convention, but this is implementation-dependent. [Unverified]

**Simultaneous (Parallel) Branching — AND Branching**

Represents concurrent execution paths that all become active together and must all complete before converging.

- Drawn using a double horizontal line both at the divergence (below the triggering transition) and at the convergence (above the final joining transition).
- At divergence, a single transition condition fires and activates all parallel branches simultaneously.
- At convergence, the joining transition can only fire once all preceding parallel branches have reached their respective final steps (i.e., all are active).

**Jumps and Loops**

A jump is a link that bypasses the normal top-to-bottom sequence to target a step elsewhere in the chart, typically used to implement loops (repeating a sequence) or to skip forward under certain conditions. Jump targets are denoted by a step name inside a step symbol with no outgoing link drawn explicitly (the link is implied by the name reference).

### Execution Semantics

**Key Points**

- SFC evaluation on a real PLC occurs within the standard scan cycle: inputs are read, the SFC logic (step activation/deactivation and action execution) is evaluated, then outputs are written.
- Within a single scan, most implementations only allow a chart to progress through one "layer" of transitions — i.e., a step becomes active, but the transition immediately following it is only evaluated on the *next* scan. This prevents a single scan from cascading through the entire chart when several transitions are trivially true, though some platforms offer a configurable option to permit multiple transition evaluations per scan. [Inference — vendor-dependent, verify against target platform's manual]
- Transitions with priority (used to resolve simultaneous eligibility in a selection branch) may be indicated visually with a priority number or arrow, depending on the vendor's graphical convention; the base IEC 61131-3 standard does not mandate a single canonical priority notation.

**Preset/Initial Conditions**

On a cold or warm restart, most implementations reset the chart to its initial step(s). Some platforms provide mechanisms (e.g., a "preset" input on the SFC organizational block) to force a specific step or set of steps active at startup, which is useful for resuming an interrupted batch process.

### Example: Simple Traffic Light Sequence

```mermaid
stateDiagram-v2
    [*] --> Step_Red
    Step_Red --> Step_RedAmber: T1 (Timer_Red.Q)
    Step_RedAmber --> Step_Green: T2 (Timer_RA.Q)
    Step_Green --> Step_Amber: T3 (Timer_Green.Q)
    Step_Amber --> Step_Red: T4 (Timer_Amber.Q)
```

Corresponding action assignments (conceptual):

| Step | Action | Qualifier |
| --- | --- | --- |
| Step_Red | `RedLamp := TRUE` | N |
| Step_RedAmber | `RedLamp := TRUE`, `AmberLamp := TRUE` | N |
| Step_Green | `GreenLamp := TRUE` | N |
| Step_Amber | `AmberLamp := TRUE` | N |

Each transition condition (`T1`–`T4`) is typically the "done" bit (`.Q`) of a timer function block (e.g., TON) that was started as an action within the preceding step.

### SVG Diagram: Selection vs. Simultaneous Branching (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
\<style\>
.stepbox{fill:#fff;stroke:#222;stroke-width:2;}
.lbl{font-family:monospace;font-size:13px;fill:#111;}
.lnk{stroke:#222;stroke-width:2;}
.trans{stroke:#222;stroke-width:3;}
.dtrans{stroke:#222;stroke-width:5;}
\</style\>
<text x="10" y="20" class="lbl" font-size="15" font-weight="bold">Selection Branch (OR) (svg_diagram)</text>
<rect x="30" y="35" width="90" height="30" class="stepbox" />
<text x="45" y="55" class="lbl">Step_A</text>
<line x1="75" y1="65" x2="75" y2="90" class="lnk" />
<line x1="20" y1="90" x2="150" y2="90" class="trans" />
<text x="20" y="105" class="lbl">T1</text>
<text x="130" y="105" class="lbl">T2</text>
<line x1="40" y1="90" x2="40" y2="130" class="lnk" />
<line x1="130" y1="90" x2="130" y2="130" class="lnk" />
<rect x="0" y="130" width="80" height="30" class="stepbox" />
<text x="10" y="150" class="lbl">Step_B1</text>
<rect x="90" y="130" width="80" height="30" class="stepbox" />
<text x="100" y="150" class="lbl">Step_B2</text>

<text x="280" y="20" class="lbl" font-size="15" font-weight="bold">Simultaneous Branch (AND) (svg_diagram)</text>

<rect x="330" y="35" width="90" height="30" class="stepbox" />

<text x="345" y="55" class="lbl">Step_A</text>

<line x1="375" y1="65" x2="375" y2="85" class="lnk" />

<line x1="320" y1="85" x2="430" y2="85" class="trans" />

<text x="380" y="80" class="lbl">T1</text>

<line x1="320" y1="90" x2="430" y2="90" class="dtrans" />

<line x1="340" y1="90" x2="340" y2="130" class="lnk" />

<line x1="420" y1="90" x2="420" y2="130" class="lnk" />

<rect x="300" y="130" width="80" height="30" class="stepbox" />

<text x="310" y="150" class="lbl">Step_C1</text>

<rect x="390" y="130" width="80" height="30" class="stepbox" />

<text x="400" y="150" class="lbl">Step_C2</text>

</svg>

### Interaction with Other IEC 61131-3 Languages

**Key Points**

- SFC is often described as a "language of languages" because it structures *when* logic executes, while the referenced action bodies (written in ST, LD, FBD, or IL/legacy) define *what* logic executes.
- A common architectural pattern is to write step actions as calls to encapsulated Function Blocks, keeping the SFC chart itself readable as a pure state-sequence diagram.
- Transition conditions are frequently simple Boolean expressions in ST (e.g., `Sensor1 AND NOT Fault`) rather than complex logic, to keep the sequence's flow-of-control legible.

### Typical Applications

- Batch process control (e.g., mixing, filling, and dosing sequences in chemical or food processing)
- Machine sequencing (e.g., a multi-station assembly or packaging machine's cycle steps)
- Startup/shutdown sequencing for equipment where operations must occur in strict, auditable order
- Recipe-driven manufacturing where a sequence of process steps varies by product

### Advantages and Limitations

**Key Points**

- *Advantages*: Highly readable representation of process flow for non-programmers (operators, process engineers); a natural fit for documenting P&IDs and process narratives; simplifies commissioning by making the "current step" directly observable for troubleshooting.
- *Limitations*: Not well suited for purely combinational logic (e.g., complex interlocking without sequential state) — LD or FBD is typically more appropriate there; deep or highly branched charts can become difficult to maintain; behavior at the boundary of simultaneous/selection branches can vary subtly between vendor implementations, so charts intended to be portable across platforms should avoid relying on undocumented tie-breaking behavior. [Inference]

**Related Topics**

- Grafcet theoretical foundations and IEC 60848
- Function Block Diagram (FBD) Language
- Structured Text (ST) Language
- Ladder Diagram (LD) Language
- PLC Scan Cycle and Execution Models
- Batch Process Control and ISA-88
- State Machine Design Patterns in Industrial Control
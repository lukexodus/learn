## The Five Standard Programming Languages


### Overview

IEC 61131-3 is the international standard that defines programming languages for Programmable Logic Controllers (PLCs). It specifies five languages: two graphical, two textual, and one hybrid that can be graphical or structural in nature. The standard's goal is portability and a common mental model across vendors, so that an engineer trained on one platform can read and reason about logic on another.

The five languages are:

| Abbreviation | Full Name | Category | Origin Concept |
| --- | --- | --- | --- |
| LD | Ladder Diagram | Graphical | Electromechanical relay ladder schematics |
| FBD | Function Block Diagram | Graphical | Signal-flow and logic-gate circuit diagrams |
| ST | Structured Text | Textual | High-level languages (Pascal-like) |
| IL | Instruction List | Textual | Assembly-like mnemonics |
| SFC | Sequential Function Chart | Graphical / Organizational | Grafcet / Petri-net-style state sequencing |

**Key Points**

- IL is deprecated as of the third edition of IEC 61131-3 (2013); it remains widely encountered in legacy code but should not be chosen for new projects. [Unverified: exact level of vendor support for IL varies by product and version.]
- SFC is technically an organizational language: it structures a program into steps and transitions, while the actions and transition conditions inside are written in one of the other languages.
- Languages can be mixed within a single project, and often within a single Program Organization Unit (POU) hierarchy, depending on the vendor's implementation.
- Vendor implementations often support only a subset of the standard or add extensions, so behavior and syntax may vary.

### Shared Foundation: Program Organization Units and Data Types

All five languages operate on the same underlying model. Before comparing them, a brief refresher on the terms they share:

- **Program Organization Unit (POU):** the basic reusable container of code. IEC 61131-3 defines three POU types: Program, Function Block (FB), and Function.
- **Function:** stateless; returns a value determined only by its inputs.
- **Function Block:** stateful; retains internal data between calls through an instance (for example, a timer or counter).
- **Elementary data types:** BOOL, INT, DINT, REAL, TIME, STRING, and others.
- **Variables:** declared in sections such as `VAR_INPUT`, `VAR_OUTPUT`, `VAR`, and `VAR_GLOBAL`.

Any of the five languages can be used to implement a POU body, and the variable declaration model is the same regardless of language.

### 1. Ladder Diagram (LD)

**Concept**

Ladder Diagram represents logic as a circuit between two vertical power rails. Contacts (inputs/conditions) sit on horizontal rungs and energize coils (outputs). It mirrors relay-logic wiring diagrams, which makes it approachable to electricians and maintenance staff.

**Core Elements**

- **Normally Open (NO) contact** `--[ ]--`: passes power flow when the associated BOOL is TRUE.
- **Normally Closed (NC) contact** `--[/]--`: passes power flow when the BOOL is FALSE.
- **Coil** `--( )--`: writes the rung's power-flow state to a BOOL.
- **Set/Reset coils** `--(S)--` and `--(R)--`: latch a BOOL TRUE or FALSE.
- **Edge contacts:** positive (`P`) and negative (`N`) transition detection.
- **Function blocks and functions:** placed as boxes on the rung (timers, counters, comparisons).

**Evaluation Model**

Rungs are typically evaluated top to bottom, left to right, once per scan cycle. Series contacts behave as logical AND; parallel branches behave as logical OR.

**Example: Motor Start/Stop Seal-In Circuit**

The rung below shows a classic latching circuit. The rung is drawn in text form for illustration:

```plaintext
|        Start      Stop        Motor                          |
|---+----[ ]--------[/]----------( )---------------------------|
|   |                                                          |
|   |    Motor                                                 |
|   +----[ ]---------------------+                             |
```

Logic equivalent:

$$Motor = (Start \lor Motor) \land \lnot Stop$$

**Strengths**

- Highly readable for discrete, Boolean-dominated control.
- Excellent for online monitoring, since power flow is visualized live.
- Familiar to electrical maintenance personnel.

**Limitations**

- Becomes cumbersome for math-heavy, string, or data-structure-heavy logic.
- Large programs can become visually sprawling.

**Typical Use Cases:** interlocks, motor control, safety-related discrete logic, simple machine sequencing.

### 2. Function Block Diagram (FBD)

**Concept**

Function Block Diagram expresses logic as interconnected blocks, where each block has input and output pins and lines carry signals between them. It resembles digital-logic and process-control block diagrams.

**Core Elements**

- **Blocks:** standard operators (`AND`, `OR`, `NOT`, `ADD`, `GT`), standard function blocks (`TON`, `CTU`, `R_TRIG`), and user-defined blocks.
- **Connections:** lines linking outputs to inputs, defining data flow.
- **Variables and constants:** placed at the left (inputs) and right (outputs) of the network.
- **Execution order:** determined by data-flow dependencies, and in ambiguous cases by the tool's network ordering. [Unverified: exact ordering rules for feedback loops differ among vendors.]

**Example: On-Delay Timer Controlling an Alarm**

```plaintext
 Sensor ----+-----------+
|           |       +-------+
            +--[ AND ]--+-------| TON   |
 Enable ----+           |       |  IN Q |---- Alarm
|  T#5s-| PT ET |
                                +-------+
```

Equivalent Structured Text for comparison:

```iecst
TonInst(IN := Sensor AND Enable, PT := T#5s);
Alarm := TonInst.Q;
```

**Strengths**

- Natural for signal processing, analog handling, and process control (PID blocks, scaling, filtering).
- Encourages modular, reusable block design.
- Easy to trace data flow visually.

**Limitations**

- Complex conditional branching and loops are awkward.
- Dense networks can become hard to read.

**Typical Use Cases:** continuous control, PID loops, analog scaling, drive and motion function chains.

### 3. Structured Text (ST)

**Concept**

Structured Text is a high-level textual language whose syntax resembles Pascal. It supports assignments, conditionals, loops, and expressions, making it well suited to algorithms, calculations, and data handling.

**Core Constructs**

- **Assignment:** `:=`
- **Conditionals:** `IF ... THEN ... ELSIF ... ELSE ... END_IF;` and `CASE ... OF ... END_CASE;`
- **Loops:** `FOR ... TO ... BY ... DO ... END_FOR;`, `WHILE ... DO ... END_WHILE;`, `REPEAT ... UNTIL ... END_REPEAT;`
- **Flow control:** `EXIT;` and `RETURN;` (and `CONTINUE;` in the third edition)
- **Operators:** `+ - * / MOD ** AND OR XOR NOT = <> < > <= >=`
- **Comments:** `(* ... *)`

**Operator Precedence (highest to lowest)**

1. Parentheses `( )`
2. Function call
3. Exponentiation `**`
4. Negation `-`, complement `NOT`
5. Multiply `*`, divide `/`, `MOD`
6. Add `+`, subtract `-`
7. Comparison `<`, `>`, `<=`, `>=`
8. Equality `=`, `<>`
9. Boolean `AND` (`&`)
10. Boolean `XOR`
11. Boolean `OR`

**Example: Tank Level Control with Hysteresis**

```iecst
PROGRAM TankControl
VAR
    LevelPct   : REAL;
    PumpRun    : BOOL;
    LowLimit   : REAL := 20.0;
    HighLimit  : REAL := 80.0;
END_VAR

IF LevelPct <= LowLimit THEN
    PumpRun := TRUE;
ELSIF LevelPct >= HighLimit THEN
    PumpRun := FALSE;
END_IF;
END_PROGRAM
```

**Output**

When the level drops to 20% or below, the pump starts. It keeps running through the band between 20% and 80% (the value of `PumpRun` is retained because no branch executes there) and stops once the level reaches 80% or above.

**Example: Array Averaging with a FOR Loop**

```iecst
FUNCTION AverageOf : REAL
VAR_INPUT
    Samples : ARRAY[1..10] OF REAL;
END_VAR
VAR
    i   : INT;
    sum : REAL := 0.0;
END_VAR

FOR i := 1 TO 10 DO
    sum := sum + Samples[i];
END_FOR;

AverageOf := sum / 10.0;
END_FUNCTION
```

The computation is:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i$$

**Strengths**

- Compact and expressive for math, string handling, arrays, structures, and state machines.
- Familiar to programmers with software-engineering backgrounds.
- Works well with text-based version control and code review.

**Limitations**

- Less intuitive for electricians and technicians accustomed to relay logic.
- No live power-flow visualization by default, though many tools offer online value display.
- Unbounded loops can extend scan time and trigger watchdog faults.

**Typical Use Cases:** algorithms, recipe handling, data manipulation, communications parsing, complex state machines.

### 4. Instruction List (IL)

**Concept**

Instruction List is a low-level, assembly-like language in which each line contains one operator and optionally one operand. It operates on a single implicit register called the **accumulator** (also called the current result).

**Instruction Format**

```plaintext
[Label:]  OPERATOR  [Operand]  [(* Comment *)]
```

**Common Operators**

| Operator | Meaning |
| --- | --- |
| `LD` | Load operand into the accumulator |
| `ST` | Store accumulator to operand |
| `S` / `R` | Set / Reset operand if accumulator is TRUE |
| `AND`, `OR`, `XOR` | Boolean operation between accumulator and operand |
| `ADD`, `SUB`, `MUL`, `DIV` | Arithmetic |
| `GT`, `GE`, `EQ`, `NE`, `LE`, `LT` | Comparison |
| `JMP`, `JMPC`, `JMPCN` | Unconditional / conditional jump |
| `CAL` | Call a function block |
| `N` suffix | Negate operand (for example, `ANDN`) |
| `(` ... `)` | Deferred operation (parenthesized expression) |

**Example: Seal-In Motor Circuit in IL**

```iecst
LD    Start
OR    Motor
ANDN  Stop
ST    Motor
```

**Example: Calling a Timer**

```iecst
CAL   TonInst(IN := Sensor, PT := T#3s)
LD    TonInst.Q
ST    Alarm
```

**Status**

IL was deprecated in the third edition of the standard. Existing IL code remains common in legacy systems, and some vendors continue to support it. [Unverified: long-term vendor support timelines are not standardized.]

**Strengths**

- Very compact and close to the execution model, historically efficient on small controllers.

**Limitations**

- Poor readability and maintainability compared with other languages.
- Error-prone for large programs.
- Deprecated; not recommended for new development.

### 5. Sequential Function Chart (SFC)

**Concept**

Sequential Function Chart structures a program as a set of **steps** connected by **transitions**. It derives from Grafcet (IEC 60848) and is used to model processes that proceed through distinct states or phases.

**Core Elements**

- **Step:** a state of the process. At any moment a step is either active or inactive. The **initial step** is drawn with a double border.
- **Transition:** a Boolean condition (or expression) that, when TRUE and when all preceding steps are active, deactivates the preceding steps and activates the following steps.
- **Action:** logic associated with a step, written in LD, FBD, ST, or IL.
- **Action qualifier:** defines how and when an action executes relative to step activity.
- **Divergence and convergence:**
  - *Selection (alternative) branch:* exactly one path is taken, based on which transition becomes TRUE first (evaluation order matters).
  - *Simultaneous (parallel) branch:* multiple paths are activated together and must all complete before convergence.

**Action Qualifiers**

| Qualifier | Name | Behavior |
| --- | --- | --- |
| `N` | Non-stored | Active while the step is active |
| `S` | Set (stored) | Set on activation; remains until reset |
| `R` | Reset | Resets a stored action |
| `L` | Time limited | Active for a limited time after step activation |
| `D` | Time delayed | Starts after a delay from step activation |
| `P` | Pulse | Executes once on step activation |
| `SD` | Stored and delayed | Set after delay, remains until reset |
| `DS` | Delayed and stored | Set after delay if step is still active |
| `SL` | Stored and time limited | Set on activation, resets after a time limit |

**Example: Simple Fill-Mix-Drain Sequence**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Fill: StartButton
    Fill --> Mix: LevelHigh
    Mix --> Drain: MixTimer.Q
    Drain --> Idle: LevelEmpty
```

Step actions in ST (illustrative):

```iecst
(* Step Fill, qualifier N *)
InletValve := TRUE;

(* Step Mix, qualifier N *)
Agitator := TRUE;
MixTimer(IN := TRUE, PT := T#30s);

(* Step Drain, qualifier N *)
OutletValve := TRUE;
```

**Strengths**

- Clear representation of sequential and batch processes.
- Makes the current process state obvious during commissioning and troubleshooting.
- Supports parallel sequences natively.

**Limitations**

- Poorly suited to purely continuous or combinational logic.
- Implementation details (for example, the treatment of simultaneous branches and action-execution ordering) can differ by vendor.

**Typical Use Cases:** batch processes, machine cycles, start-up and shutdown sequences, packaging and assembly stations.

### Comparison Summary

| Criterion | LD | FBD | ST | IL | SFC |
| --- | --- | --- | --- | --- | --- |
| Representation | Graphical | Graphical | Text | Text | Graphical |
| Best for | Discrete logic | Signal/data flow | Algorithms, math | Legacy compact code | Sequences/states |
| Learning curve for electricians | Low | Medium | Higher | High | Medium |
| Math and data handling | Weak | Moderate | Strong | Awkward | Delegated to actions |
| Readability at scale | Moderate | Moderate | High (if well structured) | Low | High for sequencing |
| Status | Current | Current | Current | Deprecated | Current |

### Language Selection Guidance

```mermaid
flowchart TD
    A[Define the control task] --> B{Primarily sequential phases?}
    B -- Yes --> C[SFC for structure, other languages for actions]
    B -- No --> D{Mostly Boolean interlocks?}
    D -- Yes --> E[LD]
    D -- No --> F{Analog or signal-flow oriented?}
    F -- Yes --> G[FBD]
    F -- No --> H[ST for algorithms and data handling]
```

**Practical Guidelines**

- Choose the language that best matches the problem and the skills of the people who will maintain the code.
- Mixing languages is common: an SFC for the machine sequence, LD for interlocks inside actions, FBD for PID loops, and ST for calculations and data handling.
- Establish project conventions (language per POU type) to keep maintenance predictable.
- Avoid IL in new work.

### Common Pitfalls

- Assuming all vendors implement every language and every construct identically; behavior and syntax may vary.
- Writing large ST loops that lengthen the scan time and risk watchdog timeouts.
- Ambiguous FBD execution order when feedback connections exist.
- SFC selection branches evaluated in an order the programmer did not intend.
- Overusing `Set`/`Reset` coils in LD, which scatters the writes to a variable across the program and complicates debugging.
- Multiple writes to the same output from different rungs or POUs, where the last write in the scan wins.

**Conclusion**

The five IEC 61131-3 languages give PLC programmers a common vocabulary spanning relay-style logic (LD), signal-flow design (FBD), procedural programming (ST), low-level instruction sequences (IL), and state-based sequencing (SFC). Effective practice combines them according to the strengths of each, while treating IL as legacy.

**Related Topics**

- Program Organization Units (Programs, Functions, Function Blocks)
- IEC 61131-3 elementary and derived data types
- Standard function blocks (timers, counters, edge detectors)
- SFC action qualifiers and step flags in depth
- Scan cycle and task configuration
- Object-oriented extensions in IEC 61131-3 Edition 3 (methods, interfaces, inheritance)
- PLCopen XML for exchanging programs between tools
- Structured coding standards and naming conventions for PLC projects
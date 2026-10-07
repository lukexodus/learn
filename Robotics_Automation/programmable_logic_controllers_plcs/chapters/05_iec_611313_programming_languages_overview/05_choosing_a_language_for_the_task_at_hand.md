## Choosing a Language for the Task at Hand


### Overview

IEC 61131-3 defines five programming languages: **Ladder Diagram (LD)**, **Function Block Diagram (FBD)**, **Structured Text (ST)**, **Instruction List (IL)**, and **Sequential Function Chart (SFC)**. Each is a different way to express the same underlying execution model, and all of them operate on the same variables, data types, and **Program Organization Units (POUs)**. A POU is the standard's reusable code container: a Program, Function, or Function Block, each with a declaration part and a body written in one of the five languages.

Because the languages are interchangeable at the POU level, language choice is an engineering decision rather than a technical constraint. The goal is to pick the representation that makes the logic easiest to write correctly, verify, commission, and maintain over the life of the machine or process.

**Key Points**

- No language is universally best. Each fits a class of problems.
- Mixing languages within one project is normal and often preferable.
- The people who will maintain the code are a first-class selection criterion.
- IL is deprecated in Edition 3 (2013) of the standard and should not be chosen for new work. [Unverified: vendor support for IL varies by product and version.]
- Vendors implement subsets or extensions of the standard, so availability and behavior of each language may vary by platform.

### Language Profiles

| Language | Nature | Core Strength | Core Weakness |
| --- | --- | --- | --- |
| LD | Graphical, relay-style | Discrete interlocks; live power-flow visualization | Poor for math, strings, and data structures |
| FBD | Graphical, signal flow | Analog handling, PID, reusable block chains | Awkward for branching and loops |
| ST | Textual, Pascal-like | Algorithms, data handling, state machines | Less intuitive for relay-trained technicians |
| IL | Textual, assembly-like | Compact, close to execution | Low readability; deprecated |
| SFC | Graphical, step/transition | Sequences, batch phases, machine cycles | Unsuited to purely combinational logic |

### Selection Criteria

Evaluate each candidate language against the following criteria.

| Criterion | Question to Ask |
| --- | --- |
| Problem nature | Is the logic Boolean, analog, algorithmic, or sequential? |
| Maintainer skills | Who will troubleshoot this at 3 a.m.: electricians, controls engineers, or software developers? |
| Diagnostics | Will online power-flow or signal animation help isolate faults? |
| Complexity | How many conditions, branches, and data items are involved? |
| Reusability | Will this logic be packaged as a library block and reused? |
| Safety and certification | Does the project or safety toolchain restrict the permitted languages? |
| Platform support | Does the target PLC and IDE support this language well? |
| Team and company standards | Is there a mandated language per POU type? |
| Performance and scan time | Does the logic involve loops or heavy computation? |
| Testability | Can it be unit tested and version controlled effectively? |

### Decision Flow

```mermaid
flowchart TD
    A[Define the control task] --> B{Distinct phases or steps in order?}
    B -- Yes --> C[SFC for the sequence structure]
    C --> C1[Write step actions and transition conditions in LD, FBD, or ST]
    B -- No --> D{Mostly Boolean interlocks and permissives?}
    D -- Yes --> E[LD]
    D -- No --> F{Analog signals, PID, scaling, filtering?}
    F -- Yes --> G[FBD, or ST wrapped in a function block]
    F -- No --> H{Arrays, strings, math, parsing, or complex branching?}
    H -- Yes --> I[ST]
    H -- No --> J[Use the team's default language]
```

### Matching Tasks to Languages

#### Discrete Interlocks and Motor Control: LD

Ladder Diagram maps directly to relay-logic thinking. Series contacts behave as AND, parallel branches as OR, and coils write results. It excels when the logic is a handful of Boolean conditions and when technicians need to watch power flow live.

**Example: Seal-In Circuit**

```plaintext
|        Start      Stop        Motor                          |
|---+----[ ]--------[/]----------( )---------------------------|
|   |                                                          |
|   |    Motor                                                 |
|   +----[ ]---------------------+                             |
```

$$Motor = (Start \lor Motor) \land \lnot Stop$$

The same logic in ST:

```iecst
Motor := (Start OR Motor) AND NOT Stop;
```

For a single rung, both are clear. As the number of conditions grows, LD sprawls across many rungs while ST stays compact, but LD retains the diagnostic advantage of live contact coloring.

#### Analog Processing and Control Loops: FBD

Function Block Diagram shows data flow between blocks, which suits scaling, filtering, comparison, and PID chains. Each block's inputs and outputs are visible at a glance, and the diagram resembles process-control drawings.

```plaintext
 AI_Raw --> [Scale] --> [Filter] --> [PID] --> AO_Valve
                                      ^
                                  SetPoint
```

For loops that reference many parameters, an alternative is to encapsulate the chain in a function block and call it from ST or FBD.

#### Algorithms, Math, and Data Handling: ST

Structured Text provides `IF`, `CASE`, `FOR`, `WHILE`, and `REPEAT` constructs along with arrays, structures, and string functions. It is the natural choice for calculations, recipe handling, communications parsing, sorting, and state machines.

**Example: Moving Average with a FOR Loop**

```iecst
FUNCTION MovingAvg : REAL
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

MovingAvg := sum / 10.0;
END_FUNCTION
```

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i$$

Expressing this in LD or FBD would require unrolling the loop into ten additions or relying on a vendor-specific array instruction, which is clumsier.

#### Sequences and State-Based Processes: SFC

Sequential Function Chart models a process as **steps** (states) connected by **transitions** (Boolean conditions). It makes the current machine state obvious during commissioning and supports parallel branches natively. The logic inside each step (the **action**) is written in LD, FBD, or ST.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Fill: StartButton
    Fill --> Heat: LevelHigh
    Heat --> Drain: TempReached
    Drain --> Idle: LevelEmpty
```

SFC is an organizational language: it structures the program, while other languages implement the details. Implementation details such as action execution ordering and simultaneous-branch handling may differ by vendor.

#### Legacy Code: IL

IL uses an accumulator model with one operator and operand per line.

```iecst
LD    Start
OR    Motor
ANDN  Stop
ST    Motor
```

Choose IL only to maintain existing code. For new work, ST offers the same low-level clarity with far better readability.

### ST Versus LD Versus FBD for State Machines

Sequential logic can be built in several ways, and the choice illustrates the tradeoffs.

| Approach | Strengths | Weaknesses |
| --- | --- | --- |
| SFC | Visual state, built-in parallelism, easy commissioning | Tool and vendor variation; overhead for very small sequences |
| ST with `CASE` on an enumeration | Compact, testable, portable text, easy diffs | State not visible graphically unless online monitoring is used |
| LD with step bits and set/reset coils | Familiar to electricians | Scattered writes, hard to verify, race-prone |

**Example: ST State Machine**

```iecst
TYPE E_Cycle : (Idle, Fill, Heat, Drain); END_TYPE

FUNCTION_BLOCK BatchSeq
VAR_INPUT
    Start, LevelHigh, TempOK, LevelEmpty : BOOL;
END_VAR
VAR_OUTPUT
    InletValve, Heater, OutletValve : BOOL;
END_VAR
VAR
    State : E_Cycle := Idle;
END_VAR

CASE State OF
    Idle:  IF Start THEN State := Fill; END_IF;
    Fill:  IF LevelHigh THEN State := Heat; END_IF;
    Heat:  IF TempOK THEN State := Drain; END_IF;
    Drain: IF LevelEmpty THEN State := Idle; END_IF;
END_CASE;

InletValve  := (State = Fill);
Heater      := (State = Heat);
OutletValve := (State = Drain);
END_FUNCTION_BLOCK
```

**Output**

Outputs are derived from the state in one place, so each output has exactly one writer. This avoids the multiple-write problem common in LD step-bit designs, where the last write in the scan wins.

### Mixing Languages Effectively

A common architecture assigns a language to each layer of the software.

```mermaid
flowchart TD
    M[Main PROGRAM: ST or FBD wiring of instances] --> S[Machine sequence: SFC]
    M --> I[Interlocks and permissives: LD]
    M --> P[PID and analog chains: FBD]
    M --> D[Calculations, recipes, comms: ST function blocks]
    S --> A[Step actions: LD, FBD, or ST]
```

**Guidelines**

- Use the **top-level Program** to wire together function block instances and map I/O.
- Implement **devices** (valves, drives, PID loops) as function blocks with a consistent interface, in whichever language suits the internals.
- Use **functions** for stateless calculations, typically in ST.
- Use **SFC** for the machine or process sequence when phases are clear.
- Keep each POU in a single language to make it easier to read and review.
- Document the project's language conventions in a coding standard.

### Scan Time, Determinism, and Performance

The language does not change the fundamental execution model: the runtime evaluates the logic once per scan within its task. Some considerations remain.

- ST loops (`FOR`, `WHILE`) execute entirely within one scan. A loop with a large or unbounded iteration count extends scan time and can trigger a watchdog fault.
- FBD execution order follows data dependencies, and feedback connections can make ordering ambiguous. [Unverified: ordering rules for feedback loops differ among vendors.]
- LD rung order affects results when a rung reads a value written by a later rung, because the reader sees the previous scan's value.
- Compiled efficiency differences between languages are typically small on modern controllers. [Unverified: benchmarks depend on the compiler, target, and code.]

### Maintenance and Human Factors

| Factor | Implication |
| --- | --- |
| Electricians and technicians | LD and FBD allow live diagnostics without programming knowledge |
| Software-trained engineers | ST supports refactoring, code review, and text diffs |
| Version control | Text (ST) diffs cleanly. Graphical languages depend on the tool's export format, such as PLCopen XML |
| Onboarding | A uniform standard reduces the learning curve, and unusual mixes increase it |
| Long-term support | Choose languages the vendor is likely to keep supporting |

[Inference: matching the language to the maintainers' skills usually reduces lifecycle cost more than optimizing for authoring speed.]

### Quick Selection Table

| Task | Recommended Language | Reason |
| --- | --- | --- |
| Start/stop, seal-in, permissives | LD | Direct relay analogy, live diagnostics |
| Simple Boolean interlock chains | LD or FBD | Both clear at small scale |
| Analog scaling and filtering | FBD or ST | Signal-flow clarity or compact math |
| PID loop wiring | FBD | Visible parameters and connections |
| Recipes, arrays, structures | ST | Native data handling |
| String parsing, protocol handling | ST | String functions and loops |
| Batch and machine sequence | SFC (with ST or LD actions) | Explicit steps and transitions |
| Motion or drive function chains | FBD, or vendor libraries | Block-based data flow |
| Complex state machines | ST `CASE` or SFC | Single writer per output |
| Maintaining legacy IL | IL | Compatibility only |
| New low-level logic | ST | IL is deprecated |

### Common Pitfalls

- Choosing a language for personal preference without considering the maintenance team.
- Forcing algorithmic work into LD, producing sprawling rungs that are hard to verify.
- Writing sequences with LD step bits and scattered set/reset coils, which invites multiple writers and race conditions.
- Mixing languages within a single POU where the tool or team cannot review it effectively.
- Selecting IL for new development.
- Assuming a construct available in one vendor's language implementation exists in another. Behavior and syntax may vary.
- Writing large ST loops that risk watchdog timeouts.
- Ignoring an organization's or safety toolchain's language restrictions until late in the project.

**Conclusion**

Choosing an IEC 61131-3 language is a matter of fitting representation to problem and people. LD suits discrete interlocks and live diagnostics, FBD suits analog and signal-flow work, ST suits algorithms and data handling, SFC suits sequencing, and IL remains only as legacy. Effective projects combine languages by layer, keep each POU in one language, and record the conventions in a project standard so that the code stays readable and maintainable.

**Related Topics**

- The five standard programming languages in detail
- Program organization units: programs, functions, function blocks
- Variable declarations, scope, and naming
- SFC action qualifiers and step flags
- State machine design patterns in ST
- PLCopen coding guidelines and project coding standards
- PLCopen XML and cross-tool portability
- Scan cycle, task configuration, and watchdog behavior
- Vendor language support (Siemens LAD/FBD/SCL/STL/GRAPH, Rockwell ladder/ST/FBD/SFC, CODESYS)
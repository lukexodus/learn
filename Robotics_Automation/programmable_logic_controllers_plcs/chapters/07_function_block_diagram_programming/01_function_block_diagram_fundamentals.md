## Function Block Diagram Fundamentals


### Overview

**Function Block Diagram (FBD)** is one of the five programming languages defined by IEC 61131-3. It is a graphical, data-flow language in which a program is drawn as a network of **blocks** (functions and function block instances) connected by **lines** (also called wires or connections) that carry values from outputs to inputs. It derives from signal-flow and logic-gate circuit diagrams and process-control block diagrams.

A **Program Organization Unit (POU)** is the standard's reusable code container: a Program, Function, or Function Block, each with a declaration part and a body. An FBD body is composed of one or more **networks**, and it shares the same variable declaration model (`VAR`, `VAR_INPUT`, `VAR_OUTPUT`, and so on) as the other four languages.

A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. FBD networks are evaluated once per scan of the owning task, in an order determined by data dependencies.

**Key Points**

- FBD expresses **data flow**: the value on a line is produced by one block output and consumed by one or more block inputs.
- Any data type can flow along a line (BOOL, INT, REAL, TIME, structures, and so on), provided the connected pins have compatible types. This differs from Ladder Diagram (LD), where power flow is Boolean.
- FBD suits analog handling, signal conditioning, PID and control loops, and reusable block chains. It is less natural for complex branching and loops, where Structured Text (ST) is usually clearer.
- Editor behavior, execution-order rules for ambiguous cases, and graphical limits vary by vendor. Behavior and syntax may vary by product and version.

### Core Elements

| Element | Description |
| --- | --- |
| **Block** | A rectangle representing a function or a function block instance, with input pins on the left and output pins on the right |
| **Function** | A stateless block (for example `ADD`, `GT`, `SEL`, `LIMIT`) whose outputs depend only on its inputs |
| **Function block instance** | A stateful block (for example `TON`, `CTU`, `R_TRIG`, or a user-defined block) with a name, called an instance name, shown above the block |
| **Input variable / constant** | A variable or literal drawn to the left of a block and connected to an input pin |
| **Output variable** | A variable drawn to the right of a block and connected to an output pin, receiving its value |
| **Connection line** | A line joining an output pin (or variable) to one or more input pins (or variables) |
| **Connector / continuation** | A named label pair that joins two parts of a network without drawing a long line |
| **Jump and label** | Redirects execution to a label within the POU (support varies) |
| **Return** | Exits the POU early (support varies) |
| **Network** | A group of connected elements drawn as one unit, often numbered and commented separately |

### Anatomy of a Block

```plaintext
            Instance name
            +-----------+
 IN1  ------|           |------ OUT1
 IN2  ------|  BLOCK    |------ OUT2
 EN   ------|   TYPE    |------ ENO
            +-----------+
```

| Part | Meaning |
| --- | --- |
| Block type name | Written inside the block, for example `TON` or `ADD` |
| Instance name | Written above a function block, identifying its own copy of internal data |
| Input pins | Left side, receive values |
| Output pins | Right side, produce values |
| `EN` (optional) | Enable input. When FALSE the block is not executed |
| `ENO` (optional) | Enable output. TRUE if the block executed without error, otherwise FALSE |
| Negation circle | A small circle on a BOOL pin inverts the signal at that pin |
| Edge markers | `>` (rising) or `<` (falling) on a BOOL input pin request edge detection on that input (support varies) |

Functions have no instance name because they hold no state. A function block instance is declared as a variable, and each instance owns its internal data.

### A First Example

The following network turns on an alarm when a level sensor has been TRUE for 5 seconds while the system is enabled.

```plaintext
 Sensor ----+
|     +-------+
            +-----| AND   |------+
 Enable ----+     +-------+      |    +-----------+
                                 +----| IN      Q |---- Alarm
                          T#5s -------| PT     ET |
                                      +-----------+
                                         TonInst
                                          (TON)
```

Equivalent Structured Text:

```iecst
TonInst(IN := Sensor AND Enable, PT := T#5s);
Alarm := TonInst.Q;
```

The value produced by the `AND` block travels along the line into the `IN` pin of the `TON` instance. The `TON` output `Q` is written to the variable `Alarm`.

### Data Flow and Execution Order

```mermaid
flowchart LR
    A[Sensor] --> AND1[AND]
    B[Enable] --> AND1
    AND1 --> T[TON instance]
    P[T#5s] --> T
    T --> Q[Alarm]
```

The runtime evaluates a block only after all blocks that feed its inputs have been evaluated. This dependency ordering is determined by the connections.

| Situation | Execution Order |
| --- | --- |
| Blocks joined by a connection line | The producer executes before the consumer |
| Independent blocks in the same network | Order is implementation dependent, and does not affect results unless they share variables |
| Blocks writing or reading the same variable | Order matters, and many tools let you set an explicit **execution order number** |
| Feedback loops (an output routed back to an input of an earlier block) | Ambiguous, and each tool has its own rule or requires an explicit feedback variable |
| Multiple networks in one POU | Typically evaluated top to bottom, once per scan |

[Unverified: ordering of independent blocks, feedback-loop handling, and execution-number conventions differ among vendors.]

**Key Points**

- Never rely on the ordering of independent blocks that read and write a shared variable. Make the dependency explicit in the drawing, or set the execution order deliberately.
- A block that reads a variable written by a later network sees the previous scan's value, as in other languages.

### Variables, Constants, and Types

Values on lines must match the data types of the pins they connect.

| Concept | Description |
| --- | --- |
| Typed pins | Each pin has a data type, and the connection must be type compatible |
| Implicit conversion | Some tools allow widening conversions automatically. Others require an explicit conversion function such as `INT_TO_REAL` |
| Literals | Constants such as `T#5s`, `100`, `TRUE`, and `3.14` may be placed directly on an input |
| Overloaded functions | Generic functions such as `ADD` accept related types (`INT`, `DINT`, `REAL`, `TIME`), with the type chosen from the connected operands |
| Extensible functions | Functions such as `ADD`, `AND`, `OR`, `MAX`, and `MIN` accept a variable number of inputs |

**Explicit Type Conversion Example**

```plaintext
 Raw_Count (INT) ---| INT_TO_REAL |--- (REAL) ---| MUL |--- Scaled (REAL)
                                     Gain (REAL) ---|     |
```

```iecst
Scaled := INT_TO_REAL(Raw_Count) * Gain;
```

### Standard Functions Commonly Used in FBD

| Category | Examples |
| --- | --- |
| Boolean | `AND`, `OR`, `XOR`, `NOT` |
| Arithmetic | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `EXPT`, `ABS`, `SQRT` |
| Comparison | `GT`, `GE`, `EQ`, `NE`, `LE`, `LT` |
| Selection | `SEL`, `MAX`, `MIN`, `LIMIT`, `MUX` |
| Type conversion | `INT_TO_REAL`, `REAL_TO_INT`, `TRUNC`, `BOOL_TO_INT` |
| Bit shift and rotate | `SHL`, `SHR`, `ROL`, `ROR` |
| String | `LEN`, `LEFT`, `RIGHT`, `CONCAT`, `FIND` |

### Standard Function Blocks Commonly Used in FBD

| Category | Function Blocks | Notes |
| --- | --- | --- |
| Bistable | `SR` (set dominant), `RS` (reset dominant) | Memory elements with explicit dominance |
| Edge detection | `R_TRIG`, `F_TRIG` | One-execution pulse on a rising or falling edge of `CLK` |
| Counters | `CTU`, `CTD`, `CTUD` | Count events, with preset and reset inputs |
| Timers | `TON` (on-delay), `TOF` (off-delay), `TP` (pulse) | Time-based outputs, bounded by task cycle time |

Each function block instance stores its own state, so each instance must be a separate variable. [Unverified: exact parameter names follow the standard in most tools but may differ in some.]

### Worked Example 1: Analog Scaling and Limiting

Convert a raw 0 to 27648 analog input to an engineering value of 0 to 100 and limit it to a safe range.

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \cdot (y_{max} - y_{min})$$

```plaintext
 Raw_AI --| INT_TO_REAL |--| SUB |--| DIV |--| MUL |--| ADD |--| LIMIT |-- Level_Pct
                           (- 0)    (/ 27648.0) (* 100.0) (+ 0.0)  MN=0.0
                                                                    MX=100.0
```

```iecst
Level_Pct := LIMIT(MN := 0.0, IN := (INT_TO_REAL(Raw_AI) / 27648.0) * 100.0, MX := 100.0);
```

**Output**

With `Raw_AI = 13824`, the computation gives $\frac{13824}{27648} \cdot 100 = 50.0$, and the `LIMIT` block passes it unchanged. A raw value above the range is clamped to 100.0.

In practice, scaling like this is packaged once as a reusable function and dropped into networks as a single block.

### Worked Example 2: Motor Start/Stop With Feedback Supervision

```iecst
VAR
    Start_PB    : BOOL;      (* TRUE when pressed *)
    Stop_Ok     : BOOL;      (* TRUE when unpressed, NC wiring *)
    Overload_Ok : BOOL;      (* TRUE when healthy *)
    Run_Fbk     : BOOL;
    Motor_Run   : BOOL;
    FbkTmr      : TON;
    Fbk_Fault   : BOOL;
END_VAR
```

```plaintext
 Start_PB ----+
|   +------+
 Motor_Run ---+---| OR   |---+
                  +------+   |   +------+
 Stop_Ok ------------------------| AND  |---- Motor_Run
 Overload_Ok ------------------- |      |
 (NOT Fbk_Fault) --------------- +------+

 Motor_Run ---+
|   +------+        +-------+
 Run_Fbk -o---+---| AND  |--------| TON   |---- Fbk_Fault
                  +------+        |  IN Q |
                          T#3s ---|  PT   |
                                  +-------+
```

The small circle (`o`) on `Run_Fbk` denotes negation.

```iecst
Motor_Run := (Start_PB OR Motor_Run) AND Stop_Ok AND Overload_Ok AND NOT Fbk_Fault;
FbkTmr(IN := Motor_Run AND NOT Run_Fbk, PT := T#3s);
Fbk_Fault := FbkTmr.Q;
```

$$Motor\_Run = (Start\_PB \lor Motor\_Run) \land Stop\_Ok \land Overload\_Ok \land \lnot Fbk\_Fault$$

The output `Motor_Run` is fed back into the `OR` block. This **feedback** is what makes the circuit remember its state, and it is the case where execution order and feedback handling need care. Many tools require the feedback to pass through a named variable, as drawn here. Alternatively, use an `SR` or `RS` block so that memory and dominance are explicit.

### Worked Example 3: Rising-Edge Count With a Reusable Block

```iecst
VAR
    PartSensor  : BOOL;
    PartEdge    : R_TRIG;
    PartCounter : CTU;
    Reset_PB    : BOOL;
END_VAR

PartEdge(CLK := PartSensor);
PartCounter(CU := PartEdge.Q, RESET := Reset_PB, PV := 100);
```

```plaintext
 PartSensor --| R_TRIG |-- Q ---| CTU |-- Q  --- Batch_Full
              PartEdge      CU  |     |-- CV --- Part_Count
              Reset_PB ---- RESET|     |
                       100 ---- PV|     |
                                  +-----+
                               PartCounter
```

The `R_TRIG` instance turns a held sensor level into a one-scan pulse, so each part produces one count. A compliant `CTU` already detects rising edges on `CU`, and the explicit edge block is shown to make the mechanism visible. [Unverified: counter edge behavior and parameter names depend on the vendor implementation.]

### Worked Example 4: Conditional Execution With EN/ENO

```plaintext
 Enable ---- EN --| DIV |-- ENO --- Div_Ok
 Num (REAL) ------| IN1 |
 Den (REAL) ------| IN2 |--- Ratio
```

When `Enable` is FALSE, the block is not executed, `ENO` is FALSE, and `Ratio` keeps its previous value (the standard does not define a reset of outputs for a skipped function). When `Enable` is TRUE and the operation succeeds, `ENO` is TRUE. Chaining `ENO` into the `EN` of the next block creates a sequence that stops at the first failure.

**Key Points**

- A **skipped function block** does not update its internal state. A timer or edge detector with `EN` FALSE will not see the current input, so its behavior after re-enabling can differ from expectations.
- Use `EN` sparingly on stateful blocks, and never rely on it to reset them. [Unverified: skipped-instance and `ENO` semantics on error depend on the block and runtime.]

### Building Reusable Function Blocks in FBD

A user-defined function block can be written in FBD and then used as a single block elsewhere, which keeps networks short.

```iecst
FUNCTION_BLOCK ValveCtrl
VAR_INPUT
    OpenReq    : BOOL;
    CloseReq   : BOOL;
    OpenFbk    : BOOL;
    CloseFbk   : BOOL;
    TravelTmo  : TIME := T#10s;
END_VAR
VAR_OUTPUT
    OpenCmd    : BOOL;
    CloseCmd   : BOOL;
    Fault      : BOOL;
END_VAR
VAR
    TravelTmr  : TON;
END_VAR
(* Body drawn in FBD *)
END_FUNCTION_BLOCK
```

```mermaid
flowchart TD
    A[Define interface: VAR_INPUT and VAR_OUTPUT] --> B[Draw body as FBD networks]
    B --> C[Declare internal instances in VAR]
    C --> D[Instantiate block per device: V101, V102, ...]
    D --> E[Wire instance inputs and outputs in the calling program]
```

Each instance (`V101`, `V102`) has its own `TravelTmr` and state. Hardware addresses stay in the calling program, so the block remains portable.

### FBD Compared With Other Languages

| Aspect | FBD | LD | ST |
| --- | --- | --- | --- |
| Model | Data flow between blocks | Power flow between rails | Statement sequence |
| Signal types | Any data type on lines | Boolean power flow (data via boxes) | Any |
| Best for | Analog, PID, signal chains, reusable blocks | Discrete interlocks | Algorithms, loops, arrays, strings |
| Branching and loops | Awkward | Awkward | Natural |
| Live diagnostics | Live values shown on lines | Highlighted power flow | Value display |
| Version control | Depends on tool format, such as PLCopen XML | Same | Clean text diffs |

The same logic in the three languages:

```iecst
(* ST *)
Out := (A AND NOT B) OR C;
```

```plaintext
 FBD:   A --+                    
| AND |-- x --+
       B -o-+              | OR |-- Out
                     C ----+
```

```plaintext
 LD:  |---+---[ A ]---[/ B ]---+---( Out )---|
|   |                    |              |
|   +---[ C ]------------+              |
```

### Layout and Readability Guidelines

| Guideline | Reason |
| --- | --- |
| Flow left to right, top to bottom | Matches the reading direction and the usual evaluation direction |
| One network per purpose, with a comment | Easier to test, monitor, and review |
| Avoid crossing lines | Crossings hide connectivity. Use connectors or intermediate variables instead |
| Use named intermediate variables for reused or important signals | Improves monitoring and breaks long chains |
| Show instance names for every function block | Makes monitoring and cross-references meaningful |
| Keep networks small enough to fit one screen | Long networks are hard to verify |
| Use connectors sparingly and name them descriptively | Overuse turns the diagram into a hidden web |
| Prefer explicit feedback variables | Avoids tool-specific feedback ordering |
| Group related blocks visually | Reflects the structure of the control task |

### Online Monitoring and Debugging

- Most tools display the **live value** next to each line or pin, and highlight Boolean lines in a distinct color when TRUE.
- Instance data can be inspected by name, for example `PartCounter.CV` or `TonInst.ET`.
- Check the value **on the line entering** a suspect block, and the value leaving it, to locate where a signal deviates.
- A negation circle changes the value seen by the block relative to the value on the line, so read pin values carefully.
- Forcing or writing values changes program behavior and must follow the site's safety rules.
- Use the tool's cross-reference to find every writer of a variable, since multiple writers cause the last write in the scan to win.

### Best Practices

- Use FBD where signal flow is the natural view: scaling, filtering, comparison, PID chains, and calls to reusable device blocks.
- Keep each POU to a single language, and record project language conventions in a coding standard.
- Give every output variable exactly **one writer**.
- Instantiate each timer, counter, and edge detector once per purpose, and execute it every scan.
- Draw feedback through an explicit, named variable, and set execution order deliberately where a tool permits.
- Match pin types explicitly with conversion functions instead of relying on implicit conversion.
- Keep hardware addressing in the top-level program, and pass values into reusable function blocks through their interfaces.
- Wire stop and protective devices normally closed, and use the TRUE-when-healthy state in the logic.
- Do not implement safety functions in standard FBD. Use certified safety components. [Unverified: required performance levels depend on the machine, region, and standards applied.]
- Move complex branching, loops, and string or array handling into Structured Text function blocks, and call them from FBD.

### Common Pitfalls

- Assuming the drawn position of independent blocks defines their execution order.
- Creating feedback loops without a clear, tool-supported rule, producing ambiguous or one-scan-delayed behavior.
- Skipping a timer, counter, or edge detector with `EN` FALSE or a jump, so its state goes stale.
- Sharing one function block instance between unrelated signals.
- Connecting mismatched types, or depending on implicit conversions that another platform will reject.
- Writing the same output variable in more than one network.
- Reading a variable above the network that writes it and seeing a one-scan lag.
- Overlooking a negation circle on a pin when reading a diagram.
- Building very wide, crossing-heavy networks that cannot be verified by eye.
- Placing hardware addresses inside reusable blocks, reducing portability.
- Assuming block names, pin names, and graphical features are identical across vendors.

**Conclusion**

Function Block Diagram expresses control logic as blocks connected by typed data lines, which makes it a natural fit for analog processing, signal conditioning, and reusable device blocks. Correct FBD design rests on understanding data-flow evaluation order, keeping one writer per variable, treating feedback and `EN`/`ENO` behavior with care, executing stateful blocks every scan, and matching data types explicitly. Combined with clear layout, named intermediate signals, and encapsulation of complex logic in reusable function blocks, these practices produce networks that are readable, testable, and maintainable.

**Related Topics**

- Function blocks versus functions and instantiation
- Data flow and execution order in FBD networks
- Standard function blocks: timers, counters, bistables, edge detectors
- Analog signal scaling, filtering, and limiting
- PID and closed-loop control blocks
- EN/ENO handling and error propagation
- Feedback loops and execution-order control
- Creating user-defined function blocks and libraries
- Converting between FBD, LD, and ST
- PLCopen XML for exchanging FBD networks between tools
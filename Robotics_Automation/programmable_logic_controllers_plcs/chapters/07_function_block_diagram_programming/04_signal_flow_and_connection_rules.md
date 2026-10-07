## Signal Flow and Connection Rules


### Overview

**Function Block Diagram (FBD)** is the IEC 61131-3 graphical data-flow language. A program body is drawn as one or more **networks**: groups of **blocks** (functions and function block instances) joined by **connection lines** that carry values from outputs to inputs. The value on a line is produced by exactly one source and may be consumed by one or more sinks. Understanding how signals flow, and which connections are legal, is what separates a diagram that merely looks right from one that compiles, executes deterministically, and behaves identically across scans.

A **Program Organization Unit (POU)** is the standard's reusable code container (Program, Function, or Function Block), with a declaration part and a body. An FBD body shares the variable declaration model used by the other four languages. A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. FBD networks are evaluated once per scan of the owning task, in an order determined by data dependencies.

**Key Points**

- Signals flow from **outputs** (right side of a block, or a variable on the left of the network) to **inputs** (left side of a block, or a variable on the right of the network). The dominant drawing direction is left to right.
- Every connection must join compatible **data types**. Lines can carry any type (BOOL, INT, REAL, TIME, STRING, structures, arrays), not only Boolean.
- A block executes only after all blocks feeding its inputs have executed. This defines the evaluation order.
- Editors differ on execution-order numbering, feedback handling, implicit conversions, and graphical limits. Behavior and syntax may vary by product and version.

### Elements That Take Part in Signal Flow

| Element | Role in Signal Flow |
| --- | --- |
| **Input variable or literal** | Source of a value, drawn to the left of the network |
| **Output variable** | Sink that receives a value, drawn to the right of the network |
| **Function** | Stateless block. Output depends only on the current inputs |
| **Function block instance** | Stateful block. Output depends on inputs and instance memory |
| **Connection line** | Carries one value from one source to one or more sinks |
| **Connector / continuation** | Named label pair that joins two line ends without drawing a long line |
| **Negation circle** | Inverts a BOOL at a pin |
| **Edge marker** | Requests edge detection on a BOOL input pin (support varies) |
| **`EN` / `ENO` pins** | Optional control pins that enable execution and report success |
| **Jump, label, return** | Redirect execution flow (support varies) |

### Direction and Cardinality Rules

| Rule | Explanation |
| --- | --- |
| Output to input only | A line joins an output pin (or input variable) to an input pin (or output variable). Output-to-output and input-to-input connections are illegal |
| One source per input | An input pin accepts exactly one incoming line. Two outputs cannot drive one input |
| Fan-out allowed | One output may feed any number of inputs (branch points) |
| Unconnected inputs | Take the declared default value, or the last value for an FB, depending on the tool. Behavior varies. [Unverified: confirm how the target tool treats unwired inputs] |
| Unconnected outputs | Permitted. The value is simply not used |
| Literals on inputs | Allowed on most input pins, but not on `VAR_IN_OUT` pins |
| Variables on outputs | An output pin may drive a variable (which must be writable, not a constant) |

```mermaid
flowchart LR
    A[Sensor] --> AND1[AND]
    B[Enable] --> AND1
    AND1 --> T[TON instance]
    AND1 --> N[NOT]
    P[T#5s] --> T
    T --> Q[Alarm]
    N --> Z[Idle_Lamp]
```

Here the output of `AND1` fans out to two sinks. Each sink receives the same value in the same scan.

### Data Type Compatibility

Every connected pair of pins must have compatible types.

| Situation | Typical Handling |
| --- | --- |
| Identical types | Always legal |
| Widening within a family (for example `INT` to `DINT`) | Allowed implicitly by many tools, and by the standard's rules for some cases |
| Narrowing (for example `DINT` to `INT`, `REAL` to `INT`) | Requires an explicit conversion function, since range or precision may be lost |
| Different families (`INT` to `REAL`, `BOOL` to `INT`) | Explicit conversion (`INT_TO_REAL`, `BOOL_TO_INT`) |
| Overloaded functions (`ADD`, `GT`, `MAX`) | Type is inferred from the connected operands, which must be of one related type |
| Structures and arrays | Type must match exactly |
| Enumerations | Enumeration types are not interchangeable with integers without conversion |

**Explicit Conversion Example**

```plaintext
 Raw_Count (INT) --| INT_TO_REAL |--(REAL)--| MUL |-- Scaled (REAL)
                                Gain (REAL)-|     |
```

```iecst
Scaled := INT_TO_REAL(Raw_Count) * Gain;
```

**Overloaded Function Operand Rule**

Both operands of an overloaded function must resolve to one type. A mixed connection is rejected, or converted implicitly, depending on the tool:

```iecst
(* Portable: convert explicitly so both operands are REAL *)
Sum := INT_TO_REAL(Count) + Setpoint;
```

**Key Points**

- Rely on explicit conversions for portability, because implicit conversion rules differ by vendor. [Unverified: check the target platform's implicit-conversion table.]
- Time values are their own type. Adding `TIME` and `INT` requires conversion, and TIME arithmetic follows its own overloads.
- Literals adopt the type of the pin they connect to, where the value fits.

### Evaluation Order From Data Dependencies

The runtime evaluates a block only after every block feeding it has been evaluated. This is a **topological ordering** of the network graph.

| Situation | Execution Order |
| --- | --- |
| Blocks joined by a line | Producer before consumer |
| Independent blocks in one network | Implementation dependent, does not change results unless they share variables |
| Blocks that read or write the same variable | Order matters. Make the dependency explicit or set an execution order |
| Several networks in one POU | Typically evaluated top to bottom, once per scan |
| Feedback loops | Ambiguous, handled by tool-specific rules |

```mermaid
flowchart TD
    A[Read all sources: variables, constants] --> B[Evaluate blocks with all inputs ready]
    B --> C[Propagate outputs along connection lines]
    C --> D{More blocks pending?}
    D -- Yes --> B
    D -- No --> E[Write output variables]
```

**Example: Evaluation Sequence**

```plaintext
 A --+
|AND|-- x --+
 B --+           |OR|-- y --| NOT |-- Out
 C --------------+
```

Evaluation order: `AND`, then `OR`, then `NOT`. The variable `Out` is written last.

$$Out = \lnot\big((A \land B) \lor C\big)$$

```iecst
Out := NOT ((A AND B) OR C);
```

**Explicit Execution Order**

Many tools display an **execution order number** on each block and let you edit it. Use it only where independent blocks share a variable or where a feedback loop needs a defined starting point. [Unverified: numbering conventions differ among vendors.]

### Order Across Networks and Scans

| Situation | What the Consumer Sees |
| --- | --- |
| Writer network above reader network | Value written this scan |
| Writer network below reader network | Value from the previous scan |
| Variable written in one task, read in another | Depends on task timing and consistency handling |

For a chain of $n$ dependent networks placed in reverse order:

$$t_{delay} \approx n \cdot t_{scan}$$

Where possible, arrange networks in dataflow order: input conditioning, permissives, sequence and state, outputs, diagnostics.

### Fan-Out, Fan-In, and Branching

| Pattern | Rule |
| --- | --- |
| **Fan-out** | One output to many inputs. All consumers see the same value in the same evaluation |
| **Fan-in** | Not allowed on a single input. Combine sources with a block such as `OR`, `MAX`, `SEL`, or `MUX` |
| **Selection** | `SEL(G, IN0, IN1)` picks one of two values. `MUX` picks among several |
| **Merge of alternatives** | Use an explicit selector block, not two lines into one pin |

```plaintext
 Manual_Sp ----| IN1 |
 Auto_Sp   ----| IN0 |-- SEL --- Active_Sp
 Mode_Auto ----| G   |
```

```iecst
Active_Sp := SEL(G := Mode_Auto, IN0 := Manual_Sp, IN1 := Auto_Sp);
```

Note that `SEL` picks `IN1` when `G` is TRUE, so the pin order above matters. Check pin names on the drawn block rather than assuming position.

### Writing to Variables: Single-Writer Rule

| Rule | Reason |
| --- | --- |
| Each output variable should have exactly one writer | With several writers, the last write in the scan wins and earlier writes are silently overwritten |
| A variable may be read by any number of blocks | Reading has no side effects |
| Constants and literals cannot be written | Only variables not declared `CONSTANT` are legal sinks |
| Inputs of the POU (`VAR_INPUT`) should not be written inside it | Restricted by the standard, and confusing for callers |

**Example: Conflicting Writers**

```plaintext
 Cond_A --| ... |-- Valve    (network 1)
 Cond_B --| ... |-- Valve    (network 2)
```

```iecst
Valve := Cond_A;
Valve := Cond_B;   (* overwrites the previous assignment *)
```

Combine the conditions in one network:

$$Valve = Cond\_A \lor Cond\_B$$

Use the tool's **cross-reference** feature to list every writer of a variable.

### Feedback Loops

A **feedback loop** routes an output back to an input of an earlier block in the same network. This is how memory is created without a bistable block (for example a seal-in).

```plaintext
 Start_PB ---+
|OR|--+
 Motor_Run --+      |AND|-- Motor_Run
 Stop_Ok -----------+
 Overload_Ok -------+
```

$$Motor\_Run = (Start\_PB \lor Motor\_Run) \land Stop\_Ok \land Overload\_Ok$$

| Approach | Description |
| --- | --- |
| Direct feedback line | Some tools accept it and define an evaluation rule, others reject it |
| Feedback through a named variable | Most portable. The block reads the variable's value from the previous evaluation |
| Bistable block (`SR` / `RS`) | Explicit memory and explicit dominance, with no feedback line required |

```iecst
(* Explicit and portable *)
MotorLatch(SET := Start_PB, RESET1 := NOT Stop_Ok OR NOT Overload_Ok);
Motor_Run := MotorLatch.Q1;
```

**Key Points**

- A feedback value is the **previous** evaluation's value, which is what makes the circuit remember.
- Never depend on undocumented feedback-ordering behavior. Draw feedback through a named variable, or use `SR`/`RS`. [Unverified: feedback-loop handling differs among vendors.]
- A feedback loop containing only stateless functions and no stored variable can be logically unstable. Ensure at least one stored element exists.

### Function Block Instance Connections

| Element | Rule |
| --- | --- |
| Instance name | Shown above the block, and must refer to a declared variable of the FB type |
| Input pins | Wired for the current call. Unwired pins keep the default or the last value, depending on the tool |
| Output pins | Accessed as `Instance.Output`, and may be wired to variables or other blocks |
| One instance, one call per scan | A second call in the same scan re-runs the body and corrupts state |
| `VAR_IN_OUT` pins | Require a variable connection, not a literal or expression |
| Instance sharing | Never share one instance between unrelated signals |

```plaintext
                   DelayTmr
                +-----------+
 Level_High ----| IN      Q |---- Alarm
 T#5s       ----| PT     ET |---- Elapsed
|    TON    |
                +-----------+
```

### `EN` and `ENO` Rules

| Pin | Meaning |
| --- | --- |
| `EN` | When TRUE the block executes. When FALSE it is skipped |
| `ENO` | TRUE if the block executed without error. Otherwise FALSE |

```plaintext
 Enable ---- EN --| DIV |-- ENO --- Div_Ok
 Num --------------| IN1 |
 Den --------------| IN2 |-- Ratio
```

- When `EN` is FALSE, the block does not execute, `ENO` is FALSE, and its outputs generally keep their previous values.
- A skipped **function block** does not update its internal state. Timers, counters, and edge detectors go stale.
- Chaining `ENO` into the next block's `EN` creates a sequence that stops at the first failure.
- Use `EN` sparingly on stateful blocks, and never rely on it to reset them. [Unverified: skipped-instance and `ENO` behavior on error depend on the block and runtime.]

### Negation and Edge Markers on Pins

| Notation | Meaning |
| --- | --- |
| Small circle on a BOOL input | The block sees the inverse of the incoming value |
| Small circle on a BOOL output | The line carries the inverse of the block's output |
| `>` marker on an input | Block sees a rising-edge pulse of that signal (support varies) |
| `<` marker on an input | Block sees a falling-edge pulse of that signal (support varies) |

Read pin values carefully during online monitoring: the value on the line and the value at the pin differ when a negation circle is present. Edge markers hide stored memory, so where portability matters use explicit `R_TRIG` and `F_TRIG` instances.

### Connectors and Continuations

Connectors join two line ends by name, avoiding long or crossing lines.

| Guideline | Reason |
| --- | --- |
| Use one source connector and one or more sink connectors with the same name | The name defines the connection |
| Name connectors for the signal they carry | Descriptive names make the network readable |
| Prefer a named intermediate variable for important signals | Variables can be monitored and cross-referenced, and connectors often cannot |
| Avoid long chains of connectors | The diagram becomes a hidden web |

### Jumps, Labels, and Return

| Element | Effect on Signal Flow |
| --- | --- |
| Jump to label | Skips the networks between them for that scan. Outputs written in skipped networks keep their last values |
| Return | Exits the POU early. Later networks do not execute |
| Conditional jump | Driven by a Boolean signal |

Never jump over stateful blocks that need continuous execution, and clear outputs explicitly when disabling a region. [Unverified: jump and return support in FBD varies by tool.]

### Worked Example 1: Analog Signal Chain

Scale, filter, compare, and alarm an analog level, connecting typed signals correctly.

```iecst
VAR
    Raw_AI       : INT;
    Level_Pct    : REAL;
    Level_Hi     : BOOL;
    HiTmr        : TON;
    Level_Alarm  : BOOL;
END_VAR

Level_Pct   := LIMIT(MN := 0.0, IN := (INT_TO_REAL(Raw_AI) / 27648.0) * 100.0, MX := 100.0);
Level_Hi    := GT(Level_Pct, 80.0);
HiTmr(IN := Level_Hi, PT := T#5s);
Level_Alarm := HiTmr.Q;
```

```plaintext
 Raw_AI --|INT_TO_REAL|--|DIV|--|MUL|--|LIMIT|-- Level_Pct --|GT|-- Level_Hi --|TON|-- Level_Alarm
   (INT)     (REAL)      27648.0  100.0  0..100     (REAL)   80.0    (BOOL)   5s      (BOOL)
```

Types along the chain: `INT` to `REAL` (explicit conversion) to `REAL` through the arithmetic blocks, then `BOOL` from the comparison, then `BOOL` from the timer. No connection mixes families.

$$Level\_Pct = \frac{Raw\_AI}{27648} \cdot 100$$

### Worked Example 2: Fan-Out and Order Dependency

```plaintext
 Sensor --| R_TRIG |-- Q --+-- Count_CU  (to CTU)
          PartEdge         |
                           +-- Log_Event
```

```iecst
PartEdge(CLK := Sensor);
PartCounter(CU := PartEdge.Q, RESET := Reset_PB, PV := 100);
Log_Event := PartEdge.Q;
```

`PartEdge.Q` fans out to the counter and to the log signal. Both see the same one-scan pulse because the edge block executes before either consumer in the dependency order.

### Worked Example 3: A Connection That Looks Legal but Is Not

| Attempted Connection | Problem | Correction |
| --- | --- | --- |
| Two outputs wired to one input pin | Fan-in is not allowed | Insert `OR`, `SEL`, or `MUX` |
| `REAL` output to an `INT` input | Type mismatch, narrowing | `REAL_TO_INT` or `TRUNC` |
| Literal on a `VAR_IN_OUT` pin | Reference required | Declare a variable and connect it |
| Output pin wired to a `CONSTANT` variable | Sink not writable | Use a normal variable |
| Output pin wired to another block's output pin | Direction violation | Wire to an input pin |
| Instance name not declared | Unresolved instance | Declare the instance in `VAR` |

### Layout Conventions Supporting Correct Flow

| Guideline | Reason |
| --- | --- |
| Flow left to right, top to bottom | Matches reading order and typical evaluation direction |
| Avoid crossing lines | Crossings hide connectivity. Use variables or connectors |
| One network per purpose, with a comment | Easier to test, monitor, and review |
| Keep networks to one screen | Long networks are hard to verify |
| Show every instance name | Makes monitoring and cross-references meaningful |
| Route feedback visibly, through a named variable | Makes memory explicit |

### Online Monitoring of Signal Flow

- Most tools show the **live value** at each line or pin, and color Boolean lines when TRUE.
- Check the value **entering** a suspect block and the value **leaving** it to locate where a signal deviates.
- Inspect instance data by name, for example `DelayTmr.ET` or `PartCounter.CV`.
- Remember negation circles: the pin value differs from the line value.
- Forcing or writing values changes program behavior and must follow the site's safety rules.

### Best Practices

- Connect only compatible types, and convert explicitly.
- Give every output variable a single writer, and use cross-references to confirm.
- Order networks in dataflow order so that variables are written before they are read.
- Draw feedback through named variables or use `SR`/`RS` blocks.
- Use selectors (`SEL`, `MUX`) instead of trying to merge lines.
- Call each function block instance once per scan, outside skipped regions.
- Use `EN`/`ENO` sparingly, and never on blocks that must run every scan.
- Prefer named intermediate variables over long connector chains.
- Keep hardware addressing out of reusable blocks, and wire I/O only in the top-level program.
- Use explicit `R_TRIG`/`F_TRIG` instances rather than pin edge markers where portability matters.
- Do not implement safety functions in standard FBD. Use certified safety components. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Common Pitfalls

- Trying to connect two sources to one input.
- Mixing `INT` and `REAL` on one overloaded function and relying on implicit conversion.
- Assuming drawn position defines the execution order of independent blocks.
- Creating feedback loops with tool-specific behavior that another platform evaluates differently.
- Writing one variable from several networks.
- Reading a variable above the network that writes it and seeing a one-scan lag.
- Skipping stateful blocks with `EN` FALSE or a jump, leaving stale state.
- Calling one instance twice, or sharing it between unrelated signals.
- Overlooking negation circles when reading a diagram.
- Passing a literal to a `VAR_IN_OUT` pin.
- Assuming unwired inputs always take their defaults.
- Building dense, crossing-heavy networks that cannot be verified by eye.
- Assuming pin names, conversion rules, and graphical features are identical across vendors.

**Conclusion**

Signal flow in FBD is governed by a small set of rules: values travel from outputs to inputs, each input has exactly one source, every connection is type compatible, and a block executes only after everything feeding it. Fan-out is free, while fan-in requires an explicit selector or combining block. Ordering across networks and scans follows dataflow, feedback needs an explicit stored element, and `EN`/`ENO` control execution but can starve stateful blocks. Applying these rules, with single writers, explicit conversions, named intermediate variables, and one call per instance per scan, produces networks that are deterministic, portable, and straightforward to verify.

**Related Topics**

- Function block diagram fundamentals
- Standard function blocks for logic, timing, and counting
- Creating and instantiating custom function blocks
- Data flow and execution order in FBD networks
- Data types, implicit and explicit conversion
- EN/ENO handling and error propagation
- Feedback loops and execution-order control
- Scan cycle, task configuration, and data consistency
- Converting between FBD, LD, and ST
- PLCopen XML for exchanging FBD networks between tools
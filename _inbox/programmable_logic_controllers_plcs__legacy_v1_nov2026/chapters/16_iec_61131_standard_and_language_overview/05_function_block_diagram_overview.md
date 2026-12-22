## Function Block Diagram Overview


### Overview

**Function Block Diagram (FBD)** is a graphical programming language of the IEC 61131-3 standard in which a program is drawn as a **network of interconnected blocks**. Each block performs an operation (a Boolean gate, an arithmetic function, a timer, a controller, or a user-defined function block). **Signal lines** (wires) carry data between block outputs and block inputs, so the diagram reads as a data-flow circuit. FBD descends from signal-flow diagrams used in process control, electronics, and control-system design.

**Refresher: Program Organization Units (POUs).** In IEC 61131-3, a POU is a declarable, reusable program element. A **function** has no memory between calls, a **function block (FB)** has persistent instance data, and a **program** is the top-level unit scheduled by a task. An FBD diagram is the **body** of one POU. It calls functions and function block instances and wires their inputs and outputs together.

FBD is valued for:

- **Signal-oriented thinking:** each wire is a variable or signal, and the logic reads as a processing chain.
- **Compact expression of continuous control and signal conditioning:** scaling, filtering, limiting, comparison, selection, and loop control.
- **Reusable building blocks:** standard and vendor libraries are naturally presented as blocks with named pins.
- **Readable Boolean logic** for engineers who think in gates rather than relay rungs.

**Disclaimer:** Details such as execution-order rules, handling of feedback paths, available connection elements (connectors, jumps), wire attributes, the way function blocks appear on diagram sheets, and the behavior of `EN`/`ENO` differ between vendors, tools, and editions of the standard. Behavior described as implementation-dependent below should be verified against the documentation for the specific controller, programming tool, and firmware.

### Core Elements of an FBD Network

```mermaid
flowchart TD
    FBD["Function Block Diagram body of a POU"]
    NET["Networks: connected groups of blocks"]
    BLK["Blocks: functions and function block instances"]
    PIN["Pins: input and output terminals with formal names"]
    SIG["Signal lines: wires carrying values"]
    VAR["Variables and literals at the network boundary"]
    CTL["Execution control: jump, label, return, connectors"]
    FBD --> NET
    NET --> BLK
    NET --> SIG
    NET --> VAR
    NET --> CTL
    BLK --> PIN
    SIG --> PIN
```

| Element | Description |
| --- | --- |
| **Network** | A group of blocks and wires that are connected to each other. A POU body contains one or more networks |
| **Block** | A graphical box representing a function or a function block instance. Inputs are on the left and outputs are on the right |
| **Pin** | A named connection point on a block. Pins have a data type |
| **Instance name** | For a function block, the name of the instance is written above the block (for example, `Delay_1` above a `TON`) |
| **Type name** | The function or function block type, written inside the block (for example, `TON`, `ADD`, `LIMIT`) |
| **Wire (signal line)** | A line from one output pin or variable to one or more input pins. Data flows **left to right** in the normal layout |
| **Variable** | A named data source or sink at the network boundary, attached to an input or output pin |
| **Literal / constant** | A fixed value attached to an input (for example, `80.0` or `T#5s`) |
| **Negation** | A small circle on a Boolean pin that inverts the signal at that pin |
| **Connector / continuation** | A named pair of elements used to carry a signal across a long distance or between sheet areas without drawing the wire |
| **Jump, label, return** | Execution-control elements that skip networks or end the POU |
| **EN / ENO** | Optional enable input and enable-out output of a block |

**Key Points**

- A block has a **fixed set of named inputs and outputs** defined by its declaration. The pin names are the **formal parameters**.
- An **output** may feed several inputs (fan-out). An **input** accepts exactly one source (a wire, a variable, or a literal).
- Wires connect **compatible data types**. Mixing types needs an explicit conversion block (see the typing section).

### Blocks: Functions and Function Block Instances

Both functions and function blocks appear as boxes, but they behave differently.

| Aspect | Function block (FB) | Function |
| --- | --- | --- |
| Memory between executions | Yes (instance data) | No |
| Displayed instance name | Yes, above the box | No |
| Examples | `TON`, `CTU`, `R_TRIG`, `RS`, PID blocks, user-defined device blocks | `ADD`, `MUL`, `GT`, `LIMIT`, `SEL`, `INT_TO_REAL`, `AND` |
| Output when called repeatedly with the same inputs | May change (depends on stored history) | Always the same |
| Unconnected input | Keeps the **last value** stored in the instance | Takes its **declared default value** |

**Standard function block categories**

| Category | Blocks | Role |
| --- | --- | --- |
| Bistable | `SR` (set dominant), `RS` (reset dominant) | Latching memory |
| Edge detection | `R_TRIG`, `F_TRIG` | One-execution pulse on a rising or falling edge |
| Counters | `CTU`, `CTD`, `CTUD` | Counting with preset and current value |
| Timers | `TP`, `TON`, `TOF` | Pulse, on-delay, and off-delay timing |

**Standard function categories**

| Category | Examples |
| --- | --- |
| Boolean and bitwise | `AND`, `OR`, `XOR`, `NOT` |
| Arithmetic | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `EXPT`, `ABS`, `SQRT` |
| Comparison | `GT`, `GE`, `EQ`, `LE`, `LT`, `NE` |
| Selection | `SEL`, `MAX`, `MIN`, `LIMIT`, `MUX` |
| Conversion | `INT_TO_REAL`, `REAL_TO_INT`, `TIME_TO_DINT`, and similar |
| String | `LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `FIND` |

Several standard functions are **extensible**: they allow more than two inputs (for example `AND`, `OR`, `ADD`, `MUL`, `MAX`). Many are **overloaded** across numeric types through generic types such as `ANY_NUM`.

**Key Points**

- Process-control libraries (PID, ramp, filter, scaling, and selector blocks) are normally delivered as vendor or user function blocks with FBD-friendly pin layouts.
- User-defined function blocks and functions can be placed on a diagram exactly like standard ones.

### A First FBD Network

The network below shows Boolean logic for a motor start/stop with fault. The `RS` block is **reset dominant**, so the stop and fault condition wins when it is TRUE at the same time as the start command.

```text
                                  +--------+
 Start_PB --------------------->  | S      |
                    +--------+    |   RS   |-- Q1 ---> Motor_Run
 Stop_PB  -------->|        |--->  | R1     |
 Fault    -------->|   OR   |      +--------+
                    +--------+
                                 Instance name: Motor_Latch
```

**Structured Text equivalent**

```pascal
Motor_Latch(S := Start_PB, R1 := Stop_PB OR Fault);
Motor_Run := Motor_Latch.Q1;
```

**Output**

| `Start_PB` | `Stop_PB` | `Fault` | `Motor_Run` result |
| --- | --- | --- | --- |
| 1 | 0 | 0 | Becomes 1 and stays 1 |
| 0 | 0 | 0 | Keeps its previous value |
| 0 | 1 | 0 | Becomes 0 |
| 1 | 1 | 0 | 0 (reset dominates) |
| 1 | 0 | 1 | 0 (fault dominates) |

**Key Points**

- The `OR` block collects all stop conditions into one signal for the reset input, which keeps the stop path in one place.
- Using `RS` (rather than `SR`) states in the diagram itself that stop wins. Dominance is a design decision and should be commented.
- Safety-related stop functions must be implemented in a certified safety system. Standard FBD logic does not replace it.

### Graphical Example: Analog Level With Delayed Alarm

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 300" width="960" height="300" role="img" aria-label="FBD network converting a raw level count to percent, comparing with a limit, and applying an on-delay timer to produce an alarm">
<title>Level Conversion and Delayed Alarm Network (svg_diagram)</title>
<rect width="960" height="300" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Level Conversion and Delayed Alarm Network (svg_diagram)</text>

<text x="20" y="119" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Level_Raw</text>

<text x="20" y="134" font-family="Arial, sans-serif" font-size="10" fill="`#555555`">INT</text>

<line x1="95" y1="115" x2="130" y2="115" stroke="`#111111`" stroke-width="2" />

<rect x="130" y="90" width="120" height="80" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="190" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">INT_TO_REAL</text>
<text x="138" y="119" font-family="Arial, sans-serif" font-size="11" fill="#333333">IN</text>
<text x="242" y="119" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">OUT</text>
<line x1="250" y1="115" x2="310" y2="115" stroke="#111111" stroke-width="2" />
<rect x="310" y="90" width="110" height="80" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="365" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">DIV</text>
<text x="318" y="119" font-family="Arial, sans-serif" font-size="11" fill="#333333">IN1</text>
<text x="318" y="154" font-family="Arial, sans-serif" font-size="11" fill="#333333">IN2</text>
<text x="412" y="119" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">OUT</text>
<text x="270" y="154" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">276.48</text>
<line x1="276" y1="150" x2="310" y2="150" stroke="#111111" stroke-width="2" />
<line x1="420" y1="115" x2="520" y2="115" stroke="#111111" stroke-width="2" />
<circle cx="460" cy="115" r="4" fill="#111111" />
<line x1="460" y1="115" x2="460" y2="60" stroke="#111111" stroke-width="2" />
<line x1="460" y1="60" x2="500" y2="60" stroke="#111111" stroke-width="2" />
<text x="506" y="64" font-family="Arial, sans-serif" font-size="12" fill="#111111">Level_Pct</text>
<text x="506" y="78" font-family="Arial, sans-serif" font-size="10" fill="#555555">REAL, percent</text>
<rect x="520" y="90" width="100" height="80" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="570" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">GT</text>
<text x="528" y="119" font-family="Arial, sans-serif" font-size="11" fill="#333333">IN1</text>
<text x="528" y="154" font-family="Arial, sans-serif" font-size="11" fill="#333333">IN2</text>
<text x="612" y="119" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">OUT</text>
<text x="490" y="154" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">80.0</text>
<line x1="496" y1="150" x2="520" y2="150" stroke="#111111" stroke-width="2" />
<line x1="620" y1="115" x2="700" y2="115" stroke="#111111" stroke-width="2" />
<rect x="700" y="90" width="110" height="80" fill="#fff3cd" stroke="#b58900" stroke-width="2" />
<text x="755" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">TON (instance Hi_Dly)</text>
<text x="708" y="119" font-family="Arial, sans-serif" font-size="11" fill="#333333">IN</text>
<text x="708" y="154" font-family="Arial, sans-serif" font-size="11" fill="#333333">PT</text>
<text x="802" y="119" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Q</text>
<text x="802" y="154" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">ET</text>
<text x="680" y="154" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">T#5s</text>
<line x1="686" y1="150" x2="700" y2="150" stroke="#111111" stroke-width="2" />
<line x1="810" y1="115" x2="840" y2="115" stroke="#111111" stroke-width="2" />
<text x="846" y="119" font-family="Arial, sans-serif" font-size="12" fill="#111111">High_Alarm</text>

<text x="20" y="215" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Data flows left to right. Each block executes after the blocks that feed its inputs.</text>

<text x="20" y="235" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Raw count is converted to REAL, divided by 276.48 (a 27648-count full scale mapped to 100 percent),</text>

<text x="20" y="253" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">compared with 80.0, and the result must hold for 5 s before High_Alarm becomes TRUE.</text>

<text x="20" y="276" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">The 27648-count full scale is an example. Use the value from the analog module data sheet.</text>

</svg>

**Structured Text equivalent**

```pascal
Level_Pct := INT_TO_REAL(Level_Raw) / 276.48;
Hi_Dly(IN := Level_Pct > 80.0, PT := T#5s);
High_Alarm := Hi_Dly.Q;
```

**Output**

| `Level_Raw` | `Level_Pct` | `Level_Pct > 80.0` | `High_Alarm` |
| --- | --- | --- | --- |
| 13824 | 50.0 | FALSE | FALSE |
| 23040 | 83.33 | TRUE | FALSE until the condition has held for 5 s, then TRUE |
| 23040, then 20000 before 5 s | 83.33, then 72.34 | TRUE, then FALSE | FALSE (timer resets) |

### Execution Order in FBD

In FBD, execution order is derived from the **wiring**. A block can only execute after every block that supplies one of its inputs has executed, so the network is evaluated in dependency order.

```mermaid
flowchart LR
    A["Block A: INT_TO_REAL"] --> B["Block B: DIV"]
    B --> C["Block C: GT"]
    B --> D["Block D: Output variable Level_Pct"]
    C --> E["Block E: TON"]
    E --> F["Output variable High_Alarm"]
    G["Block G: independent network"]
```

For the network above, valid evaluation sequences are `A, B, C, E` with `D` after `B` (anywhere before the end), and block `G` can be placed anywhere because it does not depend on the others.

**Rules and typical behavior (verify per platform)**

1. A block executes **after** all blocks feeding its inputs.
2. Blocks with **no dependency** between them execute in an order the implementation chooses. Many tools use position (top to bottom, left to right) or an explicit execution-order number.
3. **Networks** are normally evaluated in sequence. The order between independent networks is defined by the tool.
4. A block's outputs are computed when the block executes and are used by blocks that execute later in the same evaluation.

**Key Points**

- Do not depend on an order that the diagram does not enforce through wiring. If two independent blocks write the same variable, or if one reads something the other writes without a wire between them, the result depends on a tool-defined order.
- Many tools display or let the user edit an **execution-order number** for each block. Check this setting when logic behaves unexpectedly.
- Moving a block on screen can change its execution order in some tools. [Inference: this depends on how the tool derives order.]

### Feedback Paths and the One-Execution Delay

A **feedback path** arises when a block's output is used as an input to a block that executes **earlier** in the same evaluation. The first block then sees the output from the **previous** evaluation. The standard requires such paths to involve a variable, and good practice is to make the variable explicit in the diagram.

```text
              +------+        +-------+
 Raw ------->| SUB  |------->|  MUL  |----+---------> Filtered
 Filt_Prev ->|      |  Delta | Alpha |    |
              +------+        +-------+    |
                                           v
                                      +--------+
|  ADD   |--> Filtered
                                      +--------+
```

A clearer arrangement of the same first-order low-pass filter is:

$$y_n = y_{n-1} + \alpha\,(x_n - y_{n-1})$$

with smoothing factor

$$\alpha = \frac{\Delta t}{\tau + \Delta t}$$

where $x_n$ is the raw input, $y_n$ is the filtered output, $\Delta t$ is the execution period, and $\tau$ is the filter time constant.

```text
 Filt_Prev ---+--------------------------------+
|                                |
              v                                v
            +------+  (x - y_prev)  +-----+  +------+
 Raw ------>| SUB  |--------------->| MUL |->| ADD  |---> Filtered
            +------+       Alpha -->|     |  +------+
                                    +-----+       |
                                                  v
                                           Filt_Prev := Filtered   (end of network)
```

**Structured Text equivalent**

```pascal
Filtered  := Filt_Prev + Alpha * (Raw - Filt_Prev);
Filt_Prev := Filtered;       (* feedback variable updated last *)
```

**Output** (with $\Delta t = 100$ ms, $\tau = 400$ ms, so $\alpha = 0.2$, and a step in `Raw` from 0 to 100)

| Execution $n$ | `Raw` | `Filtered` |
| --- | --- | --- |
| 1 | 100 | 20.00 |
| 2 | 100 | 36.00 |
| 3 | 100 | 48.80 |
| 4 | 100 | 59.04 |
| 5 | 100 | 67.23 |

The output approaches `Raw` exponentially. The feedback variable `Filt_Prev` stores the previous result, so the calculation needs an initial value (see the startup section).

**Key Points**

- Every feedback loop introduces a delay of **one execution**. For control loops, this adds to the loop delay and must be considered in tuning.
- Give the feedback variable an **explicit initial value** and decide what it should be after a restart.
- A tool might silently pick the feedback position. Make the feedback variable visible in the diagram and comment it so the delay is deliberate.
- Standard function blocks with internal state (timers, counters, integrators in controller blocks) already hold their own memory, so no explicit feedback wire is needed for them.

### Connections and Typing

Wires connect pins of **compatible data types**. IEC 61131-3 is strongly typed, so an `INT` output cannot feed a `REAL` input without a conversion unless the tool applies an implicit conversion that the standard permits.

| Source type | Target type | Needs conversion block? |
| --- | --- | --- |
| `BOOL` | `BOOL` | No |
| `INT` | `INT` | No |
| `INT` | `REAL` | Yes, typically `INT_TO_REAL` (some tools convert widening types implicitly) |
| `REAL` | `INT` | Yes, typically `REAL_TO_INT` (rounding and range limits apply) |
| `TIME` | `DINT` | Yes, `TIME_TO_DINT` or equivalent |
| `BOOL` | `INT` | Yes, `BOOL_TO_INT` |

**Key Points**

- Generic types (such as `ANY_NUM`) let one function serve several numeric types, but all inputs of one call usually need the **same concrete type**.
- Literals take their type from the pin they are connected to, or can be written with a type prefix (for example `REAL#80.0`).
- Truncation, rounding, and overflow in narrowing conversions are defined by the standard or the implementation. Check the behavior for out-of-range values and use `ENO` or range checks where available.
- Use `VAR_IN_OUT` pins for large structures and arrays. A `VAR_IN_OUT` pin must be connected to a **variable**, not a literal or an expression result.

### Negation and Edge Sensing at Inputs

| Feature | Graphical form | Meaning |
| --- | --- | --- |
| **Negated Boolean input** | Small circle at the input pin | The block receives the logical inverse of the incoming signal |
| **Negated Boolean output** | Small circle at the output pin | The signal leaving the block is inverted |
| **Rising-edge input** | `>` marker at the input pin | The block sees TRUE for one execution when the signal rises |
| **Falling-edge input** | `<` marker at the input pin | The block sees TRUE for one execution when the signal falls |

Edge-sensitive inputs correspond to the `R_EDGE` and `F_EDGE` qualifiers on function block inputs in the declaration. They need stored previous state, and the tool or runtime provides it. [Inference: the allocation and the first-execution behavior of that stored state depend on the implementation.]

**Example: counting a part on the rising edge**

```text
                         +--------+
 Part_Sensor --- > ----->| CU     |
|  CTU   |-- Q  ---> Batch_Full
 Reset_PB -------------->| R      |
|        |-- CV ---> Part_Count
 INT#50 ---------------->| PV     |
                         +--------+
                         Instance: Part_Cnt
```

If `CU` is declared with edge sensing (or the block itself detects the edge), each rising edge adds one count. The counter increments **once per detected edge at the task execution rate**. A pulse shorter than the execution period can be missed.

### EN and ENO

Blocks may show an **`EN`** input and an **`ENO`** output.

| Terminal | Meaning |
| --- | --- |
| `EN` | When TRUE, the block executes. When FALSE, the block does not execute and `ENO` is FALSE |
| `ENO` | TRUE if the block executed without error. FALSE if `EN` was FALSE or an error (such as an overflow or invalid conversion) occurred |

`ENO` can be wired to the `EN` of a following block to chain conditional execution.

```text
 Enable_Scale -------+
                     v
                   +----+          +----+
 Raw_Count ------->| EN |-- ENO -->| EN |-- ENO --> Calc_OK
|Scale|         |Limit|
|  OUT|-- v --->| IN  OUT|----> Level_Pct
                   +----+          +----+
```

**Key Points**

- When `EN` is FALSE, the block's outputs keep their **last values** (for an FB instance) or are not updated (for a function). Downstream blocks then use stale data unless the diagram handles this case.
- Which conditions set `ENO` to FALSE is implementation-specific. [Inference: do not assume a particular error set without checking the documentation.]
- Use `EN`/`ENO` deliberately. Skipping a stateful block such as a timer stops its update.

### Execution Control Elements

| Element | Function |
| --- | --- |
| **Jump** | When its input is TRUE, execution continues at the network marked by the target label |
| **Label** | Marks a network as a jump target |
| **Return** | When its input is TRUE, execution of the POU ends |
| **Connector and continuation** | A named output connector and matching input continuation transport a signal without a drawn wire |

**Key Points**

- Networks skipped by a jump do **not** execute. Timers, counters, edge detectors, and other stateful blocks inside them stop updating, and outputs keep stale values.
- Connectors are for **layout only**. They do not change data or order. Execution order still follows the dependency relationships, so heavy use of connectors can hide the real data flow.
- Prefer enable inputs or selection functions (`SEL`, `MUX`) over jumps where possible.

### Worked Examples

#### Example 1: Hysteresis Alarm With Two Comparators

A single threshold chatters when the signal hovers near the limit. A hysteresis (deadband) uses a high set point to raise the alarm and a lower set point to clear it.

```text
                          +--------+        +--------+
 Level_Pct ------------->| GT     |------->| S1     |
 High_SP (80.0) -------->|        |        |   SR   |-- Q1 --> High_Alarm
                          +--------+        |        |
                          +--------+        |        |
 Level_Pct ------------->| LT     |------->| R      |
 Low_SP (75.0) --------->|        |        +--------+
                          +--------+
```

**Structured Text equivalent**

```pascal
Alarm_Latch(S1 := Level_Pct > High_SP, R := Level_Pct < Low_SP);
High_Alarm := Alarm_Latch.Q1;
```

**Output**

| `Level_Pct` sequence | `High_Alarm` |
| --- | --- |
| 70 | FALSE |
| 82 | TRUE (above 80, set) |
| 78 | TRUE (inside deadband, holds) |
| 74 | FALSE (below 75, reset) |
| 77 | FALSE (inside deadband, stays off) |

**Key Points**

- The latch holds state across the deadband. Choose the dominance of the bistable deliberately: with `SR` (set dominant) and the two thresholds never overlapping, the dominance only matters if the set point is mistakenly entered below the reset point.
- Validate set points so that `High_SP > Low_SP`. An inverted pair can cause both comparators to be TRUE at once.

#### Example 2: Signal Conditioning Chain With Limit and Selector

```text
                  +-------+         +--------+         +-------+
 Setpoint_Raw --->| LIMIT |-------->|  SEL   |-------->|  MUL  |---> Cmd_Out
 SP_Min --------->|  MN   |         | G      |         |       |
 SP_Max --------->|  MX   |  Auto_SP|IN0     |         | IN2   |
                  +-------+  Man_SP |IN1     |         +-------+
                       Auto_Mode -->| G      |
                                    +--------+
```

**Structured Text equivalent**

```pascal
SP_Limited := LIMIT(MN := SP_Min, IN := Setpoint_Raw, MX := SP_Max);
SP_Active  := SEL(G := Auto_Mode, IN0 := Man_SP, IN1 := SP_Limited);
Cmd_Out    := SP_Active * Scale_Factor;
```

**Output**

| `Setpoint_Raw` | `SP_Min` | `SP_Max` | `Auto_Mode` | `Man_SP` | `Scale_Factor` | `Cmd_Out` |
| --- | --- | --- | --- | --- | --- | --- |
| 120.0 | 0.0 | 100.0 | TRUE | 40.0 | 2.0 | 200.0 |
| 120.0 | 0.0 | 100.0 | FALSE | 40.0 | 2.0 | 80.0 |
| -5.0 | 0.0 | 100.0 | TRUE | 40.0 | 2.0 | 0.0 |

`SEL` with `G` TRUE selects `IN1`, and with `G` FALSE selects `IN0`.

#### Example 3: Discrete PI Controller Built From Blocks

A discrete proportional-integral controller with output clamping and anti-windup (conditional integration) can be assembled from standard blocks or supplied by a vendor PID block. The relationships are:

$$e_n = SP_n - PV_n$$



$$P_n = K_p\,e_n$$



$$I_n = I_{n-1} + K_i\,e_n\,\Delta t$$



$$u_n = \mathrm{clamp}\left(P_n + I_n,\; u_{min},\; u_{max}\right)$$

where $K_p$ is the proportional gain, $K_i$ is the integral gain, $\Delta t$ is the execution period, and $I_{n-1}$ is the stored integral term (the feedback variable).

```text
 SP ------->+------+  e   +-----+  P  +-------+      +-------+
 PV ------->| SUB  |--+-->| MUL |---->|       | Sum  | LIMIT |--> CV
            +------+  |   | Kp  |     |  ADD  |----->| u_min |
|   +-----+     |       |      | u_max |
|   +-----+ I   |       |      +-------+
                      +-->| MUL |--+->|       |
|Ki*dt|  |  +-------+
                          +-----+  |
              +------+             |
 I_prev ----->| ADD  |<------------+
              +------+
|  I_new
                 +--> I_prev (updated at end of network)
```

**Structured Text equivalent**

```pascal
Err    := SP - PV;
P_Term := Kp * Err;
I_Term := I_Prev + Ki * Err * Dt;
Sum    := P_Term + I_Term;
CV     := LIMIT(MN := U_Min, IN := Sum, MX := U_Max);

(* Anti-windup: accept the new integral only if the output is not saturated
   in the direction of the error *)
IF (Sum >= U_Min) AND (Sum <= U_Max) THEN
    I_Prev := I_Term;
END_IF
```

**Key Points**

- Most platforms offer a tested PID block. Building a controller from primitive blocks is mainly an educational exercise or a need for special behavior.
- `Dt` should be the actual execution period of the task. In a periodic task the nominal interval is used, and in a variable-rate context the measured time is needed. [Inference: jitter and overruns degrade the accuracy of fixed-$\Delta t$ calculations.]
- Initialize `I_Prev` so that the output is **bumpless** at start and when switching from manual to automatic. Track the output during manual mode.

#### Example 4: User-Defined Function Block Instances

A user function block is placed on the diagram like a standard block.

```text
                        Pump1
                    +-----------+
 Start_PB1 ------->| Start     |
 Stop_PB1  ------->| Stop      |
 Reset_PB  ------->| Reset     |-- Run_Cmd --> Contactor1
 Fb1       ------->| Feedback  |-- Fault   --> Pump1_Fault
 T#3s      ------->| Fb_Time   |
|  FB_Motor |
                    +-----------+
```

**Structured Text equivalent**

```pascal
Pump1(Start := Start_PB1, Stop := Stop_PB1, Reset := Reset_PB,
      Feedback := Fb1, Fb_Time := T#3s);
Contactor1  := Pump1.Run_Cmd;
Pump1_Fault := Pump1.Fault;
```

Each instance holds its own data, so several instances of `FB_Motor` (for example `Pump1`, `Pump2`) operate independently.

#### Example 5: Order Dependency Between Independent Blocks

Two blocks that write the same variable without a data wire between them have an order that depends on the tool:

```text
 Network A:  Mode_Manual --> [MOVE] --> Cmd
 Network B:  Mode_Auto   --> [MOVE] --> Cmd      (second writer, no dependency wire)
```

If the tool executes B after A, `Cmd` ends with B's value. If the order changes (for example, by moving a block or editing the order number), the result changes. The remedy is a single writer: combine the sources with a selector (`SEL` or `MUX`) so exactly one block writes `Cmd`.

### Startup and Restart Considerations

- **Feedback variables, filters, integrators, and function block instance data** start at their declared initial values or retained values. Declare them explicitly.
- **Timers and counters** may retain state across a warm restart if the instance is retentive. Reset them in initialization logic when carry-over is not wanted.
- **Edge-sensitive inputs** have no previous state at the first execution. Whether a TRUE input at startup creates a false edge depends on the implementation. [Inference: seed or mask edges during the first scan where it matters.]
- **First-execution logic** can be gated with a first-scan flag provided by the platform or by a user-built flag, and applied through a selector block or an enable input.
- Use `Init` or `Track` inputs of controller blocks, if provided, to start from a safe output value.

### FBD Compared With Other IEC 61131-3 Languages

| Aspect | Function Block Diagram | Ladder Diagram | Structured Text | Sequential Function Chart |
| --- | --- | --- | --- | --- |
| Representation | Blocks and signal wires | Rungs with contacts and coils | Procedural text | Steps and transitions |
| Natural domain | Signal processing, continuous control, mixed Boolean and analog logic | Discrete interlocks and relay-style logic | Algorithms, math, data handling, loops | Sequences and state-based procedures |
| Execution order | Derived from wiring, with tool rules for independent blocks | Top to bottom and left to right by rung | Statement order | Step and transition semantics |
| Reuse | Library blocks, user FBs | User FBs and subroutines | Functions, FBs, methods | Actions in other languages |
| Weakness | Large diagrams sprawl, and implicit ordering of independent blocks needs care | Math and loops are clumsy | Less visual for non-programmers | Not for algorithms |
| Live online view | Block pin values shown on the diagram | Power flow highlighted | Variable watch (graphical flow is absent) | Active step highlighting |

A single project often mixes languages: FBD for signal chains and control loops, LD for interlocks, ST for calculations and data handling, and SFC for sequencing.

### Vendor Mapping

| Aspect | CODESYS-based tools (FBD) | Rockwell Logix 5000 (Function Block Diagram routines) | Siemens TIA Portal (FBD) |
| --- | --- | --- | --- |
| Diagram style | Network-based FBD, plus a free-placement **CFC** editor | Sheet-based diagrams with function block instructions, wires, and reference elements | Network-based FBD in blocks (FC, FB, OB) |
| Execution order | Network order and dependencies, with an editable order in CFC | Determined by wiring, and editable through an execution-order tool | Network order and dependencies |
| Feedback handling | Explicit variables are recommended | Wire attributes such as data-latched or assume-data-available control the feedback behavior | Explicit variables are recommended |
| Block-to-block transport | Connectors and variables | Off-sheet connectors and input/output reference elements | Variables and connectors |
| Process-control blocks | Libraries from the vendor and third parties | Built-in instructions such as PID and filters | Libraries such as PID blocks |

[Inference: the table is a conceptual orientation. CFC is a vendor extension and not part of the standard FBD definition. Sheet layout, wire attributes, instruction names, and ordering rules differ by product and firmware. Read the platform documentation before porting diagrams.]

### Typical Applications

- **Process control:** analog scaling, filtering, limiting, ratio and cascade control, selectors, and PID loops.
- **Motion and drive control:** blocks that follow command/status conventions (`Execute`, `Done`, `Busy`, `Error`), such as the PLCopen motion control function blocks. [Inference: availability depends on the vendor's motion library.]
- **Combined Boolean and analog logic:** mode selection, permissive chains with analog conditions, and alarm generation with delays and deadbands.
- **Safety function block libraries:** certified safety blocks (emergency stop, two-hand control, muting) are delivered as function blocks and wired in FBD-style editors on safety controllers. These libraries are evaluated and certified as part of the safety system, and standard blocks are not interchangeable with them.
- **Device wrappers:** diagrams that combine a device function block (motor, valve) with interlock and alarm blocks.

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Clear signal flow, which suits analog processing and control loops | Large networks become dense and hard to follow |
| Library blocks map naturally to the graphical form | Execution order of independent blocks depends on the tool and is easy to overlook |
| Online value display on every pin eases tuning and diagnosis | Hand-built math with many primitive blocks is verbose compared with text |
| Compact for mixed Boolean and analog logic | Loops and complex branching are awkward |
| Reuse through user-defined blocks and instances | Feedback paths can hide a one-execution delay |
| Readable for engineers with a background in control systems | Differences in tool behavior limit portability |

### Best Practices

**Key Points**

1. **One writer per variable.** Each variable is written by exactly one block output. Combine alternative sources with `SEL` or `MUX`.
2. **Keep flow left to right and top to bottom.** Layout that follows data flow makes the diagram readable and keeps tool-derived order intuitive.
3. **Show feedback explicitly.** Use a named feedback variable with a comment, and initialize it.
4. **Keep networks small and focused.** Split long chains into several networks with intermediate variables that carry meaningful names.
5. **Use descriptive instance names** (`Hi_Dly`, `Pump1`) and symbolic variable names with units in comments.
6. **Make the execution order visible** where the tool allows, and review it after moving blocks.
7. **Call stateful blocks every execution.** Timers, counters, edge detectors, and filters should not sit in skipped networks or behind `EN` unless that is intended.
8. **Convert types explicitly** and check ranges, rounding, and overflow.
9. **Protect divisions and other fragile operations** with guards (for example, a nonzero check) or use `ENO` where the platform supports it.
10. **Use library blocks for complex behavior** (PID, ramps, motion) rather than rebuilding them from primitives.
11. **Document set points, units, and limits,** and validate parameter ranges (for example, `High_SP > Low_SP`).
12. **Plan startup behavior** for every stateful element and test power-cycle and stop-to-run transitions.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Two block outputs writing the same variable | Result depends on tool-defined order | Use a selector so there is exactly one writer |
| Hidden feedback path | One-execution delay and unstable loops | Use an explicit feedback variable and account for the delay |
| Unconnected function block input | Instance keeps its last value, which may be stale | Connect every input or assign a deliberate constant |
| Unconnected function input | Default value is used for that call | Verify the default or connect the input |
| Type mismatch accepted through implicit conversion | Truncation or overflow in the result | Use explicit conversion blocks and review ranges |
| Stateful block in a skipped network | Timer or counter freezes, outputs stale | Keep stateful blocks in always-executed networks |
| Block moved on screen changes order | Behavior changes after a layout edit | Check execution-order numbers after edits |
| Division by zero | Fault, invalid result, or platform-defined behavior | Guard the divisor |
| Edge input fed by a fast signal | Missed pulses at the task rate | Use hardware counters, fast tasks, or interrupts |
| Overuse of connectors | Data flow is hidden and the diagram is hard to follow | Keep wires visible and use connectors sparingly |
| Rebuilding standard PID logic from primitives | Subtle errors in windup, bumpless transfer, and mode handling | Use a vetted library block |
| Assuming identical block behavior across vendors | Porting errors | Verify block semantics on the target platform |

### Troubleshooting FBD Programs

1. **Start from the faulty output** and trace its wire backward to the source block.
2. **Read the live pin values** on each block, input and output, to find the first block whose output does not match its inputs.
3. **Check block parameters and unconnected pins.** A stale or default value often explains an unexpected result.
4. **Check execution order.** Verify the order numbers or the layout rules for independent blocks, and look for variables with multiple writers using a cross-reference.
5. **Examine feedback variables and instance data** for wrong initial values or carry-over from earlier runs.
6. **Distinguish logic state from physical state.** The logic result can be correct while the module, wiring, or a forced output explains the field behavior.
7. **Use forcing sparingly,** and follow site lockout procedures, because forcing can mask the real problem or create a hazard.

[Inference: online monitoring, forcing, and editing capabilities and their safeguards depend on the tool and the controller state.]

### Review and Test Checklist

- Does every variable have a single writer?
- Is the execution order defined by wiring for all dependent blocks, and has the order of independent blocks been reviewed?
- Are all feedback paths explicit, commented, and initialized?
- Are all block inputs connected or assigned deliberately?
- Are type conversions explicit, with range, rounding, and overflow checked?
- Are timers, counters, edge detectors, and filters executed every cycle?
- Are set points validated (for example, high above low) and units documented?
- Is startup and restart behavior defined and tested, including edge inputs that are already TRUE?
- Have fault and boundary conditions been tested (sensor out of range, simultaneous commands, division guards)?
- Are instance names, variable names, and network comments clear and consistent?

**Conclusion**

Function Block Diagram describes control logic as a network of blocks joined by signal wires, with execution order derived from the data dependencies between them. Standard functions and function blocks, user-defined blocks, negation and edge markers, `EN`/`ENO`, and connectors give it the vocabulary for Boolean logic, analog signal conditioning, timing, counting, and continuous control. Its strength is the clear visualization of signal flow. Its weaknesses are sprawling diagrams, implicit ordering of independent blocks, and hidden one-execution delays in feedback paths. Reliable FBD code relies on a single writer per variable, explicit and initialized feedback variables, careful typing, stateful blocks that execute every cycle, and verification of each tool's ordering and block behavior on the target platform.

**Related Topics**

- Function Blocks and Functions: Standard Library Overview
- Standard Function Blocks: Timers, Counters, Bistables, and Edge Detectors
- EN/ENO and Conditional Execution in Graphical Languages
- Execution Order and Feedback Paths in FBD Networks
- Ladder Diagram Overview
- Structured Text Overview
- Sequential Function Chart Overview
- Continuous Function Chart (CFC) and Other Vendor Extensions
- PID Control Function Blocks and Tuning Considerations
- Analog Scaling, Filtering, and Limiting Techniques
- PLCopen Function Block Conventions (Execute, Done, Busy, Error)
- Data Types, Conversions, and Generic Types in IEC 61131-3
- Mixed-Language Programming and Language Selection
- First Scan and Initialization Logic for Stateful Blocks
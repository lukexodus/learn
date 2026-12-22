## FBD Networks and Signal Flow


### Introduction and Motivation

**Function Block Diagram (FBD)** is one of the graphical languages defined by IEC 61131-3. A program is drawn as a **network** of interconnected graphical elements: **functions** (stateless operations such as `ADD`, `AND`, `LIMIT`), **function blocks** (instances with internal memory such as `TON`, `R_TRIG`, `CTU`, `PID`), **variables**, **constants**, and **connections** (wires) that carry values between them. Instead of reading statements top to bottom, a reader follows **signal flow**: values travel along wires from sources (inputs, constants, outputs of other blocks) to sinks (block inputs, output variables).

FBD is dominant in process automation, signal conditioning, closed-loop control, and any application that resembles an analog or digital circuit schematic. Understanding how a network is structured and, critically, **in what order its elements are evaluated** is essential. Execution order determines whether a value is fresh or one scan old, whether feedback loops behave predictably, and whether outputs are consistent within a scan.

**Key Points**

- An FBD program is organized into **networks**, each a connected graph of elements and wires.
- Data flows from **left to right** by convention, from outputs of one element to inputs of the next.
- Evaluation order is determined by **data dependency** and, where there is no dependency, by **tool-defined execution order**, which differs between vendors.
- A wire carries a value of a single data type, and type compatibility is checked at connection time.
- **Feedback paths** require explicit handling, because they introduce a one-scan delay or an undefined order.
- Execution-order rules, feedback handling, rendering conventions, and available elements vary by vendor and version. Verify against your target platform's documentation.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Network** | A group of connected graphical elements that forms one logical unit, similar to a rung or paragraph. A POU body contains one or more networks. |
| **Element** | Any graphical object: function, function block instance, variable, constant, label, jump, return, or connector. |
| **Function** | A stateless element. For identical inputs it produces identical outputs (for example `ADD`, `MUL`, `SEL`, `LIMIT`). |
| **Function block (FB) instance** | A stateful element with an instance name and internal memory (for example `TON`, `CTU`, `R_TRIG`, `PID`). |
| **Wire (connection)** | A line carrying a value from one output pin to one or more input pins. |
| **Input pin / output pin** | Connection points on the left and right edges of an element. |
| **Variable element** | A named variable placed at the network edge or on a wire, used as a source or sink. |
| **Connector / continuation** | A named jump point that links two parts of a wire without drawing a long line. |
| **Execution order** | The sequence in which elements in a network are evaluated within one scan. |
| **Signal flow** | The path that values take through a network. |
| **Feedback** | A wire that carries an output back to an input of an element earlier in the data flow. |
| **EN / ENO** | Optional enable input and enable-output pins, which allow conditional execution of a function or block. |

---

### Anatomy of an FBD Network

```mermaid
flowchart LR
    S1[Input variable bStart] --> AND1[AND]
    S2[Input variable bPermit] --> AND1
    AND1 --> TON1[TON instance tonDelay]
    C1[Constant T#3S] --> TON1
    TON1 -->|Q| OUT1[Output variable bMotorRun]
    TON1 -->|ET| OUT2[Output variable tElapsed]
```

A typical network has these zones:

1. **Source zone (left):** input variables, constants, and outputs of upstream blocks.
2. **Processing zone (middle):** functions and function blocks that transform values.
3. **Sink zone (right):** output variables, which receive the final results.

#### Pin Conventions

- **Inputs** are on the left edge of an element, **outputs** on the right edge.
- Each element has a **type label** (for example `AND`, `TON`) and, for function blocks, an **instance name** shown above the block.
- Formal parameter names (`IN`, `PT`, `Q`, `ET`, `CLK`) label the pins.
- Negated inputs or outputs are drawn with a small circle in many editors. This is equivalent to inserting a `NOT`.
- Unconnected inputs take their **default or initial value** (often `FALSE`, `0`, or the declared default), though some editors flag unconnected inputs as warnings or errors. Behavior varies by tool.

#### Wire Rules

| Rule | Description |
| --- | --- |
| **One source per input** | An input pin accepts exactly one incoming wire. Two sources cannot drive one pin without an explicit combining element such as `OR` or `SEL`. |
| **Fan-out allowed** | One output pin can feed many input pins. |
| **Type compatibility** | The data type of the source must match (or be implicitly convertible to) the data type of the destination. Use conversion functions such as `INT_TO_REAL` otherwise. |
| **No crossing semantics** | Where two wires cross without a junction dot, they are not connected. A dot (junction) indicates a connection. |
| **Direction** | Wires are directional, from an output pin to an input pin. |

---

### Data Types on Wires

Every wire carries one data type: `BOOL`, `INT`, `DINT`, `REAL`, `TIME`, `STRING`, a structure, an array, or an enumeration.

| Wire type | Typical elements | Notes |
| --- | --- | --- |
| `BOOL` | `AND`, `OR`, `NOT`, `XOR`, `R_TRIG`, `TON.Q`, `SR`, `RS` | Logic and status signals. |
| `INT` / `DINT` | `ADD`, `SUB`, `CTU.CV` | Counters and discrete numeric values. |
| `REAL` | `MUL`, `DIV`, `LIMIT`, `PID` | Analog values. |
| `TIME` | `TON.PT`, `TON.ET` | Durations. |
| Structure | User-defined data | Some editors allow a whole structure on one wire, others require member access. |

**Typed (extensible) functions:** Many standard functions such as `ADD`, `AND`, and `MUL` are **extensible**: the number of inputs can be increased (for example a three-input `AND`). All inputs must share the same type unless the function is explicitly overloaded for mixed types.

```iecst
// Textual equivalent of a three-input AND and an ADD with four inputs
bResult := bA AND bB AND bC;
nSum    := nA + nB + nC + nD;
```

---

### Execution Order

#### Why Order Matters

In the PLC scan model, the program executes once per scan, and values assigned earlier in the scan are visible to later logic in the same scan. In FBD, the programmer does not write statements in sequence, so the order in which blocks run must be derived from the diagram.

**Refresher:** The **scan cycle** reads physical inputs into an input image, executes the user program, and writes the output image to the physical outputs. Each block in an FBD network executes once per scan (unless disabled by `EN` or skipped by a jump), and values written earlier in the scan are visible to later blocks in the same scan.

#### The Dependency Rule

The IEC 61131-3 standard defines the semantics of a network in terms of **data dependency**: an element cannot be evaluated until all values feeding its inputs are available. This produces a **partial order**:

$$A \prec B \quad \text{if an output of } A \text{ feeds an input of } B$$

Elements with no dependency relationship between them are **independent**, and their relative order does not change the results of a feedback-free network, because they share no data.

For a feedback-free network, a valid evaluation order is any **topological ordering** of the dependency graph $G = (V, E)$, where $V$ is the set of elements and $E$ the set of wires. A topological ordering exists if and only if $G$ is acyclic.

```mermaid
flowchart LR
    A[Block A] --> C[Block C]
    B[Block B] --> C
    C --> D[Block D]
    A --> E[Block E]
    E --> D
```

In this example, `A` and `B` must run before `C`. `C` and `E` must run before `D`. Valid orders include `A, B, C, E, D` and `B, A, E, C, D`. All valid orders yield identical results.

#### Independent Elements and Side Effects

When two independent elements share a **side effect** (for example, two function blocks that both write to the same global variable, or two blocks that call into the same hardware resource), the order is not fixed by data dependency and can change results. Avoid designs in which independent blocks write to the same variable.

#### Tool-Defined Execution Order

In practice, graphical editors determine evaluation order using one of several conventions:

| Convention | Description | Typical behavior |
| --- | --- | --- |
| **Automatic by position** | Elements are evaluated by position, commonly left to right, then top to bottom. | The layout of the diagram can influence the execution order. |
| **Automatic by dependency** | The tool derives a topological order from the wires. | Layout is irrelevant for dependent elements. |
| **Explicit execution-order numbers** | Each element carries a visible or editable order index. | The programmer controls the order directly. |
| **Network order** | Networks execute in the order in which they appear, top to bottom. | Outputs of an earlier network are visible to later ones in the same scan. |

Which convention (or combination) applies is **vendor-specific**. Many tools use dependency order for connected elements and layout or user-assigned numbers to break ties. Always consult the documentation and, where available, enable the editor's display of execution order.

> **Practical rule:** Do not rely on layout position to guarantee correct behavior. Make dependencies explicit with wires, and use the tool's execution-order display or numbering to confirm the sequence.

#### Order Between Networks

Networks within one POU body execute from top to bottom in most environments. A value computed in an earlier network is available to a later network in the same scan. A value read in an earlier network from a variable written in a later network is the value from the **previous scan**.

```mermaid
sequenceDiagram
    participant N1 as Network 1
    participant N2 as Network 2
    participant V as Variable bPermit
    N1->>V: Write bPermit (scan k)
    N2->>V: Read bPermit (sees scan k value)
    Note over N1,N2: If Network 2 sat above Network 1,<br/>it would read the scan k-1 value
```

---

### Signal Flow in Practice

#### Example 1: Combinational Logic with Timer

**Example**

Textual description of the network:

- `bStart` and `bPermit` feed an `AND`.
- The `AND` output drives the `IN` pin of a `TON` instance `tonDelay` with `PT = T#3S`.
- `tonDelay.Q` drives the output variable `bMotorRun`.

Equivalent ST for verification:

```iecst
tonDelay(IN := bStart AND bPermit, PT := T#3S);
bMotorRun := tonDelay.Q;
```

Signal flow within one scan:

| Step | Element | Operation |
| --- | --- | --- |
| 1 | Input variables | Read `bStart`, `bPermit` from the input image |
| 2 | `AND` | Computes `bStart AND bPermit` |
| 3 | `TON` (`tonDelay`) | Updates its internal timing using `IN` and `PT`, produces `Q` and `ET` |
| 4 | Output variable | Assigns `tonDelay.Q` to `bMotorRun` |

The motor command can change in the same scan in which the timer elapses. It can never change before the `AND` result is known, because of the data dependency.

#### Example 2: Analog Scaling and Limiting

Scaling a raw analog value $raw$ to engineering units and clamping the result:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}} \cdot (EU_{max} - EU_{min})$$

Signal-flow chain: `INT_TO_REAL` → `SUB` → `DIV` → `MUL` → `ADD` → `LIMIT` → output.

```mermaid
flowchart LR
    RAW[nRaw INT] --> CV[INT_TO_REAL]
    CV --> SUB1[SUB]
    RMIN[fRawMin] --> SUB1
    SUB1 --> DIV1[DIV]
    RSPAN[fRawSpan] --> DIV1
    DIV1 --> MUL1[MUL]
    ESPAN[fEUSpan] --> MUL1
    MUL1 --> ADD1[ADD]
    EMIN[fEUMin] --> ADD1
    ADD1 --> LIM[LIMIT]
    LMIN[fEUMin] --> LIM
    LMAX[fEUMax] --> LIM
    LIM --> OUT[fValue REAL]
```

Equivalent ST:

```iecst
fValue := LIMIT(fEUMin,
                fEUMin + (INT_TO_REAL(nRaw) - fRawMin) / fRawSpan * fEUSpan,
                fEUMax);
```

The wires make each intermediate value a distinct, observable signal in online monitoring, which is one of FBD's strengths for analog chains. Division by zero when `fRawSpan` is `0` must be guarded by the application, and the behavior of a division by zero varies by platform.

#### Example 3: Fan-Out and Shared Signals

An output pin can feed several inputs. Here a single `bLowLevel` comparison result drives an alarm, an interlock, and a pump-stop path:

```mermaid
flowchart LR
    LVL[fTankLevel] --> LT1[LT]
    LSP[fLowLimit] --> LT1
    LT1 --> A1[bLowLevelAlarm]
    LT1 --> A2[NOT then AND, pump permit]
    LT1 --> A3[R_TRIG, event log pulse]
```

Fan-out evaluates the source once per scan, and every consumer sees the same value in that scan. This guarantees consistency among the three consumers.

---

### EN and ENO: Conditional Execution

The standard defines optional **EN** (enable) and **ENO** (enable-out) pins for functions and function blocks.

| Pin | Direction | Meaning |
| --- | --- | --- |
| `EN` | Input (`BOOL`) | If `TRUE`, the element executes. If `FALSE`, the element body is not executed. |
| `ENO` | Output (`BOOL`) | `TRUE` if the element executed without error, `FALSE` otherwise (or if `EN` was `FALSE`). |

`ENO` can be wired to the `EN` of a following element, forming an **execution chain** in which later elements run only if earlier ones succeeded.

```mermaid
flowchart LR
    EN0[bEnable] --> DIV1["DIV (EN, ENO)"]
    DIV1 -->|ENO| MUL1["MUL (EN, ENO)"]
    DIV1 -->|OUT| MUL1
    MUL1 -->|ENO| ADD1["ADD (EN, ENO)"]
```

**Important cautions:**

- When `EN` is `FALSE`, the **output values** of a skipped element are **not guaranteed** to be updated or reset. The output may retain its last value or take an undefined value, depending on the platform. Do not assume outputs return to zero.
- For a **function block** with `EN = FALSE`, the instance body does not execute, so internal timers do not advance, and edge-detect memory is not updated. A skipped `TON` neither times nor resets.
- Many platforms support `EN`/`ENO` only on certain elements or only through specific editors. Support and exact semantics vary by vendor.

---

### Feedback Loops

A **feedback loop** exists when an output of an element is connected (directly or through other elements) back to one of its own inputs. Feedback is common in latching, filtering, integrators, and closed-loop control. It introduces an ordering ambiguity, because the dependency graph becomes cyclic:

$$G \text{ contains a cycle} \;\Rightarrow\; \text{no pure topological order exists}$$

#### How Tools Resolve Feedback

| Approach | Behavior |
| --- | --- |
| **Implicit one-scan delay** | The fed-back value is the **previous scan's** value. The wire is evaluated as a read of a stored variable. |
| **Explicit feedback variable** | The programmer inserts a named variable on the loop. The variable breaks the cycle, and its read/write order determines delay. |
| **Compiler error or warning** | Some tools reject unbroken algebraic loops. |

The safest, most portable practice is an **explicit feedback variable**, so that the delay is visible and deterministic.

#### Example: Seal-In (Latch) in FBD

A start-stop seal-in as a feedback structure:

```mermaid
flowchart LR
    ST[bStart] --> OR1[OR]
    FB[bMotor feedback] --> OR1
    OR1 --> AND1[AND]
    SP[bStop NOT] --> AND1
    OL[bOverload NOT] --> AND1
    AND1 --> M[bMotor]
    M -.feedback.-> FB
```

Equivalent ST:

```iecst
bMotor := (bStart OR bMotor) AND NOT bStop AND NOT bOverload;
```

Here `bMotor` on the right-hand side is the value from the **previous scan** (or earlier in the same scan, if assigned before in the evaluation), so the structure behaves as a latch. This is a deliberate feedback path with a one-scan delay.

For latches, the standard bistable function blocks **`SR`** (set-dominant) and **`RS`** (reset-dominant) express the same intent more clearly and make dominance explicit:

```iecst
fbMotorLatch(SET1 := bStart, RESET := bStop OR bOverload);   // SR: set dominates
bMotor := fbMotorLatch.Q1;
```

(Confirm parameter names against your platform's implementation of `SR` and `RS`.)

#### Example: Discrete First-Order Filter

A first-order low-pass filter uses the previous output:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad 0 < \alpha \le 1$$

The $y_{k-1}$ term is a feedback signal. In FBD, store it explicitly:

```mermaid
flowchart LR
    X[fInput x] --> SUB1[SUB]
    YPREV[fYPrev] --> SUB1
    SUB1 --> MUL1[MUL]
    ALPHA[fAlpha] --> MUL1
    MUL1 --> ADD1[ADD]
    YPREV --> ADD1
    ADD1 --> Y[fOutput y]
    Y --> STORE[Assign to fYPrev, evaluated after the computation]
```

The assignment to `fYPrev` must occur **after** the new value is computed, and the network order must guarantee that. The initial value of `fYPrev` should be declared (typically the first expected input) to avoid a start-up transient.

#### Feedback Guidelines

- Break every loop with a **named variable** so that delay and ordering are explicit.
- Initialize feedback variables to a **safe, meaningful value**.
- Prefer standard stateful blocks (`SR`, `RS`, `CTU`, `TON`, `PID`) over hand-built feedback where one exists.
- Be aware that the loop's effective update interval is one **scan period**, which matters for discrete filters and integrators. If the scan time varies, the filter's behavior varies.
- Document every feedback path, since it is invisible in a simple left-to-right reading.

---

### Wire Routing and Layout Conventions

Although layout is not meant to change semantics, a consistent layout dramatically improves readability.

| Convention | Rationale |
| --- | --- |
| Flow **left to right**, with inputs on the left and outputs on the right | Matches reading direction and the pin convention. |
| Avoid wires running right to left | Backward wires indicate feedback and are easily missed. Use explicit feedback variables instead. |
| Minimize wire crossings | Crossings invite misreading. Reorder blocks or use connectors. |
| Use **connectors/continuations** for long wires | Avoids sprawling lines across the page. Name them meaningfully. |
| Place related blocks close together | Supports the reader's grouping. |
| Keep each network focused on one function | Small networks are easier to comment and test. |
| Add a **network title and comment** | Documents intent, units, and assumptions. |
| Avoid placing variables on top of wires in ambiguous ways | Can hide which signal is which. |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img">
<title>Left-to-Right Signal Flow in an FBD Network (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Left-to-Right Signal Flow in an FBD Network (svg_diagram)</text>

<text x="75" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Sources</text>

<text x="390" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Processing</text>

<text x="705" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Sinks</text>

<rect x="20" y="85" width="110" height="34" rx="4" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" />
<text x="75" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">bStart</text>
<rect x="20" y="145" width="110" height="34" rx="4" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" />
<text x="75" y="167" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">bPermit</text>
<rect x="20" y="215" width="110" height="34" rx="4" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" />
<text x="75" y="237" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T#3S</text>
<rect x="230" y="100" width="90" height="70" rx="4" fill="#dbe9fb" stroke="#333333" stroke-width="1.5" />
<text x="275" y="140" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">AND</text>
<rect x="400" y="100" width="130" height="150" rx="4" fill="#fdebc8" stroke="#333333" stroke-width="1.5" />
<text x="465" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">tonDelay</text>
<text x="465" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">TON</text>
<text x="412" y="122" font-family="sans-serif" font-size="11" fill="#111111">IN</text>
<text x="412" y="232" font-family="sans-serif" font-size="11" fill="#111111">PT</text>
<text x="508" y="122" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">Q</text>
<text x="508" y="232" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">ET</text>
<rect x="620" y="105" width="120" height="34" rx="4" fill="#d8f0d8" stroke="#333333" stroke-width="1.5" />
<text x="680" y="127" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">bMotorRun</text>
<rect x="620" y="215" width="120" height="34" rx="4" fill="#d8f0d8" stroke="#333333" stroke-width="1.5" />
<text x="680" y="237" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">tElapsed</text>
<line x1="130" y1="102" x2="228" y2="118" stroke="#333333" stroke-width="1.5" marker-end="url(#fbdarr)" />
<line x1="130" y1="162" x2="228" y2="152" stroke="#333333" stroke-width="1.5" marker-end="url(#fbdarr)" />
<line x1="320" y1="135" x2="398" y2="118" stroke="#333333" stroke-width="1.5" marker-end="url(#fbdarr)" />
<line x1="130" y1="232" x2="398" y2="228" stroke="#333333" stroke-width="1.5" marker-end="url(#fbdarr)" />
<line x1="530" y1="118" x2="618" y2="122" stroke="#333333" stroke-width="1.5" marker-end="url(#fbdarr)" />
<line x1="530" y1="228" x2="618" y2="232" stroke="#333333" stroke-width="1.5" marker-end="url(#fbdarr)" />
</svg>

The diagram is schematic and shows the conventional layout, not a particular vendor's rendering.

---

### Function Blocks Versus Functions in a Network

| Property | Function | Function block instance |
| --- | --- | --- |
| Memory | None | Internal state per instance |
| Instance name | Not required | Required (shown above the block) |
| Same inputs, same outputs? | Always | Not necessarily (depends on history) |
| Typical examples | `ADD`, `LIMIT`, `SEL`, `MAX` | `TON`, `CTU`, `R_TRIG`, `PID` |
| Multiple calls per scan | Safe | **Unsafe** for one instance, because state advances on each call |
| Cost of placement | Expression only | Memory for the instance |

**Rule:** place each function block **instance** exactly once per scan in the active execution path. Calling one `TON` instance from two different networks corrupts its timing, because the second call re-evaluates the same internal state with different inputs.

```iecst
// Each instance is called once per scan, with its own memory
tonFillDelay(IN := bFillReq,  PT := T#5S);
tonDrainDelay(IN := bDrainReq, PT := T#8S);
```

---

### Output Assignment and Single-Writer Rule

Each output variable should be driven from **one place**. In FBD this means a given variable appears as a sink at the end of exactly one wire in the whole program. If several networks write the same variable, the **last network executed in the scan wins**, which is easy to miss in a graphical layout.

| Practice | Reason |
| --- | --- |
| One assignment per output | Eliminates last-writer surprises. |
| Combine conditions with `OR`, `AND`, or `SEL` before the output | Makes priority explicit. |
| Use `SEL` or `MUX` for selection between sources | Expresses mode selection clearly. |

**Example: mode selection with `SEL`**

```iecst
// SEL(G, IN0, IN1): output is IN0 when G is FALSE, IN1 when G is TRUE
fSpeedCmd := SEL(bAutoMode, fManualSpeed, fAutoSpeed);
```

In FBD, the same selection is drawn as a `SEL` block whose `G` input is wired to `bAutoMode`, and whose output is wired to the single `fSpeedCmd` sink.

---

### Jumps, Labels, and Return in FBD

FBD supports flow control elements on the network level:

| Element | Purpose |
| --- | --- |
| **Label** | Marks a network as a jump target. |
| **Jump** | Transfers execution to a labeled network when its `BOOL` input is `TRUE`. |
| **Return** | Ends execution of the POU when its `BOOL` input is `TRUE`. |

Jumps skip the networks between the jump and its label. Skipped networks do not execute, so their function blocks do not update (timers do not advance, edge detectors keep stale memory), and their outputs retain previous values. Use jumps sparingly, because they hide the true signal flow, and many coding standards restrict them. Support differs among tools.

---

### Common Network Patterns

#### 1. Permissive Chain

Several `BOOL` conditions combined with `AND`, optionally with `NOT` inputs. Name each intermediate result so it can be watched online.

#### 2. Analog Conditioning Chain

Scale → filter → limit → alarm comparison. Each stage is a block and every wire is observable.

#### 3. Edge-Triggered Action

`R_TRIG` or `F_TRIG` converts a level into a single-scan pulse that triggers a counter, a logger, or a one-shot.

```iecst
rtStartBtn(CLK := bStartButton);
ctuParts(CU := rtStartBtn.Q, RESET := bResetCount, PV := 100);
```

#### 4. Selection and Switchover

`SEL`, `MUX`, or `LIMIT` blocks that pick between manual and automatic values, with explicit priority.

#### 5. Closed-Loop Control

Setpoint and process value feed a `PID` block. The block output passes through `LIMIT` to an output variable. Feedback of the process value via the plant is **external** to the program, through the physical process and the I/O update.

```mermaid
flowchart LR
    SP[fSetpoint] --> SUMM[SUB error]
    PV[fProcessValue] --> SUMM
    SUMM --> PID1[PID instance]
    PID1 --> LIM[LIMIT 0..100]
    LIM --> AO[fValveCmd]
    AO -.through plant and I/O.-> PV
```

---

### Translating Between FBD and ST

Because the semantics are equivalent, an FBD network can be mirrored in ST for verification, code review, or migration.

| FBD element | ST equivalent |
| --- | --- |
| Variable to variable wire | `bOut := bIn;` |
| `AND` / `OR` / `XOR` / `NOT` | `AND`, `OR`, `XOR`, `NOT` operators |
| Arithmetic blocks | `+`, `-`, `*`, `/`, `MOD` |
| Comparison blocks | `<`, `>`, `<=`, `>=`, `=`, `<>` |
| `SEL`, `MUX`, `LIMIT`, `MAX`, `MIN` | Same function names, called with arguments |
| Function block instance | Instance call with named parameters, followed by output reads |
| Fan-out | Assign to an intermediate variable, then use it in multiple places |
| Feedback wire | Variable read before it is written in the same scan, or an explicit state variable |
| `EN` / `ENO` | `IF EN THEN ... END_IF` with an explicit status variable (semantics differ in detail) |
| Network order | Statement order in the text |

**Example: network to ST**

```iecst
// Network 1: permissive
bPermit := bGuardsClosed AND bEStopOK AND NOT bOverload;

// Network 2: delayed start
tonStart(IN := bPermit AND bStartDemand, PT := T#3S);

// Network 3: output
bMotorRun := tonStart.Q;
```

The statement order in ST must reflect the execution order the FBD tool would derive, otherwise results differ by a one-scan lag.

---

### Debugging and Online Monitoring of Signal Flow

FBD allows value inspection at each wire during online monitoring in most environments.

| Technique | Benefit |
| --- | --- |
| **Wire value display** | Shows the current value on every wire, so the first unexpected value is easy to find. |
| **Trace the flow backward** | Start at the wrong output and follow wires upstream to find the first incorrect signal. |
| **Name intermediate wires** | Assign a variable to a wire, so it appears in watch tables and trends. |
| **Breakpoints and stepping** | Available on many platforms. Single-stepping through execution order exposes ordering problems. |
| **Force and override** | Test downstream logic by forcing a wire value. Use with caution on live equipment. |
| **Display of execution order** | Confirms which element ran first. |

Troubleshooting procedure:

1. Identify the output with the wrong value.
2. Inspect the block that drives it. Check each input pin.
3. Move upstream along the first wire whose value is not what logic requires.
4. Stop at the first block whose output disagrees with its inputs. This is either a block misconfiguration, an incorrect connection, or a stateful block with history (such as a timer still running).
5. Check execution order if a value appears one scan late.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Relying on layout position for execution order | Behavior changes when blocks are moved. | Use explicit dependencies, and confirm order using the tool's order display. |
| Unbroken feedback loops | Undefined order, or a tool error. | Insert an explicit feedback variable and initialize it. |
| Same FB instance placed in two networks | Corrupted timers and counters. | One call per instance per scan. |
| Multiple networks writing one variable | The last writer wins. | Single point of assignment. |
| Unconnected input assumed to be a safe value | Unexpected default or compile warning. | Connect or assign every input deliberately. |
| Assuming skipped blocks reset their outputs | Stale values after `EN = FALSE` or a jump. | Treat skipped outputs as retained or undefined, and reset explicitly. |
| Mixing data types on a wire | Compile errors or silent truncation. | Use explicit conversion blocks. |
| Wires crossing without clear junctions | Misreading connections. | Use connectors, or rearrange blocks. |
| Very large networks | Hard to read and test. | Split into several networks or function blocks. |
| Hidden global variables as inputs | Surprising dependencies. | Pass signals as explicit inputs. |
| Division by zero in a chain | Faults or `INF` / `NaN` values. | Guard the divisor, and check `ENO` where supported. |
| Assuming independent blocks run in a fixed order | Differences between tools or versions. | Do not create side-effect dependencies between independent blocks. |

---

### Design Checklist

| # | Check | Pass criterion |
| --- | --- | --- |
| 1 | Does signal flow run left to right with inputs on the left and outputs on the right? | Yes. |
| 2 | Is each network focused on one function, with a title and comment? | Yes. |
| 3 | Is execution order verified using the tool's order display or numbering? | Yes. |
| 4 | Is every feedback loop broken by a named, initialized variable? | Yes. |
| 5 | Is each function block instance called exactly once per scan? | Yes. |
| 6 | Is each output variable written in exactly one place? | Yes. |
| 7 | Are all input pins connected or deliberately defaulted? | Yes. |
| 8 | Are data types consistent, with explicit conversions? | Yes. |
| 9 | Are intermediate signals named for online observability? | Yes. |
| 10 | Are `EN`/`ENO` and jumps used sparingly, with documented behavior? | Yes. |
| 11 | Are divisors, array indices, and ranges protected? | Yes. |
| 12 | Are crossings minimized and long wires replaced by connectors? | Yes. |

---

### Practice Exercises

1. **Draw and verify:** Sketch an FBD network for `bOut := (bA AND bB) OR (NOT bC AND bD)`. Write the ST equivalent, and build a truth table confirming equivalence.
2. **Execution order:** Given a network with blocks `A → C`, `B → C`, `C → D`, and an independent block `E → D`, list all valid evaluation orders. State which block orders could change results if `A` and `B` both wrote to the same global variable.
3. **Feedback design:** Implement a start/stop seal-in twice, first with feedback wiring and then with an `SR` block. Explain how each behaves when start and stop are asserted in the same scan.
4. **Scan-lag analysis:** Place the network that computes `bPermit` below the network that consumes it. Describe the one-scan lag, and show how to remove it.
5. **Analog chain:** Build an FBD chain that scales a 0 to 27648 raw count to 0 to 150 °C, applies a first-order filter with $\alpha = 0.2$, limits the result, and raises a high-temperature alarm. Identify the feedback variable and its initialization.
6. **EN/ENO chaining:** Chain `DIV`, `MUL`, and `ADD` using `ENO` to `EN`. Describe what happens to the outputs when the divisor is zero, and what you must check in your platform's documentation.
7. **Single-writer refactor:** A motor command is written from three networks (manual, auto, and fault). Refactor it into one network using `SEL` or `AND`/`OR` logic with explicit priority.
8. **Instance misuse:** Explain why calling one `TON` instance from two networks fails, and refactor the code to use two instances.
9. **Review:** Take a sample FBD diagram with crossing wires, a hidden feedback path, and an unnamed intermediate result, and produce a list of readability and correctness issues.

---

### Best Practices

- **Design for signal flow.** Place sources at the left, sinks at the right, and avoid right-to-left wires.
- **Make execution order explicit** through data dependencies, and verify it using the tool's order display or numbering. Do not depend on layout.
- **Break all feedback loops** with named, initialized variables, so delay and order are visible.
- **Call each function block instance once per scan.** Use separate instances for separate purposes.
- **Use a single point of assignment** for every output and state variable.
- **Prefer standard blocks** (`SR`, `RS`, `TON`, `CTU`, `PID`, `LIMIT`, `SEL`) over hand-built equivalents.
- **Name intermediate signals** so every key wire appears in watch tables and trends.
- **Keep networks small and focused,** with a title and a comment stating purpose, units, and assumptions.
- **Use explicit type conversions** and range guards, including protection against division by zero.
- **Use `EN`/`ENO` and jumps sparingly,** and assume skipped elements do not update their outputs.
- **Mirror critical networks in ST or a truth table** during review to confirm behavior.
- **Confirm platform specifics** (execution-order rules, feedback handling, `EN`/`ENO` semantics, connector behavior, wire-value display) in the target vendor's documentation.

---

**Conclusion**

An FBD network is a dataflow graph in which functions, function block instances, variables, and constants are connected by typed wires. Signal flow runs from sources through processing elements to sinks, and the evaluation order within a scan is governed by data dependency, supplemented by vendor-specific rules for independent elements and feedback. Correct designs make dependencies explicit, break feedback loops with named and initialized variables, call each stateful instance exactly once per scan, write each output from a single place, and use layout conventions that make the flow readable. Because wires expose intermediate values during online monitoring, well-structured FBD networks are especially effective for analog signal conditioning, closed-loop control, and any logic that benefits from visible data paths. Execution order, `EN`/`ENO` semantics, and feedback handling differ among platforms, so confirm them in the target documentation.

**Related Topics**

- Continuous Function Chart (CFC) and free-placement execution ordering
- Standard function blocks: timers, counters, edge detectors, and bistables (`TON`, `CTU`, `R_TRIG`, `SR`, `RS`)
- PID and process-control function blocks in FBD
- Creating user-defined function blocks and reusable FBD modules
- `EN`/`ENO` conditional execution and error propagation
- Scan cycle behavior and network execution order
- Analog scaling, filtering, and signal conditioning chains
- Mixing FBD, ST, and LD within one project
- Online monitoring, forcing, and debugging of graphical programs
- Coding standards and review practices for graphical PLC languages
## Execution Order in FBD


### Introduction and Motivation

A **Function Block Diagram (FBD)** program is a graph of elements (functions, function block instances, variables, constants, jumps, and returns) joined by wires. A text program reads top to bottom, so its order is visible. An FBD program has no such sequence on the page, yet the controller must still run its elements in *some* sequence every scan. That sequence is the **execution order**.

Execution order decides:

- whether a block reads a value computed in the **current** scan or one left over from the **previous** scan,
- whether feedback loops behave predictably,
- whether two blocks that touch the same variable produce a deterministic result,
- whether outputs written to the output image are mutually consistent at the end of the scan.

**Refresher:** The PLC **scan cycle** reads physical inputs into an input image, executes the user program, and writes the output image to the physical outputs. Within the program, a value assigned earlier in the scan is visible to elements evaluated later in the same scan. An element evaluated *before* the assignment sees the value from the previous scan.

**Key Points**

- Execution order is partly defined by the **data dependencies** (wires) and partly by **tool-specific rules** for everything the wires do not constrain.
- Elements connected by a wire always run producer-first, consumer-second, except across a **feedback** wire.
- Elements with no data relationship between them have no guaranteed relative order under the standard's dependency semantics. Tools break ties by position, by explicit order numbers, or by internal heuristics.
- Networks within one POU body typically execute from top to bottom.
- Rules for tie-breaking, order numbering, feedback handling, and the display of execution order vary by vendor and version. Verify against your target platform's documentation and use the editor's order-display feature.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Execution order** | The sequence in which elements are evaluated during one scan. |
| **Data dependency** | A relationship in which an element needs another element's output before it can compute. |
| **Partial order** | An ordering that constrains only dependent pairs and leaves independent pairs unordered. |
| **Total order** | A complete sequence in which every element has a fixed position. |
| **Topological order** | A total order consistent with the partial order defined by the wires. |
| **Network** | A connected group of elements, evaluated as one unit relative to other networks. |
| **Order number** | An explicit integer assigned to an element (or network) to fix its position in the sequence. |
| **Feedback wire** | A wire that carries a value from an element back to an element that precedes it in the data flow. |
| **Algorithmic loop** | A cycle in the dependency graph with no breaking variable, so no valid topological order exists. |
| **Side effect** | An observable change other than the output wires, such as writing a global variable or calling hardware. |
| **Race** | A situation where the result depends on an unspecified relative order. |

---

### The Formal Model: Dependency Graph

An FBD network can be modeled as a directed graph $G = (V, E)$, where $V$ is the set of elements and an edge $(a, b) \in E$ exists when an output pin of $a$ is wired to an input pin of $b$.

The dependency relation is written:

$$a \prec b \iff (a, b) \in E \text{ or } \exists\, c : a \prec c \land c \prec b$$

The relation $\prec$ is the transitive closure of the wiring. A valid evaluation order is a sequence $\sigma = (v_1, v_2, \ldots, v_n)$ such that:

$$a \prec b \;\Rightarrow\; \text{pos}_\sigma(a) < \text{pos}_\sigma(b)$$

Such a sequence exists **if and only if** $G$ is acyclic. When $G$ is a directed acyclic graph (DAG), the number of valid orders can be large. For $k$ mutually independent elements, there are $k!$ possible relative orderings of those elements.

```mermaid
flowchart LR
    A[Block A] --> C[Block C]
    B[Block B] --> C
    C --> D[Block D]
    A --> E[Block E]
    E --> D
    F[Block F independent]
```

In this graph:

- `A` and `B` must precede `C`.
- `C` and `E` must precede `D`.
- `A` must precede `E`.
- `F` has no dependencies and may appear anywhere.

Valid orders include `A, B, C, E, D, F` and `F, B, A, E, C, D`. Both give identical results **provided no element has a side effect that interacts with another independent element**.

#### Determinism Condition

The result of a feedback-free network is order-independent among independent elements when two conditions hold:

1. No two independent elements write the same variable.
2. No independent element reads a variable that another independent element writes.

If either condition fails, the result depends on the tool's tie-breaking rule, which is not portable.

---

### Sources of Execution Order

#### 1. Data Dependency (Wires)

The primary and most portable source of order. A function block that consumes `tonDelay.Q` runs after `tonDelay`.

```iecst
// ST equivalent of the dependency: producer first, consumer second
tonDelay(IN := bStart, PT := T#3S);
bMotorRun := tonDelay.Q;            // reads the current-scan result
```

#### 2. Position in the Editor

Many FBD editors derive a default sequence from geometry, commonly **left to right and top to bottom** (often by the position of an element's output or its upper-left corner). Position is a **tie-breaker**, not a guarantee. Moving an element on the canvas can change the order in tools that use position.

#### 3. Explicit Order Numbers

Some tools, notably **CFC-style** editors with free placement, assign or let the programmer assign a visible integer to each element. The runtime executes elements in ascending order number. When order numbers conflict with data dependency, tool behavior varies: some warn, some reorder, some run in the stated order and accept a one-scan lag.

#### 4. Network Sequence

When a POU body contains several networks, the networks run in the order they appear, top to bottom, in most environments. The order *between* networks is a coarse but dependable control.

#### 5. Tool Heuristics

For independent elements with equal position and no numbers, the tool uses an internal rule (creation order, internal identifier, or alphabetical instance name). **Do not depend on this.**

| Source | Portability | Strength | Typical use |
| --- | --- | --- | --- |
| Wires (data dependency) | High | Strong between connected elements | Everything |
| Network order | High | Strong between networks | Coarse sequencing |
| Explicit order numbers | Medium (tool-specific) | Strong when supported | Free-placement charts |
| Editor position | Low | Weak tie-breaker | Default layout |
| Internal heuristics | Very low | Unspecified | Never rely on |

---

### Within a Network: Left-to-Right Convention

By convention, and because the pin layout puts inputs on the left and outputs on the right, a network is read left to right. In a well-laid-out network, the geometric order and the dependency order coincide, so a reader's mental model matches what the controller does.

```mermaid
flowchart LR
    I1[bStartButton] --> RT[R_TRIG rtStart]
    RT --> TON1[TON tonDelay]
    PT[T#3S] --> TON1
    TON1 --> RS1[RS rsMotor]
    STP[bStop] --> RS1
    RS1 --> OUT[bMotorRun]
```

Evaluation order: `rtStart` → `tonDelay` → `rsMotor` → output assignment. Every consumer reads the current scan's value from its producer. This is the ideal case. The dependency chain fully determines the order, and layout is irrelevant to correctness.

#### Scan Latency of a Chain

If each element in a dependency chain executes after its producer in the same scan, signal propagation through the whole chain costs **zero extra scans**. If any link is evaluated *before* its producer, that link adds one scan of delay. For a chain of $m$ links of which $d$ are evaluated in the wrong order, the delay from input change to output change is approximately:

$$t_{delay} \approx d \cdot T_{scan}, \qquad 0 \le d \le m$$

where $T_{scan}$ is the scan time. A correctly ordered chain has $d = 0$.

---

### Order Between Networks

Networks are evaluated top to bottom. A variable written in one network and read in another produces one of two situations:

| Layout | What the reader sees |
| --- | --- |
| Writer network is **above** reader network | Current-scan value. |
| Writer network is **below** reader network | Previous-scan value (a one-scan lag). |

```mermaid
sequenceDiagram
    participant N1 as Network 1 (writer)
    participant V as Variable bPermit
    participant N2 as Network 2 (reader)
    N1->>V: Write bPermit (scan k)
    N2->>V: Read bPermit
    Note over N1,N2: Writer above reader: reader sees scan k value
```

```mermaid
sequenceDiagram
    participant N2 as Network 2 (reader)
    participant V as Variable bPermit
    participant N3 as Network 3 (writer)
    N2->>V: Read bPermit (value from scan k-1)
    N3->>V: Write bPermit (scan k)
    Note over N2,N3: Writer below reader: reader lags by one scan
```

#### Worked Example: Hidden Scan Lag

**Example**

Network 1 (reader) and Network 2 (writer), in that order:

```iecst
// Network 1
bMotorCmd := bPermit AND bStartDemand;     // reads bPermit from the previous scan

// Network 2
bPermit := bGuardsClosed AND bEStopOK;     // computes the new bPermit
```

If `bGuardsClosed` drops, `bPermit` becomes `FALSE` in scan $k$, but `bMotorCmd` still sees the old `TRUE` and stays on until scan $k+1$. At a scan time of 10 ms the extra delay is 10 ms, which is usually harmless, but for a stop or interlock path it is an unnecessary and invisible latency. The fix is to **swap the networks** so the writer comes first, or to merge them.

**Key Points**

- Order networks in the sequence: **input conditioning → permissives and decisions → outputs**.
- A reader above its writer is not always wrong (it is sometimes a deliberate delay), but it should always be intentional and commented.

---

### Feedback and Execution Order

A **feedback** wire carries an element's output back to an input of an element that precedes it, or to the element itself. This creates a cycle in $G$:

$$G \text{ contains a cycle} \;\Rightarrow\; \text{no topological order exists}$$

A cycle with no breaking element is an **algorithmic loop**. Tools handle it in one of three ways:

| Tool behavior | Effect |
| --- | --- |
| Rejects the loop with a compile error | Forces the programmer to break the cycle. |
| Accepts it and inserts an implicit one-scan delay | The fed-back value is the previous scan's value. |
| Accepts it and uses the order numbers or position to decide where the break happens | The delay appears where the order puts it, which can be non-obvious. |

#### Where the Delay Lands

For a loop through elements $e_1 \to e_2 \to \cdots \to e_n \to e_1$, the wire that is evaluated "backward" (consumer before producer) is the one that carries the delay. Which wire that is depends on the execution order. Moving the element order moves the delay.

```mermaid
flowchart LR
    E1[e1 evaluated first] --> E2[e2]
    E2 --> E3[e3 evaluated last]
    E3 -. fed-back value from previous scan .-> E1
```

#### Best Practice: Explicit Feedback Variable

Break every loop with a **named variable** placed on the feedback path. The assignment to that variable and its read are then ordinary elements whose order is visible.

```iecst
// Explicit feedback: fYPrev holds y(k-1)
fOutput := fYPrev + fAlpha * (fInput - fYPrev);   // uses previous output
fYPrev  := fOutput;                               // store AFTER computing
```

The write to `fYPrev` must be ordered **after** the computation of `fOutput`, and the read of `fYPrev` must happen **before** that write. In FBD, give the storing assignment a later order number or place it in a later network.

#### Example: Seal-In Latch

The seal-in `bMotor := (bStart OR bMotor) AND NOT bStop` has one feedback wire. The standard `RS` and `SR` blocks absorb the loop internally, which removes order sensitivity from the diagram:

```iecst
rsMotor(SET := bStart, RESET1 := bStop OR bOverload);
bMotorRun := rsMotor.Q1;
```

Prefer a standard bistable to a hand-wired feedback loop wherever one fits.

#### Example: Counter Reset From Its Own Output

```iecst
ctuCase(CU := bBottle, RESET := bResetCase, PV := 24);
bCaseFull  := ctuCase.Q;
bResetCase := bCaseFull AND bCaseRemoved;     // consumed by ctuCase on the NEXT scan
```

Here `bResetCase` is written after `ctuCase` is called and read before the next call, so the reset takes effect one scan later. This is acceptable when intended and documented.

---

### Execution Order and Stateful Function Blocks

Function block instances hold state, so *when* they run relative to their neighbors changes what they see.

**Refresher:** A **function block instance** has private memory. Calling it advances that state, so each instance should be called **exactly once per scan**.

| Situation | Consequence |
| --- | --- |
| Producer FB runs before consumer FB | Consumer sees the current output. |
| Consumer FB runs before producer FB | Consumer sees the previous scan's output. |
| Two FBs read and write one shared variable | Result depends on their relative order. |
| One instance placed in two networks | Called twice, so state advances twice. Never do this. |
| FB skipped by a jump or disabled `EN` | State frozen, outputs stale. |

#### Edge Detector Ordering

An `R_TRIG` must be called **before** the logic that consumes its `Q`, in the same scan. If the consumer runs first, it sees last scan's pulse and the action fires one scan late. If the consumer reads `Q` twice in different positions around the call, the two reads can disagree.

```iecst
rtStart(CLK := bStartButton);          // call first
IF rtStart.Q THEN                      // consume the current-scan pulse
    nStartCount := nStartCount + 1;
END_IF
```

#### Timer Chains

Cascaded timers each consume the previous one's `Q`. Correct ordering lets the whole chain react within one scan of the underlying timer expiring. Reversed ordering adds a scan per reversed link.

#### Counter and Reset Priority

A counter reads `RESET` and `CU` when it is called. If the logic that computes `RESET` runs after the counter, the reset acts one scan late, and an edge on `CU` in the intervening scan is counted before the reset.

---

### Execution Order and Shared Variables

#### Single Writer

If a variable is written from one place only, the order between the writer and its readers decides the freshness of what readers see, and nothing else. This is the most robust design.

#### Multiple Writers: Last Write Wins

If several elements or networks write the same variable, the **last write in the scan** determines the value that later readers and the output image see. The order of the writers then determines the outcome.

```iecst
// Network 1
bValve := bModeA;
// Network 3
bValve := bModeB;        // this write wins, because it executes last
```

This hides priority in network placement. Replace it with one explicit combining element:

```iecst
bValve := SEL(bPrioritizeB, bModeA, bModeB);    // priority is visible
```

#### Read-Modify-Write Hazards

An element that reads and writes the same variable (`nCount := nCount + 1`) executed from two independent elements adds twice or once depending on order and overwriting. Keep each accumulator owned by one element.

#### Whole-Scan Consistency

Because every network sees the input image as constant throughout the scan, inputs are consistent across all elements. **Internal** variables are consistent only for elements ordered after their writers.

---

### EN/ENO and Execution Order

**Refresher:** Functions and function blocks may have an `EN` input and an `ENO` output. When `EN` is `FALSE`, the element body is skipped. `ENO` can be wired to a following element's `EN`, forming an execution chain.

`EN`/`ENO` wiring adds an explicit **control dependency** on top of data dependency. A downstream element with `EN` driven by an upstream `ENO` runs only after, and only if, the upstream element ran and succeeded.

```mermaid
flowchart LR
    EN0[bEnable] --> DIV1["DIV (EN, ENO)"]
    DIV1 -->|ENO| MUL1["MUL (EN, ENO)"]
    DIV1 -->|OUT| MUL1
    MUL1 -->|ENO| ADD1["ADD (EN, ENO)"]
```

**Cautions:**

- When `EN` is `FALSE`, outputs of the skipped element are **not guaranteed** to reset. They may keep the last value or be undefined, depending on the platform.
- A skipped function block does not advance. A skipped `TON` neither times nor resets.
- `EN`/`ENO` support differs between editors, between element kinds, and between vendors.

---

### Jumps, Labels, and Returns

FBD provides network-level flow control.

| Element | Effect on execution order |
| --- | --- |
| **Jump** | When its `BOOL` input is `TRUE`, transfers execution to the labeled network and skips everything between. |
| **Label** | Marks the target network. |
| **Return** | When its `BOOL` input is `TRUE`, ends the POU for this scan. |

Skipped networks do not execute: timers stop, edge detectors keep stale memory, counters miss edges, and outputs keep their previous values. Jumps make the *effective* order data-dependent, which is hard to see on the page.

```mermaid
flowchart TD
    N1[Network 1: inputs] --> N2[Network 2: jump to SKIP if bBypass]
    N2 -->|bBypass FALSE| N3[Network 3: normal logic]
    N3 --> N4[Network 4: label SKIP, outputs]
    N2 -->|bBypass TRUE| N4
```

**Guidelines**

- Use jumps sparingly. Many coding standards restrict them.
- Never place a stateful block, such as a timer or counter, that must keep running inside a network that can be skipped.
- Jump forward only. Backward jumps can form loops and risk scan overrun.
- Where practical, replace jumps with `EN` gating or `SEL` selection and keep the full network running.

---

### Execution Order in CFC

**Refresher:** **Continuous Function Chart (CFC)** is a free-placement variant of FBD. Elements can be placed anywhere on the sheet, and the execution order is not tied to geometry alone.

CFC editors typically provide:

| Feature | Description |
| --- | --- |
| **Order number display** | Each element shows its position in the sequence. |
| **Automatic ordering** | The tool assigns order by data dependency, then position. |
| **Manual reordering** | Commands such as *bring to front/back*, *move earlier/later*, or *set order number*. |
| **Order-by-flow command** | A function that reassigns numbers by topological order. |
| **Warnings** | Highlight a consumer ordered before its producer. |

Free placement means a tidy-looking diagram can still run in an unexpected order. The order numbers, not the picture, are authoritative.

```mermaid
flowchart LR
    subgraph Layout [Visual layout]
        P1[Block B at left]
        P2[Block A at right]
    end
    subgraph Order [Execution order]
        O1[1: Block A]
        O2[2: Block B]
    end
    P2 -.runs first.-> O1
    P1 -.runs second.-> O2
```

The visual left-to-right order and the execution order disagree in this diagram. In a CFC this is legal, and it is a reason to display order numbers during review.

#### Reviewing CFC Order

1. Turn on order-number display.
2. Walk the numbers from lowest to highest, and confirm that every wire runs from a lower number to a higher one, except deliberate feedback wires.
3. Confirm that each feedback wire has a named variable and a documented purpose.
4. Check that stateful blocks are ordered after the logic that drives their inputs and before the logic that consumes their outputs.

---

### Illustration: Correct vs. Reversed Order

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img">
<title>Correct and Reversed Execution Order (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Correct and Reversed Execution Order (svg_diagram)</text>

<text x="195" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Producer before consumer (0 scans lag)</text>

<rect x="40" y="80" width="130" height="50" rx="5" fill="`#dbe9fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="105" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Order 1</text>

<text x="105" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Producer (writes X)</text>

<rect x="230" y="80" width="130" height="50" rx="5" fill="`#d8f0d8`" stroke="`#333333`" stroke-width="1.5" />

<text x="295" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Order 2</text>

<text x="295" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Consumer (reads X)</text>

<line x1="170" y1="105" x2="228" y2="105" stroke="`#333333`" stroke-width="1.5" marker-end="url(#eoarr)" />

<text x="195" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">Consumer sees scan k value</text>

<text x="585" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Consumer before producer (1 scan lag)</text>

<rect x="430" y="80" width="130" height="50" rx="5" fill="`#d8f0d8`" stroke="`#333333`" stroke-width="1.5" />

<text x="495" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Order 1</text>

<text x="495" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Consumer (reads X)</text>

<rect x="620" y="80" width="130" height="50" rx="5" fill="`#dbe9fb`" stroke="`#333333`" stroke-width="1.5" />

<text x="685" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Order 2</text>

<text x="685" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Producer (writes X)</text>

<path d="M685,130 L685,185 L495,185 L495,132" fill="none" stroke="`#cc0000`" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#eoarr)" />

<text x="590" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#cc0000`">value delivered on the next scan</text>

<text x="585" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">Consumer sees scan k-1 value</text>

<line x1="40" y1="230" x2="750" y2="230" stroke="#999999" stroke-width="1" stroke-dasharray="4,4" />
<text x="395" y="258" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Same wires, same blocks, different order: the only change is the lag.</text>
<text x="395" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Added latency per reversed link is approximately one scan time.</text>
</svg>

The diagram is schematic and shows the general effect of order on data freshness.

---

### Execution Order and Task Models

Execution order inside a POU is separate from the order **between tasks and POUs**.

| Level | What determines order |
| --- | --- |
| Elements within a network | Data dependency, then tool rules (position or numbers) |
| Networks within a POU | Top-to-bottom sequence |
| POU calls within a program | The order of calls in the calling body |
| Programs within a task | Task configuration order |
| Tasks relative to one another | Priority and scheduling |

When one task preempts another, a variable shared between them can change **in the middle** of a lower-priority task's execution. Order guarantees that hold inside a single task do not extend across tasks. Platform mechanisms for consistent data exchange (double buffering, atomic copies, synchronization primitives) are required, and their availability is vendor-specific.

**Refresher:** A **cyclic task** runs its programs at a fixed period, while a **free-running task** starts the next scan immediately after the previous one. Within either, the order rules above apply to each scan.

---

### Verifying and Displaying Execution Order

| Technique | Benefit |
| --- | --- |
| **Order-number display** | Shows the sequence directly on the diagram. |
| **Compile warnings** | Many tools warn about a consumer ordered before its producer or about unresolved loops. |
| **Online value monitoring** | Compare a block's inputs to the upstream block's outputs. A mismatch of one scan indicates a lag. |
| **Single-step or breakpoint execution** | Steps element by element, revealing the true sequence (support varies). |
| **Trace and trend recording** | Compare the timing of related signals across scans. |
| **ST mirror of the network** | Write the equivalent ST in the intended order and compare behavior. |
| **Scan-by-scan test table** | Force inputs and record outputs per scan, then check latencies. |

#### Detecting a One-Scan Lag Online

1. Force a step change on an input.
2. Record, scan by scan, the signals along the chain.
3. In a correctly ordered chain, all downstream signals change in the same scan as the input.
4. A signal that changes one scan later marks a reversed link.

#### ST Mirror

```iecst
// Intended execution order, written explicitly
rtStart(CLK := bStartButton);                         // 1. edge detect
bPermit := bGuardsClosed AND bEStopOK;                // 2. permissive
tonDelay(IN := rtStart.Q AND bPermit, PT := T#3S);    // 3. timer
rsMotor(SET := tonDelay.Q, RESET1 := bStop);          // 4. latch
bMotorRun := rsMotor.Q1;                              // 5. output
```

If the FBD tool's derived order matches this sequence, the behaviors match. If not, the FBD result differs by one scan at each reversed link.

---

### Design Rules for Predictable Order

| Rule | Rationale |
| --- | --- |
| **Make dependencies explicit with wires.** | Wires are the only order mechanism that is portable. |
| **Lay out left to right, top to bottom.** | Geometry and execution order then agree. |
| **Order networks input → decision → output.** | Gives current-scan data to every reader. |
| **Break every feedback loop with a named, initialized variable.** | Makes the delay visible and deterministic. |
| **Call each FB instance exactly once per scan.** | Keeps state consistent. |
| **Use a single writer for every variable.** | Removes last-write-wins ambiguity. |
| **Do not let independent elements share side effects.** | Removes order sensitivity. |
| **Use jumps and `EN` gating sparingly.** | Keeps the effective order visible. |
| **Display and review order numbers.** | Picture and sequence can disagree. |
| **Comment every intentional one-scan delay.** | Distinguishes design from accident. |
| **Do not rely on tool tie-breaking.** | It is not portable between tools or versions. |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Relying on layout to fix order | Behavior changes when elements are moved. | Use wires and order numbers, and verify with the order display. |
| Consumer ordered before producer | Hidden one-scan lag. | Reorder, or merge the networks. |
| Unbroken algorithmic loop | Compile error or arbitrary break point. | Insert an explicit feedback variable. |
| Hand-built latch in a messy layout | Loop delay lands unpredictably. | Use `SR` or `RS`. |
| One FB instance in two networks | State advances twice, so timing corrupts. | One instance per purpose. |
| Multiple networks writing one variable | Last network wins unnoticed. | Combine with `SEL`, `AND`, or `OR` in one place. |
| Reset logic evaluated after the counter | Reset acts a scan late. | Compute control signals before the call. |
| Edge detector called after its consumer | Pulse seen a scan late, or missed. | Call the detector first. |
| Stateful block inside a skippable network | Frozen timers and counters. | Move it outside the jump range. |
| Assuming `EN = FALSE` clears outputs | Stale outputs. | Reset outputs explicitly. |
| Assuming order guarantees across tasks | Torn or stale shared data. | Use consistent-data mechanisms. |
| Different tools giving different order | Porting surprises. | Remove dependence on tie-breaking when migrating. |

---

### Practice Exercises

1. **Enumerate orders:** For the graph `A → C`, `B → C`, `C → D`, `A → E`, `E → D`, and an independent `F`, list five valid evaluation orders and explain why they all give the same result.
2. **Race detection:** Two independent blocks both write `nTotal`. Show how two different valid orders produce two different values, and refactor to remove the race.
3. **Reverse the networks:** Take a permissive network and a motor-command network, swap their order, and measure (or reason through) the added latency in scans.
4. **Feedback break:** Convert a hand-wired seal-in loop into one with an explicit feedback variable, then into an `RS` block, and compare behavior when `bStart` and `bStop` are both `TRUE`.
5. **Filter ordering:** Implement $y_k = y_{k-1} + \alpha(x_k - y_{k-1})$ with a feedback variable, and show the effect of storing `fYPrev` before and after the calculation.
6. **Edge detector order:** Place an `R_TRIG` after the logic that consumes its `Q`, describe the symptom, and correct it.
7. **Counter reset:** Reset a `CTU` from logic evaluated after the counter call. Describe what happens to a `CU` edge arriving in the same scan as the reset condition.
8. **Jump hazard:** Place a `TON` inside a network skipped by a jump, and describe the timer state when execution returns.
9. **CFC review:** Given a CFC with order numbers that disagree with the wiring in three places, identify each one-scan lag and propose corrected numbers.
10. **ST mirror:** Write the ST equivalent of a five-block FBD chain in the intended order, and design a test table that verifies zero-scan propagation.

---

### Best Practices

- **Treat wires as the contract.** Express every required order as a data dependency.
- **Lay the diagram out the way it executes:** inputs left, outputs right, sequence top to bottom.
- **Sequence networks** as input conditioning, decision logic, then outputs.
- **Show and review execution order numbers** in free-placement editors, since the picture is not authoritative.
- **Break every feedback loop** with a named and initialized variable, and prefer standard blocks (`SR`, `RS`, `CTU`, `TON`) to hand-built loops.
- **Call each function block instance once per scan, unconditionally,** and after the logic that drives its inputs.
- **Give every variable a single writer,** and combine competing sources with an explicit element.
- **Keep independent elements free of shared side effects.**
- **Use jumps and `EN` gating sparingly,** and keep stateful blocks out of skippable regions.
- **Comment every deliberate one-scan delay** with its purpose.
- **Verify order** with the compiler's warnings, online monitoring, scan-by-scan tests, and an ST mirror of critical networks.
- **Do not rely on tie-breaking behavior** when porting between vendors or tool versions.
- **Confirm platform specifics** (tie-breaking rules, order numbering, feedback handling, `EN`/`ENO` semantics, jump behavior, and order display) in the target vendor's documentation.

---

**Conclusion**

Execution order is the hidden half of every FBD program. The wires define a partial order through data dependency, and everything the wires leave open is settled by tool-specific rules such as editor position, explicit order numbers, and network sequence. Correct designs make every required ordering explicit through wires, arrange networks from inputs through decisions to outputs, break feedback loops with named and initialized variables, call each stateful instance exactly once per scan after its inputs are ready, and keep a single writer per variable. When a consumer is evaluated before its producer, the only visible symptom is a one-scan lag, which is easy to miss and sometimes safety-relevant. Displaying order numbers, reviewing against an ST mirror, and testing scan by scan expose these defects. Because tie-breaking, numbering, feedback, and `EN`/`ENO` behavior differ between platforms, always confirm them in the target documentation.

**Related Topics**

- FBD networks and signal flow
- Standard function blocks (`SR`, `RS`, `R_TRIG`, `CTU`, `TON`) and their call semantics
- Continuous Function Chart (CFC) order numbering and free placement
- `EN`/`ENO` conditional execution and error propagation
- Feedback, filters, and integrators in discrete time
- Scan cycle behavior and network ordering
- Task configuration, priorities, and cross-task data consistency
- Jumps, labels, and flow control in graphical languages
- Mirroring FBD logic in Structured Text for review and testing
- Coding standards and review practices for graphical PLC languages
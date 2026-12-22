## Continuous Function Chart Concepts


### Definition and Purpose

A **Continuous Function Chart (CFC)** is a graphical PLC programming language in which function blocks, functions, and variable elements are placed freely on a sheet and joined by wires. The engineer defines or confirms an explicit **execution order**, and the compiled program runs the elements in that order once per task cycle.

**Function Block Diagram (FBD)** is the IEC 61131-3 graphical language in which blocks are connected by signal lines and data flows from block outputs to block inputs. CFC applies the same block-and-wire idea but removes the strict network layout, so blocks can be positioned anywhere, wires can run in any direction, and feedback paths are possible.

CFC is a **vendor extension**. IEC 61131-3 does not define it as a language, so editor features, element names, and execution semantics vary by platform and version.

CFC suits continuous process control, signal-processing chains, regulatory control loops, and interlock structures. Its sheet looks like a P&ID-style signal flow diagram, so process engineers can read it without programming training.

**Key Points**

- CFC compiles to sequential code. The visual layout is documentation, and the **execution order numbers** determine what actually runs first.
- Placement on the sheet does not by itself define execution order in most tools. Always review the order numbers.
- A wire that runs from a later-executing element back to an earlier-executing element delivers the value from the **previous cycle**.
- Time-based blocks (integrators, filters, ramps) assume a constant task period, so correct behavior depends on a deterministic cycle.
- Verify all behavior against the documentation of the specific engineering tool and firmware version.

---

### Comparison with Other Languages

| Aspect | FBD | CFC | LD | ST |
| --- | --- | --- | --- | --- |
| Defined in IEC 61131-3 | Yes | No (vendor extension) | Yes | Yes |
| Placement | Network-based, grid-oriented | Free placement on a sheet | Rungs between rails | Text lines |
| Execution order | Implied by data flow and network order | Explicit order numbers, editable | Left-to-right, top-to-bottom rungs | Statement order |
| Feedback wiring | Limited, often via variables | Direct backward wires allowed (previous-cycle value) | Via coils and contacts | Via variables |
| Best suited to | Boolean and simple math logic | Continuous control, signal chains, regulatory strategies | Discrete relay-style logic | Algorithms, loops, data handling |
| Typical readers | Controls engineers | Process and controls engineers | Electricians, maintenance staff | Software-oriented engineers |

---

### Where CFC Is Used

The examples below are illustrative. Names and capabilities depend on the product and version, so verify them in the manufacturer's documentation.

| Platform family | CFC context |
| --- | --- |
| CODESYS-based runtimes (including TwinCAT 3 and other CODESYS-derived tools) | CFC is a selectable implementation language for programs, function blocks, and functions. Elements include boxes, input and output elements, jumps, labels, returns, connection markers, composer and selector elements, and macros |
| Siemens SIMATIC PCS 7 and the S7-CFC option | CFC charts hold block instances from a block library, with a run-sequence editor, runtime groups assigned to cyclic tasks, and hierarchical charts |
| Other process-oriented engineering tools | Function-chart style editors exist under different names, with similar free-placement and order-number concepts |

---

### Elements of a CFC Chart

| Element | Purpose | Notes |
| --- | --- | --- |
| Box (function, function block, operator) | Performs a computation or holds state | Function block boxes need an instance declaration |
| Input element | Reads a variable or constant into the chart | A constant is a literal value wired to a pin |
| Output element | Writes a chart value to a variable | Some tools allow set/reset-style output behavior |
| Wire (connection) | Carries a value from one output pin to one or more input pins | One source can fan out to many sinks, and an input pin accepts one source |
| Connection marker | Named source/sink pair that replaces a long wire | Keeps sheets readable and avoids wire clutter |
| Jump, label, return | Skip part of the chart or exit early | Skipped boxes do not execute, which affects timers, edge detectors, and latches |
| Composer / selector | Assemble or extract members of structures and arrays | Useful for passing parameter structures between boxes |
| Macro / sub-chart | Group a set of boxes under one symbol | Supports hierarchy and reuse |
| Comment | Free text on the sheet | Used for documentation and review |
| Execution order number | Position in the run sequence | Shown on each element in most editors |

**Pins and modifiers**

- **Negation** inverts a Boolean pin.
- **Unconnected input pins** take the block's declared default or the type's default value, so confirm what that is before leaving a pin open.
- **EN/ENO** (where supported) lets a box execute conditionally, which is another source of skipped-execution behavior.
- **Type compatibility** is enforced when a wire is drawn. A REAL output cannot be wired to an INT input without a conversion box.

#### Instances and Declarations

Every function block box represents an **instance** with its own memory. In CODESYS-style tools the instance is declared in the program's declaration area, and many editors offer an automatic declaration dialog when a new box is placed. One instance must serve exactly one use, so each loop or device needs its own instance.

#### Macros and Hierarchy

A macro or sub-chart groups elements behind one symbol. It reduces visual density and promotes reuse, but it also hides execution order inside the group, so confirm how the tool orders the contents relative to the parent chart. User-defined function blocks implemented in CFC are the more robust reuse mechanism, because they have a defined interface and can be versioned.

---

### Execution Model

#### Execution Order Numbers

Each element has an integer order number. During each task cycle the elements execute in ascending order. Most tools assign a number when an element is created, and then provide commands to:

- reorder by **data flow**, so that a source precedes its sinks;
- reorder by **position** on the sheet (for example left-to-right and top-to-bottom);
- manually move an element forward or backward, or set its number.

Command names and default numbering rules differ by product, so confirm them in the tool.

#### Ordering as a Graph Problem

Model the chart as a directed graph $G=(V,E)$. Each box or element is a vertex, and an edge $(u,v)$ exists if an output of $u$ feeds an input of $v$. An execution order is a numbering $\pi:V\to\{1,\dots,N\}$.

A **forward edge** satisfies $\pi(u)<\pi(v)$, so $v$ reads the value $u$ computed in the current cycle. A **backward edge** satisfies $\pi(u)>\pi(v)$, so $v$ reads the value $u$ produced in the previous cycle.

If $G$ is acyclic, a numbering with no backward edges exists (a topological order). If $G$ contains a cycle, at least one backward edge is unavoidable.

When a signal path from a sensor to an actuator crosses $b$ backward edges, the path adds $b$ extra scans of delay:

$$\Delta t_{extra}=b\cdot T_s$$

where $T_s$ is the task period.

**Key Points**

- Many valid orders usually exist for the same chart, because independent branches can be interleaved. The result is identical for any order that has no unintended backward edges.
- An automatic ordering command handles acyclic charts correctly. For charts with feedback, it chooses where to break each cycle, and that choice may not be the one the process needs.
- Output elements that write physical outputs should normally come last in the order, so that every output is written from fully evaluated values.

#### Equivalence to Sequential Code

A CFC program is compiled into the equivalent of an ordered list of statements. The chart below is therefore equivalent to the following Structured Text, executed once per cycle.

```iecst
PROGRAM PRG_Example
VAR
    rIn1, rIn2 : REAL;
    rOut       : REAL;
    fbA        : FB_Gain;     // illustrative block types
    fbB        : FB_Sum;
END_VAR

// Order 1
fbA(IN := rIn1, K := 2.0);
// Order 2
fbB(IN1 := fbA.OUT, IN2 := rIn2);
// Order 3
rOut := fbB.OUT;
END_PROGRAM
```

Reading this equivalent form is a reliable way to check what a chart will do, because the order numbers become the line order.

#### Cyclic Execution

```mermaid
flowchart LR
    S["Task period starts"] --> R["Read input image"]
    R --> B1["Element order 1"]
    B1 --> B2["Element order 2"]
    B2 --> BN["Element order N"]
    BN --> W["Write output image"]
    W --> I["Idle until next period"]
    I --> S
```

Total execution time must fit inside the task period:

$$\sum_{i=1}^{N} t_i + t_{other}\le T_{task}$$

where $t_i$ is the execution time of element $i$ and $t_{other}$ covers system overhead and other programs in the same task. An overrun produces jitter or a task watchdog fault, and distorts time-based blocks.

#### Backward Wires and One-Cycle Delay

When a backward wire is deliberate, the delay is the intended behavior. A common case is an anti-windup tracking signal that the PID block reads from a limiter placed after it. The SVG below shows such a chart, with execution order numbers in circles.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 365" width="900" height="365" font-family="sans-serif" font-size="12">
<title>CFC Level Control Chart with Execution Order (svg_diagram)</title>
<text x="450" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">CFC Level Control Chart with Execution Order (svg_diagram)</text>

<text x="85" y="122" text-anchor="end" fill="currentColor">AI_RAW</text>

<line x1="90" y1="118" x2="110" y2="118" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />

<rect x="110" y="80" width="100" height="70" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="160" y="110" text-anchor="middle" font-weight="bold" fill="currentColor">SCALE</text>
<text x="160" y="130" text-anchor="middle" font-size="11" fill="currentColor">ENG = f(RAW)</text>
<circle cx="110" cy="80" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="110" y="84" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<line x1="210" y1="118" x2="260" y2="118" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />
<rect x="260" y="80" width="100" height="70" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="310" y="110" text-anchor="middle" font-weight="bold" fill="currentColor">FILTER</text>
<text x="310" y="130" text-anchor="middle" font-size="11" fill="currentColor">first-order lag</text>
<circle cx="260" cy="80" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="260" y="84" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<line x1="360" y1="118" x2="430" y2="118" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />
<circle cx="390" cy="118" r="3" fill="currentColor" />

<text x="388" y="100" text-anchor="end" fill="currentColor">SP</text>

<line x1="392" y1="96" x2="430" y2="96" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />

<rect x="430" y="60" width="130" height="150" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="495" y="80" text-anchor="middle" font-weight="bold" fill="currentColor">PID</text>
<text x="438" y="100" font-size="11" fill="currentColor">SP</text>
<text x="438" y="122" font-size="11" fill="currentColor">PV</text>
<text x="438" y="174" font-size="11" fill="currentColor">TRK</text>
<circle cx="430" cy="60" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="430" y="64" text-anchor="middle" font-size="11" fill="currentColor">3</text>
<line x1="560" y1="118" x2="620" y2="118" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />
<text x="590" y="110" text-anchor="middle" font-size="11" fill="currentColor">CV</text>
<rect x="620" y="80" width="100" height="70" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="670" y="110" text-anchor="middle" font-weight="bold" fill="currentColor">LIMIT</text>
<text x="670" y="128" text-anchor="middle" font-size="11" fill="currentColor">clamp 0-100</text>
<text x="714" y="144" text-anchor="end" font-size="11" fill="currentColor">SAT</text>
<circle cx="620" cy="80" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="620" y="84" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<line x1="720" y1="118" x2="790" y2="118" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />
<text x="795" y="122" fill="currentColor">AO_CV</text>
<polyline points="720,140 745,140 745,225 410,225 410,170 430,170" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrowC)" />
<text x="650" y="243" text-anchor="middle" font-size="11" fill="currentColor">backward wire: previous-cycle SAT value</text>
<polyline points="390,118 390,290 430,290" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />
<rect x="430" y="260" width="130" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="495" y="285" text-anchor="middle" font-weight="bold" fill="currentColor">ALARM</text>
<text x="495" y="303" text-anchor="middle" font-size="11" fill="currentColor">high-high check</text>
<circle cx="430" cy="260" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="430" y="264" text-anchor="middle" font-size="11" fill="currentColor">5</text>
<line x1="560" y1="290" x2="620" y2="290" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowC)" />
<text x="625" y="294" fill="currentColor">HH_ALM</text>

<text x="20" y="342" font-size="11" fill="currentColor">Circled numbers are execution order. Solid wires carry current-cycle values. The dashed wire runs from a later element to an earlier one.</text>

<text x="20" y="358" font-size="11" fill="currentColor">A dot marks a branch point (fan-out). Block names are illustrative.</text>

</svg>

**Example: Chart as sequential code**

```iecst
PROGRAM PRG_LevelCfc
VAR
    iAiRaw  : INT;
    rSp     : REAL;
    rCvOut  : REAL;
    xHhAlm  : BOOL;
    fbScale : FB_Scale;       // illustrative library block types
    fbFilt  : FB_Lag;
    fbPid   : FB_Pid;
    fbLimit : FB_Limit;
    fbAlarm : FB_HighAlarm;
END_VAR

// Order 1
fbScale(RAW := iAiRaw);
// Order 2
fbFilt(IN := fbScale.ENG, TF_S := 2.0);
// Order 3: TRK reads fbLimit.SAT before fbLimit runs this cycle,
// so it still holds the previous-cycle value (the backward wire)
fbPid(PV := fbFilt.OUT, SP := rSp, TRK := fbLimit.SAT);
// Order 4
fbLimit(IN := fbPid.CV, LO := 0.0, HI := 100.0);
// Order 5
fbAlarm(PV := fbFilt.OUT, LIMIT := 90.0);

// Output elements, written last
rCvOut := fbLimit.OUT;
xHhAlm := fbAlarm.ALM;
END_PROGRAM
```

#### Worked Example: Effect of Order on Latency

Two boxes in series: box A passes its input unchanged ($A=u$), and box B doubles A's output ($B=2A$). The initial value of A is 0, and the input steps from 0 to 10 at scan 2.

**Output** (hand-calculated)

| Scan | $u$ | A output | B output, order A then B | B output, order B then A |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 0 |
| 2 | 10 | 10 | 20 | 0 |
| 3 | 10 | 10 | 20 | 20 |
| 4 | 10 | 10 | 20 | 20 |

With the wrong order, the wire from A to B is a backward edge ($b=1$), so B reacts one scan late. This is an extra delay of $1\cdot T_s$. In a cascade, if the slave controller executes before the master, the slave works with a stale setpoint.

#### Worked Example: Intentional Feedback as an Accumulator

A summing box adds its own previous output, delivered by a backward wire, to a scaled input. With $y_k=y_{k-1}+K\,u_k$, $K=0.1$, $u_k=10$, and $y_0=0$:

| Scan $k$ | $K\,u_k$ | $y_{k-1}$ (backward wire) | $y_k$ |
| --- | --- | --- | --- |
| 1 | 1 | 0 | 1 |
| 2 | 1 | 1 | 2 |
| 3 | 1 | 2 | 3 |
| 4 | 1 | 3 | 4 |

The result grows by 1 per scan, so the effective integration depends on $T_s$. If the task period changes, the real-time behavior changes with it. For clarity, many teams make such feedback explicit with a variable.

**Example: Explicit unit-delay pattern**

```iecst
// Order 1: read the stored previous value into the chart (input element)
// Order 2..n: calculation using rPrev
rNew  := rPrev + 0.1 * rIn;
// Order n+1: store for the next cycle (output element, last in order)
rPrev := rNew;
```

The variable `rPrev` makes the delay visible on the sheet and removes any dependence on how a tool resolves backward wires.

---

### Ordering Strategies

| Strategy | How it works | Benefit | Risk |
| --- | --- | --- | --- |
| Order by data flow | Tool sorts so that sources precede sinks | Correct for acyclic charts without manual effort | Cycle break points are chosen by the tool |
| Order by sheet position | Left-to-right, top-to-bottom | Predictable if the layout follows signal flow | Breaks when blocks are moved for tidiness |
| Manual numbering | Engineer sets each order number | Full control, required for deliberate feedback | Order drifts as the chart is edited |
| Run-sequence editor (some process tools) | Dedicated list of blocks in execution order, grouped by task | Easy audit of the whole sequence | Order lives apart from the drawing, so review both |

**Order review rules**

1. Input elements and field reads execute first.
2. Signal conditioning (scaling, filtering) precedes control blocks.
3. A master controller precedes its slave.
4. A limiter or selector that conditions a controller output follows the controller.
5. Interlock and permissive evaluation precedes command gating.
6. Output elements that write physical outputs execute last.
7. Every backward wire is deliberate, labeled in a comment, and listed in the design record.

---

### Conditional Execution

Jumps, returns, and EN/ENO inputs can prevent boxes from executing in a given cycle.

| Construct | Effect when skipped | Consequence for stateful blocks |
| --- | --- | --- |
| Jump over a section | Boxes in the section do not execute | Timers stop updating, edge detectors miss edges, filters and integrators freeze |
| Return | Remaining elements do not execute | Same as above for every later element |
| EN = FALSE (where supported) | The box does not execute and ENO is FALSE | Output retains its last value unless the block resets it |

Stateful blocks should normally execute every cycle. Where conditional execution is needed, give the block an enable input and handle the disabled state inside the block, so its internal state and outputs are deliberately managed. Behavior of outputs from skipped blocks varies by tool, so confirm it in the documentation.

---

### Task Assignment and Sample Time

A CFC program runs in a task. Choosing the task period fixes the sample time $T_s$ for every time-based block in the chart.

When a platform supports slower execution through a reduction ratio $r$ on a base period $T_{base}$ (for example, runtime groups in a process-oriented tool), the effective sample time is:

$$T_s=r\cdot T_{base}$$

**Example**

With $T_{base}=100\ \text{ms}$ and $r=10$, the group runs every 1 s. A PID block configured with a sample time parameter of 0.1 s in that group would compute integral and derivative terms with the wrong time base. The parameter, or the measured cycle time, must equal 1 s.

**Task assignment guidance**

- Group blocks of one loop in the same task, so a loop does not mix sample times across its signal path.
- Put fast loops (flow, pressure) in faster tasks and slow loops (temperature, level) in slower tasks.
- Phase offsets (where available) spread the load of slower groups across cycles.
- Measure the actual execution time at full load and keep margin below the task period.

---

### Design Methodology

```mermaid
flowchart TD
    A["Define loop or function from P and ID and control narrative"] --> B["Select library blocks and define interfaces"]
    B --> C["Place elements in signal-flow layout"]
    C --> D["Draw wires and set pin parameters"]
    D --> E["Declare instances and variables"]
    E --> F["Assign execution order"]
    F --> G{"Order review: sources before sinks, backward wires deliberate?"}
    G -->|"No"| F
    G -->|"Yes"| H["Compile to sequential code"]
    H --> I["Download and run in cyclic task"]
    I --> J["Online test and tuning"]
    J -->|"Change needed"| C
```

#### Layout Conventions

1. Draw signal flow **left to right**: inputs on the left, outputs on the right.
2. Keep one loop or one function on one sheet, or one clearly bounded region of a sheet.
3. Use **connection markers** for long wires and for signals shared across regions, instead of crossing the sheet.
4. Keep wire crossings to a minimum, and avoid wires that pass behind boxes.
5. Place comments next to every backward wire and every manually reordered element.
6. Use consistent names for instances, for example `fbLT101_Filt`, `fbLIC101_Pid`.

#### Common Chart Patterns

| Pattern | Structure | Notes |
| --- | --- | --- |
| Signal chain | Scale, filter, control, limit, output | Typical left-to-right regulatory path |
| Gating | Command AND interlock status before the output element | Keep the gate immediately before the output |
| Selector | Select a source with a selector or multiplexer box driven by a mode value | Define behavior for invalid mode values |
| Explicit memory | Output element stores a value, input element reads it next cycle | Makes a one-cycle delay visible |
| Cascade | Master block order before slave, with tracking wire back to the master | The tracking wire is a deliberate backward edge |
| Monitor branch | Branch from a conditioned signal to alarm blocks | Alarm blocks run after the signal they monitor |

#### Single-Writer Rule

Write each output variable from exactly one output element. Multiple writers produce results that depend on execution order, and the tool may or may not warn about it.

---

### Online Operation and Debugging

Typical online capabilities in CFC editors include the following. Feature availability depends on the tool and runtime.

| Capability | Use |
| --- | --- |
| Live values on pins and wires | Verify signal values at each point of the chain |
| Breakpoints at box level (where supported) | Stop execution at a specific box and inspect values |
| Single-cycle stepping (where supported) | Observe scan-by-scan behavior, including backward wires |
| Write and force values | Test blocks with simulated inputs |
| Trace or oscilloscope tools | Record signals over time to check dynamics and tuning |
| Online change | Modify a running chart, with restrictions on instance and interface changes |

**Debugging tips**

- Confirm the order numbers before suspecting the block logic. A stale value from a backward wire looks like a lag or oscillation.
- Check the real task period against the sample time parameters of time-based blocks.
- Treat forces on interlock inputs as interlock bypasses, and remove them after testing.
- After an online change, verify that internal states of changed blocks (integrators, latches) are in the intended state.

---

### Documentation and Version Control

- Keep an **interlock list, block list, and loop sheet** that reference the chart and block instance names.
- Record the **execution order** of safety-relevant and loop-critical elements in the design record, in case order numbers change during editing.
- Export formats such as PLCopen XML can represent graphical languages, but support for CFC layout and order information varies by tool. Do not rely on an export to preserve the order numbers without testing it.
- Use the tool's compare feature for graphical diffs where available, and review changed order numbers explicitly.
- Version the library blocks that a chart uses, and record the library version with each release.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Order numbers not reviewed after moving or copying elements | Unintended backward edges, stale values, extra scan delay | Re-run the order command and review each number |
| Master controller after slave in a cascade | Slave works with an old setpoint | Order the master first |
| Backward wire used by accident | One-cycle lag causes oscillation or sluggish response | Review all backward wires and mark intentional ones |
| Output element written from several places | Order-dependent final value | Use a single writer per output |
| Timer or edge block inside a skipped section | Missed edges, frozen timers | Keep stateful blocks outside jumps, or handle disable inside the block |
| Task period differs from block sample time parameter | Wrong effective integral and derivative times | Match the parameter to the actual period |
| Task overrun | Jitter and watchdog faults | Measure execution time and add margin |
| Unconnected input assumed to be zero or FALSE | Unexpected default behavior | Wire or set every input explicitly |
| One instance shared between loops | State from one loop corrupts another | One instance per loop |
| Dense sheets with long crossing wires | Review errors | Use connection markers and sub-charts or user-defined blocks |
| Reliance on automatic order in charts with feedback | Tool chooses the cycle break point | Set the order manually and document it |

---

### Commissioning Checklist

1. Compare the displayed order numbers against the design order list.
2. Identify every backward wire and confirm that each is intended.
3. Measure the task execution time at full load and compare it to the period.
4. Verify that every time-based block uses a sample time equal to the real task period.
5. Test each branch of the chart with simulated inputs, using live value display or a trace.
6. Test start-up, restart, and online-change behavior of stateful blocks.
7. Confirm that every physical output has a single writer.
8. Remove all forces and temporary values before release.
9. Save the final order list, library versions, and test records with the release.

---

### Standards and Related Frameworks

- **IEC 61131-3** defines FBD, the function block model, and standard blocks. CFC is not defined there.
- **PLCopen XML (TC6)** provides an exchange format for IEC 61131-3 programs, including graphical languages. CFC support depends on the tool.
- **IEC 61804** defines function blocks for process control.
- **IEC 61499** defines an event-driven function block model, in which execution is triggered by events rather than by cyclic ordering.
- **ISA-5.1** and **ISA-5.2** provide symbols and binary logic diagram conventions often used as the source specification for CFC charts.

**Conclusion**

A Continuous Function Chart expresses continuous control as a freely laid out network of blocks and wires, while the order numbers decide what actually executes first. Reliable CFC design comes from a left-to-right signal layout, deliberate and documented backward wires, a deterministic task period that matches the sample times of time-based blocks, a single writer per output, and a reviewed execution order that places sources before sinks and outputs last. Because CFC is a vendor extension, element names, ordering commands, and default behavior differ between tools, so always confirm them in the platform documentation.

**Related Topics**

- Execution order management in CODESYS-based and process-oriented CFC editors
- Process control blocks (PID, ramp, limiter, filter) as CFC building blocks
- Interlocking logic and command gating in function block languages
- Creating reusable function blocks implemented in CFC
- Task configuration, cycle time monitoring, and watchdogs
- Cascade, ratio, and override control structures in chart form
- PLCopen XML export and import of graphical programs
- Online change, tracing, and debugging in CFC editors
- Event-driven function blocks (IEC 61499) compared with cyclic CFC
- Chart documentation standards and review procedures
## Function Block Diagram (FBD) Language

### Overview

Function Block Diagram is a graphical IEC 61131-3 programming language that represents control logic as a network of interconnected functional blocks, with signal flow depicted through connecting lines between block inputs and outputs. Unlike Ladder Diagram's relay-schematic metaphor, FBD's visual model resembles signal-flow or block-diagram representations common in electronics and control theory, making it particularly well suited to applications involving continuous process control, standardized reusable functions, and signal-processing-style logic.

### Key Points

- FBD represents logic as boxes (function blocks or functions) connected by lines representing signal flow from output to input, rather than the left-to-right rung continuity model of Ladder Diagram.
- Each block performs a specific operation — a logical operation, a math calculation, a timer, a PID controller — with clearly defined input and output connection points.
- FBD is particularly well suited to continuous/analog process control, standardized function block reuse, and signal-flow-oriented logic, while being somewhat less intuitive than Ladder Diagram for simple discrete interlocking logic.
- Function blocks in FBD can maintain internal state between scans (unlike simple functions), making them suitable for encapsulating complex, reusable control elements such as PID loops or motor control routines.

### Basic FBD Structure

In FBD, logic is represented as a network of blocks connected by signal lines:

```mermaid
flowchart LR
    A[Input Signal A] --> C[AND Block]
    B[Input Signal B] --> C
    C --> D[Output Signal]
```

Each block has one or more input connection points on its left side (by convention) and one or more output connection points on its right side, with signal lines drawn between an upstream block's output and a downstream block's input, representing the flow of a Boolean, numeric, or other data value between operations.

### Basic Logic Gates in FBD

Standard Boolean operations are represented as blocks with clearly labeled operation types:

```mermaid
flowchart LR
    subgraph AND_Gate["AND Block"]
        A1[Input 1] --> AG[AND]
        A2[Input 2] --> AG
        AG --> A3[Output]
    end
    subgraph OR_Gate["OR Block"]
        B1[Input 1] --> OG[OR]
        B2[Input 2] --> OG
        OG --> B3[Output]
    end
```

### FBD Logic Gate Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">FBD AND/OR Blocks (svg_diagram)</text>
<rect x="220" y="60" width="100" height="80" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="270" y="105" text-anchor="middle" font-size="14">AND</text>
<line x1="150" y1="80" x2="220" y2="80" stroke="#333" stroke-width="2" />
<text x="185" y="72" text-anchor="middle" font-size="10">Start_PB</text>
<line x1="150" y1="120" x2="220" y2="120" stroke="#333" stroke-width="2" />
<text x="185" y="112" text-anchor="middle" font-size="10">Fault_OK</text>
<line x1="320" y1="100" x2="420" y2="100" stroke="#333" stroke-width="2" />
<circle cx="435" cy="100" r="15" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="435" y="130" text-anchor="middle" font-size="10">Motor_Run</text>
</svg>

### Function Blocks vs. Functions in FBD

**Functions** — stateless blocks whose output depends solely on their current input values, with no memory of prior execution (analogous to a mathematical function). Examples include basic math operations (ADD, MUL) and simple logic gates (AND, OR).

**Function Blocks** — stateful blocks that retain internal memory between scans, allowing them to implement behavior that depends on history or elapsed time. Examples include timers (TON, TOF), counters (CTU, CTD), and PID control blocks.

```mermaid
flowchart TD
    A[FBD Building Blocks] --> B[Functions - Stateless]
    A --> C[Function Blocks - Stateful]
    B --> B1[ADD, MUL, AND, OR - output depends only on current inputs]
    C --> C1[TON, CTU, PID - retains internal memory between scans]
```

### Timer Function Block Example

A TON (Timer On Delay) function block in FBD typically exposes the following interface:

| Parameter | Type | Direction | Purpose |
| --- | --- | --- | --- |
| IN | BOOL | Input | Timer enable condition |
| PT | TIME | Input | Preset time duration |
| Q | BOOL | Output | Timer done output (TRUE once elapsed time reaches PT) |
| ET | TIME | Output | Elapsed time since IN became TRUE |

```mermaid
flowchart LR
    A[Conveyor_Run - IN] --> T[TON Block]
    B["PT = 5000ms"] --> T
    T --> C[Q - Alarm_Delay_Done]
    T --> D[ET - Elapsed_Time]
```

### FBD Timer Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 200">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">FBD Timer Function Block (svg_diagram)</text>
<rect x="280" y="50" width="140" height="100" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="350" y="75" text-anchor="middle" font-size="12">TON</text>
<text x="295" y="100" font-size="10">IN</text>
<text x="295" y="130" font-size="10">PT</text>
<text x="390" y="100" text-anchor="end" font-size="10">Q</text>
<text x="390" y="130" text-anchor="end" font-size="10">ET</text>
<line x1="200" y1="95" x2="280" y2="95" stroke="#333" stroke-width="2" />
<text x="240" y="88" text-anchor="middle" font-size="9">Conveyor_Run</text>
<line x1="200" y1="125" x2="280" y2="125" stroke="#333" stroke-width="2" />
<text x="240" y="118" text-anchor="middle" font-size="9">T#5s</text>
<line x1="420" y1="95" x2="500" y2="95" stroke="#333" stroke-width="2" />
<text x="460" y="88" text-anchor="middle" font-size="9">Alarm_Done</text>
<line x1="420" y1="125" x2="500" y2="125" stroke="#333" stroke-width="2" />
<text x="460" y="118" text-anchor="middle" font-size="9">Elapsed</text>
</svg>

### Chained/Cascaded Function Blocks

A key strength of FBD is the natural visual representation of chained operations, where one block's output feeds directly into a subsequent block's input, forming a clear signal-processing pipeline:

```mermaid
flowchart LR
    A[Raw_Analog_Input] --> B[Scale Function Block]
    B --> C[Low-Pass Filter Function Block]
    C --> D[PID Function Block]
    D --> E[Analog_Output_Setpoint]
```

This chained representation clearly illustrates a signal-processing sequence — raw analog scaling, filtering, and PID control calculation — in a visually intuitive left-to-right flow that mirrors how an engineer might conceptually diagram a control loop on paper.

### FBD Strengths and Limitations

| Well-Suited For | Less Well-Suited For |
| --- | --- |
| Continuous/analog process control (PID loops, filtering, scaling) | Simple discrete interlocking (often more naturally expressed in Ladder) |
| Standardized, reusable function block instantiation | Highly conditional branching logic with many discrete paths |
| Signal-flow-oriented logic mirroring control theory diagrams | Applications requiring extensive string or complex data structure manipulation |
| Clear visualization of cascaded/chained calculations | Sequential state-machine logic (often better suited to SFC) |

[Inference] FBD is often favored by engineers with a background in process control or electrical/electronics engineering, since its signal-flow representation closely resembles control system block diagrams taught in those disciplines, whereas Ladder Diagram tends to be favored by personnel with an electrical/relay maintenance background; however, this is a general tendency rather than a strict rule, and platform availability, project convention, and individual programmer preference all influence actual language selection in practice.

### Multiple Outputs and Complex Block Interconnection

FBD supports blocks with multiple outputs, and a single block's output can feed into multiple downstream blocks' inputs simultaneously (representing a signal being used in more than one subsequent calculation), allowing complex branching and merging signal networks that can become visually intricate for very large logic sections.

```mermaid
flowchart TD
    A[Analog_Input] --> B[Scale Block]
    B --> C[High Alarm Compare Block]
    B --> D[Low Alarm Compare Block]
    B --> E[PID Control Block]
    C --> F[High_Alarm_Output]
    D --> G[Low_Alarm_Output]
    E --> H[Control_Output]
```

### Instantiation of Function Blocks

Unlike stateless functions, each usage of a function block in a program typically requires an explicit **instance** — a named variable of that function block's type, which stores that particular instance's internal state (e.g., a timer's current elapsed time) separately from any other instance of the same function block type used elsewhere in the program.

[Inference] This instance-based structure means that using the same function block type (e.g., TON) multiple times in a program requires each usage to reference its own uniquely named instance, since sharing a single instance across multiple logical timer applications would cause their internal states to interfere with one another; the exact syntax and requirement for explicit instance naming varies somewhat by platform, so specific instantiation conventions should be confirmed against the platform's programming reference.

### FBD and Ladder Diagram Interoperability

Many programming environments allow FBD function blocks to be called from within Ladder Diagram rungs (and vice versa in some environments), enabling programmers to combine both languages within a single program — using Ladder Diagram for discrete interlocking logic and FBD-style function blocks for more complex calculations or standardized control elements, without needing to choose exclusively one language for the entire application.

### Conclusion

Function Block Diagram provides a signal-flow-oriented graphical programming approach well suited to continuous process control, standardized reusable function blocks, and applications where visualizing cascaded calculations as a clear left-to-right pipeline aids both initial development and later troubleshooting. While less immediately intuitive than Ladder Diagram for simple discrete interlocking logic, FBD's strength in representing PID loops, filtering, scaling, and other signal-processing-style operations makes it a valuable complementary language within the broader IEC 61131-3 framework, often used alongside Ladder Diagram or Structured Text within the same overall program.

**Related Topics**

- Overview of the IEC 61131-3 Standard
- Ladder Diagram (LD) Language
- PID Control Loop Fundamentals in PLC Programming
- Timers and Counters in PLC Programming
- Program Organization Units: Programs, Function Blocks, and Functions
- Analog Scaling and Engineering Unit Conversion in PLC Logic
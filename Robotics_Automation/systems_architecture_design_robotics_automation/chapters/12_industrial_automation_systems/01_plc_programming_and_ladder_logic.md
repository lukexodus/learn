## PLC Programming and Ladder Logic


### Overview and Position in Industrial Automation

Programmable Logic Controllers (PLCs) are ruggedized, deterministic industrial computers designed specifically for controlling machinery and processes in factory and industrial environments, executing control logic in a continuous, cyclic scan rather than the general-purpose, interrupt-driven scheduling models discussed under real-time software design. Where much of this curriculum has addressed robotic software architecture built on general-purpose operating systems, middleware, and modern software patterns, PLCs represent a distinct, older, and still dominant architectural tradition in industrial automation — one built around simplicity, determinism, and accessibility to electrical/controls engineers rather than software engineers, with a programming model (ladder logic) deliberately designed to resemble the relay-based electromechanical control systems PLCs originally replaced.

### The PLC Scan Cycle

A PLC's defining architectural characteristic is its **scan cycle**: rather than executing code in response to arbitrary events or interrupts, a PLC repeatedly executes a fixed sequence — read all inputs into an input image table, execute the entire user program against that snapshot of inputs, write all outputs from the resulting output image table, then repeat — continuously, at a cycle time typically ranging from single-digit milliseconds to tens of milliseconds depending on program complexity and PLC hardware.

```mermaid
graph TD
    A["Read Inputs into Input Image Table (svg_diagram)"] --> B["Execute User Program - full ladder logic pass (svg_diagram)"]
    B --> C["Write Outputs from Output Image Table (svg_diagram)"]
    C --> D["Housekeeping - communications, diagnostics (svg_diagram)"]
    D --> A
```

This scan-based execution model is architecturally significant in the same way the real-time scheduling concepts discussed under real-time software design are: it provides strong determinism (the program's execution order and timing behavior are simple to reason about, since the entire program logic executes against a single consistent input snapshot each scan, rather than inputs potentially changing mid-execution as they might in an interrupt-driven system) at the cost of responsiveness bounded by the scan cycle time — an input change is not acted upon until the next scan begins, meaning scan cycle time functions analogously to a hard upper bound on the PLC's control loop latency, directly relevant when a PLC-controlled subsystem interfaces with the tighter real-time deadlines of the motor drive electronics current control loops discussed earlier in this curriculum, where a PLC's scan-limited responsiveness is generally inadequate and dedicated motor controller hardware is used instead.

### Ladder Logic: Structure and Semantics

#### Origin and Visual Metaphor

Ladder logic's visual structure directly mirrors the electromechanical relay ladder diagrams it replaced: two vertical "rails" representing power supply and return, with horizontal "rungs" between them each representing one logical control statement, read left-to-right as a chain of conditions (contacts) that, if all satisfied, energize an output (coil) at the rung's right end — the same left-to-right, condition-then-action semantic that a relay ladder diagram's physical contacts and coils implemented electromechanically, now implemented in software but retaining the familiar visual and conceptual structure for engineers trained on the electromechanical predecessor systems.

```mermaid
graph LR
    Rail1["Power Rail (svg_diagram)"] --- C1["Contact: Start Button (svg_diagram)"]
    C1 --- C2["Contact: Stop Button - normally closed (svg_diagram)"]
    C2 --- C3["Contact: Motor Overload OK (svg_diagram)"]
    C3 --- Coil["Coil: Motor Run Output (svg_diagram)"]
    Coil --- Rail2["Return Rail (svg_diagram)"]
```

#### Contacts and Coils

A **contact** represents a condition being tested — a normally-open contact evaluates true when the referenced bit (an input, an internal memory bit, or another output's state) is true/on; a normally-closed contact evaluates true when that referenced bit is false/off, directly modeling the electromechanical behavior of physical normally-open and normally-closed relay contacts. A **coil** represents an output being set based on the combined result of all contacts preceding it on the rung — if the series/parallel combination of contacts on a rung evaluates true, the coil is energized (its associated bit set true) for that scan.

#### Series and Parallel Logic

Contacts placed in series on a rung implement logical AND (all must be true for the rung to energize its coil); contacts placed in parallel (branching and rejoining within a rung) implement logical OR (any one branch being true energizes the coil). This directly parallels standard boolean logic, expressed through the visual relay-diagram metaphor rather than explicit AND/OR operators, and combinations of series and parallel contact arrangements can express arbitrarily complex combinational logic within a single rung.

```mermaid
graph LR
    Rail1["Power Rail"] --- C1["Contact A"]
    C1 --- C2["Contact B"]
    C2 --- Coil1["Coil - AND: A and B (svg_diagram)"]
    Rail1b["Power Rail"] --- C3["Contact C"]
    Rail1b --- C4["Contact D"]
    C3 --- Coil2["Coil - OR: C or D (svg_diagram)"]
    C4 --- Coil2
```

#### Latching and Sequential Logic

Beyond simple combinational rungs, ladder logic commonly implements **latching** (seal-in) circuits — a rung where a coil's own output contact is wired in parallel with a momentary start condition, so that once energized, the coil remains energized (latched) through its own feedback contact even after the original start condition clears, until a separate stop condition breaks the circuit. This pattern is the ladder-logic mechanism for implementing state that persists across scan cycles, functionally analogous to a state variable in conventional programming, and forms the building block for more complex sequential control logic — a sequence of latched steps, each enabling the condition for the next, implements step-by-step sequential process control directly in ladder logic without requiring the more explicit state machine formalisms discussed under state machines and behavior trees, though that same underlying sequential-logic concept is what those formalisms make explicit and more manageable at larger scale.

### Timers and Counters

Ladder logic provides built-in timer and counter function blocks as standard elements beyond simple contacts and coils — an **on-delay timer** energizes its output only after its input condition has remained true continuously for a specified duration (used for debouncing, sequencing delays, or timeout detection), an **off-delay timer** keeps its output energized for a specified duration after its input condition goes false, and **counters** increment or decrement a value in response to discrete input transitions, commonly used for counting parts, cycles, or occurrences and triggering logic once a target count is reached. These function blocks are essential building blocks for real industrial control sequences — a typical machine sequence (part detected → clamp engages after a settling delay → operation begins → part count increments → cycle repeats) is naturally expressed as a combination of latched steps, timers, and counters within the ladder logic framework.

### Programming Languages Beyond Ladder Logic

#### The IEC 61131-3 Standard

Ladder logic is one of five programming languages standardized under IEC 61131-3, the internationally recognized standard governing PLC programming languages, alongside Function Block Diagram (FBD — a graphical language connecting reusable function blocks, conceptually closer to a dataflow diagram than ladder logic's relay metaphor), Structured Text (ST — a Pascal-like textual language well suited to complex mathematical or algorithmic logic that ladder logic expresses awkwardly), Instruction List (IL — a low-level, assembly-like textual language, now less commonly used in current practice), and Sequential Function Chart (SFC — a graphical language explicitly representing sequential process steps and transitions, directly analogous in intent to the finite state machine formalism discussed under state machines and behavior trees, but native to the PLC programming environment).

| Language | Style | Best Suited For |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical, relay-metaphor | Discrete on/off control logic, familiar to electrical/controls engineers |
| Function Block Diagram (FBD) | Graphical, dataflow | Process control, signal processing chains, reusable function composition |
| Structured Text (ST) | Textual, Pascal-like | Complex math, algorithms, string/data handling awkward in ladder |
| Instruction List (IL) | Textual, low-level | Legacy systems; largely superseded by ST in current practice |
| Sequential Function Chart (SFC) | Graphical, state-transition | Explicit sequential/step-based process control |

Modern PLC development environments commonly support mixing these languages within a single program — using ladder logic for straightforward discrete I/O control, Structured Text for a complex calculation embedded as a function block, and SFC for the overall sequential structure of a multi-step process — allowing engineers to select the language best suited to each portion of a control program's logic rather than forcing all logic into a single paradigm.

### PLC Architecture and I/O

#### Modular I/O Architecture

Industrial PLC systems commonly use a modular architecture — a base processor/CPU module paired with separate, swappable digital input, digital output, analog input, analog output, and specialty communication modules connected via a backplane bus — allowing a system's I/O capacity and mix to be configured and later expanded to match a specific application's requirements, architecturally analogous to the modular, plugin-based hardware abstraction discussed under software design patterns for robotics, here realized as physically swappable hardware modules rather than software plugins.

```mermaid
graph LR
    CPU["CPU / Processor Module (svg_diagram)"] --- Backplane["Backplane Bus (svg_diagram)"]
    Backplane --- DI["Digital Input Module (svg_diagram)"]
    Backplane --- DO["Digital Output Module (svg_diagram)"]
    Backplane --- AI["Analog Input Module (svg_diagram)"]
    Backplane --- AO["Analog Output Module (svg_diagram)"]
    Backplane --- Comm["Communication Module - e.g. fieldbus (svg_diagram)"]
```

#### Industrial Communication and Fieldbus Integration

PLCs interface with sensors, actuators, motor drives, and other PLCs or supervisory systems through industrial fieldbus protocols — such as those discussed at the middleware level under middleware and distributed computing, but here typically using industrial-specific protocols (Modbus, PROFIBUS/PROFINET, EtherCAT, DeviceNet) rather than general-purpose robotics middleware, reflecting industrial automation's distinct protocol ecosystem and its own established standards for deterministic, safety-relevant industrial communication, often overlapping with but organizationally distinct from the ROS2/DDS-centered middleware ecosystem discussed elsewhere in this curriculum. Where a robotic system incorporates both PLC-controlled subsystems (conveyor systems, safety interlocks, ancillary machinery) and a ROS2-based robot control stack, a gateway or bridge component analogous to the Adapter pattern discussed under software design patterns for robotics is commonly required to translate between the PLC's fieldbus protocol and the robot's middleware, a real and frequently encountered integration boundary in industrial robotics deployments that combine both traditions.

### PLCs in Robotic and Automated System Architectures

#### Division of Responsibility Between PLC and Robot Controller

In many industrial robotic cells, a PLC governs the overall cell-level sequencing and safety logic (conveyor timing, safety interlock and light-curtain monitoring per the safety architecture discussed under safety-rated monitored stop and speed limiting, part-presence sensing, coordinating multiple pieces of ancillary equipment), while the robot's own dedicated controller handles the robot's specific motion control and task execution, with the PLC and robot controller communicating over a fieldbus or discrete I/O handshake to coordinate their respective responsibilities — a division of labor that reflects each system's respective strength: the PLC's simplicity, determinism, and broad industrial I/O/protocol support for cell-level sequencing and safety logic, versus the robot controller's (or ROS2-based stack's) sophistication for complex motion planning and task execution.

#### Safety PLCs

A distinct category, **safety PLCs** (or safety-rated PLC modules within a standard PLC system), are specifically certified to the functional-safety standards discussed under safety-rated monitored stop and speed limiting (ISO 13849, IEC 62061), providing the redundant, diagnostically-monitored logic execution required to implement safety functions such as safety-rated monitored stop, emergency-stop monitoring, and light-curtain/interlock supervision to a certified Performance Level or SIL, architecturally distinct from a standard (non-safety-rated) PLC handling ordinary process logic, and commonly deployed alongside a standard PLC within the same cell — the safety PLC handling only safety-function logic with its certified redundancy and diagnostic coverage, while the standard PLC handles general sequencing and process control that does not carry the same certification burden.

**Key Points**

- The PLC scan cycle (read inputs, execute program against that snapshot, write outputs, repeat) provides strong determinism at the cost of responsiveness bounded by scan time, distinct from and generally coarser-grained than the real-time control loops discussed under real-time software design and motor drive electronics.
- Ladder logic's rungs, contacts, and coils directly mirror electromechanical relay ladder diagrams, with series/parallel contact arrangements implementing AND/OR logic and latching circuits implementing persistent state across scan cycles.
- Timers and counters are standard built-in function blocks essential for expressing real industrial sequences (delays, debouncing, cycle counting) within the ladder logic framework.
- IEC 61131-3 standardizes five PLC programming languages (Ladder Diagram, FBD, Structured Text, Instruction List, SFC), each suited to different logic types, and modern development environments commonly mix languages within a single program.
- PLC I/O architecture is typically modular (swappable digital/analog/communication modules on a backplane), and PLCs communicate via industrial fieldbus protocols distinct from, but sometimes bridged to, the robotics middleware ecosystem discussed elsewhere in this curriculum.
- In industrial robotic cells, PLCs commonly handle cell-level sequencing and safety logic while the robot's own controller handles motion/task execution, coordinated via fieldbus or discrete I/O handshake.
- Safety PLCs are a distinct, functional-safety-certified category providing the redundant, diagnostically-monitored execution required for certified safety functions, commonly deployed alongside a standard PLC handling non-safety process logic.

**Related Topics**

- IEC 61131-3 Structured Text and Function Block Diagram programming in depth
- Industrial fieldbus protocol comparison: Modbus, PROFINET, EtherCAT, DeviceNet
- Safety PLC certification and SIL/PL-rated safety function implementation
- PLC-to-ROS2 bridge architecture for hybrid industrial/robotic cells
- SCADA and HMI integration with PLC-controlled systems
- Sequential Function Chart design for multi-step industrial process control
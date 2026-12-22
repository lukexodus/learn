## IEC 61131 Part 3 Languages Overview


### Introduction

**IEC 61131-3** is Part 3 of the IEC 61131 standard family for programmable logic controllers (PLCs). It defines the **programming languages, software model, and execution model** for industrial controllers. It does not define hardware (Part 2), communication (Part 5), or safety programming guidance (Part 6), although the standard family collectively covers these concerns. The goal of Part 3 is to give automation engineers a vendor-neutral way to write control programs, so that skills, libraries, and (to a limited degree) code can transfer between platforms.

The standard is relevant to robotics and automation because most robot cells are surrounded by PLC logic: conveyors, safety interlocks, fixtures, grippers, and cell sequencing. Many controllers (CODESYS-based platforms, Siemens TIA Portal, Beckhoff TwinCAT, Rockwell Studio 5000, B&R Automation Studio) implement IEC 61131-3 or a close dialect of it, and several offer robotics and motion function blocks on top of it (for example PLCopen Motion Control).

**Key Points**

- The standard defines **five languages**: two textual and three graphical (or graphical-structured).
- All languages share a **common software model** (Configuration, Resource, Task, Program, Function Block, Function) and a common **data type system**.
- Execution is typically **cyclic**: read inputs, execute logic, write outputs, repeat, with deterministic timing managed by tasks.
- Vendor implementations differ in conformance level, supported editions, and proprietary extensions. [Unverified] The exact feature set (for example object-oriented extensions or specific language availability) must be checked against each vendor's documentation.

---

### The Five Languages

| Language | Abbreviation | Type | Typical use |
| --- | --- | --- | --- |
| Ladder Diagram | LD | Graphical | Discrete logic, interlocks, relay-style circuits |
| Function Block Diagram | FBD | Graphical | Signal flow, continuous control, reusable blocks |
| Structured Text | ST | Textual | Algorithms, math, data handling, complex logic |
| Sequential Function Chart | SFC | Graphical/structured | Step-based sequences and state-driven processes |
| Instruction List | IL | Textual | Low-level, assembly-like logic (deprecated) |

Instruction List was deprecated in the third edition of the standard (2013), although legacy projects and some vendors still support it. Editions and deprecation status should be confirmed for a specific platform.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">IEC 61131-3 Language Landscape (svg_diagram)</text>
<rect x="30" y="40" width="270" height="100" fill="#e6f4ea" stroke="#2e7d32" />
<text x="165" y="62" text-anchor="middle" font-weight="bold">Textual Languages</text>
<text x="165" y="88" text-anchor="middle">Structured Text (ST)</text>
<text x="165" y="110" text-anchor="middle">Instruction List (IL, deprecated)</text>
<rect x="340" y="40" width="270" height="100" fill="#e8f0fe" stroke="#3c5a99" />
<text x="475" y="62" text-anchor="middle" font-weight="bold">Graphical Languages</text>
<text x="475" y="88" text-anchor="middle">Ladder Diagram (LD)</text>
<text x="475" y="110" text-anchor="middle">Function Block Diagram (FBD)</text>
<rect x="185" y="160" width="270" height="50" fill="#fff4e5" stroke="#b26a00" />
<text x="320" y="182" text-anchor="middle" font-weight="bold">Sequential Function Chart (SFC)</text>
<text x="320" y="200" text-anchor="middle">Organizes steps; actions use any language</text>
<rect x="30" y="232" width="580" height="48" fill="#f1f1f1" stroke="#555555" />
<text x="320" y="254" text-anchor="middle" font-weight="bold">Shared: Data Types, POUs, Variables, Tasks, Configuration</text>
<text x="320" y="271" text-anchor="middle">Common software model underlying all five languages</text>
</svg>

---

### Common Software Model

#### Program Organization Units (POUs)

A **POU** is the basic building block of a program. Three kinds exist:

| POU type | Has persistent state? | Description |
| --- | --- | --- |
| **Function (FUN)** | No | Returns a value from its inputs; no internal memory (for example `SIN`, `ABS`, user-defined math) |
| **Function Block (FB)** | Yes (instance data) | Has inputs, outputs, and retained internal variables; instantiated (for example timers, counters, PID blocks, motion axes) |
| **Program (PROG)** | Yes | Top-level unit assigned to a task; may have I/O bindings and global access |

A function block is instantiated like a variable, and each instance keeps its own state:

```text
FUNCTION_BLOCK DebouncedInput
VAR_INPUT
    raw : BOOL;
END_VAR
VAR_OUTPUT
    stable : BOOL;
END_VAR
VAR
    t_on : TON;
END_VAR

t_on(IN := raw, PT := T#50ms);
stable := t_on.Q;
END_FUNCTION_BLOCK
```

#### Configuration, Resource, and Task Hierarchy

```mermaid
flowchart TD
    CFG[Configuration<br/>whole controller system] --> RES1[Resource 1<br/>CPU or processing unit]
    CFG --> RES2[Resource 2<br/>optional additional CPU]
    RES1 --> T1[Task: Fast, 2 ms, priority 1]
    RES1 --> T2[Task: Normal, 20 ms, priority 5]
    RES1 --> T3[Task: Event, interrupt-triggered]
    T1 --> P1[Program: MotionControl]
    T2 --> P2[Program: CellSequence]
    T2 --> P3[Program: Diagnostics]
    T3 --> P4[Program: EmergencyHandler]
```

- **Configuration:** the top level; represents the entire controller system.
- **Resource:** a processing unit within the configuration that executes programs.
- **Task:** controls when a program or function block instance runs, either **periodically** (with a defined interval) or on an **event** (a rising edge of a Boolean variable). Tasks have priorities, and scheduling can be preemptive or non-preemptive depending on the platform.
- **Program:** associated with a task for execution.

#### Execution Model

PLCs typically follow a **scan cycle**:

```mermaid
flowchart LR
    A[Read inputs into image] --> B[Execute program logic]
    B --> C[Write outputs from image]
    C --> D[Housekeeping and communications]
    D --> A
```

The scan time $T_{\text{scan}}$ affects response latency. A rough worst-case input-to-output latency for a simple signal path is bounded by:

$$T_{\text{response}} \lesssim T_{\text{input filter}} + 2\,T_{\text{scan}} + T_{\text{output delay}}$$

The factor of two reflects an input change that arrives just after the input image was sampled and must wait for the next scan to be seen, followed by the scan that produces the output. [Inference] Actual latency depends on the platform, I/O update mechanism, and task configuration, and some systems update I/O inside the task or use fast I/O channels to reduce it.

---

### Common Elements

#### Data Types

| Category | Types |
| --- | --- |
| Boolean and bit strings | `BOOL`, `BYTE`, `WORD`, `DWORD`, `LWORD` |
| Integers | `SINT`, `INT`, `DINT`, `LINT`, and unsigned variants `USINT`, `UINT`, `UDINT`, `ULINT` |
| Real | `REAL` (32-bit), `LREAL` (64-bit) |
| Time and date | `TIME`, `DATE`, `TIME_OF_DAY` (`TOD`), `DATE_AND_TIME` (`DT`) |
| Strings | `STRING`, `WSTRING` |
| Derived | `ARRAY`, `STRUCT`, enumerations, subranges |

Time literals use a distinctive syntax such as `T#2s500ms`. Derived types are declared with `TYPE ... END_TYPE`:

```text
TYPE
    AxisState : (Disabled, Standstill, Moving, ErrorStop);
    Pose : STRUCT
        x, y, z : REAL;
        rx, ry, rz : REAL;
    END_STRUCT;
END_TYPE
```

#### Variable Declarations

| Section | Meaning |
| --- | --- |
| `VAR_INPUT` | Values passed into a POU |
| `VAR_OUTPUT` | Values returned from a POU |
| `VAR_IN_OUT` | Passed by reference; read and write |
| `VAR` | Local variables (persist across calls in FBs and programs) |
| `VAR_GLOBAL` | Visible across programs in a resource or configuration |
| `VAR_TEMP` | Re-initialized each call |
| `VAR_EXTERNAL` | Reference to a global variable |
| Qualifiers | `CONSTANT`, `RETAIN`, `PERSISTENT` (retention behavior is platform-specific) |

Direct hardware addresses use the `%` notation, for example `%IX0.0` (input bit), `%QX0.1` (output bit), `%MW10` (memory word). Modern practice prefers symbolic variables mapped to I/O in a configuration instead of hard-coded addresses.

#### Standard Function Blocks

The standard library provides:

- **Timers:** `TON` (on-delay), `TOF` (off-delay), `TP` (pulse).
- **Counters:** `CTU` (up), `CTD` (down), `CTUD` (up/down).
- **Edge detection:** `R_TRIG` (rising), `F_TRIG` (falling).
- **Bistables:** `SR` (set-dominant), `RS` (reset-dominant).

For `TON`, the output `Q` becomes TRUE after input `IN` has been TRUE continuously for the preset time `PT`, and `ET` reports the elapsed time. Timing behavior is subject to scan-cycle resolution on most platforms.

---

### Language 1: Ladder Diagram (LD)

Ladder Diagram derives from relay logic schematics. Two vertical **power rails** (left and right) bound **rungs**, and logic is drawn as **contacts** (inputs/conditions) and **coils** (outputs/actions). Conceptually, power flows from the left rail through closed contacts to the coil.

| Element | Symbol (text rendering) | Meaning |
| --- | --- | --- |
| Normally open contact | `--[ ]--` | Passes power when its variable is TRUE |
| Normally closed contact | `--[/]--` | Passes power when its variable is FALSE |
| Output coil | `--( )--` | Sets variable to the incoming power state |
| Set coil | `--(S)--` | Latches variable TRUE |
| Reset coil | `--(R)--` | Latches variable FALSE |

Series contacts implement AND, and parallel branches implement OR.

**Example** (motor start/stop seal-in circuit)

```text
         start        stop       estop      motor
|--+----[ ]----+----[/]--------[/]---------( )--|
|  |          |
|  |  motor   |
|  +----[ ]---+
```

Logic equivalent:

$$\text{motor} = (\text{start} \lor \text{motor}) \land \lnot\text{stop} \land \lnot\text{estop}$$

The parallel `motor` contact "seals in" the circuit, so the motor continues running after `start` is released until `stop` or `estop` opens the path.

**Strengths:** familiar to electricians, easy to read for discrete logic, easy to troubleshoot online (power-flow highlighting).

**Weaknesses:** awkward for math, loops, and data structures; large programs become hard to navigate.

---

### Language 2: Function Block Diagram (FBD)

FBD expresses programs as networks of blocks connected by signal wires. Each block (function or function block) has input pins on the left and output pins on the right, and data flows from left to right. Execution order is determined by data dependencies and, where ambiguous, by network or block ordering rules defined by the platform.

**Example** (gripper control with debounce and interlock)

```text
 part_sensor ----[ TON ]---- Q ----+
                 PT=T#100ms        |
                                   [AND]---- close_gripper
 cell_ready ------------------------+
|
 door_closed ---------------------[NOT-inverted input]
```

FBD is commonly used for signal processing, regulation, and wiring together reusable blocks such as PID controllers or filters.

**Strengths:** clear data-flow visualization, excellent for modular, reusable block libraries.

**Weaknesses:** wiring becomes cluttered in large networks, and complex branching logic is awkward.

---

### Language 3: Structured Text (ST)

Structured Text is a high-level textual language with syntax resembling Pascal. It supports assignments, conditionals, loops, and function calls, which makes it the most expressive of the five languages for algorithms and data manipulation.

#### Syntax Summary

| Construct | Syntax |
| --- | --- |
| Assignment | `x := expression;` |
| Conditional | `IF ... THEN ... ELSIF ... ELSE ... END_IF;` |
| Multi-way | `CASE sel OF 1: ...; 2,3: ...; ELSE ... END_CASE;` |
| Loops | `FOR i := 0 TO 9 BY 1 DO ... END_FOR;` `WHILE cond DO ... END_WHILE;` `REPEAT ... UNTIL cond END_REPEAT;` |
| Loop control | `EXIT;` `CONTINUE;` (availability of `CONTINUE` depends on edition/vendor) |
| FB call | `inst(IN := a, PT := b);` then read `inst.Q` |
| Comments | `(* block *)` and `// line` (line comments depend on vendor/edition) |

Operator precedence (highest to lowest) follows: parentheses, function evaluation, negation and complement, exponentiation `**`, multiplication/division/`MOD`, addition/subtraction, comparison, equality, `AND`/`&`, `XOR`, `OR`.

**Example** (a state-based pick-and-place cell sequencer)

```text
PROGRAM CellSequence
VAR
    state     : INT := 0;
    t_dwell   : TON;
    part_det  : BOOL;
    robot_busy: BOOL;
    start_cmd : BOOL;
    cycle_cnt : CTU;
END_VAR
VAR_OUTPUT
    feeder_on   : BOOL;
    robot_start : BOOL;
END_VAR

CASE state OF
    0: // Idle
        feeder_on := FALSE; robot_start := FALSE;
        IF start_cmd THEN state := 10; END_IF;

    10: // Feed part
        feeder_on := TRUE;
        IF part_det THEN
            feeder_on := FALSE;
            state := 20;
        END_IF;

    20: // Settle, then start robot
        t_dwell(IN := TRUE, PT := T#300ms);
        IF t_dwell.Q THEN
            t_dwell(IN := FALSE);
            robot_start := TRUE;
            state := 30;
        END_IF;

    30: // Wait for robot completion
        robot_start := FALSE;
        IF NOT robot_busy THEN
            cycle_cnt(CU := TRUE, PV := 1000);
            cycle_cnt(CU := FALSE);
            state := 0;
        END_IF;
ELSE
    state := 0;   // defensive default
END_CASE;
```

A few design notes on this example: a `CASE` with an explicit default branch guards against undefined state values, outputs are assigned in every reachable state to avoid stale outputs, and the timer is reset by calling it with `IN := FALSE` after use. Exact timer and counter edge semantics should be verified against the target platform.

**Example** (a function with math, a simple clamp and scale)

```text
FUNCTION ScaleAndClamp : REAL
VAR_INPUT
    raw      : INT;
    raw_min  : INT;
    raw_max  : INT;
    eng_min  : REAL;
    eng_max  : REAL;
END_VAR
VAR
    r : REAL;
END_VAR

r := INT_TO_REAL(raw - raw_min) / INT_TO_REAL(raw_max - raw_min);
r := LIMIT(0.0, r, 1.0);
ScaleAndClamp := eng_min + r * (eng_max - eng_min);
END_FUNCTION
```

This implements the linear mapping

$$y = y_{\min} + \operatorname{clamp}\!\left(\frac{x - x_{\min}}{x_{\max} - x_{\min}},\,0,\,1\right)(y_{\max} - y_{\min})$$

The code does not guard against `raw_max = raw_min`, which would cause a division by zero. Production code should validate the range before dividing.

**Strengths:** compact, supports complex logic and data structures, works with version control and code review, closest to general-purpose programming.

**Weaknesses:** less approachable for technicians used to graphical tools, and no live power-flow visualization.

---

### Language 4: Sequential Function Chart (SFC)

SFC is derived from the Grafcet (IEC 60848) formalism and structures a process into **steps** and **transitions**. A **step** represents a state of the process, and an **action** is attached to a step. A **transition** carries a Boolean condition, and when the preceding step is active and the condition is TRUE, control moves to the next step.

| Element | Role |
| --- | --- |
| Initial step | The step active at start (double-bordered) |
| Step | A state; may have associated actions |
| Transition | Boolean condition to move between steps |
| Action | Code block (written in LD, FBD, ST, or IL) executed per qualifier |
| Divergence/convergence (alternative) | Selection: one branch is chosen |
| Divergence/convergence (simultaneous) | Parallel: all branches run concurrently and then synchronize |
| Jump | Transfer to another step |

**Action qualifiers** control when an action runs relative to step activity, including `N` (non-stored, active while step is active), `S` (set/stored), `R` (reset), `L` (time-limited), `D` (time-delayed), `P` (pulse), and several combined forms.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Feeding : start_cmd
    Feeding --> Settle : part_detected
    Settle --> RobotRun : dwell_elapsed
    RobotRun --> Idle : robot_done
    RobotRun --> Fault : timeout_or_error
    Fault --> Idle : reset_cmd
```

SFC is well suited to batch processes, machine sequences, and robot cell cycles because it maps naturally to a finite state machine with explicit sequencing, and it makes the current state visible during online monitoring. Parallel branches express concurrent activities such as simultaneous clamp and conveyor movements.

**Strengths:** explicit process state, readable sequencing, structured approach to parallelism.

**Weaknesses:** can become cumbersome for highly reactive or exception-heavy logic, and the semantics of step activation and action qualifiers have subtle details that require care.

---

### Language 5: Instruction List (IL)

IL is an assembly-like textual language that uses an accumulator ("current result") and operators that act on it. It is compact and was historically efficient on constrained controllers, but it is hard to read at scale and has been deprecated in the third edition of the standard.

```text
LD   start      (* load start into accumulator *)
OR   motor      (* OR with motor *)
ANDN stop       (* AND with NOT stop *)
ANDN estop      (* AND with NOT estop *)
ST   motor      (* store accumulator to motor *)
```

This is the same seal-in logic shown earlier in LD. New projects should typically prefer ST for textual logic, though IL may still be encountered in legacy code bases that need maintenance.

---

### Language Comparison and Selection

| Criterion | LD | FBD | ST | SFC | IL |
| --- | --- | --- | --- | --- | --- |
| Discrete interlocks | Excellent | Good | Good | Fair | Fair |
| Math and algorithms | Poor | Fair | Excellent | Poor (use actions) | Poor |
| Sequencing and state | Fair | Fair | Good | Excellent | Poor |
| Reusable blocks | Fair | Excellent | Excellent | Fair | Fair |
| Readability for technicians | Excellent | Good | Fair | Good | Poor |
| Version control friendliness | Platform-dependent | Platform-dependent | Excellent | Platform-dependent | Good |
| Complex data structures | Poor | Fair | Excellent | Poor | Poor |

**Practical guidance**

- Use **SFC or ST `CASE` state machines** for top-level cell sequencing.
- Use **LD** for safety-adjacent discrete interlocks that maintenance staff must troubleshoot, within the applicable safety certification constraints.
- Use **FBD** for signal-flow regulation and block composition.
- Use **ST** for calculations, kinematics helpers, data parsing, communication handling, and library development.
- Mixing languages within one project is normal. A function block may be written in ST and called from an LD rung, and SFC actions can be written in any language.

---

### Object-Oriented Extensions (Third Edition)

The third edition (2013) added object-oriented features:

- **Methods** on function blocks.
- **Interfaces** (`INTERFACE ... END_INTERFACE`) and `IMPLEMENTS`.
- **Inheritance** (`EXTENDS`) with `SUPER^` access to parent members.
- **Properties** (getters/setters) in many implementations.
- **Namespaces**, **references**, and additional data types (`LTIME`, `LDT`, `LTOD`, `LDATE`).

**Example**

```text
INTERFACE IGripper
    METHOD Open : BOOL END_METHOD
    METHOD Close : BOOL END_METHOD
END_INTERFACE

FUNCTION_BLOCK PneumaticGripper IMPLEMENTS IGripper
VAR_OUTPUT
    valve_open, valve_close : BOOL;
END_VAR

METHOD Open : BOOL
    valve_open := TRUE; valve_close := FALSE;
    Open := TRUE;
END_METHOD

METHOD Close : BOOL
    valve_open := FALSE; valve_close := TRUE;
    Close := TRUE;
END_METHOD
END_FUNCTION_BLOCK
```

This lets cell code depend on `IGripper` rather than a specific gripper, so pneumatic and electric grippers can be swapped. Support for these features varies between vendors, and some platforms implement a subset or slightly different syntax.

---

### Interoperability and Related Standards

| Standard or technology | Relationship to IEC 61131-3 |
| --- | --- |
| **PLCopen XML (TC6)** | XML exchange format for IEC 61131-3 projects, enabling partial portability between tools |
| **PLCopen Motion Control** | Standardized function blocks (for example `MC_MoveAbsolute`, `MC_Power`) for single-axis and coordinated motion |
| **PLCopen Robotics extensions** | Function block sets for robot and multi-axis kinematics (check current specification parts) |
| **IEC 61499** | Event-driven function block model for distributed automation, an architectural complement |
| **OPC UA** | Information modeling and communication; OPC UA companion specifications exist for IEC 61131-3 data and for robotics |
| **IEC 61508 / ISO 13849** | Functional safety frameworks that constrain how PLC safety logic is developed and certified |
| **IEC 60848 (Grafcet)** | Origin of SFC concepts |

**Motion example** (PLCopen-style call in ST)

```text
axis_power(Axis := Axis1, Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);

move_abs(Axis := Axis1,
         Execute := start_move,
         Position := 250.0,
         Velocity := 100.0,
         Acceleration := 500.0,
         Deceleration := 500.0,
         Jerk := 5000.0);

IF move_abs.Done THEN
    move_complete := TRUE;
END_IF;
```

Parameter names and units follow the PLCopen specification, but the exact signature and supported inputs depend on the vendor library version.

---

### Integration with Robotics Systems

In a typical robot cell, responsibilities are divided as follows:

```mermaid
flowchart LR
    PLC[PLC<br/>IEC 61131-3<br/>cell sequencing and interlocks] <-->|Fieldbus or Ethernet<br/>PROFINET, EtherCAT, EtherNet/IP| ROB[Robot Controller<br/>vendor language]
    PLC <--> IO[Field I/O<br/>sensors, valves, drives]
    PLC <-->|OPC UA or MQTT| SUP[Supervisory System<br/>SCADA, MES, ROS 2 bridge]
    SAFE[Safety Controller<br/>safety-rated logic] --> PLC
    SAFE --> ROB
```

Common integration patterns:

- **PLC as cell master:** the PLC issues start, program-select, and reset commands to the robot controller, and receives status such as busy, done, and fault bits.
- **Handshake protocols:** a request/acknowledge pattern prevents lost or duplicated commands across asynchronous scan cycles.
- **Safety separation:** safety functions (emergency stop, light curtains, safe speed) usually run in a separate certified safety controller or safety task rather than in standard logic.
- **ROS 2 bridging:** gateways or OPC UA connect IEC 61131-3 controllers to ROS 2 nodes for higher-level planning and perception.

**Example** (a request/acknowledge handshake in ST)

```text
// PLC side: send a job request to the robot
CASE hs_state OF
    0: IF job_request AND robot_ready THEN
           robot_job_id := selected_job;
           robot_start  := TRUE;
           hs_state := 1;
       END_IF;
    1: IF robot_ack THEN              // robot confirms it latched the job
           robot_start := FALSE;
           hs_state := 2;
       END_IF;
    2: IF robot_done THEN
           job_complete := TRUE;
           hs_state := 3;
       END_IF;
    3: IF NOT robot_done THEN         // wait for robot to drop done
           job_complete := FALSE;
           hs_state := 0;
       END_IF;
END_CASE;
```

A production version would add timeouts and fault states for each wait condition.

---

### Best Practices

| Practice | Rationale |
| --- | --- |
| Use symbolic names and structured types, not raw addresses | Readability and easier hardware changes |
| Encapsulate behavior in function blocks | Reuse and testability |
| Keep one writer per output variable | Avoids conflicting assignments that the last-executed code silently overrides |
| Always provide default and fault branches in state machines | Predictable behavior for unexpected states |
| Add timeouts to every wait-for-event step | Prevents silent stalls |
| Avoid unbounded loops in cyclic tasks | A long or non-terminating loop can trigger a watchdog fault |
| Initialize and, where necessary, mark `RETAIN` variables deliberately | Controls behavior after power cycles and restarts |
| Apply a naming and coding convention | Consistency across teams and vendors |
| Test with simulation and, where possible, unit testing frameworks | Earlier defect detection |
| Version-control exported source (PLCopen XML or native text formats) | Traceability and review |

**Common pitfalls**

- **Race and ordering issues:** logic whose result depends on evaluation order between rungs or networks.
- **Edge detection mistakes:** missing `R_TRIG`/`F_TRIG` on one-shot events leads to repeated triggering each scan.
- **Timer misuse:** calling a timer conditionally prevents it from updating or resetting correctly.
- **Floating-point comparison:** use tolerance-based comparison rather than `=` for `REAL` values.
- **Integer overflow and implicit conversions:** explicit conversion functions are preferred, and overflow behavior is platform-dependent.
- **Treating standard logic as safety logic:** only certified safety-rated hardware and software may implement safety functions.

---

**Conclusion**

IEC 61131-3 provides a unified software model and five complementary languages (LD, FBD, ST, SFC, and the deprecated IL) for programming industrial controllers. Its shared type system, POU structure, and task-based execution model make controller code structured and relatively portable, while each language targets a different style of thinking: relay logic, signal flow, algorithmic code, and sequential processes. In robotics and automation, it typically forms the cell-control layer that coordinates robots, tooling, conveyors, and safety systems. Effective use means choosing the language that fits each problem, structuring code with function blocks and state machines, respecting scan-cycle timing, and keeping safety functions in certified channels.

**Related Topics**

- PLCopen Motion Control and PLCopen robotics function block libraries
- IEC 61499 event-driven function blocks for distributed control
- Scan cycle timing, task scheduling, and watchdog configuration
- Finite state machine and Grafcet design for machine sequencing
- PLCopen XML and tool interoperability across vendors
- Functional safety programming (IEC 61508, ISO 13849, safety PLCs)
- OPC UA information models and ROS 2 to PLC integration
- Unit testing and simulation of PLC code
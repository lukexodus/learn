## Software Model of Configuration, Resource, Task, and Program


### Overview

The **IEC 61131-3 software model** is the part of the PLC programming standard that describes how a complete control application is organized, deployed, and scheduled. It answers four questions:

- **What is the whole application?** A **Configuration**.
- **Where does it run?** On one or more **Resources** (processing facilities, typically a CPU or CPU core).
- **When does it run?** Under **Tasks**, which control periodic or event-triggered execution and priority.
- **What does it run?** **Program** instances built from **Program Organization Units (POUs)**: programs, function blocks, and functions.

The model separates **what the logic does** (POUs) from **where and when it executes** (configuration, resource, task). A program can be written once and deployed on different resources at different rates without editing its logic.

**Disclaimer:** The standard deliberately leaves several aspects to the implementer: the number of priority levels, preemptive or non-preemptive scheduling, the order of programs inside one task, I/O update timing, and the memory model. Vendor tools also present the model through different user interfaces and may implement only parts of the textual syntax. Behavioral details below may vary with the controller, runtime, edition of the standard, and firmware. Confirm them in the target platform's documentation.

### Model Hierarchy

```mermaid
flowchart TD
    CFG["CONFIGURATION: complete control system software"]
    CGV["Configuration-level global variables"]
    ACC["Access paths: VAR_ACCESS"]
    CFGV["Instance-specific initialization: VAR_CONFIG"]
    R1["RESOURCE 1: processing facility, e.g. CPU A"]
    R2["RESOURCE 2: processing facility, e.g. CPU B"]
    RGV["Resource-level global variables"]
    T1["TASK: periodic, INTERVAL and PRIORITY"]
    T2["TASK: event, SINGLE and PRIORITY"]
    P1["PROGRAM instance"]
    P2["PROGRAM instance"]
    P3["PROGRAM instance without task: background"]
    FB["FUNCTION BLOCK instances"]
    FN["FUNCTIONS"]

    CFG --> CGV
    CFG --> ACC
    CFG --> CFGV
    CFG --> R1
    CFG --> R2
    R1 --> RGV
    R1 --> T1
    R1 --> T2
    T1 --> P1
    T2 --> P2
    R1 --> P3
    P1 --> FB
    P1 --> FN
    FB --> FN
```

**Key Points**

- One configuration holds one or more resources. A resource holds tasks and program instances.
- A program instance is normally **associated with a task** (`WITH task_name`), and the task decides when it runs.
- A program instance with **no task association** runs as a background activity at the lowest priority.
- POUs are **types** (declarations). A program, function block, or function becomes active only when it is **instantiated or called** from a configuration, resource, or another POU.

### Terminology

| Term | Definition | Typical hardware or tool counterpart |
| --- | --- | --- |
| **Configuration** | The language element corresponding to a programmable controller system: the top-level container for resources, global variables, and access paths | A PLC project or application deployed to a controller system |
| **Resource** | A processing facility able to execute IEC programs, together with its interfaces to sensors, actuators, and the operator interface | A CPU, a processor core, a soft-PLC runtime, or a slot in a multi-processor system |
| **Task** | A scheduling element that triggers execution of associated program or function block instances, either periodically or on a rising edge of a Boolean | A cyclic interrupt, a periodic OS thread, an event task, a continuous task |
| **Program** | A POU that is the top-level executable unit, possessing local state and typically interacting with I/O and global variables | The main program, or equivalent top-level code unit |
| **Function Block (FB)** | A POU with persistent instance data that preserves state between calls | A motor, valve, or PID object instance |
| **Function** | A POU with no persistent state, returning a result from its inputs | Math, conversion, or string utility |
| **Global variable** | A variable declared with `VAR_GLOBAL` and visible, through `VAR_EXTERNAL` declarations, to POUs in its scope (resource or configuration) | A shared tag or global data block |
| **Access path** | A named path that exposes a variable to external communication partners with a defined direction | An HMI/SCADA-visible tag |
| **Located variable** | A variable bound to a physical or memory address with `AT %...` | An I/O tag or a memory word |

### Configuration

A **configuration** is the whole control software for one programmable controller system. It is the outermost element of the model.

A configuration may contain:

1. **One or more resources**.
2. **Global variables** visible to all resources in the configuration.
3. **Access paths** (`VAR_ACCESS`) that make selected variables available to communication partners.
4. **Instance-specific initializations and address assignments** (`VAR_CONFIG`).

**Example**

```pascal
CONFIGURATION PlantLine1
    VAR_GLOBAL
        Line_Enable : BOOL;
        Recipe_ID   : INT;
    END_VAR

    (* resources are declared here *)

    VAR_ACCESS
        HMI_Recipe : PlantLine1.Recipe_ID : INT READ_WRITE;
    END_VAR
END_CONFIGURATION
```

**Key Points**

- Exchanging data between **different configurations** (different controller systems) is the role of communication function blocks and protocols. It is not done through shared global variables.
- Data shared by resources inside one configuration through configuration-level globals may cross processors. [Inference: the mechanism, timing, and consistency guarantees for such data are implementation-specific. Verify them before relying on cross-resource global variables.]

### Resource

A **resource** provides the support needed to run programs. It corresponds to a signal processing function, with its interfaces to sensors, actuators, and the human-machine interface.

A resource declaration contains:

- Its own **global variables** (visible inside that resource).
- **Task** declarations.
- **Program instances** and their associations with tasks.
- Optionally, associations of **function block instances** with tasks (see the task section).

**Syntax**

```pascal
RESOURCE CPU_A ON PLC_Type_X
    VAR_GLOBAL
        Conveyor_Speed : REAL;
        Reject_Trig    : BOOL;
    END_VAR

    (* task declarations *)
    (* program instance declarations *)
END_RESOURCE
```

The identifier after `ON` names the processing facility type. Its meaning is implementer-defined.

**Key Points**

- A resource can be **loaded, started, and stopped** independently of other resources in the same configuration. [Inference: the available operations and their names depend on the engineering tool and runtime.]
- Different resources let one configuration use several CPUs, cores, or runtimes. Each has its own tasks and scheduling.
- Resource-level globals are private to that resource unless re-exposed through configuration-level mechanisms.

### Task

A **task** controls the execution of the program and function block instances associated with it. A task does not contain code. It carries three scheduling attributes.

| Attribute | Type | Meaning |
| --- | --- | --- |
| `INTERVAL` | TIME | Periodic execution. A task is released every interval. A value of `T#0s` (or omission of the input) means no periodic release |
| `SINGLE` | BOOL | Event-driven execution. The task is released on each **rising edge** of the Boolean variable or expression connected to it |
| `PRIORITY` | Integer | Scheduling priority. In the standard, priority 0 is the highest and larger numbers are lower. The number of levels is implementer-specific, and some platforms invert the convention |

**Syntax**

```pascal
TASK Fast_T  (INTERVAL := T#10ms,  PRIORITY := 1);
TASK Slow_T  (INTERVAL := T#100ms, PRIORITY := 5);
TASK Event_T (SINGLE := Reject_Trig, PRIORITY := 0);
TASK Mixed_T (SINGLE := Sync_Pulse, INTERVAL := T#50ms, PRIORITY := 3);
```

#### Release Rules

- **Periodic task:** released at each expiry of `INTERVAL`.
- **Event task:** released at each rising edge of the `SINGLE` input.
- **Both specified:** the task is released by either condition. [Inference: exact combined behavior is defined by the standard's timing description and runtime. Test it on the target.]
- **Program instance without a task:** executes at the lowest priority and restarts when it completes, often called a **background** or **free-running** activity.

#### Scheduling

A task is released, becomes ready, runs when the scheduler selects it, and completes.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Ready: interval elapsed or SINGLE rising edge
    Ready --> Running: scheduler selects highest-priority ready task
    Running --> Ready: preempted by higher-priority task
    Running --> Idle: all associated instances executed
    Running --> Overrun: next release arrives before completion
    Overrun --> Running: runtime policy decides handling
    Overrun --> Faulted: watchdog or deadline violation
    Faulted --> [*]
```

The states are a conceptual model. Real runtimes may name and handle them differently, especially overrun policy (skip the missed release, queue it, or fault).

**Key Points**

- **Preemptive vs non-preemptive:** the standard leaves open whether a running task can be interrupted by a higher-priority task. Both approaches exist. The choice affects data consistency (see below) and response time.
- **Time-slicing:** among tasks of equal priority, behavior is implementer-specific.
- **Order of program instances inside one task:** programs are executed in an order the implementer defines. [Inference: most tools use the declaration order, but this should not be assumed without checking the platform manual.]
- **Task period** should reflect the process dynamics, not a convenience default. Over-fast tasks waste CPU. Over-slow tasks reduce control quality.

#### Associating Program and Function Block Instances

```pascal
PROGRAM Ctrl WITH Slow_T : Conveyor_Prog;
```

An individual function block instance inside a program can be associated with a different task from its parent program in the program declaration of the configuration or resource. [Inference: this "FB instance WITH task" capability is part of the textual model but is not exposed by every tool.]

```pascal
PROGRAM Ctrl WITH Slow_T : Conveyor_Prog ( Fast_Counter WITH Fast_T );
```

Here the function block instance `Fast_Counter`, declared inside `Conveyor_Prog`, executes under `Fast_T` while the remainder of the program executes under `Slow_T`.

### Program

A **program** is the top-level POU that a task invokes. It describes the logic, owns local state, and connects to I/O and shared data.

A program declaration can contain:

- **Variables:** local (`VAR`), input (`VAR_INPUT`), output (`VAR_OUTPUT`), external references to globals (`VAR_EXTERNAL`), and temporary (`VAR_TEMP`).
- **Located variables** such as `Pump_Out AT %QX0.1 : BOOL`.
- **Function block instances** and calls to functions and other POUs.
- A **body** in one of the standard languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart).

#### Declaration vs Instance

A program declaration is a **type**. The configuration or resource creates **instances** from it:

```pascal
PROGRAM Pump_A WITH Slow_T : Pump_Prog ( Level_In := Tank1_Level );
PROGRAM Pump_B WITH Slow_T : Pump_Prog ( Level_In := Tank2_Level );
```

Both instances share the same logic but have separate local variables, separate function block instance data, and (potentially) different input connections.

#### Persistent State

Program local variables and function block instance data **persist between executions** of the program. A function's local variables do not persist. The retention across warm restart, cold restart, and download is controlled by `RETAIN` and `NON_RETAIN` qualifiers and by platform behavior. These can be applied to a program instance in its configuration declaration (for example `PROGRAM RETAIN ...`). [Inference: support for that exact qualifier placement varies by tool.]

### Variable Scope and Data Flow

| Declaration | Visible to | Used for |
| --- | --- | --- |
| `VAR` | The declaring POU only | Local state |
| `VAR_TEMP` | The declaring POU during one execution | Temporary values that do not persist |
| `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT` | The POU interface | Passing data into, out of, and by reference through a POU |
| `VAR_GLOBAL` (resource) | POUs within that resource that declare the variable with `VAR_EXTERNAL` | Data shared between programs on one resource |
| `VAR_GLOBAL` (configuration) | POUs in all resources of the configuration, through `VAR_EXTERNAL` | Data shared across resources |
| `VAR_EXTERNAL` | The declaring POU | Reference to a global variable of the same name and type |
| `VAR_ACCESS` | External communication partners | Controlled exposure of variables with `READ_ONLY` or `READ_WRITE` direction |
| `VAR_CONFIG` | The configuration | Assigning addresses or initial values to specific instance variables |

#### Directly Represented (Located) Variables

| Prefix | Area | Size prefix | Example | Meaning |
| --- | --- | --- | --- | --- |
| `%I` | Input | `X` bit, `B` byte, `W` word, `D` double word, `L` long word | `%IX0.0`, `%IW4` | Physical or process image input |
| `%Q` | Output | same | `%QX0.1`, `%QD8` | Physical or process image output |
| `%M` | Memory | same | `%MW100` | Internal memory location |

The mapping of these addresses to physical modules is implementer-defined.

#### Incomplete Addresses and VAR_CONFIG

A reusable program can declare a variable with an **incomplete address** and leave the final binding to the configuration.

```pascal
PROGRAM Pump_Prog
VAR_INPUT
    Level_In : REAL;
END_VAR
VAR
    Pump_Out AT %Q* : BOOL;     (* address left open: asterisk *)
END_VAR
(* body *)
END_PROGRAM

CONFIGURATION PlantLine1
    RESOURCE CPU_A ON PLC_Type_X
        TASK Slow_T (INTERVAL := T#100ms, PRIORITY := 5);
        PROGRAM Pump_A WITH Slow_T : Pump_Prog;
        PROGRAM Pump_B WITH Slow_T : Pump_Prog;
    END_RESOURCE

    VAR_CONFIG
        CPU_A.Pump_A.Pump_Out AT %QX0.1 : BOOL;
        CPU_A.Pump_B.Pump_Out AT %QX0.2 : BOOL;
    END_VAR
END_CONFIGURATION
```

**Output**

Both program instances reuse `Pump_Prog`. Instance `Pump_A` drives output bit `%QX0.1`, and instance `Pump_B` drives `%QX0.2`. The program declaration contains no hard-coded addresses.

#### Program Connections

Program inputs and outputs can be wired to variables when the instance is declared:

```pascal
PROGRAM Ctrl WITH Slow_T : Conveyor_Prog (
    Speed_Cmd := Conveyor_Speed,        (* input connected to a global *)
    Running   => Line_Running           (* output connected to a global *)
);
```

The `:=` operator connects an input, and `=>` connects an output.

### Complete Example

```pascal
CONFIGURATION PlantLine1
    VAR_GLOBAL
        Line_Enable : BOOL;
    END_VAR

    RESOURCE CPU_A ON PLC_Type_X
        VAR_GLOBAL
            Conveyor_Speed : REAL := 0.0;
            Line_Running   : BOOL;
            Reject_Trig    : BOOL;
        END_VAR

        TASK Fast_T  (INTERVAL := T#10ms,  PRIORITY := 1);
        TASK Slow_T  (INTERVAL := T#100ms, PRIORITY := 5);
        TASK Event_T (SINGLE := Reject_Trig, PRIORITY := 0);

        PROGRAM IO_Map  WITH Fast_T  : IO_Prog;
        PROGRAM Ctrl    WITH Slow_T  : Conveyor_Prog (
                                          Speed_Cmd := Conveyor_Speed,
                                          Running   => Line_Running );
        PROGRAM Reject  WITH Event_T : Reject_Prog;
        PROGRAM Diag    : Diag_Prog;     (* no task: background, lowest priority *)
    END_RESOURCE

    RESOURCE CPU_B ON PLC_Type_Y
        TASK Comm_T (INTERVAL := T#250ms, PRIORITY := 7);
        PROGRAM Gateway WITH Comm_T : Gateway_Prog;
    END_RESOURCE

    VAR_ACCESS
        HMI_Speed   : CPU_A.Conveyor_Speed : REAL READ_WRITE;
        HMI_Running : CPU_A.Line_Running   : BOOL READ_ONLY;
    END_VAR
END_CONFIGURATION
```

**Output (behavior summary)**

| Program instance | Resource | Triggered by | Priority | Notes |
| --- | --- | --- | --- | --- |
| `IO_Map` | CPU_A | Every 10 ms | 1 | Buffers physical I/O for the other programs |
| `Ctrl` | CPU_A | Every 100 ms | 5 | Reads `Conveyor_Speed`, writes `Line_Running` |
| `Reject` | CPU_A | Rising edge of `Reject_Trig` | 0 | Highest priority event response |
| `Diag` | CPU_A | None (background) | Lowest | Runs whenever the CPU is otherwise idle |
| `Gateway` | CPU_B | Every 250 ms | 7 | Runs on a separate resource |

### Execution Timeline

The diagram shows two periodic tasks and a background activity under **preemptive priority scheduling** (illustrative).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" role="img" aria-label="Preemptive scheduling of two periodic tasks and a background program on one resource">
<title>Preemptive Task Scheduling Timeline (svg_diagram)</title>
<rect width="860" height="340" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Preemptive Task Scheduling Timeline (svg_diagram)</text>

<text x="20" y="85" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">Task A</text>

<text x="20" y="100" font-family="Arial, sans-serif" font-size="10" fill="`#444444`">high priority, T=10 ms</text>

<text x="20" y="155" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">Task B</text>

<text x="20" y="170" font-family="Arial, sans-serif" font-size="10" fill="`#444444`">lower priority, T=20 ms</text>

<text x="20" y="225" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">Background</text>

<text x="20" y="240" font-family="Arial, sans-serif" font-size="10" fill="`#444444`">no task, lowest priority</text>

<line x1="140" y1="105" x2="780" y2="105" stroke="#dddddd" stroke-width="1" />
<line x1="140" y1="175" x2="780" y2="175" stroke="#dddddd" stroke-width="1" />
<line x1="140" y1="245" x2="780" y2="245" stroke="#dddddd" stroke-width="1" />
<rect x="140" y="65" width="32" height="40" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<rect x="300" y="65" width="32" height="40" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<rect x="460" y="65" width="32" height="40" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<rect x="620" y="65" width="32" height="40" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="156" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">A</text>
<text x="316" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">A</text>
<text x="476" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">A</text>
<text x="636" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">A</text>
<rect x="172" y="135" width="128" height="40" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<rect x="332" y="135" width="16" height="40" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<rect x="492" y="135" width="128" height="40" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<rect x="652" y="135" width="16" height="40" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="236" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">B (part 1)</text>
<text x="556" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">B (part 1)</text>
<text x="340" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#2e7d32">B resumes</text>
<text x="660" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#2e7d32">B resumes</text>
<rect x="348" y="205" width="112" height="40" fill="#fff3cd" stroke="#b58900" stroke-width="2" />
<rect x="668" y="205" width="112" height="40" fill="#fff3cd" stroke="#b58900" stroke-width="2" />
<text x="404" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">background</text>
<text x="724" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">background</text>
<line x1="300" y1="55" x2="300" y2="262" stroke="#c62828" stroke-width="1.2" stroke-dasharray="4,3" />
<line x1="460" y1="55" x2="460" y2="262" stroke="#c62828" stroke-width="1.2" stroke-dasharray="4,3" />
<line x1="620" y1="55" x2="620" y2="262" stroke="#c62828" stroke-width="1.2" stroke-dasharray="4,3" />
<text x="300" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#c62828">A released, preempts B</text>
<text x="460" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#c62828">A and B released</text>
<text x="620" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#c62828">A released, preempts B</text>
<line x1="140" y1="280" x2="790" y2="280" stroke="#111111" stroke-width="1.5" />
<polygon points="790,275 800,280 790,285" fill="#111111" />
<line x1="140" y1="275" x2="140" y2="285" stroke="#111111" stroke-width="1.5" />
<line x1="300" y1="275" x2="300" y2="285" stroke="#111111" stroke-width="1.5" />
<line x1="460" y1="275" x2="460" y2="285" stroke="#111111" stroke-width="1.5" />
<line x1="620" y1="275" x2="620" y2="285" stroke="#111111" stroke-width="1.5" />
<line x1="780" y1="275" x2="780" y2="285" stroke="#111111" stroke-width="1.5" />
<text x="140" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">0</text>
<text x="300" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">10</text>
<text x="460" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">20</text>
<text x="620" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">30</text>
<text x="780" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">40 ms</text>
<text x="20" y="325" font-family="Arial, sans-serif" font-size="11" fill="#333333">Illustrative: Task A runs 2 ms every 10 ms. Task B needs 9 ms every 20 ms and is preempted by A. Background fills idle time.</text>
</svg>

### Task Timing Analysis

Task design is a scheduling problem. For a set of $n$ periodic tasks, where task $i$ has worst-case execution time $C_i$ and period $T_i$, the processor utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For **preemptive, fixed-priority** scheduling with priorities assigned by shorter period first (rate-monotonic assignment), a classical sufficient (not necessary) schedulability bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

The worst-case **response time** $R_i$ of task $i$ (time from release to completion) is found by iterating:

$$R_i^{(k+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks, starting with $R_i^{(0)} = C_i$ and stopping when the value no longer changes. The task meets its deadline if $R_i \le T_i$ (or another declared deadline).

**Example**

| Task | Period $T$ | Execution time $C$ | Priority (rate-monotonic) |
| --- | --- | --- | --- |
| A | 10 ms | 1.5 ms | Highest |
| B | 50 ms | 8 ms | Middle |
| C | 200 ms | 30 ms | Lowest |

Utilization:

$$U = \frac{1.5}{10} + \frac{8}{50} + \frac{30}{200} = 0.15 + 0.16 + 0.15 = 0.46$$

For $n = 3$ the bound is $3(2^{1/3} - 1) \approx 0.78$, and $0.46 < 0.78$, so the set passes the sufficient test.

Response time of task B (interference from A):

- $R^{(0)} = 8$
- $R^{(1)} = 8 + \lceil 8/10 \rceil \cdot 1.5 = 9.5$
- $R^{(2)} = 8 + \lceil 9.5/10 \rceil \cdot 1.5 = 9.5$ (converged)

So $R_B = 9.5\,\text{ms} \le 50\,\text{ms}$.

Response time of task C (interference from A and B):

- $R^{(0)} = 30$
- $R^{(1)} = 30 + \lceil 30/10 \rceil \cdot 1.5 + \lceil 30/50 \rceil \cdot 8 = 30 + 4.5 + 8 = 42.5$
- $R^{(2)} = 30 + \lceil 42.5/10 \rceil \cdot 1.5 + \lceil 42.5/50 \rceil \cdot 8 = 30 + 7.5 + 8 = 45.5$
- $R^{(3)} = 30 + \lceil 45.5/10 \rceil \cdot 1.5 + \lceil 45.5/50 \rceil \cdot 8 = 30 + 7.5 + 8 = 45.5$ (converged)

So $R_C = 45.5\,\text{ms} \le 200\,\text{ms}$.

[Inference: this model assumes independent tasks, accurate worst-case execution times, fixed-priority preemptive scheduling, and no blocking. Real PLC runtimes add overhead for I/O updates, communications, system services, and possibly non-preemptive behavior, so measured margins on the target hardware are required.]

### Data Consistency Between Tasks

When tasks of different priority exchange data through global variables, the preemption points of the scheduler matter.

- A lower-priority task can be interrupted between reading two related values, and a higher-priority task can update them between the two reads. The reader then holds a mixed set of old and new values (a **torn read**).
- Single elementary values of the processor's natural word size are commonly (but not universally) read and written atomically. Structures, arrays, strings, and 64-bit values may not be.

**Mitigation techniques**

1. **Single writer per variable.** Exactly one program or task writes each shared variable.
2. **Snapshot or copy at a defined point.** The consumer copies shared data into local variables at the start of its execution and uses only the copies.
3. **Sequence counter or valid flag.** The writer increments a counter before and after updating a structure, and the reader retries if the counter changed or is odd.
4. **Platform atomic copy or interrupt-disable features,** where provided.
5. **Place tightly coupled logic in the same task,** so no preemption occurs between related operations.

**Example**

```pascal
(* Consumer in a slow task: take one consistent snapshot per execution *)
VAR_EXTERNAL
    Pos_Pair : ST_PosPair;    (* written by a fast task *)
    Pos_Seq  : UDINT;         (* sequence counter, written by the same fast task *)
END_VAR
VAR
    Local_Pos : ST_PosPair;
    S1, S2    : UDINT;
    Tries     : INT;
END_VAR

Tries := 0;
REPEAT
    S1 := Pos_Seq;
    Local_Pos := Pos_Pair;
    S2 := Pos_Seq;
    Tries := Tries + 1;
UNTIL ((S1 = S2) AND ((S1 MOD 2) = 0)) OR (Tries >= 5) END_REPEAT;
```

The retry bound limits the added execution time so the loop cannot extend the task beyond its deadline.

### Relationship to I/O Updates

The software model does not itself prescribe when physical inputs are sampled and outputs are written. Typical implementation choices are:

| Approach | Description | Consequence |
| --- | --- | --- |
| **Per-task process image** | Inputs are copied to an image at task start and outputs written at task end | Each task sees a consistent snapshot, and the I/O update time is part of the task's execution time |
| **Global process image** | One image is updated at a fixed point in the controller cycle | Simpler, but a slow task can read data that is older than its release time |
| **Asynchronous I/O** | Values are updated independently of program execution | Two reads of the same input in one execution can differ |
| **Direct (immediate) access** | Instructions or function calls bypass the image | Lower latency, but breaks snapshot consistency |

[Inference: which of these applies, and how it is configured, depends on the vendor runtime and the I/O hardware.] A common design is to dedicate one high-priority **I/O mapping program** to copy physical inputs into internal variables and internal results out to physical outputs, so that other programs interact only with the buffered values.

### Mapping to Vendor Platforms

Platforms present the model in different forms. The following mapping is a general orientation. The details of each product differ.

| Standard concept | CODESYS-based and TwinCAT-style tools | Rockwell Logix 5000 | Siemens TIA Portal (S7-1200/1500) |
| --- | --- | --- | --- |
| Configuration | Application or PLC project | Controller project | CPU project |
| Resource | Device/application or runtime on a CPU or core | The controller | The CPU |
| Task | Task configuration entries (cyclic, event, free-running) with priorities | Continuous, periodic, and event tasks with priorities | Organization blocks (cyclic program OB, cyclic interrupt OBs, event OBs) |
| Program | Program POUs called by tasks | Programs containing routines, assigned to tasks | Blocks called from OBs |
| Function block | FB POU with instances | Add-On Instruction or built-in instruction | FB with instance data block |
| Function | FUN POU | Instruction or routine returning values | FC |

**Key Points**

- Not every tool exposes the textual `CONFIGURATION`/`RESOURCE` syntax. Many present it as project trees and dialogs, and the underlying model is the same.
- Priority numbering conventions differ. Some platforms treat a **lower** number as a **higher** priority, and others the reverse. Always check.
- The Siemens organization-block model and the Logix task/program/routine model follow their own architectures. They share the concept of prioritized, periodic or event-driven execution contexts, but they do not use the IEC keywords literally. [Inference: treat the table as conceptual mapping rather than exact equivalence.]

### Start, Stop, Download, and Retention

| Operation | Typical effect | Notes |
| --- | --- | --- |
| **Load / download** | Transfers configuration, resources, tasks, and program instances to the controller | Initial values are normally applied |
| **Cold start** | All variables are set to their initial values | Retentive data is reset |
| **Warm start** | Retentive variables keep their values and non-retentive variables are initialized | Most common restart type |
| **Resource stop and start** | One resource can be controlled independently of others in the same configuration | Availability depends on the engineering tool |
| **Online change** | Modifies code while running | Whether program and function block instance variables are preserved depends on the runtime |

A program's `RETAIN` and `NON_RETAIN` qualifiers, and individual variable `RETAIN` declarations, control which data survives a warm start. [Inference: the interaction between instance-level and variable-level retention qualifiers varies by implementation.]

### Design Guidelines

**Key Points**

1. **Keep tasks few and purposeful.** Typical applications use a handful of tasks: a fast I/O or motion task, a medium control task, a slow supervisory or communications task, and possibly event tasks for time-critical reactions.
2. **Assign priority by timing criticality.** Shorter deadlines and tighter jitter requirements get higher priority. Keep high-priority tasks short.
3. **Choose periods that are harmonic** (for example 10, 20, 50, 100 ms) when practical, because release times then align and interference is easier to predict.
4. **Use event tasks sparingly** for responses that cannot wait for the next periodic release. Make their execution short and bounded.
5. **Use the background (no-task) position for non-critical work** such as diagnostics, logging, and low-priority housekeeping.
6. **Establish a single owner for each shared variable** and a documented path for any cross-task data exchange.
7. **Use `VAR_CONFIG` and program instances for reuse.** Declare reusable programs without hard-coded addresses, and bind addresses in the configuration.
8. **Expose only what is needed through access paths,** and prefer `READ_ONLY` where writing by external systems is not required.
9. **Measure.** Track actual execution time, jitter, and overruns for every task on the target hardware, and keep headroom for communications and system services.
10. **Document the scheduling design:** task table, periods, priorities, owned variables, and the data-exchange rules.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Assuming a priority convention without checking the platform | Critical task runs at the wrong priority | Verify the numbering direction in the documentation |
| Heavy code in a high-priority task | Starves lower-priority tasks and risks watchdog faults | Keep fast tasks short, and move heavy work to slower tasks |
| Assuming program order inside a task | Order-dependent logic changes when the order is edited or the tool changes | Make dependencies explicit, or put dependent logic in one POU |
| Task period shorter than its execution time | Continuous overrun and watchdog faults | Measure worst-case time and select the period with margin |
| Sharing structures between tasks without protection | Torn reads and intermittent faults | Single writer, snapshot copy, or sequence counter |
| Hard-coded I/O addresses in reusable programs | Poor reuse and risk of address conflicts | Use incomplete addresses and `VAR_CONFIG` |
| Program without task association assumed to run "every scan" | Background execution rate is unpredictable | Assign a task when a defined rate is needed |
| Writing the same global variable from two tasks | Last write wins unpredictably | Enforce one writer per variable |
| Exposing writable access paths broadly | Unintended external changes | Use `READ_ONLY` by default and review the access list |
| Treating configuration-level globals as a safe cross-CPU channel | Delays and inconsistency between resources | Verify the implementation, or use explicit communication with handshakes |

### Review Checklist

- Is every program instance associated with an intended task, or deliberately left as background?
- Are the task periods, execution times, and priorities documented and measured?
- Does the utilization and response-time analysis include I/O updates, communications, and system overhead?
- Does each shared variable have one writer, and is cross-task data protected?
- Are addresses assigned at the configuration level for reusable programs?
- Is the retention behavior (cold and warm start) defined for every program instance and critical variable?
- Are access paths minimal and directional?
- Does the behavior remain correct when tasks overrun, are delayed, or are started in a different order?

**Conclusion**

The IEC 61131-3 software model gives a PLC application a clear architecture: a **configuration** defines the complete system, **resources** represent the processing facilities, **tasks** define when execution occurs and with what priority, and **programs** built from function blocks and functions supply the logic. This structure separates logic from deployment, supports reuse of programs through instances and `VAR_CONFIG` bindings, and gives designers explicit control over timing and priority. Many details are implementer-defined, including scheduling policy, program order, I/O update behavior, and retention handling, so a design is only as predictable as the documentation and measurements for the target platform.

**Related Topics**

- Program Organization Units: Functions, Function Blocks, and Programs
- Variable Declarations, Scope, and Qualifiers (VAR, VAR_GLOBAL, VAR_EXTERNAL, RETAIN)
- Directly Represented Variables and I/O Addressing
- Task Types, Priorities, and Scheduling Policies
- Scan Cycle and Process Image Handling
- Race Conditions and Shared Data Protection Between Tasks
- Cold, Warm, and Hot Restart Behavior
- Online Change and Its Effect on Instance Data
- Access Paths and HMI/SCADA Data Exposure
- Reusable Program Design with Instances and VAR_CONFIG
- Mapping the IEC Model to CODESYS, TwinCAT, Logix, and TIA Portal Project Structures
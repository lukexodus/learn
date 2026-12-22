## Allen Bradley Controller Families (Micro800, CompactLogix, ControlLogix, GuardLogix)


**Scope and Version Note**

This reference covers the four Rockwell Automation (Allen-Bradley) controller families used for machine and process control: **Micro800**, **CompactLogix**, **ControlLogix** and **GuardLogix** (including Compact GuardLogix). It focuses on architecture, selection, programming model, safety concepts and troubleshooting. It does not cover the legacy PLC-5, SLC 500 or MicroLogix families, except where they matter for migration. Catalog numbers, memory sizes, task counts, node limits, firmware revision numbers and lifecycle status change between generations and firmware releases. [Unverified] Wherever a specific number, part number or capability is given, confirm it against the Rockwell Automation Product Compatibility and Download Center, the current product selection guides and the lifecycle status of each catalog number before specifying it. This material is educational. It does not replace the manufacturer's manuals or a documented safety risk assessment.

---

### Prerequisites

Each prerequisite is defined briefly so the later sections can build on it.

| Prerequisite | Short refresher |
| --- | --- |
| PLC scan cycle | A PLC repeatedly reads inputs, executes the program and writes outputs. Logix controllers decouple I/O updates from program execution, which later sections explain. |
| Digital and analog I/O | Digital signals are on/off (for example 24 V DC), and analog signals are continuous values (for example 4 to 20 mA) converted to integer counts. |
| Variables and data types | BOOL is 1 bit, SINT 8-bit, INT 16-bit, DINT 32-bit, REAL 32-bit float. Names are used instead of fixed memory addresses in these families. |
| IEC 61131-3 languages | Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST) and Sequential Function Chart (SFC) are the standard PLC languages. |
| Ethernet and IP addressing | Devices need unique IP addresses in the same subnet to talk to each other. EtherNet/IP is the industrial protocol Rockwell uses on standard Ethernet. |
| Risk reduction basics | A safety function (for example "stop motion when the gate opens") must work with a quantified reliability, expressed as SIL (IEC 61508 / IEC 62061) or PL and Category (ISO 13849-1). |

If any row is unfamiliar, learn it first. Everything below builds on these six ideas.

---

### Concept: What a Controller Family Is

**Concrete first.** Three machines need control:

1. A stand-alone conveyor transfer unit with 16 digital I/O points and one analog temperature input. It is cost-sensitive, and nobody will ever network it to a plant.
2. A packaging machine with 150 I/O points, four servo axes, an HMI and a connection to the plant network.
3. A multi-area production line with thousands of I/O points, several chassis, a redundant controller pair and two dozen drives.

One controller cannot serve all three well. A tiny controller is too limited for machine three, and a large chassis-based controller is too costly and bulky for machine one. A **controller family** is a set of products sharing a programming environment, memory model, network and accessories, scaled for a range of system sizes.

**Principle.** The four families differ along five axes:

1. **Scale:** I/O count, memory, tasks and motion axes.
2. **Programming model:** IEC variable-based (Micro800) versus Logix tag-based (Compact/Control/GuardLogix).
3. **Hardware form:** brick or modular controller with plug-ins (Micro800), compact modular (CompactLogix), chassis-based (ControlLogix).
4. **Engineering software:** Connected Components Workbench (Micro800) versus Studio 5000 Logix Designer (the others).
5. **Safety capability:** dedicated safety controllers (GuardLogix, Compact GuardLogix) versus standard controllers with separate safety hardware.

**Key Points**

- CompactLogix, ControlLogix and GuardLogix share the **Logix** execution engine, tag database, instruction set and project format. A skilled Logix programmer moves between them with few changes.
- Micro800 is a **different platform** with different software, different instruction behavior and no direct project compatibility with Logix.
- GuardLogix is not a separate language. It is a Logix controller with an additional certified safety task and safety memory.

---

### Family Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 340" width="100%" role="img" aria-label="Allen-Bradley controller family positioning (svg_diagram)">
<title>Allen-Bradley Controller Family Positioning (svg_diagram)</title>
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">Allen-Bradley Controller Family Positioning (svg_diagram)</text>
<rect x="30" y="55" width="210" height="130" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="135" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold">Micro800</text>
<text x="135" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Micro810 / 820 / 830 / 850 / 870</text>
<text x="135" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Brick + plug-in modules</text>
<text x="135" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Software: CCW</text>
<text x="135" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">IEC variable model</text>
<rect x="270" y="55" width="300" height="130" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="420" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold">CompactLogix</text>
<text x="420" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">5370 / 5380 / 5480 generations</text>
<text x="420" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Modular controller + local I/O (1769 / 5069)</text>
<text x="420" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Software: Studio 5000 Logix Designer</text>
<text x="420" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Logix tag model</text>
<rect x="600" y="55" width="330" height="130" rx="8" fill="#e6f7e6" stroke="#333333" />
<text x="765" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold">ControlLogix</text>
<text x="765" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">5570 / 5580 generations</text>
<text x="765" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Chassis (1756), backplane, comm and I/O modules</text>
<text x="765" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Software: Studio 5000 Logix Designer</text>
<text x="765" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Logix tag model, redundancy options</text>
<rect x="30" y="200" width="210" height="50" rx="8" fill="#f2f2f2" stroke="#666666" stroke-dasharray="5 3" />
<text x="135" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">No safety CPU variant:</text>
<text x="135" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">use safety relays / separate safety</text>
<rect x="270" y="200" width="300" height="50" rx="8" fill="#ffe0e0" stroke="#b00000" />
<text x="420" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">Compact GuardLogix</text>
<text x="420" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Safety task + standard task in one CPU</text>
<rect x="600" y="200" width="330" height="50" rx="8" fill="#ffe0e0" stroke="#b00000" />
<text x="765" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold">GuardLogix</text>
<text x="765" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Safety task + standard task in one CPU</text>
<line x1="40" y1="295" x2="920" y2="295" stroke="#333333" stroke-width="2" marker-end="url(#ab1)" />
<text x="480" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Increasing I/O count, memory, motion axes, network scale and system cost</text>
</svg>

| Family | Typical role | Engineering software | Programming model | Safety option |
| --- | --- | --- | --- | --- |
| Micro800 | Stand-alone and small machines, simple OEM equipment | Connected Components Workbench (CCW) | IEC 61131-3 variable-based, user-defined function blocks | No safety CPU. Use safety relays or a separate safety controller [Unverified] |
| CompactLogix | Mid-size machines, skids, distributed subsystems, networked machines | Studio 5000 Logix Designer | Logix tag-based, Add-On Instructions, user-defined types | Compact GuardLogix |
| ControlLogix | Large machines, process areas, multi-chassis and high-performance systems | Studio 5000 Logix Designer | Logix tag-based, Add-On Instructions, user-defined types | GuardLogix |
| GuardLogix / Compact GuardLogix | Systems where the same controller runs standard and safety logic | Studio 5000 Logix Designer | Logix plus safety task, safety tags and certified safety instructions | Integrated (SIL 3 / PL e capable when configured and validated correctly) [Unverified] |

---

### Engineering Software and Licensing

| Product | Used for | Notes |
| --- | --- | --- |
| Connected Components Workbench (CCW) | Micro800 programming and configuration, PanelView 800 HMI, PowerFlex drive configuration, some safety relays | Available in a free standard edition and a paid developer edition [Unverified] |
| Studio 5000 Logix Designer | CompactLogix, ControlLogix, GuardLogix programming and configuration | Offered in several editions (for example Lite, Standard, Professional) that differ in supported controllers and features [Unverified] |
| Studio 5000 Architect, View Designer, Application Code Manager | System-level design, PanelView 5000 HMI, code generation | Optional |
| FactoryTalk Linx (and legacy RSLinx Classic) | Communication drivers between the PC and the controller | Needed to go online with a controller over EtherNet/IP or USB |
| FactoryTalk View ME/SE, PanelView | HMI and SCADA | Tags in Logix controllers can be browsed directly by FactoryTalk products |

**Key Points**

- **Revision matching.** A Logix project has a major revision (for example v33). The controller firmware major revision must match the project's major revision before a download. Online edits and downloads fail on a mismatch, so firmware updates (using ControlFLASH or the firmware supplied with Studio 5000) are a normal part of commissioning. [Unverified] Each Studio 5000 version supports a defined range of controller firmware, so check the compatibility matrix.
- **Project files.** Logix projects are `.ACD` files (and `.L5X` for the XML export format). Micro800 projects are CCW `.ccwsln` solutions.
- **Safe change control.** Keep an archive of the project that matches what is running in the controller, and compare online and offline versions before changes.

---

### Micro800 Family

#### Models and capabilities

| Series | Typical positioning | Notable characteristics |
| --- | --- | --- |
| Micro810 | Smallest, 12-point smart-relay-like brick | Limited expandability. [Unverified] No plug-in or expansion options on some models |
| Micro820 | Compact, with embedded Ethernet | Plug-in slots and embedded Ethernet. [Unverified] Details vary by model |
| Micro830 | Mid-range brick (10, 16, 24, 48 point variants) | Plug-ins, expansion I/O, motion via pulse-train outputs on some models |
| Micro850 | 24 and 48 point bricks with embedded Ethernet | Adds Ethernet and expansion I/O. Common for small networked machines |
| Micro870 | Larger program and data memory, more expansion | Up to the highest expansion count in the family [Unverified] |

[Unverified] Exact I/O counts, plug-in slot counts, expansion module limits and embedded port details vary by model and firmware. Verify them in the selection guide.

**Hardware features common to the family.**

- **Embedded I/O** in the brick, with 24 V DC inputs and relay or transistor outputs depending on the variant.
- **Plug-in modules** for serial communication (RS-232/RS-485), extra analog or digital I/O, memory backup and real-time clock functions.
- **Expansion I/O** modules to the right of the controller on the expansion bus.
- **Embedded or plug-in communication:** serial ports (Modbus RTU, CIP serial) and, on Ethernet-capable models, EtherNet/IP and Modbus TCP. [Unverified] The level of EtherNet/IP support, such as explicit messaging only versus implicit I/O, depends on model and firmware.
- **High-speed counter inputs** and **pulse-train outputs (PTO)** on selected models, used for simple positioning with motion instructions. [Unverified] Frequencies and axis counts vary by model.

#### Programming model

Micro800 is programmed in CCW using IEC 61131-3 conventions.

| Concept | Micro800 behavior |
| --- | --- |
| Languages | Ladder Diagram, Function Block Diagram, Structured Text |
| Organization | A project contains **programs**, **user-defined function blocks (UDFBs)** and **user-defined functions (UDFs)** |
| Variables | Declared in a variable table with a scope (global or local to a program or UDFB), a data type, an optional alias (I/O mapping) and an initial value |
| Execution | Programs are scheduled in a defined order each scan. Interrupt-driven execution uses selectable timed interrupts (STI), event input interrupts (EII) and high-speed counter interrupts, depending on the model |
| I/O mapping | Embedded and expansion I/O appear as predefined system variables (for example `_IO_EM_DI_00`) that you map to your own variable names through aliases |
| Memory | Program and data memory sizes are set by the model. [Unverified] Sizes range from small to tens of kilobytes |

**Example: Motor start/stop with fault latch (Structured Text, CCW)**

Variable declarations (CCW variable table):

| Name | Data type | Scope | Alias / Direction |
| --- | --- | --- | --- |
| `Start_PB` | BOOL | Global | Alias of `_IO_EM_DI_00` |
| `Stop_OK` | BOOL | Global | Alias of `_IO_EM_DI_01` (normally closed stop button, TRUE when healthy) |
| `Overload_OK` | BOOL | Global | Alias of `_IO_EM_DI_02` |
| `Motor_Run` | BOOL | Global | Alias of `_IO_EM_DO_00` |
| `Run_Latch` | BOOL | Local | Internal |

Program body:

```st
(* Start/stop with overload protection. Stop priority is built into the equation. *)
Run_Latch := (Start_PB OR Run_Latch) AND Stop_OK AND Overload_OK;
Motor_Run := Run_Latch;
```

**Output**

| Start_PB | Stop_OK | Overload_OK | Run_Latch (before) | Motor_Run (after) |
| --- | --- | --- | --- | --- |
| 1 | 1 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 | 1 (held) |
| 0 | 0 | 1 | 1 | 0 (stopped) |
| 0 | 1 | 0 | 1 | 0 (overload) |

The stop button is wired normally closed, so a broken wire produces a stop. This is a standard practice for non-safety stop functions. Emergency stops need a certified safety function and are not implemented in a standard Micro800 program.

**Example: Reusable user-defined function block (concept)**

A UDFB `FB_Motor` with inputs `Start`, `Stop_OK`, `Prot_OK`, outputs `Run`, `Fault`, and internal variable `Latch` can be instantiated once per motor. Each instance holds its own `Latch`, so state is kept per instance. Instance variables are the Micro800 counterpart to Logix Add-On Instruction parameters. [Unverified] UDFB capabilities (for example nesting, available languages) vary with CCW version.

#### Communication

| Interface | Typical use |
| --- | --- |
| Serial (RS-232/485) | Modbus RTU master/slave, ASCII, CIP serial to a PanelView or drive |
| Ethernet (on supported models) | Modbus TCP, EtherNet/IP explicit messaging, CIP symbolic access from an HMI or a Logix controller, CCW programming |
| USB (on some models) | Programming, firmware update |

Messaging uses message instructions such as Modbus (`MSG_MODBUS`) and CIP (`MSG_CIPGENERIC`, `MSG_CIPSYMBOLIC`) function blocks. [Unverified] Instruction names and the data-access options vary by CCW version.

**Key Points**

- Micro800 is the right choice when cost, size and simplicity dominate and there is no need for a plant-scale tag database, redundancy or integrated safety.
- Micro800 projects do not convert automatically to Logix projects. Migration is a manual exercise (see the migration section).
- Safety for a Micro800 machine is typically solved with separate safety relays or a small configurable safety controller, wired to the machine. [Unverified] Some safety products in the Guardmaster line are configured from CCW, so check the current compatibility.

---

### The Logix 5000 Platform: Shared Architecture

CompactLogix, ControlLogix and GuardLogix share these concepts.

#### Tag-based memory

A Logix controller has no fixed bit and word addresses like `N7:0` in older PLCs. Memory is created by naming tags, and the controller allocates the space.

| Concept | Meaning |
| --- | --- |
| Tag | A named memory location with a data type, for example `Tank1_Level` (REAL) |
| Controller scope | A tag visible to all programs and to other controllers and HMIs |
| Program scope | A tag visible only inside one program. The same name can be reused in different programs |
| User-defined type (UDT) | A structure that groups related members, for example a motor with `Cmd`, `Sts` and `Cfg` sub-structures |
| Array | Indexed set of one data type, up to three dimensions |
| Alias tag | A second name for an existing tag or a member of it. Often used for I/O |
| Produced / consumed tag | A tag sent from one controller and received by others without messaging code |

Common data types: `BOOL`, `SINT`, `INT`, `DINT`, `LINT`, `REAL`, `STRING`, `TIMER`, `COUNTER`, `CONTROL`, plus predefined motion, PID and module-defined types. I/O data uses module-defined types, so a module tag such as `Local:2:I.Data` has a structure defined by the module's profile.

**Key Points**

- Use `DINT` for most integer math. [Unverified] Logix controllers are generally optimized for 32-bit operations, and `SINT` and `INT` can be slower or occupy memory in 32-bit blocks internally.
- A UDT groups related data once and creates many typed instances, so changes propagate. A UDT with many members used in many instances makes HMI binding and AOI interfaces consistent.

#### Project organization: tasks, programs, routines

```text
Controller
 └─ Tasks
     ├─ Continuous task            (runs when nothing else needs the CPU)
     ├─ Periodic task(s)           (runs on a fixed time interval)
     └─ Event task(s)              (runs when a trigger occurs)
         └─ Programs (scheduled in a task, run in listed order)
             └─ Routines (main routine, subroutines, fault routine)
                 └─ Logic in LD, FBD, ST or SFC
```

| Task type | Trigger | Typical use |
| --- | --- | --- |
| Continuous | Runs repeatedly at the lowest priority when no other task is active | General sequencing and logic. At most one per controller |
| Periodic | Fixed time interval | PID loops, motion planning, filtering and anything that needs consistent timing |
| Event | A tag change, consumed tag, motion event or instruction trigger | Time-critical response to a specific event |

Priority ranges from 1 (highest) to 15 (lowest). A higher-priority task preempts a lower-priority task. The continuous task runs below the periodic and event tasks. [Unverified] Typical defaults for a new periodic task are priority 10, period 10 ms and watchdog 500 ms, and the supported number of tasks is generally up to 32 on higher-end controllers and fewer on smaller ones.

**Key Points**

- Every task has a **watchdog**. If the task takes longer than the watchdog time to finish, the controller raises a major fault.
- For a periodic task to hold its period, its execution time must be shorter than the period, and enough CPU time must remain after higher-priority tasks have run. A simple sufficient indicator for the whole task set on a single logic processor is the utilization:

$$U = \sum_{i} \frac{C_i}{T_i}$$

where $C_i$ is the worst-case execution time of task $i$ and $T_i$ is its period. [Inference] This is a simplified first estimate. It ignores the system overhead time slice, interrupts, communication processing and, on multi-core controllers, the distribution of work across cores. Use the controller's task monitor in Studio 5000 to measure actual execution times.

- **System overhead time slice.** On many Logix controllers, a configurable percentage of time is reserved to process communications and background services while the continuous task runs. [Unverified] A common default is 20 percent, and raising communication load can lengthen the continuous task scan.

#### I/O updates are asynchronous to program scan

Unlike many PLCs that copy all inputs at the start of the scan, Logix modules produce data to the controller on their own schedule, the **Requested Packet Interval (RPI)**.

```mermaid
flowchart LR
    A["Field input changes"] --> B["Input module samples and filters"]
    B --> C["Module sends data at its RPI over backplane or EtherNet/IP"]
    C --> D["Controller input image updated asynchronously"]
    D --> E["Task reads tag during its next execution"]
    E --> F["Logic sets output tag"]
    F --> G["Controller sends output data at the output module RPI"]
    G --> H["Output module changes field output"]
```

A worst-case estimate for input-to-output response of a simple function is:

$$T_{resp,max} \approx T_{in,filter} + RPI_{in} + T_{task} + RPI_{out} + T_{out,delay}$$

where $T_{task}$ is the task period (for a periodic task) or the task scan (for a continuous task). [Inference] This is a general approximation. Network delays, module-specific behavior and controller loading add to it. For critical timing, use modules with scheduled outputs or time-stamping features and consult the manufacturer's timing documentation.

**Key Points**

- **Within a task execution**, a given input tag can change between two reads in the same scan, because the update is asynchronous. If consistent snapshots are needed, copy the input into an internal tag at the start of the routine (for example with `COP` or an assignment) and use the copy through the scan.
- A smaller RPI gives faster updates and uses more bandwidth and CPU. Set the RPI based on the real requirement rather than the minimum value.

#### Connections and communication

- **EtherNet/IP** (CIP over standard Ethernet) is the main network. It supports **implicit messaging** (cyclic I/O data, produced/consumed tags, scheduled by RPI) and **explicit messaging** (on-demand `MSG` instructions, HMI tag reads).
- Each I/O module, produced/consumed tag, `MSG` instruction and HMI session consumes a **connection** from a limited pool in the controller and in each communication module. Plan connection budgets for larger systems.
- **Device Level Ring (DLR)** gives single-fault-tolerant ring topology on devices with two ports and embedded switch technology. [Unverified] Support depends on the product.
- **Other networks:** ControlNet, DeviceNet (via scanners) and serial are available on selected platforms. Many are in legacy or reduced-focus status, so check the current catalog.
- **CIP Security** and **FactoryTalk Security** provide device authentication, encryption and authorization on supported controllers and software versions. [Unverified] Capability varies by generation and firmware.

#### Controller modes and memory

| Mode | Meaning |
| --- | --- |
| Run | The program executes and outputs follow the logic |
| Program | The program stops, and outputs go to their configured program-mode states |
| Remote Run / Program / Test | Mode changed through software when the key switch is in the REM position (on controllers with a key switch) |

- **Nonvolatile storage** keeps a copy of the project for power-up recovery. [Unverified] Many Logix controllers use an SD card, while the type and capacity vary with generation.
- **Online editing** allows logic changes while the controller runs, with a test-and-accept workflow. It is powerful and risky. Use it with a process and review, and prefer offline testing for risky changes.
- **Forcing** overrides an input or output value regardless of logic. A forced value can bypass interlocks, so treat forces as temporary maintenance tools, track them and remove them.

#### Add-On Instructions (AOI)

An **Add-On Instruction** is a user-defined instruction with its own parameters, local tags and logic, written in LD, FBD or ST. It is called like a built-in instruction, and the definition is stored in the project.

**Example: Motor AOI (Structured Text body)**

AOI parameters (interface):

| Parameter | Usage | Data type | Description |
| --- | --- | --- | --- |
| `Cmd_Start` | Input | BOOL | Start request |
| `Cmd_Stop` | Input | BOOL | Stop request |
| `Interlock_OK` | Input | BOOL | Process permissive |
| `Feedback` | Input | BOOL | Contactor auxiliary |
| `Run_Out` | Output | BOOL | Drives the contactor |
| `Sts_Fault` | Output | BOOL | Commanded but no feedback |
| `Run_Latch` | Local | BOOL | Internal memory |

```st
// Stop and loss of interlock have priority over start
IF Cmd_Stop OR NOT Interlock_OK THEN
    Run_Latch := 0;
ELSIF Cmd_Start THEN
    Run_Latch := 1;
END_IF;

Run_Out   := Run_Latch;
Sts_Fault := Run_Latch AND NOT Feedback;
```

[Unverified] A real motor AOI normally adds a feedback timeout, a fault latch with reset and operating-mode handling. Keep the pattern simple while learning.

**Key Points**

- One AOI definition, called once per motor with a different tag instance each time, keeps behavior identical across the machine.
- AOIs can be source-protected, locked or signed. Use these features to control change on certified or customer-delivered code.

---

### CompactLogix

CompactLogix combines the controller, power and local I/O in a compact modular package, with a scalable range that fits mid-size machines.

#### Generations

| Generation | Typical catalog numbers | I/O platform | Notes |
| --- | --- | --- | --- |
| CompactLogix 5370 | 1769-L1x, 1769-L2x, 1769-L3x | Compact I/O (1769) | Mature generation with embedded Ethernet ports. [Unverified] Verify lifecycle status before new designs |
| CompactLogix 5380 | 5069-L3xx | Compact 5000 I/O (5069) | Higher performance, dual Ethernet ports, motion on selected models |
| CompactLogix 5480 | 5069-L4xx | Compact 5000 I/O (5069) | Highest-performance Compact controller. [Unverified] Documented as having an additional computing environment alongside the Logix engine for running applications on a standard operating system |
| Compact GuardLogix 5370 / 5380 | 1769-L3xxS and 5069-L3xxS2 / S3 | 1769 / 5069 | Safety variants. See the GuardLogix section |

[Unverified] Catalog number formats, memory sizes, supported local I/O counts and model suffixes (for example `ER`, `ERM`, `ERMS`, where letters commonly indicate Ethernet, motion and safety) differ by model. Check the selection guide.

#### Key characteristics

- **Local I/O** is mounted to the right of the controller. Compact 5000 I/O uses a backplane-style connection with modules that can be hot-swapped on some models. [Unverified] The maximum number of local modules depends on the controller.
- **Distributed I/O** is added over EtherNet/IP with remote adapters (for example 1734 POINT I/O, 5069 Compact I/O adapters, ArmorBlock and Flex I/O families) and drives.
- **Embedded Ethernet** is on every current model. 5380 and later offer two ports for DLR or linear topologies. [Unverified] Not all models provide the same number of ports.
- **Motion** is supported on models designated for it, with integrated motion on EtherNet/IP for Kinetix drives, using the Logix motion instruction set. [Unverified] Axis counts depend on the model.
- **Memory** ranges from under 1 MB on entry models to several MB on higher models, and larger on the 5480. [Unverified] Verify exact figures.

**Key Points**

- A CompactLogix 5380 or 5480 handles the typical modern packaging, assembly or material-handling machine well, within the I/O, motion and connection limits of the chosen model.
- The project is nearly the same as on ControlLogix. Moving a CompactLogix program to a ControlLogix usually requires changing the controller type and I/O configuration, and re-checking tasks, memory and communication limits.

---

### ControlLogix

ControlLogix is the high-end Logix family built around a chassis (rack) and a backplane.

#### Hardware elements

| Element | Description |
| --- | --- |
| Chassis | 1756 chassis with several slot counts (for example 4, 7, 10, 13, 17 slots) |
| Power supply | Chassis-mounted or external supply sized for module power consumption |
| Controller | The Logix CPU module. It can be placed in any slot, and several controllers can share a chassis |
| Communication modules | EtherNet/IP bridge modules (for example the 1756-EN2T, EN2TR, EN4TR families), ControlNet, DeviceNet and others |
| I/O modules | Digital, analog, specialty, motion and safety I/O, usable locally or through remote adapters |
| Redundancy modules | Used in redundant controller systems (for example 1756-RM series) |

[Unverified] Module catalog numbers are examples. Confirm current models and lifecycle status.

#### Generations

| Generation | Typical catalog numbers | Notes |
| --- | --- | --- |
| ControlLogix 5570 | 1756-L71 to 1756-L75 | Mature generation. Memory from about 2 MB to 32 MB. [Unverified] Verify per model |
| ControlLogix 5580 | 1756-L81E to 1756-L85E | Higher performance, designed with a multi-core architecture, embedded Ethernet port and larger memory (about 3 MB to 40 MB). [Unverified] Verify per model |
| GuardLogix 5570 / 5580 | 1756-L7xS / 1756-L8xS | Safety variants. See the GuardLogix section |

#### Key characteristics

- **Backplane communication.** Modules communicate over the backplane, and controllers can reach remote chassis through communication bridge modules. A path such as `Backplane, 2, Ethernet module, IP address, Backplane, 0` describes the route to a controller in another chassis.
- **Multiple controllers per chassis** are allowed, and produced/consumed tags exchange data between them over the backplane or the network.
- **Redundancy.** A redundant ControlLogix system uses two chassis with identical modules, redundancy modules and a fiber or dedicated link, so that a secondary controller takes over without bump if the primary fails. [Unverified] Redundancy supports a restricted set of modules, firmware versions and programming rules (for example limits on certain instructions and I/O placement), and the redundancy documentation defines the details.
- **Scalability.** ControlLogix supports many connections, large I/O counts, many motion axes and a high task count. It is often chosen for process automation, large lines and applications with demanding performance or availability.
- **Controller key switch and status display.** 1756 controllers typically provide a mode key switch (RUN / REM / PROG), status LEDs and, on some generations, a display. [Unverified] Not all generations provide the same features.

**Key Points**

- Choose ControlLogix when the application needs chassis-based expandability, high connection counts, redundancy, very high performance or a large number of modules in one controller's scope.
- Controller loading is more than I/O count. Motion axes, produced/consumed connections, `MSG` traffic, HMI polling and logic complexity all contribute.

---

### GuardLogix and Compact GuardLogix

#### Concept: integrated safety

**Concrete first.** A guard door protects an operator from a robot cell. When the door opens, the robot's power must be removed. If the standard controller's input card fails silently and keeps reporting "door closed", the robot keeps running with the door open. A safety controller detects such faults and drives the outputs to a safe state.

**Principle.** A GuardLogix controller runs two programs side by side in one CPU:

1. The **standard** program (tasks, programs and routines as in any Logix controller).
2. The **safety** program, which executes in a dedicated **safety task** with its own safety tags, safety routines and certified safety instructions, protected against accidental change by a safety signature and a safety lock.

The safety hardware (the CPU design, the safety I/O and the communication protocol CIP Safety) detects dangerous faults and makes outputs go to a safe state (usually de-energized).

| Capability | Typical statement |
| --- | --- |
| Achievable integrity | Up to SIL 3 per IEC 61508 and IEC 62061, up to PL e with Category 4 per ISO 13849-1, when the complete safety function (sensor, logic, actuator) is designed and validated correctly. [Unverified] Some Compact GuardLogix variants are certified to lower levels (for example SIL 2, PL d). Check the certificate for the exact catalog number |
| Safety network | **CIP Safety** on EtherNet/IP (also on DeviceNet and ControlNet on some products). Safety data travels over the same cable as standard data using the "black channel" principle |
| Safety I/O | Guard I/O families (for example Compact Guard I/O, POINT Guard I/O, ArmorBlock Guard I/O, Guard I/O) and safety-capable drives and devices. [Unverified] Verify the current product names |

#### Safety architecture

```mermaid
flowchart LR
    S["Safety sensors: E-stop, door, light curtain"] --> GI["Guard I/O input module"]
    GI -- "CIP Safety over EtherNet/IP" --> CPU
    subgraph CPU["GuardLogix CPU"]
        direction TB
        ST["Standard task: standard tags and logic"]
        SF["Safety task: safety tags and safety routines"]
        SF -. "safety tag mapping, read-only to standard logic" .-> ST
    end
    CPU -- "CIP Safety over EtherNet/IP" --> GO["Guard I/O output module"]
    GO --> A["Actuators: safety contactors, drive safe torque off"]
```

#### Key safety concepts

| Concept | Meaning |
| --- | --- |
| **Safety task** | A periodic task reserved for safety logic. It has its own period and watchdog. [Unverified] Only one safety task exists per controller, and it is always periodic |
| **Safety programs and routines** | Safety logic is written in Ladder Diagram or Function Block Diagram using safety instructions. [Unverified] Structured Text and SFC are not available for safety routines |
| **Safety tags** | Tags in safety memory. Only safety logic can write them. Standard logic can read them through **safety tag mapping**, which copies a safety tag value into a standard tag |
| **Safety signature** | A numeric identifier calculated from the safety application. A changed signature shows that the safety logic or configuration changed |
| **Safety lock / unlock** | A lock, optionally with a password, that stops changes to safety logic. Unlocking is required to modify it, and the safety signature must be re-validated after changes |
| **Safety network number (SNN)** | A number that uniquely identifies each safety network or subnet, so a safety device cannot be mistaken for one on another network. A device must have a matching SNN and node address configured to be accepted |
| **Safety partner** | On 5570-based GuardLogix (1756-L7xS), a companion safety partner module sits in the adjacent slot to form a redundant, diverse processing pair. [Unverified] Newer generations integrate the equivalent safety processing in the controller |
| **CIP Safety connection** | A safety connection with its own RPI, timeout multiplier and network delay multiplier, which together determine the connection reaction time limit used in the reaction-time calculation |
| **Reset / restart** | Safety instructions such as the reset instruction require a deliberate, safe restart action, so equipment does not restart automatically after a safety trip when it must not |

#### Safety instructions overview

| Instruction (typical) | Function |
| --- | --- |
| `DCS` (Dual Channel Input Stop) | Evaluates a two-channel stop device, such as a dual-channel E-stop, with discrepancy monitoring |
| `DCSRT` (Dual Channel Input Stop with Test and Restart) | A stop evaluation with a test and restart requirement |
| `DCM` (Dual Channel Input Monitor) | Evaluates dual-channel position and monitoring devices, with or without a hold time |
| `THRSe` and related | Two-hand run-station evaluation |
| `CROUT` (Configurable Redundant Output) | Controls a redundant output pair with feedback monitoring |
| `RIN` (Reset) | Required reset for restart after safety trip |
| `EQV`, `SFX`, and others | Function-level logic such as equivalence and safety-function-specific blocks |

[Unverified] The instruction set, instruction names and parameter names vary by Studio 5000 version. Look in the Safety instruction group in the instruction toolbar.

**Example: Two-channel E-stop with manual reset and redundant outputs**

Hardware: a two-channel E-stop on a safety input module, a reset button on a safety input, and two safety output channels driving two series contactors with feedback.

The following is a textual netlist of the safety routine. The routine itself is graphical.

```text
Safety routine "SF_EStop_Zone1" (Ladder / FBD, in the safety task)

Rung 1: Dual-channel stop evaluation
  DCS
    Safety Function      "Zone1_EStop"                 // instruction instance tag
    Channel A            Zone1_EStop_Ch0               // safety input channel 0
    Channel B            Zone1_EStop_Ch1               // safety input channel 1
    Discrepancy Time     100 ms                        // set per the validated design
    Reset Required       1
    Output               Zone1_EStop_OK                // safety tag

Rung 2: Reset handling
  RIN
    Reset Input          Zone1_Reset_PB                // safety input
    Reset Output         Zone1_Reset_Pulse

Rung 3: Redundant output with feedback monitoring
  CROUT
    Input                Zone1_EStop_OK AND Zone1_Reset_Latched
    Feedback             Zone1_K1K2_Feedback
    Feedback Time        300 ms
    Output A / B         Zone1_Contactor_A / Zone1_Contactor_B
```

[Unverified] Parameter names and behavior of these instructions are illustrative of typical usage. Use the exact instruction interface and instruction help of your Studio 5000 version.

**Why this is safe by structure.**

- The start permissive from the standard program can only *add* an AND condition (for example, through a mapped standard tag feeding a non-safety branch of the machine's start logic). It can never override the safety result.
- Dual-channel discrepancy monitoring detects a stuck or shorted channel.
- Feedback monitoring detects a welded contactor.

#### Reaction time

Every safety function has a required safety reaction time, derived from the machine's stopping time and safety distance. A generic decomposition is:

$$T_{reaction} = T_{sensor} + T_{in,filter} + T_{in,connection} + T_{safety\ task} + T_{out,connection} + T_{out,delay} + T_{actuator}$$

[Inference] This is a generic model. Rockwell publishes its own method, including worked formulas for the contributions of the CIP Safety connections and the safety task period in the GuardLogix safety reference manual and the safety reaction time guides. Use those for validation.

**Key Points**

- A shorter safety task period and shorter connection RPIs shorten the reaction time but increase CPU and network load.
- Network delay multipliers and timeout multipliers, if set too aggressively, create nuisance connection faults. If set too generously, they lengthen the reaction time.

#### Safety validation and change control

1. **Verify** that the implementation matches the safety requirements specification (logic, parameters, response time).
2. **Function test** every safety function, including fault reactions, and record the results.
3. **Record the safety signature** after validation, and lock the safety application.
4. **Control changes:** unlock only with authorization, re-validate affected functions and update the signature record.
5. **Device replacement:** when replacing a safety I/O module, follow the manufacturer's procedure for configuration ownership, SNN and node address, and re-validate as required.

**Key Points**

- The safety signature is evidence that the running safety program is the validated one. A signature that changes without a documented change needs investigation.
- Certified hardware and instructions do not make a design safe by themselves. The risk assessment, the architecture and the validation do.

---

### Worked Example: Selecting a Controller for a Packaging Line

**Requirement.** A packaging machine has these characteristics:

| Item | Value |
| --- | --- |
| Digital I/O | 96 inputs, 64 outputs |
| Analog | 8 inputs (4 to 20 mA), 2 outputs |
| Motion | 4 servo axes over EtherNet/IP |
| Safety | 1 E-stop, 2 guard doors, 1 light curtain, safe torque off on the servo drives |
| Networking | Plant network connection, one HMI, one barcode reader over Ethernet |
| Target | Medium cost, single machine, standard IT networking |

**Step 1: Eliminate by requirement.**

- **Micro800** is a poor fit: 160 I/O, four servo axes over a network and integrated safety exceed its intended scope.
- **ControlLogix** would work but is likely over-sized for a single machine unless there are redundancy, very high connection counts or large I/O in the same system.
- **Compact GuardLogix 5380 (with motion)** matches the requirement: integrated safety, Ethernet-based I/O and motion, and a modest size.

**Step 2: Check connection and I/O budget.** A rough estimate for the controller's EtherNet/IP connections:

| Connection consumer | Count |
| --- | --- |
| Distributed I/O adapters (digital, analog) | 4 |
| Safety I/O blocks (CIP Safety connections) | 3 |
| Servo drives (motion) | 4 |
| HMI session(s) | 1 to 2 |
| Barcode reader (explicit messaging or socket) | 1 |
| Spare allowance (about 25 percent) | 3 |
| **Total (approximate)** | **16 to 17** |

[Inference] This is a planning estimate. Verify the actual connection limits of the controller and each communication path in the manufacturer documentation, because the counts depend on the model, firmware, module types and connection types.

**Step 3: Define the task structure.**

| Task | Type | Period | Priority | Contents |
| --- | --- | --- | --- | --- |
| `Motion_Task` | Periodic | Matched to the configured motion coarse update period | High (for example 5) | Motion instructions, axis control |
| `Control_Task` | Periodic | 20 ms | Medium (for example 10) | Machine sequencing, interlocks, AOI calls |
| `Safety_Task` | Safety (periodic) | Chosen from the reaction time calculation | Safety | Safety routines |
| `Background` | Continuous | n/a | Lowest | Diagnostics, HMI data preparation |

[Unverified] The motion coarse update period, supported priorities and task counts depend on the controller, and motion planning has its own timing rules. Follow the motion documentation.

**Step 4: Scale and structure the data in the PLC.**

Analog modules deliver integer counts that must be converted to engineering units. The linear relationship is:

$$y = \frac{y_{max} - y_{min}}{x_{max} - x_{min}}(x - x_{min}) + y_{min}$$

For a 0 to 4.0 bar pressure transmitter with a count range 0 to 32767 (a value that depends on the module's configuration, so verify it):

$$P_{bar} = \frac{Raw}{32767}\cdot 4.0$$

```st
// Periodic task routine: scale once in the controller, publish engineering units
Pressure_Bar := (Pressure_Raw * 4.0) / 32767.0;

// Range and quality check before using the value
IF Pressure_Raw < 0 OR Pressure_Raw > 32767 THEN
    Pressure_Fault := 1;
ELSE
    Pressure_Fault := 0;
END_IF;
```

[Unverified] Real analog modules also report underrange, overrange and wire-break conditions through module status tags. Include those in production code.

**Step 5: Structure the machine with UDTs and AOIs.**

```text
UDT "typeMotor"
   Cmd (Struct)   Start : BOOL,  Stop : BOOL,  Reset : BOOL
   Sts (Struct)   Running : BOOL,  Fault : BOOL,  InterlockOK : BOOL
   Cfg (Struct)   RunWarnTime_s : REAL

Controller-scoped tags:
   Conv1_Motor  : typeMotor
   Conv2_Motor  : typeMotor
   ...
Each conveyor motor is controlled by one AOI instance bound to its own typeMotor tag.
```

**Output**

| Design decision | Result |
| --- | --- |
| Controller | Compact GuardLogix 5380 with motion (model chosen to match memory and axis needs) |
| Safety | CIP Safety I/O and safety routines in the safety task, STO on drives via safety I/O or drive safety option |
| Architecture | One CPU, standard and safety tasks, EtherNet/IP I/O and motion, DLR ring where the devices support it |
| Data model | UDTs per equipment type, AOIs for repeated equipment, scaling in the controller |

---

### Choosing Between the Families

```mermaid
flowchart TD
    A["Start: collect I/O count, motion, safety, network and availability requirements"] --> B{"Small stand-alone machine, simple I/O, no integrated safety needed?"}
    B -- "Yes" --> M["Micro800 family"]
    B -- "No" --> C{"Integrated safety logic in the same CPU required?"}
    C -- "Yes" --> D{"Large I/O, many connections, redundancy or chassis expansion needed?"}
    D -- "Yes" --> GL["GuardLogix 5570 / 5580"]
    D -- "No" --> CGL["Compact GuardLogix"]
    C -- "No" --> E{"Large I/O, many connections, redundancy or chassis expansion needed?"}
    E -- "Yes" --> CL["ControlLogix 5570 / 5580"]
    E -- "No" --> CPL["CompactLogix 5370 / 5380 / 5480"]
```

| Criterion | Micro800 | CompactLogix | ControlLogix | GuardLogix |
| --- | --- | --- | --- | --- |
| Software | CCW | Studio 5000 | Studio 5000 | Studio 5000 |
| Memory model | IEC variables | Logix tags | Logix tags | Logix tags + safety tags |
| Typical I/O scale | Tens of points | Tens to a few hundred points. More with distributed I/O | Hundreds to thousands of points | Same as ControlLogix or Compact variants |
| Motion | Basic pulse-train motion on selected models | Integrated EtherNet/IP motion on selected models | Integrated motion, many axes | Integrated motion on selected models |
| Chassis expandability | Expansion I/O and plug-ins | Local I/O modules plus distributed I/O | Multiple chassis | Same as ControlLogix |
| Redundancy | No | Not typical. [Unverified] Check the current catalog | Yes, with redundancy modules | Safety with redundancy depends on the generation. [Unverified] |
| Integrated safety | No | Compact GuardLogix | GuardLogix | Yes |
| Relative cost | Lowest | Medium | Highest | Higher than the matching standard controller |

**Key Points**

- Select the **smallest platform** that meets today's requirements with a documented margin for I/O, memory, connections and CPU load. Moving up later costs engineering time, especially from Micro800 to Logix.
- Consider the **installed base**, spare-part strategy, available engineering skills and the lifecycle status of the controller generation, not only the technical fit.

---

### Lifecycle and Migration

- **Generations replace each other.** In general, the 5570 and 5370 generations are succeeded by the 5580, 5380 and 5480 generations, and Rockwell publishes lifecycle notices (Active, Active Mature, Discontinued) in its product lifecycle status tools. [Unverified] Check the current status of each catalog number.
- **Within the Logix platform,** migrating a project between controller generations generally means changing the controller type and revision in the project, re-checking the I/O configuration and module profiles, updating firmware, and reviewing instructions that differ in behavior or availability. Rockwell provides migration tools and documentation for these moves. [Unverified] The degree of automation depends on the source and target.
- **From Micro800 to Logix,** the program must be recreated or converted using translation tools or manual re-engineering. Variable names, data types, instructions, scheduling, I/O mapping and communication instructions all differ.
- **From older families (PLC-5, SLC 500, MicroLogix)** the migration usually involves a program conversion utility (for example the Logix Designer import/export converters), re-wiring or I/O replacement kits, and careful testing. [Unverified] Verify the available migration solutions for the specific source hardware.

**Key Points**

- Archive the original project, document the I/O map and test on a spare or simulated system before the cutover.
- Do not assume identical timing behavior. A faster controller can expose race conditions that were hidden by slower execution.

---

### Diagnostics and Troubleshooting

#### Common indicators

| Indicator | Typical meaning |
| --- | --- |
| RUN LED | Controller is running. Solid, flashing or off states have specific meanings by model |
| OK LED | Controller health. Flashing red generally indicates a recoverable fault, and solid red a nonrecoverable fault [Unverified] |
| FORCE LED | One or more forces are active |
| SD LED | Activity or status of the nonvolatile storage |
| Module status LEDs | Per-module health, connection state and fault conditions |

#### Troubleshooting table

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Controller in major fault | Watchdog expired, instruction error (for example array index out of range), I/O connection failure | Read the major fault type and code in controller properties. A watchdog fault is commonly Type 6, Code 1, and an I/O connection fault is commonly Type 3, Code 16 [Unverified]. Check the fault routine and the program for the cause |
| Cannot go online | Wrong communication driver, wrong path, IP conflict, firmware/project revision mismatch, security restrictions | Test with ping, confirm the driver and path in FactoryTalk Linx, compare the controller and project revisions, check FactoryTalk Security permissions |
| Module shows a yellow warning or fault | Connection lost, wrong electronic keying, module not present, network problem | Open module properties, read the fault code, check the cable and keying settings (exact match, compatible or disabled keying) |
| I/O value does not change | Controller in Program mode, module fault, the value is forced, tag is written from another place | Check mode, module status, FORCE LED and use the cross-reference to find all writers of the tag |
| Safety controller faults after replacing a safety module | SNN or node address mismatch, configuration ownership issue | Follow the replacement procedure. Reconfigure the SNN and node address, and re-validate as required |
| Periodic task overlap or watchdog warnings | Execution time longer than the period, too many tasks at similar priorities, heavy communication load | Use the task monitor to read execution time and maximum scan time, lengthen the period, split heavy logic, review priorities |
| Intermittent communication loss | Network congestion, duplicate IP address, low-quality cabling, switch settings, connection resource exhaustion | Check network statistics, IGMP and multicast configuration, cable integrity, and each device's connection counts |
| Micro800 program does not behave after a download | Variable alias or I/O mapping mismatch, scan order, plug-in not detected | Check the variable table aliases, program order and plug-in configuration |

---

### Best Practices and Common Pitfalls

**Best practices**

- Document requirements first: I/O list, motion, safety functions, network, performance and availability.
- Use consistent tag naming and UDTs, and keep a data dictionary shared between controller, HMI and any higher-level system.
- Scale analog values in the controller, and expose engineering units to the HMI and other systems.
- Use periodic tasks with measured execution times for time-critical functions. Keep the continuous task for non-critical background work.
- Decide the RPI, connection and network plan deliberately, with a measured margin.
- Keep logic in AOIs or UDFBs for repeated equipment, and avoid copy-pasted logic with different details.
- Enable and handle fault routines deliberately, and make fault information visible to operators and maintenance.
- Use source and access protection, and apply the manufacturer's security guidance (network segmentation, authentication, least privilege).
- For safety, work from a safety requirements specification, use certified safety instructions and I/O, record the safety signature, lock the safety application and validate every change.
- Maintain matching archives of the project, firmware revisions and configuration.

**Common pitfalls**

- Choosing a controller by I/O count alone and ignoring connection, motion, memory and task-load limits.
- Assuming that a Micro800 program can be dropped into a Logix controller (or the reverse) without rework.
- Reading an input twice in a scan and getting two different values because of asynchronous updates.
- Overwriting a tag from several places in the program (last write wins).
- Using forces as a permanent fix, then forgetting them.
- Setting every RPI to the minimum "for performance", which overloads the network and controller.
- Allowing the standard program to be the only barrier against a hazard, instead of using a safety function.
- Online-editing safety-critical or high-risk logic without process control and testing.
- Replacing a safety I/O module without following the configuration and validation procedure.
- Ignoring lifecycle notices until spare parts are no longer available.

---

### Checkpoints

Answer these before moving on.

1. What are the two software tools, and which families does each program?
2. How does tag-based memory differ from a fixed-address memory model?
3. Why can the value of an input tag change between two reads in the same task execution on a Logix controller?
4. What is the difference between a periodic task and the continuous task, and why does a periodic task have a watchdog?
5. What does a safety signature tell you, and what must be done after changing safety logic?
6. For the packaging line in the worked example, why was Compact GuardLogix chosen over Micro800 and over ControlLogix?

**Checkpoint Answers**

1. Connected Components Workbench (CCW) programs Micro800. Studio 5000 Logix Designer programs CompactLogix, ControlLogix and GuardLogix.
2. In a tag-based model, memory is created by naming tags with data types, and the controller allocates the space. The programmer uses names and structures (UDTs, arrays) rather than fixed file and element addresses.
3. Modules send their data to the controller at their own RPI, and this update is asynchronous to task execution. A task reading the same tag twice can therefore see different values. Copying the input to an internal tag at the start of the routine gives a consistent snapshot.
4. A periodic task runs at a fixed interval. The continuous task runs repeatedly in the background at the lowest priority. The watchdog catches a task that takes too long, because a task that overruns its time budget can no longer meet its timing or fairness guarantees, so the controller raises a major fault.
5. The safety signature identifies the validated safety application. A changed signature shows the safety logic or configuration changed. After a change, the affected safety functions must be re-validated, the new signature recorded and the safety application locked again.
6. Micro800 does not match the I/O, networked motion and integrated safety needs. ControlLogix would exceed the needs of a single machine unless redundancy, very high connection counts or chassis expansion were required. Compact GuardLogix provides integrated safety, EtherNet/IP I/O and motion at a size that fits the machine.

---

**Conclusion**

The Allen-Bradley controller portfolio spans four families that serve different scales and needs. Micro800 covers small, cost-sensitive machines with IEC-style programming in CCW. CompactLogix, ControlLogix and GuardLogix share the Logix engine, with its tag-based memory, task model, asynchronous I/O updates and EtherNet/IP networking, and differ in scale, hardware form and integrated safety. Good selection combines I/O, motion, connection, memory and availability requirements with the safety architecture and the lifecycle status of each generation. Good implementation then relies on the same disciplines in every family: consistent data structures, scaling in the controller, measured task timing, deliberate communication planning, protected change control and, for safety, rigorous validation.

**Related Topics**

- Studio 5000 Logix Designer: project organization, tasks, AOIs, UDTs and online editing
- Logix instruction set: timers, counters, PID, motion, sequencing and string handling
- EtherNet/IP and CIP: implicit and explicit messaging, produced/consumed tags, DLR, IGMP and network design
- CIP Safety: safety network numbers, safety connections and reaction-time calculation
- Safety standards: ISO 13849-1, IEC 62061 and IEC 61508, and safety function validation
- Kinetix servo drives and integrated motion on EtherNet/IP
- PanelView HMI and FactoryTalk View integration with Logix tags
- Redundant ControlLogix systems and availability design
- CIP Security, FactoryTalk Security and industrial cybersecurity (IEC 62443)
- Migration from PLC-5, SLC 500 and MicroLogix to Logix, and between Logix generations
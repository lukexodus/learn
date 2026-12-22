## Studio 5000 Logix Designer Project Structure


**Scope and Version Note**

This reference covers how a Studio 5000 Logix Designer project is organized for CompactLogix, ControlLogix, GuardLogix and Compact GuardLogix controllers: the controller organizer, tasks, programs, routines, tags, data types, Add-On Instructions, I/O configuration, safety content and the project file formats. Menu names, dialog layouts, default values, task and program limits, memory figures and available features vary by Studio 5000 version, controller family and firmware revision. [Unverified] Wherever a specific number, default or menu path is given, confirm it against the Rockwell Automation documentation (Logix 5000 Controllers manuals and the Product Compatibility and Download Center) for your installed version. This material is educational and does not replace the manufacturer's manuals or your site's programming standards.

---

### Prerequisites

Each prerequisite is defined briefly so later sections can build on it.

| Prerequisite | Short refresher |
| --- | --- |
| PLC scan cycle | A PLC repeatedly reads inputs, executes logic and writes outputs. Logix controllers update I/O asynchronously to program execution. |
| Tag-based memory | Memory is created by naming variables (tags) with a data type. There are no fixed file addresses such as `N7:0`. |
| Data types | `BOOL` is 1 bit, `SINT` 8-bit, `INT` 16-bit, `DINT` 32-bit, `REAL` 32-bit float, `STRING` is text. |
| IEC 61131-3 languages | Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST) and Sequential Function Chart (SFC) are the common PLC languages. |
| EtherNet/IP basics | Devices need unique IP addresses in a shared subnet. A controller exchanges cyclic I/O data with I/O modules at a configured update rate. |
| File vs. controller | A project file (`.ACD`) lives on the PC. The controller holds a downloaded copy. They can differ, and online/offline comparison is part of normal practice. |

If any row is unfamiliar, learn it first. The structure described below depends on all six.

---

### Concept: Why Project Structure Matters

**Concrete first.** A packaging machine has a conveyor section, a filler, a capper and a labeler. Two programmers each add logic. One places everything in a single routine of 4,000 rungs, uses tag names such as `Tag1`, `Tag2`, and schedules everything in the continuous task. The other creates one program per machine section, one routine per function, reusable motor logic, and a periodic task for timing-critical work. Six months later, a technician has to find why the capper stops. In the first project this takes hours. In the second it takes minutes.

**Principle.** A Logix project is a hierarchy that separates three concerns:

1. **Scheduling (when code runs):** tasks and their priorities, periods and watchdogs.
2. **Organization (where code lives):** programs and routines.
3. **Data (what code uses):** tags, data types, I/O module tags and Add-On Instructions.

A good structure keeps these concerns aligned with the physical machine and with how people maintain it.

**Key Points**

- The structure affects execution timing, memory use, online-edit safety, diagnosability and reuse, not only readability.
- The structure shown in the Controller Organizer is the one the controller executes. What you see is what runs, in the order it is scheduled.

---

### Project Hierarchy Overview

```text
Controller <name>
 ├─ Controller Tags                    (controller-scoped data)
 ├─ Controller Fault Handler           (optional)
 ├─ Power-Up Handler                   (optional)
 ├─ Tasks
 │   ├─ MainTask (continuous)
 │   │    └─ Scheduled Programs  ──►  MainProgram
 │   │                                  ├─ Program Tags       (program-scoped data)
 │   │                                  ├─ Main Routine       (entry point)
 │   │                                  ├─ Subroutines
 │   │                                  └─ Fault Routine      (optional)
 │   ├─ Periodic tasks
 │   └─ Event tasks
 ├─ Unscheduled Programs               (exist in the project, run only if scheduled)
 ├─ Motion Groups                      (axes, if used)
 ├─ Add-On Instructions
 ├─ Data Types
 │   ├─ User-Defined
 │   ├─ Strings
 │   ├─ Add-On-Defined
 │   └─ Predefined / Module-Defined
 ├─ Trends
 ├─ Logical Model                      (I/O configuration view, newer versions)
 └─ I/O Configuration                  (modules, networks, drives)
```

[Unverified] Folder names and groupings in the Controller Organizer differ between versions, and some folders appear only when relevant (for example Motion Groups, Safety).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 420" width="100%" role="img" aria-label="Logix project hierarchy (svg_diagram)">
<title>Logix Project Hierarchy (svg_diagram)</title>
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">Logix Project Hierarchy (svg_diagram)</text>
<rect x="380" y="45" width="200" height="50" rx="8" fill="#e6f7e6" stroke="#333333" />
<text x="480" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold">Controller</text>
<rect x="30" y="140" width="190" height="50" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="125" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Tasks</text>
<rect x="260" y="140" width="190" height="50" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="355" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Controller Tags</text>
<rect x="490" y="140" width="210" height="50" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="595" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Data Types / AOIs</text>
<rect x="740" y="140" width="190" height="50" rx="8" fill="#f2f2f2" stroke="#666666" />
<text x="835" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">I/O Configuration</text>
<rect x="30" y="235" width="190" height="50" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="125" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Programs</text>
<text x="125" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">scheduled in a task</text>
<rect x="30" y="325" width="190" height="50" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="125" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Routines</text>
<text x="125" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">LD / FBD / ST / SFC</text>
<rect x="260" y="235" width="190" height="50" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="355" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Program Tags</text>
<text x="355" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="10">scope: one program</text>
<line x1="480" y1="95" x2="125" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#pj1)" />
<line x1="480" y1="95" x2="355" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#pj1)" />
<line x1="480" y1="95" x2="595" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#pj1)" />
<line x1="480" y1="95" x2="835" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#pj1)" />
<line x1="125" y1="190" x2="125" y2="235" stroke="#333333" stroke-width="2" marker-end="url(#pj1)" />
<line x1="125" y1="285" x2="125" y2="325" stroke="#333333" stroke-width="2" marker-end="url(#pj1)" />
<line x1="220" y1="260" x2="260" y2="260" stroke="#333333" stroke-width="2" marker-end="url(#pj1)" />
<text x="640" y="260" font-family="Arial, sans-serif" font-size="12">Tasks schedule programs.</text>
<text x="640" y="282" font-family="Arial, sans-serif" font-size="12">Programs contain routines and program tags.</text>
<text x="640" y="304" font-family="Arial, sans-serif" font-size="12">Controller tags and data types are visible</text>
<text x="640" y="322" font-family="Arial, sans-serif" font-size="12">to every program in the project.</text>
</svg>

---

### The Controller Level

The controller object holds settings that apply to the whole project.

| Setting group | Examples | Why it matters |
| --- | --- | --- |
| General | Controller name, type, chassis type and slot (ControlLogix), description | Name and slot must match the real hardware for a download and for the I/O path |
| Date/Time | Time zone, clock synchronization (CST master or NTP/PTP on supported controllers) | Alarm and log time stamps, coordinated motion |
| Advanced | System overhead time slice, memory reservations, serial number matching, "Match Project to Controller" | Communications share of CPU time, safety against loading onto the wrong controller |
| Security | Source protection, FactoryTalk Security authorization, CIP Security settings | Access and change control |
| Major Faults / Minor Faults | Fault type, code and information, when each occurred | First place to look in a fault |
| Nonvolatile Memory | Load image and load mode (on power-up, on corrupt memory) | What happens after a power cycle or battery-less restart |
| Safety (GuardLogix) | Safety application, safety signature, safety lock | Certified safety content control |

[Unverified] Tab names, available options and defaults vary by controller family and software version.

**Key Points**

- The **controller name** and the **project revision** are visible online and appear in many diagnostics. Use meaningful, controlled names.
- The **major revision** of the project must match the controller firmware's major revision before a download can occur. A project at v33 requires v33 firmware. [Unverified] The supported combinations are listed in the compatibility matrix.
- **Controller Fault Handler** and **Power-Up Handler** are optional special routines. The fault handler can respond to a major fault (for example clear a recoverable fault), and the power-up handler runs when the controller powers up in run mode. Use them deliberately, because a fault handler that clears every fault hides real problems. [Unverified] Availability of the Power-Up Handler varies by controller generation.

---

### Tasks: Scheduling

A **task** decides when its scheduled programs execute. Every project needs at least one scheduled program in at least one task to run any logic.

#### Task types

| Task type | Trigger | Typical use |
| --- | --- | --- |
| Continuous | Runs again as soon as it finishes, at the lowest priority, whenever higher-priority tasks are idle | General sequencing, background work. Only one per controller |
| Periodic | A fixed time interval | PID, filtering, motion-related logic, anything requiring consistent timing |
| Event | A trigger such as an instruction (EVENT instruction), a consumed tag, an axis event or a module input event | Immediate response to a specific occurrence |

#### Task properties

| Property | Meaning |
| --- | --- |
| Priority | 1 (highest) to 15 (lowest). A higher-priority task preempts a lower-priority one |
| Period (periodic) | Time between task starts |
| Watchdog | Maximum allowed time from task start to finish. Exceeding it raises a major fault |
| Inhibit Task | Prevents the task from executing |
| Disable Automatic Output Processing To Reduce Task Overhead | Advanced setting for specific tuning (availability depends on the version) |

[Unverified] Typical defaults for a new periodic task are priority 10, period 10 ms and watchdog 500 ms. Supported task counts (commonly up to 32 on higher-end controllers, fewer on smaller ones) and the number of programs per task depend on the controller.

#### Utilization check

For periodic tasks on a single-processor view, a first-estimate load indicator is:

$$U = \sum_{i} \frac{C_i}{T_i}$$

where $C_i$ is the worst-case execution time of task $i$ and $T_i$ is its period. [Inference] This is a simplified estimate that ignores the system overhead time slice, communication processing, motion planning and multi-core distribution on newer controllers. Measure actual execution times in the task monitor (Controller Properties, Task Monitor) rather than relying on the estimate.

#### Task priority and preemption

```mermaid
gantt
    title Task execution over time (concept, not to scale)
    dateFormat  X
    axisFormat  %s
    section Periodic Task P5 (high)
    Run 1 :a1, 0, 2
    Run 2 :a2, 10, 12
    section Periodic Task P10 (medium)
    Run 1 :b1, 2, 6
    Run 2 :b2, 12, 16
    section Continuous Task P15 (low)
    Scan A :c1, 6, 10
    Scan A resumes :c2, 16, 20
```

The higher-priority task interrupts the lower-priority ones at its period. The continuous task uses whatever time remains.

**Key Points**

- **Use periodic tasks for timing-sensitive logic** and keep the continuous task for non-critical work.
- **Do not give every task the highest priority.** Priority only has meaning in relation to others.
- A periodic task that does not finish before its next trigger produces an **overlap**, which the controller counts and which signals that the period is too short for the work.
- The **system overhead time slice** reserves a percentage of time for communications and background services, mainly while the continuous task runs. [Unverified] A common default is 20 percent. Raising communication load lengthens the continuous task scan.
- **Event tasks** need a clearly defined trigger and a bounded execution time. A trigger that fires too often can starve lower-priority tasks.

---

### Programs

A **program** is a container for routines and program-scoped tags. It is the main unit of logical organization.

| Aspect | Description |
| --- | --- |
| Scheduling | A program must be scheduled in a task to run. Programs in the **Unscheduled Programs** folder exist but do not execute |
| Order | Within a task, programs run in the order listed. The order can be changed by drag and drop |
| Main routine | Each program designates one routine as the **Main Routine**, which the controller calls when the program runs |
| Fault routine | Optional routine that runs if a program-level instruction fault occurs |
| Program tags | Tags visible only to routines in that program |
| Parameters (newer versions) | Program parameters are a structured interface for passing data in and out, with connections to other programs' parameters. [Unverified] Available from a specific software version and controller firmware onward |
| Inhibit | Prevents execution of a program |

**Program organization strategies.**

| Strategy | Programs correspond to | Good for |
| --- | --- | --- |
| By machine area | `Infeed`, `Filler`, `Capper`, `Labeler`, `Outfeed` | Single machines with distinct physical sections |
| By function | `Safety_Handling`, `Motion`, `Alarms`, `HMI_Interface` | Cross-cutting concerns |
| By equipment type | `Conveyors`, `Pumps`, `Valves` | Large systems with many repeated devices |
| Hybrid | Area programs plus shared function programs | Most real projects |

**Key Points**

- Program-scoped tags allow the **same tag name in different programs**. A `Conveyor` program and a `Pump` program can each have a tag called `Fault` without conflict.
- **Parameters versus controller tags.** Parameters (where supported) make interfaces between programs explicit, which makes reuse and review easier than scattering controller tags.
- An **unscheduled program** is useful for staging code, keeping reference copies, or for logic called by a JSR-like mechanism. [Unverified] Programs in the unscheduled state cannot be called directly. They hold content that a task will schedule later. Check the manual for how scheduled and unscheduled programs interact.

---

### Routines

A **routine** holds the executable logic.

#### Routine languages

| Language | Style | Typical use |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical contacts and coils | Discrete interlocks, simple sequencing, troubleshooting-friendly logic |
| Function Block Diagram (FBD) | Graphical blocks connected by wires | Analog processing, PID, signal flow |
| Structured Text (ST) | Text with IF, CASE, FOR, WHILE | Calculations, arrays, string handling, algorithms |
| Sequential Function Chart (SFC) | Steps, transitions and actions | Sequential processes and batch-like sequences |

[Unverified] Safety routines in the safety task support Ladder and Function Block Diagram only, using safety instructions. Confirm the language options for your controller.

#### Routine types and calls

| Routine role | Description |
| --- | --- |
| Main Routine | Called automatically when the program runs. It usually calls subroutines |
| Subroutine | Called with `JSR` (Jump to Subroutine), which can pass input and return parameters |
| Fault Routine | Runs when the program causes an instruction-level fault |
| Add-On Instruction logic | The code body of an AOI, which is a routine-like unit with a defined interface |

**Example: Typical Main Routine in Ladder (textual description)**

```text
Program "Filler"
  MainRoutine
    Rung 0: JSR  R_Inputs      // copy and condition inputs
    Rung 1: JSR  R_Interlocks  // compute permissives
    Rung 2: JSR  R_Sequence    // state machine
    Rung 3: JSR  R_Motors      // call motor AOIs
    Rung 4: JSR  R_Outputs     // map results to outputs
    Rung 5: JSR  R_Alarms      // alarm word generation
```

Ordering by **inputs, logic, outputs** is a common convention and gives a consistent snapshot of inputs for the rest of the program.

**Example: Input snapshot routine (Structured Text)**

```st
// R_Inputs: copy asynchronously updated I/O into program tags once per scan
Start_PB    := Local:2:I.Data.0;
Stop_OK     := Local:2:I.Data.1;
Door_Closed := Local:2:I.Data.2;
Level_Raw   := Local:4:I.Ch0Data;
```

The I/O module tags are updated by the modules at their requested packet interval, independently of the task. Copying them at the start of the program gives the later routines one consistent value for each signal during that execution. [Unverified] Whether an extra copy is justified depends on the application. It uses a little memory and execution time, and it can be omitted for signals where consistency is unimportant.

**Key Points**

- **Keep routines small and single-purpose.** A routine that does one function is easier to review, test and reuse.
- **JSR parameters** (`Input Parameter`, `Return Parameter`) allow passing values to a subroutine. Using them is optional. Many programs communicate through tags instead.
- **Online edits are per routine and per rung.** A smaller routine limits the blast radius of an edit. A single massive routine makes online edit review harder.
- **Do not write the same output tag from several routines** or several rungs. The last write in the scan wins, which makes behavior hard to predict. Use one location, or an explicit arbitration.

---

### Tags and Scope

A **tag** is a named memory location. The Controller Organizer and the Tag Editor show tags in two scopes.

| Scope | Visible to | Typical content |
| --- | --- | --- |
| Controller | All programs, produced/consumed connections, HMI and external systems that browse the controller | I/O mapped tags, HMI interface tags, data shared among programs, produced/consumed tags |
| Program | Routines inside one program only | Internal state, temporary values, program-specific data |

#### Tag attributes

| Attribute | Meaning |
| --- | --- |
| Name | Case-insensitive identifier. Up to 40 characters, letters, digits and underscores, starting with a letter or underscore, with no consecutive or trailing underscores [Unverified] |
| Data type | Basic, structure, array, or module-defined |
| Style | Display radix: Decimal, Hex, Binary, Float |
| Tag type | **Base**, **Alias**, **Produced**, **Consumed** |
| External Access | Read/Write, Read Only or None, which controls access by HMI and other external clients |
| Constant | Marks the tag as unwritable by logic (useful for configuration values). [Unverified] Available in newer versions |
| Description | Free text, shown in the editor and in many cross-reference views |
| Usage (parameters and AOI) | Input, Output, InOut, Local |

#### Tag types

| Tag type | Description |
| --- | --- |
| Base | Normal tag that owns its memory |
| Alias | Another name for an existing tag, or a member or a bit of it. Commonly used to give meaningful names to I/O bits (for example `Start_PB` aliasing `Local:2:I.Data.0`) |
| Produced | A tag the controller sends to other controllers |
| Consumed | A tag received from a producing controller. It needs a connection to the producer |

#### Data types in a project

| Category | Examples |
| --- | --- |
| Atomic (predefined) | `BOOL`, `SINT`, `INT`, `DINT`, `LINT`, `REAL`, `LREAL` [Unverified] |
| Predefined structures | `TIMER`, `COUNTER`, `CONTROL`, `MESSAGE`, `PID`, `AXIS_...`, `MOTION_INSTRUCTION` |
| Module-defined | Generated for each I/O module in the I/O configuration (for example the structure behind `Local:2:I`) |
| User-defined (UDT) | Structures you design |
| String | `STRING` (82 characters by default) and custom string types of different lengths |
| Add-On-Defined | Types created by Add-On Instructions |

**Example: A UDT for a motor**

| Member | Type | Purpose |
| --- | --- | --- |
| `Cmd.Start` | BOOL | Start request |
| `Cmd.Stop` | BOOL | Stop request |
| `Cmd.Reset` | BOOL | Fault reset request |
| `Sts.Running` | BOOL | Running feedback |
| `Sts.Fault` | BOOL | Fault state |
| `Cfg.RunTimeout_ms` | DINT | Feedback timeout |
| `Cfg.Name` | STRING | Display name |

Each motor is one tag of this type, such as `Conv1_Motor : typeMotor`. Changing the UDT updates all instances.

**Key Points**

- **Use `DINT` for most integers.** [Unverified] Logix controllers are generally optimized for 32-bit operations, and smaller integers can use more memory than expected or cost more time in mixed-type math.
- **UDT members are packed on 32-bit boundaries** and the order and type of members affect memory use and layout. A change to a UDT used by a produced/consumed tag, an HMI or an AOI interface needs to be coordinated with every user of that structure.
- **Arrays** can have up to three dimensions. Indexes are zero-based, and an out-of-range index causes a major fault when it is evaluated at runtime. Validate indexes before use. [Unverified] Some versions offer optional features that reduce this risk, so check the documentation.
- **External Access** is a security-relevant attribute. Tags set to `None` are not visible to HMIs and other clients that browse symbolically.
- **Alias tags** do not add memory, but they add a name. An alias to an I/O bit lets the program use meaningful names while the mapping to hardware is in one place.

#### Naming and structure conventions

| Practice | Example |
| --- | --- |
| Area_Equipment_Signal pattern | `Filler_Pump1_Running` |
| Prefix for data type or role | `typeMotor` for UDTs, `aoi_Motor` for AOIs, `Cmd_`, `Sts_`, `Cfg_` for members |
| Consistent units in names | `Tank1_Level_m`, `Flow_lpm` |
| No reuse of one name with different meaning in different scopes | Avoid a program tag that has the same name as a controller tag |

If a program tag and a controller tag share a name, the program tag takes precedence inside that program, which can cause silent misreading. [Unverified] Confirm how your version displays and resolves this case.

---

### I/O Configuration

The **I/O Configuration** folder describes the hardware the controller communicates with.

#### Contents

| Item | Description |
| --- | --- |
| Local backplane or local I/O | Modules in the controller's chassis (ControlLogix) or local I/O to the right of CompactLogix |
| Communication modules | EtherNet/IP bridges, ControlNet and DeviceNet scanners |
| Remote adapters | Adapters for distributed I/O (POINT I/O, Compact 5000 I/O adapters, Flex) |
| Drives and devices | Kinetix and PowerFlex drives, ArmorBlock, third-party devices through EDS or Add-On Profiles |
| Safety I/O | Guard I/O modules, with SNN and node address |

#### Module properties

| Property | Meaning |
| --- | --- |
| Name | Defines the module tag prefix (for example `Rack1_Slot2` makes `Rack1_Slot2:I.Data`) |
| Electronic Keying | **Exact Match**, **Compatible Module** or **Disable Keying**. Controls what the controller accepts as the physical module |
| Requested Packet Interval (RPI) | Rate at which the module and controller exchange data |
| Connection type | Data, Listen Only, Input Only, and others, which determines ownership of the data |
| Module-defined data type | Structure of the module's input, output and configuration tags |
| Inhibit / Major fault on connection failure | Whether a lost connection causes a major fault in the controller |
| Configuration | Channel ranges, filters, fault states (for example output state on communication failure) |

**Key Points**

- **Name the module after its function and location**, because the name becomes part of every tag path.
- **Electronic keying** prevents the wrong hardware from being accepted. Disabling keying is risky and should be a deliberate decision. [Unverified] Exact Match is generally preferred where regulatory or quality requirements apply, because Compatible Module can accept a different revision.
- **RPI** affects response time, network load and CPU load. A very small RPI on many modules can overload the controller or the network. Set it from the application need.
- **Major fault on connection failure** is a design choice. For a process where losing an I/O module must stop the controller, it can be enabled. In other cases, the program should detect and handle the loss through module status tags and keep the rest of the system under control.
- Per-module **fault and program states** for outputs (hold last state, go to a defined value) determine behavior when the controller goes to Program mode or loses communication. Define them from the risk assessment.

**Response time estimate.** For an input-to-output action in a periodic task:

$$T_{resp,max} \approx T_{in,filter} + RPI_{in} + T_{task} + RPI_{out} + T_{out,delay}$$

[Inference] This is a general approximation. Backplane or network delays and controller loading add to it, so use the manufacturer's timing documentation for critical applications.

---

### Add-On Instructions and Data Types

**Add-On Instructions (AOIs)** are user-defined instructions with a defined interface and encapsulated logic.

| Element | Description |
| --- | --- |
| Parameters | Inputs, outputs and InOut parameters. Input and Output parameters are copied. InOut parameters are references. `Required` and `Visible` flags control whether they appear on the instruction face |
| Local tags | Internal memory that persists in the instruction's data structure |
| Logic | One or more routines. The `Logic` routine runs on normal execution. `Prescan` and `EnableInFalse` routines handle initialization and the disabled state |
| Revision and signature | Revision number, edit history, optional signature and source protection |
| Instruction help | Text displayed in the editor's help |

**Example: Motor AOI interface**

| Parameter | Usage | Type | Description |
| --- | --- | --- | --- |
| `Cmd_Start` | Input | BOOL | Start request |
| `Cmd_Stop` | Input | BOOL | Stop request |
| `Interlock_OK` | Input | BOOL | Process permissive |
| `Feedback` | Input | BOOL | Contactor auxiliary |
| `Run_Out` | Output | BOOL | Output to contactor |
| `Sts_Fault` | Output | BOOL | Commanded, no feedback |
| `Run_Latch` | Local | BOOL | Internal memory |

```st
// Logic routine of the AOI
IF Cmd_Stop OR NOT Interlock_OK THEN
    Run_Latch := 0;
ELSIF Cmd_Start THEN
    Run_Latch := 1;
END_IF;

Run_Out   := Run_Latch;
Sts_Fault := Run_Latch AND NOT Feedback;
```

Each use of the AOI is called with its own tag of the AOI's data type, so state is kept per instance.

**Key Points**

- **Define the interface once, call many times.** A fix in the AOI definition updates every call, which supports consistent behavior and lowers engineering time.
- **Changing an AOI's interface** can break existing calls. Plan interface changes, and use revision control.
- **Source protection** and **signatures** help protect certified or delivered code. They also limit troubleshooting, so agree on the policy with the end user.
- AOIs are part of the project file and are included in a download. Large numbers of AOI instances increase memory use and compile time.

---

### Motion Groups and Other Folders

| Folder | Content |
| --- | --- |
| Motion Groups | A motion group schedules axis updates, and each axis is assigned to one group. The coarse update period of the group drives the motion planner. [Unverified] Details differ for integrated motion on EtherNet/IP versus other axis types |
| Trends | Controller-based trend definitions for troubleshooting |
| Logical Model | A view of the I/O configuration and project structure that groups by logical function. [Unverified] Available in newer software versions only |
| Safety (GuardLogix) | Safety task, safety programs, safety tags and safety signature |

**Key Points**

- The motion group's coarse update period must be chosen along with the task structure. Heavy logic in a higher-priority task can disturb motion planning.
- Many versions add **Alarms and Events** (controller-based alarm instructions) and **Add-On Graphics** or **Faceplate** content as part of the project. [Unverified] Their availability depends on the software and firmware versions.

---

### Safety Content in the Project Structure (GuardLogix)

A GuardLogix project contains the standard structure above, plus these elements:

| Element | Description |
| --- | --- |
| Safety task | A periodic task dedicated to safety. One per controller, with its own period, priority and watchdog |
| Safety programs and routines | Safety logic written in Ladder or Function Block Diagram with certified safety instructions |
| Safety tags | Tags stored in safety memory. Only safety logic writes them. Standard logic can read them through safety tag mapping |
| Safety I/O | Guard I/O modules configured with safety network numbers (SNN) and node addresses |
| Safety signature | A value identifying the safety application. Changing safety logic or configuration changes it |
| Safety lock | Prevents changes to the safety application until it is unlocked, optionally with a password |

```text
Controller (GuardLogix)
 ├─ Tasks
 │   ├─ MainTask (continuous)           → standard programs
 │   ├─ Periodic tasks                  → standard programs
 │   └─ SafetyTask (periodic, safety)   → safety program(s)
 │        └─ SafetyProgram
 │             ├─ Safety Tags
 │             └─ Safety Routines (LD / FBD, safety instructions)
 └─ I/O Configuration
      ├─ Standard I/O
      └─ Guard I/O (SNN, node address)
```

**Key Points**

- **Do not mix safety and standard concerns.** Keep safety logic in the safety task, and keep operational logic in standard tasks. A standard value can be used to *add* conditions to non-safety behavior, and it must never be the only barrier against a hazard.
- **Record the safety signature** after validation, lock the application, and investigate any change in the signature that is not documented.
- **Plan safety task timing** from the safety reaction time calculation. [Unverified] The safety task period and the safety connection settings feed the reaction time, and the manufacturer's safety reference manual gives the method.

---

### Worked Example: Building a Project Skeleton

**Requirement.** Create the structure for a packaging machine with an infeed conveyor, a filler with a servo axis, and a capper. It has an HMI, one timing-critical filler sequence (5 ms resolution), and standard diagnostics.

#### Step 1: Define the task plan

| Task | Type | Period | Priority | Scheduled programs |
| --- | --- | --- | --- | --- |
| `Motion_Task` | Periodic | Aligned with the motion group coarse update | 5 | `Filler_Motion` |
| `Control_Task` | Periodic | 20 ms | 10 | `Infeed`, `Filler`, `Capper`, `Alarms` |
| `MainTask` | Continuous | n/a | 15 | `Diagnostics`, `HMI_Interface` |

[Unverified] Task counts, priorities and supported periods depend on the controller. The motion planner has its own timing rules, so check the motion documentation.

#### Step 2: Define the programs and routines

```text
Control_Task
 ├─ Infeed
 │   ├─ MainRoutine      (calls the routines below)
 │   ├─ R_Inputs
 │   ├─ R_Interlocks
 │   ├─ R_Motors
 │   └─ R_Outputs
 ├─ Filler
 │   ├─ MainRoutine
 │   ├─ R_Inputs, R_Sequence, R_Motors, R_Outputs
 └─ Capper
     └─ ...
Motion_Task
 └─ Filler_Motion
     ├─ MainRoutine
     └─ R_AxisControl
MainTask
 ├─ Diagnostics
 └─ HMI_Interface
```

#### Step 3: Define the shared data

| Controller-scoped tag | Type | Purpose |
| --- | --- | --- |
| `Infeed_Motor` | `typeMotor` | Interface for the infeed conveyor motor |
| `Filler_Pump` | `typeMotor` | Interface for the filler pump |
| `Machine` | `typeMachine` | Overall machine mode, status, counters, shared with the HMI |
| `Alarms` | `typeAlarmWords` | Alarm bit words for HMI and logging |

Program-scoped tags hold internal sequence state, timers and temporary values.

#### Step 4: Define the I/O configuration

| Module name | Type | Location | RPI | Keying |
| --- | --- | --- | --- | --- |
| `Local_DI` | Digital input | Local slot 2 | 20 ms | Exact Match |
| `Local_DO` | Digital output | Local slot 3 | 20 ms | Exact Match |
| `Remote_Rack1` | Remote I/O adapter | EtherNet/IP | 20 ms | Exact Match |
| `Filler_Servo` | Servo drive | EtherNet/IP | Per motion setup | Exact Match |

[Unverified] RPI values are examples. Select them from the response requirement and the network and CPU budget.

#### Step 5: Add aliases and the input snapshot

```st
// Alias tags, defined in the tag editor (not code):
//   Infeed_Start_PB    alias of  Local_DI:I.Data.0
//   Infeed_Stop_OK     alias of  Local_DI:I.Data.1
//   Infeed_Motor_FB    alias of  Local_DI:I.Data.2

// R_Inputs: snapshot once per scan
Infeed_Motor.Cmd.Start := Infeed_Start_PB;
```

[Unverified] A momentary physical pushbutton copied directly into a command is shown for illustration. A real design usually adds edge detection, mode logic and interlock checks.

#### Step 6: Compile, download and verify

1. **Verify the project** (Logic > Verify Controller). Resolve errors and review warnings.
2. **Check revisions.** The project major revision must match the controller firmware.
3. **Download** with the controller in Program mode, and confirm the controller name and slot.
4. **Go to Run mode**, and open the Task Monitor to read execution time and overlap counts.
5. **Review faults.** Check the Major and Minor Faults tabs in controller properties.
6. **Save and archive** the project with a revision note.

**Output**

| Check | Expected result |
| --- | --- |
| Verify | No errors. Warnings reviewed |
| Task monitor | `Control_Task` execution time clearly below its 20 ms period, no overlaps |
| I/O modules | All modules show a healthy state, no connection faults |
| Faults | No major faults. Minor faults explained or cleared |
| Archive | Project saved with the revision and a change note |

---

### Project File Formats and Version Control

| Format | Extension | Description |
| --- | --- | --- |
| Project file | `.ACD` | Binary Logix Designer project. Includes logic, tags, configuration and (if saved) online data |
| Export (XML) | `.L5X` | Text/XML export of the whole project or parts. Suitable for diffing, scripted edits and exchanging components |
| Component export | `.L5X` | Programs, routines, AOIs, UDTs and tags can be exported and imported individually |
| Tag export | `.L5K` | Older text format. [Unverified] Largely superseded by `.L5X` |
| Partial files and libraries | `.L5X`, `.L5K` | Reusable content, such as AOIs and UDTs |

**Key Points**

- **Use `.L5X` for review and version control.** Because it is text, a version control system can show what changed, while an `.ACD` file is opaque. [Unverified] Even in `.L5X`, a small logical change can produce a large textual diff, so use tooling or review conventions that fit your process.
- **Compare online to offline.** Use the compare tools to confirm that the controller's program matches your archive before and after a change. Rockwell's compare capability and FactoryTalk AssetCentre offer this as well. [Unverified] Features depend on the products you own.
- **Importing components** can overwrite existing definitions, such as UDTs and AOIs. Check the import dialog's options (for example, "Use existing" or "Overwrite"), because replacing a UDT that is in use has consequences in logic and HMI.
- **Project documentation.** Descriptions on tags, rungs and routines are stored in the project and can be exported with the project for review. Keep them current.
- **Nonvolatile storage.** On controllers that support it, a copy of the project can be stored on removable or internal flash media to recover after power loss or to duplicate machines. [Unverified] Behavior (load on power-up, load on corrupt memory) is configurable and differs by controller.

---

### Online Editing and Change Management

| Practice | Why |
| --- | --- |
| Test online edits on a simulated or spare system first | A mistake in a running controller can change process behavior immediately after acceptance |
| Use the pending edit workflow (**Accept**, **Test**, **Assemble**, **Cancel**) deliberately | Edits are applied in steps, and a change in test mode can still affect outputs. [Unverified] The exact workflow varies by version |
| Keep forced values visible and temporary | A force overrides logic and can bypass interlocks. The FORCE LED shows that forces are active |
| Record every change | Date, author, reason, project revision and the result of testing |
| Protect critical code | Source protection, controller security and role-based permissions |
| Re-archive after the change | The offline project must stay identical to the running one |

**Key Points**

- An online edit that adds a new tag or changes a data type can cause a memory allocation. [Unverified] Some changes cannot be made online, or need a download.
- In a safety application, unlock, change and re-validate according to the safety procedure, and record the new safety signature.

---

### Troubleshooting Project Structure Problems

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Logic is not running | Program not scheduled, task inhibited, program inhibited, controller in Program mode | Check the Controller Organizer: the program should be under a task. Check inhibit flags and the mode |
| Periodic task overlaps | Execution time longer than period, higher-priority tasks consuming time | Task Monitor: read execution and maximum times. Lengthen the period, simplify logic or change priorities |
| Watchdog major fault | A task did not finish within its watchdog time (for example an endless loop in ST, or heavy preemption) | Read the fault type and code. [Unverified] A watchdog fault is commonly Type 6, Code 1. Inspect loops and task loading |
| Major fault from an instruction | Array index out of range, divide by zero, invalid parameter, JSR to a missing routine | Read fault type and code. Use the fault routine or the Controller Fault Handler to investigate. Fix the logic |
| Cannot download | Revision mismatch, wrong controller type or slot, security, project open in another session | Compare the project and firmware major revisions. Check the controller path and security permissions |
| Tag not visible to the HMI | External Access set to None, tag is program scope without a path, wrong controller path | Check External Access and the tag's scope. Use the correct HMI path syntax |
| Value overwritten unexpectedly | Same tag written in several rungs or routines | Use Cross Reference to list all writers. Consolidate the write |
| Module fault or yellow warning | Connection lost, keying mismatch, RPI too fast, network problem | Open module properties, read the fault code, check the cable and keying settings |
| UDT or AOI change breaks the project | Interface changed, other users of the type not updated | Review all usages with Cross Reference and the import options. Version the change |
| Program differs from the archive | Unrecorded online edit, wrong file used | Compare online to offline. Establish change control |

**Useful tools in Studio 5000.**

| Tool | Use |
| --- | --- |
| Cross Reference | Find where a tag or element is read and written |
| Task Monitor | Execution time, maximum time, overlaps, rate |
| Controller Properties (Major / Minor Faults) | Fault type, code and description |
| Compare | Online versus offline comparison |
| Find / Replace | Search and replace tags and text across the project |
| Logic Analyzer or Trends | Observe signal behavior over time |
| Verify | Compile check before download |

---

### Best Practices and Common Pitfalls

**Best practices**

- Plan the structure **before writing logic**: tasks, programs, routines, data types, naming, I/O map and interfaces.
- Map **programs to the machine's physical or functional sections**, and keep routines small and single-purpose.
- Use **periodic tasks with measured execution times** for timing-sensitive logic. Keep the continuous task for non-critical work.
- Keep **controller-scoped tags minimal and deliberate**. Use program tags and parameters for internal data.
- Define **UDTs and AOIs for repeated equipment** and treat their interfaces as controlled documents.
- Use **aliases** to connect meaningful names to I/O, and document the mapping.
- Follow a **naming convention** and write descriptions, especially for interface tags and rungs.
- Set **External Access** deliberately, and apply controller security and source protection according to the site policy.
- Set **RPI, keying and fault behavior** for each module from the requirement.
- Archive the project (`.ACD` and `.L5X`), the firmware revision and the configuration with every release.
- For safety, keep **safety logic in the safety task**, record the safety signature, lock the application and re-validate changes.

**Common pitfalls**

- Putting all logic into one program or one routine, which hurts readability, online editing and reuse.
- Leaving programs in the Unscheduled folder and wondering why the logic does not run.
- Giving every periodic task a short period and high priority, which starves lower-priority tasks and the communication services.
- Using controller scope for everything, which causes name collisions and hidden dependencies.
- Changing a UDT or AOI interface without checking all users, including HMI and produced/consumed tags.
- Writing the same output from several places.
- Relying on forces and unrecorded online edits as permanent solutions.
- Setting every module's RPI to the minimum value without a budget.
- Allowing the standard program to be the only protection against a hazard, instead of using a safety function.
- Forgetting that a project's major revision must match the controller firmware.

---

### Checkpoints

Answer these before moving on.

1. What are the three kinds of tasks, and which one can exist only once per controller?
2. What must be true for a program's logic to execute?
3. What is the difference between controller-scoped and program-scoped tags, and when would you choose each?
4. Why can two programs each have a tag named `Fault` without conflict?
5. What does the watchdog of a task protect against, and what happens when it expires?
6. Why is `.L5X` often preferred over `.ACD` for review and version control?
7. In a GuardLogix project, where does safety logic belong, and what does a changed safety signature indicate?

**Checkpoint Answers**

1. The task types are continuous, periodic and event. Only one continuous task can exist per controller.
2. The program must be scheduled in a task, the task and program must not be inhibited, and the controller must be in Run mode. Programs in the Unscheduled folder do not run.
3. A controller-scoped tag is visible to all programs, to produced/consumed connections and to HMIs. A program-scoped tag is visible only inside its own program. Use controller scope for data that must be shared (HMI interfaces, cross-program signals) and program scope for internal data, to avoid name collisions and hidden dependencies.
4. Program-scoped tags live inside their program's namespace, so the same name can be used in different programs, and each refers to a different memory location.
5. The watchdog catches a task that takes too long to finish, for example because of an endless loop or heavy preemption. When it expires, the controller raises a major fault.
6. `.L5X` is a text (XML) format, so a version control system can show which parts changed and tools can script edits. `.ACD` is a binary file and does not show a readable difference.
7. Safety logic belongs in the safety task, in safety programs and routines that use safety tags and certified safety instructions. A changed safety signature shows that the safety application or its configuration changed, so the change must be authorized, the affected functions re-validated and the new signature recorded.

---

**Conclusion**

A Studio 5000 Logix Designer project is a hierarchy that separates when code runs (tasks), where it lives (programs and routines) and what it uses (tags, data types, AOIs and I/O configuration). Good structure maps programs to the machine, keeps routines small, uses periodic tasks for timing-sensitive work, limits shared data to deliberate controller-scoped tags, reuses logic through UDTs and AOIs, and sets I/O, security and safety attributes from the requirements. Structure is reinforced by disciplined change management: matching firmware revisions, archives in `.ACD` and `.L5X`, online-to-offline comparison, measured task timing and, for GuardLogix, a recorded and locked safety signature.

**Related Topics**

- Logix tag database design, UDT versioning and naming standards
- Add-On Instruction design, testing and library management
- Task design and timing analysis with the Task Monitor
- Program parameters and structured program interfaces
- EtherNet/IP I/O configuration, RPI planning and connection budgeting
- Integrated motion and motion group configuration
- Safety application design with GuardLogix, safety signatures and validation
- Online editing procedures and change management with FactoryTalk AssetCentre
- Source control for `.L5X` files and automated project checks
- Logix controller security: FactoryTalk Security, CIP Security and source protection
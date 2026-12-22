## Omron Sysmac Studio with NX and NJ Controllers


### Overview

**Sysmac Studio** is Omron's integrated development environment (IDE) for the Sysmac automation platform. It configures, programs, simulates, debugs, and maintains the **NX-series** and **NJ-series** Machine Automation Controllers, along with their EtherCAT slaves, safety devices, servo drives, and HMIs. Programs are variable-based and follow IEC 61131-3 conventions, and motion is programmed with PLCopen-style function blocks.

Omron describes the platform as one software package that covers logic, motion, safety, robotics, vision, information, visualization, and networking, with built-in EtherCAT and EtherNet/IP on the controller. The Standard Edition provides setting, programming, debugging, and maintenance for the NJ/NX CPU Units, the NY-series Industrial PC, EtherCAT slaves, and HMIs. [omron](https://www.ia.omron.com/products/family/3436/)[vanegmond](https://images.vanegmond.nl/b0f8dc02-c353-402c-91bc-d052e33f0097/6984932)

**Key Points**

- NX and NJ controllers share one IDE and one programming model. Differences are in performance, size, built-in I/O, option boards, and available features.
- Memory is **variable-based**. Programmers declare named, typed variables, and the controller allocates the memory. Fixed-address memory areas exist only for CJ-series unit compatibility on some models.
- The **EtherCAT master is built into** the controller, and the same network carries I/O, servo drives, and other slaves. Motion runs as part of the primary periodic task.
- Motion uses PLCopen-based function blocks (`MC_Power`, `MC_MoveAbsolute`, and others) and axis variables defined in Motion Control Setup.
- Firmware versions, Sysmac Studio versions, and project unit versions are linked. The supported combinations change with releases, so confirm them in Omron's release notes.
- Statements about specific limits, feature availability, and syntax details vary by controller model and version. Confirm them in the current Omron manuals.

---

### The Controller Families

#### Family Overview

Omron positions the NX1P as the entry point for task-level control, the NX102 for machine control, the NX502 for line control, and the NX701 for factory-level control. The families share compatible I/O and use the same IDE, with backward compatibility as standard. The NJ101 targets simple machines, and the NX502 supports up to ten EtherNet/IP networks, which suits large systems. [omron](https://assets.omron.com/m/6593086d2acc3dd8/original/Sysmac-Family-Brochure.pdf)[omron](https://www.ia.omron.com/products/category/motion_drives/machine-automation-controllers/index.html)

| Series | Model | Typical positioning | Notes |
| --- | --- | --- | --- |
| NX | NX1P2 | Compact controller for task-level or small machine control | Built-in I/O on some variants, and option boards. Check the exact catalog number. |
| NX | NX102 | Machine control with built-in EtherCAT and EtherNet/IP | Expandable with NX units on the CPU rack. Database connection and OPC UA on selected variants. |
| NX | NX502 | Line-level control with large network capacity | Built-in EtherNet/IP port, and an additional EtherNet/IP unit (NX-EIP201) for more networks |
| NX | NX701 | High-performance, large-scale control | Highest performance of the NX family. Used with the Sysmac Studio database connection and large axis counts. |
| NJ | NJ101 | Simple machines | Lowest-cost NJ controller |
| NJ | NJ301 | Mid-range machine control | CPU unit in the NJ-series format |
| NJ | NJ501 | Higher-performance NJ controller | Variants with database connection, and robotics variants (NJ501-R) |
| NY | NY5xx | Industrial PC with Sysmac Machine Control | Runs Sysmac control on a PC platform. Programmed with the same IDE. |

As an example of version coupling, Sysmac Studio 1.63 (July 2025) added support for NJ101, NJ301, NJ501, NX1P2, NX102, and NX502 controllers at firmware version 1.69, and NX701 at 1.36. Treat this as a snapshot. Newer Sysmac Studio releases keep adding versions, and controller hardware changes over time. [omron](https://www.ia.omron.com/product/tool/454/sysmac-studio/e1_doc.html)

#### Architectural Differences That Matter

| Topic | NX-series | NJ-series |
| --- | --- | --- |
| Hardware style | Modular NX bus I/O on the CPU rack for the NX1P2, NX102, and NX502. Compact, DIN-rail-style design. | Rack-based CPU units with CJ-series-style units and an expansion rack concept |
| Built-in I/O | Present on some NX1P2 variants | Not on the CPU unit |
| Option boards | NX1P2 supports option boards | Not applicable |
| CJ-series unit support | Provided on selected models. Sysmac Studio provides memory settings for CJ-series units on the NX102, NX1P2, NX502, and selected NX701 CPU units. | Natively supported through the NJ rack |
| Database connection | Selected NX701, NX502, NX102, and NJ501 variants log data to SQL databases directly. | NJ501-1[]00 and NJ501-1[]20 variants |
| Scalability | Entire NX line shares libraries and I/O | NJ line shares the same IDE and function block library [omron](https://www.ia.omron.com/products/family/3077/specification.html)[omron](https://www.ia.omron.com/products/family/3436/) |

---

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 450" width="880" height="450" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Sysmac Studio, NX/NJ Controller, and Networks (svg_diagram)</title>
<text x="440" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Sysmac Studio, NX/NJ Controller, and Networks (svg_diagram)</text>
<rect x="20" y="150" width="170" height="140" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="105" y="178" text-anchor="middle" font-weight="bold" fill="#000000">Sysmac Studio</text>
<text x="105" y="204" text-anchor="middle" fill="#000000">Configuration, programs</text>
<text x="105" y="224" text-anchor="middle" fill="#000000">Simulation, debugging</text>
<text x="105" y="244" text-anchor="middle" fill="#000000">Data trace, troubleshooting</text>
<text x="105" y="264" text-anchor="middle" fill="#000000">Version control option</text>
<line x1="190" y1="220" x2="258" y2="220" stroke="#1f2937" stroke-width="2.5" marker-end="url(#sarrow)" />
<text x="224" y="210" text-anchor="middle" font-size="11" fill="currentColor">USB / Ethernet</text>
<rect x="260" y="50" width="270" height="340" rx="8" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="395" y="76" text-anchor="middle" font-weight="bold" fill="#000000">NX / NJ Controller</text>
<rect x="275" y="92" width="240" height="46" rx="5" fill="#ffffff" stroke="#14532d" />
<text x="395" y="112" text-anchor="middle" fill="#000000">Tasks: primary, periodic, event</text>
<text x="395" y="128" text-anchor="middle" fill="#000000">(priority-based execution)</text>
<rect x="275" y="148" width="240" height="46" rx="5" fill="#ffffff" stroke="#14532d" />
<text x="395" y="168" text-anchor="middle" fill="#000000">IEC 61131-3 programs, FBs, functions</text>
<text x="395" y="184" text-anchor="middle" fill="#000000">LD, ST, FBD (variable based)</text>
<rect x="275" y="204" width="240" height="46" rx="5" fill="#ffffff" stroke="#14532d" />
<text x="395" y="224" text-anchor="middle" fill="#000000">Motion control</text>
<text x="395" y="240" text-anchor="middle" fill="#000000">PLCopen FBs, axes, groups, cams</text>
<rect x="275" y="260" width="240" height="46" rx="5" fill="#ffffff" stroke="#14532d" />
<text x="395" y="280" text-anchor="middle" fill="#000000">Built-in EtherCAT master</text>
<text x="395" y="296" text-anchor="middle" fill="#000000">Process data and distributed clocks</text>
<rect x="275" y="316" width="240" height="60" rx="5" fill="#ffffff" stroke="#14532d" />
<text x="395" y="336" text-anchor="middle" fill="#000000">Built-in EtherNet/IP</text>
<text x="395" y="352" text-anchor="middle" fill="#000000">Tag data links, OPC UA, DB connection</text>
<text x="395" y="368" text-anchor="middle" fill="#000000">(model dependent)</text>
<rect x="620" y="50" width="240" height="150" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="740" y="76" text-anchor="middle" font-weight="bold" fill="#000000">EtherCAT (real-time)</text>
<text x="740" y="104" text-anchor="middle" fill="#000000">NX I/O through a coupler</text>
<text x="740" y="124" text-anchor="middle" fill="#000000">1S and G5 servo drives</text>
<text x="740" y="144" text-anchor="middle" fill="#000000">Vision, counters, encoders</text>
<text x="740" y="164" text-anchor="middle" fill="#000000">Safety I/O and Safety CPU</text>
<rect x="620" y="230" width="240" height="150" rx="8" fill="#f3e8ff" stroke="#581c87" stroke-width="2" />
<text x="740" y="256" text-anchor="middle" font-weight="bold" fill="#000000">EtherNet/IP and IT network</text>
<text x="740" y="284" text-anchor="middle" fill="#000000">NA-series HMI</text>
<text x="740" y="304" text-anchor="middle" fill="#000000">Other controllers, drives, sensors</text>
<text x="740" y="324" text-anchor="middle" fill="#000000">OPC UA clients</text>
<text x="740" y="344" text-anchor="middle" fill="#000000">SQL database servers</text>
<line x1="530" y1="125" x2="618" y2="125" stroke="#1f2937" stroke-width="2.5" marker-end="url(#sarrow)" />
<line x1="530" y1="305" x2="618" y2="305" stroke="#1f2937" stroke-width="2.5" marker-end="url(#sarrow)" />
<text x="440" y="418" text-anchor="middle" font-size="12" fill="currentColor">The same IDE configures the controller, the EtherCAT slaves, the safety devices, and the motion axes.</text>
<text x="440" y="436" text-anchor="middle" font-size="12" fill="currentColor">Port counts, network capacity, and available functions depend on the controller model and version.</text>
</svg>

```mermaid
flowchart TD
    A[Create project: select controller model and unit version] --> B[Configurations and Setup: EtherCAT, CPU and Expansion Racks, I/O Map]
    B --> C[Add EtherCAT slaves: scan online or add offline, set node addresses]
    C --> D[Motion Control Setup: create axes, axis groups, set axis parameters]
    D --> E[Programming: variables, data types, programs, function blocks]
    E --> F[Task Settings: assign programs to tasks and set periods]
    F --> G[Build and run the Simulator]
    G --> H{Logic and motion behave as expected?}
    H -- No --> E
    H -- Yes --> I[Go online, synchronize, transfer to the controller]
    I --> J[Commission: tune axes, trace data, check events]
    J --> K[Back up the project, save to version control, protect the controller]
```

---

### Sysmac Studio Basics

#### Editions and Licensing

| Product | Purpose |
| --- | --- |
| Standard Edition | Full IDE for NJ/NX CPU Units, the NY IPC, EtherCAT slaves, and HMIs (SYSMAC-SE2xx models) |
| Team Development Option | Enables the project version control function. |
| 3D Simulation Option | Adds 3D simulation with machine models. The 3D simulation function was introduced in Sysmac Studio version 1.40. |
| Special editions | Narrow-scope licenses exist for vision devices, NX-I/O couplers (EtherNet/IP and PROFINET), drive units, and safety control systems. [images.vanegmond.nl +2](https://images.vanegmond.nl/b0f8dc02-c353-402c-91bc-d052e33f0097/6984932) |

License models, part numbers, and bundled features change. Confirm with Omron or a distributor.

#### Installation, Updates, and Versions

- Allow ample disk space. Omron's specification pages list roughly 15 GB for installation and about 17 GB when installing through Auto-update, and later releases may need more. [omron](https://www.ia.omron.com/products/family/3077/specification.html)
- All versions of Sysmac Studio can be updated with the installed Omron Automation Software AutoUpdate tool. [omron](https://automation-knowledge-base.omron.eu/support/solutions/articles/103000351644-how-do-i-update-sysmac-studio-)
- Keep a record of the **Sysmac Studio version, project unit version, and controller firmware version**. A project opened with an older IDE version may lose newer functions, and a project built for a newer unit version cannot be transferred to a controller with an older firmware. [Inference] Follow the compatibility tables in the Sysmac Studio Operation Manual.
- Recent releases continue to extend device support. For instance, version 1.65 (January 2026) added an NX high-speed counter unit, and version 1.64 (October 2025) added EtherNet/IP connection settings for a power monitor and an inverter. Newer releases than these may exist. [omron](https://www.ia.omron.com/product/tool/454/sysmac-studio/e1_doc.html)

#### The Multiview Explorer and Main Areas

| Area | Contents |
| --- | --- |
| Configurations and Setup | EtherCAT configuration, CPU and Expansion Racks, I/O Map, Controller Setup, Motion Control Setup, Cam Data Settings, Event Setting, Task Settings, Data Trace Settings |
| Programming | POUs (programs, function blocks, functions), data types, global variables, libraries, and the task assignment |
| Tools | Simulation, Data Trace, Controller Error troubleshooting, Controller Backup and Restore, and the sync and compare functions |
| Controller menu | Online connection, mode changes, transfer, synchronize, clear memory, security functions, and clock settings |

Controller configuration and I/O terminal variable names can also be imported from EPLAN Electric P8 projects into Sysmac Studio, which reduces re-entry of electrical design data. [omron](https://automation.omron.com/en/ca/support/resources/software-revision-change-history/sysmac-studio-version-1-50)

---

### Programming Model

#### Languages and Organization

- **Ladder diagram (LD)**, **structured text (ST)**, and **function block diagram (FBD)** are the main languages. Behavior and editors follow IEC 61131-3 concepts. Sequential function charts are not part of the standard Sysmac toolset. [Unverified] Confirm in the current manual.
- **Programs**, **function blocks (FB)**, and **functions (FUN)** are the POU types. Programs are assigned to tasks. FBs have instance data, and functions do not.
- **Namespaces** and **libraries** organize reusable code. The **Sysmac Library** provides Omron-supplied function blocks for areas such as communications, devices, and motion helpers.
- **User-defined data types** include structures, unions, enumerations, and arrays.

#### Variables Instead of Addresses

NJ and NX controllers do not expose fixed memory addresses to the programmer. Programmers declare variables and the controller manages the memory.

| Variable property | Description |
| --- | --- |
| Scope | Global (all programs) or local (one POU) |
| Data type | BOOL, BYTE, WORD, DWORD, LWORD, SINT, INT, DINT, LINT, USINT, UINT, UDINT, ULINT, REAL, LREAL, TIME, DATE, TIME_OF_DAY, DATE_AND_TIME, STRING, and user-defined types |
| Attribute | Constant, Retain, or Network Publish, where Network Publish exposes the variable to tag data links or other external access |
| AT specification | Binds a variable to an I/O port, for example a device variable linked to a slave terminal's process data |
| Initial value | Value set at power-on or at the start of the controller |
| Comment | Documentation on the variable |

**Device variables** link program variables to physical I/O ports defined in the **I/O Map**. System-defined variables (names beginning with an underscore) report controller, EtherCAT, and motion status.

For CJ-series unit compatibility on selected models, memory areas for CJ-style Units are available. Use them only where such units are fitted.

#### Tasks and Execution

The task structure sets the execution order and timing.

| Task type | Characteristics |
| --- | --- |
| Primary periodic task | Highest priority, fixed period, synchronized with I/O refreshing and motion control. Its period is the basis for the EtherCAT process data communications cycle. |
| Periodic task | Lower priority, runs at its own period, and uses resources left by the primary task |
| Event task | Runs when a defined event occurs, such as an event-task execution instruction or a variable change |

Counts and priority numbers of periodic and event tasks differ by model and version. [Unverified] Confirm in the controller's Software User's Manual.

```mermaid
sequenceDiagram
    participant T as Primary periodic task
    participant IO as I/O refreshing
    participant P as User program
    participant M as Motion control
    participant S as System services and lower-priority tasks
    loop Every primary period
        T->>IO: Refresh inputs and outputs (EtherCAT process data, NX bus)
        T->>P: Execute assigned programs
        T->>M: Motion control processing (trajectory, axis commands)
        T->>S: Remaining time for lower-priority tasks and communications
    end
    Note over T,S: If the primary task does not finish within its period, a task period exceeded error occurs
```

The order shown is the conceptual sequence. Exact internal ordering and the amount of free time depend on the model. [Inference]

**Period budgeting**

For a task set on one controller, estimate load relative to the primary period $T_p$:

$$U = \frac{t_{IO} + t_{prog} + t_{motion}}{T_p}$$

where $t_{IO}$ is the I/O refresh time, $t_{prog}$ the execution time of programs in the primary task, and $t_{motion}$ the motion control processing time. The controller must also keep time for lower-priority tasks and system services, so a primary-task utilization well below 100% is required. Use the Sysmac Studio task execution time monitor to read the actual values online, and keep margin for future additions.

---

### EtherCAT and NX I/O

#### EtherCAT Master Functions

- The built-in EtherCAT master exchanges **process data objects (PDOs)** with slaves every primary period. Slaves use **distributed clocks (DC)** to synchronize their actions.
- **Slave configuration** can be created offline by adding devices from the Sysmac Studio device catalog, or by scanning the connected network and creating the configuration online. Node addresses are set by switches or by software.
- Third-party slaves are added through **ESI files** (EtherCAT Slave Information files), which describe their objects and PDO mapping.
- The **I/O Map** assigns variables to PDO entries, so that logic reads and writes slave data through named variables.
- Configuration, firmware versions, and device revisions must match the real network, or the controller reports a mismatch. Use the compare function between the project and the connected hardware.

#### NX Bus Units and Couplers

| Component | Role |
| --- | --- |
| NX units on the CPU rack | I/O units attached to the NX1P2, NX102, or NX502 CPU rack. They are configured under CPU and Expansion Racks. |
| EtherCAT coupler units | Connect a group of NX units as a remote EtherCAT slave. Sysmac Studio releases list couplers such as the NX-ECC203, with versioned support. |
| NX-EIP201 | An EtherNet/IP unit supported in Sysmac Studio EtherNet/IP Connection Settings. It adds EtherNet/IP capability on the NX502. |
| Specialty NX units | High-speed counters, temperature control, analog, and others. Sysmac Studio 1.65 added an NX high-speed counter unit. |
| Safety CPU and safety I/O | Sysmac Studio supports Safety CPU Units as part of the same project. [Support of New Type +3](https://automation.omron.com/en/mx/support/resources/software-revision-change-history/sysmac-studio-version-1-auto-update-version-1-41) |

#### EtherCAT Cycle Estimate

The minimum on-wire time for one process data frame is approximately:

$$t_{frame} = \frac{(B_{PD} + B_{ovh}) \cdot 8}{R}$$

where $B_{PD}$ is the process data size in bytes, $B_{ovh}$ is protocol overhead in bytes, and $R$ is the link rate in bits per second.

**Example:** 200 bytes of process data, about 44 bytes of overhead, and a 100 Mbps link:

$$t_{frame} = \frac{(200 + 44) \cdot 8}{100 \times 10^{6}} \approx 19.5 \text{ µs}$$

Each slave adds a forwarding delay, which is on the order of a microsecond for typical devices, so a 20-node network adds roughly 20 µs. [Inference] The real minimum cycle is also limited by the controller's I/O refresh and motion processing, and by drive capability. Choose the primary period from the controller and drive specifications, not only from wire time.

Omron advertises feedback control with less than 1 µs of jitter for the NJ/NX family. Treat this as a vendor specification. Actual jitter depends on the model, network configuration, and conditions. [omron](https://www.ia.omron.com/products/family/3436/)

---

### Motion Control

#### Concepts

| Concept | Description |
| --- | --- |
| Axis | A controlled motion element. Types include servo axes, encoder axes, virtual servo axes, and virtual encoder axes. |
| Axis variable | A variable of type `_sAXIS_REF`, such as `MC_Axis000`, that represents the axis in the program. Axis variables are created from Motion Control Setup. |
| Axis group | A set of axes used for interpolation, and its variable is of type `_sGROUP_REF`, such as `MC_Group000`. |
| Axis parameters | Units of display, count mode, maximum velocity, acceleration limits, software limits, homing method, and the relation between encoder pulses and travel distance |
| Cam data | Cam profiles defined in Sysmac Studio and used by cam function blocks |

Variable types, default names, and member names are representative of Sysmac Studio and may vary by version.

#### Function Blocks

Motion instructions are function blocks that follow PLCopen motion control conventions. Each block has an `Execute` or `Enable` input and status outputs such as `Done`, `Busy`, `Active`, `CommandAborted`, and `Error`.

| Category | Examples |
| --- | --- |
| Administrative | `MC_Power`, `MC_Reset`, `MC_Home`, `MC_ReadStatus` |
| Single-axis motion | `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveVelocity`, `MC_Stop`, `MC_Halt` |
| Synchronization | `MC_GearIn`, `MC_GearOut`, `MC_CamIn`, `MC_CamOut` |
| Interpolation | `MC_GroupEnable`, `MC_MoveLinear`, `MC_MoveCircular2D` |
| Torque and special modes | Torque and velocity control, and an interrupt feed function |

#### Unit Conversion

Axis parameters relate encoder pulses to the position unit. The resolution of one encoder pulse is:

$$\Delta x = \frac{L_{rev}}{N_{rev}}$$

where $L_{rev}$ is the travel per motor revolution in position units and $N_{rev}$ is the number of encoder pulses per revolution.

**Example:** A ball screw has a 10 mm lead and a direct drive with an encoder of $2^{23}$ pulses per revolution (a typical value for high-resolution absolute encoders, so use the one on the real motor):

$$\Delta x = \frac{10}{8{,}388{,}608} \approx 1.19 \times 10^{-6} \text{ mm}$$

Mechanical accuracy (backlash, compliance, thermal growth) is the limiting factor long before this resolution matters.

#### Drives and Tuning

- Sysmac Studio supports 1S-series servo drives such as the R88D-1SN-ECT. The G5-series is also supported through the Drive Edition and the Standard Edition. [omron](https://automation.omron.com/en/ca/support/resources/software-revision-change-history/sysmac-studio-version-1-auto-update-version-1-43)
- Servo drive parameters, monitoring, and tuning are accessible from the IDE through the EtherCAT slave editor. Release notes for the 1.56 version mention an Advanced Auto-Tuning function for drives. [omron](https://automation.omron.com/en/ca/support/resources/software-revision-change-history/sysmac-studio-version-1-56)
- Autotuning and test-run functions let the commissioning engineer move axes and view feedback without a full machine program.

---

### Communications

#### Built-in and Optional Interfaces

| Function | Description |
| --- | --- |
| EtherCAT | Real-time device network. Built into NX and NJ controllers. |
| EtherNet/IP | Built-in port, with **tag data links** (cyclic implicit messaging) and **CIP message instructions** for explicit messaging. Connection settings for target devices are configured in Sysmac Studio. Recent releases extended these settings to devices such as a power monitor and an inverter. |
| NX502 networks | The NX502 supports up to ten EtherNet/IP networks. |
| FINS and socket services | FINS over UDP or TCP for Omron compatibility, and socket instructions for custom TCP or UDP protocols |
| Serial communications | Through option boards or serial units where fitted (model dependent) |
| OPC UA server | Omron lists OPC UA, standardized as IEC 62541, as built in for selected NX701, NX502, NX102, and NJ501 models. Version 1.62 added OPC UA server support in the simulator. |
| Database connection | Selected controllers connect directly to a database, with no special unit, software, or middleware. [e1 doc +4](https://www.ia.omron.com/product/tool/454/sysmac-studio/e1_doc.html) |

#### Tag Data Link Procedure (EtherNet/IP)

1. Declare the variables to share and set their **Network Publish** attribute.
2. In Sysmac Studio, open the EtherNet/IP connection settings and register the **target devices**, importing EDS files for third-party devices if required.
3. Create **connections** between the controller and each target, choosing the originator and target variables, the connection type, and the **RPI** (requested packet interval).
4. Transfer the configuration, and check the connection status through the system-defined variables.

#### Secure Communication

Sysmac Studio 1.63 added the ability to set the protection level of Secure Communication according to the Secure Communication version. Secure Communication protects the link between Sysmac Studio and the controller. Its availability and options depend on the controller and software versions. [omron](https://www.ia.omron.com/product/tool/454/sysmac-studio/e1_doc.html)

---

### Safety

- Sysmac Studio configures **safety** in the same project as the standard control. Safety CPU Units are supported. Safety I/O and the Safety CPU communicate over a safety protocol on the EtherCAT network (Fail Safe over EtherCAT, FSoE). [omron](https://automation.omron.com/en/mx/support/resources/software-revision-change-history/sysmac-studio-version-1-auto-update-version-1-40)
- Release notes for the 1.56 version added CIP Safety connection settings for the built-in EtherNet/IP port of the NX502 CPU Unit. [omron](https://automation.omron.com/en/ca/support/resources/software-revision-change-history/sysmac-studio-version-1-56)
- Version 1.62 added simulation in coordination with the Safety CPU Unit. [omron](https://www.ia.omron.com/product/tool/454/sysmac-studio/e1_doc.html)
- Standard (non-safety) logic must never be used to implement a safety function. Safety programs run in the Safety CPU, with separate validation, signatures, and passwords. Follow Omron's safety manuals and the applicable standards (for example, ISO 13849-1 and IEC 62061) for design and validation.

---

### Simulation, Debugging, and Diagnostics

| Tool | Purpose |
| --- | --- |
| Simulator | Runs the user program and motion on the PC without hardware. Supports virtual axes, I/O variable manipulation, and, in recent versions, the OPC UA server function and safety coordination. Not all hardware behavior is simulated. |
| 3D Simulation (option) | Connects the controller or simulator to a 3D machine model to test mechanical behavior |
| Watch Tab and debugging | Monitor and change values online. Force I/O and use breakpoints and step execution in the simulator. [Inference] Breakpoints and step execution have restrictions on a running real controller, so check the manual. |
| Online edit | Change a running program, with limits on what can be changed |
| Data Trace | Records variable values at set sampling intervals with trigger conditions, for troubleshooting timing and motion |
| Cross reference and program check | Find variable use, and detect build errors and possible mistakes |
| Controller Error troubleshooting | Displays current and logged events, their level, cause, and recommended correction |
| Synchronization | Compares the project in Sysmac Studio with the controller's contents and transfers differences |
| Version Control | Enabled by the Team Development Option. The Sysmac Studio release notes also mention the Version Control function in the context of large projects. [vanegmond](https://images.vanegmond.nl/b0f8dc02-c353-402c-91bc-d052e33f0097/6984932)[omron](https://assets.omron.com/m/6c2cec7ef5ca9c57/original/Sysmac-Studio-v1-50-Product-Modification-Notice-202208.pdf) |

**Event levels**

Events in NJ/NX controllers are classified by severity: **major fault level** (the controller stops user program execution), **partial fault level**, **minor fault level**, **observation**, and **information**. Know the level of each event when deciding how the application should respond. Event names, codes, and levels are listed in the controller's troubleshooting manual.

---

### Security

Sysmac Studio and the controllers provide several protection layers. Names and availability depend on versions.

| Measure | Description |
| --- | --- |
| Project file protection | Passwords on the project file and on specified parts, such as POUs |
| Controller user authentication | Operation authority levels for users, so that online operations require a login |
| Write protection and memory protection | Block program or setting changes |
| Secure Communication | Encrypts and authenticates communication between Sysmac Studio and the controller |
| SD card and USB handling | Control data transfers and the use of removable media |
| Network measures | Segmentation, firewalls, and restricted ports around the controller |

Omron has published a security notice (OMSR-2025-004) about a least-privilege violation (CWE-272) in the communication function between NJ/NX controllers and Sysmac Studio. It lists affected versions, such as NX102 and NX502 at 1.68.01 or lower, and fixed versions such as 1.69 for the NX102. Updated versions can be obtained with the AutoUpdate tool for the software, and the firmware updates are available through Omron sales offices or distributors. Review current advisories for the exact models and versions in your plant, and apply the mitigations that Omron recommends, such as enabling the security functions listed in the advisory. [omron](https://www.fa.omron.co.jp/product/security/assets/pdf/en/OMSR-2025-004_en.pdf)[omron](https://www.fa.omron.co.jp/product/security/assets/pdf/en/OMSR-2025-004_en.pdf)

---

### Complete Example

**Scenario:** A single-axis pick-and-place infeed uses an NX102 controller, an NX I/O coupler on EtherCAT, and a 1S servo drive on a ball screw (10 mm lead). The program powers the axis, homes it, then moves between two positions on a start command. It also checks the EtherCAT status. The program is tested in the Simulator first.

#### Step-by-Step Setup

1. **Create the project.** Select the NX102 controller and the unit version that matches the controller's firmware.
2. **Configure EtherCAT.** In Configurations and Setup, open the EtherCAT editor and add the NX coupler and the 1S servo drive, either by scanning the real network or from the device catalog. Set node addresses to match the hardware.
3. **Map I/O.** In the I/O Map, assign device variables to the digital inputs (home sensor, start button) and outputs (clamp valve).
4. **Create the axis.** In Motion Control Setup, add a servo axis, assign it to the drive's node, and set the axis parameters: position unit mm, travel per motor revolution of 10 mm, the encoder pulse count, velocity and acceleration limits, and the homing method.
5. **Declare variables and write the program.** Use the tables and code below.
6. **Assign the program** to the primary periodic task in Task Settings.
7. **Build and simulate.** Check the axis state, the Done signals, and the sequence.
8. **Go online, synchronize, and transfer.** Commission the axis with test run and tuning, and verify limits before production speed.

#### Variables

| Name | Scope | Data type | Purpose |
| --- | --- | --- | --- |
| `MC_Axis000` | Global | `_sAXIS_REF` | Axis variable created in Motion Control Setup |
| `xStart`, `xStop`, `xResetCmd` | Global | BOOL | Operator commands |
| `rPosA`, `rPosB` | Global | LREAL | Target positions in mm |
| `rVel`, `rAcc`, `rDec` | Global | LREAL | Velocity (mm/s), acceleration and deceleration (mm/s²) |
| `xBusy`, `xFault` | Global | BOOL | Status outputs for an HMI |
| `diState` | Program local | DINT | Sequence state |
| `xPowerCmd`, `xHomeCmd`, `xMoveCmd` | Program local | BOOL | Function block triggers |
| `MC_Power_Ax0` | Program local | `MC_Power` | Servo power |
| `MC_Reset_Ax0` | Program local | `MC_Reset` | Axis error reset |
| `MC_Home_Ax0` | Program local | `MC_Home` | Homing |
| `MC_MoveAbs_Ax0` | Program local | `MC_MoveAbsolute` | Absolute positioning |

#### Structured Text

Parameter names follow the PLCopen blocks of Sysmac Studio. Optional inputs left out take their default values. Confirm the parameter lists, data types, and member names in the NJ/NX Motion Control Instructions reference for your version.

```text
// Prog_Infeed: assigned to the primary periodic task

// ---- Function block calls ----
MC_Power_Ax0(Axis := MC_Axis000, Enable := xPowerCmd);

MC_Reset_Ax0(Axis := MC_Axis000, Execute := xResetCmd);

MC_Home_Ax0(Axis := MC_Axis000, Execute := xHomeCmd);

MC_MoveAbs_Ax0(Axis         := MC_Axis000,
               Execute      := xMoveCmd,
               Position     := rTargetPos,
               Velocity     := rVel,
               Acceleration := rAcc,
               Deceleration := rDec);

// ---- Fault detection ----
IF MC_MoveAbs_Ax0.Error OR MC_Home_Ax0.Error OR MC_Power_Ax0.Error THEN
    xFault := TRUE;
END_IF;

// ---- Sequence ----
CASE diState OF
    0:  // Idle, wait for the start command
        xBusy := FALSE;
        IF xStart AND NOT xFault THEN
            xBusy := TRUE;
            diState := 10;
        END_IF;

    10: // Servo power on
        xPowerCmd := TRUE;
        IF MC_Power_Ax0.Status THEN
            diState := 20;
        END_IF;

    20: // Home once after power-up
        IF MC_Axis000.Details.Homed THEN
            diState := 30;
        ELSE
            xHomeCmd := TRUE;
            IF MC_Home_Ax0.Done THEN
                xHomeCmd := FALSE;
                diState := 30;
            END_IF;
        END_IF;

    30: // Move to position A
        rTargetPos := rPosA;
        xMoveCmd := TRUE;
        IF MC_MoveAbs_Ax0.Done THEN
            xMoveCmd := FALSE;      // drop Execute so the next command sees a new rising edge
            diState := 40;
        END_IF;

    40: // Move to position B
        rTargetPos := rPosB;
        xMoveCmd := TRUE;
        IF MC_MoveAbs_Ax0.Done THEN
            xMoveCmd := FALSE;
            diState := 50;
        END_IF;

    50: // Cycle complete: repeat while start is held, otherwise return to idle
        IF xStart AND NOT xStop THEN
            diState := 30;
        ELSE
            diState := 0;
        END_IF;

    90: // Fault: wait for a reset command
        xMoveCmd := FALSE;
        xHomeCmd := FALSE;
        xResetCmd := xResetCmd;      // reset is commanded from the operator
        IF xResetCmd AND MC_Reset_Ax0.Done THEN
            xFault := FALSE;
            diState := 0;
        END_IF;
END_CASE;

// Any fault sends the sequence to the fault state
IF xFault AND diState <> 90 THEN
    diState := 90;
END_IF;

// Stop command removes the move trigger and returns to idle
IF xStop THEN
    xMoveCmd := FALSE;
    xHomeCmd := FALSE;
    diState := 0;
END_IF;
```

Notes on the pattern:

- Each function block instance runs every scan, and the sequence changes only its trigger inputs. The `Done` outputs lag the trigger by one scan.
- `Execute` must go FALSE before the next command so that the block detects a new rising edge. The sequence sets `xMoveCmd` to FALSE on `Done` and sets it TRUE again in a later scan.
- Axis status is read from the axis variable (for example `Details.Homed`). Member names depend on the version.
- A hardware emergency stop is a safety function and must not rely on `xStop`.

#### EtherCAT Health Check

```text
// Communication health using system-defined variables (names and types vary by version)
xEcatOk := _EC_PDActive AND (_EC_ErrSta = 0);

IF NOT xEcatOk THEN
    xFault := TRUE;     // block new motion until the network is healthy and the fault is reset
END_IF;
```

`_EC_PDActive` reports whether process data communications are active, and `_EC_ErrSta` summarizes the EtherCAT error state. Check the exact variable types and values in the EtherCAT section of the controller manual.

#### Expected Results

| Condition | Result |
| --- | --- |
| Simulator run with `xStart` set | `diState` advances 0 to 10 to 20. `MC_Power_Ax0.Status` becomes TRUE, and the simulated axis homes. |
| After homing | `MC_Axis000.Details.Homed` is TRUE, and the sequence moves to position A, then B, and repeats while `xStart` is held. |
| `rPosA = 0`, `rPosB = 100` | The axis moves 100 mm between the points, with the profile set by `rVel`, `rAcc`, and `rDec` |
| A drive or move error | `xFault` is TRUE, the state goes to 90, and the sequence waits for a reset |
| EtherCAT communication lost | `xEcatOk` is FALSE, and the program blocks motion. The controller also logs an event. |
| `xStop` set | The move trigger is removed, and the sequence returns to idle |

---

### Version Control and Project Management

- Use **Team Development** (version control) for shared projects, so that changes are tracked by user and can be compared and merged. [Inference] Confirm the repository setup in the option's manual.
- Keep a **backup of the controller** (the Controller Backup function and an SD card backup) in addition to the project file, since the project and the running controller can differ.
- Document **unit versions, firmware versions, and Sysmac Studio versions** in the project records.
- Use **libraries** for reusable function blocks, with a version number in the library name or namespace.
- Adopt **naming conventions** that show scope and type (for example prefixes for axes, I/O, and states), and add comments to variables because they appear in the HMI and tag exports.

---

### Comparison with Other Platforms

| Aspect | Omron Sysmac (NX/NJ) | Typical tag-based PLC (for example, Logix) | PC-based IEC runtime (for example, TwinCAT, CODESYS) |
| --- | --- | --- | --- |
| Programming model | Variable-based IEC 61131-3, without fixed addresses | Tag-based, with controller and program scope | Variable-based IEC 61131-3 |
| Motion | PLCopen function blocks in the primary task, with a built-in EtherCAT master | Motion instructions, commonly over EtherNet/IP (CIP Motion) or SERCOS | PLCopen or vendor motion libraries, with an EtherCAT master in the runtime |
| Fieldbus | EtherCAT and EtherNet/IP built in | EtherNet/IP built in | EtherCAT is common, with others through options |
| IDE | One IDE for logic, motion, safety, drives, and HMI settings | Studio 5000 with separate tools for drives and HMI | One IDE per vendor, with PC-level tooling |
| Hardware | Dedicated controllers (and an IPC option) | Dedicated controllers | Industrial PCs or embedded controllers |

---

### Troubleshooting

| Symptom | Likely causes | Typical resolution |
| --- | --- | --- |
| Cannot connect online | Wrong connection type, IP address, or USB driver problem. Firewall blocking. Secure Communication or authentication mismatch. | Check the connection settings and cabling, verify the IP address in the same subnet, and review the security settings |
| Transfer rejected or project incompatible | The project unit version is higher than the controller firmware. A version mismatch between Sysmac Studio and the controller. | Update the firmware, or select a compatible unit version, and follow the compatibility tables |
| Task period exceeded error | Primary task load too high, or programs and motion processing take longer than the period | Reduce the load, move non-critical code to lower-priority tasks, or lengthen the primary period, and verify with the task execution monitor |
| EtherCAT slave not found or process data communications stopped | Node address mismatch, cable fault, power loss of a slave, or a configuration that does not match the hardware | Compare the configuration with the real network, check cabling and power, and review the EtherCAT error variables and event log |
| Axis error on power or move | Drive alarm, encoder fault, wrong axis parameters, limits reached | Read the drive and axis error codes, reset after fixing the cause, and review parameters and limits |
| Axis does not home | Wrong homing method, sensor wiring, or missing input mapping | Check the homing settings and the I/O map, and test the sensor signal |
| Function block never completes | `Execute` stayed TRUE after the previous command, or an error state was not reset | Drop `Execute` between commands, and check the `Error` and `ErrorID` outputs |
| Values differ between simulator and real machine | Simulation does not model all drive and mechanical behavior | Treat the simulator as a logic test, then verify on hardware |
| Retained data lost | Variable not declared as Retain, battery or retention problem, or a clear-all operation | Declare Retain variables, check the battery and the clear operations, and verify after power cycling |
| Unexpected variable values after transfer | Initial values were applied | Review the initial value and retain settings, and the transfer options |

---

### Best Practices

- Choose the **controller model** from measured needs: axis count, task times, networks, memory, and options such as database connection, OPC UA, or safety.
- Define the **primary period** from the fastest control and motion requirement. Keep primary-task utilization well below the period, and use lower-priority tasks for slower logic. [Inference] Tune the margin to the application.
- Keep the **same versions** across engineering stations, and record the Sysmac Studio version, the unit version, and the firmware.
- Use **device variables and named I/O** rather than anonymous addresses. Add comments, and keep a variable naming convention.
- Wrap motion sequences in **function blocks** that expose a clear interface (enable, command, done, error), and reuse them across axes.
- Handle **errors explicitly**: read the `Error` and `ErrorID` outputs, reset deliberately, and log events.
- Simulate first, but always **verify on hardware** with low speed and limited torque before full production.
- Set **software limits, velocity limits, and following error limits** in the axis parameters before the first move.
- Apply the **security functions**: user authentication, project and controller protection, secure communication, and network segmentation. Subscribe to Omron's security advisories, and apply firmware and software updates under change control.
- Back up the **project and the controller** and keep them under version control with documented restore steps.
- Keep **safety functions** in the Safety CPU or safety-rated devices, validated independently of standard logic.

---

**Conclusion**

Sysmac Studio provides a single environment for NX and NJ controllers that covers EtherCAT configuration, IEC 61131-3 programming, PLCopen motion, safety, drives, simulation, and diagnostics. The controllers' built-in EtherCAT master and primary periodic task tie I/O refreshing and motion into one deterministic cycle, and the shared IDE lets a design scale from compact machines to line- and factory-level control. Good results depend on managing versions, designing the task structure and cycle time deliberately, handling motion and communication errors in logic, and applying the security and safety measures that Omron documents. As with any platform, specific models, limits, and syntax change across releases, so confirm them in the current manuals.

**Next Steps**

- Create a new project in the Sysmac Studio Simulator, add one virtual servo axis, and run the infeed example, observing the function block status bits.
- Connect to an NX102 or NX1P2 on a bench, scan the EtherCAT network, and compare the generated configuration with the project.
- Build a reusable axis-control function block with enable, home, move, and reset behavior, and apply it to two axes.
- Use Data Trace to record axis position, velocity, and task timing during a move, and use the results to set the task period.
- Review the controller's security settings and the latest Omron security advisories, and apply the needed firmware updates.

**Related Topics**

- EtherCAT Network Design and Distributed Clocks
- NX-Series I/O Units and Couplers
- PLCopen Motion Control Function Blocks in Sysmac Studio
- Servo Tuning with 1S and G5 Drives
- Cam Profiles and Electronic Gearing on NJ/NX Controllers
- Sysmac Library and Reusable Function Blocks
- EtherNet/IP Tag Data Links on NX and NJ Controllers
- OPC UA Server and Database Connection on Sysmac Controllers
- Safety CPU and FSoE Safety Programming
- Sysmac Studio Simulation and 3D Simulation
- Controller Security and Secure Communication
- Team Development and Version Control in Sysmac Studio
- NA-Series HMI Integration with Sysmac Controllers
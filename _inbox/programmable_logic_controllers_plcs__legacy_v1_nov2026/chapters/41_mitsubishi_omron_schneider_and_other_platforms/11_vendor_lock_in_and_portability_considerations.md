## Vendor Lock In and Portability Considerations


### Overview

**Vendor lock-in** is the condition in which the cost, risk, or effort of moving a control system from one vendor's technology to another is high enough that the owner effectively stays with the incumbent vendor. In PLC systems, lock-in does not come from one source. It builds up across the controller hardware, I/O and drive ecosystem, industrial network, engineering software, programming dialect, function block libraries, HMI and SCADA bindings, licensing terms, and the skills of the people who maintain the plant.

**Portability** is the opposite property: how easily a program, its data, or a whole system can be moved to another platform with limited rework. Three related terms are often confused.

| Term | Meaning | PLC Example |
| --- | --- | --- |
| Portability | Moving logic or data to a different platform | Reimplementing a Structured Text (ST) motor block on another vendor's controller |
| Interoperability | Different platforms exchanging data at runtime | A Siemens controller and an Omron controller exchanging data over OPC UA |
| Interchangeability | Replacing one component with another with no change to the rest of the system | Replacing an EtherCAT remote I/O coupler with another vendor's certified EtherCAT coupler |

**Refresher: IEC 61131-3.** This international standard defines the PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, and the Instruction List, which was marked deprecated in the third edition), the program organization units (Program, Function, Function Block), and the elementary data types. It is the main common denominator for code portability, but conformance to it is partial and vendor-declared.

**Refresher: scan cycle.** A PLC repeatedly reads inputs, executes the program, writes outputs, and services communications. Differences in how vendors implement this cycle are among the most common reasons that logic that looks identical behaves differently after a port.

**Key Points**

- Lock-in is multi-dimensional. Code portability alone does not make a system portable if the hardware, network, safety, and licensing layers are proprietary.
- IEC 61131-3 compliance does not guarantee portability. Vendors declare which features they support and add extensions beyond the standard.
- Lock-in is not always bad. Single-vendor ecosystems often reduce integration effort and improve diagnostics. The goal is to choose the degree of lock-in deliberately instead of acquiring it by accident.
- The cheapest time to design for portability is during initial architecture. Retrofitting portability into a large legacy code base is expensive.
- Behavior varies by CPU family, firmware, and software version. Verify every claim in this reference against the current documentation for the specific target.

### Anatomy of Lock-In

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 520" width="860" height="520" role="img" aria-labelledby="lockin_title">
<title id="lockin_title">Layers of PLC Vendor Lock-In (svg_diagram)</title>
<rect x="0" y="0" width="860" height="520" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Layers of PLC Vendor Lock-In (svg_diagram)</text>
<text x="300" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">System layer</text>
<text x="700" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Typical portability (generalization)</text>
<rect x="40" y="62" width="520" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="300" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b3d1e">Commercial terms</text>
<text x="300" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b3d1e">Licensing, support contracts, pricing, lifecycle</text>
<text x="580" y="92" font-family="Arial, sans-serif" font-size="12" fill="#222222">Negotiable and contract-driven</text>
<rect x="40" y="122" width="520" height="52" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="300" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b3d1e">People and process</text>
<text x="300" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b3d1e">Skills, standards, documentation, spare-parts practice</text>
<text x="580" y="152" font-family="Arial, sans-serif" font-size="12" fill="#222222">Portable if standardized</text>
<rect x="40" y="182" width="520" height="52" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="300" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#4a3600">HMI, SCADA, and MES bindings</text>
<text x="300" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4a3600">Tag names, drivers, alarm and data models</text>
<text x="580" y="212" font-family="Arial, sans-serif" font-size="12" fill="#222222">Medium (OPC UA helps)</text>
<rect x="40" y="242" width="520" height="52" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="300" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#4a3600">Application logic</text>
<text x="300" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4a3600">ST, LD, FBD, SFC and dialect extensions</text>
<text x="580" y="272" font-family="Arial, sans-serif" font-size="12" fill="#222222">Medium to high with IEC discipline</text>
<rect x="40" y="302" width="520" height="52" rx="6" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="300" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a2d00">Libraries and function blocks</text>
<text x="580" y="332" font-family="Arial, sans-serif" font-size="12" fill="#222222">Low to medium</text>
<text x="300" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d00">PID, motion, comms, string, safety, protected blocks</text>
<rect x="40" y="362" width="520" height="52" rx="6" fill="#ffccbc" stroke="#d84315" stroke-width="1.5" />
<text x="300" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a1a00">Engineering tools and project files</text>
<text x="300" y="403" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a1a00">Proprietary archives, one-way version upgrades, licenses</text>
<text x="580" y="392" font-family="Arial, sans-serif" font-size="12" fill="#222222">Low (proprietary formats)</text>
<rect x="40" y="422" width="520" height="52" rx="6" fill="#ffccbc" stroke="#d84315" stroke-width="1.5" />
<text x="300" y="445" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a1a00">Runtime, hardware, I/O, and fieldbus</text>
<text x="300" y="463" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a1a00">CPU, backplane, remote I/O, drives, safety, network</text>
<text x="580" y="452" font-family="Arial, sans-serif" font-size="12" fill="#222222">Low to medium (open networks help)</text>
<text x="430" y="500" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Lower layers are harder to replace; ratings are general and vary by product family.</text>
</svg>

#### Dimensions of Lock-In

| Dimension | How Lock-In Arises | Typical Symptom | Mitigation |
| --- | --- | --- | --- |
| Programming dialect | Vendor extensions, special instructions, direct addressing | Code does not compile or behaves differently on another platform | Use a restricted IEC-only subset, keep vendor calls in wrapper blocks |
| Libraries | Proprietary PID, motion, communications, safety, or string blocks | Algorithm cannot be exactly reproduced elsewhere | Wrap behind a neutral interface, document the algorithm mathematically |
| Data model | Absolute addresses, vendor structures, endianness, retention behavior | Data corrupted or misaligned after migration | Symbolic naming, typed structures, explicit conversion layer |
| Project format | Binary archives, upgrade-only compatibility | Cannot open old projects without legacy software | Keep text exports, archive installers and licenses |
| Hardware | Proprietary backplanes, I/O modules, drives | Whole rack must be replaced at once | Distributed I/O on open networks, standard device descriptions |
| Network | Proprietary protocols, vendor-specific tooling for configuration | Third-party devices are hard to integrate | Prefer open or multi-vendor standards, use OPC UA at boundaries |
| Safety | Safety logic certified with a specific controller and function block set | Moving safety code requires full re-validation | Isolate safety into a separate controller and document the safety function specification |
| Licensing | Per-seat licenses, subscriptions, runtime fees, expiring keys | Maintenance blocked by license issues | License escrow, perpetual licenses where possible, retain installers |
| Skills | Training investment in one toolchain | Staff reluctant or unable to support another platform | Cross-training, standard coding guidelines |
| Support and lifecycle | Product discontinuation, firmware end of life | Forced migration on the vendor's schedule | Track lifecycle status, plan migrations proactively |

### Ecosystem Characteristics by Vendor Family

The table below generalizes the portability profile of common platforms. Details vary by product line and software version [Inference: summarized from general platform characteristics, so confirm against current vendor documentation].

| Platform Family | Programming Model | Common Lock-In Drivers | Open or Portable Elements |
| --- | --- | --- | --- |
| Siemens S7-1200/1500 (TIA Portal) | Symbolic blocks (OB/FC/FB/DB), SCL, LAD, FBD, GRAPH | Optimized block access, vendor technology objects, S7 communication, PROFINET tooling, safety library (F-blocks) | IEC-style SCL source export, OPC UA server, PLCopen motion blocks, Openness API for automation |
| Rockwell ControlLogix/CompactLogix (Studio 5000) | Tag-based, Task/Program/Routine, Add-On Instructions (AOI) | Produced/consumed tags, CIP Motion, AOI-based libraries, FactoryTalk integration | L5X XML export, EtherNet/IP is an open ODVA standard, ST and FBD available |
| Mitsubishi MELSEC iQ-R / iQ-F (GX Works3) | Device memory (X, Y, M, D) plus labels, FB | CC-Link IE, device-based legacy code, dedicated motion modules | Labels and ST in GX Works3, SLMP protocol, CC-Link IE is a multi-vendor network |
| Omron NJ/NX (Sysmac Studio) | Variable-based IEC model, EtherCAT-centric | Sysmac function block library, vendor motion and safety integration | EtherCAT (open), PLCopen motion blocks, OPC UA |
| Schneider M340/M580 (Control Expert) | Hybrid %-addressing plus symbols, DFB | DFB libraries, UMAS, X80 I/O | Modbus TCP, EtherNet/IP, OPC UA |
| Schneider M241/M251/M262 (Machine Expert) | CODESYS-based IEC environment | Vendor libraries and device descriptions | CODESYS engine, PLCopen XML |
| Beckhoff TwinCAT 3 | IEC 61131-3 and C/C++ on a PC runtime | TwinCAT libraries, ADS protocol, tooling in Visual Studio shell | EtherCAT (open), PLCopen motion, OPC UA |
| CODESYS-based runtimes (various manufacturers) | IEC 61131-3 with a common engineering environment | Device descriptions, vendor-specific libraries, manufacturer add-ons | Same engineering base across many devices (does not guarantee project portability across brands) |

**Important distinction:** "CODESYS-based" or "IEC 61131-3 compliant" reduces learning cost but does not mean a project moves unchanged between manufacturers. Hardware configuration, device descriptions, task configuration, I/O mapping, and vendor libraries remain platform-specific.

### Language and Code Portability

#### Portability Ranking of Languages

| Language | Portability | Rationale |
| --- | --- | --- |
| Structured Text (ST) | Highest | Text-based, closest to a neutral representation, easier to diff and review |
| Function Block Diagram (FBD) | Medium to high | Standard blocks translate well, but graphical layout is not portable between tools |
| Ladder Diagram (LD) | Medium | Familiar everywhere, but contact, coil, and edge instructions differ, and graphical format is vendor-specific |
| Sequential Function Chart (SFC) | Medium to low | Step and transition semantics differ, as do action qualifiers and tool support |
| Instruction List (IL) and mnemonic | Low | Deprecated in the standard, strongly dialect-specific |
| Vendor graphical languages (for example sequence or motion languages) | Lowest | No standard equivalent |

#### Dialect Differences Between Vendors

| Area | Typical Variation Between Platforms |
| --- | --- |
| Type names and sizes | `INT` is 16-bit across most, but default sizes of `BOOL`, `STRING`, and `TIME` storage differ |
| Time representation | IEC `TIME` type versus integer milliseconds in some tag models |
| Strings | Length headers, maximum length, character encoding (single-byte versus wide strings) |
| Function block instantiation | Instance data blocks, tag instances, or local variable instances |
| Edge detection | Instruction-internal memory versus explicit memory bits versus function block instance |
| Array indexing and bounds | Zero-based versus arbitrary bounds, out-of-range behavior |
| Pointers and references | Absent in some, available in others, with different syntax |
| Overloading and generics | Support level differs |
| Namespaces and libraries | Different mechanisms and version handling |

#### The Portable Subset Approach

Define a **portable subset** of IEC 61131-3 that all candidate platforms can compile, and enforce it with coding standards and code review. A typical subset contains:

1. Elementary types only: `BOOL`, `INT`, `DINT`, `REAL`, `TIME`, and a constrained `STRING` usage.
2. User-defined structures and arrays with explicit element types.
3. Function blocks with `VAR_INPUT` and `VAR_OUTPUT` and internal state held in local variables.
4. Standard IEC function blocks (`TON`, `TOF`, `TP`, `CTU`, `CTD`, `R_TRIG`, `F_TRIG`) instead of vendor timer instructions.
5. No direct hardware addresses inside logic blocks.
6. No vendor system functions inside logic blocks. They are confined to a separate wrapper layer.
7. No reliance on implicit initial values, uninitialized memory, or undocumented evaluation order.

**Example: Portable function block (neutral Structured Text)**



```
FUNCTION_BLOCK FB_MotorControl
VAR_INPUT
    Enable          : BOOL;
    StartCmd        : BOOL;
    StopCmd         : BOOL;          // TRUE = stop requested
    Feedback        : BOOL;          // run confirmation from contactor
    ResetFault      : BOOL;
    FeedbackTime    : TIME := T#3s;
END_VAR
VAR_OUTPUT
    RunCmd          : BOOL;
    Fault           : BOOL;
END_VAR
VAR
    StartEdge       : R_TRIG;
    FeedbackTimer   : TON;
    Running         : BOOL;
    Faulted         : BOOL;
END_VAR

StartEdge(CLK := StartCmd);

IF ResetFault AND NOT Running THEN
    Faulted := FALSE;
END_IF;

IF NOT Enable OR StopCmd OR Faulted THEN
    Running := FALSE;
ELSIF StartEdge.Q THEN
    Running := TRUE;
END_IF;

FeedbackTimer(IN := Running AND NOT Feedback, PT := FeedbackTime);

IF FeedbackTimer.Q THEN
    Faulted := TRUE;
    Running := FALSE;
END_IF;

RunCmd := Running;
Fault  := Faulted;
```

This block reads only its own internal variables (not its outputs), uses only IEC standard function blocks, and has no hardware addresses. It is a good candidate for portability, although syntax details (for example the way outputs are assigned or how instances are declared) must still be adapted to each tool.

**Example: Vendor-coupled version (anti-pattern)**



```
// Pseudo-code showing typical coupling problems
LD   X0                 // hard-coded device address
OR   Y10
ANI  X1
OUT  Y10
OUT  T0 K50             // timer value depends on CPU time-base setting
CALL VendorSpecificAlarmBlock   // proprietary instruction
```

Here the logic is bound to physical addresses, a CPU-dependent time base, and a proprietary call. Moving it requires re-engineering, not translation.

### Execution Model and Timing Portability

Logic that is correct on one platform can fail on another because of differences in the execution model.

| Area | Portability Risk |
| --- | --- |
| Task model | Number of tasks, priorities, interrupt behavior, and whether tasks are preemptive differ by platform |
| I/O update | Single process image per cycle versus asynchronous per-module updates |
| Scan time | Variable versus fixed-period execution, watchdog configuration |
| Startup | Cold versus warm start semantics, initial values, retained data |
| Retention | Which memory areas persist, battery or flash backup behavior |
| Timers and counters | Resolution, rollover, behavior when the containing block is not called |
| Online change | Whether state is preserved when logic is modified |

#### Scan-Time Dependence

Any algorithm that implicitly assumes a given scan time is not portable. A discrete integrator coded as a simple per-scan accumulation is an example:

$$I_k = I_{k-1} + K\,e_k$$

If the scan period differs between platforms, the effective integration rate changes. A portable implementation makes the sample time explicit:

$$I_k = I_{k-1} + K\,e_k\,T_s$$

where $T_s$ is the sample period in seconds. Run time-sensitive logic in a periodic task with a known interval, and pass $T_s$ as a parameter instead of assuming it.

**Key Points**

- Never rely on a particular scan time unless it is guaranteed by a fixed-period task.
- Explicitly initialize every variable that logic depends on at startup, and do not rely on default memory states.
- Explicitly mark which data must be retentive, and verify the retention mechanism of the target.
- Treat inter-task data exchange as a design problem: use buffered or atomic copies for multi-word values.

### Data Model, Addressing, and Tag Portability

#### Addressing Styles and Their Lock-In

| Style | Description | Lock-In Level |
| --- | --- | --- |
| Absolute or device addressing | Fixed area plus offset (for example `D100`, `%MW10`) | High: addresses have platform-specific meaning |
| Symbolic or tag-based | Named variables, compiler places memory | Low to medium: names move well, memory layout does not |
| Hybrid | Symbolic names bound to addresses | Medium: bindings must be rebuilt |

#### Typical Data Portability Hazards

| Hazard | Description | Mitigation |
| --- | --- | --- |
| Byte order | Different platforms store multi-byte values with different byte order (endianness) | Convert explicitly at interfaces, use typed communication rather than raw copies |
| Word order | 32-bit values across two 16-bit registers can be low-word-first or high-word-first | Document and test word order for each device and protocol |
| BCD | Binary Coded Decimal is used by some legacy memory and timer formats | Convert explicitly at boundaries |
| Structure padding | Compiler-dependent alignment of structure members | Avoid sharing raw structures between platforms |
| BOOL storage | Bits packed into words versus one byte per BOOL | Use named members and typed access |
| Optimized versus standard access | Some platforms (for example Siemens optimized data block access) hide absolute offsets, which breaks external systems that expect fixed addresses | Use symbolic access or an OPC UA interface, or explicitly choose standard access when absolute addressing is required |
| String formats | Length header plus data versus null-terminated | Convert explicitly |

#### Neutral Interface Data

A common pattern is to define a **signal interface** of user-defined structures that represent equipment in a vendor-neutral form, and to keep the physical mapping elsewhere.



```
TYPE ST_ValveCmd :
STRUCT
    Open        : BOOL;
    Close       : BOOL;
    Reset       : BOOL;
END_STRUCT
END_TYPE

TYPE ST_ValveSts :
STRUCT
    IsOpen      : BOOL;
    IsClosed    : BOOL;
    Fault       : BOOL;
    Travelling  : BOOL;
END_STRUCT
END_TYPE
```

HMI, SCADA, and higher-level systems bind to these structures instead of raw addresses, which keeps the interface stable when the underlying platform changes.

#### OPC UA as a Neutral Boundary

**Refresher: OPC UA.** OPC Unified Architecture is a platform-independent industrial communication standard maintained by the OPC Foundation. It provides an object-oriented information model, security, and browsing of server data, and is available on many PLCs either natively or through add-ons.

Exposing the signal interface through OPC UA lets SCADA, MES, and other controllers consume data without knowing the PLC brand. Considerations:

- Server availability, licensing, and performance limits vary by controller [Inference: verify per product].
- Information model quality depends on how consistently the vendor and integrator structure the namespace.
- OPC UA is suited to supervisory data exchange. Hard real-time control loops normally rely on the fieldbus or a deterministic network.

### Libraries and Function Blocks

Libraries are often the deepest source of lock-in because they embed algorithms, diagnostics, and hardware knowledge.

| Library Type | Lock-In Mechanism | Portability Strategy |
| --- | --- | --- |
| PID and process control | Vendor-specific parameter sets, tuning methods, anti-windup behavior | Document the control algorithm mathematically, wrap the vendor block, test response equivalence |
| Motion | Proprietary axis objects and instructions | Prefer PLCopen motion function blocks where available |
| Communications | Proprietary messaging blocks | Isolate behind a communication service interface |
| String and file handling | Proprietary functions | Use a minimal in-house library or wrapper |
| Alarm and diagnostics | Vendor alarm systems | Define a neutral alarm structure with severity, state, and timestamps |
| Safety | Certified function blocks tied to a safety controller | Keep the safety function specification separate from the implementation |
| Protected or sealed blocks | Source code unavailable or locked | Require source delivery or escrow in contracts |

**Refresher: PLCopen motion control.** PLCopen defines a standard set of motion function blocks (names such as `MC_Power`, `MC_MoveAbsolute`, and `MC_MoveVelocity`) for IEC 61131-3 environments. Many vendors implement them, which makes motion logic more portable, although parameters, axis objects, and execution details remain platform-specific.

#### Wrapper Pattern

Instead of calling a vendor function directly from process logic, call an in-house function block with a stable interface. Only the wrapper body changes when the vendor changes.



```
// Stable interface used by all application code
FUNCTION_BLOCK FB_PidController
VAR_INPUT
    Enable      : BOOL;
    AutoMode    : BOOL;
    ProcessVal  : REAL;
    Setpoint    : REAL;
    ManualOut   : REAL;
    Kp          : REAL;
    Ti          : TIME;
    Td          : TIME;
    OutMin      : REAL;
    OutMax      : REAL;
END_VAR
VAR_OUTPUT
    Output      : REAL;
    AtLimit     : BOOL;
END_VAR

// Body: platform-specific.
// Variant A: call vendor PID block and map parameters.
// Variant B: native IEC implementation of the PID equation.
```

A native implementation of the standard equation gives the highest portability:

$$u(t) = K_p\left(e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right)$$

with the caveat that anti-windup, derivative filtering, and bumpless transfer must be specified explicitly, because those are the areas where vendor blocks differ most [Inference: based on general variation among vendor PID implementations].

### Hardware, I/O, and Network Considerations

#### Hardware Lock-In Layers

| Layer | Typical Constraint | Strategy |
| --- | --- | --- |
| CPU and backplane | Proprietary rack and module form factors | Treat the controller as replaceable, keep field wiring and I/O in distributed units |
| Local I/O modules | Modules must match the vendor's family | Limit local I/O, favor remote I/O |
| Remote I/O | Often available as vendor-specific or multi-vendor options | Use open-network devices with standard device descriptions |
| Drives and motion | Tight integration with a vendor's motion network | Prefer standard profiles and open motion networks where available |
| Safety I/O | Certified for a particular controller and protocol | Plan safety separately, keep documentation of the safety function |
| HMI and panels | Vendor-specific runtime and screen formats | Use standard communication and keep tag databases exportable |

#### Network and Protocol Openness

| Network or Protocol | Governing Body | Openness Notes |
| --- | --- | --- |
| PROFINET | PI (PROFIBUS and PROFINET International) | Open standard with a certification program, widely available from many vendors |
| EtherNet/IP (CIP) | ODVA | Open standard with conformance testing |
| EtherCAT | EtherCAT Technology Group | Open technology, widely supported by many vendors |
| CC-Link IE (Field, TSN) | CC-Link Partner Association | Open network with a partner ecosystem, with strongest presence in some regions |
| Modbus TCP and RTU | Modbus Organization | Simple and open, with limited functionality and no standard data typing |
| OPC UA | OPC Foundation | Platform-independent information model and security |
| S7 communication | Siemens | Proprietary, third-party implementations exist |
| FINS | Omron | Vendor-originated, documented protocol |
| SLMP | Mitsubishi / CC-Link Partner Association | Documented messaging protocol, primarily used with that ecosystem [Unverified: governance details] |
| UMAS | Schneider | Proprietary programming and management protocol |

**Network portability guidance**

- Selecting an open fieldbus does not guarantee interchangeability of controllers. Controllers still need compatible configuration files (for example GSDML for PROFINET, EDS for EtherNet/IP, ESI for EtherCAT) and compatible controller-side capabilities.
- Mixed-network designs often use gateways, which add cost, latency, and a failure point. Include them explicitly in the risk analysis.
- **OPC UA FX (Field eXchange)** is an OPC Foundation initiative aimed at standardized controller-to-controller and controller-to-device communication. [Inference: product availability and ecosystem maturity vary, so evaluate current support before relying on it.]

### Engineering Tools, Project Files, and Exchange Formats

| Artifact | Lock-In Characteristic | Mitigation |
| --- | --- | --- |
| Native project archive | Proprietary binary or container format | Archive together with the exact software version and installer |
| Version upgrade policy | Upgrades are usually one-way, and older tool versions cannot open newer projects | Keep legacy tool installations (for example in virtual machines) |
| Licenses | Software or dongle licenses tied to a user or machine | Document license ownership and transfer rules |
| Text exports | Vendor-specific XML or source formats (for example SCL source, L5X) | Export regularly, store in version control |
| Neutral export | PLCopen XML where supported | Test round-trips before relying on them |
| Comments and documentation | Often lost in conversion | Keep documentation in a separate, tool-independent form |

**Refresher: PLCopen XML.** PLCopen XML is an XML interchange format for IEC 61131-3 programs defined by the PLCopen organization. It can describe program organization units, data types, and configuration in a vendor-neutral form. Real-world fidelity varies: graphical layout, vendor extensions, comments, and hardware configuration often do not survive a round trip [Inference: based on typical export and import limitations].

#### Version Control

1. Export logic to text-based formats on a regular schedule (for example SCL source, L5X, or PLCopen XML).
2. Store exports in a version control system such as Git, so changes can be compared line by line.
3. Keep binary project archives as tagged release artifacts, alongside the exact engineering software version.
4. Record firmware versions of controllers and modules together with each release.

### Architecting for Portability

#### Layered Architecture

```mermaid
flowchart TD
    A["Process logic: sequences, recipes, state machines"] --> B["Equipment modules: motor, valve, PID wrappers"]
    B --> C["Signal interface: neutral UDTs for commands and status"]
    C --> D["Platform binding: I/O mapping, vendor function calls"]
    D --> E["Hardware configuration and network setup"]
    C --> F["OPC UA or neutral data interface"]
    F --> G["HMI, SCADA, MES"]
```

| Layer | Contents | Portability |
| --- | --- | --- |
| Process logic | Sequences, recipes, state machines | High if written in portable ST, SFC, or LD |
| Equipment modules | Reusable function blocks (motor, valve, drive, PID) | High when they use only the portable subset |
| Signal interface | Neutral structures for commands and status | High |
| Platform binding | I/O mapping, hardware-specific calls, communication setup | Platform-specific by design |
| Hardware and network configuration | Device configuration, topology | Platform-specific |

The goal is to confine all platform-specific content to the lowest two layers, so that a migration rewrites only those layers.

#### Hardware Abstraction Layer Example

**Example**

Neutral application code operates on an interface structure:



```
// Application layer (portable)
Motor1(Enable   := Sys.Enable,
       StartCmd := Hmi.Motor1.Start,
       StopCmd  := Hmi.Motor1.Stop,
       Feedback := IO.Motor1.Feedback,
       ResetFault := Hmi.Motor1.Reset);
IO.Motor1.Contactor := Motor1.RunCmd;
```

Binding layer for the physical inputs and outputs (platform-specific):



```
// Binding layer, Siemens-style symbolic example
IO.Motor1.Feedback := "DI_Motor1_Feedback";
"DO_Motor1_Contactor" := IO.Motor1.Contactor;
```

A different platform keeps the application layer unchanged and rewrites only the binding layer:

| Signal | Siemens Binding | Rockwell Binding | Mitsubishi Binding | Omron Binding | Schneider Binding |
| --- | --- | --- | --- | --- | --- |
| `IO.Motor1.Feedback` | Tag mapped to an input address | Alias tag to an input module point | Label assigned to `X` device | Variable bound to an I/O port | Located variable on `%I` input |
| `IO.Motor1.Contactor` | Tag mapped to an output address | Alias tag to an output module point | Label assigned to `Y` device | Variable bound to an I/O port | Located variable on `%Q` output |

The exact binding syntax differs by tool and version, so treat the table as conceptual.

#### Standardized State Models and Naming

- Adopt a standard machine state model such as **PackML** (defined in the ISA-TR88.00.02 technical report, derived from OMAC work) for packaging and discrete machines. A standard state model keeps behavior consistent regardless of brand.
- Use consistent naming conventions across all platforms, including prefixes for types, instances, and I/O.
- Keep an **I/O and tag mapping sheet** that is independent of any vendor tool. It is the most valuable single document in a migration.

### Runtime-Portable and Software-Defined Approaches

| Approach | Idea | Portability Benefit | Caveat |
| --- | --- | --- | --- |
| CODESYS-based runtime | A common IEC 61131-3 engineering and runtime base licensed by many device manufacturers | Reduces tool and dialect variation across hardware | Device descriptions, libraries, and manufacturer add-ons still differ |
| PC-based control (for example TwinCAT) | Runtime on industrial PCs with open fieldbus | Hardware can be selected from many PC vendors | The runtime and tooling remain vendor-specific |
| IEC 61499 | Event-driven function block standard for distributed automation | Hardware-independent application models | Smaller installed base, tooling maturity varies |
| Eclipse 4diac | Open-source IEC 61499 engineering and runtime environment | Open ecosystem, no commercial lock-in | Requires in-house expertise and long-term support planning |
| Open Process Automation (O-PAS) | Standard from the Open Process Automation Forum under The Open Group, aimed at interoperable, vendor-independent process control | Targets multi-vendor interoperability using OPC UA | Primarily process industry focused, adoption is still developing [Inference] |
| Virtualized or containerized controllers | Control logic running on standard compute platforms | Hardware independence and centralized management | Determinism, safety, and cybersecurity require careful engineering |
| Linux-based app-oriented controllers | Controller platforms with app stores and open interfaces | Modularity and multi-language support | Ecosystem remains vendor-specific [Unverified: depends on platform] |

**Refresher: IEC 61499.** IEC 61499 is an international standard for distributed control applications built from event-driven function blocks that can be allocated across multiple devices. It is conceptually different from the cyclic scan model of IEC 61131-3.

**Key Points**

- Runtime portability does not eliminate the need for testing. Real-time performance, jitter, and I/O behavior must be verified on each target.
- Open-source and standards-based platforms trade vendor lock-in for responsibility: the owner takes on more integration, support, and lifecycle work.

### Commercial, Licensing, and Lifecycle Considerations

| Topic | Questions to Ask |
| --- | --- |
| Software licensing | Are licenses perpetual or subscription? Are they tied to a user, machine, or dongle? What happens if the vendor stops supporting a version? |
| Runtime and feature licenses | Do runtime options, motion axes, OPC UA servers, or tag counts require paid licenses? |
| Source code ownership | Does the contract give the owner the full source code, including libraries? Are protected blocks permitted? |
| Third-party integrator practices | Does the integrator use a proprietary framework that only they can maintain? |
| Product lifecycle | What is the announced lifecycle status of the CPU, I/O, and software? How long will spare parts be supplied? |
| Firmware access | Are firmware updates free and available for the whole lifecycle? |
| Support | Is local support available in the plant's region? What are the service-level terms? |
| Documentation | Are manuals, device descriptions, and configuration files archived by the owner? |
| Escrow | Can source code and license keys be held in escrow? |

#### Contract Clauses Commonly Used to Reduce Lock-In

1. Delivery of full, unprotected source code and project files.
2. Delivery of all library source, or a documented list of proprietary components with replacement strategy.
3. Delivery of neutral documentation (I/O list, functional description, network diagram, tag list).
4. Defined handover of passwords, licenses, and administrative credentials.
5. Obligation to follow a documented coding standard.

### Safety, Compliance, and Cybersecurity

Functional safety, regulatory validation, and cybersecurity add portability constraints that are separate from the control logic itself.

| Area | Portability Constraint |
| --- | --- |
| Functional safety | Safety functions are validated against standards such as IEC 61508, ISO 13849-1, and IEC 62061. Moving safety logic to another platform generally requires re-verification and re-validation [Inference: depends on the applicable standard and certification scheme]. |
| Regulated industries | In regulated environments (for example pharmaceutical or food), changes to controlled systems typically require formal change control and revalidation. |
| Cybersecurity | IEC 62443 defines security practices for industrial automation systems. Security features (user management, certificates, secure communication, patch handling) differ by platform and must be re-evaluated after migration. |
| Certification evidence | Certificates and test reports are specific to a product and version. |

**Key Points**

- Keep the **safety requirement specification** independent of the vendor implementation, so the intent can be re-implemented and re-validated.
- Treat cybersecurity settings as part of the configuration to be migrated, not an afterthought.

### Quantifying Lock-In

#### Weighted Lock-In Index

A simple scoring model can make lock-in visible and comparable across projects. Score each dimension from 1 (low lock-in) to 5 (high lock-in) and assign weights that sum to 1:

$$L = \sum_{i=1}^{n} w_i\,s_i \qquad \text{with} \qquad \sum_{i=1}^{n} w_i = 1$$

**Example**

| Dimension | Weight $w_i$ | Score $s_i$ | Contribution |
| --- | --- | --- | --- |
| Application code | 0.25 | 4 | 1.00 |
| Hardware and I/O | 0.25 | 3 | 0.75 |
| Network | 0.15 | 2 | 0.30 |
| Libraries | 0.15 | 4 | 0.60 |
| Licensing | 0.10 | 3 | 0.30 |
| Skills | 0.10 | 2 | 0.20 |

$$L = 1.00 + 0.75 + 0.30 + 0.60 + 0.30 + 0.20 = 3.15$$

**Output**

An index of $3.15$ on a 1 to 5 scale indicates moderately high lock-in, driven mostly by application code and library coupling. The weights and scores are subjective, so use the index to compare options consistently and not as an absolute measure.

#### Switching Cost and Payback

The cost of changing platforms can be estimated as:

$$C_{switch} = C_{engineering} + C_{hardware} + C_{validation} + C_{downtime} + C_{training}$$

and the simple payback period for a migration that reduces annual cost by $\Delta C_{annual}$ is:

$$T_{payback} = \frac{C_{switch}}{\Delta C_{annual}}$$

**Example:** If $C_{switch} = 180000$ currency units and the annual saving is $\Delta C_{annual} = 45000$ currency units, then $T_{payback} = 4$ years. Include risk and downtime costs, which are frequently underestimated.

### When Lock-In Is Acceptable

| Factor | Favors Accepting Lock-In | Favors Strong Portability |
| --- | --- | --- |
| Plant lifecycle | Short or well-defined | Very long (decades) |
| Fleet size | Single machine or small site | Large multi-site fleet |
| Integration effort | Tight integration with one vendor's drives, safety, and HMI saves cost | Many vendors already involved |
| Staff skills | Team deeply experienced in one platform | Diverse or changing workforce |
| Regulatory burden | Revalidation is costly regardless | Frequent platform changes expected |
| Vendor stability and support | Strong local support and long lifecycle commitments | Uncertain supply or support |
| Product type | OEM machine standardized on one platform | Multi-vendor process plant |

**Advantages of a single-vendor ecosystem [Inference: general industry experience]**

- Integrated diagnostics and engineering workflows.
- Consistent support and a single point of accountability.
- Lower initial integration and training effort.

**Disadvantages**

- Pricing and supply leverage shifts to the vendor.
- Forced migrations follow vendor lifecycle decisions.
- Difficult integration of best-of-breed components from other vendors.

### Migration and Exit Strategy

```mermaid
flowchart TD
    A["Inventory code, I/O, libraries, networks, licenses"] --> B{"Is source code available and documented?"}
    B -- "No" --> C["Reverse-engineer functional behavior from the running system"]
    B -- "Yes" --> D{"Is the code mostly IEC-portable?"}
    D -- "Yes" --> E["Automated or semi-automated conversion plus manual review"]
    D -- "No" --> F["Re-engineer from functional specification"]
    C --> F
    E --> G["Bind to target I/O and network"]
    F --> G
    G --> H["Simulate and compare against source behavior"]
    H --> I{"Equivalence and safety validation passed?"}
    I -- "No" --> E
    I -- "Yes" --> J["Commission and archive as-built documentation"]
```

#### Convert versus Re-Engineer

| Criterion | Conversion | Re-Engineering |
| --- | --- | --- |
| Code quality | Clean, documented, structured | Poorly structured or undocumented |
| Language | Mostly ST or well-structured FBD/LD | Heavy vendor-specific instructions or IL |
| Platform gap | Similar execution and data models | Large differences in task, I/O, or memory model |
| Risk tolerance | Limited tolerance for behavior change | Opportunity to improve design |
| Automated tooling | Available and proven for the source and target pair | Not available or unreliable |

**Limits of automated conversion tools [Inference: typical of migration tooling]**

- Graphical layout, comments, and documentation are often lost or degraded.
- Vendor-specific instructions are usually left unconverted and flagged for manual work.
- Timing, retention, and I/O update behavior are rarely translated automatically.
- Converted code can be correct but unidiomatic, which makes later maintenance harder.

#### Stepwise Exit Plan

1. **Inventory** all code, libraries, I/O, networks, HMI bindings, licenses, and certificates.
2. **Document intent** as functional specifications, state diagrams, and cause-and-effect matrices.
3. **Build the mapping sheet** for addresses, types, scaling, retention, and communication.
4. **Isolate vendor-specific code** into wrappers, if not already done.
5. **Select the target** based on lifecycle, support, openness, and cost.
6. **Implement** using the portable subset and the platform binding layer.
7. **Verify** with simulation, record-and-replay tests, and factory acceptance testing.
8. **Validate** safety and regulated functions according to the applicable procedures.
9. **Commission** with a rollback plan and parallel operation where feasible.
10. **Archive** the as-built documentation, source, and toolchain.

### Verifying Equivalence

| Technique | Purpose |
| --- | --- |
| Simulation | Run logic against simulated I/O in the vendor's simulator or a runtime emulator |
| Record and replay | Capture real input sequences from the old system and replay them to the new one, then compare outputs |
| Unit tests | Test function blocks in isolation with defined input vectors |
| Boundary testing | Test minimum, maximum, overflow, and invalid values |
| Timing tests | Compare response times and sequence timing within a defined tolerance |
| Power-cycle tests | Verify retentive data and startup behavior |
| Fault injection | Verify behavior on communication loss, sensor failure, and module faults |

For analog and process values, define an acceptance tolerance instead of expecting bit-exact equality:

$$\left| y_{new}(k) - y_{old}(k) \right| \le \epsilon$$

where $\epsilon$ is the permitted deviation derived from process requirements. For discrete sequences, allow a defined timing tolerance of a given number of scan cycles, because exact scan alignment cannot be guaranteed across platforms.

### Design-Time Portability Checklist

| Area | Check |
| --- | --- |
| Code | Logic uses only the agreed IEC subset, and vendor calls are confined to wrappers |
| Addressing | No absolute addresses in application logic |
| Types | Only portable data types, with explicit conversion for BCD, endianness, and strings |
| Timing | Time-dependent logic uses fixed-period tasks and explicit sample times |
| Retention | All retentive data is explicitly listed and justified |
| Libraries | Every proprietary library has a documented replacement strategy |
| Network | Open standards and documented interfaces are used wherever possible |
| HMI and SCADA | Tags bind to a neutral interface, and OPC UA is available where appropriate |
| Documentation | I/O list, functional specification, and state diagrams exist independent of the vendor tool |
| Source control | Text exports are stored in version control |
| Licenses | License ownership and transfer procedures are documented |
| Lifecycle | Product lifecycle status is reviewed on a schedule |
| Safety | Safety specifications are separate from implementation, and validation evidence is archived |
| Security | Security configuration is documented and reproducible |

### Common Pitfalls and Gotchas

1. **Assuming IEC compliance means portability.** Compliance tables list supported features, but dialect extensions, library differences, and configuration formats still block direct reuse.
2. **Hidden vendor calls in application logic.** Small, convenient proprietary instructions scattered through code make later conversion very costly.
3. **Sealed or protected blocks.** If source code is not delivered, the logic cannot be ported or even fully understood.
4. **Direct addressing in HMI and third-party systems.** External systems that use absolute addresses break when memory layout changes.
5. **Ignoring scan-time dependence.** Integrators, counters, and filters tied to scan time give different results on another platform.
6. **Retention surprises.** Values that survived power loss on the old platform may be cleared on the new one, or the reverse.
7. **Mixing numeric formats.** BCD, word order, and byte order errors can produce plausible but wrong values.
8. **Underestimating validation cost.** The code conversion may be cheap, while safety and regulatory revalidation dominates the budget.
9. **Network configuration files treated as an afterthought.** Device descriptions, topology, and security settings must be rebuilt and tested on the target.
10. **Losing the toolchain.** Without the matching engineering software version, license, and operating system, old projects cannot be opened. Archive installers and virtual machines.
11. **Over-abstracting.** Excessive abstraction layers add complexity and runtime overhead. Abstract the parts that are likely to change, not everything.
12. **Treating portability as binary.** Portability is a spectrum. Decide what must be portable (usually process logic and data interfaces) and accept lock-in elsewhere for good reasons.

All behavior described in this reference is generalized. Details change between CPU families, firmware, engineering software versions, and standards editions, so confirm each specific claim against the current vendor documentation and the applicable standards before relying on it.

**Conclusion**

Vendor lock-in in PLC systems is a layered, multi-dimensional condition. It spans code dialects, libraries, data models, hardware, networks, tools, licensing, safety validation, and human skills. Portability is achieved by separating portable process logic from a thin platform-specific binding layer, by restricting application code to a disciplined IEC 61131-3 subset, by using open networks and neutral interfaces such as OPC UA, and by protecting the ability to leave through source ownership, text exports, documentation, and archived toolchains. Because some lock-in is a reasonable trade for integration and support benefits, the practical goal is to measure it, choose it deliberately, and keep a tested exit path.

**Related Topics**

- IEC 61131-3 compliance levels and vendor compliance tables
- PLCopen XML import and export, and round-trip fidelity testing
- PLCopen motion control function block portability
- CODESYS-based platforms and device description files
- IEC 61499 and Eclipse 4diac distributed automation
- Open Process Automation (O-PAS) and OPC UA FX
- Hardware abstraction layer design patterns for PLC code
- PackML and ISA-88 state models for vendor-neutral machine behavior
- Safety function specification and revalidation after platform migration
- IEC 62443 cybersecurity in multi-vendor environments
- Legacy migration planning, factory acceptance testing, and rollback strategies
- Software-defined and virtual PLC architectures
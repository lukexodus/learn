## Siemens SIMATIC Product Family Overview


### Introduction

SIMATIC is Siemens' umbrella brand for industrial automation hardware and software. The name has been in use since the 1950s and covers programmable logic controllers, distributed I/O, human-machine interfaces (HMI), industrial PCs, engineering software, process control systems, and edge computing platforms. In practice, most engineers use "SIMATIC" to mean the S7 controller lines and the TIA Portal engineering environment.

**Key Points**

- SIMATIC is a portfolio, not a single product. It spans logic modules, PLCs, I/O, HMI, SCADA, DCS, and edge software.
- The current mainstream controllers are the **S7-1200** (basic) and the **S7-1500** (advanced), both engineered with **TIA Portal**.
- The legacy **S7-300** and **S7-400** lines are engineered with STEP 7 (Classic) or TIA Portal and are in lifecycle phase-out. Verify current lifecycle status with Siemens before specifying them for new projects.
- **PROFINET** is the primary fieldbus and controller-to-I/O communication standard across the family.
- Product names encode architecture. For example, `CPU 1516-3 PN/DP` reveals the series, performance class, and interfaces.

### Historical Lineage

| Generation | Approximate era | Notes |
| --- | --- | --- |
| SIMATIC S3 / S4 | 1950s to 1970s | Early relay-replacement and electronic control systems |
| SIMATIC S5 | Late 1970s to 1990s | Statement List programming, widely installed base; long retired |
| SIMATIC S7-200 / S7-300 / S7-400 | 1990s | Introduced the S7 instruction set, STEP 7, and MPI/PROFIBUS-centric communication |
| SIMATIC S7-1200 | Around 2009 | Compact controller with integrated PROFINET, engineered with TIA Portal |
| SIMATIC S7-1500 | Around 2012 to 2013 | High-performance controller with a symbolic, optimized memory model |

The years above are approximate. The S7-300/400 phase-out dates are version- and region-dependent [Unverified], so confirm them in the Siemens lifecycle information portal.

### Portfolio Map

```mermaid
flowchart TD
    A[SIMATIC Portfolio] --> B[Controllers]
    A --> C[Distributed I/O]
    A --> D[HMI and SCADA]
    A --> E[Industrial PC and Edge]
    A --> F[Process Control Systems]
    A --> G[Engineering Software]

    B --> B1[LOGO! Logic Module]
    B --> B2[Basic: S7-1200]
    B --> B3[Advanced: S7-1500]
    B --> B4[Distributed: ET 200SP CPU / ET 200pro CPU]
    B --> B5[Software Controller: CPU 1507S]
    B --> B6[Drive Controller]
    B --> B7[Legacy: S7-200 SMART / S7-300 / S7-400]

    C --> C1[ET 200SP]
    C --> C2[ET 200MP]
    C --> C3[ET 200AL / eco / pro / S / M]

    D --> D1[Basic Panels]
    D --> D2[Comfort and Unified Panels]
    D --> D3[WinCC Unified / Professional / V7]

    E --> E1[SIMATIC IPC]
    E --> E2[Industrial Edge]

    F --> F1[PCS 7]
    F --> F2[PCS neo]

    G --> G1[TIA Portal: STEP 7, WinCC, Startdrive]
    G --> G2[PLCSIM / PLCSIM Advanced]
    G --> G3[Openness API]
```

### Controller Families

#### LOGO! Logic Modules

LOGO! is a compact logic module for small automation tasks such as building automation, simple machines, and pump control. It is programmed graphically (LAD/FBD) using LOGO!Soft Comfort, or directly at the device on models with a display. It is not part of the S7 architecture and is not programmed in TIA Portal.

#### SIMATIC S7-1200 (Basic Controller)

The S7-1200 targets small and mid-sized machines.

- **Form factor:** compact CPU with onboard digital and analog I/O, expandable with signal boards (SB), signal modules (SM), and communication modules (CM).
- **Communication:** integrated PROFINET, with an integrated switch on some CPUs.
- **Technology functions:** high-speed counters, pulse train outputs (PTO) for motion, PID control, and motion control objects.
- **Common CPU variants:** CPU 1211C, 1212C, 1214C, 1215C, and 1217C. Naming follows the pattern of series, class, and supply/I/O variant (for example DC/DC/DC or AC/DC/Relay).
- **Second generation:** Siemens has introduced an **S7-1200 G2** generation with expanded capabilities. Feature and firmware details are version-dependent [Unverified], so consult the current product documentation.

#### SIMATIC S7-1500 (Advanced Controller)

The S7-1500 is the flagship modular controller for mid-range to high-end machines and plants.

- **Performance range:** from the CPU 1511 up to the CPU 1518, with increasing memory and instruction execution speed.
- **Architecture:** a backplane bus with very short cycle times, plus a system-wide symbolic, optimized memory model.
- **Integrated features:** a display on the CPU front for diagnostics and IP configuration, an integrated web server, OPC UA server functionality (licensing depends on CPU and firmware), integrated trace, and system diagnostics.
- **Security:** access-level protection, know-how protection for blocks, and TLS-based secure communication in current firmware versions.

**Variants of the S7-1500 platform**

| Variant | Suffix or type | Purpose |
| --- | --- | --- |
| Standard CPUs | CPU 15xx-1 PN, 15xx-2 PN, 15xx-3 PN/DP | General automation |
| Compact CPUs | CPU 1512C-1 PN, 1511C-1 PN | Integrated I/O and technology functions |
| Technology CPUs (T-CPU) | CPU 15xxT | Advanced motion control (kinematics, cam, gearing) |
| Failsafe CPUs (F-CPU) | CPU 15xxF | Safety-related functions up to SIL 3 / PL e, per applicable certification |
| Redundant CPUs (R/H) | CPU 1513R-1 PN, 1515R-2 PN, 1517H-3 PN, 1518HF-4 PN | High availability |
| Software Controller | CPU 1507S | Controller runs on an industrial PC |
| Drive Controller | CPU 1504D TF / 1507D TF | Controller combined with SINAMICS drive functionality |
| Multifunctional Platform (MFP) | CPU 1515 MFP and similar | Runs Linux/C++ apps alongside PLC logic |

Available models and names change over time [Unverified], so verify current offerings in the Siemens catalog.

#### Distributed Controllers

The **ET 200SP CPU** (for example CPU 1510SP-1 PN, 1512SP-1 PN, 1515SP PC2) and the **ET 200pro CPU** put controller functionality directly into a distributed I/O station. They suit decentralized, modular machine designs and control cabinets with limited space.

#### SIMATIC S7-200 SMART

S7-200 SMART is a low-cost compact controller line aimed primarily at cost-sensitive markets. It is engineered with STEP 7-Micro/WIN SMART rather than TIA Portal.

#### Legacy: S7-300 and S7-400

S7-300 (modular, mid-range) and S7-400 (high-performance and redundant) remain in large installed bases. Migration is typically to the S7-1500 using TIA Portal migration tools. Migration is rarely one-to-one, because hardware modules, communication (MPI to PROFINET), and program conventions differ.

### Reading a CPU Name and Order Number

Siemens names follow a structure that lets you decode a CPU quickly.



```
CPU 1516-3 PN/DP
|   ||  | |  |
|   ||  | |  +-- Additional PROFIBUS DP master interface
|   ||  | +----- PROFINET interface
|   ||  +------- Number of communication interfaces (3)
|   |+---------- Performance class (16)
|   +----------- Series digit (15 = S7-1500)
 +--------------- CPU
```

Order numbers (MLFB) start with `6ES7`. The three digits after `6ES7` broadly identify the product family and type. For example, `6ES7 511-1AK02-0AB0` identifies an S7-1500 CPU. The trailing version code reflects the hardware/firmware generation and matters when selecting the matching TIA Portal device version. [Inference] The exact meaning of each segment of the order number is not fully standardized across all product types.

### Comparing the Main Controller Classes

The values below are indicative. Exact specifications vary by CPU model and firmware version [Unverified], so consult the datasheet.

| Aspect | S7-1200 | S7-1500 | ET 200SP CPU | Software Controller |
| --- | --- | --- | --- | --- |
| Typical application | Small to medium machines | Medium to large machines, lines, plants | Decentralized, compact stations | PC-based automation |
| Performance | Basic | High to very high | Medium to high | Depends on the host PC |
| Programming memory | Limited | Large | Medium | Large |
| Integrated I/O | Yes | Compact CPUs only | No (I/O by BaseUnits) | No |
| Motion control | PTO-based | Advanced (T-CPU) | Yes (depending on CPU) | Yes |
| Failsafe options | F-CPUs and safety-capable models | F-CPUs (higher SIL/PL scope) | F-CPUs | F-versions |
| Redundancy | No | R and H CPUs | Limited | Limited |
| Engineering | TIA Portal | TIA Portal | TIA Portal | TIA Portal |

### Distributed I/O: SIMATIC ET 200 Family

| Family | Protection class | Typical use |
| --- | --- | --- |
| ET 200SP | IP20 | Compact modular I/O in control cabinets; supports CPUs, safety, and motor starters |
| ET 200MP | IP20 | S7-1500 modules used as remote I/O |
| ET 200AL | IP65/67 | Field-mounted, tool-less connection, sensor/actuator-near installations |
| ET 200eco PN | IP65/67 | Cost-optimized field I/O |
| ET 200pro | IP65/67 | Modular field I/O with more features |
| ET 200S / ET 200M | IP20 | Established legacy families |

Distributed I/O connects to controllers via **PROFINET IO** (or PROFIBUS DP in legacy installations). The controller acts as an **IO controller**, and the ET 200 station acts as an **IO device**. In addition to standard I/O, the ET 200 ecosystem covers IO-Link masters, fail-safe I/O modules, energy meters, and motor starters.

### Communication and Networking

- **PROFINET IO:** real-time Ethernet fieldbus. RT (Real-Time) is common. IRT (Isochronous Real-Time) supports tightly synchronized motion applications.
- **PROFIBUS DP:** legacy serial fieldbus, supported through DP master interfaces and communication modules.
- **S7 communication:** proprietary PUT/GET and BSEND/BRCV services between S7 controllers.
- **Open User Communication (OUC):** TCP, UDP, and ISO-on-TCP via instructions such as `TSEND_C` and `TRCV_C`.
- **OPC UA:** server (and, on some CPUs, client) functionality for vendor-neutral data exchange.
- **Modbus TCP:** supported through library blocks and instructions.
- **MQTT and other IoT protocols:** available through libraries and dedicated modules or edge apps, depending on the platform [Unverified].
- **Web server:** built-in diagnostic and user-defined web pages.
- **Communication modules:** CM/CP modules add PROFIBUS, serial (RS-232/485), and firewall/VPN functionality (for example CP 1543-1).

### Human-Machine Interface and SCADA

| Product line | Role |
| --- | --- |
| SIMATIC Basic Panels | Entry-level touch and key panels for simple machines |
| SIMATIC Comfort Panels | Larger, feature-rich panels with full WinCC (TIA Portal) functionality |
| SIMATIC Unified Comfort Panels | Panels running **WinCC Unified**, an HTML5/web-based runtime |
| SIMATIC Mobile Panels | Portable panels with e-stop and enabling switch |
| WinCC (TIA Portal) Professional | PC-based runtime for larger HMI systems and small SCADA |
| WinCC Unified PC | PC-based Unified runtime |
| WinCC V7 | Established SCADA system, engineered outside TIA Portal |

### Process Control Systems

- **SIMATIC PCS 7:** an established distributed control system (DCS) for process industries, built on S7-400/S7-400H hardware and, in more recent versions, S7-1500-based components, with a WinCC-based operator system and CFC/SFC engineering [Unverified for the exact controller hardware mix in the latest version].
- **SIMATIC PCS neo:** a newer, web-based DCS with an integrated engineering and operations environment.

### Industrial PCs and Edge

- **SIMATIC IPC:** rugged industrial PCs, panel PCs, box PCs, and rack PCs. They host software controllers, HMI/SCADA, and edge workloads.
- **SIMATIC Industrial Edge:** a platform for deploying containerized applications (analytics, data connectors, AI inference) on edge devices near the machine. Apps are managed centrally through an edge management system.

### Engineering Software

#### TIA Portal (Totally Integrated Automation Portal)

TIA Portal integrates the engineering of controllers, HMI, drives, and networks in one environment.

| Component | Purpose |
| --- | --- |
| STEP 7 (Basic/Professional) | Controller programming and hardware configuration |
| WinCC | HMI and visualization engineering |
| Startdrive | Commissioning of SINAMICS drives |
| STEP 7 Safety | Failsafe program development |
| SIMOCODE ES / other options | Motor management and specialized devices |
| PLCSIM | Simulation of S7-1200/S7-1500 logic |
| PLCSIM Advanced | Advanced simulation with API access, virtual Ethernet, and OPC UA support |
| TIA Portal Openness | API for scripting the engineering environment |
| Version Control Interface | Integration with external version control systems |

TIA Portal versions are numbered (for example V17, V18, V19, V20). Projects generally cannot be opened in older versions without conversion, and device firmware support is tied to the version. Check the compatibility matrix in Siemens documentation before upgrading.

#### Programming Languages (IEC 61131-3 Aligned)

| Language | Abbreviation | Typical use |
| --- | --- | --- |
| Ladder Diagram | LAD | Boolean and interlocking logic |
| Function Block Diagram | FBD | Signal-flow logic |
| Structured Control Language | SCL | Structured Text; algorithms, data handling |
| Statement List | STL | Instruction-list style, mainly legacy |
| S7-GRAPH | GRAPH | Sequential control (sequencer) |
| S7-PLCSIM / CFC |  | CFC is used chiefly in PCS 7 |

Language availability varies by CPU family and TIA Portal version. For example, GRAPH and STL support differs between S7-1200 and S7-1500 [Unverified].

### Program Organization in S7 Controllers

The S7 program structure uses several block types.

| Block | Purpose |
| --- | --- |
| **OB** (Organization Block) | Entry point called by the operating system (for example OB1 for the main cycle, cyclic interrupt OBs, startup OBs, diagnostic and error OBs) |
| **FC** (Function) | Stateless code block without instance memory |
| **FB** (Function Block) | Code block with instance data stored in an instance DB |
| **DB** (Data Block) | Storage for data, either global or as an instance of an FB |
| **UDT** (PLC data type) | User-defined structured data type |

Modern S7-1200/1500 projects favor **optimized block access**, in which data is addressed symbolically and the compiler determines the memory layout. This differs from classic absolute addressing (for example `DB1.DBX0.0`).

### Example: Motor Start/Stop Function Block in SCL

**Example**

```pascal
FUNCTION_BLOCK "FB_MotorControl"
VERSION : 0.1
   VAR_INPUT
      StartCmd : Bool;      // Momentary start pushbutton
      StopCmd  : Bool;      // Normally-closed stop, TRUE = healthy
      Overload : Bool;      // TRUE = overload tripped
   END_VAR
   VAR_OUTPUT
      MotorRun : Bool;
      Fault    : Bool;
   END_VAR
   VAR
      RunLatch : Bool;
      StartTimer : TON_TIME;
   END_VAR
   VAR CONSTANT
      StartDelay : Time := T#2s;
   END_VAR

BEGIN
   // Fault detection
   #Fault := #Overload;

   // Seal-in start/stop logic
   IF #StartCmd AND #StopCmd AND NOT #Fault THEN
      #RunLatch := TRUE;
   END_IF;

   IF NOT #StopCmd OR #Fault THEN
      #RunLatch := FALSE;
   END_IF;

   // Delay the output after a start request
   #StartTimer(IN := #RunLatch, PT := #StartDelay);
   #MotorRun := #StartTimer.Q;
END_FUNCTION_BLOCK
```

**Output**

| Step | StartCmd | StopCmd | Overload | RunLatch | MotorRun |
| --- | --- | --- | --- | --- | --- |
| 1 | FALSE | TRUE | FALSE | FALSE | FALSE |
| 2 | TRUE | TRUE | FALSE | TRUE | FALSE (timer running) |
| 3 | FALSE | TRUE | FALSE | TRUE | TRUE after 2 s |
| 4 | FALSE | FALSE | FALSE | FALSE | FALSE |

The timer instance is declared as `TON_TIME` inside the FB, which stores the timer state in the FB's instance data block. Syntax details, such as the exact timer data type name and the `VERSION` line, can vary by TIA Portal version.

### Example: Typical Project Setup Workflow in TIA Portal

1. Create a new project and add a device (for example CPU 1516-3 PN/DP with a specific order number and firmware version).
2. Configure the hardware: add I/O modules, communication modules, and PROFINET IO devices.
3. Assign IP addresses and PROFINET device names, and set the subnet.
4. Define PLC tags (symbolic I/O addresses) and create data blocks.
5. Write the program in OB1 and subordinate FCs/FBs.
6. Add an HMI device, configure the connection to the PLC, and create screens bound to PLC tags.
7. Compile hardware and software, resolving errors and warnings.
8. Download to the PLC (or to PLCSIM for testing), then go online for monitoring and diagnostics.

### Security Features Across the Family

- **Access protection:** graded access levels (for example full access, read access, HMI access, no access), with password protection.
- **Know-how protection:** encrypts block content and can bind it to a specific CPU serial number.
- **Secure communication:** TLS-based communication for PG/PC, OPC UA, and HMI connections in current firmware.
- **Certificates:** certificate management in TIA Portal for secure connections.
- **Integrated and external protection:** firewall/VPN communication processors and SCALANCE security appliances, following defense-in-depth practice (for example the IEC 62443 model).
- **Firmware updates:** signed firmware packages, applied through TIA Portal, the web server, or memory cards.

Which protections are available depends on the CPU and its firmware version [Unverified for specific models], so consult the security documentation for the target device.

### Functional Safety in SIMATIC

SIMATIC offers integrated safety through F-CPUs, F-I/O modules, and the **STEP 7 Safety** package. Safety programs run in a separate, certified F-runtime group. Safety-related content is typically protected by a separate password and a safety-program signature. Certification levels (SIL and Performance Level) depend on the specific hardware, firmware, and configuration, so verify them against the applicable certificates.

### Selection Guidelines

| Requirement | Typical starting point |
| --- | --- |
| Small machine, limited I/O, basic motion | S7-1200 |
| Mid- to high-end machine, fast cycle time, large programs | S7-1500 |
| Complex motion (cams, kinematics) | S7-1500 T-CPU or Drive Controller |
| Decentralized, compact station | ET 200SP CPU |
| PC-based control alongside IT workloads | Software Controller on SIMATIC IPC |
| High availability | S7-1500 R/H or legacy S7-400H |
| Safety functions | F-CPU with F-I/O |
| Simple logic tasks | LOGO! |
| Process industry, large I/O counts | PCS 7 or PCS neo |

Selection also depends on lifecycle status, regional availability, project standards, and migration paths, and none of these can be inferred from this overview alone.

### Common Pitfalls

- Mixing TIA Portal versions with incompatible firmware or device versions.
- Assuming an S7-1200 program can be downloaded unchanged to an S7-1500. Hardware configurations are not directly interchangeable.
- Forgetting that optimized block access changes how data can be addressed from external systems (for example, HMI and third-party clients may need non-optimized access or PUT/GET enabled).
- Enabling PUT/GET communication without recognizing that it weakens access control.
- Confusing PROFINET device names with IP addresses. Device names, not IP addresses, identify devices to the IO controller.
- Selecting legacy hardware without checking lifecycle status.

**Conclusion**

The SIMATIC family provides a scalable automation stack: LOGO! and S7-1200 for compact applications, S7-1500 and its variants for demanding applications, distributed controllers and ET 200 I/O for decentralized designs, PC-based and edge options for IT convergence, and PCS 7 and PCS neo for process plants. TIA Portal unifies engineering across most of these products. Model names, firmware features, and lifecycle status change frequently, so validate specifics against current Siemens documentation and datasheets before specifying hardware or committing to a design.

**Related Topics**

- TIA Portal project structure and device configuration
- S7-1200 versus S7-1500 architecture and memory model
- PROFINET IO configuration and diagnostics
- Siemens data blocks, optimized access, and PLC data types
- OB types and the S7 cyclic program execution model
- HMI development with WinCC (Comfort and Unified)
- PLCSIM and PLCSIM Advanced for simulation and virtual commissioning
- STEP 7 Safety and failsafe programming
- Siemens PLC security configuration and IEC 62443 alignment
- Migrating from S7-300/400 to S7-1500
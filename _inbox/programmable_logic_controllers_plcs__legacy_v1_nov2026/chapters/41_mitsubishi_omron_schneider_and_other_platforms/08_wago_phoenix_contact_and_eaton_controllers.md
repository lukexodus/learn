## WAGO, Phoenix Contact, and Eaton Controllers


### Introduction

**WAGO** (Germany), **Phoenix Contact** (Germany), and **Eaton** (Ireland/USA) each supply controllers that are widely used in machine building, building automation, energy and utilities, process skids, and industrial IoT. They share one important trait: much of their portfolio is built on **CODESYS** (or a CODESYS-derived runtime) or on open platforms such as Linux, which sets them apart from proprietary single-vendor ecosystems.

| Vendor | Controller families covered | Main engineering software |
| --- | --- | --- |
| **WAGO** | PFC100, PFC200, PFC300 (Linux-based PFCs), Compact Controller 100 (CC100), Edge Controller (CC100/Edge Computer), 750 series I/O system | e!COCKPIT (CODESYS V3-based), WAGO-I/O-PRO (CODESYS V2-based, legacy) |
| **Phoenix Contact** | PLCnext Control (AXC F 1152, AXC F 2152, AXC F 3152, RFC 4072S, and others), ILC series (legacy), Axioline and Inline I/O | PLCnext Engineer, plus open-source languages and tools |
| **Eaton** | easyE4 (compact), XC series (XC100, XC200, XC300), XV panels with PLC functionality, SmartWire-DT | easySoft (easyE4), XSoft-CODESYS (XC series, V2 and V3 variants) |

**IEC 61131-3 refresher:** This is the international standard defining PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List) and the program organization model (programs, function blocks, functions).

**CODESYS refresher:** CODESYS is a vendor-independent IEC 61131-3 development system and runtime used by many PLC manufacturers. Controllers that embed it share a common project structure (device tree, application tree, library manager, task configuration), so skills transfer between vendors.

**Key Points**

- WAGO PFC controllers and Eaton XC controllers are CODESYS-based. Phoenix Contact PLCnext Control is a Linux-based platform with its own runtime, the Programmable Logic Controller Next (PLCnext) technology, which can run IEC 61131-3 code alongside C++, C#, and MATLAB/Simulink code.
- Part numbers, memory sizes, port counts, supported protocols, and software features differ by model, firmware, and software version. Verify against current vendor catalogs, manuals, and release notes.
- Items tagged [Unverified] or [Inference] are version- or model-dependent, or are general guidance not tied to a specific manual.

---

### Platform Positioning

| Aspect | WAGO | Phoenix Contact | Eaton |
| --- | --- | --- | --- |
| Typical role | Compact, DIN-rail, spring-clamp I/O-centric control, building and energy automation | Open, multi-language control with strong IT/OT convergence | Compact controllers and PLC-enabled HMIs, strong link to Eaton switchgear and drives |
| Hardware character | PFC controllers join the 750 series I/O stack directly | Controllers plus Axioline and Inline I/O, modular and extensible | easyE4 (relay replacement), XC (modular), XV (HMI plus PLC) |
| Runtime | Linux with CODESYS runtime (PFC200 and PFC300), CODESYS V3 | PLCnext Runtime on Linux (real-time, deterministic) | CODESYS-based runtime (XC), proprietary runtime (easyE4) |
| Programming | IEC 61131-3, optional C and Docker on some models | IEC 61131-3, C++, C#, MATLAB/Simulink, Python through containers [Unverified] | easyE4: circuit-diagram view and function blocks. XC: IEC 61131-3 |
| IT features | Web server, OPC UA, MQTT, Docker on selected models | Open ecosystem, app store (PLCnext Store), containers, REST-style data access | Basic web and Ethernet features on XC. easyE4 offers limited IT features |

[Inference] WAGO and Eaton XC are the closest to a traditional CODESYS experience. Phoenix Contact PLCnext offers the broadest software openness. easyE4 is closest to a smart relay.

---

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 480" width="840" height="480" role="img" aria-label="Open controller architecture (svg_diagram)">
<title>Open Controller Architecture (svg_diagram)</title>
<rect x="0" y="0" width="840" height="480" fill="#ffffff" stroke="#999999" />
<text x="420" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Open Controller Architecture (svg_diagram)</text>
<rect x="30" y="55" width="230" height="70" rx="6" fill="#e8f0fe" stroke="#334466" />
<text x="145" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Engineering PC</text>
<text x="145" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">e!COCKPIT / PLCnext Engineer / XSoft</text>
<rect x="305" y="55" width="230" height="70" rx="6" fill="#fff4e0" stroke="#664422" />
<text x="420" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">SCADA / MES / Cloud</text>
<text x="420" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA / MQTT / Modbus TCP</text>
<rect x="580" y="55" width="230" height="70" rx="6" fill="#e9f7ec" stroke="#2f6a3c" />
<text x="695" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">HMI Panels</text>
<text x="695" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Web visualization / vendor HMI</text>
<line x1="40" y1="170" x2="800" y2="170" stroke="#333333" stroke-width="3" />
<text x="420" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ethernet network (control and IT/OT)</text>
<line x1="145" y1="125" x2="145" y2="170" stroke="#333333" stroke-width="2" />
<line x1="420" y1="125" x2="420" y2="170" stroke="#333333" stroke-width="2" />
<line x1="695" y1="125" x2="695" y2="170" stroke="#333333" stroke-width="2" />
<rect x="30" y="215" width="240" height="100" rx="6" fill="#f3e8fe" stroke="#553377" />
<text x="150" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">WAGO PFC200 / PFC300</text>
<text x="150" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Linux + CODESYS runtime</text>
<text x="150" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">750 series I/O stack</text>
<rect x="300" y="215" width="240" height="100" rx="6" fill="#fde8e8" stroke="#773333" />
<text x="420" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Phoenix Contact PLCnext Control</text>
<text x="420" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Linux + PLCnext Runtime</text>
<text x="420" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Axioline I/O, PROFINET, apps</text>
<rect x="570" y="215" width="240" height="100" rx="6" fill="#e8fafd" stroke="#2a6677" />
<text x="690" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Eaton XC / easyE4</text>
<text x="690" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CODESYS runtime / easyE4 runtime</text>
<text x="690" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">XIO / SmartWire-DT / easyE4 I/O</text>
<line x1="150" y1="170" x2="150" y2="215" stroke="#333333" stroke-width="2" />
<line x1="420" y1="170" x2="420" y2="215" stroke="#333333" stroke-width="2" />
<line x1="690" y1="170" x2="690" y2="215" stroke="#333333" stroke-width="2" />
<rect x="40" y="370" width="240" height="70" rx="6" fill="#f5f5f5" stroke="#555555" />
<text x="160" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Remote I/O</text>
<text x="160" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PROFINET / Modbus / CANopen</text>
<rect x="300" y="370" width="240" height="70" rx="6" fill="#fff9e0" stroke="#776622" />
<text x="420" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Drives / Motion</text>
<text x="420" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fieldbus or pulse interfaces</text>
<rect x="560" y="370" width="240" height="70" rx="6" fill="#eef7ff" stroke="#335577" />
<text x="680" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Field Devices</text>
<text x="680" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, actuators, contactors</text>
<line x1="150" y1="315" x2="160" y2="370" stroke="#333333" stroke-width="2" />
<line x1="420" y1="315" x2="420" y2="370" stroke="#333333" stroke-width="2" />
<line x1="690" y1="315" x2="680" y2="370" stroke="#333333" stroke-width="2" />
</svg>

---

### Common Foundations

#### Scan Cycle and Response Time

A controller repeatedly reads inputs, executes the program, services communications, and writes outputs.

$$T_{cycle} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

A conservative worst-case response for a point updated once per cycle is:

$$t_{resp} \approx t_{filter} + 2 \times T_{cycle} + t_{out}$$

**Example**

An input has a 3 ms filter, the task cycle is 10 ms, and the output delay is 2 ms.

$$t_{resp} \approx 3 + 2 \times 10 + 2 = 25\ ms$$

[Inference] This is a planning estimate. Remote I/O over fieldbus adds the bus update time, and event or interrupt tasks respond faster than a cyclic estimate. Verify by measurement.

#### Task Utilization

For a cyclic task:

$$U = \frac{T_{exec}}{T_{interval}} \times 100\%$$

**Example**

A 10 ms cyclic task with a measured worst-case execution time of 2.5 ms:

$$U = \frac{2.5}{10} \times 100\% = 25\%$$

Keep worst-case utilization well below 100% so that communication, background services, and online changes do not cause overruns.

#### Linux-Based Controllers

WAGO PFC200 and PFC300 and Phoenix Contact PLCnext Control run a Linux-based operating system, usually with a real-time kernel configuration, and host the PLC runtime as one or more processes. [Unverified: kernel variants and real-time behavior vary by model and firmware]

**Practical consequences**

- Non-PLC services (web server, SSH, OPC UA server, MQTT client, containers) share CPU resources with the PLC runtime. Heavy background load can increase jitter.
- File system and network settings are accessible through web-based management pages and, on some models, a command line.
- Firmware updates are applied through a firmware package, and the PLC application is stored separately. Always back up the application before updating.

---

### WAGO Controllers

#### Product Families

| Family | Typical Role | Notes |
| --- | --- | --- |
| **PFC100** | Cost-effective compact controller | Fewer interfaces than PFC200. [Unverified: feature split varies by model] |
| **PFC200** | Mainstream controller | Linux and CODESYS runtime, Ethernet, serial, optional fieldbus variants (PROFIBUS, CANopen, and others), on-board web server, and optional extra features by model |
| **PFC300** | Newer-generation controller | Higher performance and extended security and networking features [Unverified] |
| **Compact Controller 100 (CC100)** | Small, compact control | On-board I/O, programmed with e!COCKPIT [Unverified] |
| **Edge Controller / Edge Computer** | Edge and IIoT functions | Runs container-based software alongside control [Unverified] |
| **750 series I/O system** | Modular I/O | Spring-clamp terminal blocks, hundreds of module types, connected by the PFC's internal bus or by fieldbus couplers |

#### Hardware Architecture

A typical WAGO station:

1. **Controller** (PFC) with 24 V DC supply, Ethernet ports (often with an internal switch), and a service interface.
2. **Internal I/O bus** (K-Bus or similar) connecting the 750 series I/O modules directly to the controller. [Unverified: bus names and limits vary by series]
3. **I/O modules:** discrete, analog, temperature, counter, relay, serial interface, communication gateway, safety, and specialty modules.
4. **End module** closing the internal bus.
5. **Optional memory card** (SD) for application storage or data logging, depending on the model.

**Key Points**

- The physical module order must match the configuration in e!COCKPIT. The process image offset of each module depends on its position and type.
- Respect the maximum number of modules and the power budget of the internal bus. Add **field-side or system supply modules** where required.

#### Engineering Software

| Tool | Description |
| --- | --- |
| **e!COCKPIT** | CODESYS V3-based engineering environment with IEC 61131-3 editors, device tree, library manager, visualization, and project tools. It also integrates WAGO-specific configuration and diagnostics. [Unverified: feature set depends on e!COCKPIT version] |
| **WAGO-I/O-PRO** | CODESYS V2-based environment for older controllers. Legacy |
| **WAGO web-based management (WBM)** | Browser-based setup for network, services, users, and diagnostics |
| **WAGO Ethernet Settings** | Utility for initial network configuration |

**Project structure (e!COCKPIT)**

```text
Project
├── Device tree
│   ├── PFC200 controller
│   │   ├── PLC Logic
│   │   │   ├── Application
│   │   │   │   ├── Library Manager
│   │   │   │   ├── POUs (PRG, FB, FUN)
│   │   │   │   ├── DUTs (structures, enums)
│   │   │   │   ├── GVLs (global variable lists)
│   │   │   │   ├── Task Configuration
│   │   │   │   └── Visualizations (optional)
│   │   ├── Ethernet / fieldbus interfaces
│   │   │   ├── Modbus TCP master / slave
│   │   │   ├── PROFINET controller or device (model-dependent)
│   │   │   ├── CANopen / PROFIBUS (variant-dependent)
│   │   ├── Local I/O bus (Kbus)
│   │   │   └── 750 series modules in physical order
```

#### Process Image and I/O Mapping

Module data is mapped into the controller's **process image**. In e!COCKPIT the **I/O Mapping** editor links channels to variables, and **automatic address assignment** places the data of each module in sequence.

**Example**

| Slot | Module | Direction | Size |
| --- | --- | --- | --- |
| 1 | 8-channel digital input | Input | 8 bits |
| 2 | 8-channel digital input | Input | 8 bits |
| 3 | 4-channel analog input | Input | 4 words (64 bits) |
| 4 | 8-channel digital output | Output | 8 bits |

[Unverified] Digital modules may be packed in the process image differently from the sequence of channels shown. Analog modules also use control and status bytes in some module types. Always use the generated I/O mapping rather than computing offsets by hand.

#### Communication

| Interface | Typical Use | Notes |
| --- | --- | --- |
| **Ethernet (on-board switch)** | Programming, Modbus TCP, OPC UA, web | Many PFC models provide two Ethernet ports on an internal switch, supporting daisy-chain topologies |
| **Modbus TCP and RTU** | SCADA and devices | Master and slave function via libraries and device tree |
| **PROFINET** | Controller or device | Model-dependent |
| **PROFIBUS DP, CANopen, DeviceNet** | Fieldbus integration | Variants with dedicated interfaces or I/O modules |
| **EtherNet/IP** | Adapter or scanner | Model-dependent [Unverified] |
| **OPC UA** | Server, optional client | Typically via a library or runtime option [Unverified: licensing and availability] |
| **MQTT and cloud connectors** | IIoT | Library-based (for example, WAGO cloud connectivity libraries) [Unverified] |
| **BACnet, KNX, DALI, EnOcean, LON** | Building automation | Via dedicated libraries or I/O modules |

[Inference] WAGO's strength lies in building and energy automation, where protocol-specific I/O modules and libraries (DALI, KNX, BACnet, and similar) reduce integration effort.

#### Web Visualization

e!COCKPIT includes a visualization editor that can serve a **web visualization** from the controller to a browser. [Unverified: capabilities and licensing depend on the version]

---

### Phoenix Contact Controllers

#### Product Families

| Family | Typical Role | Notes |
| --- | --- | --- |
| **PLCnext Control AXC F 1152** | Compact entry controller | Linux-based, Axioline-F local bus, Ethernet [Unverified] |
| **PLCnext Control AXC F 2152** | Mid-range | More performance and memory, PROFINET controller, and more interfaces [Unverified] |
| **PLCnext Control AXC F 3152** | Higher-performance | [Unverified: performance and features] |
| **PLCnext Control RFC 4072S** | Rack-style, high-performance, safety-capable | Safety-capable variant with safety I/O [Unverified] |
| **PLCnext Control EPC series** | Edge PC and industrial PC style | [Unverified] |
| **ILC series** | Legacy compact controllers | Older, PC Worx-based [Unverified: lifecycle status] |
| **Axioline F and Inline** | I/O systems | Modular I/O with local bus connections |

[Unverified] The model lineup changes frequently. Confirm in the current Phoenix Contact catalog.

#### PLCnext Technology Concept

PLCnext Control separates concerns into a layered architecture:

```mermaid
flowchart TD
    A[Engineering: PLCnext Engineer, Visual Studio, Eclipse, MATLAB/Simulink] --> B[Program languages: IEC 61131-3, C++, C#, Simulink code]
    B --> C[PLCnext Runtime: Execution and Synchronization Manager - ESM]
    C --> D[Global Data Space - GDS]
    D --> E[Services: OPC UA, web server, MQTT, data logger, custom services]
    D --> F[Process data: Axioline, PROFINET, local bus]
    C --> G[Real-time Linux kernel]
```

**Key concepts**

| Concept | Description |
| --- | --- |
| **Execution and Synchronization Manager (ESM)** | Schedules tasks in real time and synchronizes the exchange of process data between tasks |
| **Global Data Space (GDS)** | A shared, typed data area through which programs written in different languages exchange data and from which external services (such as OPC UA) read |
| **Tasks and programs** | A task defines timing (cyclic, event, or background), and programs are assigned to tasks |
| **Components and Programs** | Software modules in C++ or IEC 61131-3 that run inside tasks |
| **PLCnext Store** | Marketplace for apps and function extensions [Unverified] |

**Key Points**

- Programs written in IEC 61131-3 and in C++ can read and write the same GDS variables. This allows a mixed-language system, for example IEC 61131-3 for sequence logic and C++ for a custom algorithm.
- Timing between tasks is deterministic under the ESM, but the design must choose task priorities and cycle times carefully.

#### Engineering Software

| Tool | Description |
| --- | --- |
| **PLCnext Engineer** | Main IEC 61131-3 engineering tool with hardware configuration, programming editors, HMI and visualization (web-based), and diagnostics. Supports LD, FBD, ST, SFC, and IL. [Unverified: availability of every language depends on version] |
| **Visual Studio and Eclipse integration** | C++ development using the PLCnext SDK |
| **MATLAB/Simulink integration** | Model-based design with code generation for the controller |
| **Web-based management (WBM)** | Network, firmware, users, certificates, and services configuration |
| **PLCnext CLI** | Command-line interface for building and deploying projects and libraries [Unverified: capabilities per version] |

**Project structure (PLCnext Engineer)**

```text
Project
├── PLANT (hierarchy of controllers and field devices)
│   ├── AXC F 2152 controller
│   │   ├── Data List (GDS variables)
│   │   ├── Tasks (cyclic, event, background)
│   │   ├── Programs (assigned to tasks)
│   │   ├── Function Blocks and Functions
│   │   ├── Axioline local bus modules
│   │   ├── PROFINET controller and devices
│   ├── HMI (web-based visualization)
├── COMPONENTS (programs, libraries)
```

#### Communication

| Protocol | Typical Use | Notes |
| --- | --- | --- |
| **PROFINET** | Controller and device roles | Controller on most PLCnext models, device role through a function extension or model [Unverified] |
| **Axioline F local bus** | Direct local I/O | High-speed, deterministic local bus |
| **OPC UA** | Server for the GDS, secured with certificates | Available on PLCnext Control [Unverified: licensing, version] |
| **MQTT** | Cloud and IIoT publication | Via app or function extension [Unverified] |
| **Modbus TCP** | Third-party devices and SCADA | Via libraries or app [Unverified] |
| **EtherNet/IP, EtherCAT, and others** | Plant integration | Via apps, function extensions, or dedicated models [Unverified] |
| **REST-style data access** | Data from the GDS over HTTPS | [Unverified: availability and authentication options] |

#### Open Development Example (Conceptual)

The following sketch shows the data exchange idea only. Exact class names, attributes, and build settings differ by SDK version, so consult the PLCnext SDK documentation. [Unverified]

```text
// Conceptual layout of a C++ program in PLCnext
// Component  : provides lifecycle management (start, stop, parameters)
// Program    : executed cyclically by a task; reads and writes ports
// Ports      : variables attached to the Global Data Space

Program::Execute()
{
    // read input port values from the GDS
    // run algorithm
    // write output port values to the GDS
}
```

**Key Points**

- Keep control-critical code in deterministic tasks, and keep heavy computation or I/O blocking operations out of high-priority cyclic tasks.
- Define ports and variables with explicit types and document the interface between languages.

---

### Eaton Controllers

#### Product Families

| Family | Typical Role | Notes |
| --- | --- | --- |
| **easyE4** | Compact smart relay and small PLC | Base units with I/O, expansion modules, optional display, Ethernet on many base units |
| **easyE4 expansion** | I/O and communication | Digital, analog, temperature expansion, and communication modules |
| **XC100 / XC200** | Compact modular controllers | CODESYS V2-based, I/O expansion modules (XI/OC) [Unverified: lifecycle status] |
| **XC300** | Higher-performance modular controller | CODESYS V3-based [Unverified] |
| **XV series (panels with PLC)** | HMI with integrated controller | Touch panel combined with a PLC runtime [Unverified: variant-dependent] |
| **SmartWire-DT** | Connection of Eaton contactors, starters, and drives | Simplified wiring between the controller and switching devices |

[Unverified] Eaton's controller line, product names, and lifecycle status have changed over time. Confirm in the current Eaton catalog.

#### easyE4

The easyE4 targets small automation tasks such as pumps, ventilation, lighting, access control, and small machines.

| Feature | Description |
| --- | --- |
| **Programming** | **easySoft** software with a **circuit diagram** (ladder-like) editor and function block elements such as timers, counters, comparators, analog value functions, and PID blocks [Unverified: exact function block set varies by version] |
| **Display and keypad** | Many base units include a display and keypad for local setup and monitoring |
| **Networking** | Ethernet, Modbus TCP, and an easyNet-style peer-to-peer network for sharing data between units [Unverified] |
| **Memory card** | Program transfer and data logging, depending on model |
| **Cloud integration** | Optional connectivity features [Unverified] |

**Typical easyE4 logic elements**

| Element | Purpose |
| --- | --- |
| Inputs and outputs | `I01...` and `Q01...` addresses for physical I/O [Unverified: labels in the tool may differ] |
| Markers | `M` bits for internal logic |
| Function blocks | `T` timers, `C` counters, `A` analog comparators, and others |
| Network inputs and outputs | Data shared with other units over the network |

**Example: Seal-in with timeout (circuit-diagram description)**

```text
Rung 1:  [ I01 start ]-+-[ /I02 stop (NC contact) ]----( Q01 motor )
|
         [ Q01 ]-------+

Rung 2:  [ Q01 ]----[ T01 on-delay, 5 s ]---->( M01 'running confirmed' )
```

The stop pushbutton is wired normally closed, so input `I02` is TRUE when healthy. The logic uses a series contact on the input state itself.

**Output**

| Condition | Result |
| --- | --- |
| `I01` pressed and `I02` healthy | `Q01` turns on and seals in |
| `I02` opens | `Q01` turns off |
| `Q01` on for 5 s | `M01` turns on |

**Key Points**

- A normal stop pushbutton is not a safety function. Emergency stop must use certified safety hardware, such as a safety relay.
- Verify the exact contact and function block symbols against the easySoft editor, because labels and polarity conventions differ between tools.

#### Eaton XC Series

XC controllers run a CODESYS-based runtime. Programming uses **XSoft-CODESYS** (V2) or the CODESYS V3-based **XSoft-CODESYS-3** for newer units. [Unverified: product names and compatibility]

**Hardware**

1. **CPU or controller module** with Ethernet, serial, CANopen, or other interfaces, depending on the model.
2. **XI/OC I/O modules** for discrete, analog, and temperature signals, mounted on the same rail.
3. **Fieldbus options:** CANopen, PROFIBUS DP, PROFINET, Modbus, and EtherNet/IP, depending on model and module. [Unverified]
4. **SmartWire-DT gateway** for connecting contactors, motor starters, and drives with a single cable. [Unverified: availability per model]

**Key Points**

- XC200 and earlier units use CODESYS V2 conventions (single-file project, `VAR_GLOBAL`, PLC configuration). XC300 follows the V3 device-tree model. Do not mix project formats between generations.
- Many Eaton controllers fit inside motor control centers and electrical panels where they share space with Eaton drives and protection devices. [Inference]

---

### Programming Examples (Portable IEC 61131-3 Structured Text)

These examples use standard Structured Text suitable for CODESYS-based controllers (WAGO PFC, Eaton XC) and for PLCnext Engineer. On easyE4, translate the logic to the circuit-diagram view.

#### Example: Motor Control with Feedback Supervision

**Example**

```iecst
FUNCTION_BLOCK FB_MotorControl
VAR_INPUT
    xStart           : BOOL;        // momentary start (NO)
    xStopOK          : BOOL;        // TRUE = stop circuit healthy (NC wiring)
    xOverloadOK      : BOOL;        // TRUE = healthy
    xRunFeedback     : BOOL;        // contactor auxiliary contact
    xReset           : BOOL;
    tFeedbackTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    xContactor       : BOOL;
    xRunning         : BOOL;
    xFault           : BOOL;
END_VAR
VAR
    tonFeedback      : TON;
    rtReset          : R_TRIG;
    xLatch           : BOOL;
END_VAR

// Feedback supervision using the previous-cycle contactor state
tonFeedback(IN := xContactor AND NOT xRunFeedback, PT := tFeedbackTimeout);
IF tonFeedback.Q OR NOT xOverloadOK THEN
    xFault := TRUE;
END_IF

// Reset on rising edge, only when causes are cleared
rtReset(CLK := xReset);
IF rtReset.Q AND xOverloadOK AND xStopOK AND NOT tonFeedback.Q THEN
    xFault := FALSE;
END_IF

// Seal-in
IF NOT xStopOK OR xFault THEN
    xLatch := FALSE;
ELSIF xStart THEN
    xLatch := TRUE;
END_IF

xContactor := xLatch AND NOT xFault;
xRunning   := xContactor AND xRunFeedback;
```

**Output**

| Condition | Result |
| --- | --- |
| Start pressed, no fault | `xContactor` latches TRUE |
| Stop circuit opens | `xContactor` drops to FALSE |
| Feedback missing for more than 2 s | `xFault` TRUE and the contactor drops |
| Overload trips | `xFault` TRUE until the cause clears and a reset edge occurs |

#### Example: Analog Scaling with Clamping

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \times (y_{max} - y_{min})$$

**Example**

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    iRaw    : INT;
    iRawMin : INT;
    iRawMax : INT;
    rEngMin : REAL;
    rEngMax : REAL;
END_VAR
VAR
    rSpan   : REAL;
    rRaw    : REAL;
END_VAR

rSpan := INT_TO_REAL(iRawMax) - INT_TO_REAL(iRawMin);
IF rSpan = 0.0 THEN
    F_Scale := rEngMin;          // avoid division by zero
    RETURN;
END_IF

IF iRaw < iRawMin THEN
    rRaw := INT_TO_REAL(iRawMin);
ELSIF iRaw > iRawMax THEN
    rRaw := INT_TO_REAL(iRawMax);
ELSE
    rRaw := INT_TO_REAL(iRaw);
END_IF

F_Scale := rEngMin + ((rRaw - INT_TO_REAL(iRawMin)) / rSpan) * (rEngMax - rEngMin);
```

**Output**

For a module whose 4–20 mA range maps to raw values 0 to 32767 (a common 15-bit scaling, verify for the module) and a 0 to 10 bar transmitter, a raw value of 8192 gives:

$$y = 0 + \frac{8192}{32767} \times 10 \approx 2.5\ bar$$

[Unverified] Raw ranges, signed or unsigned formats, and live-zero handling differ between modules, and some modules offer built-in scaling or engineering-unit output. Confirm in the module manual, and apply only one scaling stage per signal.

#### Example: Temperature Controller with Hysteresis

**Example**

```iecst
FUNCTION_BLOCK FB_Thermostat
VAR_INPUT
    rTemp       : REAL;      // measured temperature, degrees C
    rSetpoint   : REAL;      // target temperature
    rHysteresis : REAL := 1.0;
    xEnable     : BOOL;
    xSensorOK   : BOOL;
END_VAR
VAR_OUTPUT
    xHeater     : BOOL;
    xFault      : BOOL;
END_VAR

xFault := NOT xSensorOK;

IF NOT xEnable OR xFault THEN
    xHeater := FALSE;
ELSIF rTemp <= (rSetpoint - rHysteresis) THEN
    xHeater := TRUE;
ELSIF rTemp >= (rSetpoint + rHysteresis) THEN
    xHeater := FALSE;
END_IF
```

**Output**

| Condition | Result |
| --- | --- |
| Temperature at or below setpoint minus hysteresis | Heater turns on |
| Temperature at or above setpoint plus hysteresis | Heater turns off |
| Between the two thresholds | Heater keeps its previous state |
| Sensor fault or disabled | Heater off |

#### Example: Modbus TCP Master Polling with Retry

This state machine is independent of vendor library names. Replace the placeholder inputs with the status and control signals of the vendor's Modbus master function block.

**Example**

```iecst
FUNCTION_BLOCK FB_PollSlave
VAR_INPUT
    xEnable     : BOOL;
    xDone       : BOOL;          // from the library block: transaction complete
    xError      : BOOL;          // from the library block: transaction failed
    tTimeout    : TIME := T#2S;
    iMaxRetries : INT  := 3;
END_VAR
VAR_OUTPUT
    xExecute    : BOOL;          // to the library block: start transaction
    xCommFault  : BOOL;
END_VAR
VAR
    iStep       : INT := 0;      // 0 idle, 1 request, 2 wait, 3 retry delay
    iRetries    : INT := 0;
    tonWait     : TON;
    tonRetry    : TON;
END_VAR

tonWait(IN := iStep = 2, PT := tTimeout);
tonRetry(IN := iStep = 3, PT := T#500MS);

CASE iStep OF
    0:
        xExecute := FALSE;
        IF xEnable THEN iStep := 1; END_IF
    1:
        xExecute := TRUE;
        iStep := 2;
    2:
        IF xDone THEN
            xExecute := FALSE; xCommFault := FALSE; iRetries := 0; iStep := 0;
        ELSIF xError OR tonWait.Q THEN
            xExecute := FALSE; iRetries := iRetries + 1;
            IF iRetries >= iMaxRetries THEN
                xCommFault := TRUE; iRetries := 0; iStep := 0;
            ELSE
                iStep := 3;
            END_IF
        END_IF
    3:
        IF tonRetry.Q THEN iStep := 1; END_IF
END_CASE
```

**Output**

- A successful transaction clears the fault and returns to idle.
- An error or timeout triggers up to three retries, with a 500 ms delay between attempts.
- After the retry limit, `xCommFault` is set so that the application can substitute safe values and alert the operator.

[Inference] The execute input of many library blocks is edge-triggered. Confirm whether the target block starts on a rising edge or while the input is held, and adapt the step logic accordingly.

---

### Network and Communication Design

#### Protocol Summary

| Protocol | Typical Use | Notes |
| --- | --- | --- |
| **Modbus TCP** | SCADA, devices, gateways | TCP port 502 |
| **Modbus RTU** | Meters, drives | Serial, master-slave |
| **OPC UA** | IT/OT data exchange | Default TCP port 4840 [Unverified: configurable] |
| **MQTT** | Cloud and IIoT telemetry | Broker-based publish-subscribe, with TLS recommended |
| **PROFINET** | Remote I/O, drives | Real-time Ethernet, device naming and IP assignment through the engineering tool |
| **CANopen** | Machine devices | Master or slave, model-dependent |
| **BACnet / KNX / DALI** | Building automation | Via libraries or dedicated I/O modules |

Modbus function code summary: FC01 (read coils), FC02 (read discrete inputs), FC03 (read holding registers), FC04 (read input registers), FC05/FC06 (write single coil/register), FC15/FC16 (write multiple coils/registers).

#### MQTT Payload Estimate

For a telemetry message of $S$ bytes published every $T_p$ seconds by $N$ devices:

$$B = \frac{8 \times S \times N}{T_p}$$

**Example**

$S = 400$ bytes, $T_p = 5\ s$, $N = 50$ devices:

$$B = \frac{8 \times 400 \times 50}{5} = 32000\ bit/s = 32\ kbit/s$$

[Inference] Protocol headers, TLS, and retransmissions add overhead. Use this figure only for first-order sizing.

#### Modbus Addressing Caution

Modbus documentation often uses one-based register numbering while the wire protocol uses zero-based offsets. Each vendor also maps its own memory to Modbus addresses in different ways. Verify the mapping and offset convention in the controller manual and in the master's configuration before commissioning.

---

### Functional Safety

| Vendor | Safety approach |
| --- | --- |
| **WAGO** | Safety-related I/O modules (such as the 750-667-style safety modules [Unverified]) and safety controllers in the PFC and 750 ecosystem [Unverified: model names and certified configurations] |
| **Phoenix Contact** | PLCnext Control with PROFIsafe or integrated safety on selected controllers such as the RFC 4072S [Unverified], plus PSR safety relays and safety modules |
| **Eaton** | easySafety (small safety relays) and safety modules through the XC series and SmartWire-DT safety options [Unverified] |

**Key Points**

- SIL or PL claims apply to the validated safety function as implemented, not merely to the use of safety hardware.
- Follow the product safety manual and applicable standards (IEC 61508, IEC 62061, ISO 13849). A qualified safety engineer should review the safety concept and acceptance tests.
- Do not implement safety functions in the standard application.

---

### Selection Guide

```mermaid
flowchart TD
    A[Define application] --> B{Main requirement}
    B -- Very small, relay replacement --> C[Eaton easyE4]
    B -- Building or energy automation, spring-clamp I/O --> D[WAGO PFC200 / PFC300 with 750 series I/O]
    B -- Open software, C++ and IEC mix, IT/OT convergence --> E[Phoenix Contact PLCnext Control]
    B -- Eaton drives and switchgear in a panel --> F[Eaton XC series with SmartWire-DT]
    B -- Standard CODESYS ecosystem --> G[WAGO PFC or Eaton XC]
    D --> H[Confirm protocol, I/O, and certification needs against catalog]
    E --> H
    F --> H
    G --> H
    C --> H
```

| Criterion | Questions to Answer |
| --- | --- |
| Software openness | Is C++, containers, or Simulink required, or is standard IEC 61131-3 sufficient? |
| I/O ecosystem | Which I/O families fit the signal mix, and do they offer needed protocol modules? |
| Protocols | Are OPC UA, MQTT, PROFINET, and building-automation protocols required, and are they included or licensed? |
| Performance | Which cycle times and data volumes are needed, and is the runtime deterministic enough? |
| Cybersecurity | Does the platform support secure boot, certificate handling, user roles, and firewall functions? |
| Lifecycle | Is the product active, and is long-term support available? |
| Certifications | Which approvals (UL, ATEX, marine, rail, and others) are required? |

---

### Project Workflow

```mermaid
flowchart TD
    A[Define I/O list and functional specification] --> B[Select controller and I/O family]
    B --> C[Create project and add controller to device tree or plant]
    C --> D[Configure I/O modules in physical order and network interfaces]
    D --> E[Map I/O to symbolic variables]
    E --> F[Configure tasks and libraries]
    F --> G[Program logic: LD / FBD / ST / SFC or C++]
    G --> H[Build and resolve errors]
    H --> I{Hardware available?}
    I -- No --> J[Simulate where supported]
    I -- Yes --> K[Set IP and connect]
    J --> K
    K --> L[Download and create boot application]
    L --> M[Commission: monitor, trace, test fault behavior]
    M --> N[Harden security, back up, and archive project]
```

---

### Diagnostics

| Tool | Platform | Purpose |
| --- | --- | --- |
| **Status LEDs** | All | Power, run/stop, error, bus status, and module diagnostics |
| **Online mode and watch lists** | CODESYS-based (WAGO, XC) | Monitor and write variables, set breakpoints |
| **Trace** | CODESYS-based | Oscilloscope-like capture against task cycles |
| **Task monitor** | CODESYS-based and PLCnext Engineer | Execution time, jitter, and utilization per task |
| **Web-based management** | WAGO, PLCnext | Network, service, log, and system diagnostics |
| **Diagnostic logs** | WAGO, PLCnext | Runtime and system messages |
| **Device and module diagnostics in the tool** | All | Fieldbus and I/O module status |
| **easyE4 display and easySoft online status** | easyE4 | Local diagnostics and monitoring |

**Key Points**

- Forcing outputs on a live machine can be hazardous. Use forcing only under a defined procedure.
- Breakpoints stop task execution and can cause process disturbances or watchdog faults on a running plant. Prefer simulation or a test bench where possible.

---

### Download, Online Change, and Persistence

| Operation | WAGO (CODESYS) | PLCnext Control | Eaton XC / easyE4 |
| --- | --- | --- | --- |
| **Download** | Compile and transfer with the PLC stopped | Transfer project through the engineering tool | XC: CODESYS download. easyE4: program transfer via easySoft or memory card |
| **Online change** | Supported with restrictions | Supported with restrictions [Unverified] | XC: CODESYS online change, easyE4: limited |
| **Boot application** | Persistent copy so the application starts after power-up | Application stored in the controller's persistent storage | Stored in non-volatile memory |
| **Retentive data** | `VAR RETAIN` and `VAR PERSISTENT`, behavior depends on download type | Retain and persistent variable support depends on configuration | Model-dependent |
| **Backup** | Project archive and controller backup through WBM | Project archive and controller backup | easySoft project file and memory card |

Online change behavior may vary by runtime version and the nature of the modification, and some changes reset retentive data. Test on a non-production system before applying changes to production equipment.

---

### Cybersecurity

Guidance for all three vendors follows **IEC 62443** and defense in depth.

- Segment control networks and restrict engineering access with firewalls, VPN, or managed switches.
- Change **default passwords** on web-based management pages, runtimes, and SSH. Remove unused user accounts.
- Disable unused services (web server, FTP, SSH, OPC UA, MQTT, Modbus TCP) and unused Ethernet ports. WAGO PFC controllers with internal switches can pass traffic between ports, so review the topology.
- Use **OPC UA security policies** with certificate-based authentication and encryption, and TLS for MQTT and web access where supported. [Unverified: supported cipher suites and certificate management differ by model and firmware]
- On Linux-based controllers (PFC, PLCnext), treat the platform like a networked computer: apply firmware updates, review the open ports, and limit root access. Containers, where used, need their own update process and resource limits.
- Do not expose Modbus TCP, programming ports, or web management to untrusted networks.
- Control physical access to SD cards, USB ports, and service interfaces.
- Back up the project, controller configuration, and certificates to controlled storage, and record firmware and software versions.

---

### Migration and Interoperability

| Scenario | Notes |
| --- | --- |
| **WAGO-I/O-PRO to e!COCKPIT** | Projects can generally be converted from CODESYS V2 to V3, but libraries, I/O configuration, and visualizations need review |
| **WAGO PFC200 to PFC300** | Verify firmware, library, and feature compatibility. Network and security settings differ [Unverified] |
| **Phoenix Contact ILC (PC Worx) to PLCnext** | Migration involves re-engineering for the new runtime and I/O. Tools and guides exist [Unverified] |
| **Eaton XC200 (V2) to XC300 (V3)** | Re-engineering with project conversion support. Libraries and visualization need review [Unverified] |
| **easyE4 to XC** | Rebuild logic in IEC 61131-3. There is no automatic conversion between the circuit-diagram and IEC languages |
| **Between vendors (CODESYS-based)** | Logic written in standard IEC 61131-3 ports well. Libraries, I/O mapping, and task configuration need adaptation. PLCopen XML exchange is possible but vendor libraries are not carried over [Unverified] |
| **PLCnext C++ code to other platforms** | Standard C++ logic is reusable, but PLCnext APIs and GDS interfaces are specific to the platform |

---

### Best Practices

1. **Standardize naming** for variables, POUs, and I/O with consistent prefixes.
2. **Map physical I/O through a dedicated layer** (a GVL, data list, or structure) so hardware changes affect one place.
3. **Encapsulate equipment logic** in reusable function blocks (motors, valves, PID loops, polling state machines).
4. **Verify physical module order** against the configured order, and use the generated I/O mapping rather than manual offsets.
5. **Budget task time** by measuring worst-case execution and keeping utilization margins. On Linux-based controllers, also account for background services and containers.
6. **Handle faults explicitly**: module errors, communication timeouts, sensor out-of-range, and feedback faults.
7. **Use cyclic tasks with fixed intervals** for control loops, and keep heavy computation out of high-priority tasks.
8. **Define data interfaces** (GDS ports, OPC UA nodes, Modbus maps, MQTT topics) in a maintained document.
9. **Pin and record versions** of firmware, engineering software, libraries, and function extensions, and archive before every change.
10. **Harden the controller before commissioning** by changing default credentials, disabling unused services, and enabling secure protocols.
11. **Keep safety functions on certified safety hardware**, not on standard I/O.
12. **Back up the controller and certificates** and verify that a restore procedure works.

---

### Common Issues and Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Cannot connect to the controller | Wrong IP or subnet, firewall, wrong target selected, service disabled | Verify addressing, check the cable and switch, review the controller access settings |
| Download rejected | Firmware, runtime, and project version mismatch | Align project target version with the device firmware and check the compatibility information |
| I/O module not recognized or wrong data | Configured module order differs from hardware, bus or power fault | Compare the configuration with the physical stack, check the supply modules and LEDs |
| Task overrun or watchdog | Heavy logic, background services, communication load | Analyze with the task monitor, optimize code, and reduce competing load |
| PROFINET device not running | Wrong device name, IP mismatch, cycle time too fast, GSDML version mismatch | Check naming and addressing, review diagnostics, and relax the update time |
| OPC UA client cannot connect | Certificate not trusted, wrong endpoint or security policy, port blocked | Trust the client certificate on the server, verify the endpoint, and check the firewall |
| MQTT data not arriving | Broker address or credentials wrong, TLS certificate problem, topic mismatch | Test with a client tool, review certificates, and confirm topic names |
| Modbus data off by one register | Zero-based versus one-based confusion | Verify the mapping convention in documentation and master settings |
| Retained values lost | Download type reset retain, storage not configured, battery or memory issue | Review retain handling and test the download procedure |
| Controller slower after enabling services | Web visualization, containers, or logging consuming CPU | Disable unused services, apply resource limits, and re-measure task times |
| Wrong analog values | Range mismatch between module configuration, wiring, and scaling, or double scaling | Verify channel configuration, wiring, and where scaling is applied |
| easyE4 program does not run as expected | Wrong contact polarity, misread function block settings, markers reused | Review the circuit diagram in simulation and check device settings |

---

**Conclusion**

WAGO, Phoenix Contact, and Eaton each offer controllers built on open or widely adopted platforms rather than purely proprietary ones. WAGO PFC and Eaton XC controllers share the CODESYS engineering model and benefit from its libraries and portability. Phoenix Contact PLCnext Control adds a Linux-based, multi-language environment with a shared Global Data Space, supporting IEC 61131-3, C++, and model-based code on one controller. Eaton's easyE4 covers the small-control end of the market with a circuit-diagram approach. Reliable use of these platforms depends on matching software, firmware, and hardware versions, structuring logic into reusable blocks, managing I/O mapping and communication interfaces deliberately, handling faults explicitly, hardening the Linux-based and networked controllers, and following current vendor documentation for the specific model and release in use.

**Related Topics**

- e!COCKPIT project structure, libraries, and web visualization
- WAGO 750 series I/O configuration, process image, and building-automation modules
- PLCnext Engineer, Global Data Space design, and ESM task configuration
- PLCnext C++ development with the SDK and mixed-language projects
- Eaton easySoft and easyE4 networking
- Eaton XC series with XSoft-CODESYS and SmartWire-DT
- CODESYS V3 object-oriented programming and library management
- OPC UA server configuration with certificates and security policies
- MQTT and cloud integration from edge-capable controllers
- PROFINET and Modbus TCP configuration across vendors
- IEC 62443 cybersecurity hardening for Linux-based controllers
- Migration between CODESYS V2 and V3 and between vendors
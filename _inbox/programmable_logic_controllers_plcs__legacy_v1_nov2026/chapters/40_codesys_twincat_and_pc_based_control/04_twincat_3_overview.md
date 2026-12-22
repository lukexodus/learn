## TwinCAT 3 Overview


### Definition and Scope

**TwinCAT 3** (The Windows Control and Automation Technology, version 3) is Beckhoff Automation's PC-based control platform. It turns a PC or industrial PC (IPC) into a real-time controller that can run PLC, motion control, CNC, robotics, safety, vision, and measurement workloads on the same hardware. Its main characteristics are:

- Engineering integrated into **Microsoft Visual Studio** (or a stand-alone Visual Studio shell)
- A **real-time kernel** that runs on dedicated CPU cores, separate from the general-purpose operating system
- A modular, object-based runtime built on **TcCOM** modules
- Programming in **IEC 61131-3** languages, **C/C++**, and **MATLAB/Simulink** generated modules
- Native, software-based **EtherCAT master**, plus support for other fieldbuses
- **ADS** (Automation Device Specification) as the common communication layer between tools, runtimes, and external clients

The platform is distributed as a set of installable engineering, runtime, function, and supplement components, most of which are individually licensed.

**Key Points**

- TwinCAT 3 is a soft PLC platform: control logic runs as software on a PC, with determinism provided by the TwinCAT real-time kernel rather than by dedicated controller firmware.
- Engineering (XAE) and runtime (XAR) are separate products and can be installed on the same PC or on different PCs.
- Feature availability, supported operating systems, and licensing terms depend on the TwinCAT build and hardware platform. Verify against current Beckhoff documentation.

### Platform Architecture

(svg_diagram) The diagram below shows the major building blocks of a TwinCAT 3 system.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 560" width="800" height="560" role="img" font-family="Arial, Helvetica, sans-serif">
<title>TwinCAT 3 Platform Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="560" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">TwinCAT 3 Platform Architecture (svg_diagram)</text>
<rect x="30" y="48" width="740" height="96" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="400" y="72" text-anchor="middle" font-size="14" font-weight="bold" fill="#1e3a8a">Engineering: TwinCAT XAE</text>
<text x="400" y="94" text-anchor="middle" font-size="12" fill="#1e3a8a">Visual Studio / TwinCAT Shell | PLC Editors | C++ Project | Scope View | Library Manager</text>
<text x="400" y="114" text-anchor="middle" font-size="12" fill="#1e3a8a">I/O Configuration | NC/CNC Configuration | Simulink Module Generator</text>
<rect x="30" y="156" width="740" height="52" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="400" y="178" text-anchor="middle" font-size="14" font-weight="bold" fill="#713f12">ADS Router and AMS Network (AMS NetID routing)</text>
<text x="400" y="197" text-anchor="middle" font-size="12" fill="#713f12">TCP port 48898 between nodes | local routing inside a node</text>
<rect x="30" y="220" width="740" height="170" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="400" y="242" text-anchor="middle" font-size="14" font-weight="bold" fill="#14532d">Runtime: TwinCAT XAR (Real-Time Kernel on Isolated Cores)</text>
<rect x="50" y="256" width="160" height="56" rx="4" fill="#ffffff" stroke="#15803d" />
<text x="130" y="280" text-anchor="middle" font-size="12" fill="#14532d">PLC Runtime</text>
<text x="130" y="298" text-anchor="middle" font-size="11" fill="#14532d">(ADS port 851+)</text>
<rect x="226" y="256" width="160" height="56" rx="4" fill="#ffffff" stroke="#15803d" />
<text x="306" y="280" text-anchor="middle" font-size="12" fill="#14532d">NC / CNC / Robotics</text>
<text x="306" y="298" text-anchor="middle" font-size="11" fill="#14532d">Motion Runtime</text>
<rect x="402" y="256" width="160" height="56" rx="4" fill="#ffffff" stroke="#15803d" />
<text x="482" y="280" text-anchor="middle" font-size="12" fill="#14532d">C++ / Simulink</text>
<text x="482" y="298" text-anchor="middle" font-size="11" fill="#14532d">TcCOM Modules</text>
<rect x="578" y="256" width="172" height="56" rx="4" fill="#ffffff" stroke="#15803d" />
<text x="664" y="280" text-anchor="middle" font-size="12" fill="#14532d">EtherCAT Master</text>
<text x="664" y="298" text-anchor="middle" font-size="11" fill="#14532d">and Other Fieldbus Drivers</text>
<rect x="50" y="324" width="700" height="52" rx="4" fill="#f0fdf4" stroke="#15803d" />
<text x="400" y="346" text-anchor="middle" font-size="12" fill="#14532d">Real-Time Tasks | Cycle Ticks | Base Time | Data Areas (Process Image) | Router Memory</text>
<text x="400" y="364" text-anchor="middle" font-size="11" fill="#14532d">Cores assigned to TwinCAT real-time are removed from the general OS scheduler</text>
<rect x="30" y="402" width="740" height="56" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="1.5" />
<text x="400" y="426" text-anchor="middle" font-size="14" font-weight="bold" fill="#831843">Host Operating System</text>
<text x="400" y="446" text-anchor="middle" font-size="12" fill="#831843">Windows (general-purpose cores) or TwinCAT/BSD (FreeBSD-based, headless)</text>
<rect x="30" y="470" width="740" height="62" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="400" y="494" text-anchor="middle" font-size="14" font-weight="bold" fill="#111827">Hardware</text>
<text x="400" y="514" text-anchor="middle" font-size="12" fill="#111827">Industrial PC / Embedded PC | Multi-core CPU | Intel or Compatible Ethernet NICs | EtherCAT I/O Terminals</text>
</svg>

### Engineering and Runtime Separation

| Component | Full Name | Role |
| --- | --- | --- |
| **XAE** | eXtended Automation Engineering | Development environment. Runs in Visual Studio or the TwinCAT Shell. Used to configure, program, build, download, and debug. |
| **XAR** | eXtended Automation Runtime | Runtime on the target. Hosts the real-time kernel and loads TcCOM modules, the PLC runtime, and drivers. |
| **XAC** | eXtended Automation Core (concept) | Collective term for the runtime core elements. Terminology varies across documentation. |

**Typical deployments**

- **Single PC:** XAE and XAR are installed together. Useful for development, simulation, and small systems.
- **Remote target:** XAE on a laptop connects through an ADS route to an IPC that runs only XAR. This is the typical production arrangement.
- **Headless target:** XAR on TwinCAT/BSD, configured through a web interface or remote engineering connection.

### Real-Time Kernel and Core Isolation

TwinCAT achieves determinism by running its own scheduler on selected CPU cores, outside the control of the Windows scheduler.

- **Real-time cores:** CPU cores assigned to TwinCAT in the system's real-time settings. They execute TwinCAT tasks only.
- **Shared cores:** Cores that remain available to Windows and non-real-time applications.
- **Base time:** The tick of the real-time scheduler. Default is commonly 1 ms and can be reduced (for example to 50 µs or 100 µs) on suitable hardware.
- **Core limit:** Cores assigned to real-time have a configurable maximum load limit (for example 80%) to prevent the real-time load from starving the rest of the system.

Task activation is based on a multiple of the base time:

$$T_{task} = N_{ticks} \times T_{base}$$

where $N_{ticks}$ is the task's cycle ticks setting and $T_{base}$ is the base time of the core's real-time scheduler.

**Example**

A task with cycle ticks $N_{ticks} = 10$ on a core with $T_{base} = 100\ \mu s$ runs every:

$$T_{task} = 10 \times 100\ \mu s = 1\ ms$$

**Key Points**

- Latency and jitter depend on CPU model, chipset, BIOS or UEFI settings, drivers, and load. Test under representative load.
- Power-saving states, SMT/Hyper-Threading, and System Management Interrupts can increase jitter on some hardware. Hardware selection and firmware configuration matter.
- Real-time behavior is only valid on the target runtime, not when running in a stand-alone simulation without real-time scheduling.

### TcCOM Object Model

TcCOM (TwinCAT Component Object Model) is the module concept that underlies all TwinCAT 3 runtime functionality.

A **TcCOM module** is a software component with:

- **Interfaces:** Functions and services exposed to other modules or the system.
- **Parameters:** Configurable settings, stored in the project.
- **Data areas:** Input and output memory regions, exposed as process data.
- **Data pointers:** Links to other modules' data.
- **Context:** The task (and thereby cycle time, priority, and core) the module runs in.

Module types include:

| Module Type | Examples |
| --- | --- |
| PLC runtime module | Compiled IEC 61131-3 project |
| C++ module | Hand-written real-time C++ driver or algorithm |
| Simulink module | Generated from a MATLAB/Simulink model |
| I/O device module | EtherCAT master, other bus drivers |
| NC/Motion module | Axis interpolation, PTP, CNC |
| Standard modules | Scope server, EtherCAT helpers, system services |

Modules exchange data by **mapping** outputs of one module to inputs of another, within the same or different tasks.

```mermaid
flowchart LR
    TASK[Real-Time Task: 1 ms, Core 1] --> PLC[PLC Module]
    TASK --> CPP[C++ Module]
    TASK --> SIM[Simulink Module]
    PLC -->|Output Mapping| CPP
    CPP -->|Output Mapping| SIM
    PLC --> IO[EtherCAT Master Module]
    IO --> TERM[EtherCAT Terminals / Drives]
```

### Project Structure in XAE

A TwinCAT 3 solution inside Visual Studio is organized as a tree:

| Node | Purpose |
| --- | --- |
| **SYSTEM** | Real-time settings, task definitions, routes, licenses, type system |
| **MOTION** | NC PTP, NC I, CNC, and robotics configuration |
| **PLC** | One or more PLC projects (each a separate runtime instance) |
| **SAFETY** | TwinSAFE configuration (for Beckhoff safety logic hardware) |
| **C++** | C++ module projects |
| **VISION** | Machine vision configuration |
| **ANALYTICS** | Data logging and analysis configuration |
| **I/O** | Devices (EtherCAT master, other fieldbus), boxes, terminals, and variable linking |

A single solution can contain multiple PLC projects, which can run on different cores and in different tasks.

### Programming Environment

#### IEC 61131-3 Languages

The PLC project supports Ladder Diagram (LD), Function Block Diagram (FBD), Sequential Function Chart (SFC), Structured Text (ST), Instruction List (IL), and Continuous Function Chart (CFC). It also supports object-oriented extensions of IEC 61131-3 Edition 3:

- Function blocks with **methods**, **properties**, and **actions**
- **Interfaces** and **inheritance** (`EXTENDS`, `IMPLEMENTS`)
- **Pointers**, **references**, and **dynamic memory** via function blocks (version dependent)
- **Namespaces** and **generics through templates** (limited; behavior depends on version)

#### Libraries

Libraries are managed in the **Library Manager** with versioning. Common library families include:

- `Tc2_Standard`, `Tc2_System`, `Tc2_Utilities`
- `Tc2_MC2` for PLCopen motion control
- `Tc2_EtherCAT` for EtherCAT diagnostics and CoE access
- `Tc3_Module` for TcCOM interaction from PLC code
- `Tc2_TcpIp`, `Tc3_JsonXml`, `Tc3_Database*` for communication and data

Library names and contents change between versions. Check the Library Manager for what is installed.

#### Example: Structured Text Function Block

**Example**

The following function block implements a simple object-oriented counter with a method and a property.

```iecst
FUNCTION_BLOCK FB_PartCounter
VAR_INPUT
    bSensor    : BOOL;      // Part detection sensor
    bReset     : BOOL;      // Reset command
END_VAR
VAR_OUTPUT
    bBatchDone : BOOL;      // TRUE when target count reached
END_VAR
VAR
    rtSensor   : R_TRIG;    // Rising-edge detector
    nCount     : UDINT;
    nTarget    : UDINT := 10;
END_VAR
```

Body (implementation section):

```iecst
rtSensor(CLK := bSensor);

IF bReset THEN
    nCount := 0;
    bBatchDone := FALSE;
ELSIF rtSensor.Q THEN
    nCount := nCount + 1;
    IF nCount >= nTarget THEN
        bBatchDone := TRUE;
    END_IF
END_IF
```

Property `Target` (setter):

```iecst
nTarget := Target;
```

Property `Count` (getter):

```iecst
Count := nCount;
```

Calling program:

```iecst
PROGRAM MAIN
VAR
    fbCounter  : FB_PartCounter;
    bPartSensor AT %I* : BOOL;
    bResetBtn   AT %I* : BOOL;
    bBatchFull  AT %Q* : BOOL;
END_VAR

fbCounter(bSensor := bPartSensor, bReset := bResetBtn);
fbCounter.Target := 25;
bBatchFull := fbCounter.bBatchDone;
```

**Output**

After 25 rising edges on `bPartSensor`, `bBatchFull` becomes `TRUE` on the next PLC cycle. Pressing `bResetBtn` clears the counter and the output. Variables declared with `AT %I*` or `AT %Q*` are linked to physical I/O in the I/O configuration after the project is built.

### Task Configuration and Process Image

A **real-time task** is defined in the SYSTEM node. Its main properties:

| Property | Meaning |
| --- | --- |
| **Cycle Ticks** | Activation period as a multiple of the base time |
| **Priority** | Execution priority among tasks (lower number means higher priority in TwinCAT) |
| **Core assignment** | The real-time core the task runs on |
| **Auto Start** | Whether the task starts when the system enters Run mode |
| **Message / watchdog options** | Cycle exceed detection and reporting |

Each task has its own **process image** for linked modules:

1. At task start, input data from I/O devices is copied into the task's input image.
2. Modules (PLC, C++, Simulink, and others) execute in the task's configured order.
3. Output data is copied from the task's output image to the I/O devices.

The task order in a cycle is configurable through **order numbers**. Data written by an earlier module in the same cycle is available to later modules in that cycle.

**Key Points**

- The **EtherCAT master** typically has its own SyncTask or is bound to a task that determines when process data is exchanged. The PLC task is commonly linked to it, so the PLC reads fresh inputs and writes outputs for the next bus cycle.
- Choose PLC task and EtherCAT cycle times as integer multiples of one another to reduce data age and jitter.
- The system can show a **Real-Time Usage** and **Task Statistics** view for monitoring actual execution times.

### System Modes and State Machine

TwinCAT has system states that govern runtime behavior.

| State | Description |
| --- | --- |
| **Config mode** | Real-time kernel stopped. Used to edit and activate configurations, scan I/O. |
| **Run mode** | Real-time tasks execute, I/O is exchanged, and PLC programs run. |
| **Stop** | Transitional state. |
| **Error / Restart** | Entered on severe faults. |

```mermaid
stateDiagram-v2
    [*] --> Config
    Config --> Run: Activate Configuration / Restart TwinCAT
    Run --> Config: Restart in Config Mode
    Run --> Run: Online Change of PLC Project
    Config --> Config: Edit and Scan I/O
    Run --> Error: Severe Runtime Fault
    Error --> Config: Reset / Restart
```

The PLC itself has run states within Run mode: `Run`, `Stop`, and `Reset`, and supports **Login**, **Online Change**, **Breakpoints**, and **Force** while connected to a target.

### Communication: ADS and AMS

**ADS** (Automation Device Specification) is the message-based protocol used to exchange data between TwinCAT components and with external software. It rides on **AMS** (Automation Message Specification) routing.

#### Addressing

- **AMS NetID:** A six-number address identifying a node (for example `192.168.1.10.1.1`). It is often derived from the IP address but is a distinct identifier.
- **ADS port:** Identifies a service within the node. Common values include `851` for the first TwinCAT 3 PLC runtime, `500` for the I/O/EtherCAT system service (version dependent), and `10000` for the system service.
- **Route:** An entry in the ADS router that maps a remote AMS NetID to an IP address, enabling communication across the network.

The ADS router communicates between nodes over TCP, with port `48898` commonly used. Local communication within a node uses shared memory or local router mechanisms.

#### Access Patterns

| Pattern | Description |
| --- | --- |
| Read / Write | One-off access to symbols or index groups and offsets |
| Read Write | Combined operation, used for symbol handle resolution |
| Notification | Cyclic or on-change subscription. The runtime pushes updates to the client. |
| Device Notification | Event reporting from system services |

ADS client libraries exist for .NET (`TwinCAT.Ads`), C/C++, Python (community libraries such as `pyads`), LabVIEW, and others. [Unverified] Specific library names and versions vary and should be checked against current documentation.

#### Example: .NET ADS Client

**Example**

The following C# snippet reads a PLC variable using the .NET ADS client library.

```csharp
using System;
using TwinCAT.Ads;

class Program
{
    static void Main()
    {
        using (var client = new AdsClient())
        {
            // Local PLC runtime is typically on port 851
            client.Connect(new AmsAddress("127.0.0.1.1.1", 851));

            // Resolve a symbol handle and read the value
            uint handle = client.CreateVariableHandle("MAIN.nCounter");
            var value = (ushort)client.ReadAny(handle, typeof(ushort));

            Console.WriteLine($"MAIN.nCounter = {value}");

            client.DeleteVariableHandle(handle);
        }
    }
}
```

**Output**



```
MAIN.nCounter = 42
```

The printed value depends on the live PLC state. API signatures can differ between library versions.

### I/O and EtherCAT

TwinCAT 3 includes a software EtherCAT master that runs in the real-time kernel using a standard Ethernet port with a supported driver.

#### Workflow for Adding I/O

1. Set the target system and switch to Config mode.
2. In the I/O node, **Scan** for devices to detect the EtherCAT master and slaves.
3. Review the detected terminals, boxes, and drives. ESI (EtherCAT Slave Information) XML files describe devices that are not already known.
4. **Link** PLC variables (declared with `AT %I*` or `AT %Q*`) to process data channels.
5. **Activate Configuration** and restart in Run mode.

#### EtherCAT Features

- **Distributed Clocks (DC):** Synchronize slave clocks to a reference clock, enabling microsecond-level synchronization of outputs and input sampling.
- **CoE (CANopen over EtherCAT):** Parameter access to slaves using SDO.
- **FoE and EoE:** File transfer and Ethernet tunneling over EtherCAT.
- **Redundancy:** Cable redundancy using a second port on the master, in a ring topology.
- **Diagnostics:** Working counter, slave state (INIT, PREOP, SAFEOP, OP), and error counters.

The EtherCAT slave state machine progression is:

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> PREOP: Mailbox configured
    PREOP --> SAFEOP: Process data mapping, DC setup
    SAFEOP --> OP: Outputs enabled
    OP --> SAFEOP: Fault or master request
    SAFEOP --> PREOP
    PREOP --> INIT
```

Other fieldbus options (PROFINET, EtherNet/IP, CANopen, Modbus, and others) are provided as additional supplements, each with its own licensing and hardware requirements.

### Motion Control and CNC

TwinCAT includes several motion layers:

| Layer | Description |
| --- | --- |
| **NC PTP** | Point-to-point axis control, based on a numeric configuration with axes, encoders, drives, and controllers |
| **NC I** | Interpolating motion for multi-axis path control |
| **CNC** | G-code based machine tool control (separate product line) |
| **Robotics** | Kinematic transformation for robot arms and delta mechanisms |
| **PLCopen MC function blocks** | `MC_Power`, `MC_MoveAbsolute`, `MC_MoveVelocity`, `MC_Home`, and others, used from PLC code |

The NC axis is linked to PLC through an `AXIS_REF` structure.

**Example**

```iecst
PROGRAM MAIN
VAR
    Axis1       : AXIS_REF;
    fbPower     : MC_Power;
    fbMoveAbs   : MC_MoveAbsolute;
    bEnable     : BOOL;
    bStart      : BOOL;
END_VAR

fbPower(
    Axis      := Axis1,
    Enable    := bEnable,
    Enable_Positive := bEnable,
    Enable_Negative := bEnable,
    Override  := 100.0
);

fbMoveAbs(
    Axis      := Axis1,
    Execute   := bStart AND fbPower.Status,
    Position  := 500.0,
    Velocity  := 200.0
);
```

**Output**

When `bEnable` is set, the axis is powered. When `bStart` becomes `TRUE` while powered, the axis moves to position 500.0 at a velocity of 200.0 (in the units configured for the axis). `fbMoveAbs.Done` becomes `TRUE` when the target is reached. Parameter names and the exact input list of motion function blocks depend on the library version.

### Additional Functional Areas

| Function | Description |
| --- | --- |
| **TwinSAFE** | Safety logic executed on dedicated Beckhoff safety hardware (for example safety I/O terminals), communicating via Safety over EtherCAT (FSoE). The standard PLC runtime is not a safety controller. |
| **TC3 Scope** | Oscilloscope-like tool for recording and visualizing variables from running systems, including high-resolution time-based data. |
| **TC3 Analytics** | Data logging, cloud and on-premise analysis, and monitoring. |
| **TC3 Vision** | Machine vision integrated into the real-time environment. |
| **TC3 Database Server** | Connection of the PLC to SQL and NoSQL databases. |
| **TC3 OPC UA** | OPC UA server and client functions. |
| **TC3 IoT** | MQTT, AMQP, and cloud connectivity function blocks. |
| **TC3 HMI / HMI Server** | Web-based HMI using HTML5, served from the target. |
| **TC3 Interface for MATLAB/Simulink** | Generates TcCOM modules from Simulink models for execution in the real-time kernel. |
| **TC3 Condition Monitoring / Machine Learning** | Add-on libraries for monitoring and inference in real-time. [Unverified] Packaging and naming of these products may change between releases. |

### Operating System Platforms

| Platform | Notes |
| --- | --- |
| **Windows** (Windows 10 / 11 and Windows Embedded variants) | TwinCAT runtime runs beside Windows. Engineering and HMI can run on the same PC. Supported Windows versions depend on the TwinCAT build. |
| **TwinCAT/BSD** | A FreeBSD-based operating system provided by Beckhoff for headless controllers. Reduced attack surface and a smaller footprint. Managed through a command line and a web interface. Uses packages for add-on runtime functions. |
| **TwinCAT Linux (via Beckhoff Linux options)** | [Unverified] Availability and scope depend on current Beckhoff offerings and hardware. Verify in current documentation before planning. |

### Licensing

TwinCAT 3 uses a license model with these properties:

- **Engineering and runtime licenses** are separate. Engineering tools (XAE) are generally available without a runtime license for development.
- **Runtime licenses** are enabled by function (for example PLC runtime, NC PTP, EtherCAT supplements, Scope server).
- **Performance classes** (for example Performance, Mid Performance, High Performance) and **core count** options determine how many cores and how much compute a license covers.
- **7-day trial licenses** can be generated for testing. They expire and must be renewed, after which the runtime stops.
- Licenses are bound to a **hardware ID** or an **EtherCAT-based license dongle (EL6070 license key terminal)** for portability.

**Key Points**

- A system without a valid license may start, but licensed functions stop after the trial period or on license timeout. Verify license status before commissioning.
- License structure, naming, and pricing change over time. Consult current Beckhoff licensing documentation.

### Deployment Workflow

```mermaid
flowchart TD
    A[Create Solution in XAE] --> B[Add PLC / C++ / Motion Projects]
    B --> C[Set Target System via Route]
    C --> D[Scan I/O in Config Mode]
    D --> E[Link Variables to Process Data]
    E --> F[Configure Tasks, Cores, and Cycle Ticks]
    F --> G[Build Solution]
    G --> H[Activate Configuration]
    H --> I[Restart TwinCAT in Run Mode]
    I --> J[Login to PLC and Verify]
    J --> K[Save Boot Project / Autostart]
```

**Step details**

1. **Create the solution:** Use the TwinCAT XAE Project template.
2. **Establish the route:** Add the target in **SYSTEM > Routes** (or the Choose Target System dialog) using the IP address and credentials, then select it as the target.
3. **Switch to Config mode** to allow I/O scanning and configuration changes.
4. **Scan devices:** Detect EtherCAT hardware or add devices manually.
5. **Create variable links:** Map PLC variables to I/O channels.
6. **Configure tasks:** Set cycle ticks, priority, and core assignment.
7. **Build:** Compile the PLC and other modules.
8. **Activate configuration:** Download the configuration to the target.
9. **Restart in Run mode:** Starts real-time tasks and loads the PLC.
10. **Login and start the PLC:** Download the PLC code, then start it.
11. **Create a boot project:** Persist the PLC application so it starts automatically after a reboot.

### Online Change, Debugging, and Diagnostics

- **Online Change:** Modify PLC code while the runtime is running. Changes to the data layout (for example adding variables to a structure) can require a full download instead of an online change.
- **Breakpoints:** Halting at a breakpoint stops the PLC task. Use with care on running machinery, since outputs hold the last state unless handled.
- **Force and Write values:** Manually override variable values during commissioning.
- **Trace and Scope:** Record signals at task cycle resolution for analysis.
- **Task Time Monitoring:** The Real-Time view shows the current, minimum, and maximum cycle times, plus exceed counters.
- **Event Logger:** Records system, runtime, and application messages.
- **Cycle exceed handling:** When a task exceeds its cycle time, a counter increments and a message can be raised. Repeated exceeds indicate overload or jitter problems.

### Performance Considerations

#### Cycle Budget

For each task, the following inequality should hold with margin:

$$C_{max} + I_{io} \le T_{task}$$

where $C_{max}$ is the worst-case execution time of all modules in the task and $I_{io}$ is the I/O update time.

Total utilization of a core is:

$$U_{core} = \sum_{i} \frac{C_i}{T_i}$$

**Example**

| Task | Period $T_i$ | Measured $C_{max}$ | Utilization |
| --- | --- | --- | --- |
| Fast motion task | 1 ms | 0.25 ms | 0.25 |
| PLC task | 5 ms | 1.0 ms | 0.20 |
| Slow task | 20 ms | 3.0 ms | 0.15 |

$$U_{core} = 0.25 + 0.20 + 0.15 = 0.60$$

A utilization of 0.60 is below a typical configured core load limit (for example 80%), leaving headroom for interrupts and I/O handling.

#### Tuning Recommendations

- Choose hardware with a documented low-latency real-time profile (Beckhoff IPCs are designed for this, but third-party PCs can also be used if validated).
- Disable unneeded BIOS features such as deep C-states and unneeded power management.
- Dedicate cores to real-time and keep HMI, databases, and virus scanners on non-real-time cores.
- Use the **TwinCAT Real-Time Latency tool** (a diagnostic utility included in the TwinCAT installation) to evaluate platform suitability. [Unverified] The exact tool name and location can vary by version.
- Avoid non-deterministic operations (dynamic memory, file I/O, string-heavy operations) in fast tasks.

### Security and Hardening

- **ADS routes:** Restrict which nodes can create routes. Use authenticated route creation and remove unused routes.
- **Secure ADS:** TwinCAT supports encrypted, certificate-based ADS communication (TLS) in newer versions. [Unverified] Availability depends on the TwinCAT version and component.
- **OPC UA:** Enable encryption and user authentication, and use trusted certificate stores.
- **Windows hardening:** Apply a patch policy compatible with the real-time system, disable unneeded services, and use firewall rules for ADS and OPC UA ports.
- **TwinCAT/BSD:** Smaller attack surface by design, with packages installed only as needed.
- **PLC and project protection:** Use PLC password protection and encrypted boot projects where available.
- **Network separation:** Keep the EtherCAT network on a dedicated NIC and separate it from the office network.
- **Backup and recovery:** Keep archives of the solution, the boot project, and the license files.

### Common Pitfalls

- **Running in Config mode:** The PLC does not execute. Always confirm the Run mode indicator in the system tray or status bar.
- **Missing variable links:** After modifying PLC variables, re-link and re-activate the configuration. Unlinked `AT %I*` and `AT %Q*` variables read as zero or do nothing.
- **Cycle exceed on slow hardware:** Large PLC projects or heavy C++ modules can overrun cycles. Check task statistics.
- **License expiry:** Trial licenses stop the runtime when they expire. Check the license state before deployment.
- **Mixing time bases:** A PLC task that is not an integer multiple of the EtherCAT cycle increases data age and jitter.
- **Breakpoints in production:** A breakpoint halts execution and can leave outputs in an unsafe state.
- **Wrong target selected:** Always verify the active target in the toolbar before downloading.
- **Unplanned OS updates:** Updates can change drivers or timing. Apply them in a controlled maintenance window and re-test latency.

### TwinCAT 3 vs TwinCAT 2

| Aspect | TwinCAT 2 | TwinCAT 3 |
| --- | --- | --- |
| IDE | Separate PLC Control and System Manager | Integrated into Visual Studio |
| Languages | IEC 61131-3 (Edition 2 style) | IEC 61131-3 with OOP, plus C/C++ and Simulink |
| Multi-core | Limited | Native multi-core with task-to-core assignment |
| Module model | Monolithic | TcCOM modular architecture |
| 64-bit | Limited | Supported |
| Version control | Awkward (binary projects) | Better source-control friendliness (XML-based files) |
| Status | Legacy, maintenance | Current platform |

### Conclusion

TwinCAT 3 is a PC-based control platform that combines a real-time kernel, a modular TcCOM runtime, an integrated Visual Studio engineering environment, and a software EtherCAT master. It lets control, motion, safety interfaces, vision, analytics, and IoT functions run on the same hardware with deterministic task scheduling on dedicated cores. Success with the platform depends on understanding the engineering and runtime split, correct task and core configuration, careful I/O linking, validated real-time performance on the chosen hardware, and attention to licensing and security. Behavior and features vary between TwinCAT builds, so confirm details against the documentation for the specific version in use.

### Related Topics

**Related Topics**

- TwinCAT 3 real-time configuration and latency validation
- TcCOM module development in C++
- Simulink integration and generated modules
- EtherCAT master configuration, distributed clocks, and diagnostics
- ADS routing, symbol access, and client programming
- PLCopen motion control and NC PTP axis commissioning
- TwinSAFE and Safety over EtherCAT integration
- TwinCAT/BSD administration and hardening
- TwinCAT licensing and deployment management
- TC3 Scope, Analytics, and condition monitoring
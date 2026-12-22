## CODESYS Development System and Runtime


### Overview

**CODESYS** is a hardware-independent software platform for programming and running industrial controllers according to the **IEC 61131-3** standard. It has two halves:

- **CODESYS Development System** (also called the programming system or IDE) is the PC application used to write, compile, configure, download, debug, and commission control applications. The current generation is **CODESYS V3.5**, released through numbered service packs (SP).
- **CODESYS Runtime System** (the "CODESYS Control" family) is the firmware or software component that executes the compiled application on a target device. Targets include industrial PCs, embedded Linux boards, and dedicated PLC hardware from many manufacturers.

CODESYS is developed by the CODESYS Group. Device manufacturers integrate the runtime into their hardware and ship **device description files** so the development system can configure those devices. The result is one engineering tool and one programming model across many vendors' controllers.

**Key Points**

- The development system and the runtime are separate products that communicate over a network, serial, or USB link through a **gateway** and a **communication protocol**.
- The application is compiled by the development system. For supported processor families the compiler produces **native machine code** for the target, not an interpreted bytecode. [Inference: for some targets, code generation details depend on the target plug-in and compiler version.]
- The development system is distributed free of charge. Runtime licensing is handled per device, and the details depend on the device vendor and runtime variant.
- Terminology refresher: an **IEC 61131-3 POU** (Program Organization Unit) is a program, function block, or function. A **task** is the scheduling container that calls programs at defined intervals or on events.

### Ecosystem Components

| Component | Purpose |
| --- | --- |
| **CODESYS Development System** | IDE for editing, compiling, online debugging, visualization design, and device configuration. |
| **CODESYS Installer** | Manages installation and updates of the development system versions and add-ons. |
| **Package Manager** | Installs, updates, and removes packages (device descriptions, libraries, runtime plug-ins, add-ons) inside the IDE. |
| **CODESYS Store** | Online marketplace for add-ons, libraries, and runtime licenses. |
| **Device Repository** | Local database of installed device description files (XML-based) and libraries for the IDE. |
| **Library Repository** | Local store of installed IEC libraries, versioned and selectable per project. |
| **CODESYS Gateway** | Background service on the PC that routes communication between the IDE and one or more target devices. |
| **CODESYS Control (runtime)** | Execution environment on the target device. |
| **CODESYS Runtime Toolkit** | Porting kit for manufacturers who build their own CODESYS-compatible controllers. |
| **Add-ons and extensions** | SoftMotion, Safety, Visualization targets, OPC UA, Automation Server, and others. [Inference: the exact product catalog changes over time.] |

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" role="img" aria-labelledby="cd1">
<title id="cd1">CODESYS Development System and Runtime Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="470" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CODESYS Development System and Runtime Architecture (svg_diagram)</text>
<rect x="20" y="50" width="330" height="330" rx="10" fill="#eef4fb" stroke="#1f4e8c" stroke-width="2" />
<text x="185" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Engineering PC</text>
<rect x="40" y="90" width="290" height="46" rx="6" fill="#ffffff" stroke="#1f4e8c" stroke-width="1.5" />
<text x="185" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Editors: ST / LD / FBD / SFC / CFC</text>
<rect x="40" y="146" width="290" height="46" rx="6" fill="#ffffff" stroke="#1f4e8c" stroke-width="1.5" />
<text x="185" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Compiler and Library Manager</text>
<rect x="40" y="202" width="290" height="46" rx="6" fill="#ffffff" stroke="#1f4e8c" stroke-width="1.5" />
<text x="185" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device Tree and Device Repository</text>
<rect x="40" y="258" width="290" height="46" rx="6" fill="#ffffff" stroke="#1f4e8c" stroke-width="1.5" />
<text x="185" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Online Services: Login, Download, Debug, Trace</text>
<rect x="40" y="314" width="290" height="50" rx="6" fill="#fff4dc" stroke="#9a6a00" stroke-width="1.5" />
<text x="185" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CODESYS Gateway (routing service)</text>
<rect x="470" y="50" width="330" height="330" rx="10" fill="#e9f6ec" stroke="#1e7a3c" stroke-width="2" />
<text x="635" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Target Device (CODESYS Control runtime)</text>
<rect x="490" y="90" width="290" height="46" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="635" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Runtime kernel and Component Manager</text>
<rect x="490" y="146" width="290" height="46" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="635" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Scheduler and Tasks (priority based)</text>
<rect x="490" y="202" width="290" height="46" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="635" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IEC Application (native code) and Memory</text>
<rect x="490" y="258" width="290" height="46" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="635" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/O Drivers, Fieldbus Masters and Slaves</text>
<rect x="490" y="314" width="290" height="50" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="635" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OPC UA, Web Server, Visualization, Logging</text>
<line x1="350" y1="339" x2="468" y2="339" stroke="#333333" stroke-width="2" />
<polygon points="468,339 458,334 458,344" fill="#333333" />
<polygon points="350,339 360,334 360,344" fill="#333333" />
<text x="409" y="329" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TCP/IP, serial, USB</text>
<rect x="470" y="410" width="330" height="40" rx="8" fill="#fdecea" stroke="#a12622" stroke-width="2" />
<text x="635" y="435" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Field devices: drives, remote I/O, sensors</text>
<line x1="635" y1="380" x2="635" y2="408" stroke="#333333" stroke-width="2" />
<polygon points="635,408 630,398 640,398" fill="#333333" />
<text x="185" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Project: devices, POUs, tasks, libraries, visualizations</text>
</svg>

### IEC 61131-3 Programming Support

CODESYS supports the IEC 61131-3 languages inside one project, and they can be mixed freely across POUs.

| Language | Abbreviation | Notes |
| --- | --- | --- |
| Structured Text | ST | Pascal-like textual language, the most common choice for complex logic and object-oriented code. |
| Ladder Diagram | LD | Relay-style graphical language. |
| Function Block Diagram | FBD | Graphical data-flow language. |
| Sequential Function Chart | SFC | Step and transition language for sequences. |
| Continuous Function Chart | CFC | CODESYS graphical editor with free placement and explicit execution order. It is an extension, not part of the original standard. |
| Instruction List | IL | Assembly-like language. It is deprecated in the third edition of the standard, but remains available in CODESYS. [Inference: support level may vary by version.] |

#### Object-Oriented Extensions

CODESYS adds object-oriented features to function blocks, following the third edition of the standard:

- **Methods and properties** on function blocks.
- **Interfaces** (`INTERFACE`) that define method contracts.
- **Inheritance** with `EXTENDS`, and interface implementation with `IMPLEMENTS`.
- **Access modifiers** such as `PUBLIC`, `PRIVATE`, `PROTECTED`, and `INTERNAL`.
- **Pointers, references, and dynamic memory** through specific library functions (use with care on deterministic targets).
- **Namespaces** provided by libraries, referenced as `LibraryName.Element`.

**Example: Interface and Function Block with Methods (Structured Text)**

```text
INTERFACE I_Actuator
    METHOD Enable : BOOL
    END_METHOD
    METHOD Disable : BOOL
    END_METHOD
    PROPERTY IsActive : BOOL
    END_PROPERTY
END_INTERFACE
```

```text
FUNCTION_BLOCK FB_Valve IMPLEMENTS I_Actuator
VAR_INPUT
    bFeedbackOpen : BOOL;
END_VAR
VAR_OUTPUT
    bOutOpen : BOOL;
END_VAR
VAR
    bActive : BOOL;
END_VAR
```

```text
METHOD Enable : BOOL
    bActive := TRUE;
    bOutOpen := TRUE;
    Enable := TRUE;
```

```text
METHOD Disable : BOOL
    bActive := FALSE;
    bOutOpen := FALSE;
    Disable := TRUE;
```

```text
PROPERTY IsActive : BOOL
// Get accessor
    IsActive := bActive;
```

```text
PROGRAM PLC_PRG
VAR
    fbValve1 : FB_Valve;
    xStartCmd : BOOL;
    xStopCmd : BOOL;
END_VAR

IF xStartCmd THEN
    fbValve1.Enable();
    xStartCmd := FALSE;
END_IF
IF xStopCmd THEN
    fbValve1.Disable();
    xStopCmd := FALSE;
END_IF
```

Each code block above corresponds to a separate object in the project tree (an interface, a function block with its methods and property, and a program). Property accessors (`Get` and `Set`) are separate editor pages in the IDE. This listing flattens them for reading.

### Project Structure in the Development System

A CODESYS project is organized as a tree with two main panes:

- **Devices pane:** hardware and logic hierarchy.
- **POUs pane:** program code organization.

A typical device tree looks like this:

```text
Project
 └─ Device (e.g. CODESYS Control Win V3 x64)
     ├─ PLC Logic
     │   └─ Application
     │       ├─ Library Manager
     │       ├─ PLC_PRG (PRG)
     │       ├─ Task Configuration
     │       │   └─ MainTask
     │       │       └─ PLC_PRG call
     │       ├─ GVL (Global Variable List)
     │       ├─ DUT (Data Unit Types)
     │       ├─ Symbol Configuration
     │       └─ Visualization Manager
     ├─ Ethernet (Ethernet adapter)
     │   └─ EtherCAT_Master / Modbus_TCP_Master / EtherNet/IP ...
     └─ Communication Settings (in the Device editor)
```

| Object | Description |
| --- | --- |
| **Device** | The target hardware or runtime. Its description file defines available interfaces, I/O, and supported features. |
| **Application** | The compiled unit downloaded to the controller. A device can hold multiple applications. |
| **POU** | A program, function block, or function. |
| **GVL** | Global Variable List, holding variables visible across the application. |
| **DUT** | Data Unit Type: structures, enumerations, unions, aliases. |
| **Library Manager** | Lists libraries referenced by the application, with versions or placeholders. |
| **Task Configuration** | Defines tasks and which POUs each task calls. |
| **Symbol Configuration** | Selects variables exposed by name to external clients such as OPC UA. |
| **Visualization** | Graphical screens that run as a local target visualization or in a web browser. |

### Task Configuration and Scheduling

A **task** is the unit of execution on the runtime. Each task has a type, priority, interval, and watchdog.

| Task type | Trigger |
| --- | --- |
| **Cyclic** | Runs at a fixed interval (for example 10 ms). |
| **Freewheeling** | Restarts as soon as it finishes. Runs when higher priority tasks are idle. |
| **Event** | Starts when a defined Boolean variable has a rising edge. |
| **External event** | Starts on a system event supplied by the runtime or hardware. |
| **Status** | Starts when a specific system status changes. [Inference: available events depend on the runtime and target.] |

Key task properties:

- **Priority:** an integer from 0 to 31 in CODESYS, where **0 is the highest priority**. Higher-priority tasks preempt lower-priority ones on typical targets. [Inference: preemption behavior depends on the operating system and runtime port.]
- **Interval:** the cycle time for cyclic tasks.
- **Watchdog:** a time limit and sensitivity. If a task exceeds its watchdog, the runtime raises an exception and typically stops the application.
- **Process image:** by default, inputs are read at the start of a task cycle and outputs are written at the end. The mapping of I/O to a **bus cycle task** controls when fieldbus data is exchanged.

A basic schedulability check for a set of $n$ periodic tasks, each with worst-case execution time $C_i$ and period $T_i$, is the CPU utilization:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For a fixed-priority preemptive scheduler with rate-monotonic priorities, a classic sufficient bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

[Inference: this is a general real-time scheduling result. It is a planning aid for CODESYS task design, not a guarantee, because runtime overhead, I/O updates, jitter, and operating-system interference are not modeled.]

**Example: Task Table**

| Task | Type | Priority | Interval | Calls |
| --- | --- | --- | --- | --- |
| `MotionTask` | Cyclic | 1 | 2 ms | `PRG_Motion` |
| `MainTask` | Cyclic | 5 | 10 ms | `PLC_PRG` |
| `VisuTask` | Cyclic | 20 | 50 ms | Visualization (system managed) |
| `LogTask` | Freewheeling | 30 | n/a | `PRG_Logging` |

**Key Points**

- Keep fast tasks short and deterministic. Move slow work (file I/O, string handling, logging) to a low-priority task.
- Assign the fieldbus I/O update to the task that consumes that data, to reduce latency.
- Monitor task cycle time, jitter, and processor load in the **Task Configuration** online view.

### Variables, Memory, and Persistence

| Declaration | Behavior |
| --- | --- |
| `VAR` | Normal variable. Initialized on application start and on reset. |
| `VAR RETAIN` | Value is kept across power cycles when the target has retain memory, and across warm reset. |
| `VAR PERSISTENT` | Value is kept across application download and reset, until origin reset. Declared through a persistent variable list or as `VAR_GLOBAL PERSISTENT RETAIN`. |
| `VAR_GLOBAL` | Declared in a GVL, accessible application-wide. |
| `VAR CONSTANT` | Read-only value. |
| `AT %I*`, `%Q*`, `%M*` | Direct addressing (inputs, outputs, markers). Use I/O mapping in the device editor in preference to hard-coded addresses. |

Reset commands in the IDE:

| Command | Effect |
| --- | --- |
| **Reset warm** | Resets non-retain variables to initial values. Retain and persistent values are kept. |
| **Reset cold** | Also resets retain variables. Persistent variables are kept. |
| **Reset origin** | Removes the application from the controller, including the boot application and persistent data. |

### Libraries and Library Manager

- Libraries bundle POUs, DUTs, and global variables, and can be **compiled (protected)** or open source.
- The **Library Manager** lists references. A reference can be **fixed** to a version or a **placeholder** that resolves to a version chosen by the project or device.
- Common library groups include the IEC standard library (timers, counters, edge detection), utility libraries (strings, math, CRC), fieldbus drivers, and motion libraries such as **SoftMotion** (a separately installed add-on). [Inference: the library names and content vary by device and installed packages.]
- Libraries are installed through the **Library Repository** and distributed as `.library` or `.compiled-library` files.

**Key Points**

- Use placeholders so a project adapts to the library versions supplied by the target's device description. Fix versions when you need reproducible builds.
- Version mismatches between library and runtime are a common cause of compile errors and "unresolved reference" messages.

### Device Descriptions and Fieldbus Configuration

A **device description file** (XML format) tells the IDE which interfaces, I/O modules, parameters, and capabilities a device exposes. Install these through the **Device Repository** or the **Package Manager**.

Typical fieldbus support, depending on the runtime and installed packages:

| Fieldbus or protocol | Role of the CODESYS controller |
| --- | --- |
| **EtherCAT** | Master, using ESI device files for slaves |
| **Modbus TCP and RTU** | Master and slave |
| **EtherNet/IP** | Scanner and adapter |
| **PROFINET** | Controller and device |
| **CANopen, CAN, J1939** | Master or manager on CAN-capable hardware |
| **OPC UA** | Server (and optionally client) |
| **MQTT** | Client, through a library or add-on. [Inference: availability depends on the package.] |

Typical configuration steps for a fieldbus:

1. Add the master to the device's Ethernet or CAN interface in the device tree.
2. Add slave devices by scanning the network or selecting them from the repository.
3. Configure parameters (cycle time, PDO mapping, device addresses).
4. In the **I/O Mapping** tab of each device, bind channels to application variables.
5. Assign the bus cycle task.

### The Runtime System

#### Runtime Variants

| Variant | Typical platform |
| --- | --- |
| **CODESYS Control Win V3 (x64)** | Runs as a Windows application or service. Suitable for development, simulation, and soft real-time use. |
| **CODESYS Control RTE V3** | Windows combined with a real-time extension for higher determinism. [Inference: it requires a compatible hardware and OS configuration.] |
| **CODESYS Control for Linux (SL)** | Standard Linux x86 and ARM systems, with real-time kernel patches recommended for determinism. |
| **CODESYS Control for Raspberry Pi (SL)** | Raspberry Pi boards, commonly used for learning and prototypes. |
| **Vendor-embedded runtimes** | Dedicated PLCs and drives from many manufacturers. Features and limits are defined by the vendor. |
| **Simulation (in the IDE)** | A built-in simulation mode that runs the application on the PC without external hardware. It is not a substitute for real-time testing. |

[Inference: product names and supported platforms change between releases. Verify against current vendor documentation.]

#### Runtime Internals

The runtime is a modular system built from **components** managed by a **Component Manager**.

| Component area | Function |
| --- | --- |
| **Kernel and Component Manager** | Loads and initializes components, exports interfaces between them. |
| **Scheduler** | Executes IEC tasks according to type, priority, and interval. |
| **Application handling** | Loads the compiled application, manages the application state, handles online change and boot application. |
| **Memory management** | Allocates code, data, retain, and persistent areas. |
| **I/O and fieldbus drivers** | Exchange process data with hardware and fieldbuses. |
| **Online services** | Serve requests from the IDE: login, download, monitoring, breakpoints. |
| **Optional services** | OPC UA server, web server for visualization, user management, logging, and security. |

#### Runtime Configuration File

Runtime behavior is controlled by a text configuration file, commonly named `CODESYSControl.cfg` (with optional user-specific files such as `CODESYSControl_User.cfg`). Its location and some settings depend on the platform.

```text
[SysFile]
FilePath.1=/etc/, 3S.dat
PlcLogicPrefix=1

[ComponentManager]
Component.1=CmpSchedule
Component.2=CmpApp

[CmpApp]
Bootproject.RetainMismatch.Init=1

[CmpSchedule]
ProcessorLoad.Enable=1
```

[Unverified: this excerpt is illustrative. Section names, keys, defaults, and file paths differ between platforms, runtime versions, and vendors. Consult the target's documentation before editing.]

#### Application States

```mermaid
stateDiagram-v2
    [*] --> NoApplication
    NoApplication --> Stopped: Download application
    Stopped --> Running: Start
    Running --> Stopped: Stop
    Running --> Breakpoint: Breakpoint hit
    Breakpoint --> Running: Continue
    Breakpoint --> Stopped: Stop
    Running --> Exception: Watchdog / runtime error
    Exception --> Stopped: Reset warm / Reset cold
    Stopped --> NoApplication: Reset origin
    Running --> Running: Online change
```

### Communication Between IDE and Runtime

The IDE does not connect to the target directly. It uses the **CODESYS Gateway**, a service that discovers and routes to targets.

1. The IDE connects to a **gateway** (usually local on the same PC, sometimes a remote one).
2. The gateway scans the network (and other channels) for devices running a compatible runtime.
3. The IDE addresses a target by **device name or address** and opens an online session.

Typical defaults (verify for your version and configuration):

| Item | Typical value |
| --- | --- |
| Local gateway TCP port | 1217 |
| Runtime TCP communication port | 11740 |
| Name resolution | UDP broadcast based scan within the same subnet |
| OPC UA server port | 4840 |
| Web server (visualization) | HTTP/HTTPS on a configurable port |

[Inference: port numbers are configurable and can differ by vendor and version.]

Firewalls and routed networks commonly block UDP broadcast scans. In these cases, enter the IP address manually in the device's **Communication Settings** instead of scanning.

### Online Operations

| Operation | Description |
| --- | --- |
| **Build / Generate Code** | Compiles the application and reports errors and warnings. |
| **Login** | Opens an online session. The IDE compares the project with the controller's application. |
| **Download** | Transfers a full application and stops the previous one. |
| **Online Change** | Replaces changed code while the application runs, if the change qualifies. Some changes (for example, certain data layout changes) require a full download. |
| **Create boot application** | Stores the application on the target's persistent storage so it starts automatically after power-up. |
| **Start / Stop** | Controls execution state. |
| **Monitoring and Watch** | Shows live values in the editors and in watch lists. |
| **Write and Force values** | Writes once, or overrides a variable continuously. Forced values affect process behavior and demand care. |
| **Breakpoints and single-step** | Halts the application for debugging. This stops all tasks on many targets. |
| **Trace** | Records variables over time with triggers for timing analysis. |
| **Simulation mode** | Executes the application on the PC against a simulated device. |

**Key Points**

- Breakpoints, forcing, and downloads on a live machine can create unsafe conditions. Use them only under approved procedures.
- Online change is convenient but should be followed by regression testing, and a boot application should be recreated afterward so the stored application matches the running one.

### Visualization

CODESYS includes a built-in visualization editor with several runtime targets:

- **Target visualization:** runs on a display directly attached to the controller (where the target supports it).
- **WebVisu:** served by the runtime's web server and viewed in a browser.
- **Visualization client on PC:** a runtime-hosted client launched from the IDE for testing. [Inference: client types and names vary by version.]

Visualizations bind to application variables, use frames and references for reuse, and support input handling, alarms, and trends through additional libraries.

### Security Considerations

Security options depend on the runtime, version, and device vendor. Typical features include:

- **Online user management** with users, groups, and access rights on the device.
- **Encrypted communication** (TLS) between IDE and runtime, and for OPC UA and web services.
- **Project and library protection** with passwords and encryption.
- **Signed application and firmware options** for integrity checks. [Inference: support depends on the target.]
- **Disabling unused services** (OPC UA, web server, file transfer) on production devices.

Recommended practices:

- Do not expose the runtime communication port directly to untrusted networks.
- Change default credentials and enable user management on commissioned devices.
- Place controllers behind firewalls and segment networks according to a recognized industrial security framework such as IEC 62443.

### Licensing and Deployment

- The **development system** can be installed on any number of PCs without a license fee.
- **Runtimes** typically require a license per device. Some PC-based runtimes can run in a time-limited demo mode without a license, after which the application stops until restarted. [Inference: demo duration and behavior vary by runtime variant and version.]
- Licenses may be tied to a **software container** (soft container), a USB dongle, or the hardware of the device vendor.
- Add-ons such as SoftMotion or additional fieldbus stacks are generally licensed separately.

### Step-by-Step Workflow

**Example: First Project on a PC Runtime**

1. Install the CODESYS Development System and a PC runtime package (for example, a Control Win V3 x64 package) using the Installer or Package Manager.
2. Start the runtime. On Windows it typically runs through a tray application that can start and stop the runtime and the gateway.
3. In the IDE, create a **Standard Project** and choose the device **CODESYS Control Win V3 x64** and the language for `PLC_PRG` (for example, ST).
4. Write logic in `PLC_PRG`:

```text
PROGRAM PLC_PRG
VAR
    tonBlink : TON;
    xLamp    : BOOL;
END_VAR

tonBlink(IN := NOT tonBlink.Q, PT := T#500MS);
IF tonBlink.Q THEN
    xLamp := NOT xLamp;
END_IF
```

5. Open the **Task Configuration** and confirm `PLC_PRG` is called by `MainTask`.
6. Open the **Device** editor, select the **Communication Settings** tab, choose the gateway, and click **Scan network**. Select the discovered device.
7. Select **Build > Build** and correct any errors.
8. Select **Online > Login**. Confirm the download prompt.
9. Select **Debug > Start**. The variable `xLamp` toggles every 500 ms in the monitoring view.
10. Select **Online > Create boot application** if the application must start automatically after a restart.

**Output**

| Step | Expected result |
| --- | --- |
| Build | "0 errors" and compile messages in the message window |
| Login and download | Application state shows STOP, then RUN after Start |
| Monitoring | `xLamp` alternates TRUE/FALSE with a 1 s period (two toggles of 500 ms each per full cycle) |
| After reset warm and restart | `xLamp` starts from FALSE (it is not retained) |

### Development and Deployment Lifecycle

```mermaid
flowchart TD
    A[Select device and install description] --> B[Configure fieldbus and I/O mapping]
    B --> C[Write POUs, GVLs and DUTs]
    C --> D[Configure tasks and libraries]
    D --> E[Build and fix errors]
    E --> F{Simulation OK?}
    F -- No --> C
    F -- Yes --> G[Login and download to runtime]
    G --> H[Commission: monitor, trace, tune]
    H --> I{Changes needed?}
    I -- Yes, small --> J[Online change]
    J --> H
    I -- Yes, large --> K[Full download]
    K --> H
    I -- No --> L[Create boot application]
    L --> M[Archive project and release]
```

### Best Practices

- **Structure code with function blocks, methods, and interfaces.** Use libraries for reusable device logic.
- **Standardize naming conventions** (for example Hungarian-style prefixes such as `x` for BOOL, `i` for INT, `fb` for function block instances).
- **Use `VAR_INPUT`, `VAR_OUTPUT`, and `VAR_IN_OUT` deliberately,** and avoid global variables where a parameter would do.
- **Keep tasks deterministic.** Avoid dynamic memory allocation, blocking calls, and unbounded loops in high-priority tasks.
- **Pin library versions for production** and record them in the release documentation.
- **Archive projects** with **File > Project Archive** so that all libraries and device descriptions required to reopen the project are included.
- **Use source control** with the project in a format that supports comparison (the IDE offers a **Compare Projects** function, and the **PLCopen XML** export enables text-based diffs for POUs).
- **Test with simulation first,** then on hardware under realistic load.
- **Back up the target** (boot application and persistent data) before firmware or runtime upgrades.
- **Limit online debugging features on production machines.**

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Device not found by network scan | UDP broadcast blocked, different subnet, wrong gateway, or runtime not running | Enter the IP address manually, check firewall, verify the runtime and gateway are running. |
| "Device description not found" or unknown device | Missing package in Device Repository | Install the vendor package through the Package Manager. |
| "Unresolved reference" or library errors | Missing library or version mismatch | Check the Library Manager, install the missing library, adjust placeholders. |
| Login succeeds but download prompt always appears | Application differs from the controller version, or compile info changed | Review the compare dialog; perform a full download when online change is unavailable. |
| Application stops with an exception | Watchdog expired, divide by zero, array bounds, or null pointer | Inspect the exception message in the log, enable runtime checks in the application, and increase task intervals or reduce load. |
| Application does not start after power-up | No boot application created, or retain/persistent mismatch | Create the boot application and review retain settings. |
| Fieldbus slaves are missing or in error | Wrong ESI file or address, cabling issue, bus cycle task not assigned | Re-scan devices, verify description versions, and confirm the I/O update task. |
| High jitter or missed cycles | Non-real-time operating system, competing system load, or heavy task | Use a real-time capable runtime or kernel configuration, reduce task load, and review priorities. [Inference: results depend on the platform.] |
| WebVisu does not load | Web server disabled, port blocked, or visualization not assigned | Enable the web server component, check port and firewall, and verify the Visualization Manager settings. |

### Comparison With Related Environments

| Aspect | CODESYS | Vendor-specific IDEs |
| --- | --- | --- |
| Hardware scope | Many vendors, one engineering tool | One vendor's hardware family |
| Standard compliance | IEC 61131-3 with OO extensions | Varies, often with proprietary extensions |
| Runtime licensing | Per runtime or per device, vendor dependent | Typically bundled with hardware |
| Portability of code | High between CODESYS devices, with caveats for vendor libraries | Low between vendors |

**Conclusion**

The CODESYS Development System and Runtime form a two-part architecture. The development system provides the engineering environment (IEC 61131-3 languages, object-oriented extensions, libraries, device configuration, visualization, and debugging), and the runtime provides deterministic execution, fieldbus access, and services on a wide range of hardware. A successful deployment depends on choosing a suitable runtime variant, designing tasks with realistic timing, managing library and device description versions, and securing the controller and its communication channels.

**Related Topics**

- IEC 61131-3 language details: Structured Text, Ladder, FBD, SFC, and CFC
- Object-oriented PLC programming with interfaces, inheritance, and methods
- CODESYS Task Configuration, real-time scheduling, and jitter analysis
- EtherCAT master configuration and distributed clocks
- CODESYS SoftMotion and CNC functionality
- CODESYS Safety and functional safety concepts
- OPC UA server configuration and Symbol Configuration
- CODESYS Visualization, WebVisu, and HMI design
- Runtime deployment on Linux, Raspberry Pi, and embedded targets
- Runtime licensing, soft containers, and OEM licensing models
- CODESYS Automation Server and fleet management
- Project version control, PLCopen XML exchange, and CI-based builds
- Industrial security for PC-based controllers (IEC 62443)
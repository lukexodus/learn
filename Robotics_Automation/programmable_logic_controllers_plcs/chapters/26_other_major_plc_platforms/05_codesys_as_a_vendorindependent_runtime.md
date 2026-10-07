## CODESYS as a vendor-independent runtime


### Overview

CODESYS is a software platform that separates the **PLC programming environment** from the **PLC hardware**. It has two halves that are developed together but deployed independently:

1. **CODESYS Development System:** the IDE in which IEC 61131-3 applications are written, simulated, downloaded and debugged.
2. **CODESYS Control:** the runtime (SoftPLC) that executes the compiled application on a target device.

The CODESYS Control runtime turns an embedded or PC-based device into an IEC 61131-3-compliant industrial controller. Because many hardware manufacturers embed the same runtime technology, one engineering tool can program a wide range of controllers from different companies. CODESYS is developed by the CODESYS Group (formerly 3S-Smart Software Solutions GmbH). [codesys](https://codesys.com/products/codesys-runtime.html)

**Key Points**

- **Vendor-independent** means the runtime and IDE are not tied to one PLC manufacturer's hardware. It does **not** mean that every project runs unchanged on every device.
- The ecosystem covers over 1,000 device types from more than 500 manufacturers, and a store offers ready-to-use SoftPLC systems for standard platforms. [codesys](https://codesys.com/products/codesys-runtime.html)
- Many well-known brands ship CODESYS-based engineering tools under their own names, for example ABB Automation Builder for AC500 V3, Schneider Electric Machine Expert, Eaton and WAGO. The list of licensees changes over time, so check current vendor documentation.
- Portability applies mainly to **IEC 61131-3 logic**. I/O configuration, fieldbus stacks, vendor libraries, real-time behavior, safety and licensing are target-specific.
- Behavior, defaults and feature availability vary by CODESYS version, runtime type and device manufacturer's customisation.

### Two-Part Architecture

```mermaid
flowchart LR
    subgraph PC[Engineering PC]
        IDE[CODESYS Development System<br/>Editors, compiler, debugger]
        DR[Device Repository<br/>device descriptions]
        LM[Library Manager<br/>libraries and placeholders]
        GW[CODESYS Gateway]
        IDE --> DR
        IDE --> LM
        IDE --> GW
    end
    subgraph T1[Target A: Vendor PLC]
        R1[CODESYS Control<br/>embedded runtime]
        IO1[Vendor I/O drivers]
        R1 --> IO1
    end
    subgraph T2[Target B: Industrial PC]
        R2[CODESYS Control for Linux SL]
        IO2[Fieldbus stacks<br/>EtherCAT, PROFINET, Modbus]
        R2 --> IO2
    end
    subgraph T3[Target C: Virtual or Edge]
        R3[CODESYS Virtual Control SL]
    end
    GW -- "TCP/UDP online communication" --> R1
    GW --> R2
    GW --> R3
```

Once connected to a controller, the IDE offers online debugging such as variable monitoring, writing and forcing, breakpoints, single-stepping, and value recording in a ring buffer (sampling trace), as well as core dumps on exceptions. [wikipedia](https://wikipedia.com/wiki/CODESYS)

### How the Runtime Reaches Different Devices

There are two delivery routes for CODESYS Control.

#### Route 1: Embedded Runtime for Device Manufacturers

Device manufacturers use the CODESYS Control Runtime Toolkit, an SDK that helps implement the runtime on their hardware and yields a controller programmable with the standard IDE. The toolkit delivers the base runtime as object or source code depending on the target, with integration documentation, example I/O drivers and runtime libraries in source code, and a workshop with project engineers. [codesys](https://www.codesys.com/products/codesys-runtime/runtime-toolkit.html)[codesys](https://www.codesys.com/products/codesys-runtime/runtime-toolkit.html)

Supported operating environments include Linux (optionally with the OSADL real-time extension), QNX and VxWorks, as well as systems without an operating system. The runtime scales to the performance and memory of the target, for different 32-bit and 64-bit CPU platforms, and is configured with a system configurator. [codesys](https://www.codesys.com/device-manufacturers/codesys-for-you/your-device-with-codesys/)[codesys](https://codesys.com/products/codesys-runtime.html)

#### Route 2: Ready-Made SoftPLC Runtimes

The runtime family includes hardware-independent systems such as Control Win SL, Control RTE SL, Control for Linux SL, Control for Linux ARM/ARM64, Virtual Control SL and Virtual Safe Control SL. There are also hardware-specific systems such as those for Raspberry Pi, BeagleBone, WAGO PFC100 and PFC200, PLCnext and Beckhoff CX. Without a valid license, a runtime of this type stops after two hours. [rtsl product overview +2](https://content.helpme-codesys.com/en/CODESYS%20Control/_rtsl_product_overview.html)

| Runtime type | Target | Notes |
| --- | --- | --- |
| Embedded (via toolkit) | Manufacturer's own PLC, drive, HMI-PLC | Fixed by the manufacturer; customer buys a finished device |
| Control Win SL | Windows PC | Soft real-time only, suited to simulation and non-critical tasks |
| Control RTE SL | Windows PC with a real-time extension | Deterministic timing on suitable hardware [Inference: achievable jitter depends on hardware and configuration] |
| Control for Linux SL / ARM / ARM64 | Industrial PCs, ARM boards | Real-time quality depends on kernel configuration (for example PREEMPT_RT) |
| Raspberry Pi SL | Raspberry Pi | A Raspberry Pi runtime has existed since early 2014, but it does not guarantee hard real-time behavior. |
| Virtual Control SL | Virtual machines, containers, edge | For virtualised or cloud-managed control |
| Virtual Safe Control SL | Virtualised safety control | Safety certification scope depends on platform and version |

### Layers of the Runtime System

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" font-family="Arial, sans-serif" font-size="13">
<text x="20" y="24" font-size="15" font-weight="bold">CODESYS Control Runtime Stack (svg_diagram)</text>
<rect x="40" y="45" width="560" height="42" fill="#e8eef7" stroke="#345" />
<text x="60" y="71">IEC 61131-3 Application (compiled, downloaded from IDE)</text>
<rect x="40" y="95" width="560" height="42" fill="#d9f0d9" stroke="#345" />
<text x="60" y="121">Runtime services: tasks, symbols, online, OPC UA, visualization, trace</text>
<rect x="40" y="145" width="270" height="42" fill="#fff4d6" stroke="#345" />
<text x="55" y="171">I/O and fieldbus drivers</text>
<rect x="330" y="145" width="270" height="42" fill="#fff4d6" stroke="#345" />
<text x="345" y="171">Optional add-ons (motion, safety)</text>
<rect x="40" y="195" width="560" height="42" fill="#f7dede" stroke="#345" />
<text x="60" y="221">System Abstraction Layer (SysXxx components): threads, timers, files, sockets</text>
<rect x="40" y="245" width="560" height="42" fill="#eee" stroke="#345" />
<text x="60" y="271">Operating system / RTOS / bare metal + hardware</text>
<text x="40" y="312">Only the lower layers are ported per device; the top layers are common.</text>
</svg>

The runtime is component-based. A component manager loads modules such as the scheduler, IEC task handler, application manager and I/O manager. Component names commonly visible in logs and configuration files include `CmpSchedule`, `CmpIecTask`, `CmpApp` and `CmpIoMgr`. A **System Abstraction Layer (SAL)** isolates operating-system-specific calls, and this is the main reason the same runtime core can run on Linux, QNX, VxWorks and other environments. Exact component lists differ between versions and manufacturers.

### Development System and Extensibility

CODESYS V3.x is built on the **CODESYS Automation Platform**, a framework that device manufacturers can extend with their own plug-ins. This is how vendors create branded tools on the same technology. The Professional Developer Edition adds licensed components such as UML support, connections to Subversion and Git, a profiler, static code analysis and scripted test execution. The Application Composer generates IEC 61131-3 code from a module-based machine configuration, and part of it can be used free of charge. [wikipedia](https://wikipedia.com/wiki/CODESYS)[wikipedia](https://wikipedia.com/wiki/CODESYS)

**Supported languages:** Structured Text (ST), Ladder Diagram (LD), Function Block Diagram (FBD), Sequential Function Chart (SFC), Instruction List (IL) and Continuous Function Chart (CFC). The V3 compiler also supports object-oriented extensions such as methods, properties, interfaces and inheritance for function blocks.

#### Device Repository and Device Descriptions

Each supported target is described by a **device description** file (XML-based, `.devdesc.xml`) installed in the **Device Repository**. It defines the device type, runtime version, available interfaces, I/O channels, default parameters and required libraries. Without the correct device description, the IDE cannot generate a compatible application. When a project is moved to another target, the device is changed with **Update Device** or replaced, and the mapping must be reviewed.

#### Libraries and Placeholders

CODESYS uses libraries (`.library` and `.compiled-library`) managed in the **Library Manager**. A **placeholder** lets a project reference a library by role rather than by fixed version, for example a standard I/O library whose concrete version is resolved per device. This is how a project can pick up the correct target-specific implementation, but it is also a common source of errors when libraries are missing on the new target.

### Online Communication Path

The IDE talks to the runtime through the **CODESYS Gateway**, a local service that manages connections and can scan networks for controllers. Typical default ports in V3 are TCP 1217 for the gateway and TCP/UDP ports in the 11740 and 1740 ranges for runtime communication. Exact ports are configurable and may differ by manufacturer and version. Firewalls must allow these when engineering across networks.

### Task Model and Real-Time Behavior

The runtime executes application code in **tasks**:

- **Cyclic:** runs at a fixed interval.
- **Freewheeling:** restarts immediately after finishing, with the remaining CPU time.
- **Event:** started by a variable change or system event.
- **External event / status:** started by hardware or system status (target-dependent).

Each task has a priority. Higher-priority tasks can preempt lower-priority ones. A watchdog can flag a task that exceeds its time limits.

Real-time quality is determined by the **underlying OS and hardware**, not by CODESYS alone. Two useful quantities are task jitter and CPU utilisation.

Jitter of a cyclic task with measured start intervals $t_i$:

$$J = \max(t_i) - \min(t_i)$$

Utilisation of $n$ periodic tasks with execution times $C_i$ and periods $T_i$:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic scheduling of independent tasks, a classical sufficient bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

Exceeding the bound does not always mean a task will miss deadlines, but it means guarantees are no longer provided by that test. Practical designs keep utilisation well below 100%, with headroom for communication load and fieldbus cycles.

**Real-time tuning options on general-purpose systems**

- Use a real-time kernel (for example Linux with PREEMPT_RT).
- Dedicate CPU cores to the runtime and keep other services away from them.
- Disable power-saving features that add latency.
- Measure jitter under worst-case load using the task monitor and external measurement.

A multicore add-on exists for standard devices that support symmetric multiprocessing, and a toolkit exists for building redundant control architectures. [codesys](https://codesys.com/products/codesys-runtime.html)

### Communication and Protocol Support

Available protocol stacks depend on the runtime and license, and typically include:

- **Ethernet fieldbus:** EtherCAT master, PROFINET controller/device, EtherNet/IP scanner/adapter, Modbus TCP.
- **Serial and CAN:** Modbus RTU, CANopen, SAE J1939.
- **PROFIBUS DP** (hardware-dependent).
- **IT and IIoT:** OPC UA server, MQTT (typically through libraries), web services.
- **Visualization:** The integrated visualization can run in the IDE, on a PLC, in an HTML5 browser or on a remote PC. Optional add-ons such as TargetVisu/WebVisu and SoftMotion are executed by the runtime. [opcfoundation](https://opcfoundation.org/members/view/3)[codesys](https://www.codesys.com/device-manufacturers/codesys-for-you/your-device-with-codesys/)

### Portability: What Moves and What Does Not

| Element | Portable across targets? | Comment |
| --- | --- | --- |
| ST, LD, FBD, SFC logic | Mostly yes | Standard IEC 61131-3 code |
| Standard libraries | Mostly yes | Versions must be available |
| Data types and OOP constructs | Yes, within V3 | Size of `INT`/`DINT`/`LREAL` follows IEC, but check `LREAL` and alignment on unusual targets |
| I/O configuration | No | Device-specific modules and channels |
| Fieldbus configuration | Partly | Depends on stack and license on the new target |
| Vendor-specific libraries | No | Tied to that vendor's hardware |
| Task timing and jitter | No | Depends on OS and hardware |
| Retentive/persistent memory | Partly | Size and mechanism vary |
| Visualization | Partly | Capabilities and clients differ by target |
| Safety application | No | Requires a certified safety runtime |
| Licenses | No | Bound to device, dongle or store account |

**Recommended portability practices**

- Keep hardware access in a thin, target-specific layer and keep process logic in generic function blocks.
- Bind I/O channels to global variables in a dedicated global variable list, so moving targets requires only re-mapping.
- Use interfaces to hide device-specific drivers behind common contracts.
- Avoid vendor-specific pragmas and libraries in core logic, or wrap them.
- Use PLCopen XML export/import when moving code between tools, and retest after import because it does not carry all device-specific settings.

**Example**

```iecst
// GVL_Process : global variable list (portable, no hardware addresses)
VAR_GLOBAL
    xStartPb  : BOOL;   // mapped to a physical input on each target
    xStopPb   : BOOL;   // NC contact, TRUE = healthy
    xMotorCmd : BOOL;   // mapped to a physical output on each target
END_VAR

// PRG_MotorLogic : portable process logic
PROGRAM PRG_MotorLogic
VAR
    xRun : BOOL;
END_VAR

xRun := (GVL_Process.xStartPb OR xRun) AND GVL_Process.xStopPb;
GVL_Process.xMotorCmd := xRun;
```

**Output**

On any supported target, the program latches `xRun` when the start input is pressed and the stop contact is healthy. Releasing the stop contact resets it. The only per-target work is mapping `xStartPb`, `xStopPb` and `xMotorCmd` to actual channels in the device's I/O mapping.

#### Interface Pattern for Hardware Abstraction

```iecst
// Conceptual structure (each method is a separate object in the CODESYS project tree)
// INTERFACE IDriveControl
//     METHOD Enable  : BOOL
//     METHOD Disable : BOOL
//     METHOD SetSpeed : BOOL   // VAR_INPUT rSpeed : REAL
//
// FUNCTION_BLOCK FB_VendorADrive IMPLEMENTS IDriveControl   // vendor A library calls
// FUNCTION_BLOCK FB_VendorBDrive IMPLEMENTS IDriveControl   // vendor B library calls
//
// PROGRAM PRG_Line
// VAR
//     ipDrive : IDriveControl;   // assigned to an FB instance at startup
// END_VAR
// ipDrive.SetSpeed(rSpeed := 1200.0);
```

Application logic depends only on `IDriveControl`. Swapping hardware means writing or selecting a new implementing function block.

### Setup Walkthrough: SoftPLC on a Linux Industrial PC

The exact steps depend on the CODESYS version and package. This is a typical flow.

1. Install the CODESYS Development System on an engineering PC.
2. Install the runtime package for the target (for example Control for Linux SL) through the Package Manager or installer.
3. Deploy the runtime to the device using the IDE's update tool for the target platform (SSH access to the device is usually required).
4. Confirm the runtime service is running. On many Linux packages the service is named `codesyscontrol`, so `systemctl status codesyscontrol` shows its state. Names and paths can differ by package version.
5. Create a project, choose the matching device, and add the required fieldbus master or slave devices.
6. Scan the network, select the device and log in. Create user credentials when prompted, if the runtime requires it.
7. Download the application, start it, and check task timing in the task monitor.
8. Activate the license through the store, a soft container or a dongle before the trial period ends.

The main runtime configuration is typically a text file such as `/etc/codesyscontrol/CODESYSControl.cfg`, with user overrides in a separate user file on some packages. Example structure:

```ini
[CmpSchedule]
SchedulerInterval=4000
```

Key names, units and defaults vary between versions and must be checked in the runtime's documentation before use in production. Edit the user configuration file rather than the packaged default where possible, so updates do not overwrite changes.

### Licensing Model

- Runtime licenses are purchased per device or per instance and are typically activated through a store account, dongle or soft container.
- Add-ons such as motion, visualization, OPC UA and fieldbus masters can be licensed separately.
- The IDE itself is free to download, with licensed add-ons in professional editions.
- Manufacturer-embedded runtimes usually include the licenses in the price of the device.

### Security Considerations

- Enable online user management and set strong credentials. Newer versions push users to set credentials at first login [Inference: behavior is version-dependent].
- Use encrypted communication and application encryption where the runtime supports them.
- Restrict access to gateway and runtime ports with firewalls, and place controllers in segmented networks.
- Disable unused services such as web visualization, FTP or OPC UA endpoints.
- Track security advisories from the CODESYS Group and from the device manufacturer, and update runtimes in a controlled way. Because a vulnerability in a common runtime can affect several vendors, patch availability depends on each vendor's own release process.

### Safety

CODESYS Safety provides safety application programming for suitable runtimes and certified hardware, typically targeting SIL 3 / PL e depending on the platform. Safety capability is a property of the specific certified runtime and hardware combination, not of CODESYS in general. A safety application is not portable to an arbitrary SoftPLC.

### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| One IDE and skill set across many brands | Portability of full projects is partial |
| Wide hardware choice, including IPCs, edge and virtual targets | Real-time behavior depends on the OS and hardware |
| IEC 61131-3 with OOP extensions | Vendor-branded variants can lag behind or differ in features |
| Extensible via plug-ins and libraries | Licensing can be complex across add-ons |
| Active ecosystem and store | A vulnerability in a shared runtime can affect several vendors |

### Comparison with Other Approaches

| Approach | Description | Trade-off |
| --- | --- | --- |
| Vendor-proprietary runtime (for example Siemens S7, Rockwell Logix) | Hardware and software from one vendor | Deep integration, but lock-in |
| CODESYS-based | Shared runtime technology across vendors | Flexibility, with target-specific pieces |
| Open-source PLC runtimes (for example OpenPLC, Beremiz) | Community projects | Low cost and transparency, less certification and support |
| IEC 61499 runtimes (for example Eclipse 4diac) | Event-driven distributed function blocks | Different programming model and a smaller installed base |

### Common Pitfalls

- Assuming a project compiled for one vendor's CODESYS target runs on another without remapping and library review.
- Using a soft-real-time environment (standard Windows or an unmodified Linux kernel) for tasks that need tight determinism.
- Forgetting that an unlicensed runtime stops after its trial period.
- Mixing library versions across targets without using placeholders.
- Leaving default gateway and runtime access unprotected on a plant network.
- Ignoring that add-ons (visualization, motion, fieldbus) may be licensed per device.

**Conclusion**

CODESYS is best understood as a shared runtime and tooling foundation. Its vendor independence lies in the common IDE, the common IEC 61131-3 language implementation and the ability to port the runtime to many platforms. Successful use across vendors comes from separating portable process logic from target-specific I/O, communication and libraries, choosing the runtime type that matches the real-time and safety needs, and managing licensing and security explicitly.

**Related Topics**

- IEC 61131-3 languages and object-oriented extensions
- CODESYS Device Repository and device descriptions
- Library Manager and placeholder resolution
- PLCopen XML exchange between engineering tools
- CODESYS Control for Linux SL and real-time Linux (PREEMPT_RT)
- CODESYS SoftMotion and CNC/robotics
- CODESYS Visualization (WebVisu and TargetVisu)
- OPC UA server and MQTT on CODESYS runtimes
- CODESYS Safety and certified runtimes
- Virtual PLCs, containers and edge deployment
- Runtime security hardening and user management
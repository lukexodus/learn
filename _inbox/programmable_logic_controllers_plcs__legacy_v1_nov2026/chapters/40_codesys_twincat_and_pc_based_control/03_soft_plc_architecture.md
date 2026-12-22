## Soft PLC Architecture


### Definition and Scope

A **Soft PLC** (software PLC, PC-based PLC) is a Programmable Logic Controller implemented as software that runs on general-purpose or industrial computing hardware (an industrial PC, embedded ARM board, server, or virtualized host) instead of on a dedicated proprietary controller. It provides the same functions as a hardware PLC:

- Cyclic execution of IEC 61131-3 programs (Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart)
- Deterministic scheduling of tasks
- Process image based I/O handling
- Fieldbus and network communication
- Online change, debugging, and diagnostics

The architectural challenge is that a general-purpose operating system is not designed for hard real-time behavior. A soft PLC architecture is therefore defined largely by how it obtains **determinism** on non-deterministic platforms.

Two widely used soft PLC platforms are:

- **CODESYS** (CODESYS Group): a hardware-independent runtime family licensed to many controller manufacturers, with runtimes for Windows, Linux, and RTOS targets.
- **TwinCAT 3** (Beckhoff): a PC-based control system that integrates a real-time kernel with Microsoft Visual Studio as its engineering environment.

### Hardware PLC vs Soft PLC

| Aspect | Traditional Hardware PLC | Soft PLC |
| --- | --- | --- |
| Execution platform | Vendor-specific CPU and firmware | x86/x64 or ARM PC, IPC, or virtual machine |
| Operating system | Proprietary firmware or RTOS | Windows, Linux, RTOS, or hypervisor-hosted OS |
| Real-time source | Native to the firmware | Added through a real-time extension, RTOS, or kernel patching |
| I/O | Backplane modules | Fieldbus (EtherCAT, PROFINET, EtherNet/IP, Modbus), or local I/O cards |
| Scalability | Fixed by CPU model | Scales with CPU cores, RAM, and storage |
| Convergence | Separate HMI, historian, and vision systems | Control, HMI, vision, and analytics can share one machine |
| Lifecycle risk | Vendor-controlled firmware | OS patching, driver compatibility, and hardware refresh must be managed |
| Typical cycle times | ~1 ms to 100 ms (model dependent) | ~50 µs to 100 ms (platform dependent) |

**Key Points**

- A soft PLC trades the closed, integrated nature of a hardware PLC for flexibility, convergence, and performance scalability.
- Determinism is an engineered property of the whole stack (hardware, firmware, OS, runtime, and configuration), not a property of the software alone.
- Achievable cycle times and jitter depend on the CPU, BIOS and firmware settings, OS configuration, and load. Behavior may vary between installations.

### Layered Architecture

The following diagram shows the typical layered decomposition of a soft PLC node.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 560" width="780" height="560" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Soft PLC Layered Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="560" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Soft PLC Layered Architecture (svg_diagram)</text>
<rect x="40" y="50" width="700" height="62" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="390" y="74" text-anchor="middle" font-size="14" font-weight="bold" fill="#1e3a8a">Layer 6: Integration and Services</text>
<text x="390" y="95" text-anchor="middle" font-size="12" fill="#1e3a8a">OPC UA Server | MQTT | Web Visualization | Historian | Remote Diagnostics</text>
<rect x="40" y="122" width="700" height="62" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="390" y="146" text-anchor="middle" font-size="14" font-weight="bold" fill="#14532d">Layer 5: User Applications (IEC 61131-3)</text>
<text x="390" y="167" text-anchor="middle" font-size="12" fill="#14532d">Programs | Function Blocks | Libraries | Motion and Safety Function Blocks</text>
<rect x="40" y="194" width="700" height="78" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="390" y="218" text-anchor="middle" font-size="14" font-weight="bold" fill="#713f12">Layer 4: PLC Runtime</text>
<text x="390" y="240" text-anchor="middle" font-size="12" fill="#713f12">Task Scheduler | Code Loader / Online Change | Process Image Manager</text>
<text x="390" y="259" text-anchor="middle" font-size="12" fill="#713f12">Retain / Persistent Memory Manager | Symbol and Variable Server | Diagnostics</text>
<rect x="40" y="282" width="700" height="62" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="1.5" />
<text x="390" y="306" text-anchor="middle" font-size="14" font-weight="bold" fill="#831843">Layer 3: I/O and Communication Drivers</text>
<text x="390" y="327" text-anchor="middle" font-size="12" fill="#831843">EtherCAT Master | PROFINET | EtherNet/IP | Modbus | CAN / CANopen | Local I/O</text>
<rect x="40" y="354" width="700" height="62" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="390" y="378" text-anchor="middle" font-size="14" font-weight="bold" fill="#4c1d95">Layer 2: Real-Time Mechanism</text>
<text x="390" y="399" text-anchor="middle" font-size="12" fill="#4c1d95">RTOS | Real-Time Kernel Extension | PREEMPT_RT Linux | Hypervisor Partition</text>
<rect x="40" y="426" width="700" height="48" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="390" y="447" text-anchor="middle" font-size="14" font-weight="bold" fill="#7f1d1d">Layer 1: Host Operating System (Windows / Linux / BSD)</text>
<text x="390" y="465" text-anchor="middle" font-size="12" fill="#7f1d1d">Non-real-time services, file system, networking, engineering tools</text>
<rect x="40" y="484" width="700" height="48" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="390" y="505" text-anchor="middle" font-size="14" font-weight="bold" fill="#111827">Layer 0: Hardware</text>
<text x="390" y="523" text-anchor="middle" font-size="12" fill="#111827">Multi-core CPU | RAM | NICs | NVRAM / UPS | Fieldbus Interfaces</text>
</svg>

**Layer responsibilities**

- **Hardware:** Multi-core CPUs allow one or more cores to be dedicated to the control workload. Network interface cards with suitable drivers affect fieldbus determinism. Non-volatile storage or a UPS supports retain data.
- **Host OS:** Provides services such as file system, networking, and user interface. It is generally the main source of timing disturbance.
- **Real-time mechanism:** The component that guarantees task activation within bounded latency (see the next section).
- **I/O and communication drivers:** Real-time-capable fieldbus masters and stacks that exchange data with field devices.
- **PLC runtime:** The virtual machine or native-code executor, scheduler, and process-image logic. It is the "PLC" in the soft PLC.
- **User applications:** IEC 61131-3 code compiled by the engineering environment.
- **Integration services:** Non-real-time or soft real-time services layered on top of the control core.

### Core Runtime Components

#### Compiler and Code Generation

Engineering tools translate IEC 61131-3 source into an executable form. Two approaches exist:

- **Native machine code:** The compiler emits CPU instructions (x86, x64, ARM) for the target. Both CODESYS (for supported targets) and TwinCAT 3 use this approach, which gives high execution speed.
- **Interpreted bytecode:** A virtual machine executes intermediate code. This is more portable but generally slower.

Exact behavior depends on the target and version.

#### Task Scheduler

The scheduler activates program organization units (POUs) according to task definitions. Typical task types are:

- **Cyclic:** activated at a fixed interval (the most common).
- **Event-driven:** activated by a variable edge or system event.
- **Freewheeling:** restarted immediately after completion (suitable only for non-critical background work).
- **Status or external-event:** triggered by hardware or system signals.

Each task has a **priority**, a **cycle time**, and often a **watchdog** that detects overruns.

#### Process Image Manager

The process image is a memory copy of the I/O data used for the duration of a task execution. It guarantees data consistency within a cycle.

1. Inputs from the fieldbus are copied into the task's input image.
2. Program logic reads the image and writes outputs to the output image.
3. Outputs are copied to the fieldbus.

#### Memory Model

- **Volatile memory:** local and global variables, reinitialized at cold start.
- **Retain variables:** preserved across warm restarts and stored in a retain area (RAM with battery or UPS backup, or persisted to a file or NVRAM).
- **Persistent variables:** preserved across program downloads and cold restarts, depending on platform behavior.

#### Symbol and Variable Server

Exposes variable names and addresses to the engineering tool, HMI, and OPC UA clients, supporting monitoring, forcing, and writing at runtime.

#### Diagnostics

Logging, task execution time statistics, CPU load, exception handling, and watchdog reporting.

### Real-Time Strategies

Because a general-purpose OS is not deterministic by default, soft PLC platforms use one of several strategies.

| Strategy | Description | Typical Use |
| --- | --- | --- |
| **Native RTOS** | The runtime runs directly on an RTOS (for example VxWorks, QNX, or similar) | Embedded controllers, high-reliability targets |
| **Real-time extension to a general OS** | A real-time kernel executes beside the general OS and takes over dedicated CPU resources | Windows-based IPC control |
| **Patched or real-time Linux** | A kernel with `PREEMPT_RT` or similar preemption improvements runs the runtime with elevated priority | Linux-based soft PLCs |
| **Core isolation** | CPU cores are removed from the general OS scheduler and dedicated to the control workload | Multi-core IPCs |
| **Hypervisor partitioning** | A type-1 hypervisor runs a real-time guest and a general-purpose guest side by side | Mixed-criticality consolidation |
| **Non-real-time (best effort)** | The runtime runs as an ordinary process with elevated priority | Simulation, non-critical applications |

The following Mermaid diagram shows how a real-time extension and a general OS share hardware.

```mermaid
flowchart TD
    HW[Multi-core Hardware] --> HV[Real-Time Mechanism / Hypervisor / Kernel Extension]
    HV --> RT[Isolated Real-Time Cores]
    HV --> GP[General-Purpose Cores]
    RT --> RTK[Real-Time Kernel]
    RTK --> RUN[PLC Runtime Tasks]
    RTK --> ECM[EtherCAT / Fieldbus Master]
    GP --> OS[Windows or Linux]
    OS --> IDE[Engineering Tools]
    OS --> HMI[HMI / Web Services]
    OS --> NET[Enterprise Networking]
    RUN <-->|Shared Memory / Message Router| OS
```

**Key Points**

- Isolating cores prevents the general OS from scheduling arbitrary work on the CPUs that run control tasks.
- Disabling power-saving features (deep C-states, frequency scaling) and SMT/Hyper-Threading often reduces jitter. The effect is hardware dependent.
- System Management Interrupts (SMIs) from firmware can introduce latency spikes that no OS-level setting removes; hardware and BIOS selection matter.

### Execution Model

A cyclic task executes in a repeating sequence. The following flowchart captures a single task cycle.

```mermaid
flowchart TD
    A[Timer expires: task activation] --> B[Check previous cycle finished?]
    B -- No --> W[Raise cycle overrun / watchdog event]
    B -- Yes --> C[Fieldbus input update]
    C --> D[Copy inputs to task process image]
    D --> E[Execute POUs in task order]
    E --> F[Copy outputs from process image]
    F --> G[Fieldbus output update]
    G --> H[Record execution time statistics]
    H --> I[Wait for next activation]
    I --> A
```

#### Timing Terminology

- **Cycle time** $T$: the configured task period.
- **Execution time** $C$: the time the task needs to run its logic in one activation.
- **Jitter** $J$: the variation of the actual activation instant from the ideal period.
- **Latency** $L$: the delay between the intended activation instant and the actual start.
- **Worst-Case Execution Time (WCET)** $C_{max}$: the maximum observed or analyzed execution time.

Jitter over $N$ measured activations with measured periods $T_k$ can be expressed as:

$$J = \max_k(T_k) - \min_k(T_k)$$

The processor utilization of a set of $n$ cyclic tasks is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic fixed-priority scheduling, a classic sufficient schedulability bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

For example, with $n = 3$ tasks the bound is approximately $0.780$. This is a theoretical sufficient condition; real systems also need margin for interrupts, fieldbus processing, and cache effects.

**Example**

Three tasks run on one isolated core:

| Task | Period $T_i$ | WCET $C_i$ | Utilization |
| --- | --- | --- | --- |
| Motion | 1 ms | 0.20 ms | 0.200 |
| Control | 5 ms | 1.00 ms | 0.200 |
| Logic | 20 ms | 4.00 ms | 0.200 |

$$U = 0.2 + 0.2 + 0.2 = 0.6$$

Since $0.6 \le 0.780$, the set satisfies the rate-monotonic sufficient bound, leaving headroom for system overhead.

#### Multi-Core Execution

Modern soft PLCs can assign different tasks to different cores. The design considerations are:

- **Core affinity:** each task is pinned to a core to avoid migration.
- **Shared data consistency:** data exchanged between tasks on different cores requires synchronization or well-defined hand-off points to avoid torn reads.
- **Cache and memory bandwidth:** cores sharing a last-level cache can interfere with each other, which inflates WCET.

### I/O and Fieldbus Architecture

Soft PLCs have no backplane, so I/O arrives through network or interface cards.

#### EtherCAT Master

EtherCAT is frequently used because the master can be implemented in software using a standard Ethernet port. A frame passes through all slaves, which read and write their data on the fly. The master runs its own cyclic schedule, typically synchronized with the PLC task.

Typical features:

- Distributed clocks for time synchronization among slaves
- Process data mapped to PLC variables through device descriptions (ESI files)
- Diagnostics such as working counter and slave state

#### Other Protocols

| Protocol | Role | Architectural Note |
| --- | --- | --- |
| PROFINET | Controller or device | RT class traffic needs a deterministic Ethernet driver |
| EtherNet/IP | Scanner or adapter | Implicit (I/O) messaging is cyclic and UDP based |
| Modbus TCP/RTU | Master or slave | Usually soft real-time |
| CANopen | CAN master | Requires CAN interface hardware |
| OPC UA | Information model and client/server | Not hard real-time; used for vertical integration |

#### I/O Mapping

I/O mapping links device channels to PLC variables:

- **Direct addressing:** for example `%IX0.0`, `%QW4`.
- **Symbolic mapping:** device channels are linked to named variables in the engineering tool.

**Key Points**

- The fieldbus update must be synchronized with the task that consumes the data; otherwise a data age of up to one extra cycle can occur.
- Fieldbus cycle time and PLC task cycle time are often chosen so that one is an integer multiple of the other.

### CODESYS Architecture

The CODESYS ecosystem separates the **Development System** (IDE) from the **Runtime** (the controller).

```mermaid
flowchart LR
    DEV[CODESYS Development System] --> GW[CODESYS Gateway]
    GW --> RT[CODESYS Control Runtime]
    RT --> SCH[Scheduler and Tasks]
    RT --> PIM[IO Manager / Process Image]
    RT --> APP[Compiled Application]
    PIM --> DRV[IO Drivers / Fieldbus Stacks]
    RT --> OPC[OPC UA Server]
    RT --> VIS[Web / Target Visualization]
```

#### Main Components

- **Development System:** IDE with editors, compiler, simulation, and debugger.
- **Gateway:** a service (commonly on TCP port 1217 by default, version dependent) that routes communication between the IDE and one or more runtimes.
- **Runtime variants (examples):**
  - *CODESYS Control for Linux SL*, *CODESYS Control for Raspberry Pi SL*, *CODESYS Control Win SL* (the Windows runtime is generally soft real-time unless combined with a real-time extension), and *CODESYS Control RTE SL*, which runs with a real-time extension on Windows.
- **Runtime component model:** the runtime is modular. A component manager loads components such as the scheduler, I/O manager, retain handler, and communication stacks. Hardware manufacturers adapt the runtime to their platform through a platform-adaptation layer.
- **Device descriptions:** XML files describing fieldbus devices and the controller, enabling the IDE to add them to the device tree.

#### Task Configuration

CODESYS exposes tasks with priorities (lower number typically means higher priority), interval, and watchdog settings. A special task or setting associates the I/O update with a bus cycle task.

### TwinCAT 3 Architecture

TwinCAT 3 splits into an **engineering** and **runtime** side.

- **TwinCAT XAE (eXtended Automation Engineering):** the development environment, integrated into Microsoft Visual Studio or provided as a shell.
- **TwinCAT XAR (eXtended Automation Runtime):** the runtime on the target, including the real-time kernel.

#### Key Concepts

- **TcCOM modules:** the object model of TwinCAT 3. PLC runtimes, C++ modules, and I/O drivers are all TcCOM objects with defined interfaces, data areas, and parameters.
- **Real-time kernel:** runs on cores configured as real-time cores, separate from the Windows scheduler. Real-time cores are assigned in the system's real-time settings.
- **Base time:** the fundamental tick of the real-time scheduler (commonly 1 ms by default and configurable to smaller values on capable hardware).
- **Task assignment:** each PLC project is attached to a real-time task with a cycle ticks value, priority, and core assignment.
- **ADS (Automation Device Specification):** the message-based communication protocol and router used between TwinCAT components, tools, and external clients. Each node has an **AMS NetID**, and each service has an **ADS port**. PLC runtimes typically start at port 851.
- **EtherCAT master:** integrated into the real-time kernel and managed through the I/O configuration.
- **Platform variants:** the runtime is available on Windows and on a BSD-based operating system (TwinCAT/BSD) for headless deployments. Availability depends on version and hardware.

#### Typical Project Structure

| Node | Content |
| --- | --- |
| SYSTEM | Real-time settings, tasks, routes |
| MOTION | Motion control (NC) configuration |
| PLC | PLC projects and libraries |
| I/O | EtherCAT or other fieldbus devices and mapping |

### Engineering vs Runtime Separation

| Concern | Engineering Side | Runtime Side |
| --- | --- | --- |
| Programming | Editors, compilers, library manager | None |
| Deployment | Download to target | Receives and activates code |
| Debugging | Breakpoints, watch, online change commands | Executes and reports state |
| Communication | Gateway or router client | Gateway or router server |
| Licensing | License manager UI | License enforcement and timeout handling |

#### Deployment Workflow

1. Build and compile the application on the engineering host.
2. Establish a route or gateway connection to the target.
3. Download the boot application (the compiled project) to the target.
4. Activate the configuration and start the runtime.
5. Verify task statistics, cycle times, and I/O state.

### Communications and Integration

#### Vertical Integration

- **OPC UA:** most soft PLCs integrate an OPC UA server that exposes selected variables and methods with a structured information model. This is typically soft real-time.
- **MQTT:** publish/subscribe for cloud and IIoT links.
- **REST or web services:** exposed through add-on components.

#### Horizontal Integration

- Controller-to-controller via PROFINET, EtherNet/IP, or proprietary controller networks.
- ADS or the platform's native protocol for tight integration within the same vendor system.

#### Separation of Real-Time and Non-Real-Time Traffic

A good architecture separates the following onto different network interfaces or VLANs:

- Real-time fieldbus traffic (EtherCAT, PROFINET)
- Engineering and diagnostics traffic
- Enterprise or cloud traffic

**Key Points**

- Never attach a real-time fieldbus network to an ordinary corporate LAN.
- OPC UA access should use authentication and encryption.

### Example: Structured Text Application and Task Layout

**Example**

The following Structured Text program implements a simple start/stop motor controller with a timed run-up check. It is written to be portable across IEC 61131-3 runtimes.

```iecst
PROGRAM MotorControl
VAR_INPUT
    bStart      : BOOL;   // Start push button (normally open)
    bStop       : BOOL;   // Stop push button (normally closed contact)
    bOverload   : BOOL;   // Thermal overload (TRUE = tripped)
    bFeedback   : BOOL;   // Contactor auxiliary feedback
END_VAR
VAR_OUTPUT
    bContactor  : BOOL;   // Contactor coil command
    bFault      : BOOL;   // Latched fault indication
END_VAR
VAR
    tonFeedback : TON;    // Feedback verification timer
    bRunLatch   : BOOL;
END_VAR

// Latching start/stop logic
bRunLatch := (bStart OR bRunLatch) AND bStop AND NOT bOverload AND NOT bFault;
bContactor := bRunLatch;

// Verify feedback arrives within 500 ms of command
tonFeedback(IN := bContactor AND NOT bFeedback, PT := T#500MS);
IF tonFeedback.Q THEN
    bFault := TRUE;
END_IF

// Reset fault when stop pressed and command removed
IF NOT bStop AND NOT bContactor THEN
    bFault := FALSE;
END_IF
```

**Task configuration (conceptual)**

| Task | Type | Interval | Priority | Programs |
| --- | --- | --- | --- | --- |
| `MainTask` | Cyclic | 10 ms | Medium | `MotorControl`, `Sequencer` |
| `FastTask` | Cyclic | 1 ms | High | `AxisInterface` |
| `BackgroundTask` | Freewheeling | n/a | Lowest | `Logging`, `Statistics` |

**Output**

When `bStart` is pressed and no fault exists, `bContactor` becomes `TRUE` on the next `MainTask` cycle. If `bFeedback` does not become `TRUE` within 500 ms, `bFault` latches and the contactor is dropped on the following cycle. Exact reaction time is bounded by the task interval, so the worst-case response to an input change is approximately one cycle plus I/O update latency.

### Example: Preparing a Linux Host for a Soft PLC

The commands below illustrate common preparation steps. Parameter names, file paths, and service names vary by distribution, kernel version, and runtime vendor.

**Example**

```bash
# 1. Confirm a real-time capable kernel
uname -a
# Look for "PREEMPT_RT" or "PREEMPT RT" in the output (distribution dependent)

# 2. Reserve CPU cores for the control workload
#    Add to the kernel command line (e.g., GRUB_CMDLINE_LINUX in /etc/default/grub):
#    isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 intel_pstate=disable processor.max_cstate=1

# 3. Update the bootloader and reboot (Debian/Ubuntu style)
sudo update-grub
sudo reboot

# 4. After reboot, measure scheduling latency on the isolated cores
sudo cyclictest --smp -p 90 -t 2 -a 2,3 -i 200 -D 10m --histogram=400

# 5. Pin the runtime process to the isolated cores (illustrative)
sudo taskset -c 2,3 <runtime_executable>
```

**Output**

`cyclictest` reports minimum, average, and maximum latency in microseconds. Typical practice is to judge suitability by the **maximum** latency observed over a long run under load, not the average. [Inference] A maximum below roughly 100 µs on isolated cores is often considered adequate for millisecond-range control tasks, but acceptable limits depend on the application and must be validated on the actual hardware.

### Performance and Jitter Analysis

#### Sources of Jitter

| Source | Mitigation |
| --- | --- |
| Interrupts from non-real-time devices | Route interrupts away from real-time cores |
| BIOS/firmware SMIs | Choose hardware with minimal SMI activity; disable unnecessary firmware features |
| Power management (C-states, frequency scaling) | Disable deep C-states and fix the CPU frequency |
| Hyper-Threading / SMT | Disable or dedicate sibling threads |
| Cache and memory contention | Pin tasks, limit co-running workloads, use memory locking |
| Page faults | Lock real-time memory and pre-allocate |
| Graphics and storage drivers | Use vetted drivers; minimize background services |
| Virtual machine overhead | Use CPU pinning and dedicated resources, or avoid virtualization for hard real-time tasks |

#### Measuring and Budgeting

A cycle budget for one task can be expressed as:

$$C_{max} + L_{max} + I_{io} \le T$$

where $I_{io}$ is the I/O update time and $L_{max}$ is the maximum activation latency. A common design rule is to keep $C_{max}$ below roughly 50% to 70% of $T$ [Inference: a rule of thumb, not a standard] to leave margin.

**Key Points**

- Use the runtime's built-in task statistics (current, minimum, maximum, and average cycle time) and also verify with an external measurement where possible.
- Test under realistic load, including HMI, network traffic, and storage activity running concurrently.
- Re-validate after OS updates, driver updates, or BIOS changes.

### Safety, Security, and Redundancy

#### Functional Safety

A standard soft PLC runtime is normally not a safety controller. Safety functions are commonly implemented by:

- A dedicated safety PLC or safety logic module on a safety fieldbus (for example FSoE over EtherCAT, PROFIsafe)
- Certified safety runtimes where offered by the vendor, subject to the vendor's certification scope and applicable standards (for example IEC 61508 and ISO 13849)

Non-certified software should not be used to implement safety functions.

#### Cybersecurity

Soft PLCs inherit the attack surface of their host OS. Recommended practices:

- Apply a defense-in-depth model aligned with IEC 62443 concepts.
- Harden the OS: remove unneeded services, apply a patch policy, and restrict administrative accounts.
- Enable runtime access control, password-protect the PLC, and use encrypted engineering connections where supported.
- Use firewalls and network segmentation between the control network and enterprise networks.
- Use signed or verified application downloads where supported.
- Maintain backups of project files and runtime configuration.

#### Redundancy and Availability

- **Hardware redundancy:** dual power supplies, mirrored storage, and UPS.
- **Controller redundancy:** hot-standby pairs, if supported by the runtime and fieldbus.
- **Virtualization high availability:** restarting a controller guest on another host. This usually does not provide bumpless transfer, so it is suited to less time-critical processes.
- **Watchdog and fail-safe outputs:** configure outputs to a defined safe state upon controller failure.

### Design Patterns

#### Separation of Time Domains

Divide the application into tasks by required response time:

- **Fast task (for example 0.1 to 1 ms):** motion interpolation, high-speed I/O.
- **Medium task (for example 5 to 20 ms):** machine sequencing and logic.
- **Slow task (for example 50 to 500 ms):** data handling, diagnostics, communication.
- **Background:** logging and non-critical processing.

#### Decoupling Real-Time and Non-Real-Time Code

Place non-deterministic operations (file access, database queries, web requests) in lower-priority tasks or external services, and exchange data through well-defined buffers or queues.

#### Consistent Data Exchange Between Tasks

Use a handshake or double-buffering pattern so a consumer never reads partially updated structures.

**Example**

```iecst
TYPE ST_Data :
STRUCT
    nSequence : UDINT;   // Incremented by producer before and after write
    rValue    : REAL;
    nSequence2: UDINT;   // Equal to nSequence when data is consistent
END_STRUCT
END_TYPE
```

A consumer reads the structure and accepts the data only if `nSequence = nSequence2`, otherwise it retries on the next cycle. [Inference] This pattern is useful when atomic access is not guaranteed across tasks or cores; the platform may also offer dedicated synchronization primitives.

#### Hardware Abstraction

Wrap hardware-specific I/O in a thin interface layer so application logic stays portable between simulation, development PCs, and production targets.

### Common Pitfalls

- **Treating a PC as deterministic by default:** without a real-time mechanism and proper configuration, jitter can reach milliseconds or more.
- **Overloading real-time cores:** running HMI, databases, or antivirus scanning on the cores assigned to control.
- **Ignoring licensing behavior:** demo or unlicensed runtimes may stop after a time limit; check license mode before commissioning.
- **Confusing the engineering PC with the target:** a simulated run on the development machine does not validate real-time timing.
- **Unmanaged OS updates:** automatic updates can change drivers or timing characteristics.
- **Uncontrolled retain data:** retain behavior differs between platforms; verify warm restart, cold restart, and power-loss behavior.
- **Single point of failure in storage:** a corrupted file system on an industrial PC can prevent boot.

### Platform Comparison Summary

| Feature | CODESYS-based | TwinCAT 3 |
| --- | --- | --- |
| Vendor model | Runtime licensed to many hardware vendors | Beckhoff ecosystem, runs on Beckhoff and compatible PCs |
| IDE | CODESYS Development System | Visual Studio based XAE (or shell) |
| Real-time approach | Depends on runtime (RTOS, Linux RT, Windows with extension) | Integrated real-time kernel on isolated cores |
| Native fieldbus emphasis | Multiple (EtherCAT, PROFINET, CAN, and more) via vendor stacks | EtherCAT-centered, others available |
| Communication to tools | Gateway | ADS router |
| Non-PLC code | Primarily IEC 61131-3 plus vendor extensions | IEC 61131-3, C/C++ via TcCOM, and Simulink-generated modules |

Both platforms evolve; feature availability depends on version and licensing.

### Conclusion

A soft PLC architecture decomposes a controller into hardware, a real-time mechanism, an operating system, a runtime with a scheduler and process image manager, fieldbus drivers, and user applications. Its defining engineering problem is delivering deterministic behavior on a platform whose default scheduler is not deterministic. This is solved by combining real-time kernels or extensions, CPU isolation, careful hardware and BIOS selection, and disciplined task design. CODESYS and TwinCAT 3 implement this layered model with different packaging: CODESYS as a hardware-independent runtime family with a gateway-based engineering link, and TwinCAT 3 as an integrated real-time kernel with a TcCOM object model and ADS communication. Successful deployments depend on measured, load-tested timing, separation of real-time and non-real-time workloads, and sound security and lifecycle practices.

### Related Topics

**Related Topics**

- Real-time operating systems and `PREEMPT_RT` tuning for control workloads
- Hypervisor-based consolidation of control and IT workloads
- IEC 61131-3 task configuration and scheduling policies
- EtherCAT master configuration and distributed clocks
- CODESYS runtime licensing, device descriptions, and platform adaptation
- TwinCAT TcCOM modules, ADS routing, and real-time core configuration
- OPC UA information modeling for PLC data
- Containerized and virtualized PLC deployment
- Industrial cybersecurity (IEC 62443) for PC-based control
- Functional safety integration with soft PLC platforms
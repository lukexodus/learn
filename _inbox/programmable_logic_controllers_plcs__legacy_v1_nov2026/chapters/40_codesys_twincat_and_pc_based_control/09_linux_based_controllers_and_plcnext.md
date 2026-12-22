## Linux Based Controllers and PLCnext


### Overview

A **Linux based controller** is an industrial control device whose real-time execution environment runs on top of a Linux kernel instead of a proprietary RTOS or a Windows host. The control runtime (the software that cyclically executes the user program, handles I/O, and serves communication protocols) is a set of Linux processes and threads.

**PLCnext Technology**, from Phoenix Contact, is one of the most widely documented examples. It combines open hardware (PLCnext Control devices), a real-time capable Linux operating system, a runtime system, engineering tools, a software marketplace (the PLCnext Store) and a community. It lets IEC 61131-3 programs, C++ programs, and Simulink-generated code run side by side on one controller and exchange data deterministically.

This reference covers:

- Why Linux is used in controllers, and what it costs
- The controller landscape beyond PLCnext
- Real-time Linux fundamentals relevant to control
- The PLCnext architecture (runtime, ESM, GDS, tasks)
- Programming, building, deploying, diagnosing and securing a PLCnext Control
- Design rules, migration notes and troubleshooting

### Why Linux in Controllers

| Driver | Explanation |
| --- | --- |
| Open ecosystem | Standard toolchains (GCC/Clang, CMake, Python, containers) and a large open-source software base |
| Multi-core scalability | Mature scheduler and CPU affinity support for multi-core ARM and x86 SoCs |
| IT/OT convergence | Native TCP/IP stack, TLS, SSH, MQTT, OPC UA, REST and gRPC clients without gateways |
| Hardware reuse | Same OS family from embedded ARM controllers up to industrial PCs |
| Long-term maintainability | Security patches and kernel updates are available upstream and can be integrated by the vendor |
| Containerization | OCI containers allow deploying edge analytics or protocol gateways next to the control logic |

| Challenge | Mitigation |
| --- | --- |
| Linux is not hard real-time by default | PREEMPT_RT patch set, CPU isolation, priority scheduling, memory locking |
| Complexity of a general-purpose OS | Vendor-curated minimal distributions (for example, Yocto-based images) |
| Larger attack surface | Firewalling, role-based access, signed updates, disabling unused services |
| Non-deterministic services (logging, networking) | Run non-real-time work at lower priority or on separate cores |
| Update compatibility | Vendor SDKs per firmware release; validate applications after each update |

### Linux Real-Time Fundamentals for Controllers

#### Scheduling Classes

Linux offers several scheduling policies. Control runtimes use the real-time classes for cyclic tasks.

- **SCHED_OTHER**: the default time-sharing policy. It gives no timing guarantee.
- **SCHED_FIFO**: fixed-priority, run-until-block or preempted by a higher priority. Priorities range from 1 to 99.
- **SCHED_RR**: like SCHED_FIFO but with time slicing among equal priorities.
- **SCHED_DEADLINE**: earliest-deadline-first scheduling with explicit runtime, deadline and period parameters.

#### PREEMPT_RT

The **PREEMPT_RT** patch set (mainlined in recent kernel versions) makes most of the kernel preemptible. Spinlocks become sleeping locks, and interrupt handlers run as schedulable threads. This bounds worst-case latency for high-priority tasks. Typical achievable worst-case latencies depend on hardware, load and configuration, so they must be measured on the target device.

#### Common Real-Time Techniques

- **Memory locking** (`mlockall`) prevents page faults during cyclic execution.
- **Pre-allocation**: allocate memory in an initialization phase, not in the cyclic path.
- **CPU isolation / affinity**: pin real-time threads to dedicated cores (`isolcpus`, `taskset`, cgroups).
- **Avoiding priority inversion**: use priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`).
- **Avoiding blocking I/O** in the cyclic path (file system access, DNS, `printf` to slow consoles).

#### Schedulability Check

For a set of $n$ periodic tasks on one core, each with worst-case execution time $C_i$ and period $T_i$, the processor utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic fixed-priority scheduling, a sufficient (not necessary) condition is the Liu and Layland bound:

$$U \le n\left(2^{1/n} - 1\right)$$

**Example**

Three cyclic tasks on one core:

| Task | $T_i$ | $C_i$ (worst case) | $C_i/T_i$ |
| --- | --- | --- | --- |
| Fast | 1 ms | 0.15 ms | 0.15 |
| Medium | 10 ms | 2 ms | 0.20 |
| Slow | 100 ms | 15 ms | 0.15 |

$$U = 0.15 + 0.20 + 0.15 = 0.50$$

The bound for $n=3$ is $3(2^{1/3}-1) \approx 0.78$. Because $0.50 < 0.78$, the set passes the sufficient test. This ignores operating system overhead, interrupt load, jitter from other cores sharing caches, and communication stack load. Always confirm with measurements on the real device.

#### Measuring Latency

`cyclictest` (from the rt-tests package, where available on the target or on a comparable reference system) measures wake-up latency:

```bash
# Illustrative invocation: 1 ms interval, priority 99, memory locked, 100000 loops
sudo cyclictest -m -S -p 99 -i 1000 -l 100000 -q
```

**Output** (illustrative only; values are not a benchmark of any device)

```text
T: 0 ( 1234) P:99 I:1000 C: 100000 Min:      6 Act:     11 Avg:     12 Max:      68
T: 1 ( 1235) P:99 I:1000 C: 100000 Min:      6 Act:     10 Avg:     12 Max:      72
```

All values are in microseconds. The **Max** column is the figure that matters for hard timing budgets. Run the test under realistic load (network traffic, logging, containers) for hours, not seconds.

### Landscape of Linux Based Controllers

| Platform | Linux role | Programming options (typical) | Notes |
| --- | --- | --- | --- |
| **PLCnext Control** (Phoenix Contact) | Yocto-based PLCnext Linux with the PLCnext Runtime | IEC 61131-3 (PLCnext Engineer), C++, Simulink, apps and containers | Multi-language on one runtime; Axioline F local I/O bus and PROFINET |
| **CODESYS Control for Linux** (CODESYS Group) | CODESYS runtime installed as Linux service on x86/ARM (including Raspberry Pi variants) | IEC 61131-3 via CODESYS Development System | Licensed runtime; real-time quality depends on the host kernel setup |
| **WAGO PFC200 series** | Embedded Linux (PTXdist-based) | CODESYS-based IEC 61131-3 (e!COCKPIT), plus Linux user-space applications | Linux shell access is available on the device |
| **Bosch Rexroth ctrlX CORE** | Linux-based OS with app packaging | ctrlX PLC (IEC 61131-3), motion, C++/Python/other apps | App-centric architecture with an app store model |
| **Revolution Pi** (KUNBUS) | Raspberry Pi OS based image with real-time kernel options | CODESYS, Node-RED, Python, C | DIN-rail hardware built on Raspberry Pi compute modules |
| **Opto 22 groov EPIC** | Linux | IEC 61131-3/flowchart environments, Node-RED, Ignition Edge, Python | Edge programmable industrial controller |
| **OpenPLC** | Open-source runtime on Linux, Raspberry Pi and others | IEC 61131-3 (OpenPLC Editor) | Common for education and prototyping; soft real-time |

**Note:** product capabilities, licensing, and supported versions change over time. Verify against the vendor's current documentation before design decisions.

For contrast, TwinCAT on a Windows host uses a Windows kernel extension for real-time, while newer TwinCAT/BSD uses FreeBSD. Those are not Linux based.

### PLCnext Technology Architecture

#### Stack Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" font-family="Arial, Helvetica, sans-serif">
<title>PLCnext Technology Software Stack (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">PLCnext Technology Software Stack (svg_diagram)</text>
<rect x="20" y="40" width="165" height="62" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="102" y="66" text-anchor="middle" font-size="12" fill="#111">IEC 61131-3</text>
<text x="102" y="84" text-anchor="middle" font-size="11" fill="#111">(PLCnext Engineer)</text>
<rect x="205" y="40" width="165" height="62" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="287" y="66" text-anchor="middle" font-size="12" fill="#111">C++ Components</text>
<text x="287" y="84" text-anchor="middle" font-size="11" fill="#111">(Programs, Libraries)</text>
<rect x="390" y="40" width="165" height="62" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="472" y="66" text-anchor="middle" font-size="12" fill="#111">Simulink Models</text>
<text x="472" y="84" text-anchor="middle" font-size="11" fill="#111">(generated code)</text>
<rect x="575" y="40" width="165" height="62" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="657" y="66" text-anchor="middle" font-size="12" fill="#111">Apps / OCI Containers</text>
<text x="657" y="84" text-anchor="middle" font-size="11" fill="#111">(non-real-time)</text>
<rect x="20" y="118" width="720" height="150" rx="8" fill="#ecfdf5" stroke="#047857" />
<text x="380" y="138" text-anchor="middle" font-size="13" font-weight="bold" fill="#064e3b">PLCnext Runtime System (user space)</text>
<rect x="35" y="150" width="160" height="40" rx="5" fill="#d1fae5" stroke="#047857" />
<text x="115" y="175" text-anchor="middle" font-size="12" fill="#111">ESM (Tasks)</text>
<rect x="210" y="150" width="160" height="40" rx="5" fill="#d1fae5" stroke="#047857" />
<text x="290" y="175" text-anchor="middle" font-size="12" fill="#111">GDS (Process Data)</text>
<rect x="385" y="150" width="160" height="40" rx="5" fill="#d1fae5" stroke="#047857" />
<text x="465" y="175" text-anchor="middle" font-size="12" fill="#111">PLC Manager</text>
<rect x="560" y="150" width="165" height="40" rx="5" fill="#d1fae5" stroke="#047857" />
<text x="642" y="175" text-anchor="middle" font-size="12" fill="#111">System Manager / RSC</text>
<rect x="35" y="204" width="160" height="50" rx="5" fill="#fef9c3" stroke="#a16207" />
<text x="115" y="226" text-anchor="middle" font-size="12" fill="#111">OPC UA</text>
<text x="115" y="243" text-anchor="middle" font-size="11" fill="#111">Server/Client/PubSub</text>
<rect x="210" y="204" width="160" height="50" rx="5" fill="#fef9c3" stroke="#a16207" />
<text x="290" y="226" text-anchor="middle" font-size="12" fill="#111">PROFINET</text>
<text x="290" y="243" text-anchor="middle" font-size="11" fill="#111">Controller / Device</text>
<rect x="385" y="204" width="160" height="50" rx="5" fill="#fef9c3" stroke="#a16207" />
<text x="465" y="226" text-anchor="middle" font-size="12" fill="#111">Axioline F</text>
<text x="465" y="243" text-anchor="middle" font-size="11" fill="#111">Local I/O bus</text>
<rect x="560" y="204" width="165" height="50" rx="5" fill="#fef9c3" stroke="#a16207" />
<text x="642" y="226" text-anchor="middle" font-size="12" fill="#111">MQTT / gRPC / HTTP</text>
<text x="642" y="243" text-anchor="middle" font-size="11" fill="#111">IT connectivity</text>
<rect x="20" y="284" width="720" height="62" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="380" y="308" text-anchor="middle" font-size="13" font-weight="bold" fill="#7f1d1d">PLCnext Linux</text>
<text x="380" y="328" text-anchor="middle" font-size="11" fill="#111">Real-time capable kernel, drivers, file system, network stack, SSH, firewall</text>
<rect x="20" y="362" width="720" height="56" rx="8" fill="#e5e7eb" stroke="#374151" />
<text x="380" y="386" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Hardware</text>
<text x="380" y="405" text-anchor="middle" font-size="11" fill="#111">ARM multi-core SoC, Ethernet ports, Axioline F bus interface, flash/RAM, optional SD card</text>
</svg>

#### Key Runtime Components

**Execution and Synchronization Manager (ESM)**

The ESM executes user programs inside **tasks**. A task has a type (cyclic or event driven), a priority, and for cyclic tasks an interval. Programs are assigned to tasks and run in a defined order within each task cycle. The ESM also handles consistent data exchange between process data inputs/outputs and the programs of a task.

**Global Data Space (GDS)**

The GDS is the central, typed process data memory of the controller. Variables ("ports") that programs expose are placed into the GDS. Other programs, communication services (for example, OPC UA), and the HMI/visualization layer exchange data through it. This decouples programs written in different languages: an IEC 61131-3 program and a C++ program can read and write the same GDS data.

**PLC Manager**

The PLC Manager loads the PLC program code into memory and controls the PLC related components. That program code can come from an IEC 61131-3 project transferred by PLCnext Engineer, or from C++ components.

**System Manager and Remote Service Calls (RSC)**

The System Manager manages the lifecycle of runtime components. RSC is the service interface through which tools and applications access runtime functions (for example, data access, subscriptions, diagnostics), and it underlies the C++ and gRPC APIs.

**Automation Component Framework (ACF)**

C++ code is packaged as **components**, which are shared libraries that the ACF loads and which contain **programs** (cyclically executed units) and optionally **function extensions**. Configuration files describe which libraries, components and programs to load and which tasks to run them in.

#### Task Cycle Behavior

```mermaid
sequenceDiagram
    participant IO as I/O and Fieldbus
    participant ESM as ESM Task (cyclic)
    participant P1 as Program A (IEC 61131-3)
    participant P2 as Program B (C++)
    participant GDS as GDS
    loop every task interval
        IO->>GDS: Update process data inputs
        ESM->>GDS: Consistent input snapshot for task
        ESM->>P1: Execute()
        P1->>GDS: Write outputs/ports
        ESM->>P2: Execute()
        P2->>GDS: Read ports / write ports
        GDS->>IO: Publish process data outputs
    end
```

**Key Points**

- Programs in the same task run sequentially in their configured order.
- A task that does not finish before its next activation causes an overrun, which is counted and may be reported as a diagnostic. [Inference] The exact reaction (for example, skipped cycles or error state) depends on the task configuration and firmware release.
- Higher-priority tasks preempt lower-priority tasks.

### PLCnext Control Hardware Families

PLCnext Control devices are DIN-rail controllers identified by article numbers such as **AXC F 1152**, **AXC F 2152** and **AXC F 3152**, plus the **RFC** (rack-mounted/IPC style) series and other device variants. They differ in processor class, memory, Ethernet interfaces and supported interfaces such as Axioline F local bus or PROFINET. Consult the specific device data sheet and the firmware release notes for CPU, RAM, interface and supported-feature details, because feature availability is firmware dependent.

### Programming Models

| Model | Tool | Use case |
| --- | --- | --- |
| IEC 61131-3 (ST, FBD, LD, SFC) | PLCnext Engineer | Classic machine logic, I/O configuration, visualization, task and data configuration |
| C++ | PLCnext CLI, Eclipse add-in, Visual Studio extension | High-performance algorithms, reuse of existing libraries, custom drivers |
| Simulink | PLCnext Target for Simulink | Model-based control and signal processing |
| IT-side languages (Python, C#, Go and others) | gRPC or OPC UA clients, containers | Analytics, cloud connectors, dashboards |
| Third-party runtimes | Apps from the PLCnext Store, for example Node-RED | Flow-based integration and edge logic |

#### Language Interoperability via GDS

```mermaid
flowchart LR
    A[IEC 61131-3 program<br/>writes Setpoint] --> G[(GDS)]
    G --> B[C++ program<br/>reads Setpoint<br/>computes Output]
    B --> G
    G --> C[OPC UA server]
    G --> D[HMI / Visualization]
    C --> E[External SCADA / Python client]
```

### C++ Development Workflow

#### Toolchain Elements

- **PLCnext Technology SDK**: a cross-compilation SDK per controller family and firmware release. It contains the compiler toolchain, sysroot, headers and libraries.
- **PLCnext CLI (`plcncli`)**: a command line tool to create projects, generate code and configuration, build and deploy.
- **IDE integration**: an Eclipse add-in or a Visual Studio extension.

The PLCnext toolchain is updated about twice a year, following the LTS release and the mid-year release. A recent toolchain can be used with controllers that still run earlier firmware, but the SDK used to build must match the target firmware generation.

#### Development Flow

```mermaid
flowchart TD
    A[Install SDK for target firmware] --> B[plcncli set target]
    B --> C[plcncli new acfproject]
    C --> D[plcncli new component / program]
    D --> E[Implement Execute and ports]
    E --> F[plcncli generate code / config]
    F --> G[plcncli build]
    G --> H[Deploy .pcwlx library and config to controller]
    H --> I[Assign program to task]
    I --> J[Restart runtime and verify in logs]
    J -->|issue| E
```

#### Example: Creating a Project from the Command Line

The commands below follow the general CLI structure. Option names can differ between CLI versions, so confirm with `plcncli --help`.

```bash
# Select the target (device type and firmware/SDK version)
plcncli set target --add --name AXCF2152 --version 2025.0

# Create a project, a component and a program
plcncli new acfproject --name MotorControl
cd MotorControl
plcncli new component --name MotorComponent --project MotorControl
plcncli new program --name SpeedProgram --component MotorComponent --project MotorControl

# Generate code and configuration files, then build
plcncli generate code
plcncli generate config
plcncli build
```

#### Example: A C++ Program with Ports

Ports are annotated with special comments. The code generator evaluates these annotations and registers the variables in the GDS. The following listing is a simplified sketch. Generated boilerplate differs between CLI versions.

```cpp
// SpeedProgram.hpp
#pragma once
#include "Arp/System/Core/Arp.h"
#include "Arp/Plc/Commons/Esm/ProgramBase.hpp"
#include "Arp/System/Commons/Logging.h"
#include "MotorComponent.hpp"

namespace MotorControl
{

using namespace Arp;
using namespace Arp::System::Commons::Diagnostics::Logging;
using namespace Arp::Plc::Commons::Esm;

//#program
//#component(MotorControl::MotorComponent)
class SpeedProgram : public ProgramBase, private Loggable<SpeedProgram>
{
public:
    SpeedProgram(MotorControl::MotorComponent& componentArg, const String& name);
    SpeedProgram(const SpeedProgram& arg) = delete;
    virtual ~SpeedProgram() = default;

    SpeedProgram& operator=(const SpeedProgram& arg) = delete;

    void Execute() override;

public: // Ports (exposed in the GDS)
    //#port
    //#attributes(Input)
    //#name(SpeedSetpoint)
    float32 speedSetpoint = 0.0f;

    //#port
    //#attributes(Output)
    //#name(SpeedCommand)
    float32 speedCommand = 0.0f;

    //#port
    //#attributes(Output|Retain)
    //#name(RunHours)
    float32 runHours = 0.0f;

private:
    MotorControl::MotorComponent& component;
    float32 filtered = 0.0f;
};

} // namespace MotorControl
```

```cpp
// SpeedProgram.cpp
#include "SpeedProgram.hpp"

namespace MotorControl
{

SpeedProgram::SpeedProgram(MotorControl::MotorComponent& componentArg, const String& name)
    : ProgramBase(name)
    , component(componentArg)
{
}

void SpeedProgram::Execute()
{
    // Runs once per task cycle. Keep it short, allocation-free and non-blocking.
    constexpr float32 alpha = 0.1f;                 // first-order low-pass coefficient
    filtered += alpha * (speedSetpoint - filtered);
    speedCommand = filtered;
    runHours += 0.01f / 3600.0f;                    // assumes a 10 ms task interval
}

} // namespace MotorControl
```

The filter implements the discrete first-order low-pass:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1})$$

where $x_k$ is the setpoint and $y_k$ the filtered command in cycle $k$.

**Key Points**

- Do not call blocking functions, allocate memory or write to files inside `Execute()`.
- Port data types must be supported by the PLCnext type system. Structured types require type metadata generation.
- The program must be assigned to a task (via PLCnext Engineer or a task configuration) to run.

### Deployment and On-Device Structure

#### Access Paths

| Path | Purpose |
| --- | --- |
| **Web-based Management (WBM)** | Browser UI for network settings, user management, firmware update, backup/restore, licenses and diagnostics. Newer firmware generations use WBM 2 with a role-based user model |
| **PLCnext Engineer** | Project transfer, online debugging, firmware update, task and I/O configuration |
| **SSH / SFTP** | Command line and file transfer for C++ deployment and diagnostics |
| **Device and Update Management (DaUM)** | Fleet-style firmware, project and software update management |

On current devices, a device-specific initial password is typically printed on the housing label. Change it during commissioning. [Inference] Exact default account behavior may vary with device and firmware release.

#### Typical File System Locations

These paths are commonly documented for PLCnext controllers. Verify them on your firmware release.

```text
/opt/plcnext/                    Base directory of the runtime
/opt/plcnext/projects/           Projects (Default for C++ projects, PCWE for PLCnext Engineer projects)
/opt/plcnext/config/             System and Plc configuration files
/opt/plcnext/logs/Output.log     Main runtime log
```

The runtime imports configuration files from both the Default and the PCWE project structures and merges them. Duplicate configurations are treated as configuration errors.

#### Example: Deploying and Verifying a C++ Library

```bash
# From the development host: copy the build artifacts
scp bin/AXCF2152_2025.0.x.x/Release/MotorControl.pcwlx admin@192.168.1.10:/opt/plcnext/projects/MotorControl/Libs/

# On the controller
ssh admin@192.168.1.10
sudo /etc/init.d/plcnext restart      # earlier firmware generations
tail -f /opt/plcnext/logs/Output.log
```

**Output** (illustrative)

```text
INFO  - Arp.System.Acf.AcfLoader - Library MotorControl loaded
INFO  - Arp.System.Acf.AcfLoader - Component MotorComponent created
INFO  - Arp.Plc.Esm.EsmManager - Program SpeedProgram added to task Cyclic10
```

**Note:** newer firmware generations (2025.x and later) changed parts of the underlying Linux system. [Inference] Service control commands and file locations may differ. Check the release-specific documentation.

### Communication Services

| Interface | Role on PLCnext Control |
| --- | --- |
| **PROFINET** | Controller and/or device roles, depending on device and configuration |
| **Axioline F** | Local I/O bus for modular I/O |
| **OPC UA** | Server for variables exposed from the GDS, client functionality (configurable via PLCnext Engineer in newer releases), and Publish/Subscribe (PubSub) in newer firmware generations |
| **MQTT** | Client for cloud/edge broker connections via apps or libraries |
| **gRPC** | Remote access to runtime data and services from many languages |
| **HTTP/HTTPS** | WBM and REST-style interfaces |

**OPC UA** is the vendor-neutral industrial communication standard that exposes typed variables as a browsable address space. A variable becomes accessible when its port carries the OPC attribute and OPC UA is enabled on the controller.

#### Example: Reading a Variable from Python via OPC UA

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.1.10:4840"
# Node ID format is device/project specific. Browse the address space to confirm.
NODE_ID = "ns=3;s=Arp.Plc.Eclr/MainInstance.SpeedCommand"

async def main():
    async with Client(url=URL) as client:
        node = client.get_node(NODE_ID)
        value = await node.read_value()
        print(f"SpeedCommand = {value}")

asyncio.run(main())
```

**Output** (illustrative)

```text
SpeedCommand = 42.5
```

### Containers and Apps

PLCnext Control devices support packaged **apps** from the PLCnext Store, and newer firmware releases document support for **OCI containers** on supported devices. Containers are intended for non-real-time workloads such as analytics, protocol converters and dashboards.

Design rules for containers on a controller:

- Limit container CPU and memory so the real-time tasks keep their budget.
- Keep container workloads off cores used for the cyclic control tasks where the platform allows it.
- Persist container data outside volatile storage only where necessary, to limit flash wear.
- Treat container images as part of the supply chain: scan, sign and version them.

```bash
# Illustrative resource-limited container start (runtime and flags depend on the device)
podman run -d --name edge-analytics --cpus=0.5 --memory=256m registry.example.com/analytics:1.2
```

### Security

PLCnext security follows the defense-in-depth model of **IEC 62443**, the industrial cybersecurity standard series.

| Measure | Description |
| --- | --- |
| Role-based access | WBM 2 and PLCnext Engineer use user roles that control rights such as firmware update, file write and variable overwrite |
| Change default credentials | Replace initial passwords and use individual accounts |
| Minimize services | Disable unused interfaces (SSH, OPC UA, web services) when not needed |
| OPC UA security | Use signed and encrypted security policies and user authentication, and avoid anonymous access in production |
| Network segmentation | Place the controller behind a firewall in a zone/conduit model |
| Updates | Apply firmware and app updates in a controlled process |
| Apps and configuration files | Treat installed apps and manually edited `.config` files as security-relevant |

A 2026 vendor advisory (CERT@VDE, VDE-2026-050, high severity) addresses PLCnext firmware security issues related to apps and configuration files. This shows that apps and configuration files belong in the hardening and update process. Review current advisories for your firmware version.

### Firmware Generations and Migration

Firmware releases follow a rhythm of an **LTS** release (for example 2024.0 LTS, 2026.0 LTS) plus interim releases (for example 2025.0, 2025.6, 2025.9).

| Topic | Guidance |
| --- | --- |
| Foundational OS changes | The 2025.x and 2026.x generations updated fundamental parts of the underlying Linux operating system and adapted the runtime to them |
| Existing C++ applications | Applications compiled with an SDK of firmware 2024.6 or earlier may need to be recompiled and revalidated |
| API changes | Some types or APIs were removed (for example, `Arp::sbyte` is no longer available in these generations) |
| Update path | Controllers on very old firmware (2019.0 LTS to 2021.9) should first update to 2022.0 LTS before moving to 2025.x/2026.x |
| Engineer version | Use a PLCnext Engineer version matching the firmware to use all new functions |
| Resource usage | RAM usage and CPU load may be higher than before depending on active services |
| Apps | Check that PLCnext Store apps have versions compatible with the newer firmware |

Recommended procedure:

1. Back up projects, licenses and configuration data.
2. Read the change notes of the target firmware.
3. Rebuild C++ libraries with the SDK matching the target firmware.
4. Update firmware, then re-test timing (task execution times, jitter) and communication.
5. Roll out to production devices in stages.

### Design Guidelines

**Timing**

- Assign short, deterministic logic to fast tasks and heavy computation to slower tasks.
- Measure maximum task execution time under worst-case load and keep it well below the task interval.
- Separate real-time and non-real-time work: logging, file I/O and cloud connectivity belong outside the cyclic path.

**Data**

- Use the GDS as the integration point. Avoid private side channels between programs that bypass task data consistency.
- Keep cross-task data exchange minimal and explicit.

**Software Quality**

- Version SDK, firmware and toolchain together in your build pipeline.
- Use a continuous integration build with the SDK in a container image for reproducible binaries.
- Unit-test algorithm code on a host PC (the same C++ source compiled natively) before deploying to the target.

**Maintenance**

- Monitor `Output.log`, CPU load and task statistics.
- Plan flash wear: avoid high-frequency file writes to internal flash.

### Platform Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| Real-time needs | What cycle times and jitter bounds are required, and have they been measured on the candidate hardware? |
| Language needs | Is IEC 61131-3 alone enough, or are C++, Simulink or IT-side languages required? |
| Fieldbus | Are PROFINET, EtherCAT, Axioline F or others required, and which devices provide them natively? |
| Lifecycle | What is the vendor's firmware support policy and update cadence? |
| Ecosystem | Are required third-party apps, runtimes or libraries available for the platform? |
| Security and compliance | Does the platform support the needed IEC 62443 measures and role models? |
| Skills | Does the team have Linux, C++ and IEC 61131-3 skills? |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| C++ library not loaded | Wrong SDK/firmware combination, missing configuration, ABI mismatch | Check `Output.log`, rebuild with the SDK matching the firmware, verify the library list in the ACF configuration |
| Program does not run | Not assigned to a task, or task not configured | Verify the task assignment and the generated ESM configuration |
| Task overruns | Execution time exceeds interval, higher-priority load, blocking calls | Measure execution time, remove blocking calls, lengthen the interval or split the work |
| Duplicate configuration error | The same configuration present in both Default and PCWE structures | Remove the duplicate |
| OPC UA variable not visible | Port lacks the OPC attribute or the server is disabled | Set the attribute, enable OPC UA, and browse with a UA client |
| Application broke after firmware update | Compiled with an older SDK | Rebuild with the new SDK and re-validate |
| SFTP/SSH denied | User role or service disabled | Check user roles and enabled services in WBM |
| High CPU load | Containers/apps competing with the runtime | Apply resource limits and review active services |

### Common Pitfalls

- Treating Linux as "just another PC": timing guarantees must be engineered and measured.
- Allocating memory or logging heavily inside cyclic code.
- Mixing SDK versions across firmware generations.
- Leaving default credentials, anonymous OPC UA access or unnecessary services enabled.
- Editing `.config` files manually without tracking them in version control.
- Assuming behavior is identical across firmware releases. Behavior, file locations and supported features vary by release and device, so confirm against the documentation for your exact firmware.

**Key Points**

- Linux based controllers run the control runtime on a general-purpose OS kernel, using real-time scheduling, memory locking and CPU isolation to reach deterministic behavior.
- PLCnext Technology provides a runtime on PLCnext Linux, centered on the ESM (task execution) and the GDS (shared typed process data).
- IEC 61131-3, C++ and Simulink programs coexist and exchange data through GDS ports.
- C++ development uses a firmware-matched SDK, the PLCnext CLI or an IDE extension, and deployment of libraries plus configuration files.
- Firmware generations 2025.x and 2026.x introduce changes to the Linux foundation, so applications must be rebuilt and validated.
- Security relies on role-based access, hardened services, secure OPC UA configuration and controlled updates.

**Conclusion**

Linux based controllers combine the determinism expected from PLCs with the flexibility of a modern operating system. PLCnext is a representative platform: it keeps IEC 61131-3 as the familiar machine-logic language, adds C++ and model-based development for performance-critical or reusable code, and offers containers and IT protocols for edge functions. Successful use depends on disciplined timing design, matching SDK/firmware/toolchain versions, and treating the controller as a networked computing device that needs security and lifecycle management.

**Related Topics**

- PREEMPT_RT tuning, CPU isolation and `cyclictest` benchmarking on target hardware
- PLCnext Engineer project structure, tasks and data lists
- PLCnext CLI and Visual Studio/Eclipse C++ development in depth
- gRPC API usage from Python, C# and Go
- OPC UA server configuration, security policies and PubSub
- PROFINET controller and device configuration on PLCnext
- PLCnext Store apps and OCI container deployment
- Device and Update Management (DaUM) for fleets
- IEC 62443 hardening of Linux based controllers
- CODESYS Control for Linux, ctrlX CORE and WAGO PFC200 comparison
- Virtual PLCs and containerized control in edge architectures
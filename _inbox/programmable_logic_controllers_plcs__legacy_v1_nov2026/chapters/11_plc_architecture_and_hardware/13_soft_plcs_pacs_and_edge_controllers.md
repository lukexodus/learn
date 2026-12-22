## Soft PLCs, PACs, and Edge Controllers


### Overview

Industrial control platforms have diverged from the classic fixed-function hardware PLC into several related families. A *Programmable Logic Controller (PLC)* is a ruggedized, deterministic, cyclic-scan industrial computer that reads inputs, executes a user program, and writes outputs. Three related platform families extend or reinterpret that model:

| Platform | One-Line Definition |
| --- | --- |
| **Soft PLC** | A PLC runtime implemented as software that runs on general-purpose or industrial PC hardware under a real-time-capable operating system or hypervisor |
| **Programmable Automation Controller (PAC)** | A modular, multi-discipline controller that combines logic, motion, process control, and often safety and data handling on one platform with a unified programming environment and tag database |
| **Edge Controller** | A controller that combines a real-time PLC runtime with a general-purpose computing domain (often Linux and containers) for data processing, protocol conversion, analytics, and IT/cloud connectivity at the machine or line level |

These categories overlap. Vendor marketing frequently blurs them, and the same product may be described as a PLC, a PAC, and an edge controller depending on the context. [Inference] Technical evaluation should focus on architecture, determinism, I/O, connectivity, and lifecycle rather than on the product label.

> Specifications, timing behavior, and feature availability vary by manufacturer, model, operating system version, and firmware or runtime version. Verify all values against current vendor documentation and validate timing on the target hardware.

### Why These Platforms Exist

Several forces drove the evolution beyond the fixed-function hardware PLC:

- **Convergence of control and IT:** Machines increasingly need databases, web services, MQTT publishing, and analytics next to real-time control.
- **Complex machines:** Multi-axis motion, vision, robotics, and process control benefit from a single platform and a single time base.
- **Commodity computing performance:** Multi-core x86 and ARM processors made software-based real-time control practical.
- **Software-defined automation:** Decoupling control logic from dedicated hardware supports virtualization, centralized management, and faster hardware refresh.
- **Open standards:** IEC 61131-3, OPC UA, MQTT, EtherCAT, PROFINET, and Time-Sensitive Networking (TSN) reduce dependence on a single vendor's closed stack.

### Comparison of Controller Platforms

| Attribute | Traditional Hardware PLC | Soft PLC | PAC | Edge Controller |
| --- | --- | --- | --- | --- |
| Runtime | Proprietary firmware on dedicated hardware | Software runtime on PC or industrial PC | Proprietary or open runtime on modular hardware | Real-time runtime plus general-purpose OS |
| Typical OS | Proprietary RTOS | RTOS, Linux with real-time patches, or Windows with a real-time extension | Proprietary RTOS or real-time Linux | Linux, with a real-time domain |
| Determinism | Very high, fixed by design | Depends on OS and configuration | High | High in the real-time domain, variable in the general-purpose domain |
| Programming | IEC 61131-3 (vendor variants) | IEC 61131-3, sometimes plus C/C++ and others | IEC 61131-3 plus motion, process, and safety libraries | IEC 61131-3 plus containers and high-level languages |
| Motion | Often via add-on modules | Software-based motion over fieldbus | Integrated | Integrated or via fieldbus |
| IT connectivity | Limited, via modules or gateways | Strong | Moderate to strong | Core design goal |
| Data handling | Basic | Moderate | Moderate | Strong, such as local historian, analytics, and AI inference |
| Hardware flexibility | Low | Very high | Moderate | Moderate |
| Cybersecurity burden | Lower attack surface | Higher, because OS patching is needed | Moderate | Higher, because of multiple services and containers |
| Typical use | Discrete machines, standard automation | Advanced motion, simulation, hardware-independent control | Complex machines, process, and plant-wide control | Smart machines, IIoT, data-heavy applications |

Representative platform examples exist in each family, such as CODESYS Control runtimes, Beckhoff TwinCAT, Bosch Rexroth ctrlX CORE, Phoenix Contact PLCnext Technology, WAGO edge controllers, Siemens SIMATIC software controllers and Industrial Edge, and Emerson PACSystems. Features differ by version, so confirm current capabilities with the vendor. [Inference]

### Soft PLCs

#### Definition and Architecture

A soft PLC executes the IEC 61131-3 program on a general-purpose processing platform instead of dedicated PLC hardware. The software stack typically has these layers:

1. **Hardware:** Industrial PC or embedded computer with multi-core CPU, memory, storage, and network interfaces.
2. **Real-time foundation:** An operating system or hypervisor configuration that guarantees bounded scheduling latency.
3. **Runtime:** The IEC 61131-3 execution engine, task scheduler, and tag or symbol database.
4. **Fieldbus and I/O drivers:** Master or controller stacks such as EtherCAT master, PROFINET controller, Modbus, or EtherNet/IP scanner.
5. **Services:** OPC UA server, web server, data logging, and engineering interface.
6. **Application:** User program, libraries, and configuration.

```mermaid
flowchart TB
    subgraph APP["Application Layer"]
        P1["IEC 61131-3 program: LD, FBD, ST, SFC"]
        P2["Libraries: motion, PID, communication"]
    end
    subgraph RT["Runtime Layer"]
        R1["Task scheduler: cyclic, event, freewheeling"]
        R2["Symbol and tag database"]
        R3["Services: OPC UA server, web, logging"]
    end
    subgraph IO["I/O and Fieldbus Layer"]
        I1["EtherCAT master"]
        I2["PROFINET controller"]
        I3["Modbus and EtherNet/IP"]
    end
    subgraph OS["Real-Time Foundation"]
        O1["RTOS, real-time Linux, or hypervisor partition"]
        O2["Isolated CPU cores and NIC drivers"]
    end
    subgraph HW["Hardware"]
        H1["Multi-core industrial PC"]
        H2["Network interfaces and storage"]
    end
    APP --> RT
    RT --> IO
    IO --> OS
    OS --> HW
```

#### Real-Time Approaches

The core engineering challenge is determinism. General-purpose operating systems are not designed for strict timing, so several approaches add it:

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Dedicated RTOS | Runtime runs directly on a real-time OS such as VxWorks or QNX | Mature determinism and safety heritage | Licensing cost, smaller driver ecosystem |
| Linux with PREEMPT_RT | Mainline Linux with the real-time preemption patch set | Open, large ecosystem, good latency with tuning | Requires careful tuning and driver selection |
| Dual-kernel or co-kernel | A real-time kernel runs alongside the general-purpose OS (for example, Xenomai-style designs) | Very low jitter for the real-time domain | More complex integration and maintenance |
| Windows with real-time extension | A real-time kernel or subsystem runs beside Windows | Familiar IT environment, strong HMI and tooling | OS patching, update, and reboot management |
| Hypervisor partitioning | Hypervisor assigns dedicated cores and devices to a real-time guest and a general-purpose guest | Strong isolation, consolidation | Hypervisor dependence, configuration complexity |
| Asymmetric multiprocessing (AMP) | A real-time core or microcontroller runs the control task while another core runs Linux | Excellent isolation | Inter-core communication design required |

#### Determinism and Jitter

*Latency* is the delay between the time a task should start and the time it actually starts. *Jitter* is the variation in that latency. For a periodic task with period $T$, the jitter is:

$$J = L_{max} - L_{min}$$

where $L_{max}$ and $L_{min}$ are the maximum and minimum observed activation latencies. Soft PLC qualification depends on the worst case rather than the average. An average latency of 10 µs is not meaningful if the maximum occasionally reaches 2 ms.

Typical sources of jitter on a PC-based platform:

- Power management (CPU C-states and frequency scaling)
- Simultaneous multithreading (hyper-threading) on shared cores
- System Management Interrupts (SMIs) from firmware
- Non-real-time device drivers, such as graphics and storage, with long interrupt handlers
- Cache and memory-bandwidth contention from other workloads
- Page faults, because real-time memory is not locked

Common tuning measures (illustrative, platform-dependent):

```bash
# Kernel boot parameters (GRUB) to isolate cores 2 and 3 for the real-time runtime
# isolcpus      : removes cores from the general scheduler
# nohz_full     : suppresses the periodic tick on those cores
# rcu_nocbs     : offloads RCU callbacks from those cores
GRUB_CMDLINE_LINUX="isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3"

# Measure scheduling latency on an isolated core for one hour
# -m mlockall, -S SMP threads, -p priority, -i interval in microseconds
# -h histogram up to 400 us, -D duration
cyclictest -m -S -p 95 -i 1000 -h 400 -D 1h
```

**Output** (illustrative values, not a benchmark)

```text
T: 0 (1234) P:95 I:1000 C:3600000 Min:   3 Act:   5 Avg:   6 Max:  48
T: 1 (1235) P:95 I:1000 C:3600000 Min:   3 Act:   4 Avg:   6 Max:  52
```

In this illustration, the maximum latency is 52 µs on a 1 ms cycle, which is 5.2% of the cycle. A common rule of thumb for motion applications is to keep worst-case jitter to roughly 10% of the cycle time or less. [Inference: acceptable jitter depends on the application, the fieldbus, and the drive.] Run measurements under realistic load, including network traffic, storage activity, and any co-resident applications.

#### Task Scheduling and CPU Budget

A soft PLC schedules multiple tasks with different periods and priorities. For a set of periodic tasks, CPU utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

where $C_i$ is the worst-case execution time and $T_i$ is the period of task $i$. For preemptive fixed-priority scheduling with rate-monotonic priority assignment (shorter period gets higher priority), a classic sufficient schedulability bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

This bound assumes independent periodic tasks with deadlines equal to periods and ignores operating system overhead, so it is a first-pass check and not a guarantee. PLC runtimes may implement their own scheduling rules, so verify against the vendor's task model.

**Example**

```python
# (name, C_ms: worst-case execution time, T_ms: period)
tasks = [
    ("Motion",         0.20,   1),
    ("Fast control",   0.60,   4),
    ("Main logic",     2.80,  10),
    ("Comms/Logging", 10.00, 100),
]

U = sum(c / t for _, c, t in tasks)
n = len(tasks)
rm_bound = n * (2 ** (1 / n) - 1)

print(f"Total utilization U = {U:.3f}")
print(f"RM bound (n={n})     = {rm_bound:.3f}")
print("Schedulable (sufficient test):", U <= rm_bound)
```

**Output**

```text
Total utilization U = 0.730
RM bound (n=4)     = 0.757
Schedulable (sufficient test): True
```

The margin is only 0.027. If the worst-case time of the main logic grows from 2.8 ms to 3.1 ms, utilization reaches 0.76 and exceeds the bound. That does not prove the system fails, but it means the simple test can no longer vouch for it and measurement or response-time analysis is needed.

#### Virtual PLCs and Containerized Runtimes

A *virtual PLC* runs the control runtime in a virtual machine or container, often on a server or edge cluster. This supports centralized management, snapshot and rollback, hardware consolidation, and software-defined automation. Considerations include:

- **Timing:** Virtualization adds scheduling layers. Hard real-time loops require CPU pinning, real-time scheduling classes, and verified latency, or a hypervisor that provides real-time partitions.
- **Network determinism:** Time-Sensitive Networking (IEEE 802.1 TSN standards) can bound latency and provide time synchronization over standard Ethernet. Availability depends on switch, NIC, and controller support.
- **Fault domains:** Consolidating many controllers on one host concentrates failure risk. Plan for host redundancy and failover.
- **Fit:** Virtual PLCs are most common for process control, batch, and applications with relaxed cycle times. Very fast motion loops are usually kept on dedicated or tightly partitioned hardware. [Inference]

The Open Process Automation Standard (O-PAS), developed under The Open Group, aims at an interoperable, vendor-neutral architecture of distributed control nodes for process industries. Its adoption varies by vendor and region. [Unverified]

#### Advantages and Limitations of Soft PLCs

| Advantages | Limitations |
| --- | --- |
| High processing power and memory | Determinism depends on correct OS configuration and validation |
| Hardware independence and fast refresh cycles | OS patching and updates add maintenance effort |
| Tight integration with IT software, databases, and vision | Larger cybersecurity attack surface |
| Strong simulation and test options on PC | Industrial PC lifecycle and OS support windows must be managed |
| Multi-language support (IEC 61131-3 plus C/C++ and others on some platforms) | Fewer customers are experienced in commissioning real-time PC systems |
| Easier virtualization and scaling | Safety certification is limited to specific certified runtimes. [Unverified: varies by vendor] |

### Programmable Automation Controllers (PACs)

#### Definition and Characteristics

The term *Programmable Automation Controller* was introduced by ARC Advisory Group in the early 2000s to describe controllers that go beyond traditional PLC capability. Commonly cited PAC characteristics include:

- A single platform that supports multiple disciplines, such as discrete logic, process control (PID and advanced regulatory control), motion, safety, and data handling.
- A single development environment and a unified tag database that avoids duplicate tag mapping between subsystems.
- Open and standards-based architecture, such as IEC 61131-3, OPC UA, and standard Ethernet-based networks.
- Modular, scalable hardware with high-performance multi-core CPUs and large memory.
- Integrated networking and data services, including embedded web, database, and OPC UA interfaces.
- Support for advanced options such as redundancy, hot-swap modules, and integrated safety.

[Inference] The distinction between a PLC and a PAC is partly marketing. A modern high-end PLC may satisfy all PAC characteristics.

#### PAC Architecture

```mermaid
flowchart LR
    ENG["Single engineering environment"] --> TAGS["Unified tag database"]
    TAGS --> LOGIC["Discrete logic tasks"]
    TAGS --> PROC["Process control: PID, cascade, ratio"]
    TAGS --> MOT["Motion control: axes, cams, gearing"]
    TAGS --> SAF["Safety logic, when certified"]
    LOGIC --> BP["Backplane or industrial Ethernet I/O"]
    PROC --> BP
    MOT --> BP
    SAF --> BP
    TAGS --> SVC["Services: OPC UA, web, data logging"]
    BP --> FIELD["Field devices: I/O, drives, instruments"]
```

#### PAC Capability Areas

| Capability | What It Provides | Selection Consideration |
| --- | --- | --- |
| Discrete control | Interlocks, sequencing, machine logic | Scan time and task model |
| Process control | PID loops, auto-tuning, advanced regulatory blocks, HART support | Loop count and loop update time |
| Motion control | Multi-axis coordination, electronic gearing, camming, interpolation | Axis count, minimum motion cycle, motion network |
| Safety | Safety-rated CPU and I/O for the target integrity level | Required SIL or PL and certified safety protocol |
| Redundancy | Hot-standby controllers, redundant networks and power | Switchover time and bumpless transfer |
| Data and connectivity | Embedded databases, OPC UA, web services | Security configuration and CPU load impact |

#### PAC Selection Considerations

- Confirm the vendor's tag model supports the planned structure (user-defined types, arrays, and symbolic addressing) without limits that will constrain the design.
- Verify the motion cycle time and the maximum number of synchronized axes at that cycle time, because published axis counts often assume a particular cycle time.
- Confirm that safety and standard logic can run in one CPU with proper segregation if an integrated safety CPU is planned.
- Check the engineering software licensing model and the cost of options such as motion, process, and redundancy.
- Check redundancy behavior: Are online edits supported while redundant? What is the switchover time? [Inference: behavior varies by vendor and version.]

### Edge Controllers

#### Definition and Positioning

An *edge controller* is a control device that combines deterministic machine control with general-purpose computing at the edge of the network, near the machine or process. The term *edge computing* here means processing data close to its source to reduce latency, bandwidth consumption, and dependence on cloud connectivity.

It helps to distinguish three device classes that are often confused:

| Device | Primary Function | Real-Time Control | Typical Use |
| --- | --- | --- | --- |
| Edge gateway | Protocol conversion and data forwarding | None or minimal | Bridging legacy devices to MQTT or OPC UA |
| Edge computer | Analytics, visualization, and application hosting | None | Data processing near the machine, with no control task |
| Edge controller | Real-time control plus data processing and connectivity | Yes | Smart machines needing control and edge applications in one device |

#### Dual-Domain Architecture

Most edge controllers separate a real-time domain from a general-purpose domain. The real-time domain runs the PLC runtime and fieldbus master. The general-purpose domain runs a standard Linux environment with containers or apps. Isolation can come from CPU core partitioning, a hypervisor, or separate processors, and a controlled interface (such as shared memory or a virtual network) connects the two domains.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Edge Controller Dual-Domain Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="470" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Edge Controller Dual-Domain Architecture (svg_diagram)</text>
<rect x="200" y="42" width="400" height="48" rx="8" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="400" y="64" text-anchor="middle" font-size="13" font-weight="bold" fill="#311b92">Enterprise and Cloud</text>
<text x="400" y="81" text-anchor="middle" font-size="11" fill="#1a1a1a">MES, historian, cloud IoT platform, fleet management</text>
<line x1="400" y1="90" x2="400" y2="128" stroke="#424242" stroke-width="2" />
<polygon points="400,134 394,122 406,122" fill="#424242" />
<text x="412" y="116" font-size="11" fill="#1a1a1a">OPC UA, MQTT (TLS)</text>
<rect x="30" y="136" width="740" height="236" rx="10" fill="#fafafa" stroke="#424242" stroke-width="2" />
<text x="400" y="156" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Edge Controller Hardware</text>
<rect x="48" y="168" width="330" height="190" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="213" y="188" text-anchor="middle" font-size="13" font-weight="bold" fill="#1b5e20">Real-Time Domain</text>
<rect x="68" y="200" width="290" height="36" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="213" y="223" text-anchor="middle" font-size="12" fill="#1a1a1a">PLC runtime (IEC 61131-3 tasks)</text>
<rect x="68" y="246" width="290" height="36" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="213" y="269" text-anchor="middle" font-size="12" fill="#1a1a1a">Motion and process control</text>
<rect x="68" y="292" width="290" height="36" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="213" y="315" text-anchor="middle" font-size="12" fill="#1a1a1a">Fieldbus master (EtherCAT, PROFINET, others)</text>
<text x="213" y="348" text-anchor="middle" font-size="11" fill="#1a1a1a">Isolated cores, bounded latency</text>
<rect x="422" y="168" width="330" height="190" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="587" y="188" text-anchor="middle" font-size="13" font-weight="bold" fill="#0d47a1">General-Purpose Domain (Linux)</text>
<rect x="442" y="200" width="290" height="36" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="587" y="223" text-anchor="middle" font-size="12" fill="#1a1a1a">Container runtime and app manager</text>
<rect x="442" y="246" width="290" height="36" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="587" y="269" text-anchor="middle" font-size="12" fill="#1a1a1a">MQTT / Sparkplug B bridge, OPC UA</text>
<rect x="442" y="292" width="290" height="36" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="587" y="315" text-anchor="middle" font-size="12" fill="#1a1a1a">Local historian, analytics, AI inference</text>
<text x="587" y="348" text-anchor="middle" font-size="11" fill="#1a1a1a">Best-effort scheduling</text>
<line x1="378" y1="263" x2="422" y2="263" stroke="#e65100" stroke-width="3" />
<polygon points="384,263 394,257 394,269" fill="#e65100" />
<polygon points="416,263 406,257 406,269" fill="#e65100" />
<text x="400" y="250" text-anchor="middle" font-size="10" fill="#e65100">Shared</text>
<text x="400" y="288" text-anchor="middle" font-size="10" fill="#e65100">memory</text>
<line x1="213" y1="372" x2="213" y2="408" stroke="#424242" stroke-width="2" />
<polygon points="213,414 207,402 219,402" fill="#424242" />
<text x="225" y="396" font-size="11" fill="#1a1a1a">EtherCAT, PROFINET, EtherNet/IP</text>
<rect x="130" y="416" width="540" height="40" rx="8" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="400" y="441" text-anchor="middle" font-size="13" fill="#1a1a1a">Field Level: remote I/O, drives, sensors, actuators</text>
</svg>

#### Core Edge Controller Functions

- **Protocol translation:** Convert between fieldbus or serial protocols and IT protocols such as OPC UA, MQTT, and REST.
- **Data pre-processing:** Filtering, deadband, aggregation, unit conversion, and contextualization (adding asset and timestamp metadata) before data leaves the machine.
- **Local storage and buffering:** Store-and-forward during network outages. A time-series database or historian can run in a container.
- **Analytics and AI inference:** Run condition monitoring, anomaly detection, or machine vision models locally. Model training generally remains off-device.
- **Application hosting:** Deploy third-party or custom applications in containers or vendor-specific apps.
- **Remote management:** Over-the-air updates for firmware, runtime, and applications, plus device health monitoring and configuration management.

#### Data Pipeline Protocols

| Protocol | Role | Notes |
| --- | --- | --- |
| OPC UA (IEC 62541) | Secure client/server and PubSub information modeling | Supports signing, encryption, and rich semantics through companion specifications |
| MQTT | Lightweight publish/subscribe transport to brokers | Quality of Service levels 0, 1, and 2. TLS recommended. |
| MQTT Sparkplug B | Defined topic namespace, payload, and state management on top of MQTT | Provides birth and death certificates for devices and nodes |
| REST / HTTPS | Web services integration | Common for MES and ERP integration |
| SQL connectivity | Direct database logging | Consider buffering and failure handling |

Sparkplug B topics follow this structure:

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>/[<device_id>]
```

Message types include `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, and `DCMD`. An example topic for line data from a packaging machine is:

```text
spBv1.0/PlantA/DDATA/Line3-EdgeNode/Filler01
```

#### Data Volume Sizing

Edge preprocessing is largely justified by bandwidth and storage. The raw data rate is:

$$R = N_{tags} \times f_{update} \times S_{msg}$$

where $N_{tags}$ is the number of tags, $f_{update}$ is the update frequency in Hz, and $S_{msg}$ is the average bytes per tag update including protocol overhead.

**Example**

- 5,000 tags, each updated at 1 Hz, with 50 bytes per update
- $R = 5000 \times 1 \times 50 = 250{,}000$ B/s, which is 250 kB/s or about 2 Mbit/s
- Daily volume: $250{,}000 \times 86{,}400 = 21.6$ GB per day
- With report-by-exception (deadband) that suppresses 90% of updates, the rate becomes 25 kB/s and the daily volume is about 2.16 GB

The 90% reduction is illustrative. Real reduction depends on signal behavior and deadband configuration.

#### Report-by-Exception in Structured Text

This function block publishes a value only when it changes by more than a deadband, or when a heartbeat timer expires. It reduces traffic and keeps the edge controller's data pipeline efficient.

```iecst
FUNCTION_BLOCK FB_CovPublish
VAR_INPUT
    rValue      : REAL;                 // Current process value
    rDeadband   : REAL := 0.5;          // Minimum change that triggers publish
    tHeartbeat  : TIME := T#30S;        // Maximum time between publishes
END_VAR
VAR_OUTPUT
    bPublish    : BOOL;                 // One-scan pulse: value should be published
    rPublished  : REAL;                 // Last published value
END_VAR
VAR
    rLast       : REAL;
    bInit       : BOOL;
    tonHb       : TON;
END_VAR

// Timer restarts after every publish pulse
tonHb(IN := NOT bPublish, PT := tHeartbeat);

IF (NOT bInit) OR (ABS(rValue - rLast) >= rDeadband) OR tonHb.Q THEN
    bPublish   := TRUE;
    rLast      := rValue;
    rPublished := rValue;
    bInit      := TRUE;
ELSE
    bPublish   := FALSE;
END_IF
END_FUNCTION_BLOCK
```

The `bPublish` output is a pulse that lasts one scan. The consumer (for example, an OPC UA or MQTT bridge task) should detect the rising edge and attach a timestamp. Keep the data-publication logic in a low-priority task so it cannot disturb the real-time control tasks.

#### Containerized Application Deployment

Edge controllers commonly host applications as containers. The following Compose file is an illustrative sketch of how a runtime or bridge application might be pinned to specific cores and given real-time scheduling permissions. Image names are placeholders, and the capabilities that a real PLC runtime container needs are vendor-specific. Some runtimes require additional privileges or host devices.

```yaml
services:
  plc-runtime:
    image: registry.example.com/plc/runtime:1.0.0   # placeholder image
    network_mode: host
    cpuset: "2,3"                # cores isolated from the general scheduler
    cap_add:
      - SYS_NICE                 # allow real-time scheduling policies
      - IPC_LOCK                 # allow locking memory
    ulimits:
      rtprio: 95                 # maximum real-time priority
      memlock: -1                # unlimited locked memory
    restart: unless-stopped
    volumes:
      - plc-data:/var/lib/plc

  mqtt-bridge:
    image: registry.example.com/edge/mqtt-bridge:2.3.1   # placeholder image
    cpuset: "0,1"                # general-purpose cores
    depends_on:
      - plc-runtime
    environment:
      BROKER_URL: "ssl://broker.example.com:8883"
      SPARKPLUG_GROUP: "PlantA"
    restart: unless-stopped

volumes:
  plc-data:
```

Operational practices for containerized edge applications:

- Pin image versions, never `latest`, and sign and verify images.
- Set CPU and memory limits so a faulty analytics container cannot starve the control runtime.
- Keep real-time and best-effort workloads on separate cores.
- Define restart policies, health checks, and a rollback procedure for failed updates.
- Maintain a software bill of materials (SBOM) for each deployed image.

### Commissioning Workflow

A generic sequence for bringing a soft PLC or edge controller into service:

1. **Define requirements:** Cycle times, jitter tolerance, I/O count, fieldbus protocols, edge applications, and cybersecurity requirements.
2. **Select and prepare hardware:** Choose the CPU, memory, and NICs that match the runtime's supported hardware list. Configure firmware settings such as disabling power-saving states, disabling SMT if recommended, and setting a fixed CPU frequency.
3. **Install the operating system and runtime:** Use the vendor-supported OS image and kernel version. Apply only qualified updates.
4. **Configure real-time isolation:** Isolate cores, assign interrupt affinity, and lock memory as the platform requires.
5. **Validate latency:** Run a latency measurement tool under realistic load for a long period and compare worst-case latency with the jitter budget.
6. **Configure the fieldbus:** Import device description files (GSDML, ESI, or EDS), scan the network, and assign cycle times.
7. **Commission the control application:** Download the program, set up tasks and priorities, and review task execution times.
8. **Deploy edge applications:** Install containers or apps, configure data models and topics, and test store-and-forward behavior by disconnecting the uplink.
9. **Harden security:** Disable unused services, set up accounts, certificates, and firewall rules.
10. **Back up and document:** Save the full configuration, OS image, and application versions. Record the baseline latency results.

### Cybersecurity Considerations

Soft PLCs and edge controllers combine control with general-purpose software, which widens the attack surface. The IEC 62443 series provides a framework for industrial automation cybersecurity. Practical measures include:

- **Segmentation:** Use separate network interfaces for the control network and the IT or cloud uplink, and place a firewall or industrial DMZ between them.
- **Patch management:** Establish a qualified patch process for the OS, runtime, and containers. Test patches against real-time performance because an update can alter latency.
- **Least privilege:** Run containers without root access when possible, restrict capabilities, and limit host device access.
- **Secure boot and signed updates:** Verify firmware and application signatures when supported.
- **Encrypted communication:** Enable TLS for MQTT and the OPC UA security policies. Manage certificates and their expiration.
- **Access control:** Use role-based access, disable default accounts, and log administrative actions.
- **Monitoring:** Forward security logs to a central system and watch for unexpected connections.

### Functional Safety Considerations

Functional safety standards such as IEC 61508, ISO 13849-1, and IEC 62061 require evidence of systematic capability and hardware fault tolerance. Standard soft PLC and edge runtimes are generally not safety-rated. Common approaches are:

- Use a separate safety controller or safety relay for safety functions and exchange only non-safety status with the soft PLC or edge controller.
- Use a certified safety runtime or safety module with a safety network protocol such as CIP Safety, PROFIsafe, or FSoE (Fail Safe over EtherCAT).
- Never place safety-related decisions in uncertified containers or general-purpose applications.

Certification scope is specific to a product, version, and configuration, so verify the certificate and its conditions of use. [Unverified: availability of safety-rated soft or virtual runtimes varies by vendor.]

### Selection Guidance

```mermaid
flowchart TD
    A["Start: define control and data requirements"] --> B{"Hard real-time cycle below 1 ms with strict jitter limits?"}
    B -- Yes --> C["Prefer dedicated hardware controller or PAC with proven motion platform"]
    B -- No --> D{"Need integrated motion, process, and safety on one platform?"}
    D -- Yes --> E["PAC or high-end modular controller"]
    D -- No --> F{"Need analytics, containers, or cloud connectivity at the machine?"}
    F -- Yes --> G["Edge controller with isolated real-time domain"]
    F -- No --> H{"Need hardware independence, virtualization, or very high compute?"}
    H -- Yes --> I["Soft PLC or virtual PLC on validated hardware"]
    H -- No --> J["Standard hardware PLC"]
    C --> K["Validate timing, safety, and lifecycle"]
    E --> K
    G --> K
    I --> K
    J --> K
```

| Requirement | Hardware PLC | Soft PLC | PAC | Edge Controller |
| --- | --- | --- | --- | --- |
| Simple discrete machine | Strong fit | Possible but unnecessary | Overkill | Overkill unless data features are needed |
| Multi-axis synchronized motion | Depends on model | Strong, with validated hardware | Strong fit | Strong, depending on model |
| Process control with many loops | Moderate | Strong fit | Strong fit | Moderate |
| Machine data to cloud or MES | Needs gateway | Good | Good | Strong fit |
| Local analytics or AI inference | Not suited | Possible | Limited | Strong fit |
| Safety-critical functions | Safety variants available | Needs certified runtime or separate safety unit | Safety variants available | Needs separate or certified safety |
| Minimal maintenance effort | Strong fit | Weaker | Moderate | Moderate |
| Hardware independence | Weak | Strong fit | Weak | Moderate |

### Typical Use Cases

| Use Case | Suitable Platform | Rationale |
| --- | --- | --- |
| Packaging machine with servo axes and vision | PAC or soft PLC with EtherCAT | Integrated motion and fast processing |
| Smart compressor with predictive maintenance | Edge controller | Local analytics and MQTT publishing next to control |
| Multi-line plant with centralized control servers | Virtual PLC with TSN or redundant hosts | Consolidation and lifecycle management |
| Water treatment plant | PAC with redundancy | Process control, redundancy, and long lifecycle |
| Machine builder with many sites | Edge controller | Remote fleet management and over-the-air updates |
| Test stand with heavy computation | Soft PLC on high-performance PC | Compute capacity and simulation tie-in |

### Lifecycle and Engineering Considerations

- **Hardware and OS lifecycle:** Industrial PCs and operating systems have support windows that may be shorter than the plant's life. Define a refresh and migration strategy early.
- **Portability:** Controllers using the same runtime family (such as CODESYS-based platforms) can share application code between vendors, but vendor-specific libraries and I/O configuration limit portability. [Inference]
- **IEC 61499:** An event-driven function block standard for distributed control. Open-source implementations such as Eclipse 4diac exist. Adoption in industry is limited compared with IEC 61131-3. [Inference]
- **Open-source soft PLCs:** Projects such as OpenPLC support learning and prototyping. Production use requires evaluating determinism, support, and certification needs.
- **Documentation and backup:** Keep the OS image, runtime version, container manifests, and configuration under version control to allow reproducible rebuilds.

### Common Pitfalls

- Treating a standard PC as automatically real-time without isolating cores, tuning firmware, and measuring latency.
- Measuring average latency rather than worst-case latency, and testing without realistic load.
- Running analytics or database workloads on the same cores as the control tasks.
- Installing operating system updates without re-validating real-time performance.
- Using a faster cycle time than the fieldbus, drives, or runtime can support, which raises CPU load and jitter.
- Ignoring industrial PC lifecycle and operating system end-of-support dates.
- Placing safety functions in uncertified software.
- Publishing every tag at high rate to the cloud without deadband, buffering, or bandwidth planning.
- Skipping network segmentation and exposing runtime and container management interfaces to the enterprise network.
- Assuming a PAC or edge controller label guarantees a feature, instead of verifying the specific capability and its limits.

### Key Points

- A soft PLC implements the PLC runtime in software on PC-class hardware. Its determinism comes from the real-time operating system or hypervisor configuration and must be validated by measuring worst-case latency and jitter.
- A PAC is a multi-discipline controller platform with a unified tag database and programming environment. The PAC label overlaps with high-end PLCs, so evaluate capabilities directly.
- An edge controller joins a real-time control domain to a general-purpose domain for containers, analytics, and IT/cloud connectivity.
- Task utilization and schedulability analysis supply a first estimate of CPU headroom, and measurement on the target hardware confirms it.
- Report-by-exception and local buffering reduce bandwidth and storage needs for edge data pipelines.
- Isolation (core pinning, hypervisor partitions, network segmentation) protects real-time control from best-effort workloads.
- Security and safety need explicit design. General-purpose software on a controller expands the attack surface, and standard runtimes are not automatically safety-rated.
- Timing, capacity, and feature claims vary by product, version, and configuration, so verify them against current vendor documentation.

### Conclusion

Soft PLCs, PACs, and edge controllers extend industrial control beyond fixed-function hardware by adding software flexibility, multi-discipline integration, and data processing close to the machine. The right choice depends on timing requirements, motion and safety needs, connectivity and analytics goals, and the organization's ability to maintain operating systems, containers, and security controls. Rigorous latency validation, clear separation of real-time and non-real-time workloads, disciplined patch and lifecycle management, and well-defined security and safety boundaries are the practices that make these platforms reliable in production.

### Related Topics

- Real-time operating systems, PREEMPT_RT tuning, and latency measurement
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- EtherCAT, PROFINET, and EtherNet/IP master and controller configuration
- OPC UA information modeling, PubSub, and security policies
- MQTT and Sparkplug B architecture for industrial data
- Containerization, orchestration, and over-the-air update strategies for edge devices
- Virtual PLCs, software-defined automation, and the Open Process Automation Standard
- Functional safety integration with standard controllers (SIL and PL)
- IEC 62443 cybersecurity for controllers and edge devices
- Motion control architecture and electronic gearing and camming
- IEC 61499 and distributed control design
- Edge AI inference and predictive maintenance deployment
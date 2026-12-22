## Virtual PLCs and Software Defined Automation


### Overview

A **virtual PLC (vPLC)** is a PLC runtime that runs as a portable software workload in a virtual machine (VM) or container instead of on a dedicated controller. **Software Defined Automation (SDA)** is the broader architectural approach. Control, motion, safety, visualization, and related functions become software that is decoupled from proprietary hardware and managed with IT and software-engineering practices.

The core principle of SDA is to treat control logic as code, and the vPLC is its most practical implementation. In SDA, control, motion, safety, and visualization functions are no longer tied to specific proprietary hardware. [mouser](https://automationresources.mouser.com/controllers/how-vplcs-are-changing-industrial-control-systems)[mouser](https://automationresources.mouser.com/iiot/how-vplcs-are-changing-industrial-control-systems)

The PLC's job does not change. It still reads inputs, executes logic, and writes outputs in a cyclic, deterministic manner. What changes is where the logic runs, how it is deployed, how it is scaled, and how it recovers from failure.

**Key Points**

- A vPLC runs the same kind of IEC 61131-3 or IEC 61499 application logic as a hardware PLC, but on shared, commodity or industrial compute.
- SDA separates the application (control logic) from the runtime, the compute platform, the network, and the I/O.
- Real-time determinism is the central engineering challenge. It depends on the real-time operating system (RTOS) or kernel, CPU isolation, the network, and time synchronization.
- Benefits include hardware independence, consolidation, version control and CI/CD, snapshot and rollback, simplified recovery, and easier simulation and digital twins.
- Risks include a larger blast radius per host, a larger cyber-attack surface, skill gaps, certification for safety, and the difficulty of keeping sub-millisecond loops deterministic.
- The realistic near-term pattern is selective scaling with hybrid architectures that combine conventional and virtualized automation, rather than wholesale replacement. [informa](https://omdia.tech.informa.com/blogs/2026/sep/software-defined-manufacturing-will-change-industrial-semiconductor-demand)

### Why Control Is Being Decoupled from Hardware

Traditional PLCs tightly couple hardware, firmware, runtime, and engineering tools within one vendor ecosystem. The industry is moving toward SDA for several reasons.

| Driver | Description |
| --- | --- |
| Vendor lock-in | Proprietary hardware, tools, and licensing make migration and multi-vendor integration expensive. |
| Hardware lifecycle | PLC hardware is built for long lifetimes and often uses older technology generations. Replacing obsolete controllers requires re-engineering and downtime. |
| IT/OT convergence | Plants adopt IT infrastructure (servers, virtualization, orchestration) and want automation to fit into it. |
| Compute density | Many logical controllers can be consolidated onto fewer physical machines. |
| Software practices | Git, code review, automated testing, and CI/CD are difficult to apply to monolithic IDE-centric toolchains. |
| Resilience | Failed hardware can be replaced by restarting the workload elsewhere. |
| Simulation and digital twins | A virtual controller can be connected to a simulated plant for virtual commissioning and regression testing. |
| Edge AI and analytics | Analytics can be co-located with control on the same platform. |

### Core Terminology

| Term | Definition |
| --- | --- |
| Soft PLC | A PLC runtime on general-purpose or industrial PC hardware. It is often tied to its host and local I/O. |
| Virtual PLC (vPLC) | A PLC runtime packaged as a VM or container. It can be placed, moved, cloned, and scaled by a management layer. Vendor usage of "soft" and "virtual" varies. |
| Software Defined Automation (SDA) | An architecture in which automation functions are software workloads on a shared, managed platform. |
| Software-Defined Manufacturing (SDM) | The extension of SDA to broader manufacturing operations. |
| Hypervisor | Software that creates and manages VMs (for example KVM, Hyper-V, ESXi, Xen). |
| Container | An isolated process group that shares the host kernel, using namespaces and cgroups. |
| Orchestrator | A system such as Kubernetes that schedules, monitors, and restarts workloads. |
| PREEMPT_RT | The real-time preemption configuration of the Linux kernel, used for low-latency scheduling. |
| TSN | Time-Sensitive Networking, a set of IEEE 802.1 standards that adds deterministic delivery to Ethernet. |
| PTP | Precision Time Protocol (IEEE 1588), used for sub-microsecond clock synchronization. |
| Fieldbus master | The component that cyclically exchanges process data with I/O devices (for example an EtherCAT or PROFINET IO controller). |
| Black channel | A safety communication principle in which the safety protocol detects errors regardless of the transport used. |

### Reference Architecture

SDA is organized into layers. Each layer can be sourced from different suppliers when open interfaces are used.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Software Defined Automation Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="520" fill="#ffffff" stroke="#bdbdbd" />
<text x="360" y="30" font-size="16" font-weight="bold" text-anchor="middle" fill="#212121">Software Defined Automation Reference Architecture (svg_diagram)</text>
<rect x="20" y="44" width="680" height="54" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="360" y="66" font-size="14" font-weight="bold" text-anchor="middle" fill="#0d47a1">Engineering and Lifecycle</text>
<text x="360" y="86" font-size="12" text-anchor="middle" fill="#212121">Git | CI/CD | Automated Tests | Digital Twin | Artifact Registry</text>
<rect x="20" y="106" width="680" height="54" rx="6" fill="#e8eaf6" stroke="#3949ab" />
<text x="360" y="128" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a237e">Orchestration and Management</text>
<text x="360" y="148" font-size="12" text-anchor="middle" fill="#212121">Kubernetes or Edge Management | GitOps | Monitoring | Failover Control</text>
<rect x="20" y="168" width="680" height="82" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="360" y="188" font-size="14" font-weight="bold" text-anchor="middle" fill="#1b5e20">Control and Edge Workloads</text>
<rect x="30" y="198" width="120" height="40" rx="4" fill="#ffffff" stroke="#2e7d32" />
<text x="90" y="222" font-size="12" text-anchor="middle" fill="#212121">vPLC A</text>
<rect x="160" y="198" width="120" height="40" rx="4" fill="#ffffff" stroke="#2e7d32" />
<text x="220" y="222" font-size="12" text-anchor="middle" fill="#212121">vPLC B</text>
<rect x="290" y="198" width="120" height="40" rx="4" fill="#ffffff" stroke="#2e7d32" />
<text x="350" y="222" font-size="12" text-anchor="middle" fill="#212121">Safety vPLC</text>
<rect x="420" y="198" width="120" height="40" rx="4" fill="#ffffff" stroke="#2e7d32" />
<text x="480" y="222" font-size="12" text-anchor="middle" fill="#212121">HMI / SCADA</text>
<rect x="550" y="198" width="120" height="40" rx="4" fill="#ffffff" stroke="#2e7d32" />
<text x="610" y="222" font-size="12" text-anchor="middle" fill="#212121">Analytics / AI</text>
<rect x="20" y="258" width="680" height="54" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="360" y="280" font-size="14" font-weight="bold" text-anchor="middle" fill="#e65100">Virtualization Layer</text>
<text x="360" y="300" font-size="12" text-anchor="middle" fill="#212121">Hypervisor or Container Runtime on Real-Time Linux or RTOS</text>
<rect x="20" y="320" width="680" height="54" rx="6" fill="#fce4ec" stroke="#ad1457" />
<text x="360" y="342" font-size="14" font-weight="bold" text-anchor="middle" fill="#880e4f">Compute Platform</text>
<text x="360" y="362" font-size="12" text-anchor="middle" fill="#212121">Industrial Edge Server | Industrial PC | Plant Data Center Node</text>
<rect x="20" y="382" width="680" height="54" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="360" y="404" font-size="14" font-weight="bold" text-anchor="middle" fill="#4a148c">Deterministic Network</text>
<text x="360" y="424" font-size="12" text-anchor="middle" fill="#212121">TSN | EtherCAT | PROFINET | OPC UA FX | PTP Time Sync</text>
<rect x="20" y="444" width="680" height="54" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="360" y="466" font-size="14" font-weight="bold" text-anchor="middle" fill="#263238">Field Layer</text>
<text x="360" y="486" font-size="12" text-anchor="middle" fill="#212121">Remote I/O | Drives | Sensors | Actuators | Safety I/O</text>
<rect x="708" y="44" width="36" height="454" rx="6" fill="#ffebee" stroke="#c62828" />
<text transform="translate(731,271) rotate(-90)" font-size="12" font-weight="bold" text-anchor="middle" fill="#b71c1c">Security: IEC 62443 Zones and Conduits</text>
</svg>

**Key Points**

- The orchestration layer adds capabilities hardware PLCs lack: automated placement, health checks, restart, and fleet-wide updates.
- The deterministic network and field layers remain physical. SDA does not remove the need for I/O hardware.
- Security spans every layer rather than sitting in one.

### Soft PLC Versus Virtual PLC Versus Hardware PLC

| Aspect | Hardware PLC | Soft PLC on IPC | Virtual PLC (VM/container) |
| --- | --- | --- | --- |
| Hardware binding | Tight, vendor-specific | Tied to one PC | Hardware-independent (within platform limits) |
| Scaling | Add a controller | Add a PC | Add an instance on available capacity |
| Failover | Redundant CPU pairs or manual swap | Often manual | Orchestrated restart or standby |
| Lifecycle tooling | Vendor IDE | Vendor IDE | Vendor IDE plus Git/CI/CD/GitOps |
| Real-time headroom | Highest, purpose-built | High with RT tuning | Depends on tuning and isolation |
| I/O attachment | Backplane or integrated fieldbus | Local NIC or cards | Often network-attached remote I/O |
| Typical risk | Obsolescence | Host-specific maintenance | Platform complexity, shared failure domain |

### Virtualization Technologies for Control Workloads

#### Hypervisor-Based Deployment

Hypervisor-based deployment is mature. A hypervisor layer creates and manages one or more separate virtual machines on a single physical server. For control workloads, the relevant techniques are: [mouser](https://automationresources.mouser.com/controllers/how-vplcs-are-changing-industrial-control-systems)

- **CPU pinning and isolation**: dedicate physical cores to the vPLC VM and keep other workloads off them.
- **NUMA awareness**: keep CPU, memory, and NIC on the same NUMA node.
- **PCI passthrough or SR-IOV**: give the VM direct access to a NIC to bypass the virtual switch for fieldbus traffic.
- **Hugepages and memory locking**: avoid page faults and TLB misses during the cycle.
- **Power-state control**: limit deep C-states and frequency scaling to reduce wake-up latency.

#### Container-Based Deployment

Containers share the host kernel instead of running a full guest OS per application, so they are lightweight. This matters for controllers with limited compute resources and helps maintain real-time performance. [issuu](https://issuu.com/westwick-farrowmedia/docs/process_technology_feb_mar_2026/24)

Containers use Linux namespaces for isolation and cgroups for CPU and memory limits. Real-time use typically requires:

- A host kernel with PREEMPT_RT (mainline since Linux 6.12) or a vendor real-time kernel.
- CPU set assignment, so cores are exclusive to the container.
- Capability to set real-time priority (for example `CAP_SYS_NICE`) and lock memory (`IPC_LOCK`).
- A secondary network interface (macvlan, ipvlan, or SR-IOV virtual function) for fieldbus or TSN traffic.

#### Kubernetes at the Edge

Orchestrators add health checks, rolling updates, and rescheduling. Features relevant to control:

- **Static CPU Manager policy**: gives Guaranteed-QoS pods exclusive cores.
- **Topology Manager**: aligns CPU, memory, and devices to the same NUMA node.
- **Multus CNI**: attaches additional network interfaces to pods for field networks.
- **Node labels, taints, and affinity**: restrict vPLC pods to real-time-capable nodes.
- **Lightweight distributions** (for example k3s, k0s, MicroShift): reduce the footprint at the edge.

#### Mixed-Criticality Partitioning

Static partitioning hypervisors (for example Jailhouse, Xen, ACRN) allow a hard real-time partition and a general-purpose partition on one machine. Support and maturity depend on the platform and vendor.

#### Beckhoff and CODESYS Container Approaches

TwinCAT for Linux lets TwinCAT run on Linux and be distributed as containers. Individual TwinCAT applications can be split across several containers, and ADS-over-MQTT supports cross-network communication. The PLC runtime and TwinCAT functions in container form can run on the controller locally or in a data center. [beckhoff](https://www.beckhoff.com/sl-si/products/automation/virtual-plc/)[beckhoff](https://www.beckhoff.com/en-nz/products/automation/virtual-plc/)

### Determinism and Real-Time Performance

A hardware PLC achieves determinism through a dedicated scan engine. A vPLC mimics the predictable scan-cycle behavior through software scheduling. Determinism therefore depends on the whole platform. [mouser](https://automationresources.mouser.com/controllers/how-vplcs-are-changing-industrial-control-systems)

#### Latency Budget

The end-to-end loop latency from sensing to actuation is the sum of its components:

$$T_{loop} = T_{sample} + T_{net,in} + T_{sched} + T_{exec} + T_{net,out} + T_{actuate}$$

The requirement is that the worst case must not exceed the process deadline:

$$T_{loop}^{max} \le T_{deadline}$$

Cycle jitter, the deviation from the nominal period over $k$ cycles, is:

$$J_{cycle} = \max_k \left| (t_{k+1} - t_k) - T_{cycle} \right|$$

Per-task CPU utilization is:

$$U = \frac{C}{T}$$

where $C$ is worst-case execution time and $T$ is the period.

**Example**

A vPLC runs a 1 ms cycle with $C = 300\ \mu s$ worst-case execution, so $U = 0.30$. If scheduling latency reaches $80\ \mu s$ in the worst case, the cycle still completes within budget. If a platform fault pushes latency to 800 µs, the cycle can overrun. The tuning goal is to bound that worst case, not just improve the average.

#### Sources of Latency and Jitter

| Source | Mitigation |
| --- | --- |
| Scheduler preemption by other tasks | `SCHED_FIFO` priority, `isolcpus`, exclusive cpusets |
| Interrupts on real-time cores | `irqaffinity`, move IRQs to housekeeping cores |
| Timer ticks | `nohz_full`, `rcu_nocbs` |
| Deep CPU sleep states | Limit C-states, disable frequency scaling for control cores |
| Simultaneous multithreading (SMT) | Disable SMT or avoid sharing sibling threads |
| Cache and memory-bandwidth contention | Cache partitioning where supported, avoid noisy neighbors |
| Page faults | `mlockall`, hugepages |
| VM exits and virtual switching | Passthrough, SR-IOV, or container networking with macvlan |
| Network queuing | TSN scheduled traffic, VLAN priority, dedicated field NICs |
| System management interrupts (SMI) | Server-class firmware tuning, hardware validated for RT |
| Clock drift between nodes | PTP (IEEE 1588 or 802.1AS) |

#### Placement Guidance by Cycle Time

Process applications suit cloud-based control because time-sensitive requirements are rare, whereas manufacturing generally needs update rates near one millisecond and normally uses local control. The following decision flow is indicative [Inference]. Actual limits depend on the product, hardware, tuning, and application. [processonline](https://www.processonline.com.au/content/factory-automation/article/virtual-plcs-a-big-step-forward--1022765745)

```mermaid
flowchart TD
    S["Control loop requirement"] --> Q1{"Cycle time under 1 ms or hard motion synchronization?"}
    Q1 -- "Yes" --> P1["Dedicated real-time controller or tightly tuned local IPC with local fieldbus master"]
    Q1 -- "No" --> Q2{"Cycle time roughly 1 ms to 20 ms?"}
    Q2 -- "Yes" --> P2["Edge vPLC on tuned real-time host with local I/O master or TSN"]
    Q2 -- "No" --> Q3{"Cycle time above 100 ms and network tolerant?"}
    Q3 -- "Yes" --> P3["Plant data center or cloud vPLC"]
    Q3 -- "No" --> P4["Plant-level virtualized server with redundancy"]
```

### I/O Connectivity for Virtual PLCs

A vPLC has no backplane. Its connection to field devices is a design decision.

| Approach | Typical Use | Determinism | Notes |
| --- | --- | --- | --- |
| NIC passthrough or SR-IOV with local fieldbus master (EtherCAT, PROFINET IO controller) | Machine and line control | High if host is tuned | Ties the vPLC to a host that has the physical NIC. |
| Remote fieldbus master or coupler over switched IP or TSN | Centralized control with distributed I/O | Depends on network | Separates compute from I/O placement. |
| OPC UA client/server | Supervisory control, soft real-time | Low to moderate | Not intended for hard real-time loops. |
| OPC UA PubSub over UDP or TSN | Controller-to-controller, deterministic data exchange | Moderate to high with TSN | Requires TSN-capable infrastructure. |
| OPC UA FX (Field eXchange) | Standardized controller-to-controller and controller-to-device communication | Aims at deterministic exchange via TSN | Maturity and device support vary. |
| MQTT / Sparkplug B | Telemetry and event data | Not real-time | Good for IT integration. |
| Modbus TCP | Legacy devices | Polling-based | Simple but limited. |

Beckhoff's EK1000 EtherCAT coupler allows EtherCAT communication over switched Ethernet and TSN networks, and its EtherCAT Open Mode works over layer 2 or UDP. This lets I/O terminals connect to standard networks, so the controller and I/O no longer need to sit in one cabinet. [beckhoff](https://beckhoff.com/da-dk/products/automation/virtual-plc)[beckhoff](https://www.beckhoff.com/en-ca/products/automation/virtual-plc/)

**Key Points**

- Decide early whether I/O is local to the compute node or network-attached. This choice drives latency, failover design, and which hosts can run a given vPLC.
- If a vPLC can move between hosts, any directly attached NIC or card becomes a constraint on mobility.

### Vendor and Ecosystem Landscape

- **Siemens SIMATIC S7-1500V**: Brings S7-1500 functionality into Industrial Edge. It is downloaded as an Edge app from the marketplace and deployed through Industrial Edge Management, and the number of instances can be adjusted to demand. [siemens](https://siemens.com/virtual-plc)
- **CODESYS**: Offers CODESYS Virtual Control SL for hardware independence, CODESYS Virtual Safe Control SL for safety applications, and an MCP server for the CODESYS Development System to support AI-assisted engineering. [embeddedcomputing](https://embeddedcomputing.com/application/industrial/automation-robotics/automate-2026-codesys-to-demonstrate-virtual-control-software-defined-automation-and-ai-powered-solutions)
- **Beckhoff TwinCAT for Linux**: Runs the TwinCAT runtime on Linux with container distribution, combined with EtherCAT and TSN-capable I/O coupling.
- **Other vendors**: Several suppliers (for example Schneider Electric with IEC 61499-based EcoStruxure Automation Expert, Bosch Rexroth ctrlX, Phoenix Contact PLCnext) offer software-defined or virtualized controller options. Availability, feature scope, and real-time capability vary, so verify against current vendor documentation.
- **Open-source and open standards**: OpenPLC, Eclipse 4diac (IEC 61499 runtime), and the Open Process Automation (O-PAS) standard from The Open Group aim at interoperable, vendor-neutral control for process industries.

Siemens, Beckhoff, and CODESYS are among the suppliers bringing virtual PLC products to market, and the products are still early in development. [automationworld](https://www.automationworld.com/control/article/55360394/control-system-integrators-association-csia-virtual-plcs-explained-why-manufacturers-are-revisiting-their-approach-to-controllers)

### IEC 61499 and Application Portability

IEC 61131-3 programs (Structured Text, Ladder, Function Block Diagram, Sequential Function Chart, Instruction List) are portable in concept but often depend on vendor libraries and I/O mappings. **IEC 61499** defines an event-driven function block model designed for distributed, hardware-independent applications, so one application can be mapped to different devices or virtual runtimes. **PLCopen XML** (IEC 61131-10) supports exchange of IEC 61131-3 projects between tools.

**Key Points**

- Portability is strongest when application logic is separated from hardware-specific I/O mapping.
- Vendor function-block libraries and motion or safety extensions often limit practical portability.

### Redundancy, High Availability, and Failover

Because a virtual PLC is software, the system can detect a failure and automatically restart the control instance on another available computing resource using the latest version. The levels of availability differ. [automationworld](https://www.automationworld.com/control/article/55360394/control-system-integrators-association-csia-virtual-plcs-explained-why-manufacturers-are-revisiting-their-approach-to-controllers)

| Strategy | Recovery Time | Notes |
| --- | --- | --- |
| Cold restart on another node | Seconds to minutes | Process state may be lost. Suited to slow processes. |
| Warm standby | Seconds | Standby is pre-started but not synchronized every cycle. |
| Hot standby with state synchronization | Milliseconds to low seconds | Needs bumpless transfer logic and a synchronization link. |
| Fault-tolerant execution | Near zero | Vendor-specific and platform-dependent. |

#### Availability Math

$$A = \frac{MTBF}{MTBF + MTTR}$$

For $n$ independent redundant nodes with instantaneous failover:

$$A_{sys} = 1 - (1 - A)^n$$

**Example**

A node with $A = 0.999$ gives $A_{sys} = 0.999999$ for two independent nodes. This assumes independent failures and instantaneous failover. In practice, common-mode failures (shared power, shared network, a shared software bug) and failover time reduce the real figure. If a node fails once per year, a 60 s restart means about 60 s of annual control downtime, while a 100 ms hot-standby switchover means about 0.1 s.

#### Failover Flow

```mermaid
flowchart TD
    A["Health monitor detects heartbeat or watchdog miss"] --> B{"Failure confirmed by quorum?"}
    B -- "No" --> A
    B -- "Yes" --> C["Fence failed node: power off or isolate network"]
    C --> D["Field devices detect loss of controller and drive outputs to configured safe state"]
    C --> E["Orchestrator schedules vPLC on standby node"]
    E --> F["Load validated image and retained data"]
    F --> G["Re-establish I/O connections and time sync"]
    G --> H{"Startup checks pass?"}
    H -- "No" --> I["Raise alarm and request manual intervention"]
    H -- "Yes" --> J["Resume cyclic execution"]
```

**Key Points**

- Fencing prevents split-brain, where two instances drive the same outputs.
- Field device watchdog timeouts must be compared against failover time. If recovery takes longer than the watchdog, outputs go to their configured fail-safe state during the gap.
- Retained variables and process state need persistent, replicated storage.

### Functional Safety

Safety functions must meet IEC 61508 (SIL), ISO 13849 (PL), and related standards, and they require certified products. Software-defined automation solutions must obtain certification, and Audi has started this process with Siemens for the first safety-certified virtual PLC. CODESYS has also introduced a Virtual Safe Control SL for safety applications. [cisco](https://www.cisco.com/c/dam/en_us/solutions/industries/manufacturing/arc-white-paper.pdf)[embeddedcomputing](https://embeddedcomputing.com/application/industrial/automation-robotics/automate-2026-codesys-to-demonstrate-virtual-control-software-defined-automation-and-ai-powered-solutions)

Common architectural patterns:

- Keep safety on certified safety controllers or safe I/O, with the vPLC exchanging data via black-channel protocols (PROFIsafe, CIP Safety, FSoE).
- Use a certified safety vPLC only within the platform constraints in its safety manual (approved hypervisor, hardware, configuration).
- Never place safety functions in standard logic.

### Cybersecurity

SDA widens the attack surface through hypervisors, orchestrators, container registries, and remote management. It also adds capabilities for rapid patching and rebuilds. If a virtual control system is compromised, it can be shut down and replaced with a newly deployed virtual machine. [cisco](https://www.cisco.com/c/en/us/solutions/collateral/industries/manufacturing/imp-eff-industrial-auto-control-virtual-so.html)

Recommended practices:

- Segment networks into **zones and conduits** according to IEC 62443.
- Use minimal, signed container images with a software bill of materials (SBOM).
- Enforce role-based access control, multi-factor authentication, and audited change.
- Enable secure boot and measured boot with TPM where supported.
- Use OPC UA security modes (Sign and Encrypt) with managed X.509 certificates.
- Apply Kubernetes network policies and microsegmentation between workloads.
- Maintain immutable, tested backups of VM images, configurations, and retained data.
- Plan patching of the hypervisor, host OS, and runtime within validated maintenance windows.
- Review regulations that affect product and operator duties, such as NIS2 and the EU Cyber Resilience Act, for the relevant region.

### Engineering Lifecycle and DevOps for Control

A virtual PLC image can be snapshotted, cloned, rolled back, and diffed, and it can run alongside a digital twin of the process to run regression suites before code reaches a live line. Virtual replicas of production systems can also be used to test new software and configurations. [dev](https://dev.to/susiloharjo/the-factory-finally-gets-a-kernel-software-defined-automation-and-the-end-of-the-plc-monolith-5ebk)[cisco](https://www.cisco.com/c/en/us/solutions/collateral/industries/manufacturing/imp-eff-industrial-auto-control-virtual-so.html)

```mermaid
flowchart LR
    A["Commit to Git"] --> B["Static analysis and lint"]
    B --> C["Build application and runtime image"]
    C --> D["Unit tests on virtual runtime"]
    D --> E["Simulation in the loop with digital twin"]
    E --> F["Sign and publish to registry"]
    F --> G["Approval gate: management of change"]
    G --> H["Deploy to shadow or staging vPLC"]
    H --> I["Production rollout with rollback plan"]
```

Notes on applying CI/CD to control:

- Canary releases are not directly transferable. Two controllers cannot both drive the same outputs, so use shadow mode (the new instance reads inputs and compares computed outputs without driving them).
- Regulated industries need validation evidence and electronic records (for example GAMP 5, 21 CFR Part 11 contexts).
- Configuration as code (Ansible, Terraform, GitOps controllers) makes platform builds reproducible.

#### Observability Metrics

- Cycle time, cycle overruns, and execution-time distribution
- Scheduling latency (for example from `cyclictest`) and CPU steal time
- PTP offset and path delay
- Network packet loss, queue depth, and VLAN/TSN statistics
- Container restarts, node health, and memory pressure
- Fieldbus diagnostics (lost frames, working counter errors, watchdog events)

### Deployment Topologies

| Topology | Location | Latency | Typical Use |
| --- | --- | --- | --- |
| On-machine edge | Inside the machine cabinet | Lowest | Machine control, motion |
| Line or cell edge server | Production hall | Low | Line coordination, discrete manufacturing |
| Plant data center | Server room on site | Moderate | Batch, utilities, supervisory control |
| Cloud | Remote data center | Highest and variable | Process control with slow dynamics, simulation, test |

Beckhoff notes that a virtual PLC implementation can extend to the local data center, so certain control, simulation, or test tasks can move off the machine's control PC. [beckhoff](https://www.beckhoff.com/en-en/products/automation/virtual-plc/)

### Capacity Planning and Consolidation

For vPLCs that each get dedicated cores:

$$N_{vPLC} \le \left\lfloor \frac{N_{cores,iso}}{n_{cores/vPLC}} \right\rfloor$$

For several periodic tasks sharing one core under rate-monotonic scheduling, a sufficient utilization bound is:

$$U \le n \left( 2^{1/n} - 1 \right)$$

which tends to about 0.693 as the number of tasks $n$ grows. Real systems also reserve headroom for diagnostics, communication, and platform overhead.

**Example**

A 16-core server reserves 4 cores for the host and management. That leaves 12 isolated cores. If each vPLC needs one dedicated core, at most 12 vPLCs fit. The count is limited by core count, I/O NIC ports, memory bandwidth, and failure-domain policy. Planning for failover reduces this further. If the cluster must tolerate the loss of one of three such servers, the working load must fit on the remaining two, so at most 24 of the 36 isolated cores should be in normal use.

### Migration Strategy

1. **Assess**: inventory controllers, classify loops by cycle time, criticality, safety involvement, and I/O type.
2. **Select pilots**: start with non-critical, slower processes or new lines, not safety-critical motion.
3. **Build the platform**: compute, network (including time sync), orchestration, security, backup.
4. **Port and test**: separate logic from I/O mapping, run simulation in the loop, and validate timing.
5. **Run in parallel or shadow**: compare vPLC outputs with the existing controller.
6. **Cut over with rollback**: schedule downtime, keep the hardware controller available for fallback.
7. **Operate and improve**: monitor, patch, and refine capacity.

Expect hybrid environments to persist for years, with hardware PLCs for demanding loops and vPLCs where the economics and tolerance fit.

### Practical Examples

#### Real-Time Host Tuning (Linux)

The values here are illustrative for a 16-core host where cores 4-15 are reserved for control. Parameters and results vary by hardware, firmware, and kernel version, so validate on the target system.

**Example**

```bash
# /etc/default/grub (excerpt)
GRUB_CMDLINE_LINUX="isolcpus=nohz,domain,managed_irq,4-15 nohz_full=4-15 rcu_nocbs=4-15 irqaffinity=0-3 intel_pstate=disable processor.max_cstate=1 intel_idle.max_cstate=1"

sudo update-grub && sudo reboot

# Verify isolation and kernel type
cat /sys/devices/system/cpu/isolated
uname -a

# Measure scheduling latency for one hour on the isolated cores
sudo cyclictest --mlockall --priority=95 --interval=1000 --distance=0 \
  --threads=12 --affinity=4-15 --duration=1h --quiet
```

**Output**

The following is illustrative, not measured:

```text
T: 0 ( 2301) P:95 I:1000 C:3600000 Min:      3 Act:    5 Avg:    6 Max:      28
T: 1 ( 2302) P:95 I:1000 C:3600000 Min:      3 Act:    5 Avg:    6 Max:      31
...
```

Values are in microseconds. The maximum matters most. A host whose worst-case latency is far below the control cycle has the margin to host that cycle reliably.

#### Container Deployment with Docker Compose

The image name is a placeholder. Use your runtime vendor's image and documentation.

**Example**

```yaml
services:
  vplc-line1:
    image: registry.example.com/plc/vplc-runtime:1.4.2
    container_name: vplc-line1
    restart: unless-stopped
    cpuset: "4-5"
    mem_limit: 2g
    cap_add:
      - SYS_NICE
      - IPC_LOCK
    ulimits:
      rtprio: 95
      memlock: -1
    environment:
      PLC_CYCLE_TIME_US: "1000"
    volumes:
      - ./projects/line1:/opt/plc/project:ro
      - vplc-line1-retain:/opt/plc/retain
    networks:
      fieldnet:
        ipv4_address: 192.168.10.21
    healthcheck:
      test: ["CMD", "/opt/plc/bin/healthcheck"]
      interval: 2s
      timeout: 1s
      retries: 3

networks:
  fieldnet:
    driver: macvlan
    driver_opts:
      parent: enp3s0
    ipam:
      config:
        - subnet: 192.168.10.0/24

volumes:
  vplc-line1-retain:
```

Real-time scheduling inside containers depends on the kernel configuration, cgroup version, and runtime. Granting `SYS_NICE` and `IPC_LOCK` also widens the container's privileges, so weigh this against the least-privilege policy.

#### Kubernetes Deployment

**Example**

```yaml
# kubelet configuration (excerpt) on real-time nodes
apiVersion: kubelet.config.k8s.io/v1beta1
kind: KubeletConfiguration
cpuManagerPolicy: static
topologyManagerPolicy: single-numa-node
reservedSystemCPUs: "0-3"
```

```yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: vplc-line1
  namespace: automation
spec:
  serviceName: vplc-line1
  replicas: 1
  selector:
    matchLabels:
      app: vplc-line1
  template:
    metadata:
      labels:
        app: vplc-line1
      annotations:
        k8s.v1.cni.cncf.io/networks: fieldnet-macvlan
    spec:
      nodeSelector:
        automation.example.com/rt-capable: "true"
      priorityClassName: control-critical
      terminationGracePeriodSeconds: 5
      containers:
        - name: runtime
          image: registry.example.com/plc/vplc-runtime:1.4.2
          securityContext:
            allowPrivilegeEscalation: false
            capabilities:
              add: ["SYS_NICE", "IPC_LOCK"]
          resources:
            requests:
              cpu: "2"
              memory: 2Gi
            limits:
              cpu: "2"
              memory: 2Gi
          ports:
            - containerPort: 4840
              name: opcua
          livenessProbe:
            tcpSocket:
              port: 4840
            periodSeconds: 2
            failureThreshold: 3
          volumeMounts:
            - name: retain
              mountPath: /opt/plc/retain
  volumeClaimTemplates:
    - metadata:
        name: retain
      spec:
        accessModes: ["ReadWriteOnce"]
        resources:
          requests:
            storage: 1Gi
```

Setting requests equal to limits with integer CPU values gives the pod Guaranteed QoS, which the static CPU Manager needs for exclusive cores. Field names and behaviors vary across Kubernetes versions.

#### Application Logic (IEC 61131-3 Structured Text)

The logic is the same as on a hardware PLC. The cyclic execution environment and I/O mapping differ.

**Example**

```iecst
PROGRAM Conveyor_Ctrl
VAR_INPUT
  StartPB    : BOOL;  // momentary start pushbutton
  StopPB     : BOOL;  // normally closed wiring: TRUE = healthy
  OverloadOK : BOOL;  // TRUE = no overload
END_VAR
VAR_OUTPUT
  MotorRun   : BOOL;
END_VAR
VAR
  Latched       : BOOL;
  tonStartDelay : TON;
END_VAR

Latched := (StartPB OR Latched) AND StopPB AND OverloadOK;
tonStartDelay(IN := Latched, PT := T#2S);
MotorRun := tonStartDelay.Q;
END_PROGRAM
```

This logic is not an emergency stop. Safety functions require certified safety hardware or software.

#### Automated Test Against a Virtual Runtime

**Example**

```python
import asyncio
import pytest
from asyncua import Client

URL = "opc.tcp://vplc-test:4840"
NS = "ns=2;s=Conveyor_Ctrl."

@pytest.mark.asyncio
async def test_motor_starts_after_delay_and_stops():
    async with Client(URL) as client:
        start = client.get_node(NS + "StartPB")
        stop = client.get_node(NS + "StopPB")
        ok = client.get_node(NS + "OverloadOK")
        run = client.get_node(NS + "MotorRun")

        await stop.write_value(True)
        await ok.write_value(True)
        await start.write_value(True)
        await asyncio.sleep(1.0)
        assert await run.read_value() is False   # start delay not elapsed

        await asyncio.sleep(1.5)
        assert await run.read_value() is True    # delay elapsed

        await start.write_value(False)
        await asyncio.sleep(0.2)
        assert await run.read_value() is True    # latched

        await stop.write_value(False)
        await asyncio.sleep(0.2)
        assert await run.read_value() is False   # stop breaks latch
```

The node IDs are placeholders, and the writable input variables are a test-build convenience. In production, inputs come from physical I/O.

### Industry Reference: Audi

Audi wanted to virtualize shop floor automation, reduce the number of devices, and turn applications into software to make production fast, robust, and flexible. This required IT-based infrastructure and virtual PLCs, which Siemens supplied with SIMATIC S7-1500V. A body shop application at an Audi production site in Germany is now controlled by virtual PLCs, which the ARC white paper describes as the latest milestone in Audi's journey toward the software-defined factory. [siemens](https://siemens.com/virtual-plc)[cisco](https://www.cisco.com/c/dam/en_us/solutions/industries/manufacturing/arc-white-paper.pdf)

### Standards and Reference Frameworks

| Standard / Framework | Relevance |
| --- | --- |
| IEC 61131-3 | PLC programming languages |
| IEC 61499 | Event-driven distributed function blocks |
| IEC 61131-10 (PLCopen XML) | Exchange format for IEC 61131-3 projects |
| IEC 62443 | Industrial cybersecurity, zones and conduits |
| IEC 61508, ISO 13849 | Functional safety |
| IEC 61784-3 | Functional safety communication profiles (black channel) |
| IEC 62541 (OPC UA), OPC UA FX | Information modeling and field-level interoperability |
| IEEE 802.1 TSN, IEEE 1588 / 802.1AS | Deterministic Ethernet and time synchronization |
| ISA-95 | Enterprise and control system integration model |
| O-PAS (The Open Group) | Open, interoperable process automation architecture |

### Benefits and Limitations

**Benefits**

- Hardware independence and reduced lock-in
- Consolidation of many controllers onto fewer platforms
- Faster deployment, scaling, and replacement
- Snapshot, clone, and rollback of the controller state
- Better testing through simulation and digital twins
- Co-location of control with analytics and AI at the edge

**Limitations**

- Hard real-time at sub-millisecond rates remains difficult and platform-dependent.
- Host failures affect several controllers at once, which needs failure-domain design.
- Safety certification for virtualized platforms is early and product-specific.
- IT and OT teams need new, shared skills in networking, Linux, containers, and security.
- Licensing, support models, and validated-software update policies differ from classic PLCs.
- Deterministic networking (TSN, OPC UA FX) is still maturing across vendors and devices.
- Brownfield integration with legacy fieldbus devices adds gateways and complexity.

### Best Practices Checklist

- Classify each control loop by cycle time, criticality, and safety involvement before choosing a platform.
- Isolate real-time cores, move interrupts away, and measure worst-case latency under load for long periods.
- Synchronize time with PTP and monitor offset.
- Separate field, control, and management networks and enforce IEC 62443 zones and conduits.
- Decide I/O placement deliberately and document how it limits vPLC mobility.
- Design failover around the slowest field-device watchdog and verify with fault-injection tests.
- Fence failed nodes to prevent two controllers driving the same outputs.
- Keep safety on certified components and follow the vendor's safety manual.
- Version everything: logic, runtime image, platform configuration, and network configuration.
- Use shadow-mode validation before cutover and keep a tested rollback path.
- Monitor cycle overruns and scheduling latency as first-class alarms.
- Plan patching and lifecycle of the hypervisor, OS, and orchestrator.

### Common Pitfalls

- Testing on an idle host and ignoring noisy neighbors under production load.
- Judging real-time quality from average latency instead of worst case.
- Overcommitting CPUs or memory on hosts that run real-time workloads.
- Sharing one NIC between management and field traffic.
- Applying generic IT patch cycles to hosts without a validation process.
- Treating a container restart as a bumpless failover.
- Granting broad privileges to containers to make real-time scheduling work, without compensating controls.
- Assuming a project is portable between vendors without checking libraries, motion, and I/O mapping.

**Conclusion**

Virtual PLCs turn controllers from fixed hardware into managed software workloads, and Software Defined Automation extends that into an architecture of compute, network, orchestration, and lifecycle tooling. The control logic stays recognizable, while platform engineering, determinism, security, and failure-domain design become central. Adoption today is a hybrid path. Process and slower manufacturing loops are natural candidates, demanding motion and safety functions need careful validation, and hardware PLCs remain where they fit best.

**Related Topics**

- Real-time Linux (PREEMPT_RT) tuning and latency measurement
- Time-Sensitive Networking (IEEE 802.1Qbv, Qbu, Qci, CB) configuration
- OPC UA PubSub and OPC UA FX
- IEC 61499 and Eclipse 4diac distributed control
- Kubernetes and GitOps for industrial edge
- Functional safety for virtualized controllers (IEC 61508, ISO 13849)
- IEC 62443 zone and conduit design for virtualized control systems
- Virtual commissioning and digital twin integration
- Open Process Automation (O-PAS) architecture
- High availability and bumpless failover design for control systems

**Next Steps**

- Build a lab with a tuned Linux host, a vendor or open-source vPLC runtime, and a simulated I/O source.
- Measure worst-case scheduling latency and cycle jitter under synthetic load.
- Add a CI pipeline that builds, tests, and deploys a sample application to the virtual runtime.
- Practice failover by killing a node and recording recovery time against field watchdog settings.
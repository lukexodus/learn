## Hypervisors and Mixed Criticality Workloads


### Overview

Modern PC-based control platforms (industrial PCs, edge controllers, and server-class hardware) have enough CPU cores, memory, and I/O to host many functions at once: a hard real-time PLC runtime, motion control, machine vision, an HMI, historians, analytics, container workloads, and IT services. Consolidating these onto one machine reduces hardware cost and footprint, but the functions have very different **criticality**, meaning the consequence of a missed deadline or a fault.

A **hypervisor** (virtual machine monitor) lets several operating systems or runtimes share one physical machine. It partitions CPU cores, memory, and I/O devices among isolated guests. A **mixed-criticality system** is one in which functions of different criticality levels (for example hard real-time control, safety, soft real-time vision, and best-effort IT) share the same hardware platform. The engineering challenge is to ensure that low-criticality workloads cannot degrade the timing, availability, or integrity of high-criticality workloads, a property called **freedom from interference**.

**Key Points**

- Virtualization is acceptable for PLC control only when the achieved worst-case latency and jitter, measured on the actual hardware, fit within the control cycle budget.
- Isolation must hold in three dimensions: spatial (memory), temporal (CPU time, caches, buses, interrupts), and informational (communication channels).
- Hypervisor choice is a trade-off between determinism, flexibility, certifiability, and ecosystem support.
- Vendor support statements (TwinCAT, CODESYS, hypervisor vendors) are version- and hardware-dependent. Always validate against current release notes and documentation.

### Mixed Criticality Fundamentals

#### Criticality Classes in Industrial Automation

| Class | Typical Workloads | Timing Requirement | Consequence of Failure |
| --- | --- | --- | --- |
| Safety-critical | Safety PLC logic, safe motion monitoring (STO, SLS, SS1) | Deterministic, bounded, certified | Injury or death, regulatory non-compliance |
| Hard real-time | PLC cyclic tasks, EtherCAT/PROFINET IRT master, servo loops, CNC interpolation | Cycle times from 31.25 µs to about 10 ms, jitter typically below a few percent of the cycle | Lost synchronization, machine stop, product damage |
| Firm / soft real-time | Machine vision, condition monitoring, OPC UA server, recipe handling | Tens to hundreds of ms, occasional misses tolerable | Degraded quality, throughput loss |
| Non-real-time | HMI, web server, database, historian, remote access, updates, containers | Best effort | Inconvenience, data gaps |

#### Relevant Standards

- **IEC 61508 / IEC 61511 / IEC 62061 / ISO 13849:** functional safety. IEC 61508-3 requires that software of different safety integrity levels sharing an element either be treated at the highest SIL or be shown to be independent. This is the formal basis of freedom from interference.
- **ISO 26262-6 (Annex D):** an automotive standard that popularized the three-way classification of interference (timing/execution, memory, information exchange). It is commonly borrowed as a conceptual model in industrial discussions.
- **IEC 62443:** industrial cybersecurity, including zones and conduits. Hypervisor-based partitions can implement zone separation inside one box.
- **IEC 61131-3:** PLC programming languages. This is the workload being hosted, not an isolation mechanism.

#### Mixed-Criticality Scheduling Model

The standard theoretical formulation (the Vestal model) assigns each task $\tau_i$:

- a criticality level $L_i$,
- a period $T_i$ and relative deadline $D_i$,
- a WCET vector $C_i(\ell)$ with one estimate per criticality level, where higher levels use more pessimistic estimates:

$$C_i(\text{LO}) \le C_i(\text{HI})$$

The system starts in a LO mode, using optimistic execution budgets. If any task exceeds its LO budget, the system switches to HI mode, where low-criticality tasks are suspended or degraded so high-criticality tasks can still meet their deadlines. PLC runtimes implement a practical analogue. A task that exceeds its cycle time trips a cycle-exceed counter and watchdog, and a platform-level policy can stop or demote lower-priority work.

Classical fixed-priority response-time analysis for task $i$ on one core, extended with a virtualization overhead term, is:

$$R_i = C_i + B_i + I_{virt} + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $B_i$ is blocking time, $hp(i)$ is the set of higher-priority tasks, and $I_{virt}$ is the interference from the virtualization layer (VM exits, timer ticks, hypervisor scheduling, shared-resource contention). Schedulability requires $R_i \le D_i$ for every task.

Core utilization is:

$$U = \sum_{i} \frac{C_i}{T_i}$$

A common design heuristic is to keep the hard real-time core utilization well below 1, often 50–70% to leave margin for interference [Inference: a design guideline, not a formal bound].

### Hypervisor Fundamentals

#### Types of Hypervisors

- **Type 1 (bare-metal):** runs directly on hardware and hosts guests (Xen, ESXi, Hyper-V's root architecture, KVM in Linux, PikeOS, QNX Hypervisor, Jailhouse, ACRN). KVM is technically a kernel module that turns Linux into a Type 1-style hypervisor.
- **Type 2 (hosted):** runs as an application on a host OS (VirtualBox, VMware Workstation). It adds a full host-scheduler layer and is generally unsuitable for hard real-time control.

#### Hardware Virtualization Support

| Resource | x86 Mechanism | Arm Mechanism | Purpose |
| --- | --- | --- | --- |
| CPU | Intel VT-x, AMD-V (VMX/SVM root and non-root modes) | EL2 virtualization extensions | Run guest privileged code safely |
| Memory | EPT (Intel), NPT/RVI (AMD) | Stage-2 translation | Hardware-assisted two-level address translation |
| I/O DMA | Intel VT-d, AMD-Vi (IOMMU) | SMMU | DMA remapping and device isolation |
| Interrupts | APICv, posted interrupts | GICv3/v4 virtualization | Lower interrupt delivery overhead |
| Network I/O sharing | SR-IOV | SR-IOV | Hardware NIC virtual functions |

#### I/O Virtualization Models

1. **Full device emulation:** the hypervisor emulates a legacy device (e.g., e1000). It is the slowest and has the highest jitter, so it is unsuitable for fieldbus traffic.
2. **Paravirtualized devices (virtio, Hyper-V synthetic, VMware vmxnet3):** a cooperative driver and shared rings. Throughput is good but latency is non-deterministic because of host-side threads.
3. **Device passthrough (PCIe passthrough / VFIO / DDA):** the guest owns the physical device, and the IOMMU confines its DMA. This is the standard approach for fieldbus NICs (EtherCAT masters, PROFINET, TSN endpoints) and gives near-native latency.
4. **SR-IOV:** one physical NIC exposes multiple virtual functions to different guests. Latency is good, but VF behavior and hardware timestamping support are device-dependent.

**Key Points**

- Anything that traps to the hypervisor (a **VM exit**) adds latency and jitter. Real-time guests are configured to minimize exits.
- Passthrough removes the hypervisor from the I/O data path but prevents live migration and snapshots of that guest.
- IOMMU use is mandatory for safe passthrough, because without it a guest-controlled DMA device can overwrite arbitrary memory.

### Sources of Interference

Even with dedicated cores, real-time partitions share many hardware and firmware resources.

| Interference Source | Mechanism | Mitigation |
| --- | --- | --- |
| Shared last-level cache (LLC) | A noisy neighbor evicts the RT working set | Intel RDT Cache Allocation Technology (CAT), cache coloring, smaller working sets |
| Memory bandwidth | Contention on memory controllers | Intel Memory Bandwidth Allocation (MBA), NUMA-aware placement, bandwidth caps |
| Simultaneous multithreading (SMT) | A sibling hyper-thread shares core execution units | Disable SMT, or never co-schedule non-RT work on a sibling |
| Interrupts | Device interrupts land on RT cores | IRQ affinity, `managed_irq` isolation, passthrough to the owning partition |
| Timer ticks | Periodic scheduler tick on RT cores | Tickless operation (`nohz_full`), hypervisor-level tick suppression |
| VM exits | CPUID, MSR access, I/O port access, EPT violations | Pre-fault and pin memory, expose hardware features directly, use dedicated cores |
| Power management | C-states, P-states, and frequency transitions add wake latency | Limit C-states, fixed frequency, vendor real-time BIOS profiles |
| System Management Interrupts (SMI) | Firmware steals CPU time invisibly to the OS | BIOS tuning, platforms validated for real-time, SMI latency measurement |
| Shared interconnect / PCIe | DMA traffic from other devices | Topology planning, put RT NIC on its own root port |
| Hypervisor scheduler | Hypervisor preempts the vCPU | Static core pinning, a "null" or partitioning scheduler |
| Security mitigations | Speculative-execution mitigations alter instruction cost and flush state at transitions | Measure the actual cost, and apply selectively only after a risk assessment |

Multicore interference is commonly quantified by an inflation factor:

$$\kappa = \frac{C_{co\text{-}run}}{C_{solo}}$$

where $C_{co\text{-}run}$ is the measured execution time of the RT workload while stressors run on other cores, and $C_{solo}$ is the isolated execution time. Memory-bound code can show a substantial $\kappa$ on unpartitioned platforms [Unverified: magnitude is highly platform- and workload-dependent]. Measure $\kappa$ on the target hardware rather than assuming it.

### Hypervisor Architectures for Control Systems

#### Classification

**1. Static partitioning hypervisors**

CPUs, memory, and devices are assigned to partitions at configuration time. There is no dynamic scheduling of vCPUs, so there are almost no VM exits for scheduling and the overhead is minimal. Examples include Jailhouse, Bao, Xen in dom0less/null-scheduler configurations, and ACRN-style partitioning. Flexibility is limited, since changing partitions often requires a restart.

**2. Separation kernels / certified microkernel hypervisors**

These are designed for MILS-style (Multiple Independent Levels of Security/Safety) systems and safety certification. Examples include SYSGO PikeOS, QNX Hypervisor, Wind River VxWorks with hypervisor, and Green Hills INTEGRITY Multivisor. Certification evidence (IEC 61508, ISO 26262, DO-178C) is available for some product lines [Unverified: scope and SIL level depend on product, version, and platform].

**3. General-purpose virtualization platforms**

These offer dynamic scheduling, snapshots, migration, and management tooling (KVM/QEMU, Proxmox VE, VMware ESXi, Microsoft Hyper-V, FreeBSD bhyve). With careful configuration (core pinning, hugepages, passthrough, real-time kernel) they can serve soft or even hard real-time guests, but the validation burden falls on the integrator.

**4. Real-time extensions to a general-purpose OS (co-kernel / core isolation)**

These are not hypervisors in the strict sense, but they achieve mixed criticality in a similar way. A real-time kernel takes over dedicated cores while Windows runs on the remaining ones. Examples are TwinCAT's real-time kernel on Windows (cores dedicated to the TwinCAT real-time) and CODESYS Control RTE on Windows. The RT side typically bypasses Windows scheduling and drivers for its cyclic tasks.

#### Comparison

| Approach | Determinism | Flexibility | Certification Path | Typical Use |
| --- | --- | --- | --- | --- |
| Static partitioning (Jailhouse, Bao) | Very high | Low | Evidence needed from integrator | Dedicated RT + Linux/Windows consolidation |
| Certified separation kernel (PikeOS, QNX) | Very high | Medium | Strongest | Safety-related and mixed-SIL systems |
| General virtualization (KVM, Hyper-V, ESXi) | Moderate to high with tuning | Very high | Weak | vPLC, soft RT, IT/OT convergence |
| Windows + RT kernel extension | High | Medium | Vendor-dependent | Traditional TwinCAT or CODESYS RTE machines |
| Containers on PREEMPT_RT Linux | High with tuning | High | Weak | CODESYS Control for Linux, containerized runtimes |

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111">Partitioned PC-Based Control Architecture (svg_diagram)</text>
<rect x="15" y="40" width="235" height="235" rx="6" fill="#fde8e8" stroke="#a33" stroke-width="2" />
<text x="132" y="60" text-anchor="middle" font-weight="bold" fill="#111">Partition A: Hard Real-Time</text>
<rect x="30" y="72" width="205" height="38" rx="4" fill="#fff" stroke="#a33" />
<text x="132" y="96" text-anchor="middle" fill="#111">PLC runtime (cyclic tasks)</text>
<rect x="30" y="118" width="205" height="38" rx="4" fill="#fff" stroke="#a33" />
<text x="132" y="142" text-anchor="middle" fill="#111">Fieldbus master (EtherCAT)</text>
<rect x="30" y="164" width="205" height="38" rx="4" fill="#fff" stroke="#a33" />
<text x="132" y="188" text-anchor="middle" fill="#111">Motion / CNC kernel</text>
<text x="132" y="228" text-anchor="middle" fill="#111">Pinned cores 2-3, isolated</text>
<text x="132" y="248" text-anchor="middle" fill="#111">Dedicated memory, LLC ways</text>
<rect x="262" y="40" width="235" height="235" rx="6" fill="#fff4d6" stroke="#b80" stroke-width="2" />
<text x="380" y="60" text-anchor="middle" font-weight="bold" fill="#111">Partition B: Safety / Soft RT</text>
<rect x="277" y="72" width="205" height="38" rx="4" fill="#fff" stroke="#b80" />
<text x="380" y="96" text-anchor="middle" fill="#111">Safety logic or monitor</text>
<rect x="277" y="118" width="205" height="38" rx="4" fill="#fff" stroke="#b80" />
<text x="380" y="142" text-anchor="middle" fill="#111">Machine vision pipeline</text>
<rect x="277" y="164" width="205" height="38" rx="4" fill="#fff" stroke="#b80" />
<text x="380" y="188" text-anchor="middle" fill="#111">Condition monitoring</text>
<text x="380" y="228" text-anchor="middle" fill="#111">Pinned core 1</text>
<text x="380" y="248" text-anchor="middle" fill="#111">Bounded memory bandwidth</text>
<rect x="510" y="40" width="235" height="235" rx="6" fill="#e6f0fb" stroke="#2a62a8" stroke-width="2" />
<text x="627" y="60" text-anchor="middle" font-weight="bold" fill="#111">Partition C: General Purpose</text>
<rect x="525" y="72" width="205" height="38" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="627" y="96" text-anchor="middle" fill="#111">HMI / SCADA client</text>
<rect x="525" y="118" width="205" height="38" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="627" y="142" text-anchor="middle" fill="#111">OPC UA, historian, database</text>
<rect x="525" y="164" width="205" height="38" rx="4" fill="#fff" stroke="#2a62a8" />
<text x="627" y="188" text-anchor="middle" fill="#111">Containers, updates, remote access</text>
<text x="627" y="228" text-anchor="middle" fill="#111">Cores 0, 4-7, best effort</text>
<text x="627" y="248" text-anchor="middle" fill="#111">virtio / vSwitch networking</text>
<rect x="15" y="290" width="730" height="42" rx="6" fill="#e9e9e9" stroke="#555" stroke-width="2" />
<text x="380" y="316" text-anchor="middle" font-weight="bold" fill="#111">Hypervisor / Partitioning Layer (CPU pinning, EPT/NPT, IOMMU, interrupt routing)</text>
<rect x="15" y="346" width="730" height="42" rx="6" fill="#f3f3f3" stroke="#555" />
<text x="380" y="372" text-anchor="middle" fill="#111">Hardware: multi-core CPU, shared LLC, memory controllers, IOMMU (VT-d), PCIe</text>
<rect x="45" y="404" width="170" height="40" rx="4" fill="#fde8e8" stroke="#a33" />
<text x="130" y="429" text-anchor="middle" fill="#111">NIC 1: EtherCAT (passthrough)</text>
<rect x="295" y="404" width="170" height="40" rx="4" fill="#fff4d6" stroke="#b80" />
<text x="380" y="429" text-anchor="middle" fill="#111">NIC 2: TSN / safety bus</text>
<rect x="545" y="404" width="170" height="40" rx="4" fill="#e6f0fb" stroke="#2a62a8" />
<text x="630" y="429" text-anchor="middle" fill="#111">NIC 3: IT network (virtual)</text>
<line x1="130" y1="404" x2="130" y2="275" stroke="#a33" stroke-width="2" stroke-dasharray="5,3" />
<line x1="380" y1="404" x2="380" y2="275" stroke="#b80" stroke-width="2" stroke-dasharray="5,3" />
<line x1="630" y1="404" x2="630" y2="275" stroke="#2a62a8" stroke-width="2" stroke-dasharray="5,3" />
</svg>

#### Architecture Selection Flow

```mermaid
flowchart TD
    A["Workload inventory"] --> B{"Safety function on the same hardware?"}
    B -- "Yes" --> C["Separation kernel or dedicated safety hardware"]
    B -- "No" --> D{"Cycle time below 250 us?"}
    D -- "Yes" --> E["Static partitioning or RT core isolation"]
    D -- "No" --> F{"Need snapshots, migration, or orchestration?"}
    F -- "Yes" --> G["General virtualization with pinning and passthrough"]
    F -- "No" --> H["RT kernel extension or PREEMPT_RT with isolated cores"]
    C --> I["Validate latency and freedom from interference"]
    E --> I
    G --> I
    H --> I
    I --> J{"Budget met under stress?"}
    J -- "No" --> K["Tune, repartition, or change architecture"]
    K --> I
    J -- "Yes" --> L["Document and release"]
```

### Vendor Platforms in PC-Based Control

> Support statements for hypervisors, guest operating systems, and real-time behavior change between releases. The notes below are orientation only. [Unverified] for specific version support; consult the current vendor documentation and release notes.

#### Beckhoff TwinCAT

- **TwinCAT 3 on Windows:** the TwinCAT real-time kernel executes cyclic tasks on cores configured as **isolated** (excluded from Windows scheduling) or **shared**. This is a mixed-criticality design in which Windows hosts the engineering tools, HMI, and IT software while TwinCAT hard real-time tasks run on dedicated cores. The configurable base time, task cycle times, and cycle-exceed monitoring define the real-time budget.
- **TwinCAT/BSD:** a FreeBSD-based operating system with the TwinCAT runtime. FreeBSD's **bhyve** hypervisor can host guest operating systems such as Windows, allowing HMI or Windows-based applications to run on one device beside the real-time runtime.
- **Virtualized TwinCAT runtimes:** Beckhoff documents scenarios where the TwinCAT runtime runs in a VM, with restrictions on real-time quality and supported hypervisors. Treat latency as a result to be measured, not a promise.
- **Hyper-V/VBS on a TwinCAT Windows host:** enabling Windows virtualization-based features places Windows itself above a hypervisor, which historically introduced real-time compatibility problems for kernel-level real-time extensions. Check release notes for current compatibility.
- **Inter-partition communication:** ADS (Automation Device Specification) routes between systems over TCP (port 48898 for standard ADS, with a secure variant). It works between a runtime partition and a Windows partition over a virtual network. OPC UA is the standards-based alternative.

#### CODESYS

- **CODESYS Control RTE (Windows):** a real-time extension that dedicates cores to the PLC runtime beside Windows.
- **CODESYS Control for Linux (SL) and related runtimes:** run the PLC on Linux, commonly PREEMPT_RT, with isolated cores and fieldbus drivers. They can be placed in a VM or container.
- **CODESYS Virtual Control SL:** positioned for virtual/containerized PLC deployments with orchestration and edge/cloud management [Unverified: feature set and licensing depend on version].
- **Safety:** CODESYS Safety targets certified safety logic on specific supported platforms. Do not assume a safety runtime is valid inside an arbitrary VM. Follow the product's safety manual.

#### Practical Pattern Summary

| Pattern | RT Guest | Isolation Mechanism | Notes |
| --- | --- | --- | --- |
| Windows + isolated TwinCAT/CODESYS RT cores | RT kernel on dedicated cores | Core isolation and kernel-level separation | Mature approach, shared firmware and hardware |
| Linux PREEMPT_RT host with containerized PLC | PLC container | cgroups, cpusets, isolcpus | Weaker isolation than VM, simpler |
| Type 1 hypervisor with RT guest and Windows guest | RT OS or RT Linux in a partition | Pinned vCPUs, VT-d passthrough | Common consolidation design |
| Virtual PLC in server/edge cluster | PLC in VM or container | Orchestrator plus RT kernel plus TSN | Only for cycle times the network and host can sustain |

### Latency Budget and Timing Analysis

#### End-to-End Latency Decomposition

For an interrupt-driven or time-triggered control cycle, the worst-case latency from the hardware event to the start of cyclic task execution is the sum of:

$$L_{total} = L_{hw} + L_{irq} + L_{vmexit} + L_{sched} + L_{drv} + L_{wake}$$

- $L_{hw}$: device and PCIe latency
- $L_{irq}$: interrupt delivery (including routing and any injection into a guest)
- $L_{vmexit}$: time spent in hypervisor handling for this event
- $L_{sched}$: scheduler latency in the guest
- $L_{drv}$: driver or stack processing
- $L_{wake}$: wake-up from idle or deep power state

The **jitter** of the start time over $N$ cycles is:

$$J = \max_k\left(t_{start,k} - t_{nominal,k}\right) - \min_k\left(t_{start,k} - t_{nominal,k}\right)$$

A typical acceptance rule is that worst-case $J$ must stay below a fraction of the cycle time that the application tolerates (for example, below 5–10% for loosely coupled axes, and much tighter for synchronized motion). The right limit comes from the control application, not the hypervisor.

#### Interrupt Path With and Without Passthrough

```mermaid
sequenceDiagram
    participant NIC as Fieldbus NIC
    participant HV as Hypervisor
    participant RT as RT Guest
    Note over NIC,RT: Passthrough with posted interrupts
    NIC->>RT: MSI-X delivered directly via IOMMU interrupt remapping
    RT->>RT: Driver and cyclic task wake-up
    Note over NIC,RT: Emulated or paravirtual device
    NIC->>HV: Host interrupt
    HV->>HV: Host driver and virtual switch processing
    HV->>RT: Virtual interrupt injection after VM exit and entry
    RT->>RT: Guest driver and task wake-up
```

#### Clock Synchronization

- Use an **invariant TSC** as the clocksource and verify it is stable across cores.
- Distributed motion often depends on **Distributed Clocks (EtherCAT)** or **PTP/IEEE 802.1AS (TSN)**. In a VM, the PTP hardware clock must be accessible to the guest. This is one more reason to pass the NIC through and not use a virtual one.
- Guest time-synchronization services (host-to-guest clock sync) can step the guest clock and disturb cyclic tasks. Disable them for RT guests or configure them to slew gently.

### Configuration Examples

#### Linux Host or Guest Real-Time Core Isolation

Example kernel parameters for an 8-core system where cores 2–3 are reserved for real-time work (illustrative; parameter names and best values vary by kernel version and platform):

```bash
# /etc/default/grub (GRUB_CMDLINE_LINUX)
isolcpus=domain,managed_irq,2-3 nohz_full=2-3 rcu_nocbs=2-3 \
irqaffinity=0-1,4-7 intel_iommu=on iommu=pt \
processor.max_cstate=1 intel_idle.max_cstate=0 \
nosoftlockup tsc=reliable
```

#### Intel RDT Cache and Bandwidth Partitioning

```bash
mount -t resctrl resctrl /sys/fs/resctrl
mkdir /sys/fs/resctrl/rt_group
# Give the RT group 4 of 16 LLC ways and full memory bandwidth on domain 0
echo "L3:0=00f" > /sys/fs/resctrl/rt_group/schemata
echo "MB:0=100" >> /sys/fs/resctrl/rt_group/schemata
echo 2-3 > /sys/fs/resctrl/rt_group/cpus_list
# Confine everything else to the remaining ways
echo "L3:0=ff0" > /sys/fs/resctrl/schemata
```

Cache capacity allotted to a group with $w$ ways out of $N$ ways on an LLC of size $S$ is:

$$S_{group} = \frac{w}{N} S$$

For example, 4 of 16 ways on a 24 MB LLC gives 6 MB.

#### KVM/libvirt Real-Time Guest

```xml
<domain type='kvm'>
  <name>rt-plc</name>
  <memory unit='GiB'>4</memory>
  <memoryBacking>
    <hugepages/>
    <locked/>
  </memoryBacking>
  <vcpu placement='static'>2</vcpu>
  <cputune>
    <vcpupin vcpu='0' cpuset='2'/>
    <vcpupin vcpu='1' cpuset='3'/>
    <emulatorpin cpuset='0-1'/>
    <vcpusched vcpus='0-1' scheduler='fifo' priority='1'/>
  </cputune>
  <cpu mode='host-passthrough' check='none'>
    <topology sockets='1' cores='2' threads='1'/>
  </cpu>
  <features>
    <kvm><hint-dedicated state='on'/></kvm>
  </features>
  <devices>
    <!-- EtherCAT NIC passed through with VFIO -->
    <hostdev mode='subsystem' type='pci' managed='yes'>
      <source>
        <address domain='0x0000' bus='0x03' slot='0x00' function='0x0'/>
      </source>
    </hostdev>
  </devices>
</domain>
```

#### Hyper-V Guest With Dedicated Resources

```powershell
Set-VMProcessor -VMName "RT-PLC" -Count 2 -Reserve 100 -Maximum 100
Set-VMMemory -VMName "RT-PLC" -DynamicMemoryEnabled $false -StartupBytes 4GB
# Discrete Device Assignment (Windows Server) for a fieldbus NIC
Dismount-VMHostAssignableDevice -Force -LocationPath $locationPath
Add-VMAssignableDevice -LocationPath $locationPath -VMName "RT-PLC"
```

Hyper-V scheduling and core-pinning behavior is more limited than in KVM or static-partitioning hypervisors. Measure the result.

#### FreeBSD bhyve Guest With Pinned vCPUs and Passthrough

```bash
bhyve -c 2 -m 4G -H -w \
  -p 0:2 -p 1:3 \
  -s 0,hostbridge -s 1,lpc \
  -s 3,virtio-blk,/vm/hmi.img \
  -s 4,passthru,3/0/0 \
  -s 5,virtio-net,tap0 \
  -l bootrom,/usr/local/share/uefi-firmware/BHYVE_UEFI.fd \
  -l com1,stdio \
  hmi-guest
```

The flags are illustrative and vary with the FreeBSD release. On vendor-supplied platforms such as TwinCAT/BSD, follow the vendor's management tooling and documentation.

#### Jailhouse Static Partitioning Workflow

```bash
jailhouse enable /etc/jailhouse/root-cell.cell
jailhouse cell create /etc/jailhouse/rt-plc.cell
jailhouse cell load rt-plc /opt/rt/plc-image.bin
jailhouse cell start rt-plc
jailhouse cell list
```

Each `.cell` configuration file statically declares the CPUs, memory regions, PCI devices, and interrupts of that partition. Because the assignment is static, the hypervisor does not schedule vCPUs, and the configuration file is the primary artifact reviewed for isolation.

#### Orchestrated Virtual PLC on Kubernetes

For containerized PLC runtimes, node-level settings matter more than pod manifests:

```yaml
# kubelet configuration
cpuManagerPolicy: static
topologyManagerPolicy: single-numa-node
reservedSystemCPUs: "0-1"
```

```yaml
# Pod: Guaranteed QoS (requests equal limits, integer CPUs) gives exclusive cores
resources:
  requests: { cpu: "2", memory: "4Gi" }
  limits:   { cpu: "2", memory: "4Gi" }
```

This still requires a PREEMPT_RT kernel, isolated cores, hugepages, and a time-sensitive network path (SR-IOV or passthrough, plus TSN) to approach hard real-time behavior [Inference: container orchestration alone does not provide real-time guarantees].

### Inter-Partition Communication

Partitions must exchange data without breaking isolation. Common channels:

| Channel | Mechanism | Determinism | Notes |
| --- | --- | --- | --- |
| Shared-memory ring buffer | ivshmem, Jailhouse ivshmem, Xen grant tables | High | Needs a lock-free protocol and bounds checking on the consumer side |
| Virtual network | virtio-net, vSwitch | Low to moderate | Carries ADS, OPC UA, MQTT, and HTTPS |
| vsock | virtio-vsock | Moderate | Host-guest socket without an IP stack |
| Hardware mailbox/doorbell | Platform-specific | High | Common on Arm SoCs |
| OPC UA / OPC UA PubSub | Application protocol over any transport | Depends on transport | A standards-based IT/OT boundary |

Design rules:

1. Treat every inter-partition input as untrusted, and validate size, range, and sequence.
2. Never let a low-criticality partition block a high-criticality one. Use non-blocking, bounded-time writes with overwrite or drop semantics.
3. Keep the real-time control loop independent of the availability of the non-RT partition, so that a crashed HMI does not stop the machine.
4. Use a watchdog or heartbeat on shared data to detect a stalled producer.

### Safety and Security Considerations

#### Freedom from Interference

Evidence is typically organized into three categories:

1. **Spatial:** MMU/EPT/IOMMU configuration prevents a partition from reading or writing another partition's memory, including via DMA.
2. **Temporal:** CPU time, cache, memory bandwidth, and interrupt budgets are bounded, with measurements under worst-case stress workloads.
3. **Communication:** shared channels use defined protocols, with end-to-end protection (CRC, sequence counters, timeouts) as in a black-channel approach.

Many projects do not host the safety function on the same general-purpose partitioned platform. Instead, they use a separate certified safety controller (for example, a safety PLC connected over a safety protocol such as FSoE or CIP Safety) so that the standard-PLC platform requires no safety certification [Inference: a common design choice, not a requirement]. When safety logic does share hardware, use components with applicable certification evidence, and follow the vendor's safety manual.

#### Cybersecurity

- Use the hypervisor to implement **IEC 62443 zones**: put firewall, VPN, or remote-access functions in a separate partition from the control runtime, with a deliberate **conduit** between them.
- Enable Secure Boot, measured boot, and a virtual TPM (vTPM) where the platform supports them.
- Restrict hypervisor management interfaces to a hardened network, because the management plane is a high-value attack target.
- Speculative-execution mitigations (Spectre, L1TF, MDS-class) affect both performance and determinism. Decide per threat model and measure the effect. Disabling SMT is a common mitigation that also helps real-time determinism.
- Keep guest images and PLC projects under change control, with signed updates.

### Validation and Measurement

Validate under stress, at the target cycle time, for long durations.

1. **Baseline:** measure RT guest latency with all other partitions idle.
2. **Stress:** run CPU, memory-bandwidth, cache-thrashing, network, disk, and GPU/vision stressors in the other partitions and on the host.
3. **Soak:** run for many hours up to days. Rare events such as SMIs or firmware activity can be missed by short tests.
4. **Observe the PLC itself:** record the runtime's own task statistics (cycle time, jitter, cycle-exceed counter) and fieldbus diagnostics (working counter errors, lost frames, DC sync deviation).

Linux-based latency measurement example:

```bash
cyclictest --mlockall --smp --priority=95 --interval=250 \
           --histogram=400 --duration=24h --affinity=2-3
```

**Output**

An illustrative result (not a benchmark, and values vary by hardware):



```
T: 0 (2301) P:95 I:250 C:345600000 Min:   3 Act:   5 Avg:   5 Max:  21
T: 1 (2302) P:95 I:250 C:345600000 Min:   3 Act:   4 Avg:   5 Max:  19
```

Units are microseconds. A max of 21 µs against a 1 ms control cycle is 2.1% of the cycle. The same test run while stressors are active in other partitions is what demonstrates isolation.

Other useful tools: `rtla timerlat`, `perf`, `ftrace`, hypervisor tracing (e.g., `trace-cmd` with KVM events, `xentrace`), `pqos`/`resctrl` monitoring, and the vendor's real-time latency utilities.

### Worked Example: Consolidating a Packaging Machine Controller

**Requirements**

- 8-core industrial PC with VT-d and Intel RDT support.
- EtherCAT master with a 1 ms cycle time for 24 servo axes and I/O.
- Machine-vision inspection (soft real-time, about 50 ms per frame).
- HMI, OPC UA server, and historian (best effort).
- Safety handled by a separate certified safety controller on a safety fieldbus.

**Partition Plan**

| Partition | Cores | Memory | LLC Ways (of 16) | Devices | Criticality |
| --- | --- | --- | --- | --- | --- |
| RT-PLC (PLC runtime + EtherCAT master) | 2, 3 (isolated) | 4 GiB (hugepages, locked) | 6 | NIC 1 (passthrough) | Hard real-time |
| Vision | 4, 5 | 8 GiB | 4 | Camera NIC (passthrough) | Soft real-time |
| General-purpose (HMI, OPC UA, historian) | 0, 1, 6, 7 | 8 GiB | 6 | NIC 3 (virtual), disk | Non-real-time |

**Timing Budget (illustrative design targets)**

| Component | Budget |
| --- | --- |
| Hardware and PCIe | 2 µs |
| Interrupt delivery (passthrough, posted interrupts) | 3 µs |
| Hypervisor overhead | 3 µs |
| Guest scheduling and wake-up | 8 µs |
| Driver and EtherCAT frame handling | 10 µs |
| Margin | 24 µs |
| **Total jitter allowance** | **50 µs (5% of the cycle)** |

**Acceptance Criteria**

1. Under full stress in the Vision and General-purpose partitions, worst-case start-time jitter of the cyclic task stays at or below 50 µs over 72 hours.
2. No EtherCAT working-counter errors, and Distributed Clocks deviation within the application's tolerance.
3. Stopping or crashing the General-purpose partition leaves the machine cycle running.
4. RT task utilization stays at or below 60% of the 1 ms cycle.

**Conclusion**

The design isolates the cyclic task on dedicated cores, gives the fieldbus NIC to the RT partition, reserves cache ways, and constrains non-RT work to the remaining resources. The acceptance criteria turn "isolation" into measurable evidence.

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Rare large latency spikes (hundreds of µs) | SMIs, power-state transitions, or firmware | Measure SMI count, disable deep C-states, use an RT-tuned BIOS profile |
| Jitter grows when other partitions are busy | Cache or memory-bandwidth contention | Enable CAT/MBA, reduce RT working set, move noisy workloads to another socket or limit them |
| EtherCAT working counter errors in a VM | Virtual NIC in the data path, or vCPU preempted | Use passthrough, pin vCPUs, disable overcommit |
| Time drifts or steps in the guest | Host-to-guest time sync, unstable clocksource | Disable guest time sync, use invariant TSC, PTP for distributed time |
| Passthrough device not usable | IOMMU group contains other devices | Check IOMMU groups, change PCIe slot or ACS settings |
| Good results in tests but failures in production | Stress workloads were not representative | Add production-like I/O, thermal, and long-duration tests |
| PLC runtime unstable after enabling Windows virtualization features | Hypervisor layer under the Windows host interferes with the RT extension | Check vendor compatibility notes, disable the feature or use a supported configuration |
| Failover or live migration unavailable | Passthrough devices pin the VM to its host | Use application-level redundancy such as a PLC redundancy feature |
| Latency worse after a security update | Added speculative-execution mitigation | Re-run the full validation, then reassess mitigations with the security team |

### Lifecycle and Operations

- **Change control:** hypervisor, firmware, BIOS, microcode, and guest updates can each change timing. Re-validate after every one.
- **Backup and recovery:** snapshot non-RT guests freely, but treat RT guests with passthrough as non-snapshot-capable and back up the PLC project and configuration instead.
- **High availability:** use PLC-level redundancy or orchestrated failover for non-hard-real-time workloads, since live migration is not compatible with passthrough devices.
- **Monitoring:** export hypervisor and PLC health (cycle overruns, CPU and cache metrics) to an out-of-band monitoring system.
- **Documentation:** keep the partition map, resource budget, test reports, and version baseline together as the isolation case.

### Design Checklist

1. Inventory all workloads and assign each a criticality class and timing requirement.
2. Derive the jitter and latency budget from the control application.
3. Decide the safety strategy (separate certified hardware or certified partitioning).
4. Pick an architecture (core isolation, static partitioning, or general virtualization) and confirm vendor support for the runtime.
5. Assign cores, memory, cache ways, and devices explicitly. Disable SMT or control sibling use.
6. Use passthrough with IOMMU for fieldbus NICs, and plan time synchronization.
7. Define the inter-partition communication channels and their failure behavior.
8. Harden the platform (secure boot, restricted management plane, zone separation).
9. Validate under stress and long-duration tests, using the PLC's own diagnostics.
10. Freeze and document the baseline, and re-validate after any change.

**Conclusion**

Hypervisors let PC-based control platforms consolidate hard real-time, soft real-time, and general-purpose workloads on one machine, but isolation is never automatic. It comes from deliberate resource partitioning (cores, memory, cache, interrupts, devices), a hypervisor architecture matched to the determinism and certification needs, and evidence gathered by measurement under worst-case stress on the exact target hardware. TwinCAT, CODESYS, and other runtimes each have their own supported configurations, and the vendor documentation for the deployed version is the authority.

**Related Topics**

- Real-time Linux (PREEMPT_RT) tuning for PLC runtimes
- Intel Time Coordinated Computing (TCC) and BIOS tuning for determinism
- Time-Sensitive Networking (TSN) and IEEE 802.1AS time synchronization
- EtherCAT Distributed Clocks and master timing
- Containerized and virtual PLC (vPLC) deployment with orchestration
- PLC redundancy and high availability architectures
- Functional safety architectures: safety PLC versus certified partitioning
- IEC 62443 zones and conduits for OT consolidation
- Worst-case execution time (WCET) analysis and multicore interference
- OPC UA and OPC UA PubSub for inter-partition and IT/OT data exchange
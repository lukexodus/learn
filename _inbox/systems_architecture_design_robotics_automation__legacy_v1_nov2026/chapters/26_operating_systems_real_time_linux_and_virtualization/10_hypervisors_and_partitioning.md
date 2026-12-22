## Hypervisors and Partitioning


### Overview

A **hypervisor** (also called a virtual machine monitor, VMM) is privileged software that uses processor virtualization hardware to run multiple isolated guest operating systems, or bare-metal programs, on one physical machine. **Partitioning** is the discipline of dividing a system's resources among those guests in a controlled way. The resources are CPU cores, CPU time, memory, interrupts, devices, and shared micro-architectural resources such as caches and memory bandwidth. A well-formed partition behaves as though it owns a smaller, independent computer.

Robotics and automation systems adopt hypervisors because a single modern system-on-chip (SoC) must often host workloads with very different requirements:

- **Hard real-time control:** motor current and position loops, fieldbus masters, and safety monitors with microsecond-to-millisecond deadlines.
- **Safety functions:** emergency stop, safe torque off supervision, and speed and separation monitoring, which may need certification evidence.
- **General-purpose compute:** perception, planning, ROS 2 graphs, machine-learning inference, user interfaces, and cloud connectivity, which need a rich OS and large software stacks.
- **Legacy or third-party software:** vendor binaries that expect a specific OS version.

Partitioning allows these workloads to share hardware without sharing failures. A crash, memory corruption, or runaway CPU use in a perception stack must not stop a safety loop.

**Key Points**

- Hypervisors rely on hardware virtualization extensions: Intel VT-x (VMX), AMD-V (SVM), Arm Exception Level 2 (EL2), and the RISC-V Hypervisor (H) extension.
- Memory isolation uses **two-stage address translation** (nested paging). Device DMA isolation uses an **IOMMU** (Intel VT-d, AMD-Vi, Arm SMMU).
- **Static partitioning** hypervisors (Jailhouse, Bao, Xen with the null scheduler) pin virtual CPUs to physical cores and forbid CPU overcommit, which gives the most predictable timing. **Dynamic** hypervisors (KVM, Xen with Credit2) multiplex vCPUs and favor flexibility and utilization.
- Spatial and temporal isolation at the hypervisor level is not sufficient on its own. Shared last-level cache, memory controllers, and interconnects still create **interference channels** that need explicit mitigation.
- Real-time behavior in a guest depends on the host configuration: core isolation, vCPU pinning, preallocated memory, passthrough devices, and posted interrupts.
- Fault containment needs an independent safe-state path, such as a hardware watchdog and safe torque off. A hypervisor bug can defeat software-only safety.
- Behavior, defaults, and project maintenance status vary by version. Items that are uncertain or version-dependent are flagged, and the documentation for the exact hypervisor release should be treated as authoritative.

### Why Virtualize and Partition in Robotics

| Driver | Explanation |
| --- | --- |
| Consolidation | Replace several single-purpose controllers with one multicore SoC, reducing cost, wiring, power, and weight |
| Mixed criticality | Run safety, real-time, and best-effort software with bounded mutual interference |
| Fault containment | Restart a failed partition without rebooting the machine |
| Security | Separate internet-facing software from actuation, and limit the effect of compromise |
| Independent updates | Update the application partition without re-qualifying the safety partition |
| Software reuse | Keep an existing RTOS or vendor image unchanged in its own partition |
| Hardware reuse | Pass an accelerator (GPU, NPU) to the one partition that needs it |

#### Comparison of Isolation Approaches

| Approach | Isolation boundary | Kernels | Overhead | Real-time suitability | Fault containment |
| --- | --- | --- | --- | --- | --- |
| Single SMP Linux with cgroups and containers | Namespaces and cgroups (software) | One shared kernel | Lowest | Good with tuning (isolated cores, PREEMPT_RT) | Weak: a kernel bug affects every workload |
| Hardware-assisted AMP (for example OpenAMP-style core partitioning) | Core assignment plus bus or memory firewalls | One per core group | Low | Excellent | Depends on firewall configuration quality |
| Static partitioning hypervisor | Stage-2 translation plus IOMMU | One per partition | Low | Excellent | Strong |
| Scheduling hypervisor (KVM, Xen) | Same, plus a vCPU scheduler | One per VM | Moderate | Good with pinning and tuning | Strong |
| Separation kernel or microkernel hypervisor | Same, with a small formally scoped trusted base | One per partition | Low to moderate | Excellent | Strongest, with certification evidence available commercially |

**Asymmetric multiprocessing (AMP)** means different operating systems run on different cores of the same chip, without a hypervisor. It depends on hardware features, such as memory protection units and bus firewalls, to keep the cores out of each other's memory.

### Hardware Virtualization Foundations

#### CPU Virtualization

Classical **trap-and-emulate** virtualization runs guest code in a lower privilege level so that privileged operations trap to the hypervisor. Hardware extensions make this efficient by adding a dedicated hypervisor privilege level and a hardware-managed guest state.

| Capability | x86-64 | Armv8-A | RISC-V |
| --- | --- | --- | --- |
| Hypervisor privilege | VMX root operation (Intel), host mode with SVM (AMD) | EL2 | HS-mode (H extension) |
| Guest control state | VMCS (Intel), VMCB (AMD) | EL2 system registers (for example `HCR_EL2`, `VTTBR_EL2`) | Hypervisor CSRs (for example `hstatus`, `hgatp`) |
| Second-stage translation | EPT (Intel), NPT (AMD) | Stage-2 translation | G-stage translation |
| IOMMU | VT-d, AMD-Vi | SMMU | RISC-V IOMMU (hardware availability varies) |
| Interrupt virtualization | APICv and posted interrupts | GIC virtual CPU interface, GICv4 direct injection | AIA virtual interrupt files (hardware-dependent) |
| Cache and bandwidth QoS | Intel RDT, AMD QoS extensions | MPAM (optional extension) | CBQRI (specification status and hardware availability vary) [Unverified] |
| Entry and exit events | VM entry, VM exit | Exception to EL2 (trap), `ERET` to guest | Trap to HS-mode, `sret` to guest |

A **VM exit** (an exception to EL2 on Arm) is the transfer from guest to hypervisor caused by a trapped instruction, an access to emulated hardware, an external interrupt, or a stage-2 fault. Each exit costs time and perturbs caches and pipelines, so real-time guests are configured to cause as few exits as possible in their critical paths.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" font-family="sans-serif" font-size="12">
<title>Armv8-A Exception Levels and Hypervisor Placement (svg_diagram)</title>
<rect width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Armv8-A Exception Levels and Hypervisor Placement (svg_diagram)</text>
<text x="250" y="56" text-anchor="middle" font-weight="bold" fill="#111827">Normal world</text>
<text x="570" y="56" text-anchor="middle" font-weight="bold" fill="#111827">Secure world</text>
<text x="92" y="104" text-anchor="end" fill="#111827">EL0 / S-EL0</text>
<text x="92" y="168" text-anchor="end" fill="#111827">EL1 / S-EL1</text>
<text x="92" y="232" text-anchor="end" fill="#111827">EL2 / S-EL2</text>
<text x="92" y="296" text-anchor="end" fill="#111827">EL3</text>
<rect x="100" y="70" width="300" height="56" fill="#bbf7d0" stroke="#374151" />
<text x="250" y="103" text-anchor="middle" fill="#111827">Guest apps (ROS 2 nodes, control)</text>
<rect x="100" y="134" width="300" height="56" fill="#bfdbfe" stroke="#374151" />
<text x="250" y="167" text-anchor="middle" fill="#111827">Guest kernels (RT Linux, RTOS)</text>
<rect x="100" y="198" width="300" height="56" fill="#fde68a" stroke="#374151" />
<text x="250" y="231" text-anchor="middle" fill="#111827">Hypervisor (Xen, KVM, Jailhouse, Bao)</text>
<rect x="420" y="70" width="300" height="56" fill="#f3f4f6" stroke="#374151" />
<text x="570" y="103" text-anchor="middle" fill="#111827">Trusted applications</text>
<rect x="420" y="134" width="300" height="56" fill="#f3f4f6" stroke="#374151" />
<text x="570" y="167" text-anchor="middle" fill="#111827">Trusted OS (for example OP-TEE)</text>
<rect x="420" y="198" width="300" height="56" fill="#f3f4f6" stroke="#374151" />
<text x="570" y="231" text-anchor="middle" fill="#111827">Secure partition manager (Armv8.4+)</text>
<rect x="100" y="262" width="620" height="56" fill="#fecaca" stroke="#374151" />
<text x="410" y="295" text-anchor="middle" fill="#111827">Secure monitor (Arm Trusted Firmware-A, BL31)</text>
<line x1="30" y1="318" x2="30" y2="74" stroke="#374151" stroke-width="2" marker-end="url(#pa)" />
<text x="38" y="196" font-size="11" fill="#111827" transform="rotate(-90 38 196)">privilege</text>
<text x="410" y="346" text-anchor="middle" fill="#111827">Stage-2 translation, virtual interrupts, and trap routing for guests are controlled from EL2</text>
<text x="380" y="382" text-anchor="middle" font-size="11" fill="#374151">Conceptual only; feature availability is implementation-defined.</text>
</svg>

#### Memory Virtualization

With nested paging, a guest's own page tables translate a guest virtual address (VA) to a guest physical address, called the **intermediate physical address (IPA)** on Arm. The hypervisor's second-stage tables then translate the IPA to a host physical address (PA).

$$VA \xrightarrow{\text{stage 1 (guest)}} IPA \xrightarrow{\text{stage 2 (hypervisor)}} PA$$

Because every guest page-table pointer is itself an IPA that needs translation, a TLB miss can require many memory references. For a guest with $n$ translation levels and a hypervisor with $m$ levels, the worst-case number of references is:

$$N_{refs} = (n+1)(m+1) - 1$$

For $n = m = 4$ this is $N_{refs} = 24$, versus 4 for an unvirtualized walk. Mitigations are large pages (2 MiB or 1 GiB) in stage 2, large TLBs, and page-walk caches.

For real-time partitions, the larger concern is **stage-2 faults**. Demand paging, ballooning, page sharing (KSM), and live migration all produce unpredictable stage-2 faults and are disabled. The hypervisor instead maps a partition's memory fully and statically at creation time.

#### Interrupt and Timer Virtualization

- A physical interrupt is routed either to the hypervisor, which then injects a **virtual interrupt** into the guest, or directly to the guest when hardware supports it.
- **Posted interrupts** (Intel APICv) and **GICv4 direct injection of virtual LPIs** (Arm) can deliver interrupts to a running vCPU without a VM exit. Hardware support and hypervisor support are both required.
- Guests should use the hardware-virtualized timer (the Arm generic virtual timer, or the TSC with offsetting and the TSC-deadline timer on x86) instead of emulated legacy timers such as HPET, because each emulated timer access is a VM exit.
- A guest's clock can be offset or scaled relative to the host's, so time-stamping across partitions requires an explicit synchronization scheme.

#### I/O Virtualization

An **IOMMU** translates and restricts addresses issued by DMA-capable devices, the same way an MMU does for CPUs. Without an IOMMU, a device assigned to one partition can DMA over any memory in the system, which defeats spatial isolation. Every DMA-capable device given to a partition therefore needs IOMMU (SMMU) enforcement. A device whose bus master bypasses the IOMMU is a spatial-isolation hole.

### Hypervisor Architectures

#### Classification

| Class | Description | Examples |
| --- | --- | --- |
| Type 1 (bare-metal) | Hypervisor runs directly on hardware, guests above it | Xen, Jailhouse, Bao, PikeOS, QNX Hypervisor |
| Type 2 (hosted) | Hypervisor is an application on a general OS | VirtualBox, VMware Workstation |
| Kernel-integrated | A general OS kernel becomes the hypervisor through a module | KVM (Linux kernel module with a user-space VMM such as QEMU) |

The Type 1 / Type 2 split is a simplification. KVM places the Linux kernel inside the trusted computing base (TCB), so its trust and certification properties resemble a Type 1 hypervisor with a very large TCB.

#### Design Philosophies

| Philosophy | Idea | Strength | Weakness |
| --- | --- | --- | --- |
| Dynamic virtualization | Many VMs, vCPU scheduling, overcommit, emulated devices, live migration | Flexibility, utilization, rich tooling | Timing variability, large TCB |
| Static partitioning | Fixed one-to-one mapping of vCPUs to cores, fixed memory, passthrough devices, no scheduler | Predictable, small, simple to analyze | Inflexible, poor utilization |
| Separation kernel | Minimal kernel enforcing data and time partitions (ARINC 653 style) | Certifiable, analyzable | Limited feature set, usually commercial |
| Microkernel-based | Capability-based kernel; VMM and drivers run as user-space components | Minimal TCB, strong isolation | Integration effort |

#### Hypervisor Landscape

| Hypervisor | Class and model | Architectures | Notes |
| --- | --- | --- | --- |
| Xen | Type 1; dynamic or static; a privileged control domain (Dom0) manages the others | x86, Arm | Pluggable schedulers (Credit2, RTDS, ARINC 653, null), CPU pools, driver domains, and a boot-time static-domain mode on Arm called Dom0less |
| KVM with QEMU, kvmtool, or other VMMs | Linux-hosted; dynamic | x86, Arm64, RISC-V, others | Mature ecosystem and tooling; the host Linux kernel is in the TCB |
| Jailhouse | Partitioning layer loaded from Linux; static "cells" | x86, Arm, Arm64 | No scheduler, no overcommit, almost no device emulation; Linux boots the system, then Jailhouse takes over the CPUs |
| Bao | Type 1 static partitioning | Arm64, RISC-V | Very small code base [Unverified: exact size and current feature set] |
| ACRN | Type 1 for mixed-criticality IoT | x86 | Service VM plus real-time VMs. [Unverified] Confirm current maintenance status before adopting |
| PikeOS | Commercial separation kernel and hypervisor | Several | ARINC 653 style time and space partitions; vendor documents certification evidence |
| QNX Hypervisor | Commercial, microkernel-based | Arm64, x86 | Vendor-supplied safety-certified variants exist |
| seL4 | Formally verified microkernel used as a hypervisor, with a user-space VMM | Arm, x86, RISC-V | Functional-correctness proofs apply to specific configurations and assumptions, so review the proof scope for your build |
| Hafnium | Arm reference secure partition manager at S-EL2 | Arm64 | Used for secure partitioning under Arm's firmware framework for Armv8-A (FF-A), rather than for general guest hosting |

Commercial claims of safety certification are specific to a product version, configuration, and target hardware. Obtain the certificate scope and safety manual before relying on them.

### Partitioning Dimensions

#### Spatial, Temporal, and Device Isolation

| Dimension | Meaning | Mechanism |
| --- | --- | --- |
| Spatial | A partition cannot read or write another partition's memory or registers | Stage-2 tables, IOMMU/SMMU, MPU in microcontroller-class systems |
| Temporal | A partition cannot delay another beyond a bounded amount | Core pinning, time-partitioned scheduling, CPU budgets, interrupt routing |
| Device | A device or interrupt belongs to exactly one partition (or a managed shared service) | Static MMIO mapping, passthrough, interrupt routing tables |
| Information flow | Partitions communicate only through approved channels | Shared-memory rings, virtio devices, message passing validated by the receiver |

#### Reference Architecture

```mermaid
flowchart TB
    subgraph HW["SoC hardware"]
        CORES["CPU cores"]
        IOMMU["IOMMU / SMMU"]
        MEM["DRAM and last-level cache"]
        DEV["CAN, EtherCAT NIC, GPIO, PWM, GPU"]
    end
    HV["Hypervisor (EL2 or VMX root): stage-2 tables, IRQ routing, partition config"]
    subgraph PA["Partition A: Safety (RTOS or bare metal)"]
        SA["Safety monitor, safe-torque-off supervision"]
    end
    subgraph PB["Partition B: Real-time control (PREEMPT_RT Linux)"]
        SB["Motion control loop, fieldbus master"]
    end
    subgraph PC["Partition C: General purpose (Linux)"]
        SC["ROS 2 perception, planning, UI, cloud link"]
    end
    HW --> HV
    HV --> PA
    HV --> PB
    HV --> PC
    SA <-->|"shared-memory ring, validated messages"| SB
    SB <-->|"virtio or shared-memory ring"| SC
    DEV -.->|"passthrough, DMA via IOMMU"| PB
```

#### Interference Channels

A hypervisor enforces isolation of architecturally visible state. It does not by default stop partitions from slowing each other through shared hardware.

| Channel | Effect | Mitigation |
| --- | --- | --- |
| Shared last-level cache (LLC) | One partition's working set evicts another's lines | Hardware cache allocation (Intel CAT, Arm MPAM), software page coloring |
| Memory controller and DRAM banks | Queuing delay, row-buffer conflicts | Memory bandwidth allocation (Intel MBA), bandwidth regulation, bank-aware allocation |
| Interconnect and bus fabric | Contention from DMA masters and accelerators | Fabric QoS settings, limiting DMA bandwidth |
| TLB and page-walk hardware | Contention for walkers and entries | Huge pages, simultaneous multithreading (SMT) disabled |
| SMT sibling threads | Shared pipeline and L1/L2 | Disable SMT, or give both siblings to the same partition |
| Shared peripherals (DMA engines, clocks, resets) | One partition's use delays another | Dedicated channels, a service partition that arbitrates |
| Interrupt storms | Handler time steals CPU | Route each IRQ to its owner's cores, rate-limit |
| Power, frequency, and thermal throttling | Clock changes alter execution speed | Fixed frequency governors, thermal design margins |
| Hypervisor traps and emulation | Exits add latency | Avoid MMIO emulation and trapped instructions in real-time paths |

A useful measure of interference is the **slowdown factor** for a workload:

$$\sigma = \frac{C_{contended}}{C_{isolated}}$$

where $C_{isolated}$ is the measured worst-case execution time with every other partition idle and $C_{contended}$ is the same measurement while other partitions run adversarial memory-heavy workloads. Compute $\sigma$ on the real hardware, because it depends on the SoC's memory system. Timing analysis should use the contended figure.

#### Cache and Bandwidth Partitioning on x86

Intel Resource Director Technology (RDT) is exposed in Linux through the `resctrl` filesystem. It requires CPU and kernel support, and the available resources and mask widths are hardware-specific.

```bash
mount -t resctrl resctrl /sys/fs/resctrl
mkdir /sys/fs/resctrl/rt_group

# Give the group 4 LLC ways on cache domain 0 (contiguous mask) and cap bandwidth at 50%
echo "L3:0=00f"  > /sys/fs/resctrl/rt_group/schemata
echo "MB:0=50"  >> /sys/fs/resctrl/rt_group/schemata

# Assign the real-time process (or, with libvirt, the vCPU threads) to the group
echo <pid> > /sys/fs/resctrl/rt_group/tasks
```

libvirt can express the same intent for a VM:

```xml
<cputune>
  <cachetune vcpus='0-1'>
    <cache id='0' level='3' type='both' size='4' unit='MiB'/>
  </cachetune>
  <memorytune vcpus='0-1'>
    <node id='0' bandwidth='50'/>
  </memorytune>
</cputune>
```

On Arm, equivalent control uses MPAM where the SoC implements it, or software **cache coloring** performed by the hypervisor (physical pages are allocated so that a partition occupies only some cache sets). [Unverified] Linux MPAM support and the status of cache coloring in specific Xen, Jailhouse, and Bao releases should be checked against their release notes.

### Scheduling and Temporal Partitioning

#### vCPU Placement Strategies

| Strategy | Description | Determinism |
| --- | --- | --- |
| One-to-one pinning | Each real-time vCPU owns a dedicated physical core | Highest |
| Pinned with housekeeping cores | Real-time cores are dedicated, while emulation and I/O threads run on separate cores | High |
| Fair-share scheduling | Credit-style proportional scheduler | Low for hard deadlines |
| Time-partitioned scheduling | Fixed repeating schedule of partition windows | Analyzable and bounded |
| Real-time server scheduling | vCPUs have (budget, period) reservations | Analyzable given admission control |

A physical core dedicated to one vCPU has no scheduler decision on the critical path and no vCPU context switch. When the hypervisor never needs to preempt the vCPU, it can also avoid timer interrupts to the hypervisor on that core (idle or "null" scheduling).

#### Time-Partitioned (ARINC 653 Style) Scheduling

In a time-partitioned system, a **major frame** of duration $T_{MAF}$ repeats forever and is divided into **partition windows** during which exactly one partition may execute. Windows for partition $i$ sum to $W_i$ per frame, and the schedule must satisfy:

$$\sum_{i} W_i \le T_{MAF}$$

The share of a core available to partition $i$ is $\alpha_i = W_i / T_{MAF}$. Consider the worst case of a single-window partition. A task released just after the window closes waits for the **blackout** of up to $T_{MAF} - W_i$ before it can run. If its execution time $C \le W_i$, its worst-case response time is bounded by:

$$R_{max} \le (T_{MAF} - W_i) + C$$

Splitting a partition's budget into several shorter windows spread over the frame reduces the maximum blackout and so improves responsiveness, at the cost of more partition switches.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" width="760" height="240" role="img" font-family="sans-serif" font-size="12">
<title>Time-Partitioned Major Frame, 10 ms (svg_diagram)</title>
<rect width="760" height="240" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Time-Partitioned Major Frame, 10 ms (svg_diagram)</text>
<rect x="60" y="70" width="128" height="60" fill="#fecaca" stroke="#374151" />
<text x="124" y="105" text-anchor="middle" fill="#111827">P1 Safety</text>
<rect x="188" y="70" width="192" height="60" fill="#bfdbfe" stroke="#374151" />
<text x="284" y="105" text-anchor="middle" fill="#111827">P2 RT control</text>
<rect x="380" y="70" width="128" height="60" fill="#fecaca" stroke="#374151" />
<text x="444" y="105" text-anchor="middle" fill="#111827">P1 Safety</text>
<rect x="508" y="70" width="192" height="60" fill="#bbf7d0" stroke="#374151" />
<text x="604" y="105" text-anchor="middle" fill="#111827">P3 General purpose</text>
<line x1="60" y1="150" x2="700" y2="150" stroke="#374151" stroke-width="2" />
<line x1="60" y1="145" x2="60" y2="155" stroke="#374151" />
<line x1="188" y1="145" x2="188" y2="155" stroke="#374151" />
<line x1="380" y1="145" x2="380" y2="155" stroke="#374151" />
<line x1="508" y1="145" x2="508" y2="155" stroke="#374151" />
<line x1="700" y1="145" x2="700" y2="155" stroke="#374151" />
<text x="60" y="172" text-anchor="middle" fill="#111827">0 ms</text>
<text x="188" y="172" text-anchor="middle" fill="#111827">2</text>
<text x="380" y="172" text-anchor="middle" fill="#111827">5</text>
<text x="508" y="172" text-anchor="middle" fill="#111827">7</text>
<text x="700" y="172" text-anchor="middle" fill="#111827">10 (frame repeats)</text>
<text x="380" y="205" text-anchor="middle" fill="#111827">P1 windows total 4 ms, longest P1 blackout 3 ms; P2 gets 3 ms, longest blackout 7 ms</text>
<text x="380" y="228" text-anchor="middle" font-size="11" fill="#374151">Illustrative schedule only.</text>
</svg>

| Partition | Windows (ms) | $W_i$ | Max blackout | $\alpha_i$ |
| --- | --- | --- | --- | --- |
| P1 Safety | [0,2), [5,7) | 4 ms | 3 ms | 0.40 |
| P2 RT control | [2,5) | 3 ms | 7 ms | 0.30 |
| P3 General purpose | [7,10) | 3 ms | 7 ms | 0.30 |

Time partitioning wastes the idle time inside a window, since other partitions may not use it. It is chosen because its guarantees are easy to analyze and certify, not because it is efficient. It also suits single-core or core-limited systems better than multicore ones.

#### Schedulability Inside a Partition

Within a partition, a conventional real-time analysis applies to the supply the partition receives. For $n$ periodic tasks with execution times $C_j$ and periods $T_j$ on a dedicated core, the utilization is:

$$U = \sum_{j=1}^{n} \frac{C_j}{T_j}$$

A fixed-priority rate-monotonic task set is guaranteed schedulable if $U \le n\left(2^{1/n} - 1\right)$, a sufficient but not necessary bound. Exact response-time analysis is tighter. On a time-partitioned core, replace the full-speed supply with the reduced supply $\alpha_i$ and the blackout described above, and inflate each $C_j$ by the contended slowdown $\sigma$. Hypervisor entry and exit overheads are additional costs per interrupt or hypercall.

#### Xen Schedulers and CPU Pools

| Scheduler | Intent |
| --- | --- |
| `credit` | Legacy proportional-share scheduler |
| `credit2` | Default general-purpose scheduler |
| `rtds` | Real-time scheduler with per-vCPU budget and period (EDF-based) |
| `arinc653` | Fixed time-partitioned schedule |
| `null` | One vCPU per pCPU, no scheduling decisions, intended for static partitioning |

Xen **CPU pools** assign sets of physical CPUs to a pool with its own scheduler, so a real-time pool can run `null` while a general pool runs `credit2`.

### Device Strategy

| Method | Mechanism | Latency and jitter | Sharing | Typical use |
| --- | --- | --- | --- | --- |
| Full emulation | Trap MMIO and emulate in the VMM | Highest and variable | Yes | Legacy devices, consoles |
| Paravirtualization (virtio, Xen PV drivers) | Shared rings with notifications | Moderate | Yes | Block, network, console |
| Passthrough (VFIO, static MMIO mapping) | Device assigned to one partition, DMA restricted by IOMMU | Near native | No | CAN, EtherCAT NIC, motor-driver peripherals, GPU |
| SR-IOV | Hardware virtual functions | Near native | Limited number of functions | NICs, some accelerators |
| Service partition | One partition owns the device and offers a protocol | Depends on the protocol | Yes | Shared bus, camera, storage |

**Virtio** is a standardized split-driver interface in which the guest uses a generic driver and the device side is implemented by a VMM or by another partition. Data moves through shared **virtqueues** (rings of descriptors), with doorbell notifications in each direction.

Passthrough in Linux uses the VFIO framework:

```bash
# Kernel command line (x86): intel_iommu=on iommu=pt
echo vfio-pci > /sys/bus/pci/devices/0000:03:00.0/driver_override
echo 0000:03:00.0 > /sys/bus/pci/drivers/vfio-pci/bind
```

Devices are assigned in whole **IOMMU groups**, because devices that cannot be isolated from each other by the hardware must go together.

Robotics-specific guidance:

- Give EtherCAT or Ethernet fieldbus NICs, CAN controllers, encoder and PWM peripherals, and safety I/O directly to the partition that closes the control loop.
- Many SoC peripherals depend on shared clock, reset, pin-mux, or power-domain controllers that cannot be split between partitions. Common solutions are a firmware interface (such as Arm SCMI, the System Control and Management Interface), a service partition, or fixed ownership with the other partitions forbidden from touching those registers.
- A GPU or NPU shared among partitions can create large, hard-to-bound interference. Give it to the non-critical partition and keep it out of the control loop's memory path.

### Inter-Partition Communication

Partitions communicate by controlled channels. The standard building blocks are:

| Mechanism | Description |
| --- | --- |
| Shared-memory region with doorbell | A memory window mapped into two partitions plus an interrupt (SGI, virtual IRQ, or mailbox) to notify |
| Virtio devices | Standard drivers and ring format, with a backend in a trusted partition |
| `ivshmem` (inter-VM shared memory) | A virtual PCI device exposing shared memory and doorbells, supported by QEMU and Jailhouse |
| OpenAMP (`remoteproc`, `rpmsg`) | Framework for life-cycle control and message passing between Linux and a co-processor or partition, built on virtio rings |
| Hypervisor-provided message services | Queuing and sampling ports in ARINC 653 style systems |

**Example**

A lock-free single-producer, single-consumer (SPSC) ring suitable for a shared-memory window. The sender and receiver may be in different partitions and must treat each other as untrusted:

```c
#include <stdatomic.h>
#include <stdint.h>
#include <string.h>

#define RING_SLOTS 256u            /* must be a power of two */
#define MSG_BYTES   64u

typedef struct {
    uint32_t len;
    uint8_t  data[MSG_BYTES];
} ring_msg_t;

typedef struct {
    _Alignas(64) _Atomic uint32_t head;     /* written only by the producer */
    _Alignas(64) _Atomic uint32_t tail;     /* written only by the consumer */
    _Alignas(64) ring_msg_t slot[RING_SLOTS];
} spsc_ring_t;

int ring_push(spsc_ring_t *r, const void *msg, uint32_t len)
{
    if (len > MSG_BYTES) return -2;
    uint32_t h = atomic_load_explicit(&r->head, memory_order_relaxed);
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_acquire);
    if ((uint32_t)(h - t) >= RING_SLOTS) return -1;          /* full */

    ring_msg_t *s = &r->slot[h & (RING_SLOTS - 1u)];
    s->len = len;
    memcpy(s->data, msg, len);
    atomic_store_explicit(&r->head, h + 1u, memory_order_release);
    return 0;
}

int ring_pop(spsc_ring_t *r, void *out, uint32_t *len)
{
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_relaxed);
    uint32_t h = atomic_load_explicit(&r->head, memory_order_acquire);
    if ((uint32_t)(h - t) > RING_SLOTS) return -3;           /* corrupted indices from peer */
    if (h == t) return -1;                                   /* empty */

    const ring_msg_t *s = &r->slot[t & (RING_SLOTS - 1u)];
    uint32_t n = s->len;                                     /* copy before validating */
    if (n > MSG_BYTES) return -2;                            /* never trust the peer's length */
    memcpy(out, s->data, n);
    *len = n;
    atomic_store_explicit(&r->tail, t + 1u, memory_order_release);
    return 0;
}
```

**Key Points**

- Acquire/release ordering guarantees visibility of message bytes before the index update, provided both partitions' mappings are cache-coherent and use compatible memory attributes. If a partition maps the region as non-cacheable or non-coherent, explicit cache maintenance is also required. Behavior depends on the architecture and on how the hypervisor maps the region.
- Validate every field from the peer (lengths, indices, offsets). A compromised lower-criticality partition can write arbitrary bytes into the window.
- Never place pointers in shared memory. Use offsets relative to the window base, because each partition may map the window at a different address.
- Polling avoids doorbell interrupts, but burns CPU. Combine polling in the real-time partition with doorbells for the non-real-time side.
- A higher-criticality partition should never block waiting on a lower-criticality one. Use bounded timeouts and a defined fallback.

### Configuration Examples

#### KVM Guest with Real-Time Tuning

Host kernel command line, giving cores 2 and 3 to the guest and keeping housekeeping on cores 0 and 1 (syntax of `isolcpus=` modifiers varies by kernel version):



```
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 irqaffinity=0-1 default_hugepagesz=1G hugepagesz=1G hugepages=4 intel_iommu=on iommu=pt
```

libvirt domain excerpt:

```xml
<domain type='kvm'>
  <name>rt-guest</name>
  <memory unit='GiB'>4</memory>
  <memoryBacking>
    <hugepages/>
    <locked/>
    <nosharepages/>
  </memoryBacking>
  <vcpu placement='static'>2</vcpu>
  <iothreads>1</iothreads>
  <cputune>
    <vcpupin vcpu='0' cpuset='2'/>
    <vcpupin vcpu='1' cpuset='3'/>
    <emulatorpin cpuset='0-1'/>
    <iothreadpin iothread='1' cpuset='0-1'/>
    <vcpusched vcpus='0-1' scheduler='fifo' priority='1'/>
  </cputune>
  <features>
    <acpi/><apic/>
    <pmu state='off'/>
    <kvm><hint-dedicated state='on'/></kvm>
  </features>
  <cpu mode='host-passthrough' check='none'>
    <topology sockets='1' cores='2' threads='1'/>
  </cpu>
  <devices>
    <memballoon model='none'/>
    <hostdev mode='subsystem' type='pci' managed='yes'>
      <source><address domain='0x0000' bus='0x03' slot='0x00' function='0x0'/></source>
    </hostdev>
  </devices>
</domain>
```

**Key Points**

- `vcpupin` and `emulatorpin` separate real-time vCPUs from QEMU's emulation threads, so device emulation cannot steal cycles from the control loop.
- `<locked/>` and hugepages preallocate and pin guest memory to avoid stage-2 faults. `memballoon` is removed so the host cannot reclaim memory.
- Host real-time behavior also needs a PREEMPT_RT host kernel for tight bounds. **PREEMPT_RT** is the Linux configuration that makes nearly all kernel code preemptible and runs interrupt handlers as schedulable threads.
- Inside the guest, use a real-time kernel configuration and apply the same isolation techniques to the guest's own cores.
- Availability and spelling of individual libvirt, QEMU, and kernel options depend on version.

#### Xen Static Partitioning on Arm (Dom0less)

Xen can create guests at boot directly from device-tree nodes, with no control domain running first. A **device tree** is the data structure describing a platform's non-discoverable hardware to the boot software and kernels. The values here are placeholders, and the property set varies by Xen release.

```dts
chosen {
    #address-cells = <1>;
    #size-cells = <1>;
    xen,xen-bootargs = "console=dtuart dtuart=serial0 sched=null dom0_mem=512M dom0_max_vcpus=1";

    domU1 {
        compatible = "xen,domain";
        #address-cells = <1>;
        #size-cells = <1>;
        cpus = <1>;
        memory = <0 0x40000>;                  /* size in KiB */
        vpl011;
        module@4a000000 {
            compatible = "multiboot,kernel", "multiboot,module";
            reg = <0x4a000000 0xffffff>;
            bootargs = "console=ttyAMA0";
        };
    };
};
```

For a conventional Xen deployment, a real-time CPU pool and a pinned guest are created from the control domain:

```bash
# rt-pool.cfg
name  = "rt-pool"
sched = "null"
cpus  = ["2", "3"]

xl cpupool-create rt-pool.cfg
```

```bash
# rt-domu.cfg
name   = "rt-domu"
kernel = "/boot/Image"
memory = 512
vcpus  = 1
pool   = "rt-pool"
cpus   = "3"
extra  = "console=hvc0 root=/dev/xvda ro"
disk   = ['phy:/dev/vg0/rt-domu,xvda,w']

xl create rt-domu.cfg
xl vcpu-list
xl dmesg
```

With the `null` scheduler, the number of vCPUs in a pool cannot exceed its physical CPUs, so assigning an additional vCPU to a full pool fails or leaves it unscheduled.

#### Jailhouse Cells

Jailhouse is enabled from a running Linux (the **root cell**), then carves out dedicated CPUs, memory, and devices into additional **cells** that run bare-metal programs or RTOSes ("inmates"). Cell descriptions are compiled C structures. The excerpt below is schematic: field names, revision constants, and memory flags change between releases and architectures, and the addresses are placeholders.

```c
#include <jailhouse/types.h>
#include <jailhouse/cell-config.h>

struct {
    struct jailhouse_cell_desc cell;
    __u64 cpus[1];
    struct jailhouse_memory mem_regions[3];
    struct jailhouse_irqchip irqchips[1];
} __attribute__((packed)) config = {
    .cell = {
        .signature = JAILHOUSE_CELL_DESC_SIGNATURE,
        .revision = JAILHOUSE_CONFIG_REVISION,
        .name = "rt-control",
        .cpu_set_size = sizeof(config.cpus),
        .num_memory_regions = ARRAY_SIZE(config.mem_regions),
        .num_irqchips = ARRAY_SIZE(config.irqchips),
    },
    .cpus = { 0x8 },                 /* bitmask: CPU 3 */
    .mem_regions = {
        /* cell RAM */   { .phys_start = 0x0, .virt_start = 0x0, .size = 0x0,
                           .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE |
                                    JAILHOUSE_MEM_EXECUTE | JAILHOUSE_MEM_LOADABLE },
        /* shared ring */{ .phys_start = 0x0, .virt_start = 0x0, .size = 0x0,
                           .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE },
        /* peripheral */ { .phys_start = 0x0, .virt_start = 0x0, .size = 0x0,
                           .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE | JAILHOUSE_MEM_IO },
    },
    .irqchips = { /* interrupt lines owned by this cell */ },
};
```

Typical life cycle on the target:

```bash
sudo modprobe jailhouse
sudo jailhouse enable   /etc/jailhouse/board-root.cell
sudo jailhouse cell create /etc/jailhouse/rt-control.cell
sudo jailhouse cell load   rt-control control.bin -a <load-address>
sudo jailhouse cell start  rt-control
jailhouse cell list
sudo jailhouse cell shutdown rt-control
sudo jailhouse disable
```

Platform memory used by Jailhouse and by cells must be reserved from Linux (for example through reserved-memory device-tree nodes or kernel memory-map options), and CPUs given to a cell are taken away from the root cell.

### Real-Time Performance in Virtualized Systems

#### Interrupt Latency Model

The latency from a hardware event to the first instruction of a guest interrupt handler decomposes as:

$$L_{irq} = L_{route} + L_{exit} + L_{inject} + L_{sched} + L_{handler}$$

where $L_{route}$ is interrupt controller and fabric delay, $L_{exit}$ is the VM exit cost, $L_{inject}$ is the time to inject the virtual interrupt, $L_{sched}$ is any wait for the vCPU to be scheduled, and $L_{handler}$ is the guest's own entry path. Static partitioning with pinned vCPUs drives $L_{sched}$ toward zero. Hardware interrupt virtualization (posted interrupts, GICv4 direct injection) can remove $L_{exit}$ and $L_{inject}$ for a running vCPU, where the hardware, firmware, and hypervisor all support it.

#### Sources of Non-Determinism

| Source | Cause | Remedy |
| --- | --- | --- |
| vCPU preemption | Hypervisor scheduler runs something else on the core | Dedicated cores, null scheduler |
| VM exits on HLT, PAUSE, MMIO, timers | Guest executes trapping operations | Dedicated-CPU hints, passthrough, hardware timers, avoid emulated devices |
| Stage-2 faults | Demand paging, ballooning, page sharing | Preallocate, pin, use huge pages, disable ballooning and KSM |
| Cache and bandwidth contention | Co-running partitions | RDT, MPAM, coloring, bandwidth regulation |
| Host housekeeping | Host kernel threads, RCU callbacks, IRQs on real-time cores | `isolcpus`, `nohz_full`, `rcu_nocbs`, IRQ affinity |
| SMT interference | Sibling thread shares the pipeline | Disable SMT or co-assign siblings |
| Power management | C-states, frequency scaling | Performance governor, restrict deep idle states |
| System management interrupts (x86 firmware) | Platform firmware steals time | Choose hardware and firmware that minimize them, measure with `hwlatdetect` |

#### Measuring

```bash
# Inside the real-time guest, with a synthetic load in the other partitions
cyclictest --mlockall --smp --priority=95 --interval=200 --distance=0 --duration=30m

# Detect firmware and hardware-induced latency
hwlatdetect --duration=600

# On a KVM host: count and classify VM exits
perf kvm stat record -a -- sleep 30
perf kvm stat report
trace-cmd record -e kvm:kvm_exit -C mono sleep 10
```

**Output**

Illustrative `cyclictest` summary line (invented for demonstration, not a measurement):



```
T: 0 ( 1432) P:95 I:200 C:9000000 Min:      3 Act:    5 Avg:    6 Max:      41
```

The maximum, in microseconds, is the figure that matters for deadlines. A single run is only a sample, so repeat the test for long periods under representative worst-case load in all other partitions and compare it with a bare-metal baseline on the same board. Any change of hypervisor, kernel, firmware, or configuration requires re-measurement.

### Safety and Fault Containment

#### Freedom from Interference

Functional-safety standards require evidence that lower-integrity software cannot cause a higher-integrity function to fail. This property is called **freedom from interference (FFI)**, and it is argued across three areas:

| Area | Concern | Typical evidence |
| --- | --- | --- |
| Spatial | Unauthorized memory or register access | Stage-2 and IOMMU configuration review, tests with injected faults |
| Temporal | Starvation or excessive delay | Static schedule, budgets, measured contended WCET with margin |
| Information exchange | Corrupt, delayed, or missing messages | Message protection (CRC, sequence counters, timeouts), validated shared-memory protocols |

Standards commonly relevant to robots and automation include IEC 61508 (general functional safety), ISO 13849-1 and IEC 62061 (machinery safety control systems), ISO 10218 (industrial robots), ISO 26262 (road vehicles), and DO-178C with ARINC 653 (avionics, the source of time-partitioned scheduling). The exact applicable parts and versions depend on the product and jurisdiction and should be confirmed with a safety assessor.

#### Containment Practices

| Practice | Description |
| --- | --- |
| Independent safe-state path | A hardware mechanism (safe torque off, a safety relay, or a hardware watchdog output) that does not depend on the hypervisor or the main OS |
| Per-partition health monitoring | Heartbeats and watchdogs for each partition, supervised by a higher-integrity monitor |
| Partition restart policy | The hypervisor or a health manager restarts a failed partition, with limits and an escalation to a safe state |
| Hypervisor fault handling | Unexpected hypervisor faults drive outputs safe and trigger reset through a hardware watchdog |
| Minimal TCB | Prefer small hypervisors and avoid putting device emulation or large user-space VMMs in the safety argument |
| Least privilege | Disaggregate the control domain (driver domains, stub domains) so a compromised service has limited reach |

Software that disables the actuators must not rely on a partition that can crash. A safe default design is for actuators to de-energize on loss of a heartbeat (a fail-safe "dead-man" scheme).

#### Security

| Concern | Consideration |
| --- | --- |
| Attack surface | Emulated devices in a user-space VMM have a long history of vulnerabilities, so minimize them and prefer passthrough or minimal virtio backends |
| DMA attacks | Any bus-mastering device without IOMMU enforcement can bypass spatial isolation |
| Micro-architectural side channels | Speculative-execution and cache-timing attacks can cross partitions. Mitigations such as disabling SMT or flushing state on partition switch cost performance and affect latency, so evaluate them per platform |
| Boot chain | Extend verified boot to the hypervisor and each guest image, and consider measured boot with a TPM or equivalent |
| Management plane | Protect and minimize the control domain and its remote interfaces, because it can create, modify, and kill partitions |
| Update integrity | Sign partition images and use rollback-safe update schemes (for example A/B images) |

### Selecting an Approach

```mermaid
flowchart TD
    A{"Formal safety certification required for the partitioning layer?"}
    A -- "Yes" --> B["Certified separation kernel or hypervisor, or hardware AMP with a certified RTOS"]
    A -- "No" --> C{"Need many dynamic VMs or CPU overcommit?"}
    C -- "Yes" --> D["KVM or Xen (credit2 or rtds) with RT tuning, accept larger TCB"]
    C -- "No" --> E{"Fixed set of OSes on dedicated cores?"}
    E -- "Yes" --> F{"Want Linux as the runtime manager?"}
    F -- "Yes" --> G["Jailhouse"]
    F -- "No" --> H["Xen with Dom0less and null scheduler, Bao, or ACRN on x86"]
    E -- "No" --> I["Reconsider: SMP Linux with isolcpus, or AMP with OpenAMP"]
```

| Criterion | Questions to ask |
| --- | --- |
| Timing | Are worst-case bounds required and analyzable? Can cores be dedicated? |
| Isolation strength | Is hardware (IOMMU, MPU, firewalls) sufficient to enforce the isolation argument? |
| TCB size | How much code is in the safety or security argument? |
| Hardware support | Does the SoC have virtualization extensions, IOMMU, interrupt virtualization, and QoS controls? |
| BSP and ecosystem | Is the SoC supported by the hypervisor and Linux distribution you plan to use, and who maintains it? |
| Certification | Is evidence available for the exact version, configuration, and target? |
| Tooling and operations | How will you build, provision, update, debug, and monitor partitions in the field? |
| Licensing and support | Open source with community support, or commercial with a vendor contract? |

Not every SoC has the features a given hypervisor needs, such as a usable IOMMU or a GIC revision with virtualization support. Verify hardware compatibility before committing to a platform.

### Debugging and Observability

| Task | Tool or technique |
| --- | --- |
| Console access per partition | Dedicated UART per partition, or virtual console (`xl console`, Jailhouse hypervisor console) |
| List partitions and CPU placement | `xl list`, `xl vcpu-list`, `virsh vcpuinfo`, `jailhouse cell list` |
| Hypervisor log | `xl dmesg`, the Jailhouse console, KVM kernel log in `dmesg` |
| VM exit analysis | `perf kvm stat`, `trace-cmd` with KVM tracepoints, Xen `xentrace` |
| Resource view | `xentop`, `virsh domstats` |
| Latency and jitter | `cyclictest`, `hwlatdetect`, GPIO toggle plus an oscilloscope for end-to-end checks |
| Cache and bandwidth monitoring | `resctrl` monitoring files (x86), vendor performance counters |
| Faults | Hypervisor abort logs, stage-2 and IOMMU fault records, guest crash dumps |

Check the hypervisor's own debug facilities first when a guest hangs at boot. A guest that hangs before printing anything is often waiting on a device, interrupt, or memory region that the partition configuration did not map or route.

### Common Pitfalls

| Symptom | Likely cause |
| --- | --- |
| Real-time guest shows occasional multi-millisecond spikes | vCPU shares a core with emulation or I/O threads, host housekeeping on its core, or stage-2 faults from unpinned memory |
| Guest cannot see an assigned device | Missing IOMMU group assignment, wrong interrupt routing, or the device's clock or reset owned by another partition |
| Device works then wedges the system | Shared clock, reset, or pin-mux controller modified by two partitions |
| DMA corrupts another partition | Bus master not behind the IOMMU, or stage-2 and IOMMU tables misaligned |
| Control loop slows when another partition runs memory-heavy code | Shared LLC or memory-bandwidth interference with no partitioning |
| Latency worse after "enabling the hypervisor" than on bare metal | Emulated timers, trapped instructions, or interrupts routed through the hypervisor instead of direct injection |
| `null` scheduler refuses to start a domain | More vCPUs requested than free physical CPUs in the pool |
| Shared-memory messages occasionally corrupt | Missing memory barriers, mismatched cache attributes between partitions, or pointer values stored in the window |
| Boot succeeds once, fails after reboot | Reserved memory or CPU hand-off not repeatable (for example Jailhouse enable after CPUs were not released) |
| Safety partition stalls when the general partition crashes | Blocking, unbounded wait on a shared service from the safety partition |
| Update breaks the whole system | Hypervisor, device tree, and guest images versioned independently without a compatibility check |
| Timestamps disagree between partitions | Separate clocks without synchronization, or time offsets in guests |

**Conclusion**

Hypervisors and partitioning let one multicore SoC host safety, real-time, and general-purpose software that would otherwise need separate computers. The foundation is hardware virtualization: a privileged hypervisor mode, two-stage address translation, interrupt and timer virtualization, and an IOMMU to constrain DMA. On top of that, the designer chooses between dynamic hypervisors with flexible scheduling and static partitioning with dedicated cores, and decides which devices are passed through, paravirtualized, or served by another partition. Isolation at the architectural level is not the same as isolation in time, because shared caches, memory controllers, and interconnects still couple partitions and must be controlled with cache and bandwidth partitioning and verified by measurement. Safe systems keep the safety argument small, validate everything that crosses a partition boundary, and keep a safe-state mechanism that does not depend on the hypervisor. The reliable method for any platform is to define the partition configuration as code, measure contended worst-case latency on the real hardware, and repeat the measurement after every change.

**Related Topics**

- Nested paging, huge pages, and TLB behavior on Arm, x86, and RISC-V
- IOMMU and SMMU configuration, VFIO, and SR-IOV for robot I/O devices
- Interrupt controller virtualization: Arm GICv3/GICv4, Intel APICv, RISC-V AIA
- Xen internals: schedulers, CPU pools, Dom0less, driver domains, and stub domains
- KVM and QEMU real-time tuning, libvirt cputune, and vhost back-ends
- Jailhouse and Bao configuration, porting to a new board, and inmate development
- Cache coloring, Intel RDT, Arm MPAM, and memory bandwidth regulation
- OpenAMP, `remoteproc`, `rpmsg`, and virtio-based inter-partition messaging
- ARINC 653 partitioning, health monitoring, and schedule design
- Formal methods and the seL4 ecosystem for high-assurance partitioning
- Functional safety evidence: freedom from interference, safety manuals, and certification scope
- Secure boot, measured boot, and attestation for hypervisor-based systems
- Real-time containers versus virtual machines for non-critical workloads
- GPU and accelerator virtualization for perception workloads on robots
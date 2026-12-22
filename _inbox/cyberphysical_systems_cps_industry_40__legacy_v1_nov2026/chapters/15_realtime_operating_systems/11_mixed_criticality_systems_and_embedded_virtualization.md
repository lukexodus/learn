## Mixed Criticality Systems and Embedded Virtualization


### Overview and Motivation

A **Mixed-Criticality System (MCS)** integrates functions of different **criticality** (the severity of the consequence of a failure) on one shared computing platform. Typical examples are a brake controller (failure may cause injury) next to an infotainment or analytics function (failure causes inconvenience). **Embedded virtualization** is the main enabling technology. A thin privileged layer (a hypervisor or separation kernel) partitions CPUs, memory, interrupts, and devices among guest software stacks, so a fault in a low-criticality guest cannot propagate to a high-criticality one.

In Cyber-Physical Systems (CPS) and Industry 4.0, the pressure to consolidate comes from several directions:

- **Cost, size, weight, and power (SWaP-C):** fewer ECUs, controllers, wiring harnesses, and enclosures.
- **Software-defined functionality:** zonal and central-compute vehicle architectures, virtual PLCs, and software-defined machines that update features over the air.
- **Convergence of OT and IT:** real-time control must coexist with general-purpose OSes (Linux, containers), edge analytics, machine learning, OPC UA/MQTT gateways, and cloud agents on the same silicon.
- **Multicore migration:** modern MCUs and SoCs are multicore by default, so single-purpose single-core ECUs are disappearing.

**Key Points**

- Consolidation is safe only if **freedom from interference** (spatial, temporal, and communication) can be argued with evidence.
- Two complementary disciplines apply: **real-time scheduling theory** (how to schedule tasks of different criticality) and **platform partitioning** (how to isolate software on shared hardware).
- Virtualization isolates software but does not eliminate **hardware-level interference** (shared caches, memory controllers, interconnects). That needs explicit mitigation.
- The hypervisor becomes part of the **Trusted Computing Base (TCB)** and a potential single point of failure, so it must be small, verified, and certified to the highest criticality it hosts.
- Latencies, overheads, and feature support vary by hardware, hypervisor version, and configuration. Always verify against vendor documentation and measure on the target.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Criticality | Consequence class of a function failure (for example ASIL A–D, SIL 1–4, DAL A–E, or QM for non-safety) |
| Partition / cell / domain / VM | Isolated execution environment with its own memory, CPUs (or time slices), and devices |
| Spatial partitioning | Memory and device-access isolation between partitions |
| Temporal partitioning | Guaranteed CPU time and bounded interference in timing between partitions |
| Hypervisor | Privileged software that creates and manages partitions using hardware virtualization support |
| Separation kernel | Minimal kernel whose only job is to enforce partitioning and controlled information flow |
| Static partitioning | Fixed 1:1 assignment of CPUs, memory, and devices at configuration time, with no CPU overcommit |
| Freedom from Interference (FFI) | Absence of cascading failures from a lower-integrity element to a higher-integrity one (ISO 26262 term) |
| WCET | Worst-Case Execution Time, an upper bound on a task's execution time |
| TCB | The set of components that must be trusted to enforce the isolation policy |

### Criticality Levels in Safety Standards

| Domain | Standard | Levels (low → high) | Notes |
| --- | --- | --- | --- |
| Automotive | ISO 26262 | QM, ASIL A, B, C, D | Part 6 Annex D covers FFI. Part 9 covers coexistence of elements and ASIL decomposition |
| Industrial / generic | IEC 61508 | SIL 1–4 | Basis for many sector standards (for example machinery and process industry) |
| Avionics | DO-178C, DO-297 (IMA), ARINC 653 | DAL E → A | ARINC 653 defines time and space partitioning for Integrated Modular Avionics |
| Railway | EN 50128 / EN 50657 | SIL 0–4 | Software for railway control systems |
| Security overlay | IEC 62443, ISO/SAE 21434 | Security levels / CAL | Zones and conduits can map to partitions |
| Multicore guidance | EASA AMC 20-193 / FAA AC 20-193 (formerly CAST-32A) | n/a | Requires identification and mitigation of multicore interference channels |

A well-formed mixed-criticality design starts with a **criticality assignment** per software element. Either everything on the platform is developed to the highest level, which is expensive, or the platform provides isolation evidence so each element is developed only to its own level.

### Freedom from Interference

#### Interference Categories

1. **Spatial (memory):** a partition writes, reads, or corrupts memory, registers, or devices it does not own.
2. **Temporal (timing and execution):** a partition delays another through CPU monopolization, long interrupt-disabled sections, shared-resource contention, or blocking.
3. **Information exchange:** corrupted, delayed, repeated, lost, or spoofed messages pass between partitions.

#### Where Interference Occurs

| Channel | Mechanism | Typical mitigation |
| --- | --- | --- |
| CPU time | Overrunning task or guest, runaway ISR | Time partitions, execution-budget enforcement, hypervisor-owned timer |
| Memory access | Wild pointers, DMA to wrong region | MMU/MPU stage-2 tables, IOMMU/SMMU, read-only mappings |
| Shared last-level cache | Eviction by another core's working set | Cache coloring, cache way partitioning (Intel CAT, Arm MPAM), cache locking |
| DRAM and memory controller | Bank, row-buffer, and queue contention | Memory bandwidth regulation, bank partitioning, QoS regulators |
| Interconnect / buses | Arbitration contention | Hardware QoS, traffic shaping, priority configuration |
| Interrupts | Interrupt storms from a shared or misbehaving device | Interrupt routing per partition, rate limiting, interrupt affinity |
| Shared devices (NIC, GPU, storage) | Contention and driver faults | Passthrough with IOMMU, SR-IOV, dedicated device assignment, a safety-certified driver partition |
| Power / thermal | DVFS and throttling shared by all cores | Fixed operating points for safety partitions, thermal budgeting |
| Hypervisor itself | Shared scheduler, shared data structures | Minimal design, static allocation, formal verification |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="760" height="480" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Mixed-Criticality Platform on a Partitioning Hypervisor (svg_diagram)</title>
<rect x="0" y="0" width="760" height="480" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Mixed-Criticality Platform on a Partitioning Hypervisor (svg_diagram)</text>
<rect x="20" y="45" width="225" height="125" fill="#fdecea" stroke="#c62828" />
<text x="132" y="65" text-anchor="middle" font-weight="bold" fill="#7f1d1d">Partition A - HIGH criticality</text>
<rect x="32" y="78" width="201" height="32" fill="#ffffff" stroke="#c62828" />
<text x="132" y="99" text-anchor="middle" fill="#222222">Safety RTOS / AUTOSAR Classic</text>
<rect x="32" y="120" width="201" height="38" fill="#ffffff" stroke="#c62828" />
<text x="132" y="144" text-anchor="middle" fill="#222222">Control loops, own memory</text>
<rect x="267" y="45" width="225" height="125" fill="#fff4e0" stroke="#c27c0e" />
<text x="380" y="65" text-anchor="middle" font-weight="bold" fill="#5c3a00">Partition B - MEDIUM criticality</text>
<rect x="279" y="78" width="201" height="32" fill="#ffffff" stroke="#c27c0e" />
<text x="380" y="99" text-anchor="middle" fill="#222222">Safety monitor / diagnostics</text>
<rect x="279" y="120" width="201" height="38" fill="#ffffff" stroke="#c27c0e" />
<text x="380" y="144" text-anchor="middle" fill="#222222">Health and watchdog logic</text>
<rect x="515" y="45" width="225" height="125" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="627" y="65" text-anchor="middle" font-weight="bold" fill="#1d3b5c">Partition C - LOW criticality (QM)</text>
<rect x="527" y="78" width="201" height="32" fill="#ffffff" stroke="#3b6ea5" />
<text x="627" y="99" text-anchor="middle" fill="#222222">Linux / ROS 2 / HMI</text>
<rect x="527" y="120" width="201" height="38" fill="#ffffff" stroke="#3b6ea5" />
<text x="627" y="144" text-anchor="middle" fill="#222222">Containers, OPC UA, cloud link</text>
<line x1="132" y1="170" x2="132" y2="210" stroke="#444444" stroke-width="2" marker-end="url(#arr1)" />
<line x1="380" y1="170" x2="380" y2="210" stroke="#444444" stroke-width="2" marker-end="url(#arr1)" />
<line x1="627" y1="170" x2="627" y2="210" stroke="#444444" stroke-width="2" marker-end="url(#arr1)" />
<text x="392" y="196" fill="#444444">hypercalls, traps, virtual interrupts</text>
<rect x="20" y="212" width="720" height="100" fill="#fff9e6" stroke="#c27c0e" />
<text x="380" y="232" text-anchor="middle" font-weight="bold" fill="#5c3a00">Hypervisor / separation kernel (privileged: EL2, VMX root, H-mode)</text>
<rect x="32" y="244" width="165" height="58" fill="#ffffff" stroke="#c27c0e" />
<text x="114" y="268" text-anchor="middle" fill="#222222">CPU and time</text>
<text x="114" y="286" text-anchor="middle" fill="#222222">partitioning</text>
<rect x="207" y="244" width="165" height="58" fill="#ffffff" stroke="#c27c0e" />
<text x="289" y="268" text-anchor="middle" fill="#222222">Stage-2 memory</text>
<text x="289" y="286" text-anchor="middle" fill="#222222">and IOMMU</text>
<rect x="382" y="244" width="165" height="58" fill="#ffffff" stroke="#c27c0e" />
<text x="464" y="268" text-anchor="middle" fill="#222222">vIRQ and virtual</text>
<text x="464" y="286" text-anchor="middle" fill="#222222">timers</text>
<rect x="557" y="244" width="165" height="58" fill="#ffffff" stroke="#c27c0e" />
<text x="639" y="268" text-anchor="middle" fill="#222222">IPC and health</text>
<text x="639" y="286" text-anchor="middle" fill="#222222">monitor</text>
<line x1="380" y1="312" x2="380" y2="345" stroke="#444444" stroke-width="2" marker-end="url(#arr1)" />
<rect x="20" y="347" width="720" height="105" fill="#eeeeee" stroke="#666666" />
<text x="380" y="366" text-anchor="middle" font-weight="bold" fill="#222222">Hardware (shared resources are interference channels)</text>
<rect x="32" y="376" width="150" height="64" fill="#ffffff" stroke="#666666" />
<text x="107" y="404" text-anchor="middle" fill="#222222">CPU cores</text>
<text x="107" y="422" text-anchor="middle" fill="#222222">(pinned per partition)</text>
<rect x="192" y="376" width="150" height="64" fill="#ffffff" stroke="#c62828" stroke-dasharray="6,3" stroke-width="2" />
<text x="267" y="404" text-anchor="middle" fill="#222222">Shared last-level</text>
<text x="267" y="422" text-anchor="middle" fill="#222222">cache</text>
<rect x="352" y="376" width="170" height="64" fill="#ffffff" stroke="#c62828" stroke-dasharray="6,3" stroke-width="2" />
<text x="437" y="404" text-anchor="middle" fill="#222222">Memory controller</text>
<text x="437" y="422" text-anchor="middle" fill="#222222">and DRAM</text>
<rect x="532" y="376" width="198" height="64" fill="#ffffff" stroke="#c62828" stroke-dasharray="6,3" stroke-width="2" />
<text x="631" y="404" text-anchor="middle" fill="#222222">Interconnect, SMMU,</text>
<text x="631" y="422" text-anchor="middle" fill="#222222">I/O devices</text>
<text x="20" y="472" fill="#7f1d1d">Red dashed boxes = shared resources that need explicit interference mitigation</text>
</svg>

### Embedded Virtualization Fundamentals

#### Hardware Support

| Architecture | Virtualization support relevant to embedded MCS |
| --- | --- |
| Armv8-A (Cortex-A) | EL2 hypervisor mode, stage-2 address translation, GIC virtualization (virtual interrupts via list registers), virtual and physical generic timers, SMMU for DMA isolation |
| Armv8-R (Cortex-R52, R82) | EL2 with MPU-based memory partitioning, so deterministic partitioning without page-table walks. R82 adds an optional MMU at EL1 |
| Arm TrustZone | Two-world split (secure and non-secure). It is not general multi-partition virtualization, but it complements it (for example secure firmware and trusted execution) |
| x86-64 | Intel VT-x / AMD-V, nested paging (EPT/NPT), VT-d / AMD-Vi IOMMU, cache and memory-bandwidth allocation (Intel RDT) |
| RISC-V | Hypervisor (H) extension with two-stage translation, plus PMP and the IOMMU specification |
| Automotive MCUs (AURIX, RH850, S32) | Protection-set / MPU-based partitioning. Newer generations add hypervisor-style support [Unverified; check the specific MCU datasheet and safety manual] |

Refresher: **two-stage translation** means the guest OS maps guest-virtual to guest-physical addresses (stage 1), and the hypervisor maps guest-physical to real physical addresses (stage 2). The guest can never reach memory the hypervisor did not map.

#### Core Virtualization Mechanisms

- **CPU:** guest code runs in a lower privilege level. Sensitive operations trap to the hypervisor. For hard real-time, partitions are usually pinned 1:1 to cores (static partitioning), which avoids context-switch overhead and scheduler interference.
- **Memory:** stage-2 tables (or EL2 MPU regions) enforce spatial isolation. Large pages reduce TLB misses and the variability of translation.
- **Interrupts:** each physical interrupt is routed to exactly one partition. The hypervisor injects *virtual* interrupts, or hardware delivers them directly (GICv4-style direct injection, or passthrough of an exclusively assigned interrupt).
- **Timers:** each guest receives its own virtual timer. The hypervisor keeps a private timer for budget enforcement that guests cannot reprogram.
- **I/O:** device passthrough (fastest, with an IOMMU for DMA containment), paravirtualized devices (VirtIO), emulated devices (slowest), or hardware-assisted sharing (SR-IOV).

#### Architectural Approaches

| Approach | Description | Isolation strength | Overhead / flexibility | Typical use |
| --- | --- | --- | --- | --- |
| Single OS with OS-level protection | One kernel with memory and timing protection for its applications (for example AUTOSAR OS SC3/SC4, where an MPU isolates OS-Applications and budgets enforce timing) | Medium, because the kernel is in everyone's TCB | Very low overhead | Homogeneous ECU software |
| Asymmetric Multiprocessing (AMP) | Different OS instances on different cores, booted by firmware, communicating via shared memory (for example OpenAMP/RPMsg) | Depends on the hardware (MPU, firewalls) | Low overhead, but no guest isolation unless hardware-enforced | Linux plus RTOS on heterogeneous SoCs |
| Static-partitioning hypervisor | 1:1 CPU, memory, and device assignment, no scheduler | High | Near-native, minimal TCB | Safety-critical mixed workloads (for example Jailhouse, Bao) |
| Time-partitioning separation kernel / hypervisor | Fixed time windows per partition (ARINC 653 style) plus spatial isolation | Very high | Predictable, but lower utilization | Avionics, rail, high-assurance systems |
| General-purpose hypervisor (for example Xen, KVM) | Dynamic scheduling and overcommit | Moderate to high, depends on configuration | Flexible, higher variability | Infotainment, cloud-edge, soft real-time. Needs careful configuration for hard real-time |
| Microkernel-based | Small verified kernel (for example seL4), with services as user-level components | Very high | Flexible, with component-level design effort | High-assurance CPS |
| Containers | Namespaces and cgroups in one kernel | Low (shared kernel) | Very low | Not suitable for isolating high-criticality software on their own |

### Hypervisor and Separation Kernel Landscape

| Product / project | Style | Notes |
| --- | --- | --- |
| Jailhouse | Static partitioning, loaded from Linux | Linux becomes the root cell. Assigns CPUs, memory, and devices to cells with no overcommit. Open source |
| Bao | Static partitioning, Arm and RISC-V | Small open-source hypervisor for mixed-criticality embedded systems |
| Xen (including dom0less on Arm) | Type 1, general-purpose | Large ecosystem. Safety certification efforts exist [Unverified; status changes, check current state] |
| PikeOS | Separation kernel with hypervisor | ARINC 653-style partitioning. Commonly offered with certification evidence for several standards [Unverified; verify certificate scope per version and target] |
| QNX Hypervisor | Microkernel-based Type 1 | Common in automotive cockpit and ADAS consolidation [Unverified; certification scope varies] |
| seL4 | Verified microkernel | Machine-checked functional-correctness proofs for specific verified configurations and architectures. Check the current verified-configuration list |
| ACRN | Type 1 for x86 | Targets industrial and automotive. Supports mixed Linux and RTOS guests |
| Wind River Helix, Green Hills INTEGRITY Multivisor | Commercial partitioning platforms | Certification claims are version- and platform-dependent |
| Zephyr / FreeRTOS / AUTOSAR guests | Guest RTOS | Typically the high-criticality or real-time partition |

### Partitioning and Hierarchical Scheduling

#### ARINC 653-Style Time Partitioning

The hypervisor executes a repeating **major frame** divided into **partition windows**. Each partition runs only inside its windows, and a window is bounded by a hypervisor-owned timer, so a misbehaving guest cannot extend it. Inside a window, the guest's own scheduler (for example fixed-priority) schedules its tasks. This is **hierarchical scheduling**: the hypervisor schedules partitions (level 1) and each guest OS schedules its tasks (level 2).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" width="760" height="240" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Time-Partitioned Major Frame of 50 ms (svg_diagram)</title>
<rect x="0" y="0" width="760" height="240" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Time-Partitioned Major Frame of 50 ms (svg_diagram)</text>
<rect x="30" y="60" width="140" height="50" fill="#fdecea" stroke="#c62828" />
<text x="100" y="90" text-anchor="middle" fill="#222222">CTRL 10 ms</text>
<rect x="170" y="60" width="70" height="50" fill="#fff4e0" stroke="#c27c0e" />
<text x="205" y="90" text-anchor="middle" fill="#222222">MON 5</text>
<rect x="240" y="60" width="140" height="50" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="310" y="90" text-anchor="middle" fill="#222222">HMI 10 ms</text>
<rect x="380" y="60" width="140" height="50" fill="#fdecea" stroke="#c62828" />
<text x="450" y="90" text-anchor="middle" fill="#222222">CTRL 10 ms</text>
<rect x="520" y="60" width="70" height="50" fill="#fff4e0" stroke="#c27c0e" />
<text x="555" y="90" text-anchor="middle" fill="#222222">MON 5</text>
<rect x="590" y="60" width="112" height="50" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="646" y="90" text-anchor="middle" fill="#222222">HMI 8 ms</text>
<rect x="702" y="60" width="28" height="50" fill="#eeeeee" stroke="#666666" />
<text x="716" y="90" text-anchor="middle" font-size="10" fill="#222222">HV</text>
<line x1="30" y1="125" x2="730" y2="125" stroke="#444444" stroke-width="1" />
<text x="30" y="145" text-anchor="middle" font-size="11" fill="#222222">0</text>
<text x="170" y="145" text-anchor="middle" font-size="11" fill="#222222">10</text>
<text x="240" y="145" text-anchor="middle" font-size="11" fill="#222222">15</text>
<text x="380" y="145" text-anchor="middle" font-size="11" fill="#222222">25</text>
<text x="520" y="145" text-anchor="middle" font-size="11" fill="#222222">35</text>
<text x="590" y="145" text-anchor="middle" font-size="11" fill="#222222">40</text>
<text x="702" y="145" text-anchor="middle" font-size="11" fill="#222222">48</text>
<text x="730" y="160" text-anchor="middle" font-size="11" fill="#222222">50 ms</text>
<line x1="170" y1="180" x2="380" y2="180" stroke="#c62828" stroke-width="2" />
<text x="275" y="200" text-anchor="middle" fill="#7f1d1d">CTRL blackout 15 ms</text>
<line x1="520" y1="180" x2="730" y2="180" stroke="#c62828" stroke-width="2" />
<text x="625" y="200" text-anchor="middle" fill="#7f1d1d">CTRL blackout 15 ms</text>
<text x="380" y="228" text-anchor="middle" font-size="11" fill="#444444">HV = hypervisor overhead and slack. CTRL = high criticality, MON = safety monitor, HMI = low criticality</text>
</svg>

#### Supply Bound and Response Time under Partitioning

Let $sbf(t)$ be the **supply bound function**: the minimum CPU time a partition is guaranteed in any time interval of length $t$. For a fixed-priority guest, the worst-case response time of task $i$ is the smallest $t$ satisfying:

$$sbf(t) \ge C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{t}{T_j} \right\rceil C_j$$

where $C$ is the WCET, $B_i$ the blocking time, $T_j$ the period, and $hp(i)$ the set of higher-priority tasks in the same partition.

For the abstract **periodic resource model** $\Gamma(\Pi,\Theta)$ (budget $\Theta$ every period $\Pi$, arbitrary alignment), the worst-case blackout is $2(\Pi-\Theta)$ and a linear lower bound is:

$$lsbf(t) = \frac{\Theta}{\Pi}\left(t - 2(\Pi-\Theta)\right)$$

**Example**

The `CTRL` partition in the major frame above has windows at $[0,10)$ and $[25,35)$ ms, so it is exactly periodic with $\Pi=25$ ms and $\Theta=10$ ms. A single control task has $C=8$ ms, no higher-priority tasks, $B=0$, and $D=25$ ms.

- **Exact table-based analysis:** the worst case is release just after a window ends. The task waits the 15 ms gap and then runs 8 ms, so $R = 15 + 8 = 23$ ms $\le 25$ ms. Schedulable.
- **Abstract model with arbitrary alignment:** $lsbf(t) = 0.4\,(t-30)$. Requiring $lsbf(t) \ge 8$ gives $t \ge 50$ ms, which exceeds $D=25$ ms. Not schedulable.

**Output**

The exact analysis of the static window table accepts the task set (23 ms response time). The conservative abstract model rejects it. When the hypervisor uses a static, aligned table, analyze that table directly rather than the generic resource model.

#### Choosing Time Windows

- Align time-critical task releases with partition windows (time-triggered release), or accept a blackout term in the response time.
- Provide windows at least as often as the shortest period of the partition's tasks.
- Reserve slack for hypervisor overhead, partition switch cost, and cache and TLB warm-up after a switch. Flush or partition caches to avoid cross-partition timing channels.
- Prefer static 1:1 CPU assignment when utilization allows. It removes partition-switch overhead and temporal coupling on the same core.

### Mixed-Criticality Real-Time Scheduling Theory

Within a single partition (or a single OS), tasks of different criticality may share a core. Classical scheduling analysis uses one WCET per task. Mixed-criticality theory recognizes that WCET estimates are less trustworthy at higher assurance: a high-criticality certification authority demands a more pessimistic $C_i$ than the system designer's own measurement.

#### Vestal Model (Dual Criticality)

Each sporadic task $\tau_i$ has criticality $L_i \in \{LO, HI\}$, period $T_i$, deadline $D_i$, and two WCET estimates with $C_i(LO) \le C_i(HI)$ for HI tasks (LO tasks only have $C_i(LO)$).

- The system starts in **LO mode**. All tasks must meet deadlines while every job stays within $C_i(LO)$.
- If any HI job executes beyond $C_i(LO)$ without completing, the system switches to **HI mode**. HI tasks must still meet their deadlines with budgets $C_i(HI)$. LO tasks may be suspended or degraded.

```mermaid
stateDiagram-v2
    [*] --> LO_MODE
    LO_MODE --> LO_MODE : all jobs finish within LO budgets
    LO_MODE --> HI_MODE : HI job exceeds its LO budget without completing
    HI_MODE --> HI_MODE : HI tasks guaranteed, LO tasks suspended or degraded
    HI_MODE --> LO_MODE : idle instant reached, normal service restored
```

Utilization notation for dual criticality:

$$U_{LO}^{LO}=\sum_{L_i=LO}\frac{C_i(LO)}{T_i},\qquad U_{HI}^{LO}=\sum_{L_i=HI}\frac{C_i(LO)}{T_i},\qquad U_{HI}^{HI}=\sum_{L_i=HI}\frac{C_i(HI)}{T_i}$$

Mode-switch detection needs **execution-time budget monitoring** with a timer that the monitored software cannot reprogram. In a hypervisor, this is naturally a hypervisor-owned timer or performance counter.

#### AMC-rtb (Adaptive Mixed Criticality, Fixed Priority)

For fixed-priority scheduling, the response time in LO mode for task $i$ is the usual fixed-point iteration:

$$R_i^{LO} = C_i(LO) + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{LO}}{T_j} \right\rceil C_j(LO)$$

For a HI task $i$, the response time across a mode switch, in which LO tasks are dropped but those that already ran in LO mode are bounded by their LO-mode response, is:

$$R_i^{*} = C_i(HI) + \sum_{j \in hpH(i)} \left\lceil \frac{R_i^{*}}{T_j} \right\rceil C_j(HI) + \sum_{k \in hpL(i)} \left\lceil \frac{R_i^{LO}}{T_k} \right\rceil C_k(LO)$$

where $hpH(i)$ and $hpL(i)$ are the higher-priority HI-criticality and LO-criticality tasks. The task set is schedulable if $R_i^{LO} \le D_i$ for all tasks and $R_i^{*} \le D_i$ for all HI tasks.

**Example**

| Task | Crit. | $C(LO)$ | $C(HI)$ | $T=D$ (ms) | Priority |
| --- | --- | --- | --- | --- | --- |
| $\tau_A$ | LO | 1 | n/a | 5 | Highest |
| $\tau_B$ | HI | 2 | 4 | 10 | Medium |
| $\tau_C$ | HI | 3 | 6 | 20 | Lowest |

LO-mode response times:

- $R_A^{LO}=1$.
- $R_B^{LO}$: $2 + \lceil 3/5 \rceil \cdot 1 = 3$ (stable).
- $R_C^{LO}$: start at 3, then $3+1+2=6$, then $3+2+2=7$, then 7 (stable).

HI-mode (switch) response times:

- $R_B^{*} = 4 + \lceil 3/5 \rceil \cdot 1 = 5$.
- $R_C^{*}$: the LO-task term is $\lceil 7/5 \rceil \cdot 1 = 2$. Start at 8, then $6+\lceil 8/10 \rceil 4+2=12$, then $6+\lceil 12/10 \rceil 4+2=16$, then 16 (stable).

**Output**

$R_B^{*}=5$ ms $\le 10$ ms and $R_C^{*}=16$ ms $\le 20$ ms. The task set is AMC-rtb schedulable.

#### EDF-VD (Earliest Deadline First with Virtual Deadlines)

For implicit-deadline sporadic tasks on one core, EDF-VD shortens the deadlines of HI tasks in LO mode to **virtual deadlines** $D_i' = x\,T_i$ with $0<x<1$. This forces HI tasks to finish early, which leaves slack to absorb overruns after a mode switch. A sufficient condition is:

$$x = \frac{U_{HI}^{LO}}{1-U_{LO}^{LO}},\qquad x\,U_{LO}^{LO}+U_{HI}^{HI}\le 1$$

EDF-VD has a documented processor speedup bound of $4/3$ for dual-criticality implicit-deadline task sets.

**Example**

HI tasks: $\tau_1=(C(LO)=2, C(HI)=4, T=10)$ and $\tau_2=(3, 6, 20)$. LO task: $\tau_3=(C=3, T=10)$.

- $U_{HI}^{LO}=0.2+0.15=0.35$, $U_{HI}^{HI}=0.4+0.3=0.7$, $U_{LO}^{LO}=0.3$.
- $x = 0.35/(1-0.3) = 0.5$.
- Check: $0.5 \cdot 0.3 + 0.7 = 0.85 \le 1$.
- Virtual deadlines in LO mode: $D_1'=5$ ms and $D_2'=10$ ms.

**Output**

The task set is EDF-VD schedulable with $x=0.5$.

#### Other Approaches and Practical Notes

| Approach | Idea |
| --- | --- |
| Static Mixed Criticality (SMC) | Fixed priorities where LO tasks are budget-capped to $C_i(LO)$ at all times |
| Priority assignment (Audsley OPA, criticality-as-priority) | Search for or choose priority orders compatible with the analysis |
| Server-based (sporadic server, Constant Bandwidth Server) | Wrap each criticality class in a budgeted server for temporal isolation |
| Imprecise or degraded service | Instead of dropping LO tasks, reduce their rate or quality after a mode switch |
| Partitioned multicore MC scheduling | Assign tasks to cores by criticality and utilization, then apply single-core MC tests per core |
| Time-triggered tables | All behavior is precomputed, which gives simple certification arguments |

In CPS, dropping low-criticality work entirely (as in the textbook model) is often unacceptable (for example loss of HMI or diagnostics). Practical systems use **graceful degradation** policies and **mode-change protocols** defined at design time. The Vestal model's assumption that $C_i(HI)$ is a trustworthy bound is itself a certification-driven convention, not a physical guarantee.

### Multicore Interference Management

Spatial partitioning does not stop one core from slowing another by saturating a shared resource. Hence the WCET of a high-criticality task on a loaded multicore can be much larger than in isolation.

#### Simple Interference Model

For a task with pure compute time $C^{comp}$ and $M$ shared-memory requests of service time $L$, on a platform with $N$ cores and fair round-robin arbitration, a pessimistic bound is:

$$C^{mc} \le C^{comp} + M\cdot N\cdot L$$

Real memory controllers (bank state, row buffers, write batching) are more complex, so treat this as a coarse model for reasoning, not a certification-grade bound.

**Example**

$C^{comp}=3$ ms, $M=20{,}000$ requests, $L=100$ ns, $N=4$ cores.

- Isolated: $3 + 20{,}000 \cdot 100\text{ ns} = 3 + 2 = 5$ ms.
- Worst case under contention: $3 + 20{,}000 \cdot 4 \cdot 100\text{ ns} = 3 + 8 = 11$ ms.

**Output**

Interference inflates the WCET from 5 ms to 11 ms (factor 2.2). Partitioning mechanisms aim to cut this factor and make it analyzable.

#### Cache Partitioning by Page Coloring

Page coloring uses physical address bits that index the cache but lie above the page offset. The hypervisor allocates physical pages (through stage-2 mappings) so each partition's pages map only to a subset of cache sets.

**Example**

A 1 MiB, 16-way, 64-byte-line, physically-indexed cache with 4 KiB pages:

- Sets $= 1\,\text{MiB} / (64 \cdot 16) = 1024$, so 10 index bits (address bits 6–15).
- Page offset is bits 0–11, so index bits 12–15 are "color" bits, giving $2^4 = 16$ colors. Equivalently, colors $= \frac{\text{cache size}}{\text{ways} \cdot \text{page size}} = \frac{1\,\text{MiB}}{16 \cdot 4\,\text{KiB}} = 16$.
- Color of a page $= (PA \gg 12) \bmod 16$.
- Assigning 4 colors to the high-criticality partition gives it an exclusive $\frac{4}{16}\cdot 1\,\text{MiB} = 256$ KiB of cache.

**Output**

The high-criticality partition gets a private 256 KiB cache slice. Costs are reduced effective cache for everyone, incompatibility with large (huge) pages that span colors, and added memory-management complexity.

Alternatives are hardware **way partitioning** (Intel CAT, Arm MPAM) and **cache locking** (platform-specific).

#### Memory Bandwidth Regulation

A per-core or per-partition **budget** of memory transactions per regulation period is enforced with performance counters (software regulators such as MemGuard) or hardware QoS regulators. When a core exhausts its budget, it is throttled until the next period.

**Example**

Guaranteed 1 GB/s per core with a 1 ms regulation period gives a budget of $1\,\text{GB/s} \cdot 1\,\text{ms} = 1$ MB per period, which at a 64-byte line size is $10^6/64 = 15{,}625$ cache-line transfers per period.

**Output**

Each core is limited to 15,625 line fills per millisecond, so the worst-case demand of the other cores on the shared memory path is bounded and can be included in the WCET analysis.

#### Further Mitigations

- **DRAM bank partitioning** (for example PALLOC-style page allocation) so partitions use disjoint banks.
- **Core isolation:** pin partitions, disable or avoid SMT for high-criticality cores, and keep interrupts off those cores.
- **Single-core equivalence (SCE):** a goal in which the multicore timing of a partition is no worse than a bounded factor of its single-core timing.
- **Interference-aware testing:** run stress ("adversary") workloads on all other cores while measuring the high-criticality WCET, and combine measurement with static analysis. Certification guidance for multicore avionics (AMC 20-193 / AC 20-193) expects identification of interference channels and evidence of their mitigation.

### Interrupt and I/O Virtualization

#### Interrupt Path and Latency

A virtualized interrupt typically involves: hardware exception entry → hypervisor routing → virtual interrupt injection → guest ISR entry. A rough additive model is:

$$L_{virt} = L_{hw} + L_{trap} + L_{route} + L_{inject} + L_{guest}$$

**Example** (illustrative values only, not benchmarks [Unverified; platform- and hypervisor-dependent])

| Path | Hardware entry | Hypervisor trap and routing | Injection | Guest ISR entry | Total |
| --- | --- | --- | --- | --- | --- |
| Emulated / routed through hypervisor | 0.3 µs | 2.0 µs | 1.5 µs | 0.5 µs | 4.3 µs |
| Direct assignment (interrupt delivered to the guest) | 0.3 µs | 0 | 0 | 0.5 µs | 0.8 µs |

**Output**

Direct interrupt assignment to a pinned partition removes most hypervisor-induced latency and jitter. Use it for hard real-time interrupts (for example motor-control PWM and ADC). Use injected virtual interrupts only for less time-critical devices.

#### Device Sharing Models

| Model | Mechanism | Isolation | Real-time suitability |
| --- | --- | --- | --- |
| Passthrough | Device exclusively assigned to one partition, DMA confined by IOMMU/SMMU | High | Excellent |
| Paravirtual (VirtIO) | Guest uses a standard virtual device. A backend in another partition or the hypervisor services it | Medium. The backend is a shared dependency | Good if the backend is bounded and prioritized |
| Emulated | Hypervisor emulates a legacy device | Medium | Poor (many traps) |
| SR-IOV / hardware virtual functions | Device exposes multiple isolated functions | High | Very good |
| Dedicated I/O partition (driver VM) | One partition owns the device and serves the others | Depends on the driver's criticality | Good, but it is a shared dependency and must be sized to its highest-criticality client |

For Industry 4.0 networking, a NIC with **Time-Sensitive Networking (IEEE 802.1Qbv time-aware shaping)** should be assigned by passthrough or SR-IOV so gate schedules are not disturbed by software virtual switching [Unverified; depends on NIC and driver support].

### Inter-Partition Communication

| Mechanism | Description | Notes |
| --- | --- | --- |
| Shared memory + doorbell | A region mapped into two partitions, plus a notification interrupt | Fastest. Must be carefully designed (see below). Used by ivshmem, VirtIO vrings, and OpenAMP |
| ARINC 653 sampling port | Latest-value message, non-blocking, with a validity flag from a refresh period | Ideal for periodic sensor and command data |
| ARINC 653 queuing port | FIFO message queue with a bounded depth | For events and commands that must not be lost |
| Hypercall-based messages | Copy through the hypervisor | Stronger isolation, higher latency |
| OpenAMP (RPMsg / remoteproc) | Message-passing standard for heterogeneous multicore, built on VirtIO | Common with Linux on Cortex-A plus an RTOS on Cortex-M/R |
| Network loopback (TSN, CAN-FD, Ethernet) | Treat the partition like a separate node | Strong isolation, higher latency and overhead |

**Design principles**

1. **Integrity-aware direction:** high-criticality data may flow to low-criticality consumers read-only (no write-up). Data from a lower-criticality producer into a high-criticality consumer must be treated as untrusted input.
2. **Never block a high-criticality partition on a lower-criticality one.** Use non-blocking, bounded operations with timeouts.
3. **Single-writer fields:** each index or flag is written by one side only.
4. **Copy, then validate (avoid time-of-check/time-of-use):** copy the message into private memory before checking lengths and contents.
5. **Add end-to-end protection:** sequence numbers, CRC/checksums, and freshness timeouts, as in AUTOSAR E2E.

**Example** (single-producer / single-consumer ring in shared memory; the high-criticality consumer distrusts the producer)

```c
#include <stdint.h>
#include <stdbool.h>
#include <stdatomic.h>
#include <string.h>

#define RING_SLOTS 64u          /* power of two */
#define MSG_MAX    48u

typedef struct {
    uint32_t seq;
    uint16_t len;
    uint8_t  payload[MSG_MAX];
} slot_t;

typedef struct {
    _Alignas(64) _Atomic uint32_t head;   /* written by producer only */
    _Alignas(64) _Atomic uint32_t tail;   /* written by consumer only */
    slot_t slots[RING_SLOTS];
} ring_t;

/* Producer side (low-criticality partition). It never blocks. */
bool ring_push(ring_t *r, const void *p, uint16_t len, uint32_t seq)
{
    if (len > MSG_MAX) return false;
    uint32_t h = atomic_load_explicit(&r->head, memory_order_relaxed);
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_acquire);
    if ((uint32_t)(h - t) >= RING_SLOTS) return false;       /* full */

    slot_t *s = &r->slots[h & (RING_SLOTS - 1u)];
    s->seq = seq;
    s->len = len;
    memcpy(s->payload, p, len);
    atomic_store_explicit(&r->head, h + 1u, memory_order_release);
    return true;
}

/* Consumer side (high-criticality partition). It validates everything. */
bool ring_pop(ring_t *r, uint8_t out[MSG_MAX], uint16_t *out_len, uint32_t *out_seq)
{
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_relaxed);
    uint32_t h = atomic_load_explicit(&r->head, memory_order_acquire);
    uint32_t used = (uint32_t)(h - t);

    if (used == 0u) return false;                   /* empty */
    if (used > RING_SLOTS) return false;            /* corrupt head from untrusted peer */

    slot_t local = r->slots[t & (RING_SLOTS - 1u)]; /* copy first, validate the copy */
    if (local.len > MSG_MAX) {                      /* reject malformed length */
        atomic_store_explicit(&r->tail, t + 1u, memory_order_release);
        return false;
    }
    memcpy(out, local.payload, local.len);
    *out_len = local.len;
    *out_seq = local.seq;
    atomic_store_explicit(&r->tail, t + 1u, memory_order_release);
    return true;
}
```

Behavior on a real platform depends on the memory attributes of the shared region (cacheable versus non-cacheable, shareability) and the architecture's memory model. Validate with the platform's barrier and cache-maintenance rules. If the shared region is mapped non-cacheable, throughput is lower but cache-coherence issues disappear.

### Health Monitoring, Fault Containment, and Recovery

The hypervisor is the only component that can reliably contain a faulty partition. Typical triggers include stage-2 or MPU access violations, budget overruns, watchdog expiry, invalid hypercalls, and device errors (IOMMU faults).

```mermaid
flowchart TD
    F[Fault detected - MMU or MPU violation, budget overrun, watchdog miss, invalid hypercall] --> H[Hypervisor exception handler]
    H --> C{Partition criticality and configured policy}
    C -->|LOW partition| R1[Halt partition, scrub memory, restart from clean image]
    C -->|MEDIUM partition| R2[Restart partition and notify safety monitor]
    C -->|HIGH partition| R3[Switch to redundant or degraded channel, enter safe state]
    R1 --> L[Log event to protected store and notify supervisor]
    R2 --> L
    R3 --> L
    L --> S[Safety monitor decides system mode]
```

**Recovery policy elements**

- **Restart types:** cold (full reinitialization from a verified image) and warm (retain some state). A restarted LO partition must not be able to corrupt shared state on its way up.
- **Watchdog hierarchy:** the hardware watchdog is owned by the hypervisor or a safety partition. Guests only "kick" it through a monitored interface. Windowed watchdogs detect both late and early service.
- **Independent monitoring:** a safety monitor partition (or external safety MCU) checks plausibility and liveness of the high-criticality function.
- **Diagnostics and logging:** fault records must survive restarts (protected memory or non-volatile storage) and be exportable for field analysis.
- **Fail-operational vs fail-safe:** some CPS (for example automated driving) need redundant hardware, because a single SoC cannot be the only path to a safe state.

### Security Considerations

- **Secure boot and measured boot:** a chain of trust from ROM or hardware root of trust through firmware, hypervisor, and each guest image. Signature failures should keep the affected partition from starting.
- **Minimal TCB:** a small hypervisor with no dynamic memory allocation reduces both attack surface and verification cost.
- **Isolation of untrusted code:** Linux and containers reachable from IT networks belong in a low-criticality, network-facing partition, separated from the control partition. A compromise of the LO partition must not yield write access to HI memory, devices, or network gates.
- **Side channels:** shared caches and DRAM can leak information across partitions. Cache coloring and bandwidth regulation, used for timing, also reduce some channels. Complete mitigation is platform-specific and needs separate analysis.
- **Mapping zones to partitions:** IEC 62443 zones and conduits can be mapped to partitions and controlled communication channels, with the hypervisor enforcing the conduit policy [Inference; the actual mapping is a design decision that must be assessed per system].
- **Update safety:** A/B partitioned images, signed updates, rollback protection, and independent update of the LO partition without recertifying the HI partition (a key benefit of strong isolation).

### Boot and Lifecycle

```mermaid
flowchart TD
    A[ROM boot loader] --> B[Verify and load secure firmware, for example TF-A or vendor HSM boot]
    B --> C[Verify hypervisor image signature]
    C --> D[Hypervisor init - EL2 setup, stage-2 tables, IOMMU, vGIC, timers]
    D --> E[Create partitions from static configuration]
    E --> F[Verify and load each guest image]
    F --> G[Start HIGH partition first, then MEDIUM, then LOW]
    G --> H[Run with time and space partitioning enforced]
    H --> I{Health event}
    I -->|partition fault| J[Contain and restart partition]
    I -->|hypervisor fault| K[Safe state or system reset]
    J --> H
```

### Configuration Examples

#### Example 1: Jailhouse Cell Configuration and Workflow

Jailhouse is loaded from a running Linux, which becomes the **root cell**. Additional **cells** receive dedicated CPUs, memory, and devices, with no overcommit and no hypervisor scheduler. The cell description is a C structure compiled into a binary configuration. The abridged example below shows the structure. Addresses, IRQ numbers, and the config revision are board- and version-specific, so treat them as illustrative.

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
        .name = "rtos-cell",
        .flags = JAILHOUSE_CELL_PASSIVE_COMMREG,
        .cpu_set_size = sizeof(config.cpus),
        .num_memory_regions = ARRAY_SIZE(config.mem_regions),
        .num_irqchips = ARRAY_SIZE(config.irqchips),
    },

    .cpus = { 0x8 },                      /* bitmap: CPU 3 only (illustrative) */

    .mem_regions = {
        /* RTOS RAM, loadable by the root cell (illustrative addresses) */
        {
            .phys_start = 0x7f000000,
            .virt_start = 0x00000000,
            .size       = 0x00400000,
            .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE |
                     JAILHOUSE_MEM_EXECUTE | JAILHOUSE_MEM_LOADABLE,
        },
        /* UART passthrough for the cell (illustrative) */
        {
            .phys_start = 0x30860000,
            .virt_start = 0x30860000,
            .size       = 0x1000,
            .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE | JAILHOUSE_MEM_IO,
        },
        /* Shared-memory communication region with the root cell (illustrative) */
        {
            .phys_start = 0x7e000000,
            .virt_start = 0x7e000000,
            .size       = 0x00100000,
            .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE | JAILHOUSE_MEM_ROOTSHARED,
        },
    },

    .irqchips = {
        /* GIC distributor, UART interrupt assigned to this cell (illustrative) */
        {
            .address = 0x38800000,
            .pin_base = 32,
            .pin_bitmap = { 1 << (58 - 32) },
        },
    },
};
```

Typical command workflow on the root-cell Linux:



```
modprobe jailhouse
jailhouse enable /etc/jailhouse/board-root.cell
jailhouse cell create /etc/jailhouse/rtos-cell.cell
jailhouse cell load rtos-cell rtos.bin -a 0x0
jailhouse cell start rtos-cell
```

**Key Points**

- The root cell is Linux, so Linux must be trusted for management-plane operations (loading and starting cells). Once a cell runs, the hypervisor enforces its CPU, memory, and device boundaries.
- Because the RTOS cell owns a CPU and its assigned interrupts exclusively, there is no hypervisor scheduling jitter. Residual interference comes from shared caches, memory, and interconnects.

#### Example 2: ARINC 653-Style Static Configuration and APEX Code

The static configuration defines the major frame, partition windows, memory, and communication channels. The XML below is illustrative of the information content. The real ARINC 653 configuration schema and vendor tooling differ in detail.

```xml
<Module Name="ControlModule" MajorFrame="50ms">
  <Partition Name="CTRL" Criticality="HIGH"   Memory="2MiB" Core="0"/>
  <Partition Name="MON"  Criticality="MEDIUM" Memory="1MiB" Core="0"/>
  <Partition Name="HMI"  Criticality="LOW"    Memory="64MiB" Core="0"/>

  <Schedule>
    <Window Partition="CTRL" Offset="0ms"  Duration="10ms"/>
    <Window Partition="MON"  Offset="10ms" Duration="5ms"/>
    <Window Partition="HMI"  Offset="15ms" Duration="10ms"/>
    <Window Partition="CTRL" Offset="25ms" Duration="10ms"/>
    <Window Partition="MON"  Offset="35ms" Duration="5ms"/>
    <Window Partition="HMI"  Offset="40ms" Duration="8ms"/>
  </Schedule>

  <Channel Type="Sampling" From="HMI.SETPOINT_OUT" To="CTRL.SETPOINT_IN" MaxSize="16"/>
  <Channel Type="Sampling" From="CTRL.STATUS_OUT"  To="HMI.STATUS_IN"   MaxSize="32"/>
</Module>
```

A partition's process using the APEX interface (the process-creation and partition-initialization boilerplate is omitted, and the vendor header defines the exact types):

```c
#include "apex.h"   /* vendor header; types follow ARINC 653 Part 1 */

static SAMPLING_PORT_ID_TYPE setpoint_in;
static SAMPLING_PORT_ID_TYPE actuator_cmd_out;

void ctrl_init(void)
{
    RETURN_CODE_TYPE rc;
    CREATE_SAMPLING_PORT("SETPOINT_IN", 16, DESTINATION, 50000000LL /* 50 ms in ns */,
                         &setpoint_in, &rc);
    CREATE_SAMPLING_PORT("ACTUATOR_OUT", 16, SOURCE, 0LL, &actuator_cmd_out, &rc);
    SET_PARTITION_MODE(NORMAL, &rc);
}

void ctrl_process(void)       /* periodic process */
{
    RETURN_CODE_TYPE rc;
    MESSAGE_SIZE_TYPE len;
    VALIDITY_TYPE valid;
    int32_t setpoint;
    int32_t cmd;

    for (;;) {
        READ_SAMPLING_MESSAGE(setpoint_in, (MESSAGE_ADDR_TYPE)&setpoint, &len, &valid, &rc);

        if (rc == NO_ERROR && valid == VALID && len == sizeof setpoint) {
            cmd = Control_Step(setpoint);
        } else {
            cmd = Control_SafeFallback();   /* stale or invalid input: use a safe value */
        }

        WRITE_SAMPLING_MESSAGE(actuator_cmd_out, (MESSAGE_ADDR_TYPE)&cmd, sizeof cmd, &rc);
        PERIODIC_WAIT(&rc);
    }
}
```

**Key Points**

- Sampling ports never block and carry a validity flag derived from the refresh period, which suits a high-criticality consumer reading data from a low-criticality producer.
- The control process handles stale or invalid input explicitly instead of trusting the peer.

### Verification, Certification, and Tooling

| Aspect | Practice |
| --- | --- |
| Safety case | Argue FFI per interference category with evidence (hardware features used, hypervisor configuration, tests, analysis) |
| Hypervisor qualification | Use a hypervisor with certification evidence for the target level (for example ASIL D, SIL 3/4, DAL A) and verify that it covers the exact version, MCU, and configuration. Otherwise qualify it as an SEooC (Safety Element out of Context) with a safety manual |
| Static configuration verification | Tools check for overlapping memory regions, invalid device assignments, window overlap, and schedule consistency |
| Timing analysis | Combine static WCET analysis, measurement with stress workloads, and schedulability analysis of the hierarchical schedule |
| Testing | Fault injection (illegal accesses, overruns, interrupt storms, malformed messages), robustness testing of every inter-partition interface |
| Formal methods | Machine-checked proofs for kernel properties (for example seL4) or model checking of partition protocols and configurations |
| Monitoring in operation | Runtime budget monitors, performance-counter based interference detection, and logging |

Reference toolchain flow: system requirements and criticality assignment → partition architecture → static configuration → code generation and integration → configuration verification → timing and interference analysis → safety evidence assembly.

### Industry 4.0 and CPS Use Cases

| Domain | Mixed-criticality consolidation |
| --- | --- |
| Automotive central compute / zonal controllers | ASIL-rated control or AUTOSAR Classic partition next to a cockpit or Android/Linux partition and ADAS accelerators on one SoC |
| Industrial automation (virtual PLC, software-defined PLC) | Hard real-time IEC 61131-3/61499 runtime in an isolated partition, with Linux handling OPC UA, MQTT, edge analytics, and engineering tools |
| Robotics | Hard real-time motion control in an RTOS partition, ROS 2 perception and planning on Linux, and a safety monitor enforcing speed and separation limits |
| Avionics / IMA | Multiple DAL-rated applications sharing a module under ARINC 653 |
| Railway | Safety-related signaling functions alongside diagnostics and passenger information |
| Medical devices | Therapy-control software isolated from user interface and connectivity stacks |
| Energy and smart grid | Protection relay logic isolated from remote-access and analytics software |

### Design Guidelines and Pitfalls

1. **Start from the criticality assignment**, then minimize the number of criticality levels per core and per shared resource.
2. **Prefer static partitioning** with pinned CPUs and passthrough for hard real-time devices. Add dynamic features only where analysis supports them.
3. **Treat shared hardware as interference channels:** inventory them, mitigate them, and measure under adversarial load.
4. **Keep the hypervisor out of the critical path** (direct interrupt assignment, no emulation for hard real-time devices).
5. **Do not let a high-criticality partition depend on a low-criticality service** (a shared driver VM, a Linux-hosted time source, or a network stack) unless that dependency is itself integrity-rated and monitored.
6. **Own timers, watchdogs, and reset lines in the hypervisor or a safety partition**, never in an untrusted guest.
7. **Do not forget the root-of-trust and management plane** (the Linux root cell in Jailhouse, a dom0 in Xen). They can start, stop, or load partitions, so they belong in the safety and security argument.
8. **Budget for partition-switch and cache-warmup costs** when using time-partitioned sharing of a core.
9. **Specify degraded modes up front**, including what happens to LO functionality after a mode switch and how normal service resumes.
10. **Version-lock the platform:** hypervisor version, firmware, MCU silicon revision, and configuration are all part of the certified artifact. Behavior and errata can differ across versions.

**Conclusion**

Mixed-criticality systems let CPS and Industry 4.0 platforms consolidate safety-critical control, monitoring, and general-purpose computing on shared multicore hardware. This is safe only when software of different assurance levels is isolated in space, time, and communication, and when that isolation is backed by evidence. Embedded virtualization provides the structural isolation through stage-2 memory protection, IOMMUs, time and CPU partitioning, and controlled interrupts and I/O. Mixed-criticality scheduling theory (Vestal model, AMC, EDF-VD) and multicore interference control (cache coloring, bandwidth regulation, core pinning) provide the timing guarantees. Together with health monitoring, secure boot, and a minimal, certified TCB, they form the foundation of modern safety-relevant, software-defined machines.

**Related Topics**

- ARINC 653 APEX services, health-monitoring tables, and IMA (DO-297) integration
- ISO 26262 Part 6 Annex D (freedom from interference), ASIL decomposition, and SEooC
- Multicore interference analysis: AMC 20-193 / AC 20-193 (CAST-32A), WCET under contention, and measurement-based probabilistic timing analysis
- Cache and memory partitioning hardware: Intel RDT (CAT/MBA), Arm MPAM, QoS regulators, and DRAM bank partitioning
- Mixed-criticality scheduling extensions: multicore MC scheduling, imprecise computation, and mode-change protocols
- Hypervisors and separation kernels: seL4 (CAmkES/Microkit), PikeOS, Xen on Arm, Bao, Jailhouse, ACRN, and QNX Hypervisor
- Hardware virtualization architecture: Armv8-A EL2, GIC virtualization, SMMU, Armv8-R MPU virtualization, and the RISC-V H-extension
- OpenAMP, RPMsg, VirtIO, and heterogeneous multicore communication
- AUTOSAR Classic and Adaptive Platforms on hypervisors, and software-defined vehicle architectures
- Virtual PLCs, IEC 61499, OPC UA over TSN, and real-time containers for industrial edge
- Secure boot, TrustZone/OP-TEE, hardware security modules, and IEC 62443 zone-and-conduit design
- Fault tolerance in CPS: redundancy, lockstep cores, fail-operational architectures, and runtime monitoring
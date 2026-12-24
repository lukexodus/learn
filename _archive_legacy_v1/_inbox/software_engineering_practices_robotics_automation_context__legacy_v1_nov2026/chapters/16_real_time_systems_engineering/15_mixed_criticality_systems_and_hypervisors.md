## Mixed Criticality Systems and Hypervisors


A mixed-criticality system (MCS) hosts functions of different criticality, meaning different consequences of failure, on one shared computing platform. A hypervisor, separation kernel, or equivalent partitioning mechanism enforces the isolation that lets a low-assurance function (for example, a ROS 2 perception stack) coexist with a high-assurance function (for example, a safe-stop monitor) without compromising the assurance of the latter. This topic covers the scheduling theory, the hardware interference problem, hypervisor architectures, practical configuration, and the safety evidence needed in robotics and automation.

### Fundamentals

#### Criticality

Criticality expresses the severity of the consequences if a function fails or misses its timing. It is assigned through hazard analysis and risk assessment (HARA, or risk assessment per ISO 12100 for machinery), not by how "important" a function feels. The same software component can carry different criticality in different systems.

| Domain | Standard | Levels (low to high) |
| --- | --- | --- |
| Avionics | DO-178C | DAL E, D, C, B, A |
| Automotive / mobile robots on roads | ISO 26262 | QM, ASIL A, B, C, D |
| Generic electrical/electronic/programmable systems | IEC 61508 | SIL 1, 2, 3, 4 |
| Machinery safety controls | ISO 13849-1 | PL a, b, c, d, e |
| Machinery safety controls | IEC 62061 | SIL 1, 2, 3 |
| Medical | IEC 62304 | Class A, B, C |
| Railway | EN 50128 | SIL 0 to 4 |

These scales are informally correlated in practice, but they are not normatively equivalent. Industrial robot safety functions under ISO 10218 are commonly required to reach PL d (Category 3) or an equivalent SIL 2 architecture; verify against the current edition of the standard. Other robotics standards in this space include ISO/TS 15066 (collaborative robots), ISO 13482 (personal care robots), ISO 3691-4 (driverless industrial trucks), IEC 61800-5-2 (safe drive functions such as STO, SS1, SLS), ISO 21448 (SOTIF), and UL 4600 (autonomous products).

#### Why Consolidate

Federated architectures dedicate one ECU or controller per function. Integrated architectures consolidate many functions onto fewer, more powerful processors.

| Aspect | Federated (separate hardware) | Integrated (mixed-criticality consolidation) |
| --- | --- | --- |
| Isolation | Physical, easy to argue | Must be enforced and proven by software and hardware mechanisms |
| Cost, weight, power, wiring | Higher | Lower |
| Compute sharing (GPU, NPU, big cores) | Poor | Good |
| Certification effort | Per-unit, simple | Concentrated in the partitioning layer, but hard |
| Failure containment | Natural | Must be engineered (common-cause failures on the shared SoC) |

**Key Points**

- A physically separate safety controller (safety PLC, safety MCU, or lockstep microcontroller) is often the most economical way to get independence. Consolidation with a hypervisor is justified when compute sharing, cost, or integration requirements outweigh the added assurance effort.
- Consolidation introduces common-cause failure sources: the shared power supply, clock, SoC die, and the partitioning layer itself.
- Containers (namespaces and cgroups) share one kernel and therefore offer at most the isolation of that kernel. They are not a substitute for a hypervisor or separation kernel when freedom from interference must be demonstrated.

#### The Central Problem: Interference

Two software elements interfere when one can cause the other to violate its requirements. The classic interference classes are:

- **Spatial**: corrupting another element's memory, registers, or device state.
- **Temporal**: causing another element to miss deadlines by consuming CPU time, bandwidth, or locks, or by causing long blocking.
- **Exchange of information**: corrupted, stale, lost, or delayed messages passed between elements.

Standards call the absence of unacceptable interference of these kinds *freedom from interference* (FFI, ISO 26262) or *independence / non-interference* (IEC 61508). The hypervisor's job is to provide the enforcement mechanism, and the integrator's job is to produce the evidence.

### Mixed-Criticality Scheduling Theory

#### Vestal Model

The Vestal model (2007) captures the observation that high-criticality tasks need two execution-time estimates: an optimistic one used for efficient resource allocation, and a pessimistic one acceptable to a certification authority.

A dual-criticality sporadic task is $\tau_i = (\chi_i, T_i, D_i, C_i(LO), C_i(HI))$ where:

- $\chi_i \in \{LO, HI\}$ is the criticality,
- $T_i$ is the minimum inter-arrival time and $D_i$ the relative deadline,
- $C_i(LO) \le C_i(HI)$ for HI tasks, while LO tasks have a single budget $C_i(LO)$.

Utilizations are $u_i(\ell) = C_i(\ell)/T_i$. Aggregates are written $U_{\chi}^{\ell} = \sum_{\chi_i = \chi} u_i(\ell)$, for example $U_{HI}^{LO}$ is the total utilization of HI tasks measured with their LO budgets.

The system starts in LO mode. The **correctness criterion** is:

1. If no job exceeds its LO budget, every task (HI and LO) meets its deadline.
2. If any HI job exceeds its $C_i(LO)$ (but stays within $C_i(HI)$), the system switches to HI mode, and all HI tasks must still meet their deadlines. LO tasks may be suspended or dropped.

Robotics note: dropping LO tasks entirely is one option. Real systems often prefer graceful degradation, such as lowering perception frame rate, reducing maximum velocity, or switching to a simpler planner.

#### EDF-VD (EDF with Virtual Deadlines)

For implicit-deadline dual-criticality tasks on one core, EDF-VD shortens the deadlines of HI tasks in LO mode to $x \cdot T_i$, with $0 < x \le 1$. The shortened deadlines give HI tasks slack to absorb an overrun after the mode switch.

The LO-mode feasibility condition is:

$$U_{LO}^{LO} + \frac{U_{HI}^{LO}}{x} \le 1$$

The HI-mode sufficient condition is:

$$x \cdot U_{LO}^{LO} + U_{HI}^{HI} \le 1$$

Together they give the feasible range:

$$\frac{U_{HI}^{LO}}{1 - U_{LO}^{LO}} \le x \le \frac{1 - U_{HI}^{HI}}{U_{LO}^{LO}}$$

**Example**

Let $U_{LO}^{LO} = 0.4$, $U_{HI}^{LO} = 0.25$, $U_{HI}^{HI} = 0.7$.

- Plain EDF with HI budgets would need $0.4 + 0.7 = 1.1 \le 1$, which fails.
- The feasible range is $0.25/0.6 \approx 0.417 \le x \le 0.3/0.4 = 0.75$.
- Choose $x = 0.5$. LO-mode check: $0.4 + 0.25/0.5 = 0.9 \le 1$. HI-mode check: $0.5 \cdot 0.4 + 0.7 = 0.9 \le 1$. Both hold.

#### AMC (Adaptive Mixed Criticality) for Fixed Priorities

AMC targets fixed-priority preemptive scheduling (for example, RTOS priority scheduling with deadline-monotonic priorities). The AMC-rtb response-time test uses two equations.

LO-mode response time, with $hp(i)$ the set of higher-priority tasks:

$$R_i^{LO} = C_i(LO) + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{LO}}{T_j} \right\rceil C_j(LO)$$

Response time across the mode switch for HI task $\tau_i$, with $hpH(i)$ and $hpL(i)$ the higher-priority HI and LO tasks:

$$R_i^{*} = C_i(HI) + \sum_{j \in hpH(i)} \left\lceil \frac{R_i^{*}}{T_j} \right\rceil C_j(HI) + \sum_{k \in hpL(i)} \left\lceil \frac{R_i^{LO}}{T_k} \right\rceil C_k(LO)$$

The last term bounds the LO-task interference that could have occurred before the switch. A task set is schedulable if $R_i^{LO} \le D_i$ for all tasks and $R_i^{*} \le D_i$ for all HI tasks.

**Example**

```python
from dataclasses import dataclass
from math import ceil


@dataclass(frozen=True)
class Task:
    name: str
    crit: str      # "HI" or "LO"
    period: int    # T == D (implicit deadline), e.g. milliseconds
    c_lo: int
    c_hi: int      # for LO tasks, c_hi == c_lo


def dm_order(tasks):
    """Deadline-monotonic priority order (shortest period first)."""
    return sorted(tasks, key=lambda t: t.period)


def fixpoint(start, f, limit):
    """Iterate r <- f(r) until convergence; None if it exceeds the limit."""
    r = start
    while True:
        nxt = f(r)
        if nxt == r:
            return r
        if nxt > limit:
            return None
        r = nxt


def amc_rtb(tasks):
    ts = dm_order(tasks)
    results = []
    for i, t in enumerate(ts):
        hp = ts[:i]
        hp_hi = [j for j in hp if j.crit == "HI"]
        hp_lo = [j for j in hp if j.crit == "LO"]

        r_lo = fixpoint(
            t.c_lo,
            lambda r: t.c_lo + sum(ceil(r / j.period) * j.c_lo for j in hp),
            t.period,
        )

        r_hi = None
        if t.crit == "HI" and r_lo is not None:
            lo_interf = sum(ceil(r_lo / k.period) * k.c_lo for k in hp_lo)
            r_hi = fixpoint(
                t.c_hi,
                lambda r: t.c_hi + lo_interf
                + sum(ceil(r / j.period) * j.c_hi for j in hp_hi),
                t.period,
            )

        ok = r_lo is not None and (t.crit == "LO" or r_hi is not None)
        results.append((t, r_lo, r_hi, ok))
    return results


if __name__ == "__main__":
    tasks = [
        Task("t1", "HI", 10, 1, 2),     # safety monitor
        Task("t2", "LO", 20, 4, 4),     # telemetry
        Task("t3", "HI", 50, 6, 12),    # motion limit supervisor
        Task("t4", "LO", 100, 10, 10),  # diagnostics logging
    ]
    print(f"{'task':<5}{'crit':<6}{'T':<6}{'C_LO':<6}{'C_HI':<6}{'R_LO':<7}{'R_HI*':<7}{'ok'}")
    for t, r_lo, r_hi, ok in amc_rtb(tasks):
        hi = "-" if r_hi is None else r_hi
        print(f"{t.name:<5}{t.crit:<6}{t.period:<6}{t.c_lo:<6}{t.c_hi:<6}"
              f"{r_lo!s:<7}{hi!s:<7}{'yes' if ok else 'NO'}")
```

**Output**

```text
task crit  T     C_LO  C_HI  R_LO   R_HI*  ok
t1   HI    10    1     2     1      2      yes
t2   LO    20    4     4     5      -      yes
t3   HI    50    6     12    12     20     yes
t4   LO    100   10    10    27     -      yes
```

**Key Points**

- Academic mixed-criticality scheduling assumes the runtime can detect budget overruns and change mode. That requires an execution-time budget enforcement mechanism in the OS or hypervisor (for example, seL4 MCS scheduling contexts or AUTOSAR OS timing protection).
- The theory assumes the execution-time values are valid. On multicore SoCs, shared-resource interference invalidates them unless it is bounded separately.
- Most multicore industrial designs use partitioned scheduling: fixed core assignment per criticality domain, with single-core analysis per core. This avoids the complexity of global mixed-criticality scheduling.

### Sources of Interference and Mitigations

On a modern SoC, software isolation in the MMU sense does not imply timing isolation. Two partitions on different cores can still slow each other down substantially through shared hardware.

| Shared resource | Interference mechanism | Typical mitigation |
| --- | --- | --- |
| Last-level cache (LLC) | Eviction of another partition's lines | Page coloring (software), cache way partitioning (Intel CAT, Arm MPAM, vendor-specific lockdown), locking critical code/data |
| DRAM controller and bandwidth | Bank/row conflicts, queue saturation | Bandwidth regulation (MemGuard-style PMU budgeting, Intel MBA, Arm MPAM bandwidth controls), DRAM bank partitioning |
| Interconnect / bus | Arbitration delays from bus masters | QoS settings, bus-master throttling, scheduling DMA |
| TLB / page-table walkers | Extra walk cost under two-stage translation | Large pages/huge mappings in stage-2, TLB-friendly layouts |
| Interrupt controller | Interrupt storms, shared affinity | Dedicated interrupt routing per partition, rate limiting, device passthrough with isolated lines |
| DMA-capable devices | Bypass of CPU MMU, bus contention | IOMMU/SMMU, per-device stream isolation |
| I/O devices and shared drivers | Blocking on virtio backends, locks | Passthrough, SR-IOV, dedicated devices |
| Accelerators (GPU/NPU) | Non-preemptible kernels, shared queues | Time-sliced access only to QM partitions, hardware virtualization where available |
| Power and thermal | DVFS and throttling shared across cores | Fixed frequency for critical domains, thermal budget analysis |
| Hypervisor itself | Traps, shared locks in the hypervisor | Static partitioning, minimal exits, lock-free design |

#### Cache Coloring Arithmetic

A physically indexed cache set index may extend beyond the page offset. The number of page colors is:

$$N_{colors} = \frac{S_{cache}}{W \cdot S_{page}}$$

where $S_{cache}$ is the cache size, $W$ the associativity, and $S_{page}$ the page size.

**Example**

A 1 MiB, 16-way LLC with 64-byte lines and 4 KiB pages has $1\,\text{MiB} / (16 \cdot 4\,\text{KiB}) = 16$ colors. The set index uses address bits 6 to 15, the page offset covers bits 0 to 11, so bits 12 to 15 are the color bits. A hypervisor (or OS) that only hands a partition physical pages of its assigned colors confines that partition to a fixed fraction of the cache. Assigning 4 of 16 colors to the safety partition gives it a private 256 KiB slice that other partitions cannot evict.

Trade-offs: coloring fragments physical memory, constrains huge-page use, and shrinks each partition's effective cache. Hardware way partitioning is usually preferable when available.

#### Timing Model with Interference

A practical way to fold interference into analysis is to inflate each task's isolated WCET:

$$C_i^{multi} = C_i^{iso} + \Delta_{cache} + \Delta_{mem} + \Delta_{bus}$$

where each $\Delta$ is bounded either by analysis or by stress measurements against a worst-case aggressor (an "interference generator") on the other cores. Regulation mechanisms convert the unbounded aggressor into a bounded one, which is what makes $\Delta_{mem}$ a number you can defend.

### Hypervisor Fundamentals

A hypervisor multiplexes hardware among guests using hardware virtualization extensions.

| Function | Arm (AArch64) | x86-64 | RISC-V |
| --- | --- | --- | --- |
| Privilege level | EL2 for hypervisor, EL1 guest kernel (VHE allows a host OS at EL2) | VMX root / non-root | H-extension (HS-mode, VS/VU-mode) |
| Memory virtualization | Stage-2 translation | EPT | G-stage translation |
| Interrupt virtualization | GICv3/v4 virtual CPU interface, direct vLPI injection (GICv4) | APICv, posted interrupts | AIA with guest interrupt files |
| DMA protection | SMMU (stage-2) | VT-d | IOMMU |
| Timers | Virtual timer with offset | TSC offsetting/scaling | Guest time offset, Sstc virtual timer |

Notes on the Arm real-time profile: Armv8-R cores (for example Cortex-R52) provide EL2 with MPU-based stage-2 protection instead of a full MMU. That gives a hypervisor with very low, bounded translation overhead, well suited to safety-island use. [Inference] Exact feature sets depend on the core revision and SoC integration.

#### Virtualization Costs and Determinism

- Guest operations that trap to the hypervisor (a "VM exit" or trap to EL2) add latency. The typical cost ranges from hundreds of nanoseconds to several microseconds depending on platform and workload [Unverified]. Real-time partitions should be configured to cause few or no exits in steady state (direct timer access, direct interrupt injection, passthrough devices).
- Two-stage translation makes TLB misses more expensive, because nested walks touch more memory.
- Interrupt delivery through a virtual interrupt controller adds a bounded but nonzero path.

The interrupt latency budget for a virtualized real-time interrupt can be modeled as:

$$L_{irq}^{max} = L_{hw} + L_{hyp} + L_{inj} + L_{guest} + B$$

where $L_{hw}$ is hardware signalling, $L_{hyp}$ the hypervisor routing path, $L_{inj}$ the virtual interrupt injection, $L_{guest}$ the guest's interrupt entry, and $B$ the blocking from non-preemptible sections in the hypervisor or in the guest (masked interrupts).

#### I/O Virtualization Models

| Model | Mechanism | Determinism | Criticality risk |
| --- | --- | --- | --- |
| Full emulation | Hypervisor emulates a device | Poor | Traps on every access |
| Paravirtual (virtio) | Shared rings plus a backend in another partition or hypervisor | Moderate | Consumer depends on the backend's criticality and timing |
| Device passthrough | Device exclusively assigned, DMA confined by IOMMU/SMMU | Best | Device and driver become part of the owning partition's trusted base |
| SR-IOV / hardware partitioning | Device exposes virtual functions | Good | Hardware isolation quality must be evidenced |

**Criticality dependency rule**: a partition must not depend on a service provided by a partition of lower criticality. A safety partition should never wait on a virtio backend running in a QM Linux partition. If a safety function needs a device, it owns the device (passthrough) or uses a hypervisor- or safety-partition-provided service.

### Hypervisor Architecture Patterns

| Pattern | Description | Strengths | Weaknesses | Examples |
| --- | --- | --- | --- | --- |
| Static partitioning | No runtime scheduler; vCPUs pinned 1:1 to cores; memory and devices assigned at build/boot | Minimal TCB, near-native latency, simple analysis | Low flexibility, idle cores cannot be shared | Bao, Jailhouse, Xen with the null scheduler |
| ARINC 653 time/space partitioning | Fixed major frame of time windows per partition, strict memory separation | Strong temporal isolation, avionics heritage | Latency tied to frame design, slack wasted | PikeOS, VxWorks 653, INTEGRITY-178, XtratuM, Xen ARINC 653 scheduler |
| Separation kernel / microkernel | Tiny kernel enforces isolation; drivers and services run as user-level components | Smaller TCB, possible formal verification | Requires componentized system design | seL4, PikeOS, L4Re |
| Type 1 general virtualization | Full hypervisor with dynamic scheduling | Flexible, mature tooling | Larger TCB, harder to bound | Xen (credit2, RTDS), QNX Hypervisor, ACRN |
| Type 2 / hosted (KVM-style) | Hypervisor runs in or alongside a host OS kernel | Reuses Linux drivers and tools | Host kernel is in the TCB | KVM with PREEMPT_RT host, isolated cores |
| Dual-kernel / co-kernel | Real-time kernel runs beside Linux with priority | Low latency for RT tasks | Weak fault containment relative to hardware-enforced isolation | Xenomai (Cobalt), RTAI |
| Asymmetric multiprocessing (AMP) without hypervisor | Different OSes on different cores or processors, isolated by MPU/MMU configuration and firmware | No virtualization overhead | Isolation only as strong as configuration and hardware | OpenAMP, remoteproc/RPMsg on Cortex-A + Cortex-M/R SoCs |

#### Hypervisor Landscape

| Product / project | Type | Notes |
| --- | --- | --- |
| Jailhouse | Static partitioning, Linux-loaded | Linux boots first and enables the hypervisor; "cells" are configured with exclusive CPUs, memory, and devices. The root cell's management role remains part of the trusted base. |
| Bao | Static partitioning, Arm and RISC-V | Small code base, no scheduler, supports cache coloring, designed for mixed-criticality embedded systems. |
| Xen | Type 1 | Dom0less boot and static configuration support on Arm, schedulers `null`, `credit2`, `rtds`, `arinc653`. The Xen Project runs a functional safety effort. |
| seL4 | Formally verified microkernel | Has a mixed-criticality scheduling (MCS) kernel configuration with scheduling contexts and budget enforcement; virtualization is supported on Arm via user-level VMMs. Frameworks such as Microkit build on it. |
| PikeOS | Commercial separation kernel and hypervisor | ARINC 653-style partitions, hosts RTOS and Linux guests. |
| QNX Hypervisor | Commercial | Used with QNX OS for Safety in automotive and industrial. |
| INTEGRITY Multivisor, VxWorks, LynxSecure | Commercial | Separation-kernel heritage from avionics and defense. |
| Hafnium | Arm reference partition manager | Used as a secure partition manager and in protected-VM scenarios on Arm. |
| ACRN | Intel-originated embedded hypervisor | Targets x86 IoT/automotive; check the project's current maintenance status before adopting. |

Vendor-documented safety certificates exist for some commercial products (for example ASIL D, SIL 3/4, DAL A claims). Verify current certificate scope, product versions, and target hardware with the vendor, because certificates apply only to specific configurations.

#### Mixed Criticality Without Hypervisors

- **AUTOSAR Classic OS** supports OS-Applications with memory protection and timing protection (execution budgets, inter-arrival time enforcement), structured as scalability classes SC1 to SC4.
- **MPU-based RTOS isolation** (for example Zephyr userspace, FreeRTOS-MPU) separates tasks on a microcontroller.
- **TrustZone / secure partitions** separate a secure world from a normal world. They give two-level isolation, not multi-level mixed criticality.

#### Architecture Selection Flow

```mermaid
flowchart TD
    A[Functions with different criticality] --> B{Is physical separation affordable?}
    B -- Yes --> C[Separate safety MCU or safety PLC plus application SoC]
    B -- No --> D{Need certified independence evidence?}
    D -- Yes --> E{Dynamic workloads needed in high-criticality partitions?}
    E -- No --> F[Static partitioning or ARINC 653 separation kernel]
    E -- Yes --> G[Type 1 hypervisor with RT scheduler and budget enforcement]
    D -- No --> H{Hard RT inside general-purpose OS?}
    H -- Yes --> I[Static partitioning: RTOS on dedicated core beside Linux]
    H -- No --> J[PREEMPT_RT Linux with isolated cores]
    F --> K[Add cache, bandwidth, and IOMMU controls]
    G --> K
    I --> K
```

### Scheduling Across Partitions

#### Static Time Partitioning (ARINC 653 Style)

A fixed **major frame** repeats forever and is divided into partition windows. Each partition runs only in its windows regardless of its load.

**Example**: 10 ms major frame for a mobile manipulator controller

| Window (ms) | Partition |
| --- | --- |
| 0.0 – 1.0 | P1 Safety |
| 1.0 – 3.0 | P2 Control |
| 3.0 – 5.0 | P3 Application |
| 5.0 – 6.0 | P1 Safety |
| 6.0 – 8.0 | P2 Control |
| 8.0 – 10.0 | P3 Application |

The allocation is 20% safety, 40% control, 40% application. The maximum gap for the safety partition is 4 ms, and for the control partition 3 ms. These gaps directly bound the reaction latency of each partition.

**Key Points**

- Frame and window lengths must be compatible with the fastest periodic task. A 1 kHz control loop cannot sit in a partition that is scheduled only once every 10 ms. Either shorten the minor frames to 1 ms multiples or give the control partition a dedicated core.
- Time partitioning eliminates CPU-time interference but wastes idle slack. Many designs reserve a low-priority background slot for non-critical work.
- Changing the schedule is a configuration change that belongs in the certified artifact set.

#### Hierarchical Scheduling with Resource Servers

For dynamic or more efficient designs, each partition receives a periodic resource model $\Gamma(\Pi, \Theta)$ (budget $\Theta$ every period $\Pi$). The supply bound function gives the minimum CPU supply over any interval of length $t$:

$$sbf_{\Gamma}(t) = \left\lfloor \frac{t-(\Pi-\Theta)}{\Pi} \right\rfloor \Theta + \epsilon, \quad t \ge \Pi - \Theta$$



$$\epsilon = \max\left(t - 2(\Pi-\Theta) - \Pi \left\lfloor \frac{t-(\Pi-\Theta)}{\Pi} \right\rfloor,\ 0\right)$$

The worst-case blackout (longest interval with no supply) is $2(\Pi - \Theta)$. A task set inside the partition is schedulable under EDF if its demand bound function satisfies $dbf(t) \le sbf_{\Gamma}(t)$ for all $t > 0$.

**Example**: $\Pi = 10$ ms, $\Theta = 4$ ms (utilization 0.4). The blackout is $2 \cdot 6 = 12$ ms. Then $sbf(12) = 0$, $sbf(16) = 4$, $sbf(22) = 4$, and $sbf(26) = 8$ ms.

A partition with a 15 ms deadline and a 5 ms demand needs $sbf(15) \ge 5$, but $sbf(15) \le 4$, so this reservation is too weak. Increase $\Theta$ or shorten $\Pi$.

#### Xen Scheduler Options

| Scheduler | Behavior | Suitability |
| --- | --- | --- |
| `null` | One vCPU per pCPU, no scheduling | Static partitioning, lowest jitter |
| `rtds` | Global EDF with a deferrable server per vCPU (period, budget) | Soft/firm real-time workloads |
| `arinc653` | Static major-frame windows per domain | Strict time partitioning |
| `credit2` | Proportional share | Not intended for hard real-time |

```bash
# Xen RTDS: give domain "ctrl" a 4 ms budget every 10 ms on all vCPUs
xl sched-rtds -d ctrl -v all -p 10000 -b 4000
```

Values are in microseconds. Behavior and supported options vary by Xen version.

#### seL4 MCS Scheduling

The seL4 mixed-criticality kernel configuration separates *who runs* (threads) from *how much CPU they may consume* (scheduling contexts with a period and budget). Budgets are enforced by the kernel, and an overrun produces a timeout fault handled by a designated handler, which is the natural hook for a criticality mode switch. Passive servers run only on the caller's scheduling context, which prevents low-criticality clients from causing unaccounted consumption inside high-criticality services.

### Reference Architecture for a Robot Controller

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 490" width="760" height="490" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Mixed-Criticality Robot Controller Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="490" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Mixed-Criticality Robot Controller Architecture (svg_diagram)</text>
<rect x="20" y="44" width="220" height="140" rx="6" fill="#fde2e2" stroke="#b00020" stroke-width="1.5" />
<text x="130" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">P1 Safety Partition</text>
<text x="130" y="90" text-anchor="middle" fill="#111111">ASIL D / SIL 2 / PL d target</text>
<text x="130" y="110" text-anchor="middle" fill="#111111">RTOS or bare-metal, small TCB</text>
<text x="130" y="130" text-anchor="middle" fill="#111111">E-stop, STO, speed monitoring</text>
<text x="130" y="150" text-anchor="middle" fill="#111111">Safe-state logic, watchdog</text>
<rect x="270" y="44" width="220" height="140" rx="6" fill="#fff0d6" stroke="#b36b00" stroke-width="1.5" />
<text x="380" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">P2 Real-Time Control</text>
<text x="380" y="90" text-anchor="middle" fill="#111111">Hard real-time (1 kHz loops)</text>
<text x="380" y="110" text-anchor="middle" fill="#111111">RTOS, dedicated core</text>
<text x="380" y="130" text-anchor="middle" fill="#111111">EtherCAT master, servo loops</text>
<text x="380" y="150" text-anchor="middle" fill="#111111">Trajectory and torque limits</text>
<rect x="520" y="44" width="220" height="140" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="630" y="66" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">P3 Application Partition</text>
<text x="630" y="90" text-anchor="middle" fill="#111111">QM / non-safety</text>
<text x="630" y="110" text-anchor="middle" fill="#111111">Linux + ROS 2, perception,</text>
<text x="630" y="130" text-anchor="middle" fill="#111111">navigation, UI, cloud link</text>
<text x="630" y="150" text-anchor="middle" fill="#111111">GPU / NPU access (SMMU-gated)</text>
<line x1="130" y1="184" x2="130" y2="198" stroke="#333333" stroke-width="1.5" />
<line x1="380" y1="184" x2="380" y2="198" stroke="#333333" stroke-width="1.5" />
<line x1="630" y1="184" x2="630" y2="198" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="198" width="720" height="34" rx="4" fill="#eef3ff" stroke="#3355aa" stroke-width="1.5" />
<text x="380" y="219" text-anchor="middle" fill="#111111">Bounded, non-blocking, E2E-protected shared-memory channels (virtio / ring buffers)</text>
<rect x="20" y="246" width="720" height="56" rx="4" fill="#fff3cd" stroke="#a67c00" stroke-width="1.5" />
<text x="380" y="268" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Hypervisor (trusted computing base)</text>
<text x="380" y="288" text-anchor="middle" fill="#111111">Stage-2 MMU, SMMU/IOMMU, pinned vCPUs or time windows, interrupt routing, health monitor</text>
<text x="20" y="322" font-size="12" font-weight="bold" fill="#111111">Hardware platform (SoC)</text>
<rect x="20" y="330" width="100" height="56" rx="4" fill="#f2f2f2" stroke="#555555" />
<text x="70" y="352" text-anchor="middle" font-size="11" fill="#111111">Core 0</text>
<text x="70" y="370" text-anchor="middle" font-size="11" fill="#111111">hosts P1</text>
<rect x="128" y="330" width="100" height="56" rx="4" fill="#f2f2f2" stroke="#555555" />
<text x="178" y="352" text-anchor="middle" font-size="11" fill="#111111">Core 1</text>
<text x="178" y="370" text-anchor="middle" font-size="11" fill="#111111">hosts P2</text>
<rect x="236" y="330" width="110" height="56" rx="4" fill="#f2f2f2" stroke="#555555" />
<text x="291" y="352" text-anchor="middle" font-size="11" fill="#111111">Cores 2-3</text>
<text x="291" y="370" text-anchor="middle" font-size="11" fill="#111111">hosts P3</text>
<rect x="354" y="330" width="120" height="56" rx="4" fill="#f2f2f2" stroke="#555555" />
<text x="414" y="352" text-anchor="middle" font-size="11" fill="#111111">Shared LLC</text>
<text x="414" y="370" text-anchor="middle" font-size="11" fill="#111111">color / CAT / MPAM</text>
<rect x="482" y="330" width="130" height="56" rx="4" fill="#f2f2f2" stroke="#555555" />
<text x="547" y="352" text-anchor="middle" font-size="11" fill="#111111">DRAM</text>
<text x="547" y="370" text-anchor="middle" font-size="11" fill="#111111">bandwidth regulation</text>
<rect x="620" y="330" width="120" height="56" rx="4" fill="#f2f2f2" stroke="#555555" />
<text x="680" y="352" text-anchor="middle" font-size="11" fill="#111111">Peripherals</text>
<text x="680" y="370" text-anchor="middle" font-size="11" fill="#111111">CAN, EtherCAT, I/O</text>
<line x1="70" y1="386" x2="70" y2="410" stroke="#1e7d34" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="680" y1="386" x2="680" y2="410" stroke="#1e7d34" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="80" y="402" font-size="10" fill="#1e7d34">heartbeat</text>
<text x="690" y="402" font-size="10" fill="#1e7d34">STO path</text>
<rect x="20" y="410" width="720" height="56" rx="4" fill="#e6f4ea" stroke="#1e7d34" stroke-width="1.5" />
<text x="380" y="432" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Independent safety island (lockstep MCU or external safety controller)</text>
<text x="380" y="452" text-anchor="middle" fill="#111111">External watchdog, redundant STO channel, forces safe state if the main SoC misbehaves</text>
</svg>

#### Partition Allocation

| Partition | Functions | Criticality | Execution environment | Resources | Failure response |
| --- | --- | --- | --- | --- | --- |
| P1 Safety | E-stop handling, safe torque off request, safety-rated speed and zone checks, heartbeat supervision | Highest (for example ASIL D / SIL 2 / PL d target) | RTOS or bare-metal | Dedicated core, private cache colors/ways, exclusive safety I/O via passthrough | Command safe state, stop feeding the external watchdog |
| P2 Control | Servo loops, EtherCAT master, kinematic limits | Hard real-time, may be safety-related | RTOS | Dedicated core, exclusive fieldbus MAC | Hold or brake, report to P1 |
| P3 Application | ROS 2 navigation, perception, UI, fleet connectivity | QM | Linux with ROS 2 | Remaining cores, GPU/NPU behind SMMU | Restart partition, P1/P2 continue |

**Design rules for this architecture**

- Setpoints flow P3 to P2 through a bounded channel. P2 validates every setpoint (range, rate, freshness) and never trusts P3 for safety limits.
- P1 supervises P2 and P3 by heartbeats and sanity checks. Loss of a heartbeat triggers a defined degradation, not an undefined one.
- The safety path to the actuators (STO) must not pass through P3, and ideally has an independent hardware path through the safety island.
- micro-ROS (Micro XRCE-DDS) can connect an RTOS partition to a ROS 2 graph in P3, with the agent placed in P3 and the transport running over a shared-memory or serial-style virtual link. The RTOS side stays within its own timing budget regardless of the agent's state.

### Inter-Partition Communication

Communication channels are the main path by which a fault in a low-criticality partition can propagate.

| Channel type | Semantics | Use |
| --- | --- | --- |
| Sampling port | Latest value only, overwritten, with freshness/age indication | Sensor values, state, heartbeats |
| Queuing port | Bounded FIFO, explicit overflow policy | Commands, events |
| virtio rings | Shared descriptor rings with notification | Devices and general-purpose services |
| RPMsg / OpenAMP | Message passing between heterogeneous cores | Cortex-A to Cortex-R/M links |
| Hypervisor-mediated calls or IPC | Kernel-enforced endpoints (seL4 endpoints) | Small control interfaces |

**Design rules**

1. Writers must never block on readers. On a full queue, drop or overwrite under a defined policy.
2. Readers must treat all data from lower-criticality partitions as untrusted: validate lengths and ranges, copy once to private memory before use, and avoid double-fetch (TOCTOU) patterns.
3. Use end-to-end protection (CRC, sequence counter, timestamp/age, alive counter), as in AUTOSAR E2E profiles, so stale or corrupted data is detected.
4. Map the channel with least privilege: the consumer of a one-way channel gets read-only access to the data area where possible.
5. Use identical memory attributes (cacheability, shareability) for all mappings of a shared region. Mismatched attributes lead to architecturally unpredictable behavior on Arm.

**Example**: single-producer single-consumer ring buffer in shared memory

```c
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <string.h>

#define RING_SLOTS 64u              /* must be a power of two */
#define MSG_MAX    64u

typedef struct {
    uint32_t len;
    uint8_t  data[MSG_MAX];
} msg_t;

typedef struct {
    _Alignas(64) atomic_uint head;  /* written only by the producer */
    _Alignas(64) atomic_uint tail;  /* written only by the consumer */
    _Alignas(64) msg_t slots[RING_SLOTS];
} spsc_ring_t;

/* Producer: never blocks; returns false (message dropped) when full. */
static inline bool ring_push(spsc_ring_t *r, const void *p, uint32_t n)
{
    if (n > MSG_MAX) return false;
    unsigned head = atomic_load_explicit(&r->head, memory_order_relaxed);
    unsigned tail = atomic_load_explicit(&r->tail, memory_order_acquire);
    if (head - tail >= RING_SLOTS) return false;

    msg_t *s = &r->slots[head & (RING_SLOTS - 1u)];
    s->len = n;
    memcpy(s->data, p, n);
    atomic_store_explicit(&r->head, head + 1u, memory_order_release);
    return true;
}

/* Consumer (a HIGHER-criticality partition reading from a lower one).
 * The consumer keeps its own private tail and does not trust shared
 * head/len values beyond validation. */
static inline bool ring_pop(spsc_ring_t *r, unsigned *my_tail, msg_t *out)
{
    unsigned head = atomic_load_explicit(&r->head, memory_order_acquire);
    unsigned used = head - *my_tail;

    if (used == 0) return false;
    if (used > RING_SLOTS) {          /* corrupted head: producer misbehaving */
        *my_tail = head;              /* resynchronize; report a fault to the supervisor */
        return false;
    }

    const msg_t *s = &r->slots[*my_tail & (RING_SLOTS - 1u)];
    uint32_t n = s->len;              /* read once */
    if (n > MSG_MAX) { (*my_tail)++; return false; }

    out->len = n;
    memcpy(out->data, s->data, n);    /* copy to private memory, then validate */
    (*my_tail)++;
    atomic_store_explicit(&r->tail, *my_tail, memory_order_release);
    return true;
}
```

Notes: this sketch relies on hardware-coherent, identically mapped shared memory between the two partitions. On platforms where partitions use non-coherent or differently attributed mappings, explicit cache maintenance or uncached mappings are required, and the barriers shown are insufficient. Notification (doorbell) interrupts should be rate limited by the hypervisor or receiver to avoid interrupt-storm interference.

### Configuration Examples

#### Linux Core Isolation for a Real-Time Workload

Linux with PREEMPT_RT (merged into mainline as of Linux 6.12 for supported architectures) can host soft or firm real-time workloads on isolated cores. Hard real-time and safety functions are better served by a dedicated RTOS partition.

```bash
# Kernel command line: reserve cores 2-3, move housekeeping to 0-1
isolcpus=domain,managed_irq,2-3 nohz_full=2-3 rcu_nocbs=2-3 irqaffinity=0-1 \
  nosoftlockup tsc=reliable

# Runtime: pin the control process and set a real-time policy
taskset -c 2 chrt -f 80 ./rt_controller
```

Flags and behavior vary by kernel version and architecture; verify with the kernel documentation for the version in use.

#### Jailhouse Cell (Abbreviated)

A cell config is a C structure compiled into a binary. The skeleton below is abbreviated, and field names and macros differ across Jailhouse versions.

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
        .name = "rt-safety-cell",
        .flags = JAILHOUSE_CELL_PASSIVE_COMMREG,
        .cpu_set_size = sizeof(config.cpus),
        .num_memory_regions = ARRAY_SIZE(config.mem_regions),
        .num_irqchips = ARRAY_SIZE(config.irqchips),
    },
    .cpus = { 0x8 },                  /* CPU 3 exclusively */
    .mem_regions = {
        /* exclusive RAM for the cell */
        { .phys_start = 0x7e000000, .virt_start = 0x0, .size = 0x00100000,
          .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE |
                   JAILHOUSE_MEM_EXECUTE | JAILHOUSE_MEM_LOADABLE },
        /* shared-memory channel (inter-cell) */
        { .phys_start = 0x7f000000, .virt_start = 0x7f000000, .size = 0x1000,
          .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE },
        /* passthrough device MMIO (for example a CAN controller) */
        { .phys_start = 0xe0010000, .virt_start = 0xe0010000, .size = 0x1000,
          .flags = JAILHOUSE_MEM_READ | JAILHOUSE_MEM_WRITE | JAILHOUSE_MEM_IO },
    },
    .irqchips = { { .address = 0xf9010000, .pin_base = 96, .pin_bitmap = { 1 << 5 } } },
};
```

```bash
jailhouse enable root-cell.cell
jailhouse cell create rt-safety-cell.cell
jailhouse cell load rt-safety-cell rtos-image.bin
jailhouse cell start rt-safety-cell
```

#### Xen Static (Dom0less) Partitioning on Arm

```dts
chosen {
    #address-cells = <2>;
    #size-cells = <2>;
    xen,xen-bootargs = "console=dtuart sched=null";

    domU1 {
        compatible = "xen,domain";
        #address-cells = <2>;
        #size-cells = <2>;
        memory = <0x0 0x20000>;      /* 128 MiB (value in KiB) */
        cpus = <1>;                  /* one vCPU, pinned 1:1 by the null scheduler */
        vpl011;

        module@4a000000 {
            compatible = "multiboot,kernel", "multiboot,module";
            reg = <0x0 0x4a000000 0x0 0x01000000>;
            bootargs = "console=ttyAMA0";
        };
    };
};
```

Available properties (static memory, device assignment, enhanced features) depend on the Xen version. Consult the Xen documentation for the release in use.

### Mode Management, Health Monitoring, and Degradation

A mixed-criticality system needs a supervisory concept that decides what happens when a partition overruns, crashes, or stops responding. The supervisor lives in the highest-criticality partition, or in the hypervisor, never in a lower-criticality partition.

**Key mechanisms**

- **Budget enforcement**: the hypervisor or OS detects that a partition or task exceeded its time budget and raises a fault or mode-switch event.
- **Heartbeats and alive supervision**: each partition periodically publishes a counter. Missing or frozen counters trigger a response. Kick the watchdog only when the function has demonstrably progressed, not from a timer interrupt.
- **Partition restart**: stop, reload from a read-only image, and restart a failed QM partition without disturbing others. The restart path must not depend on the failed partition.
- **Defined safe state**: for robots this is usually a controlled stop (SS1/SS2) followed by STO, with the brake engaged. Whether "safe" means stopped or a reduced-speed mode depends on the hazard analysis.
- **Fail-operational vs fail-safe**: fail-safe systems stop. Fail-operational systems (for example, autonomous vehicles that must keep steering) need redundancy across independent hardware, not just across partitions.

```mermaid
stateDiagram-v2
    [*] --> Initialization
    Initialization --> Normal: self-tests passed, all partitions alive
    Normal --> Degraded: P3 heartbeat lost or budget overrun
    Degraded --> Normal: P3 restarted and validated
    Degraded --> SafeState: restart failed or limit exceeded
    Normal --> SafeState: P2 fault or safety violation
    SafeState --> Initialization: operator reset after cause cleared
```

In the Degraded state, typical actions include reducing maximum speed, increasing safety margins, disabling autonomous navigation while allowing teleoperated retreat, and keeping P1 and P2 fully operational.

### Safety Certification Considerations

- **Freedom from interference argument**: ISO 26262-6 Annex D lists interference classes (timing and execution, memory, exchange of information) and ISO 26262-9 covers criteria for coexistence of elements. IEC 61508-3 has guidance on achieving non-interference between software elements on a single computer. For avionics, DO-297 (integrated modular avionics) and ARINC 653 provide the partitioning model, and AC/AMC 20-193 covers multicore processors (superseding the earlier CAST-32A).
- **TCB integrity**: the hypervisor is in every partition's trusted computing base. Either it is developed to the highest integrity level hosted, or the safety argument must show that its failures cannot violate any hosted requirement.
- **ASIL decomposition**: a high-integrity requirement can be decomposed into redundant lower-integrity elements only if they are sufficiently independent. Shared hardware, shared hypervisor, and shared clock sources reduce the claimable independence.
- **SEooC**: commercial hypervisors are typically delivered as Safety Elements out of Context, with assumptions of use in a safety manual. The integrator must show that those assumptions are satisfied by the actual configuration.
- **Configuration as a safety artifact**: memory maps, CPU assignments, interrupt routing, schedule tables, and IOMMU settings are part of the certified item. Generate them from a verified model, version them, and check them at build time and boot time.
- **Evidence package** typically includes: hazard analysis of the partitioning layer, FFI analysis per interference channel, timing analysis with interference, fault-injection and stress-test results, configuration verification records, and the hypervisor safety manual compliance matrix.
- **Open-source Linux in safety contexts**: efforts such as the ELISA project focus on how to use Linux in safety-related systems. A common approach is to keep Linux in a QM partition and rely on the hypervisor plus a small safety partition for the safety argument.

### Security Interplay

Partitioning also serves security: a compromised perception or networking stack should not reach the motion-control or safety partitions.

- Use secure boot and measured boot so the hypervisor and partition images are authenticated. A virtual TPM can give guests attestation.
- Treat shared-memory channels and virtio backends as attack surfaces. Validate all input in the receiving partition.
- DMA-capable devices without an IOMMU/SMMU can bypass stage-2 protection entirely.
- Disable or authenticate debug interfaces (JTAG, UART consoles) in production configurations.
- Safety and security requirements can conflict (for example, a fast-restart requirement versus full re-attestation), and need joint analysis.

### Verification and Measurement

#### Latency Measurement

```bash
# Measure scheduling latency on isolated core 2 for 10 minutes
cyclictest -m -p 95 -a 2 -t 1 -n -i 1000 -D 10m -H 400 --histfile=lat.hist

# Generate aggressor load on the application partition's cores while measuring
stress-ng --vm 2 --vm-bytes 1G --cpu 2 --timeout 600s
```

**Output**

The following values are illustrative only, not measurements from a real platform. The structure shows how interference mitigations are evaluated.

| Scenario | Max observed latency (illustrative) | Interpretation |
| --- | --- | --- |
| Control loop alone | 18 µs | Baseline |
| Aggressor on other cores, no cache/bandwidth controls | 140 µs | Shared LLC and DRAM contention |
| Aggressor with cache partitioning | 60 µs | LLC interference removed, DRAM remains |
| Aggressor with cache partitioning and bandwidth regulation | 25 µs | Residual interference bounded |

#### Verification Activities

- **Worst-case aggressor tests**: run synthetic interference generators (bandwidth hogs, cache thrashers, interrupt storms, DMA floods) in the lowest-criticality partition while measuring the highest-criticality one. Benchmark suites such as IsolBench target this kind of evaluation.
- **WCET estimation**: combine static analysis with measurement-based methods, and apply the multicore inflation described earlier. Measurement alone does not prove an upper bound.
- **Fault injection**: crash, hang, babble, and corrupt messages from a lower-criticality partition and confirm the supervisor reacts within the required time.
- **Configuration verification**: automatically check that no memory region, device, or interrupt is unintentionally shared and that every DMA master is constrained.
- **Long-duration and thermal tests**: timing interference often shows up only under thermal throttling or worst-case bus load.

### Common Pitfalls

- Assuming separate cores imply timing isolation, while ignoring shared LLC, DRAM, and interconnect contention.
- Letting a safety function depend on a virtio backend or service in a lower-criticality partition.
- Forgetting that DMA masters can bypass CPU memory protection without an IOMMU/SMMU.
- Running the real-time control loop inside the general-purpose Linux partition because it "usually works".
- Choosing major-frame lengths incompatible with the fastest control period.
- Feeding the watchdog from a hardware timer interrupt rather than from verified function progress.
- Including a large, unverified management domain (for example Dom0 or the Jailhouse root cell) in the TCB without a justification.
- Sharing one clock source or power rail without analyzing common-cause failures.
- Mismatched cache attributes on shared-memory mappings.
- Treating hypervisor configuration as ordinary code, without versioning, review, and verification.
- Letting an OTA update mechanism in the QM partition modify safety-partition images without authentication.

### Design Checklist

1. Perform a hazard analysis and assign criticality to each function, including required fault reaction times.
2. Decide whether physical separation (a separate safety controller) is cheaper than proving software isolation.
3. Choose the partitioning approach (static, ARINC 653, microkernel, hypervisor with RT scheduler) and verify the target SoC features (EL2, SMMU, cache and bandwidth controls).
4. Allocate cores, memory, devices, interrupts, and accelerators to partitions. Give devices needed by safety functions exclusively to their owners.
5. Define the criticality dependency graph and confirm no upward dependencies exist.
6. Establish timing budgets (partition windows or server parameters) and analyze schedulability, including interference inflation.
7. Design inter-partition channels with bounded, non-blocking semantics and end-to-end protection.
8. Define the supervisor, health monitoring, degradation modes, and safe state, plus an independent hardware safety path.
9. Produce and verify the configuration artifacts, then test with worst-case aggressors and fault injection.
10. Assemble the safety case: FFI arguments, hypervisor safety manual compliance, timing evidence, and configuration records.

**Conclusion**

Mixed-criticality consolidation trades hardware simplicity for assurance effort. The scheduling theory (Vestal model, EDF-VD, AMC) gives a rigorous way to reason about time and mode changes, but it is only valid when the platform provides budget enforcement and bounded interference. The hypervisor or separation kernel supplies spatial and temporal isolation, while cache, bandwidth, interrupt, and DMA controls close the hardware interference channels that software partitioning alone cannot. In robotics, the most defensible architectures keep a small, independent safety path, enforce strict one-way dependencies from low to high criticality, and treat partition configuration and inter-partition communication as first-class safety artifacts.

**Related Topics**

- Worst-Case Execution Time (WCET) analysis for multicore processors
- Hierarchical and server-based real-time scheduling (CBS, sporadic server)
- ARINC 653 partition and port APIs
- Cache partitioning and memory bandwidth regulation (Intel RDT, Arm MPAM, MemGuard)
- IOMMU/SMMU configuration and DMA isolation
- seL4 mixed-criticality scheduling and Microkit
- OpenAMP, RPMsg, and heterogeneous SoC inter-processor communication
- AUTOSAR OS timing and memory protection
- Functional safety standards for robots (ISO 10218, ISO 13849, IEC 61508)
- ISO 26262 freedom from interference and ASIL decomposition
- PREEMPT_RT Linux and real-time tuning
- Real-time ROS 2 and micro-ROS integration
- Secure boot, attestation, and virtual TPMs for partitioned systems
- Fail-operational architectures and redundancy management
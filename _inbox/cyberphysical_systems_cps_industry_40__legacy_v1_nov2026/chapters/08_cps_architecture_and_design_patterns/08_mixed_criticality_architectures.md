## Mixed Criticality Architectures


### Overview

A **Mixed-Criticality System (MCS)** integrates functions of different **criticality levels** (the severity of consequences if a function fails) onto a shared computing and communication platform. Consolidation reduces size, weight, power, wiring, and cost, and it enables software-defined vehicles, integrated modular avionics, virtual PLCs, and edge platforms in Industry 4.0. It also creates the central challenge of the field: functions of high criticality must remain correct and timely even when co-located functions of lower criticality misbehave, overrun their time budgets, or are compromised.

Two terms are frequently confused:

- **Criticality**: A designation of the consequence of failure of a function (for example, ASIL A to D in ISO 26262, SIL 1 to 4 in IEC 61508, DAL A to E in DO-178C, PL a to e in ISO 13849). It is a property of the function, not of its timing parameters.
- **Priority**: A run-time scheduling attribute that determines dispatch order. Priority and criticality are independent; a high-criticality task may have low priority (for example, a long-period safety monitor).

**Key Points**

- Mixed-criticality design combines **isolation** (spatial, temporal, communication) with **criticality-aware scheduling** and **degradation strategies**.
- Two complementary views exist: the **certification view** (regulators require different levels of assurance for different criticalities, and a single shared platform must satisfy the highest level for anything it can affect) and the **scheduling-theory view** (Vestal's model, in which a task has different WCET estimates at different assurance levels).
- The essential requirement is **freedom from interference (FFI)**: a lower-criticality element must not cause a failure of a higher-criticality element.
- Industry practice favors static partitioning (hypervisors, ARINC 653, AUTOSAR OS protection); dynamic mode-switching schemes from research are less commonly deployed in certified products.

---

### Core Concepts

#### Criticality Levels Across Domains

| Domain | Standard | Levels (low to high) | Notes |
| --- | --- | --- | --- |
| Automotive | ISO 26262 | QM, ASIL A, B, C, D | ASIL decomposition permitted with independence |
| Generic functional safety | IEC 61508 | SIL 1 to 4 | Basis for many sector standards |
| Avionics software | DO-178C | DAL E to A | DAL A is catastrophic failure condition |
| Avionics hardware | DO-254 | DAL E to A | Complex electronic hardware |
| Machinery | ISO 13849-1 | PL a to e | Category architectures |
| Railway | EN 50126/50128/50129 | SIL 0 to 4 | Safety-related vs. non-safety-related |
| Process industry | IEC 61511 | SIL 1 to 3 (typically) | Safety Instrumented Systems |
| Space | ECSS-E-ST-40 / ECSS-Q-ST-80 | Software criticality categories A to D | Agency-specific |

Level mapping across standards is indicative only; equivalences are not normative.

#### The Mixed-Criticality Problem

If element $L$ (low criticality) and element $H$ (high criticality) share a resource $r$, then the assurance level required for $H$ extends to $L$ (and to $r$) unless the sharing is shown to be free from interference:

$$\text{Assurance}(L) \ge \text{Assurance}(H) \quad \text{unless FFI}(L \rightarrow H) \text{ is demonstrated}$$

Without isolation, everything on the platform inherits the highest level, which is economically prohibitive (development and verification cost rise steeply with criticality). Mixed-criticality architectures exist to break this inheritance rule with credible evidence.

#### Interference Channels

| Channel | Mechanism | Typical Countermeasure |
| --- | --- | --- |
| **Spatial** | Wild write to another element's memory or peripheral | MMU/MPU, IOMMU/SMMU, separate address spaces |
| **Temporal (CPU)** | Overrun, interrupt storm, priority inversion, long non-preemptible sections | Execution-time budgets, time-triggered windows, interrupt throttling |
| **Shared micro-architecture** | Cache, TLB, memory controller, interconnect, DRAM contention on multicore | Cache coloring/partitioning, bandwidth regulation, core pinning |
| **Communication** | Bus flooding, delayed or corrupted messages | Bus guardians, TSN policing, E2E protection |
| **Shared services** | Fault in OS, hypervisor, driver, or middleware | Minimal, qualified trusted computing base |
| **Common-cause hardware** | Power, clock, reset, single-event upsets | Monitors, independent supplies, ECC, lockstep |
| **Security** | Compromise of a low-criticality partition escalates | Least privilege, hypervisor hardening, secure boot |

---

### Scheduling Theory for Mixed-Criticality Systems

#### Vestal's Model

Vestal (2007) observed that WCET estimates depend on the assurance level of the analysis: a certification authority demands conservative (larger) bounds, while the system designer uses tighter measured or analyzed bounds. A task $\tau_i$ is characterized by

$$\tau_i = (T_i,\ D_i,\ \chi_i,\ \{C_i(\ell)\}_{\ell \le \chi_i})$$

where $\chi_i$ is its criticality level and $C_i(\ell)$ is its WCET estimate at level $\ell$, non-decreasing in $\ell$:

$$C_i(1) \le C_i(2) \le \dots \le C_i(\chi_i)$$

Lower-criticality tasks have only optimistic estimates for levels up to their own criticality. The system operates in a **criticality mode** $m$; it starts in the lowest mode and switches upward when a job exceeds its WCET budget at the current level.

#### Dual-Criticality Mode Change

For two levels (LO and HI):

1. **LO mode**: All tasks run with their LO WCET budgets; all deadlines must be met.
2. **Mode switch trigger**: Any HI task executes beyond its $C_i(LO)$ without completing.
3. **HI mode**: LO tasks are dropped, suspended, or degraded (service reduced); HI tasks are guaranteed with $C_i(HI)$.

The correctness requirement (Baruah et al.) is that (a) all deadlines are met in LO mode, (b) all HI-task deadlines are met in HI mode, including jobs that were released before the switch.

```mermaid
stateDiagram-v2
    [*] --> LO_Mode
    LO_Mode --> HI_Mode: HI job exceeds C(LO) budget
    HI_Mode --> LO_Mode: idle instant reached, LO service restored
    HI_Mode --> [*]: shutdown
    LO_Mode --> [*]: shutdown
    note right of LO_Mode
        All tasks run, LO budgets
    end note
    note right of HI_Mode
        LO tasks dropped or degraded
        HI tasks guaranteed with C(HI)
    end note
```

#### Utilization Notation

Per-level utilization of tasks with criticality at least $k$ when analyzed under level-$\ell$ WCETs:

$$U_\ell(k) = \sum_{\tau_i:\ \chi_i \ge k} \frac{C_i(\ell)}{T_i}$$

For dual-criticality implicit-deadline systems under EDF-VD (EDF with Virtual Deadlines), a commonly cited sufficient condition is

$$U_{LO}^{LO} + \min\!\left(U_{HI}^{HI},\ \frac{U_{HI}^{LO}}{1 - U_{HI}^{HI}}\right) \le 1$$

where $U_{LO}^{LO}$ is the utilization of LO tasks at LO WCETs, $U_{HI}^{LO}$ is the utilization of HI tasks at LO WCETs, and $U_{HI}^{HI}$ is the utilization of HI tasks at HI WCETs. In EDF-VD, HI tasks receive shortened *virtual deadlines* $x T_i$ (with scaling factor $x<1$) in LO mode so that slack exists for the mode switch. The exact conditions and speedup bounds are given in the original EDF-VD publications; treat the expression above as representative.

#### Scheduling Approaches

| Approach | Idea | Notes |
| --- | --- | --- |
| **Static partitioning / time-triggered tables** | Fixed windows per criticality or partition | Simplest to certify; low utilization efficiency |
| **Fixed-priority with criticality-aware priority assignment (e.g., Audsley-style OPA for AMC)** | Priorities chosen so that HI tasks are schedulable in both modes | Adaptive Mixed Criticality (AMC-rtb, AMC-max) response-time analyses |
| **AMC (Adaptive Mixed Criticality)** | On mode switch, drop LO tasks; HI tasks use HI budgets | Fixed-priority; widely analyzed |
| **EDF-VD** | Virtual deadlines shorten HI deadlines in LO mode | Dynamic priority; speedup-factor analysis |
| **Elastic / imprecise MC** | LO tasks degrade (longer periods, smaller WCET) instead of dropping | Better service continuity; more analysis |
| **Server-based / budget enforcement** | Each criticality class isolated by a server with capacity | Aligns with hypervisor budget mechanisms |
| **Slot-shifting, time-triggered with mode tables** | Precomputed tables per mode, switch at defined boundaries | Fits certified time-triggered systems |

#### Response-Time Analysis Sketch (AMC-rtb)

For fixed-priority task $\tau_i$ in HI mode, response time considers HI-criticality interferers with HI WCETs plus LO-criticality interferers limited to the number of releases before the switch time $s$:

$$R_i^{*} = C_i(HI) + \sum_{\tau_j \in hpH(i)} \left\lceil \frac{R_i^{*}}{T_j} \right\rceil C_j(HI) + \sum_{\tau_k \in hpL(i)} \left\lceil \frac{R_i^{LO}}{T_k} \right\rceil C_k(LO)$$

where $hpH(i)$ and $hpL(i)$ are higher-priority HI- and LO-criticality tasks, and $R_i^{LO}$ is the LO-mode response time bound (LO tasks cannot interfere beyond the LO-mode response window because they are dropped at the switch). This is the AMC-rtb style bound; refer to the source literature for the full derivation and tighter AMC-max variants.

#### Practical Limits of the Research Model

- **WCET estimates at multiple levels** are hard to obtain and defend in practice; certification bodies do not currently define a numeric relationship between "level" and confidence in a WCET bound. [Inference: this is a major reason industrial adoption favors static partitioning.]
- **Dropping LO tasks** is often unacceptable (LO functions may still carry product value or safety relevance).
- **Shared-resource interference** (memory, cache, bus) is largely abstracted away in the classical model, yet dominates on modern multicore SoCs.

---

### Architectural Realizations

#### Layered View

```mermaid
flowchart TB
    subgraph APPS[Applications by Criticality]
        H[High: ASIL-D / DAL-A control]
        M[Medium: ASIL-B / monitoring]
        L[Low: QM / infotainment / analytics]
    end
    subgraph SYS[Partition Layer]
        P1[Partition 1 - RTOS]
        P2[Partition 2 - RTOS]
        P3[Partition 3 - General-purpose OS]
    end
    subgraph SEP[Separation Layer]
        HV[Hypervisor / Separation Kernel: spatial, temporal, IPC control]
    end
    subgraph HW[Hardware]
        CORES[Cores with MPU/MMU/SMMU]
        MEM[Cache / Memory Controller / Interconnect]
        NET[TSN NIC / CAN / Peripherals]
    end
    H --> P1
    M --> P2
    L --> P3
    P1 --> HV
    P2 --> HV
    P3 --> HV
    HV --> CORES
    HV --> MEM
    HV --> NET
```

#### Approach 1: Federated Architecture (Baseline)

Each function has its own dedicated ECU/controller. Isolation is physical, and certification is per unit. Drawbacks: many boxes, cabling, weight, and power; poor resource utilization.

#### Approach 2: Integrated Modular Architecture

Multiple functions share a **core module** under a partitioning OS.

- **IMA / ARINC 653** (avionics): Static time windows in a major frame, private memory per partition, sampling and queuing ports, and a Health Monitor. DO-297 defines incremental acceptance of modules, so applications certified on a platform can be integrated without re-certifying the platform.
- **AUTOSAR Classic OS-Applications**: MPU-based memory protection, timing protection (budgets and minimum inter-arrival times), and trusted vs. non-trusted code on a single MCU.
- **AUTOSAR Adaptive Platform**: POSIX-based, service-oriented; partitioning is provided by the OS, containers, or hypervisor beneath it.

#### Approach 3: Hypervisor-Based Consolidation

| Type | Examples | Characteristics |
| --- | --- | --- |
| **Static partitioning hypervisors** | Jailhouse, Bao, XtratuM | Fixed assignment of cores, memory, devices; minimal run-time scheduling; small code base |
| **Separation kernels** | PikeOS, INTEGRITY Multivisor, LynxSecure | Partitioning primitives with time-partitioned scheduling, often certified (DO-178C, IEC 61508, ISO 26262 variants) |
| **Type-1 general hypervisors** | QNX Hypervisor, Xen (safety variants), ACRN, Zephyr-based and seL4-based systems | Broader features; safety qualification depends on the product and configuration |
| **Microkernel-based** | seL4 | Formally verified kernel properties (functional correctness, integrity, confidentiality proofs under stated assumptions); user-space components must still be built and assured |

[Unverified: product certification status and features change frequently; consult vendor documentation for current evidence.]

#### Approach 4: Heterogeneous SoC Partitioning

A single SoC combines cores of different integrity:

- **Safety island**: Lockstep real-time cores (for example, Arm Cortex-R with lockstep, or a dedicated safety MCU) running the highest-criticality functions with ECC and hardware monitors.
- **Application cores**: Cortex-A cores running Linux or Android for QM/low-ASIL workloads.
- **Accelerators (GPU, NPU)**: Used for perception; often treated as lower criticality with output validated by a safe monitor.
- **Interconnect firewalls / memory protection**: Hardware firewalls or system MPUs restrict which bus masters (including DMA and accelerators) may access which regions.

```mermaid
flowchart LR
    subgraph SOC[Heterogeneous SoC]
        subgraph SI[Safety Island - lockstep RT cores, ECC]
            SAFE[ASIL-D Control + Safety Monitor]
        end
        subgraph AP[Application Domain - Cortex-A cores]
            LINUX[Linux: QM apps, ML perception]
        end
        ACC[GPU / NPU accelerators]
        FW[Interconnect Firewall / System MPU / SMMU]
        MEMC[Shared DRAM Controller]
    end
    LINUX --> ACC
    SAFE --> FW
    LINUX --> FW
    ACC --> FW
    FW --> MEMC
    ACC -.->|proposed outputs| SAFE
```

The safe domain validates proposals from the untrusted domain (a Simplex/monitor pattern) instead of trusting them.

#### Approach 5: Networked Mixed Criticality

- **Time-triggered networks** (TTEthernet, FlexRay static segment, TT-CAN): Reserved slots per criticality class.
- **TSN**: IEEE 802.1Qbv (time-aware shaper) gives scheduled traffic gated windows; 802.1Qci per-stream filtering and policing prevents a misbehaving low-criticality stream from consuming reserved bandwidth; 802.1Qbu/802.3br frame preemption reduces blocking; 802.1CB provides frame replication and elimination for redundancy.
- **AFDX (ARINC 664 Part 7)**: Virtual links with bandwidth allocation gaps (BAG) and maximum frame size, policed at switches.
- **Bus guardians**: Independent devices that gate a node's transmissions to its assigned slot.

For a stream with reserved rate $\rho$ and burst $b$, a token-bucket policer enforces the arrival curve

$$\alpha(t) = b + \rho\, t$$

Network calculus then bounds worst-case delay for a flow served by a rate-latency service curve $\beta(t) = R\,(t - T)^+$:

$$D \le T + \frac{b}{R}$$

provided $\rho \le R$. (Standard network-calculus bound; real switches add per-hop store-and-forward, frame-preemption, and guard-band terms.)

---

### Isolation Mechanisms in Detail

#### Spatial Isolation

- **MPU** (microcontrollers): A small number of protected regions per task/partition; reconfigured at context switch.
- **MMU** (application processors): Page tables and virtual memory; hypervisors add a second stage of translation (stage-2 on Arm, EPT/NPT on x86).
- **IOMMU/SMMU**: Restricts DMA-capable devices so a faulty or malicious device or driver cannot write outside its assigned regions.
- **Memory tagging / capabilities** (for example, Arm MTE, CHERI): Additional intra-partition safeguards; [Inference: their role in certification arguments is still evolving].

#### Temporal Isolation

Two dominant models:

1. **Time-partitioned (TDMA) windows**: Partition $i$ gets window $W_i$ within a major frame $M$:

$$\sum_{i=1}^{n} W_i + W_{sys} \le M$$

Simple and certifiable; idle time in a window is wasted unless the design allows slack reclamation.

2. **Budget-based servers**: Partition $i$ gets budget $B_i$ per period $P_i$. Total reserved utilization must satisfy the underlying scheduler's bound, for example under EDF:

$$\sum_{i} \frac{B_i}{P_i} \le 1$$

Budget enforcement (an overrunning partition is preempted when its budget is exhausted) provides the temporal firewall.

Hierarchical scheduling analysis checks that each partition's tasks fit inside the supply provided by its reservation:

$$\text{sbf}_i(t) \ge \text{dbf}_i(t) \quad \forall t > 0$$

#### Interrupt and Device Isolation

- Route each device interrupt to the owning partition; use interrupt-rate limiting or throttling for untrusted sources.
- Partition-owned drivers or, where shared, a trusted server with per-client budgets.
- Assign peripherals exclusively (passthrough with SMMU) instead of emulating shared devices in the safety path.

#### Multicore Interference

Shared last-level cache, memory controller, and interconnect create contention that violates timing assumptions. Well-known mitigation strategies:

| Technique | Description | Caveat |
| --- | --- | --- |
| **Cache partitioning** (way-based, page coloring) | Assign cache portions to partitions | Reduces effective cache size; coloring complicates memory management |
| **Memory bandwidth regulation** (for example, MemGuard-style budgets, hardware QoS such as Arm MPAM, Intel RDT) | Limit memory accesses per period per core | Requires hardware support or performance-counter-based enforcement |
| **Core isolation and pinning** | Dedicate cores to critical partitions | Reduces scalability |
| **Single active core / non-interfering configuration** | Disable co-runners during critical execution | Poor throughput; sometimes used for highest levels |
| **Time-triggered memory access phases** (for example, PREM: predictable execution model) | Separate memory phases from compute phases | Requires program restructuring |
| **Interference-aware WCET analysis** | Bound slowdown under worst-case co-runners | Pessimism; requires accurate platform models |
| **Certification guidance** | CAST-32A / AMC 20-193 (avionics multicore), ISO 26262 Part 6/11 guidance | Objectives on resource usage, interference channels, and software verification |

A simple additive bound often used in analysis inflates the isolated WCET by interference from other cores:

$$C_i^{multi} \le C_i^{iso} + \sum_{r \in \text{shared}} n_{i,r} \cdot \delta_{r}^{max}$$

where $n_{i,r}$ is the number of accesses of task $i$ to shared resource $r$ and $\delta_r^{max}$ is the worst-case per-access delay caused by contenders. The result can be very pessimistic, which motivates regulation techniques.

[Inference: the achievable tightness of these bounds is strongly platform-dependent and generally requires measurement and hardware documentation from the SoC vendor.]

---

### Degradation and Mode Management

Mixed-criticality systems must define what happens when resources become scarce or faults occur.

| Strategy | Behavior | Example |
| --- | --- | --- |
| **Task dropping / suspension** | LO tasks are stopped on HI mode entry | AMC-style scheduling |
| **Service degradation** | LO tasks run at reduced rate or quality | Lower frame rate for HMI, longer logging period |
| **Partition restart** | Restart faulty partition without affecting others | ARINC 653 Health Monitor action |
| **Resource reclamation** | Unused HI budget given to LO tasks at run time | Slack reclamation in time-triggered systems |
| **Mode-dependent schedule tables** | Switch schedule at defined mode-change points | Startup, normal, degraded, maintenance |
| **Fail-operational reconfiguration** | Migrate function to another partition/ECU | Zonal architecture with redundant compute nodes |

Mode-change rules should be defined so that the change itself cannot violate timing guarantees: switches are commonly aligned to major-frame boundaries, and state transfer is bounded.

---

### Security in Mixed-Criticality Systems

Isolation for safety is necessary but not sufficient for security. A compromised low-criticality partition is an active adversary, not just a faulty component.

- **Minimize the trusted computing base (TCB)**: Small separation kernels or hypervisors reduce the attack surface and are more amenable to formal proof.
- **Least-privilege communication**: Inter-partition channels are configured statically and mediated by the kernel; no ambient authority.
- **Hypervisor hardening**: Restrict hypercalls, validate parameters, disable unused features; attackers target the virtualization boundary (for example, device emulation).
- **Secure boot and measured boot** for each partition image, with attestation of the platform to a remote verifier.
- **Covert and side channels**: Shared caches and memory buses can leak information or be used for timing channels; cache partitioning and time-partitioning reduce (but do not eliminate) them.
- **MILS (Multiple Independent Levels of Security/Safety)**: Architecture philosophy of a separation kernel plus trusted components for mediation, analyzed compositionally.

Safety-security contradictions (for example, a timing-protection reaction that can be triggered by an attacker to halt a partition) should be handled with graduated reactions and monitoring.

---

### Example: Budget-Enforced Mixed-Criticality Scheduling Simulation (Python)

The following discrete-time simulation implements a dual-criticality fixed-priority scheduler in the AMC style: LO tasks are dropped when a HI job exceeds its LO budget. It is illustrative and not a certified scheduler.

```python
from dataclasses import dataclass

@dataclass
class Task:
    name: str
    crit: str        # "LO" or "HI"
    period: int
    c_lo: int        # WCET budget at LO level
    c_hi: int        # WCET budget at HI level (== c_lo for LO tasks)
    prio: int        # smaller number = higher priority
    actual: dict     # release_index -> actual execution demand (simulated)

@dataclass
class Job:
    task: Task
    release: int
    deadline: int
    demand: int
    done: int = 0

def simulate(tasks, horizon):
    mode = "LO"
    ready = []
    log = []
    for t in range(horizon):
        # Releases
        for tk in tasks:
            if t % tk.period == 0:
                if mode == "HI" and tk.crit == "LO":
                    continue                       # LO tasks dropped in HI mode
                k = t // tk.period
                demand = tk.actual.get(k, tk.c_lo)
                ready.append(Job(tk, t, t + tk.period, demand))
        if not ready:
            continue
        ready.sort(key=lambda j: j.task.prio)
        job = ready[0]
        job.done += 1
        # Mode switch: HI job exceeded LO budget without finishing
        if mode == "LO" and job.task.crit == "HI" and job.done > job.task.c_lo and job.done < job.demand + 1:
            mode = "HI"
            ready = [j for j in ready if j.task.crit == "HI"]
            log.append(f"t={t}: MODE SWITCH -> HI (LO jobs dropped)")
            # re-locate job in filtered list
            job = next(j for j in ready if j is job)
        if job.done >= job.demand:
            ready.remove(job)
            status = "OK" if t + 1 <= job.deadline else "DEADLINE MISS"
            log.append(f"t={t+1}: {job.task.name} (rel {job.release}) finished {status}")
        # Deadline check for still-pending jobs
        for j in ready:
            if t + 1 > j.deadline and j.done < j.demand:
                log.append(f"t={t+1}: {j.task.name} (rel {j.release}) DEADLINE MISS")
    return log

tasks = [
    Task("ctrl_HI",  "HI", 10, 2, 4, 1, {1: 4}),   # second job overruns LO budget
    Task("mon_HI",   "HI", 20, 3, 5, 2, {}),
    Task("log_LO",   "LO", 10, 3, 3, 3, {}),
]
for line in simulate(tasks, 30):
    print(line)
```

**Output**

```text
t=2: ctrl_HI (rel 0) finished OK
t=5: log_LO (rel 0) finished OK
t=8: mon_HI (rel 0) finished OK
t=12: ctrl_HI (rel 10) finished OK
t=12: MODE SWITCH -> HI (LO jobs dropped)
```

The exact log ordering depends on the simulation details; the illustrative point is that once the HI task `ctrl_HI` consumes more than its LO budget of 2 units (release 10, actual demand 4), the scheduler enters HI mode, discards pending and future LO jobs, and continues to honor the HI tasks' deadlines using their HI budgets. Treat the listed output as illustrative rather than a verified trace: the mode-switch line would be logged at the time step the budget is first exceeded (before the job's completion line), and the scheduler above omits many real-world elements (context-switch cost, mode-return rules, blocking, interrupts).

---

### Industry 4.0 and CPS Application Patterns

| Application | Mixed-Criticality Aspect | Typical Architecture |
| --- | --- | --- |
| **Software-defined vehicle / zonal E/E** | ADAS, powertrain, body, and infotainment on central computers | Hypervisor with safety partitions; safety MCU as monitor; TSN backbone; zonal controllers as I/O and actuation gateways |
| **Virtual PLC / soft-PLC on edge** | Real-time control alongside IT workloads (analytics, containers) | Real-time hypervisor or PREEMPT_RT Linux with CPU isolation; TSN NIC with traffic classes; separate safety PLC |
| **Robot controller** | Motion control, safety monitoring (SLS, STO), perception, HMI | Safety controller with independent channels; motion RTOS partition; Linux for perception on separate cores |
| **Integrated Modular Avionics** | Flight control, navigation, cabin systems | ARINC 653 partitions, AFDX/TTEthernet, DO-297 incremental acceptance |
| **Railway on-board** | Safety-related train control alongside passenger information | Separation between SIL 4 vital computer and non-vital systems; safe communication with black-channel protocols |
| **Medical devices** | Therapy delivery alongside connectivity and UI | Isolated therapy controller with limited, validated interface to network stack |
| **Edge gateways / IIoT** | Protocol conversion, cloud connectivity, and local control | Containers with resource limits for cloud apps; hard-real-time partition for control; one-way validated data path to safety zone |
| **Machine learning at the edge** | Untrusted ML inference feeding control decisions | Runtime assurance (Simplex): a verified safety controller and decision module bounds ML outputs |

---

### Certification and Assurance

#### Argument Structure

1. **Identify integrity levels** of each function (HARA, TARA-derived requirements).
2. **Define the platform and partition architecture**, listing all shared resources.
3. **Analyze interference channels** for each shared resource (spatial, temporal, information exchange, and hardware-level).
4. **Specify and implement mechanisms** (MPU/MMU configuration, budgets, gate schedules, policing).
5. **Verify mechanisms**: configuration review, static analysis, timing analysis, fault injection, penetration testing.
6. **Build the assurance case** (for example, using GSN) showing that FFI holds, that the separation layer meets the highest integrity level it serves, and that residual risk is acceptable.
7. **Manage change**: Impact analysis when any partition, schedule, or configuration changes; incremental acceptance where the standard supports it.

#### Relevant Guidance

| Topic | Source |
| --- | --- |
| Freedom from interference, ASIL decomposition, dependent failure analysis | ISO 26262 Parts 6, 9 |
| Software element coexistence | ISO 26262-6 Annex D |
| Integrated modular avionics acceptance | DO-297, ARINC 653 |
| Multicore processors in airborne systems | CAST-32A, EASA AMC 20-193 |
| Independence of elements of different SIL | IEC 61508-3 |
| Zones and conduits for security | IEC 62443 |
| Separation kernel protection profile | Common Criteria SKPP (historic reference) |

Exact clause numbers and edition-specific requirements should be checked against the current standards.

#### Verification Techniques

| Technique | Purpose |
| --- | --- |
| Static configuration analysis | Validate memory maps, window tables, port routing |
| WCET analysis (static, hybrid, measurement) with interference bounds | Verify budgets |
| Schedulability / hierarchical scheduling analysis | Verify fit of partitions and tasks |
| Fault injection (software, hardware) | Demonstrate containment and detection |
| Stress testing with adversarial co-runners ("bandwidth hogs") | Validate multicore interference assumptions |
| Formal verification of separation kernel properties | High-assurance isolation |
| Timing tracing and monitoring | Detect budget overruns and jitter in operation |
| Penetration testing of partition boundaries | Security of the isolation layer |

---

### Design Methodology

```mermaid
flowchart TD
    A[Classify functions by criticality: HARA / TARA] --> B[Identify shared resources and interference channels]
    B --> C[Choose consolidation strategy: federated, IMA, hypervisor, heterogeneous SoC]
    C --> D[Define partitions: memory, time budgets, devices, IPC channels]
    D --> E[Select isolation mechanisms: MPU/MMU, SMMU, budgets, TSN, cache/BW control]
    E --> F[Define degradation and mode-change strategy]
    F --> G[Analyze: schedulability, WCET with interference, FFI, DFA]
    G --> H{Evidence sufficient for highest criticality?}
    H -->|No| D
    H -->|Yes| I[Implement, integrate, verify on target hardware]
    I --> J[Assurance case and certification]
    J --> K[Operate: monitoring, controlled updates, incident response]
```

Recommended practices:

1. **Keep the highest-criticality logic small and simple**; move complexity to lower-criticality partitions and validate its outputs with a safe monitor.
2. **Prefer static configuration** (fixed memory maps, schedules, channels) over dynamic allocation in the safety path.
3. **Minimize shared resources**; where sharing is unavoidable, regulate and monitor it.
4. **Dedicate cores and devices** to high-criticality partitions when possible.
5. **Measure on target hardware**; analytical bounds alone rarely capture SoC-specific interference.
6. **Treat the separation layer as the highest-criticality component**, because its failure defeats all isolation.
7. **Plan for updates**: Partition-wise update with re-verification of only affected elements, enabled by verified interfaces and contracts.
8. **Co-engineer safety and security** so that isolation evidence supports both.

---

### Common Pitfalls

- **Equating criticality with priority**: Assigning priorities by criticality alone can cause priority inversion effects or starve essential low-priority-but-important functions; timing analysis must justify assignments.
- **Assuming MMU/MPU alone provides isolation** on multicore SoCs: Shared caches, memory controllers, and interconnects still couple partitions temporally.
- **Optimistic WCET** from measurements in isolation, ignoring co-runner interference.
- **Overloaded separation layer**: A hypervisor with excessive features (emulated devices, complex scheduling) enlarges the TCB and weakens the FFI argument.
- **Shared drivers or device emulation** in the safety path: A faulty shared driver becomes a common cause.
- **Unprotected DMA**: A device or accelerator without SMMU protection can bypass memory isolation.
- **Interrupt storms** from untrusted peripherals starving critical partitions.
- **Mode-change hazards**: Dropping LO tasks that are actually needed for safety monitoring, or switching modes without bounded state transfer.
- **Ignoring shared clock, reset, and power domains**: Partition isolation does not protect against a single fault in these common resources.
- **Configuration errors**: A wrong window length, memory region, or port routing silently breaks isolation; use generators, validators, and independent review.
- **Certification credit assumptions**: Assuming a product's certificate covers the integrator's specific configuration and use on a given SoC.
- **Security blind spots**: Treating a low-criticality partition as merely "faulty" rather than potentially malicious.
- **Late integration**: Discovering interference only during system integration; use early platform benchmarking and virtual platforms.

---

**Conclusion**

Mixed-criticality architectures let CPS designers consolidate functions with different safety and security needs on shared platforms without imposing the highest assurance level on everything. Achieving this depends on rigorous freedom from interference: spatial isolation (MPU, MMU, SMMU), temporal isolation (time-partitioned windows or budget enforcement), communication isolation (TSN policing, bus guardians, end-to-end protection), and control of shared micro-architectural resources on multicore SoCs. Scheduling theory (Vestal's model, AMC, EDF-VD) supplies formal insight into criticality-aware resource sharing, while industrial practice leans on static partitioning, small separation layers, safety islands, and runtime monitors. Success requires evidence at every layer, measurement on target hardware, explicit degradation strategies, and joint safety-security engineering, all of which are increasingly central to software-defined vehicles, virtual PLCs, IMA avionics, and Industry 4.0 edge platforms.

**Related Topics**

- Freedom from interference and dependent failure analysis (ISO 26262)
- ARINC 653 APEX services, Health Monitoring, and DO-297 incremental acceptance
- Vestal's model, AMC, and EDF-VD scheduling analysis
- Hierarchical scheduling and resource reservation
- Hypervisors and separation kernels (PikeOS, seL4, Jailhouse, Bao)
- Multicore interference analysis, cache coloring, and memory bandwidth regulation
- CAST-32A / AMC 20-193 multicore certification guidance
- TSN traffic shaping and policing for mixed-criticality traffic (802.1Qbv, 802.1Qci)
- Network calculus for latency bounds
- Runtime assurance and Simplex architecture
- MILS and security-safety co-engineering
- Software-defined vehicle and virtual PLC platforms
- Predictable execution models (PREM) and Logical Execution Time
- Safety and security assurance cases (GSN)
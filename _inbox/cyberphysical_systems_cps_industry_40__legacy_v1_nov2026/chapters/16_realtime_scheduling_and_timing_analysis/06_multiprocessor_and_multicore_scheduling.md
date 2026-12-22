## Multiprocessor and Multicore Scheduling


### Overview

Modern Cyber-Physical Systems (CPS) increasingly run on multiprocessor and multicore hardware: automotive domain controllers with lockstep and application cores, industrial edge controllers and soft/virtual PLCs on multicore x86 or Arm SoCs, robot controllers combining a hard real-time servo core with perception cores, and gateways that consolidate OPC UA, EtherCAT/TSN stacks, and analytics. Consolidating workloads onto fewer, more powerful processors reduces cost, weight, and wiring, but it breaks several assumptions of classical **uniprocessor** real-time scheduling theory.

This reference covers:

- Platform and task models for multiprocessor scheduling
- Why multiprocessor scheduling is fundamentally harder (Dhall's effect, anomalies, no critical instant)
- Partitioned, global, semi-partitioned, and clustered scheduling
- Optimal proportionate-fair algorithms (Pfair, DP-Fair family)
- Parallel (DAG) task scheduling
- Multiprocessor locking protocols
- Shared-resource interference on multicore (caches, buses, DRAM) and its effect on timing analysis
- Mixed-criticality scheduling
- Heterogeneous platforms
- Practical implementation on Linux PREEMPT_RT, RTOSes, AUTOSAR, and hypervisors, with code and a worked example

**Key Points**

- Uniprocessor optimality results (Rate Monotonic, Earliest Deadline First) do not carry over to multiprocessors.
- The central design decision is **where jobs may execute**: fixed to one core (partitioned), free to migrate (global), or a controlled mixture (semi-partitioned, clustered).
- On real multicore hardware, **shared-resource interference** often dominates the timing budget more than the scheduling policy itself.
- For hard real-time CPS, determinism (isolation, partitioning, static tables) is usually preferred over theoretical utilization optimality.

---

### Problem Setting and Notation

#### Task model

The standard workload model is the **sporadic task model**. Task $\tau_i = (C_i, D_i, T_i)$ releases jobs separated by at least $T_i$ time units; each job needs at most $C_i$ units of execution (its Worst-Case Execution Time, WCET) and must finish within $D_i$ of its release.

- **Implicit deadlines:** $D_i = T_i$
- **Constrained deadlines:** $D_i \le T_i$
- **Arbitrary deadlines:** no relation between $D_i$ and $T_i$

Derived quantities:

$$u_i = \frac{C_i}{T_i}, \qquad U_{sum} = \sum_i u_i, \qquad u_{max} = \max_i u_i, \qquad \delta_i = \frac{C_i}{\min(D_i, T_i)}$$

where $u_i$ is the utilization, $U_{sum}$ the total utilization, and $\delta_i$ the density.

For $m$ identical processors, two necessary conditions for feasibility of sequential (non-parallel) tasks are $u_i \le 1$ for all $i$ and $U_{sum} \le m$.

#### Platform models

| Model | Description | Typical hardware |
| --- | --- | --- |
| **Identical** | All cores have the same speed | Symmetric multicore CPU |
| **Uniform (related)** | Cores differ by a speed factor $s_k$ | big.LITTLE with fixed frequency ratios |
| **Unrelated (heterogeneous)** | Execution time depends on the (task, core) pair | CPU + GPU + DSP + accelerator SoCs |

#### Software architecture models

| Architecture | Meaning | Real-time implication |
| --- | --- | --- |
| **SMP** (Symmetric Multiprocessing) | One OS instance schedules tasks across all cores | Flexible, but shared kernel data structures and migrations add jitter |
| **AMP** (Asymmetric Multiprocessing) | Each core (or core group) runs its own OS or bare-metal image | Strong isolation, explicit inter-core communication (for example shared memory with mailbox/IPI, RPMsg/OpenAMP) |
| **BMP** (Bound Multiprocessing) | One SMP OS with tasks bound to cores | Partitioned scheduling inside an SMP kernel |
| **Hypervisor partitioning** | A hypervisor statically assigns cores/VMs | Used for mixed-criticality consolidation and virtual PLCs |

---

### Why Multiprocessor Scheduling Is Harder

#### 1. Dhall's effect

**Rate Monotonic (RM)** assigns fixed priorities by period (shorter period, higher priority). **Earliest Deadline First (EDF)** always runs the job with the earliest absolute deadline. Both are optimal on one processor within their classes. On $m$ processors, their global versions can fail at a total utilization barely above $1$, no matter how large $m$ is.

**Example (Dhall's effect).** Take $m$ processors, $m$ light tasks $\tau_1,\dots,\tau_m$ with $C = 2\varepsilon$, $T = D = 1$, and one heavy task $\tau_{m+1}$ with $C = 1$, $T = D = 1+\varepsilon$. At $t = 0$, the $m$ light jobs have deadline $1$, which is earlier than the heavy job's deadline $1+\varepsilon$, so global EDF runs all $m$ light jobs on all $m$ cores for $2\varepsilon$. The heavy job starts at $2\varepsilon$, needs $1$ unit, and finishes at $1+2\varepsilon > 1+\varepsilon$, so it misses its deadline. Total utilization is

$$U_{sum} = 2m\varepsilon + \frac{1}{1+\varepsilon} \xrightarrow{\varepsilon \to 0} 1,$$

which is only $1/m$ of the platform capacity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 270" width="680" height="270" role="img" font-family="sans-serif" font-size="12">
<text x="10" y="20" font-weight="bold" fill="currentColor">Dhall's effect under global EDF, m = 2, epsilon = 0.1 (svg_diagram)</text>
<text x="10" y="84" fill="currentColor">CPU 1</text>
<text x="10" y="144" fill="currentColor">CPU 2</text>
<rect x="80" y="60" width="80" height="40" fill="#9ecae1" stroke="currentColor" />
<text x="92" y="84" fill="#000000">T1 (0.2)</text>
<rect x="160" y="60" width="400" height="40" fill="#fdae6b" stroke="currentColor" />
<text x="300" y="84" fill="#000000">T3 heavy (1.0)</text>
<rect x="80" y="120" width="80" height="40" fill="#9ecae1" stroke="currentColor" />
<text x="92" y="144" fill="#000000">T2 (0.2)</text>
<text x="300" y="144" fill="currentColor" font-style="italic">CPU 2 idle while T3 is late</text>
<line x1="80" y1="185" x2="610" y2="185" stroke="currentColor" />
<line x1="80" y1="180" x2="80" y2="190" stroke="currentColor" />
<text x="76" y="204" fill="currentColor">0</text>
<line x1="160" y1="180" x2="160" y2="190" stroke="currentColor" />
<text x="148" y="204" fill="currentColor">0.2</text>
<line x1="480" y1="180" x2="480" y2="190" stroke="currentColor" />
<text x="472" y="204" fill="currentColor">1.0</text>
<line x1="560" y1="180" x2="560" y2="190" stroke="currentColor" />
<text x="552" y="204" fill="currentColor">1.2</text>
<line x1="520" y1="48" x2="520" y2="190" stroke="#e41a1c" stroke-dasharray="5,3" />
<text x="470" y="42" fill="#e41a1c">T3 deadline 1.1</text>
<text x="500" y="226" fill="#e41a1c">T3 completes at 1.2: deadline miss</text>
<text x="10" y="252" fill="currentColor">Time axis in arbitrary units; the light tasks (C = 0.2, T = 1) preempt the heavy task (C = 1, T = 1.1) because of earlier deadlines.</text>
</svg>

#### 2. No known critical instant

On a uniprocessor, simultaneous release of all tasks (the *critical instant*) yields the worst-case response time for fixed-priority scheduling. On multiprocessors, global fixed-priority and global EDF have **no such known critical instant**; synchronous release is generally not the worst case. Therefore, simulating the synchronous arrival pattern does not prove schedulability for sporadic tasks.

#### 3. Scheduling anomalies

Graham's anomalies show that for list scheduling on multiprocessors, **reducing** execution times, **adding** processors, or **relaxing** precedence constraints can **increase** the makespan. A related property is **sustainability**: a schedulability test is sustainable if a task set that passes it still passes when execution times shrink, periods grow, or deadlines relax. Sustainability matters because WCETs are upper bounds and real executions are shorter. Tests should be checked for this property before being trusted at design time.

#### 4. Computational complexity

Assigning tasks to cores under partitioning is a **bin-packing** problem (strongly NP-hard). Optimal global scheduling can be achieved by fluid-based algorithms but with high preemption and migration costs.

---

### Scheduling Taxonomy

```mermaid
flowchart TD
    A["Multiprocessor Scheduling"] --> B["Partitioned: no migration"]
    A --> C["Global: free migration"]
    A --> D["Hybrid"]
    B --> B1["Partitioned EDF"]
    B --> B2["Partitioned Fixed Priority"]
    C --> C1["Global EDF / Global FP"]
    C --> C2["Optimal: Pfair, LLREF, RUN, DP-Fair"]
    D --> D1["Semi-partitioned: task splitting"]
    D --> D2["Clustered: global within a core cluster"]
```

Orthogonal axes:

- **Priority class:** task-level fixed priority (FP), job-level fixed priority (EDF), job-level dynamic priority (Least Laxity First, Pfair)
- **Migration:** none (partitioned), at job boundaries only (restricted migration), at any time (full migration)
- **Preemption:** preemptive, non-preemptive, limited-preemptive

| Approach | Run-queue | Migration cost | Schedulability tests | Utilization bound (implicit deadlines) | Overhead behavior |
| --- | --- | --- | --- | --- | --- |
| **Partitioned** | One per core | None | Reuse uniprocessor tests per core | Up to about $(m+1)/2$ worst case | Low, predictable |
| **Global** | One shared | High (cache and TLB refill) | Sufficient tests only (GFB, BCL/RTA, etc.) | Lower for simple policies; $m$ for optimal ones | Lock contention on shared queue, many migrations |
| **Semi-partitioned** | Per core plus split tasks | Limited (split tasks only) | Per-core analysis with adjusted parameters | Higher than pure partitioning | Moderate |
| **Clustered** | One per cluster | Within the cluster (shared cache) | Global tests per cluster | Between partitioned and global | Matches cache topology |

---

### Partitioned Scheduling

Each task is statically assigned to one core; each core then runs a **uniprocessor** scheduler (EDF or fixed priority). Strengths: reuse of mature uniprocessor analysis, no migration, cache affinity, simple run-queues, and fault containment. Weakness: allocation is bin-packing, so capacity can be stranded.

#### Allocation heuristics

- **First-Fit (FF):** place the task on the first core where it fits
- **Best-Fit (BF):** pick the core with the least remaining capacity that still fits
- **Worst-Fit (WF):** pick the core with the most remaining capacity (balances load)
- **Decreasing variants (FFD, BFD, WFD):** sort tasks by decreasing utilization first

"Fits" means the per-core schedulability test passes:

- **EDF, implicit deadlines:** $\sum u_i \le 1$ on the core (exact)
- **EDF, constrained deadlines:** processor demand criterion or density-based sufficient test
- **Fixed priority (RM):** Liu–Layland bound $n(2^{1/n}-1)$ (sufficient), hyperbolic bound $\prod(u_i + 1) \le 2$ (sufficient), or exact Response-Time Analysis (RTA)

For fixed-priority tasks on one core, the response time of $\tau_k$ is the least fixed point of

$$R_k = C_k + \sum_{i \in hp(k)} \left\lceil \frac{R_k}{T_i} \right\rceil C_i$$

and $\tau_k$ meets its deadline if $R_k \le D_k$.

#### Utilization bound for partitioned EDF

Let $\beta = \lfloor 1/u_{max} \rfloor$. For implicit-deadline tasks, any allocation heuristic that never rejects a task that fits somewhere (such as FF) succeeds if

$$U_{sum} \le \frac{\beta m + 1}{\beta + 1}$$

(López et al.). In the worst case $\beta = 1$, which gives $(m+1)/2$. Intuitively, $m+1$ tasks of utilization slightly above $1/2$ cannot be packed onto $m$ cores although total utilization is nearly $(m+1)/2$.

**Key Points**

- Heavy tasks (large $u_i$) hurt partitioning the most; splitting them across cores is the motivation for semi-partitioned scheduling.
- Fixed-priority partitioned systems are common in AUTOSAR Classic and PLC runtimes because they map to static task-to-core configuration.
- Partitioned EDF can fill a core to 100% (implicit deadlines), whereas partitioned RM generally cannot unless periods are harmonic or exact RTA passes.

---

### Global Scheduling

A single priority-ordered ready queue serves all $m$ cores; at any time the $m$ highest-priority ready jobs run. Jobs may be preempted on one core and resumed on another. This is **work-conserving**: no core idles while a job is ready (except for affinity restrictions).

#### Global EDF (G-EDF) sufficient tests

**GFB test (Goossens, Funk, Baruah)** for implicit deadlines:

$$U_{sum} \le m\,(1 - u_{max}) + u_{max}$$

**Variant with priority promotion, EDF-US[1/2]:** give tasks with $u_i > 1/2$ the highest priority and schedule the rest by EDF; schedulable if

$$U_{sum} \le \frac{m+1}{2}$$

**RM-US[$m/(3m-2)$] (Andersson, Baruah, Jonsson):** tasks with $u_i > m/(3m-2)$ get top priority, others use RM; schedulable if

$$U_{sum} \le \frac{m^2}{3m-2}$$

These tests are **sufficient, not necessary**; real task sets often pass in simulation yet fail the test.

#### Global fixed-priority response-time analysis

A widely used sufficient analysis for constrained-deadline sporadic tasks with integer time parameters (Bertogna and Cirinei) bounds the interference from higher-priority tasks. The workload of task $\tau_i$ in a window of length $L$, accounting for carry-in, is

$$N_i(L) = \left\lfloor \frac{L + R_i - C_i}{T_i} \right\rfloor, \qquad W_i(L) = N_i(L)\, C_i + \min\big(C_i,\; L + R_i - C_i - N_i(L)\, T_i\big)$$

and the response time of $\tau_k$ is the least fixed point of

$$R_k = C_k + \left\lfloor \frac{1}{m} \sum_{i \in hp(k)} \min\big(W_i(R_k),\; R_k - C_k + 1\big) \right\rfloor$$

Here $R_i$ for higher-priority tasks must already be known (processing tasks in priority order). Several refined and tighter tests exist; exact bounds and applicability depend on the specific publication and assumptions [version-dependent across the literature].

**Priority assignment:** RM and Deadline Monotonic are not optimal for global fixed priority. Audsley's Optimal Priority Assignment algorithm applies only to tests that satisfy its compatibility conditions, so check the specific test before using it.

#### Properties of global scheduling

- **Pros:** automatic load balancing, better average-case behavior, soft real-time friendliness, and a higher achievable utilization for tasks with large $u_i$
- **Cons:** weak hard real-time tests, migration overhead (cache and TLB refill), shared run-queue lock contention, and difficulty bounding inter-core interference

[Inference: Empirical comparisons on commodity multicore hardware report that partitioned EDF often performs best for hard real-time workloads once overheads are included, whereas global and clustered EDF are competitive for soft real-time (bounded tardiness) workloads; results depend on core count, cache topology, and the overhead model.]

---

### Optimal Proportionate-Fair Scheduling

**Pfair** (proportionate fairness) divides time into unit quanta and gives each task a *fluid* share equal to its weight $w_i = C_i/T_i$. The **lag** of task $T$ at time $t$ is

$$\mathrm{lag}(T,t) = w\,t - \mathrm{allocated}(T,t)$$

and Pfair requires $-1 < \mathrm{lag}(T,t) < 1$ at all times. Each quantum of execution is a *subtask*; subtask $i$ has a window

$$r(T_i) = \left\lfloor \frac{i-1}{w} \right\rfloor, \qquad d(T_i) = \left\lceil \frac{i}{w} \right\rceil$$

**Example.** For $w = 3/7$: subtask 1 has window $[0,3)$, subtask 2 has $[2,5)$, subtask 3 has $[4,7)$. A Pfair scheduler such as **PD²** selects, at each quantum, the $m$ eligible subtasks with the earliest deadlines (plus tie-breaking rules). For implicit-deadline periodic tasks it is **optimal**: any set with $U_{sum} \le m$ and $u_i \le 1$ is schedulable.

Related optimal algorithms reduce the high preemption and migration count:

- **LLREF** (Largest Local Remaining Execution First) based on the T-L plane
- **DP-Fair** (deadline partitioning fairness)
- **RUN** (Reduction to UNiprocessor), which converts the multiprocessor problem into a hierarchy of uniprocessor problems and typically produces far fewer preemptions
- **U-EDF**

**Key Points**

- Optimal means no utilization loss in theory; it does **not** mean low overhead.
- Quantum-based Pfair requires slotted time and synchronized cores, which matches time-triggered CPS designs but is awkward for event-driven ones.
- [Inference: Real deployments of these algorithms on commodity OSes are rare; they are mostly used as theoretical references and in research kernels such as LITMUS^RT.]

---

### Semi-Partitioned and Clustered Scheduling

#### Semi-partitioned

Most tasks are assigned to one core; a few tasks are **split** and allowed to migrate between a small number of cores.

- **EDF-fm:** fixed-migration; targets bounded tardiness
- **EDF-WM:** windowed migration; a split task's deadline is divided into windows, one per core
- **C=D splitting:** the first piece gets $C' = D'$ (zero laxity, so it effectively runs immediately on its core under EDF), and the remainder runs on another core with deadline $D - C'$ and execution $C - C'$

Semi-partitioned algorithms push achievable utilization well above the partitioned worst case while keeping migration limited to few tasks.

#### Clustered

Cores are grouped (for example, cores sharing an L2 or L3 cache or a NUMA node). Tasks are partitioned across clusters; within a cluster, **global** scheduling applies. This captures cache locality (cheap migrations inside a cluster) and limits run-queue contention.

---

### Parallel (DAG) Task Scheduling

Many CPS workloads (perception, motion planning, model-predictive control) are internally parallel. A **DAG task** is a graph of subtasks with precedence. Define:

- $C_i$ (volume, total work) and $L_i$ (length, critical-path length)

**Graham's bound** for a single DAG job on $m$ cores under any work-conserving scheduler:

$$R \le L + \frac{C - L}{m}$$

**Federated scheduling (Li et al.):** a *heavy* task ($C_i > D_i$) gets dedicated cores

$$n_i = \left\lceil \frac{C_i - L_i}{D_i - L_i} \right\rceil$$

while light tasks are scheduled sequentially on the remaining cores (partitioned or global). Federated scheduling has a capacity augmentation bound of $2$, meaning that if a task set can be scheduled on $m$ cores by an optimal scheduler it is schedulable on $m$ cores of speed $2$ by this method, and its overhead and implementation are simple. Global EDF for DAG tasks has a larger capacity augmentation bound, approximately $2.618$.

**Example.** A task has $C = 12$ ms of work, critical path $L = 4$ ms, and $D = 8$ ms. Heavy since $C > D$. Required cores: $n = \lceil (12-4)/(8-4) \rceil = 2$. Graham's bound with $m = 2$ gives $R \le 4 + (12-4)/2 = 8$ ms, which meets the deadline.

---

### Resource Sharing and Synchronization

Tasks on different cores share data (sensor buffers, actuator commands, communication stacks), so **multiprocessor locking protocols** are required. Key difference from uniprocessors: remote blocking, where a task waits for a lock held by a task on another core, and priority inheritance alone does not bound it.

| Protocol | Style | Notes |
| --- | --- | --- |
| **MPCP** (Multiprocessor Priority Ceiling Protocol) | Suspension-based, partitioned FP | Global critical sections run at boosted priority |
| **MSRP** (Multiprocessor Stack Resource Policy) | Spin-based, partitioned | Tasks spin non-preemptively; FIFO queue ordering bounds waiting; closest to AUTOSAR OS spinlocks |
| **FMLP / FMLP+** (Flexible Multiprocessor Locking Protocol) | Hybrid (short: spin, long: suspend) | Works with partitioned and global scheduling |
| **OMLP** (O(m) Locking Protocol) | Suspension-based | Asymptotically optimal priority-inversion blocking |

**Design guidance**

- Keep critical sections short (microseconds); spinning with non-preemptive sections is simple and bounded.
- Nesting increases blocking and risks deadlock; use a resource ordering or group locks.
- Prefer **lock-free or wait-free** structures (for example single-writer SPSC ring buffers, triple buffering) between a hard real-time loop and non-real-time consumers.

---

### Multicore Interference and Timing Analysis

On a multicore chip, tasks on different cores interfere through shared hardware even with **perfect scheduling-level isolation**. This is the main obstacle to certifying multicore real-time systems (domain guidance such as avionics' CAST-32A and the automotive safety standard ISO 26262 treats freedom from interference explicitly).

#### Interference channels

| Shared resource | Interference mechanism |
| --- | --- |
| Last-level cache (LLC) | Eviction by other cores, cache-related preemption/migration delay |
| Interconnect and bus | Arbitration delays |
| DRAM controller | Bank conflicts, row-buffer misses, refresh, queueing |
| Memory-mapped I/O, DMA | Bandwidth contention |
| Power/thermal | DVFS and throttling change execution speed |
| Kernel structures | Locks, inter-processor interrupts, timer tick handling |

#### Modeling

A simplified, conservative way to account for interference is to inflate the WCET measured in isolation. For a round-robin bus shared by $m$ cores, with $N_i$ memory accesses and maximum access duration $d_{max}$:

$$C_i' = C_i^{iso} + N_i\,(m-1)\,d_{max}$$

This is pessimistic but composable. Tighter approaches compute interference per resource (bus, bank, cache) with arrival curves or request-bound functions, producing a response time of the form $R_i = C_i^{iso} + I_i^{sched} + I_i^{mem}$ [model-dependent; accuracy relies on hardware documentation, which is often incomplete for commercial SoCs].

#### Mitigation techniques

1. **Cache partitioning:** page coloring in software, or hardware support such as Intel Cache Allocation Technology (CAT) and Arm MPAM, assigns LLC ways/partitions per core or VM.
2. **Memory bandwidth regulation:** MemGuard-style per-core budgets enforced with performance counters; hardware equivalents include Intel MBA and Arm MPAM.
3. **Predictable execution model (PREM):** split each task into a *memory phase* (prefetch into local memory/cache) and an *execution phase* (no main-memory access), and schedule memory phases so they never overlap across cores.
4. **TDMA or time-triggered bus/memory access:** static arbitration gives bounded access latency.
5. **Core isolation:** dedicate cores to critical tasks, keep other workloads away from them, and move interrupts away.
6. **Hardware choice:** prefer SoCs with documented interference behavior, lockstep or split-lock cores, or real-time cores (for example Cortex-R) with tightly coupled memory.
7. **Time-triggered static schedules:** synthesize offline per-core tables (via ILP, SMT, or constraint programming) so interference is analyzed once at design time; this fits TSN-synchronized CPS where task and network schedules are co-designed.

#### Measurement-based validation

Static WCET analysis for multicore is limited by hardware complexity, so projects often combine static analysis, measurement-based probabilistic timing analysis (MBPTA), and stress testing with *interference generators* (co-running memory-hammering tasks) to estimate worst-case slowdown. High-water-mark measurements are **not** safe bounds on their own; apply margins and document assumptions.

---

### Mixed-Criticality Scheduling

Consolidating safety-critical and non-critical functions on one chip requires **mixed-criticality** (MC) scheduling. In **Vestal's model** each task has multiple WCET estimates, a larger one for higher criticality levels. The system starts in LO mode; if any job overruns its LO WCET, it switches to HI mode, in which LO-criticality jobs may be dropped or degraded.

**Adaptive Mixed Criticality (AMC)** analysis for fixed priority has the response time bound (AMC-rtb) for a HI-criticality task $\tau_i$ after the mode switch:

$$R_i^{HI} = C_i(HI) + \sum_{j \in hpH(i)} \left\lceil \frac{R_i^{HI}}{T_j} \right\rceil C_j(HI) + \sum_{j \in hpL(i)} \left\lceil \frac{R_i^{LO}}{T_j} \right\rceil C_j(LO)$$

where $hpH(i)$ and $hpL(i)$ are the higher-priority HI- and LO-criticality tasks, and $R_i^{LO}$ is the LO-mode response time. **EDF-VD** (EDF with Virtual Deadlines) shortens the deadlines of HI-criticality tasks in LO mode so they have slack to absorb overruns; its speedup factor on a uniprocessor is $4/3$.

Multicore adds questions: whether a mode switch is **per core** or **system-wide**, how to partition tasks across cores by criticality, and whether LO tasks on other cores must be throttled when interference causes a HI-task overrun. Hypervisor-based or partitioned designs usually keep switches local to a core to limit coupling.

---

### Heterogeneous Platforms

- **Uniform multiprocessors (big.LITTLE):** execution times scale with core speed. Linux's Energy-Aware Scheduling and capacity-aware placement address efficiency, but hard real-time workloads usually pin critical tasks to a fixed core type and fixed frequency to avoid speed variation.
- **Unrelated processors (CPU + GPU/NPU/DSP):** assignment of each job to a processing element is typically formulated as an integer or linear program with rounding; GPU kernels are often non-preemptive or only coarsely preemptive, so they are modeled as non-preemptive blocking.
- **Accelerator offloading in CPS:** vision inference, point-cloud processing, and neural control often run on GPUs/NPUs; analysis treats the accelerator as a shared, mostly non-preemptive resource with its own queue and uses locking-protocol-style bounds.

---

### Overheads and Their Accounting

Schedulability analysis must incorporate system overheads, otherwise a test that passes on paper may fail on hardware:

- Release (timer interrupt) latency and scheduling decision cost
- Context switch cost
- **Cache-related preemption/migration delay (CRPD/CRMD)**
- Inter-processor interrupt (IPI) latency and run-queue lock contention
- Tick processing and timer-interrupt jitter

Common technique: inflate each task's WCET by per-job overhead terms (for example $C_i' = C_i + 2 \cdot cs + \text{CRMD}$ for a task that can be preempted once and migrated once per job) and account for interrupt-induced preemption as additional interfering tasks.

---

### Implementation in Practice

#### Choosing a strategy

```mermaid
flowchart TD
    S["Start: task set and platform"] --> Q1{"Hard real-time with certification needs?"}
    Q1 -- Yes --> P["Partitioned or time-triggered static tables with cache and bandwidth isolation"]
    Q1 -- No --> Q2{"Many tasks with large utilization?"}
    Q2 -- Yes --> SP["Semi-partitioned or clustered scheduling"]
    Q2 -- No --> Q3{"Soft real-time, bounded tardiness acceptable?"}
    Q3 -- Yes --> G["Global EDF or clustered EDF"]
    Q3 -- No --> P
    P --> V["Validate with RTA, overhead accounting, interference tests"]
    SP --> V
    G --> V
```

#### Linux PREEMPT_RT

Relevant mechanisms (behavior varies by kernel version and configuration):

- **Policies:** `SCHED_FIFO` and `SCHED_RR` (fixed priority, with per-CPU run-queues and push/pull load balancing), `SCHED_DEADLINE` (EDF with Constant Bandwidth Server)
- **Affinity:** `sched_setaffinity` / `pthread_setaffinity_np` pins threads, turning global scheduling into partitioned scheduling
- **Isolation:** boot parameters such as `isolcpus=`, `nohz_full=`, `rcu_nocbs=`, `irqaffinity=`; `cpuset` cgroups; IRQ affinity through `/proc/irq/*/smp_affinity`
- **Memory:** `mlockall(MCL_CURRENT | MCL_FUTURE)`, pre-faulted stacks and heaps, huge pages to limit TLB misses
- **Cache/bandwidth control:** the `resctrl` interface for Intel RDT / Arm MPAM where hardware supports it

`SCHED_DEADLINE` implements global EDF on the root domain when threads have no restricted affinity; admission control is utilization-based and differs for restricted-affinity threads, so verify the admission behavior for your kernel version. A common practice for hard-real-time work is to place deadline or FIFO threads in an exclusive cpuset, effectively creating partitions.

**Example: partitioned periodic task (C, POSIX).**

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <sched.h>
#include <time.h>
#include <stdio.h>

#define NSEC_PER_SEC 1000000000L

struct rt_cfg {
    int   cpu;          /* core to bind to              */
    int   prio;         /* SCHED_FIFO priority 1..99    */
    long  period_ns;    /* task period                  */
    void (*job)(void);  /* periodic job body            */
};

static void ts_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static void *rt_body(void *arg)
{
    struct rt_cfg *c = arg;
    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (;;) {
        ts_add_ns(&next, c->period_ns);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        c->job();   /* must complete within its deadline */
    }
    return NULL;
}

int spawn_rt(pthread_t *th, struct rt_cfg *c)
{
    pthread_attr_t attr;
    cpu_set_t set;
    struct sched_param sp = { .sched_priority = c->prio };

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);

    CPU_ZERO(&set);
    CPU_SET(c->cpu, &set);
    pthread_attr_setaffinity_np(&attr, sizeof(set), &set);

    return pthread_create(th, &attr, rt_body, c);
}
```

The code uses absolute-time sleeping (`TIMER_ABSTIME`) to avoid cumulative drift. Running it requires real-time privileges (root or `CAP_SYS_NICE`/rtprio limits). Compile with `gcc -O2 -pthread`.

**Example: SCHED_DEADLINE reservation (C, Linux syscall).**

```c
#define _GNU_SOURCE
#include <linux/sched.h>   /* SCHED_DEADLINE; define as 6 if missing */
#include <sys/syscall.h>
#include <unistd.h>
#include <stdint.h>

struct sched_attr {
    uint32_t size;
    uint32_t sched_policy;
    uint64_t sched_flags;
    int32_t  sched_nice;
    uint32_t sched_priority;
    uint64_t sched_runtime;   /* ns of CPU budget per period */
    uint64_t sched_deadline;  /* ns relative deadline        */
    uint64_t sched_period;    /* ns period                   */
};

static int set_deadline(pid_t pid, uint64_t runtime, uint64_t deadline, uint64_t period)
{
    struct sched_attr a = {
        .size = sizeof(a),
        .sched_policy = SCHED_DEADLINE,
        .sched_runtime = runtime,
        .sched_deadline = deadline,
        .sched_period = period,
    };
    return syscall(SYS_sched_setattr, pid, &a, 0);
}
/* Example: set_deadline(0, 200000, 1000000, 1000000);  200 us budget every 1 ms */
```

glibc may not provide a `sched_setattr` wrapper, hence the raw syscall.

#### RTOS and industrial runtimes

- **AUTOSAR Classic (multicore OS):** tasks are statically assigned to cores (partitioned), OS-Applications provide memory/time protection, inter-core communication uses the IOC or shared memory, and cross-core resource sharing uses spinlocks.
- **VxWorks, QNX, Zephyr, FreeRTOS SMP:** support SMP with CPU affinity; QNX additionally offers bound multiprocessing and adaptive partitioning. Exact feature sets depend on product version.
- **ARINC 653 on multicore and hypervisors (PikeOS, Jailhouse, Xen):** static partition-to-core mapping with time and space partitioning.
- **IEC 61131-3 PLC runtimes (for example CODESYS multicore):** the engineer assigns each IEC task to a core; cyclic tasks therefore follow the partitioned model.
- **AMP with Linux plus RTOS:** a hard real-time core runs the control loop, Linux runs HMI/analytics, and the two exchange data through shared memory and mailboxes (for example OpenAMP/RPMsg).

#### Tools

- **Schedulability analysis and simulation:** MAST, Cheddar, SimSo, SymTA/S-style tooling
- **Research kernels:** LITMUS^RT (implements partitioned, clustered, and global plugins)
- **Tracing:** `ftrace`, `trace-cmd`, `cyclictest`, `rt-tests`, and `perf` for jitter and interference studies

---

### Worked Example: Partitioning and Verification

**Problem.** Place five implicit-deadline periodic tasks on $m = 2$ cores. Parameters are $(C, T)$ in ms:

| Task | C | T | $u_i$ |
| --- | --- | --- | --- |
| T1 | 2 | 5 | 0.40 |
| T2 | 3 | 10 | 0.30 |
| T3 | 4 | 8 | 0.50 |
| T4 | 6 | 12 | 0.50 |
| T5 | 1 | 4 | 0.25 |

Total utilization $U_{sum} = 1.95$.

**Step 1: Global EDF test (GFB).** $m(1-u_{max}) + u_{max} = 2(0.5) + 0.5 = 1.5 < 1.95$. The sufficient test **fails**; nothing can be concluded about global EDF (it may or may not meet deadlines).

**Step 2: Partitioned EDF with First-Fit Decreasing.** Sorted by utilization: T3, T4, T1, T2, T5.

- Core 0: T3 (0.5), T4 (0.5), total $1.0$, so T1 no longer fits
- Core 1: T1 (0.4), T2 (0.3), T5 (0.25), total $0.95$

With EDF each core has $U \le 1$, so both cores are schedulable (implicit deadlines, exact test).

**Step 3: Partitioned RM check on the same allocation.**

- Core 0 (RM order T3 with period 8, T4 with period 12): $R_{T3} = 4$. For T4: $R = 6 \to 6 + \lceil 6/8 \rceil 4 = 10 \to 6 + \lceil 10/8 \rceil 4 = 14 > 12$. **T4 misses its deadline.**
- Core 1 (RM order T5, T1, T2): $R_{T5} = 1$, $R_{T1} = 3$, $R_{T2} = 10 \le 10$. Schedulable.

**Conclusion of the example:** the same partition is feasible under EDF but not under RM, so the per-core policy and the allocation must be chosen together. A different RM-friendly allocation (or harmonic periods) would be needed for fixed-priority cores.

**Reference implementation (Python).**

```python
from dataclasses import dataclass
from math import ceil

@dataclass(frozen=True)
class Task:
    name: str
    C: int
    T: int
    D: int = None

    def __post_init__(self):
        if self.D is None:
            object.__setattr__(self, "D", self.T)

    @property
    def u(self):
        return self.C / self.T


def partition_ffd_edf(tasks, m):
    """First-Fit Decreasing with the EDF test (sum u <= 1, implicit deadlines)."""
    cores, load = [[] for _ in range(m)], [0.0] * m
    for t in sorted(tasks, key=lambda t: t.u, reverse=True):
        for k in range(m):
            if load[k] + t.u <= 1.0 + 1e-12:
                cores[k].append(t)
                load[k] += t.u
                break
        else:
            return None            # allocation failed
    return cores


def rta_fp(tasks):
    """Uniprocessor fixed-priority RTA; tasks ordered highest priority first."""
    res, ok = {}, True
    for k, tk in enumerate(tasks):
        r = tk.C
        while True:
            r_new = tk.C + sum(ceil(r / ti.T) * ti.C for ti in tasks[:k])
            if r_new == r:
                break
            r = r_new
            if r > tk.D:
                break
        res[tk.name] = r
        ok &= r <= tk.D
    return res, ok


def workload(ti, Ri, L):
    n = (L + Ri - ti.C) // ti.T
    return n * ti.C + min(ti.C, L + Ri - ti.C - n * ti.T)


def global_fp_rta(tasks, m):
    """Sufficient global FP RTA (Bertogna-Cirinei style), constrained deadlines,
    integer parameters; tasks ordered highest priority first."""
    R = {}
    for k, tk in enumerate(tasks):
        r = tk.C
        while True:
            interf = sum(min(workload(ti, R[ti.name], r), r - tk.C + 1)
                         for ti in tasks[:k])
            r_new = tk.C + interf // m
            if r_new == r:
                break
            r = r_new
            if r > tk.D:
                break
        R[tk.name] = r
        if r > tk.D:
            return R, False
    return R, True


if __name__ == "__main__":
    ts = [Task("T1", 2, 5), Task("T2", 3, 10), Task("T3", 4, 8),
          Task("T4", 6, 12), Task("T5", 1, 4)]
    cores = partition_ffd_edf(ts, 2)
    for k, c in enumerate(cores):
        print(f"core{k}: {[t.name for t in c]} U={sum(t.u for t in c):.3f}")
        rm = sorted(c, key=lambda t: t.T)          # rate-monotonic order
        R, ok = rta_fp(rm)
        print("  RM RTA:", R, "OK" if ok else "FAIL")
```

**Output**



```
core0: ['T3', 'T4'] U=1.000
  RM RTA: {'T3': 4, 'T4': 14} FAIL
core1: ['T1', 'T2', 'T5'] U=0.950
  RM RTA: {'T5': 1, 'T1': 3, 'T2': 10} OK
```

`global_fp_rta` is provided to analyze a candidate global fixed-priority configuration of the same task set; it is a sufficient test, so a "False" result means the test could not prove schedulability, not that deadlines will necessarily be missed.

---

### Design Guidelines for CPS and Industry 4.0

**Example: motion-control cell on a quad-core edge controller (illustrative allocation).**

| Core | Role | Workload | Policy |
| --- | --- | --- | --- |
| 0 | General-purpose | Linux services, IRQs, logging, OPC UA server | Normal scheduling |
| 1 | Hard real-time | 1 kHz servo loop, cyclic fieldbus (EtherCAT/TSN) master | `SCHED_FIFO` / `SCHED_DEADLINE`, isolated core, `nohz_full` |
| 2 | Firm real-time | Trajectory planning, safety monitor | Partitioned fixed priority |
| 3 | Best effort | Vision preprocessing, analytics, digital-twin sync | Throttled by cgroup and bandwidth regulation |

**Checklist**

1. Start with partitioned or static-table scheduling for hard real-time functions; add migration only where utilization demands it.
2. Separate **interrupt handling** from real-time cores.
3. Budget for interference: use cache/bandwidth partitioning and test with stress co-runners.
4. Apply **overhead-aware** schedulability tests; include timer, IPI, and context-switch costs.
5. Use sustainable tests, and keep a margin on WCETs and utilization (many teams cap per-core utilization well below 100% for FP cores; the specific figure is a project policy, not a theorem).
6. Define behavior on overrun: budget enforcement (CBS or watchdog), degraded modes, and safe-state transitions.
7. Verify on the target hardware under worst-case load, with long-duration latency histograms (for example `cyclictest` under stress), and re-verify after kernel, firmware, or SoC changes.

**Common pitfalls**

- Treating "$U_{sum} \le m$" as sufficient for sequential tasks on a partitioned system
- Using synchronous-release simulation as proof for global scheduling
- Ignoring shared-cache and DRAM interference because cores are "pinned"
- Letting DVFS or thermal throttling change speeds under a fixed WCET assumption
- Unbounded spin-lock hold times across cores
- Migrating tasks between cores with different cache or speed characteristics without accounting for it

---

### Conclusion

Multiprocessor and multicore real-time scheduling replaces the clean optimality results of uniprocessors with a trade-off space: partitioned scheduling offers simplicity, reuse of exact uniprocessor analysis, and predictability at the cost of bin-packing loss; global scheduling offers load balancing but only sufficient tests and higher overheads; semi-partitioned and clustered approaches recover much of the lost utilization with limited migration; optimal fluid-based algorithms provide theoretical upper bounds. In practice for CPS, the dominant risks are hardware interference, overheads, and synchronization, so robust designs combine partitioning or time-triggered tables, resource isolation, overhead-aware analysis, and measurement on the target platform.

**Related Topics**

- Response-Time Analysis for Fixed-Priority and EDF on uniprocessors
- Worst-Case Execution Time (WCET) analysis, static, measurement-based, and probabilistic
- Mixed-criticality systems and certification (ISO 26262, IEC 61508, DO-178C/CAST-32A)
- Hierarchical and server-based scheduling (CBS, periodic servers, hypervisor scheduling)
- Locking protocols and wait-free synchronization for multicore
- Time-triggered architectures and TSN-aware task/network co-scheduling
- Cache partitioning, memory bandwidth regulation, and PREM
- Parallel real-time programming models (DAG tasks, OpenMP in real-time systems)
- Energy-aware real-time scheduling (DVFS, big.LITTLE)
- Linux PREEMPT_RT tuning and latency benchmarking
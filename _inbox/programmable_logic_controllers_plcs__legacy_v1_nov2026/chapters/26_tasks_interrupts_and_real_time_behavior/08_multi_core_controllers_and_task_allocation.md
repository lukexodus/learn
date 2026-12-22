## Multi Core Controllers and Task Allocation


### Prerequisites

Multi-core task allocation builds on a handful of concepts. Each is defined here so the rest of the material can rely on it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating PLC sequence: read inputs, execute program logic, write outputs, perform housekeeping. |
| **Task** | A schedulable unit of PLC program execution: *cyclic* (fixed period), *event-driven* (runs on a trigger), or *continuous* (runs back-to-back). |
| **Period ($T$)** | The time between successive releases of a cyclic task. |
| **Deadline ($D$)** | The latest time, measured from release, by which the task must finish. |
| **Execution budget ($C$)** | The time allocated to a task body, normally at or above its worst-case execution time ($WCET$). |
| **Utilization ($U$)** | The fraction of one processor's time a task needs: $U_i = C_i / T_i$. |
| **Preemption** | A higher-priority task or interrupt pausing a lower-priority one, which resumes afterward. |
| **Jitter** | Variation between scheduled and actual start or completion times. |
| **Process image** | A snapshot copy of I/O data that a task reads and writes during its execution, so logic sees consistent values. |
| **Core** | An independent processing unit inside a CPU, able to execute its own instruction stream. |

If any of these terms is unfamiliar, review it first. Task allocation across cores is a scheduling problem, and scheduling is not meaningful without periods, deadlines, budgets, and utilization.

### Concrete Starting Example

Consider a packaging machine controller running on a single-core CPU. It has three jobs:

- A 1 ms motion-synchronization task (utilization 0.40)
- A 10 ms process-control task (utilization 0.30)
- A 100 ms task for recipe handling, logging, and an OPC UA server (utilization 0.35)

The total utilization is $0.40 + 0.30 + 0.35 = 1.05$. One core cannot carry more than 100% of its time, so the system cannot be scheduled on a single core, no matter how the priorities are set.

A dual-core controller offers a second processor. If the motion and process tasks run on core 0 ($U = 0.70$) and the recipe, logging, and communications work runs on core 1 ($U = 0.35$), both cores sit comfortably below saturation. The slow, bursty work no longer preempts the 1 ms motion task.

This is the central idea of the topic: **multi-core allocation is the deliberate assignment of tasks to cores so that every core meets its deadlines and the cores do not interfere with each other in harmful ways.** The rest of the material builds the vocabulary, methods, and cautions for doing that well.

### Why Multi-Core Controllers Exist

Several pressures push PLC and industrial controller vendors toward multi-core processors:

1. **Rising computational load.** Motion control, vision, machine learning inference, and high-speed data handling need more throughput than a single core delivers at acceptable power and heat.
2. **Consolidation.** One controller can host control, safety-adjacent monitoring, HMI services, and IT connectivity that previously needed separate devices.
3. **Isolation of workloads.** Time-critical control can be separated from non-deterministic work such as networking, file handling, and web services.
4. **Processor trends.** [Inference] Mainstream embedded processors have shifted toward multiple moderate-speed cores instead of one very fast core, so controller designs follow the available silicon.

**Key Points**

- More cores raise total capacity, but they do not automatically make a program faster.
- A control program is correct only if it produces correct outputs **and** produces them on time, and multi-core designs add new ways to violate the second condition.
- Determinism, meaning repeatable timing, is usually the goal. Raw throughput is secondary.

### Multi-Core Architecture Fundamentals

#### Symmetric vs. Asymmetric Multiprocessing

| Model | Description | Typical PLC use |
| --- | --- | --- |
| **SMP (symmetric multiprocessing)** | One operating system instance schedules tasks across all cores. Cores are treated as interchangeable by default. | General-purpose real-time OS (RTOS) or soft-PLC runtimes on industrial PCs |
| **AMP (asymmetric multiprocessing)** | Each core, or group of cores, runs its own software image or OS. Cores are dedicated to specific roles. | Hard real-time control on one core, general-purpose OS on another |
| **Hybrid / partitioned SMP** | One OS spans several cores, but tasks are pinned to specific cores. | Common compromise in soft-PLC runtimes |

[Inference] Which model a given product uses depends on its vendor and runtime. Confirm it in the product documentation.

#### Shared and Private Resources

Cores on one chip share some resources and own others. This matters because shared resources are where cores interfere with each other.

| Resource | Typically private per core | Typically shared |
| --- | --- | --- |
| Registers and execution units | Yes | No |
| L1 cache | Yes | No |
| L2 cache | Varies by processor | Varies by processor |
| L3 cache | Rarely | Often |
| Main memory (RAM) and memory bus | No | Yes |
| Peripheral buses, fieldbus controllers | No | Yes |
| Interrupt controller | Partly (per-core routing) | Partly |

**Key Points**

- Two cores that never touch the same variables can still slow each other down, because they compete for shared caches and memory bandwidth.
- This interference is the main reason a task's measured execution time on a multi-core system can be longer and more variable than the same task measured alone.

#### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img">
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Partitioned Dual-Core Controller (svg_diagram)</text>
<rect x="40" y="50" width="380" height="190" fill="#e8f0fa" stroke="#333333" stroke-width="2" />
<text x="230" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Core 0 (real-time partition)</text>
<rect x="60" y="90" width="340" height="38" fill="#4e79a7" />
<text x="230" y="114" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">Motion sync task, 1 ms (highest priority)</text>
<rect x="60" y="136" width="340" height="38" fill="#f28e2b" />
<text x="230" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Process control task, 10 ms</text>
<rect x="60" y="182" width="340" height="40" fill="#ffffff" stroke="#333333" />
<text x="230" y="207" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Private L1 cache</text>
<rect x="480" y="50" width="380" height="190" fill="#eef7ee" stroke="#333333" stroke-width="2" />
<text x="670" y="75" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Core 1 (non-real-time partition)</text>
<rect x="500" y="90" width="340" height="38" fill="#59a14f" />
<text x="670" y="114" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Recipe handling and logging, 100 ms</text>
<rect x="500" y="136" width="340" height="38" fill="#76b7b2" />
<text x="670" y="160" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">OPC UA server, HMI services</text>
<rect x="500" y="182" width="340" height="40" fill="#ffffff" stroke="#333333" />
<text x="670" y="207" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Private L1 cache</text>
<line x1="230" y1="240" x2="230" y2="280" stroke="#333333" stroke-width="2" />
<line x1="670" y1="240" x2="670" y2="280" stroke="#333333" stroke-width="2" />
<rect x="40" y="280" width="820" height="46" fill="#dddddd" stroke="#333333" stroke-width="2" />
<text x="450" y="308" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Shared resources: L2/L3 cache, memory bus, RAM (interference point)</text>
<line x1="450" y1="326" x2="450" y2="356" stroke="#333333" stroke-width="2" />
<rect x="40" y="356" width="820" height="46" fill="#f5d0d0" stroke="#333333" stroke-width="2" />
<text x="450" y="384" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Fieldbus controller, I/O process image, network interfaces</text>
</svg>

### Task Allocation Models

Task allocation is the policy that decides which core executes which task. Three standard models exist in scheduling theory.

#### Partitioned Scheduling

Each task is assigned to one core and never moves. Each core then runs an ordinary single-core scheduler.

- **Advantages:** predictable timing, small cache disturbance (a task's data stays warm in one core's cache), and straightforward single-core analysis per core.
- **Disadvantages:** finding a good assignment is a bin-packing problem, and capacity can be left stranded. A core may be idle while another is overloaded.
- **PLC relevance:** this is the most common and most defensible model for hard real-time control.

#### Global Scheduling

All tasks share one queue, and the scheduler may run any task on any core, and may migrate a task between cores.

- **Advantages:** better average utilization and automatic load balancing.
- **Disadvantages:** migration costs cache refills, timing analysis is harder, and worst-case behavior is more difficult to bound.
- **PLC relevance:** more suited to soft real-time or non-critical workloads.

#### Semi-Partitioned Scheduling

Most tasks are pinned to one core, but a few are allowed to split or migrate in a controlled manner. It recovers some stranded capacity while keeping most of the predictability of partitioning.

| Model | Predictability | Utilization efficiency | Analysis difficulty |
| --- | --- | --- | --- |
| Partitioned | High | Moderate | Low |
| Global | Lower | High | High |
| Semi-partitioned | Medium-high | Medium-high | Medium |

#### Core Affinity

**Core affinity** (also called CPU pinning) is the mechanism that restricts a task to a defined set of cores. In partitioned scheduling, each task has an affinity of exactly one core.

[Unverified] How affinity is configured differs by vendor and runtime. Some expose it in a task-configuration dialog, others in a runtime configuration file or a platform API. Verify it for the specific target.

### The Task Allocation Problem

#### Formal Statement

Given $n$ tasks with budgets $C_i$ and periods $T_i$, and $m$ cores, assign each task to a core so that the utilization on every core stays within its limit and every task meets its deadline.

For core $k$ hosting task set $\Gamma_k$:

$$U_k = \sum_{i \in \Gamma_k} \frac{C_i}{T_i} \le U_{\text{limit}}$$

where $U_{\text{limit}}$ is the policy ceiling for that core.

A necessary condition for any scheduling of the whole system is:

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \le m$$

This condition is **necessary but not sufficient**. Passing it does not prove the system is schedulable. Failing it proves the system is not.

#### Why It Is Hard

Assigning tasks to cores is equivalent to the **bin-packing problem**, which is NP-hard in general. In practice, project sizes are small enough that engineers use heuristics and judgment, not exhaustive search.

#### Common Assignment Heuristics

| Heuristic | Procedure |
| --- | --- |
| **First-Fit Decreasing (FFD)** | Sort tasks by utilization, largest first. Place each on the first core where it fits. |
| **Best-Fit Decreasing (BFD)** | Sort largest first. Place each on the core that leaves the least unused capacity after placement. |
| **Worst-Fit Decreasing (WFD)** | Sort largest first. Place each on the core with the most unused capacity, spreading load evenly. |

#### Worked Example: Partitioning with First-Fit Decreasing

**Scenario:** a dual-core controller with a per-core utilization ceiling of 0.70. Six tasks:

| Task | Period $T$ (ms) | Budget $C$ (ms) | Utilization $U$ |
| --- | --- | --- | --- |
| A: motion sync | 1 | 0.40 | 0.40 |
| B: vision trigger | 5 | 1.50 | 0.30 |
| C: process control | 10 | 2.50 | 0.25 |
| D: safety monitoring (non-safety-rated diagnostic) | 20 | 4.00 | 0.20 |
| E: recipe and logging | 100 | 15.00 | 0.15 |
| F: OPC UA and HMI service | 50 | 5.00 | 0.10 |

**Total utilization:** $0.40 + 0.30 + 0.25 + 0.20 + 0.15 + 0.10 = 1.40$. The necessary condition $1.40 \le 2$ holds.

**Step 1, Sort by utilization (already sorted):** A (0.40), B (0.30), C (0.25), D (0.20), E (0.15), F (0.10).

**Step 2, Place each task on the first core that stays within 0.70:**

| Step | Task | Core 0 load before | Fits on Core 0? | Result |
| --- | --- | --- | --- | --- |
| 1 | A (0.40) | 0.00 | Yes, 0.40 | Core 0 = 0.40 |
| 2 | B (0.30) | 0.40 | Yes, 0.70 (at the limit) | Core 0 = 0.70 |
| 3 | C (0.25) | 0.70 | No, 0.95 | Core 1 = 0.25 |
| 4 | D (0.20) | 0.70 | No, 0.90 | Core 1 = 0.45 |
| 5 | E (0.15) | 0.70 | No, 0.85 | Core 1 = 0.60 |
| 6 | F (0.10) | 0.70 | No, 0.80 | Core 1 = 0.70 |

**Output**



```
Core 0: A + B           U = 0.70
Core 1: C + D + E + F   U = 0.70
```

**Conclusion:** the allocation meets the ceiling, but both cores run exactly at the limit, which leaves no headroom. A better engineering outcome might spread the load (Worst-Fit) or reduce load in some tasks before accepting this design. A utilization result is a screening step, and each core still needs response-time analysis.

### Per-Core Schedulability Analysis

After partitioning, each core is analyzed as an independent single-core system, with an added allowance for interference from shared resources.

#### Utilization Bound

For $n_k$ rate-monotonic fixed-priority tasks on one core, with deadlines equal to periods, the Liu and Layland sufficient condition is:

$$U_k \le n_k\left(2^{1/n_k} - 1\right)$$

This approaches about 0.693 as $n_k$ grows. It is sufficient but not necessary, so exceeding it does not prove failure.

#### Response-Time Analysis

For task $i$ on a core, with $hp(i)$ the higher-priority tasks **on the same core** and $B_i$ the worst-case blocking time:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Solve iteratively. Start with $R_i^{(0)} = C_i + B_i$, substitute, and repeat until the value stops changing (the task is schedulable if the result is $\le D_i$) or exceeds $D_i$ (it is not schedulable).

**Key Points**

- Under partitioning, only higher-priority tasks on the **same core** preempt a task. Tasks on other cores do not appear in this sum. This is the main analytical benefit of partitioning.
- Cross-core effects enter instead through the inflation of $C_i$ and $B_i$, described in the next section.

#### Worked Example: Core 0 from the Previous Example

Core 0 hosts A ($T = 1$ ms, $C = 0.40$ ms, higher priority) and B ($T = 5$ ms, $C = 1.50$ ms). Assume $B_i = 0$.

- $R_A = 0.40$ ms.
- For B: start at $1.50$. Then $1.50 + \lceil 1.50/1 \rceil (0.40) = 1.50 + 0.80 = 2.30$. Then $1.50 + \lceil 2.30/1 \rceil (0.40) = 1.50 + 1.20 = 2.70$. Then $1.50 + \lceil 2.70/1 \rceil (0.40) = 1.50 + 1.20 = 2.70$. Converged: $R_B = 2.70$ ms.

**Output**

| Task | $R$ (ms) | $D$ (ms) | Slack $D - R$ (ms) | Met? |
| --- | --- | --- | --- | --- |
| A | 0.40 | 1 | 0.60 | Yes |
| B | 2.70 | 5 | 2.30 | Yes |

**Conclusion:** both tasks meet their deadlines in isolation. With the shared-resource inflation in the next section, margin should be re-checked.

### Multi-Core Interference

The single-core budgeting methods assume that a task's execution time does not depend on what else is running. On multiple cores, that assumption weakens.

#### Sources of Interference

| Source | Mechanism |
| --- | --- |
| **Shared cache contention** | Tasks on different cores evict each other's data from a shared cache, causing extra misses. |
| **Memory bandwidth contention** | Several cores accessing RAM at once queue for the memory controller and bus. |
| **Shared peripheral bus contention** | Cores accessing the fieldbus controller or I/O memory at the same time. |
| **Cache coherence traffic** | When cores share writable data, hardware keeps their caches consistent, which adds latency. |
| **False sharing** | Two unrelated variables sit in the same cache line, so writes by different cores to different variables still trigger coherence traffic. |
| **Interrupt routing** | An interrupt delivered to a core steals time from the task running there. |
| **Power and thermal management** | Frequency scaling and throttling can change execution speed. |

#### Accounting for Interference

A practical approach is to inflate each task's budget by an interference factor measured on the real hardware:

$$C_i^{\text{multi}} = C_i^{\text{solo}} \cdot (1 + \delta_i)$$

where $\delta_i$ is the measured slowdown of task $i$ when all other cores run their worst-case workloads.

[Inference] The size of $\delta_i$ varies widely with processor architecture, memory access pattern, and workload mix. It can be small for compute-bound tasks with small data sets and larger for memory-intensive ones. It must be measured on the target, not assumed.

#### Mitigation Techniques

1. **Core isolation.** Reserve one or more cores exclusively for real-time tasks, and keep general-purpose services off them.
2. **Cache partitioning.** [Unverified] Some processors support hardware cache allocation or way-locking. Availability depends on the processor and the runtime, so verify before relying on it.
3. **Memory placement.** Place frequently accessed real-time data in memory that does not compete with other cores' heavy traffic, where the hardware allows.
4. **Padding and alignment.** Align shared variables to cache-line boundaries to prevent false sharing.
5. **Interrupt affinity.** Route interrupts to the cores where their handlers belong, and keep noisy interrupt sources away from real-time cores.
6. **Limit shared mutable data.** Prefer designs where each core owns the data it writes.
7. **Disable aggressive power saving** on real-time cores if it causes timing variation. [Inference] The effect depends on the platform.

### Inter-Core Communication and Data Consistency

When tasks on different cores must exchange data, the design has to guarantee that the receiver sees consistent values.

#### The Core Hazard: Torn and Stale Data

Suppose a task on core 0 writes a 4-element position array while a task on core 1 reads it. If the read happens mid-write, core 1 sees a mixture of old and new values, called a **torn read**. Single-core cyclic PLC programs avoid this because only one task runs at a time and the process image provides snapshots. Multi-core execution removes that protection unless the design restores it.

#### Communication Patterns

| Pattern | How it works | Strengths | Cautions |
| --- | --- | --- | --- |
| **Shared variable with atomic access** | Single machine-word values are read and written indivisibly. | Fast, simple | Only safe for data no larger than the atomic width. [Inference] Atomic width depends on processor and data type. |
| **Mutex / lock** | A task acquires a lock before touching shared data. | General | Can cause blocking time ($B_i$), priority inversion, and deadlock. |
| **Double buffering** | The producer writes one buffer while the consumer reads the other. A flag swaps them after a complete write. | No blocking, consistent snapshots | Needs a safe swap, and the consumer sees data that is up to one cycle old. |
| **Lock-free queue / ring buffer** | One producer and one consumer exchange messages through a circular buffer using index updates. | Non-blocking, good for streams | Needs correct memory ordering. Best for a single producer and single consumer. |
| **Message passing** | Data is copied into a message sent to the other core. | Clear ownership, good isolation | Copy cost, latency. |
| **Synchronized exchange at a defined point** | Both tasks exchange data at an agreed moment, such as the start of a shared cycle. | Deterministic | Requires coordinated release times. |

#### Double Buffer Example

The writer fills the inactive buffer and then publishes it by changing the active index. The reader copies from the active buffer.

```iecst
TYPE ST_Position :
STRUCT
    rAxis1 : REAL;
    rAxis2 : REAL;
    rAxis3 : REAL;
    rAxis4 : REAL;
END_STRUCT
END_TYPE

VAR_GLOBAL
    aBuf       : ARRAY[0..1] OF ST_Position;
    uiActive   : UINT := 0;     // index the reader should use (0 or 1)
END_VAR

// ---------- Writer task (core 0) ----------
VAR
    uiWriteIdx : UINT;
END_VAR

uiWriteIdx := 1 - uiActive;           // fill the inactive buffer
aBuf[uiWriteIdx].rAxis1 := rNewA1;
aBuf[uiWriteIdx].rAxis2 := rNewA2;
aBuf[uiWriteIdx].rAxis3 := rNewA3;
aBuf[uiWriteIdx].rAxis4 := rNewA4;
uiActive := uiWriteIdx;               // publish with a single-word write

// ---------- Reader task (core 1) ----------
VAR
    uiReadIdx : UINT;
    stLocal   : ST_Position;
END_VAR

uiReadIdx := uiActive;                // capture index once
stLocal   := aBuf[uiReadIdx];         // copy a consistent snapshot
```

**Notes**

- Publishing is a single-word write, so the reader sees either the old index or the new one.
- [Inference] This pattern assumes the writer finishes filling the buffer before the reader's next copy begins. If the reader is slow enough that the writer could overwrite the buffer being copied, add a sequence counter or a third buffer. Memory-ordering guarantees (making sure buffer writes become visible to the other core before the index does) are platform-specific, so confirm them in the runtime documentation or use the platform's provided synchronization primitives.
- This is an illustration of the structure, not a drop-in implementation for any specific runtime.

#### Mutex Cautions

- **Blocking time:** a task waiting for a lock adds to $B_i$ in the response-time equation.
- **Priority inversion:** a low-priority task holding a lock can delay a high-priority task. Standard mitigations are priority inheritance and priority ceiling protocols, if the runtime supports them.
- **Deadlock:** two tasks each holding a lock the other needs. Prevent it with a fixed lock-acquisition order.
- **Keep critical sections short** and never call slow operations (file I/O, communications) while holding a lock.

### I/O Access and Process Image Handling

Multi-core controllers raise an important question: which core owns the I/O, and how do other cores see it?

1. **Single I/O owner.** One core (or one task) performs the actual I/O update and writes a shared process image. Other cores read and write the image under the consistency patterns above. This is the simplest design.
2. **Per-task I/O mapping.** Each task is mapped to specific I/O, and each core updates only its own. This reduces cross-core sharing but requires the vendor runtime to support it.
3. **Synchronized I/O cycles.** [Unverified] Some real-time fieldbus systems and runtimes let tasks be synchronized to the fieldbus cycle, so that inputs are consistent at the start of each cycle across tasks. Availability and details are vendor-specific.

**Key Points**

- Decide explicitly which task writes each output. Two tasks on different cores writing the same output create a race, and the final value depends on timing.
- A consistent input snapshot across all control tasks matters for coordinated machines. If two cores read the same sensor at different moments, they may act on different values.

### Time Synchronization Across Cores

Cores in one processor usually share a common clock source, but tasks on different cores are still released independently.

- **Release alignment.** Tasks with periods that are multiples of each other (1 ms, 2 ms, 10 ms) can be released from a common timebase so that their relative phase is fixed. [Inference] Whether a platform guarantees such alignment depends on the runtime.
- **Phase offsets.** Deliberately offsetting release times of tasks on different cores can reduce simultaneous bursts of memory traffic.
- **Timestamps.** If cores use separate counters, confirm they share a synchronized source before comparing timestamps taken on different cores.
- **Distributed clocks.** In networked motion systems, a synchronized network time may drive the cyclic tasks, and the allocation must respect that cycle.

### Allocation Strategy Guidelines

A systematic approach to allocation:

```mermaid
flowchart TD
    A["List all tasks with T, D, C, and criticality"] --> B["Classify: hard real-time, firm, or soft"]
    B --> C["Reserve cores for hard real-time tasks"]
    C --> D["Partition tasks to cores<br/>(FFD / BFD / WFD, then adjust by judgment)"]
    D --> E["Assign I/O ownership and plan<br/>inter-core data exchange"]
    E --> F["Run per-core response-time analysis<br/>with interference factor"]
    F --> G{"All R <= D with margin<br/>on every core?"}
    G -- "No" --> H["Rebalance, split tasks, slow periods,<br/>reduce cost, or add cores"]
    H --> D
    G -- "Yes" --> I["Measure on target under worst-case<br/>load on all cores"]
    I --> J{"Measured max within budget?"}
    J -- "No" --> H
    J -- "Yes" --> K["Set watchdogs, monitor per-core load,<br/>document the allocation"]
```

#### Placement Rules of Thumb

1. **Group by criticality.** Keep hard real-time tasks together on reserved cores and keep best-effort work on separate cores.
2. **Keep tightly coupled tasks together.** Tasks that exchange large or frequent data usually belong on the same core, which avoids cross-core communication.
3. **Keep fast tasks small and isolated.** A high-rate task on a quiet core sees less jitter.
4. **Isolate the non-deterministic.** Networking stacks, file systems, web servers, and database access are the usual sources of timing variation. Place them away from critical control.
5. **Use headroom deliberately.** Keep a per-core utilization ceiling and unallocated margin. Many practitioners cap sustained utilization near 60 to 70 percent. [Inference] This is a project policy, not a rule from IEC 61131-3.
6. **Do not spread one task across cores for its own sake.** A single sequential control task does not automatically run faster on two cores.

### Parallelism Limits: Amdahl's Law

Splitting one algorithm across cores speeds up only the parallelizable portion. If a fraction $p$ of the work can run in parallel on $N$ cores, the best-case speedup is:

$$S(N) = \frac{1}{(1 - p) + \dfrac{p}{N}}$$

**Example:** if 60% of an algorithm is parallelizable ($p = 0.6$) and two cores are used:

$$S(2) = \frac{1}{0.4 + 0.3} = \frac{1}{0.7} \approx 1.43$$

So two cores give about a 1.43 times speedup, not 2. This ignores communication and synchronization costs, which reduce the gain further.

**Key Points**

- PLC logic is largely sequential by nature, with each rung or statement depending on earlier results. The strongest gains come from **running independent tasks on different cores**, not from slicing one task.
- Parallelizing a single control loop across cores rarely pays off once synchronization cost is counted. [Inference] This is a general engineering observation and should be checked against the specific workload.

### Handling Interrupts on Multi-Core Systems

Interrupts steal time from whatever core receives them.

1. **Interrupt affinity.** Bind each interrupt source to a specific core. A time-critical interrupt should land on the core that hosts the task it serves.
2. **Keep real-time cores quiet.** Direct network and storage interrupts to the non-real-time core.
3. **Budget interrupts per core.** An interrupt that runs $C_{\text{int}}$ every $T_{\text{int}}$ reduces the capacity of the receiving core by $C_{\text{int}} / T_{\text{int}}$.
4. **Prefer short handlers.** Capture the event, set a flag, and defer work to a task.
5. **Cross-core signaling.** [Unverified] Many processors provide inter-processor interrupts to wake a task on another core. Their latency is platform-specific, so measure it.

**Example:** a network interrupt that runs 50 µs and may occur every 200 µs consumes:

$$U_{\text{int}} = \frac{50}{200} = 0.25$$

Placed on the real-time core, it would take a quarter of that core. Placed on the non-real-time core, it leaves the real-time core unaffected.

### Measuring and Monitoring on Multi-Core Targets

#### What to Measure

| Metric | Purpose |
| --- | --- |
| Per-task execution time (current, minimum, maximum) | Compare against budget $C$. |
| Per-task response time and jitter | Compare against deadline $D$. |
| Per-core utilization | Confirm the ceiling holds. |
| Overrun and missed-release counters | Detect deadline problems early. |
| Cross-core latency for data exchange | Verify communication assumptions. |
| Execution time with other cores idle vs. fully loaded | Quantify the interference factor $\delta_i$. |

#### Measuring the Interference Factor

1. Measure the task's execution time with all other cores idle. This is $C^{\text{solo}}$.
2. Run **stress workloads** on the other cores that mimic worst-case memory and cache activity.
3. Measure the task again under that load. This is $C^{\text{multi}}$.
4. Compute $\delta = C^{\text{multi}} / C^{\text{solo}} - 1$.

**Example**

A task measures 1.00 ms alone and 1.35 ms with a heavy workload on the other core:

$$\delta = \frac{1.35}{1.00} - 1 = 0.35$$

A 35% inflation means the budget used for that task should be raised accordingly, and the core's utilization recomputed.

#### Platform Visibility

[Unverified] Each vendor exposes core and task statistics differently, and the details change with product family and software version. The table lists the general categories to look for, not guaranteed features.

| Platform family | Typical places to look |
| --- | --- |
| CODESYS-based runtimes | Task configuration and monitor, per-task timing and jitter, and CPU-core assignment in the task settings where supported |
| Beckhoff TwinCAT | Real-time core configuration and per-core load and task execution-time monitoring |
| Siemens, Rockwell, and others | Controller diagnostics and task or cycle-time statistics. Multi-core behavior and exposed settings are product-specific. |

#### Worst-Case Test Scenarios

1. **All cores at maximum load simultaneously,** including memory-heavy background work.
2. **Peak communications traffic** with HMI, SCADA, and engineering connections.
3. **Maximum I/O activity** and alarm bursts.
4. **Startup, mode transitions, and online edits.**
5. **Long soak runs** so that rare coincidences of load across cores can occur.

An observed maximum is a lower bound on the true worst case, so keep a margin above the measured values.

### Determinism, Safety, and Certification Considerations

- **Determinism is harder to prove on multi-core hardware.** Shared caches and buses make worst-case timing analysis more complex, and standards bodies treat this carefully.
- **Safety functions.** Functional safety (for example, controllers certified to IEC 61508 or IEC 62061 levels) follows the manufacturer's certified architecture, which often uses dedicated, redundant, or lockstep channels. Do not assume a general-purpose task allocation scheme is acceptable for safety-rated logic. Follow the vendor's safety manual.
- **Separation of concerns.** Keep safety-rated and non-safety-rated functions logically and, where specified, physically separated.
- **Documentation.** Record the allocation, its assumptions, the interference measurements, and the margins. A reviewer should be able to see why each task is on its core.

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| Assuming more cores means a faster program | A sequential task gains nothing, and synchronization adds cost. | Allocate independent tasks to separate cores. |
| Measuring tasks only in isolation | Shared-resource interference is missed. | Measure under worst-case load on all cores. |
| Two cores writing the same output or variable | Race conditions and unpredictable final values. | Assign single ownership of each output and each shared variable. |
| Torn reads of multi-word data | The reader sees half-updated structures. | Use double buffering, locks, or message passing. |
| False sharing | Hidden slowdowns between unrelated variables. | Align and group data so each core's frequently written variables sit in separate cache lines. |
| Putting non-deterministic services on real-time cores | Jitter on critical control. | Isolate networking, file, and web services onto separate cores. |
| Planning for 100% core utilization | Any extra load causes an overrun. | Enforce a utilization ceiling with headroom. |
| Ignoring interrupt placement | Interrupts silently consume real-time core capacity. | Set interrupt affinity deliberately. |
| Over-using locks | Blocking, priority inversion, and deadlock. | Prefer ownership, double buffering, or message passing. |
| Not re-validating after changes | Budgets and interference drift as the program grows. | Make the allocation ledger part of change control. |

### Allocation Ledger Template

| Task | Core | Period (ms) | Priority | Budget $C$ (ms) | $\delta$ | Inflated $C$ (ms) | $U$ | Computed $R$ (ms) | Deadline (ms) | Measured max (ms) | Data shared with |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Motion sync | 0 | 1 | 1 | 0.40 |  |  | 0.40 |  | 1 |  | Process control |
| Process control | 0 | 10 | 2 | 2.50 |  |  | 0.25 |  | 10 |  | Motion sync |
| Logging | 1 | 100 | 1 | 15.00 |  |  | 0.15 |  | 100 |  | None |
| **Per-core totals** |  |  |  |  |  |  |  |  |  |  |  |

Add rows for interrupt load per core and for system overhead such as the communications stack.

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. A controller has 2 cores and 4 tasks with utilizations 0.55, 0.50, 0.45, and 0.40. Does the necessary condition hold? Can it be partitioned with a per-core limit of 0.70?
2. Why can a task's execution time grow when it moves from a single-core controller to a multi-core controller, even if its code is unchanged?
3. Core 0 hosts task X ($C = 1$ ms, $T = 4$ ms, higher priority) and task Y ($C = 2$ ms, $T = 10$ ms). Find $R_Y$ with $B = 0$.
4. A task writes a 4-REAL structure on core 0, and a task on core 1 reads it. What hazard exists, and name one way to avoid it.
5. A task is 70% parallelizable. What is the best-case speedup on 4 cores?

**Answers**

1. The total utilization is $0.55 + 0.50 + 0.45 + 0.40 = 1.90 \le 2$, so the necessary condition holds. With a 0.70 limit per core, every pairing of two tasks exceeds 0.70 (the smallest pair, 0.45 + 0.40, is 0.85), so each core could hold only one task, and four tasks cannot fit on two cores. The set is **not** partitionable at that limit, even though the necessary condition passes. This shows why the necessary condition is not sufficient.
2. Shared caches, memory bandwidth, and buses are contended by the other core, so cache misses and memory wait times rise. Cache coherence traffic and interrupt routing can add to it.
3. Start at $R = 2$. Then $2 + \lceil 2/4 \rceil (1) = 3$. Then $2 + \lceil 3/4 \rceil (1) = 3$. Converged: $R_Y = 3$ ms.
4. A torn read, where the reader sees part old and part new data. Avoid it with double buffering (publish by a single-word index swap), a lock, or message passing.
5. $S(4) = \dfrac{1}{0.3 + 0.7/4} = \dfrac{1}{0.475} \approx 2.11$, so about 2.1 times at best, before synchronization costs.

### Summary

**Key Points**

- Multi-core controllers add capacity and isolation, but they also add shared-resource interference and inter-core data hazards.
- **Partitioned scheduling** (each task pinned to one core) is the most predictable model and is the usual choice for hard real-time control.
- Assign tasks to cores with bin-packing heuristics, then verify each core with **response-time analysis**. Utilization checks are screening tests only.
- Inflate budgets by a **measured interference factor** instead of assuming single-core numbers still apply.
- Give every output and shared variable a **single owner**, and use double buffering, locks, or message passing for cross-core data.
- Put **non-deterministic work** (networking, logging, web services) on cores separate from critical control, and set **interrupt affinity** deliberately.
- Parallel speedup is limited by the sequential fraction (**Amdahl's Law**), so the main benefit comes from running independent tasks concurrently.
- Measure under worst-case load on all cores, keep headroom, and document the allocation.

**Conclusion**

Multi-core task allocation turns extra processor cores into predictable capacity only when tasks are placed deliberately, data exchange is designed for consistency, and timing is verified on the real hardware under worst-case load. A disciplined ledger of budgets, core assignments, interference measurements, and margins keeps the system meeting its deadlines as it grows.

**Related Topics**

- Execution time budgeting and worst-case execution time analysis
- Fixed-priority scheduling, rate-monotonic and deadline-monotonic analysis
- Priority inversion, priority inheritance, and priority ceiling protocols
- Core isolation and CPU affinity configuration on soft-PLC runtimes
- Cache partitioning and memory-bandwidth regulation
- Memory ordering, atomic operations, and lock-free data structures
- Process image design and synchronized I/O across tasks
- Interrupt latency, interrupt affinity, and inter-processor interrupts
- Hypervisor-based partitioning and virtualized PLC runtimes
- Mixed-criticality systems and functional safety architectures (IEC 61508, IEC 62061)
- Time-sensitive networking (TSN) and distributed clock synchronization
- Jitter measurement, runtime monitoring, and diagnostics
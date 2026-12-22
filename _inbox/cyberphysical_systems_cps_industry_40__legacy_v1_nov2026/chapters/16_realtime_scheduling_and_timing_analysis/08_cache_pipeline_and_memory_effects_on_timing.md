## Cache, Pipeline, and Memory Effects on Timing


### Overview

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments (PLCs, robot controllers, motor drives, safety monitors, automotive ECUs), a task's **Worst-Case Execution Time (WCET)** feeds directly into schedulability tests such as Rate-Monotonic Analysis (RMA) and Response-Time Analysis (RTA). A schedulability test is only valid if the WCET bound is *safe*, meaning it is never lower than the true worst case.

Modern processors use performance-enhancing hardware (caches, pipelines, branch predictors, out-of-order execution, DRAM controllers, multicore shared resources) that optimize **average-case** throughput but make **worst-case** timing hard to predict. The execution time of an instruction depends on the *hardware state* left by earlier instructions, not just on the instruction itself.

**Key Points**

- Execution time = f(code path, input data, **initial hardware state**, **interference from other agents**).
- Average-case speedups from caches and pipelines can create large gaps between the observed maximum and the true WCET.
- Timing effects are largely *history-dependent*, so context-insensitive per-instruction costs are unsafe or very pessimistic.
- Behavior varies by microarchitecture, so verify against the specific processor's documentation and measurement.

---

### 1. Why Hardware State Matters for Timing

#### 1.1 The Timing Anomaly Problem

A **timing anomaly** occurs when a locally *faster* event (e.g., a cache hit) leads to a globally *slower* execution. Anomalies break the assumption that always taking the "worst" local choice (e.g., assuming every access misses) yields a safe global bound.

Two broad categories:

- **Amplification anomalies:** a local delay of $\Delta$ cycles causes a global delay greater than $\Delta$.
- **Counterintuitive anomalies:** a local speedup causes a global slowdown.

**Example (scheduling-style anomaly in an out-of-order core):**

```mermaid
flowchart LR
    A[Load A: cache HIT] --> B[Dependent op B starts early]
    B --> C[Resource R occupied by B]
    C --> D[Critical op D delayed]
    E[Load A: cache MISS] --> F[Independent op C runs first]
    F --> G[Critical op D runs on free resource]
    D --> H[Longer total time]
    G --> I[Shorter total time]
```

In this scenario, the cache *hit* leads to the longer schedule because a less important instruction grabs a shared functional unit first. Whether this occurs depends on the pipeline design.

#### 1.2 Sources of Timing Variability

| Source | Mechanism | Effect on WCET analysis |
| --- | --- | --- |
| Instruction cache | Hit/miss on fetch | Variable fetch latency |
| Data cache | Hit/miss on load/store | Variable memory latency |
| Pipeline | Hazards, stalls, flushes | History-dependent stalls |
| Branch predictor | Misprediction penalty | Pipeline flush cost |
| TLB / MMU | Translation misses, page walks | Large latency spikes |
| DRAM | Row buffer state, refresh | Variable main-memory latency |
| Bus / interconnect | Arbitration among masters | Interference delay |
| Shared cache (multicore) | Inter-core eviction | Non-local interference |
| DMA | Bus-mastering transfers | Cycle stealing |
| Interrupts | Preemption, cache pollution | Cache-related preemption delay |

---

### 2. Cache Effects on Timing

#### 2.1 Cache Fundamentals (Refresher)

A **cache** is a small, fast memory holding copies of recently used main-memory blocks. A cache is characterized by capacity $C$, line size $L$, and associativity $A$. The number of sets is:

$$S = \frac{C}{L \cdot A}$$

An address maps to a set via:

$$\text{set index} = \left\lfloor \frac{\text{address}}{L} \right\rfloor \bmod S$$

- **Direct-mapped** ($A=1$): each block maps to exactly one line; prone to conflict misses.
- **Set-associative** ($A>1$): each block may reside in any of $A$ ways within its set.
- **Fully associative** ($S=1$): any block in any line.

**Replacement policies** determine which line is evicted:

| Policy | Predictability for WCET analysis |
| --- | --- |
| LRU (Least Recently Used) | Good: well-studied, analyzable abstract domains |
| FIFO | Moderate: analysis is less precise |
| PLRU (tree pseudo-LRU) | Moderate to poor: complex state |
| Random | Poor for deterministic analysis; suited to probabilistic approaches |

Design guidance in hard real-time systems often favors LRU or cache locking for this reason (**Inference**: the exact trade-off depends on the application and tool support).

#### 2.2 Miss Classification (The "3 Cs" plus Coherence)

- **Compulsory (cold) misses:** first access to a block.
- **Capacity misses:** working set exceeds cache size.
- **Conflict misses:** too many blocks map to the same set.
- **Coherence misses:** invalidation due to writes from another core or DMA.

#### 2.3 Effective Access Time

The average memory access time (AMAT) for a single-level cache:

$$\text{AMAT} = t_{hit} + m \cdot t_{penalty}$$

where $m$ is the miss rate. AMAT is an **average**-case metric and must not be used as a WCET bound. For worst-case reasoning, a bound on the number of misses $N_{miss}$ is needed:

$$WCET_{mem} \le N_{hit} \cdot t_{hit} + N_{miss} \cdot (t_{hit} + t_{penalty})$$

**Example:** A loop executes 1000 iterations, each accessing one array element. With 64-byte lines and 4-byte elements, a sequential traversal has 1 miss per 16 accesses (spatial locality).

- $t_{hit} = 1$ cycle, $t_{penalty} = 100$ cycles.
- Misses: $\lceil 1000/16 \rceil = 63$; hits: $937$.
- Memory time $\approx 937 \cdot 1 + 63 \cdot 101 = 7300$ cycles.
- If the analysis cannot prove any hit, the naive bound is $1000 \cdot 101 = 101{,}000$ cycles, which is nearly **14×** pessimistic.

This gap shows why precise cache analysis matters.

#### 2.4 Cache Analysis for WCET (Static Analysis)

The classical approach is **abstract interpretation** over cache states (Ferdinand and Wilhelm's must/may analysis).

- **Must analysis:** computes the set of blocks *guaranteed* to be in the cache at a program point. An access to such a block is classified **Always Hit (AH)**.
- **May analysis:** computes blocks that *might* be in the cache. An access to a block not in the may-set is **Always Miss (AM)**.
- **Persistence analysis:** a block that, once loaded, is never evicted is classified **First Miss (FM)** or "persistent".
- Everything else is **Not Classified (NC)** and is conservatively treated as a miss.

For LRU, each block is associated with an *age* (0 to $A-1$). The abstract must-cache stores an **upper bound** on ages, and the abstract join takes the maximum age (intersection of blocks).

```mermaid
flowchart TD
    A[Control-flow graph of binary] --> B[Value analysis: resolve addresses]
    B --> C[Cache analysis: must / may / persistence]
    C --> D[Classify each access: AH / AM / FM / NC]
    D --> E[Pipeline analysis: per-block timing]
    E --> F[Path analysis: IPET with ILP]
    F --> G[WCET bound]
```

#### 2.5 Instruction vs. Data Caches

- **Instruction cache:** addresses are static, so analysis is typically tractable. Loops with small bodies tend to fit and become persistent.
- **Data cache:** addresses depend on pointers, indices, and the stack. Unresolved addresses (e.g., pointer-chasing, dynamic allocation, unbounded indirection) force pessimistic assumptions. **Key Points:** an unknown-address access can, in the worst case, be treated as potentially evicting *any* line in the cache.

#### 2.6 Cache-Related Preemption Delay (CRPD)

In preemptive multitasking, when a higher-priority task $\tau_j$ preempts $\tau_i$, it may evict cache blocks that $\tau_i$ would have reused. After $\tau_i$ resumes, it incurs extra misses.

- **Useful Cache Blocks (UCB):** blocks of $\tau_i$ that are cached at a preemption point *and* will be reused before being evicted.
- **Evicting Cache Blocks (ECB):** blocks that the preempting task $\tau_j$ may load.

The CRPD bound for one preemption of $\tau_i$ by $\tau_j$ is commonly bounded by:

$$\gamma_{i,j} = BRT \cdot \left| UCB_i \cap ECB_j \right|$$

where $BRT$ is the block reload time. Refinements exist (e.g., UCB-union, ECB-union, multiset approaches).

**Integration into Response-Time Analysis:**

$$R_i^{(n+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(n)}}{T_j} \right\rceil \left( C_j + \gamma_{i,j} \right)$$

where $C_i$ is the WCET, $B_i$ the blocking time, $T_j$ the period of $\tau_j$, and the fixed-point iteration continues until $R_i^{(n+1)} = R_i^{(n)}$ or the deadline $D_i$ is exceeded.

**Example:** Three tasks on a controller:

| Task | $C$ (µs) | $T = D$ (µs) | Priority |
| --- | --- | --- | --- |
| $\tau_1$ (current loop) | 80 | 500 | High |
| $\tau_2$ (velocity loop) | 200 | 2000 | Medium |
| $\tau_3$ (diagnostics) | 900 | 10000 | Low |

Suppose $\gamma_{3,1} = 15$ µs and $\gamma_{3,2} = 25$ µs, and $B_3 = 0$.

Iteration for $\tau_3$ (start with $R^{(0)} = C_3 = 900$):

- $R^{(1)} = 900 + \lceil 900/500 \rceil (80+15) + \lceil 900/2000 \rceil (200+25) = 900 + 2 \cdot 95 + 1 \cdot 225 = 1315$
- $R^{(2)} = 900 + \lceil 1315/500 \rceil \cdot 95 + \lceil 1315/2000 \rceil \cdot 225 = 900 + 3 \cdot 95 + 225 = 1410$
- $R^{(3)} = 900 + \lceil 1410/500 \rceil \cdot 95 + 225 = 900 + 3 \cdot 95 + 225 = 1410$

Converged: $R_3 = 1410$ µs $\le 10000$ µs. Without CRPD, $R_3$ would be $900 + 3 \cdot 80 + 200 = 1340$ µs (a 70 µs difference), showing that CRPD is small here but can dominate for cache-heavy tasks.

#### 2.7 Techniques to Improve Cache Predictability

| Technique | Description | Trade-off |
| --- | --- | --- |
| **Cache locking** | Pin critical lines (instruction or data) so they cannot be evicted | Reduces effective cache; requires selection algorithm |
| **Scratchpad memory (SPM)** | Software-managed on-chip SRAM with fixed latency | Needs explicit allocation (compiler or programmer) |
| **Cache partitioning (page coloring)** | OS maps tasks to disjoint cache sets | Reduces per-task capacity; needs OS/MMU support |
| **Way partitioning** | Hardware allocates cache ways to cores/tasks (e.g., vendor cache-allocation features) | Hardware dependent |
| **Disable caches** | Fixed worst-case latency everywhere | Severe average and worst-case performance loss |
| **Non-preemptive / limited-preemption scheduling** | Reduces CRPD by limiting preemption points | May increase blocking |
| **Code layout optimization** | Align hot loops to cache lines, avoid conflicts | Compiler/linker effort |

---

### 3. Pipeline Effects on Timing

#### 3.1 Pipeline Fundamentals (Refresher)

A **pipeline** overlaps instruction execution across stages (e.g., Fetch, Decode, Execute, Memory, Write-back). Ideal throughput is one instruction per cycle (CPI = 1), but **hazards** introduce stalls.

Ideal pipelined execution time for $n$ instructions through $k$ stages:

$$T_{pipe} = (k + n - 1) \cdot t_{cycle}$$

With stalls:

$$T_{pipe} = (k + n - 1 + N_{stall}) \cdot t_{cycle}$$

#### 3.2 Hazard Types

- **Structural hazards:** two instructions need the same hardware resource simultaneously.
- **Data hazards:** RAW (read-after-write), WAR, WAW dependencies between instructions.
  - Mitigated by *forwarding/bypassing*, but load-use hazards still stall.
- **Control hazards:** branches change the program counter; the fetched instructions after a branch may be wrong.

**Example (load-use stall, classic 5-stage pipeline):**

```plaintext
Cycle:     1   2   3   4   5   6   7
LW  R1     F   D   E   M   W
ADD R2,R1      F   D   S   E   M   W     <- 1-cycle stall (S) for load-use
```

#### 3.3 Branch Prediction and Misprediction Penalty

A mispredicted branch flushes younger instructions. The penalty is roughly the number of pipeline stages between fetch and branch resolution (behavior varies by core).

$$CPI_{eff} = CPI_{base} + f_{branch} \cdot m_{bp} \cdot P_{flush}$$

where $f_{branch}$ is the fraction of branch instructions, $m_{bp}$ is the misprediction rate, and $P_{flush}$ is the flush penalty in cycles.

**Example:** $CPI_{base} = 1$, $f_{branch} = 0.2$, $m_{bp} = 0.1$, $P_{flush} = 15$ gives $CPI_{eff} = 1 + 0.2 \cdot 0.1 \cdot 15 = 1.3$. This is an **average** figure; a WCET analysis must instead bound the maximum mispredictions along the worst-case path (for example, assuming every branch mispredicts in the absence of a provable bound).

#### 3.4 In-Order vs. Out-of-Order Execution

| Aspect | In-order pipeline | Out-of-order (OoO) superscalar |
| --- | --- | --- |
| Analysis complexity | Manageable | Very high (huge state space) |
| Timing anomalies | Rare in simple designs; can still occur with certain features | Common |
| Typical use | Safety-critical MCUs (e.g., Cortex-M, Cortex-R families) | Application processors (e.g., Cortex-A, x86) |
| Predictability | Higher | Lower |

#### 3.5 Pipeline Analysis in WCET Tools

The pipeline analysis step computes the timing of each basic block (or path segment) given an abstract pipeline state and the cache classification results.

- **Abstract pipeline models** track stage occupancy, resource usage, and pending memory operations.
- **Context sensitivity:** a basic block's cost depends on the pipeline state at its entry, so analyses may compute costs per *context* (e.g., per call-string or loop iteration).
- **Timing-anomaly-safe analysis** may need to explore *all* possible successor states (state-set exploration) rather than just the locally worst one, which can lead to state explosion.

**Predictable processor design principles (PRET-style / time-predictable architectures):**

- Thread-interleaved pipelines with no intra-thread hazards.
- Scratchpads instead of caches.
- Deterministic memory access windows (e.g., memory wheel / TDM access).
- Explicit timing instructions in the ISA (**Inference**: availability depends on the specific research or commercial architecture).

---

### 4. Main Memory, Bus, and System-Level Effects

#### 4.1 DRAM Timing Variability

DRAM latency depends on the internal state of banks:

- **Row hit:** the requested row is already open (fast).
- **Row miss/conflict:** the open row must be precharged, then the new row activated (slow).
- **Refresh:** periodic refresh commands block access for a bounded time.

$$t_{access} \in \{ t_{CL},\; t_{RCD} + t_{CL},\; t_{RP} + t_{RCD} + t_{CL} \}$$

for row hit, closed-row access, and row conflict respectively (with additional overheads such as refresh and queuing). Typical values are device specific and should be taken from the DRAM datasheet.

**Predictable DRAM controllers** (e.g., closed-page policy, fixed command patterns, bank interleaving, bank privatization) trade peak bandwidth for tighter latency bounds.

#### 4.2 Bus and Interconnect Contention

When $N$ masters share a bus, the worst-case latency of one request depends on the arbitration policy:

| Arbitration | Worst-case delay for one request (conceptual) |
| --- | --- |
| Round-robin | $\approx (N-1) \cdot t_{slot}$ plus own service |
| TDM (time-division) | Up to one full frame length $N \cdot t_{slot}$ |
| Fixed priority | Unbounded for the lowest priority unless higher-priority load is bounded |

**TDM** gives isolation and compositional analysis at the cost of utilization.

#### 4.3 DMA and Cycle Stealing

DMA controllers (common in fieldbus, ADC sampling, Ethernet stacks) contend with the CPU for the bus. The CPU's worst-case memory latency must include bounded DMA bursts.

#### 4.4 TLB and Virtual Memory

- A **TLB miss** triggers a page-table walk, which itself consists of several memory accesses and can be cached or uncached.
- A **page fault** is far more expensive (and typically unacceptable on a hard real-time path).
- Mitigation: lock pages (e.g., `mlock`/`mlockall` on POSIX systems), use huge pages, pre-fault memory, or use an MPU (Memory Protection Unit) instead of an MMU on small controllers.

#### 4.5 Interrupts and Context Switches

Interrupt service routines pollute caches and the branch predictor, and context switches change TLB and cache contents. Both contribute to CRPD-style costs.

---

### 5. Multicore and Shared Resource Interference

Multicore platforms in Industry 4.0 edge controllers and gateways introduce **inter-core interference**:

- **Shared last-level cache (LLC):** another core can evict your lines.
- **Shared memory controller and DRAM banks:** requests are queued behind other cores' traffic.
- **Shared interconnect:** arbitration delay.
- **Cache coherence traffic:** invalidations and snooping cost.

A simple additive model of the multicore WCET:

$$WCET_{multi} = WCET_{isolation} + \sum_{r \in Resources} N_{access}^{(r)} \cdot \delta_{max}^{(r)}$$

where $N_{access}^{(r)}$ bounds the number of accesses to shared resource $r$ and $\delta_{max}^{(r)}$ is the maximum per-access interference delay. (**Inference**: this additive form is a standard conservative approximation; real analyses refine it, and it may be very pessimistic.)

**Mitigation strategies:**

- Core partitioning and assignment of critical tasks to dedicated cores.
- Cache partitioning/coloring and memory bandwidth regulation (e.g., MemGuard-style budgeting).
- Time-triggered access (TDM) schedules.
- Single-core equivalence or "interference-aware" analysis approaches.
- Hypervisor-based partitioning (ARINC 653 style) in mixed-criticality systems.

---

### 6. Approaches to Obtaining WCET Despite Hardware Effects

| Approach | Description | Safety | Pessimism | Notes |
| --- | --- | --- | --- | --- |
| **Static analysis** | Model hardware; abstract interpretation + IPET | Safe if the model is correct | Moderate to high | Needs accurate hardware models; commercial tools exist (e.g., aiT, RapiTime for hybrid) |
| **Measurement-based** | Run on target; record high-water mark | Not safe on its own | Low | Can miss worst-case states |
| **Hybrid** | Measure basic blocks, combine structurally | Depends on coverage | Moderate | Common in industry |
| **Probabilistic (pWCET)** | Statistical/extreme-value theory on timing samples, often with randomized caches | Probabilistic guarantee | Moderate | Requires i.i.d.-like conditions or randomized hardware/software |
| **Time-predictable hardware** | Simplify hardware to reduce state | By design | Low | May require special processors |

**Implicit Path Enumeration Technique (IPET):** formulates the WCET as an Integer Linear Program:

$$\text{maximize} \; \sum_{b \in B} c_b \cdot x_b$$

subject to flow-conservation and loop-bound constraints, where $x_b$ is the execution count of basic block $b$ and $c_b$ is its worst-case cost (derived from the cache and pipeline analyses).

**Probabilistic WCET (pWCET):** with Extreme Value Theory, the tail of observed execution times is fit by a Generalized Extreme Value or Generalized Pareto distribution, giving an exceedance probability curve:

$$P(T > t) \le p$$

so one reports, for example, the execution time $t$ that is exceeded with probability at most $10^{-9}$ per activation. (**Caution**: the validity of EVT depends on statistical assumptions that must be checked for the target platform.)

---

### 7. Practical Example: Measuring Timing Jitter on an Embedded Target

The following illustrates how cache state affects measured execution time using a cycle counter. This is a generic C sketch for a Cortex-M-class or similar device; register names and cache-maintenance APIs vary by platform.

```c
#include <stdint.h>

/* Platform-specific cycle counter (e.g., DWT->CYCCNT on Cortex-M3/M4/M7) */
extern uint32_t read_cycle_counter(void);
/* Platform-specific cache invalidation (e.g., SCB_InvalidateDCache on Cortex-M7) */
extern void invalidate_dcache(void);

#define N 1024
static volatile int32_t data[N];

static int32_t sum_array(void)
{
    int32_t s = 0;
    for (int i = 0; i < N; i++) {
        s += data[i];
    }
    return s;
}

void measure(uint32_t *cold_cycles, uint32_t *warm_cycles)
{
    invalidate_dcache();                 /* force a cold cache */
    uint32_t t0 = read_cycle_counter();
    (void)sum_array();
    *cold_cycles = read_cycle_counter() - t0;

    t0 = read_cycle_counter();           /* second run: data may now be cached */
    (void)sum_array();
    *warm_cycles = read_cycle_counter() - t0;
}
```

**Output (illustrative, hardware dependent):**

```plaintext
cold_cycles = 9800
warm_cycles = 3100
ratio       = 3.16x
```

**Key Points**

- The cold run reflects compulsory misses; the warm run may be faster if the 4 KB array fits in the data cache.
- A WCET estimate based only on the warm run would be unsafe because a preempting task or ISR may evict the data.
- These numbers are illustrative and will differ substantially across devices, clock/wait-state settings, and memory configurations.

---

### 8. Design Guidelines for CPS and Industry 4.0 Systems

1. **Choose the platform for predictability.** Prefer in-order cores, tightly coupled memories, and scratchpads for hard real-time control loops.
2. **Constrain the software.** Use bounded loops, avoid recursion and dynamic allocation in time-critical code, and prefer statically allocated data with predictable access patterns.
3. **Separate criticality levels.** Isolate hard real-time tasks from best-effort workloads (analytics, vision, OPC UA servers) using core partitioning, cache coloring, or hypervisors.
4. **Include hardware effects in schedulability analysis.** Add CRPD, bus blocking, and DMA interference terms to RTA.
5. **Validate with both analysis and measurement.** Compare static bounds against high-water marks; large gaps indicate either pessimism or a missed scenario.
6. **Monitor in production.** Use hardware performance counters and execution-time budget enforcement (watchdogs, timing protection) to detect overruns.
7. **Re-verify after changes.** Compiler flags, linker layout, firmware updates, and silicon revisions may alter timing.

---

### 9. Summary Table

| Hardware feature | Typical benefit | Timing hazard | Common mitigation |
| --- | --- | --- | --- |
| Instruction/data cache | Lower average latency | Hit/miss variability, CRPD | Locking, partitioning, scratchpads, must/may analysis |
| Pipeline | Higher throughput | Hazard stalls, flushes | In-order cores, pipeline modeling |
| Branch prediction | Fewer stalls | Misprediction penalty | Predictable branches, bounded analysis |
| Out-of-order execution | Instruction-level parallelism | Timing anomalies | Avoid OoO for hard RT or use anomaly-safe analysis |
| TLB / MMU | Virtual memory | Page-walk latency, faults | Locked pages, MPU, huge pages |
| DRAM | Capacity | Row state, refresh | Predictable controllers, SPM |
| Shared bus / LLC | Resource efficiency | Inter-core interference | TDM, partitioning, bandwidth regulation |

**Conclusion**

Caches, pipelines, and memory hierarchies create state-dependent execution times that complicate safe WCET estimation. Reliable real-time guarantees in CPS require either **modeling** the hardware precisely (static must/may and pipeline analysis, CRPD terms in RTA), **constraining** it (locking, partitioning, scratchpads, TDM arbitration), or **choosing** time-predictable hardware, and ideally a combination of all three with measurement-based validation.

**Related Topics**

- Static WCET analysis tools and IPET formulation details
- Cache-Related Preemption Delay (CRPD) analysis refinements (UCB/ECB-union, multiset)
- Timing anomalies and compositional/anomaly-free hardware design
- Probabilistic WCET and Extreme Value Theory
- Multicore interference analysis and memory bandwidth regulation
- Mixed-criticality scheduling and hypervisor partitioning
- Time-predictable architectures (PRET, scratchpad-based systems)
- Limited-preemptive and non-preemptive scheduling
- Hardware performance counters for timing monitoring
- Time-Sensitive Networking (TSN) and end-to-end latency analysis
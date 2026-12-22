## Worst Case Execution Time Analysis


### Overview

The **Worst-Case Execution Time (WCET)** of a program is an upper bound on the time its code can take to execute on a specific hardware platform, for any legal input and any initial hardware state, measured in isolation (without preemption or blocking by other tasks). In real-time systems, WCET is the parameter $C_i$ that feeds schedulability and response time analysis. If the WCET value is too low, every downstream proof is unsound. If it is too high, the system is over-provisioned and may be rejected as unschedulable when it would actually work.

In robotics and automation, WCET matters for motor current loops, state estimators, safety monitors, perception pre-processing, and any code whose deadline miss has physical consequences. Modern processors make the problem hard: caches, pipelines, branch predictors, out-of-order execution, multicore interference, and dynamic frequency scaling make execution time depend on history and on other cores.

This reference covers:

- terminology and the relationship among observed, actual, and bounded execution times;
- sources of execution time variability (software and hardware);
- the three families of analysis (static, measurement-based, hybrid);
- the structure of a static analyzer (control flow reconstruction, loop bounds, micro-architectural analysis, path analysis via IPET);
- measurement-based timing, including statistical (EVT-based) approaches and their limits;
- multicore and shared-resource interference;
- coding guidelines for analyzable code;
- tools, a worked example, a measurement harness, and validation practice.

**Key Points**

- WCET analysis produces a **safe upper bound**. Measurement alone produces only a lower bound on the true worst case.
- The bound must be valid for a stated hardware configuration, compiler version, optimization flags, and binary. Changing any of them can invalidate it.
- Tightness matters: the gap between the bound and the true worst case is pessimism, and it costs utilization.
- Hardware choice is a timing decision. Predictable processors make WCET analysis tractable. Complex multicore processors may make a sound, tight bound impractical.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Actual WCET | The true maximum execution time over all inputs and initial states (generally unknown) |
| Observed worst case | The maximum execution time seen in testing (never exceeds the actual WCET) |
| WCET bound (estimate) | The analysis result used as $C_i$ |
| BCET | Best-case execution time (the minimum), needed for jitter and some end-to-end analyses |
| ACET | Average-case execution time (not suitable for hard real-time guarantees) |
| Safe | A WCET bound is safe if it is at least the actual WCET |
| Tight | A bound is tight if it is close to the actual WCET |
| Pessimism | $\mathrm{bound} - \mathrm{actual\ WCET}$, an overestimation |
| Timing anomaly | A local speed-up that causes a global slow-down, which breaks naive worst-case reasoning |

The ordering for any sound analysis is:

$$\mathrm{BCET}_{\mathrm{actual}} \le \mathrm{observed\ times} \le \mathrm{WCET}_{\mathrm{actual}} \le \mathrm{WCET}_{\mathrm{bound}}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img" font-family="sans-serif">
<rect width="720" height="260" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Execution Time Distribution and WCET Bounds (svg_diagram)</text>
<line x1="50" y1="190" x2="680" y2="190" stroke="#333333" stroke-width="1.5" />
<polygon points="680,185 690,190 680,195" fill="#333333" />
<text x="690" y="208" text-anchor="end" font-size="11" fill="#333333">execution time</text>
<path d="M 90 190 C 130 190, 150 70, 230 66 C 300 62, 330 150, 400 178 C 440 188, 470 190, 520 190" fill="#bee3f8" stroke="#2b6cb0" stroke-width="2" />
<g stroke-width="2">
<line x1="90" y1="190" x2="90" y2="60" stroke="#2f855a" />
<line x1="455" y1="190" x2="455" y2="60" stroke="#c05621" />
<line x1="520" y1="190" x2="520" y2="60" stroke="#6b46c1" />
<line x1="620" y1="190" x2="620" y2="60" stroke="#c53030" />
</g>
<g font-size="11" text-anchor="middle">
<text x="90" y="52" fill="#2f855a">BCET</text>
<text x="455" y="52" fill="#c05621">observed max</text>
<text x="520" y="52" fill="#6b46c1">actual WCET</text>
<text x="620" y="52" fill="#c53030">WCET bound</text>
</g>
<g stroke="#c53030" stroke-width="1.5">
<line x1="520" y1="215" x2="620" y2="215" />
<line x1="520" y1="210" x2="520" y2="220" />
<line x1="620" y1="210" x2="620" y2="220" />
</g>
<text x="570" y="234" text-anchor="middle" font-size="11" fill="#c53030">pessimism</text>
<g stroke="#c05621" stroke-width="1.5">
<line x1="455" y1="215" x2="520" y2="215" />
<line x1="455" y1="210" x2="455" y2="220" />
</g>
<text x="487" y="234" text-anchor="middle" font-size="10" fill="#c05621">unseen tail</text>
<text x="360" y="252" text-anchor="middle" font-size="11" fill="#555555">Illustrative, not to scale. Measurement can miss the tail beyond the observed maximum.</text>
</svg>

---

### Why Execution Time Varies

#### Software-level sources

- **Input-dependent control flow:** branches, early exits, data-dependent loop counts, recursion depth.
- **Data-dependent instruction latency:** on some CPUs, division, floating-point operations on denormal numbers, and certain multiplications take a variable number of cycles.
- **Dynamic memory behavior:** allocator search time, fragmentation, and page faults.
- **Library and system calls:** time in the C library, kernel, or middleware.
- **Compiler effects:** optimization level, inlining, loop transformations, and code layout change the timing. The analyzed artifact must be the final binary.

#### Hardware-level sources

- **Caches:** hit versus miss differs by orders of magnitude, and replacement policies (LRU, pseudo-LRU, random) change analyzability.
- **Pipelines and superscalar or out-of-order execution:** overlap of instructions makes the cost of one instruction depend on its neighbors.
- **Branch prediction:** mispredictions flush the pipeline.
- **Memory system:** DRAM refresh, row-buffer state, bus arbitration, and prefetchers.
- **Translation lookaside buffers (TLB):** misses require page-table walks.
- **Multicore interference:** shared last-level cache, memory controller, and interconnect.
- **Power management:** DVFS, thermal throttling, and turbo modes alter instruction time per cycle.
- **Interrupts and system management:** SMIs and other platform firmware activity can steal time invisibly to the OS [Inference: prevalence depends on the platform and firmware].

#### Timing anomalies

A **timing anomaly** occurs when the locally worse-looking event leads to a globally better result, or vice versa. A common example: a cache hit might change instruction scheduling so that the overall time is longer than with a miss. Consequence: an analyzer cannot always assume "miss on uncertain access" is the worst case at the micro-architectural level. Architectures free of such anomalies (sometimes called *timing-compositional*) allow simpler, safe local assumptions, while architectures with anomalies require exploring multiple states.

---

### Approaches to WCET Analysis

| Approach | Idea | Soundness | Effort | Typical pessimism | Suited to |
| --- | --- | --- | --- | --- | --- |
| Static analysis | Model code and hardware abstractly, compute a bound | Safe if the model is correct | High (needs accurate hardware model) | Low to moderate | Simple, predictable processors; safety-critical |
| Measurement-based | Run and time the code, take the maximum plus margin | Not guaranteed (observed maximum may miss the worst path or state) | Low | Unknown | Complex processors, soft real-time |
| Hybrid | Measure basic blocks or segments, combine using static path analysis | Depends on measurement coverage of segments | Medium | Moderate | Complex processors where full models are unavailable |
| Probabilistic (MBPTA) | Fit a statistical model to measurements on randomized hardware or software | Probabilistic, depends on analysis validity conditions | Medium | Moderate | Platforms with timing randomization |

```mermaid
flowchart TD
    A["Source code + compiler + target hardware"] --> B{"Hardware predictable<br/>and modelled?"}
    B -->|Yes| C["Static analysis<br/>safe bound"]
    B -->|Partly| D["Hybrid analysis<br/>measured blocks + static path analysis"]
    B -->|No| E["Measurement-based<br/>or probabilistic analysis"]
    C --> F["WCET bound as C_i"]
    D --> F
    E --> F
    F --> G["Schedulability and response time analysis"]
    G --> H["Validate with on-target tracing"]
```

---

### Static WCET Analysis

A static analyzer works on the **compiled binary** (or an equivalent representation) and follows a standard pipeline.

```mermaid
flowchart LR
    A["Executable binary"] --> B["Control flow<br/>reconstruction"]
    B --> C["Value and loop<br/>bound analysis"]
    C --> D["Micro-architectural<br/>analysis"]
    D --> E["Path analysis<br/>(IPET)"]
    E --> F["WCET bound"]
```

#### 1. Control flow reconstruction

The analyzer decodes instructions and builds a **control flow graph (CFG)** of basic blocks (maximal straight-line sequences with one entry and one exit). Difficulties:

- indirect jumps and calls (function pointers, switch tables, virtual dispatch) need target resolution;
- computed branches need annotations or value analysis;
- recursion must have a bounded depth.

#### 2. Value analysis and loop bounds

Every loop must have a **finite bound**, derived automatically (for example from abstract interpretation of counters) or supplied as an annotation. Without bounds, no finite WCET exists. Value analysis also resolves memory addresses (needed by cache analysis) and infeasible paths.

#### 3. Micro-architectural analysis

This step bounds the time of each basic block in context, accounting for pipeline, caches, and memory. A standard technique is **abstract interpretation** of the hardware state:

- **Cache analysis** classifies each memory access as *always hit*, *always miss*, *first miss* (persistence), or *not classified* (assumed worst). The *must* analysis proves hits, the *may* analysis proves misses, and *persistence* analysis handles loops where a line is loaded once and stays.
- **Pipeline analysis** computes the cycle cost of a block given overlapping instructions, usually by simulating an abstract pipeline state.
- **Replacement policy matters:** LRU has well-understood, tight analyses. Pseudo-LRU and random replacement lead to much less precise results [Inference: relative precision depends on cache associativity and analyzer implementation].

The result is an upper bound $c_b$ (cycles) for each basic block $b$.

#### 4. Path analysis: Implicit Path Enumeration Technique (IPET)

Instead of enumerating paths, IPET formulates WCET as an **integer linear program (ILP)** (Li and Malik, 1995). Let $x_b$ be the execution count of basic block $b$ and $c_b$ its time bound:

$$\mathrm{WCET} = \max \sum_{b} c_b \, x_b$$

subject to:

- **Structural constraints:** for every block, the count equals the sum of counts on incoming edges and also equals the sum on outgoing edges (flow conservation). The entry block executes once.
- **Loop bound constraints:** for a loop with header $h$ and entry edge count $e$, $x_h \le (n_{\max} + 1)\, e$ or an equivalent form depending on loop structure.
- **Infeasible path constraints (optional):** for example $x_a + x_b \le 1$ if two blocks cannot both execute in one run.

##### Worked example: IPET

Consider this function:

```c
int process(int n, int flag) {      // n in [0, 10]
    int sum = 0;                    // block A
    for (int i = 0; i < n; i++) {   // block B (loop header)
        sum += i;                   // block C (loop body)
    }
    if (flag) {                     // block D
        sum *= 2;                   // block E
    } else {
        sum += 1;                   // block F
    }
    return sum;                     // block G
}
```

Assume per-execution block costs in cycles (illustrative): $c_A = 2$, $c_B = 3$, $c_C = 4$, $c_D = 2$, $c_E = 10$, $c_F = 3$, $c_G = 2$.

Execution counts, with loop bound $n \le 10$:

- $x_A = 1$.
- The header $B$ runs at most $n + 1 = 11$ times (10 body iterations plus the exit test), so $x_B \le 11$.
- The body $C$ runs at most 10 times, so $x_C \le 10$.
- $x_D = 1$, $x_E + x_F = 1$, $x_G = 1$.

The ILP maximizes

$$2(1) + 3\,x_B + 4\,x_C + 2(1) + 10\,x_E + 3\,x_F + 2(1)$$

giving the worst path: $x_B = 11$, $x_C = 10$, $x_E = 1$, $x_F = 0$:

$$2 + 33 + 40 + 2 + 10 + 0 + 2 = 89 \text{ cycles}$$

At a 1 GHz clock this is 89 ns (illustrative values only). The cost of the false path where the larger branch is taken is accounted for automatically because the ILP chooses the more expensive of $E$ and $F$.

#### Annotations and flow facts

Where automatic analysis cannot derive a fact, the engineer supplies **flow facts**: loop bounds, recursion depth, infeasible path pairs, targets of indirect calls, and the ranges of input values. Errors in annotations silently break soundness, so each should be justified, reviewed, and ideally checked at runtime (assertions or instrumentation).

---

### Measurement-Based Timing Analysis

#### Basic approach

1. Construct inputs that exercise the longest paths (by analysis, coverage criteria, or search).
2. Put the hardware in worst-case-like states (cold caches, contended memory, worst-case mode).
3. Time many executions, record the **high-water mark (HWM)**.
4. Add a safety margin (for example a fixed percentage).

The result is an estimate, not a bound: the actual worst-case input or hardware state may not have been exercised, and the margin is a heuristic [Inference: margins like 20 to 50 percent are common in practice but have no universal justification].

#### Timing methods

| Method | Resolution | Intrusiveness | Notes |
| --- | --- | --- | --- |
| Cycle counter register (for example ARM `PMCCNTR`, x86 `rdtsc`/`rdtscp`) | Cycle level | Low | Needs care for frequency scaling, core migration, and out-of-order reordering |
| `clock_gettime(CLOCK_MONOTONIC_RAW)` | Tens of ns | Low | Portable on POSIX |
| GPIO toggle plus oscilloscope or logic analyzer | Limited by instrument | None to software | Gold standard for end-to-end timing on microcontrollers |
| Hardware trace (ARM ETM/ITM, Intel PT) | Instruction level | Very low | Needs trace hardware and a decoder |
| Software instrumentation | Block level | Moderate to high (probe effect) | Used for hybrid analysis |

#### Making measurements meaningful

- Pin the thread to one core and use a real-time scheduling class.
- Disable or fix frequency scaling and turbo during measurement. On Linux, use the `performance` governor, but note that thermal throttling can still occur.
- Isolate cores from interrupts and other tasks (`isolcpus`, `nohz_full`, IRQ affinity) [exact boot parameters and support depend on kernel version].
- Warm up, then also measure **cold-start** executions, since the first run after a long idle period may be the worst.
- Reproduce worst-case interference from other cores (stress tasks that thrash the shared cache and memory bandwidth) if the target is multicore.
- Run long enough to capture rare events, and record the full distribution, not only the mean.

#### Statistical approaches (MBPTA with Extreme Value Theory)

**Measurement-Based Probabilistic Timing Analysis (MBPTA)** fits a tail distribution, typically a Gumbel or Generalized Pareto Distribution from **Extreme Value Theory (EVT)**, to measured execution times and extrapolates a **probabilistic WCET (pWCET)**: the execution time exceeded with probability at most $10^{-p}$ per run. For the GEV block-maxima form, the exceedance model has the shape

$$P(X > x) \approx 1 - \exp\left(-\left(1 + \xi \, \frac{x - \mu}{\sigma}\right)^{-1/\xi}\right)$$

with location $\mu$, scale $\sigma$, and shape $\xi$ (the Gumbel limit is $\xi \to 0$).

Applicability conditions (from the MBPTA literature) include that the samples are independent and identically distributed (i.i.d.), which is normally checked with statistical tests, and that the execution time variability reflects the full state space. These conditions generally **do not hold on conventional deterministic hardware**, because the execution time depends on persistent state (cache contents, predictor history). MBPTA is therefore mainly used with **time-randomized** hardware (random cache replacement and placement) or software randomization [Unverified: the degree to which EVT results are accepted in certification varies by domain and authority].

**Key Points**

- A pWCET curve is only as valid as the i.i.d. and representativeness assumptions behind it.
- Statistical extrapolation cannot reveal a worst case that the input set never triggered.
- Always report the exceedance probability and the method, not only the single number.

---

### Hybrid Analysis

Hybrid methods measure the execution time of small program parts (basic blocks, or instrumentation-point segments), then combine them with static path analysis (IPET) to compute a bound for the whole program. They avoid building a full hardware model, but soundness depends on measurements having captured the worst-case time of each segment **including the worst-case hardware state at its entry**. Segment measurements taken in the wrong state can be optimistic, so they are generally treated as estimates, not proofs [Inference: some tools and methodologies provide arguments for soundness under specific assumptions].

---

### Multicore and Shared-Resource Interference

On a multicore processor, execution time depends on what other cores are doing. Contended resources include the shared last-level cache (LLC), memory controller and DRAM banks, interconnect, and peripherals.

**Approaches**

| Approach | Description | Trade-off |
| --- | --- | --- |
| Isolation by partitioning | Cache coloring or hardware cache partitioning, memory bank partitioning, core and device assignment | Reduces interference, needs OS or hypervisor support |
| Bandwidth regulation | Per-core memory bandwidth budgets (software regulators such as MemGuard, or hardware QoS features) | Bounds interference, costs throughput |
| Interference-aware WCET | Compute WCET in isolation, then add a bounded interference term from a model of competing cores | Safe but often pessimistic |
| Use a single core for hard real-time | Run safety-critical tasks on one core and keep other cores quiet or idle | Wastes silicon, simplest to justify |
| Time-triggered or TDMA memory access | Hardware-enforced time slots for memory access | Predictable, rarely available on commodity parts |

Certification-oriented guidance for multicore (for example the CAST-32A and AMC 20-193 documents in avionics) emphasizes identifying interference channels and bounding them [check the current published version of these documents for specifics].

**Practical guidance**

- Treat WCET measured in isolation as an input to the analysis, not the final value, whenever other cores run concurrently.
- Measure under **worst-case co-runner stress**, not an idle system.
- Prefer hardware with documented interference-mitigation features for safety functions.

---

### Designing Analyzable Code

Coding choices determine whether WCET analysis is feasible and tight.

1. **Bounded loops:** use loops with compile-time or clearly annotated maximum iteration counts. Avoid `while` loops that depend on external events without a timeout bound.
2. **No unbounded recursion:** use iteration, or a statically bounded depth.
3. **Avoid dynamic memory in real-time paths:** no `malloc`/`free`/`new` after initialization. Use static allocation or pre-allocated pools with constant-time operations.
4. **Limit indirect control flow:** minimize function pointers and virtual calls on timing-critical paths. Where used, document the possible targets.
5. **Constant-time or bounded-time algorithms:** prefer algorithms with tight worst-to-average ratios (for example fixed-size lookup tables or bounded-iteration solvers) over those with rare slow paths (for example hash tables with rehashing, dynamically growing containers, unbounded optimizers).
6. **Fix numerical iteration counts:** iterative solvers (inverse kinematics, optimization, filters) should use a fixed maximum number of iterations, with a defined fallback result when convergence is not reached.
7. **Avoid floating-point surprises:** denormal numbers can be dramatically slower on some CPUs. Flush-to-zero modes or input conditioning can remove the issue [behavior depends on architecture].
8. **Separate time-critical from non-critical code:** keep logging, diagnostics, and communication outside the hard real-time path or move them to lower-priority tasks.
9. **Control the toolchain:** pin compiler version and flags for the analyzed build. Analyze the final linked binary, not an intermediate representation.
10. **Mark and avoid library hot spots:** standard library functions such as `printf` and `qsort` have complicated or input-dependent timing. Use analyzable alternatives.

**Example: bounded iterative solver with a deadline-safe fallback**

```c
#include <math.h>
#include <stdbool.h>

#define MAX_ITERS 8          /* analyzable bound, justified by design */
#define TOLERANCE 1e-4

typedef struct { double q[6]; } JointState;

/* Returns true if converged; always executes at most MAX_ITERS iterations. */
bool solve_ik_step(JointState *state, const double target[6]) {
    for (int it = 0; it < MAX_ITERS; ++it) {   /* bounded loop */
        double err = 0.0;
        for (int j = 0; j < 6; ++j) {          /* constant bound */
            double e = target[j] - state->q[j];
            state->q[j] += 0.5 * e;
            err += fabs(e);
        }
        if (err < TOLERANCE) {
            return true;
        }
    }
    return false;   /* caller applies a safe fallback; time stays bounded */
}
```

The worst-case path is the full `MAX_ITERS` iteration count, which the analyzer or an engineer can bound directly. The `false` return converts a potentially unbounded convergence time into a bounded time with a defined degraded behavior.

---

### Measurement Harness Example

A minimal Linux harness that records a distribution of execution times for a function under test. Adapt pinning, scheduling, and stress conditions to your system.

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <sys/mman.h>

#define SAMPLES 100000

extern void function_under_test(void);   /* provided elsewhere */

static inline uint64_t now_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC_RAW, &ts);
    return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
}

static int cmp_u64(const void *a, const void *b) {
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b;
    return (x > y) - (x < y);
}

int main(void) {
    static uint64_t t[SAMPLES];

    /* Pin to core 2 (choose an isolated core if available) */
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(2, &set);
    if (sched_setaffinity(0, sizeof(set), &set) != 0) {
        perror("sched_setaffinity");
        return EXIT_FAILURE;
    }

    /* Real-time scheduling class */
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) {
        perror("sched_setscheduler");   /* typically needs privileges */
        return EXIT_FAILURE;
    }

    /* Avoid page faults during measurement */
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return EXIT_FAILURE;
    }

    for (int i = 0; i < 1000; ++i) function_under_test();   /* warm-up */

    for (int i = 0; i < SAMPLES; ++i) {
        uint64_t s = now_ns();
        function_under_test();
        t[i] = now_ns() - s;
    }

    qsort(t, SAMPLES, sizeof(t[0]), cmp_u64);
    printf("min  = %llu ns\n", (unsigned long long)t[0]);
    printf("p50  = %llu ns\n", (unsigned long long)t[SAMPLES / 2]);
    printf("p99  = %llu ns\n", (unsigned long long)t[(SAMPLES * 99) / 100]);
    printf("p99.9= %llu ns\n", (unsigned long long)t[(SAMPLES * 999) / 1000]);
    printf("max  = %llu ns  (observed high-water mark, NOT a WCET bound)\n",
           (unsigned long long)t[SAMPLES - 1]);
    return EXIT_SUCCESS;
}
```

Limitations of this harness: it includes the timer call overhead, it does not control frequency scaling or co-runner interference, it exercises only the inputs that `function_under_test` supplies, and the maximum it reports is a lower bound on the true worst case.

---

### From WCET to Schedulability

The WCET bound becomes $C_i$ in response time analysis:

$$R_i = C_i + B_i + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Adjustments to apply before using the bound:

- **Context switch and scheduler overhead:** add them to $C_i$ or model them as separate tasks.
- **Cache-related preemption delay (CRPD):** a preempted task may need to reload cache lines evicted by the preempting task. The extra cost must be bounded (for example, via useful and evicting cache block analysis) and added to the response time.
- **Interrupt and driver time** that the task cannot avoid.
- **Interference** from other cores as described above.

**Sensitivity:** because $R_i$ depends on $C_j$ through ceiling terms, a small WCET increase in a high-priority task can propagate across all lower-priority tasks. It is good practice to compute **slack** (the margin by which each $C_i$ could grow before a deadline is missed) and treat tasks with small slack as high risk.

---

### Tools and Ecosystem

| Tool | Type | Notes |
| --- | --- | --- |
| aiT (AbsInt) | Commercial static analyzer | Abstract interpretation of binaries for supported processors (used widely in avionics and automotive) |
| RapiTime (Rapita Systems) | Commercial hybrid analyzer | On-target instrumentation or trace combined with static structure |
| Bound-T | Static analyzer | Developed commercially for specific targets [Unverified: current availability and supported targets] |
| OTAWA | Open-source framework | Research-grade static WCET framework for several architectures |
| Chronos | Research tool | Static analysis for simulated processor models |
| Heptane | Research tool | Static WCET analysis for MIPS and ARM-like models [Unverified: maintenance status] |
| SWEET | Research tool | Flow analysis and loop bound analysis |
| TACLeBench | Benchmark suite | Collection of programs for evaluating WCET tools |
| Mälardalen WCET benchmarks | Benchmark suite | Classic small benchmarks for comparing tools |

Tool availability, supported processors, and licensing change over time, so verify against vendor or project documentation before selecting a tool.

---

### Case Study: Control Loop Budgeting

A mobile manipulator joint controller runs at 1 kHz ($T = D = 1000\ \mu s$) on a single core. The WCET budget is established as follows.

1. **Decompose** the loop into stages: sensor read, state estimation, control law, safety check, actuator write.
2. **Design for analyzability:** fixed-size matrices, no allocation, bounded iteration counts, no logging in the loop.
3. **Obtain bounds:** analyze each stage statically if the processor is supported, or measure each stage under stress and add a margin.
4. **Sum with overheads:**

| Stage | WCET (µs) | Method |
| --- | --- | --- |
| Sensor read (bus transaction) | 40 | Measured under bus contention, plus margin |
| State estimation | 120 | Static or hybrid |
| Control law | 60 | Static |
| Safety check | 30 | Static |
| Actuator write | 25 | Measured, plus margin |
| Context switch and interrupt overhead | 35 | Measured on target |
| **Total $C$** | **310** |  |

(Values are illustrative.) Utilization of this loop is $310/1000 = 0.31$. This value of $C$ then enters response time analysis for the whole task set, where any higher-priority interrupt activity is modeled explicitly.

5. **Monitor in operation:** instrument the loop with a lightweight execution time monitor and a watchdog. A measured time exceeding the budget is a model violation that should trigger a safe-state transition and be logged for analysis. Execution time monitoring does not replace a sound bound but guards against assumptions failing in the field.

---

### Common Pitfalls

- Treating the **observed maximum** as the WCET.
- Using **average** execution time as $C_i$.
- Analyzing a binary built with different compiler flags from the deployed one.
- Forgetting **cold-cache** or first-execution effects.
- Measuring on an idle multicore system, then deploying alongside heavy co-runners.
- Leaving DVFS or turbo enabled, so measurements vary or become unrepresentative.
- Incorrect or unjustified **loop bound annotations**, which silently invalidate a static result.
- Ignoring **CRPD** and context-switch overhead when composing task WCETs.
- Hidden **non-preemptible** or library sections and interrupt handlers not included in $C_i$ or $B_i$.
- Using a static analyzer's result on a processor revision or memory configuration it was not validated for.
- Applying EVT/MBPTA to hardware where i.i.d. conditions are not satisfied.
- Assuming sustainability of the result when parameters change (for example, updating a library or moving data between memory regions).

---

### Validation Practice

1. **Document the analysis context:** target part number and revision, clock and memory configuration, compiler and flags, binary hash, annotations, and tool version.
2. **Cross-check methods:** compare static bounds with measurement. A measured value above a static bound indicates a modeling error and must be investigated. A bound far above all measurements indicates pessimism worth reducing.
3. **Trace on target:** use hardware trace or GPIO instrumentation to confirm execution times in the integrated system, not just in unit tests.
4. **Stress test:** worst-case inputs, cold caches, co-runner interference, thermal extremes, and low-voltage conditions where applicable.
5. **Re-analyze on change:** any change to code, compiler, linker script, memory map, or hardware configuration triggers re-analysis.
6. **Track slack over time** as the software evolves, and set a review threshold.

---

**Conclusion**

WCET analysis supplies the execution time bounds on which the entire real-time argument rests. Static analysis offers safe bounds when the processor can be modeled accurately, measurement-based and hybrid methods offer practicality on complex platforms at the price of weaker guarantees, and probabilistic methods apply only when their statistical assumptions can be justified. The best WCET strategy combines **analyzable software design** (bounded loops, no dynamic allocation, fixed iteration counts), **predictable or isolated hardware** (simple cores, cache and bandwidth partitioning), and **rigorous validation** with on-target measurement and runtime monitoring. For robotics and automation, this means treating timing as a design property from the start: choose hardware and code structure that make a tight, defensible WCET possible, then feed that bound into schedulability analysis with sufficient slack.

**Related Topics**

- Response Time and Schedulability Analysis, including CRPD and overhead modeling
- Abstract interpretation for cache and pipeline analysis
- Cache partitioning and memory bandwidth regulation for multicore real-time systems
- Mixed-criticality systems and execution time budgeting (budget enforcement, mode switches)
- Time-predictable processor architectures (PRET, patmos, time-randomized caches)
- Hardware trace and on-target timing instrumentation (ARM ETM, Intel PT)
- Execution time monitoring and runtime verification for safety functions
- Real-time memory allocation and deterministic data structures
- End-to-end latency analysis for sensor-to-actuator chains
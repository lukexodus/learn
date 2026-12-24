## Worst-Case Execution Time Analysis


### Overview

The **Worst-Case Execution Time (WCET)** of a program fragment, task, or interrupt handler is an upper bound on the time it needs to execute on a given hardware platform, for any admissible input and initial hardware state, when running without interference from other software activities (interference is handled separately by schedulability analysis). WCET is the parameter $C_i$ used by fixed-priority analyses such as Rate Monotonic and Deadline Monotonic response-time analysis, and by EDF demand analysis. If $C_i$ is underestimated, every downstream schedulability guarantee is unsound. If it is excessively overestimated, the system is over-provisioned.

| Term | Meaning |
| --- | --- |
| BCET | Best-case execution time (lower bound on execution time) |
| ACET | Average-case execution time (statistical mean over a workload) |
| Observed maximum (HWM) | Largest measured execution time, the high-water mark. It is not a safe bound in general. |
| WCET | Safe upper bound on execution time. The true worst case is the (usually unknown) maximum over all inputs and states. |
| WCET estimate | The bound computed by a tool or method. A **safe** estimate satisfies $\text{estimate}\ge\text{true WCET}$. |

The ordering for any program is:

$$\text{BCET estimate}\le\text{BCET}\le\text{ACET}\le\text{observed max}\le\text{true WCET}\le\text{WCET estimate}$$

The gap between the true WCET and the estimate is the **pessimism**. A good analysis is both safe and tight.

```mermaid
flowchart LR
    A["BCET estimate"] --> B["True BCET"]
    B --> C["ACET"]
    C --> D["Observed maximum (HWM)"]
    D --> E["True WCET"]
    E --> F["WCET estimate (safe bound)"]
    F --> G["Pessimism = estimate minus true WCET"]
```

**Relevance to Cyber-Physical Systems and Industry 4.0:** Motion-control loops, safety functions, automotive ECUs, avionics, and robotics controllers must meet timing guarantees that are often tied to certification (for example IEC 61508, ISO 26262, DO-178C). Their evidence of timing correctness rests on WCET bounds. Modern multicore and cache-heavy processors, and virtualized edge hardware, make bounding harder, and the acceptability of any method depends on the applicable standard and assurance level [Unverified: confirm requirements against the standard and certification authority].

### Why WCET Is Hard

#### Undecidability and the Need for Restrictions

Computing the exact WCET of an arbitrary program is undecidable, since it would solve the halting problem. Practical analysis therefore requires restrictions: bounded loops, no unbounded recursion, no dynamic code modification, and resolved indirect calls or jumps. Safety-critical coding standards (for example MISRA C) and real-time profiles of languages typically enforce such restrictions [Unverified: specific rule sets vary].

#### Sources of Variability

Execution time depends on two groups of factors:

1. **Software factors:** the input data, which control path is taken, loop iteration counts, data-dependent instruction latencies, and compiler optimizations.
2. **Hardware factors:** pipeline state, caches (instruction and data), branch predictors, translation lookaside buffers (TLB), memory-controller state, bus contention, DMA, and clock or power management.

Because hardware state at the start of a run is also variable, the same path can take different times. Hardware features designed to improve average performance usually widen the gap between ACET and WCET.

#### Timing Anomalies

A **timing anomaly** occurs when a local speed-up (such as a cache hit instead of a miss) leads to a longer global execution time. Anomalies break the intuitive assumption that taking the locally worst case at every step yields the global worst case. A hardware platform in which the local worst case always gives the global worst case is called **free of timing anomalies** (or compositional, in the stronger sense of allowing component-wise analysis). Examples of effects that can cause anomalies include out-of-order scheduling with multiple functional units and certain branch-prediction and prefetching interactions. Platforms with anomalies need analyses that follow multiple hardware states in parallel, which raises complexity and often pessimism. Anomalies in specific commercial processors are documented in the literature, but behavior for a given core must be checked against its documentation and the analysis tool's supported-hardware list [Unverified].

#### Composing Bounds Is Not Free

The WCET of a sequence is not necessarily the sum of the WCETs of its parts, because hardware state (for example cache contents) carries across boundaries. Summing independently derived bounds is often safe but pessimistic, since the worst cases of the parts may be mutually exclusive. It is unsafe if hardware effects (such as timing anomalies or cache state carried across a boundary) were not accounted for in the individual bounds [Inference].

### Analysis Approaches

| Approach | Basic idea | Safety | Typical use |
| --- | --- | --- | --- |
| Static analysis | Analyze code and a hardware model without running it | Safe if the model is sound | Safety-critical code on predictable processors |
| Measurement-based | Run and time the code, then add a margin | Not guaranteed safe | Soft or firm real-time, or as a validation aid |
| Hybrid (measurement + structural analysis) | Measure small code blocks on the target, then combine them using the program structure | Safe only under stated assumptions | Complex hardware where a full model is unavailable |
| Probabilistic (measurement-based probabilistic timing analysis, MBPTA, and static probabilistic) | Estimate an exceedance probability distribution | Safe only if the statistical assumptions hold | Randomized hardware or software, certification arguments with a probability target |

#### Static Analysis

A typical static WCET toolchain has the following phases:

1. **Control-flow reconstruction:** Decode the binary or object code and build the control-flow graph (CFG) with basic blocks and edges. Indirect jumps (switch tables, function pointers) must be resolved or annotated.
2. **Value and loop-bound analysis:** Determine loop bounds, infeasible paths, and the memory addresses accessed by each instruction. Abstract interpretation is commonly used. Manual annotations supply what cannot be derived automatically.
3. **Microarchitectural analysis:** Model the pipeline, caches, branch predictor, and memory system, and compute an upper bound on the execution time of each basic block (or block in context).
4. **Path analysis:** Combine block times with the CFG structure and flow constraints to find the longest feasible path.

```mermaid
flowchart TD
    A["Executable or object code"] --> B["Control-flow reconstruction (CFG)"]
    B --> C["Value analysis and loop-bound analysis"]
    C --> D["Microarchitectural analysis: pipeline, cache, branch predictor"]
    D --> E["Block execution-time bounds"]
    E --> F["Path analysis: IPET or tree-based"]
    G["Flow facts and annotations"] --> C
    G --> F
    H["Hardware model"] --> D
    F --> I["WCET bound and worst-case path"]
```

Static analysis works at the machine-code level, because compiler optimizations change the structure of the code. Analyzing source code alone requires a model of the compiler and is generally less accurate [Inference].

#### Measurement-Based Analysis

The program is executed with a test suite while execution times are recorded using timers, trace hardware, or instrumentation. The observed maximum is used, often increased by a safety factor (for example 20%). This approach is simple, but:

- The measured maximum can be arbitrarily far below the true WCET if the worst-case path or the worst-case hardware state was not exercised.
- A fixed safety factor is not justified analytically [Inference: any specific margin is an engineering heuristic].
- Instrumentation can change timing, so non-intrusive trace or cycle counters are preferred.

Measurement is nevertheless widely used in industry, and is appropriate where deadline misses are tolerable, or as a cross-check of static results (a static bound lower than an observed time indicates an error in the model, the annotations, or the measurement setup).

#### Hybrid Analysis

Hybrid methods measure the execution time of code segments (often basic blocks or small subpaths) on the real hardware, then use a structural model (such as the CFG with IPET) to compute the longest combination. Hybrid tools do not require a detailed hardware model, but their bounds are only as safe as the assumption that each segment's worst-case time was observed in all relevant contexts. Safety arguments therefore need an argument for coverage of the hardware states [Unverified: assurance depends on the tool and the argument].

#### Probabilistic Approaches

Instead of one number, probabilistic methods give a distribution of execution times and an exceedance function $P(T>t)$. **Measurement-Based Probabilistic Timing Analysis (MBPTA)** applies **extreme value theory (EVT)** to a sample of measurements to fit a tail distribution (typically a Gumbel or generalized extreme-value family), and estimates a **probabilistic WCET (pWCET)**: the execution time that is exceeded with probability below a chosen threshold such as $10^{-9}$ per activation.

For a Gumbel tail with location $\mu$ and scale $\beta$:

$$P(T\le t)=\exp\!\left(-e^{-(t-\mu)/\beta}\right),\qquad t_p=\mu-\beta\ln\!\big(-\ln(1-p)\big)$$

where $t_p$ is the time exceeded with probability $p$.

Requirements for valid use include independent and identically distributed (i.i.d.) measurements, which in practice require time-randomized hardware or software (for example random cache replacement or randomized memory layouts), and statistical tests of i.i.d. and tail fit. Applying EVT to measurements from deterministic hardware without ensuring that the worst-case conditions are represented does not give a safe bound [Inference]. Probabilistic claims need an accepted correspondence with the system's safety target, which is a certification matter [Unverified].

#### Comparison

| Aspect | Static | Measurement-based | Hybrid | Probabilistic |
| --- | --- | --- | --- | --- |
| Safety guarantee | Yes, if model and annotations are sound | No | Conditional | Conditional on statistical assumptions |
| Needs hardware model | Yes | No | Partial | No |
| Tightness | Can be pessimistic on complex hardware | Optimistic (may underestimate) | Moderate | Depends on the sample and the tail fit |
| Effort | Tool and annotation effort | Test-suite effort | Both | Hardware randomization and statistics |
| Scales to modern multicore | Difficult | Easy to apply, hard to justify | Moderate | Research and niche use |

### Program Structure and Path Analysis

#### Control-Flow Graph and Basic Blocks

A **basic block** is a straight-line instruction sequence with one entry and one exit. The CFG has basic blocks as nodes and possible transfers of control as edges. Let $c_i$ be the (bounded) worst-case time of block $i$ and $x_i$ the number of times block $i$ executes on a path.

#### Tree-Based (Structural) Method

For structured programs, the WCET of a composite construct is computed bottom-up in the syntax tree:

$$\text{WCET}(S_1;S_2)=\text{WCET}(S_1)+\text{WCET}(S_2)$$



$$\text{WCET}(\text{if }c\text{ then }S_1\text{ else }S_2)=\text{WCET}(c)+\max\big(\text{WCET}(S_1),\text{WCET}(S_2)\big)$$



$$\text{WCET}(\text{loop with bound }N)=N\cdot\big(\text{WCET}(\text{cond})+\text{WCET}(\text{body})\big)+\text{WCET}(\text{cond})$$

This is simple and fast, but it cannot express dependencies between distant branches (infeasible paths), and it assumes that a block has a context-independent time.

#### Implicit Path Enumeration Technique (IPET)

IPET formulates the longest-path search as an **integer linear program (ILP)**. With block times $c_i$ and execution counts $x_i$, and edge counts $y_{ij}$ for the edge from block $i$ to $j$:

$$\text{WCET}=\max\sum_{i}c_i\,x_i$$

subject to:

- **Structural constraints:** for every block $i$, the flow in equals the flow out:



  $$x_i=\sum_{j}y_{ji}=\sum_{k}y_{ik}$$
- **Entry constraint:** the entry block executes once, $x_{\text{entry}}=1$.
- **Loop bounds:** for a loop with header $h$ and bound $N$ per entry, the execution count of the header is limited relative to the entry edges $E_{\text{in}}$:



  $$x_h\le(N+1)\sum_{e\in E_{\text{in}}}y_e$$

  (when the header is executed once more than the body to evaluate the exit condition).
- **Infeasible-path constraints:** relations between execution counts, such as $x_a+x_b\le1$ for two mutually exclusive blocks.

Solving the ILP gives the bound and the execution counts of the worst-case path. The ILP can be solved efficiently in practice for typical program sizes [Unverified: complexity depends on the number of constraints and structure].

**Example**

Consider this function with a loop bounded by 10 iterations and a conditional in its body:

```plaintext
 1: s = 0                      // block A  (cost 2)
 2: for (i = 0; i < 10; i++)   // block H  (loop test, cost 1)
 3:     if (x[i] > 0)          // block C  (cost 2)
 4:         s += f(x[i])       // block T  (cost 20)
 5:     else
 6:         s -= 1             // block E  (cost 3)
 7: return s                   // block R  (cost 1)
```

Costs are in cycles and are assumed to be safe upper bounds on each block.

Flow constraints: $x_A=1$, $x_H=11$ (ten body iterations plus the final failing test), $x_C=10$, $x_T+x_E=x_C=10$, $x_R=1$. The objective is

$$\text{WCET}=2x_A+1x_H+2x_C+20x_T+3x_E+1x_R$$

The ILP maximizes by assigning all ten iterations to the expensive branch, $x_T=10$, $x_E=0$:

$$\text{WCET}=2+11+20+200+0+1=234\ \text{cycles}$$

If the application guarantees that the condition $x[i]>0$ holds in at most 3 of the 10 iterations (a flow fact from the specification), then adding the constraint $x_T\le3$ gives $x_T=3$, $x_E=7$:

$$\text{WCET}=2+11+20+60+21+1=115\ \text{cycles}$$

Such a flow fact must be justified, because an incorrect annotation makes the bound unsafe. The numbers are hand-computed with illustrative per-block costs, and they do not represent a real processor.

#### Loop Bounds, Recursion, and Indirect Calls

- **Loop bounds** can be derived automatically for simple counting loops, but data-dependent loops need annotations or code restructuring (for example adding an explicit maximum-iteration guard).
- **Recursion** needs a maximum depth, or should be avoided in real-time code.
- **Indirect calls and computed jumps** need a list of possible targets. Missing targets are a common source of an unsafe analysis.
- **Triangular loops** (inner bound depends on the outer index) need relational bounds. Using the maximum of the inner bound for every outer iteration is safe but pessimistic. For example, a loop with $\sum_{i=0}^{n-1}i=n(n-1)/2$ iterations is overestimated as $n^2$ if bounded naively [Inference: pessimism factor roughly 2 for large $n$].

#### Context Sensitivity

The time of a block can differ by call site or iteration (for example, the first iteration of a loop suffers cache misses while later ones hit). Analyses that distinguish contexts (such as "first iteration" and "other iterations", or call strings) give tighter results at higher computational cost.

### Microarchitectural Analysis

#### Pipelines

In-order pipelines with simple stalls are modeled by a state machine. For a block, the analysis computes the cycles from entry to exit starting from a set of possible pipeline states. Out-of-order and superscalar pipelines have large state spaces, and timing anomalies mean that the analysis must follow all possible schedules, which costs precision [Inference].

#### Caches

A cache hit takes a few cycles and a miss takes tens to hundreds. Cache analysis classifies each memory access as:

| Classification | Meaning |
| --- | --- |
| Always Hit (AH) | Hit in every execution |
| Always Miss (AM) | Miss in every execution |
| First Miss (FM) | Miss on the first access in a loop, hits afterwards |
| Not Classified (NC) | Cannot be determined, treated as a miss (worst case) |

**Abstract interpretation** of LRU caches uses two analyses: a **must** analysis (which blocks are definitely in the cache, giving AH) and a **may** analysis (which blocks may be in the cache, giving AM for blocks not in it). A **persistence** analysis gives FM classification for loop-resident data. LRU is the most analyzable replacement policy. Policies such as FIFO, pseudo-LRU, and random are harder to analyze and tend to give less precise results, which is one reason certification-oriented platforms often prefer LRU or cache locking [Unverified: depends on the platform and tool].

A conservative treatment for a loop that fits entirely in the instruction cache is that the first iteration pays the miss penalty for each cache line, with later iterations hitting. For a loop body of $L$ cache lines executed $N$ times with miss penalty $M$ and hit time $H$ per line:

$$T_{\text{fetch}}\le L\cdot M+(N-1)\cdot L\cdot H$$

**Example**

A loop body occupies $L=8$ cache lines, executes $N=100$ times, with $M=40$ cycles per miss and $H=1$ cycle per hit:

$$T_{\text{fetch}}\le8\cdot40+99\cdot8\cdot1=320+792=1112\ \text{cycles}$$

If a cache analysis could only classify the lines as Not Classified, the bound would be $100\cdot8\cdot40=32000$ cycles, which is a factor of 28.8 larger. The difference shows why precise cache analysis matters. All values are hand-computed and idealized, because they assume that the loop fits in the cache without conflicts.

**Cache locking and scratchpad memory.** Locking selected lines (or using a software-managed scratchpad memory) removes the hit/miss uncertainty for those regions, making the analysis simple and tight at the cost of less flexible average performance. Static or dynamic locking strategies exist [Unverified: availability depends on the processor].

**Data caches** are harder than instruction caches because data addresses depend on values (pointers, array indices). Value analysis must bound the address ranges. Unresolved addresses (for example from pointer-chasing data structures) can force a miss assumption or destroy must-information for the whole cache.

#### Branch Prediction

A misprediction costs a pipeline-flush penalty. Static analyses either assume every branch is mispredicted (safe, pessimistic) or model the predictor state, which is possible for simple predictors and difficult for complex history-based predictors.

#### Memory System

DRAM latency depends on row-buffer state and refresh. Refresh and open-row policies introduce variability, and bounding them requires a model of the memory controller. Predictable DRAM controllers and designs with constant-latency access exist in research and some embedded products [Unverified].

#### Predictable Hardware

Hardware that favors WCET analyzability typically has:

- in-order pipelines with limited speculation,
- cache replacement policies with good analyzability (LRU) or no cache, plus scratchpad memories,
- time-deterministic memory accesses and buses (TDMA arbitration),
- no or well-bounded prefetching and out-of-order effects.

Such platforms are common in avionics and automotive safety microcontrollers, whereas high-performance application processors are used in less-critical contexts or with isolation mechanisms [Inference: general trend, product-specific].

### Multicore and Shared-Resource Interference

On multicore processors, tasks on different cores interfere through shared last-level cache, memory controller, interconnect, and peripherals. A task's execution time then depends on the behavior of other cores. Approaches include:

- **Isolation by design:** cache partitioning (way-based or page-coloring), memory bandwidth regulation, and core pinning. This keeps the single-core analysis largely valid at the cost of reduced resource utilization.
- **Interference-aware bounds:** The WCET is computed in isolation, then increased by a worst-case interference term from a bounded number of competing accesses. For $n_{\text{acc}}$ accesses to a shared memory with a worst-case per-access delay $\delta$ caused by contention from $m$ other cores, a simple (pessimistic) bound is



  $$\text{WCET}_{\text{multi}}\le\text{WCET}_{\text{iso}}+n_{\text{acc}}\cdot\delta(m)$$

  where $\delta(m)$ depends on the arbitration. For round-robin arbitration with equal-length requests of duration $t_{\text{req}}$, one worst-case estimate is $\delta(m)=m\cdot t_{\text{req}}$ [Inference: depends on the arbiter, not valid for all hardware].
- **Time-division multiple access (TDMA) arbitration:** gives a constant bound independent of other cores' behavior, if the schedule is known.
- **Time-triggered execution models** such as the PREM (Predictable Execution Model) split tasks into a memory phase and a compute phase so that memory accesses can be scheduled without contention [Unverified: requires code restructuring and platform support].

Authorities guiding certification of multicore systems (for example the Certification Authorities Software Team position paper CAST-32A for avionics) emphasize interference identification and mitigation, and the exact requirements should be taken from the current documents [Unverified].

### Measurement Techniques

| Technique | Description | Caveats |
| --- | --- | --- |
| Cycle counters (for example the ARM DWT cycle counter, x86 TSC) | Read a hardware counter before and after the code | Overhead of the read, counter wrap-around, frequency scaling, out-of-order reordering around the read |
| GPIO toggling with an oscilloscope or logic analyzer | Set a pin high at entry and low at exit | External equipment, low overhead, limited number of measured paths |
| Hardware trace (for example ETM, Nexus, Intel PT) | Non-intrusive recording of the instruction stream with timestamps | Needs a trace probe, trace bandwidth limits can cause gaps |
| RTOS trace tools | Record context switches and events | Measures response time, not isolated execution time, unless interference is subtracted |
| Instrumentation | Insert timing code | Perturbs timing and the cache state |

Good practice for measurement-based WCET evidence:

1. Measure on the **target hardware** with the production compiler settings and a representative clock and memory configuration.
2. **Disable or control** sources of variation that are not present in deployment, and enable those that are (caches, interrupts, DMA). Document the configuration.
3. Cover the **worst-case paths** with directed tests, and initialize the hardware to adverse states (for example flushing caches, loading contending cores) [Inference: heuristic approach to push measurements toward worst-case behavior].
4. Use **structural coverage** (for example statement, branch, and MC/DC for high-assurance software) to show that all paths were exercised, while remembering that path coverage does not imply hardware-state coverage.
5. Record the **maximum and the distribution**, not only the average.
6. Treat the observed maximum plus margin as an **estimate** with stated limitations, not as a safe bound, unless supported by an argument.

#### Python: Measurement Harness and EVT-Based Estimate

This script times a callable (a stand-in for a task), then fits a Gumbel distribution to block maxima. It is a teaching example and illustrates the method. Running it on a general-purpose operating system does not give a safe WCET.

```python
import math
import statistics
import time

def measure(fn, n):
    """Return n execution-time samples (seconds) of fn()."""
    out = []
    for _ in range(n):
        t0 = time.perf_counter_ns()
        fn()
        t1 = time.perf_counter_ns()
        out.append((t1 - t0) * 1e-9)
    return out

def block_maxima(samples, block):
    return [max(samples[i:i + block]) for i in range(0, len(samples) - block + 1, block)]

def fit_gumbel_moments(maxima):
    """Method-of-moments fit: beta = s*sqrt(6)/pi, mu = mean - gamma*beta."""
    gamma = 0.5772156649015329
    m = statistics.mean(maxima)
    s = statistics.pstdev(maxima)
    beta = s * math.sqrt(6.0) / math.pi
    mu = m - gamma * beta
    return mu, beta

def pwcet(mu, beta, p_block):
    """Value exceeded with probability p_block per block of runs."""
    return mu - beta * math.log(-math.log(1.0 - p_block))

if __name__ == "__main__":
    def workload():
        s = 0
        for i in range(20000):
            s += i * i
        return s

    samples = measure(workload, 5000)
    hwm = max(samples)
    maxima = block_maxima(samples, 50)
    mu, beta = fit_gumbel_moments(maxima)
    print(f"observed max (HWM): {hwm * 1e6:.1f} us")
    print(f"Gumbel fit: mu={mu * 1e6:.1f} us, beta={beta * 1e6:.2f} us")
    print(f"p=1e-6 per block of 50 runs: {pwcet(mu, beta, 1e-6) * 1e6:.1f} us")
```

The printed numbers vary by machine and run [Unverified]. A rigorous MBPTA workflow also checks independence and identical distribution (for example with a Wald-Wolfowitz runs test and a two-sample Kolmogorov-Smirnov test), checks the tail fit (for example with an exponential-tail test on the peaks over a threshold), and requires hardware or software that randomizes timing. A fit on deterministic data from a general-purpose machine does not justify the resulting probability.

#### C: Cycle-Counter Timing on ARM Cortex-M (DWT)

```c
#include <stdint.h>

/* Cortex-M3/M4/M7 debug registers. Availability varies by device. */
#define DEMCR       (*(volatile uint32_t *)0xE000EDFCu)
#define DWT_CTRL    (*(volatile uint32_t *)0xE0001000u)
#define DWT_CYCCNT  (*(volatile uint32_t *)0xE0001004u)
#define DEMCR_TRCENA        (1u << 24)
#define DWT_CTRL_CYCCNTENA  (1u << 0)

static inline void cycle_counter_init(void) {
    DEMCR     |= DEMCR_TRCENA;
    DWT_CYCCNT = 0;
    DWT_CTRL  |= DWT_CTRL_CYCCNTENA;
}

typedef struct {
    uint32_t max_cycles;
    uint32_t min_cycles;
    uint32_t count;
} timing_stats_t;

void timing_stats_init(timing_stats_t *s) {
    s->max_cycles = 0u;
    s->min_cycles = 0xFFFFFFFFu;
    s->count = 0u;
}

/* Measure one execution; unsigned subtraction handles counter wrap-around
   for intervals shorter than 2^32 cycles. */
uint32_t measure_once(void (*fn)(void), timing_stats_t *s) {
    uint32_t t0 = DWT_CYCCNT;
    fn();
    uint32_t dt = DWT_CYCCNT - t0;
    if (dt > s->max_cycles) s->max_cycles = dt;
    if (dt < s->min_cycles) s->min_cycles = dt;
    s->count++;
    return dt;
}
```

Convert cycles to time as $t=\text{cycles}/f_{\text{cpu}}$. Interrupts can inflate a measurement, so either disable them around the measured region (if that matches deployment) or account for them separately. Pipeline reordering around the counter reads can be limited with barrier instructions (such as `DSB` and `ISB`), at the cost of a small overhead [Unverified: depends on the core].

#### Python: IPET with an ILP Solver

The following script reproduces the earlier IPET example using SciPy's `linprog` with integrality constraints. It requires SciPy 1.9 or later for `integrality` support [Unverified: check the installed version].

```python
import numpy as np
from scipy.optimize import linprog

# Variables: x_A, x_H, x_C, x_T, x_E, x_R
cost = np.array([2, 1, 2, 20, 3, 1], dtype=float)
c = -cost                     # linprog minimizes, so negate to maximize

A_eq = np.array([
    [1, 0, 0, 0, 0, 0],       # x_A = 1
    [0, 1, 0, 0, 0, 0],       # x_H = 11 (10 iterations + final test)
    [0, 0, 1, 0, 0, 0],       # x_C = 10
    [0, 0, -1, 1, 1, 0],      # x_T + x_E = x_C
    [0, 0, 0, 0, 0, 1],       # x_R = 1
], dtype=float)
b_eq = np.array([1, 11, 10, 0, 1], dtype=float)

def solve(extra_A=None, extra_b=None):
    res = linprog(
        c, A_eq=A_eq, b_eq=b_eq,
        A_ub=extra_A, b_ub=extra_b,
        bounds=[(0, None)] * 6,
        integrality=np.ones(6),
    )
    return -res.fun, res.x

if __name__ == "__main__":
    wcet, x = solve()
    print("without flow fact:", wcet, x)            # expected 234
    # flow fact: the 'then' branch executes at most 3 times
    wcet2, x2 = solve(np.array([[0, 0, 0, 1, 0, 0]], dtype=float), np.array([3.0]))
    print("with x_T <= 3    :", wcet2, x2)          # expected 115
```

Expected results from the hand analysis are 234 and 115 cycles. Run the script to confirm [Unverified: exact printed formatting varies].

### Tool Landscape

| Tool or approach | Type | Notes |
| --- | --- | --- |
| aiT (AbsInt) | Static, commercial | Abstract-interpretation-based, supports several embedded processor families, and has been used in avionics and automotive projects |
| RapiTime (Rapita) | Hybrid, commercial | Combines on-target measurement and structural analysis |
| Chronos | Static, research | Open-source, used in teaching and research |
| OTAWA | Static framework, research | Modular toolkit for building WCET analyses |
| SWEET | Static, research | Flow analysis and WCET tools from academic work |
| Platform vendor tools and trace probes | Measurement | Used with ETM, Nexus, or Lauterbach-style trace tooling |
| Open-source RTOS trace tools | Measurement | Trace of scheduling events and execution intervals |

Tool names, processor support, and licensing change over time. Confirm current availability, supported processors, and qualification status (for example for use in a DO-178C or ISO 26262 context) with the vendor [Unverified].

### Integrating WCET into Schedulability Analysis

Once a bound is available, it is used in the response-time recurrence. For task $i$, with higher-priority set $hp(i)$:

$$R_i=C_i+B_i+\sum_{j\in hp(i)}\left\lceil\frac{R_i}{T_j}\right\rceil C_j$$

where $C_i$ is the WCET bound. Typical adjustments to $C_i$:

- **Kernel and context-switch overhead:** $C_i'=C_i+2C_{cs}$ [Inference: single entry and exit per job].
- **Interrupt interference:** treat interrupt handlers as highest-priority sporadic tasks with their own WCETs.
- **Cache-related preemption delay (CRPD):** a preempting task may evict cache lines used by the preempted one, so a reload cost is added to the response time. A bound has the form



  $$R_i=C_i+B_i+\sum_{j\in hp(i)}\left\lceil\frac{R_i}{T_j}\right\rceil\big(C_j+\gamma_{i,j}\big)$$

  where $\gamma_{i,j}$ is the CRPD incurred per preemption by $j$ on tasks up to $i$. Computing $\gamma_{i,j}$ uses the useful cache blocks (UCB) of the preempted task and the evicting cache blocks (ECB) of the preempting task. Several formulations exist [Unverified: confirm the chosen formulation].
- **Multicore interference:** add the contention term from the interference-aware bound above, or use partitioning.

**Example**

Two tasks run on a single core: $\tau_1$ ($C_1=2$ ms, $T_1=10$ ms) with higher priority and $\tau_2$ ($C_2=4$ ms, $T_2=20$ ms, $D_2=20$ ms) with lower priority. The context-switch cost is $C_{cs}=0.05$ ms and the CRPD per preemption by $\tau_1$ is $\gamma=0.3$ ms. Inflating $C_i'=C_i+2C_{cs}$ gives $C_1'=2.1$ ms and $C_2'=4.1$ ms.

$$R_2=4.1+\left\lceil\frac{R_2}{10}\right\rceil(2.1+0.3)$$

Start with $R^{(0)}=4.1$: $R^{(1)}=4.1+1\cdot2.4=6.5$. Then $R^{(2)}=4.1+\lceil0.65\rceil\cdot2.4=6.5$. Converged: $R_2=6.5\le20$ ms. Schedulable with a margin of $13.5$ ms.

If WCET was underestimated by a factor of 3 (that is, the true $C_2=12$ ms, so $C_2'=12.1$ ms), then $R_2=12.1+\lceil R_2/10\rceil\cdot2.4$ gives $R^{(1)}=14.5$, $R^{(2)}=12.1+2\cdot2.4=16.9$, $R^{(3)}=12.1+2\cdot2.4=16.9$ and the task remains schedulable ($16.9\le20$). With $C_2=16$ ms the analysis would show a miss ($R_2=16.1+\lceil R_2/10\rceil\cdot2.4>20$ after convergence, since $R=16.1+4.8=20.9>20$). This shows that schedulability conclusions are sensitive to $C_i$. All values are hand-computed.

### Reducing WCET and Improving Analyzability

**Code-level guidelines:**

- Use loops with static bounds, and avoid data-dependent loop termination. Where the data bound exists, add an explicit guard.
- Avoid recursion, dynamic memory allocation at run time, function pointers where possible, and unbounded library calls.
- Make control flow data-independent where feasible (for example, single-path programming, which converts conditionals into predicated or arithmetic forms so that every execution takes the same path and the same time). It trades average performance for a tight bound [Inference: cost depends on the algorithm].
- Place critical code and data in scratchpad or tightly coupled memory, and use cache locking when available.
- Avoid floating-point operations with data-dependent latency on hardware where division, square root, or denormals vary in time [Unverified: depends on the FPU].
- Use compiler options consistently in analysis and deployment, and re-analyze after any compiler, library, or linker change, since code layout and optimization change timing.
- Keep functions small and well-structured to simplify annotation and review.

**System-level practices:**

- Disable or constrain dynamic frequency scaling, turbo modes, and power-saving states in critical sections, or analyze at the worst-case frequency.
- Separate time-critical from non-critical work with cores, partitions, or hypervisor time windows.
- Use the same hardware configuration (cache enabled or disabled, memory wait states, bus load) in the analysis and in the deployed system.

### WCET Analysis Workflow

```mermaid
flowchart TD
    A["Define the analysis unit: task, ISR, or function"] --> B["Fix the target hardware, compiler, and build configuration"]
    B --> C{"Hardware analyzable with a static model?"}
    C -- "Yes" --> D["Static analysis: CFG, value, cache, pipeline, IPET"]
    C -- "No" --> E["Hybrid or measurement-based analysis"]
    D --> F["Add annotations and justify each flow fact"]
    E --> G["Design tests for worst-case paths and states"]
    F --> H["WCET bound"]
    G --> H
    H --> I["Cross-check: static bound versus observed maximum"]
    I --> J{"Observed maximum above bound?"}
    J -- "Yes" --> K["Investigate model, annotations, or measurement setup"]
    K --> B
    J -- "No" --> L["Add overheads: kernel, interrupts, CRPD, interference"]
    L --> M["Feed C_i into schedulability analysis"]
    M --> N["Monitor execution times in operation and re-analyze after changes"]
```

### Practical Considerations in CPS and Industry 4.0

- **Certification context:** Standards such as DO-178C and ISO 26262 require evidence of timing behavior at higher integrity levels. The acceptable methods and tool-qualification requirements depend on the standard, the integrity level, and the certification authority [Unverified: consult the applicable standard].
- **Platform selection:** The processor choice largely determines how hard timing analysis is. Predictable microcontrollers with deterministic memory are simpler to analyze than application processors with complex caches, speculation, and shared memory.
- **Mixed-criticality consolidation:** Edge gateways and industrial PCs often host both control and non-real-time workloads. Use real-time kernels, core isolation, cache and bandwidth partitioning, and hypervisor scheduling guarantees, and verify that interference bounds hold in the deployed configuration.
- **Software updates and over-the-air changes:** Any change to code, compiler, library, or configuration can invalidate previous bounds. Include a timing re-validation step (for example in the continuous-integration pipeline) with regression tests that record the observed maximum execution time and compare it with the analyzed bound.
- **Runtime monitoring:** Execution-time monitors can enforce a budget $C_i$ and trigger a defined degradation action on overrun. Monitoring protects the other tasks from an overrunning one, but does not by itself prove the budget is sufficient.
- **Digital twins and simulation:** Timing simulation on a cycle-accurate or virtual platform can support early estimation, but accuracy relative to real silicon needs validation [Unverified].
- **Machine-learning components:** The execution time of neural-network inference can depend on input data (for example through early exits, sparse operations, or data-dependent memory access) and on accelerator and memory behavior. Time-predictable inference needs fixed-structure execution and a platform whose timing is analyzable [Inference: emerging area, practice varies].
- **Documentation:** Record the version of tools, hardware configuration, annotations with justification, test cases, and open assumptions, since the WCET argument is a safety-case artifact.

### Common Pitfalls

- Using the observed maximum, or the average plus a small margin, as if it were a safe WCET.
- Forgetting that hardware state (cache contents, pipeline, branch predictor) at the start of a run can be adverse, so a warm-cache measurement is optimistic.
- Measuring with a different compiler configuration, memory map, or clock frequency than the deployed one.
- Wrong or unjustified loop bounds and flow facts, which make a static bound unsafe.
- Missing indirect-call targets or interrupt-handler interference.
- Summing component WCETs from analyses that assumed different hardware states, or ignoring timing anomalies.
- Ignoring cache-related preemption delay, context-switch cost, and kernel overhead in the schedulability analysis.
- Ignoring interference from other cores, DMA, or peripherals on shared memory.
- Applying EVT to non-i.i.d. or deterministic measurements and quoting a tiny exceedance probability.
- Not re-analyzing after software, compiler, or hardware configuration changes.
- Reading cycle counters with insufficient attention to overhead, wrap-around, or instruction reordering.
- Treating a very pessimistic bound as harmless, when it can make the system unschedulable on paper or force over-provisioning.

**Key Points**

- WCET is a safe upper bound on the execution time of code in isolation. It is the input $C_i$ to schedulability analysis, and the ordering BCET $\le$ ACET $\le$ observed maximum $\le$ true WCET $\le$ estimate holds for a safe method.
- Exact WCET is undecidable in general, so analysis depends on bounded loops, resolved indirect control flow, and justified annotations.
- Static analysis (CFG reconstruction, value analysis, cache and pipeline analysis, IPET with $\max\sum c_ix_i$) can give safe bounds, provided the hardware model is sound. Measurement-based methods are practical but not safe by themselves. Hybrid and probabilistic methods rely on explicit assumptions.
- Caches, pipelines, branch predictors, and memory systems are the main source of pessimism, and timing anomalies and shared-resource interference on multicore make analysis harder.
- Predictable hardware, cache locking or scratchpads, partitioning, and single-path coding styles improve analyzability.
- WCET must be combined with kernel overhead, interrupts, cache-related preemption delay, and interference before it is used in schedulability tests, and must be re-validated after every relevant change.

**Conclusion**

WCET analysis connects program behavior and hardware timing to the scheduling guarantees on which cyber-physical systems depend. Static analysis offers safety if the hardware can be modeled, measurement offers practicality but requires careful justification, and hybrid and probabilistic techniques fill the gap under stated assumptions. For modern multicore and high-performance processors the dominant challenge is bounding interference and hardware-state effects, which is often addressed through partitioning, predictable platform choices, and conservative margins. The figures in this reference are illustrative and hand-computed, and any real system needs tool-based analysis, measurement on the target, and review against the applicable safety standards.

**References**

- Wilhelm, R. et al., "The Worst-Case Execution-Time Problem: Overview of Methods and Survey of Tools," ACM Transactions on Embedded Computing Systems, 2008.
- Li, Y.-T.S. and Malik, S., "Performance Analysis of Embedded Software Using Implicit Path Enumeration," DAC / IEEE Transactions on CAD, 1995 to 1997.
- Theiling, H., Ferdinand, C. and Wilhelm, R., "Fast and Precise WCET Prediction by Separated Cache and Path Analyses," Real-Time Systems, 2000.
- Ferdinand, C. and Wilhelm, R., "Efficient and Precise Cache Behavior Prediction for Real-Time Systems," Real-Time Systems, 1999.
- Lundqvist, T. and Stenström, P., "Timing Anomalies in Dynamically Scheduled Microprocessors," RTSS, 1999.
- Reineke, J. et al., "A Definition and Classification of Timing Anomalies," WCET Workshop, 2006.
- Puschner, P. and Burns, A., "Writing Temporally Predictable Code," WORDS, 2002.
- Cucu-Grosjean, L. et al., "Measurement-Based Probabilistic Timing Analysis for Multi-Path Programs," ECRTS, 2012.
- Altmeyer, S., Davis, R.I. and Maiza, C., "Improved Cache Related Pre-emption Delay Aware Response Time Analysis for Fixed Priority Pre-emptive Systems," Real-Time Systems, 2012.
- Pellizzoni, R. et al., "A Predictable Execution Model for COTS-Based Embedded Systems," RTAS, 2011.
- Kirner, R. and Puschner, P., "Obstacles in Worst-Case Execution Time Analysis," ISORC, 2008.

[Unverified] Bibliographic details are given from recall and were not re-checked against the sources. Confirm titles, years, and venues before citing, and verify tool capabilities, hardware claims, and standards requirements against current vendor documentation and the applicable standards.

**Related Topics**

- Abstract interpretation for cache and value analysis
- Cache-related preemption delay (CRPD) analysis
- Measurement-based probabilistic timing analysis (MBPTA) and extreme value theory
- Multicore interference analysis and memory-bandwidth regulation
- Predictable execution models (PREM) and time-triggered architectures
- Time-predictable processor design (PRET machines, scratchpad-based cores)
- Mixed-criticality scheduling and execution-time budget enforcement
- Single-path programming and timing-predictable coding rules
- Timing analysis and certification (DO-178C, ISO 26262, IEC 61508)
- Response-time analysis with blocking, jitter, and overheads
- Time-predictable machine-learning inference on embedded accelerators
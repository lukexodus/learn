## Worst Case Execution Time Analysis


### Overview

The **worst-case execution time (WCET)** of a piece of code is the longest time it can take to execute on a specific hardware platform, over all possible inputs and all possible initial hardware states, when running uninterrupted. WCET is the input parameter $C_i$ to every schedulability test: response-time analysis, utilization bounds, and demand-bound analysis are only as trustworthy as the WCET values they consume.

WCET is a property of a **program plus a platform**, not of the program alone. The same binary has different WCETs on different processors, at different clock frequencies, with different cache configurations, and with different memory wait states.

Three quantities are commonly confused:

| Quantity | Meaning |
| --- | --- |
| **BCET** | Best-case execution time, the shortest possible time |
| **ACET** | Average-case execution time, useful for throughput but irrelevant for hard guarantees |
| **WCET** | Worst-case execution time, the true maximum (an unknown, generally uncomputable exact value) |
| **Observed maximum (high-water mark)** | The largest time seen in measurement, which is a **lower bound** of the true WCET |
| **WCET estimate / bound** | A value computed or derived to be $\ge$ the true WCET (safe) |

$$\text{BCET} \le \text{ACET} \le \text{observed max} \le \text{WCET} \le \text{WCET bound}$$

A **safe** WCET bound never underestimates the true WCET. A **tight** bound is close to it. The engineering goal is a bound that is both safe and tight enough that the system is still schedulable.

In robotics and automation, WCET analysis matters for the code that closes loops on physical processes: current and velocity controllers, state estimators, safety monitors, sensor drivers, and interrupt handlers.

**Key Points**

- WCET is the foundation of schedulability analysis. An optimistic WCET invalidates every downstream guarantee.
- The true WCET of nontrivial code is not exactly computable in general (it reduces to the halting problem without loop bounds), so practical methods produce **bounds** under stated assumptions.
- Modern hardware features (caches, pipelines, branch prediction, out-of-order execution, multicore memory sharing) make the *hardware state* a dominant source of timing variation, often more than the software path.
- Main approaches: **static analysis**, **measurement-based**, **hybrid**, and **probabilistic (pWCET)**. Each has different assurance levels and limitations.
- Design for analyzability: bounded loops, no recursion, no dynamic allocation, simple control flow, and predictable platforms.
- A measured maximum is an observation, not a proof. Attach a documented margin and the measurement conditions to any measured value.

### Why Execution Time Varies

Execution time depends on both the software path and the hardware state.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" role="img">
<title>Execution Time Distribution and WCET Bounds (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Execution Time Distribution and WCET Bounds (svg_diagram)</text>
<line x1="60" y1="240" x2="780" y2="240" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="240" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="420" y="278" text-anchor="middle" font-family="sans-serif" font-size="12">execution time</text>
<text x="30" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" transform="rotate(-90 30 150)">frequency</text>
<path d="M 100 240 C 160 240 180 90 260 80 C 340 70 360 200 440 225 C 520 238 600 239 680 240" fill="#bee3f8" stroke="#2b6cb0" stroke-width="2" />
<line x1="100" y1="240" x2="100" y2="60" stroke="#2f855a" stroke-width="2" stroke-dasharray="5" />
<text x="100" y="52" text-anchor="middle" font-family="sans-serif" font-size="11">BCET</text>
<line x1="260" y1="240" x2="260" y2="60" stroke="#805ad5" stroke-width="2" stroke-dasharray="5" />
<text x="260" y="52" text-anchor="middle" font-family="sans-serif" font-size="11">ACET</text>
<line x1="470" y1="240" x2="470" y2="60" stroke="#b7791f" stroke-width="2" stroke-dasharray="5" />
<text x="470" y="52" text-anchor="middle" font-family="sans-serif" font-size="11">observed max</text>
<line x1="560" y1="240" x2="560" y2="60" stroke="#c53030" stroke-width="2" stroke-dasharray="5" />
<text x="560" y="52" text-anchor="middle" font-family="sans-serif" font-size="11">true WCET</text>
<line x1="680" y1="240" x2="680" y2="60" stroke="#333" stroke-width="2" stroke-dasharray="5" />
<text x="680" y="52" text-anchor="middle" font-family="sans-serif" font-size="11">safe WCET bound</text>
<text x="620" y="150" text-anchor="middle" font-family="sans-serif" font-size="11">pessimism</text>
<line x1="560" y1="160" x2="680" y2="160" stroke="#333" stroke-width="1.5" />
</svg>

#### Software Sources

| Source | Description |
| --- | --- |
| **Input-dependent control flow** | Different branches, loop iteration counts, and data-dependent operations |
| **Data-dependent instruction latency** | Division, floating-point operations on some cores, denormal numbers |
| **Algorithm complexity** | Sorting, searching, iterative solvers with data-dependent convergence |
| **Library and OS calls** | Allocation, locking, system calls with variable duration |
| **Compiler effects** | Optimization level, inlining, and code layout change timing |

#### Hardware Sources

| Source | Effect | Notes |
| --- | --- | --- |
| **Instruction cache / data cache** | Hit versus miss can differ by an order of magnitude | Cache state depends on history and on preempting tasks |
| **Pipeline hazards and stalls** | Data, control, and structural hazards | Deep pipelines amplify cost |
| **Branch prediction** | Misprediction flushes the pipeline | State depends on execution history |
| **Out-of-order and speculative execution** | Timing depends on overlap of instructions | Produces *timing anomalies* (see below) |
| **Memory system** | Bus arbitration, DRAM refresh, row-buffer state, wait states | Shared by multiple masters (DMA, other cores) |
| **Flash wait states / prefetch** | Instruction fetch from flash can stall on microcontrollers | Depends on clock speed and accelerator configuration |
| **Interrupts and DMA** | Steal cycles and evict cache lines | Should be modeled separately |
| **Power management** | Frequency scaling, low-power wake-up latency | Fix frequency for hard real-time work |
| **Multicore interference** | Shared last-level cache and memory bus contention | Often the largest source of variation on application processors |

#### Timing Anomalies

A **timing anomaly** occurs when a locally faster event (for example a cache hit) leads to a *globally slower* execution. Analysis that assumes "the locally worst case yields the globally worst case" can then be unsafe. Processors with out-of-order execution and dynamic scheduling can exhibit anomalies. Simple in-order processors with timing-compositional behavior (Arm Cortex-M0 through M4 class cores are commonly cited as relatively predictable [Inference: verify per vendor documentation and configuration]) are much easier to analyze.

### Approaches to WCET Determination

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 260" width="820" height="260" role="img">
<title>WCET Analysis Approaches (svg_diagram)</title>
<rect x="0" y="0" width="820" height="260" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">WCET Analysis Approaches (svg_diagram)</text>
<rect x="20" y="45" width="180" height="180" rx="8" fill="#eef6ff" stroke="#2b6cb0" stroke-width="2" />
<text x="110" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Static analysis</text>
<text x="110" y="95" text-anchor="middle" font-family="sans-serif" font-size="11">Control-flow graph</text>
<text x="110" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">Hardware model</text>
<text x="110" y="135" text-anchor="middle" font-family="sans-serif" font-size="11">Path (IPET) analysis</text>
<text x="110" y="165" text-anchor="middle" font-family="sans-serif" font-size="11">Safe upper bound</text>
<text x="110" y="185" text-anchor="middle" font-family="sans-serif" font-size="11">Can be pessimistic</text>
<rect x="215" y="45" width="180" height="180" rx="8" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="305" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Measurement-based</text>
<text x="305" y="95" text-anchor="middle" font-family="sans-serif" font-size="11">Run on real target</text>
<text x="305" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">Stress inputs</text>
<text x="305" y="135" text-anchor="middle" font-family="sans-serif" font-size="11">High-water mark + margin</text>
<text x="305" y="165" text-anchor="middle" font-family="sans-serif" font-size="11">Realistic, simple</text>
<text x="305" y="185" text-anchor="middle" font-family="sans-serif" font-size="11">Not a proof</text>
<rect x="410" y="45" width="180" height="180" rx="8" fill="#fff7e6" stroke="#b7791f" stroke-width="2" />
<text x="500" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Hybrid</text>
<text x="500" y="95" text-anchor="middle" font-family="sans-serif" font-size="11">Measure basic blocks</text>
<text x="500" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">Combine structurally</text>
<text x="500" y="135" text-anchor="middle" font-family="sans-serif" font-size="11">on the CFG</text>
<text x="500" y="165" text-anchor="middle" font-family="sans-serif" font-size="11">Balances effort</text>
<text x="500" y="185" text-anchor="middle" font-family="sans-serif" font-size="11">Coverage-dependent</text>
<rect x="605" y="45" width="195" height="180" rx="8" fill="#faf5ff" stroke="#805ad5" stroke-width="2" />
<text x="702" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Probabilistic (pWCET)</text>
<text x="702" y="95" text-anchor="middle" font-family="sans-serif" font-size="11">Extreme value theory</text>
<text x="702" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">Exceedance probability</text>
<text x="702" y="135" text-anchor="middle" font-family="sans-serif" font-size="11">from measurements</text>
<text x="702" y="165" text-anchor="middle" font-family="sans-serif" font-size="11">Quantifies risk</text>
<text x="702" y="185" text-anchor="middle" font-family="sans-serif" font-size="11">Assumptions must hold</text>
</svg>

| Approach | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| **Static analysis** | Analyze the machine code's control flow and a processor timing model without running it | Safe (if the model is correct), input-independent, no test coverage needed | Requires an accurate hardware model; annotation effort; pessimism on complex processors |
| **Measurement-based** | Execute on the target with stress inputs and record maximum | Reflects real hardware; easy to start | Cannot show the worst case was observed; sensitive to initial state and inputs |
| **Hybrid (measurement plus structure)** | Measure execution time of small code segments and combine using the program structure | Less hardware modeling than static; more coverage than end-to-end measurement | Composition can be optimistic if hardware state effects across blocks are ignored |
| **Probabilistic (pWCET)** | Fit measurements to an extreme-value distribution to estimate the probability of exceeding a time | Expresses risk; suits randomized or time-randomized hardware | Statistical independence and stationarity assumptions must be justified |
| **Simulation** | Run on a cycle-accurate simulator or emulator | Full observability; can explore states | Model fidelity limits validity; slow |

### Static WCET Analysis

Static analysis typically proceeds through these phases, following the classical tool architecture.

```mermaid
flowchart TD
    A[Executable binary and flow annotations] --> B[Control-flow reconstruction: build CFG]
    B --> C[Value analysis: loop bounds, infeasible paths, addresses]
    C --> D[Micro-architectural analysis: cache, pipeline, branch prediction]
    D --> E[Timing per basic block in context]
    E --> F[Path analysis: IPET as an integer linear program]
    F --> G[WCET bound and worst-case path report]
```

#### 1. Control-Flow Reconstruction

The analyzer decodes the binary to recover the **control-flow graph (CFG)**: basic blocks and edges. Difficulties include indirect jumps, function pointers, computed calls, and switch tables. Analysis is performed on the **binary** rather than the source, since the compiler determines the actual instruction sequence and layout.

#### 2. Flow Facts and Loop Bounds

Every loop must have a finite iteration bound, or the WCET is unbounded. Bounds come from:

- **Automatic value analysis** (interval analysis, abstract interpretation) when the bound is derivable from constants.
- **Manual annotations** for input-dependent bounds (for example "this loop runs at most 16 times because the buffer has 16 entries").
- **Infeasible-path annotations** (for example "branch A and branch B are mutually exclusive").

Annotations are **assumptions**, and an incorrect annotation silently invalidates the result. Treat them as verifiable requirements, and test them with assertions or runtime checks in debug builds.

#### 3. Micro-Architectural Analysis

The tool models the processor and classifies each memory access and instruction:

- **Cache analysis** via abstract interpretation with *must*, *may*, and *persistence* analyses, classifying accesses as **always hit**, **always miss**, **first miss**, or **not classified** (treated as a miss for safety).
- **Pipeline analysis** determines block timing given overlap of instructions.
- **Branch predictor and bus/memory models**, where supported.

#### 4. Path Analysis: IPET

**Implicit Path Enumeration Technique (IPET)** formulates the longest path as an integer linear program without enumerating paths. Let $x_b$ be the execution count of basic block $b$, $t_b$ its worst-case time, and $d_e$ the count of edge $e$.

$$\text{WCET} = \max \sum_{b \in B} t_b \, x_b$$

subject to structural constraints (flow conservation) and flow constraints (loop bounds):

$$x_b = \sum_{e \in \text{in}(b)} d_e = \sum_{e \in \text{out}(b)} d_e, \qquad x_{\text{entry}} = 1$$



$$x_{\text{loop body}} \le N_{\max} \cdot x_{\text{loop entry}}$$

**Example: IPET on a Small Function**

```c
int filter(const int *in, int n)      /* n <= 8 by annotation */
{
    int acc = 0;                      /* block A: 3 cycles                    */
    for (int i = 0; i < n; i++) {     /* block H (loop header): 2 cycles      */
        if (in[i] > 0)                /* block C (condition): 2 cycles        */
            acc += in[i] * 3;         /* block P (then): 6 cycles             */
        else
            acc -= in[i];             /* block N (else): 3 cycles             */
    }
    return acc;                       /* block R: 2 cycles                    */
}
```

Take $x_A = 1$, $x_R = 1$, $x_H \le 9$ (header executes $n+1$ times), $x_C \le 8$, and $x_P + x_N = x_C$. The maximum picks the costlier branch for every iteration:

$$\text{WCET} = 3(1) + 2(9) + 2(8) + 6(8) + 2(1) = 3 + 18 + 16 + 48 + 2 = 87 \text{ cycles}$$

At a 100 MHz core clock, 87 cycles corresponds to $0.87\ \mu\text{s}$. The cycle costs here are illustrative, not measured from a real processor.

**Solving IPET with an ILP solver (Python, PuLP)**

```python
import pulp

# Illustrative per-block costs in cycles
cost = {"A": 3, "H": 2, "C": 2, "P": 6, "N": 3, "R": 2}

prob = pulp.LpProblem("wcet_ipet", pulp.LpMaximize)
x = {b: pulp.LpVariable(f"x_{b}", lowBound=0, cat="Integer") for b in cost}

prob += pulp.lpSum(cost[b] * x[b] for b in cost)        # objective: maximize total time

N = 8                                                    # loop bound from annotation
prob += x["A"] == 1
prob += x["R"] == 1
prob += x["H"] == N + 1                                  # header runs n+1 times
prob += x["C"] == N                                      # body runs n times
prob += x["P"] + x["N"] == x["C"]                        # each iteration takes one branch

prob.solve(pulp.PULP_CBC_CMD(msg=False))
print("WCET (cycles):", int(pulp.value(prob.objective)))
print({b: int(x[b].value()) for b in cost})
```

**Output**



```
WCET (cycles): 87
{'A': 1, 'H': 9, 'C': 8, 'P': 8, 'N': 0, 'R': 1}
```

The solver selects the "then" branch for all eight iterations because it has the larger cost.

#### Compositional Timing and Context

Naively summing worst-case block times ignores that a cache miss in one block may cause hits in the next. Analyzers treat blocks **in context** (call strings, loop-iteration contexts such as first iteration versus later iterations) to reduce pessimism. A safe and simple approach for a **timing-compositional** processor is to sum the per-block worst cases directly. For non-compositional processors, this is unsafe because of timing anomalies.

#### Commercial and Research Static Tools

| Tool | Notes |
| --- | --- |
| **aiT (AbsInt)** | Commercial static analyzer for many embedded processors, used in avionics and automotive |
| **Bound-T** | Static analyzer for selected targets [Unverified: current availability and supported targets] |
| **Chronos** | Research tool for WCET analysis on simulated processor models |
| **OTAWA** | Open-source framework for WCET analysis with plug-in processor models |
| **SWEET** | Research tool focusing on flow analysis |
| **Platin / T-CREST toolchain** | WCET analysis for the Patmos time-predictable processor |

Supported processors, compilers, and versions vary widely between tools, so confirm the target and toolchain support before committing to a tool.

### Measurement-Based WCET Analysis

Measurement-based approaches run the code on the real target or a cycle-accurate model.

#### Procedure

1. **Define the measured unit**: a function, a task body, an ISR, or the whole control step.
2. **Fix the platform configuration**: clock frequency, wait states, cache enable state, compiler flags, peripheral configuration. Record these.
3. **Construct stress inputs**: inputs that drive worst-case paths (maximum loop counts, worst-case branches, denormal floats, maximum message sizes).
4. **Control hardware state**: run with cold caches or invalidated caches for the worst case, or lock caches to remove variability.
5. **Add worst-case interference**: interrupts, DMA traffic, and other cores generating memory load.
6. **Measure many runs**, record the distribution and the maximum.
7. **Add a margin** and document the reasoning.

#### Measurement Techniques

| Technique | Overhead | Resolution | Notes |
| --- | --- | --- | --- |
| **GPIO toggle plus logic analyzer or oscilloscope** | Very low | Tens of ns | Most trustworthy for task-level timing; independent of the CPU clock |
| **Cycle counter** (Arm DWT `CYCCNT`, RISC-V `mcycle`, x86 TSC) | Low | 1 cycle | Precise; handle counter overflow and reading overhead |
| **Hardware timer** | Low | Timer clock | Good for microcontrollers |
| **Trace hardware** (ETM, ITM, Nexus, Lauterbach) | Low to none | Cycle-accurate | Non-intrusive; requires a debug probe with trace support |
| **Software tracing** (Tracealyzer, SystemView, ftrace) | Moderate | Microseconds | Shows preemptions, useful for response time rather than pure execution time |
| **Instrumentation in code** | Can perturb timing | Varies | Overhead must be measured and subtracted or included |

**Example: Cycle-Accurate Measurement on Arm Cortex-M (C)**

```c
#include <stdint.h>

/* Cortex-M3/M4/M7 DWT cycle counter registers */
#define DEMCR       (*(volatile uint32_t *)0xE000EDFC)
#define DWT_CTRL    (*(volatile uint32_t *)0xE0001000)
#define DWT_CYCCNT  (*(volatile uint32_t *)0xE0001004)
#define DEMCR_TRCENA        (1u << 24)
#define DWT_CTRL_CYCCNTENA  (1u << 0)

static inline void cyccnt_init(void)
{
    DEMCR    |= DEMCR_TRCENA;
    DWT_CYCCNT = 0;
    DWT_CTRL |= DWT_CTRL_CYCCNTENA;
}

typedef struct {
    uint32_t max_cycles;
    uint32_t min_cycles;
    uint64_t total_cycles;
    uint32_t samples;
} exec_stats_t;

static exec_stats_t stats = { 0, UINT32_MAX, 0, 0 };

extern void control_step(void);

void measured_control_step(void)
{
    uint32_t t0 = DWT_CYCCNT;
    control_step();
    uint32_t dt = DWT_CYCCNT - t0;        /* unsigned subtraction handles wrap-around once */

    if (dt > stats.max_cycles) stats.max_cycles = dt;
    if (dt < stats.min_cycles) stats.min_cycles = dt;
    stats.total_cycles += dt;
    stats.samples++;
}
```

The DWT cycle counter is not present on every Cortex-M core (for example, it is absent on Cortex-M0 and M0+), and access may need to be unlocked on some parts [Unverified: check the specific device reference manual]. Interrupts that fire during the measurement inflate `dt`, so either disable interrupts around the measured region (when that is representative) or account for ISR time separately.

**Example: Latency Measurement on Linux with `clock_gettime` (C)**

```c
#include <time.h>
#include <stdint.h>
#include <stdio.h>

static inline int64_t ns_diff(const struct timespec *a, const struct timespec *b)
{
    return (int64_t)(b->tv_sec - a->tv_sec) * 1000000000LL + (b->tv_nsec - a->tv_nsec);
}

int64_t measure_once(void (*fn)(void))
{
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC_RAW, &t0);
    fn();
    clock_gettime(CLOCK_MONOTONIC_RAW, &t1);
    return ns_diff(&t0, &t1);
}
```

On general-purpose Linux, measured execution time includes scheduler preemption, interrupts, and page faults. Use `SCHED_FIFO`, CPU isolation, `mlockall`, and pre-faulted memory, and use `CLOCK_THREAD_CPUTIME_ID` when the goal is CPU time rather than elapsed time.

#### Limitations and Mitigations

| Limitation | Consequence | Mitigation |
| --- | --- | --- |
| **Path coverage** | The worst-case path may not be exercised | Structural coverage measurement, targeted test generation, static path analysis to identify worst paths |
| **Initial hardware state** | Cache and predictor state may not be the worst | Start from flushed caches; lock caches; randomize state; run interference workloads |
| **Rare events** | Unlikely combinations not observed | Long-duration runs, fault injection, statistical extrapolation (pWCET) |
| **Measurement perturbation** | Probe effect changes timing | Prefer non-intrusive trace or GPIO; quantify overhead |
| **Environment drift** | Frequency, temperature, firmware update change timing | Fix configuration; re-measure after any change |

#### Adding a Margin

A **safety margin** converts the observed maximum into a bound to be used as $C_i$. The margin depends on how thorough the measurement was and how severe a miss is:

$$C_i = (1 + \mu)\, C_i^{\text{obs,max}}$$

Values of $\mu$ between 0.2 and 0.5 are commonly discussed for lower-assurance contexts, and standards such as DO-178C or IEC 61508 push toward analytical evidence rather than pure margins [Inference: the appropriate margin is a project-specific engineering and safety decision, not a universal constant].

### Hybrid Measurement-Based Analysis

Hybrid methods instrument the code, measure execution times of small **program segments** (basic blocks or sub-paths) under many test runs, keep the *maximum per segment*, and then compute the longest path through the CFG using those per-segment maxima, typically via IPET.

Advantages: worst-case segments observed in different runs can be combined even if no single run exercised them together, which reduces the coverage burden compared with end-to-end measurement. Risk: the combination may be **optimistic** if the timing of a segment depends on preceding history (cache and predictor state) that was never combined with the worst context during measurement. Tools such as RapiTime (Rapita Systems) and VectorCAST-based timing analysis follow this approach [Unverified: verify current product capabilities].

### Probabilistic WCET (pWCET) Analysis

Rather than a single number, **pWCET** produces a distribution: for each execution time $x$, the probability $P(X > x)$ that a run exceeds it. It is typically derived with **Extreme Value Theory (EVT)**.

#### Method Overview

1. Collect many independent execution-time measurements.
2. Extract extremes, using **block maxima** (maximum per block of $m$ samples) or **peaks over threshold (POT)**.
3. Fit an extreme-value distribution: the Gumbel or generalized extreme value (GEV) family for block maxima, or the generalized Pareto distribution (GPD) for POT.
4. Extrapolate the **exceedance curve** to a target probability per activation, such as $10^{-9}$ or $10^{-12}$.

The generalized extreme value distribution has cumulative distribution

$$G(x) = \exp\left\{-\left[1 + \xi\left(\frac{x-\mu}{\sigma}\right)\right]^{-1/\xi}\right\}, \qquad 1 + \xi\frac{x-\mu}{\sigma} > 0$$

with location $\mu$, scale $\sigma$, and shape $\xi$. The case $\xi \to 0$ gives the Gumbel distribution.

#### Preconditions

EVT applies only if the measurements behave as **independent and identically distributed (i.i.d.)** random variables (or satisfy weaker conditions for extreme values). Deterministic hardware with history-dependent state (a deterministic cache, for example) can violate independence, so pWCET is most naturally justified on **time-randomized architectures** (random cache replacement, randomized bus arbitration), which have been proposed in research [Inference]. Statistical tests for independence (Wald-Wolfowitz runs test), identical distribution (Kolmogorov-Smirnov test), and convergence checks are part of the standard workflow.

**Example: Simple pWCET Estimate with a Generalized Pareto Fit (Python)**

```python
import numpy as np
from scipy.stats import genpareto

def pwcet_pot(samples, threshold_quantile=0.95, target_exceedance=1e-9):
    """
    Peaks-over-threshold estimate.
    samples: 1-D array of execution times.
    Returns the execution time exceeded with probability target_exceedance
    per run, under the fitted model.
    """
    x = np.asarray(samples, dtype=float)
    u = np.quantile(x, threshold_quantile)          # threshold
    excess = x[x > u] - u
    if excess.size < 50:
        raise ValueError("Too few exceedances for a reliable fit")

    xi, loc, sigma = genpareto.fit(excess, floc=0.0)   # shape xi, scale sigma
    p_u = excess.size / x.size                          # P(X > u)

    # P(X > x) = p_u * (1 + xi*(x-u)/sigma)^(-1/xi)  =>  solve for x
    if abs(xi) < 1e-9:
        x_target = u - sigma * np.log(target_exceedance / p_u)
    else:
        x_target = u + (sigma / xi) * ((target_exceedance / p_u) ** (-xi) - 1.0)
    return x_target, dict(threshold=u, xi=xi, sigma=sigma, p_u=p_u)

# Usage with synthetic data for demonstration only
rng = np.random.default_rng(0)
data = 100 + rng.gamma(shape=2.0, scale=3.0, size=200000)
est, params = pwcet_pot(data)
print(f"pWCET @1e-9 per run: {est:.1f} us  (observed max {data.max():.1f} us)")
```

The example uses synthetic data purely to demonstrate the mechanics. On real data, the quality of the fit, the stability of the estimate with respect to the threshold, and the i.i.d. tests must all be checked, and an extrapolation to $10^{-9}$ from a few hundred thousand samples carries significant statistical uncertainty.

### Loop Bounds, Recursion, and Analyzable Code

WCET analysis fails or becomes very pessimistic when code has unbounded or data-dependent structure. Write hard real-time code so that a bound is evident.

#### Guidelines

- **Bounded loops**: use constant or `#define`-bounded iteration counts, and put the bound in the loop condition.
- **No recursion**, or recursion with a proven small depth bound.
- **No dynamic memory allocation** in time-critical paths (the allocator's time is data-dependent and may be unbounded). Use static or pool allocation.
- **Avoid function pointers and indirect calls** where possible, or provide the complete target set.
- **Avoid data-dependent early exits** that hide the worst case from testing without helping the bound.
- **Prefer fixed-size, statically dimensioned data structures.**
- **Be careful with floating point**: on a core without a hardware FPU, software floating-point routines have variable timing, and denormal numbers can be slow on some hardware. Prefer fixed-point or flush denormals where supported.
- **Avoid unbounded polling**: any wait on hardware should have a timeout with a defined error path.
- **Limit the use of `libm` and library calls** whose timing is not documented.

**Example: Bounded Versus Unbounded Design**

```c
/* Hard to analyze: bound depends on data and may not terminate */
float newton_sqrt_bad(float x)
{
    float g = x;
    while (fabsf(g * g - x) > 1e-6f)     /* iteration count is data-dependent */
        g = 0.5f * (g + x / g);
    return g;
}

/* Analyzable: fixed iteration count chosen from accuracy analysis */
#define SQRT_ITERS 6
float newton_sqrt_bounded(float x)
{
    if (x <= 0.0f) return 0.0f;
    float g = (x > 1.0f) ? x * 0.5f : 1.0f;
    for (int i = 0; i < SQRT_ITERS; i++) /* WCET = SQRT_ITERS * cost of one step */
        g = 0.5f * (g + x / g);
    return g;
}
```

The bounded version has a WCET proportional to a compile-time constant, and the number of iterations is chosen through numerical analysis of the input range (a design decision that must be verified, since an insufficient count degrades accuracy).

**Example: Making a Timeout Explicit**

```c
#include <stdint.h>
#include <stdbool.h>

extern uint32_t timer_now_us(void);
extern bool     spi_ready(void);

bool wait_spi_ready(uint32_t timeout_us)
{
    uint32_t t0 = timer_now_us();
    while (!spi_ready()) {
        if ((uint32_t)(timer_now_us() - t0) > timeout_us)
            return false;               /* bounded wait, caller handles failure */
    }
    return true;
}
```

### Hardware Effects and Platform Choice

Selecting a **time-predictable platform** reduces the analysis burden more than any tool.

| Platform feature | Effect on analyzability | Recommendation for hard real time |
| --- | --- | --- |
| **No cache, tightly coupled memory (TCM/SRAM)** | Fixed access latency | Excellent: place critical code and data in TCM or on-chip SRAM |
| **Instruction/data cache** | History-dependent latency | Lock critical lines, use cache partitioning, or disable if necessary; include miss penalties in analysis |
| **Flash with prefetch or accelerator** | Wait-state variation | Run critical code from RAM or configure accelerator predictably |
| **In-order, short pipeline** | Compositional, few anomalies | Preferred |
| **Out-of-order, speculative** | Timing anomalies and high variation | Difficult; avoid for hard deadlines or rely on measurement with large margins |
| **Branch prediction** | History-dependent | Assume mispredictions or use analyzable predictors |
| **Multicore with shared memory** | Interference | Isolate, partition, regulate bandwidth |
| **Dynamic frequency and voltage scaling** | Time scales with frequency | Fix frequency during operation |
| **Hardware FPU (fixed latency)** | Predictable | Verify latency for divide and square root |
| **DMA and bus masters** | Cycle stealing | Model worst-case bus contention |
| **Time-predictable cores** (for example PRET machines, Patmos, XMOS xCORE) | Designed for analysis | Consider for new designs [Inference: ecosystem maturity varies] |

#### Cache-Related Techniques

- **Cache locking**: pin critical instructions or data in cache so their access time is constant.
- **Scratchpad memory**: software-managed on-chip memory with fixed latency.
- **Cache partitioning** (page coloring or hardware way partitioning such as Arm MPAM or Intel CAT, where available) to prevent cross-task and cross-core eviction.
- **Cold-cache assumption**: for a conservative bound, assume every first access misses, and cap the penalty by the cache size.

### Preemption and Interference: Cache-Related Preemption Delay

WCET is defined for uninterrupted execution. When a task is preempted, the preempting task may evict cache lines the first task needs, adding **cache-related preemption delay (CRPD)** on resumption. It is handled in schedulability analysis, not in the isolated WCET, using:

- **Useful cache blocks (UCB)**: blocks of the preempted task that will be reused after preemption.
- **Evicting cache blocks (ECB)**: blocks the preempting task may load.

$$\gamma_{i,j} \le \text{BRT} \cdot |UCB_i \cap ECB_j|$$

where $\gamma_{i,j}$ is the delay of one preemption of task $i$ by task $j$ and BRT is the block reload time. This delay is added to the interference term in response-time analysis. On processors without caches, CRPD is zero. **Context-switch cost** and **pipeline flush** on preemption are handled similarly, through inflated WCETs or an explicit overhead term.

### Multicore Interference

On multicore processors, tasks on other cores contend for shared resources: last-level cache, memory controller, interconnect, and I/O. A task's execution time then depends on its co-runners.

| Approach | Description |
| --- | --- |
| **Isolation** | Dedicate a core, and place hard tasks where interference is bounded or absent (a separate real-time core or MCU) |
| **Resource partitioning** | Cache coloring, memory-bank partitioning, bandwidth regulation (for example MemGuard-style mechanisms) |
| **Interference-aware WCET** | Measure or analyze WCET under worst-case co-runner stress, and inflate accordingly |
| **Analytical bounds** | Model the arbiter (for example round-robin bus arbitration) and bound stall cycles per access |
| **Single-core execution of hard tasks** | Simplest to certify |

For a round-robin bus shared by $m$ cores, with each memory access taking at most $\ell$ cycles, one access can be delayed by at most $(m-1)\ell$ cycles, so

$$C_i^{\text{multi}} \le C_i^{\text{isolated}} + N_i^{\text{acc}} \cdot (m-1)\,\ell$$

where $N_i^{\text{acc}}$ is the number of shared-memory accesses of the task. This bound is safe but pessimistic. The exact figures depend on the arbiter, and vendor documentation is required [Unverified: arbiter details differ across SoCs].

### WCET in the Wider Timing Analysis Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 200" width="820" height="200" role="img">
<title>From WCET to Schedulability Verdict (svg_diagram)</title>
<rect x="0" y="0" width="820" height="200" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">From WCET to Schedulability Verdict (svg_diagram)</text>
<rect x="15" y="60" width="140" height="80" rx="8" fill="#eef6ff" stroke="#2b6cb0" stroke-width="2" />
<text x="85" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Code + platform</text>
<text x="85" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">binary, clock, memory</text>
<rect x="185" y="60" width="140" height="80" rx="8" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="255" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">WCET analysis</text>
<text x="255" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">static / measured / hybrid</text>
<rect x="355" y="60" width="140" height="80" rx="8" fill="#fff7e6" stroke="#b7791f" stroke-width="2" />
<text x="425" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Adjust C</text>
<text x="425" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">margin, overheads, CRPD</text>
<rect x="525" y="60" width="140" height="80" rx="8" fill="#faf5ff" stroke="#805ad5" stroke-width="2" />
<text x="595" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Schedulability</text>
<text x="595" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">RTA / demand bound</text>
<rect x="695" y="60" width="110" height="80" rx="8" fill="#fff5f5" stroke="#c53030" stroke-width="2" />
<text x="750" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Verdict</text>
<text x="750" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">deadlines met?</text>
<line x1="155" y1="100" x2="185" y2="100" stroke="#333" stroke-width="2" />
<line x1="325" y1="100" x2="355" y2="100" stroke="#333" stroke-width="2" />
<line x1="495" y1="100" x2="525" y2="100" stroke="#333" stroke-width="2" />
<line x1="665" y1="100" x2="695" y2="100" stroke="#333" stroke-width="2" />
<text x="410" y="180" text-anchor="middle" font-family="sans-serif" font-size="11">Any change to code, compiler, clock, or memory map requires re-running the chain</text>
</svg>

The isolated WCET is adjusted before it becomes $C_i$ in schedulability analysis:

$$C_i' = C_i^{\text{WCET}} + 2\,\delta_{cs} + \text{(other per-job overheads)}$$

Blocking from shared resources, interrupt interference, and CRPD are handled separately in the response-time equation, not folded into WCET.

**Example: Effect of WCET Error on Schedulability**

A velocity loop has period $T = 2\ \text{ms}$, and a higher-priority current loop has $C = 0.05\ \text{ms}$, $T = 0.5\ \text{ms}$. Suppose the velocity loop's WCET is underestimated as $0.25\ \text{ms}$ while the truth is $1.8\ \text{ms}$.

Analysis with the wrong value:

$$R = 0.25 + \lceil R/0.5 \rceil (0.05) \Rightarrow R^{(0)}=0.25,\ R^{(1)} = 0.30,\ R^{(2)}=0.30 \ \text{(converged)}$$

Analysis with the true value:

$$R^{(0)} = 1.8,\ R^{(1)} = 1.8 + \lceil 1.8/0.5 \rceil (0.05) = 1.8 + 4(0.05) = 2.0,\ R^{(2)} = 1.8 + \lceil 2.0/0.5 \rceil (0.05) = 2.0$$

$R = 2.0\ \text{ms} = D$, so the task only *just* meets its deadline with zero slack, and any additional overhead causes a miss. A verdict of "0.30 ms response, ample slack" would have been badly wrong.

### Tool-Supported Workflow

A defensible WCET process combines methods and keeps results traceable.

```mermaid
flowchart TD
    A[Identify timing-critical code units] --> B[Restructure for analyzability: bounded loops, no dynamic allocation]
    B --> C[Fix platform configuration: clock, memory map, cache policy]
    C --> D{Assurance level}
    D -->|High: certification| E[Static analysis with annotations]
    D -->|Medium| F[Hybrid measurement with coverage]
    D -->|Lower| G[End-to-end measurement with margin]
    E --> H[Cross-check with measurements]
    F --> H
    G --> H
    H --> I{Observed max exceeds bound?}
    I -->|Yes| J[Model or annotation is wrong: fix and re-analyze]
    J --> C
    I -->|No| K[Record WCET, assumptions, tool versions, configuration]
    K --> L[Feed into schedulability analysis]
    L --> M[Automate re-analysis in CI on every change]
```

Key principle: **cross-validation**. A static bound below any measured value, or a measured value that keeps increasing during a long soak test, indicates a model or annotation error, and the analysis must be corrected before use.

### Automating WCET Regression in CI

Timing regressions occur silently when code, compiler, or configuration change. A simple automated gate compares current measurements with stored budgets.

```python
import json
import sys

def load(path):
    with open(path) as f:
        return json.load(f)

def check(budgets, measured, margin=0.0):
    failures = []
    for name, budget_us in budgets.items():
        m = measured.get(name)
        if m is None:
            failures.append(f"{name}: no measurement")
            continue
        limit = budget_us * (1.0 - margin)
        if m["max_us"] > limit:
            failures.append(
                f"{name}: observed max {m['max_us']:.2f} us exceeds budget "
                f"{limit:.2f} us (budget {budget_us:.2f} us)"
            )
    return failures

if __name__ == "__main__":
    budgets  = load("wcet_budgets.json")     # e.g. {"current_loop": 40, "velocity_loop": 250}
    measured = load("measured_timing.json")  # produced by the HIL test rig
    problems = check(budgets, measured, margin=0.10)
    if problems:
        print("WCET budget violations:")
        for p in problems:
            print("  -", p)
        sys.exit(1)
    print("All timing budgets satisfied.")
```

The budget file should record, for each unit, the analyzed WCET, the method that produced it, the compiler and configuration, and the date. A hardware-in-the-loop rig running representative worst-case inputs produces the measurements.

### Certification and Standards Context

| Standard | Relevance to WCET |
| --- | --- |
| **DO-178C / DO-333** | Avionics software, requires timing analysis evidence; static WCET tools are commonly used, with tool qualification considerations |
| **ISO 26262** | Automotive, expects timing analysis and freedom from interference for higher ASIL levels |
| **IEC 61508** | General functional safety, requires demonstrable timing behavior for safety functions |
| **EN 50128** | Railway software |
| **AUTOSAR timing extensions** | Model timing constraints and budgets in automotive architectures |
| **CAST-32A** (multicore avionics position paper) | Addresses multicore interference in certification [Unverified: superseded by later guidance in some jurisdictions] |

Compliance depends on the complete process, evidence, and tool qualification, not on the choice of a single technique. The acceptable level of assurance for a WCET bound is set by the applicable standard and the system's safety integrity level.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using the observed maximum as WCET with no margin | Underestimated bound, unsafe schedulability verdict | Add a documented margin; prefer analytical evidence for hard tasks |
| Measuring with warm caches only | Missing cold-cache worst case | Flush or lock caches; measure from cold state |
| Testing only typical inputs | Worst-case path not exercised | Stress inputs, structural coverage, static path analysis |
| Assuming average execution time is representative | Deadline misses in rare cases | Use WCET, never ACET, for hard tasks |
| Wrong loop-bound annotations | Silent invalid static result | Verify annotations with assertions and tests |
| Ignoring interrupts during measurement | Inflated or unattributed times | Measure ISRs separately and model them as tasks |
| Analyzing source instead of the binary | Compiler effects missed | Analyze the final binary with the production compiler flags |
| Forgetting frequency scaling or wait-state changes | WCET no longer valid after config change | Fix and record the configuration; re-analyze on change |
| Neglecting multicore interference | Underestimate when co-runners are active | Isolate cores, partition resources, measure under stress |
| Unbounded library calls (allocation, `printf`, locks) | Unbounded WCET | Avoid in critical paths or use bounded alternatives |
| Combining per-block maxima without context | Optimistic hybrid result | Include cache and predictor context; validate with end-to-end measurement |
| Applying EVT to non-i.i.d. data | Misleading pWCET | Run statistical tests; use suitable (randomized) hardware or justify assumptions |
| Not re-running after a compiler upgrade | Timing regression | Automate WCET checks in CI |
| Relying on a measurement with probe overhead | Perturbed results | Use non-intrusive trace or GPIO; subtract calibrated overhead |

Behavior of timing, tool results, and hardware effects varies by processor, toolchain version, and configuration, so all figures should be validated on the target platform.

**Conclusion**

WCET analysis produces the execution-time bounds on which every real-time guarantee is built. Because true worst-case execution time depends on program paths, input data, and hardware state, practical methods yield bounds rather than exact values: static analysis (control-flow reconstruction, value and micro-architectural analysis, and IPET path analysis) gives safe bounds at the cost of modeling effort and pessimism, measurement gives realistic values without proof, hybrid methods combine the two, and probabilistic methods quantify the risk of exceeding a bound. The most effective strategy combines analyzable code (bounded loops, no dynamic allocation), a time-predictable platform (tightly coupled memory, in-order cores, locked caches, isolated cores), a method matched to the required assurance level, cross-validation between analysis and measurement, and automated regression checks so the bound stays valid as the system evolves.

**Related Topics**

- Implicit Path Enumeration Technique (IPET) and integer linear programming for path analysis
- Abstract interpretation for cache and pipeline analysis
- Timing anomalies and timing-compositional processors
- Measurement-based and hybrid WCET tools (RapiTime, VectorCAST)
- Extreme Value Theory and probabilistic WCET
- Cache-related preemption delay (UCB/ECB analysis)
- Multicore interference analysis and memory bandwidth regulation
- Time-predictable architectures (PRET, Patmos, scratchpad memories)
- Response-time analysis and schedulability analysis using WCET inputs
- Flow analysis and loop-bound derivation
- Hardware tracing (ETM, ITM, Nexus) for non-intrusive timing measurement
- Certification and tool qualification for timing analysis (DO-178C, ISO 26262, IEC 61508)
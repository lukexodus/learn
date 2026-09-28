## Performance Profiling Under Real-Time Constraints


### Conceptual Overview

Performance profiling under real-time constraints addresses how to measure where a program spends time and resources when the system being profiled has hard or soft deadlines that must be preserved during the act of measurement itself. This differs fundamentally from profiling a general-purpose application, where the goal is typically to reduce *average* execution time or throughput: in a real-time control loop, a motion planner, or a sensor-fusion pipeline running at a fixed rate (e.g., 1kHz for a control loop, 30Hz for perception), the metric that matters most is **worst-case execution time (WCET)** and **deadline miss rate**, not average-case speed — a function that is fast on average but occasionally takes 10x longer can be a correctness bug in a real-time system even if it would be a minor performance footnote elsewhere.

**Key Points**

- A **real-time system** is defined by the presence of deadlines whose violation constitutes a failure, categorized as **hard real-time** (a missed deadline is a system failure, e.g., a motor control loop) or **soft real-time** (a missed deadline degrades quality but is not catastrophic, e.g., an occasional dropped video frame in a monitoring feed) — profiling priorities and acceptable overhead differ substantially between these categories.
- Profiling itself is not free: instrumentation, sampling, and data collection consume CPU cycles, memory bandwidth, and cache capacity, meaning the profiling method's own overhead can perturb the very timing behavior being measured — an instance of the observer effect familiar from embedded debugging, here applied to timing measurement specifically rather than execution halting.

### Profiling Methodologies: Sampling vs. Instrumentation vs. Tracing

```mermaid
flowchart TD
    A[Profiling approaches] --> B[Sampling profilers]
    A --> C[Instrumentation-based profilers]
    A --> D[Hardware tracing]
    B --> E[Periodically interrupt execution,<br/>record current instruction pointer/stack]
    C --> F[Inject timing code at function<br/>entry/exit points]
    D --> G[Dedicated hardware trace unit<br/>records execution with minimal CPU overhead]
    E --> H[Low overhead, statistical accuracy]
    F --> I[Higher overhead, exact per-call timing]
    G --> J[Near-zero overhead, requires<br/>specialized hardware support]
```

| Approach | Overhead | Precision | Real-time suitability |
| --- | --- | --- | --- |
| Sampling (e.g., `perf record`) | Low | Statistical, may miss rare short-lived spikes | Good for soft real-time, non-critical paths |
| Instrumentation (function-level timers) | Moderate-to-high | Exact, per-invocation | Risky for hard real-time; overhead itself can cause deadline misses |
| Hardware tracing (SWO, LTTng with kernel tracepoints, ARM CoreSight) | Very low | Exact, minimal perturbation | Preferred for hard real-time and WCET analysis |

**Key Points**

- The general principle is that profiling overhead should scale inversely with how timing-critical the code path is: exploratory profiling of non-critical initialization code can tolerate heavier instrumentation, while profiling an actual control loop's hot path should favor the lowest-overhead method available, ideally hardware-assisted tracing.

### Linux `perf` for Onboard Compute (Jetson, embedded Linux SBCs)

`perf` uses hardware performance counters and low-overhead sampling, making it a reasonable default for profiling ROS 2 nodes running under a full Linux OS on embedded compute:

```bash
perf record -F 1000 -g -p $(pgrep planning_node) -- sleep 30
perf report
```

```bash
perf stat -e cache-misses,cache-references,cycles,instructions ./planning_node
```

`perf stat`'s hardware-counter-based metrics (cache miss rate, instructions-per-cycle) are particularly relevant in robotics compute profiling because cache behavior often explains otherwise-mysterious latency spikes in an algorithm whose theoretical complexity hasn't changed — e.g., a planning algorithm whose working set has grown just past the L2 cache boundary can show a step-function latency increase unrelated to any logic change.

### LTTng: Low-Overhead Kernel and Userspace Tracing

**LTTng** (Linux Trace Toolkit: next generation) provides tracepoint-based tracing designed specifically for production-suitable, low-overhead operation, and has first-class integration with ROS 2 via **`ros2_tracing`** (the `tracetools` package), instrumenting key points in the ROS 2 middleware layer itself (message publish, callback dispatch, executor scheduling):

```bash
ros2 trace --session-name control_loop_analysis
# runs the system under trace
ros2 trace-analysis convert control_loop_analysis
```

**Key Points**

- Because `ros2_tracing` instruments the middleware layer directly rather than requiring manual instrumentation of every callback, it can reveal scheduling-level effects — how long a message sat in a queue before its callback executed, executor thread contention between callbacks — that are largely invisible to a `perf`-based profile focused purely on CPU time within a single function.
- LTTng's tracepoint mechanism is specifically engineered for very low per-event overhead (commonly cited on the order of tens to low hundreds of nanoseconds per tracepoint [Unverified — exact figures are hardware- and configuration-dependent]), which is what makes it viable to leave enabled in near-production configurations for ongoing performance monitoring, unlike heavier instrumentation approaches.

### Executor and Callback Scheduling Analysis (ROS 2-specific)

A distinctive real-time profiling concern in ROS 2 is that multiple callbacks (subscriptions, timers, services) within a single node commonly share one executor and, depending on configuration, one or more threads — meaning a slow callback can delay the execution of an unrelated but time-critical callback in the same node purely due to scheduling, a failure mode invisible to a profile of any individual callback function in isolation.

```mermaid
flowchart TD
    A[Timer callback: control loop, needs 1ms deadline] --> C{Single-threaded executor}
    B[Subscription callback: diagnostic logging, takes 15ms occasionally] --> C
    C --> D[If B executes just before A is due,<br/>A's deadline is missed<br/>purely due to scheduling, not A's own logic]
```

**Key Points**

- ROS 2's **callback groups** (mutually exclusive vs. reentrant) and choice of **multi-threaded executor** are the primary mechanisms for isolating a real-time-critical callback from contention with slower, non-critical callbacks — profiling scheduling behavior (via `ros2_tracing`) is what reveals whether this isolation is actually configured correctly, since a correctly-written fast callback can still miss its deadline purely due to executor-level contention with unrelated code.

### Statistical Characterization: Beyond Mean and Median

**Key Points**

- Real-time performance analysis should report and track **tail latency percentiles (p95, p99, p99.9) and maximum observed execution time**, not just mean or median — a control loop with a low mean latency but a fat tail (occasional far-outlier executions) can still violate hard deadlines regularly even while its average performance looks excellent on a dashboard that only surfaces the mean.
- **Jitter** (variance in execution time or in the interval between successive executions of a periodic task) is often as operationally significant as absolute execution time for control systems, since many control algorithms assume a roughly constant timestep; profiling should explicitly characterize jitter distribution, not only raw latency.

```mermaid
flowchart LR
    A[1000 control loop iterations] --> B[Mean: 0.8ms - looks fine]
    A --> C[p99: 0.95ms - still fine]
    A --> D[Max observed: 12ms - deadline violation]
    D --> E[A rare cache miss, page fault,<br/>or GC pause caused this outlier -<br/>invisible in mean/median reporting]
```

### Worst-Case Execution Time (WCET) Analysis

For hard real-time subsystems (particularly on bare-metal microcontrollers without an OS scheduler competing for CPU time), formal or semi-formal **WCET analysis** attempts to establish an upper bound on execution time through static analysis of all possible code paths, rather than relying solely on empirical measurement, which can only report the worst time *observed so far*, not a guaranteed bound.

**Key Points**

- Purely measurement-based ("dynamic") WCET estimation is common in practice but carries an inherent risk: an empirically observed maximum is only a lower bound on the true worst case, since a rare code path or cache-state combination that produces an even longer execution time may simply not have occurred yet during the measurement period.
- Static WCET analysis tools (used in aerospace/safety-critical contexts more often than typical commercial robotics, given their cost and the expertise required) analyze all possible control-flow paths and worst-case cache/pipeline behavior to produce a provable upper bound, at the cost of being significantly more conservative (and more effort-intensive to apply) than an empirical measurement. [Inference] Full static WCET analysis is comparatively rare in commercial robotics outside of the most safety-critical subsystems, given its cost relative to typical commercial development timelines, with empirical worst-case tracking over extended field operation serving as the more common practical substitute.

### Profiling Bare-Metal / RTOS Targets

On microcontroller-class targets without a full Linux OS, profiling options are more constrained:

- **SWO/ITM (Instrumentation Trace Macrocell)** on ARM Cortex-M parts can timestamp and export event markers with minimal CPU overhead, similar in spirit to LTTng tracepoints but implemented in dedicated hardware.
- **Cycle counters** (e.g., the ARM Cortex-M DWT `CYCCNT` register) provide a free-running hardware cycle count that can be sampled at function entry/exit with very low overhead, commonly used for lightweight manual instrumentation when a full tracing toolchain isn't available:

```c
uint32_t start = DWT->CYCCNT;
run_control_algorithm();
uint32_t elapsed_cycles = DWT->CYCCNT - start;
```

- **RTOS-aware trace tools** (e.g., Percepio Tracealyzer for FreeRTOS, Zephyr's built-in tracing subsystem) visualize task scheduling, priority inversions, and inter-task timing specifically in an RTOS context, analogous in purpose to `ros2_tracing`'s executor-level visibility but for RTOS task scheduling rather than ROS 2 callback scheduling.

### Common Pitfalls

- **Profiling a debug build and drawing conclusions about release timing**: unoptimized debug builds (`-O0`) can have dramatically different timing characteristics than the optimized release build actually deployed, making profiling results collected under `-O0` potentially misleading for real-time deadline analysis specifically — an `-Og` or release-equivalent optimization level is generally preferred for timing-relevant profiling, even if it costs some debuggability.
- **Reporting only mean/median latency**: as covered above, this can mask exactly the tail-latency deadline violations that matter most in a real-time context, giving a false impression of system health from an otherwise-accurate dashboard.
- **Instrumentation overhead exceeding the effect being measured**: adding heavyweight instrumentation (e.g., per-call heap-allocating logging) to a microsecond-scale hot path can introduce more overhead than the actual variation being investigated, leading to a profile that characterizes the instrumentation rather than the original system.
- **Ignoring executor/scheduler-level contention**: profiling a single callback function's internal execution time in isolation while missing that its effective deadline compliance depends on contention with other callbacks sharing the same executor thread — a correctly fast function can still be diagnosed as "fine" by a narrow profile while the system as a whole misses deadlines.
- **Treating empirical worst-case as a guaranteed bound**: relying on "the worst we've observed in testing" as if it were a proven upper bound, when in fact rare, untriggered code paths or cache-state combinations could produce a longer execution time under conditions not yet encountered during the observation period — particularly risky for subsystems where a deadline miss has safety consequences.
- **Thermal throttling confounding profiling results**: on SBC-class targets (Jetson, Raspberry Pi) sustained CPU load during extended profiling sessions can trigger thermal throttling that reduces clock speed mid-session, producing measured latency increases that reflect thermal management rather than the algorithm's own behavior — a frequently overlooked confound when comparing profiling runs taken at different session lengths or ambient temperatures.

**Related Topics**

- ROS 2 executor models and callback group configuration for real-time isolation
- Static WCET analysis tools and their application boundary in commercial vs. safety-certified robotics
- Priority inversion and priority inheritance in RTOS scheduling
- CPU isolation and real-time kernel patches (PREEMPT_RT) for Linux-based control systems
- Cache and memory hierarchy effects on real-time predictability
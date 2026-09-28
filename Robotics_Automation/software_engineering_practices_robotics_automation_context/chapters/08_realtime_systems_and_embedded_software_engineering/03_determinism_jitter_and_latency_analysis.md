## Determinism, Jitter, and Latency Analysis


### Overview

Determinism, jitter, and latency are the three quantities by which a real-time system's timing behavior is actually measured and validated, distinct from the scheduling theory (RMS, EDF, priority assignment) that predicts them analytically. Where scheduling theory establishes whether deadlines can be met in principle, latency and jitter analysis establishes whether a built system actually meets them in practice, under real hardware, real interrupts, and real contention.

### Defining the Terms

**Key Points**

- **Latency**: the elapsed time between a triggering event (interrupt, sensor sample ready, message arrival) and the corresponding response (ISR entry, task execution, actuator command issued). Always characterized as a distribution, not a single number — the relevant engineering quantity is the worst-case latency, not the average
- **Jitter**: the variation in latency (or in the period between successive occurrences of a periodic event) across repeated measurements. A control loop with high average performance but high jitter can still destabilize a controller, since many control algorithms assume a fixed sampling interval
- **Determinism**: the property that a system's worst-case latency is bounded and known in advance, regardless of runtime conditions — determinism is what makes a latency/jitter bound trustworthy rather than merely empirically observed under limited test conditions

```mermaid
flowchart LR
    A[Event occurs: t0] -->|Latency| B[Response begins: t1]
    B -->|Execution time| C[Response completes: t2]
    D["Jitter = variation in (t1 - t0) across repeated events"]
```

### Sources of Latency in an Embedded/RTOS Stack

```mermaid
flowchart TD
    A[Hardware event] --> B[Interrupt latency: masking, pending IRQ, ISR entry]
    B --> C[ISR execution: acknowledge + minimal processing]
    C --> D[Scheduler latency: context switch to woken task]
    D --> E[Task execution: application logic]
    E --> F[Output latency: bus write, actuator command issued]
```

**Key Points**

- **Interrupt latency**: dominated by the longest interval during which interrupts are masked anywhere in the system (critical sections, other higher-priority ISRs) — this is the component RTOS kernel design directly bounds
- **Scheduler latency**: the time from an ISR signaling a task (e.g., releasing a semaphore) to that task actually running, dependent on the priority of currently running tasks and the scheduler's context-switch overhead
- **Execution-time variance**: cache effects, branch prediction, memory access patterns (DRAM refresh, bus contention with DMA), and any data-dependent code paths within the task itself all contribute to execution time variance and therefore to jitter, independent of scheduling behavior
- **Bus/peripheral latency**: DMA completion times, SPI/I2C transaction durations, and shared-bus arbitration with other masters (e.g., a GPU or another core) add latency components external to the CPU scheduling model entirely

### Measuring Latency: cyclictest

On `PREEMPT_RT`-patched Linux, `cyclictest` is the standard tool for empirically measuring scheduling latency by repeatedly sleeping for a fixed interval and measuring the difference between requested and actual wake time.

```bash
# Measure latency across all CPUs, high RT priority, 1ms interval, 1 hour
sudo cyclictest -m -Sp99 -i1000 -h400 -l 3600000

# Key flags:
#   -m       lock memory to avoid page faults during the test
#   -Sp99    SMP mode, real-time priority 99 (highest)
#   -i1000   1000 microsecond (1ms) interval between wakeups
#   -h400    histogram with 400 microsecond-wide buckets
#   -l N     total number of loops/iterations
```

**Key Points**

- Output reports minimum, average, and **maximum** latency per CPU — the maximum is the number that matters for real-time validation, since a single 5ms outlier over an otherwise excellent average can still violate a 1ms hard deadline
- Running under representative system load (disk I/O, network traffic, other competing processes) during the test is essential — idle-system latency measurements systematically understate worst-case latency under production conditions
- A long test duration (hours, not seconds) is standard practice, since rare worst-case events (e.g., a specific SMI - System Management Interrupt - triggered by firmware, or an infrequent kernel code path) may not manifest in a short run

### Sources of Non-Determinism to Eliminate or Bound

**Key Points**

- **System Management Interrupts (SMI)**: firmware-triggered interrupts (thermal management, USB legacy emulation) that can preempt even the highest-priority OS-level task, invisible to the OS scheduler entirely — these are a well-known source of latency spikes on x86 platforms that `PREEMPT_RT` cannot mitigate since they occur below the OS
- **Dynamic frequency/power scaling**: CPU frequency scaling (e.g., `cpufreq` governors) and power state transitions (C-states) introduce variable-latency wake-up paths; real-time systems commonly disable or pin these to a fixed state
- **Cache and memory contention**: on multi-core systems, a lower-priority task on another core competing for shared last-level cache or memory bandwidth can inflate a real-time task's execution time unpredictably — cache partitioning or core isolation (`isolcpus`, `nohz_full`) mitigates this
- **Garbage-collected runtimes**: unbounded GC pause times are why languages with non-deterministic automatic memory management are generally avoided for hard-real-time control paths, in favor of static allocation and manual/deterministic memory management (the same motivation underlying RTOS static memory pool design)
- **Unbounded dynamic memory allocation**: heap fragmentation and allocator search time (discussed under RTOS memory management) directly contribute non-deterministic latency whenever `malloc`/`free` sit on a real-time code path

### Jitter's Impact on Control Loops

**Key Points**

- Discrete-time control algorithms (PID, state-space controllers) are typically derived assuming a fixed sample interval $T_s$; sampling jitter introduces an effective error between the assumed and actual interval, which manifests as additional, unmodeled disturbance to the closed-loop system
- [Inference] For control loops with fast dynamics relative to the sample rate, jitter tolerance is generally tighter than for slower loops, since a given absolute jitter represents a larger fractional deviation from the nominal sample interval when that interval itself is already short
- Some control implementations explicitly measure the actual elapsed time each cycle (rather than assuming the nominal period) and feed that measured $\Delta t$ into the discrete control law, which compensates for jitter's effect on the control calculation itself, though it does not eliminate jitter's effect on real-world physical timing (e.g., encoder sampling instants still occurring at irregular wall-clock times)

### Instrumentation and Tracing

**Key Points**

- **ftrace / trace-cmd**: Linux kernel tracing infrastructure capable of recording scheduling events, interrupt entry/exit, and function-level timestamps with low overhead, used to attribute a measured latency spike to a specific kernel code path
- **LTTng**: a lower-overhead, production-suitable tracing framework for both kernel and userspace events, commonly used to correlate application-level timing (e.g., a ROS2 node's callback entry/exit) with kernel scheduling events on the same timeline
- **Logic analyzers / oscilloscopes on GPIO toggles**: for hardware-level validation, toggling a GPIO pin at specific points in the code (ISR entry, task wake, actuator command write) and capturing the toggle with external hardware provides a ground-truth timing reference independent of any software measurement's own overhead — this catches latency contributions that software-only tracing (which itself has non-zero, though usually small, overhead) can miss

```mermaid
flowchart LR
    A[Software-only tracing: ftrace/LTTng] --> B[Low overhead, but measurement itself has some latency cost]
    C[Hardware GPIO + external scope/logic analyzer] --> D[Ground truth, no software measurement overhead, but requires physical access]
```

### Latency Budget Analysis

**Example**

For a 1kHz (1ms period) motor control loop, a latency budget allocates the total period across each pipeline stage, with margin reserved for jitter:

| Stage | Budgeted Latency | Measured (cyclictest / tracing) | Margin |
| --- | --- | --- | --- |
| Interrupt latency (encoder sample ready) | 10 µs | 8 µs | 2 µs |
| ISR + scheduler wake to task run | 50 µs | 42 µs | 8 µs |
| Control law execution | 100 µs | 95 µs | 5 µs |
| Actuator command write (SPI transaction) | 40 µs | 35 µs | 5 µs |
| **Total budget vs. period** | 200 µs of 1000 µs | 180 µs measured | 800 µs slack (worst-case, unjittered) |

**Key Points**

- A latency budget with generous slack relative to the period (as above) tolerates substantial jitter without missing the deadline; a budget consuming near 100% of the period leaves little to no margin for jitter, and any measured jitter exceeding the remaining slack is a deadline miss
- Budgets should be validated against measured worst-case figures under representative system load, not merely against nominal/average measurements — a budget built only from average-case numbers systematically understates real risk

---

**Related Topics**

- `PREEMPT_RT` kernel configuration and CPU isolation (`isolcpus`, `nohz_full`, IRQ affinity)
- Worst-case execution time (WCET) static analysis versus empirical measurement
- Priority inversion and blocking-time contributions to worst-case latency (response-time analysis)
- Time-Sensitive Networking (TSN) for bounding network-induced latency and jitter
- Control-loop robustness analysis under sampling jitter (discrete-time control theory)
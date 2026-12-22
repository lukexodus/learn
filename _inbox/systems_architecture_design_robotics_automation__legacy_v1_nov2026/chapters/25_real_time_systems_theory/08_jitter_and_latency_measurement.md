## Jitter and Latency Measurement


### Overview

**Latency** is the time between a triggering event and the system's response to it. **Jitter** is the variation of that time (or of a periodic event's timing) from its ideal or expected value. In robotics and automation, both quantities determine control quality and safety:

- A motor current loop that fires 50 µs late on some cycles injects noise into the control signal.
- A sensor-to-actuator chain with variable delay erodes the phase margin of a feedback controller.
- A fieldbus cycle with large jitter breaks the synchronization of coordinated axes.

Schedulability analysis predicts a **worst-case bound**. Measurement answers a different question: what does the real system, with its real kernel, drivers, hardware, and load, actually do? Measurement can only expose a **lower bound** on the true worst case, so the methodology (what is measured, under which load, for how long, with which instrument) determines whether the results are meaningful.

This reference covers:

- definitions and metrics;
- the anatomy of latency in a sensor-to-actuator chain;
- measurement methods and instruments, from GPIO and oscilloscope to kernel tracing;
- Linux and PREEMPT_RT tooling (`cyclictest`, `ftrace`, `rtla`);
- clock and timestamp issues;
- statistical treatment of results, including histograms and tail analysis;
- load generation and test design;
- a reference measurement program, reduction scripts, and a case study;
- pitfalls and acceptance criteria.

**Key Points**

- Report **distributions and tails** (percentiles, maximum, sample count, duration), never only a mean.
- The observed maximum is a lower bound on the true worst case. Longer tests under harsher load move it upward.
- The measurement method must not perturb the thing being measured (the **probe effect**), and its own overhead and resolution must be characterized.
- Always state the clock source, the reference point for each timestamp, the load conditions, and the system configuration.

---

### Definitions and Metrics

#### Latency types

| Term | Definition |
| --- | --- |
| Interrupt latency | Time from the hardware interrupt signal to the first instruction of the interrupt service routine (ISR) |
| Scheduling (wake-up) latency | Time from the moment a task becomes ready (timer expiry, event) to the moment it starts executing |
| Dispatch latency | Interrupt latency plus ISR time plus the time to make the waiting task runnable and scheduled |
| Response time | Time from release to completion of a job (the quantity bounded by response time analysis) |
| End-to-end latency | Time from a physical stimulus (for example a sensor sample) to the corresponding physical response (for example actuator output) |
| Communication latency | Transit delay across a bus, network, or middleware layer |
| Reaction time / data age | In cause-effect chains: the longest time until an input influences an output, and the longest age of the input data an output is based on |

#### Jitter types

For a periodic activity with nominal period $T$ and actual event times $t_k$:

| Term | Definition |
| --- | --- |
| Period jitter | Deviation of each measured period from the nominal one: $\Delta T_k = (t_{k+1} - t_k) - T$ |
| Absolute (release) jitter | Deviation of each event from the ideal grid: $e_k = t_k - (t_0 + kT)$ |
| Cycle-to-cycle jitter | Difference between consecutive periods: $(t_{k+2} - t_{k+1}) - (t_{k+1} - t_k)$ |
| Latency jitter | Variation of latency itself: $\max_k L_k - \min_k L_k$ |
| Response-time jitter | $R^{\max} - R^{\min}$, which feeds into the release jitter of downstream tasks |

Note that **period jitter** and **absolute jitter** differ: a clock that drifts slowly has small period jitter but large accumulated absolute error, whereas a clock that is late once and then returns to the grid has a large absolute error for one sample and an apparent period error of opposite sign for the next.

#### Core statistics

For a latency sample set $L_1, \dots, L_N$:

$$\bar{L} = \frac{1}{N}\sum_{k=1}^{N} L_k, \qquad s = \sqrt{\frac{1}{N-1}\sum_{k=1}^{N}\left(L_k - \bar{L}\right)^2}$$



$$\mathrm{peak\text{-}to\text{-}peak\ jitter} = L_{\max} - L_{\min}$$

Percentiles $p_{50}, p_{99}, p_{99.9}, p_{99.99}$ describe the tail. The minimum number of samples needed to say anything meaningful about a percentile $q$ is on the order of $1/(1-q)$, and substantially more (at least ten times that, as a common rule of thumb) to estimate it with confidence. For example, estimating $p_{99.999}$ needs on the order of $10^6$ samples or more.

For a 1 kHz loop, $10^6$ samples take about 17 minutes, so a $10^{-6}$ exceedance rate is observable within a short test, whereas a $10^{-9}$ rate would require weeks.

#### Why the mean is misleading

Hard real-time behavior is dominated by rare events. A system with a 12 µs mean latency and a single 4 ms outlier per hour is fine for a streaming application and unacceptable for a 1 kHz servo loop. The quantities that matter are the tail percentiles, the maximum, and the **count of deadline violations** per unit time.

---

### Anatomy of Latency in a Sensor-to-Actuator Chain

A single control cycle crosses many stages, each with its own delay and variability.

```mermaid
flowchart LR
    A["Physical event<br/>(encoder edge, sensor sample)"] --> B["Sensor electronics<br/>and ADC conversion"]
    B --> C["Bus or interface<br/>(SPI, CAN, EtherCAT)"]
    C --> D["Interrupt<br/>or DMA completion"]
    D --> E["ISR and<br/>wake-up of task"]
    E --> F["Scheduler<br/>dispatch"]
    F --> G["Computation<br/>(estimator, control law)"]
    G --> H["Output driver<br/>and bus write"]
    H --> I["Actuator electronics<br/>and physical response"]
```

| Stage | Typical contributors to variability |
| --- | --- |
| Sensor and conversion | Sampling clock phase relative to the controller clock, filter group delay |
| Bus transfer | Arbitration (CAN), frame queuing, cycle alignment (fieldbus), DMA bursts |
| Interrupt and wake-up | Interrupt masking by other code, shared interrupt lines, SMIs, power-state exit latency |
| Scheduling | Priority of competing tasks, non-preemptible sections, priority inversion, cache and TLB state after wake-up |
| Computation | Execution time variation (see WCET), cache state, co-runner interference |
| Output | Bus arbitration, driver queuing, actuator-side synchronization |

Two consequences follow:

1. **Latency must be decomposed** to be diagnosed. A large end-to-end number alone does not say whether the delay is in the OS, the bus, or the algorithm.
2. **Sampling-phase effects add up to one full period** of apparent latency variation if the sensor and controller clocks are not synchronized: a sample that arrives just after the controller reads the input waits almost a full period before being used.

---

### Measurement Methods and Instruments

#### Overview of approaches

| Method | Measures | Resolution | Intrusiveness | Notes |
| --- | --- | --- | --- | --- |
| Software timestamps (`clock_gettime`, cycle counter) | Wake-up latency, execution time, period jitter | Tens of ns to cycles | Low to moderate | Convenient, but measured by the system under test and subject to clock and overhead issues |
| GPIO toggle plus oscilloscope or logic analyzer | Output timing, loop period, input-to-output latency | Instrument-limited (ns) | Very low (a single store instruction) | Independent clock, the reference method for end-to-end timing |
| Loopback / stimulus-response with an external generator | True end-to-end latency | Instrument-limited | Low | An external device generates the stimulus and timestamps the response |
| Hardware trace (ARM ETM/ITM, Intel PT) | Instruction-level timing | Cycle level | Very low | Needs trace hardware and a decoder |
| Kernel tracing (`ftrace`, `trace-cmd`, `perf`, LTTng, eBPF) | Scheduler events, interrupt entry and exit, lock events | Sub-µs | Low to moderate depending on events | Gives causal explanation of a latency spike |
| Network timestamping (hardware PTP timestamps, `SO_TIMESTAMPING`) | Packet transit and queuing | ns with hardware support | Low | Needed for networked and fieldbus latency |
| Bus analyzers (CAN, SPI, EtherCAT) | Frame timing on the wire | Instrument-limited | None | Shows bus-level contribution independently of software |

#### GPIO-based measurement (the independent reference)

Toggle a GPIO pin at known points in the code and observe it with a logic analyzer or oscilloscope. Because the instrument has its own clock, it is not affected by the system's clock errors or scheduling.

Typical uses:

- **Loop period and jitter:** toggle a pin at the top of every control cycle. The scope's histogram or jitter-measurement function shows the period distribution.
- **Execution time:** set the pin high at the start of the function and low at the end. The pulse width is the execution time (including any preemption).
- **Interrupt-to-output latency:** feed a stimulus into an input pin that triggers an interrupt, toggle an output pin in the handler or task, and measure the delay between the two edges.

Considerations:

- The GPIO write itself takes time and may go through a bus bridge with its own latency [behavior varies by SoC]. Calibrate by measuring a back-to-back toggle.
- Use scope **persistence** or infinite-persistence mode, histograms, or capture triggered on pulse widths exceeding a threshold to catch rare events.
- Use a logic analyzer with deep memory and a time-stamped export to compute statistics offline over millions of cycles.

#### Software timestamping

Software timestamps are easy and scale to long runs, but the clock and the measurement code are part of the system under test.

Clock choice on Linux:

| Clock | Property | Use |
| --- | --- | --- |
| `CLOCK_MONOTONIC` | Monotonic, slewed by NTP adjustments | General interval timing |
| `CLOCK_MONOTONIC_RAW` | Monotonic, not slewed by NTP | Preferred for short-interval jitter measurement |
| `CLOCK_REALTIME` | Wall-clock time, can jump | Never for interval measurement |
| `CLOCK_TAI` | Wall-clock without leap seconds | Aligning with PTP-disciplined time |
| Cycle counter (`rdtsc`, `PMCCNTR`) | Cycle resolution | Needs invariant TSC or fixed frequency, and core affinity |

Pitfalls:

- A cycle counter may be unsynchronized across cores, or may count at a varying rate under frequency scaling on some processors [depends on the architecture: an "invariant TSC" on modern x86 runs at a constant rate].
- `clock_gettime` via the vDSO is cheap (tens of ns), but its own cost is included in a start/stop measurement and must be characterized.
- Out-of-order execution can move the timestamp read relative to the code being timed. Serializing instructions or fences (for example `lfence`, `isb`) may be needed for cycle-accurate measurements.
- Timestamps taken **inside** the task cannot capture time spent before the task started running (wake-up latency) unless compared against the **intended** wake-up time.

#### Measuring wake-up latency correctly

The standard method is a periodic task using an **absolute timer**:

1. Compute the next intended release time `next += period`.
2. Sleep until `next` using `clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL)`.
3. On return, read the clock `now`.
4. Wake-up latency is `now - next`.

Using absolute time avoids **cumulative drift** (relative sleeps accumulate the latency of every previous iteration into the schedule). The intended time `next` is the reference, so the measurement shows true lateness against the ideal grid.

#### Measuring end-to-end latency with an external reference

For the full chain (sensor to actuator), software timestamps on the controller are insufficient, because the delay includes the physical and electrical parts outside the CPU. Approaches:

- **Stimulus-response with a signal generator:** an external generator produces an edge on the sensor input and simultaneously starts a timer. The scope or logic analyzer measures the delay from that edge to the edge on the actuator output.
- **Loopback:** connect the actuator output back into a measurement channel of the same data acquisition system that timestamps the stimulus, so a single clock covers both events.
- **Time-synchronized logging:** all nodes timestamp their events against a shared time base (for example IEEE 1588 PTP or a dedicated sync signal), and the latency is computed offline from the merged logs. The accuracy is limited by the synchronization error, which must be quantified.

---

### Linux and PREEMPT_RT Tooling

#### `cyclictest`

`cyclictest` (from the rt-tests suite) measures wake-up latency by running periodic threads and recording the difference between the intended and actual wake-up time. A typical invocation:

```bash
# Run as root. 1 thread per CPU (-a pins, -t one thread per core),
# priority 95, 200 us interval, 1 hour, with histogram to 400 us
sudo cyclictest -m -S -p95 -i200 -h400 -q -D 1h --policy=fifo
```

Common options (verify against the installed version, as defaults and flags change between releases):

| Option | Meaning |
| --- | --- |
| `-m` | Lock memory (`mlockall`) |
| `-S` | Standard SMP testing: one thread per core, pinned, same priority |
| `-p<prio>` | Priority of the measurement threads |
| `-i<us>` | Base interval in microseconds |
| `-h<max_us>` | Print a latency histogram up to `max_us` |
| `-D <time>` | Test duration |
| `-q` | Quiet, print summary at the end |
| `--policy=fifo` | Scheduling policy |
| `-b <us>` | Break the trace when the latency exceeds this threshold (when combined with a tracer) |

The result gives per-thread `Min`, `Avg`, and `Max` latency in microseconds.

**Interpreting results**

- The **max** value is the headline figure for hard real-time suitability. A single run of a few minutes is not sufficient. Industry practice (for example the OSADL QA Farm) is to run for many hours or days under load.
- The **histogram** shows whether outliers are isolated events or part of a heavy tail.
- Compare across cores. A core with consistently worse results often has an interrupt, SMI, or housekeeping task assigned to it.

#### Generating representative load

Latency measured on an idle system is not representative. Apply stress that exercises the paths that cause latency:

- CPU load on all cores (`stress-ng --cpu`, compilation loads);
- memory pressure and bandwidth stress (`stress-ng --vm`, `--stream`, memory copy loops) to expose shared-cache and memory-controller interference;
- I/O load (disk, network traffic, `iperf`, `hackbench`) to exercise interrupts and drivers;
- the actual **production workload** (planner, perception, middleware) alongside the test, since interactions with real software are often the dominant cause of outliers;
- thermal and power conditions (sustained load to reach thermal steady state, low-power modes if used in the field).

Example combined load:

```bash
stress-ng --cpu $(nproc) --vm 2 --vm-bytes 75% --io 2 --timeout 3600s &
sudo cyclictest -m -S -p95 -i200 -h400 -q -D 1h --policy=fifo
```

#### `rtla` (Real-Time Linux Analysis)

On recent kernels, `rtla` provides a tracing-based analysis front-end (`rtla timerlat`, `rtla osnoise`) that distinguishes the *source* of delay:

- **osnoise** measures the interference experienced by a busy-looping thread (OS noise from interrupts, other threads, NMIs), in the style of a fixed-work-quantum benchmark.
- **timerlat** measures timer-interrupt-to-thread-wakeup latency and splits it into the **IRQ latency** component (timer interrupt delivery) and the **thread latency** component (scheduling after the IRQ), which `cyclictest` cannot separate.

Availability and options depend on the kernel version and configuration (`CONFIG_OSNOISE_TRACER`, `CONFIG_TIMERLAT_TRACER`), so check your target kernel [Unverified: exact feature set per kernel release].

```bash
# Per-CPU timer latency with IRQ and thread components, stop trace on 100 us threshold
sudo rtla timerlat top -a 100 -c 2-3
```

#### Explaining a latency spike with `ftrace`

A maximum value alone says *that* a latency happened, not *why*. Kernel tracing links the spike to a cause:

```bash
# Using the function tracer / scheduler events around a spike
sudo trace-cmd record -e sched_switch -e sched_wakeup -e irq_handler_entry \
                      -e irq_handler_exit -p function_graph -P <pid>
trace-cmd report | less
```

Typical findings and meanings:

| Observation in trace | Likely cause |
| --- | --- |
| Long interval between `sched_wakeup` and `sched_switch` with a lower-priority task running | Non-preemptible section or priority inversion |
| Long interrupt handler entry-to-exit | Heavy ISR or shared interrupt line |
| Gap with no kernel events at all | SMI or hypervisor steal time (the CPU was away) |
| Wake-up followed by long delay before first user instruction, with page-fault events | Page faults (memory not locked or pre-faulted) |
| Migration events on the measurement thread | Missing CPU affinity |
| Frequency changes around the spike | DVFS or thermal throttling |

Tracing has overhead. Use it to explain events found with low-overhead measurement, and compare the max with and without tracing enabled.

---

### Reference Measurement Program

The following program measures period jitter and wake-up latency of a periodic real-time task, records the full sample set, and prints a statistical summary. It uses absolute timers, pinned affinity, memory locking, and the real-time scheduling class.

```c
#define _GNU_SOURCE
#include <errno.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <sys/mman.h>

#define PERIOD_NS   1000000L      /* 1 ms nominal period */
#define SAMPLES     600000        /* 10 minutes at 1 kHz */
#define CPU_CORE    2
#define RT_PRIO     90
#define NSEC_PER_SEC 1000000000L

static inline void ts_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static inline int64_t ts_diff_ns(const struct timespec *a, const struct timespec *b) {
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

static int cmp_i64(const void *a, const void *b) {
    int64_t x = *(const int64_t *)a, y = *(const int64_t *)b;
    return (x > y) - (x < y);
}

static void die(const char *what) {
    perror(what);
    exit(EXIT_FAILURE);
}

int main(void) {
    static int64_t latency[SAMPLES];   /* now - intended wake-up time */
    static int64_t period[SAMPLES];    /* actual period between wake-ups */

    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(CPU_CORE, &set);
    if (sched_setaffinity(0, sizeof(set), &set) != 0) die("sched_setaffinity");

    struct sched_param sp = { .sched_priority = RT_PRIO };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) die("sched_setscheduler");

    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) die("mlockall");

    struct timespec next, now, prev_wake;
    clock_gettime(CLOCK_MONOTONIC, &next);
    ts_add_ns(&next, 10 * PERIOD_NS);          /* settle before measuring */
    prev_wake = next;

    for (int i = 0; i < SAMPLES; ++i) {
        int rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        if (rc != 0 && rc != EINTR) { errno = rc; die("clock_nanosleep"); }
        clock_gettime(CLOCK_MONOTONIC, &now);

        latency[i] = ts_diff_ns(&now, &next);                 /* lateness vs. ideal grid */
        period[i]  = (i == 0) ? PERIOD_NS : ts_diff_ns(&now, &prev_wake);
        prev_wake  = now;

        ts_add_ns(&next, PERIOD_NS);           /* absolute schedule: no drift */
    }

    /* Period jitter relative to nominal */
    int64_t pj_min = INT64_MAX, pj_max = INT64_MIN;
    for (int i = 1; i < SAMPLES; ++i) {
        int64_t d = period[i] - PERIOD_NS;
        if (d < pj_min) pj_min = d;
        if (d > pj_max) pj_max = d;
    }

    qsort(latency, SAMPLES, sizeof(latency[0]), cmp_i64);
    printf("wake-up latency (ns): min=%lld p50=%lld p99=%lld p99.9=%lld p99.99=%lld max=%lld\n",
           (long long)latency[0],
           (long long)latency[SAMPLES / 2],
           (long long)latency[(int64_t)SAMPLES * 99 / 100],
           (long long)latency[(int64_t)SAMPLES * 999 / 1000],
           (long long)latency[(int64_t)SAMPLES * 9999 / 10000],
           (long long)latency[SAMPLES - 1]);
    printf("period jitter vs nominal (ns): min=%lld max=%lld\n",
           (long long)pj_min, (long long)pj_max);
    printf("samples=%d (observed maximum is a lower bound on the true worst case)\n", SAMPLES);
    return EXIT_SUCCESS;
}
```

Notes on behavior (results vary by kernel, hardware, and load):

- The latency measured is the wake-up lateness relative to the **intended** time, which is the relevant quantity for release jitter in schedulability analysis.
- The timer interrupt and the `clock_gettime` call add a small constant overhead, so `min` is usually not zero. Characterize it by running on an idle isolated core.
- For long runs, record to a pre-allocated buffer (as here) or a lock-free ring buffer drained by a lower-priority thread. Avoid `printf` or file I/O inside the loop, since they can introduce the very outliers being sought.
- Test with and without load, and with the CPU frequency governor fixed.

---

### Statistical Treatment

#### Histograms

A histogram with **fine bins and a logarithmic count axis** exposes the tail. Linear count axes hide rare events behind the dominant peak.

```python
import numpy as np
import matplotlib.pyplot as plt

# latencies_ns: 1-D array of measured wake-up latencies in nanoseconds
def summarize(latencies_ns):
    a = np.asarray(latencies_ns, dtype=np.int64)
    qs = [50, 90, 99, 99.9, 99.99, 99.999]
    out = {"n": a.size, "min": int(a.min()), "mean": float(a.mean()),
           "std": float(a.std(ddof=1)), "max": int(a.max())}
    out.update({f"p{q}": float(np.percentile(a, q)) for q in qs})
    return out

def plot_hist(latencies_ns, path="latency_hist.png"):
    a = np.asarray(latencies_ns) / 1000.0     # convert to microseconds
    plt.figure(figsize=(8, 4))
    plt.hist(a, bins=200)
    plt.yscale("log")                          # essential for seeing the tail
    plt.xlabel("Wake-up latency (µs)")
    plt.ylabel("Count (log scale)")
    plt.title("Latency histogram")
    plt.tight_layout()
    plt.savefig(path)
```

#### Time series and autocorrelation

Always plot **latency versus time**, not only the histogram. A time series reveals structure that a histogram hides:

- periodic spikes (a housekeeping timer or a competing periodic task at a fixed rate);
- slow drifts (thermal effects, frequency scaling);
- bursts (a batch of spikes correlated with a load event).

Autocorrelation or a spectrum of the latency series can reveal the period of an interfering activity, whose source can then be identified (for example, a 10 ms spike pattern suggests a 100 Hz timer-driven task).

#### Exceedance (complementary CDF) plots

The complementary cumulative distribution $P(L > x)$ on log-log axes is the standard way to present tails, and directly answers "how often does latency exceed this threshold?" It also allows comparison against a requirement: the curve must lie below the point (deadline, acceptable exceedance probability).

#### Extrapolating beyond the observed samples

Extreme value techniques (see the related topic on measurement-based probabilistic timing analysis) fit a tail model, such as a Generalized Pareto Distribution, to the data above a high threshold, and extrapolate to rarer exceedance probabilities. Caveats:

- The samples must be approximately independent and identically distributed, which is often violated by correlated disturbances (bursts) and by changing system state.
- Extrapolation cannot reveal causes that were never triggered during the test.
- Treat extrapolated values as estimates with stated assumptions, not as bounds [Unverified: the acceptance of statistical extrapolation in certification differs by domain].

#### Required test duration

If the target is an exceedance probability $\epsilon$ per sample with confidence $c$ (assuming independent samples, and zero observed exceedances of the threshold), the required sample count is approximately

$$N \ge \frac{\ln(1 - c)}{\ln(1 - \epsilon)} \approx \frac{-\ln(1 - c)}{\epsilon}$$

For example, to claim $\epsilon = 10^{-6}$ with 95 percent confidence, $N \gtrsim 3 \times 10^{6}$ samples, about 50 minutes at 1 kHz. The independence assumption is rarely perfectly true, so treat this as a minimum.

---

### Test Design

A defensible latency measurement campaign controls and documents the following.

1. **Configuration under test:** kernel version and config (`PREEMPT_RT` or not), boot parameters (`isolcpus`, `nohz_full`, `rcu_nocbs`), CPU governor, hardware model and firmware version, SMT enabled or not, and driver versions.
2. **Isolation setup:** which cores are isolated, how interrupts are steered (`/proc/irq/*/smp_affinity`), and which housekeeping tasks run elsewhere.
3. **Workload:** the stress load, the production software, and the I/O traffic running during the test.
4. **Duration and sample count:** sufficient for the target percentile, and including long-running soak tests that cover thermal steady state and occasional events (log rotation, timers, firmware activity).
5. **Instrument and clock:** which clock source and instrument, with calibrated overhead and resolution.
6. **Reproducibility:** scripts, versions, and raw data archived, so that results can be recomputed and compared after a change.
7. **Regression testing:** run the same latency test in continuous integration on target hardware, and alert when the max or a percentile degrades beyond a threshold.

#### Reducing jitter on Linux (summary of common measures)

| Measure | Effect |
| --- | --- |
| Use the `PREEMPT_RT` kernel | Makes most kernel code preemptible and converts spinlocks to priority-inheriting locks |
| `isolcpus`, `nohz_full`, `rcu_nocbs` on dedicated cores | Removes scheduler tick, RCU callbacks, and unrelated tasks from the real-time cores |
| Interrupt affinity | Moves device interrupts away from isolated cores |
| `mlockall` plus pre-faulting stack and heap | Eliminates page-fault latency |
| Fixed CPU frequency, disabled deep C-states | Removes DVFS and power-state exit latency, at the cost of power |
| Disable SMT on real-time cores (where relevant) | Removes sibling-thread resource contention |
| Avoid dynamic allocation and unbounded system calls in the real-time loop | Removes allocator and kernel path variability |
| Disable or tune firmware features that cause SMIs | Removes invisible stalls [platform-specific, consult the vendor] |
| Cache and memory-bandwidth partitioning | Limits cross-core interference |

Exact parameters, availability, and effect sizes depend on the kernel version and hardware, and each change should be validated by measurement.

---

### Case Study: 1 kHz Joint Controller

**Requirement:** a 1 kHz joint control task must start within 100 µs of its nominal release, and the sensor-to-actuator delay must stay below 600 µs, with at most one violation in $10^{6}$ cycles.

**Step 1: baseline.** Run the reference program on the target idle. Result (illustrative): p99.99 = 18 µs, max = 31 µs.

**Step 2: apply load.** Add `stress-ng` CPU and memory stress plus the production perception pipeline on other cores. Result (illustrative): p99.99 = 46 µs, max = 380 µs. The requirement is violated, and the histogram shows a long tail.

**Step 3: diagnose.** Capture a trace with `trace-cmd` around the threshold crossing, or use `rtla timerlat` with a stop threshold. The trace shows the control thread was runnable but a network driver's softirq processing on the same core ran for 350 µs.

**Step 4: fix.** Move network interrupts and softirq handling to a non-real-time core through interrupt affinity, and confirm the control core is isolated. Re-run under load for 8 hours. Result (illustrative): max = 62 µs, p99.999 = 41 µs.

**Step 5: verify end-to-end.** Use a function generator driving the sensor input and an oscilloscope on the actuator output with a histogram, over $10^{6}$ cycles. The measured stimulus-to-output delay is 410 µs to 520 µs, satisfying the 600 µs requirement. The 110 µs spread is dominated by the sampling-phase effect between the sensor clock and the control clock, which motivates synchronizing the sensor sampling to the control cycle in a future revision.

**Step 6: protect against regression.** Add the load test to nightly on-target CI with alerting on the max and p99.99, and keep a runtime monitor in the controller that counts and logs cycles whose start lateness exceeds 100 µs.

All numeric values above are illustrative and do not describe any specific hardware.

---

### Jitter in Networks and Fieldbuses

For networked automation, latency and jitter must be measured on the wire as well as in software.

| Technology | Source of jitter | Measurement approach |
| --- | --- | --- |
| CAN | Arbitration delay behind higher-priority frames, bit-stuffing variability, controller queuing | CAN analyzer timestamps against response-time analysis predictions |
| EtherCAT | Master cycle jitter (the master software timing), distributed clocks synchronization error | Distributed clock offset diagnostics, scope on sync output signals (SYNC0) |
| Time-Sensitive Networking (TSN) | Queuing, gate schedule misalignment, clock synchronization error | Hardware timestamps, `ptp4l` and `phc2sys` offset statistics, TSN-aware analyzers |
| Standard Ethernet / UDP | Queuing, buffer bloat, interrupt coalescing, NIC offloads | Hardware timestamping (`SO_TIMESTAMPING`), packet capture with NIC timestamps |
| Middleware (DDS, ROS 2) | Executor scheduling, serialization, discovery traffic, queue depth | Per-message timestamps at publish and receive, with synchronized clocks |

When comparing timestamps across machines, quantify the **clock synchronization error** (for example the PTP offset from the grandmaster), because latency measurements cannot be more accurate than the clock agreement between the two ends.

---

### Common Pitfalls

- Reporting the **mean** or a short-run maximum as the system's jitter figure.
- Measuring on an **idle** system and deploying under load.
- Using **relative sleeps** (`nanosleep` with a duration) instead of absolute timers, so the schedule drifts and the measurement includes accumulated latency.
- Taking timestamps with `CLOCK_REALTIME`, which can jump.
- Performing `printf`, file writes, or allocation inside the measured loop.
- Forgetting to **lock memory** and pre-fault stacks, so page faults pollute results.
- Letting the measurement thread **migrate** between cores or run on a core that also handles interrupts.
- Ignoring CPU **frequency scaling**, thermal throttling, and C-state exit latency.
- Confusing **period jitter** with **absolute jitter**, or reporting one under the name of the other.
- Neglecting the **probe effect** of tracing and instrumentation, and not measuring the overhead of the timestamping code.
- Using too few samples to support a claimed tail percentile.
- Not archiving the **configuration**, so a result cannot be reproduced or compared after a change.
- Measuring only the CPU-side latency and missing delay in the sensor, the bus, or the actuator.
- Overlooking invisible stalls (**SMIs**, hypervisor steal) that no OS-level tracer can attribute, which show up as unexplained gaps in the trace.

---

### Acceptance Criteria Template

A requirement should state the metric, the threshold, the exceedance allowance, and the conditions:

| Item | Example formulation |
| --- | --- |
| Metric | Wake-up latency of the control task relative to its nominal release time |
| Threshold | 100 µs |
| Allowed exceedance | At most 1 in $10^{6}$ cycles, and no occurrence above 250 µs |
| Conditions | Full production workload plus CPU, memory, and network stress, thermal steady state, 24 hours |
| Instrument | Software timestamps via `CLOCK_MONOTONIC_RAW`, cross-checked by GPIO and logic analyzer on 1 hour of the run |
| Evidence | Histogram, exceedance curve, time series, configuration manifest, raw data archive |

---

**Conclusion**

Jitter and latency measurement provides the empirical counterpart to analytical timing guarantees. Software timestamps with absolute timers give scalable, repeatable measurements of scheduling behavior, GPIO and external instruments provide an independent reference for end-to-end timing, and kernel tracing explains the causes of outliers that the statistics reveal. Because the observed maximum is only a lower bound on the true worst case, credible results depend on representative load, long durations, careful treatment of tails, calibrated instruments, and documented configurations. In robotics and automation, the practical workflow is to decompose the sensor-to-actuator chain, measure each stage under realistic stress, trace and fix the causes of every significant outlier, verify end-to-end timing with an independent instrument, and keep the measurements running as regression tests and runtime monitors throughout the life of the system.

**Related Topics**

- Response Time and Schedulability Analysis, including release jitter terms
- Worst Case Execution Time Analysis and measurement-based probabilistic timing analysis
- PREEMPT_RT Linux configuration, CPU isolation, and interrupt affinity tuning
- End-to-end latency analysis for cause-effect chains (reaction time and data age)
- Clock synchronization (IEEE 1588 PTP, gPTP) and time-aware systems
- Time-Sensitive Networking and fieldbus (EtherCAT, CAN) timing analysis
- Hardware trace and on-target instrumentation (ARM ETM, Intel PT, logic analyzers)
- Control performance under delay and jitter (stability margins, jitter-aware control design)
- Real-time-safe logging and tracing architectures
- Execution time monitoring and runtime verification
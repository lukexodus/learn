## Real Time Tracing and Analysis Tools


Real-time tracing records timestamped events (context switches, interrupts, callbacks, message hand-offs, and application markers) with low enough overhead that the system's timing behavior is not materially changed. Analysis tools then turn those events into latency distributions, execution timelines, and root-cause evidence. In robotics and automation, this is how engineers establish whether a 1 kHz servo loop, a ROS 2 callback chain, or a safety monitor actually meets its deadlines, and why it sometimes does not.

### Fundamentals

#### Logging, Metrics, Tracing, and Profiling

| Technique | Question answered | Data form | Real-time suitability |
| --- | --- | --- | --- |
| Logging (printf, `RCLCPP_INFO`, syslog) | What happened, in words? | Text lines | Poor in time-critical paths: formatting, locks, and I/O can block |
| Metrics / counters | How often or how much? | Aggregates (counts, min/max/mean) | Good if counters are updated in O(1) without locks |
| Event tracing | What happened, exactly when, in what order? | Timestamped binary events | Good, designed for low overhead |
| Sampling profiling | Where is CPU time spent, statistically? | Periodic stack/IP samples | Moderate; sampling interrupts add jitter |
| Hardware trace | What did the CPU execute, cycle-accurately? | Compressed instruction/data trace | Excellent for intrusiveness, requires hardware support |

**Key Points**

- Logging is not tracing. A logger that takes a mutex, allocates memory, or writes to a terminal can itself cause a deadline miss. Tracers use preallocated, per-CPU, lock-free ring buffers and binary encodings to avoid this.
- For real-time work the worst case matters more than the mean. A tool that reports only averages hides the events that cause failures. Always capture histograms, high percentiles, and the maximum.

#### The Probe Effect

Every instrumentation point perturbs the system: it consumes CPU cycles, touches cache lines, writes to memory, and may cause additional interrupts. The perturbation is called the *probe effect* (or observer effect).

Fractional CPU overhead of tracing on a periodic task with period $T$, generating $N$ events per period with an average per-event cost $t_{probe}$:

$$O = \frac{N \cdot t_{probe}}{T}$$

**Example**

A 1 kHz control loop ($T = 1$ ms) emits 20 trace events per cycle. Assume (illustratively) $t_{probe} = 200$ ns per event.

- Added execution time per cycle: $20 \cdot 200\,\text{ns} = 4\,\mu s$
- Overhead: $O = 4\,\mu s / 1000\,\mu s = 0.4\%$

The per-event cost depends heavily on hardware, cache state, and tracer configuration [Unverified]. Measure it on the target, with the tracer enabled and disabled, and compare latency distributions rather than trusting vendor figures.

Ring-buffer sizing for a flight-recorder window of $T_{window}$ seconds at event rate $R$ and average event size $s$:

$$S = R \cdot s \cdot T_{window}$$

With $R = 20\,000$ events/s, $s = 32$ B, and $T_{window} = 60$ s, $S = 38.4$ MB (about 36.6 MiB) across all CPUs.

**Key Points**

- The best policy is to leave lightweight instrumentation permanently enabled in the shipped configuration so that the measured timing equals the deployed timing ("test what you fly").
- Disabled static tracepoints typically cost a predictable branch or a patched no-op, so they are safe to leave in code. Enabled tracepoints cost more, so the enabled event set is part of the timing budget.

#### Static vs Dynamic Instrumentation, Events vs Sampling

| Approach | Mechanism | Strength | Weakness |
| --- | --- | --- | --- |
| Static tracepoints | Developer-inserted probes (kernel `TRACE_EVENT`, LTTng-UST, ROS 2 tracetools) | Stable, low overhead, semantic field names | Requires source changes or pre-instrumented libraries |
| Dynamic probes | kprobes, uprobes, function tracer, eBPF attach points | No source changes, flexible | Higher overhead, probe placement can shift with code changes |
| Event-based tracing | Record every occurrence | Complete, exact ordering | Data volume grows with event rate |
| Sampling | Record state at periodic or counter-overflow interrupts | Bounded overhead, statistical view | Can miss rare short events, which are exactly the ones real-time analysis needs |

#### Clocks and Timestamps

A trace is only as trustworthy as its timestamps.

| Clock | Properties | Use |
| --- | --- | --- |
| `CLOCK_MONOTONIC` | Monotonic, affected by NTP slewing | Default for application timing and cross-tool correlation |
| `CLOCK_MONOTONIC_RAW` | Monotonic, not slewed | Measuring intervals without frequency adjustment |
| `CLOCK_TAI` / PTP-disciplined `CLOCK_REALTIME` | Synchronized across machines | Correlating distributed robot components |
| CPU cycle counters (x86 TSC, Arm generic timer, Cortex-M DWT CYCCNT) | Very cheap to read, high resolution | Low-overhead probes; need conversion to time units |
| ftrace `trace_clock` options: `local`, `global`, `counter`, `uptime`, `perf`, `mono`, `mono_raw`, `boot`, `x86-tsc` | Trade speed against cross-CPU consistency | `local` is fastest but not synchronized across CPUs, `global` is synchronized but slower, `mono` aligns with `CLOCK_MONOTONIC` |

To merge traces from different machines or microcontrollers, relate each local clock to a reference clock with a linear model:

$$t_{ref} = \alpha \cdot t_{local} + \beta$$

where $\alpha$ corrects frequency error (drift) and $\beta$ corrects offset. PTP (for example `ptp4l` and `phc2sys` from linuxptp) or a shared hardware trigger signal can establish this relationship. Fieldbus distributed clocks (for example EtherCAT DC) offer another common reference for drives and I/O.

#### Timing Metrics

- **Release latency (wake-up latency)**: $\ell_i = t_{start,i} - t_{release,i}$, the delay between the ideal release time and the moment the job actually starts running.
- **Execution time**: $e_i = t_{end,i} - t_{start,i}$ (includes preemption unless CPU-time clocks are used).
- **Response time**: $r_i = t_{end,i} - t_{release,i} = \ell_i + e_i$.
- **Period jitter**: $J_i = \left| (t_{start,i} - t_{start,i-1}) - T \right|$.
- **Absolute jitter**: $t_{start,i} - (t_0 + i \cdot T)$, which does not accumulate drift error.
- **End-to-end (chain) latency** across $n$ hops with communication delay $D_k$, queuing/executor wait $Q_k$, and callback duration $C_k$:

$$L_{chain} = \sum_{k=1}^{n} \left( D_k + Q_k + C_k \right)$$

### Tool Landscape

| Layer | Tool | Mechanism | Typical overhead class | Primary use |
| --- | --- | --- | --- | --- |
| Kernel | ftrace (tracefs), `trace-cmd`, KernelShark | Static tracepoints, latency tracers, function tracers | Low for events, high for function tracers | Scheduling, IRQ, preemption-off analysis |
| Kernel | `perf` (`stat`, `record`, `sched`, `trace`, `c2c`) | Hardware counters, sampling, tracepoints | Low to moderate | Cache/memory interference, scheduler latency, hot spots |
| Kernel | eBPF (`bpftrace`, BCC) | In-kernel programs on tracepoints/kprobes/uprobes | Low to moderate | Ad hoc latency histograms, on-target investigations |
| Kernel | `rtla` (`timerlat`, `osnoise`), `hwlat` tracer | In-kernel synthetic workloads plus tracing | Intrusive by design (they use a CPU) | Quantifying OS/hardware noise and timer latency |
| Kernel/user | `rt-tests`: `cyclictest`, `oslat`, `signaltest`, `pi_stress` | Synthetic periodic threads | Intrusive by design | Platform latency baselines and regression |
| Kernel + user | LTTng (`lttng-modules`, `lttng-ust`), Babeltrace 2, Trace Compass | Lock-free per-CPU ring buffers, CTF output | Low | Correlated kernel and user-space tracing |
| ROS 2 | `ros2_tracing` (`tracetools`, `tracetools_trace`, `tracetools_launch`, `tracetools_analysis`) | LTTng-UST tracepoints inside `rclcpp`, `rcl`, `rmw` | Low | Callback durations, executor behavior, message flow |
| ROS 2 | CARET (Chain-Aware ROS Evaluation Tool, TIER IV) | Built on `ros2_tracing` and LTTng | Low | Path/chain latency analysis in Autoware-style systems |
| ROS 2 | `ros2 topic hz/delay/bw`, `performance_test`, `ros2_benchmark`, PlotJuggler | Message-level measurement | Low to moderate | Rate, header-stamp latency, transport benchmarking |
| User space | Tracy Profiler, Perfetto | Instrumented zones, timeline UI | Low to moderate | Frame/zone profiling, timeline visualization |
| RTOS / MCU | SEGGER SystemView, Percepio Tracealyzer, Zephyr tracing backends (CTF, SystemView, Tracealyzer), FreeRTOS trace macros | RTOS scheduler hooks into RAM/SWO/RTT buffers | Low | Task scheduling, ISR timing, mutex/queue events |
| Hardware | Logic analyzer/oscilloscope with GPIO toggles, Arm CoreSight (ITM/SWO, ETM, ETB), DWT, Intel PT, Lauterbach TRACE32 | Pins and dedicated trace hardware | Negligible to very low | Non-intrusive timing ground truth, instruction-level trace |
| Hypervisor | `xentrace` / `xenalyze` | Hypervisor event tracing | Low | Scheduling and VM-exit analysis on Xen |
| Static/measurement-based timing | AbsInt aiT, Rapita RapiTime | Static analysis or instrumented measurement | n/a | WCET evidence |

**Tool-to-question guide**

| Question | First tool to reach for |
| --- | --- |
| Is the platform itself capable of the required latency? | `cyclictest`, `rtla timerlat` |
| Is something stealing CPU time from my isolated core? | `rtla osnoise`, `hwlat` tracer |
| Why did this wake-up take 900 µs? | ftrace `wakeup_rt` / `irqsoff` tracers, `trace-cmd` with `sched` events |
| Which ROS 2 callback is late, and why? | `ros2_tracing` + Trace Compass or `tracetools_analysis` |
| Is cache or DRAM contention inflating execution time? | `perf stat` with LLC and memory events, interference generators |
| What is the ground-truth period jitter of a motor-drive output? | GPIO toggle + oscilloscope or logic analyzer |
| What exactly did the MCU execute during the glitch? | ETM/ETB trace, SystemView, or Tracealyzer |

### Architecture of a Tracing Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>Tracing Pipeline Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Tracing Pipeline Architecture (svg_diagram)</text>
<text x="100" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Source</text>
<text x="280" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Collector</text>
<text x="460" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Trace file</text>
<text x="640" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Analysis</text>
<rect x="20" y="64" width="160" height="54" rx="5" fill="#e6f4ea" stroke="#1e7d34" stroke-width="1.3" />
<text x="100" y="86" text-anchor="middle" fill="#111111">Hardware signals</text>
<text x="100" y="102" text-anchor="middle" fill="#111111">GPIO pin, ETM, DWT</text>
<rect x="200" y="64" width="160" height="54" rx="5" fill="#e6f4ea" stroke="#1e7d34" stroke-width="1.3" />
<text x="280" y="86" text-anchor="middle" fill="#111111">Capture probe</text>
<text x="280" y="102" text-anchor="middle" fill="#111111">logic analyzer, trace port</text>
<rect x="380" y="64" width="160" height="54" rx="5" fill="#e6f4ea" stroke="#1e7d34" stroke-width="1.3" />
<text x="460" y="86" text-anchor="middle" fill="#111111">Capture file</text>
<text x="460" y="102" text-anchor="middle" fill="#111111">VCD, ETM trace</text>
<rect x="560" y="64" width="160" height="54" rx="5" fill="#e6f4ea" stroke="#1e7d34" stroke-width="1.3" />
<text x="640" y="86" text-anchor="middle" fill="#111111">Viewer</text>
<text x="640" y="102" text-anchor="middle" fill="#111111">PulseView, TRACE32</text>
<line x1="180" y1="91" x2="200" y2="91" stroke="#333333" stroke-width="1.5" />
<line x1="360" y1="91" x2="380" y2="91" stroke="#333333" stroke-width="1.5" />
<line x1="540" y1="91" x2="560" y2="91" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="134" width="160" height="54" rx="5" fill="#fff0d6" stroke="#b36b00" stroke-width="1.3" />
<text x="100" y="156" text-anchor="middle" fill="#111111">Kernel events</text>
<text x="100" y="172" text-anchor="middle" fill="#111111">tracepoints, kprobes</text>
<rect x="200" y="134" width="160" height="54" rx="5" fill="#fff0d6" stroke="#b36b00" stroke-width="1.3" />
<text x="280" y="156" text-anchor="middle" fill="#111111">Kernel ring buffers</text>
<text x="280" y="172" text-anchor="middle" fill="#111111">ftrace, perf, eBPF maps</text>
<rect x="380" y="134" width="160" height="54" rx="5" fill="#fff0d6" stroke="#b36b00" stroke-width="1.3" />
<text x="460" y="156" text-anchor="middle" fill="#111111">Trace file</text>
<text x="460" y="172" text-anchor="middle" fill="#111111">trace.dat, perf.data</text>
<rect x="560" y="134" width="160" height="54" rx="5" fill="#fff0d6" stroke="#b36b00" stroke-width="1.3" />
<text x="640" y="156" text-anchor="middle" fill="#111111">Viewer</text>
<text x="640" y="172" text-anchor="middle" fill="#111111">KernelShark, perf, bpftrace</text>
<line x1="180" y1="161" x2="200" y2="161" stroke="#333333" stroke-width="1.5" />
<line x1="360" y1="161" x2="380" y2="161" stroke="#333333" stroke-width="1.5" />
<line x1="540" y1="161" x2="560" y2="161" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="204" width="160" height="54" rx="5" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.3" />
<text x="100" y="226" text-anchor="middle" fill="#111111">User space / ROS 2</text>
<text x="100" y="242" text-anchor="middle" fill="#111111">tracetools, LTTng-UST</text>
<rect x="200" y="204" width="160" height="54" rx="5" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.3" />
<text x="280" y="226" text-anchor="middle" fill="#111111">LTTng sub-buffers</text>
<text x="280" y="242" text-anchor="middle" fill="#111111">per-CPU, lock-free</text>
<rect x="380" y="204" width="160" height="54" rx="5" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.3" />
<text x="460" y="226" text-anchor="middle" fill="#111111">CTF trace</text>
<text x="460" y="242" text-anchor="middle" fill="#111111">babeltrace2 readable</text>
<rect x="560" y="204" width="160" height="54" rx="5" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.3" />
<text x="640" y="226" text-anchor="middle" fill="#111111">Analysis</text>
<text x="640" y="242" text-anchor="middle" fill="#111111">Trace Compass, pandas</text>
<line x1="180" y1="231" x2="200" y2="231" stroke="#333333" stroke-width="1.5" />
<line x1="360" y1="231" x2="380" y2="231" stroke="#333333" stroke-width="1.5" />
<line x1="540" y1="231" x2="560" y2="231" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="274" width="160" height="54" rx="5" fill="#fde2e2" stroke="#b00020" stroke-width="1.3" />
<text x="100" y="296" text-anchor="middle" fill="#111111">RTOS / MCU</text>
<text x="100" y="312" text-anchor="middle" fill="#111111">trace hooks, scheduler</text>
<rect x="200" y="274" width="160" height="54" rx="5" fill="#fde2e2" stroke="#b00020" stroke-width="1.3" />
<text x="280" y="296" text-anchor="middle" fill="#111111">MCU RAM buffer</text>
<text x="280" y="312" text-anchor="middle" fill="#111111">SWO, RTT, UART stream</text>
<rect x="380" y="274" width="160" height="54" rx="5" fill="#fde2e2" stroke="#b00020" stroke-width="1.3" />
<text x="460" y="296" text-anchor="middle" fill="#111111">Recorder file</text>
<text x="460" y="312" text-anchor="middle" fill="#111111">vendor format, CTF</text>
<rect x="560" y="274" width="160" height="54" rx="5" fill="#fde2e2" stroke="#b00020" stroke-width="1.3" />
<text x="640" y="296" text-anchor="middle" fill="#111111">Viewer</text>
<text x="640" y="312" text-anchor="middle" fill="#111111">SystemView, Tracealyzer</text>
<line x1="180" y1="301" x2="200" y2="301" stroke="#333333" stroke-width="1.5" />
<line x1="360" y1="301" x2="380" y2="301" stroke="#333333" stroke-width="1.5" />
<line x1="540" y1="301" x2="560" y2="301" stroke="#333333" stroke-width="1.5" />
<rect x="20" y="346" width="700" height="34" rx="5" fill="#fff3cd" stroke="#a67c00" stroke-width="1.5" />
<text x="370" y="367" text-anchor="middle" fill="#111111">Common time base: CLOCK_MONOTONIC, PTP-disciplined clocks, or a shared hardware timer</text>
</svg>

### Kernel Tracing with ftrace

ftrace is the tracing infrastructure built into the Linux kernel and exposed through the `tracefs` filesystem, normally mounted at `/sys/kernel/tracing` (older systems also expose it under `/sys/kernel/debug/tracing`). It provides static event tracing, latency tracers, and function tracers, all writing to per-CPU ring buffers.

#### Key Tracers and Files

| Item | Purpose |
| --- | --- |
| `current_tracer` | Selects a tracer: `nop`, `function`, `function_graph`, `irqsoff`, `preemptoff`, `preemptirqsoff`, `wakeup`, `wakeup_rt`, `hwlat`, `osnoise`, `timerlat` (availability depends on kernel config) |
| `available_tracers` | Lists tracers compiled into the running kernel |
| `events/` | Directory of tracepoints grouped by subsystem (`sched`, `irq`, `timer`, `net`, ...) |
| `tracing_on` | Writing `0` freezes the buffer, `1` resumes |
| `tracing_max_latency` | Maximum latency (in µs) recorded by latency tracers |
| `tracing_thresh` | Only record latencies above this threshold (µs) |
| `buffer_size_kb` | Per-CPU ring buffer size |
| `trace_clock` | Timestamp source (see the clock table above) |
| `trace_marker` | Write text from user space to inject a marker event into the trace |
| `snapshot` | Swap buffer to preserve the state at a moment of interest |
| `set_ftrace_filter` | Restrict the function tracer to selected functions |

#### Latency Tracers

- `irqsoff`: longest period with interrupts disabled.
- `preemptoff` and `preemptirqsoff`: longest period with preemption (and IRQs) disabled.
- `wakeup_rt`: worst-case delay from wake-up to execution of the highest-priority real-time task.

**Example**

```bash
cd /sys/kernel/tracing
echo 0 > tracing_on
echo wakeup_rt > current_tracer      # or irqsoff / preemptirqsoff
echo 0 > tracing_max_latency
echo 1 > tracing_on

# ... run the real-time workload and worst-case load for a while ...

cat tracing_max_latency              # worst latency in microseconds
cat trace                            # call path captured at the worst case
echo nop > current_tracer
```

The latency tracers record the trace of the single worst observation, which makes them well suited for finding what held interrupts disabled or delayed a wake-up.

#### Event Tracing with trace-cmd and KernelShark

`trace-cmd` wraps ftrace to record, store, and report traces; KernelShark is its graphical timeline viewer.

```bash
# Record scheduling and IRQ events for a specific program, using a clock
# that matches CLOCK_MONOTONIC, with a larger per-CPU buffer (KB)
sudo trace-cmd record -C mono -b 20000 \
    -e sched_switch -e sched_wakeup -e sched_waking \
    -e irq_handler_entry -e irq_handler_exit \
    ./rt_controller

trace-cmd report -i trace.dat | less       # text view
trace-cmd report -i trace.dat --cpu 2      # events for CPU 2 only
kernelshark trace.dat                      # timeline view
```

Options vary slightly across `trace-cmd` versions.

#### Application Markers and Freezing the Trace at a Violation

Writing to `trace_marker` places an application-defined event in the same timeline as kernel events. A classic technique is to have the application itself detect a violation and immediately write `0` to `tracing_on`, so the ring buffer freezes with the causal events still inside it.

**Example**

```c
#define _GNU_SOURCE
#include <fcntl.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define PERIOD_NS     1000000L      /* 1 kHz */
#define N_SAMPLES     600000        /* 10 minutes */
#define LIMIT_NS      200000L       /* freeze the trace above 200 us */
#define NSEC_PER_SEC  1000000000L

static int64_t lat_ns[N_SAMPLES];   /* preallocated: no allocation in the loop */

static inline void ts_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}

static inline int64_t ts_diff_ns(const struct timespec *a, const struct timespec *b)
{
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

int main(void)
{
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp)) { perror("sched_setscheduler"); return 1; }
    if (mlockall(MCL_CURRENT | MCL_FUTURE))     { perror("mlockall");           return 1; }
    memset(lat_ns, 0, sizeof lat_ns);           /* pre-fault the array before the loop */

    int tm = open("/sys/kernel/tracing/trace_marker", O_WRONLY);
    int on = open("/sys/kernel/tracing/tracing_on",   O_WRONLY);   /* needs privileges */

    struct timespec next, now;
    clock_gettime(CLOCK_MONOTONIC, &next);
    ts_add_ns(&next, PERIOD_NS);

    int n = 0;
    for (; n < N_SAMPLES; n++) {
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        clock_gettime(CLOCK_MONOTONIC, &now);

        /* latency relative to the IDEAL release time, not to the previous wake-up */
        int64_t lat = ts_diff_ns(&now, &next);
        lat_ns[n] = lat;

        if (lat > LIMIT_NS) {
            if (tm >= 0) { static const char m[] = "deadline_violation\n"; write(tm, m, sizeof m - 1); }
            if (on >= 0) write(on, "0", 1);     /* freeze ring buffer with the cause inside */
            n++;
            break;
        }

        /* --- control work goes here --- */

        ts_add_ns(&next, PERIOD_NS);
    }

    FILE *f = fopen("lat.csv", "w");            /* dump after the loop, never inside it */
    if (f) { for (int i = 0; i < n; i++) fprintf(f, "%lld\n", (long long)lat_ns[i]); fclose(f); }
    return 0;
}
```

**Key Points**

- Measuring latency against the ideal release time (`TIMER_ABSTIME` plus an `next` value advanced by exactly one period) avoids *coordinated omission*: if the loop falls behind, the subsequent late releases are still counted instead of silently disappearing.
- Each `trace_marker` write is a system call. Use it for rare events (violations, mode changes), not for every cycle of a fast loop. For high-rate user-space events use LTTng-UST.
- The function tracer and `function_graph` tracer add substantial overhead. Use them with a narrow `set_ftrace_filter` for diagnosis, and validate timing using event tracing and latency tracers.

### Measuring Platform Noise

#### cyclictest and rt-tests

`cyclictest` runs periodic high-priority threads and reports the difference between the intended and actual wake-up time, so it measures the platform's achievable timer latency under a chosen load.

```bash
# 1 thread pinned to isolated CPU 2, 1 ms interval, 10 minutes, histogram output.
# -b stops the run and freezes tracing if latency exceeds 200 us; --tracemark writes a marker.
sudo cyclictest -m -p 95 -a 2 -t 1 -n -i 1000 -D 10m -H 400 \
     -b 200 --tracemark --histfile=lat.hist

# Generate load on the other CPUs at the same time
stress-ng --cpu 2 --vm 2 --vm-bytes 1G --timeout 600s
```

Flags differ between `rt-tests` versions. Related programs include `oslat` (measures OS interruptions of a busy-loop), `signaltest`, and `pi_stress` (priority-inheritance checks).

#### rtla: timerlat, osnoise, and hwlat

`rtla` (Real-Time Linux Analysis) is a front end shipped in the kernel source tree that drives the in-kernel `osnoise` and `timerlat` tracers and provides top-style and histogram reports.

- **`osnoise`** runs a busy loop on each selected CPU and records every interruption. Interruptions are attributed to NMIs, IRQs, softirqs, other threads, and hardware noise (for example SMIs). Its tracepoints include `osnoise:irq_noise`, `osnoise:thread_noise`, `osnoise:softirq_noise`, `osnoise:nmi_noise`, and `osnoise:sample_threshold`.
- **`timerlat`** arms a periodic timer on each CPU and measures both the IRQ latency (timer expiry to IRQ handler) and the thread latency (timer expiry to the waiting thread running). Approximately:

$$L_{thread} \approx L_{irq} + L_{sched}$$

where $L_{sched}$ collects the extra delay between the IRQ handler finishing and the thread being scheduled (blocking, preemption-disabled regions, higher-priority activity).

- **`hwlat` tracer** detects hardware/firmware-induced stalls such as System Management Interrupts by spinning with interrupts disabled and looking for unexplained time gaps.

```bash
# Auto-analysis: stop and explain the cause when thread latency exceeds 100 us
sudo rtla timerlat top -a 100 -c 2-3 -P f:95 -d 10m

# Distribution view
sudo rtla timerlat hist -c 2-3 -P f:95 -d 10m

# What interrupts my isolated cores?
sudo rtla osnoise top -c 2-3 -P f:95 -d 10m
```

`-c` selects CPUs, `-P` sets the priority (`f:95` is SCHED_FIFO priority 95), and `-d` is the duration. The `-a` auto-analysis mode keeps a trace and prints a summary of the likely contributors when the threshold is hit. Option names and output format may vary by kernel and `rtla` version. Kernel configuration options such as `CONFIG_OSNOISE_TRACER`, `CONFIG_TIMERLAT_TRACER`, and `CONFIG_HWLAT_TRACER` must be enabled.

**Key Points**

- Run these tools on the same kernel configuration, CPU isolation, frequency governor, and BIOS/firmware settings as the production system. Results from a development machine do not transfer.
- A clean synthetic result only bounds platform noise. The application's own locks, memory allocation, page faults, and I/O must still be measured with application-level tracing.

### perf for Scheduling and Interference Analysis

`perf` combines hardware performance counters, software events, and tracepoints.

```bash
# Hardware counters on the isolated core while the workload runs
perf stat -C 2 -e cycles,instructions,cache-misses,LLC-load-misses -- sleep 10

# Scheduler latency
perf sched record -- sleep 10
perf sched latency                 # per-task max/avg delay
perf sched timehist -w             # per-switch timeline with wait and sched delay

# Cache-line sharing between cores (false sharing, contended locks)
perf c2c record -- ./rt_controller
perf c2c report
```

**Key Points**

- Compare `cycles` and `LLC-load-misses` for the critical task with and without aggressor workloads on the other cores. A rise in cycles per instruction with unchanged code paths points to shared-cache or memory-bandwidth interference.
- Sampling mode (`perf record -F ...`) interrupts the workload through performance-monitoring interrupts, which can itself perturb latency. Prefer counting mode (`perf stat`) or event tracing on the critical core when jitter is what is being measured.
- Access to perf is restricted by `kernel.perf_event_paranoid` and capabilities such as `CAP_PERFMON`.

### eBPF, bpftrace, and BCC

eBPF lets you attach small verified programs to tracepoints, kprobes, and uprobes and aggregate results in kernel maps. It is excellent for quick, targeted questions on a live system.

**Example**: scheduler run-queue latency for one task, as a histogram

```bash
sudo bpftrace -e '
tracepoint:sched:sched_wakeup,
tracepoint:sched:sched_wakeup_new
/args->comm == "rt_controller"/
{
    @qtime[args->pid] = nsecs;
}

tracepoint:sched:sched_switch
/@qtime[args->next_pid]/
{
    @sched_lat_us = hist((nsecs - @qtime[args->next_pid]) / 1000);
    delete(@qtime[args->next_pid]);
}

END { clear(@qtime); }
'
```

**Output**

The values below are illustrative.

```text
@sched_lat_us:
[0]        1204 |@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@|
[1]          91 |@@@                                     |
[2, 4)       17 |                                        |
[4, 8)        3 |                                        |
[128, 256)    1 |                                        |
```

The single sample in the 128-256 µs bucket is the kind of rare outlier that average-based tools hide.

**Key Points**

- BCC ships prebuilt tools such as `runqlat`, `runqslower`, `cpudist`, and `offcputime` that cover common latency questions without writing scripts.
- eBPF programs add per-event cost and possible map contention. Use them on development and staging hardware, and on production systems only after measuring their effect on the critical tasks [Unverified for any particular kernel/RT configuration].

### LTTng

LTTng (Linux Trace Toolkit next generation) provides correlated kernel and user-space tracing with lock-free per-CPU ring buffers divided into sub-buffers. A consumer daemon drains full sub-buffers to disk or over the network without stopping producers. Traces are written in CTF (Common Trace Format).

| Component | Role |
| --- | --- |
| `lttng-modules` | Kernel tracer modules (kernel tracepoints, syscalls, kprobes) |
| `lttng-ust` | User-space tracing library (static tracepoints compiled into applications) |
| `lttng-tools` | `lttng` CLI, session daemon, consumer daemons, relay daemon |
| Babeltrace 2 | Command-line reader/converter for CTF |
| Trace Compass | GUI analysis framework with views for scheduling, resources, and custom analyses |

#### Recording Sessions

```bash
lttng create robot-session --output=/var/traces/robot-session

# Bigger, explicit kernel channel: 4 sub-buffers of 2 MiB per CPU, discard when full
lttng enable-channel --kernel --subbuf-size=2M --num-subbuf=4 --discard kchan
lttng enable-event   --kernel --channel=kchan sched_switch,sched_wakeup,irq_handler_entry,irq_handler_exit

lttng enable-event   --userspace 'rt_ctrl:*'
lttng add-context    --userspace --type=vtid --type=procname

lttng start
# ... run the workload ...
lttng stop
lttng destroy

babeltrace2 /var/traces/robot-session | head
```

**Session modes**

| Mode | Command | Use |
| --- | --- | --- |
| Normal (write to disk) | `lttng create` | Bounded test runs |
| Snapshot (flight recorder) | `lttng create --snapshot`, then `lttng snapshot record` | Keep a rolling in-memory window, write it out only when a trigger fires |
| Live | `lttng create --live` | Stream to an analysis process while running |

**Channel buffering modes**

- *Discard* mode drops new events when the buffers are full and counts them. Never block the traced application.
- *Overwrite* mode overwrites the oldest data, the right choice for a flight recorder.

Always check the lost-event counters after a session. A trace with dropped events cannot support claims such as "no event of type X ever occurred".

#### User-Space Instrumentation with LTTng-UST

Macro names below follow the LTTng-UST 2.13 convention (`LTTNG_UST_` prefix). Older releases use unprefixed names such as `TRACEPOINT_EVENT`.

```c
/* rt_tp.h */
#undef LTTNG_UST_TRACEPOINT_PROVIDER
#define LTTNG_UST_TRACEPOINT_PROVIDER rt_ctrl

#undef LTTNG_UST_TRACEPOINT_INCLUDE
#define LTTNG_UST_TRACEPOINT_INCLUDE "./rt_tp.h"

#if !defined(RT_TP_H) || defined(LTTNG_UST_TRACEPOINT_HEADER_MULTI_READ)
#define RT_TP_H

#include <lttng/tracepoint.h>
#include <stdint.h>

LTTNG_UST_TRACEPOINT_EVENT(
    rt_ctrl, cycle_begin,
    LTTNG_UST_TP_ARGS(uint64_t, cycle_id),
    LTTNG_UST_TP_FIELDS(
        lttng_ust_field_integer(uint64_t, cycle, cycle_id)
    )
)

LTTNG_UST_TRACEPOINT_EVENT(
    rt_ctrl, cycle_end,
    LTTNG_UST_TP_ARGS(uint64_t, cycle_id, int64_t, torque_cmd_mNm),
    LTTNG_UST_TP_FIELDS(
        lttng_ust_field_integer(uint64_t, cycle, cycle_id)
        lttng_ust_field_integer(int64_t, torque_mNm, torque_cmd_mNm)
    )
)

#endif /* RT_TP_H */

#include <lttng/tracepoint-event.h>
```

```c
/* rt_tp.c */
#define LTTNG_UST_TRACEPOINT_CREATE_PROBES
#define LTTNG_UST_TRACEPOINT_DEFINE
#include "rt_tp.h"
```

```c
/* in the control loop */
#include "rt_tp.h"

for (uint64_t cycle = 0; ; cycle++) {
    lttng_ust_tracepoint(rt_ctrl, cycle_begin, cycle);
    int64_t torque = control_step();
    lttng_ust_tracepoint(rt_ctrl, cycle_end, cycle, torque);
}
```

```bash
gcc -O2 -o rt_ctrl rt_ctrl.c rt_tp.c -llttng-ust -ldl
```

**Key Points**

- A disabled tracepoint costs only a cheap check. An enabled one serializes the fields into the per-CPU buffer with no locks and no system calls on the fast path.
- Keep payloads small and fixed-size. Avoid string fields in hot paths, because their serialization cost is variable.
- The tracepoint provider registers with the session daemon at process start, so begin tracing sessions before launching the application if the first cycles matter.

### Tracing ROS 2 with ros2_tracing

`ros2_tracing` is the ROS 2 tracing framework built on LTTng. It instruments the ROS 2 client libraries so that trace data can reconstruct how nodes, executors, callbacks, and messages behave over time. A paper describing its design and overhead evaluation is *ros2_tracing: Multipurpose Low-Overhead Framework for Real-Time Tracing of ROS 2* (Bédard et al., 2022). Overhead should still be re-measured on your own platform and middleware.

| Package | Role |
| --- | --- |
| `tracetools` | Tracepoint definitions and instrumentation called from `rclcpp`, `rcl`, and `rmw` |
| `tracetools_trace` | `ros2 trace` command and Python API to configure and control LTTng sessions |
| `tracetools_launch` | `Trace` launch action to start and stop tracing from launch files |
| `tracetools_analysis` | Python tools (pandas-based) and converters for analyzing traces |
| `tracetools_test`, `test_tracetools` | Test helpers for tracing-related tests |

#### Setup and Verification

```bash
sudo apt install lttng-tools liblttng-ust-dev python3-babeltrace python3-lttng

# Build ROS 2 with LTTng installed (tracing support is enabled when LTTng is found),
# then check:
ros2 run tracetools status
# expected: "Tracing enabled"
```

Kernel tracing also needs the `lttng-modules` package and membership in the `tracing` group (or root).

#### Recording

```bash
# Interactive: start the session, press Enter to begin, press Enter again to stop
ros2 trace -s rt_control -k sched_switch sched_wakeup irq_handler_entry irq_handler_exit
```

Options vary slightly between ROS 2 distributions. Check `ros2 trace --help`.

```python
# launch/traced_control.launch.py
from launch import LaunchDescription
from launch_ros.actions import Node
from tracetools_launch.action import Trace


def generate_launch_description():
    return LaunchDescription([
        Trace(
            session_name='rt_control',
            events_ust=['ros2:*'],
            events_kernel=['sched_switch', 'sched_wakeup', 'sched_waking'],
        ),
        Node(package='my_robot_control', executable='controller', name='controller'),
        Node(package='my_robot_perception', executable='detector', name='detector'),
    ])
```

The session is stopped and destroyed when the launch finishes. Traces are stored under `~/.ros/tracing/` by default.

#### Important Tracepoints

| Tracepoint | Meaning |
| --- | --- |
| `ros2:rclcpp_publish`, `ros2:rcl_publish`, `ros2:rmw_publish` | A message goes down the stack towards the middleware |
| `ros2:rmw_take`, `ros2:rcl_take`, `ros2:rclcpp_take` | A message is taken from the middleware |
| `ros2:callback_start`, `ros2:callback_end` | Execution window of a subscription, timer, service, or client callback |
| `ros2:rcl_timer_init`, `ros2:rclcpp_timer_callback_added` | Timer creation and linkage to callbacks |
| `ros2:rclcpp_executor_wait_for_work`, `ros2:rclcpp_executor_get_next_ready`, `ros2:rclcpp_executor_execute` | Executor scheduling behavior (present in newer distributions) |
| `ros2:rcl_init`, `ros2:rcl_node_init`, `ros2:rcl_publisher_init`, `ros2:rcl_subscription_init` | Graph construction metadata needed to interpret the trace |

```mermaid
sequenceDiagram
    participant Pub as Publisher node
    participant RMW as RMW and DDS
    participant Sub as Subscriber executor
    Pub->>Pub: rclcpp_publish
    Pub->>Pub: rcl_publish
    Pub->>RMW: rmw_publish
    RMW-->>Sub: DDS delivery
    Sub->>Sub: rclcpp_executor_get_next_ready
    Sub->>RMW: rmw_take
    Sub->>Sub: rcl_take and rclcpp_take
    Sub->>Sub: callback_start
    Sub->>Sub: callback_end
```

The interval from `rmw_publish` (publisher side) to the matching `rmw_take` on the subscriber approximates communication delay $D_k$, the interval from data being available to `callback_start` approximates executor queuing $Q_k$, and `callback_start` to `callback_end` gives $C_k$ in the chain-latency formula.

#### Analysis in Python

```python
import pandas as pd
from tracetools_analysis.loading import load_file
from tracetools_analysis.processor.ros2 import Ros2Handler
from tracetools_analysis.utils.ros2 import Ros2DataModelUtil

events = load_file('~/.ros/tracing/rt_control')        # directory of the CTF trace
handler = Ros2Handler.process(events)
util = Ros2DataModelUtil(handler.data)

for callback_obj, symbol in util.get_callback_symbols().items():
    df = util.get_callback_durations(callback_obj)      # columns: timestamp, duration
    if df.empty:
        continue
    ms = pd.to_timedelta(df['duration']).dt.total_seconds() * 1e3
    print(f"{symbol[:60]:<60} n={len(ms):>7} "
          f"mean={ms.mean():7.3f} p99={ms.quantile(0.99):7.3f} "
          f"p99.9={ms.quantile(0.999):7.3f} max={ms.max():7.3f} ms")
```

The API surface of `tracetools_analysis` can change between distributions, so consult the package documentation for the release in use.

**Output**

The following values are illustrative.

```text
controller::TimerCallback                                     n=  60000 mean=  0.084 p99=  0.121 p99.9=  0.190 max=  0.244 ms
detector::ImageCallback                                       n=   1800 mean= 18.402 p99= 31.770 p99.9= 44.912 max= 57.308 ms
```

#### Other ROS 2 Timing Tools

- **Trace Compass** (including ROS 2 analyses available in its incubator) can display executor and callback timelines alongside kernel scheduling, making it possible to see which kernel event preempted a callback.
- **CARET**, developed by TIER IV for Autoware, builds on `ros2_tracing` and LTTng to analyze latency along declared node paths (chains), including callback, communication, and executor delays.
- `ros2 topic hz`, `ros2 topic delay` (uses message header stamps), and `ros2 topic bw` give quick, coarse checks. They run in a normal ROS 2 process and are not suitable as timing evidence for hard real-time paths.
- `performance_test` (Apex.AI) and NVIDIA's `ros2_benchmark` measure transport and pipeline throughput and latency under controlled conditions.

**Key Points**

- Message-to-callback correlation relies on identifiers and timestamps recorded by the tracepoints (for example message pointers and source timestamps). Zero-copy transports, intra-process communication, and some middleware options change what can be linked, so validate the analysis on a known scenario.
- For real-time nodes, avoid `RCLCPP_INFO` logging and memory allocation in the control path. Trace instead, and log from a non-real-time thread.

### Tracing on Microcontrollers and RTOSs

#### Cycle Counter (DWT) Profiling

Arm Cortex-M3/M4/M7/M33 cores include the DWT cycle counter `CYCCNT` (not available on Cortex-M0/M0+). It provides a 32-bit, cycle-resolution timestamp with nearly zero read cost.

**Example**

```c
#include "stm32f4xx.h"     /* or the CMSIS device header for your MCU */
#include <stdint.h>

typedef struct {
    uint32_t start, min, max, count;
    uint64_t sum;
} probe_t;

static inline void cyccnt_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;   /* enable trace block */
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
    /* Some Cortex-M7 parts additionally require unlocking: DWT->LAR = 0xC5ACCE55; */
}

static inline void probe_begin(probe_t *p) { p->start = DWT->CYCCNT; }

static inline void probe_end(probe_t *p)
{
    uint32_t d = DWT->CYCCNT - p->start;     /* unsigned subtraction is wrap-safe */
    if (p->count == 0 || d < p->min) p->min = d;
    if (d > p->max) p->max = d;
    p->sum += d;
    p->count++;
}

static probe_t p_ctrl;

void TIM2_IRQHandler(void)
{
    probe_begin(&p_ctrl);
    control_step();
    probe_end(&p_ctrl);
    TIM2->SR = 0;
}
```

`CYCCNT` wraps after $2^{32}$ cycles, which is about 25.6 s at 168 MHz, so only measure intervals shorter than the wrap period. Convert cycles to time with $t = \text{cycles} / f_{core}$.

#### GPIO Toggling

Setting a pin high at the start and low at the end of a task (or ISR) and capturing it with an oscilloscope or logic analyzer gives a ground-truth view of timing without any software trace buffer. It is the preferred technique for cross-checking a software tracer and for measuring jitter of physical outputs such as PWM, step pulses, or fieldbus cycle starts. Its limit is the number of available pins and the lack of rich context.

#### RTOS Scheduler Tracing

Commercial and open tools (SEGGER SystemView, Percepio Tracealyzer) plus Zephyr's tracing subsystem (with CTF, SystemView, and Tracealyzer backends) record task switches, ISR entry/exit, and kernel-object events (queues, semaphores, mutexes) into a RAM buffer that is streamed out via SWO, SEGGER RTT, or a UART.

FreeRTOS exposes trace macros that the kernel calls at each scheduling event:

```c
/* FreeRTOSConfig.h */
#define configUSE_TRACE_FACILITY   1
extern void trace_task_event(uint8_t kind, uint32_t task_number);
#define traceTASK_SWITCHED_IN()    trace_task_event(1, uxTaskGetTaskNumber(pxCurrentTCB))
#define traceTASK_SWITCHED_OUT()   trace_task_event(0, uxTaskGetTaskNumber(pxCurrentTCB))
```

```c
/* trace.c */
#include <stdatomic.h>
#include <stdint.h>
#include "stm32f4xx.h"

#define TRACE_SLOTS 1024u            /* power of two */

typedef struct { uint32_t cyc; uint16_t task; uint8_t kind; uint8_t pad; } trace_ev_t;

static trace_ev_t   trace_buf[TRACE_SLOTS];
static atomic_uint  trace_idx;

void trace_task_event(uint8_t kind, uint32_t task_number)
{
    unsigned i = atomic_fetch_add_explicit(&trace_idx, 1u, memory_order_relaxed);
    trace_ev_t *e = &trace_buf[i & (TRACE_SLOTS - 1u)];
    e->cyc  = DWT->CYCCNT;
    e->task = (uint16_t)task_number;
    e->kind = kind;
}
```

The buffer overwrites its oldest entries, so a debugger or a fault handler can read the last 1024 scheduling events after a failure. Tasks need unique numbers set with `vTaskSetTaskNumber`. The atomic index relies on the core supporting exclusive-access instructions (Cortex-M3 and above).

#### Hardware Trace: ITM/SWO, ETM, Intel PT

| Technology | What it gives | Notes |
| --- | --- | --- |
| ITM/SWO | Low-bandwidth timestamped software and hardware events over a single pin | Bandwidth limited; event counts must be small |
| ETM / ETB / MTB (Arm CoreSight) | Compressed instruction-flow trace, optionally data trace | Needs a trace-capable debug probe or on-chip buffer; the core is unaffected |
| Intel Processor Trace | Control-flow trace on x86 with very low CPU overhead | Used through `perf record -e intel_pt//` and similar tools; produces large data volume |
| Arm CoreSight on Linux | ETM trace collected into ETR/ETF buffers | Used through `perf record -e cs_etm//` on supported SoCs |
| Lauterbach TRACE32 | Commercial debug and trace environment | Supports long trace recording and timing analysis |

Hardware instruction trace supports worst-case path analysis, code-coverage measurement, and post-mortem investigation of rare events with essentially no effect on timing, which makes it the gold standard when available.

### Tracing Across Processors, Machines, and Partitions

Modern robots combine a Linux application processor, real-time cores or microcontrollers, drives on a fieldbus, and sometimes a hypervisor hosting several guest systems (a mixed-criticality system, where functions of different safety criticality share one platform). Timing problems often sit at the boundaries.

- Give every tracer a common time base. Options include a shared hardware timer, PTP-disciplined clocks (`ptp4l` and `phc2sys`), or periodic sync pulses recorded by all tracers on a shared GPIO.
- Network captures with hardware timestamps (for example Wireshark on EtherCAT, PROFINET, or DDS/RTPS traffic) reveal wire-level timing that host-side tracers cannot see.
- On Xen, `xentrace` and `xenalyze` expose hypervisor scheduling and VM-exit events.
- Trace data from a higher-criticality partition should flow one way (write-only ring buffer) to lower-criticality consumers, so a slow or faulty consumer cannot back-pressure or corrupt the producer.
- Trace Compass and similar frameworks can align traces from several sources once per-source clock offsets are known. Validate the alignment with a known event, such as a pulse recorded by both systems.

### Statistical Analysis of Timing Data

#### Distributions, Not Means

Report at least: sample count $n$, minimum, median, p99, p99.9, p99.99, maximum, and the number of samples above the deadline or budget.

```python
import numpy as np

lat_us = np.loadtxt("lat.csv", dtype=np.int64) / 1000.0
qs = [50, 90, 99, 99.9, 99.99]
print(f"n={lat_us.size}")
for q, v in zip(qs, np.percentile(lat_us, qs)):
    print(f"p{q:<6} {v:9.1f} us")
print(f"max     {lat_us.max():9.1f} us")
print(f"> 200 us: {(lat_us > 200).sum()}")
```

**Output**

The values are illustrative.

```text
n=600000
p50          8.0 us
p90         11.0 us
p99         17.0 us
p99.9       42.0 us
p99.99      96.0 us
max        187.0 us
> 200 us: 0
```

#### How Many Samples Are Enough?

To observe at least one occurrence of an event of per-sample probability $p$ with confidence $c$, the number of independent samples needed is:

$$n \ge \frac{\ln(1-c)}{\ln(1-p)}$$

**Example**

For $p = 10^{-6}$ and $c = 0.99$: $n \ge \ln(0.01)/\ln(1-10^{-6}) \approx 4.6 \times 10^6$ samples. At 1 kHz this takes about 4600 s, roughly 77 minutes of runtime, assuming independent samples.

**Key Points**

- Observing no deadline miss in $n$ samples does not prove a bound. It only bounds the miss probability statistically, and only if the test load covers the worst-case operating conditions.
- Worst cases are often correlated with rare conditions (thermal throttling, garbage-collected or allocator-heavy phases, bursty network traffic, firmware SMIs). Design test scenarios to provoke them.

#### Extreme-Value Approaches

Measurement-based probabilistic timing analysis (MBPTA) fits extreme-value distributions (Gumbel, or a Generalized Pareto distribution in peaks-over-threshold form) to measured execution times to estimate a probabilistic WCET (pWCET) at a very low exceedance probability. These methods require that the measured samples satisfy statistical assumptions (typically independent and identically distributed behavior, confirmed with statistical tests). Systems with strong input-dependent or history-dependent execution paths often violate these assumptions, so validity must be demonstrated for each case.

### Workflow for Real-Time Timing Investigations

```mermaid
flowchart TD
    A[Define timing requirement and budget] --> B[Baseline measurement with cyclictest or rtla, no load]
    B --> C{Within budget?}
    C -- Yes --> D[Stress test with worst-case load and interference generators]
    C -- No --> E[Trace around the violation with ftrace or LTTng]
    D --> F{Within budget?}
    F -- Yes --> G[Record evidence and add regression gate to CI]
    F -- No --> E
    E --> H[Identify cause such as IRQ, SMI, lock, priority inversion, page fault, cache or memory contention]
    H --> I[Fix with affinity, priority, design or configuration change]
    I --> B
```

#### Worked Diagnosis: Intermittent 3 ms Overrun in a 1 kHz Control Loop

**Symptom**: a SCHED_FIFO control thread on an isolated core occasionally misses its release by about 3 ms while a ROS 2 perception pipeline runs on other cores.

| Step | Tool and action | Finding (illustrative) | Conclusion |
| --- | --- | --- | --- |
| 1 | `cyclictest` on the isolated core with no load | Max 25 µs | Platform baseline is good |
| 2 | `cyclictest` while `stress-ng` and the camera pipeline run | Max 3.1 ms, rare | The load triggers the problem |
| 3 | `rtla timerlat top -a 500 -c 2` | Thread latency spike with large IRQ-side component | Delay occurs before the thread runs |
| 4 | `trace-cmd record -e irq -e sched` with the app freezing the trace at 500 µs (`tracing_on`) | A network-card IRQ handler and a long softirq execute on the control core | Interrupt affinity is not confined |
| 5 | Move IRQs via `irqaffinity=` on the kernel command line and per-IRQ `smp_affinity`, then re-run step 2 | Max 60 µs | Problem fixed |
| 6 | Add `timerlat` and a 1 h stress run to the CI hardware-in-the-loop job | Gate p99.9 and max | Regression protection |

The exact findings depend on the platform. The method, narrowing from platform to application to root cause and then converting the fix into a regression test, is what transfers.

### Production and Fleet Use

- **Flight recorder**: keep a rolling ring buffer in overwrite mode (LTTng snapshot mode, ftrace buffer with `tracing_on` freezing) and save it only when a fault, deadline miss, or safe-stop occurs. This keeps steady-state storage and I/O costs low.
- **Budget the observer**: set limits for event rate, buffer memory, and CPU overhead, and verify them as part of the timing analysis.
- **Keep bulk I/O off critical cores**: run trace consumers, compression, and uploaders on housekeeping cores with low priority.
- **Metadata**: tag traces with software version, kernel configuration, hardware revision, and clock-sync state so that field traces can be compared against lab baselines.
- **Fleet observability**: non-real-time services can export standard telemetry (for example OpenTelemetry traces and metrics) for fleet-level dashboards. Keep this separate from the hard real-time data path.
- **Security and privacy**: tracing interfaces (tracefs, perf, eBPF, LTTng) need elevated privileges and expose process names, addresses, and timing. Restrict access by capabilities or groups, disable unneeded tracing interfaces in production images, and treat trace files as sensitive data.

### Tracing as Safety and Certification Evidence

- Timing evidence from tracers supports worst-case execution time arguments, scheduling analysis validation, and freedom-from-interference claims. A tool whose output is used as verification evidence may itself need justification: ISO 26262-8 defines tool confidence levels (TCL) based on tool impact and tool error detection, and IEC 61508-3 classifies software tools (T1 to T3).
- Combine measurement with analysis. Measurement shows observed behavior under specific conditions, while static or hybrid WCET analysis (for example with AbsInt aiT or Rapita RapiTime) argues about bounds across all paths. Cross-check them.
- Retain the test scenario, tool version, configuration, and raw traces as traceable evidence.
- If tracing is part of the safety function (for example an event data recorder), it becomes a safety-related element with its own requirements. If it is only a diagnostic aid, demonstrate that it cannot interfere with safety functions.

### Common Pitfalls

- Using logging calls (printf, `RCLCPP_INFO`) inside the real-time loop and calling it "tracing".
- Reporting averages or medians instead of tail percentiles and maxima.
- Measuring loop-to-loop intervals instead of latency against the ideal release time, which hides accumulated delay (coordinated omission).
- Running the function or `function_graph` tracer for timing validation, then mistaking its overhead for application behavior.
- Testing on an idle system or different kernel/firmware configuration from the target.
- Ignoring lost-event counters and then inferring that events "never happened".
- Mixing clocks (per-CPU `local` clock, wall-clock time, vendor tick counters) without correlation, producing misleading orderings.
- Allocating memory, taking locks, or doing file I/O in the trace path on the real-time thread.
- Forgetting that perf sampling, eBPF programs, and trace consumers also consume CPU and cache on the measured cores.
- Leaving debug-only instrumentation disabled in tests but enabled in the field (or the reverse), so the timing validated is not the timing deployed.
- Concluding from a clean short test that a rare worst case cannot occur.
- Leaving tracing interfaces open to unprivileged users on deployed robots.

### Design Checklist

1. Write down the timing requirements: period, deadline, tolerated jitter, and allowed miss probability for each real-time function.
2. Choose the observers: hardware probes for ground truth, LTTng/ftrace for kernel and user events, `ros2_tracing` for ROS 2 semantics, RTOS tracers on microcontrollers.
3. Define a common time base and verify clock alignment between all tracers.
4. Budget tracing overhead (event rate, payload size, CPU share, buffer memory) and validate it with and without tracing enabled.
5. Instrument with static tracepoints at well-defined points: release, start, end, message publish/take, mode changes, and faults.
6. Establish baselines with `cyclictest` and `rtla` using production kernel, isolation, and firmware settings.
7. Stress under worst-case load, including interference generators and I/O bursts, and run long enough for the required confidence.
8. Automate threshold detection and trace freezing (flight recorder) so that rare events are captured with their cause.
9. Report distributions and tails, check lost-event counters, and keep the raw traces as evidence.
10. Put timing regression gates into CI on hardware-in-the-loop runners, and re-run them after kernel, driver, middleware, or configuration changes.

**Conclusion**

Real-time tracing answers the question that logs and averages cannot: what exactly happened, in what order, and how late, in the rare cycles where deadlines are missed. The practical toolchain combines low-overhead event tracing (ftrace, LTTng, `ros2_tracing`, RTOS tracers), platform noise measurement (`cyclictest`, `rtla`), targeted investigation (perf, eBPF), and hardware ground truth (GPIO, ETM, logic analyzers). Sound practice depends on the same principles throughout: measure against the ideal schedule, look at tail percentiles instead of means, keep the probe effect inside a budget, synchronize clocks, and convert every finding into an automated regression test and a documented piece of evidence.

**Related Topics**

- Linux PREEMPT_RT configuration, CPU isolation, and IRQ affinity tuning
- Worst-Case Execution Time (WCET) analysis: static, measurement-based, and probabilistic (pWCET)
- Real-time ROS 2: executors, callback groups, and middleware (DDS) tuning
- Mixed-criticality systems, hypervisors, and cross-partition timing analysis
- Hardware performance counters and memory-interference analysis (cache and bandwidth partitioning)
- Kernel eBPF programming for latency diagnosis
- Trace Compass custom analyses and CTF trace processing with Babeltrace 2
- Zephyr and FreeRTOS tracing backends, SEGGER SystemView, and Percepio Tracealyzer
- CoreSight, ETM, and Intel Processor Trace for instruction-level trace
- Time synchronization with PTP and fieldbus distributed clocks
- Hardware-in-the-loop timing regression testing in CI
- Tool qualification for timing evidence (ISO 26262-8, IEC 61508-3)
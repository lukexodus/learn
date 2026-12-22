## Latency and Throughput Analysis


### Overview

**Latency** is the time one unit of work takes to travel through a system, from a defined start event to a defined end event. **Throughput** is the number of units of work the system completes per unit time. The two are linked through queueing, so improving one often changes the other.

| Term | Definition | Typical robotics example |
| --- | --- | --- |
| **Latency** | Time from a start event to an end event for one item | Camera exposure to motor command |
| **Response time** | Wait time plus service time at a resource | Time a message sits in a subscriber queue plus its callback duration |
| **Service time** ($S$) | Time a resource spends actually processing one item | Execution time of a control callback |
| **Wait (queueing) time** ($W_q$) | Time spent waiting for the resource | Time a callback waits for the executor |
| **Throughput** ($X$) | Completed items per second | Point clouds processed per second |
| **Bandwidth** | Maximum data rate of a link or channel | 1 Gbit/s Ethernet link |
| **Goodput** | Useful application data rate after protocol overhead and retransmissions | Payload bytes delivered per second over DDS |
| **Jitter** | Variation of latency or of event timing around its ideal | Deviation of a 1 kHz control release time |
| **Utilization** ($U$) | Fraction of time a resource is busy | CPU core busy 70% of the time |
| **Saturation** | Work waiting because a resource is fully used | Run-queue length, queue depth |
| **Capacity** | Maximum sustainable throughput under stated conditions | Frames per second before queues grow without bound |

A robot is a hard case for performance analysis. A 1 kHz joint controller has a $1$ ms budget, a perception pipeline must sustain camera frame rates, and safety functions have deadline requirements measured against *worst-case* behavior, not averages. A system with excellent mean latency but a heavy tail can still be unsafe or unstable.

### Fundamental Relationships

#### Latency Decomposition

End-to-end latency through $m$ stages is the sum of per-stage transport delay, queueing wait, and service time:

$$L_{e2e} = \sum_{k=1}^{m} \left( d_k + w_k + s_k \right)$$

A sampling profiler mostly estimates $s_k$. Latency analysis must also find $d_k$ (copies, serialization, network, DMA) and $w_k$ (scheduling, queues, locks), which usually dominate the tail.

#### Little's Law

For any stable system in steady state:

$$L = \lambda W$$

where $L$ is the average number of items in the system, $\lambda$ is the arrival (and, in steady state, throughput) rate, and $W$ is the average time an item spends in the system. It makes no assumption about arrival or service distributions.

Examples:

- A topic delivers $\lambda = 200$ msg/s and the average time from publish to callback completion is $W = 15$ ms. Then $L = 200 \times 0.015 = 3$ messages are in flight on average.
- If you measure $L = 12$ queued items and $\lambda = 400$ items/s, the average time in the system is $W = 12/400 = 30$ ms.

Use it as a sanity check on measurements: if measured throughput, queue depth, and latency do not satisfy $L = \lambda W$, one of the measurements (or the stability assumption) is wrong.

#### Utilization Law and Bottlenecks

For a resource with $m$ identical servers (cores, threads, DMA channels), throughput $X$ and mean service time $S$:

$$U = \frac{X \, S}{m}$$

The maximum throughput of a pipeline is limited by its slowest stage:

$$X_{max} = \min_k \frac{m_k}{S_k}$$

Pipelining raises throughput toward $X_{max}$, but it does not reduce the latency of a single item, which remains at least $\sum_k s_k$.

#### Queueing Behavior and the Utilization Knee

The simplest model is **M/M/1** (Poisson arrivals at rate $\lambda$, exponential service at rate $\mu = 1/S$, one server, utilization $\rho = \lambda/\mu < 1$):

$$W = \frac{1}{\mu - \lambda}, \qquad W_q = \frac{\rho}{\mu - \lambda}, \qquad L = \frac{\rho}{1-\rho}$$

The response-time distribution is exponential, $P(T > t) = e^{-(\mu-\lambda)t}$, so the $p$-th percentile is

$$t_p = \frac{-\ln(1-p)}{\mu - \lambda}$$

For a general service-time distribution (**M/G/1**), the Pollaczek–Khinchine formula gives the mean wait:

$$W_q = \frac{\lambda \, E[S^2]}{2(1-\rho)}$$

Two consequences matter in practice:

1. Latency grows nonlinearly as $\rho \to 1$, with a "hockey stick" shape.
2. Service-time **variance** matters. For deterministic service (M/D/1), $E[S^2] = S^2$ and the mean wait is half that of M/M/1 at the same utilization. Real periodic robot workloads are closer to deterministic than Poisson, so M/M/1 is a conservative illustration and not a prediction.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="knee-title">
<title id="knee-title">Latency versus Utilization, M/M/1 (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Latency versus Utilization, M/M/1 (svg_diagram)</text>
<path d="M 60 270 H 720" fill="none" stroke="currentColor" stroke-width="1.5" />
<path d="M 60 270 V 30" fill="none" stroke="currentColor" stroke-width="1.5" />
<polyline points="60,250 200,245 340,236.7 410,230 480,220 550,203.3 620,170 655,136.7 690,70 697,47.8" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M 585 270 V 30" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<text x="592" y="46" font-size="11" fill="currentColor">knee: roughly 0.7 to 0.8</text>
<text x="60" y="288" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="410" y="288" text-anchor="middle" font-size="11" fill="currentColor">0.5</text>
<text x="690" y="288" text-anchor="middle" font-size="11" fill="currentColor">0.9</text>
<text x="390" y="308" text-anchor="middle" font-size="12" fill="currentColor">utilization (rho)</text>
<text x="52" y="254" text-anchor="end" font-size="11" fill="currentColor">1x</text>
<text x="52" y="174" text-anchor="end" font-size="11" fill="currentColor">5x</text>
<text x="52" y="74" text-anchor="end" font-size="11" fill="currentColor">10x</text>
<text x="20" y="150" font-size="12" fill="currentColor" transform="rotate(-90 20 150)">response time (multiples of S)</text>
</svg>

**Example:** a table of M/M/1 predictions for a single worker that can serve $\mu = 1000$ items/s (mean service time 1 ms):

```python
# mm1_table.py : analytic M/M/1 predictions for a single worker
import math

mu = 1000.0                                   # service rate (items/s), S = 1 ms
print(f"{'lambda':>8}{'rho':>7}{'W_ms':>9}{'L':>8}{'Wq_ms':>9}{'p99_ms':>9}")
for lam in (500, 800, 900, 950, 990):
    rho = lam / mu
    W = 1.0 / (mu - lam)                      # mean response time (s)
    L = lam * W                               # Little's Law
    Wq = rho * W                              # mean wait in queue (s)
    p99 = math.log(100.0) / (mu - lam)        # 99th percentile response time (s)
    print(f"{lam:>8.0f}{rho:>7.2f}{W * 1e3:>9.2f}{L:>8.2f}{Wq * 1e3:>9.2f}{p99 * 1e3:>9.2f}")
```

**Output:**

```text
  lambda    rho     W_ms       L    Wq_ms   p99_ms
     500   0.50     2.00    1.00     1.00     9.21
     800   0.80     5.00    4.00     4.00    23.03
     900   0.90    10.00    9.00     9.00    46.05
     950   0.95    20.00   19.00    19.00    92.10
     990   0.99   100.00   99.00    99.00   460.52
```

At 50% utilization the mean response is 2 ms. At 90% it is 10 ms, and the 99th percentile is 46 ms for work that takes 1 ms of actual service. Operating a latency-critical stage near saturation turns small load fluctuations into large delays.

#### Scalability Limits

Amdahl's law bounds speedup when a fraction $p$ of the work is parallelizable across $N$ workers:

$$S(N) = \frac{1}{(1-p) + \dfrac{p}{N}}$$

The **Universal Scalability Law** adds a coherency (cross-talk) penalty $\beta$ to the contention term $\alpha$:

$$C(N) = \frac{N}{1 + \alpha (N-1) + \beta N (N-1)}$$

With $\beta > 0$, throughput peaks and then *declines* as workers increase, which happens with heavily shared locks or cache-line contention. This is a modeling framework to fit measured throughput against worker count, not a guarantee for any particular system.

#### The Latency and Throughput Trade-Off: Batching

Processing items in batches of size $b$ with a fixed per-batch overhead $o$ and per-item cost $c$ gives throughput

$$X(b) = \frac{b}{o + b\,c}$$

Illustrative values $o = 200\ \mu s$ and $c = 10\ \mu s$:

| Batch size $b$ | Batch processing time | Throughput | Notes |
| --- | --- | --- | --- |
| 1 | 210 µs | about 4,762 items/s | Lowest per-item latency |
| 10 | 300 µs | about 33,333 items/s | 7x throughput |
| 50 | 700 µs | about 71,429 items/s | 15x throughput, but each item also waits for its batch to fill |

Batching amortizes overhead and raises throughput, but the latency of the *first* item in a batch also includes the time to accumulate the batch. For control paths, use small or no batching. For bulk data paths (logging, map building), batching is usually the right choice.

### Latency Statistics

#### Why Averages Are Not Enough

A mean hides the tail. Report the distribution:

| Statistic | Use |
| --- | --- |
| Median (p50) | Typical behavior |
| p95, p99, p99.9 | Tail behavior, deadline-risk estimate |
| Maximum | Observed worst case (bounded only by observation time, not by guarantees) |
| Standard deviation | Weak summary for skewed distributions |
| Deadline miss rate $r_{miss}$ | Fraction of items exceeding the deadline $D$ |

$$r_{miss} = \frac{\left|\{ i : x_i > D \}\right|}{m}$$

The observed maximum is *not* the worst-case execution time (WCET). A measured maximum is a lower bound on the true worst case. Safety arguments need analysis or bounded-by-design mechanisms in addition to measurement.

#### Tail Amplification

Tail behavior compounds in two ways:

- **Fan-out**: If a result depends on $n$ independent parallel components and each exceeds its own $p$-th percentile with probability $1-p$, the probability that *at least one* is slow is

$$1 - p^{n}$$

With $p = 0.99$ and $n = 100$, this is $1 - 0.99^{100} \approx 0.634$. A per-component 1% tail becomes a 63% probability that the combined result sees a tail event.

- **Sequential composition**: Percentiles do not add. The p99 of a sum of stages is not the sum of the stages' p99 values. Measure end-to-end distributions directly.

For a budget split, if stage budgets satisfy $\sum_k B_k = D$, the end-to-end deadline miss probability is bounded by the union bound

$$P(L_{e2e} > D) \le \sum_{k=1}^{m} P(L_k > B_k)$$

which is valid because exceeding $D$ requires at least one stage to exceed its own budget.

#### Sample Counts

A stable estimate of a tail percentile needs enough samples in the tail. As a rule of thumb [Inference], collect at least about $10/(1-q)$ samples for percentile $q$: 1,000 samples for p99 and 10,000 for p99.9, which yields only about 10 samples above p99.9. Ten samples are a weak basis, so extend the duration and repeat runs when the tail matters. Use bootstrap resampling to attach confidence intervals to tail percentiles.

#### Histograms

Store latency distributions as **log-scaled histograms** (for example HdrHistogram-style buckets with bounded relative error) instead of raw means:

- Histograms are cheap to record on a hot path (an index computation and an increment).
- Histograms from different runs, threads, or hosts can be **merged**, whereas percentiles cannot be averaged.
- They bound memory regardless of run duration.

#### Coordinated Omission

A common measurement error: a closed-loop benchmark sends the next request only after the previous one returns. When the system stalls, the benchmark *stops generating load*, so it records only one slow sample, while many requests that *should* have been issued during the stall are never measured. Reported percentiles then look far better than the experience of a real client or a periodic robot task whose releases keep arriving on schedule.

The fix is to measure latency from the **intended** start time on a fixed schedule (open-loop), not from when the request was actually sent.

**Example:** simulate both measurement styles for a source that intends one request every 10 ms, with 1 ms service time and a single 1,000 ms stall at request 500:

```python
# coordinated_omission.py
N, PERIOD, SERVICE, STALL_AT, STALL = 1000, 10.0, 1.0, 500, 1000.0   # times in ms


def service_time(i):
    return STALL if i == STALL_AT else SERVICE


def pct(sorted_vals, per_mille):
    """Nearest-rank percentile; per_mille=999 means p99.9 (integer math avoids float error)."""
    n = len(sorted_vals)
    rank = max(1, -((-per_mille * n) // 1000))     # ceiling division
    return sorted_vals[rank - 1]


# Closed loop: records only the service time of each request (what a naive benchmark sees)
closed = sorted(service_time(i) for i in range(N))

# Open loop: requests are intended at i * PERIOD; one server handles them in order
open_lat, free_at = [], 0.0
for i in range(N):
    intended = i * PERIOD
    start = max(intended, free_at)
    finish = start + service_time(i)
    free_at = finish
    open_lat.append(finish - intended)
open_lat.sort()

print(f"{'metric':<10}{'closed-loop':>15}{'open-loop':>13}")
for label, pm in (("p50", 500), ("p99", 990), ("p99.9", 999), ("max", 1000)):
    print(f"{label:<10}{pct(closed, pm):>12.1f} ms{pct(open_lat, pm):>10.1f} ms")
```

**Output:**

```text
metric        closed-loop    open-loop
p50                1.0 ms       1.0 ms
p99                1.0 ms     910.0 ms
p99.9              1.0 ms     991.0 ms
max             1000.0 ms    1000.0 ms
```

The closed-loop view reports a p99 of 1 ms, while the open-loop view shows that 111 of the 1,000 scheduled requests (11%) were delayed by the stall, giving a p99 of 910 ms. The open-loop result reflects what scheduled consumers actually experience.

### Measurement Methodology

#### Define the Metric Precisely

Write down the start event, the end event, and the clock for each:

| Question | Why it matters |
| --- | --- |
| What is the start event? Sensor exposure, hardware interrupt, driver read, `publish()` call? | The same "latency" differs by milliseconds depending on the start point |
| What is the end event? Callback entry, callback exit, actuator write, physical motion? | Callback entry does not include processing time |
| Which clock? | Mixing clock domains (wall clock versus monotonic, host A versus host B) corrupts results |
| What load and operating mode? | Latency depends on utilization (see the knee above) |
| Which statistic and what sample count? | Tail percentiles need enough samples |

#### Run Protocol

1. **Fix the environment**: CPU frequency governor (`performance`), turbo and power-saving settings, thermal state, kernel and real-time configuration, CPU isolation and affinity, background services, and network configuration.
2. **Warm up** before recording (caches, JIT, lazy initialization, page faults, DDS discovery).
3. **Hold steady-state load** long enough to capture rare events, and repeat runs to estimate run-to-run variation.
4. **Use a monotonic high-resolution clock** (`CLOCK_MONOTONIC`) in a single clock domain per comparison. Across hosts, use PTP or NTP synchronization and quantify the residual offset [Inference: residual offset bounds cross-host precision].
5. **Keep instrumentation off the critical path**: preallocated buffers, no logging, no allocation, and no formatting inside the measured loop.
6. **Record raw samples or histograms**, never only a mean.
7. **Validate with Little's law**: check that $L = \lambda W$ holds across independently measured quantities.
8. **Compare configurations as distributions**, using confidence intervals, not single numbers.

#### Open-Loop versus Closed-Loop Load

| Mode | Behavior | Use |
| --- | --- | --- |
| **Closed loop** | Next request issued after previous completes | Measuring maximum sustainable throughput of a saturated system |
| **Open loop** | Requests issued on a fixed schedule independent of responses | Measuring latency under a given offered load, matching periodic robot workloads |

Sensors and control timers behave like open-loop sources. They do not wait for the consumer, so use open-loop methodology for latency claims.

#### Load Sweeps

Sweep offered load from low to above capacity and plot latency percentiles and achieved throughput against offered load. The result shows:

- the **knee**, where tail latency starts to rise sharply;
- the **saturation point**, where achieved throughput stops following offered load;
- the **overload behavior** (drops, backpressure, unbounded queue growth, or collapse).

Keep operating points comfortably below the knee for latency-critical paths.

### Sources of Latency in Robot Systems

| Layer | Contributions | Diagnostic approaches |
| --- | --- | --- |
| **Sensor and actuator hardware** | Exposure and readout time, sensor filtering, ADC, bus transfer, motor driver and mechanical response | Datasheets, hardware timestamps, loopback or external measurement (oscilloscope, logic analyzer) |
| **Driver and interrupt path** | Interrupt coalescing, DMA, USB frame scheduling, kernel driver queues, SMIs | Kernel tracing, IRQ statistics, `perf`, hardware timestamps |
| **OS scheduling** | Wake-up latency, run-queue wait, preemption by other tasks and IRQs, CPU idle-state exit, frequency scaling, page faults, migration | `cyclictest`, scheduler tracing, eBPF run-queue histograms |
| **Memory system** | Cache and TLB misses, NUMA effects, memory bandwidth contention, copies | Hardware counters, `perf stat`, profilers |
| **Runtime** | Allocation, garbage collection, lock contention, priority inversion | Profilers, lock tracing, allocation tracking |
| **Middleware** | Serialization, copies, discovery, QoS reliability and retransmission, history depth, executor queueing, callback ordering | Tracing (`ros2_tracing`), middleware benchmarks, QoS experiments |
| **Network** | Queueing in switches and NICs, buffer bloat, Wi-Fi retries and roaming, packet loss and retransmission, clock offset | `ping`, `iperf3`, packet capture, `tc netem` for emulation |
| **Application compute** | Algorithm cost, input-dependent paths, data structure behavior | Profiling and flamegraphs, microbenchmarks |
| **Output path** | Command queues, bus arbitration (CAN, EtherCAT cycle), actuator loop | Bus analyzers, timestamps on commands |

### Throughput Analysis

#### Data Rate Calculation

Total data rate over $N$ streams:

$$B = \sum_{i=1}^{N} f_i \, s_i$$

where $f_i$ is the message rate and $s_i$ the serialized message size. Worked example: an uncompressed $1280 \times 720$ RGB8 camera at 30 Hz.

$$B = 30 \times (1280 \times 720 \times 3) = 82{,}944{,}000 \text{ B/s} \approx 82.9 \text{ MB/s} \approx 663.6 \text{ Mbit/s}$$

On a 1 Gbit/s Ethernet link whose practical TCP goodput is somewhat under line rate (roughly 940 Mbit/s is typical for large transfers [Inference]), this one camera uses about 70% of the usable capacity. A second camera of the same type does not fit. Options include compressed transport, lower resolution or rate, region-of-interest cropping, on-robot processing, or a faster link.

#### The USE Method

For each resource (CPU cores, memory bandwidth, network interfaces, disks, buses, accelerators), check three signals:

| Signal | Meaning | Examples |
| --- | --- | --- |
| **Utilization** | Fraction of time busy | CPU busy percentage, link bandwidth fraction |
| **Saturation** | Queued or waiting work | Run-queue length, socket send-queue backlog, I/O queue depth |
| **Errors** | Failures that waste capacity | Packet drops, retransmissions, message loss, ECC errors |

Saturation and errors often explain latency problems that utilization alone does not.

#### Bottleneck Identification Procedure

1. Offer increasing load and find the stage whose utilization reaches about 100% first, or whose queue grows first.
2. Check queue depths between stages. The bottleneck is typically the stage *after* the longest queue.
3. Improve the bottleneck (reduce $S_k$, add parallel servers $m_k$, or remove contention), then re-measure, because the bottleneck moves.
4. Confirm using the utilization law: if $X \cdot S_k / m_k$ approaches 1 for stage $k$, that stage limits throughput.

#### Queues, Backpressure, and Drop Policy

When arrivals exceed service capacity ($\rho \ge 1$), something must give:

| Policy | Effect on latency | Effect on data |
| --- | --- | --- |
| Unbounded queue (`KEEP_ALL`-style) | Latency grows without bound | No loss until memory is exhausted |
| Bounded queue, drop oldest (`KEEP_LAST` with depth $d$) | Waiting time bounded by roughly $d \cdot S$ | Stale data lost, newest retained |
| Bounded queue, block producer | Producer stalls (latency moves upstream) | No loss, but throughput limited |
| Rate limiting at source | Predictable | Reduced data rate |

For perception and control, "latest data wins" is usually preferable to unbounded buffering, because stale data is worse than missing data. Choose queue depth intentionally, and use Little's law to relate queue length and delay.

### Tools

| Purpose | Tools |
| --- | --- |
| Scheduling latency | `cyclictest` (RT-tests), scheduler tracing, eBPF `runqlat` |
| System resource use (USE) | `top`/`htop`, `mpstat`, `pidstat`, `vmstat`, `iostat`, `sar` |
| Network throughput and latency | `iperf3`, `ping`, `tc netem` (emulation), packet capture |
| Storage throughput and latency | `fio`, `iostat` |
| Load generation and stress | `stress-ng` |
| ROS 2 rates and delay | `ros2 topic hz`, `ros2 topic bw`, `ros2 topic delay` (availability by distribution) |
| ROS 2 middleware benchmarks | `performance_test`-style tools, middleware comparison harnesses |
| Event-level analysis | LTTng, `ros2_tracing`, Perfetto, ftrace |
| Aggregate CPU cost | `perf`, flamegraphs |

Commands:

```bash
# Scheduling latency: one measurement thread per CPU, SCHED_FIFO priority 90, 1 ms interval, 10 min
sudo cyclictest -m -S -p 90 -i 1000 -D 10m -h 400 -q

# Network: throughput and latency between robot and base station
iperf3 -s                       # on one host
iperf3 -c <server> -t 30        # on the other
ping -i 0.2 -c 300 <host>

# Emulate a lossy, delayed link for robustness testing (requires root)
sudo tc qdisc add dev eth0 root netem delay 20ms 5ms loss 1%
sudo tc qdisc del dev eth0 root

# ROS 2 topic statistics
ros2 topic hz /scan
ros2 topic bw /camera/image_raw
ros2 topic delay /scan          # uses message header stamps; requires stamped messages

# Per-CPU utilization and per-process breakdown
mpstat -P ALL 1
pidstat -u -t -p "$(pgrep -f control_node)" 1
```

### Measuring a Periodic Real-Time Task

For a periodic task, **release jitter** (the difference between the actual wake-up time and the intended release time) and **execution-time distribution** are the key quantities. The harness below uses absolute-time sleeping, so the schedule does not drift and a late wake-up shows up as measured jitter instead of being absorbed.

**Example:**

```cpp
// periodic_jitter.cpp : build with: g++ -O2 -std=c++17 periodic_jitter.cpp -o periodic_jitter
#include <time.h>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <vector>

static inline int64_t to_ns(const timespec& t) {
  return static_cast<int64_t>(t.tv_sec) * 1000000000LL + t.tv_nsec;
}
static inline timespec to_ts(int64_t ns) {
  timespec t;
  t.tv_sec = static_cast<time_t>(ns / 1000000000LL);
  t.tv_nsec = static_cast<long>(ns % 1000000000LL);
  return t;
}

int main() {
  constexpr int64_t period_ns = 1000000;   // 1 kHz release rate
  constexpr int kSamples = 20000;

  std::vector<int64_t> wake_latency_ns;
  std::vector<int64_t> busy_ns;
  wake_latency_ns.reserve(kSamples);       // preallocated: no allocation inside the loop
  busy_ns.reserve(kSamples);

  timespec now;
  clock_gettime(CLOCK_MONOTONIC, &now);
  int64_t next_release = to_ns(now) + period_ns;

  for (int i = 0; i < kSamples; ++i) {
    timespec target = to_ts(next_release);
    clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &target, nullptr);

    clock_gettime(CLOCK_MONOTONIC, &now);
    int64_t start = to_ns(now);
    wake_latency_ns.push_back(start - next_release);   // lateness versus intended release

    // ... control computation under test goes here ...

    clock_gettime(CLOCK_MONOTONIC, &now);
    busy_ns.push_back(to_ns(now) - start);

    next_release += period_ns;             // absolute schedule: stays on the intended grid
  }

  auto report = [](const char* name, std::vector<int64_t> v) {
    std::sort(v.begin(), v.end());
    auto pct = [&](double p) {
      size_t rank = static_cast<size_t>(std::ceil(p / 100.0 * static_cast<double>(v.size())));
      return v[std::max<size_t>(1, rank) - 1];
    };
    std::printf("%-14s p50=%lld  p99=%lld  p99.9=%lld  max=%lld  (ns)\n", name,
                static_cast<long long>(pct(50)), static_cast<long long>(pct(99)),
                static_cast<long long>(pct(99.9)), static_cast<long long>(v.back()));
  };
  report("wake latency", wake_latency_ns);
  report("busy time", busy_ns);
  return 0;
}
```

Run it first on an idle machine, then under load (`stress-ng`) and with a real-time priority (`chrt -f 80 ./periodic_jitter`). Comparing the distributions shows how much of the tail comes from scheduling and how much from the work itself. Results depend on kernel configuration, CPU isolation, power management, and load, so treat any single run as illustrative.

If the loop body overruns its period, the absolute schedule makes the next wake-up return immediately, and the lateness of subsequent iterations appears in `wake_latency_ns`. That is the open-loop behavior described earlier, so overruns are visible rather than hidden.

### Measuring End-to-End Latency in ROS 2

A subscriber can estimate sensor-to-callback latency from the message header timestamp, provided the stamp reflects the acquisition time and the clocks are consistent:

**Example:**

```python
# latency_probe.py
import numpy as np
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from rclpy.time import Time
from sensor_msgs.msg import LaserScan


class LatencyProbe(Node):
    def __init__(self):
        super().__init__("latency_probe")
        self.latency_ms = []
        self.window_s = 10.0
        self.create_subscription(LaserScan, "scan", self.on_scan, qos_profile_sensor_data)
        self.create_timer(self.window_s, self.report)

    def on_scan(self, msg):
        now = self.get_clock().now()
        stamped = Time.from_msg(msg.header.stamp)           # same clock type (ROS time) as now
        self.latency_ms.append((now - stamped).nanoseconds / 1e6)

    def report(self):
        if not self.latency_ms:
            self.get_logger().warn("no messages received")
            return
        a = np.asarray(self.latency_ms)
        p50, p99, p999 = np.percentile(a, [50, 99, 99.9])
        self.get_logger().info(
            f"rate={len(a) / self.window_s:.1f}/s  p50={p50:.2f} ms  "
            f"p99={p99:.2f} ms  p99.9={p999:.2f} ms  max={a.max():.2f} ms")
        self.latency_ms.clear()


def main():
    rclpy.init()
    rclpy.spin(LatencyProbe())


if __name__ == "__main__":
    main()
```

Caveats for interpreting the result:

- The header stamp is whatever the publisher set. Some drivers stamp at *receipt* by the host, not at acquisition, which hides sensor-side latency.
- Across machines, the measurement includes the clock offset between them.
- The Python callback adds its own overhead. For microsecond-level work, use C++ and tracing.
- Statistics from the subscriber's *received* messages exclude messages that were dropped. Track message loss separately using sequence numbers.

ROS 2 factors that commonly change latency and throughput:

| Factor | Effect |
| --- | --- |
| QoS reliability (`RELIABLE` versus `BEST_EFFORT`) | Reliable delivery adds retransmission delay under loss; best effort bounds latency at the cost of occasional loss |
| QoS history depth and policy | Controls queue length and staleness (see the queue policy table) |
| Message size and copies | Serialization and copy cost scale with size; zero-copy or loaned-message paths and intra-process communication reduce it |
| Executor and callback groups | Single-threaded executors serialize callbacks, so a slow callback delays others |
| Transport (UDP, shared memory, TCP) | Different latency and overhead trade-offs, and different loss behavior |
| Discovery | Startup and reconnection transients; exclude from steady-state measurements |
| Thread priorities, CPU isolation, memory locking | Reduce scheduling-induced tail latency |

### Analysis Workflow

```mermaid
flowchart TD
    A["Define requirement: metric, percentile, deadline, load"] --> B["Instrument start and end events with a common monotonic clock"]
    B --> C["Baseline under realistic open-loop load; record histograms"]
    C --> D{"Requirement met at tail percentile?"}
    D -- "Yes" --> E["Add regression test and monitoring"]
    D -- "No" --> F["Sweep load: find knee and saturation point"]
    F --> G["Decompose latency by stage: transport, queueing, service"]
    G --> H{"Dominant component?"}
    H -- "Service time" --> I["Profile and optimize the stage"]
    H -- "Queueing or scheduling" --> J["Lower utilization, isolate CPUs, adjust priorities, resize queues"]
    H -- "Transport or copies" --> K["Change QoS, transport, message size, zero-copy"]
    H -- "Variance or outliers" --> L["Trace outlier events: locks, page faults, IRQs, GC, retries"]
    I --> M["Re-measure with the same protocol"]
    J --> M
    K --> M
    L --> M
    M --> D
```

### Optimization Levers

| Goal | Levers | Trade-off |
| --- | --- | --- |
| Reduce service time $S$ | Better algorithms, data layout, SIMD, fewer copies, avoiding allocation in hot paths | Engineering effort |
| Reduce queueing wait | Lower utilization (headroom), more workers, priority for latency-critical tasks, shorter queues | Cost, lower peak throughput |
| Reduce variance | CPU isolation and affinity, real-time scheduling, memory locking, avoiding page faults, disabling deep idle states or frequency scaling on critical cores | Power consumption, thermal load |
| Increase throughput | Pipelining, parallelism, batching, compression, offload to accelerators | Higher latency for individual items (batching), added complexity |
| Bound worst case | Admission control, deadlines, dropping stale data, watchdogs | Possible data loss |
| Remove transport cost | Intra-process communication, shared memory, zero-copy, smaller messages | Coupling and deployment constraints |

Prioritize using measurements. Remove the largest contributor to the *tail*, not the largest contributor to the mean.

### Common Pitfalls

- **Reporting only means**: Tail behavior determines deadline misses and perceived responsiveness.
- **Averaging percentiles**: Percentiles from different runs or hosts cannot be averaged. Merge histograms instead.
- **Coordinated omission**: Closed-loop clients understate tail latency during stalls.
- **Mixing clock domains**: Wall-clock time can jump (NTP adjustments), and cross-host clocks differ.
- **Measuring the wrong event pair**: Callback entry versus exit, driver receipt versus sensor acquisition.
- **Instrumentation overhead and perturbation**: Logging or allocation inside the measured path changes the result.
- **Insufficient warm-up or duration**: First iterations include cold caches and lazy initialization, and rare events need long runs.
- **Testing at the wrong utilization**: Latency measured on an idle development machine does not predict behavior under full robot load.
- **Ignoring saturation and errors**: Drops and retransmissions turn into latency spikes and hidden throughput loss.
- **Assuming linear scaling**: Shared locks, caches, and memory bandwidth produce sublinear (or negative) scaling.
- **Treating the observed maximum as WCET**: Measurement shows what happened, not what cannot happen.
- **Optimizing throughput on a latency-critical path** (or the reverse) without checking the requirement.
- **Environment drift**: Governor changes, thermal throttling, and background processes make results incomparable. Record the environment with each result.

### Best Practices Checklist

- State the requirement as a metric, a percentile, a deadline, and a load level.
- Use one monotonic clock domain per measurement, with documented start and end events.
- Generate open-loop load for latency measurements, and closed-loop load for capacity measurements.
- Record histograms with relative-error guarantees, and keep raw samples for outlier investigation.
- Check results with Little's law and the utilization law.
- Sweep load to find the knee, and keep latency-critical stages comfortably below it.
- Allocate end-to-end budgets to stages, and verify each stage's tail separately.
- Monitor saturation and errors (queue depth, drops, retransmissions), not only utilization.
- Choose queue depths and drop policies deliberately, and prefer fresh data over deep buffers on control paths.
- Isolate and configure the machine (governor, affinity, priorities) for repeatability, and record the configuration.
- Keep a performance regression test that reports tail percentiles and deadline-miss counts.
- Re-measure after every change using the same protocol.

**Key Points**

- Latency is a distribution, not a number. Report percentiles, deadline-miss rate, and histograms, and avoid averaging percentiles.
- Little's law ($L = \lambda W$) and the utilization law ($U = XS/m$) are distribution-free sanity checks and design tools.
- Queueing makes latency grow sharply as utilization approaches 1. At $\rho = 0.9$, M/M/1 mean response is 10 times the service time, and the p99 is much worse.
- Pipelining and batching raise throughput but do not reduce (and may increase) per-item latency.
- Coordinated omission hides tail latency in closed-loop benchmarks. Measure from intended start times on a fixed schedule.
- Fan-out and sequential composition amplify tails: $1-p^n$ for $n$ parallel dependencies, and percentiles do not add across stages.
- Use the USE method (utilization, saturation, errors) to find bottlenecks, and use load sweeps to find the knee and saturation point.
- The observed maximum is not WCET. Safety-relevant bounds need design-level mechanisms and analysis in addition to measurement.

**Conclusion**

Latency and throughput analysis turns performance into a set of testable claims: how long an item takes at a stated percentile under a stated load, and how many items per second the system sustains before queues grow. The core toolkit is small but powerful: precise metric definitions, open-loop measurement, histograms, Little's law for consistency, queueing intuition for the utilization knee, stage-by-stage decomposition, and the USE method for finding saturated resources. In robotics, the emphasis falls on tail behavior and determinism: periodic tasks must meet deadlines repeatedly, pipelines must sustain sensor rates, and stale data is often worse than dropped data. Instrument carefully, measure under realistic load, change one variable at a time, and verify every optimization against the tail. Tool behavior, kernel and middleware defaults, and hardware characteristics vary, so validate conclusions on the target platform.

**Related Topics**

- Real-time Linux configuration: PREEMPT_RT, CPU isolation, IRQ affinity, memory locking
- Worst-case execution time analysis and schedulability analysis (rate-monotonic, EDF)
- Tracing for event-level latency attribution (LTTng, eBPF, Perfetto)
- CPU profiling and flamegraphs for service-time analysis
- ROS 2 executor design, callback groups, and end-to-end latency analysis
- DDS QoS tuning and transport selection (UDP, shared memory, zero-copy)
- Time synchronization (PTP, chrony) for cross-host latency measurement
- Queueing theory and performance modeling (M/M/c, M/G/1, network of queues)
- Network performance engineering: Wi-Fi roaming, TSN, bufferbloat mitigation
- Memory-system performance: caches, NUMA, memory bandwidth, false sharing
- Statistical methods for performance comparison: bootstrap confidence intervals, nonparametric tests
- Continuous performance regression testing and SLO-based monitoring
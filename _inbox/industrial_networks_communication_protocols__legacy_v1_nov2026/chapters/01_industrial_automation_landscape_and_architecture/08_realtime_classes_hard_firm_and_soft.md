## Real-Time Classes: Hard, Firm, and Soft


### Overview

A **real-time system** is one whose correctness depends not only on the logical result of a computation but also on the **time at which the result is delivered**. In industrial automation, every control task, network message, and safety function has a **deadline**: a point in time by which the result must be available to remain useful or safe.

Real-time classes (**hard**, **firm**, and **soft**) describe **what happens when a deadline is missed**. They are defined by the *consequence of lateness*, not by speed. A system that responds in 1 µs is not automatically "hard real-time", and a system that responds in 500 ms may be hard real-time if a missed 500 ms deadline causes an unacceptable consequence.

**Key Points**

- **Real-time means predictable, not fast.** The defining property is a bounded, verified worst-case response time.
- **Hard real-time**: a missed deadline is a system failure (potentially catastrophic, unsafe, or unrecoverable).
- **Firm real-time**: a late result is worthless and is discarded, but occasional misses are tolerable and the system is not considered failed.
- **Soft real-time**: a late result still has some value that degrades with lateness, and occasional or moderate misses are tolerable.
- Classification belongs to the **function** (for example, a servo current loop vs. a historian write), not to the whole plant. One controller commonly hosts tasks from all three classes.
- Terminology varies between textbooks, standards bodies, and vendors. The firm class in particular is sometimes omitted or merged with soft. Vendor claims about "real-time" performance should be verified against measured worst-case data.

---

### Core Concepts

#### Deadlines, Latency, and Jitter

- **Release time** $r$: the instant a task becomes ready (a timer expiry, an input event, or a network frame arrival).
- **Execution time** $C$: CPU time the task needs. The **worst-case execution time (WCET)** is its upper bound.
- **Absolute deadline** $D_{abs}$: the time by which the result must be complete.
- **Response time** $R$: time from release to completion, including preemption, blocking, and interrupt overhead.
- **Lateness** $L = f - D_{abs}$, where $f$ is the finish time. $L > 0$ means a deadline miss.
- **Jitter**: variation in response time or period. For measured response times $R_i$:

$$J_{pp} = \max(R_i) - \min(R_i)$$

A task meets its deadline if its response time satisfies:

$$R \le D$$

where $D$ is the relative deadline measured from release.

#### The Value-of-Result Model

Each real-time class can be described by a **utility function** $U(t)$ giving the usefulness of a result delivered at time $t$ relative to the deadline $D$:

| Class | Utility for $t \le D$ | Utility for $t > D$ | System consequence of miss |
| --- | --- | --- | --- |
| **Hard** | Full value | Zero or **large negative** (failure, hazard) | Failure of the system function; possible harm or damage |
| **Firm** | Full value | **Zero** (result discarded) | Degraded quality; system continues |
| **Soft** | Full value | **Positive but decaying** | Reduced performance or quality of service |

```mermaid
flowchart LR
    subgraph HARD["Hard real-time"]
        H1["Utility = full until D"]
        H2["After D: failure / hazard<br/>(large negative value)"]
        H1 --> H2
    end
    subgraph FIRM["Firm real-time"]
        F1["Utility = full until D"]
        F2["After D: result worthless<br/>(zero value, discard)"]
        F1 --> F2
    end
    subgraph SOFT["Soft real-time"]
        S1["Utility = full until D"]
        S2["After D: value decays<br/>(late result still useful)"]
        S1 --> S2
    end
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="900" height="340" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Utility vs. Completion Time by Real-Time Class (svg_diagram)</text>
<line x1="80" y1="270" x2="840" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#arrU)" />
<line x1="80" y1="270" x2="80" y2="55" stroke="#333333" stroke-width="2" marker-end="url(#arrU)" />
<text x="460" y="305" text-anchor="middle" font-size="13" fill="#111111">Completion time t</text>
<text x="40" y="160" text-anchor="middle" font-size="13" fill="#111111" transform="rotate(-90 40 160)">Utility U(t)</text>
<line x1="80" y1="190" x2="840" y2="190" stroke="#999999" stroke-width="1" stroke-dasharray="4 4" />
<text x="70" y="194" text-anchor="end" font-size="11" fill="#111111">0</text>
<line x1="450" y1="60" x2="450" y2="270" stroke="#b30000" stroke-width="2" stroke-dasharray="6 4" />
<text x="450" y="50" text-anchor="middle" font-size="12" font-weight="bold" fill="#b30000">Deadline D</text>
<polyline points="80,100 450,100 450,255 830,255" fill="none" stroke="#b30000" stroke-width="3" />
<text x="600" y="248" font-size="12" fill="#b30000">Hard: large negative after D</text>
<polyline points="80,110 450,110 450,190 830,190" fill="none" stroke="#1f4e8c" stroke-width="3" />
<text x="600" y="183" font-size="12" fill="#1f4e8c">Firm: zero after D</text>
<polyline points="80,120 450,120 830,185" fill="none" stroke="#2b7a2b" stroke-width="3" />
<text x="600" y="162" font-size="12" fill="#2b7a2b">Soft: decays gradually after D</text>
</svg>

#### Time Constraints by Task Arrival Pattern

| Pattern | Description | Industrial example |
| --- | --- | --- |
| **Periodic** | Released at fixed interval $T$ | PID loop at 10 ms, motion cycle at 1 ms |
| **Sporadic** | Event-driven with a minimum inter-arrival time | Emergency stop input, high-speed capture |
| **Aperiodic** | Event-driven with no bound on arrival rate | Operator command, ad hoc diagnostic query |

Hard real-time guarantees depend on being able to **bound the arrival rate**. An unbounded event stream cannot be guaranteed any deadline without admission control or rate limiting.

---

### The Three Classes in Detail

#### Hard Real-Time

**Definition.** Every instance of the task must finish by its deadline. A single miss constitutes a failure of the function, and in safety-critical contexts it may result in injury, equipment damage, or environmental harm.

**Characteristics**

- Worst-case behavior is **analyzed and proven** (WCET analysis, schedulability analysis), not merely observed in testing.
- Resources (CPU, memory, bus bandwidth) are provisioned for the worst case, not the average.
- Dynamic or unbounded operations (garbage collection, unbounded heap allocation, unbounded loops, blocking I/O without timeouts) are avoided or tightly constrained.
- Fault responses are defined: if a deadline cannot be met, the system enters a **safe state** rather than continuing with stale or late data.

**Industrial examples**

- Safety functions: emergency stop, light-curtain stop, safe torque off, with a calculated safety reaction time.
- High-bandwidth servo control: current, torque, and velocity loops that run at 31.25 µs–1 ms periods.
- Synchronized multi-axis motion (electronic gearing, cam profiles, CNC interpolation).
- Burner management and protective trips with a defined process safety time.
- Protection relays for electrical power systems.

#### Firm Real-Time

**Definition.** A result delivered after its deadline has **no value** and is discarded, but missing an occasional deadline does not constitute a system failure. The system's quality degrades as misses increase.

**Characteristics**

- The system typically measures and constrains the **miss ratio** or the **maximum number of consecutive misses**. For example, the allowed loss may be "no more than 1 in $10^4$ updates" or "no more than 2 consecutive late frames".
- Late data is dropped, and the consumer substitutes a prior value, an extrapolation, or a default.
- Stale-data handling must be explicit, so a consumer knows when its input is no longer valid.

**Industrial examples**

- Cyclic I/O updates in process and discrete control, where a consumer tolerates a limited number of missed packets (the connection-timeout multiplier defines this tolerance).
- Machine-vision inspection where a frame processed after the part has passed the reject station is useless.
- Video or audio streams for operator assistance, where late frames are skipped.
- Sensor sampling for non-critical monitoring loops, where a late sample is replaced by the next one.
- Sequence-of-events data collection, where a late-arriving sample cannot be used for real-time interlocking but is still logged.

#### Soft Real-Time

**Definition.** Timing targets are desirable, and the **value of a result declines** (but does not vanish) as it becomes later. Occasional or moderate misses reduce quality of service but do not cause failure.

**Characteristics**

- Typically specified by **average or percentile** response times, for example "95% of screen updates within 1 s".
- Best-effort or prioritized scheduling is generally sufficient. Formal worst-case proofs are not required.
- Overload leads to graceful degradation (slower refresh, queuing, throttling) rather than failure.

**Industrial examples**

- HMI screen refresh and trending.
- SCADA polling and alarm display (up to a defined operator-acceptable delay).
- Historian data collection and batch reporting.
- MES and ERP transactions.
- Remote engineering access, diagnostics, and file transfer.
- Predictive-maintenance analytics and cloud dashboards.

#### Comparison Summary

| Property | Hard | Firm | Soft |
| --- | --- | --- | --- |
| Consequence of a miss | System failure; possible hazard | Result discarded; quality loss | Reduced value; degraded service |
| Late result usable | No (already failed) | No | Yes (with reduced value) |
| Tolerates occasional misses | No | Yes, within a bounded rate | Yes |
| Verification | Formal analysis, WCET, worst-case proof | Analysis plus statistical measurement | Statistical measurement, load testing |
| Resource sizing | Worst case | Near worst case with allowed loss budget | Average plus margin |
| Typical metric | Max response time $\le D$ | Miss ratio, max consecutive misses | Mean/percentile latency |
| Typical industrial layer | Safety, motion, protection | Cyclic I/O, process control, vision | SCADA, HMI, MES, analytics |
| Typical timescale | 10 µs – 100s of ms | 1 ms – seconds | 100 ms – hours |

(Timescales are representative. The class is determined by the consequence of a miss, not by the timescale.)

---

### Classification Methodology

Classification is performed per function by answering a short series of questions.

```mermaid
flowchart TD
    Q1{"Does a missed deadline<br/>cause hazard, damage,<br/>or unrecoverable failure?"}
    Q2{"Is a late result<br/>completely useless<br/>but tolerable occasionally?"}
    HARD["HARD real-time<br/>Prove worst case,<br/>define safe state"]
    FIRM["FIRM real-time<br/>Bound miss ratio,<br/>discard late data"]
    SOFT["SOFT real-time<br/>Target mean / percentile,<br/>degrade gracefully"]
    Q1 -- Yes --> HARD
    Q1 -- No --> Q2
    Q2 -- Yes --> FIRM
    Q2 -- No --> SOFT
```

**Example: classifying functions in a packaging line**

| Function | Deadline source | Consequence of a miss | Class |
| --- | --- | --- | --- |
| Safe torque off on light-curtain interruption | Operator reach time vs. stopping distance | Injury | Hard |
| Servo velocity loop (250 µs) | Loop stability and tracking | Instability, product damage | Hard |
| Multi-axis cam synchronization (1 ms) | Coordinated motion | Mechanical collision | Hard |
| Cyclic I/O from remote rack (5 ms) | Control-loop sampling | Occasional missed sample tolerated; stale input flagged | Firm |
| Reject gate firing after vision result | Part position on conveyor | Wrong reject action for that part | Firm |
| HMI machine status screen | Operator expectations | Slower display | Soft |
| Historian write of production counts | Reporting | Delayed report | Soft |

**Key Points**

- The same physical signal can be classified differently by different consumers. A pressure reading used in a protective trip is hard. The same reading displayed on a trend screen is soft.
- When in doubt about whether a function is safety-relevant, perform a formal hazard and risk assessment. Classification must not be assigned by convenience.

---

### Scheduling and Analysis

#### Periodic Task Model

A periodic task $\tau_i$ is described by period $T_i$, worst-case execution time $C_i$, and relative deadline $D_i$ (often $D_i = T_i$). CPU utilization of a task set is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

#### Rate-Monotonic Scheduling (RMS)

A **fixed-priority** policy where shorter period means higher priority. For $n$ independent periodic tasks with $D_i = T_i$ on a single preemptive CPU, a **sufficient** schedulability test is:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$, the bound approaches $\ln 2 \approx 0.693$. Exceeding this bound does **not** prove the set is unschedulable. It means the simple test is inconclusive, and exact analysis (response-time analysis) is needed.

#### Earliest-Deadline-First (EDF)

A **dynamic-priority** policy where the task with the nearest absolute deadline runs first. For independent periodic tasks with $D_i = T_i$ on a single preemptive CPU, the necessary and sufficient condition is:

$$U \le 1$$

EDF can use the CPU more fully than RMS, but overload behavior is less predictable (a miss can cascade to otherwise healthy tasks), which matters for hard real-time systems.

#### Response-Time Analysis (Fixed Priority)

For task $i$ with higher-priority set $hp(i)$ and blocking time $B_i$, the worst-case response time is the smallest fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

The task meets its deadline if $R_i \le D_i$. The recurrence is iterated starting from $R_i^{(0)} = C_i + B_i$ until $R_i^{(k+1)} = R_i^{(k)}$ or the value exceeds $D_i$.

**Example**

| Task | Period $T$ (ms) | WCET $C$ (ms) | Deadline $D$ (ms) | Priority |
| --- | --- | --- | --- | --- |
| $\tau_1$ (motion) | 1 | 0.2 | 1 | Highest |
| $\tau_2$ (control) | 5 | 1.0 | 5 | Middle |
| $\tau_3$ (supervisory) | 20 | 4.0 | 20 | Lowest |

Utilization:

$$U = \frac{0.2}{1} + \frac{1.0}{5} + \frac{4.0}{20} = 0.20 + 0.20 + 0.20 = 0.60$$

RMS bound for $n=3$: $3(2^{1/3}-1) \approx 0.780$. Since $0.60 \le 0.780$, the set is schedulable.

Response time of $\tau_3$ (assuming $B_3 = 0$), starting at $R^{(0)} = 4.0$:

$$R^{(1)} = 4.0 + \lceil 4.0/1 \rceil(0.2) + \lceil 4.0/5 \rceil(1.0) = 4.0 + 0.8 + 1.0 = 5.8$$



$$R^{(2)} = 4.0 + \lceil 5.8/1 \rceil(0.2) + \lceil 5.8/5 \rceil(1.0) = 4.0 + 1.2 + 2.0 = 7.2$$



$$R^{(3)} = 4.0 + \lceil 7.2/1 \rceil(0.2) + \lceil 7.2/5 \rceil(1.0) = 4.0 + 1.6 + 2.0 = 7.6$$



$$R^{(4)} = 4.0 + \lceil 7.6/1 \rceil(0.2) + \lceil 7.6/5 \rceil(1.0) = 4.0 + 1.6 + 2.0 = 7.6$$

The iteration converges at $R_3 = 7.6\ \text{ms} \le 20\ \text{ms}$, so the deadline is met with margin.

The following script automates this analysis:

```python
import math

def response_time(tasks, idx, blocking=0.0):
    """tasks: list of (name, C, T, D), sorted highest priority first."""
    name, C, T, D = tasks[idx]
    hp = tasks[:idx]
    R = C + blocking
    while True:
        R_next = C + blocking + sum(math.ceil(R / Tj) * Cj for _, Cj, Tj, _ in hp)
        if R_next == R:
            return R
        if R_next > D:
            return R_next  # deadline exceeded; not schedulable
        R = R_next

tasks = [
    ("motion",      0.2,  1.0,  1.0),
    ("control",     1.0,  5.0,  5.0),
    ("supervisory", 4.0, 20.0, 20.0),
]

for i, (name, C, T, D) in enumerate(tasks):
    R = response_time(tasks, i)
    status = "OK" if R <= D else "DEADLINE MISS"
    print(f"{name:12s} R = {R:5.2f} ms  D = {D:5.1f} ms  {status}")
```

**Output**

```text
motion       R =  0.20 ms  D =   1.0 ms  OK
control      R =  1.20 ms  D =   5.0 ms  OK
supervisory  R =  7.60 ms  D =  20.0 ms  OK
```

#### Sources of Unpredictability

| Source | Effect | Mitigation |
| --- | --- | --- |
| Interrupt storms | Steals CPU from tasks | Bound interrupt rates, use interrupt priority and threaded handlers |
| Priority inversion | A high-priority task blocked by a low-priority one holding a shared resource | Priority inheritance or priority ceiling protocols |
| Dynamic memory allocation | Unbounded latency, fragmentation | Pre-allocate memory pools at startup |
| Cache, pipeline, and branch effects | Execution-time variability, harder WCET bounds | Cache locking, simpler cores, measured and padded WCET |
| Virtual memory page faults | Unbounded delay | Lock memory pages in RAM |
| Power management (frequency scaling, deep sleep states) | Wake-up latency, variable speed | Disable or constrain for real-time cores |
| Shared buses and DMA | Contention delays | Reserve bandwidth, partition by criticality |
| Garbage-collected runtimes | Pause times | Avoid in hard-real-time paths or use real-time collectors |
| Shared virtualization hosts | Jitter from other guests | CPU pinning, real-time hypervisor with partitioning |

---

### Real-Time Operating Environments

#### Platform Spectrum

| Platform | Typical class capability | Notes |
| --- | --- | --- |
| **Bare-metal / superloop firmware** | Hard (small, simple systems) | Smallest overhead, but limited scalability |
| **RTOS** (for example, VxWorks, QNX, FreeRTOS, Zephyr, RTEMS) | Hard, firm, soft | Priority-based preemptive scheduling, bounded interrupt latency |
| **PLC runtime** (vendor-specific firmware executing IEC 61131-3 tasks) | Hard to firm | Deterministic task scheduling within vendor-documented limits |
| **Linux with PREEMPT_RT** | Firm; hard in carefully engineered, tested configurations | Bounded latencies depend on hardware, drivers, and tuning [Inference: suitability for hard real-time must be validated per platform] |
| **Linux + co-kernel** (for example, Xenomai-style dual-kernel) | Hard for the co-kernel domain | Real-time tasks run beneath the general-purpose kernel |
| **General-purpose OS (Windows, standard Linux)** | Soft | No guaranteed worst-case latency |
| **Real-time hypervisor / partitioning** | Mixed criticality | Isolates real-time guests from general-purpose guests |

Behavior and achievable latency vary with CPU, firmware, drivers, kernel configuration, and load. Always measure on the target hardware.

#### Measuring Latency on Linux

A widely used approach is to measure **scheduling latency** under load with a cyclic test tool such as `cyclictest` (from the rt-tests suite):

```bash
# Run a 1 ms cyclic measurement, SCHED_FIFO priority 90, one thread per CPU,
# locked memory, for 1 hour under artificial load
sudo cyclictest --mlockall --smp --priority=90 --interval=1000 --duration=1h --histogram=400
```

The maximum observed latency, plus a safety margin, informs whether a platform is suitable for a given class. A short test is not proof of a hard bound, because rare worst cases may take hours or days to appear [Inference: test duration needed depends on hardware and workload].

#### Pinning a Real-Time Task on Linux (C Example)

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define PERIOD_NS 1000000L  /* 1 ms */

static void add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) {
        t->tv_nsec -= 1000000000L;
        t->tv_sec++;
    }
}

int main(void) {
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) {
        perror("sched_setscheduler");
        return EXIT_FAILURE;
    }
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return EXIT_FAILURE;
    }

    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(2, &set);                       /* isolate on CPU 2 */
    sched_setaffinity(0, sizeof(set), &set);

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        /* --- real-time work: read input, compute, write output --- */

        struct timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        long late_ns = (now.tv_sec - next.tv_sec) * 1000000000L
                     + (now.tv_nsec - next.tv_nsec);
        if (late_ns > PERIOD_NS) {
            /* deadline miss: handle per class (hard -> safe state,
               firm -> drop sample and count, soft -> log) */
        }
    }
}
```

**Key Points**

- `clock_nanosleep` with `TIMER_ABSTIME` avoids cumulative drift that relative sleeps introduce.
- `mlockall` prevents page-fault latency. `SCHED_FIFO` gives fixed-priority preemptive scheduling.
- The deadline-miss handler is where the class policy is implemented (see next section).
- This example runs as a user-space process. On a general-purpose kernel it provides no hard guarantee. Kernel configuration (for example, PREEMPT_RT), CPU isolation, and driver behavior determine achievable bounds.

---

### Implementing Deadline-Miss Policy by Class

| Class | Detection | Response |
| --- | --- | --- |
| **Hard** | Hardware watchdog, task-overrun interrupt, cycle-time monitor | Transition to a **safe state** (outputs de-energized, drives disabled, protective trip). Latch and report fault. |
| **Firm** | Sequence counters, timestamps, consumer timeouts | **Discard** the late result. Use last-good or substitute value for a bounded number of cycles, flag input quality as stale, and fault if the tolerated consecutive-miss limit is exceeded. |
| **Soft** | Latency metrics, queue depth | Log, throttle, shed load, or skip refresh. No fault. |

**Example: Consecutive-Miss Counter in Structured Text**

```pascal
FUNCTION_BLOCK FB_FirmInput
VAR_INPUT
    NewData    : BOOL;     (* TRUE when a fresh update arrived this cycle *)
    RawValue   : REAL;
    MaxMissed  : UINT := 3;
END_VAR
VAR_OUTPUT
    Value      : REAL;
    Stale      : BOOL;
    Fault      : BOOL;
END_VAR
VAR
    MissCount  : UINT;
    LastGood   : REAL;
END_VAR

IF NewData THEN
    LastGood  := RawValue;
    MissCount := 0;
    Stale     := FALSE;
ELSE
    IF MissCount < 65535 THEN
        MissCount := MissCount + 1;
    END_IF
    Stale := TRUE;
END_IF

Value := LastGood;
Fault := MissCount > MaxMissed;
END_FUNCTION_BLOCK
```

The block holds the last good value for up to `MaxMissed` cycles and raises a fault if the firm tolerance is exceeded. The consumer logic decides the fallback action based on the `Fault` output.

---

### Real-Time Classes in Industrial Networks

#### Mapping Network Mechanisms to Classes

| Mechanism | Real-time class supported | How |
| --- | --- | --- |
| **Switched Ethernet with plain best-effort forwarding** | Soft | No latency bound under congestion |
| **QoS prioritization (802.1p / DSCP)** | Firm to soft | Prioritized queues reduce but do not bound latency, since a frame in transmission cannot be interrupted |
| **Cyclic producer/consumer with timeout** (for example, EtherNet/IP implicit I/O, PROFINET RT) | Firm | Updates at a fixed period, consumer tolerates a limited number of misses |
| **Time-slotted / scheduled Ethernet** (PROFINET IRT, Sercos III, EtherCAT with distributed clocks) | Hard | Cycle structure reserves bandwidth and bounds latency |
| **TSN with time-aware shaping (802.1Qbv), preemption (802.1Qbu), and redundancy (802.1CB)** | Hard to firm | Scheduled gates, express traffic, and frame replication |
| **Polled serial / request-response (Modbus RTU)** | Soft | Master-driven polling with response timeouts, no hard guarantees |
| **OPC UA client/server subscriptions** | Soft | Sampling and publishing intervals, no determinism guarantee |
| **OPC UA PubSub over TSN** | Firm to hard (infrastructure dependent) | Scheduled publishing with network time-aware transmission |
| **MQTT / cloud messaging** | Soft | Broker-mediated, TCP-based, variable latency |

Whether a given deployment achieves a class depends on topology, device implementations, configuration, and load. Vendor figures are representative and version-dependent.

#### Worst-Case Latency Through a Switched Hop

Per-hop worst-case latency for a time-critical frame in a store-and-forward switch can be bounded as:

$$T_{hop} = T_{proc} + T_{queue} + T_{tx} + T_{prop}$$

where $T_{tx} = 8(L+20)/R$ is the transmission time, $T_{prop}$ is the cable propagation delay (about 5 ns per meter), $T_{proc}$ is switch processing, and $T_{queue}$ is the wait behind frames ahead in the queue. For a frame arriving just after a maximum-size interfering frame has started transmitting at 100 Mbit/s:

$$T_{queue} \approx \frac{8 \times 1538}{10^8} \approx 123\ \mu s$$

Across $N$ hops the bound is roughly additive:

$$T_{e2e} \approx \sum_{k=1}^{N} T_{hop,k}$$

Without scheduling or preemption, congestion from several competing flows can increase $T_{queue}$ much further, which is why a plain switched network cannot support hard real-time guarantees.

**Example**

Five 100 Mbit/s hops, each with 10 µs processing, 123 µs worst-case queueing behind one maximum frame, 6.7 µs transmission of a 64-byte critical frame, and negligible propagation:

$$T_{e2e} \approx 5\,(10 + 123 + 6.7) \approx 698\ \mu s$$

This per-hop bound assumes **at most one interfering frame per hop**. With multiple competing flows or bursts the bound is higher, and must be recomputed with network calculus or vendor tools.

```mermaid
flowchart LR
    CTRL["Controller<br/>(Hard / Firm task)"] --> SW1["Switch 1<br/>queue + forward"]
    SW1 --> SW2["Switch 2<br/>queue + forward"]
    SW2 --> DEV["I/O device<br/>(update consumer)"]
    BULK["Best-effort traffic<br/>(HMI, file transfer)"] --> SW1
    BULK --> SW2
    SW1 -. "interference" .-> SW2
```

---

### Mixed-Criticality Design

Industrial controllers and networks almost always carry all three classes simultaneously. Techniques for coexistence:

1. **Temporal partitioning**: fixed time windows or priority bands for each criticality level (task priorities, time-aware network shaping, hypervisor scheduling).
2. **Spatial partitioning**: separate memory regions or processes, enforced by an MMU/MPU, so soft-class software cannot corrupt hard-class data.
3. **Physical separation**: dedicated cores, dedicated safety controllers, or separate network segments for the highest criticality.
4. **Admission control and rate limiting**: bound sporadic and aperiodic traffic so it cannot starve higher-class work.
5. **Budget enforcement**: execution-time budgets on tasks, with overrun detection (a runaway soft task is suspended rather than allowed to delay hard tasks).

**Example: typical allocation on a single controller**

| Time scale | Work | Class | Mechanism |
| --- | --- | --- | --- |
| 250 µs | Motion/drive synchronization | Hard | Highest-priority isochronous task on bus cycle |
| 1 ms | Safety or fast I/O logic | Hard | High-priority periodic task, watchdog-protected |
| 10 ms | PID and sequencing logic | Firm | Periodic task with consecutive-miss monitoring |
| 100 ms | Recipe and supervisory logic | Firm to soft | Lower-priority periodic task |
| Background | HMI, OPC UA server, diagnostics, web server | Soft | Free-running or time-sliced communication budget |

---

### Verification and Validation

| Class | Evidence expected |
| --- | --- |
| **Hard** | WCET analysis (static or measurement-based with margin), schedulability proof, worst-case network bound, fault-injection tests, hardware watchdog verification, compliance with applicable functional safety standards (for example, IEC 61508 and domain standards) |
| **Firm** | Long-duration latency and miss-ratio measurement, consecutive-miss statistics, stale-data handling tests, network congestion tests |
| **Soft** | Load testing, percentile latency monitoring (p50, p95, p99), user-experience acceptance |

**Key Points**

- **Measure under worst-case load.** Latency measured on an idle system is not representative.
- **Measure for long durations.** Rare events (cache thrash, interrupt coincidences, periodic housekeeping) occur infrequently.
- **Track the maximum, not just the mean.** Hard and firm classes are governed by tails.
- **Re-verify after changes.** Firmware updates, added devices, new network traffic, or program growth can alter worst-case behavior.

---

### Common Pitfalls

- **Equating "real-time" with "fast".** Real-time is bounded and predictable. A fast system with unbounded outliers is not real-time.
- **Designing for averages.** Hard and firm tasks are broken by tail events.
- **Mixing classes without isolation**, so a soft task (such as a web server or logging) delays a hard task.
- **Treating prioritized Ethernet (QoS) as deterministic.** Priorities reduce queueing delay but do not bound it without scheduling or preemption.
- **Silent stale data.** Consumers that cannot detect missed updates keep acting on old values.
- **Ignoring priority inversion** in shared-resource designs.
- **Assuming a general-purpose OS meets hard deadlines** because tests on an idle machine looked good.
- **Over-classifying everything as hard.** This inflates cost, complexity, and certification effort. Classify by actual consequence.
- **Under-classifying safety-relevant functions** to save effort. Safety functions require formal classification and evidence.
- **No defined behavior on a miss.** Each class needs an explicit response policy.

### Best Practices

- Classify each function by the **consequence of a missed deadline**, and document the deadline, its source, and the miss policy.
- Keep hard-class code small, simple, and statically analyzable, with bounded loops and pre-allocated memory.
- Give hard tasks the highest priority and dedicated resources where possible, and protect them with hardware watchdogs.
- Use sequence counters, timestamps, and quality flags so consumers can detect late, repeated, or missing data.
- Choose network technology according to the required class: scheduled or isochronous mechanisms for hard, cyclic producer/consumer with monitored timeouts for firm, standard prioritized Ethernet for soft.
- Reserve CPU and network headroom (utilization well below saturation) to absorb worst-case bursts.
- Measure latency and jitter continuously in operation, and alarm on drift toward the deadline.
- Define fail-safe behavior for every function, including startup, shutdown, and communication loss.

---

**Conclusion**

Hard, firm, and soft real-time describe how a function behaves when its deadline is missed: failure for hard, discarded results with tolerable loss for firm, and graceful degradation for soft. A single industrial system hosts all three, from safety and servo loops through cyclic I/O to HMI and enterprise reporting. Correct designs assign each function its class from its actual consequence, select scheduling, operating-environment, and network mechanisms that can deliver bounded worst-case timing for that class, isolate the classes from one another, and verify with worst-case analysis and long-duration measurement rather than averages.

**Related Topics**

- Worst-Case Execution Time (WCET) Analysis
- Rate-Monotonic and Earliest-Deadline-First Scheduling
- Priority Inversion, Priority Inheritance, and Priority Ceiling Protocols
- Real-Time Operating Systems and PREEMPT_RT Linux
- Control Loops, Scan Cycles, and Timing Domains
- Functional Safety Response Time Calculation (IEC 61508 / IEC 62061 / ISO 13849)
- Isochronous Real-Time Ethernet (PROFINET IRT, EtherCAT, Sercos III)
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, 802.1Qbu, 802.1CB)
- Network Calculus and End-to-End Latency Bounds
- Quality of Service (802.1p, DSCP) for Industrial Networks
- Mixed-Criticality Systems and Real-Time Hypervisors
- Watchdog Timers and Fail-Safe State Design
- Latency, Jitter, and Clock Synchronization Measurement (PTP, cyclictest)
- Cyclic vs. Acyclic Communication and Producer/Consumer Models
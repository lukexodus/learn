## Hard, Firm, and Soft Real Time


### Overview

A **real-time system** is one whose correctness depends on both the logical result of a computation and the time at which that result is delivered. The classification into **hard**, **firm**, and **soft** real time describes what a **missed deadline** means for the system: how much a late result is worth, and how severe the consequences are. The classification is a property of a *specific task or function* in the context of its application, not of a whole product, an operating system, or a processor.

In robotics and automation, a single machine contains all three categories at once. A robot arm's current control loop, a vision-based pick-and-place pipeline, and an operator dashboard have very different timing consequences, and each should be engineered, analyzed, and tested according to its own class.

**Key Points**

- The class is defined by the **consequence of a missed deadline** and the **value of a late result**, not by how short the deadline is.
- **Hard**: a miss is a system failure with potentially catastrophic or safety-relevant consequences. A late result has zero or negative value.
- **Firm**: a late result is useless and is discarded, but occasional misses are tolerable and not catastrophic.
- **Soft**: a late result still has value that decays with lateness, and misses degrade quality of service rather than correctness.
- Real robots are **mixed-criticality** systems. The main engineering challenge is isolating tasks of different classes so that low-criticality work cannot disturb high-criticality work.
- Timeliness must be demonstrated by analysis (worst-case execution time, schedulability) and measurement, not assumed.

### The Utility Function View

A clean way to understand the three classes is the **time-utility function** (also called a value function). It maps the completion time $f$ of a job to the value $v(f)$ the system obtains from that result, given the absolute deadline $d$.

| Class | Value before deadline | Value after deadline |
| --- | --- | --- |
| **Hard** | Full value $V$ | Zero or **negative** (a penalty, potentially unbounded) |
| **Firm** | Full value $V$ | **Zero** (result discarded, no penalty) |
| **Soft** | Full value $V$ | **Positive but decaying** with lateness |

$$v_{\text{hard}}(f) = \begin{cases} V & f \le d \\ -\infty \ \text{(or a large penalty)} & f > d \end{cases}$$



$$v_{\text{firm}}(f) = \begin{cases} V & f \le d \\ 0 & f > d \end{cases}$$



$$v_{\text{soft}}(f) = \begin{cases} V & f \le d \\ V \cdot g(f - d),\ g \text{ decreasing},\ g > 0 & f > d \end{cases}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" role="img">
<title>Time-Utility Functions for Hard, Firm, and Soft Deadlines (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Time-Utility Functions for Hard, Firm, and Soft Deadlines (svg_diagram)</text>

<text x="140" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Hard</text>
<line x1="30" y1="150" x2="250" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="30" y1="60" x2="30" y2="260" stroke="#333" stroke-width="1.5" />
<line x1="140" y1="60" x2="140" y2="260" stroke="#c53030" stroke-width="1.5" stroke-dasharray="5" />
<polyline points="30,90 140,90 140,235 250,235" fill="none" stroke="#2b6cb0" stroke-width="3" />
<text x="140" y="278" text-anchor="middle" font-family="sans-serif" font-size="11">deadline d</text>
<text x="20" y="92" text-anchor="end" font-family="sans-serif" font-size="11">V</text>
<text x="20" y="152" text-anchor="end" font-family="sans-serif" font-size="11">0</text>
<text x="200" y="225" text-anchor="middle" font-family="sans-serif" font-size="11">penalty</text>

<text x="410" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Firm</text>
<line x1="300" y1="150" x2="520" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="300" y1="60" x2="300" y2="260" stroke="#333" stroke-width="1.5" />
<line x1="410" y1="60" x2="410" y2="260" stroke="#c53030" stroke-width="1.5" stroke-dasharray="5" />
<polyline points="300,90 410,90 410,150 520,150" fill="none" stroke="#2f855a" stroke-width="3" />
<text x="410" y="278" text-anchor="middle" font-family="sans-serif" font-size="11">deadline d</text>
<text x="290" y="92" text-anchor="end" font-family="sans-serif" font-size="11">V</text>
<text x="290" y="152" text-anchor="end" font-family="sans-serif" font-size="11">0</text>
<text x="470" y="140" text-anchor="middle" font-family="sans-serif" font-size="11">discarded</text>

<text x="680" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Soft</text>
<line x1="570" y1="150" x2="790" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="570" y1="60" x2="570" y2="260" stroke="#333" stroke-width="1.5" />
<line x1="680" y1="60" x2="680" y2="260" stroke="#c53030" stroke-width="1.5" stroke-dasharray="5" />
<polyline points="570,90 680,90 720,115 760,135 790,145" fill="none" stroke="#b7791f" stroke-width="3" />
<text x="680" y="278" text-anchor="middle" font-family="sans-serif" font-size="11">deadline d</text>
<text x="560" y="92" text-anchor="end" font-family="sans-serif" font-size="11">V</text>
<text x="560" y="152" text-anchor="end" font-family="sans-serif" font-size="11">0</text>
<text x="745" y="105" text-anchor="middle" font-family="sans-serif" font-size="11">decaying value</text>
</svg>

### Hard Real Time

#### Definition

A task is **hard real-time** if missing its deadline can cause a failure that is unacceptable: injury, loss of life, damage to equipment, loss of the mission, or violation of a safety requirement. The system must **guarantee** that every deadline is met under all specified operating conditions, including worst-case load, fault scenarios covered by the design, and worst-case hardware behavior.

Because a single miss is unacceptable, the guarantee must be established by **analysis** (worst-case execution time, worst-case response time, worst-case blocking) rather than by testing alone, since testing can only show the presence of misses, not their absence.

#### Characteristics

- Deadlines are **absolute**; there is no notion of "almost on time."
- Designs assume **bounded, known workloads** with a known worst-case arrival pattern (periodic, or sporadic with a minimum inter-arrival time).
- Worst-case behavior dominates the design; average performance is largely irrelevant.
- Determinism is prioritized over throughput. Features that hurt predictability (unbounded caches effects, dynamic allocation, virtual memory paging, speculative behavior with unbounded variance) are avoided or constrained.
- A defined **safe state** must exist for the case where the guarantee is violated by a fault.

#### Robotics Examples

| Function | Typical timing scale | Why it is hard |
| --- | --- | --- |
| Motor phase-current control (FOC inner loop) | 20 to 100 µs | Late updates can cause overcurrent and drive damage |
| Hardware overcurrent or fault shutdown | Microseconds | Power-stage protection |
| Emergency stop and safe torque off processing | Milliseconds | Human safety |
| Balance control of a legged or wheeled inverted-pendulum robot | 1 to 5 ms | Delay erodes stability margin and the robot falls |
| Collision or protective-stop reaction in a collaborative robot | Milliseconds | Contact force limits are safety-relevant |
| Watchdog servicing and heartbeat supervision | Milliseconds to tens of ms | Detect faulty software and force a safe state |

#### Engineering Practices

- Run on platforms with predictable timing: microcontrollers with tightly coupled memory, an RTOS with fixed-priority preemptive scheduling, or dedicated hardware (FPGA logic, hardware PWM and protection blocks).
- Use **static allocation** and bounded loops; avoid recursion and unbounded blocking calls.
- Perform **WCET analysis** and **response-time analysis** and keep explicit margins.
- Use **priority inheritance or ceiling protocols** for shared resources to bound blocking.
- Keep the safety function **independent** of non-critical software where possible, through hardware interlocks, separate processors, or strict partitioning.
- Follow the relevant safety standards for the domain (for example IEC 61508, ISO 13849, ISO 10218, ISO 26262, DO-178C). Compliance depends on the whole system and process rather than the timing mechanism alone.

**Example: Hard Real-Time Control Task with Overrun Trip (FreeRTOS, C)**

```c
#include "FreeRTOS.h"
#include "task.h"

#define CTRL_PERIOD_TICKS   pdMS_TO_TICKS(1)   /* 1 kHz, requires configTICK_RATE_HZ >= 1000 */
#define CTRL_DEADLINE_US    800                /* deadline for one iteration */
#define MAX_CONSECUTIVE_MISSES 1               /* hard: no tolerated misses */

extern uint32_t timer_now_us(void);            /* free-running hardware timer */
extern void     control_step(void);            /* bounded, no allocation */
extern void     enter_safe_state(void);        /* torque off, brake engaged */

void hard_control_task(void *arg)
{
    (void) arg;
    TickType_t last_wake = xTaskGetTickCount();
    uint32_t misses = 0;

    for (;;) {
        vTaskDelayUntil(&last_wake, CTRL_PERIOD_TICKS);

        uint32_t t0 = timer_now_us();
        control_step();
        uint32_t elapsed = timer_now_us() - t0;

        if (elapsed > CTRL_DEADLINE_US) {
            if (++misses >= MAX_CONSECUTIVE_MISSES) {
                enter_safe_state();            /* abort-and-fail-safe policy */
            }
        } else {
            misses = 0;
        }
    }
}
```

The task uses an absolute-time delay to avoid drift, measures execution against its deadline, and follows an **abort and fail-safe** policy. In a real product this software check complements, and does not replace, an independent hardware watchdog and hardware protection.

### Firm Real Time

#### Definition

A task is **firm real-time** if a result delivered after its deadline is **worthless** and is discarded, but the failure to deliver it does not by itself cause a catastrophe. The system tolerates occasional misses, though a high miss rate degrades quality or can escalate to a failure at the application level.

The defining feature is the **cliff without a penalty**: value drops to zero at the deadline, and there is no benefit in finishing late. This differs from soft real time, where late results retain some value, and from hard real time, where a late result is actively harmful.

#### Characteristics

- Late jobs are typically **skipped or dropped** so the system can process the next job on schedule.
- Quality is often described statistically: the **deadline miss ratio** or an **(m,k)-firm** guarantee, meaning at least $m$ of any $k$ consecutive jobs must meet their deadlines.
- Firm tasks often feed estimators or controllers that can tolerate a missing sample (for example by predicting forward or holding the last value) for a bounded time.

$$\text{miss ratio} = \frac{\text{jobs missing their deadline}}{\text{total jobs released}}$$

#### Robotics Examples

| Function | Typical timing scale | Why it is firm |
| --- | --- | --- |
| Camera frame processing in a visual servoing loop | 10 to 33 ms | A stale frame produces an outdated pose estimate and is dropped |
| LiDAR scan-matching or odometry update | 50 to 100 ms | Old scans no longer describe the robot's current state |
| Kalman filter measurement update from a sensor sample | 1 to 20 ms | A very late measurement can be discarded or handled with out-of-sequence logic |
| Streaming setpoint to a remote drive | Milliseconds | A late setpoint is superseded by the next one |
| Conveyor-tracking pick timing | Milliseconds to tens of ms | A pick computed too late misses the moving object |

Note that the classification depends on the design: a vision loop used for **safety** (for example speed and separation monitoring in a collaborative cell) may need to be treated as hard, or wrapped by a hard safety monitor that reacts to the loss of fresh data.

#### Engineering Practices

- **Timestamp** all data with a common monotonic clock and discard data older than a **maximum age**.
- Use **skip** semantics: if a job overruns, drop it rather than queueing a backlog that increases latency further.
- Use **bounded queues** with a "keep latest" policy (queue depth of 1 is common) so consumers always see fresh data.
- Monitor the **miss ratio** and define escalation: for example, if more than $m$ misses occur in a window of $k$, degrade the mode or transition to a safe stop.
- Design the consumer to **tolerate missing inputs**, for example by dead-reckoning or prediction for a bounded interval.

**Example: Firm Sensor Task with Staleness Check and (m,k) Monitoring (C++)**

```cpp
#include <chrono>
#include <deque>
#include <optional>

using Clock = std::chrono::steady_clock;

struct Frame {
    Clock::time_point stamp;   // acquisition time
    // ... pixel data / features
};

class FirmFrameProcessor {
public:
    FirmFrameProcessor(std::chrono::milliseconds max_age, int m, int k)
        : max_age_(max_age), m_(m), k_(k) {}

    // Returns a result only if the frame is fresh enough to be useful.
    std::optional<double> process(const Frame& f) {
        const auto age = Clock::now() - f.stamp;
        if (age > max_age_) {
            record(false);              // firm: stale result has zero value, drop it
            return std::nullopt;
        }
        double pose_error = compute_pose_error(f);  // bounded-time algorithm
        const bool on_time = (Clock::now() - f.stamp) <= max_age_;
        record(on_time);
        return on_time ? std::optional<double>(pose_error) : std::nullopt;
    }

    bool mk_violated() const {
        int hits = 0;
        for (bool h : window_) hits += h ? 1 : 0;
        return static_cast<int>(window_.size()) == k_ && hits < m_;
    }

private:
    void record(bool hit) {
        window_.push_back(hit);
        if (static_cast<int>(window_.size()) > k_) window_.pop_front();
    }
    double compute_pose_error(const Frame&) { return 0.0; /* placeholder */ }

    std::chrono::milliseconds max_age_;
    int m_, k_;
    std::deque<bool> window_;
};
```

When `mk_violated()` returns true, a supervisor can reduce speed, switch to a fallback estimator, or stop the robot, matching the escalation policy defined for the application.

### Soft Real Time

#### Definition

A task is **soft real-time** if a late result still has value, and lateness degrades performance or user experience gradually instead of causing failure. The system aims to meet deadlines **most of the time** and is judged by statistical measures such as average response time, percentile latency, or throughput, rather than by absolute guarantees.

#### Characteristics

- Deadlines are **targets** or service-level objectives, not absolute limits.
- The value of a late result decays smoothly (linearly, exponentially, or in steps).
- Analysis focuses on **averages and tail percentiles** (for example the 95th or 99th percentile of response time).
- Best-effort scheduling and general-purpose operating systems are often adequate, though tuning can still matter.

#### Robotics Examples

| Function | Typical timing scale | Consequence of lateness |
| --- | --- | --- |
| Operator dashboard and visualization refresh | 50 to 500 ms | Choppy display, no effect on control |
| Telemetry logging and data recording | Tens of ms to seconds | Delayed or coarser logs |
| High-level path replanning | 100 ms to seconds | Slower reaction, robot may pause or take a less optimal route |
| Fleet management messaging | Seconds | Delayed task assignment |
| Speech or natural-language interface | Hundreds of ms | Perceived sluggishness |
| Map building and loop-closure optimization | Seconds | Delayed map quality improvement |

#### Engineering Practices

- Give soft tasks **lower priority** than hard and firm tasks, and cap their CPU consumption so they cannot starve critical work.
- Use **buffering and back-pressure** to smooth bursts, and prefer dropping non-essential updates (for example a UI frame) to letting queues grow without bound.
- Measure **percentile latency** rather than only averages, since a good mean can hide a poor tail.
- Use **adaptive quality** ("anytime" algorithms) that return a better answer if given more time and an acceptable one under time pressure.

### Side-by-Side Comparison

| Aspect | Hard | Firm | Soft |
| --- | --- | --- | --- |
| Consequence of a miss | Catastrophic or safety violation | Result discarded, degraded quality | Gradual degradation |
| Value of late result | Zero or negative | Zero | Positive, decaying |
| Tolerance to misses | None | Bounded, statistical | High |
| Guarantee style | Deterministic proof | Deterministic or probabilistic, (m,k) | Statistical, best effort |
| Verification | WCET, schedulability analysis, formal evidence, certification | Analysis plus miss-ratio measurement | Load testing, percentiles |
| Typical platform | MCU, RTOS, FPGA, safety controller | RTOS, PREEMPT_RT Linux, real-time thread on SoC | General-purpose Linux, user-space services |
| Design emphasis | Worst-case determinism | Freshness and graceful loss | Throughput and average latency |
| Typical miss handling | Abort and enter safe state | Skip and drop | Continue late |
| Robotics example | Motor current loop, e-stop | Camera frame in visual servoing | UI, logging |

### Deadline Miss Handling Policies

| Policy | Behavior | Suited to |
| --- | --- | --- |
| **Abort and fail-safe** | Enter a defined safe state immediately | Hard |
| **Skip** | Drop the late job and run the next on schedule | Firm |
| **(m,k)-firm** | Tolerate at most $k-m$ misses in any window of $k$ jobs, escalate otherwise | Firm |
| **Degrade** | Switch to a cheaper algorithm or lower rate | Firm and soft |
| **Continue late** | Let the job finish and accept the lateness | Soft |

A miss must always be **detected** (period overrun counters, timestamp checks, watchdogs) and **reported**, because silent misses hide defects regardless of the class.

### Mixed-Criticality Systems

A robot typically runs all three classes together, so the platform must ensure **temporal isolation**: an overrun in a low-criticality task must not cause a miss in a high-criticality one.

```mermaid
flowchart TD
    subgraph HARD["Hard real time (highest priority, isolated)"]
        H1[Current loop / PWM protection]
        H2[Safety monitor and e-stop logic]
        H3[Watchdog supervisor]
    end
    subgraph FIRM["Firm real time"]
        F1[Vision frame processing]
        F2[State estimation update]
        F3[Sensor fusion]
    end
    subgraph SOFT["Soft real time (lowest priority)"]
        S1[Path replanning]
        S2[Logging and telemetry]
        S3[Operator UI]
    end
    F1 --> F2 --> F3
    F3 -->|bounded queue, latest value| H1
    S1 -->|setpoints via bounded queue| F2
    H3 -.->|monitors heartbeats| F2
    H3 -.->|monitors heartbeats| S1
    H3 -->|on failure| SAFE[Safe state: torque off / brakes on]
```

**Isolation mechanisms**

| Mechanism | How it isolates |
| --- | --- |
| **Fixed priorities** | Hard tasks preempt firm and soft tasks |
| **Execution-time budgeting** (for example `SCHED_DEADLINE` runtime, RTOS budget enforcement) | An overrunning task is throttled instead of consuming others' time |
| **Separate processors or cores** | Hard tasks run on an MCU, an FPGA, or an isolated core while Linux runs soft tasks |
| **Time partitioning** (for example ARINC 653 style windows, hypervisors) | Fixed CPU windows per partition |
| **Memory protection (MPU/MMU)** | A fault in one partition cannot corrupt another |
| **Hardware protection** | Fault inputs and watchdogs act independently of software |
| **Bounded, non-blocking communication** | Lock-free ring buffers or single-slot mailboxes prevent low-priority tasks from blocking high-priority ones |

[Inference] On multicore application processors, shared caches, memory buses, and DRAM controllers can create interference that undermines isolation, so hard functions are commonly placed on dedicated real-time cores or separate devices. Verify on the target hardware.

**Example: Non-Blocking Single-Producer Single-Consumer Ring Buffer (C11)**

```c
#include <stdatomic.h>
#include <stdbool.h>
#include <stddef.h>

#define RB_SIZE 64   /* power of two */

typedef struct {
    float data[RB_SIZE];
    _Atomic size_t head;   /* written by producer */
    _Atomic size_t tail;   /* written by consumer */
} spsc_rb_t;

static inline bool rb_push(spsc_rb_t *rb, float v)
{
    size_t h = atomic_load_explicit(&rb->head, memory_order_relaxed);
    size_t t = atomic_load_explicit(&rb->tail, memory_order_acquire);
    if (((h + 1) & (RB_SIZE - 1)) == t) return false;   /* full: drop, never block */
    rb->data[h] = v;
    atomic_store_explicit(&rb->head, (h + 1) & (RB_SIZE - 1), memory_order_release);
    return true;
}

static inline bool rb_pop(spsc_rb_t *rb, float *out)
{
    size_t t = atomic_load_explicit(&rb->tail, memory_order_relaxed);
    size_t h = atomic_load_explicit(&rb->head, memory_order_acquire);
    if (t == h) return false;                            /* empty */
    *out = rb->data[t];
    atomic_store_explicit(&rb->tail, (t + 1) & (RB_SIZE - 1), memory_order_release);
    return true;
}
```

This structure is valid only for exactly one producer thread and one consumer thread. A soft task can push data toward a hard task without ever blocking it, and a full buffer results in a dropped item, not a stalled critical loop.

### Scheduling and Analysis by Class

#### Hard Tasks: Guaranteed Schedulability

For fixed-priority preemptive scheduling of independent periodic tasks, the worst-case response time of task $i$ is the smallest fixed point of

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $C_i$ is the WCET, $B_i$ is the worst-case blocking from lower-priority tasks sharing resources, $T_j$ is the period of a higher-priority task, and $hp(i)$ is the set of higher-priority tasks. Every hard task must satisfy $R_i \le D_i$.

For rate-monotonic priority assignment with deadlines equal to periods, a sufficient (not necessary) utilization test is

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

**Example: Mixed Task Set**

| Task | Class | $C$ (ms) | $T = D$ (ms) | Priority |
| --- | --- | --- | --- | --- |
| Current loop | Hard | 0.04 | 0.5 | 1 |
| Safety monitor | Hard | 0.1 | 2 | 2 |
| State estimator | Firm | 1.5 | 10 | 3 |
| Vision pre-processing | Firm | 6 | 33 | 4 |
| Logger | Soft | 4 | 100 | 5 |

Utilization of the hard tasks alone: $0.04/0.5 + 0.1/2 = 0.08 + 0.05 = 0.13$. Total utilization: $0.13 + 1.5/10 + 6/33 + 4/100 = 0.13 + 0.15 + 0.182 + 0.04 = 0.502$, which is below the five-task bound $5(2^{1/5}-1) \approx 0.743$, so the whole set passes the sufficient test.

Response time of the state estimator ($B = 0$):

$$R^{(0)} = 1.5$$



$$R^{(1)} = 1.5 + \lceil 1.5/0.5 \rceil (0.04) + \lceil 1.5/2 \rceil (0.1) = 1.5 + 3(0.04) + 1(0.1) = 1.72$$



$$R^{(2)} = 1.5 + \lceil 1.72/0.5 \rceil (0.04) + \lceil 1.72/2 \rceil (0.1) = 1.5 + 4(0.04) + 1(0.1) = 1.76$$



$$R^{(3)} = 1.5 + \lceil 1.76/0.5 \rceil (0.04) + \lceil 1.76/2 \rceil (0.1) = 1.5 + 4(0.04) + 1(0.1) = 1.76$$

The iteration converges to $R = 1.76\ \text{ms} \le 10\ \text{ms}$.

The important point is the **ordering by criticality and rate**: the hard tasks sit at the highest priorities, so their response times are unaffected by the firm and soft tasks (apart from bounded blocking $B_i$ through shared resources, which priority inheritance or ceiling protocols must bound).

**Example: Response-Time Calculation in Python**

```python
import math
from dataclasses import dataclass

@dataclass
class Task:
    name: str
    cls: str       # "hard", "firm", "soft"
    C: float       # WCET (ms)
    T: float       # period (ms)
    D: float       # relative deadline (ms)
    B: float = 0.0 # worst-case blocking (ms)

def response_time(tasks, i, max_iter=1000):
    t = tasks[i]
    R = t.C + t.B
    for _ in range(max_iter):
        R_next = t.C + t.B + sum(math.ceil(R / h.T) * h.C for h in tasks[:i])
        if abs(R_next - R) < 1e-12 or R_next > t.D:
            return R_next
        R = R_next
    return R

tasks = [  # sorted by descending priority
    Task("current",   "hard", 0.04, 0.5,  0.5),
    Task("safety",    "hard", 0.10, 2.0,  2.0),
    Task("estimator", "firm", 1.5,  10.0, 10.0),
    Task("vision",    "firm", 6.0,  33.0, 33.0),
    Task("logger",    "soft", 4.0,  100.0, 100.0),
]

for i, t in enumerate(tasks):
    R = response_time(tasks, i)
    verdict = "OK" if R <= t.D else "MISS"
    print(f"{t.name:10s} [{t.cls:4s}] R = {R:6.3f} ms  D = {t.D:6.1f} ms  {verdict}")
```

**Output**



```
current    [hard] R =  0.040 ms  D =    0.5 ms  OK
safety     [hard] R =  0.180 ms  D =    2.0 ms  OK
estimator  [firm] R =  1.760 ms  D =   10.0 ms  OK
vision     [firm] R =  9.220 ms  D =   33.0 ms  OK
logger     [soft] R = 22.580 ms  D =  100.0 ms  OK
```

The numbers come from the fixed-point iteration above. A hard-real-time claim additionally requires trustworthy WCET values, blocking terms, interrupt interference, and release jitter, none of which this simplified model captures.

#### Firm Tasks: Deadline Handling

Firm tasks can be analyzed like hard tasks when their WCETs are known, and their miss policy (skip, (m,k)) defines what happens when analysis assumptions are violated. Where WCETs are hard to bound (for example vision algorithms with data-dependent runtime), engineers combine **measured high-water marks** with **overrun detection**, and use the miss ratio as an operational metric.

#### Soft Tasks: Statistical Performance

For soft tasks, queueing models provide useful estimates. For an M/M/1 queue with arrival rate $\lambda$ and service rate $\mu$ (utilization $\rho = \lambda/\mu < 1$), the mean response time is

$$E[R] = \frac{1}{\mu - \lambda}$$

which grows without bound as $\rho \to 1$, illustrating why soft tasks should not be run near saturation and why they must be prevented from sharing capacity with hard tasks.

### Real-Time Linux and Class Suitability

| Platform / mechanism | Suited to | Notes |
| --- | --- | --- |
| Bare metal or RTOS on an MCU | Hard | Best determinism; small, analyzable code base |
| FPGA logic | Hard | Cycle-exact, independent of software |
| Real-time cores of a SoC (Cortex-R, Cortex-M) running an RTOS | Hard | Common in heterogeneous SoCs |
| Linux with `PREEMPT_RT`, `SCHED_FIFO`, CPU isolation, `mlockall` | Firm, and soft; sometimes hard-adjacent for relaxed deadlines | Worst-case latency must be measured on the exact hardware and configuration; certification evidence for hard use is a substantial effort |
| Linux with `SCHED_DEADLINE` | Firm | Provides runtime, deadline, and period reservation |
| Stock general-purpose Linux with default scheduler | Soft | No latency bound |
| ROS 2 nodes on Linux | Firm and soft | Executors, DDS threads, and allocation introduce jitter unless configured carefully |

[Unverified] Claims that a specific Linux configuration is "hard real-time" should be treated cautiously. Whether a given system meets a hard deadline depends on the hardware (including firmware behavior such as System Management Interrupts), the kernel version, the driver set, and the load, and must be established with long-duration worst-case measurement and, for safety functions, appropriate assurance evidence.

**Example: Firm-Class Thread Setup with `SCHED_DEADLINE` (C, Linux)**

```c
#define _GNU_SOURCE
#include <linux/sched.h>
#include <sched.h>
#include <stdint.h>
#include <string.h>
#include <sys/syscall.h>
#include <unistd.h>

struct sched_attr_local {
    uint32_t size;
    uint32_t sched_policy;
    uint64_t sched_flags;
    int32_t  sched_nice;
    uint32_t sched_priority;
    uint64_t sched_runtime;    /* ns: CPU budget per period */
    uint64_t sched_deadline;   /* ns */
    uint64_t sched_period;     /* ns */
};

int set_deadline_policy(uint64_t runtime_ns, uint64_t deadline_ns, uint64_t period_ns)
{
    struct sched_attr_local attr;
    memset(&attr, 0, sizeof attr);
    attr.size           = sizeof attr;
    attr.sched_policy   = 6;              /* SCHED_DEADLINE */
    attr.sched_runtime  = runtime_ns;     /* e.g. 3 ms  */
    attr.sched_deadline = deadline_ns;    /* e.g. 10 ms */
    attr.sched_period   = period_ns;      /* e.g. 10 ms */
    return syscall(SYS_sched_setattr, 0, &attr, 0);
}
```

The kernel performs admission control and throttles a thread that exceeds its runtime budget, which protects other tasks from an overrunning firm task. Root privileges or appropriate capabilities are required, and the constant and struct layout should be verified against the installed kernel headers.

### Classification Procedure

Follow a structured process to classify each function:

1. **Identify the function and its physical consequence.** What happens in the plant, to people, or to the mission if the result is late?
2. **Quantify the deadline** from plant dynamics or safety requirements (for example the phase-margin delay budget, stopping distance, or frame age tolerance).
3. **Assess the value of a late result.** Is it harmful (hard), useless (firm), or still partially useful (soft)?
4. **Determine miss tolerance.** Is any miss acceptable? How many in a window?
5. **Choose the miss policy** (abort, skip, degrade, continue).
6. **Select a platform and isolation strategy** consistent with the class.
7. **Define the verification evidence**: analysis, measurement, tests, and standards compliance where applicable.
8. **Re-evaluate** when the application changes, since a function can move between classes (for example a vision loop becoming safety-relevant).

**Example: Delay Margin as a Class Driver**

For a control loop with crossover frequency $\omega_c$ and phase margin $PM$ (in radians), the maximum tolerable additional delay is

$$\tau_{\max} = \frac{PM}{\omega_c}$$

With $\omega_c = 2\pi \cdot 100 = 628.3\ \text{rad/s}$ and $PM = 0.7\ \text{rad}$, $\tau_{\max} \approx 1.1\ \text{ms}$. If a late sample pushes the delay beyond this bound the loop can become unstable and the robot can fall or oscillate destructively, so this loop is **hard**. In contrast, an outer position-planning loop with a crossover of $2\pi \cdot 1 = 6.28\ \text{rad/s}$ and the same phase margin tolerates about 111 ms of delay, which is compatible with **firm** or **soft** treatment.

### Testing and Verification by Class

| Class | Primary evidence | Testing focus |
| --- | --- | --- |
| **Hard** | WCET analysis, schedulability proof, code review, static analysis, hardware-in-the-loop, fault injection, certification artifacts | Worst-case stress, fault scenarios, verifying safe-state transitions, long-duration soak |
| **Firm** | Response-time analysis where possible, measured high-water marks, miss-ratio statistics | Sustained load, overload behavior, freshness checks, (m,k) monitoring |
| **Soft** | Load and performance testing, percentile latency tracking | Throughput, tail latency, resource limits, degradation behavior |

Common techniques across classes include GPIO toggling with a logic analyzer, cycle counters, tracing tools (Tracealyzer, SEGGER SystemView, `ftrace`, LTTng), and `cyclictest` for Linux scheduling latency. Report the maximum, the 99.9th and 99.99th percentiles, and histograms, not only the mean.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Equating "real-time" with "fast" | Deadlines missed under worst-case load | Define explicit deadlines and verify worst-case bounds |
| Labeling a whole product "hard real-time" | Over-engineered non-critical parts, or under-engineered critical ones | Classify each function individually |
| Treating a firm task as soft | Stale data used in control, degraded or unsafe behavior | Enforce maximum data age and skip semantics |
| Treating a safety function as firm | A miss causes injury or damage with no defined reaction | Apply hard-class analysis, independence, and a safe state |
| Running hard tasks on a general-purpose OS with no analysis | Unbounded jitter from paging, allocation, and interrupts | Use an RTOS, MCU, or FPGA, or provide rigorous measured and analyzed evidence |
| Soft tasks sharing locks with hard tasks | Priority inversion and unbounded blocking | Priority inheritance or ceiling, or lock-free bounded queues |
| Unbounded queues between tasks | Latency growth and memory exhaustion | Bounded queues with drop or keep-latest policy |
| Ignoring overload behavior | Cascading misses | Overrun detection, load shedding, budget enforcement |
| Relying on average latency | Rare tail events cause misses | Track maxima and tail percentiles |
| No safe state defined | Undefined behavior when guarantees fail | Define and test the safe state for each hard function |
| Using the wall clock for intervals | Time jumps corrupt timing | Use a monotonic clock |

### Practical Design Checklist

- Every timing-relevant function has a documented **class**, **period or minimum inter-arrival time**, **deadline**, **WCET or measured bound**, and **miss policy**.
- Hard functions run on an isolated, analyzable platform with hardware protection behind them.
- Data between classes flows through **bounded, non-blocking** channels with timestamps and staleness limits.
- An independent **watchdog and supervisor** monitors heartbeats and forces a safe state on failure.
- Overruns and deadline misses are **counted, logged, and alarmed**.
- Timing is validated under **worst-case load and fault conditions** on the real hardware for long durations.
- The classification is **reviewed whenever requirements change**.

Behavior of timing, scheduling, and hardware interference varies by platform, RTOS or kernel version, and configuration, so all conclusions should be validated on the target system.

**Conclusion**

Hard, firm, and soft real time describe how severely lateness is punished: catastrophically and unacceptably (hard), by discarding a now-useless result (firm), or by a gradual loss of quality (soft). The distinction drives every downstream decision, including the choice of hardware and operating system, the scheduling and resource-sharing strategy, the level of analysis required, the miss-handling policy, and the certification effort. Robotic systems are mixed-criticality by nature, so good engineering means classifying each function individually, isolating classes from one another with priorities, budgets, partitioning, and bounded communication, and providing evidence appropriate to each class, with a defined safe state whenever a hard guarantee can no longer be met.

**Related Topics**

- Time-utility functions and value-based scheduling
- Worst-case execution time analysis (static, measurement-based, hybrid, probabilistic)
- Rate monotonic and EDF schedulability analysis, including release jitter and blocking
- Priority inheritance, priority ceiling, and stack resource policies
- (m,k)-firm scheduling and weakly hard real-time systems
- Mixed-criticality scheduling (for example Vestal's model) and time-partitioned architectures (ARINC 653)
- Linux `PREEMPT_RT`, `SCHED_DEADLINE`, and latency benchmarking with `cyclictest`
- ROS 2 real-time executors, callback groups, and QoS deadline policies
- Watchdog design and safe-state architectures
- Functional safety standards (IEC 61508, ISO 13849, ISO 10218, ISO 26262, DO-178C)
- Time synchronization (NTP, PTP) and deterministic networking (TSN, EtherCAT)
- Control design with delay and jitter compensation
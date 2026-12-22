## Real Time Concepts and Timing Requirements


### Overview

A **real-time system** is one whose correctness depends not only on the logical result of a computation but also on the **time** at which the result is produced. A correct answer delivered too late is a wrong answer. In robotics and automation, this applies to motor current loops, balance controllers, safety interlocks, sensor fusion, conveyor synchronization, and any pipeline where a physical process will not wait for software.

"Real-time" does not mean "fast." A system that responds in 10 ms every time can be real-time for a task with a 20 ms deadline, while a system averaging 100 µs but occasionally taking 50 ms is not real-time for that same task. The defining property is **predictability**: bounded, analyzable timing behavior.

**Key Points**

- Correctness = logical correctness + temporal correctness.
- Real-time is about **bounded worst-case behavior**, not average speed.
- Timing requirements are expressed as periods, deadlines, latencies, and jitter bounds, and must be derived from the physics and safety needs of the application.
- Systems are classified as **hard**, **firm**, or **soft** based on the consequence of a missed deadline.
- Meeting timing requirements is demonstrated through analysis (WCET, schedulability) and measurement, not by assumption.

### Classification of Real-Time Systems

| Class | Consequence of missed deadline | Value of a late result | Robotics example |
| --- | --- | --- | --- |
| **Hard** | Catastrophic failure or safety violation | Negative (harmful) | Emergency stop, airbag-style safety trip, motor current limiting, flight control |
| **Firm** | Result is discarded; degraded quality but no catastrophe | Zero | Video frame in a visual servoing loop, sensor sample in a Kalman filter update |
| **Soft** | Degraded performance that decreases with lateness | Diminishing but positive | GUI updates, telemetry logging, path replanning display |

Real systems are usually **mixed**: a robot runs hard real-time tasks (current loop, watchdog), firm tasks (perception frames), and soft tasks (logging, UI) on the same platform. The engineering challenge is **isolating** them so soft tasks cannot disturb hard ones.

**Event-triggered vs. time-triggered**

- **Time-triggered**: activities start at predetermined instants from a global schedule (for example a cyclic executive or a TTEthernet-style network). Highly predictable and easy to verify, but less flexible.
- **Event-triggered**: activities start in response to interrupts or messages. Flexible and responsive, but timing analysis is harder because arrival patterns vary.

### Fundamental Timing Terminology

| Term | Definition |
| --- | --- |
| **Task / job** | A task is a unit of work. A **job** is one execution instance of a task. |
| **Release time** $r_i$ | The instant a job becomes ready to run |
| **Start time** | The instant the job first gets the CPU |
| **Completion (finish) time** $f_i$ | The instant the job finishes |
| **Absolute deadline** $d_i$ | The instant by which the job must be complete |
| **Relative deadline** $D_i$ | Deadline measured from release: $D_i = d_i - r_i$ |
| **Period** $T_i$ | Time between successive releases of a periodic task |
| **Minimum inter-arrival time** | Smallest gap between releases of a **sporadic** task |
| **Execution time** $C_i$ | CPU time the job needs; the **WCET** (worst-case execution time) is its upper bound |
| **Response time** $R_i$ | $R_i = f_i - r_i$; the job meets its deadline if $R_i \le D_i$ |
| **Latency** | Delay between a stimulus (event) and the system's response |
| **Jitter** | Variation in timing between instances |
| **Slack (laxity)** | $D_i - R_i$, the spare time before the deadline |
| **Utilization** $U_i$ | $C_i / T_i$, the fraction of CPU a task requires |
| **Phase (offset)** $\phi_i$ | Delay of the first release relative to time zero |

#### Task Arrival Models

- **Periodic**: released every $T_i$ (for example a 1 kHz control loop, $T = 1\,\text{ms}$).
- **Sporadic**: released irregularly but with a guaranteed minimum inter-arrival time (for example a limit-switch interrupt debounced to at most one per 5 ms).
- **Aperiodic**: released irregularly with no guaranteed bound, which is problematic for hard real-time guarantees unless handled through a server mechanism or admission control.

#### Timeline of a Job

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" role="img">
<title>Job Timing Parameters (svg_diagram)</title>
<rect x="0" y="0" width="800" height="260" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">Job Timing Parameters (svg_diagram)</text>
<line x1="40" y1="170" x2="770" y2="170" stroke="#333" stroke-width="2" />
<polygon points="770,170 760,165 760,175" fill="#333" />
<text x="765" y="192" text-anchor="end" font-family="sans-serif" font-size="11">time</text>
<line x1="80" y1="100" x2="80" y2="180" stroke="#2b6cb0" stroke-width="2" />
<text x="80" y="92" text-anchor="middle" font-family="sans-serif" font-size="12">release r</text>
<rect x="160" y="140" width="90" height="30" fill="#bee3f8" stroke="#2b6cb0" />
<text x="205" y="160" text-anchor="middle" font-family="sans-serif" font-size="11">run</text>
<rect x="250" y="140" width="60" height="30" fill="#fed7d7" stroke="#c53030" />
<text x="280" y="160" text-anchor="middle" font-family="sans-serif" font-size="11">preempted</text>
<rect x="310" y="140" width="110" height="30" fill="#bee3f8" stroke="#2b6cb0" />
<text x="365" y="160" text-anchor="middle" font-family="sans-serif" font-size="11">run</text>
<line x1="160" y1="110" x2="160" y2="180" stroke="#2f855a" stroke-width="2" stroke-dasharray="4" />
<text x="160" y="104" text-anchor="middle" font-family="sans-serif" font-size="12">start</text>
<line x1="420" y1="110" x2="420" y2="180" stroke="#2f855a" stroke-width="2" stroke-dasharray="4" />
<text x="420" y="104" text-anchor="middle" font-family="sans-serif" font-size="12">finish f</text>
<line x1="600" y1="100" x2="600" y2="180" stroke="#c53030" stroke-width="2" />
<text x="600" y="92" text-anchor="middle" font-family="sans-serif" font-size="12">deadline d</text>
<line x1="80" y1="205" x2="420" y2="205" stroke="#333" />
<text x="250" y="222" text-anchor="middle" font-family="sans-serif" font-size="11">response time R = f - r</text>
<line x1="80" y1="238" x2="600" y2="238" stroke="#333" />
<text x="340" y="254" text-anchor="middle" font-family="sans-serif" font-size="11">relative deadline D = d - r</text>
<line x1="420" y1="125" x2="600" y2="125" stroke="#805ad5" />
<text x="510" y="120" text-anchor="middle" font-family="sans-serif" font-size="11">slack</text>
</svg>

### Sources of Latency and Jitter

Every path from a physical event to a physical response accumulates delays. Identifying them is the first step in budgeting.

| Stage | Typical contributors |
| --- | --- |
| **Sensing** | Sensor conversion time, filtering delay, exposure time (cameras) |
| **Transport in** | Bus arbitration (CAN), network stack, DMA transfer, interrupt coalescing |
| **Interrupt handling** | Interrupt masking by other code, interrupt controller latency, context save |
| **Scheduling** | Waiting for higher-priority tasks, non-preemptible sections, priority inversion |
| **Computation** | Execution time, cache misses, branch misprediction, memory contention |
| **Transport out** | Queueing, bus arbitration, network stack |
| **Actuation** | Driver dead time, PWM update boundaries, mechanical response |

Common jitter sources on general-purpose hardware include CPU frequency scaling, caches and shared memory contention between cores, **System Management Interrupts (SMIs)**, dynamic memory allocation, page faults, garbage collection, and lock contention. Behavior varies by platform, so measurement on the target hardware is necessary.

### Timing Requirements for Control Systems

Timing requirements should originate from the plant and the control design rather than from convenience.

#### Sampling Period Selection

For a sampled-data control loop, the sampling frequency $f_s = 1/T_s$ must be high enough to capture plant dynamics. A widely used rule of thumb [Inference] is to sample 10 to 30 times faster than the desired closed-loop bandwidth:

$$f_s \approx (10 \text{ to } 30) \cdot f_{bw}$$

The **Nyquist criterion** sets a hard lower limit for signal reconstruction:

$$f_s > 2 f_{\max}$$

where $f_{\max}$ is the highest frequency component of interest. Sensor signals should pass through an anti-aliasing filter before sampling.

#### Effect of Delay on Stability

A pure time delay $\tau$ adds phase lag that grows with frequency and erodes phase margin:

$$\Delta\phi(\omega) = -\omega \tau \ \text{(radians)}$$

At the gain crossover frequency $\omega_c$, the delay reduces the phase margin by $\omega_c \tau$. If the phase margin falls to zero, the loop becomes unstable. The **delay margin** is the largest additional delay the loop tolerates:

$$\tau_{\max} = \frac{PM}{\omega_c}$$

where $PM$ is the phase margin in radians. This links timing requirements directly to control performance: latency and jitter are part of the control design, not just implementation details.

**Example: Delay Margin Calculation**

A position loop has a crossover frequency of $\omega_c = 2\pi \cdot 50 = 314.16\ \text{rad/s}$ and a phase margin of $45^\circ = 0.785\ \text{rad}$.

$$\tau_{\max} = \frac{0.785}{314.16} \approx 2.5\ \text{ms}$$

The total loop delay budget (sensing, computation, actuation, and half a sample period from zero-order hold) must stay well below 2.5 ms, and a safety factor is usually applied.

#### Jitter and Variable Sampling

Most digital control designs assume a constant sampling period. Sampling jitter effectively introduces noise and varying phase shift. If the actual period varies, discrete-time gains such as the derivative term $K_d/T_s$ and the integral term $K_i T_s$ become incorrect. Robust implementations either read a hardware timer to measure the true elapsed time, or use hardware-triggered sampling so that the ADC conversion instant is jitter-free regardless of software timing.

### Deadline Types and Miss Handling

| Policy | Behavior on deadline miss | Typical use |
| --- | --- | --- |
| **Abort and fail-safe** | Enter a defined safe state immediately | Hard real-time safety functions |
| **Skip** | Drop the late job, run the next on schedule | Firm tasks such as periodic sensor processing |
| **Continue late** | Allow the job to finish, accept degradation | Soft tasks |
| **(m,k)-firm** | Tolerate at most $m$ misses in any window of $k$ consecutive jobs | Control loops tolerant of occasional loss |
| **Degrade** | Switch to a cheaper algorithm or lower rate | Perception under overload |

Deadline misses should be **detected** (a watchdog, a timestamp check, or a period-overrun counter) and **reported**, since silent misses hide defects.

### Worst-Case Execution Time (WCET)

WCET is the upper bound on a task's execution time on a specific hardware platform, for all possible inputs and hardware states.

**Approaches**

| Approach | Description | Strength | Limitation |
| --- | --- | --- | --- |
| **Static analysis** | Analyze the binary's control flow and a hardware timing model | Safe upper bounds | Requires accurate processor model; hard on modern caches and pipelines |
| **Measurement-based** | Run the code with stress inputs and record maximum | Simple, realistic | Cannot prove the true maximum was observed |
| **Hybrid** | Measure basic blocks and combine structurally | Balance | Tool support and pessimism vary |
| **Probabilistic (pWCET)** | Use extreme value theory on measurements | Gives exceedance probabilities | Statistical assumptions must be validated |

Practical guidance:

- Write code with **bounded loops**, no recursion, no unbounded dynamic allocation, and no blocking calls of unknown duration.
- Prefer platforms with predictable timing (MCUs with tightly coupled memory, no or lockable caches) for hard real-time tasks.
- Measure the **high-water mark** and add a safety margin, understanding that a measured maximum is an observation, not a proof.

### Real-Time Scheduling

A **scheduler** decides which ready job runs. Schedulability analysis determines whether all deadlines are met.

#### Scheduling Approaches

| Approach | Description |
| --- | --- |
| **Cyclic executive** | A fixed table of function calls in a repeating major cycle. Simple and deterministic; hard to modify. |
| **Fixed-priority preemptive** | Each task has a static priority; the highest-priority ready task runs. Supported by nearly all RTOSes. |
| **Dynamic-priority (EDF)** | Priority follows the nearest absolute deadline. Higher theoretical utilization bound. |
| **Time-partitioned** | CPU time is divided into fixed windows per partition (for example ARINC 653) for isolation. |

#### Rate Monotonic Scheduling (RMS)

RMS is the optimal fixed-priority assignment for independent periodic tasks with deadlines equal to periods: **shorter period gets higher priority**.

**Utilization bound (Liu and Layland)**: a set of $n$ tasks is schedulable under RMS if

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$, the bound approaches $\ln 2 \approx 0.693$. This test is **sufficient but not necessary**: task sets exceeding the bound may still be schedulable, which requires exact analysis.

| $n$ | Bound |
| --- | --- |
| 1 | 1.000 |
| 2 | 0.828 |
| 3 | 0.780 |
| 4 | 0.757 |
| 8 | 0.724 |

#### Response Time Analysis (RTA)

For fixed-priority preemptive scheduling, the worst-case response time of task $i$ is the smallest fixed point of

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the blocking time caused by lower-priority tasks holding shared resources. Iterate starting from $R_i^{(0)} = C_i + B_i$ until $R_i^{(k+1)} = R_i^{(k)}$ or the value exceeds $D_i$ (unschedulable). The test is exact for the model's assumptions (independent tasks, known WCETs, no release jitter). With release jitter $J_j$, the interference term becomes $\lceil (R_i + J_j)/T_j \rceil C_j$.

**Example: RTA for Three Tasks**

| Task | $C$ (ms) | $T = D$ (ms) | Priority |
| --- | --- | --- | --- |
| Current loop | 0.05 | 0.5 | 1 (highest) |
| Velocity loop | 0.2 | 2 | 2 |
| Planner interface | 3 | 10 | 3 |

Utilization: $0.05/0.5 + 0.2/2 + 3/10 = 0.1 + 0.1 + 0.3 = 0.5$, below the 3-task bound of 0.780, so the set is schedulable under RMS.

Exact check for the planner interface ($B = 0$):

$$R^{(0)} = 3$$



$$R^{(1)} = 3 + \lceil 3/0.5 \rceil (0.05) + \lceil 3/2 \rceil (0.2) = 3 + 6(0.05) + 2(0.2) = 3.7$$



$$R^{(2)} = 3 + \lceil 3.7/0.5 \rceil (0.05) + \lceil 3.7/2 \rceil (0.2) = 3 + 8(0.05) + 2(0.2) = 3.8$$



$$R^{(3)} = 3 + \lceil 3.8/0.5 \rceil (0.05) + \lceil 3.8/2 \rceil (0.2) = 3 + 8(0.05) + 2(0.2) = 3.8$$

The iteration converges at $R = 3.8\ \text{ms} \le 10\ \text{ms}$, so the deadline is met with 6.2 ms of slack.

**Example: RTA in Python**

```python
import math
from dataclasses import dataclass

@dataclass
class Task:
    name: str
    C: float       # WCET
    T: float       # period
    D: float       # relative deadline
    B: float = 0.0 # blocking

def response_time(tasks, i, max_iter=1000):
    """tasks sorted by descending priority (index 0 = highest)."""
    t = tasks[i]
    R = t.C + t.B
    for _ in range(max_iter):
        interference = sum(math.ceil(R / h.T) * h.C for h in tasks[:i])
        R_next = t.C + t.B + interference
        if abs(R_next - R) < 1e-12:
            return R_next
        if R_next > t.D:
            return R_next   # exceeds deadline: unschedulable
        R = R_next
    return R

tasks = [
    Task("current",  0.05, 0.5,  0.5),
    Task("velocity", 0.2,  2.0,  2.0),
    Task("planner",  3.0,  10.0, 10.0),
]

for i, t in enumerate(tasks):
    R = response_time(tasks, i)
    status = "OK" if R <= t.D else "MISS"
    print(f"{t.name:10s} R = {R:.3f} ms  D = {t.D} ms  {status}")
```

**Output**



```
current    R = 0.050 ms  D = 0.5 ms  OK
velocity   R = 0.300 ms  D = 2.0 ms  OK
planner    R = 3.800 ms  D = 10.0 ms  OK
```

#### Earliest Deadline First (EDF)

EDF assigns the highest priority to the job with the nearest absolute deadline. For independent periodic tasks with $D_i = T_i$ on a single processor, EDF is optimal, and the set is schedulable if and only if

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

The trade-off: under overload EDF can suffer a **domino effect** where many tasks miss deadlines, whereas fixed-priority scheduling degrades more predictably because low-priority tasks fail first. Most commercial RTOSes provide fixed-priority scheduling as the primary policy, while Linux offers `SCHED_DEADLINE` (a Constant Bandwidth Server based on EDF).

#### Multicore Considerations

Multicore scheduling is substantially harder. **Partitioned** scheduling pins tasks to cores and applies single-core analysis, while **global** scheduling lets tasks migrate. Shared caches, memory buses, and DRAM controllers create **interference** that inflates execution time in ways single-core WCET analysis does not capture. For hard real-time work, common mitigations include core isolation, cache partitioning, and bounding memory bandwidth per core. [Inference] Safety-critical certified systems often remain single-core or strictly partitioned for this reason.

### Resource Sharing, Blocking, and Priority Inversion

When tasks share resources through mutexes, a high-priority task can be blocked by a low-priority one. **Priority inversion** occurs when a medium-priority task preempts the low-priority holder, indirectly delaying the high-priority task for an unbounded time.

```mermaid
sequenceDiagram
    participant L as Low priority
    participant M as Medium priority
    participant H as High priority
    L->>L: Locks mutex
    H->>H: Released, needs mutex
    H-->>L: Blocked on mutex
    M->>M: Released, preempts L
    Note over H,M: H waits for M (unbounded inversion)
    M->>M: Completes
    L->>L: Resumes, unlocks mutex
    H->>H: Acquires mutex, runs
```

The 1997 Mars Pathfinder resets are a well-known real-world example of this failure mode.

**Protocols**

| Protocol | Mechanism | Bounds blocking to | Deadlock |
| --- | --- | --- | --- |
| **Priority Inheritance (PIP)** | Holder temporarily inherits the priority of the highest-priority waiter | One critical section per lower-priority task per resource, but chained blocking possible | Still possible |
| **Priority Ceiling Protocol (PCP)** | Each resource has a ceiling (highest priority of any user); a task can lock only if its priority exceeds all ceilings currently held | One critical section total | Prevented |
| **Immediate Ceiling (Stack Resource Policy variant)** | Holder immediately raises to the ceiling on lock | One critical section total | Prevented |

Most RTOSes support priority inheritance mutexes (in POSIX, `PTHREAD_PRIO_INHERIT`, and `PTHREAD_PRIO_PROTECT` for ceilings).

**Example: Priority-Inheritance Mutex in POSIX C**

```c
#include <pthread.h>

pthread_mutex_t lock;

void init_lock(void)
{
    pthread_mutexattr_t attr;
    pthread_mutexattr_init(&attr);
    pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
    pthread_mutex_init(&lock, &attr);
    pthread_mutexattr_destroy(&attr);
}
```

**Design guidance:** keep critical sections short and of bounded length, avoid holding locks across blocking calls, and prefer lock-free single-producer/single-consumer ring buffers or double buffering between control tasks and non-real-time tasks.

### Interrupts and Latency Analysis

**Interrupt latency** is the time from the hardware event to the first instruction of the interrupt service routine (ISR). It is the sum of the longest interrupt-disabled section, the hardware response time, and any higher-priority interrupt handling.

Good practice:

- Keep ISRs **short**: acknowledge the hardware, capture a timestamp or data, and defer processing to a task (the "top half / bottom half" split, or a deferred-work queue).
- Never call blocking or unbounded-time functions from an ISR.
- Use RTOS-provided ISR-safe APIs (for example `xQueueSendFromISR` in FreeRTOS).
- Account for ISR execution as a highest-priority "task" in schedulability analysis, with its minimum inter-arrival time.

**Example: Deferred Processing in FreeRTOS**

```c
#include "FreeRTOS.h"
#include "semphr.h"
#include "task.h"

static SemaphoreHandle_t adc_ready;
static volatile uint16_t adc_sample;

void ADC_IRQHandler(void)
{
    BaseType_t woken = pdFALSE;
    adc_sample = ADC_ReadResult();           // minimal work in ISR
    ADC_ClearFlag();
    xSemaphoreGiveFromISR(adc_ready, &woken);
    portYIELD_FROM_ISR(woken);               // switch immediately if needed
}

void control_task(void *arg)
{
    (void) arg;
    for (;;) {
        xSemaphoreTake(adc_ready, portMAX_DELAY);
        run_control_step(adc_sample);        // bounded computation
    }
}

void app_init(void)
{
    adc_ready = xSemaphoreCreateBinary();
    xTaskCreate(control_task, "ctrl", 512, NULL, configMAX_PRIORITIES - 2, NULL);
}
```

### Periodic Task Implementation

Drift-free periodic execution requires sleeping until an **absolute** time rather than for a relative duration.

**Example: Absolute-Time Periodic Loop (POSIX C)**

```c
#include <time.h>
#include <stdint.h>

#define NSEC_PER_SEC 1000000000L

static void timespec_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

void periodic_loop(long period_ns)
{
    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        timespec_add_ns(&next, period_ns);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        struct timespec start, end;
        clock_gettime(CLOCK_MONOTONIC, &start);
        control_step();
        clock_gettime(CLOCK_MONOTONIC, &end);

        int64_t exec_ns = (end.tv_sec - start.tv_sec) * NSEC_PER_SEC
                        + (end.tv_nsec - start.tv_nsec);
        if (exec_ns > period_ns) {
            report_overrun(exec_ns);   // deadline miss detection
        }
    }
}
```

Using `TIMER_ABSTIME` with a monotonic clock prevents cumulative drift and is unaffected by wall-clock adjustments (for example NTP steps).

**Example: FreeRTOS Periodic Task**

```c
void periodic_task(void *arg)
{
    (void) arg;
    TickType_t last_wake = xTaskGetTickCount();
    const TickType_t period = pdMS_TO_TICKS(1);   // 1 kHz, tick rate must allow this

    for (;;) {
        vTaskDelayUntil(&last_wake, period);
        control_step();
    }
}
```

`vTaskDelayUntil` measures from the previous wake time, which avoids drift, whereas `vTaskDelay` measures from the call and accumulates drift. The achievable resolution depends on `configTICK_RATE_HZ`.

### Real-Time on Linux and ROS 2

General-purpose Linux is not hard real-time by default, but it can achieve bounded latencies suitable for many soft and firm tasks.

| Technique | Purpose |
| --- | --- |
| **`PREEMPT_RT` patch set** | Makes most of the kernel preemptible and converts spinlocks and interrupt handlers into schedulable, threaded entities. Merged into the mainline kernel for supported architectures in recent releases [Unverified: check the kernel version and architecture]. |
| **`SCHED_FIFO` / `SCHED_RR`** | Real-time scheduling classes with static priorities |
| **`SCHED_DEADLINE`** | EDF-based scheduling with runtime, deadline, and period parameters |
| **`mlockall(MCL_CURRENT | MCL_FUTURE)`** | Prevents page faults by locking memory |
| **Pre-faulting stack and heap** | Touch memory at startup so runtime accesses do not fault |
| **CPU isolation** (`isolcpus`, `nohz_full`, `rcu_nocbs`, cgroups cpusets) | Dedicates cores to real-time threads |
| **IRQ affinity** | Steers interrupts away from real-time cores |
| **Disable frequency scaling and deep C-states** | Reduces wake-up latency variation |
| **Avoid dynamic allocation** in the loop (or use a real-time allocator such as TLSF) | Removes unbounded `malloc` latency |

**Example: Configure a Real-Time Thread (C)**

```c
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <string.h>

int setup_realtime(pthread_t thread, int priority, int cpu)
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) return -1;

    struct sched_param sp;
    memset(&sp, 0, sizeof sp);
    sp.sched_priority = priority;            // 1..99 for SCHED_FIFO
    if (pthread_setschedparam(thread, SCHED_FIFO, &sp) != 0) return -2;

    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    if (pthread_setaffinity_np(thread, sizeof set, &set) != 0) return -3;

    return 0;
}
```

**Measuring latency with `cyclictest`**

```bash
sudo cyclictest --mlockall --smp --priority=80 --interval=200 --distance=0 \
    --histogram=400 --duration=1h
```

The maximum reported latency under realistic load (for example a concurrent stress workload) is the figure of interest, not the average. Results depend strongly on hardware, firmware (SMIs), and configuration.

**ROS 2 considerations**

- Executor callbacks, default DDS threads, and dynamic memory allocation can introduce jitter. Use a real-time-configured executor and pre-allocated messages for latency-critical nodes.
- Callback groups and multi-threaded executors allow separation of time-critical and non-critical callbacks, but do not by themselves guarantee deadlines.
- Keep hard real-time loops (kilohertz current or velocity control) outside the ROS 2 graph, on an MCU, FPGA, or a dedicated real-time thread, and use ROS 2 for setpoints and monitoring.
- Quality of Service (QoS) settings include a **deadline** policy (expected maximum interval between messages) and **lifespan**, which help detect timing violations at the communication layer. These provide detection and notification rather than enforcement.

**Example: ROS 2 QoS Deadline (Python)**

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from rclpy.duration import Duration

qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    deadline=Duration(seconds=0, nanoseconds=20_000_000),   # expect a message every 20 ms
)
```

A deadline callback can be registered through subscription event handlers to react when the interval is exceeded [Unverified: exact API names differ between ROS 2 distributions and client libraries].

### Time and Clocks

| Concept | Notes |
| --- | --- |
| **Monotonic clock** | Never goes backward; correct for measuring intervals (`CLOCK_MONOTONIC`) |
| **Wall clock** | Can jump (NTP, manual set); use only for timestamps meant for humans or logs |
| **Hardware timestamping** | Latching a free-running counter in hardware gives precise event times |
| **Clock synchronization** | NTP gives millisecond-scale accuracy; **PTP (IEEE 1588)** with hardware timestamping can reach sub-microsecond accuracy on suitable networks [Inference: depends on hardware support and network design] |
| **Timer resolution** | Determined by hardware timer and tick configuration; a 1 kHz RTOS tick cannot schedule at 100 µs |
| **Clock drift** | Crystal oscillators drift (tens of ppm typical), so distributed systems need periodic resynchronization |

Sensor fusion requires that all measurements carry timestamps from a common clock, since a 5 ms timestamp error on a robot moving at 2 m/s produces a 1 cm position error.

### Building a Timing Budget

A **timing budget** allocates the end-to-end deadline across stages and is verified by measurement.

**Example: End-to-End Budget for Obstacle Stop**

Requirement: stop request must reach the motor driver within 20 ms of an obstacle detection event.

| Stage | Budget (ms) | Notes |
| --- | --- | --- |
| Sensor conversion and filtering | 4 | Includes filter group delay |
| Sensor bus transfer (SPI or CAN) | 1 | Worst-case arbitration included |
| Interrupt latency and task wake-up | 0.5 | Measured maximum |
| Safety logic execution (WCET) | 1 | Bounded, no allocation |
| Command transmission to drive | 2 | Includes bus queueing |
| Drive processing and PWM update | 1 | Next PWM boundary |
| **Subtotal** | **9.5** |  |
| Margin | 10.5 | Held for uncertainty and future changes |
| **Total** | **20** | Requirement |

For the stopping distance, if the robot moves at speed $v$ and the total reaction time (detection through brake engagement) is $t_r$ with deceleration $a$:

$$d_{\text{stop}} = v\, t_r + \frac{v^2}{2a}$$

At $v = 2\ \text{m/s}$, $t_r = 0.02\ \text{s}$, and $a = 4\ \text{m/s}^2$: $d_{\text{stop}} = 0.04 + 0.5 = 0.54\ \text{m}$. Reducing latency shortens only the first term, which is why the budget must be balanced against the mechanical stopping distance.

### Measuring and Verifying Timing

- **Instrument, then measure**: toggle a GPIO at task entry and exit and observe on an oscilloscope or logic analyzer, which is the most trustworthy approach because it adds minimal overhead.
- **Cycle counters**: read the CPU cycle counter (for example ARM DWT `CYCCNT`) for fine-grained software timing.
- **Tracing tools**: Percepio Tracealyzer, SEGGER SystemView, Linux `ftrace`, `trace-cmd`, LTTng, and `perf sched` reveal scheduling and preemption behavior.
- **Stress under load**: measure while the system runs its worst-case workload plus adversarial loads (network floods, disk I/O, memory pressure).
- **Long-duration tests**: rare events (SMIs, thermal throttling, cache-conflict patterns) only appear over hours or days.
- **Report distributions**: keep histograms and percentiles (99.9, 99.99) and the maximum, not just the mean.

**Example: Latency Histogram Summary (Python)**

```python
import numpy as np

def summarize(latencies_us):
    a = np.asarray(latencies_us, dtype=float)
    return {
        "count": a.size,
        "mean_us": a.mean(),
        "p99_us": np.percentile(a, 99),
        "p99_9_us": np.percentile(a, 99.9),
        "max_us": a.max(),
        "jitter_std_us": a.std(ddof=1),
    }
```

### Overload, Faults, and Graceful Degradation

Timing analysis assumes bounded workloads, but real systems must also handle violations of those assumptions.

- **Overrun detection**: count and log periodic overruns, and trip a fault above a threshold.
- **Hardware watchdogs**: an independent timer resets the system or forces a safe output unless software regularly services it. Service the watchdog from a supervisory task that verifies the health of all critical tasks, not from a timer ISR that would keep firing when the application has hung.
- **Load shedding**: drop or degrade low-criticality work first (lower frame rate, simpler planner).
- **Mixed-criticality scheduling**: high-criticality tasks retain their guarantees when low-criticality tasks exceed their budgets, typically enforced through execution-time budgeting or partitioning.
- **Safe states**: define the output when timing guarantees fail (for example brakes engaged, torque off).

### Standards and Certification Context

| Standard / Concept | Domain | Relevance to timing |
| --- | --- | --- |
| **IEC 61508** | General functional safety | Safety integrity levels, requires demonstrable timing behavior for safety functions |
| **ISO 13849 / IEC 62061** | Machinery safety | Response time requirements for safety functions |
| **ISO 10218 / ISO/TS 15066** | Industrial and collaborative robots | Stopping time and distance considerations |
| **ISO 26262** | Automotive | Freedom from interference, timing monitoring for ASIL functions |
| **DO-178C** | Avionics software | Requires timing analysis including WCET and partitioning evidence |
| **POSIX real-time extensions (1003.1b/c)** | API standard | Real-time scheduling, timers, signals, and memory locking |

Compliance depends on the complete system, process, and evidence, not on the choice of RTOS or scheduler alone.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Equating "real-time" with "fast" | Missed deadlines under worst-case load | Specify and verify worst-case bounds |
| Testing only average behavior | Rare violations found in the field | Track maxima and tail percentiles |
| Using `sleep`-style relative delays | Cumulative period drift | Use absolute-time sleeps and delay-until APIs |
| Doing heavy work in ISRs | High interrupt latency for others | Defer to tasks |
| Unbounded priority inversion | Missed hard deadlines | Priority inheritance or ceiling protocols |
| Dynamic allocation in time-critical paths | Unbounded latency, fragmentation | Pre-allocate, use pools |
| Ignoring shared-hardware interference on multicore | WCET underestimated | Partition, isolate, and measure under load |
| Ignoring release jitter and interrupt load in analysis | Over-optimistic schedulability | Include jitter and ISR interference terms |
| Wall clock used for intervals | Time jumps corrupt control | Use a monotonic clock |
| Assuming the timing model equals reality | Analysis passes, hardware fails | Validate analysis with measurements |

**Conclusion**

Real-time engineering is about making timing a first-class, verifiable property. It begins with requirements grounded in plant dynamics and safety needs, expressed as periods, deadlines, latency budgets, and jitter limits. It continues with predictable design (bounded execution, controlled resource sharing, appropriate scheduling), analysis (WCET, response-time or utilization tests), and empirical validation under worst-case load. Handling of overload and deadline misses, plus a defined safe state, completes the picture. Actual timing behavior varies with hardware, kernel or RTOS version, and configuration, so conclusions should always be confirmed on the target system.

**Related Topics**

- Worst-case execution time analysis tools and techniques
- Rate monotonic and EDF schedulability analysis in depth
- Priority inheritance and ceiling protocols (Stack Resource Policy)
- RTOS internals: FreeRTOS, Zephyr, and VxWorks scheduling and tick handling
- Linux `PREEMPT_RT` configuration, tuning, and `cyclictest` benchmarking
- ROS 2 real-time executors and memory-allocation strategies
- Mixed-criticality systems and time-partitioned architectures (ARINC 653)
- Time-Sensitive Networking (TSN), EtherCAT, and deterministic fieldbus timing
- Clock synchronization with PTP (IEEE 1588)
- Discrete-time control design with delays and jitter compensation
- Multicore interference analysis and cache partitioning
- Functional safety timing requirements (IEC 61508, ISO 13849)
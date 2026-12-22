## General Purpose versus Real Time Operating Systems


A **general-purpose operating system (GPOS)** such as Linux (default configuration), Windows, or macOS is designed to maximize throughput, fairness, and responsiveness across many unpredictable workloads. A **real-time operating system (RTOS)** is designed so that the worst-case time to respond to an event can be bounded and verified. In robotics and automation the distinction matters because a motor control loop that misses a deadline by a millisecond can damage hardware, while a camera pipeline that misses one can usually just drop a frame. "Real-time" means predictable, not fast.

### Fundamentals

#### What Real-Time Means

A system is real-time when the correctness of a result depends on both its logical value and the time at which it is delivered. Deadlines are classified by the consequence of a miss:

| Class | Consequence of a missed deadline | Robotics example |
| --- | --- | --- |
| **Hard** | Failure, damage, or hazard; the result is useless or harmful | Motor current loop, safety-rated emergency stop |
| **Firm** | Result is discarded, but the system survives; repeated misses degrade quality | Fieldbus cyclic frame, encoder sampling |
| **Soft** | Result loses value gradually; occasional misses are tolerable | Camera frame processing, UI updates, logging |

#### Key Timing Terms

- **Latency**: the delay between an event and the system's response to it.
- **Jitter**: the variation of latency from one occurrence to the next.
- **Determinism**: the property that latency stays within a known, bounded range.
- **Worst-case execution time (WCET)**: the longest time a piece of code can take to run on given hardware, uncontended by other work.
- **Response time**: the time from a task's release (when it becomes ready) to its completion, including preemption and blocking by other work.

For an external event that must wake a task, the total latency decomposes as:

$$L_{total} = L_{irq} + L_{handler} + L_{sched} + L_{switch}$$

Here $L_{irq}$ is the interrupt latency (hardware signal to first ISR instruction), $L_{handler}$ is the interrupt handler's run time, $L_{sched}$ is the scheduling latency (task ready to selected for execution), and $L_{switch}$ is the context-switch cost.

**Key Points**

- A GPOS optimizes the average case, and an RTOS bounds the worst case.
- A faster average does not imply a smaller maximum. An RTOS often has lower throughput than a GPOS on the same hardware.
- A real-time guarantee depends on the whole stack: hardware, firmware, kernel, drivers, and application code.

### Design Philosophy Compared

| Aspect | General-Purpose OS | Real-Time OS |
| --- | --- | --- |
| Primary goal | Throughput, fairness, interactivity | Bounded, predictable response |
| Typical metric | Average latency, throughput | Maximum latency, deadline-miss rate |
| Default scheduler | Fair-share or time-sharing (e.g., Linux CFS/EEVDF for normal tasks) | Fixed-priority preemptive (some add EDF or time partitioning) |
| Kernel preemptibility | Often limited; long non-preemptible sections exist | Fine-grained; kernel sections kept short and bounded |
| Interrupt handling | Top half / bottom half with potentially long deferred work | Minimal ISR; work deferred to prioritized tasks |
| Memory model | Virtual memory, demand paging, swap, overcommit | Often MPU or flat memory; static or bounded-time allocators; paging avoided |
| Priority inversion | Often unhandled for normal locks | Priority inheritance or ceiling protocols built in |
| Timers | Tick-based plus high-resolution timers; wake-up jitter from power states | Precise timers; deterministic tick or tickless modes |
| Footprint | Hundreds of MB; large driver set | KB to a few MB; small, configurable |
| Ecosystem | Vast: GPU drivers, networking, containers, ROS 2 | Narrower, vendor- or board-specific |
| Certification | Rarely certified | Certified editions exist (e.g., ISO 26262, IEC 61508, DO-178C) |
| Security / isolation | Strong process isolation (MMU) | Varies: some use MMU partitions, many MCU RTOSes share one address space |

This table describes typical designs. Individual systems vary, and the Linux kernel in particular spans both columns depending on configuration.

### Sources of Nondeterminism in a GPOS

| Source | Effect | Typical mitigation |
| --- | --- | --- |
| Non-preemptible kernel sections (spinlocks, interrupt-disabled regions) | A high-priority task waits until the section ends | Fully preemptible kernel (PREEMPT_RT) |
| Long interrupt handlers and softirqs | Hard-IRQ and softirq work runs ahead of any task | Threaded interrupts with priorities |
| Page faults and swapping | First access to a page can block for microseconds to milliseconds | `mlockall`, pre-faulting stacks and heaps |
| Dynamic memory allocation | Allocator locks and system calls cause variable delay | Preallocated pools, O(1) allocators |
| Timer tick granularity | Coarse timing and wake-up quantization | High-resolution timers, tickless operation |
| CPU power management | Deep C-states and frequency changes add wake-up delay | Disable deep idle states, fix the frequency governor |
| System Management Interrupts (SMIs) | Firmware steals the CPU invisibly to the OS | Choose hardware/firmware without disruptive SMIs; detect with a hardware-latency detector |
| Cache, memory-bandwidth, and bus contention | Execution time varies with co-running workloads | Core isolation, cache partitioning, bandwidth regulation |
| Background kernel threads (RCU callbacks, writeback, workqueues) | Interference on shared cores | CPU isolation and affinity tuning |
| Fairness-oriented scheduling | A normal-priority task has no guaranteed start time | Real-time scheduling classes |
| Managed-runtime pauses (garbage collection) | Stop-the-world pauses | Avoid managed runtimes in the critical path |
| Logging, disk, and network I/O in the critical path | Blocking or lock contention | Move I/O to lower-priority threads, use lock-free buffers |
| Virtualization layer | Hypervisor scheduling adds jitter | Dedicated cores, real-time hypervisor configuration |

### Scheduling

#### Scheduling in General-Purpose Systems

- **Linux** schedules normal tasks (`SCHED_OTHER`) with a proportional-share scheduler. The Completely Fair Scheduler (CFS) was replaced by EEVDF in Linux 6.6. Neither gives a hard latency guarantee for normal tasks.
- **Windows** uses a priority-based preemptive scheduler with 32 priority levels and a real-time priority class. The class raises priority, but Windows itself is not a hard real-time system.
- **macOS** uses a Mach-based scheduler and offers a time-constraint policy for latency-sensitive threads such as audio.

Linux also provides real-time scheduling classes:

| Policy | Behavior |
| --- | --- |
| `SCHED_FIFO` | Fixed priority (1–99), runs until it blocks, yields, or is preempted by a higher priority |
| `SCHED_RR` | Like FIFO, with time slicing among equal priorities |
| `SCHED_DEADLINE` | Earliest-deadline-first with runtime/deadline/period reservations per task |

Linux therefore has real-time scheduling classes, but those alone do not make the system real-time. Kernel preemption, interrupt handling, memory behavior, and hardware effects still determine the achievable bound.

#### Scheduling in Real-Time Systems

- **Fixed-priority preemptive scheduling**: the highest-priority ready task always runs. Priorities are typically assigned rate-monotonically (shorter period, higher priority). FreeRTOS, Zephyr, VxWorks, QNX, RTEMS, and ThreadX all offer this model.
- **Earliest Deadline First (EDF)**: the ready task with the nearest absolute deadline runs.
- **Time-partitioned scheduling**: fixed time windows per partition, as in ARINC 653 avionics systems, for strict temporal isolation.

#### Schedulability Analysis

For $n$ independent periodic tasks with worst-case execution times $C_i$ and periods $T_i$ (deadline equal to period), define the processor utilization:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

Under rate-monotonic fixed-priority scheduling on one core, the Liu and Layland sufficient test states that the task set is schedulable if:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n$ grows the bound approaches $\ln 2 \approx 0.693$. Task sets that exceed it may still be schedulable, so an exact test is needed. Under EDF with implicit deadlines on one core, $U \le 1$ is necessary and sufficient for preemptive scheduling.

The exact test for fixed priorities is response-time analysis. For task $i$ with blocking time $B_i$ and higher-priority set $hp(i)$:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

Iterate from $R_i^{(0)} = C_i + B_i$ until the value stops changing. The task meets its deadline if the result is at most $T_i$.

**Example.** Three tasks with $(C,T)$ = (1, 5), (2, 10), (5, 20) ms give $U = 0.2 + 0.2 + 0.25 = 0.65$. The rate-monotonic bound for $n=3$ is $3(2^{1/3} - 1) \approx 0.780$, so the set passes the sufficient test. Response-time analysis yields $R = 1, 3, 9$ ms, all below their periods.

### Priority Inversion

Priority inversion occurs when a high-priority task waits for a lock held by a low-priority task, and a medium-priority task preempts the lock holder, so the high-priority task is delayed by unrelated work for an unbounded time.

**Historical case.** In 1997 the Mars Pathfinder lander suffered repeated resets. The widely documented analysis traced them to this pattern on a mutex shared by a low-priority meteorological task and a high-priority bus-management task, with a medium-priority task preempting the holder. A watchdog fired and reset the system. The fix was to enable priority inheritance on the mutex.

Standard protocols:

| Protocol | Idea | Property |
| --- | --- | --- |
| Priority inheritance | The lock holder temporarily runs at the priority of the highest-priority waiter | Bounds inversion, but chains of inheritance are possible |
| Priority ceiling (PCP) | Each lock has a ceiling equal to the highest priority of any task that may use it; a task can take a lock only if its priority exceeds the ceilings of locks held by others | Prevents deadlock; blocking limited to one critical section |
| Immediate ceiling | The holder immediately runs at the lock's ceiling priority | Simple, and suited to single-core systems |

On POSIX systems, a priority-inheritance mutex is configured through the mutex attributes:

```c
#include <pthread.h>
#include <stdio.h>

int main(void) {
    pthread_mutexattr_t attr;
    pthread_mutex_t m;
    pthread_mutexattr_init(&attr);
    if (pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT) != 0) {
        fprintf(stderr, "priority inheritance not supported\n");
        return 1;
    }
    pthread_mutex_init(&m, &attr);
    pthread_mutex_lock(&m);
    /* critical section: keep short and bounded */
    pthread_mutex_unlock(&m);
    pthread_mutex_destroy(&m);
    pthread_mutexattr_destroy(&attr);
    puts("PI mutex OK");
    return 0;
}
```

Compile with `gcc -O2 -pthread pi_mutex.c -o pi_mutex`. In FreeRTOS, mutexes created with `xSemaphoreCreateMutex()` use priority inheritance, while binary semaphores do not.

### Interrupt Handling and Deferred Work

In a GPOS the interrupt path is typically split into a short **top half** that runs in hard-interrupt context and a **bottom half** (softirq, tasklet, workqueue, or threaded handler) that does the rest. The deferred part can be delayed by other kernel work and by interrupts that arrive meanwhile. The PREEMPT_RT patch set forces most interrupt handlers into kernel threads, so they obey priorities and can be preempted.

An RTOS usually follows the same principle but keeps the ISR minimal and moves processing into a task whose priority reflects its urgency. A FreeRTOS-style sketch (port details and API availability vary by version and architecture):

```c
static TaskHandle_t xHandlerTask;

void EXTI_IRQHandler(void) {                 /* minimal ISR */
    BaseType_t woken = pdFALSE;
    vTaskNotifyGiveFromISR(xHandlerTask, &woken);
    portYIELD_FROM_ISR(woken);
}

static void vHandlerTask(void *arg) {
    for (;;) {
        ulTaskNotifyTake(pdTRUE, portMAX_DELAY);   /* block until the ISR signals */
        process_encoder_event();                   /* deferred work at task priority */
    }
}

/* during initialization */
xTaskCreate(vHandlerTask, "enc", 256, NULL, configMAX_PRIORITIES - 2, &xHandlerTask);
```

For scale, Cortex-M3/M4-class microcontrollers enter an interrupt handler in about 12 clock cycles with zero-wait-state memory, roughly 100 ns at 120 MHz. A GPOS on a multi-core application processor cannot generally match that, because it must also contend with caches, shared buses, and the kernel's own critical sections. [Inference: absolute figures depend on the SoC, clock, and memory configuration.]

### Memory Management

| Concern | GPOS behavior | Real-time practice |
| --- | --- | --- |
| Virtual memory | Demand paging; first touch may fault | Lock pages (`mlockall(MCL_CURRENT | MCL_FUTURE)`), pre-fault stacks and buffers |
| Allocation | General-purpose `malloc` with locks and system calls | Preallocate at startup, use fixed-size pools or bounded-time allocators (e.g., TLSF) |
| Swapping | Possible under memory pressure | Disable swap for real-time workloads |
| Protection | MMU-based process isolation | MPU regions on MCUs, or MMU partitions in higher-end RTOSes |
| Large pages | Optional | Huge pages reduce TLB misses and variability |
| Shared-resource contention | Unmanaged | Cache partitioning and memory-bandwidth regulation where hardware supports it |

FreeRTOS offers several heap implementations (`heap_1` through `heap_5`) with different trade-offs between simplicity, fragmentation, and determinism, and also supports fully static allocation via the `...Static` creation APIs.

### Timekeeping

- **Periodic tick vs tickless**: a fixed tick (Linux `CONFIG_HZ` of 100, 250, 300, or 1000) quantizes timers. Tickless modes (`NO_HZ_IDLE`, `NO_HZ_FULL`) reduce interruptions on selected cores.
- **High-resolution timers**: nanosecond-granularity timers in hardware allow precise wake-ups.
- **Clock choice**: use `CLOCK_MONOTONIC` for intervals. `CLOCK_REALTIME` can jump when the wall clock is adjusted, which breaks periodic loops.
- **Absolute sleeps**: `clock_nanosleep(..., TIMER_ABSTIME, ...)` against a running deadline avoids cumulative drift, unlike repeated relative sleeps.
- **Windows** has historically used a default timer interval around 15.6 ms, which the application can adjust. This is one reason it is unsuitable for hard control loops without a real-time extension.

### Landscape of Systems

| System | Category | Notes |
| --- | --- | --- |
| FreeRTOS | RTOS (MCU) | Small footprint, widely used on microcontrollers; micro-ROS can run on it |
| Zephyr | RTOS (MCU/embedded) | Linux Foundation project, broad board support, supported by micro-ROS |
| NuttX | RTOS (POSIX-like) | Used in PX4 flight stack, supported by micro-ROS |
| RTEMS | RTOS | Open source, used in space and industrial systems |
| ThreadX (Eclipse ThreadX) | RTOS | Formerly Azure RTOS, now under the Eclipse Foundation |
| VxWorks | Commercial RTOS | Long history in aerospace, defense, and industrial systems |
| QNX Neutrino | Commercial microkernel RTOS | POSIX interface, safety-certified editions exist (check the vendor's current certificates) |
| INTEGRITY, PikeOS | Commercial separation kernels / hypervisors | Strong partitioning for mixed-criticality systems |
| Linux (stock) | GPOS | Soft real-time capable with tuning |
| Linux + PREEMPT_RT | Real-time-capable GPOS | Fully preemptible kernel, mainlined from Linux 6.12 |
| Linux + Xenomai / RTAI | Co-kernel real-time | A separate real-time core runs alongside the Linux kernel |
| Windows, macOS | GPOS | Not designed for hard real-time; real-time extensions exist from third parties |

### The Linux Spectrum

Linux is not a single point on the GPOS–RTOS axis. Its preemption model is selected at build time (and on some kernels at boot via `preempt=`):

| Model | Intended use | Behavior |
| --- | --- | --- |
| `PREEMPT_NONE` | Servers, throughput | Preemption only at explicit points |
| `PREEMPT_VOLUNTARY` | Desktops | Additional voluntary preemption points |
| `PREEMPT` | Low-latency desktop | Kernel code preemptible except in critical sections |
| `PREEMPT_RT` | Real-time | Spinlocks become sleeping locks with priority inheritance, interrupt handlers threaded, minimal non-preemptible sections |

**PREEMPT_RT** replaces most spinlocks with priority-inheriting `rt_mutex`-based locks, runs interrupt handlers as threads, and shortens interrupt-disabled regions. This sharply reduces worst-case scheduling latency but does not remove hardware-induced delay such as SMIs, cache effects, or poorly written drivers. It also does not provide a formal proof of a bound.

**Co-kernel approaches** (Xenomai, RTAI) run a small real-time core beneath or beside Linux. Real-time threads are scheduled by the co-kernel and are not delayed by Linux kernel sections. The cost is a separate API and driver model.

Useful checks on a Linux system (paths and availability vary by kernel version and configuration):

```bash
# Is this a PREEMPT_RT kernel? (file exists and contains 1 on RT kernels)
cat /sys/kernel/realtime

# Current kernel preemption configuration (if exposed)
zcat /proc/config.gz | grep -E 'CONFIG_PREEMPT'

# Real-time throttling (default: 950000 us of every 1000000 us)
cat /proc/sys/kernel/sched_rt_runtime_us
cat /proc/sys/kernel/sched_rt_period_us

# Run a program on isolated core 2 with SCHED_FIFO priority 80
sudo chrt -f 80 taskset -c 2 ./control_loop
```

Real-time throttling limits how much CPU time real-time threads may consume, which protects the system from a runaway real-time loop but can also interrupt a legitimate real-time task if the budget is exceeded. Defaults and related mechanisms differ between kernel versions.

### Architecture Patterns for Mixed Workloads

Robots typically need both a rich software stack (perception, planning, networking) and strict low-level control. Common ways to combine a GPOS and real-time execution:

1. **Heterogeneous SoC (asymmetric multiprocessing)**: Linux on application cores and an RTOS on separate real-time cores, linked by shared memory and a messaging layer such as OpenAMP/RPMsg.
2. **Single OS, partitioned**: PREEMPT_RT Linux with isolated cores for the real-time threads and normal cores for everything else.
3. **Co-kernel**: Xenomai or a similar real-time core alongside Linux.
4. **Hypervisor partitioning**: a real-time hypervisor (for example Jailhouse, Xen configurations, ACRN, or PikeOS) hosts a GPOS guest and an RTOS guest on dedicated cores.
5. **External real-time controller**: a separate MCU or PLC runs the control loop, and a ROS 2 computer talks to it over a fieldbus or micro-ROS.

```mermaid
flowchart TB
    subgraph SOC["Heterogeneous SoC"]
        subgraph A["Application cores (Cortex-A)"]
            L["GPOS: Linux + ROS 2 perception and planning"]
        end
        subgraph M["Real-time cores (Cortex-M / R)"]
            R["RTOS: motor control + safety loops"]
        end
        L <-->|"RPMsg / shared memory (OpenAMP)"| R
    end
    S["Sensors / encoders"] --> R
    R --> D["Motor drivers / actuators"]
    L --> N["Network / cloud / UI"]
```

### Measuring Determinism

The practical way to compare systems is to measure wake-up latency of a periodic task under load and look at the tail. The program below sleeps until absolute 1 ms deadlines and records how late each wake-up is.

```c
#define _GNU_SOURCE
#include <errno.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000LL

static void ts_add_ns(struct timespec *t, long long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static long long ts_diff_ns(const struct timespec *a, const struct timespec *b) {
    return (long long)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

static int cmp_ll(const void *a, const void *b) {
    long long x = *(const long long *)a, y = *(const long long *)b;
    return (x > y) - (x < y);
}

int main(int argc, char **argv) {
    const long long period_ns = 1000000;                 /* 1 ms period */
    const int n = argc > 1 ? atoi(argv[1]) : 10000;      /* iterations  */
    const int use_rt = argc > 2 ? atoi(argv[2]) : 1;     /* 1 = SCHED_FIFO + mlockall */

    if (n <= 0) return 1;
    long long *lat = malloc((size_t)n * sizeof *lat);
    if (!lat) return 1;
    memset(lat, 0, (size_t)n * sizeof *lat);             /* pre-fault result buffer */

    if (use_rt) {
        struct sched_param sp = { .sched_priority = 80 };
        if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) perror("sched_setscheduler");
        if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) perror("mlockall");
    }

    struct timespec next, now;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (int i = 0; i < n; i++) {
        ts_add_ns(&next, period_ns);
        while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL) == EINTR) { }
        clock_gettime(CLOCK_MONOTONIC, &now);
        lat[i] = ts_diff_ns(&now, &next);                /* wake-up latency in ns */
    }

    long long sum = 0;
    for (int i = 0; i < n; i++) sum += lat[i];
    qsort(lat, (size_t)n, sizeof *lat, cmp_ll);
    printf("n=%d  min=%.1f  avg=%.1f  p99=%.1f  p99.9=%.1f  max=%.1f (us)\n", n,
           lat[0] / 1e3, (double)sum / n / 1e3, lat[(int)(n * 0.99)] / 1e3,
           lat[(int)(n * 0.999)] / 1e3, lat[n - 1] / 1e3);
    free(lat);
    return 0;
}
```

Build and run (real-time scheduling usually requires root or the right capabilities):

```bash
gcc -O2 -o rt_jitter rt_jitter.c
./rt_jitter 5000 0                       # normal scheduling
sudo taskset -c 2 ./rt_jitter 100000 1   # SCHED_FIFO 80 on core 2
```

**Output**

A sample run inside a virtualized, non-real-time sandbox (5000 iterations, first without and then with `SCHED_FIFO` and `mlockall`):

```plaintext
n=5000  min=34.0  avg=124.5  p99=273.9  p99.9=2494.9  max=3556.8 (us)
n=5000  min=24.7  avg=79.5  p99=321.2  p99.9=4574.7  max=6607.1 (us)
```

These numbers are specific to that environment and will differ on your hardware. They illustrate two points:

- The tail (p99.9 and max) is one to two orders of magnitude larger than the average, so averages hide the behavior that matters for deadlines.
- Real-time scheduling policy did not remove the multi-millisecond outliers there. Delays introduced beneath the OS, such as hypervisor scheduling, shared host load, and hardware effects, cannot be fixed by a scheduling class. On bare-metal hardware with a tuned PREEMPT_RT kernel, worst-case latencies are commonly in the tens of microseconds [Inference: hardware- and configuration-dependent], and results must be measured on the target system under realistic load.

For longer-term characterization, use the established tools: `cyclictest` for timer wake-up latency, the `osnoise` and `timerlat` tracers (via `rtla`) for attributing interference, the hardware-latency detector for SMI-like stalls, and a load generator such as `stress-ng` to create worst-case contention. Always run for hours, not seconds, and report the maximum along with the histogram.

#### Conceptual Latency Distributions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Conceptual Latency Distributions: GPOS vs RTOS (svg_diagram)</title>
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Conceptual Latency Distributions: GPOS vs RTOS (svg_diagram)</text>
<text x="450" y="46" text-anchor="middle" font-size="12" fill="#444444">Illustrative shapes only, not measured data</text>
<line x1="60" y1="280" x2="860" y2="280" stroke="#334155" stroke-width="2" />
<line x1="60" y1="60" x2="60" y2="280" stroke="#334155" stroke-width="2" />
<text x="460" y="312" text-anchor="middle" font-size="13" fill="#111111">Event-to-response latency (not to scale)</text>
<text x="22" y="170" text-anchor="middle" font-size="13" fill="#111111" transform="rotate(-90 22 170)">Probability density</text>
<path d="M60,280 C80,280 110,100 140,100 C180,100 200,230 300,262 C400,274 600,277 860,279 L860,280 Z" fill="#fecaca" fill-opacity="0.7" stroke="#b91c1c" stroke-width="2" />
<path d="M60,280 C70,280 85,66 110,66 C135,66 150,280 160,280 Z" fill="#bfdbfe" fill-opacity="0.8" stroke="#1d4ed8" stroke-width="2" />
<line x1="175" y1="70" x2="175" y2="280" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6,4" />
<text x="185" y="86" font-size="12" fill="#1d4ed8">Verified upper bound (RTOS)</text>
<text x="120" y="58" text-anchor="middle" font-size="12" fill="#1d4ed8">RTOS: narrow, bounded</text>
<text x="360" y="200" font-size="12" fill="#b91c1c">GPOS: good average, long tail</text>
<line x1="560" y1="268" x2="760" y2="268" stroke="#b91c1c" stroke-width="2" marker-end="url(#a)" />
<text x="660" y="256" text-anchor="middle" font-size="12" fill="#b91c1c">rare outliers (ms or more)</text>
</svg>

### Selecting Between a GPOS and an RTOS

```mermaid
flowchart TD
    A["Function with a timing requirement"] --> B{"Does a missed deadline cause harm or damage?"}
    B -- "No" --> G["GPOS (Linux / Windows) with sensible priorities"]
    B -- "Yes" --> C{"Is a bound needed in microseconds?"}
    C -- "Yes" --> D["Dedicated RTOS on MCU or real-time core, or FPGA"]
    C -- "No" --> E{"Need a rich stack: ROS 2, networking, GPU?"}
    E -- "Yes" --> F["PREEMPT_RT Linux or co-kernel with CPU isolation"]
    E -- "No" --> D
    D --> H{"Certification required?"}
    F --> H
    H -- "Yes" --> I["Certified RTOS or hypervisor partitioning + safety concept"]
    H -- "No" --> J["Measure under load, set a latency budget, monitor in production"]
```

Typical placement of robotic functions (common practice, not a rule) [Inference]:

| Function | Typical rate / deadline | Typical platform |
| --- | --- | --- |
| Motor current / torque loop | 10–50 kHz, tens of µs | MCU RTOS, dedicated drive electronics, or FPGA |
| Joint position / velocity loop | 1–10 kHz, sub-ms to ms | RTOS, or PREEMPT_RT Linux with an EtherCAT master and isolated cores |
| Safety-rated stop / monitoring | Defined by safety standard | Certified safety controller or certified RTOS |
| Trajectory generation, state estimation | 100 Hz–1 kHz | PREEMPT_RT Linux or RTOS |
| Perception, SLAM, planning | 10–100 Hz, soft | GPOS (or RT Linux at normal priority) with GPU |
| Fleet communication, UI, logging | Best effort | GPOS |

Factors that tip the choice:

- **Deadline criticality and required bound.** Microsecond bounds and hard safety deadlines favor an RTOS or dedicated hardware.
- **Software ecosystem.** GPU drivers, ROS 2, vision libraries, and modern networking stacks favor Linux.
- **Certification.** Regulated domains may require a certified RTOS or a certified partitioning hypervisor.
- **Hardware.** Whether the SoC offers separate real-time cores, MPU/MMU features, and cache or bandwidth partitioning.
- **Maintenance.** Long-term security patching, driver support, and team expertise.

### Common Misconceptions and Pitfalls

- **"An RTOS is faster."** It is more predictable, not necessarily faster. Its context switches may be cheaper, but total throughput is often lower.
- **"Setting `SCHED_FIFO` makes a Linux task real-time."** The policy only changes the scheduler's choice. Kernel non-preemptible sections, interrupts, page faults, power management, and hardware interference still apply.
- **"PREEMPT_RT is hard real-time by definition."** It sharply reduces worst-case latency, but a bound still depends on hardware, firmware, drivers, and configuration, and must be validated by measurement and analysis.
- **Measuring only averages.** Deadlines are broken by the tail, so report maxima and high percentiles over long runs under load.
- **Doing I/O, logging, or allocation in the critical path.** These introduce locks and blocking system calls.
- **Unbounded priority inversion.** Lock sharing between priorities without inheritance or ceiling protocols can stall high-priority work.
- **Monopolizing a core with a real-time loop.** A runaway high-priority task can starve the system, which is why throttling mechanisms exist. Their behavior varies by kernel version.
- **Virtualization and containers.** They add scheduling layers, so latency bounds from bare-metal tests do not carry over without re-measurement.
- **Assuming a result holds after changes.** A kernel upgrade, driver change, or hardware revision can invalidate previous measurements.

**Key Points**

- GPOS and RTOS differ in design goal: average-case throughput and fairness versus bounded worst-case response.
- Determinism requires control over scheduling, interrupts, memory, timers, and hardware effects, not only a priority-based scheduler.
- Schedulability can be checked analytically (utilization bounds and response-time analysis) when WCETs and periods are known.
- Priority inversion must be handled with inheritance or ceiling protocols.
- Linux covers a spectrum from a general-purpose configuration to a fully preemptible real-time configuration, and many robots combine a GPOS with an RTOS through core partitioning or heterogeneous SoCs.
- Validate with long-running, loaded, tail-focused measurements on the target hardware.

**Related Topics**

- PREEMPT_RT Kernel Configuration and Tuning
- CPU Isolation, Affinity, and IRQ Steering
- Xenomai and Co-Kernel Real-Time Architectures
- Real-Time Scheduling Policies: SCHED_FIFO, SCHED_RR, SCHED_DEADLINE
- Priority Inheritance and Priority Ceiling Protocols
- Memory Locking, Huge Pages, and Real-Time Allocators
- Hypervisors and Mixed-Criticality Partitioning
- OpenAMP, RPMsg, and Heterogeneous SoC Communication
- micro-ROS and ROS 2 on Microcontroller RTOSes
- Latency Measurement with cyclictest, rtla, and Tracing Tools
- Safety Certification of Operating Systems (ISO 26262, IEC 61508)
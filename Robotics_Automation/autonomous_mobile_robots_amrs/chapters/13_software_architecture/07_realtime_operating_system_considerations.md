## Real-Time Operating System Considerations


### Overview

A **Real-Time Operating System (RTOS)**, or more generally a real-time execution environment, guarantees that tasks complete within defined time bounds. In real-time computing, correctness depends on both the logical result and the time at which it is produced. A correct answer delivered late is a failure.

For Autonomous Mobile Robots (AMRs), real-time behavior matters in motor control loops, encoder and IMU sampling, safety monitoring, sensor timestamping, and the command path from planner to wheels. Other AMR workloads (mapping, perception, fleet communication) are throughput-oriented and tolerate variable latency. A well-designed architecture assigns each function to the execution environment whose timing guarantees match its requirements. Behavior described here varies by kernel version, hardware platform, and configuration, and any latency figures must be measured on the target system.

### Real-Time Fundamentals

**Key Points**

- **Real-time does not mean fast.** It means *predictable*. A system with a bounded worst-case response of 5 ms is real-time for a 10 ms deadline, while a system with a 0.1 ms average and occasional 50 ms spikes is not.
- **Determinism** is governed by worst-case behavior, not average behavior.
- **Latency** is the delay between an event (interrupt, timer expiry) and the start of the response.
- **Jitter** is the variation in latency or period from cycle to cycle.

**Hard, firm, and soft real-time**

| Class | Consequence of a missed deadline | AMR example |
| --- | --- | --- |
| **Hard** | Failure of the function, potential harm | Safety-rated stop, motor current loop, watchdog |
| **Firm** | Result is useless but system continues | A late velocity command that is discarded |
| **Soft** | Quality degrades gradually | Visualization, map updates, logging |

**Timing terms for a periodic task** with period $T_i$, worst-case execution time $C_i$, and relative deadline $D_i$:

$$U_i = \frac{C_i}{T_i}, \qquad U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

where $U$ is total processor utilization. Jitter for a periodic task is commonly measured as

$$J = \max_k \left| t_k - k\,T \right|$$

where $t_k$ is the actual release time of the $k$-th activation.

### Sources of Non-Determinism

Understanding what breaks timing is the foundation of RTOS configuration.

| Source | Mechanism | Mitigation |
| --- | --- | --- |
| **Scheduler latency** | Non-real-time scheduler delays a runnable task | Real-time scheduling class, priorities |
| **Interrupt handling** | Long interrupt handlers block tasks | Short ISRs, threaded interrupts, deferred work |
| **Kernel non-preemptibility** | Sections that cannot be preempted | Fully preemptible kernel (PREEMPT_RT) |
| **Priority inversion** | Low-priority task holds a lock needed by high-priority task | Priority inheritance or priority ceiling |
| **Page faults / swapping** | Memory paged in from disk at run time | Memory locking, pre-faulting |
| **Dynamic memory allocation** | `malloc`/`new` has unbounded worst-case time and fragments the heap | Pre-allocated pools, real-time allocators |
| **CPU frequency scaling and C-states** | Wake-up latency and speed changes | Fixed frequency, limited idle states |
| **Cache and memory contention** | Other cores or DMA evict cache lines or saturate bandwidth | Core isolation, cache partitioning [hardware dependent] |
| **System Management Interrupts (SMI)** | Firmware steals the CPU invisibly (x86) | Select hardware and firmware carefully, measure |
| **Garbage collection** | Runtime pauses in managed languages | Avoid managed runtimes on real-time paths |
| **Shared buses and I/O** | Contention on USB, CAN, network | Dedicated buses, scheduled traffic |
| **Logging and console I/O** | Blocking writes | Lock-free ring buffers and asynchronous loggers |

### Categories of Real-Time Platform

```mermaid
flowchart TD
    A["Timing requirement"] --> B{"Deadline scale and criticality"}
    B -->|"Microseconds, hard, safety"| C["Bare metal or RTOS on MCU"]
    B -->|"Sub-millisecond to milliseconds, firm"| D["PREEMPT_RT Linux or RTOS on application core"]
    B -->|"Tens of milliseconds and above, soft"| E["Standard Linux"]
    C --> F["Examples: FreeRTOS, Zephyr, ThreadX, bare-metal loops"]
    D --> G["Examples: Linux PREEMPT_RT, Xenomai, QNX, VxWorks"]
    E --> H["Examples: Ubuntu with ROS 2 perception and planning"]
```

| Platform | Type | Notes |
| --- | --- | --- |
| **Bare metal / super-loop** | Firmware | Simplest and most deterministic, hard to scale |
| **FreeRTOS, Zephyr, ThreadX, RTEMS** | RTOS for microcontrollers | Small footprint, priority-based preemptive scheduling |
| **QNX, VxWorks, INTEGRITY** | Commercial RTOS | Microkernel or certifiable designs, with safety-certified variants available |
| **Linux with PREEMPT_RT** | General-purpose OS with real-time patches | Fully preemptible kernel, threaded interrupts, mainlined in recent kernels (verify for your kernel version) |
| **Xenomai / dual-kernel** | Co-kernel approach | Real-time core runs beside Linux |
| **Hypervisor partitioning** | Mixed criticality | Real-time and general-purpose OS on separate cores or virtual machines |
| **Heterogeneous SoC** | Application cores plus real-time cores | Linux on Cortex-A, RTOS on Cortex-R or Cortex-M cores communicating by shared memory or mailbox |

### Scheduling Theory

**Preemptive fixed-priority scheduling.** Each task has a static priority, and the highest-priority runnable task always runs. This is the common policy in RTOS kernels and the Linux `SCHED_FIFO` and `SCHED_RR` classes.

**Rate Monotonic Scheduling (RMS).** Assigns higher priority to tasks with shorter periods. For $n$ independent periodic tasks with deadlines equal to periods, a sufficient (not necessary) schedulability condition is the Liu and Layland bound:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$, the bound approaches $\ln 2 \approx 0.693$. Task sets exceeding this bound may still be schedulable, so exact response-time analysis is used.

**Response-time analysis.** For fixed-priority tasks, the worst-case response time $R_i$ of task $i$ is found by iterating

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

until convergence, where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the blocking time from lower-priority tasks holding shared resources. Task $i$ meets its deadline if $R_i \le D_i$.

**Earliest Deadline First (EDF).** Dynamic priority, where the task with the nearest absolute deadline runs first. For independent periodic tasks with $D_i = T_i$ on a single processor, EDF is schedulable if and only if $U \le 1$. Linux offers `SCHED_DEADLINE` implementing EDF with a constant bandwidth server.

**Worked example.** Three periodic tasks on a single core:

| Task | Function | $C$ (ms) | $T$ (ms) |
| --- | --- | --- | --- |
| $\tau_1$ | Motor current/velocity loop | 0.2 | 1 |
| $\tau_2$ | Odometry and state estimation | 1.0 | 10 |
| $\tau_3$ | Safety monitor | 2.0 | 20 |

$$U = \frac{0.2}{1} + \frac{1.0}{10} + \frac{2.0}{20} = 0.2 + 0.1 + 0.1 = 0.4$$

The Liu and Layland bound for $n=3$ is $3(2^{1/3}-1) \approx 0.780$. Since $0.4 \le 0.780$, the set is schedulable under RMS, assuming independent tasks and negligible overhead. Real systems must add interrupt time, context-switch cost, and blocking to $C_i$ and $B_i$.

### Priority Inversion and Resource Sharing

**Priority inversion** occurs when a high-priority task $H$ waits on a mutex held by low-priority task $L$, while a medium-priority task $M$ preempts $L$, indirectly delaying $H$ for an unbounded time. This is the well-known failure that affected the Mars Pathfinder mission in 1997.

```mermaid
sequenceDiagram
    participant L as Low priority
    participant M as Medium priority
    participant H as High priority
    L->>L: Lock mutex
    H->>H: Becomes ready, preempts L
    H->>L: Blocks on mutex
    M->>M: Becomes ready, preempts L
    Note over H,M: H is delayed by M without bound
    M-->>L: M finishes
    L->>L: Unlock mutex
    L-->>H: H resumes
```

**Solutions**

- **Priority inheritance (PI):** the mutex holder temporarily inherits the priority of the highest-priority waiter. On Linux/POSIX, enable with `PTHREAD_PRIO_INHERIT`.
- **Priority ceiling protocol:** each mutex has a ceiling equal to the highest priority of any task that may lock it, and holders run at that ceiling. This also prevents deadlock in single-core analysis.
- **Avoid shared locks on real-time paths:** use lock-free single-producer single-consumer queues, double buffering, or message passing.

**Example**

```cpp
#include <pthread.h>

pthread_mutex_t make_pi_mutex()
{
  pthread_mutexattr_t attr;
  pthread_mutexattr_init(&attr);
  pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
  pthread_mutex_t m;
  pthread_mutex_init(&m, &attr);
  pthread_mutexattr_destroy(&attr);
  return m;
}
```

Standard `std::mutex` in C++ does not guarantee priority inheritance, so use POSIX mutexes with the inherit protocol on real-time paths.

### Linux with PREEMPT_RT

PREEMPT_RT converts most of the Linux kernel into a fully preemptible design. Key mechanisms include:

- **Threaded interrupt handlers**, so interrupts are schedulable entities with priorities.
- **Sleeping spinlocks** (implemented on rt-mutexes) with priority inheritance.
- **High-resolution timers** for precise wake-ups.
- **Reduced non-preemptible sections** in the kernel.

It improves worst-case latency but does not provide formal guarantees, and results depend on hardware, drivers, and configuration. Certification for safety-critical use requires additional evidence [Unverified: consult the current status for your kernel and standard].

**Typical AMR configuration checklist**

1. Install a kernel with PREEMPT_RT support and confirm with `uname -a` (the string typically contains `PREEMPT_RT`).
2. Isolate cores for real-time threads using kernel boot parameters such as `isolcpus=`, `nohz_full=`, and `rcu_nocbs=`.
3. Pin interrupts away from isolated cores by setting IRQ affinity.
4. Set the CPU frequency governor to `performance` and restrict deep idle states.
5. Disable unneeded services and power management features that cause latency spikes.
6. Grant real-time scheduling and memory-lock permissions via `/etc/security/limits.conf` (`rtprio`, `memlock`).
7. Measure with `cyclictest` under load (stress workloads on all cores) and record the maximum latency, not the average.

**Example: cyclictest measurement**

```bash
sudo cyclictest --mlockall --smp --priority=80 --interval=200 --distance=0 --duration=1h
```

**Output** (illustrative)



```
T: 0 ( 1234) P:80 I:200 C:18000000 Min:      3 Act:    5 Avg:    6 Max:      41
```

The `Max` value (in microseconds) is the figure that matters for hard deadlines. Test for long durations under realistic load, because rare worst-case events may only appear after hours.

### Building a Real-Time Thread in Linux

A real-time control thread should set its scheduling policy, lock memory, pre-fault the stack, and use an absolute-time periodic wake-up to avoid drift.

**Example**

```cpp
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <time.h>
#include <cstring>
#include <cstdio>

static constexpr long NSEC_PER_SEC = 1000000000L;

static void timespec_add_ns(timespec & t, long ns)
{
  t.tv_nsec += ns;
  while (t.tv_nsec >= NSEC_PER_SEC) {
    t.tv_nsec -= NSEC_PER_SEC;
    t.tv_sec += 1;
  }
}

static void prefault_stack()
{
  constexpr size_t kStackBytes = 256 * 1024;
  volatile unsigned char dummy[kStackBytes];
  std::memset(const_cast<unsigned char *>(dummy), 0, kStackBytes);
}

void * control_loop(void *)
{
  // 1. Lock all current and future pages into RAM
  if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
    perror("mlockall");
  }
  prefault_stack();

  // 2. Periodic loop at 1 kHz with absolute wake-up times
  timespec next;
  clock_gettime(CLOCK_MONOTONIC, &next);
  const long period_ns = 1000000L;

  while (true) {
    timespec_add_ns(next, period_ns);
    clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);

    // read encoders (non-blocking), compute control law, write motor command
    // No malloc, no blocking I/O, no logging with locks here.
  }
  return nullptr;
}

int main()
{
  pthread_attr_t attr;
  pthread_attr_init(&attr);
  pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
  sched_param param{};
  param.sched_priority = 80;
  pthread_attr_setschedparam(&attr, &param);
  pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);

  // Optional: pin to an isolated core
  cpu_set_t cpus;
  CPU_ZERO(&cpus);
  CPU_SET(3, &cpus);
  pthread_attr_setaffinity_np(&attr, sizeof(cpus), &cpus);

  pthread_t th;
  if (pthread_create(&th, &attr, control_loop, nullptr) != 0) {
    perror("pthread_create (need rtprio permission)");
    return 1;
  }
  pthread_join(th, nullptr);
  return 0;
}
```

**Key design rules for the loop body**

- Use `CLOCK_MONOTONIC` with `TIMER_ABSTIME` so that jitter in one cycle does not accumulate into drift.
- Never call `malloc`, `new`, `printf`, file I/O, or blocking network calls inside the loop.
- Detect and count deadline overruns, then handle them by design (skip, degrade, or enter a safe state).
- Publish diagnostics through a lock-free queue to a lower-priority thread.

### Real-Time Memory Management

1. **Lock memory** with `mlockall(MCL_CURRENT | MCL_FUTURE)` so pages are never swapped out.
2. **Pre-fault** the stack and heap by touching every page at startup, before entering the real-time phase.
3. **Pre-allocate** all buffers, containers, and message objects during initialization. Reserve capacity for `std::vector` and avoid `std::string` growth in the loop.
4. **Use pool or arena allocators** with bounded, constant-time allocation when dynamic behavior is unavoidable. TLSF (Two-Level Segregated Fit) is a commonly used real-time allocator with $O(1)$ allocation and free.
5. **Avoid exceptions and RTTI** on hard real-time paths when their cost is not bounded on your toolchain [Inference: depends on compiler and platform].
6. **Disable swap** on real-time systems or ensure locked pages are never candidates.

### Lock-Free Communication Between Real-Time and Non-Real-Time Code

A real-time thread should never wait on a lock held by a non-real-time thread. A **single-producer single-consumer (SPSC) ring buffer** provides wait-free communication.

**Example**

```cpp
#include <atomic>
#include <array>
#include <cstddef>

template <typename T, size_t N>
class SpscRing {
  static_assert((N & (N - 1)) == 0, "N must be a power of two");
public:
  bool push(const T & v) {            // called by producer only
    const size_t h = head_.load(std::memory_order_relaxed);
    const size_t next = (h + 1) & (N - 1);
    if (next == tail_.load(std::memory_order_acquire)) return false;  // full
    buf_[h] = v;
    head_.store(next, std::memory_order_release);
    return true;
  }
  bool pop(T & out) {                 // called by consumer only
    const size_t t = tail_.load(std::memory_order_relaxed);
    if (t == head_.load(std::memory_order_acquire)) return false;     // empty
    out = buf_[t];
    tail_.store((t + 1) & (N - 1), std::memory_order_release);
    return true;
  }
private:
  std::array<T, N> buf_{};
  std::atomic<size_t> head_{0};
  std::atomic<size_t> tail_{0};
};
```

The ring never blocks and never allocates, and a full buffer is reported to the caller so it can drop data deliberately. Correctness requires exactly one producer thread and one consumer thread.

### Real-Time Considerations with ROS 2

ROS 2 is not a real-time system by itself. It can be used for real-time-adjacent work if the following are respected. Behavior varies by ROS 2 distribution, RMW, and executor.

| Concern | Guidance |
| --- | --- |
| **Executor** | Default executors can introduce unbounded delays. Use a real-time-aware executor design or keep the control loop outside the executor |
| **Callback groups and threads** | Run critical callbacks on dedicated threads with real-time priorities and pinned cores |
| **Middleware (RMW/DDS)** | Serialization, discovery, and transport threads are not real-time by default. Tune QoS and consider shared-memory transport |
| **Memory allocation** | Use pre-allocated messages, loaned messages, and real-time allocators (for example, TLSF-based allocator support in rclcpp) |
| **Message types** | Use bounded, fixed-size message fields on critical paths |
| **Discovery** | Complete discovery before entering the real-time phase, and avoid dynamic graph changes at run time |
| **Control framework** | `ros2_control` runs a controller manager with a real-time loop and hardware interface, separated from non-real-time ROS communication by real-time buffers |
| **Logging** | Avoid synchronous logging in critical callbacks |

**Recommended architecture:** keep the hard real-time loop (`read()`, `update()`, `write()` on the hardware interface) in a dedicated real-time thread, and exchange data with the rest of the ROS 2 graph through real-time-safe buffers or lock-free queues. Use standard ROS 2 topics for everything above that boundary.

**Example: real-time thread setup for a ROS 2 node**

```cpp
#include <rclcpp/rclcpp.hpp>
#include <pthread.h>
#include <sched.h>

void set_realtime(pthread_t thread, int priority, int cpu)
{
  sched_param p{};
  p.sched_priority = priority;
  pthread_setschedparam(thread, SCHED_FIFO, &p);

  cpu_set_t set;
  CPU_ZERO(&set);
  CPU_SET(cpu, &set);
  pthread_setaffinity_np(thread, sizeof(set), &set);
}
```

Call this on the thread running the control loop after startup allocations are complete.

### Partitioning an AMR by Timing Requirement

```mermaid
flowchart LR
    subgraph MCU["Microcontroller (RTOS or bare metal)"]
        A["Motor current loop (10 to 20 kHz)"]
        B["Velocity loop (1 kHz)"]
        C["Safety I/O and watchdog"]
        D["IMU and encoder sampling"]
    end
    subgraph RT["Real-time Linux core (PREEMPT_RT)"]
        E["ros2_control loop"]
        F["State estimation"]
    end
    subgraph GP["General-purpose Linux cores"]
        G["Localization and mapping"]
        H["Planning and behavior tree"]
        I["Perception"]
        J["Fleet communication"]
    end
    D --> F
    F --> E
    E -->|"setpoints over CAN, EtherCAT, or serial"| B
    H --> E
    G --> H
    I --> H
    J --> H
    C -.->|"independent stop path"| A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="sans-serif" font-size="13">
<text x="20" y="28" font-size="15" font-weight="bold">Latency Budget of a Command Path (svg_diagram)</text>
<rect x="20" y="70" width="110" height="60" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="75" y="95" text-anchor="middle">Sensor</text>
<text x="75" y="113" text-anchor="middle" font-size="11">L_sensor</text>
<line x1="130" y1="100" x2="170" y2="100" stroke="#333" marker-end="url(#rt_arrow)" />
<rect x="170" y="70" width="110" height="60" rx="6" fill="#fff4d6" stroke="#333" />
<text x="225" y="95" text-anchor="middle">Middleware</text>
<text x="225" y="113" text-anchor="middle" font-size="11">L_comm</text>
<line x1="280" y1="100" x2="320" y2="100" stroke="#333" marker-end="url(#rt_arrow)" />
<rect x="320" y="70" width="110" height="60" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="375" y="95" text-anchor="middle">Compute</text>
<text x="375" y="113" text-anchor="middle" font-size="11">L_proc + sched</text>
<line x1="430" y1="100" x2="470" y2="100" stroke="#333" marker-end="url(#rt_arrow)" />
<rect x="470" y="70" width="110" height="60" rx="6" fill="#fff4d6" stroke="#333" />
<text x="525" y="95" text-anchor="middle">Bus / Driver</text>
<text x="525" y="113" text-anchor="middle" font-size="11">L_bus</text>
<line x1="580" y1="100" x2="620" y2="100" stroke="#333" marker-end="url(#rt_arrow)" />
<rect x="620" y="70" width="80" height="60" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="660" y="95" text-anchor="middle">Actuator</text>
<text x="660" y="113" text-anchor="middle" font-size="11">L_act</text>
<line x1="20" y1="170" x2="700" y2="170" stroke="#333" marker-end="url(#rt_arrow)" />
<text x="360" y="195" text-anchor="middle">Total reaction time = sum of worst-case stage latencies</text>
<text x="20" y="250" font-size="12" fill="#555">Each stage must be budgeted with its worst-case value, measured on target hardware under load.</text>
<text x="20" y="270" font-size="12" fill="#555">Compare the total against the deadline derived from speed and stopping distance.</text>
</svg>

### Deriving Deadlines from Physical Requirements

Timing requirements should be derived from physics and safety analysis, not chosen arbitrarily.

**Control loop rate.** A digital controller should sample substantially faster than the closed-loop bandwidth. A common rule of thumb is a sampling frequency of 10 to 20 times the desired closed-loop bandwidth $f_{bw}$:

$$f_s \ge (10 \text{ to } 20)\, f_{bw}$$

**Effect of jitter and delay on stability.** Added loop delay $t_d$ reduces phase margin at the crossover frequency $\omega_c$ by

$$\Delta\phi = \omega_c\, t_d \quad \text{(radians)}$$

For a loop with $f_c = 20$ Hz crossover and a worst-case added delay of $t_d = 5$ ms:

$$\Delta\phi = 2\pi \cdot 20 \cdot 0.005 \approx 0.628 \text{ rad} \approx 36^\circ$$

This is a large fraction of a typical 45° to 60° phase margin, so worst-case delay and jitter directly threaten stability.

**Safety reaction time.** The distance traveled between an event and the onset of braking is $v\,t_{react}$, giving a total stopping distance of

$$d_{stop} = v\,t_{react} + \frac{v^2}{2a}$$

For $v = 1.5\ \text{m/s}$, $t_{react} = 0.1\ \text{s}$, $a = 1.5\ \text{m/s}^2$:

$$d_{stop} = 1.5 \cdot 0.1 + \frac{1.5^2}{2 \cdot 1.5} = 0.15 + 0.75 = 0.90\ \text{m}$$

Every millisecond removed from $t_{react}$ shortens the stopping distance, and the worst-case value of $t_{react}$ must be the one used in safety calculations.

### Watchdogs and Fail-Safe Behavior

- **Hardware watchdog:** an independent timer that must be periodically serviced. If the software stalls, the watchdog forces a reset or triggers a safe state (motor disable, brake engage).
- **Software heartbeat with deadline monitoring:** each critical task publishes a heartbeat, and a supervisor verifies that heartbeats arrive within their deadlines.
- **Command timeout at the actuator:** the motor controller stops if it receives no valid command within a configured interval. This ensures a crashed high-level stack cannot leave the robot moving.
- **Deadline-miss policy:** define, per task, what happens on an overrun (skip cycle, reuse last output for a bounded count, then fail safe).
- **Safe state definition:** brakes engaged or torque off, actuators de-energized, faults latched until explicit reset.

### Time Synchronization

- Assign timestamps as close to the hardware event as possible (hardware timestamping on encoders, IMUs, and cameras when supported).
- Synchronize clocks across compute units and sensors using **NTP** (millisecond class), **PTP / IEEE 1588** (sub-microsecond class with hardware support), or **chrony** for local discipline.
- Use `CLOCK_MONOTONIC` for interval measurement and `CLOCK_REALTIME` (or PTP-disciplined clocks) for cross-device timestamps.
- Achievable accuracy depends on hardware timestamping, network topology, and load [Inference].

### Deterministic Communication Buses

| Bus / protocol | Determinism | Typical AMR use |
| --- | --- | --- |
| **CAN / CANopen (CiA 402)** | Priority-based arbitration, bounded latency at low load | Motor drives, battery management |
| **EtherCAT** | Very low, bounded cycle times with distributed clocks | High-performance drive and I/O networks |
| **Time-Sensitive Networking (TSN)** | Scheduled Ethernet traffic with bounded latency | Converged real-time and best-effort Ethernet |
| **Ethernet with UDP/DDS** | Best effort unless combined with TSN or dedicated links | High-level data |
| **USB** | Non-deterministic host scheduling | Avoid for hard real-time control |
| **Wi-Fi** | Variable latency, loss | Fleet and supervisory traffic only, never for safety loops |

### Safety and Certification Considerations

- A real-time operating system reduces timing risk but does not by itself provide functional safety. Safety is a property of the whole system and its development process.
- Relevant standards for AMRs and industrial vehicles include ISO 3691-4 (driverless industrial trucks), ISO 13849 (safety-related parts of control systems), IEC 61508 (functional safety), and IEC 62061. Applicability depends on the product and jurisdiction.
- Safety-rated functions such as protective stops and safety-rated speed limits are normally implemented on certified safety controllers or safety-rated processors, separate from the navigation computer.
- Certified RTOS products and qualification kits exist (for example, from commercial vendors), while general-purpose Linux typically requires additional justification for use in safety functions [Unverified: verify current certification status of any specific product].

### Measurement and Validation

1. **Measure latency and jitter under load.** Run `cyclictest` while stressing CPU, memory, disk, network, and GPU with `stress-ng` and application workloads.
2. **Trace the real application.** Use `ftrace`, `trace-cmd`, `perf`, or LTTng to find the cause of latency spikes (for example, an interrupt, page fault, or lock contention).
3. **Instrument the control loop.** Record execution time and period for every cycle, and log the maximum and 99.9th percentile values.
4. **Test long durations.** Worst-case events are rare, so run for hours or days across thermal and power states.
5. **Test degraded conditions.** Thermal throttling, low battery voltage, network loss, and storage pressure change timing.
6. **Validate end-to-end.** Measure from physical stimulus to actuator response with an oscilloscope or logic analyzer, since software timestamps miss hardware and bus delays.

**Example: instrumenting loop period**

```cpp
#include <algorithm>
#include <chrono>

struct LoopStats {
  long max_period_ns{0};
  long max_jitter_ns{0};
  unsigned long overruns{0};
};

inline void update_stats(LoopStats & s, long period_ns, long nominal_ns)
{
  const long jitter = std::labs(period_ns - nominal_ns);
  s.max_period_ns = std::max(s.max_period_ns, period_ns);
  s.max_jitter_ns = std::max(s.max_jitter_ns, jitter);
  if (period_ns > nominal_ns + nominal_ns / 2) {
    ++s.overruns;   // exceeded 150% of nominal period
  }
}
```

Publish these statistics from a non-real-time thread through a lock-free queue, and alarm when the overrun count increases.

### Common Pitfalls

1. **Equating real-time with high speed**, and optimizing the average case while ignoring the worst case.
2. **Running control loops in the default Linux scheduler** (`SCHED_OTHER`) and expecting deterministic timing.
3. **Forgetting memory locking**, so page faults occur during operation.
4. **Dynamic allocation or logging inside the control loop.**
5. **Priority inversion** from shared mutexes without priority inheritance.
6. **Assigning the highest real-time priority to a busy loop**, which can starve kernel threads and lock up the system. Leave headroom and use `sched_rt_runtime_us` limits or a watchdog.
7. **Measuring only average latency** or testing without system load.
8. **Ignoring hardware sources** such as SMIs, thermal throttling, and frequency scaling.
9. **Running real-time control over USB or Wi-Fi.**
10. **Assuming ROS 2 is real-time out of the box**, without controlling executors, allocation, and middleware threads.
11. **Relying on a general-purpose OS for safety functions** that require an independent, certified safety layer.
12. **Missing command timeouts at the actuator**, allowing motion to continue after a software crash.

**Key Points**

- Real-time means bounded worst-case timing, not speed. Classify each function as hard, firm, or soft and place it on a matching execution platform.
- Non-determinism comes from scheduling, interrupts, memory paging, dynamic allocation, priority inversion, hardware power management, and shared resources. Each has a known mitigation.
- Fixed-priority scheduling with rate monotonic assignment and response-time analysis, or EDF, gives analyzable schedulability. Always include blocking, interrupts, and overhead in the analysis.
- Linux with PREEMPT_RT, core isolation, memory locking, and priority inheritance can meet many AMR control deadlines, but latency must be measured on the target hardware under load.
- Partition the system: microcontrollers or real-time cores handle tight loops and safety I/O, while general-purpose cores handle perception, planning, and communication, connected through real-time-safe buffers and deterministic buses.
- Derive deadlines from control theory and safety analysis, and use worst-case latency in stopping-distance and stability calculations.
- Watchdogs, command timeouts, and defined safe states are required so that any timing failure ends in a safe condition.
- An RTOS does not confer functional safety. Safety functions belong in independently verified, safety-rated hardware and software.

**Conclusion**

Real-time considerations shape the entire AMR software architecture, from which processor runs which loop to how memory is allocated and how data crosses process boundaries. The robust approach is to identify the timing requirement of each function, run tight control and safety loops on platforms and configurations with bounded latency, isolate them from throughput-oriented workloads, and verify the worst case through long-duration measurement under load. Timing results depend on the kernel, hardware, drivers, middleware, and configuration, so they must be validated on the deployed system rather than assumed.

**Related Topics**

- Linux PREEMPT_RT tuning, CPU isolation, and IRQ affinity
- `ros2_control` architecture and real-time hardware interfaces
- Real-time executors and callback scheduling in rclcpp
- Zephyr and FreeRTOS firmware design for motor controllers
- EtherCAT and CANopen master implementation
- Time-Sensitive Networking and PTP time synchronization
- Mixed-criticality systems and hypervisor partitioning
- Worst-case execution time (WCET) analysis
- Functional safety standards and safety controller integration (ISO 13849, IEC 61508, ISO 3691-4)
- Latency tracing with ftrace, LTTng, and perf
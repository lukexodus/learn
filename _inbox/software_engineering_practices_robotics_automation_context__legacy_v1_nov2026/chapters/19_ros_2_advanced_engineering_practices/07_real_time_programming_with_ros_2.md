## Real Time Programming with ROS 2


### Overview

A **real-time system** is correct only if it produces the right result *within a time bound*. Hard real-time systems treat a missed deadline as a failure (a motor current loop, an airbag controller). Firm systems discard a late result. Soft systems tolerate occasional misses at a quality cost. Real-time does not mean fast. It means *bounded and predictable*, so the quantity that matters is the **worst case**, not the average.

ROS 2 is designed to make real-time systems *possible*, but it is not real-time out of the box. A deterministic control loop depends on every layer of the stack:

| Layer | Real-time concern |
| --- | --- |
| Hardware and firmware | CPU frequency scaling, deep C-states, System Management Interrupts (SMIs), cache contention |
| Operating system | Preemptible kernel, scheduling policy, interrupt routing, memory locking |
| Process and threads | Thread priorities, CPU affinity, page-fault avoidance |
| Language runtime | Dynamic allocation, exceptions, locks, hidden I/O |
| ROS client library (`rclcpp`) | Executor scheduling, callback dispatch, allocation behavior |
| Middleware (RMW and DDS) | Internal threads, history allocation, discovery traffic, transport |
| Application design | Separation of real-time and non-real-time work, lock-free data exchange |

This reference covers timing theory, OS configuration, process setup, memory and lock discipline, executor design, middleware tuning, `ros2_control`-style loop architecture, containers, measurement, and failure handling.

> Behavior, defaults, parameter names, and APIs vary by ROS 2 distribution, RMW implementation, DDS version, kernel version, and hardware. Claims tagged [Unverified] are version-dependent or unbenchmarked and should be checked against the documentation of the versions you deploy. Claims tagged [Inference] are engineering judgment, not documented behavior.

**Key Points**

- Real-time is a property of the *whole path*. One unbounded operation (a `malloc`, a page fault, a contended mutex) anywhere on it breaks the guarantee.
- Run the control loop in a dedicated high-priority thread (`SCHED_FIFO`) on an isolated CPU, on a `PREEMPT_RT` kernel, with memory locked.
- Do all allocation, parameter declaration, and endpoint creation before entering the real-time phase. Never allocate, log, throw, or block inside the loop.
- Exchange data between real-time and non-real-time threads with lock-free structures or priority-inheritance primitives, never with ordinary mutexes.
- Never assign `SCHED_FIFO` to an entire ROS process. This also elevates DDS and executor threads, and a spinning one can starve the system.
- Measure with the worst case (maximum, 99.99th percentile) under heavy load for hours. Averages hide the failures that matter.
- ROS 2 and DDS are not certified for safety. Pair them with an independent hardware or firmware safety layer for hazardous actuators.

---

### Timing Fundamentals

#### Metrics

For a periodic task with nominal activation times $t_k^{\text{nom}} = t_0 + kT$, actual wake-up times $t_k^{\text{wake}}$, and completion times $t_k^{\text{done}}$:

$$\ell_k = t_k^{\text{wake}} - t_k^{\text{nom}}, \qquad
J = \max_k \ell_k - \min_k \ell_k, \qquad
R_k = t_k^{\text{done}} - t_k^{\text{nom}}$$

- **Wake-up latency** $\ell_k$ is the delay between the intended and actual start.
- **Jitter** $J$ is the spread of that latency.
- **Response time** $R_k$ is the time from the nominal activation to completion. A **deadline miss** occurs when $R_k > D$ (the relative deadline, often $D = T$).
- **Worst-case execution time (WCET)** $C$ is the longest the task body can run without interference. It is hard to establish on modern CPUs and is usually estimated by measurement with a safety margin [Inference].

#### Schedulability Analysis

**Rate-monotonic (RM) scheduling** assigns fixed priorities by period (shorter period, higher priority). For $n$ independent periodic tasks with $D_i = T_i$, a sufficient (not necessary) schedulability test is the Liu and Layland utilization bound:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

The bound tends to $\ln 2 \approx 0.693$ as $n \to \infty$.

An exact test for fixed-priority preemptive scheduling is **response-time analysis**, which iterates the following until it converges:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

Here $hp(i)$ is the set of higher-priority tasks and $B_i$ is the maximum blocking time from lower-priority tasks (for example, a lock held by a lower-priority task). The task is schedulable if the fixed point satisfies $R_i \le D_i$.

**Example**

Three tasks run on one core: a control loop ($T=1$ ms, $C=0.2$ ms), a state estimator ($T=5$ ms, $C=1$ ms), and a telemetry task ($T=100$ ms, $C=10$ ms). Ignore blocking ($B_i = 0$).

- Utilization: $U = 0.2 + 0.2 + 0.1 = 0.5$. The RM bound for $n=3$ is $3(2^{1/3}-1) \approx 0.78$, so the set passes.
- Estimator: $R^{(0)} = 1$, then $1 + \lceil 1/1 \rceil \cdot 0.2 = 1.2$, then $1 + \lceil 1.2/1 \rceil \cdot 0.2 = 1.4$, then stable at $R = 1.4$ ms $\le 5$ ms.
- Telemetry: the iteration $10 \to 14 \to 15.8 \to 17.2 \to 17.6 \to 17.6$ converges at $R = 17.6$ ms $\le 100$ ms.

Utilization alone is not enough in practice. Blocking, interrupts, kernel work, and DDS threads all consume time that this model must include.

#### Sources of Non-Determinism

| Source | Effect | Mitigation |
| --- | --- | --- |
| Dynamic memory allocation (`malloc`, `new`) | Unbounded time (lock contention, page faults, heap growth) | Pre-allocate, pool or real-time allocator |
| Page faults | Milliseconds of delay when a page is loaded from disk or zeroed | `mlockall`, pre-fault stack and heap |
| Mutex contention and priority inversion | A high-priority task blocked by a lower-priority one | Lock-free queues, priority-inheritance mutexes |
| Blocking I/O, `printf`, file logging | Unbounded kernel and device latency | Defer to a non-real-time thread |
| Exceptions | Allocation and unwinding cost | Avoid on the real-time path |
| Interrupts and softirqs | Preempt the thread on its core | CPU isolation, IRQ affinity |
| CPU frequency and idle states | Wake-up delay and speed changes | `performance` governor, limit C-states |
| SMIs (firmware) | Invisible stalls of tens to hundreds of microseconds | Tune BIOS, measure with `hwlatdetect` |
| Cache and memory-bandwidth contention | Variable WCET | Isolate noisy neighbors, pin threads |
| Garbage collection (Python) | Pauses | Do not run real-time loops in `rclpy` |

---

### System Architecture

Split the application into a **real-time domain** (deterministic loop, no allocation, no blocking) and a **non-real-time domain** (ROS communication, parameters, logging, diagnostics, planning). Connect them with bounded, lock-free interfaces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" role="img" aria-labelledby="rt-arch-title">
<title id="rt-arch-title">Real-time and non-real-time domains (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Two-domain architecture (svg_diagram)</text>
<rect x="10" y="40" width="380" height="270" rx="8" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<text x="20" y="62" font-size="13" font-weight="bold" fill="currentColor">Non-real-time domain (SCHED_OTHER, any CPU)</text>
<rect x="25" y="75" width="170" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="110" y="100" font-size="12" text-anchor="middle" fill="currentColor">rclcpp executor</text>
<rect x="205" y="75" width="170" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="290" y="100" font-size="12" text-anchor="middle" fill="currentColor">DDS threads</text>
<rect x="25" y="130" width="170" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="110" y="155" font-size="12" text-anchor="middle" fill="currentColor">Parameters, services</text>
<rect x="205" y="130" width="170" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="290" y="155" font-size="12" text-anchor="middle" fill="currentColor">Logging, diagnostics</text>
<rect x="25" y="190" width="350" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="200" y="215" font-size="12" text-anchor="middle" fill="currentColor">Planning, perception, UI bridge</text>
<text x="25" y="260" font-size="12" fill="currentColor">May allocate, block, and log. Latency is not bounded.</text>
<rect x="430" y="40" width="380" height="270" rx="8" fill="none" stroke="currentColor" />
<text x="440" y="62" font-size="13" font-weight="bold" fill="currentColor">Real-time domain (SCHED_FIFO, isolated CPU)</text>
<rect x="445" y="75" width="350" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="620" y="100" font-size="12" text-anchor="middle" fill="currentColor">Control loop: read, compute, write (period T)</text>
<rect x="445" y="130" width="350" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="620" y="155" font-size="12" text-anchor="middle" fill="currentColor">Pre-allocated state and buffers</text>
<rect x="445" y="190" width="350" height="40" rx="6" fill="none" stroke="currentColor" />
<text x="620" y="215" font-size="12" text-anchor="middle" fill="currentColor">Hardware I/O (fieldbus, SPI, EtherCAT)</text>
<text x="445" y="260" font-size="12" fill="currentColor">No allocation, no blocking, no logging, no exceptions.</text>
<line x1="395" y1="95" x2="440" y2="95" stroke="currentColor" marker-end="url(#rtarr)" />
<line x1="440" y1="150" x2="395" y2="150" stroke="currentColor" marker-end="url(#rtarr)" />
<text x="410" y="290" font-size="11" text-anchor="middle" fill="currentColor">lock-free queues</text>
</svg>

```mermaid
flowchart LR
    subgraph NRT[Non-real-time domain]
        SUB[Subscription callback] --> QIN[(SPSC queue: commands)]
        QOUT[(SPSC queue: state)] --> PUB[Publisher timer]
        PARAM[Parameter callback] --> ATOM[(Atomic or double buffer: gains)]
    end
    subgraph RT[Real-time domain]
        LOOP[Periodic control loop] --> HW[Hardware read and write]
    end
    QIN --> LOOP
    ATOM --> LOOP
    LOOP --> QOUT
    LOOP --> HIST[(Pre-allocated jitter histogram)]
```

**Design rules**

1. The real-time thread never calls into `rclcpp` publish, subscribe, parameter, or logging APIs, unless the specific call has been shown to be real-time safe for your distro and RMW.
2. Every shared structure between domains has a bounded size and a defined overflow policy (drop newest, drop oldest, or flag an error).
3. Configuration changes cross the boundary as small, trivially copyable values applied at a safe point in the cycle.
4. A real-time thread that receives no fresh command must have a defined behavior (hold last value, ramp to a safe state, or trigger a watchdog).

---

### Operating System Configuration

#### Preemptible Kernel

Standard Linux kernels bound latency only loosely. The `PREEMPT_RT` patch set makes almost all kernel code preemptible (converting spinlocks to sleeping locks with priority inheritance and threading interrupt handlers). It was merged into mainline Linux in the 6.12 series [Unverified for your exact kernel build; confirm the config]. Distributions also ship RT kernel packages (for example Ubuntu's real-time kernel, which may require a subscription [Unverified]).

```bash
uname -a | grep -i PREEMPT_RT          # kernel banner
cat /sys/kernel/realtime               # prints 1 on a PREEMPT_RT kernel
zcat /proc/config.gz | grep PREEMPT    # CONFIG_PREEMPT_RT=y
```

#### Permissions

An unprivileged user needs permission to set real-time priorities and lock memory:

```bash
sudo groupadd realtime
sudo usermod -a -G realtime "$(whoami)"
```

```text
# /etc/security/limits.d/99-realtime.conf
@realtime soft rtprio  99
@realtime soft priority 99
@realtime soft memlock unlimited
@realtime hard rtprio  99
@realtime hard priority 99
@realtime hard memlock unlimited
```

Log out and back in for the limits to apply. `ulimit -r` should print `99` and `ulimit -l` should print `unlimited`.

#### Kernel Boot Parameters

Reserve cores for the real-time loop and keep general work off them. The exact flag syntax varies by kernel version [Unverified]; consult `Documentation/admin-guide/kernel-parameters.txt` for yours.

```text
# /etc/default/grub (illustrative, 4-core machine: cores 2-3 reserved)
GRUB_CMDLINE_LINUX_DEFAULT="quiet isolcpus=managed_irq,domain,2-3 nohz_full=2-3 rcu_nocbs=2-3 irqaffinity=0-1 processor.max_cstate=1"
```

| Parameter | Purpose |
| --- | --- |
| `isolcpus` | Removes cores from the general scheduler so only explicitly pinned tasks run there |
| `nohz_full` | Suppresses the periodic scheduler tick on cores running a single task |
| `rcu_nocbs` | Moves RCU callback processing off the isolated cores |
| `irqaffinity` | Sets the default interrupt CPU mask |
| `processor.max_cstate`, `intel_idle.max_cstate` | Limits deep idle states whose exit latency causes wake-up spikes (increases power use) |

```bash
sudo update-grub && sudo reboot
cat /sys/devices/system/cpu/isolated      # verify isolation
```

#### Runtime Tuning

```bash
# Fixed CPU frequency
sudo cpupower frequency-set -g performance

# Stop automatic IRQ balancing and move interrupts off the isolated cores
sudo systemctl disable --now irqbalance
for irq in /proc/irq/[0-9]*; do echo 0-1 | sudo tee "$irq/smp_affinity_list" >/dev/null 2>&1; done

# Reduce NIC interrupt coalescing delay for lower latency (driver-dependent)
sudo ethtool -C eth0 rx-usecs 0 tx-usecs 0
```

Some interrupts cannot be moved, which causes harmless write errors in the loop above. Disable simultaneous multithreading (SMT) in firmware or per-core if sibling threads on the isolated cores cause jitter [Inference]. Disable firmware features that trigger SMIs (some power-management, USB legacy, and thermal features) and verify with `hwlatdetect`.

The kernel limits real-time CPU time to protect the system (`kernel.sched_rt_runtime_us`, default 950000 per 1,000,000 µs period). Setting it to `-1` removes that safety net, so a runaway real-time thread can then lock the machine. Keep the default unless a measured need exists.

#### Baseline Latency Measurement

Characterize the platform *before* involving ROS, so you know the floor.

```bash
sudo apt install rt-tests stress-ng

# Run on the isolated cores under CPU, memory, and I/O load
stress-ng --cpu 4 --vm 2 --io 2 --timeout 3600s &
sudo cyclictest --mlockall --priority=80 --interval=200 --affinity=2,3 --threads=2 \
                --duration=1h --histogram=400 --quiet
```

Flag names differ slightly between `rt-tests` versions. Check `cyclictest --help`. Expect the maximum latency on a tuned `PREEMPT_RT` system to be tens of microseconds, whereas an untuned stock kernel under load can reach milliseconds [Inference; hardware-dependent]. A loop whose period is $T$ needs a measured maximum wake-up latency well below $T$.

---

### Process-Level Setup

Three process properties must be set *before* the real-time phase starts:

1. **Memory locked and pre-faulted.** `mlockall(MCL_CURRENT | MCL_FUTURE)` pins current and future pages in RAM, so the loop cannot page-fault. Touch (pre-fault) the stack and heap that the loop will use.
2. **Scheduling policy and priority.** Use `SCHED_FIFO` (or `SCHED_RR`, or `SCHED_DEADLINE` for deadline-based scheduling) *on the real-time thread only*.
3. **CPU affinity.** Pin the real-time thread to an isolated core.

**Priority conventions.** Linux real-time priorities range from 1 to 99. Kernel threads (such as threaded IRQ handlers and `ksoftirqd`) use priorities that can be inspected with `ps -eo pid,cls,rtprio,comm`. A common practice is to keep application loops below the critical kernel threads, for example in the 50 to 80 range [Inference]. Review the kernel thread priorities on your system rather than assuming.

**Why not `chrt` on the whole process?** Launching a ROS process with `chrt -f 80` makes *every* thread created afterward inherit `SCHED_FIFO` 80, including DDS receive threads, discovery timers, and the executor. A busy-looping or heavily loaded non-critical thread at that priority can starve the kernel's own threads. Set the policy per thread in code instead.

```bash
# Pin the process (all its threads) to non-isolated cores; the RT thread re-pins itself to an isolated core
ros2 run my_pkg rt_controller --ros-args -p rt_priority:=80 -p rt_cpu:=3 -p period_us:=1000
taskset -c 0,1 ros2 run my_pkg rt_controller ...   # alternative: restrict non-RT threads to cores 0 and 1
```

#### Real-Time Loop Primitives

Use an **absolute** sleep on a monotonic clock. Relative sleeps (`sleep_for`) accumulate drift, because each iteration adds its own execution time to the next wake-up.

```cpp
#include <time.h>
#include <cerrno>
#include <cstdint>

inline void timespec_add_ns(timespec & t, int64_t ns)
{
  t.tv_nsec += ns;
  while (t.tv_nsec >= 1'000'000'000L) {
    t.tv_nsec -= 1'000'000'000L;
    ++t.tv_sec;
  }
}

inline int64_t timespec_diff_ns(const timespec & a, const timespec & b)
{
  return (a.tv_sec - b.tv_sec) * 1'000'000'000LL + (a.tv_nsec - b.tv_nsec);
}

// Sleep until the absolute time 'next'. Retries when interrupted by a signal.
inline void sleep_until_abs(const timespec & next)
{
  while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr) == EINTR) {}
}
```

`CLOCK_MONOTONIC` is not adjusted by NTP steps, while `CLOCK_REALTIME` can jump. For timestamps that must align with other hosts, use a disciplined clock (PTP) and convert at the boundary, not inside the loop.

---

### Memory Management

#### What Allocates

On the real-time path, treat every one of these as potentially unbounded unless proven otherwise:

| Operation | Why it is unsafe | Real-time alternative |
| --- | --- | --- |
| `new`, `malloc`, `std::make_shared` | Heap lock, page faults, fragmentation | Pre-allocated objects, pools, arenas |
| `std::vector::push_back` beyond capacity | Reallocation | `reserve` at setup, fixed-size `std::array` |
| `std::string` concatenation and formatting | Allocation beyond the small-string buffer | Fixed `char` buffers, `std::string_view` |
| `std::function` with a large captured state | May heap-allocate | Function pointers, templates, or small captures |
| `std::map`, `std::unordered_map` insertion | Node allocation | Pre-sized flat containers |
| Throwing exceptions | Allocation and stack unwinding | Error codes, `noexcept` |
| `std::cout`, `printf`, `RCLCPP_INFO` | Locks, formatting, I/O | Hand off a fixed-size event to a non-real-time logger |
| `std::shared_ptr` copy | Atomic reference counting (cheap but contended) | Raw or unique pointers in the loop |

#### glibc Allocator Hardening

For the non-real-time threads that share the process, configure the allocator so that memory returned to the OS does not later trigger page faults:

```cpp
#include <malloc.h>
#include <sys/mman.h>

mallopt(M_MMAP_MAX, 0);          // no mmap-based allocations (stay on the locked heap)
mallopt(M_TRIM_THRESHOLD, -1);   // never return freed heap memory to the OS
// Optional: mallopt(M_ARENA_MAX, 1) limits per-thread arenas (trade-off: more lock contention)
mlockall(MCL_CURRENT | MCL_FUTURE);
```

Locking with `MCL_FUTURE` makes every thread stack and heap growth count against `RLIMIT_MEMLOCK`, so the limits file above must allow it. Large default thread stacks (commonly 8 MiB) are locked in full, which raises memory use per thread [Inference].

#### Real-Time Allocators in ROS 2

`rclcpp` supports custom allocators for publishers, subscriptions, and the executor's memory strategy. A common choice is the TLSF (Two-Level Segregated Fit) allocator, which provides bounded $O(1)$ allocation and deallocation from a pre-reserved pool. The `tlsf_cpp` package provides it for ROS 2 [Unverified availability per distro].

```cpp
#include "rclcpp/rclcpp.hpp"
#include "rclcpp/strategies/allocator_memory_strategy.hpp"
#include "tlsf_cpp/tlsf.hpp"

template<typename T>
using TlsfAllocator = tlsf_heap_allocator<T>;

using MsgAllocator = TlsfAllocator<void>;

// Publisher using the pooled allocator
rclcpp::PublisherOptionsWithAllocator<MsgAllocator> pub_options;
pub_options.allocator = std::make_shared<MsgAllocator>();
auto pub = node->create_publisher<std_msgs::msg::Float64>("out", 10, pub_options);

// Executor memory strategy backed by the same allocator
auto strategy = rclcpp::memory_strategies::allocator_memory_strategy::
  AllocatorMemoryStrategy<MsgAllocator>::make_shared(std::make_shared<MsgAllocator>());
rclcpp::ExecutorOptions exec_options;
exec_options.memory_strategy = strategy;
rclcpp::executors::SingleThreadedExecutor executor(exec_options);
```

Allocator integration touches several layers (message construction, `rclcpp` internals, and the RMW). A custom allocator for the `rclcpp` layer does not make the *middleware's* internal allocations real-time safe [Inference; verify with an allocation tracer]. The pendulum real-time demo that accompanies ROS 2 illustrates the pattern [Unverified current status and API in your distro].

#### Message Design

- Prefer **fixed-size** message definitions (`float64[6]`, `uint8[1024]`) over unbounded sequences and strings on the real-time path. Fixed-size ("plain") types can also be loaned from middleware shared memory for zero-copy transport on supporting RMW implementations.
- If a sequence is unavoidable, `reserve()` or `resize()` it to its maximum size during setup and never grow it in the loop.
- `std_msgs/Header` contains a `string frame_id`. Reuse a pre-filled header, and set the stamp without reassigning the string.

#### Detecting Violations

| Technique | Notes |
| --- | --- |
| LLVM Real-time Sanitizer (RTSan) | Clang-based tool that aborts when a function annotated as non-blocking calls an unsafe function (allocation, locks, syscalls). Added in recent LLVM releases [Unverified minimum version; check your toolchain] |
| Overriding `operator new` or `malloc` in tests | Increment a counter or assert while a "real-time section" flag is set |
| `perf trace` or `strace -f` on the RT thread | Reveals unexpected syscalls (a steady-state loop should issue almost none besides the clock sleep) |
| `perf stat -e page-faults,minor-faults,major-faults` | Verifies zero page faults after warm-up |
| `ros2_tracing` | Records `rclcpp` and RMW events for latency attribution |

---

### Synchronization and Data Exchange

#### Priority Inversion

**Priority inversion** occurs when a high-priority task H waits for a lock held by a low-priority task L, and a medium-priority task M preempts L. H is then delayed by M, which never touched the lock. The blocking time is unbounded. **Priority inheritance (PI)** temporarily raises L to H's priority while L holds the lock, so M cannot preempt it.

```mermaid
sequenceDiagram
    participant L as Low priority task
    participant M as Medium priority task
    participant H as High priority task
    L->>L: lock(mutex)
    H->>H: release, attempts lock(mutex)
    Note over H: H blocks, waits for L
    M->>M: becomes runnable
    Note over M,L: Without PI: M preempts L, H waits for M too
    Note over L,H: With PI: L runs at H's priority, M cannot preempt
    L->>L: unlock(mutex)
    Note over H: H acquires lock and resumes
```

A default `std::mutex` is a plain POSIX mutex without PI. To use PI, configure the underlying pthread mutex:

```cpp
#include <pthread.h>

class PiMutex
{
public:
  PiMutex()
  {
    pthread_mutexattr_t attr;
    pthread_mutexattr_init(&attr);
    pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
    pthread_mutex_init(&m_, &attr);
    pthread_mutexattr_destroy(&attr);
  }
  ~PiMutex() { pthread_mutex_destroy(&m_); }
  PiMutex(const PiMutex &) = delete;
  PiMutex & operator=(const PiMutex &) = delete;

  void lock() { pthread_mutex_lock(&m_); }
  bool try_lock() { return pthread_mutex_trylock(&m_) == 0; }
  void unlock() { pthread_mutex_unlock(&m_); }

private:
  pthread_mutex_t m_;
};
```

PI bounds the blocking but does not remove it. Even with PI, a real-time loop should prefer `try_lock` with a fallback, or avoid locks altogether.

#### Exchange Patterns

| Pattern | Direction | Properties | Typical use |
| --- | --- | --- | --- |
| Single-producer single-consumer (SPSC) ring buffer | One thread to one thread | Wait-free, bounded, ordered | Command queue, state stream |
| Atomic scalar or flag (`std::atomic<T>`, `is_lock_free()` checked) | Any | Wait-free for small trivially copyable types | Enable flags, mode switches, single gain |
| Triple buffer or double buffer with atomic index | Writer to latest-value reader | Wait-free reads of the newest complete snapshot | Parameter sets, setpoints (latest-value semantics) |
| Seqlock | One writer, many readers | Readers retry on concurrent write | Frequently read, rarely written state |
| `try_lock` handoff | Non-RT writer to RT reader | RT side never blocks. Skips the update if the lock is busy | `realtime_tools::RealtimeBuffer` pattern |
| Ordinary mutex | Any | Unbounded blocking | Not for the real-time path |

The `realtime_tools` package (used in the `ros2_control` ecosystem) provides `RealtimeBuffer`, `RealtimePublisher`, and related utilities that implement the `try_lock` handoff. `RealtimePublisher` lets the real-time thread hand a message to a helper thread that calls the actual `publish()`. Class names and template signatures have been changing across releases [Unverified; check the headers for your distro].

#### Lock-Free SPSC Queue

```cpp
#include <array>
#include <atomic>
#include <cstddef>
#include <type_traits>

// Fixed-capacity wait-free queue. Exactly one producer thread and one consumer thread.
// T must be trivially copyable. N must be a power of two.
template<typename T, std::size_t N>
class SpscQueue
{
  static_assert(std::is_trivially_copyable_v<T>, "T must be trivially copyable");
  static_assert(N >= 2 && (N & (N - 1)) == 0, "N must be a power of two");

public:
  bool push(const T & value) noexcept
  {
    const std::size_t head = head_.load(std::memory_order_relaxed);
    const std::size_t tail = tail_.load(std::memory_order_acquire);
    if (head - tail == N) {
      return false;                                 // full: caller decides drop policy
    }
    buffer_[head & (N - 1)] = value;
    head_.store(head + 1, std::memory_order_release);
    return true;
  }

  bool pop(T & out) noexcept
  {
    const std::size_t tail = tail_.load(std::memory_order_relaxed);
    const std::size_t head = head_.load(std::memory_order_acquire);
    if (head == tail) {
      return false;                                 // empty
    }
    out = buffer_[tail & (N - 1)];
    tail_.store(tail + 1, std::memory_order_release);
    return true;
  }

private:
  alignas(64) std::atomic<std::size_t> head_{0};    // written by the producer
  alignas(64) std::atomic<std::size_t> tail_{0};    // written by the consumer
  std::array<T, N> buffer_{};
};
```

The `alignas(64)` separates the two indices onto different cache lines to avoid false sharing. The cache-line size is 64 bytes on most x86-64 and many ARM cores but not on all of them [Unverified for your target].

---

### ROS 2 Client Library and Executors

#### Initialization Versus Steady State

`rclcpp` operations differ greatly in real-time suitability:

| Phase | Allowed work |
| --- | --- |
| **Initialization (non-real-time)** | Create nodes, publishers, subscriptions, timers, services. Declare parameters. Allocate buffers. Load plugins. Discover peers. Start the real-time thread. |
| **Steady state (real-time thread)** | Read and write pre-allocated buffers, run the control law, exchange data through lock-free interfaces, drive the hardware |
| **Steady state (non-real-time threads)** | `rclcpp` spin, publish, subscribe, parameter handling, logging |

Create all endpoints before the loop starts. Endpoint creation triggers discovery traffic and memory allocation inside the middleware, which should not coincide with real-time operation.

#### Executor Behavior

An **executor** (a component of `rclcpp` that waits for ready work and dispatches callbacks) is not a real-time scheduler. Key characteristics:

- A single-threaded executor runs callbacks one at a time, so a long callback delays all others. Callback execution order among ready entities follows executor-internal rules and not user-assigned priorities.
- The standard executor rebuilds its wait set and may allocate memory during each spin iteration, depending on the version. The `StaticSingleThreadedExecutor` scans the node graph once, which can reduce this overhead when the entity set is fixed.
- The `EventsExecutor` (in `rclcpp::experimental` or `rclcpp::executors` depending on the distro) is event-driven rather than polling-based and has shown lower overhead in published measurements [Unverified; benchmark on your workload].
- Published timing analyses of ROS 2 executors model them as non-preemptive, with response-time bounds that depend on callback group structure (see Casini et al., ECRTS 2019, on response-time analysis of ROS 2 processing chains, and later work by Blass et al. on bounded executor runtimes. Verify the bibliographic details before citing).

#### Multiple Executors at Different Priorities

ROS 2 callbacks have no built-in priorities. The practical approach is **one executor per priority level**, each running in a thread with its own scheduling policy. Create callback groups that are not added to the default executor automatically, and attach each to the intended executor:

```cpp
#include <pthread.h>
#include <sched.h>
#include <thread>
#include "rclcpp/rclcpp.hpp"

bool configure_realtime_thread(int priority, int cpu)
{
  if (cpu >= 0) {
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    if (pthread_setaffinity_np(pthread_self(), sizeof(set), &set) != 0) {return false;}
  }
  sched_param param{};
  param.sched_priority = priority;
  return pthread_setschedparam(pthread_self(), SCHED_FIFO, &param) == 0;
}

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<rclcpp::Node>("tiered_node");

  // 'false': do not auto-add to a default executor
  auto fast_group = node->create_callback_group(
    rclcpp::CallbackGroupType::MutuallyExclusive, false);
  auto slow_group = node->create_callback_group(
    rclcpp::CallbackGroupType::MutuallyExclusive, false);

  rclcpp::SubscriptionOptions fast_opts;
  fast_opts.callback_group = fast_group;
  auto fast_sub = node->create_subscription<std_msgs::msg::Float64>(
    "fast_input", rclcpp::QoS(1).best_effort(),
    [](std_msgs::msg::Float64::ConstSharedPtr) { /* short, bounded work */ }, fast_opts);

  rclcpp::executors::SingleThreadedExecutor fast_exec;
  rclcpp::executors::SingleThreadedExecutor slow_exec;
  fast_exec.add_callback_group(fast_group, node->get_node_base_interface());
  slow_exec.add_callback_group(slow_group, node->get_node_base_interface());

  std::thread fast_thread([&]() {
      if (!configure_realtime_thread(70, 3)) {
        RCLCPP_ERROR(node->get_logger(), "failed to set real-time scheduling");
      }
      fast_exec.spin();
    });
  std::thread slow_thread([&]() { slow_exec.spin(); });   // default SCHED_OTHER

  fast_thread.join();
  slow_thread.join();
  rclcpp::shutdown();
  return 0;
}
```

The fast executor still depends on middleware threads delivering data. Raising only the executor thread does not make the *message arrival* deterministic, because DDS receive and discovery threads still run at normal priority unless configured (see the middleware section).

#### WaitSet and Direct Take

For tight control over when and how messages are consumed, `rclcpp` offers a `WaitSet` API and `Subscription::take()`, which let your own thread decide when to wait and read, instead of delegating to an executor. This keeps the loop structure explicit, and some designs poll a subscription with `take()` once per cycle using a zero timeout. Exact API availability, allocation behavior inside `wait()`, and thread-safety guarantees differ across distros [Unverified]. Test with an allocation tracer before relying on it.

#### Timers and Clocks

- A ROS wall timer (`create_wall_timer`) is executed by the executor, so its jitter includes executor scheduling delay. It is acceptable for loops of tens of milliseconds, and unsuitable for sub-millisecond deterministic control [Inference].
- `now()` on a node clock may use ROS time (affected by simulated time) or system time. For loop pacing, use `CLOCK_MONOTONIC` directly as in the primitives above, and convert to ROS time only for stamping messages.
- Avoid `rclcpp::Rate::sleep()` where drift matters. Its sleep semantics depend on the clock and implementation [Unverified per distro].

#### Why Not `rclpy`?

`rclpy` runs on the Python interpreter, which involves a garbage collector, dynamic allocation, and the Global Interpreter Lock (GIL, a lock that serializes Python bytecode execution). These make bounded latency impractical. Use `rclpy` for tooling, supervision, and non-real-time logic. Write real-time loops in C++ (or Rust, with equivalent discipline).

---

### Middleware Configuration

#### Where Latency Comes From

Between `publish()` and the callback, a message passes through the RMW layer, the DDS stack (serialization, history cache, RTPS state machines), a transport (UDP, shared memory), and the receiving DDS threads. Each stage can allocate, take locks, and wake threads at normal priority.

| Technique | Effect | Notes |
| --- | --- | --- |
| Intra-process communication (IPC) | Hands message pointers between nodes in one process, skipping serialization and the network stack | `rclcpp` only. Publish `std::unique_ptr`. The executor still dispatches the callback |
| Loaned messages and shared-memory transports | Zero-copy delivery of fixed-size types between processes on one host | Requires RMW and DDS support, plain types |
| Best-effort reliability, `KEEP_LAST` depth 1 | Avoids retransmission stalls and queue growth | Accept loss. Use reliable only where required |
| Pre-allocated history (Fast DDS `PREALLOCATED`) | Avoids allocation when samples are written | Higher memory use. Option names vary by version |
| Static peers or a discovery server | Removes multicast discovery chatter during operation | Do all discovery before entering the real-time phase |
| Deadline and liveliness QoS | Detects late or missing data | Events are delivered through non-real-time callbacks |

#### QoS Profile for Control Traffic

```cpp
rclcpp::QoS control_qos(rclcpp::KeepLast(1));
control_qos.best_effort()
           .durability_volatile()
           .deadline(rclcpp::Duration(0, 5'000'000));        // 5 ms expected period

rclcpp::SubscriptionOptions options;
options.event_callbacks.deadline_callback =
  [this](rclcpp::QOSDeadlineRequestedInfo & info) {
    // Runs on the executor thread, not the real-time thread. Set an atomic flag for the loop to read.
    deadline_missed_.store(true, std::memory_order_relaxed);
    (void)info;
  };
auto sub = create_subscription<std_msgs::msg::Float64>("cmd", control_qos, callback, options);
```

Whether the deadline policy is enforced identically across RMW implementations, including for intra-process delivery, is implementation-specific [Unverified]. Test it.

#### Middleware Thread Priorities

DDS implementations run internal threads (receive, event timers, discovery, garbage collection). If these remain at default priority they can be preempted or delayed by unrelated work. Recent Fast DDS releases allow thread scheduling settings in the XML profile. Element names and placement differ across versions [Unverified], so validate against the schema of your installed version.

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <participant profile_name="rt_participant" is_default_profile="true">
    <rtps>
      <!-- Illustrative: thread settings for timed events -->
      <timed_events_thread>
        <scheduling_policy>-1</scheduling_policy>   <!-- -1 selects the OS default policy -->
        <priority>0</priority>
        <affinity>3</affinity>                       <!-- bitmask (decimal), here core 0 and 1 -->
        <stack_size>-1</stack_size>
      </timed_events_thread>
    </rtps>
  </participant>
</profiles>
```

Cyclone DDS exposes per-thread scheduling in its configuration, for example under a `Threads` element with named `Thread` entries that accept scheduling class and priority values. Thread names and valid classes vary by version [Unverified]:

```xml
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="any">
    <Threads>
      <Thread name="recv">
        <Scheduling>
          <Class>realtime</Class>
          <Priority>60</Priority>
        </Scheduling>
      </Thread>
    </Threads>
  </Domain>
</CycloneDDS>
```

Raising middleware receive-thread priority helps latency but moves the potential for starvation to the middleware. Assign priorities as a set, from most to least critical, and verify the result with `ps -eLo pid,tid,cls,rtprio,psr,comm`.

---

### Complete Example: Real-Time Control Loop Inside a ROS 2 Node

The example combines the earlier patterns. A dedicated `SCHED_FIFO` thread runs a 1 kHz control loop on an isolated core. The ROS subscription pushes commands into an SPSC queue, the loop publishes state into another, and a 20 Hz timer on the executor thread drains it. The loop records its own wake-up latency into a pre-allocated histogram and reports it at shutdown.

**`src/rt_controller_node.cpp`**

```cpp
#include <malloc.h>
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <time.h>

#include <algorithm>
#include <array>
#include <atomic>
#include <cerrno>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <memory>
#include <thread>
#include <type_traits>

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/float64.hpp"

using namespace std::chrono_literals;

// ---------- lock-free queue (see the previous section) ----------
template<typename T, std::size_t N>
class SpscQueue
{
  static_assert(std::is_trivially_copyable_v<T>);
  static_assert(N >= 2 && (N & (N - 1)) == 0);

public:
  bool push(const T & v) noexcept
  {
    const auto h = head_.load(std::memory_order_relaxed);
    const auto t = tail_.load(std::memory_order_acquire);
    if (h - t == N) {return false;}
    buf_[h & (N - 1)] = v;
    head_.store(h + 1, std::memory_order_release);
    return true;
  }
  bool pop(T & out) noexcept
  {
    const auto t = tail_.load(std::memory_order_relaxed);
    const auto h = head_.load(std::memory_order_acquire);
    if (h == t) {return false;}
    out = buf_[t & (N - 1)];
    tail_.store(t + 1, std::memory_order_release);
    return true;
  }

private:
  alignas(64) std::atomic<std::size_t> head_{0};
  alignas(64) std::atomic<std::size_t> tail_{0};
  std::array<T, N> buf_{};
};

// ---------- timing helpers ----------
static inline void ts_add_ns(timespec & t, int64_t ns)
{
  t.tv_nsec += ns;
  while (t.tv_nsec >= 1'000'000'000L) {t.tv_nsec -= 1'000'000'000L; ++t.tv_sec;}
}
static inline int64_t ts_diff_ns(const timespec & a, const timespec & b)
{
  return (a.tv_sec - b.tv_sec) * 1'000'000'000LL + (a.tv_nsec - b.tv_nsec);
}

static bool configure_realtime_thread(int priority, int cpu)
{
  if (cpu >= 0) {
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    if (pthread_setaffinity_np(pthread_self(), sizeof(set), &set) != 0) {return false;}
  }
  sched_param p{};
  p.sched_priority = priority;
  return pthread_setschedparam(pthread_self(), SCHED_FIFO, &p) == 0;
}

// Touch stack pages so they are resident before the loop starts.
static void prefault_stack()
{
  constexpr std::size_t kBytes = 512 * 1024;
  unsigned char buf[kBytes];
  volatile unsigned char * p = buf;
  for (std::size_t i = 0; i < kBytes; i += 4096) {p[i] = 0;}
}

struct Command {double target;};
struct State {double position; std::uint64_t cycle; std::int64_t last_latency_ns;};

class RtControllerNode : public rclcpp::Node
{
public:
  RtControllerNode()
  : Node("rt_controller")
  {
    period_us_ = declare_parameter<int>("period_us", 1000);
    rt_priority_ = declare_parameter<int>("rt_priority", 80);
    rt_cpu_ = declare_parameter<int>("rt_cpu", 3);

    sub_ = create_subscription<std_msgs::msg::Float64>(
      "target", rclcpp::QoS(1).best_effort(),
      [this](std_msgs::msg::Float64::ConstSharedPtr m) {
        if (!cmd_q_.push(Command{m->data})) {cmd_drops_.fetch_add(1, std::memory_order_relaxed);}
      });
    pub_ = create_publisher<std_msgs::msg::Float64>("position", rclcpp::QoS(1).best_effort());
    timer_ = create_wall_timer(50ms, [this]() {publish_state();});
  }

  void start_rt()
  {
    running_.store(true);
    rt_thread_ = std::thread(&RtControllerNode::rt_loop, this);
  }

  void stop_rt()
  {
    running_.store(false);
    if (rt_thread_.joinable()) {rt_thread_.join();}
    report();
  }

private:
  void rt_loop()
  {
    const bool ok = configure_realtime_thread(rt_priority_, rt_cpu_);
    rt_configured_.store(ok);
    prefault_stack();

    const int64_t period_ns = static_cast<int64_t>(period_us_) * 1000;
    const double dt = static_cast<double>(period_us_) * 1e-6;
    constexpr double kTau = 0.05;                 // first-order lag time constant (s)

    Command cmd{0.0};
    State state{0.0, 0, 0};
    timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    ts_add_ns(next, period_ns);

    while (running_.load(std::memory_order_relaxed)) {
      while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr) == EINTR) {}

      timespec woke;
      clock_gettime(CLOCK_MONOTONIC, &woke);
      const int64_t lat_ns = ts_diff_ns(woke, next);

      // ---- real-time work: no allocation, no locks, no logging ----
      Command c;
      while (cmd_q_.pop(c)) {cmd = c;}                       // keep the newest command
      state.position += (cmd.target - state.position) * (dt / kTau);
      ++state.cycle;
      state.last_latency_ns = lat_ns;
      if (state.cycle % 10 == 0) {state_q_.push(state);}      // drop if the consumer lags
      // ---- end real-time work ----

      const std::size_t bucket = static_cast<std::size_t>(
        std::min<int64_t>(std::max<int64_t>(lat_ns, 0) / 10'000, kBuckets - 1));
      ++hist_[bucket];
      if (lat_ns > max_lat_ns_) {max_lat_ns_ = lat_ns;}
      if (lat_ns > period_ns / 2) {++overruns_;}

      ts_add_ns(next, period_ns);
      timespec now;
      clock_gettime(CLOCK_MONOTONIC, &now);
      if (ts_diff_ns(now, next) > period_ns) {                // missed whole cycles: resynchronize
        next = now;
        ts_add_ns(next, period_ns);
        ++resyncs_;
      }
    }
  }

  void publish_state()
  {
    State s, latest{};
    bool got = false;
    while (state_q_.pop(s)) {latest = s; got = true;}
    if (got) {
      std_msgs::msg::Float64 m;
      m.data = latest.position;
      pub_->publish(m);
    }
  }

  void report()
  {
    RCLCPP_INFO(
      get_logger(), "rt_configured=%d max_latency=%ld us overruns(>T/2)=%lu resyncs=%lu cmd_drops=%lu",
      static_cast<int>(rt_configured_.load()), static_cast<long>(max_lat_ns_ / 1000),
      static_cast<unsigned long>(overruns_), static_cast<unsigned long>(resyncs_),
      static_cast<unsigned long>(cmd_drops_.load()));
    for (std::size_t i = 0; i < kBuckets; ++i) {
      if (hist_[i] > 0) {
        RCLCPP_INFO(get_logger(), "  [%3zu us, %3zu us): %lu", i * 10, (i + 1) * 10,
          static_cast<unsigned long>(hist_[i]));
      }
    }
  }

  static constexpr std::size_t kBuckets = 64;                // 10 us buckets, last is overflow

  int period_us_{1000}, rt_priority_{80}, rt_cpu_{3};
  SpscQueue<Command, 64> cmd_q_;
  SpscQueue<State, 1024> state_q_;
  std::array<std::uint64_t, kBuckets> hist_{};               // written by the RT thread, read after join
  std::int64_t max_lat_ns_{0};
  std::uint64_t overruns_{0}, resyncs_{0};
  std::atomic<std::uint64_t> cmd_drops_{0};
  std::atomic<bool> running_{false}, rt_configured_{false};
  std::thread rt_thread_;
  rclcpp::Subscription<std_msgs::msg::Float64>::SharedPtr sub_;
  rclcpp::Publisher<std_msgs::msg::Float64>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv)
{
  if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
    std::perror("mlockall failed (check memlock limit); continuing unlocked");
  }
  mallopt(M_MMAP_MAX, 0);
  mallopt(M_TRIM_THRESHOLD, -1);

  rclcpp::init(argc, argv);
  auto node = std::make_shared<RtControllerNode>();
  node->start_rt();                       // after all endpoints exist
  rclcpp::spin(node);
  node->stop_rt();
  rclcpp::shutdown();
  return 0;
}
```

**`CMakeLists.txt` (relevant portion)**

```cmake
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_executable(rt_controller src/rt_controller_node.cpp)
ament_target_dependencies(rt_controller rclcpp std_msgs)
target_compile_features(rt_controller PRIVATE cxx_std_17)

install(TARGETS rt_controller DESTINATION lib/${PROJECT_NAME})
ament_package()
```

**Launch file**

```python
# launch/rt_controller.launch.py
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package="my_rt_pkg",
            executable="rt_controller",
            name="rt_controller",
            output="screen",
            parameters=[{"period_us": 1000, "rt_priority": 80, "rt_cpu": 3}],
            # Restrict all threads to the non-isolated cores; the RT thread re-pins itself to core 3.
            prefix=["taskset -c 0,1"],
        ),
    ])
```

Note that `taskset -c 0,1` limits *every* thread to cores 0 and 1. The real-time thread's `pthread_setaffinity_np` call to core 3 can then fail, because the affinity mask of the process restricts it. The call is permitted to widen affinity only when the process has the necessary privileges (`CAP_SYS_NICE`) and cgroup cpusets allow it [Unverified; behavior depends on the kernel and cgroup setup]. If that call fails in your setup, remove the `taskset` prefix and restrict non-real-time threads through other means (for example, a cpuset or systemd `CPUAffinity=` that excludes isolated cores, with `isolcpus` already keeping general tasks off them).

**Output**

Illustrative shutdown report for a 1 kHz loop on a tuned system (values depend entirely on hardware and configuration):

```text
[INFO] [rt_controller]: rt_configured=1 max_latency=47 us overruns(>T/2)=0 resyncs=0 cmd_drops=0
[INFO] [rt_controller]:   [  0 us,  10 us): 3412907
[INFO] [rt_controller]:   [ 10 us,  20 us): 183221
[INFO] [rt_controller]:   [ 20 us,  30 us): 3604
[INFO] [rt_controller]:   [ 30 us,  40 us): 241
[INFO] [rt_controller]:   [ 40 us,  50 us): 27
```

On an untuned stock kernel under load, the same program may show a long tail into milliseconds and nonzero `overruns` and `resyncs`. That difference is what the tuning in this reference addresses.

---

### Control Frameworks and Hardware Loops

#### `ros2_control`

`ros2_control` is the standard ROS 2 framework for hardware abstraction and controllers. Its architecture illustrates the real-time pattern:

- A **controller manager** runs a periodic loop with the cycle *read hardware state, update controllers, write hardware commands*.
- The loop runs in a dedicated thread that is separate from the executor that handles services, parameters, and topics.
- Controllers receive references from topics through a non-real-time subscription and pass them to the update through a real-time-safe buffer (`RealtimeBuffer`) and publish diagnostics through `RealtimePublisher`.
- Recent releases expose settings for the controller manager's real-time thread, such as thread priority, CPU affinity, and memory locking, as parameters [Unverified exact names and defaults; consult the documentation of your release].

Controller and hardware-interface authors are responsible for keeping `update()`, `read()`, and `write()` free of allocation, blocking calls, and unbounded loops.

#### Fieldbus and Device I/O

| Interface | Real-time notes |
| --- | --- |
| EtherCAT | Typically uses a dedicated master with its own cyclic thread and a real-time-capable NIC driver |
| CAN and CAN FD | SocketCAN reads can block. Use non-blocking reads with a short timeout inside a dedicated thread |
| SPI and I2C | Kernel driver latency varies. Verify with tracing |
| Serial (UART) | USB-serial adapters add large and variable latency |
| Ethernet and UDP | Kernel network-stack latency, interrupt affinity, and NIC coalescing matter. Consider TSN-capable hardware where bounded network latency is required |

#### Time Synchronization

When several machines participate in one control system, align their clocks with PTP (IEEE 1588), using hardware timestamping where available, and a service such as `linuxptp`, or with `chrony` when millisecond accuracy suffices. Verify the offset with `pmc` or `chronyc tracking`, and monitor it as a health signal.

---

### Containers and Deployment

Containers share the host kernel, so real-time performance is governed by the host's kernel, isolation settings, and the container's permissions. Docker does not provide real-time guarantees on its own.

```yaml
# docker-compose.yml (illustrative)
services:
  rt_controller:
    image: my_registry/rt_controller:latest
    network_mode: host
    ipc: host
    cap_add:
      - SYS_NICE            # permit sched_setscheduler and affinity changes
    ulimits:
      rtprio: 99
      memlock: -1           # unlimited locked memory
    cpuset: "2,3"           # Compose key for CPU pinning
    environment:
      - ROS_DOMAIN_ID=17
      - RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
    command: ros2 run my_rt_pkg rt_controller --ros-args -p rt_cpu:=3
```

Notes:

- With cgroup v2, real-time scheduling for processes inside non-root cgroups can be restricted by kernel configuration (`CONFIG_RT_GROUP_SCHED`). Behavior varies by kernel and container runtime [Unverified]. Test that `sched_setscheduler` succeeds inside the container.
- Avoid memory limits that can trigger the out-of-memory killer, and avoid swap on real-time hosts.
- In Kubernetes, use Guaranteed QoS pods with integer CPU requests and the static CPU manager policy to dedicate cores [Unverified for your cluster configuration].
- Share the IPC namespace (`ipc: host`) for shared-memory transports to work between containers.
- Verify scheduling from inside the container with `chrt -p <tid>` and `ps -eLo pid,tid,cls,rtprio,psr,comm`.

---

### Measurement and Verification

#### What to Measure

| Quantity | Method |
| --- | --- |
| Platform floor (OS, hardware) | `cyclictest` under load on the target cores, `hwlatdetect` for SMIs |
| Loop wake-up latency and jitter | In-loop timestamps into a pre-allocated histogram (as in the example) |
| Execution time per cycle (WCET estimate) | Timestamps before and after the compute section |
| End-to-end latency across ROS nodes | Header stamps compared across publish and receive on a synchronized clock, or `ros2_tracing` |
| Page faults, context switches, syscalls | `perf stat`, `perf trace`, `/proc/<pid>/status` |
| Scheduling behavior | `trace-cmd` or `ftrace` with `sched_switch` and `sched_wakeup` events |

#### Latency Budgeting

For a processing chain from sensor to actuator, the worst-case end-to-end latency is bounded by the sum of the worst-case stage latencies:

$$L_{\text{e2e}}^{\max} \le \sum_{s=1}^{m} L_s^{\max}$$

with stages such as sensor acquisition, transport, executor delay, computation, and actuation. When stages sample asynchronously, add up to one period per sampling stage for the worst-case alignment delay [Inference]. Assign a budget to each stage, measure each stage separately, and check the sum against the requirement.

#### Test Procedure

1. **Baseline** the platform with `cyclictest` and a stress load. Do not proceed if the platform floor already exceeds the budget.
2. **Run the application under the same load**, plus representative ROS traffic (discovery, large messages on other topics, parameter updates, tools such as `rviz2` or `ros2 topic echo` attached).
3. **Run long enough** to expose rare events: hours at minimum for tuning, days for acceptance testing. The probability of rare long delays does not show up in a five-minute test.
4. **Report** maximum, 99.9th and 99.99th percentiles, and the full histogram, not the mean.
5. **Inject faults**: kill and restart other nodes, saturate the network, spike CPU load on non-real-time cores, and confirm the loop's behavior.
6. **Re-test after every change** to kernel, firmware, drivers, ROS distribution, DDS version, or compiler flags. Any of them can change worst-case behavior.

```bash
# Scheduling and placement check
ps -eLo pid,tid,cls,rtprio,psr,comm | grep -E "rt_controller|PID"

# Page faults on the running process (expect zero growth in steady state)
perf stat -e minor-faults,major-faults -p "$(pgrep rt_controller)" -- sleep 30

# Context switches and syscalls on the RT thread
sudo perf trace -t <rt_tid> --duration 1 -- sleep 10

# Kernel scheduling trace around a latency event
sudo trace-cmd record -e sched:sched_switch -e sched:sched_wakeup -P <rt_tid> sleep 30
```

Tracing and measurement tools run on the same machine and add load. Pin them to non-isolated cores, and compare results with and without them.

---

### Failure Handling and Safety

Real-time engineering must plan for violations as well as the nominal case.

| Mechanism | Purpose |
| --- | --- |
| Deadline overrun detection in the loop | Count and flag cycles whose completion or wake-up exceeds a threshold (as in the example) |
| Command watchdog | If no fresh command arrives within a timeout, hold, ramp down, or enter a safe state |
| Heartbeat and liveliness QoS | Detect a stalled peer through middleware events, then signal the loop with an atomic flag |
| Lifecycle (managed) nodes | Move controllers through `configure`, `activate`, `deactivate` states so that the loop runs only when valid |
| Hardware watchdog (independent of Linux) | A microcontroller or safety PLC cuts power or commands a safe stop if the Linux side stops sending keep-alives |
| Graceful degradation policy | Define behavior for overrun (skip, extrapolate, or stop) per actuator |

ROS 2, DDS, and general-purpose Linux are not safety-certified. Applications with hazardous actuators typically place the safety function in a certified controller and use the ROS 2 stack for higher-level functions. Applicable standards depend on the domain (for example IEC 61508 and ISO 13849) and require formal assessment that is beyond the scope of this reference.

---

### Pitfalls and Design Guidelines

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Running the whole ROS process under `chrt -f` | All threads, including DDS and executors, inherit real-time priority and can starve the system | Set policy per thread in code |
| Skipping `mlockall` and pre-faulting | Occasional page faults cause millisecond spikes | Lock memory, pre-fault stack and heap, raise `memlock` limits |
| `RCLCPP_INFO` or `printf` in the loop | Locks and I/O inject unbounded delay | Hand events to a non-real-time logger through a queue |
| Allocating messages with `make_unique` in the loop | Heap latency and fragmentation | Pre-allocate, use pools or loaned messages |
| Using a wall timer for kHz control | Executor scheduling jitter | Dedicated thread with `clock_nanosleep` on `CLOCK_MONOTONIC` |
| Relative sleeps for pacing | Cumulative drift | Absolute wake-up times (`TIMER_ABSTIME`) |
| Sharing data with an ordinary mutex | Priority inversion, unbounded blocking | Lock-free queues, PI mutexes, `try_lock` handoff |
| Creating publishers or parameters after the loop starts | Allocation and discovery during real-time operation | Complete all setup before `start_rt()` |
| Assuming a custom allocator covers the middleware | Middleware still allocates internally | Verify with allocation tracing, choose RMW and QoS carefully |
| Deep QoS history with large messages | Memory growth and stale data | `KEEP_LAST` depth 1 to a few, best effort for streaming |
| Isolating cores but leaving IRQs on them | Interrupts still preempt the loop | Set IRQ affinity, `irqaffinity=` boot option |
| Testing only on an idle system | Underestimates worst case | Test under CPU, memory, I/O, and network load |
| Reporting mean latency | Hides the rare failures that matter | Report maximum and high percentiles |
| Using `rclpy` for the control loop | GC and GIL pauses | Implement the loop in C++ |
| Ignoring firmware (SMIs, power management) | Spikes invisible to the OS | `hwlatdetect`, tune BIOS settings |
| Changing kernel or DDS versions without re-testing | Silent regressions | Treat the stack as a versioned, re-validated artifact |

---

### Troubleshooting Matrix

| Symptom | Likely cause | Check |
| --- | --- | --- |
| `pthread_setschedparam` fails with `EPERM` | Missing `rtprio` limit or `CAP_SYS_NICE` | `ulimit -r`, group membership, container capabilities |
| `mlockall` fails with `ENOMEM` or `EPERM` | `memlock` limit too low | `ulimit -l`, limits file, container ulimits |
| Rare latency spikes of 100 µs or more | SMIs, deep C-states, unmoved interrupts, shared-cache contention | `hwlatdetect`, `cat /proc/interrupts`, C-state limits |
| Steady drift of loop phase | Relative sleep or non-monotonic clock | Use absolute `clock_nanosleep` on `CLOCK_MONOTONIC` |
| Latency fine at idle, poor under load | Missing isolation, kernel not `PREEMPT_RT`, priority ordering wrong | `cat /sys/kernel/realtime`, `isolcpus`, thread priorities |
| Occasional millisecond stalls | Page faults or allocator activity | `perf stat` for faults, allocation tracer, RTSan |
| System becomes unresponsive when the loop runs | A real-time thread spins at high priority on a shared core | Pin to isolated core, lower priority, keep RT throttling enabled, add sleep or yield points |
| Commands are processed late despite a fast loop | Delay in the DDS and executor path, not the loop | Trace publish-to-callback latency, check DDS thread priority, consider IPC or shared memory |
| Missing or stale data after load spikes | Queue overflow or QoS drops | Drop counters, queue depth, deadline events |
| Real-time settings work on the host but not in the container | Cgroup RT restrictions, missing capabilities | Test `chrt` inside the container, review runtime and cgroup configuration |
| Different results after a package upgrade | New middleware or kernel behavior | Re-run the full test procedure and compare histograms |

---

### Implementation Workflow

1. **Specify** timing requirements: period, deadline, tolerable jitter, and failure behavior for each loop.
2. **Select the platform**: a `PREEMPT_RT` kernel, hardware with predictable latency, and known firmware settings.
3. **Baseline** the platform with `cyclictest` and `hwlatdetect` under load.
4. **Architect** the two-domain split and define the interfaces (queues, atomics, watchdogs).
5. **Implement** the real-time thread with absolute timing, locked memory, and no allocation or blocking.
6. **Configure** per-thread priorities, CPU affinity, IRQ routing, and middleware thread settings.
7. **Analyze** schedulability on paper (utilization and response time) and include blocking and interrupt time.
8. **Verify** with in-loop histograms, tracing, allocation checks, and long-duration load tests.
9. **Add protection**: deadline monitoring, watchdogs, and a defined safe state.
10. **Codify** kernel parameters, `sysctl` values, limits, launch files, XML, and container settings in version control, and re-validate on every stack change.

**Conclusion**

Real-time programming with ROS 2 is a system-engineering discipline in which the application, the client library, the middleware, the operating system, and the hardware must all be bounded. The reliable pattern is to confine deterministic work to a dedicated, high-priority thread on an isolated core running a `PREEMPT_RT` kernel with locked memory, and to keep everything else (discovery, parameters, logging, large-message handling, planning) in non-real-time threads that communicate through bounded lock-free interfaces. `rclcpp` executors, DDS threads, and allocators were not designed for hard determinism, so each path that the loop touches must be inspected, configured, or kept off the real-time path. Timing claims are only meaningful when they are measured as worst cases under load for long durations on the target hardware, and safety-critical functions still require an independent, certified protection layer.

**Related Topics**

- `PREEMPT_RT` kernel build, configuration, and `SCHED_DEADLINE` scheduling
- Cache partitioning, CPU shielding, and NUMA effects on worst-case execution time
- `ros2_control` controller manager, hardware interfaces, and real-time-safe controller design
- `realtime_tools` utilities (`RealtimeBuffer`, `RealtimePublisher`) and lock-free data structures
- Executor design and response-time analysis (`StaticSingleThreadedExecutor`, `EventsExecutor`, callback groups)
- Intra-process communication, loaned messages, and shared-memory zero-copy transport
- Fast DDS and Cyclone DDS thread, history, and transport configuration
- `ros2_tracing`, LTTng, and `ftrace` for latency attribution
- Time-Sensitive Networking (TSN), PTP clock synchronization, and EtherCAT masters
- LLVM Real-time Sanitizer and static analysis for real-time safety
- Functional safety architecture for robots (watchdogs, safe states, certified controllers)
- Rust and other memory-safe languages for real-time ROS 2 components
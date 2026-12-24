## Real Time Design in ROS 2


### Overview

**Real-time design** is the discipline of building a system whose correctness depends on *when* a result is produced as well as on its value. ROS 2 is not a real-time operating system (RTOS) and is not real-time by default. It is a middleware and client library stack (`rclcpp`/`rclpy` → `rcl` → `rmw` → DDS or another transport) that *can* participate in a real-time system if the operating system, memory behavior, threading model, middleware configuration, and application code are all designed for bounded latency.

Real-time behavior is a **system property**, not a library feature. It is achieved by layering these measures:

1. **Platform**: a preemptible kernel (PREEMPT_RT), real-time scheduling policies, CPU isolation, memory locking, and power-management control.
2. **Architecture**: a strict partition between a small, deterministic real-time domain and everything else.
3. **Middleware**: executor, callback-group, QoS, message-type, and transport choices that bound or remove sources of delay.
4. **Application code**: no allocation, blocking, or unbounded work on the time-critical path.
5. **Verification**: measured worst-case latency under load, tracked as a regression metric.

**Key Points**

- Plan for a **hybrid architecture**: a periodic real-time thread (or pinned executor) for control, and conventional ROS 2 nodes and executors for everything else.
- The bounded quantity that matters is **worst-case** latency, not average latency. Always measure tail percentiles and the maximum.
- Standard ROS 2 publish, subscribe, logging, and parameter calls are **not** guaranteed real-time safe. Isolate them behind lock-free hand-offs.
- Python (`rclpy`) is not suitable for hard real-time paths because of garbage collection, the global interpreter lock, and dynamic allocation.
- Real-time scheduling is not functional safety. The open-source ROS 2 stack is not itself certified to functional-safety standards. Safety-relevant systems need independent watchdogs and hardware safe states.

### Real-Time Fundamentals

#### Classes of Real-Time Requirement

| Class | Consequence of a Missed Deadline | Typical Robotics Example | Design Stance |
| --- | --- | --- | --- |
| **Hard** | Failure of the system or a safety hazard | Joint-level servo loop, brake release, e-stop chain | Prove or bound worst-case timing; independent hardware fallback |
| **Firm** | Result becomes worthless but the system survives | Sensor fusion update, a skipped control tick | Drop the late result; count and alarm on misses |
| **Soft** | Quality degrades gracefully | Visualization, logging, high-level planning | Best effort, no strict bound |

#### Timing Metrics

For a periodic task with period $T$, activation (release) times $a_k$, and finish times $f_k$:

- **Response time**: $R_k = f_k - a_k$.
- **Deadline miss**: $R_k > D$, where $D$ is the relative deadline (commonly $D = T$).
- **Wake-up latency**: the difference between the intended release time and the actual start of execution.
- **Jitter**: the deviation of actual release times from the ideal grid:

$$J_k = a_k - (a_0 + kT)$$

- **Worst-case execution time (WCET)** $C$: the maximum computation time of the task body in isolation.
- **Deadline miss ratio**:

$$\rho = \frac{N_{miss}}{N_{total}}$$

- **Slack**: $D - R_{max}$, where $R_{max}$ is the maximum observed or analytically bounded response time.

#### Schedulability Basics

For $n$ independent periodic tasks on one core under preemptive fixed-priority scheduling with rate-monotonic priorities (shorter period, higher priority) and deadlines equal to periods, the Liu and Layland utilization bound is a sufficient test:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

As $n \to \infty$ the bound tends to $\ln 2 \approx 0.693$. Under preemptive earliest-deadline-first scheduling the test is $U \le 1$ for the same task model.

A tighter, exact test uses the **response-time recurrence** for task $i$ with blocking term $B_i$ and the set $hp(i)$ of higher-priority tasks:

$$R_i^{(m+1)} = C_i + B_i + \sum_{j \in hp(i)}\left\lceil \frac{R_i^{(m)}}{T_j}\right\rceil C_j$$

Iterate from $R_i^{(0)} = C_i$ until the value converges ($R_i$ is schedulable if it converges to a value $\le D_i$) or exceeds $D_i$.

These results apply to **preemptive OS threads** such as `SCHED_FIFO` pthreads. They do not directly apply to callbacks inside a ROS 2 executor, which run non-preemptively (see the executor section).

#### Sources of Non-Determinism

| Source | Mechanism | Mitigation |
| --- | --- | --- |
| Kernel preemption latency | Long non-preemptible kernel sections | PREEMPT_RT kernel |
| Scheduling interference | Other tasks, kernel threads, IRQ threads | RT priorities, CPU isolation, affinity |
| Page faults | Lazy mapping, swapping, heap growth | `mlockall`, pre-faulting, no swap |
| Heap allocation | `malloc` lock contention, `brk`/`mmap` syscalls, fragmentation | Pre-allocation, bounded containers, real-time allocators |
| Blocking synchronization | Mutex contention, priority inversion | Lock-free structures, priority-inheritance mutexes |
| Frequency scaling and C-states | Wake-up from deep idle takes microseconds to milliseconds | Performance governor, restrict C-states |
| Hardware and firmware | System management interrupts (SMIs), thermal throttling | Firmware tuning; detect with `hwlatdetect` |
| Cache and memory-bandwidth contention | Noisy neighbors on shared caches and memory controllers | Core isolation, cache partitioning (platform-dependent) |
| Middleware | DDS discovery, serialization, retransmission, internal threads | QoS tuning, shared memory, thread configuration |
| Executor | Wait-set rebuild, non-preemptive callbacks, ordering rules | Dedicated executors, short callbacks |
| Logging and I/O | File and console I/O, string formatting | Defer to non-RT thread |

### Reference Architecture

The recommended structure keeps the real-time domain small and self-contained. Everything that uses unbounded or blocking ROS 2 facilities lives in a non-real-time domain. The two domains exchange data through lock-free buffers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 480" font-family="sans-serif" font-size="13" role="img">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Real-Time / Non-Real-Time Partition (svg_diagram)</text>
<rect x="20" y="50" width="290" height="300" rx="12" fill="#4c8bf5" fill-opacity="0.10" stroke="currentColor" stroke-width="1.5" />
<text x="165" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">Non-RT Domain (SCHED_OTHER)</text>
<rect x="40" y="90" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="165" y="115" text-anchor="middle" fill="currentColor">Executor: subs, services, timers</text>
<rect x="40" y="150" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="165" y="175" text-anchor="middle" fill="currentColor">Parameters, logging, diagnostics</text>
<rect x="40" y="210" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="165" y="235" text-anchor="middle" fill="currentColor">DDS / RMW threads, discovery</text>
<rect x="40" y="270" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="165" y="295" text-anchor="middle" fill="currentColor">Planners, perception, UI nodes</text>
<rect x="335" y="130" width="110" height="140" rx="10" fill="#f5a623" fill-opacity="0.18" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="158" text-anchor="middle" font-weight="bold" fill="currentColor">Lock-free</text>
<text x="390" y="176" text-anchor="middle" font-weight="bold" fill="currentColor">boundary</text>
<text x="390" y="204" text-anchor="middle" font-size="12" fill="currentColor">SPSC queues</text>
<text x="390" y="222" text-anchor="middle" font-size="12" fill="currentColor">RT buffers</text>
<text x="390" y="240" text-anchor="middle" font-size="12" fill="currentColor">atomics</text>
<rect x="470" y="50" width="290" height="300" rx="12" fill="#30a46c" fill-opacity="0.10" stroke="currentColor" stroke-width="1.5" />
<text x="615" y="72" text-anchor="middle" font-weight="bold" fill="currentColor">RT Domain (SCHED_FIFO, isolated core)</text>
<rect x="490" y="90" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="615" y="115" text-anchor="middle" fill="currentColor">Periodic wake-up (absolute time)</text>
<rect x="490" y="150" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="615" y="175" text-anchor="middle" fill="currentColor">Read inputs</text>
<rect x="490" y="210" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="615" y="235" text-anchor="middle" fill="currentColor">Control law (bounded, no alloc)</text>
<rect x="490" y="270" width="250" height="40" rx="8" fill="none" stroke="currentColor" />
<text x="615" y="295" text-anchor="middle" fill="currentColor">Write outputs</text>
<line x1="310" y1="185" x2="335" y2="185" stroke="currentColor" stroke-width="1.5" marker-end="url(#rtarr)" />
<line x1="335" y1="215" x2="310" y2="215" stroke="currentColor" stroke-width="1.5" marker-end="url(#rtarr)" />
<line x1="445" y1="185" x2="470" y2="185" stroke="currentColor" stroke-width="1.5" marker-end="url(#rtarr)" />
<line x1="470" y1="215" x2="445" y2="215" stroke="currentColor" stroke-width="1.5" marker-end="url(#rtarr)" />
<line x1="590" y1="350" x2="590" y2="390" stroke="currentColor" stroke-width="1.5" marker-end="url(#rtarr)" />
<line x1="640" y1="390" x2="640" y2="350" stroke="currentColor" stroke-width="1.5" marker-end="url(#rtarr)" />
<rect x="470" y="390" width="290" height="50" rx="10" fill="#8e8e93" fill-opacity="0.2" stroke="currentColor" stroke-width="1.5" />
<text x="615" y="420" text-anchor="middle" fill="currentColor">Sensors / actuators (EtherCAT, CAN, PWM)</text>
<text x="165" y="400" text-anchor="middle" font-size="12" fill="currentColor">Rule: no allocation, blocking calls,</text>
<text x="165" y="418" text-anchor="middle" font-size="12" fill="currentColor">or logging inside the RT domain</text>
</svg>

**Design rules derived from the partition**

- The real-time loop owns its data. It never waits on the non-real-time domain.
- Cross-domain data flows through bounded, wait-free or lock-free structures where a full queue means *drop or overwrite*, never *block*.
- ROS 2 communication (topics, services, parameters) is handled entirely by non-real-time threads that translate between ROS messages and plain fixed-size structs.
- The real-time thread is the only writer of actuator outputs, and it must have a defined behavior when inputs stop arriving (hold, decay to zero, or enter a safe state).

### Platform Configuration

#### Real-Time Kernel

The `PREEMPT_RT` patch set makes most of the kernel preemptible. Spinlocks become sleeping priority-inheriting locks, and hardware interrupt handlers run as schedulable kernel threads. `PREEMPT_RT` was merged into the mainline Linux kernel in version 6.12, so recent mainline kernels can be built with the option enabled. Distribution packaging varies. For example, Ubuntu offers a real-time kernel through Ubuntu Pro (`pro enable realtime-kernel`), and other distributions provide real-time kernel packages or require a custom kernel build. Availability depends on the distribution and release.

Verify the running kernel:

```bash
uname -v                       # should contain "PREEMPT_RT"
cat /sys/kernel/realtime       # prints 1 on a PREEMPT_RT kernel
cat /proc/cmdline              # confirm boot parameters took effect
```

#### Scheduling Policies

| Policy | Class | Behavior | Use |
| --- | --- | --- | --- |
| `SCHED_OTHER` | Time-sharing (CFS/EEVDF) | Fair share, no latency guarantee | Default for non-RT threads |
| `SCHED_BATCH` / `SCHED_IDLE` | Time-sharing | Throughput-oriented / lowest priority | Background work |
| `SCHED_FIFO` | Real-time | Priorities 1 to 99; runs until it blocks, yields, or is preempted by a higher priority | Main choice for control loops |
| `SCHED_RR` | Real-time | Like FIFO with a time slice among equal priorities | Rarely needed for single-threaded loops |
| `SCHED_DEADLINE` | Real-time | Earliest-deadline-first with runtime, deadline, and period parameters and admission control | Advanced; needs care with CPU affinity and cgroups |

Practical notes:

- On `PREEMPT_RT`, interrupt handlers run as kernel threads with real-time priorities (default 50 for most). A control thread that must not be preempted by network or fieldbus interrupt threads needs a priority chosen *relative to* those threads. [Inference] A common starting point is to place critical IRQ threads (for example the fieldbus NIC) above the control thread, but the correct ordering is design-dependent and must be validated by measurement.
- The kernel throttles real-time tasks via `kernel.sched_rt_runtime_us` (default 950000 per `kernel.sched_rt_period_us` of 1000000). A runaway `SCHED_FIFO` thread therefore leaves 5 percent of CPU time for other tasks. Setting the runtime to `-1` removes the safety net and can lock up the machine if a real-time thread spins.
- Never run unbounded busy loops at real-time priority on a core that also serves the kernel or SSH.

Grant real-time privileges to a non-root group:

```bash
sudo groupadd realtime
sudo usermod -aG realtime "$USER"
```

```text
# /etc/security/limits.d/99-realtime.conf
@realtime soft rtprio    99
@realtime hard rtprio    99
@realtime soft memlock   unlimited
@realtime hard memlock   unlimited
```

Log out and back in for the group and limits to take effect.

#### CPU Isolation and Interrupt Steering

Dedicate cores to the real-time domain and steer everything else away from them.

```text
# /etc/default/grub (illustrative; parameter support varies by kernel version)
GRUB_CMDLINE_LINUX_DEFAULT="quiet isolcpus=managed_irq,domain,2-3 nohz_full=2-3 rcu_nocbs=2-3 irqaffinity=0-1"
```

| Parameter | Effect |
| --- | --- |
| `isolcpus=...` | Removes cores from the general scheduler domains; only explicitly pinned tasks run there |
| `nohz_full=...` | Suppresses the periodic scheduler tick on cores running a single task |
| `rcu_nocbs=...` | Offloads RCU callback processing from the listed cores |
| `irqaffinity=...` | Default CPU set for hardware interrupts |

Further steps:

- Stop `irqbalance`, and pin device interrupts explicitly via `/proc/irq/<n>/smp_affinity_list`.
- Disable simultaneous multithreading (SMT) on isolated cores, or at least keep the sibling thread idle, because sibling threads share execution units and caches.
- Prefer cgroup `cpuset` or systemd `CPUAffinity=` for runtime pinning where reboots are undesirable.
- Keep non-RT ROS 2 processes, the DDS discovery traffic handlers, and logging on the housekeeping cores.

#### Power Management

Deep idle states and frequency scaling introduce wake-up delays that appear as jitter.

```bash
sudo cpupower frequency-set -g performance
# Constrain C-state exit latency for the lifetime of a process that holds the fd open:
#   open /dev/cpu_dma_latency, write a 32-bit 0, keep the file descriptor open.
```

Platform-specific kernel parameters such as `processor.max_cstate` and `intel_idle.max_cstate` can also bound idle-state depth. Firmware settings (turbo, package C-states, SMI sources) should be reviewed with the hardware vendor, and the effect confirmed with `hwlatdetect` and `cyclictest`.

#### Memory Locking and Heap Behavior

Page faults are a major latency source. The standard recipe has four parts:

1. Lock all current and future pages with `mlockall(MCL_CURRENT | MCL_FUTURE)`.
2. Disable heap trimming and `mmap`-based allocation so freed memory stays resident (`M_TRIM_THRESHOLD`, `M_MMAP_MAX`).
3. Pre-fault the heap and the real-time thread's stack.
4. Avoid swap on the target.

**Example**

```cpp
#include <alloca.h>
#include <malloc.h>
#include <sys/mman.h>

#include <cstdlib>
#include <cstring>

bool lock_and_prefault(std::size_t heap_bytes)
{
  if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
    return false;                    // typically a missing memlock limit
  }
  mallopt(M_MMAP_MAX, 0);            // never serve allocations via mmap
  mallopt(M_TRIM_THRESHOLD, -1);     // never return heap memory to the OS

  // Touch every page of a large block, then free it. With trimming
  // disabled the pages remain resident and locked for later reuse.
  void * block = std::malloc(heap_bytes);
  if (block == nullptr) {
    return false;
  }
  std::memset(block, 0, heap_bytes);
  std::free(block);
  return true;
}

// Call at the start of the real-time thread, before the loop begins.
void prefault_stack(std::size_t bytes)
{
  volatile unsigned char * p = static_cast<volatile unsigned char *>(alloca(bytes));
  for (std::size_t i = 0; i < bytes; i += 4096) {
    p[i] = 0;
  }
}
```

> Heap-tuning behavior depends on the C library and its version. The reliable fix is to **not allocate at all** in the real-time thread. Heap prefaulting only protects incidental allocations made elsewhere.

#### Configuring a Real-Time Thread

```cpp
#include <pthread.h>
#include <sched.h>

bool set_thread_fifo(pthread_t thread, int priority, int cpu)
{
  sched_param param{};
  param.sched_priority = priority;
  if (pthread_setschedparam(thread, SCHED_FIFO, &param) != 0) {
    return false;
  }
  cpu_set_t set;
  CPU_ZERO(&set);
  CPU_SET(cpu, &set);
  return pthread_setaffinity_np(thread, sizeof(set), &set) == 0;
}
```

Use `CLOCK_MONOTONIC` with **absolute** sleeps (`clock_nanosleep(..., TIMER_ABSTIME, ...)`) for periodic loops. Relative sleeps accumulate drift because every iteration's execution time is added to the period, and wall-clock time (`CLOCK_REALTIME`) can jump when the time is adjusted.

### Dissecting the ROS 2 Software Stack

| Layer | Component | Real-Time Concerns |
| --- | --- | --- |
| Application | User callbacks | Allocation, blocking, logging, unbounded work |
| Client library | `rclcpp` executors, publishers, subscriptions, parameters | Wait-set handling, message ownership and copying, allocation behavior varies by version |
| Client library | `rclpy` | Garbage collection, GIL, dynamic typing; not suitable for hard real-time |
| Abstraction | `rcl` / `rmw` | Thin; depends on the underlying implementation |
| Middleware | DDS vendor (Fast DDS, Cyclone DDS, Connext) or Zenoh-based RMW | Internal threads, discovery, serialization, retransmission, flow control |
| Transport | UDP, shared memory, TSN-capable Ethernet | Kernel network stack latency, interrupt coalescing, congestion |

#### Operation Safety on the Real-Time Path

The classification below is conservative. "Unsafe" means *not guaranteed bounded*, and actual behavior may vary by distribution, RMW, and message type.

| Operation | Safe in RT Loop? | Reason and Alternative |
| --- | --- | --- |
| `new`, `malloc`, `std::vector::push_back` growth, `std::string` concatenation | No | Allocator locks and syscalls; pre-allocate and use fixed capacity |
| Throwing or catching exceptions | No | Allocation and unwinding cost; return error codes |
| `RCLCPP_INFO` and other logging macros | No | String formatting and I/O; push a fixed-size record to a queue |
| `std::mutex::lock` | Avoid | Unbounded blocking and priority inversion; use `try_lock`, atomics, or priority-inheritance mutexes |
| Standard `publisher->publish(...)` | Not guaranteed | Serialization, middleware locks, possible blocking; hand off to a non-RT thread |
| `get_parameter` and `set_parameter` | No | Locks and allocation; cache values in `on_configure` |
| Service and action client calls | No | Network round trips |
| Condition variable wait | No | Blocks; use periodic polling of lock-free state |
| File and console I/O | No | Unbounded device latency |
| Atomic operations on lock-free types | Yes | Check `std::atomic<T>::is_lock_free()` for the target |
| Fixed-size array and struct copies | Yes | Bounded by size |
| `clock_gettime(CLOCK_MONOTONIC)` | Yes | Served via the vDSO on Linux |
| Floating-point math, bounded loops | Yes | Avoid denormals if timing-critical; bound all loop counts |

### Executors and Callback Groups

An **executor** waits for ready entities (timers, subscriptions, services, clients, actions) and runs their callbacks. A **callback group** controls which callbacks may run concurrently: a `MutuallyExclusive` group never runs two of its callbacks at once, and a `Reentrant` group allows parallel execution.

| Executor | Threading | Real-Time Characteristics |
| --- | --- | --- |
| `SingleThreadedExecutor` | One thread; callbacks run sequentially | Simplest to reason about. Callbacks are non-preemptive with respect to each other. |
| `MultiThreadedExecutor` | Thread pool; concurrency governed by callback groups | Internal pool threads are created by the executor, so per-thread scheduling policy is harder to control. Internal locking adds contention. |
| `StaticSingleThreadedExecutor` | One thread; wait set built once | Lower per-iteration overhead; limited support for adding or removing entities after spinning begins. Availability and status are version-dependent. |
| `EventsExecutor` | Event-driven; no wait-set polling | Designed for lower overhead and latency. [Inference] Gains depend on workload and distribution; it has been available under an experimental namespace in recent releases. Verify availability for the distribution in use. |

#### Dispatch Semantics and Latency Bounds

The default executors do **not** offer user-assigned callback priorities. Dispatch order is determined by entity type (commonly timers first, then subscriptions, services, clients, and waitables) and by internal ordering. Details have changed across distributions, so verify the behavior for the version deployed.

Because callbacks run to completion, a callback that becomes ready just after another begins must wait for it. For a single-threaded executor with $n$ callbacks, where each entity contributes at most one pending instance per processing round, a conservative response-time bound for callback $i$ is:

$$R_i \le 2\sum_{j=1}^{n} C_j$$

The factor of two reflects waiting for one in-progress round and then for one's own round. [Inference] This is a simplified bound. It ignores queued backlog (a subscription with queue depth greater than 1 can have several pending messages), executor overhead, and middleware delay, so use it as an order-of-magnitude design guide and validate by measurement. Published response-time analyses of ROS 2 executors (for example, work by Casini et al. on processing chains) model polling points and ordering rules in more detail.

For a processing chain of $m$ callbacks across one or more executors, the end-to-end latency bound is approximately:

$$L \le \sum_{k=1}^{m}\left(R_k + \delta_k\right)$$

where $\delta_k$ is the transport delay between stage $k$ and stage $k+1$. If a stage is time-triggered and samples the previous stage's output, add up to one sampling period $T_k$ of waiting (data age) for that stage.

#### Pinning Time-Critical Callbacks to a Dedicated Executor

Move critical callbacks into their own callback group, give that group its own executor, and run the executor on a real-time thread. Keep the node's default executor for non-critical work.

**Example**

```cpp
#include <thread>

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/float64.hpp"

using namespace std::chrono_literals;

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<rclcpp::Node>("rt_split");

  // 'false': do not auto-add this group to the executor that spins the node.
  auto rt_group = node->create_callback_group(
    rclcpp::CallbackGroupType::MutuallyExclusive, false);

  rclcpp::SubscriptionOptions rt_opts;
  rt_opts.callback_group = rt_group;

  auto sub = node->create_subscription<std_msgs::msg::Float64>(
    "setpoint", rclcpp::QoS(1).best_effort(),
    [](std_msgs::msg::Float64::ConstSharedPtr) { /* short, allocation-free work */ },
    rt_opts);

  auto timer = node->create_wall_timer(1ms, []() { /* periodic work */ }, rt_group);

  rclcpp::executors::SingleThreadedExecutor rt_exec;
  rt_exec.add_callback_group(rt_group, node->get_node_base_interface());

  std::thread rt_thread([&]() {
    set_thread_fifo(pthread_self(), 80, 2);   // helper defined in the platform section
    prefault_stack(256 * 1024);
    rt_exec.spin();
  });

  rclcpp::executors::SingleThreadedExecutor main_exec;   // non-critical callbacks
  main_exec.add_node(node);
  main_exec.spin();

  rt_exec.cancel();
  rt_thread.join();
  rclcpp::shutdown();
  return 0;
}
```

> Executor-driven timers (`create_wall_timer`) are suitable for firm or soft timing. For hard deadlines at kilohertz rates, prefer a dedicated thread with `clock_nanosleep`, because executor wake-up, wait-set handling, and callback ordering add variable delay.

#### Middleware Thread Configuration

DDS libraries create their own threads (receive, discovery, timed events). The ROS 2 executor does not control their scheduling. Configure them through vendor settings and place them on housekeeping cores or at suitable priorities.

```xml
<!-- Cyclone DDS (illustrative); load via the CYCLONEDDS_URI environment variable -->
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

> Element names, thread names, and supported attributes differ between vendors and versions. Fast DDS exposes thread settings (scheduling policy, priority, affinity, stack size) through its XML profiles in recent releases, and Connext uses QoS-based thread settings. Verify against the vendor documentation for the installed version.

### Message and Memory Design

#### Fixed-Size Message Types

Messages containing unbounded `string` or unbounded sequences (`float64[]`) force dynamic allocation on construction, copy, and deserialization. For real-time paths, design interfaces with fixed or bounded fields.

```text
# JointCommand.msg  (fixed-size: a "plain" type)
builtin_interfaces/Time stamp
float64[6] position
float64[6] velocity
float64[6] effort
uint32 sequence
```

```text
# Bounded alternatives when variable length is unavoidable
string<=64 frame_id
float64[<=32] samples
```

In C++, bounded sequences map to a bounded vector type, which still avoids unbounded growth. Fixed-size ("plain") types are also a prerequisite for zero-copy transport.

#### Intra-Process Communication

When publisher and subscriber live in the same process (typically through **component composition**, where multiple nodes are loaded into one container process), intra-process communication can pass `std::unique_ptr` messages without serialization.

```cpp
auto options = rclcpp::NodeOptions().use_intra_process_comms(true);
auto node = std::make_shared<MyNode>(options);

// Publishing a unique_ptr transfers ownership with no copy when there is a single subscriber.
auto msg = std::make_unique<std_msgs::msg::Float64>();
msg->data = 1.0;
pub->publish(std::move(msg));
```

Intra-process behavior (copies when multiple subscribers exist, QoS restrictions, allocation inside the manager) varies across distributions. Measure it rather than assuming zero allocation.

#### Loaned Messages and Zero-Copy Transport

Some RMW implementations can lend a message buffer owned by the middleware (often in shared memory) so that publishing avoids serialization and copying. This requires plain, fixed-size message types and support from the RMW and transport.

```cpp
if (pub->can_loan_messages()) {
  auto loaned = pub->borrow_loaned_message();
  loaned.get().position[0] = 0.5;
  pub->publish(std::move(loaned));
} else {
  // Fall back to a normal message.
}
```

| Capability | Requirement |
| --- | --- |
| Loaned messages | Plain message type and RMW support (`can_loan_messages()` returns true) |
| Shared-memory transport | RMW-specific configuration and runtime support |
| Cross-process zero-copy | Both ends on the same host with compatible QoS |

[Inference] Cyclone DDS (through iceoryx), Fast DDS (through data sharing), and some other RMW implementations support variants of this. Capability and configuration differ by vendor and version.

#### Real-Time Allocators

`rclcpp` supports custom allocators for publishers, subscriptions, and executor memory strategies. A real-time allocator such as TLSF (two-level segregated fit) provides bounded-time allocation from a pre-reserved pool. The memory-strategy API and the amount of internal allocation have changed across distributions, so confirm the API surface for the release in use. Allocator support reduces allocation cost but does not remove the rule that the real-time loop itself should not allocate.

### Lock-Free Data Exchange

#### Single-Producer Single-Consumer Ring Buffer

An SPSC queue is the workhorse of the real-time boundary. Neither side ever blocks, and a full queue results in a dropped item rather than a wait.

**Example**

```cpp
#include <atomic>
#include <cstddef>

// Capacity is N - 1 elements. N must be a power of two.
// T should be cheap to copy and must not allocate when copied.
template<typename T, std::size_t N>
class SpscQueue
{
  static_assert((N & (N - 1)) == 0, "N must be a power of two");

public:
  bool push(const T & value)                       // producer only
  {
    const std::size_t head = head_.load(std::memory_order_relaxed);
    const std::size_t next = (head + 1) & (N - 1);
    if (next == tail_.load(std::memory_order_acquire)) {
      return false;                                // full: drop
    }
    buf_[head] = value;
    head_.store(next, std::memory_order_release);  // publish the element
    return true;
  }

  bool pop(T & out)                                // consumer only
  {
    const std::size_t tail = tail_.load(std::memory_order_relaxed);
    if (tail == head_.load(std::memory_order_acquire)) {
      return false;                                // empty
    }
    out = buf_[tail];
    tail_.store((tail + 1) & (N - 1), std::memory_order_release);
    return true;
  }

private:
  alignas(64) std::atomic<std::size_t> head_{0};   // separate cache lines avoid false sharing
  alignas(64) std::atomic<std::size_t> tail_{0};
  T buf_[N];
};
```

The release store on one index pairs with the acquire load on the other, which guarantees the consumer observes the element contents written before the index update.

#### Other Hand-Off Patterns

| Pattern | Semantics | Use |
| --- | --- | --- |
| SPSC queue | Ordered stream, bounded, drops when full | Commands, status events, log records |
| Latest-value buffer (double or triple buffer) | Consumer always reads the newest complete value | Setpoints, parameters, calibration |
| Seqlock | Writer never blocks; readers retry if they overlapped a write | Small shared structs read by RT code |
| `realtime_tools::RealtimeBuffer` | Latest-value exchange with try-lock semantics on the RT side | Controller commands in `ros2_control`-style code |
| `realtime_tools::RealtimePublisher` | Wraps a publisher; RT side fills a message with a non-blocking attempt, a helper thread publishes | Status output from RT code |

The `realtime_tools` package API has evolved. Older releases expose `trylock()` and `unlockAndPublish()`, and newer ones add `try_publish()` and thread-safe box types. Check the installed version before relying on a specific signature.

#### Priority Inversion

**Priority inversion** occurs when a high-priority thread waits for a lock held by a low-priority thread that is itself preempted by a medium-priority thread, so the high-priority thread is effectively delayed by unrelated work. The remedy is **priority inheritance**: the lock holder temporarily runs at the priority of its highest-priority waiter.

```cpp
#include <pthread.h>

pthread_mutex_t m;
pthread_mutexattr_t attr;
pthread_mutexattr_init(&attr);
pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
pthread_mutex_init(&m, &attr);
```

`std::mutex` does not guarantee priority inheritance. Prefer lock-free structures at the real-time boundary. Where a lock is unavoidable, use a priority-inheritance mutex with a short, bounded critical section, and use `try_lock` on the real-time side.

### Complete Example: Lifecycle-Managed Real-Time Controller

A **lifecycle managed node** is a ROS 2 node with a standardized state machine (`Unconfigured`, `Inactive`, `Active`, `Finalized`) driven by transition callbacks (`on_configure`, `on_activate`, `on_deactivate`, `on_cleanup`, `on_shutdown`). The pattern maps naturally to real-time setup: resource acquisition and validation happen in `on_configure`, thread start in `on_activate`, and thread join in `on_deactivate`.

The example runs a 1 kHz loop in a dedicated `SCHED_FIFO` thread. ROS communication stays on the executor thread, and two SPSC queues connect the domains.

**Example**

Interface definitions (package `my_interfaces`):

```text
# msg/JointCommand.msg
float64[6] position
```

```text
# msg/LoopStatus.msg
uint64 cycle
int64 max_jitter_ns
uint32 overruns
```

Node implementation:

```cpp
// rt_control_node.cpp
#include <alloca.h>
#include <malloc.h>
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <time.h>

#include <array>
#include <atomic>
#include <cerrno>
#include <chrono>
#include <cstdint>
#include <future>
#include <memory>
#include <thread>

#include "my_interfaces/msg/joint_command.hpp"
#include "my_interfaces/msg/loop_status.hpp"
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_lifecycle/lifecycle_node.hpp"
#include "spsc_queue.hpp"   // SpscQueue<T, N>, the ring buffer from the lock-free section

using namespace std::chrono_literals;
using CallbackReturn =
  rclcpp_lifecycle::node_interfaces::LifecycleNodeInterface::CallbackReturn;

struct Cmd {std::array<double, 6> q{};};
struct Status {uint64_t cycle{0}; int64_t max_jitter_ns{0}; uint32_t overruns{0};};

static inline void add_ns(timespec & t, int64_t ns)
{
  t.tv_nsec += ns;
  while (t.tv_nsec >= 1000000000L) {t.tv_nsec -= 1000000000L; ++t.tv_sec;}
}

static inline int64_t diff_ns(const timespec & a, const timespec & b)
{
  return (a.tv_sec - b.tv_sec) * 1000000000LL + (a.tv_nsec - b.tv_nsec);
}

class RtControlNode : public rclcpp_lifecycle::LifecycleNode
{
public:
  RtControlNode()
  : LifecycleNode("rt_control")
  {
    declare_parameter<int>("period_us", 1000);
    declare_parameter<int>("rt_priority", 80);
    declare_parameter<int>("cpu_core", 2);
  }

  ~RtControlNode() override {stop_rt_thread();}

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    period_ns_ = static_cast<int64_t>(get_parameter("period_us").as_int()) * 1000;
    rt_priority_ = static_cast<int>(get_parameter("rt_priority").as_int());
    cpu_core_ = static_cast<int>(get_parameter("cpu_core").as_int());
    if (period_ns_ <= 0 || rt_priority_ < 1 || rt_priority_ > 99 || cpu_core_ < 0) {
      RCLCPP_ERROR(get_logger(), "Invalid parameters");
      return CallbackReturn::FAILURE;            // return to Unconfigured; caller may retry
    }
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
      RCLCPP_ERROR(get_logger(), "mlockall failed; check the memlock limit");
      return CallbackReturn::FAILURE;
    }
    mallopt(M_MMAP_MAX, 0);
    mallopt(M_TRIM_THRESHOLD, -1);

    non_rt_group_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
    rclcpp::SubscriptionOptions sub_opts;
    sub_opts.callback_group = non_rt_group_;

    cmd_sub_ = create_subscription<my_interfaces::msg::JointCommand>(
      "joint_command", rclcpp::QoS(1).best_effort(),
      [this](my_interfaces::msg::JointCommand::ConstSharedPtr msg) {
        Cmd c;
        for (std::size_t i = 0; i < 6; ++i) {c.q[i] = msg->position[i];}
        cmd_q_.push(c);                           // drop when full; never block
      },
      sub_opts);

    status_pub_ = create_publisher<my_interfaces::msg::LoopStatus>("loop_status", 10);
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State & state) override
  {
    LifecycleNode::on_activate(state);            // activates the lifecycle publisher

    run_.store(true, std::memory_order_release);
    std::promise<bool> ready;
    auto ready_future = ready.get_future();
    rt_thread_ = std::thread(&RtControlNode::rt_loop, this, std::move(ready));

    if (ready_future.wait_for(2s) != std::future_status::ready || !ready_future.get()) {
      RCLCPP_ERROR(get_logger(), "Real-time thread setup failed");
      stop_rt_thread();
      return CallbackReturn::FAILURE;             // remain Inactive
    }

    status_timer_ = create_wall_timer(100ms, [this]() {
        Status s;
        while (status_q_.pop(s)) {
          my_interfaces::msg::LoopStatus m;
          m.cycle = s.cycle;
          m.max_jitter_ns = s.max_jitter_ns;
          m.overruns = s.overruns;
          status_pub_->publish(m);
        }
      }, non_rt_group_);
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State & state) override
  {
    stop_rt_thread();                             // bounded: loop wakes at least once per period
    status_timer_.reset();
    return LifecycleNode::on_deactivate(state);
  }

  CallbackReturn on_cleanup(const rclcpp_lifecycle::State &) override
  {
    cmd_sub_.reset();
    status_pub_.reset();
    munlockall();
    return CallbackReturn::SUCCESS;
  }

private:
  void stop_rt_thread()
  {
    run_.store(false, std::memory_order_release);
    if (rt_thread_.joinable()) {rt_thread_.join();}
  }

  void rt_loop(std::promise<bool> ready)
  {
    sched_param sp{};
    sp.sched_priority = rt_priority_;
    cpu_set_t cpus;
    CPU_ZERO(&cpus);
    CPU_SET(cpu_core_, &cpus);
    if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp) != 0 ||
      pthread_setaffinity_np(pthread_self(), sizeof(cpus), &cpus) != 0)
    {
      ready.set_value(false);
      return;
    }
    volatile unsigned char * stack =
      static_cast<volatile unsigned char *>(alloca(256 * 1024));
    for (std::size_t i = 0; i < 256 * 1024; i += 4096) {stack[i] = 0;}   // prefault stack
    ready.set_value(true);

    Cmd latest{}, c;
    Status st;
    timespec next{}, now{};
    clock_gettime(CLOCK_MONOTONIC, &next);

    while (run_.load(std::memory_order_acquire)) {
      add_ns(next, period_ns_);
      while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr) == EINTR) {}
      clock_gettime(CLOCK_MONOTONIC, &now);

      const int64_t wake_latency = diff_ns(now, next);
      if (wake_latency > st.max_jitter_ns) {st.max_jitter_ns = wake_latency;}
      if (wake_latency > period_ns_) {          // missed at least one full period
        ++st.overruns;
        next = now;                             // resynchronize instead of bursting
      }

      while (cmd_q_.pop(c)) {latest = c;}       // keep only the newest command
      // read_inputs();  compute(latest);  write_outputs();   // bounded, allocation-free

      if ((++st.cycle % 100) == 0) {
        status_q_.push(st);                     // best effort hand-off to non-RT side
        st.max_jitter_ns = 0;
      }
    }
  }

  int64_t period_ns_{1000000};
  int rt_priority_{80};
  int cpu_core_{2};
  std::atomic<bool> run_{false};
  std::thread rt_thread_;
  SpscQueue<Cmd, 64> cmd_q_;
  SpscQueue<Status, 16> status_q_;

  rclcpp::CallbackGroup::SharedPtr non_rt_group_;
  rclcpp::Subscription<my_interfaces::msg::JointCommand>::SharedPtr cmd_sub_;
  rclcpp_lifecycle::LifecyclePublisher<my_interfaces::msg::LoopStatus>::SharedPtr status_pub_;
  rclcpp::TimerBase::SharedPtr status_timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<RtControlNode>();
  rclcpp::executors::SingleThreadedExecutor exec;
  exec.add_node(node->get_node_base_interface());
  exec.spin();
  rclcpp::shutdown();
  return 0;
}
```

Bring-up:

```bash
ros2 run my_robot_rt rt_control --ros-args -p cpu_core:=2 -p rt_priority:=80
ros2 lifecycle set /rt_control configure
ros2 lifecycle set /rt_control activate
ros2 topic echo /loop_status
```

**Output** (representative; values depend on hardware and load)

```text
cycle: 100
max_jitter_ns: 18400
overruns: 0
---
cycle: 200
max_jitter_ns: 21100
overruns: 0
---
```

The control cycle and its interaction with the non-real-time side:

```mermaid
sequenceDiagram
    participant EX as Non-RT executor
    participant CQ as Command queue (SPSC)
    participant RT as RT thread (SCHED_FIFO)
    participant HW as Hardware I/O
    participant SQ as Status queue (SPSC)
    EX->>CQ: push(command) from subscription callback
    loop every period T (absolute clock_nanosleep)
        RT->>RT: wake, measure wake-up latency
        RT->>CQ: pop newest command (non-blocking)
        RT->>HW: read inputs
        RT->>RT: compute control law (bounded)
        RT->>HW: write outputs
        RT->>SQ: push(status) every N cycles
    end
    EX->>SQ: pop(status) from timer callback
    EX->>EX: publish loop_status topic
```

**Key Points**

- Every blocking or allocating operation (parameter reads, publisher creation, memory locking) occurs in `on_configure`. The RT thread starts only in `on_activate` and is verified through a hand-shake before the node reports `Active`.
- A failed real-time setup returns `FAILURE`, so the node stays `Inactive` and an orchestrator can retry or alert.
- Subscriptions are not gated automatically by the lifecycle state. The RT loop drains stale commands, and the queue drops excess items.
- The loop resynchronizes after an overrun rather than running back-to-back catch-up iterations.

### QoS and Middleware Selection

#### QoS for Deterministic Behavior

| Policy | Real-Time Guidance |
| --- | --- |
| Reliability | `reliable` can add retransmission delay that appears as latency spikes under loss. For high-rate streams, `best_effort` with a newest-wins policy is often preferable. For critical commands, `reliable` with bounded behavior must be tested under packet loss. |
| History and depth | `keep_last` with depth 1 for control streams so stale data is never processed. Larger depths create backlog. |
| Durability | `volatile` for streams. `transient_local` retains samples and is better suited to configuration-like data. |
| Deadline | Enables detection of missed update periods through event callbacks. |
| Lifespan | Discards samples older than a threshold. |
| Liveliness | Detects a silent publisher (crashed or hung). |

**Example**

```cpp
rclcpp::QoS qos(1);
qos.best_effort().deadline(rclcpp::Duration(std::chrono::milliseconds(5)));

rclcpp::SubscriptionOptions opts;
opts.event_callbacks.deadline_callback =
  [](rclcpp::QOSDeadlineRequestedInfo & info) {
    // Runs on an executor thread: count the event or raise a flag, then return quickly.
    (void)info;
  };

auto sub = node->create_subscription<std_msgs::msg::Float64>(
  "setpoint", qos, [](std_msgs::msg::Float64::ConstSharedPtr) {}, opts);
```

Whether the middleware actually enforces and reports deadline events depends on the RMW implementation.

#### Discovery and Network Behavior

- Restrict discovery to what the deployment needs, for example `ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST` or explicit peer lists via `ROS_STATIC_PEERS` in distributions that support them. Discovery traffic and many-node participant matching can cause bursts of middleware activity.
- Separate the control network from general traffic, and consider time-aware networking (TSN) features and PTP time synchronization for distributed control. [Inference] Network-induced jitter is frequently the dominant term in distributed loops, so measure it end to end.
- Tune NIC interrupt coalescing (`ethtool -C`) for latency, and pin NIC interrupts to housekeeping cores or deliberate real-time cores.

#### RMW Implementation Considerations

| Aspect | What to Evaluate |
| --- | --- |
| Shared memory and loaned messages | Support, configuration, and message-type restrictions |
| Internal thread model | Number, priorities, and configurability of middleware threads |
| Allocation behavior | Allocation during publish and take in steady state |
| Latency under load | Tail latency under CPU and network stress |
| Discovery scalability | Behavior as the participant count grows |

No RMW implementation is universally best. Compare candidates with the same message types, QoS, and load on the target hardware.

### Reference Pattern: ros2_control

The `ros2_control` framework applies these principles in a widely used form:

- A `controller_manager` runs a periodic **real-time update loop** with a cycle of `read()` (hardware state), `update()` (controllers), and `write()` (hardware commands).
- **Controllers** are lifecycle nodes, and **hardware components** (system, sensor, actuator) implement lifecycle-style callbacks. Device communication is typically established when the component is configured, and actuator power is enabled when it is activated.
- Controllers receive external commands through non-real-time subscriptions that write into real-time buffers read inside `update()`. Controller status is published through real-time-safe publisher wrappers.
- The loop's rate, thread priority, and CPU affinity are configurable through controller manager parameters, with names and defaults that vary by version.

This is an application of the hybrid architecture: a deterministic loop owned by the framework, with ROS 2 communication kept off the critical path.

### Measurement and Validation

Real-time claims require evidence collected on the target hardware, under realistic load, over long durations.

| Tool | Measures |
| --- | --- |
| `cyclictest` (rt-tests) | Wake-up latency of real-time threads; the baseline for platform quality |
| `hwlatdetect` (rt-tests) | Hardware and firmware-induced stalls such as SMIs |
| `oslat`, `signaltest`, `pi_stress` (rt-tests) | Specific kernel behaviors: OS noise, signal latency, priority inheritance |
| `stress-ng` | Generates CPU, memory, I/O, and cache load during tests |
| `ftrace` / `trace-cmd` / `perf` | Kernel scheduling, interrupt, and function traces for diagnosing outliers |
| `ros2_tracing` (LTTng-based) | ROS 2 level events: callback start and end, publish, take, executor activity |
| `performance_test` and similar benchmarks | Middleware latency and throughput across RMW implementations |
| In-code timestamps into a pre-allocated buffer | Per-cycle jitter, execution time, and deadline misses of the application loop |

#### Platform Baseline

Establish the platform's floor before any ROS 2 code runs:

```bash
sudo cyclictest --mlockall --smp --priority=95 --interval=1000 \
     --distance=0 --duration=1h --histogram=400 --quiet
```

**Output** (representative; absolute values depend on hardware, kernel, and load)

```text
# /dev/cpu_dma_latency set to 0us
T: 0 (12345) P:95 I:1000 C:3600000 Min:      3 Act:     5 Avg:     6 Max:      31
T: 1 (12346) P:95 I:1000 C:3600000 Min:      3 Act:     4 Avg:     6 Max:      29
```

Run it **while** generating load (CPU stress, memory stress, network traffic, and the real application). A quiet-system result does not predict behavior in production.

#### Application-Level Instrumentation

Record timestamps into a pre-allocated array in the real-time loop and process them offline:

```cpp
struct CycleRecord {int64_t wake_latency_ns; int64_t exec_ns;};
std::array<CycleRecord, 3600000> records;   // one hour at 1 kHz, allocated before activation
```

Report distributions, not averages:

| Metric | Why |
| --- | --- |
| Median, p99, p99.9, p99.99 | Tail behavior determines whether rare spikes exist |
| Maximum | The quantity hard deadlines depend on, with the caveat that observation never proves a bound |
| Deadline miss ratio $\rho$ | Direct acceptance criterion |
| Execution time distribution of the loop body | Input to WCET estimation and utilization |

A worked budget for a 1 kHz loop ($T = 1000\ \mu s$):

| Item | Budget ($\mu s$) |
| --- | --- |
| Read inputs | 100 |
| Control law | 150 |
| Write outputs | 100 |
| Reserve for interference and wake-up latency | 150 |
| Total committed | 500 |

The utilization of the loop body is

$$U = \frac{C}{T} = \frac{350}{1000} = 0.35$$

leaving ample slack. An acceptance criterion could be "wake-up latency p99.99 below 50 $\mu s$ and zero overruns over 24 hours under stress load." The right thresholds depend on the application's control bandwidth and safety analysis.

#### Detecting Real-Time-Unsafe Calls

- **Memory-operation interception** such as `osrf_testing_tools_cpp` memory tools can fail unit tests when allocation occurs in a marked region.
- **Real-time sanitizer (RTSan)**, available in recent LLVM/Clang releases, flags blocking or allocating calls inside functions annotated `[[clang::nonblocking]]`. Availability depends on the compiler version.
- **Tracing**: enable kernel scheduling events and look for the real-time thread entering uninterruptible sleep, taking page faults, or being preempted unexpectedly.
- **Code review rules**: forbid logging macros, dynamic containers, and exceptions in files that implement the real-time loop.

#### Regression Gating

Treat latency as a tested property:

1. Run a short `cyclictest` and application-loop test on dedicated target hardware in CI.
2. Fail the pipeline if the maximum or a chosen percentile exceeds the budget.
3. Archive histograms and traces to compare across commits, kernels, and RMW upgrades.

### Deployment

#### systemd Service

```ini
[Service]
ExecStart=/opt/robot/bin/rt_control
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2 3
LimitRTPRIO=99
LimitMEMLOCK=infinity
Restart=on-failure
```

#### Containers

Containers can run real-time workloads, but the container runtime must allow it and the host must provide the kernel features.

```bash
docker run --rm \
  --cap-add=SYS_NICE \
  --ulimit rtprio=99 \
  --ulimit memlock=-1 \
  --cpuset-cpus=2,3 \
  my_robot_rt:latest
```

- Real-time scheduling inside cgroups depends on the kernel configuration and cgroup version (real-time group scheduling is available in cgroup v1 configurations and restricted under cgroup v2). Behavior varies, so verify on the target.
- Orchestrators such as Kubernetes need a static CPU manager policy and guaranteed quality of service to obtain exclusive cores.
- Do not use container networking features that add latency (overlay networks, NAT) on a control path. Host networking is common for real-time workloads.

### Overrun Handling and Safety Scope

#### Overrun Policy

Decide in advance what happens when the loop misses its deadline.

| Policy | Behavior | Suitable When |
| --- | --- | --- |
| Skip and resynchronize | Drop the late iteration and realign to the next period | Loop is stateless or tolerant (used in the example) |
| Catch-up | Run missed iterations back to back | Rarely; bursts can worsen the overload |
| Hold last output | Keep applying the previous command for a limited number of cycles | Short, isolated misses on a stable process |
| Degrade and alarm | Reduce performance (lower speed limits) and notify supervisors | Repeated minor misses |
| Safe stop | Command a controlled stop or de-energize actuators | Consecutive misses exceed a threshold, or inputs go stale |

Count overruns, publish the counters through the non-real-time domain, and wire them to health supervision.

#### Safety Scope

Real-time scheduling reduces timing variance. It does not provide functional safety. If a process crashes, hangs, or the kernel stalls, no ROS 2 callback runs. Safety-relevant designs need:

- an independent hardware or firmware watchdog that drives actuators to a safe state on missing heartbeats,
- command timeouts enforced at the drive or actuator interface,
- safety-rated components and e-stop circuits for hazard mitigation,
- a safety process aligned with the applicable standards for the domain.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Real-time thread created but scheduling call fails silently | Occasional large latency under load | Check return codes; refuse to run or report failure when the policy cannot be set |
| Using `rclcpp::Rate` or a wall timer for hard deadlines | Jitter of hundreds of microseconds or more | Dedicated thread with `clock_nanosleep` on `CLOCK_MONOTONIC` |
| `RCLCPP_INFO` in the control loop | Latency spikes and priority inversion through logging locks | Queue fixed-size records to a non-RT logger |
| Allocation hidden in message construction | Spikes correlated with message traffic | Use fixed-size messages and reuse objects |
| Publishing directly from the RT thread | Occasional blocking in middleware | Hand off through a lock-free queue |
| Single-core isolation without IRQ steering | Interrupts still preempt the loop | Set `irqaffinity` and per-IRQ affinities |
| Passing a test on an idle machine | Failures in production | Test under combined CPU, memory, I/O, and network load |
| Mixing real-time and non-real-time callbacks in one executor | Long callbacks delay critical ones | Separate callback groups and executors |
| Deep queue depths on control topics | Controller acts on stale data | Depth 1 with newest-wins semantics |
| Ignoring SMT siblings and shared caches | Unexplained tail latency | Disable SMT or keep siblings idle; evaluate cache partitioning |
| Ignoring power states | Jitter after idle periods | Performance governor, bound C-state depth |
| Assuming middleware defaults are real-time safe | Discovery bursts and thread contention | Tune and measure the specific RMW |
| Relying on average latency | Rare deadline misses in the field | Track p99.99 and maximum; log overruns |
| Python in the control path | Garbage collection pauses | Use C++ (or another deterministic language) for the real-time domain |

### Design Checklist

1. Define each task's period, deadline, jitter tolerance, and criticality class before writing code.
2. Partition the system into a minimal real-time domain and a non-real-time ROS 2 domain.
3. Use a `PREEMPT_RT` kernel, isolated cores, steered interrupts, a performance CPU governor, and no swap on the target.
4. Lock memory, pre-fault the stack and heap, and disable heap trimming for processes with real-time threads.
5. Run control loops in `SCHED_FIFO` threads on isolated cores, with absolute-time periodic sleeps on `CLOCK_MONOTONIC`.
6. Keep allocation, blocking calls, exceptions, logging, and parameter access out of the loop.
7. Exchange data with lock-free queues or latest-value buffers, with defined drop and overwrite semantics.
8. Use fixed-size message types, `keep_last(1)` QoS for control streams, and shared-memory or loaned messages where supported.
9. Give time-critical callbacks dedicated callback groups and executors, and configure middleware threads explicitly.
10. Acquire resources in `on_configure`, start real-time threads in `on_activate`, and join them in `on_deactivate` when using lifecycle nodes.
11. Define overrun, stale-input, and recovery policies, and add an independent watchdog for safety-relevant actuators.
12. Measure with `cyclictest`, application timestamps, and tracing under full load, and gate CI on percentile and maximum latency budgets.

**Conclusion**

Real-time design in ROS 2 is an exercise in containment. The operating system is configured to give a small number of threads predictable access to a few isolated cores, the application confines deterministic work to a narrow, allocation-free loop, and everything that depends on unbounded middleware behavior is kept on the far side of a lock-free boundary. ROS 2 contributes the architecture, tooling, and lifecycle control around that loop, and frameworks such as `ros2_control` demonstrate the approach at scale. Teams succeed by setting explicit timing budgets, measuring worst-case behavior under load on the real hardware, and pairing software timing guarantees with independent hardware safety mechanisms.

**Related Topics**

- `PREEMPT_RT` kernel building, tuning, and distribution packaging
- `SCHED_DEADLINE` and cgroup-based CPU reservation
- Executor internals, the `EventsExecutor`, and response-time analysis of processing chains
- `ros2_control` controller manager, hardware interface design, and real-time buffers
- `realtime_tools` API (`RealtimeBuffer`, `RealtimePublisher`, thread-safe boxes)
- Real-time memory allocators (TLSF) and `rclcpp` allocator integration
- Zero-copy transport: loaned messages, iceoryx, Fast DDS data sharing
- DDS vendor thread, discovery, and QoS configuration
- Time-sensitive networking (TSN), PTP clock synchronization, and EtherCAT master integration
- `ros2_tracing`, LTTng, and Trace Compass for latency analysis
- RealtimeSanitizer and memory-operation detection in CI
- Functional safety, watchdog architectures, and safety-rated controllers for robotics
- Cache partitioning, NUMA, and memory-bandwidth isolation
- Hypervisor and mixed-criticality deployments
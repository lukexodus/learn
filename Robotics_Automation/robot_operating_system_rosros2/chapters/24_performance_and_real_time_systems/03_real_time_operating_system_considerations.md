## Real Time Operating System Considerations


### Overview

Real-time operating system (RTOS) considerations in ROS2 concern guaranteeing bounded, predictable worst-case latency for scheduling, memory access, and inter-process communication, as opposed to merely optimizing average-case throughput. ROS2 was designed with real-time applicability as a goal, but achieving actual real-time behavior requires deliberate choices across the OS kernel, the middleware, and application code, since the default Linux kernel and DDS configuration prioritize throughput and fairness over deterministic latency.

### Defining Real-Time

**Key Points**

- A system is "hard real-time" if missing a deadline constitutes total system failure (e.g., an actuator control loop).
- A system is "soft real-time" if occasional missed deadlines degrade quality but do not cause failure (e.g., a video stream).
- ROS2 targets a spectrum from soft to firm real-time depending on configuration; hard real-time guarantees typically require additional hardware/OS co-design beyond ROS2 itself (e.g., a dedicated RTOS or microcontroller for the innermost control loop).

### PREEMPT_RT Kernel Patch

The stock Linux kernel is not fully preemptible: certain kernel code sections (interrupt handlers, some locks) cannot be preempted, introducing unbounded latency spikes. `PREEMPT_RT` converts most kernel spinlocks into preemptible mutexes and makes interrupt handlers run as preemptible kernel threads, substantially reducing worst-case scheduling latency.

**Installation (Ubuntu with RT kernel)**

```bash
sudo apt install linux-image-rt-amd64
```

**Verification**

```bash
uname -a
# Look for "PREEMPT_RT" in the output
cat /sys/kernel/realtime
# Should output: 1
```

**Key Points**

- `PREEMPT_RT` trades a small amount of average-case throughput for significantly reduced worst-case (tail) latency, which is the relevant metric for real-time control.
- Kernel version and RT patch version must be compatible; mismatched combinations fail to build or boot. [Inference — exact compatible version pairs shift over time; verify against the current PREEMPT_RT project releases before pinning a kernel version.]

### CPU Isolation and Affinity

**isolcpus / nohz_full kernel boot parameters**

```text
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3
```

Added to the kernel command line (e.g., via GRUB), these parameters remove CPUs 2 and 3 from the general scheduler's load-balancing pool and disable periodic timer ticks on them when only one runnable task is present, reducing scheduling jitter for real-time threads pinned to those cores.

**Setting thread affinity and priority (Linux, from C++)**

```cpp
#include <pthread.h>
#include <sched.h>

cpu_set_t cpuset;
CPU_ZERO(&cpuset);
CPU_SET(2, &cpuset);
pthread_setaffinity_np(pthread_self(), sizeof(cpu_set_t), &cpuset);

struct sched_param param;
param.sched_priority = 80;
pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
```

**Key Points**

- `SCHED_FIFO` and `SCHED_RR` are POSIX real-time scheduling policies; a `SCHED_FIFO` thread preempts any `SCHED_OTHER` (default) thread and runs until it blocks or yields.
- Setting real-time priorities generally requires elevated privileges (`CAP_SYS_NICE`) or membership in the appropriate `limits.conf` group (`rtprio`).
- Priority inversion (a low-priority thread holding a lock needed by a high-priority thread, while a medium-priority thread preempts the low-priority one) can undermine real-time guarantees; using priority-inheriting mutexes (`PTHREAD_PRIO_INHERIT`) mitigates this.

### Memory Considerations

**Avoiding page faults**

```cpp
#include <sys/mman.h>

mlockall(MCL_CURRENT | MCL_FUTURE);
```

Locking all current and future memory pages prevents the OS from swapping them out, avoiding non-deterministic page-fault latency during control loop execution.

**Pre-allocating memory**

```cpp
// Pre-touch a large buffer to force physical page allocation upfront
constexpr size_t PREALLOC_SIZE = 100 * 1024 * 1024;
char* buffer = new char[PREALLOC_SIZE];
memset(buffer, 0, PREALLOC_SIZE);
delete[] buffer;
```

**Key Points**

- Dynamic memory allocation (`malloc`/`new`) during a real-time callback is a common source of jitter, since the allocator may need to request more memory from the kernel (a syscall) or traverse free lists non-deterministically.
- Real-time-safe allocators (e.g., `TLSF`, or the `real_time_tools` package's lock-free allocators) provide bounded-time allocation for use inside control loops.
- The ROS2 client library itself performs allocations in some code paths (e.g., message creation); real-time-critical nodes often need to audit or override allocation behavior, potentially via a custom `rclcpp::allocator` or careful pre-allocation of message objects reused across callbacks.

### DDS Middleware Considerations

**Key Points**

- Not all RMW implementations are equally suited to real-time use; some (e.g., Fast DDS with statically configured static discovery, or specific configurations of Connext DDS) reduce discovery-related jitter compared to fully dynamic discovery.
- QoS settings affect determinism: `RELIABLE` reliability can introduce unbounded retransmission delays under packet loss, whereas `BEST_EFFORT` bounds latency at the cost of possible message loss — the appropriate choice is application-dependent.
- Discovery traffic (participant/endpoint matching) can itself introduce transient CPU/network load; disabling or tuning multicast discovery, or using static discovery/XML profiles, reduces this in real-time-sensitive deployments. [Inference — the specific tuning mechanism (XML profile vs. environment variable) is vendor-specific per DDS implementation.]

### Executor and Callback Design

**Key Points**

- Real-time-sensitive callbacks should be isolated onto a dedicated `SingleThreadedExecutor` running on an isolated, high-priority thread, separate from best-effort/logging/diagnostic callbacks that could otherwise introduce blocking.
- Callback execution time should be bounded and measured (see `ros2_tracing`-based profiling) so that worst-case execution time (WCET) is known and can be validated against the control loop period.
- Avoid blocking calls (file I/O, network calls, unbounded-wait mutexes) inside real-time callback paths.

### Architecture Summary

```mermaid
flowchart TD
    A[Hardware Interrupt] --> B[PREEMPT_RT Kernel]
    B --> C[Isolated CPU Core via isolcpus]
    C --> D[SCHED_FIFO Real-Time Thread]
    D --> E[Pre-allocated / mlockall Memory]
    E --> F[ROS2 Executor - Dedicated to RT Callbacks]
    F --> G[DDS with Tuned QoS / Static Discovery]
    G --> H[Actuator Output]
```

### Validation

**cyclictest** establishes a scheduling-jitter baseline independent of ROS2:

```bash
sudo cyclictest -p 80 -t 1 -a 2 -n -i 1000 -l 100000
```

**Output**

```text
# Min: 8us  Avg: 12us  Max: 47us
```

Comparing this baseline against measured ROS2 callback jitter (via `ros2_tracing`) helps determine whether latency originates from the OS scheduling layer or from application/middleware overhead above it.

### Common Pitfalls

- Assuming a `PREEMPT_RT` kernel alone guarantees real-time behavior without also addressing memory allocation, DDS QoS, and executor design — the kernel patch bounds scheduling latency but does not eliminate jitter introduced at other layers.
- Running non-real-time background processes (logging, filesystem indexing, unrelated cron jobs) on isolated real-time cores, which reintroduces scheduling contention.
- Leaving default DDS discovery enabled in a real-time deployment where transient discovery-related CPU spikes are unacceptable.

### Related Topics

- ros2_tracing and Performance Analysis
- Profiling ROS2 Nodes
- ROS2 Executors and Callback Groups
- QoS Profiles and Compatibility in ROS2
- Lock-Free Data Structures for Real-Time Systems
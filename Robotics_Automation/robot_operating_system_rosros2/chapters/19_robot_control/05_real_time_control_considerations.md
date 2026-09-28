## Real Time Control Considerations

### Overview

Real-time control considerations encompass the set of system design, OS configuration, and software engineering practices required to achieve deterministic timing in `ros2_control` and broader robotics control loops. Unlike general-purpose application code, control loops must complete their read-compute-write cycle within a bounded time window on every iteration; missed deadlines translate directly into degraded control quality, instability, or hardware safety faults.

### Key Points

- **Real-time** in this context means deterministic worst-case latency, not raw speed — a control loop that reliably completes in 1ms is more valuable than one averaging 0.1ms but occasionally spiking to 10ms.
- Achieving real-time behavior spans multiple layers: kernel scheduling (`PREEMPT_RT`), memory management (avoiding page faults), thread scheduling policy/priority, and application-level coding discipline (no dynamic allocation, no blocking calls in the hot path).
- `ros2_control`'s architecture is designed to support real-time execution, but does not guarantee it in isolation — the surrounding OS and deployment configuration determine whether real-time guarantees are actually achieved.
- Standard (non-real-time) Linux kernels are generally unsuitable for tight control loops (sub-millisecond to low-millisecond deadlines) due to unpredictable scheduling latency from the default fair scheduler and non-preemptible kernel sections.

### Sources of Latency and Jitter

```mermaid
flowchart TD
    A[Real-Time Control Loop] --> B[OS Scheduling Jitter]
    A --> C[Memory Page Faults]
    A --> D[Dynamic Memory Allocation]
    A --> E[Blocking I/O / Syscalls]
    A --> F[Lock Contention]
    A --> G[CPU Frequency Scaling / Power States]
    A --> H[Network/Bus Communication Latency]

    B --> B1[Non-RT kernel: unbounded scheduling delay]
    C --> C1[Unlocked memory pages swapped/faulted mid-loop]
    D --> D1[malloc/new triggers unpredictable-latency allocator paths]
    E --> E1[File I/O, unbounded-latency driver calls]
```

### PREEMPT_RT Kernel

The **PREEMPT_RT** patch set (increasingly mainlined into the standard Linux kernel) makes nearly the entire kernel preemptible, converting most spinlocks to preemptible mutexes and enabling threaded interrupt handlers — dramatically reducing worst-case scheduling latency compared to a stock kernel.

```bash
# Check if running a PREEMPT_RT kernel
uname -a
cat /sys/kernel/realtime  # returns 1 if PREEMPT_RT is active
```

[Inference] Without a `PREEMPT_RT` (or equivalent real-time) kernel, worst-case scheduling latency on a standard Linux system is generally unbounded under load, making hard real-time guarantees unachievable regardless of application-level optimization.

### Thread Scheduling Policy

Real-time-critical threads should be assigned the `SCHED_FIFO` (or `SCHED_RR`) POSIX scheduling policy with an appropriately high priority, ensuring the scheduler preempts lower-priority (including normal `SCHED_OTHER`) threads whenever the control thread becomes runnable.

```cpp
#include <pthread.h>
#include <sched.h>

struct sched_param param;
param.sched_priority = 80;  // 1-99 range for SCHED_FIFO

pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
```

Priority assignment across a system's threads should reflect their real-time criticality — the control loop thread typically receives the highest priority, with communication/logging threads at lower priorities to avoid priority inversion scenarios.

### Memory Locking

Page faults during the control loop (e.g. from memory being swapped out or lazily allocated) introduce unpredictable latency spikes. Locking process memory prevents this:

```cpp
#include <sys/mman.h>

mlockall(MCL_CURRENT | MCL_FUTURE);
```

Combined with **pre-allocation and pre-touching** of memory used during the real-time loop (allocating and writing to buffers once during initialization, never during the hot path), this eliminates first-touch page fault latency during actual operation.

### Avoiding Dynamic Allocation in the Hot Path

Standard heap allocators (`malloc`/`new`) have non-deterministic worst-case latency due to internal locking, fragmentation handling, and potential syscalls (`brk`/`mmap`) for large or unusual allocation patterns. Real-time-safe code avoids allocation entirely within `read()`, `update()`, and `write()`:

```cpp
// AVOID in real-time hot path:
hardware_interface::return_type read(...) override
{
  std::vector<double> temp_buffer(joint_count_);  // allocates every cycle
  // ...
}

// PREFER: pre-allocated member, sized once in on_init/on_configure
hardware_interface::return_type read(...) override
{
  // reuse pre-sized temp_buffer_ member, no allocation here
  // ...
}
```

Real-time-safe allocator strategies (e.g. `TLSF`, lock-free memory pools) are sometimes used when dynamic-sized data genuinely cannot be avoided, though the strong preference remains fixed-size, pre-allocated buffers wherever feasible.

### Avoiding Blocking Calls

File I/O, logging to disk, most network operations, and many mutex lock acquisitions can block for unbounded durations. Within the real-time hot path:

- Logging should use lock-free or bounded-latency mechanisms (e.g. writing to a pre-allocated ring buffer consumed by a separate non-real-time thread), not direct `printf`/file writes.
- Communication with non-real-time threads should use **lock-free data structures** (e.g. single-producer/single-consumer ring buffers) rather than standard mutexes, to avoid priority inversion where a low-priority thread holding a lock blocks the real-time thread.
- Hardware communication (serial, CAN, EtherCAT) drivers used within `read()`/`write()` should offer bounded-latency, ideally non-blocking, access patterns.

### Priority Inversion

A classic real-time hazard: a high-priority real-time thread blocks waiting for a mutex held by a low-priority thread, which itself gets preempted by a medium-priority thread — indefinitely delaying the high-priority thread despite its priority.

```mermaid
flowchart TD
    A[High-Priority RT Thread] -->|blocked waiting for mutex| B[Low-Priority Thread holds mutex]
    B -->|preempted by| C[Medium-Priority Thread]
    C -->|runs indefinitely, blocking B from releasing mutex| A
```

Mitigations include **priority inheritance mutexes** (`PTHREAD_PRIO_INHERIT`), which temporarily boost the lock-holding thread's priority to that of the highest-priority waiter, or avoiding shared locks with real-time threads entirely via lock-free structures.

### CPU Isolation

For the most demanding deployments, isolating dedicated CPU cores exclusively for real-time threads (removing them from the general scheduler's pool) further reduces jitter from unrelated system activity:

```bash
# Kernel boot parameter reserving cores 2-3 for RT use
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3
```

Combined with CPU affinity pinning (`taskset` / `pthread_setaffinity_np`) of the real-time control thread to an isolated core.

### ros2_control's Role

`ros2_control`'s Controller Manager itself does not automatically configure `SCHED_FIFO`, memory locking, or CPU isolation — these remain deployment-level configuration decisions. The framework's architectural contribution to real-time suitability is:

- A fixed-rate, single-threaded (by default) update loop with a predictable call sequence (`read` → `update` → `write`).
- Encouraging (though not strictly enforcing) real-time-safe coding patterns in hardware component and controller implementations via its API design.
- Some `ros2_control` distributions/configurations support explicitly setting the Controller Manager's own thread priority and scheduling policy via launch/parameter configuration.

[Inference] The degree to which a given `ros2_control` deployment achieves genuine real-time guarantees depends primarily on the surrounding OS configuration and the real-time discipline of custom hardware component/controller code, rather than on `ros2_control` alone providing such guarantees by default.

### Measuring Real-Time Performance

Tools for characterizing achieved latency and jitter:

| Tool | Purpose |
| --- | --- |
| `cyclictest` (from `rt-tests`) | Standard benchmark measuring scheduling latency under load on a `PREEMPT_RT` system |
| `ftrace` / `trace-cmd` | Kernel tracing to identify specific sources of latency spikes |
| Control loop timing instrumentation | Recording actual `read`-`update`-`write` cycle duration over time to detect missed deadlines directly within the application |

```bash
cyclictest -p 80 -t 4 -n -i 1000 -l 100000
```

### Common Issues

- **Jitter present despite `SCHED_FIFO` configuration**: often indicates the kernel itself is not `PREEMPT_RT`-patched, or CPU frequency scaling/power management is introducing latency — verify `uname -a` and check `cpupower frequency-info`.
- **Occasional large latency spikes ("outliers")**: frequently traced to an unexpected blocking call or lock contention introduced by a third-party driver library used within the hot path; profile with `ftrace` to isolate the call site.
- **Memory-related latency spikes despite `mlockall`**: `mlockall` must be called with `MCL_FUTURE` to also lock memory allocated after the call; verify allocation timing relative to the `mlockall` call.
- **Non-real-time thread starves real-time thread of CPU**: usually indicates unintended priority configuration—verify no other process on the system holds an equal or higher `SCHED_FIFO` priority that could interfere.

**Related Topics**

- ros2_control Framework Overview and the Controller Manager's update loop structure
- Hardware Interfaces and Components — real-time-safe `read()`/`write()` implementation practices
- Linux `PREEMPT_RT` kernel installation and configuration
- Lock-free data structures for real-time/non-real-time thread communication
- System-level real-time deployment architecture for production robots
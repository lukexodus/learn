## Multithreading and Thread Safety in Robotic Software


### Overview

Multithreading allows a single process to run multiple independent instruction streams concurrently, sharing the same address space — a common pattern in robotic software for overlapping sensor acquisition, control computation, communication, and logging without incurring the overhead of separate processes. Thread safety is the property that shared state remains correct under concurrent access from multiple threads, and its violation is among the most common and hardest-to-reproduce defect classes in robotics software, since race conditions frequently manifest only under specific, timing-dependent interleavings that may not appear during testing.

### Threads vs. Processes vs. RTOS Tasks

**Key Points**

- **Threads** share the same address space (heap, global/static data) within one process, differing from **processes**, which have separate, isolated address spaces and communicate only through explicit inter-process mechanisms (pipes, shared memory, sockets) — this shared-memory model is exactly what makes threading efficient for tightly coupled work and simultaneously what makes thread safety a distinct hazard class not present between processes
- The RTOS "task" concept introduced under real-time operating system concepts is architecturally similar to a thread (a schedulable unit of execution with its own stack, sharing address space with other tasks in the same application image) — on embedded/bare-metal targets, "task" and "thread" are frequently synonymous terms for the same underlying construct, whereas on a general-purpose OS the two terms map to genuinely distinct OS-level constructs (POSIX threads vs. Linux processes)
- On multi-core hardware, threads can execute truly simultaneously (parallelism); on a single core, multiple threads execute via time-sliced context switching (concurrency without parallelism) — thread-safety hazards exist in both cases, since even single-core preemptive context switching can interleave two threads' access to shared state at an arbitrary point

### The Race Condition

A race condition occurs when the correctness of a computation depends on the relative timing or interleaving of two or more threads' access to shared state.

```mermaid
sequenceDiagram
    participant T1 as Thread 1
    participant Mem as Shared Variable (counter = 5)
    participant T2 as Thread 2
    T1->>Mem: Read counter (5)
    T2->>Mem: Read counter (5)
    T1->>Mem: Write counter + 1 = 6
    T2->>Mem: Write counter + 1 = 6
    Note over Mem: Expected 7 after two increments — got 6. Lost update.
```

**Key Points**

- The classic "lost update" pattern above arises because `counter++` is not a single atomic operation at the machine level — it decomposes into a read, a modify, and a write, and another thread can interleave between any of those steps
- Race conditions are notoriously difficult to reproduce and debug precisely because their manifestation depends on scheduling timing, which varies by system load, compiler optimization, and even which debugging tools are attached (a debugger's own overhead can change timing enough to hide the very race it's being used to investigate — often called a "Heisenbug")
- In robotics specifically, race conditions on shared sensor state or command variables can manifest as intermittent, seemingly sensor-driven glitches (a robot occasionally acting on a stale or partially updated command) that are easy to misattribute to sensor noise or mechanical issues rather than a software concurrency defect [Inference]

### Synchronization Primitives

```mermaid
flowchart TD
    A[Synchronization Primitives] --> B[Mutex — mutual exclusion, ownership-aware]
    A --> C[Semaphore — counting or binary signal]
    A --> D[Condition Variable — wait for a condition, paired with a mutex]
    A --> E[Read-Write Lock — many readers or one writer]
    A --> F[Atomic Operations — lock-free, hardware-supported]
```

**Key Points**

- **Mutex**: as introduced under real-time operating system concepts, a mutual exclusion lock that is ownership-aware (the thread that locks it must be the one to unlock it) and typically supports priority inheritance to bound priority-inversion duration — the standard primitive for protecting a shared critical section
- **Condition variable**: used alongside a mutex to let a thread block until some condition becomes true (e.g., "queue is non-empty"), avoiding the CPU waste of busy-waiting (repeatedly checking the condition in a tight loop) while still guaranteeing the checking thread observes a consistent, lock-protected view of the shared state
- **Read-write lock**: permits multiple concurrent readers or a single exclusive writer, appropriate when a shared resource (e.g., a configuration structure or a map) is read far more often than written — using a plain mutex in this case serializes readers unnecessarily
- **Atomic operations**: hardware-supported operations (compare-and-swap, atomic increment) that complete as a single indivisible step without requiring a full lock — appropriate for simple counters or flags where lock overhead would dominate, but substantially harder to reason about correctly for anything beyond the simplest single-variable update, since composing multiple atomic operations does not itself produce an atomic compound operation

### Deadlock

```mermaid
sequenceDiagram
    participant T1 as Thread 1
    participant LockA as Mutex A
    participant LockB as Mutex B
    participant T2 as Thread 2
    T1->>LockA: Acquire A
    T2->>LockB: Acquire B
    T1->>LockB: Attempt to acquire B (blocked — held by T2)
    T2->>LockA: Attempt to acquire A (blocked — held by T1)
    Note over T1,T2: Neither thread can proceed — deadlock
```

**Key Points**

- Deadlock requires four simultaneous conditions (mutual exclusion, hold-and-wait, no preemption of held locks, and circular wait) — breaking any one of these conditions prevents deadlock, which is why the standard mitigation strategies each target a specific condition rather than deadlock "in general"
- **Consistent lock ordering**: the most common practical mitigation — if every thread that needs both Mutex A and Mutex B always acquires them in the same order (e.g., always A before B), the circular-wait condition above cannot arise, since no thread ever holds B while waiting for A
- **Lock hierarchies / try-lock with timeout and backoff**: an alternative to strict ordering when it's impractical to enforce, where a thread that cannot acquire a needed second lock within a bounded time releases what it currently holds and retries, trading deadlock-freedom for the complexity of correct retry/backoff logic
- Deadlock is distinct from, but sometimes confused with, priority inversion (introduced under real-time operating system concepts) — deadlock is a permanent standstill with no forward progress possible without external intervention, whereas priority inversion is a (potentially unbounded, but not inherently permanent) delay

### Thread Safety Patterns Specific to Robotic Software

**Key Points**

- **Double-buffering / triple-buffering for sensor data**: rather than locking a single shared sensor-data structure on every read and write, a producer thread writes into one buffer while consumer threads read from a separate, previously completed buffer, and a brief, minimal-duration lock (or atomic pointer swap) only protects the buffer-swap operation itself — this substantially reduces lock contention and the time any thread spends blocked compared to locking the entire data structure for the full duration of a read or write
- **Message-passing over shared mutable state**: many ROS2 node designs (and the actor-style architecture implicit in ROS2's callback/executor model) favor passing immutable message copies between threads/callbacks over sharing mutable state directly, sidestepping many thread-safety hazards by construction rather than through careful locking discipline — this is why ROS2 executors and callback groups (discussed elsewhere in this domain) are often a preferable first line of defense over manual thread + mutex management for many robotics application-level concerns
- **Single-writer, multiple-reader command/state variables**: designating exactly one thread as the sole writer of a given piece of shared state (e.g., only the control loop thread ever writes the current commanded velocity) while other threads only read it, often combined with atomics or a read-write lock, is a common pattern for reducing the surface area of possible races compared to allowing arbitrary threads to write the same state

### Thread Safety in C++ (Common in Robotics Codebases)

```cpp
#include <mutex>
#include <atomic>

class SensorBuffer {
public:
    void write(const SensorData& data) {
        std::lock_guard<std::mutex> lock(mutex_);
        latest_data_ = data;
    }

    SensorData read() {
        std::lock_guard<std::mutex> lock(mutex_);
        return latest_data_;  // copy made under lock, safe to use after
    }

private:
    std::mutex mutex_;
    SensorData latest_data_;
};

// Simple lock-free alternative for a single primitive flag
std::atomic<bool> emergency_stop_requested{false};
```

**Key Points**

- `std::lock_guard` (and `std::unique_lock` for more flexible locking patterns) implement RAII (Resource Acquisition Is Initialization): the mutex is automatically released when the lock object goes out of scope, including via an exception unwinding through the function — this eliminates the common bug of a manually-called unlock being skipped on an early return or exception path
- Returning a **copy** of protected data (as `read()` does above) rather than a reference or pointer is deliberate: a reference into the protected structure could be accessed after the lock is released, reintroducing exactly the race the lock was meant to prevent
- `std::atomic<bool>` is appropriate for the single flag shown, but reaching for atomics as a general substitute for mutexes on anything beyond single-variable read/write is a common overreach — compound operations (check-then-act on multiple related atomics) are not thereby made atomic as a whole

### Thread Safety Considerations in ROS2 Specifically

**Key Points**

- A ROS2 node's callbacks are not automatically thread-safe with respect to each other purely by virtue of being ROS2 callbacks — whether two callbacks can run concurrently depends on the executor type (`SingleThreadedExecutor` serializes all callbacks; `MultiThreadedExecutor` may run them concurrently) and callback group configuration (mutually exclusive vs. reentrant groups), both introduced under services/actions/parameters and launch/composition topics elsewhere in this domain
- Calling a service synchronously from within another callback under a single-threaded executor, noted as a deadlock hazard under the services topic, is one concrete manifestation of the general deadlock/concurrency concerns covered here, specific to ROS2's executor model rather than a generic threading primitive issue
- Shared state accessed by both a node's timer/subscription callbacks and any manually spawned application thread (e.g., a background processing thread not managed by the ROS2 executor) still requires the same explicit mutex/atomic discipline covered above — the ROS2 framework does not extend automatic thread safety to state shared with threads outside its own executor's management

### Debugging and Detecting Thread-Safety Defects

**Example**

| Tool/Technique | What It Detects | Notes |
| --- | --- | --- |
| ThreadSanitizer (TSan, `-fsanitize=thread`) | Data races at runtime, with a specific offending line pair reported | Adds runtime overhead; run under representative concurrent load, not just single-threaded test paths |
| Static analysis (e.g., Clang static analyzer, Coverity) | Some lock-order inconsistencies and missing-lock patterns detectable without running the code | Complements rather than replaces dynamic race detection, since not all races are statically detectable |
| Stress testing under artificial scheduling perturbation | Races that only manifest under rare timing windows | Deliberately inserting small random delays or forcing specific thread priorities during testing can surface races that never appear under normal, "lucky" timing |
| Code review focused on lock discipline | Missing locks, inconsistent lock ordering, locks held across blocking calls | Manual but valuable, especially for the deadlock lock-ordering discipline that automated tools may not fully verify |

---

**Related Topics**

- ROS2 executor models (`SingleThreadedExecutor`, `MultiThreadedExecutor`, `StaticSingleThreadedExecutor`) and callback group semantics
- Lock-free and wait-free data structure design for high-frequency producer/consumer patterns
- Priority inheritance and priority ceiling protocols as applied to mutex implementations (real-time operating system concepts)
- Memory ordering and compiler/CPU reordering considerations underlying correct atomic operation usage
- Actor-model and message-passing architectural patterns as an alternative to shared-mutable-state concurrency
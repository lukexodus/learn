## Concurrency, Multithreading, and Real-Time Constraints


### Concurrency vs. Parallelism in Robotics Software

**Concurrency** is a program structure in which multiple logical tasks make progress over overlapping time periods (not necessarily simultaneously); **parallelism** is the actual simultaneous execution of tasks on multiple physical cores. Robotics systems need both: concurrency to structure a program around inherently independent, differently-timed activities (sensor polling, planning, control), and parallelism to exploit multi-core hardware for computationally heavy tasks (perception, planning search).

**Key Points**

- A single-core system can be concurrent (via time-slicing/context-switching between tasks) without being parallel; a multi-core system enables genuine parallel execution of independent work.
- Robotics architectures are structured concurrently largely because the underlying problem is: sensors arrive asynchronously at different rates, control must run on a fixed schedule regardless of what perception is doing, and planning may take a variable, sometimes-long time to complete — concurrency is a natural match to this structure, independent of whether extra cores are available.
- Distinguishing **I/O-bound** concurrency (waiting on sensor/network/serial data, where threads spend most time blocked rather than computing) from **CPU-bound** parallelism (heavy perception/planning computation genuinely needing multiple cores) affects the right concurrency mechanism to reach for.

### Threads and Processes

**Key Points**

- A **process** has its own isolated memory address space; a **thread** is a unit of execution within a process, sharing that process's memory with other threads in the same process.
- Shared memory between threads enables fast, low-overhead communication (no serialization/copying needed) but requires explicit synchronization to avoid data races; separate processes provide strong isolation (a crash in one process cannot directly corrupt another's memory) at the cost of higher-overhead inter-process communication (message passing, shared memory segments, or middleware like ROS 2/DDS).
- The choice between multiple threads in one process versus multiple communicating processes is itself an architectural decision balancing performance (threads: lower communication overhead) against fault isolation (processes: a crash is contained) — robotics systems often use process-level isolation between major subsystems (as in ROS 2's node-per-process default) and threads within a subsystem for tightly-coupled parallel work.

### Race Conditions and Data Races

**Key Points**

- A **race condition** occurs when the correctness of a result depends on the unpredictable relative timing of concurrent operations; a **data race** specifically occurs when two or more threads access the same memory location concurrently, at least one access is a write, and there is no synchronization ordering the accesses — undefined behavior in C++ and a common source of intermittent, hard-to-reproduce bugs.
- Data races are particularly dangerous in robotics because their manifestation is often probabilistic and timing-dependent, meaning a race can pass all testing and then manifest unpredictably on deployed hardware under different timing conditions (different CPU load, different thread scheduling).
- Tools such as **ThreadSanitizer (TSan)** instrument code to detect data races at runtime during testing, and are a standard practical mitigation for catching races that code review alone is unlikely to reliably find.

### Synchronization Primitives

**Key Points**

- **Mutexes (mutual exclusion locks)** ensure only one thread accesses a protected resource at a time; held for as short a duration as possible to minimize contention and, in real-time contexts, to bound the worst-case time a higher-priority thread might be blocked waiting.
- **Condition variables** allow a thread to block efficiently until notified that a condition has changed (e.g., "new sensor data is available"), avoiding wasteful busy-waiting (polling in a tight loop, which burns CPU cycles unnecessarily and can itself interfere with real-time scheduling of other work).
- **Read-write locks** allow multiple concurrent readers but exclusive access for writers, useful when a shared resource (e.g., a world model or map) is read far more often than it is updated.
- **Atomics** (`std::atomic` in C++) provide lock-free, indivisible operations on simple values (flags, counters, pointers), avoiding mutex overhead entirely for simple shared-state patterns, but require careful reasoning about memory ordering semantics to use correctly.
- **Priority inversion** — a low-priority thread holding a lock needed by a high-priority thread, while an unrelated medium-priority thread preempts the low-priority one and runs indefinitely — is a documented practical failure mode in priority-scheduled real-time systems; **priority inheritance** (temporarily boosting the lock-holder's priority to that of the highest-priority waiter) is the standard mitigation, supported by real-time mutex implementations (e.g., POSIX `PTHREAD_PRIO_INHERIT`).

### Lock-Free and Wait-Free Programming

**Key Points**

- **Lock-free** algorithms guarantee that *some* thread makes progress in a bounded number of steps, even if a particular thread might be delayed; **wait-free** algorithms guarantee *every* thread makes progress in a bounded number of steps regardless of other threads' behavior — a stronger and harder-to-achieve guarantee.
- Lock-free single-producer/single-consumer (SPSC) ring buffers are a common practical pattern for passing data between a real-time thread and a non-real-time thread without the unbounded blocking risk that mutex contention or priority inversion can introduce.
- Lock-free programming is significantly harder to implement correctly than lock-based programming (subtle bugs around memory ordering and the ABA problem are notoriously difficult to detect through testing alone) and is generally reserved for narrowly-scoped, well-understood patterns (queues, simple flags) rather than applied broadly as a default strategy.

### Task and Thread Scheduling

**Key Points**

- **Cooperative scheduling** (tasks voluntarily yield control) versus **preemptive scheduling** (the scheduler can interrupt a running task to run another) — most general-purpose and real-time OS thread schedulers are preemptive, allowing a higher-priority real-time thread to interrupt lower-priority work.
- **Priority-based preemptive scheduling** (POSIX `SCHED_FIFO`/`SCHED_RR`) assigns each real-time thread a fixed priority; the highest-priority ready thread always runs, with `SCHED_FIFO` running a thread until it blocks or yields and `SCHED_RR` additionally time-slicing among equal-priority threads.
- **Rate-Monotonic Scheduling (RMS)** is a classical real-time scheduling theory result: for a set of independent periodic tasks, assigning higher priority to tasks with shorter periods is optimal (in the sense of schedulability) among static-priority assignment schemes, provided total utilization stays under a known theoretical bound — a foundational result informing priority assignment in real-time robot control systems with multiple periodic loops.
- Thread pools (a fixed set of worker threads processing tasks from a shared queue) avoid the overhead of repeatedly creating/destroying threads for short-lived work, commonly used for parallelizing CPU-bound perception tasks (e.g., processing multiple image regions or point-cloud tiles concurrently) across available cores.

### Real-Time Constraints on Concurrent Design

**Key Points**

- Any concurrency mechanism used inside a hard real-time path must have a *bounded worst-case latency*, not just good average-case behavior — this rules out unbounded blocking on a contended mutex without priority inheritance, dynamic memory allocation inside a lock, and any blocking system call with unbounded latency (e.g., unbuffered disk I/O).
- **Deadline monotonic** and rate-monotonic priority assignment, combined with schedulability analysis (verifying that, given task periods, execution times, and priorities, all deadlines can theoretically be met), is standard practice for justifying that a set of concurrent real-time tasks will actually meet their deadlines rather than merely "usually" doing so.
- Real-time threads should avoid unbounded-latency operations even indirectly: allocating memory, taking a mutex also used by a non-real-time thread without priority inheritance, or calling into a library function with undocumented or unbounded worst-case timing are all common practical sources of missed real-time deadlines traced back to a seemingly-unrelated concurrency interaction.

### Concurrency Patterns in Robotics Middleware

**Key Points**

- ROS 2's `rclcpp` **executor** model determines how callbacks (subscriptions, timers, services) within a node are scheduled onto available threads; a **single-threaded executor** processes callbacks one at a time in a defined order (simpler reasoning, but a slow callback can delay others), while a **multi-threaded executor** allows concurrent callback execution (higher throughput, but reintroduces the need for careful synchronization of any state shared across callbacks).
- **Callback groups** in ROS 2 allow explicit control over which callbacks may run concurrently versus must run mutually exclusively, giving developers a structured way to parallelize independent callbacks while protecting genuinely shared state — a practical middleware-level application of the same synchronization principles discussed above.

### Diagram: Priority Inversion and Priority Inheritance

```mermaid
flowchart TD
    A["Low-priority thread L acquires mutex M"] --> B["High-priority thread H blocks waiting for M"]
    B --> C["Medium-priority thread P preempts L (without inheritance)"]
    C --> D["H remains blocked indefinitely: priority inversion"]
    A --> E["With priority inheritance: L temporarily boosted to H's priority"]
    E --> F["P cannot preempt boosted L"]
    F --> G["L finishes quickly, releases M, H proceeds"]
```

### Diagram: Thread Communication via Lock-Free Queue (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 220">
<text x="250" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Lock-Free SPSC Queue (svg_diagram)</text>
<rect x="30" y="80" width="120" height="50" rx="6" fill="#fbeaea" stroke="#b2182b" />
<text x="90" y="110" text-anchor="middle" font-size="11" fill="#b2182b">Real-time thread (producer)</text>
<rect x="200" y="80" width="100" height="50" fill="#fde6c9" stroke="#c07a00" />
<text x="250" y="105" text-anchor="middle" font-size="10" fill="#c07a00">Ring buffer</text>
<text x="250" y="120" text-anchor="middle" font-size="9" fill="#c07a00">(atomic head/tail)</text>
<rect x="350" y="80" width="120" height="50" rx="6" fill="#eaf2fb" stroke="#2166ac" />
<text x="410" y="110" text-anchor="middle" font-size="11" fill="#2166ac">Non-RT thread (consumer)</text>
<line x1="150" y1="105" x2="198" y2="105" stroke="#333" stroke-width="2" marker-end="url(#afc)" />
<line x1="300" y1="105" x2="348" y2="105" stroke="#333" stroke-width="2" marker-end="url(#afc)" />
<text x="250" y="170" text-anchor="middle" font-size="11" fill="#666">No mutex required: single writer/reader with atomic index updates</text>
</svg>

### Computational Considerations

- False sharing (two threads' independently-updated variables residing on the same CPU cache line, causing unnecessary cache-coherency traffic) can silently degrade multithreaded performance even when no logical data race exists; padding/aligning frequently-updated shared variables to separate cache lines is a practical mitigation in performance-sensitive concurrent code.
- Context-switch overhead grows with the number of active threads relative to available cores; oversubscribing threads well beyond core count for CPU-bound work typically degrades rather than improves throughput, whereas I/O-bound work can reasonably use more threads than cores since most are blocked rather than computing.
- [Unverified] The specific worst-case latency achievable with priority inheritance versus other real-time locking protocols (e.g., priority ceiling protocol) depends on the specific task set and lock-holding patterns, and formal schedulability analysis on the actual task set is the reliable way to establish guarantees rather than general claims about either protocol.

**Related Topics**

- Priority inheritance and priority ceiling protocols in real-time locking
- Rate-monotonic and deadline-monotonic scheduling theory
- ROS 2 executor models and callback groups
- Lock-free data structures and memory ordering semantics
- ThreadSanitizer and other concurrency bug detection tools
- Thread pools for parallelizing perception workloads
- PREEMPT_RT Linux scheduling for hard real-time threads
- Schedulability analysis for periodic real-time task sets
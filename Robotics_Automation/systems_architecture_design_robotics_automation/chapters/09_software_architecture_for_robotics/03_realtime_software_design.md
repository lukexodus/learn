## Real-Time Software Design


### Definitions and Core Misconceptions

Real-time software design is frequently and incorrectly equated with "fast" software. The correct definition centers on **determinism**, not speed: a real-time system guarantees that a computation completes within a specified deadline, with a bounded and predictable worst-case execution time (WCET). A system that is usually fast but occasionally takes ten times as long under load is not real-time — it is merely fast on average. Conversely, a system that reliably completes every cycle within 50ms, even if 50ms is "slow" by desktop-application standards, is real-time if that deadline is the requirement.

This distinction matters acutely in robotics: a motor control loop that must issue a torque command every 1ms to keep a joint stable will cause instability or physical damage if even one cycle is late, regardless of how fast the average cycle runs.

### Hard, Firm, and Soft Real-Time Classifications

- **Hard real-time**: missing a deadline constitutes total system failure. Example: the control loop for an actively-balancing bipedal robot, or an airbag deployment controller. There is no "acceptable" degree of lateness.
- **Firm real-time**: a late result is useless (the system discards it) but does not cause catastrophic failure. Example: a single dropped video frame in a teleoperation feed — the frame is simply skipped, and the system continues.
- **Soft real-time**: late results retain partial value, with utility degrading as lateness increases. Example: a logging or telemetry system where late-arriving data is still useful for post-hoc analysis, just less useful for real-time dashboards.

Most robotic systems are architecturally layered across all three categories simultaneously — this stratification, not a single system-wide real-time guarantee, is the actual design goal.

```mermaid
graph TD
    A["Joint Torque Control - Hard RT (svg_diagram)"] -->|1kHz, must never miss| B[Motor Driver]
    C["Camera Frame Processing - Firm RT (svg_diagram)"] -->|30Hz, drop late frames| D[Perception Pipeline]
    E["Telemetry Logging - Soft RT (svg_diagram)"] -->|Best effort| F[Ground Station]
```

### Determinism: The Central Design Constraint

A system is deterministic when, given the same inputs and starting state, it produces the same outputs within the same time bound, every time. Real-time design is fundamentally the practice of eliminating or bounding every source of timing variability in a system. The major sources of nondeterminism that real-time software design must control are:

1. **OS scheduling jitter**: a general-purpose scheduler (standard Linux CFS) optimizes for throughput and fairness, not worst-case latency — a high-priority task can still be delayed by scheduling granularity, interrupt handling, or another process holding a lock.
2. **Memory allocation**: dynamic allocation (`malloc`/`new`) has non-constant, occasionally unbounded time (heap fragmentation, garbage collection pauses in managed languages).
3. **Cache and memory hierarchy effects**: a cache miss versus cache hit can differ by orders of magnitude in access time; virtual memory paging is far worse.
4. **Interrupt and system call latency**: hardware interrupts, page faults, and I/O syscalls introduce variable-duration preemption.
5. **Lock contention and priority inversion**: a low-priority task holding a lock needed by a high-priority task can stall the high-priority task indefinitely unless explicitly mitigated.
6. **Garbage collection (in managed-runtime languages)**: unpredictable GC pause timing makes languages like standard Java or Python difficult to use for hard real-time control code without specialized real-time GC implementations.

### Priority Inversion and Its Mitigations

Priority inversion is one of the most consequential and historically damaging real-time failure modes — it caused the Mars Pathfinder's watchdog resets in 1997, a canonical case study in real-time systems education. It occurs when a low-priority task holds a resource (mutex) that a high-priority task needs, and a medium-priority task preempts the low-priority task, indirectly blocking the high-priority task for an unbounded duration.

```mermaid
sequenceDiagram
    participant Low as Low-Priority Task
    participant Med as Medium-Priority Task
    participant High as High-Priority Task
    Low->>Low: Acquires Mutex M
    High->>Low: Preempts, needs Mutex M
    High->>High: Blocks, waiting for M
    Med->>Low: Preempts Low (higher priority than Low)
    Note over High,Med: High-priority task now indirectly blocked by Medium
    Med->>Med: Runs to completion (unbounded delay for High)
    Low->>Low: Resumes, releases Mutex M
    High->>High: Finally proceeds
```

Standard mitigations, both implemented at the OS/RTOS scheduler level:

- **Priority inheritance**: the low-priority task holding the contested resource temporarily inherits the priority of the highest-priority task waiting on it, preventing medium-priority tasks from preempting it. Implemented as `PTHREAD_PRIO_INHERIT` in POSIX threads and standard in most RTOS mutex implementations.
- **Priority ceiling protocol**: each resource is assigned a priority ceiling (the priority of the highest-priority task that could ever lock it); a task locking the resource immediately runs at that ceiling priority, preventing inversion by construction and additionally preventing deadlock among tasks using the protocol correctly.

### Real-Time Operating Systems (RTOS) vs. General-Purpose OS

| Property | General-Purpose OS (stock Linux) | RTOS / Real-Time-Patched OS |
| --- | --- | --- |
| Scheduling goal | Throughput, fairness | Bounded worst-case latency |
| Scheduler | CFS (Completely Fair Scheduler) | Fixed-priority preemptive (e.g., Rate Monotonic) |
| Interrupt handling | Can be deferred arbitrarily under load | Bounded, often with interrupt threading |
| Memory model | Virtual memory, paging, swap | Often no paging, or locked/pinned memory |
| Typical footprint | Large, general-purpose | Minimal, embedded-oriented |
| Examples | Stock Ubuntu, Windows | FreeRTOS, Zephyr, QNX, VxWorks |

**PREEMPT_RT** is a patch set (largely merged into mainline Linux as of recent kernel versions) that converts most kernel spinlocks into preemptible mutexes and threads interrupt handlers, dramatically reducing worst-case scheduling latency (from potentially tens of milliseconds down to tens of microseconds on well-tuned hardware) while retaining Linux's full driver and userspace ecosystem — a common middle-ground choice for robots that need both real-time control loops and general-purpose compute (vision, planning) on the same board.

[Inference] Achieved worst-case latency with PREEMPT_RT is highly hardware- and configuration-dependent (SMI handling, hardware interrupt behavior) and should be empirically measured with tools such as `cyclictest` rather than assumed from the patch alone.

### Task Scheduling Theory

#### Rate Monotonic Scheduling (RMS)

A foundational fixed-priority scheduling algorithm for periodic tasks: tasks with shorter periods are assigned higher priority, statically, at design time. RMS is provably optimal among static-priority algorithms for scheduling periodic tasks meeting their deadlines, given the classic Liu & Layland utilization bound:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \leq n(2^{1/n} - 1)$$

where $C_i$ is task $i$'s worst-case execution time and $T_i$ is its period. As $n \to \infty$, this bound converges to approximately $\ln(2) \approx 0.693$ — meaning a set of harmonic-unrelated periodic tasks is guaranteed schedulable under RMS if total CPU utilization stays below roughly 69%, though this is a sufficient, not necessary, condition (many task sets remain schedulable above this bound; exact schedulability requires response-time analysis).

#### Earliest Deadline First (EDF)

A dynamic-priority algorithm: at any instant, the task with the nearest absolute deadline runs. EDF achieves a utilization bound of 100% ($U \leq 1$) — strictly better than RMS — but requires dynamic priority reassignment at runtime, adding scheduler overhead and making worst-case analysis and predictable degradation under overload harder to reason about than RMS's static priorities. Many hard real-time systems prefer RMS specifically because its static priority assignment makes system behavior easier to verify and certify, even at the cost of some theoretical schedulable utilization.

```mermaid
graph LR
    A["Task Set Definition (svg_diagram)"] --> B{Static or Dynamic Priority?}
    B -->|Static| C["Rate Monotonic - shorter period = higher priority (svg_diagram)"]
    B -->|Dynamic| D["Earliest Deadline First - nearest deadline = highest priority (svg_diagram)"]
    C --> E["U less-equal n(2^1/n - 1), ~69% bound (svg_diagram)"]
    D --> F["U less-equal 1, 100% bound (svg_diagram)"]
```

### Architectural Patterns for Real-Time Robotic Software

#### Separation of Real-Time and Non-Real-Time Concerns

A standard and load-bearing architectural pattern in robotics is to **physically or logically isolate hard real-time control from non-real-time computation**. A typical structure places joint-level torque/velocity control on a dedicated real-time core, RTOS, or microcontroller (deterministic, tightly bounded loop, e.g., 1kHz), while perception, planning, and decision-making run on a separate general-purpose compute unit at a lower, non-guaranteed rate (e.g., 10–30Hz), communicating via a well-defined, rate-limited interface (shared memory ring buffer, real-time-safe message passing, or a fieldbus like EtherCAT/CAN).

```mermaid
graph TB
    subgraph NonRT["Non-Real-Time Tier (svg_diagram)"]
        Perception[Perception - 10-30Hz]
        Planning[Motion Planning - 10Hz]
    end
    subgraph Boundary["Bounded Interface (svg_diagram)"]
        RingBuf["Lock-free ring buffer / EtherCAT PDO (svg_diagram)"]
    end
    subgraph RT["Hard Real-Time Tier (svg_diagram)"]
        Control["Joint Control Loop - 1kHz (svg_diagram)"]
    end
    Perception --> Planning --> RingBuf --> Control
    Control -->|State feedback| RingBuf --> Planning
```

This isolation exists because it is architecturally far cheaper to guarantee determinism in a small, simple, dedicated control loop than to guarantee it across an entire perception-planning-control stack, and a planning algorithm's occasional slow iteration should never be able to stall the joint controller that keeps the robot physically stable.

#### Lock-Free and Wait-Free Data Structures

Because standard mutex-based synchronization risks priority inversion and unbounded blocking, real-time-safe communication between threads/tasks favors **lock-free** (some thread makes progress in bounded time) or **wait-free** (every thread makes progress in bounded time, per-operation) data structures — most commonly single-producer/single-consumer ring buffers using atomic operations, avoiding OS-level locking primitives on the hot path entirely.

#### Static Memory Allocation

Hard real-time code paths conventionally avoid dynamic memory allocation after an initialization phase — all buffers, message pools, and data structures are pre-allocated at startup with fixed maximum sizes, eliminating allocator-induced timing variability and fragmentation risk during operation. This is standard practice in both RTOS-based embedded control code and real-time-critical sections of larger systems (e.g., MISRA C guidelines for automotive/safety-critical C explicitly restrict dynamic allocation).

#### Watchdog Timers

A watchdog timer is a hardware or software timer that must be periodically reset ("kicked") by the control loop; failure to reset it within a bounded window (indicating a hang, crash, or missed deadline) triggers a defined fail-safe action — typically cutting motor power or entering a safe-stop state. This is a standard last-line architectural safeguard in real-time robotic control, independent of and complementary to scheduling guarantees, since it protects against failure modes (software hang, unexpected exception) that scheduling theory alone does not cover.

### Measuring and Validating Real-Time Behavior

Real-time claims are not established by code review alone; they require empirical measurement of worst-case latency under representative and stress-test load:

- **`cyclictest`**: the standard Linux tool for measuring scheduling latency — spawns threads that sleep for a fixed interval and measures the difference between requested and actual wake time, reporting min/avg/max jitter.
- **Tracing tools** (`ftrace`, `LTTng`): capture kernel and userspace event timelines to identify the source of unexpected latency spikes (an interrupt handler, a lock, a scheduling decision).
- **Worst-Case Execution Time (WCET) analysis**: static analysis tools estimate a task's WCET by examining all possible code paths and hardware timing (cache, pipeline effects), used in safety-certified systems (avionics, some industrial robotics) where empirical testing alone is considered insufficient assurance.

[Inference] For most robotics applications outside formally safety-certified domains, empirical stress testing (`cyclictest`, load injection, long-duration soak tests) is the practical standard, while full static WCET analysis is typically reserved for safety-critical certified subsystems given its cost and tooling complexity.

**Key Points**

- Real-time means deterministic and bounded, not merely fast; hard/firm/soft classifications describe the cost of a missed deadline, not urgency.
- Nondeterminism sources — OS scheduling jitter, dynamic allocation, cache effects, interrupts, lock contention, GC pauses — are the specific things real-time design eliminates or bounds.
- Priority inversion is mitigated via priority inheritance or priority ceiling protocols at the OS/RTOS level; unmitigated, it is a well-documented cause of real-world mission failures.
- RMS (static priority) and EDF (dynamic priority) are the two foundational scheduling algorithms, with a fundamental predictability-vs-utilization trade-off between them.
- Robotic architectures conventionally isolate hard real-time control (dedicated core/RTOS, static allocation, lock-free interfaces) from non-real-time perception/planning, connected through a bounded, well-defined interface.
- Watchdog timers provide a fail-safe backstop independent of scheduling correctness.
- Real-time behavior must be empirically validated (`cyclictest`, tracing) or formally analyzed (WCET), not assumed from design intent alone.

**Related Topics**

- PREEMPT_RT Linux kernel configuration and tuning for robotics
- FreeRTOS and Zephyr RTOS architecture for embedded motor control
- EtherCAT and CAN bus real-time fieldbus protocols
- Lock-free ring buffer implementation patterns in C++
- Formal WCET analysis tools and methodologies
- Functional safety standards (IEC 61508, ISO 13849) for real-time safety-critical robotics
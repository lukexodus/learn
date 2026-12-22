## Concurrency Models: Threads, Async and Actors


### Introduction

**Concurrency** is the composition of independently executing activities whose lifetimes overlap, while **parallelism** is the simultaneous execution of computations on multiple hardware units. A robot software stack is inherently concurrent: sensor drivers, state estimators, planners, controllers, actuators, and network interfaces all make progress on their own schedules, and they must coordinate without corrupting shared data or missing deadlines.

Three dominant models structure this work:

| Model | Unit of concurrency | Scheduling | Communication |
| --- | --- | --- | --- |
| **Threads** | OS thread (preemptively scheduled) | Kernel scheduler | Shared memory plus synchronization primitives |
| **Async (cooperative tasks)** | Task or coroutine (future) | User-space executor/event loop | Channels, futures, shared state on the loop |
| **Actors** | Actor (private state plus mailbox) | Runtime dispatcher | Asynchronous message passing |

**Key Points**

- Robotics workloads mix **hard or firm real-time** loops (motor control at 1 kHz or faster), **soft real-time** loops (perception at 10 to 60 Hz), and **I/O-bound** work (network, disk, service calls). No single model is best for all of them.
- Threads give preemption and true parallelism, async gives cheap multiplexing of I/O waits, and actors give isolation and fault containment.
- Mature robotics systems combine models: for example, a real-time control thread, an async executor for communication, and message-passing between components.
- Real-time guarantees depend on the operating system, scheduler configuration, language runtime, and hardware. [Unverified] Specific latency figures vary widely between platforms and must be measured on the target system.

---

### Foundational Concepts

#### Concurrency Hazards

| Hazard | Description | Robotics consequence |
| --- | --- | --- |
| **Data race** | Unsynchronized concurrent access to the same memory where at least one access is a write | Corrupted pose or sensor buffers, undefined behavior in C/C++ |
| **Race condition** | Outcome depends on timing or interleaving, even without a memory-level data race | Command applied to the wrong state or wrong cycle |
| **Deadlock** | Two or more activities wait for each other forever | Frozen controller or planner |
| **Livelock** | Activities keep reacting to each other without progress | Retry storms between components |
| **Starvation** | A runnable activity never receives resources | Low-priority diagnostics never run, or worse, a control loop is starved |
| **Priority inversion** | A high-priority task waits on a lock held by a low-priority task that is preempted by a medium-priority task | Missed control deadline |

Deadlock requires four conditions (the Coffman conditions): mutual exclusion, hold and wait, no preemption, and circular wait. Breaking any one prevents deadlock, and the most practical tactic is a **global lock ordering** that eliminates circular wait.

#### Real-Time Terminology

- **Period** $T$: the interval between successive activations of a periodic task.
- **Deadline** $D$: the time by which an activation must finish.
- **Jitter**: variation in activation or completion time.
- **Worst-case execution time (WCET)** $C$: an upper bound on execution time.

For a set of $n$ periodic tasks, processor utilization is

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

Under **rate-monotonic scheduling** (fixed priority, shorter period gets higher priority) with deadlines equal to periods, the Liu and Layland bound states that the task set is schedulable if

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches $\ln 2 \approx 0.693$ as $n \to \infty$. This is a sufficient but not necessary condition, so task sets exceeding it may still be schedulable under exact analysis. Under **earliest-deadline-first (EDF)** with $D_i = T_i$ on a single processor, the condition is $U \le 1$.

**Example**

Three tasks: current loop $C=0.1$ ms, $T=1$ ms; velocity loop $C=0.4$ ms, $T=5$ ms; planner $C=8$ ms, $T=50$ ms.

$$U = 0.1 + 0.08 + 0.16 = 0.34$$

The Liu and Layland bound for $n = 3$ is $3(2^{1/3} - 1) \approx 0.780$, so $U = 0.34 \le 0.780$ and the set is schedulable under rate-monotonic priorities on one core, ignoring blocking, context-switch cost, and interrupt overhead.

---

### Model 1: Threads

#### Concept

A **thread** is an independently scheduled flow of control inside a process. Threads in a process share an address space, so they communicate cheaply through shared memory, and they are preemptively scheduled by the operating system, which means they can run in parallel on multiple cores and one blocking call does not stall others.

#### Synchronization Primitives

| Primitive | Purpose | Notes |
| --- | --- | --- |
| **Mutex** | Mutual exclusion over a critical section | Prefer scoped/RAII locking; consider priority-inheritance mutexes for real-time work |
| **Condition variable** | Wait for a predicate to become true | Always wait inside a loop that re-checks the predicate (spurious wakeups are permitted) |
| **Semaphore** | Counting access or signaling | Useful for resource pools and producer/consumer |
| **Read-write lock** | Many readers or one writer | Beneficial when reads dominate; may starve writers depending on policy |
| **Atomic variables** | Lock-free single-word operations | Memory ordering semantics matter |
| **Barrier / latch** | Rendezvous of several threads | Useful for staged startup |

#### Example: Producer/Consumer Sensor Pipeline (C++)

```cpp
#include <condition_variable>
#include <mutex>
#include <queue>
#include <thread>
#include <optional>
#include <vector>
#include <chrono>

struct LidarScan { std::vector<float> ranges; double stamp; };

class BoundedQueue {
public:
    explicit BoundedQueue(size_t cap) : cap_(cap) {}

    // Drops the oldest scan when full: for sensors, fresh data beats complete data
    void push(LidarScan s) {
        std::lock_guard<std::mutex> lk(m_);
        if (q_.size() == cap_) q_.pop();
        q_.push(std::move(s));
        cv_.notify_one();
    }

    std::optional<LidarScan> pop(std::chrono::milliseconds timeout) {
        std::unique_lock<std::mutex> lk(m_);
        if (!cv_.wait_for(lk, timeout, [&]{ return !q_.empty(); }))
            return std::nullopt;               // timed out
        LidarScan s = std::move(q_.front());
        q_.pop();
        return s;
    }

private:
    std::mutex m_;
    std::condition_variable cv_;
    std::queue<LidarScan> q_;
    size_t cap_;
};

void driver_thread(BoundedQueue& q, std::atomic<bool>& run) {
    while (run.load()) {
        LidarScan s = /* read from device */ LidarScan{};
        q.push(std::move(s));
    }
}

void processing_thread(BoundedQueue& q, std::atomic<bool>& run) {
    while (run.load()) {
        if (auto scan = q.pop(std::chrono::milliseconds(100))) {
            /* filter, build occupancy grid, publish */
        }
    }
}
```

Design notes:

- The queue is **bounded** to cap memory and latency, and the push policy drops stale data rather than blocking the driver.
- The pop uses a **timeout**, so the consumer can observe shutdown and detect a dead sensor.
- The predicate lambda handles spurious wakeups.
- Shutdown uses an atomic flag, and a production implementation would also join the threads and wake any blocked waiters.

#### Real-Time Thread Configuration (Linux)

For control loops, the default time-sharing scheduler is usually unsuitable. Typical measures on Linux:

| Measure | Purpose |
| --- | --- |
| `SCHED_FIFO` or `SCHED_RR` policy with a fixed priority | Deterministic preemption by priority |
| `PREEMPT_RT` kernel patch set (mainline-integrated in recent kernels) | Reduces kernel non-preemptible sections |
| `mlockall(MCL_CURRENT | MCL_FUTURE)` | Prevents page faults from swapping |
| Pre-allocation and pre-faulting of memory | Avoids allocation latency in the loop |
| CPU affinity and `isolcpus` | Keeps the control thread off busy cores |
| `PTHREAD_PRIO_INHERIT` mutexes | Mitigates priority inversion |
| Absolute-time sleeps (`clock_nanosleep` with `TIMER_ABSTIME`) | Avoids cumulative drift |

```cpp
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>
#include <time.h>

void* control_loop(void*) {
    const long period_ns = 1'000'000;            // 1 kHz
    timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        // read sensors, compute control law, write actuators (no allocation, no blocking I/O)

        next.tv_nsec += period_ns;
        while (next.tv_nsec >= 1'000'000'000L) {
            next.tv_nsec -= 1'000'000'000L;
            next.tv_sec++;
        }
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);
    }
}

int main() {
    mlockall(MCL_CURRENT | MCL_FUTURE);

    pthread_attr_t attr;
    pthread_attr_init(&attr);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    sched_param sp{}; sp.sched_priority = 80;
    pthread_attr_setschedparam(&attr, &sp);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);

    pthread_t th;
    pthread_create(&th, &attr, control_loop, nullptr);   // typically requires elevated privileges
    pthread_join(th, nullptr);
}
```

Real-time scheduling usually requires elevated capabilities (for example `CAP_SYS_NICE` or an rlimit configuration), and misconfigured `SCHED_FIFO` threads that never yield can starve the rest of the system. Behavior varies by kernel version and configuration.

#### Lock-Free and Wait-Free Communication

When a real-time thread must exchange data with a non-real-time thread, blocking on a mutex that the other side may hold for a long time is hazardous. Common alternatives:

- **Single-producer single-consumer (SPSC) ring buffer** using atomics with acquire/release ordering.
- **Triple buffer** or **seqlock** for "latest value" data such as the current pose.
- **Realtime-safe publisher/box** patterns, as used in `ros2_control` for passing commands to a controller without locking in the update loop.

```cpp
template <typename T, size_t N>
class SpscRing {                        // N should be a power of two for cheap wrapping
public:
    bool push(const T& v) {
        size_t h = head_.load(std::memory_order_relaxed);
        size_t n = (h + 1) & (N - 1);
        if (n == tail_.load(std::memory_order_acquire)) return false;   // full
        buf_[h] = v;
        head_.store(n, std::memory_order_release);
        return true;
    }
    bool pop(T& out) {
        size_t t = tail_.load(std::memory_order_relaxed);
        if (t == head_.load(std::memory_order_acquire)) return false;   // empty
        out = buf_[t];
        tail_.store((t + 1) & (N - 1), std::memory_order_release);
        return true;
    }
private:
    T buf_[N];
    std::atomic<size_t> head_{0}, tail_{0};
};
```

This is correct only for exactly one producer thread and one consumer thread, and it can hold at most $N - 1$ elements.

**Strengths of threads:** true parallelism, preemption, direct mapping to real-time OS priorities, mature tooling (debuggers, profilers, ThreadSanitizer).

**Weaknesses:** shared-state bugs are hard to reproduce, each thread has stack and kernel overhead (so thousands of threads are costly), and context switches add latency and jitter.

---

### Model 2: Async (Cooperative Concurrency)

#### Concept

In the **async** model, a task runs until it reaches an `await` (a suspension point), at which point it yields control to a scheduler (an **event loop** or **executor**) that runs other ready tasks. Tasks are cheap, often only a small heap-allocated state machine, so a single thread can multiplex thousands of I/O waits. Because scheduling is **cooperative**, a task that does not yield blocks every other task on the same executor thread.

```mermaid
flowchart LR
    T1[Task A<br/>await service call] -->|suspend| EL[Event Loop / Executor]
    T2[Task B<br/>await topic message] -->|suspend| EL
    T3[Task C<br/>await timer] -->|suspend| EL
    IO[OS readiness events<br/>epoll, kqueue, IOCP] --> EL
    EL -->|resume ready task| T1
    EL -->|resume ready task| T2
    EL -->|resume ready task| T3
```

#### Key Constructs

| Construct | Meaning |
| --- | --- |
| **Coroutine / async function** | A function that can suspend and resume |
| **Future / promise / awaitable** | A placeholder for a result not yet available |
| **Executor / event loop** | Runs ready tasks; may be single-threaded or a thread pool |
| **Task spawning** | Schedules a coroutine to run concurrently |
| **Cancellation** | Aborting a task at its next suspension point |
| **Timeouts** | Bounding an await with a deadline |
| **Async channels / queues** | Task-to-task communication |

#### Example: Python `asyncio` Fleet Monitor

```python
import asyncio
import random

async def read_battery(robot_id: str) -> float:
    await asyncio.sleep(random.uniform(0.05, 0.3))   # stand-in for a network call
    return random.uniform(10.0, 100.0)

async def monitor(robot_id: str, queue: asyncio.Queue, stop: asyncio.Event):
    while not stop.is_set():
        try:
            level = await asyncio.wait_for(read_battery(robot_id), timeout=0.25)
            await queue.put((robot_id, level))
        except asyncio.TimeoutError:
            await queue.put((robot_id, None))         # report unreachable
        await asyncio.sleep(1.0)

async def aggregator(queue: asyncio.Queue, stop: asyncio.Event):
    while not stop.is_set():
        try:
            robot_id, level = await asyncio.wait_for(queue.get(), timeout=1.0)
        except asyncio.TimeoutError:
            continue
        status = "UNREACHABLE" if level is None else f"{level:5.1f}%"
        print(f"{robot_id}: {status}")

async def main():
    stop = asyncio.Event()
    queue: asyncio.Queue = asyncio.Queue(maxsize=100)
    robots = [f"amr-{i}" for i in range(20)]

    async with asyncio.TaskGroup() as tg:             # Python 3.11+: structured concurrency
        for r in robots:
            tg.create_task(monitor(r, queue, stop))
        tg.create_task(aggregator(queue, stop))
        await asyncio.sleep(5)
        stop.set()

asyncio.run(main())
```

Twenty monitors plus an aggregator run on one thread. The `TaskGroup` provides **structured concurrency**: the block does not exit until all child tasks finish, and an unhandled failure in one child cancels the others.

#### Example: Rust `tokio` Task with Select

```rust
use std::time::Duration;
use tokio::{select, sync::mpsc, time};

#[derive(Debug)]
enum Command { Stop, SetSpeed(f32) }

async fn drive_loop(mut rx: mpsc::Receiver<Command>) {
    let mut tick = time::interval(Duration::from_millis(20));   // 50 Hz
    let mut speed = 0.0_f32;

    loop {
        select! {
            _ = tick.tick() => {
                // send speed to motor driver (must not block)
                let _ = speed;
            }
            cmd = rx.recv() => match cmd {
                Some(Command::SetSpeed(v)) => speed = v,
                Some(Command::Stop) | None => break,
            }
        }
    }
}
```

`select!` waits on several futures and proceeds with the first ready one. Remember that unchosen branches are dropped (cancelled), so operations inside them must be cancellation-safe.

#### Async in ROS 2

ROS 2 uses **executors** that dispatch subscription, timer, service, and action callbacks:

| Executor | Behavior |
| --- | --- |
| `SingleThreadedExecutor` | Callbacks run sequentially on one thread |
| `MultiThreadedExecutor` | Callbacks run on a thread pool, governed by callback groups |
| **Callback groups** | `MutuallyExclusive` (callbacks never overlap) or `Reentrant` (may run concurrently) |

In `rclpy`, service clients can be awaited, and a blocking call inside a callback on a single-threaded executor can deadlock if the response must be processed by that same executor. Executor internals and defaults differ between ROS 2 distributions, so check the documentation for the version in use.

#### The Blocking Problem

An `async` runtime is only responsive if tasks never perform long **CPU-bound** or **blocking** work on the executor thread. Typical remedies:

| Problem | Remedy |
| --- | --- |
| Blocking file or device read | Run in a worker thread pool (`asyncio.to_thread`, `tokio::task::spawn_blocking`) |
| Heavy computation (point-cloud filtering, inference) | Offload to a thread pool, process pool, or GPU queue |
| Blocking lock held across `await` | Use an async-aware mutex, or restructure to avoid holding locks over suspension points |

Async functions can also cause the **function color** problem: async and synchronous code do not compose freely, so libraries often need separate interfaces for both.

**Strengths of async:** very cheap concurrency for I/O-bound work, structured cancellation and timeouts, fewer data races when confined to one thread.

**Weaknesses:** cooperative scheduling gives no preemption (so no hard real-time guarantee by itself), debugging stack traces can be opaque, and CPU-bound work needs explicit offloading.

---

### Model 3: Actors

#### Concept

The **actor model** structures a program as many independent **actors**. Each actor has:

1. **Private state**, never shared directly.
2. A **mailbox** (queue of incoming messages).
3. **Behavior**: on each message, an actor may update its state, send messages to other actors, and create new actors.

An actor processes **one message at a time**, which removes the need for locks on its private state. Actors communicate only by **asynchronous message passing**, and addresses (references) to other actors are the only handles available.

```mermaid
flowchart LR
    subgraph A1[Actor: Localizer]
        M1[Mailbox] --> S1[Private state: pose estimate]
    end
    subgraph A2[Actor: Planner]
        M2[Mailbox] --> S2[Private state: current goal, path]
    end
    subgraph A3[Actor: MotorDriver]
        M3[Mailbox] --> S3[Private state: speed setpoint]
    end
    A1 -- PoseUpdate --> M2
    A2 -- VelocityCommand --> M3
    A3 -- Fault --> M2
```

#### Core Properties

| Property | Description |
| --- | --- |
| **Isolation** | No shared mutable state between actors |
| **Location transparency** | Sending to a local or remote actor uses the same address abstraction (in runtimes that support distribution) |
| **Supervision** | A parent actor monitors children and decides to restart, stop, or escalate on failure ("let it crash") |
| **Backpressure and mailbox policy** | Bounded or unbounded mailboxes, drop or block policies; unbounded mailboxes can exhaust memory |
| **Ordering** | Messages between a given pair of actors are typically delivered in send order, but there is usually no global ordering guarantee |

#### Example: Python Actor from First Principles

```python
import asyncio
from dataclasses import dataclass

@dataclass
class SetSpeed:  value: float
@dataclass
class GetSpeed:  reply: asyncio.Future
@dataclass
class Stop:      pass

class MotorActor:
    def __init__(self):
        self._mailbox: asyncio.Queue = asyncio.Queue(maxsize=64)
        self._speed = 0.0                  # private state, touched only inside _run
        self._task = asyncio.create_task(self._run())

    async def tell(self, msg):             # fire-and-forget
        await self._mailbox.put(msg)

    async def ask(self) -> float:          # request/response via a future
        fut = asyncio.get_running_loop().create_future()
        await self._mailbox.put(GetSpeed(fut))
        return await fut

    async def _run(self):
        while True:
            msg = await self._mailbox.get()
            match msg:
                case SetSpeed(v):
                    self._speed = max(-1.0, min(1.0, v))   # clamp
                case GetSpeed(reply):
                    reply.set_result(self._speed)
                case Stop():
                    self._speed = 0.0
                    return

async def main():
    motor = MotorActor()
    await motor.tell(SetSpeed(0.6))
    print(await motor.ask())               # 0.6
    await motor.tell(Stop())

asyncio.run(main())
```

This sketch shows the pattern, and it omits supervision, error handling, and shutdown. Because `_speed` is only accessed from `_run`, the mailbox serializes all access.

#### Example: Supervision Strategy (Conceptual)

```text
Supervisor: RobotSupervisor
  strategy: one-for-one, max 3 restarts per 10 s
  children:
    - LidarDriverActor      on crash -> restart
    - LocalizerActor        on crash -> restart, then request pose re-init
    - MotorDriverActor      on crash -> command safe stop, then restart
  on restart limit exceeded -> escalate to MissionActor -> enter SAFE_MODE
```

Common restart strategies are **one-for-one** (restart only the failed child), **one-for-all** (restart all siblings), and **escalate** (hand the failure to the parent). Restarting a stateful actor requires deciding whether to recover state from a checkpoint, rebuild it from sensors, or start clean.

#### Actor Frameworks

| Ecosystem | Examples | Notes |
| --- | --- | --- |
| Erlang/Elixir (BEAM) | OTP `GenServer`, `Supervisor` | Pioneering supervision model, lightweight processes, pre-emptive scheduling by the VM; Nerves targets embedded devices |
| JVM | Akka, Apache Pekko | Typed actors, clustering |
| Rust | Actix, Ractor, and others | Often built on `tokio` |
| Python | Ray actors, Thespian, Pykka | Ray actors are process-based and suited to distributed workloads |
| C++ | CAF (C++ Actor Framework) | Typed actors with a work-stealing scheduler |
| Robotics | ROS 2 nodes as *actor-like* components, Orocos/RTT components, and CAF-based systems | [Inference] ROS nodes exchange messages through topics, services, and actions with isolated process or component state, so they resemble actors, but ROS does not enforce one-message-at-a-time semantics or provide built-in supervision |

#### Robotics Fit

The actor style maps naturally to robotics architectures:

- **Components with owned state**: a gripper actor owns the gripper state machine and nothing else touches it.
- **Fault containment**: a crashed perception actor can be restarted without taking down the motor driver.
- **Distribution**: the same message protocol works whether actors share a computer or run across a fleet.
- **Auditability**: a message log supports replay and debugging.

**Strengths of actors:** eliminates most shared-state races, natural fault isolation and recovery, scales from one machine to a cluster.

**Weaknesses:** message passing adds latency and copying overhead, mailbox growth can hide overload (so backpressure design matters), request/response patterns can create **deadlock by circular `ask`** (actor A waits for B while B waits for A), and the model alone does not give hard real-time guarantees. Debugging requires message tracing tools.

---

### Comparative Analysis

| Criterion | Threads | Async | Actors |
| --- | --- | --- | --- |
| Scheduling | Preemptive (OS) | Cooperative (runtime) | Runtime-dependent (often preemptive or fair) |
| Parallelism | Yes (multi-core) | Single thread by default; multi-thread executors available | Yes, if the dispatcher uses multiple threads |
| Per-unit cost | High (stack, kernel object) | Very low | Low |
| Shared state | Allowed, needs locks | Mostly avoided or confined to one thread | Not shared by design |
| Typical failure mode | Data races, deadlock, priority inversion | Blocked event loop, cancellation bugs | Mailbox overflow, `ask` deadlock, message ordering assumptions |
| Hard real-time suitability | Best (with an RT OS and discipline) | Poor alone | Poor alone, workable if actor runs on an RT thread |
| I/O multiplexing | Needs many threads or non-blocking I/O | Excellent | Good |
| Fault isolation | Weak (shared process memory) | Weak to moderate | Strong |
| Debuggability | Mature tools, hard bugs | Opaque stack traces | Needs message tracing |

#### Selection Guide

| Workload | Recommended model |
| --- | --- |
| 1 kHz motor or servo loop | Dedicated real-time thread with lock-free I/O |
| Many concurrent network or service connections | Async |
| Camera, lidar, and IMU drivers with blocking vendor SDKs | One thread per device |
| Heavy perception or planning computation | Thread pool or process pool, possibly GPU queues |
| Long-lived stateful components that must survive faults | Actors or process-isolated components with supervision |
| Fleet coordination and cloud communication | Async or actors |
| Behavior coordination at 10 to 100 Hz | Single-threaded tick loop (behavior tree or state machine) fed by queues |

---

### Hybrid Architecture for a Mobile Manipulator

```mermaid
flowchart TD
    subgraph RT[Real-time domain: SCHED_FIFO threads, isolated cores]
        CL[Control loop 1 kHz]
        EC[Fieldbus master cycle]
    end
    subgraph NRT[Non-real-time domain]
        subgraph EX[Async executor]
            ROS[ROS 2 communication]
            CLOUD[Cloud and fleet link]
        end
        subgraph ACT[Actor-style components]
            PER[Perception]
            PLN[Planner]
            MSN[Mission supervisor]
        end
        subgraph POOL[Worker thread pool / GPU queue]
            INF[Neural inference]
            PCL[Point-cloud processing]
        end
    end
    CL <-->|lock-free buffers| ROS
    EC --> CL
    ROS <--> PER
    ROS <--> PLN
    PER --> INF
    PER --> PCL
    MSN -->|supervises| PER
    MSN -->|supervises| PLN
    MSN -->|safe-stop request| CL
```

Design principles for this layout:

1. **Isolate the real-time domain.** Its threads never allocate, never take unbounded locks, and never wait on non-real-time code.
2. **Cross the boundary with lock-free structures**, and treat the boundary data as latest-value or bounded-queue semantics.
3. **Keep a watchdog**: if the non-real-time side stops updating commands, the real-time loop should decay to a safe state (hold position or brake) after a timeout.
4. **Offload heavy compute** from async executors and from the control loop.
5. **Supervise non-critical components**, and let a mission-level supervisor choose degraded or safe behaviors on failure.
6. **Keep safety functions separate**: certified safety controllers or safety-rated channels handle emergency stop and protective stops, independent of these software models.

---

### Memory Models and Ordering (Threads and Atomics)

Compilers and CPUs reorder memory operations. Languages therefore define a **memory model** specifying which reorderings are visible to other threads. Key C++/Rust-style orderings:

| Ordering | Guarantee |
| --- | --- |
| `relaxed` | Atomicity only; no ordering with other operations |
| `acquire` (load) | Later reads and writes are not moved before this load |
| `release` (store) | Earlier reads and writes are not moved after this store |
| `acq_rel` | Both, for read-modify-write operations |
| `seq_cst` | A single total order of all sequentially consistent operations; the default and simplest, with a possible cost on some architectures |

A release-store paired with an acquire-load on the same atomic creates a **happens-before** relationship: all writes made before the release are visible to the thread that observes the stored value through the acquire. This is the mechanism used by the SPSC ring above. Lock-free code is difficult to verify, so use well-tested libraries and tools such as ThreadSanitizer where possible.

---

### Safety and Correctness Practices

| Practice | Rationale |
| --- | --- |
| Prefer **message passing or immutable data** between components | Reduces shared mutable state |
| Use **RAII/scoped locks** and keep critical sections short | Avoids forgotten unlocks and long blocking |
| Define and document a **lock hierarchy** | Prevents circular wait |
| Never call unknown or user callbacks while holding a lock | Avoids reentrancy deadlocks |
| Make **timeouts** explicit on every wait | Converts silent hangs into diagnosable faults |
| Use **bounded queues** with an explicit overflow policy | Prevents unbounded latency and memory growth |
| Stamp messages with **timestamps and sequence numbers** | Detects staleness and reordering |
| Run **ThreadSanitizer, AddressSanitizer, and stress tests** | Surfaces races and memory errors |
| Measure **latency and jitter** under load on the target hardware (for example with `cyclictest` on Linux) | Real-time claims need evidence |
| Add **watchdogs and heartbeats** | Detects stalled tasks or actors |
| Prefer **structured concurrency** (scoped task groups) | Ensures task lifetimes and error propagation are well defined |

**Common pitfalls**

- Holding a mutex while performing blocking I/O or publishing a message.
- Calling a blocking function in an async task, which stalls every task on that executor thread.
- Assuming that single-threaded async code is free of logic races: interleavings at `await` points can still produce inconsistent state.
- Using an unbounded actor mailbox where a sensor producer outpaces a slow consumer.
- Sleeping with relative delays in periodic loops, which accumulates drift. Use absolute deadlines.
- Treating a data race as "benign": in C and C++ it is undefined behavior.
- Mixing priorities without addressing priority inversion.

---

**Conclusion**

Threads, async tasks, and actors answer different questions. Threads provide preemptive, parallel execution and are the foundation for real-time control. Async provides cheap, cooperative multiplexing for I/O-heavy communication layers. Actors provide isolation, supervision, and a message-based structure that scales across components and machines. Robotics systems generally need all three: a small, carefully configured real-time core, an async or executor-driven communication layer, and well-isolated higher-level components. The key engineering disciplines are minimizing shared mutable state, bounding every queue and wait, separating real-time from non-real-time domains, and verifying timing behavior by measurement on the target platform.

**Related Topics**

- Real-time operating systems and `PREEMPT_RT` tuning
- Priority inversion, priority inheritance, and priority ceiling protocols
- Lock-free data structures and C++/Rust memory models
- ROS 2 executors, callback groups, and `ros2_control` real-time design
- Structured concurrency and cancellation in Python, Rust, and Kotlin
- Supervision trees and fault-tolerant design (Erlang/OTP patterns)
- Schedulability analysis: rate-monotonic, EDF, and response-time analysis
- Zero-copy and shared-memory transport for high-bandwidth sensor data
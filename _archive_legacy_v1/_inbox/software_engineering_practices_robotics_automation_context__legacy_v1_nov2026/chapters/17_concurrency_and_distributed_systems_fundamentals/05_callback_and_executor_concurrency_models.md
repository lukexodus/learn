## Callback and Executor Concurrency Models


Robotic and automation software is overwhelmingly **event-driven**. A lidar driver delivers a scan, a timer fires a control tick, a service request arrives, an action goal is cancelled, a network socket becomes readable. The program does not know when these events occur, so it registers functions (**callbacks**) to be invoked when they do, and delegates the question of *which thread runs which callback, and when* to a scheduling component usually called an **executor**, **event loop**, or **dispatcher**. Together, callbacks and executors form one of the most widely used concurrency models in robotics middleware (ROS 2's `rclcpp` and `rclpy`), GUI frameworks, Node.js, Python's `asyncio`, and embedded firmware main loops.

This reference covers the theory of event-driven execution, callback mechanics, executor designs, callback groups, the ROS 2 executor family, Python `asyncio` and thread-pool integration, the failure modes specific to this model (blocking, starvation, re-entrancy, deadlock), latency analysis, real-time considerations, and testing.

**Key Points**

- A **callback** is a function registered with a framework that invokes it later, on a thread the framework chooses. The caller of the registration does not control when or where it runs.
- An **executor** owns the wait-and-dispatch loop: it waits for ready events, selects ready callbacks according to a policy, and runs them on one or more threads.
- A **single-threaded executor** serializes all callbacks, which removes data races between callbacks at the cost of head-of-line blocking. A **multi-threaded executor** gains parallelism but reintroduces the need for synchronization unless callbacks are placed in mutually exclusive groups.
- **Never block inside a callback.** Blocking stalls every other callback that shares the thread and can produce deadlock when the awaited event must be delivered by that same thread.
- Callback execution time, not message rate alone, determines latency. Long callbacks inflate the response time of everything queued behind them.
- Exact scheduling order, fairness, and thread-safety guarantees vary by framework, language binding, and version. Verify against the documentation of the release you use.

---

### Foundations

#### Terminology

| Term | Meaning |
| --- | --- |
| Event | An occurrence the program reacts to (message arrival, timer expiry, I/O readiness, cancellation) |
| Callback (handler) | A function registered to run in response to an event |
| Event loop | A loop that waits for events and dispatches callbacks |
| Executor | The component that schedules and runs callbacks, possibly across several threads |
| Reactor pattern | An event demultiplexer waits on many sources and dispatches handlers synchronously |
| Proactor pattern | The operating system performs the I/O asynchronously and notifies the program on completion |
| Run-to-completion | A callback is not preempted by another callback on the same thread |
| Callback group | A set of callbacks with a shared concurrency rule (mutually exclusive or reentrant) |
| Wait set | The set of event sources an executor is currently waiting on |
| Head-of-line blocking | A slow callback delays all callbacks queued behind it |

#### Inversion of Control

In conventional code the programmer calls library functions. In callback-based code the framework calls the programmer's functions. This is **inversion of control**: the framework owns the main loop, and user code is a set of handlers. The consequence for concurrency is that the programmer writes *handlers*, not threads, and correctness depends on the framework's rules for how handlers may overlap.

#### Concurrency vs. Parallelism

- **Concurrency** is structuring a program as independently progressing tasks, which may interleave on a single thread.
- **Parallelism** is executing multiple tasks literally at the same time on multiple cores.

A single-threaded event loop is concurrent but not parallel. It can have thousands of pending operations while executing only one callback at a time.

---

### The Event Loop and Reactor Pattern

#### Core Loop

```mermaid
flowchart TD
    A[Start loop] --> B[Wait for events: timers, I/O, messages]
    B --> C{Any source ready?}
    C -->|No| B
    C -->|Yes| D[Select ready callback by policy]
    D --> E[Run callback to completion]
    E --> F{Shutdown requested?}
    F -->|No| B
    F -->|Yes| G[Stop]
```

Conceptually:

$$\text{loop: } \text{ready} \leftarrow \text{wait}(\text{sources}); \quad \forall\, c \in \text{select}(\text{ready}): \text{run}(c)$$

#### Minimal Event Loop from Scratch

**Example**

```python
import heapq
import itertools
import time
from collections import deque

class MiniLoop:
    """A single-threaded loop with ready callbacks and timers."""
    def __init__(self):
        self._ready: deque = deque()
        self._timers: list = []                 # heap of (when, seq, callback)
        self._seq = itertools.count()           # tie-breaker so callbacks are never compared
        self._stopped = False

    def call_soon(self, cb, *args):
        self._ready.append((cb, args))

    def call_later(self, delay: float, cb, *args):
        heapq.heappush(self._timers, (time.monotonic() + delay, next(self._seq), cb, args))

    def stop(self):
        self._stopped = True

    def run(self):
        while not self._stopped:
            now = time.monotonic()
            while self._timers and self._timers[0][0] <= now:     # move expired timers to ready
                _, _, cb, args = heapq.heappop(self._timers)
                self._ready.append((cb, args))
            if self._ready:
                cb, args = self._ready.popleft()
                cb(*args)                                          # run to completion, no preemption
            elif self._timers:
                time.sleep(max(0.0, self._timers[0][0] - time.monotonic()))
            else:
                break                                              # nothing left to do

loop = MiniLoop()
order = []
loop.call_later(0.02, lambda: order.append("timer 20ms"))
loop.call_later(0.01, lambda: order.append("timer 10ms"))
loop.call_soon(lambda: order.append("immediate"))
loop.run()
print(order)
```

**Output**



```
['immediate', 'timer 10ms', 'timer 20ms']
```

Two properties to note: callbacks never overlap because there is only one thread, and a callback that never returns freezes the entire loop. Real event loops use operating-system facilities such as `epoll`, `kqueue`, or `select` to sleep until I/O readiness instead of `time.sleep`.

#### Reactor vs. Proactor

| Aspect | Reactor | Proactor |
| --- | --- | --- |
| Who performs I/O | The application, after readiness is signaled | The operating system, which signals completion |
| Notification | "You can now read without blocking" | "The read finished, here is the data" |
| Typical mechanisms | `select`, `epoll`, `kqueue` | Windows IOCP, Linux `io_uring` |
| Common frameworks | Node.js (libuv abstracts both), Python `asyncio` selector loop | Boost.Asio on Windows (IOCP) |

---

### Callback Mechanics

#### Registration and Lifetime

A registered callback captures a function plus, usually, some context (a bound method, a closure, a `this` pointer). Three lifetime hazards follow:

1. **Dangling context**: the object that owns the callback is destroyed while the callback is still registered, producing a use-after-free in C++. Mitigate with `shared_ptr`/`weak_ptr` capture, explicit unregistration in destructors, or framework-managed lifetimes.
2. **Captured-variable mutation**: a closure captures a variable by reference and the variable changes before the callback runs.
3. **Leaked registrations**: handlers that are never removed keep objects alive and accumulate over time.

**Example (safe member callback in C++ with `weak_ptr`)**

```cpp
#include <functional>
#include <memory>

class Sensor : public std::enable_shared_from_this<Sensor> {
public:
    void start(std::function<void(std::function<void()>)> post_to_loop) {
        std::weak_ptr<Sensor> weak = weak_from_this();
        post_to_loop([weak] {
            if (auto self = weak.lock()) {   // object still alive: extend its life for this call
                self->on_data();
            }                                // destroyed meanwhile: callback quietly does nothing
        });
    }
    void on_data() { /* handle sample */ }
};
```

The object must be owned by a `std::shared_ptr` when `start` is called. Calling `weak_from_this()` on an object not owned by a `shared_ptr` is invalid.

#### Callback Hell and Flow Control

Nested callbacks make sequential logic hard to read and error handling easy to forget.

```python
# Nested callbacks: each step's continuation is buried in the previous step
def grasp_sequence(arm, done):
    arm.move_to_pregrasp(lambda ok1:
        arm.close_gripper(lambda ok2:
            arm.lift(lambda ok3: done(ok1 and ok2 and ok3))))
```

The same logic with coroutines reads sequentially while remaining non-blocking:

```python
async def grasp_sequence(arm) -> bool:
    ok1 = await arm.move_to_pregrasp()
    ok2 = await arm.close_gripper()
    ok3 = await arm.lift()
    return ok1 and ok2 and ok3
```

Alternatives to raw nested callbacks include futures/promises, coroutines (`async`/`await`, C++20 coroutines), explicit finite state machines, and behavior trees.

#### Error Propagation

A callback has no caller to receive its exception. Consequences depend on the framework: an uncaught exception may be logged and swallowed, may terminate the loop, or may terminate the process. Always decide explicitly:

- catch exceptions at the callback boundary,
- report them through a logging or diagnostics channel,
- transition the component to a safe state when the failure affects actuation.

---

### Executor Designs

#### Single-Threaded Executor

All callbacks run on one thread, one at a time.

| Advantage | Disadvantage |
| --- | --- |
| No data races between callbacks, so no locks for shared state | One slow or blocked callback stalls everything |
| Deterministic ordering is easier to reason about | No use of multiple cores |
| Simple to debug | A synchronous wait for a result delivered by the same loop deadlocks |

#### Multi-Threaded Executor (Thread Pool)

A pool of worker threads takes ready callbacks. Parallelism improves throughput and isolates slow callbacks from fast ones, but callbacks may now run simultaneously and race on shared members unless the framework's grouping rules prevent it.

#### Thread-per-Component and Strand Executors

- **Thread-per-component**: each component (node, actor) gets its own loop thread. Isolation is strong and cross-component communication uses queues.
- **Strand** (Boost.Asio): handlers submitted to the same strand never run concurrently, even on a multi-threaded pool. A strand provides per-object serialization without a dedicated thread.

```cpp
#include <boost/asio.hpp>
#include <thread>
#include <vector>

namespace asio = boost::asio;

int main() {
    asio::io_context ctx;
    auto strand = asio::make_strand(ctx);
    long counter = 0;                                   // protected by the strand, no mutex needed

    for (int i = 0; i < 1000; ++i) {
        asio::post(strand, [&counter] { ++counter; });  // serialized even with many threads
    }

    std::vector<std::thread> pool;
    for (int i = 0; i < 4; ++i) pool.emplace_back([&ctx] { ctx.run(); });
    for (auto& t : pool) t.join();
    // counter == 1000
}
```

The strand provides mutual exclusion and ordering of handlers, and it gives the needed memory visibility between them. Handlers posted to *different* strands, or to no strand, may run in parallel.

#### Comparison

| Model | Parallelism | Shared-state safety | Main risk |
| --- | --- | --- | --- |
| Single-threaded loop | None | Automatic between callbacks | Head-of-line blocking, self-deadlock |
| Multi-threaded pool, no grouping | High | Must be provided by the programmer | Data races |
| Multi-threaded pool with mutually exclusive groups / strands | Between groups | Automatic within a group | Wrong grouping choice |
| Thread per component | Between components | Automatic within a component | Thread count, cross-thread messaging cost |
| Static / priority-scheduled executor | Configurable | Depends on design | Configuration complexity |

---

### ROS 2 Executors and Callback Groups

ROS 2 separates *what a node does* from *how its callbacks are scheduled*. Nodes register subscriptions, timers, services, clients, and action servers. Executors run the resulting callbacks. The details below describe the general design. Specific class names, defaults, and behaviors vary across ROS 2 distributions, so consult the documentation for your release.

#### Callback Sources

| Source | Triggers a callback when |
| --- | --- |
| Subscription | A message arrives on a topic |
| Timer | The period elapses |
| Service server | A request arrives |
| Service client | A response arrives |
| Action server | A goal, cancel request, or result request arrives |
| Guard condition / waitable | An application-defined or internal event is signaled |

#### Executor Family

| Executor | Language | Behavior summary |
| --- | --- | --- |
| `SingleThreadedExecutor` | C++ and Python | Runs all callbacks on the thread that calls `spin` |
| `MultiThreadedExecutor` | C++ and Python | Uses a configurable pool of threads, respecting callback groups |
| `StaticSingleThreadedExecutor` | C++ | Single thread, with the wait-set structure built once. It assumes the entity set does not change after spin starts, reducing per-iteration overhead |
| `EventsExecutor` | C++ (and newer Python) | Event-queue-driven instead of rebuilding and scanning a wait set each iteration. Availability and maturity depend on the distribution |

**Example (spinning nodes on different executors, Python)**

```python
import rclpy
from rclpy.executors import SingleThreadedExecutor, MultiThreadedExecutor
from rclpy.node import Node

def main():
    rclpy.init()
    node_a, node_b = Node('node_a'), Node('node_b')

    # One executor may spin multiple nodes
    executor = MultiThreadedExecutor(num_threads=4)
    executor.add_node(node_a)
    executor.add_node(node_b)
    try:
        executor.spin()
    finally:
        executor.shutdown()
        node_a.destroy_node()
        node_b.destroy_node()
        rclpy.shutdown()

if __name__ == '__main__':
    main()
```

#### Callback Groups

A callback group defines how callbacks *within the group* may overlap:

| Group type | Rule |
| --- | --- |
| `MutuallyExclusiveCallbackGroup` | At most one callback of the group runs at any moment |
| `ReentrantCallbackGroup` | Callbacks of the group may run concurrently, including several invocations of the same callback |

Callbacks in *different* groups may run in parallel when the executor has multiple threads. A node's default group is mutually exclusive. With a single-threaded executor, groups make no observable difference because only one callback runs at a time anyway.

```mermaid
flowchart LR
    subgraph G1[Mutually Exclusive Group - default]
        S1[Pose Subscription]
        T1[Control Timer]
    end
    subgraph G2[Reentrant Group]
        SV[Service Server]
        CL[Service Client Response]
    end
    EX[MultiThreadedExecutor - 4 threads] --> G1
    EX --> G2
    G1 -. serialized within group .-> W1[Worker thread 1]
    G2 -. may run in parallel .-> W2[Worker thread 2]
    G2 -. may run in parallel .-> W3[Worker thread 3]
```

**Example (assigning callbacks to groups)**

```python
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.node import Node
from std_msgs.msg import String
from std_srvs.srv import Trigger

class Controller(Node):
    def __init__(self):
        super().__init__('controller')
        self.state_group = MutuallyExclusiveCallbackGroup()   # protects self.pose and control logic
        self.io_group = ReentrantCallbackGroup()              # independent, re-entrant-safe work

        self.pose = None
        self.create_subscription(String, 'pose', self.on_pose, 10,
                                 callback_group=self.state_group)
        self.create_timer(0.02, self.control_tick, callback_group=self.state_group)
        self.create_service(Trigger, 'status', self.on_status,
                            callback_group=self.io_group)

    def on_pose(self, msg):
        self.pose = msg.data        # safe: same group as control_tick, never concurrent with it

    def control_tick(self):
        _ = self.pose               # reads state without a lock

    def on_status(self, request, response):
        response.success = True     # must not touch self.pose without synchronization
        return response
```

Here `on_pose` and `control_tick` are serialized by the shared mutually exclusive group, so the pose needs no mutex. `on_status` may run concurrently with either, so it must not touch `self.pose` unprotected.

#### The Synchronous-Call Deadlock

The most common failure with this model is calling a service synchronously from inside a callback while the thread that would process the response is the one currently blocked.

**Example (problematic)**

```python
class Bad(Node):
    def __init__(self):
        super().__init__('bad')
        self.cli = self.create_client(Trigger, 'toggle')
        self.create_timer(1.0, self.tick)            # timer in the default, mutually exclusive group

    def tick(self):
        result = self.cli.call(Trigger.Request())    # waits for the response inside a callback
```

With a single-threaded executor the response callback can never run, because the only thread is blocked in `tick`. With a multi-threaded executor, it can still deadlock when the timer and the client share one mutually exclusive group, since the response callback belongs to the same group and cannot start while `tick` is running.

**Fix 1: asynchronous call with a completion callback**

```python
    def tick(self):
        future = self.cli.call_async(Trigger.Request())
        future.add_done_callback(self.on_reply)       # returns immediately, never blocks the executor

    def on_reply(self, future):
        self.get_logger().info(f'toggle result: {future.result().success}')
```

**Fix 2: separate callback groups and a multi-threaded executor**

```python
        self.client_group = ReentrantCallbackGroup()
        self.cli = self.create_client(Trigger, 'toggle', callback_group=self.client_group)
        self.create_timer(1.0, self.tick, callback_group=MutuallyExclusiveCallbackGroup())
        # Spin with MultiThreadedExecutor so another thread can deliver the response
```

Fix 1 is generally preferable, since blocking a callback has latency costs even when it does not deadlock.

#### Timers and Drift

A timer callback that takes longer than its period causes missed or delayed ticks. Some implementations run late callbacks back-to-back to catch up, and others skip. The behavior depends on the client library and on timer mode. Measure actual period jitter in your target setup instead of assuming it.

**Example (timing instrumentation)**

```python
import time

class TimedNode(Node):
    def __init__(self):
        super().__init__('timed')
        self.last = None
        self.create_timer(0.01, self.tick)           # 100 Hz nominal

    def tick(self):
        now = time.monotonic()
        if self.last is not None:
            jitter_ms = (now - self.last - 0.01) * 1000.0
            if abs(jitter_ms) > 2.0:
                self.get_logger().warn(f'period jitter {jitter_ms:+.2f} ms')
        self.last = now
```

#### Message Queues Between DDS and Callbacks

Each subscription has a queue (its history depth) between the middleware and the executor. If callbacks take longer than the message interval, the queue fills, and the history policy determines what happens: with `KEEP_LAST` the oldest messages are discarded, so the callback processes the newest data at the cost of skipped samples. The controller should therefore not assume it sees every message.

---

### Python `asyncio` and Hybrid Models

#### Coroutines on an Event Loop

`asyncio` runs coroutines cooperatively on a single-threaded event loop. A coroutine runs until it reaches an `await` on something not yet ready, at which point control returns to the loop, which may run other tasks.

**Example**

```python
import asyncio

async def read_sensor(name: str, period: float, n: int, out: list):
    for i in range(n):
        await asyncio.sleep(period)          # yields to the loop
        out.append(f'{name}:{i}')

async def main():
    out: list[str] = []
    await asyncio.gather(
        read_sensor('imu', 0.01, 3, out),
        read_sensor('lidar', 0.025, 2, out),
    )
    print(out)

asyncio.run(main())
```

**Output**



```
['imu:0', 'imu:1', 'lidar:0', 'imu:2', 'lidar:1']
```

The interleaving follows the timers. Exact ordering can vary slightly when timers expire close together.

#### Blocking Calls Stall the Loop

**Example (problem)**

```python
import asyncio, time

async def heartbeat():
    for _ in range(5):
        print('heartbeat')
        await asyncio.sleep(0.1)

async def bad_task():
    time.sleep(0.5)            # blocks the whole loop: no heartbeat for 0.5 s

async def main():
    await asyncio.gather(heartbeat(), bad_task())
```

**Fix: offload blocking work to a thread or process pool**

```python
import asyncio, time

def blocking_planner(goal):
    time.sleep(0.5)            # stands in for CPU-heavy planning or a blocking driver call
    return f'plan to {goal}'

async def good_task():
    loop = asyncio.get_running_loop()
    plan = await loop.run_in_executor(None, blocking_planner, 'dock')   # default thread pool
    print(plan)

async def main():
    await asyncio.gather(heartbeat(), good_task())    # heartbeat continues during planning
```

For CPU-bound Python work, a thread pool is limited by the Global Interpreter Lock in standard CPython builds, so a `ProcessPoolExecutor` or native code that releases the GIL is usually needed to gain real parallelism.

#### Bridging Threads and the Loop

Event loops are generally not thread-safe. Code on another thread must not touch loop objects directly.

```python
import asyncio
import threading

loop = asyncio.new_event_loop()
threading.Thread(target=loop.run_forever, daemon=True).start()

def from_other_thread(callback):
    loop.call_soon_threadsafe(callback)              # the only safe entry point for plain callbacks

async def coro():
    return 42

future = asyncio.run_coroutine_threadsafe(coro(), loop)   # schedule a coroutine from another thread
print(future.result(timeout=1.0))                          # 42
```

Mixing loops and threads is a frequent source of races. Keep the number of crossing points small and explicit.

#### Timeouts and Cancellation

```python
import asyncio

async def move_arm():
    await asyncio.sleep(10)

async def main():
    try:
        async with asyncio.timeout(1.0):              # Python 3.11+
            await move_arm()
    except TimeoutError:
        print('motion timed out, commanding stop')
```

Cancellation is delivered as an exception at the next `await`. Coroutines that hold hardware resources must release them in `finally` blocks or with context managers so cancellation leaves the system in a safe state.

---

### Failure Modes and Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Blocking in a callback | Sleeps, synchronous service calls, blocking I/O, or long computation stall every callback on that thread | Use asynchronous APIs, completion callbacks, or offload to worker threads or processes |
| Self-deadlock on a synchronous wait | The awaited response must be delivered by the thread that is waiting | Asynchronous calls; separate callback groups with a multi-threaded executor |
| Callback starvation | A high-rate source monopolizes the executor, and other sources wait | Separate executors per priority class, bounded processing per event, rate limiting |
| Head-of-line blocking | One slow callback delays unrelated callbacks | Shorten callbacks, parallelize with a multi-threaded executor and separate groups |
| Data races in reentrant groups | Concurrent callbacks mutate shared members | Mutexes, atomics, or place conflicting callbacks in one mutually exclusive group |
| Re-entrancy surprises | A callback triggers an operation that synchronously invokes another callback that modifies the same state | Avoid synchronous re-dispatch, post follow-up work to the loop instead |
| Lock held across a callback | A mutex is held while invoking user callbacks, which may try to take the same mutex | Copy data, release the lock, then invoke callbacks |
| Unbounded callback queues | Events arrive faster than they are handled | Bounded queues, `KEEP_LAST` with small depth, conflation, load shedding |
| Dangling callback context | The owner is destroyed while its callback remains registered | Weak-pointer capture, explicit unregistration, framework-managed lifetime |
| Swallowed exceptions | A failing callback logs an error and the system continues in a bad state | Catch at the boundary, enter a safe state, raise diagnostics |
| Timer overrun | Callback duration exceeds the period, so the control rate degrades | Measure worst-case execution time, move slow work out of the timer callback |
| Wrong thread for thread-affine APIs | GUI, some hardware SDKs, and loops must be called from specific threads | Marshal calls through the owning loop or thread |

**Example (release the lock before invoking callbacks)**

```cpp
#include <functional>
#include <mutex>
#include <vector>

class EventSource {
public:
    void subscribe(std::function<void(int)> cb) {
        std::lock_guard<std::mutex> g(m_);
        listeners_.push_back(std::move(cb));
    }
    void emit(int value) {
        std::vector<std::function<void(int)>> snapshot;
        {
            std::lock_guard<std::mutex> g(m_);
            snapshot = listeners_;              // copy under the lock
        }                                        // lock released here
        for (auto& cb : snapshot) cb(value);     // callbacks may safely call subscribe() or emit()
    }
private:
    std::mutex m_;
    std::vector<std::function<void(int)>> listeners_;
};
```

---

### Latency and Schedulability Analysis

#### Response Time in a Single-Threaded Executor

If callbacks run to completion without preemption, the worst-case time from an event's arrival to the completion of its callback is bounded below by its own execution time plus the longest callback that may already be running, plus any callbacks queued ahead of it. A simple non-preemptive bound for callback $i$ is:

$$R_i \le B_i + C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $C_i$ is the worst-case execution time of callback $i$, $T_j$ is the minimum inter-arrival time (period) of callback $j$, $hp(i)$ is the set of callbacks scheduled ahead of $i$, and $B_i$ is the blocking term equal to the longest callback that could already be executing when $i$ becomes ready. The bound is solved iteratively, because $R_i$ appears on both sides. This is a simplified model. Real executors have scheduling details (for example, round-robin over source types within an iteration) that change the analysis, and published work on ROS 2 executor response-time analysis exists for specific executors and versions.

#### Utilization

A necessary condition for the executor not to fall behind on average is:

$$U = \sum_i \frac{C_i}{T_i} < 1$$

For a single-threaded executor this is a hard requirement on the total load of all callbacks, and with $m$ threads the load bound is $U < m$ only when callbacks can actually run in parallel, which callback groups may prevent.

**Example (worked calculation)**

| Callback | Period $T$ | Worst-case execution $C$ | Utilization |
| --- | --- | --- | --- |
| Control timer | 10 ms | 2 ms | 0.20 |
| Lidar subscription | 100 ms | 15 ms | 0.15 |
| Camera subscription | 33 ms | 25 ms | 0.76 |
| **Total** |  |  | **1.11** |

$U = 1.11 > 1$, so a single-threaded executor cannot keep up with this workload, and queues will grow or messages will be dropped. Moving the camera callback into its own group on a multi-threaded executor, or onto a separate executor and thread, removes it from the control loop's critical path. With the camera callback separate, the control and lidar callbacks alone have $U = 0.35$ on their thread. Remaining interference, such as the lidar callback's 15 ms blocking the 10 ms control timer if they share a thread, still needs to be checked against the control deadline.

The lesson is that a 2 ms control callback can be delayed by a 15 ms lidar callback or a 25 ms camera callback on the same thread, even though its own computation is small.

---

### Real-Time Considerations

- **Executor overhead**: a general-purpose executor may allocate memory, take locks, and rebuild wait sets on each iteration. These are undesirable in hard real-time paths. Static and event-queue-based executors reduce, but do not eliminate, this overhead.
- **Dedicated real-time thread**: run the control loop on its own thread with a real-time scheduling policy (for example `SCHED_FIFO` on Linux with appropriate privileges), pre-allocated memory, locked pages (`mlockall`), and no blocking calls. Connect it to the rest of the system through a lock-free single-producer single-consumer queue or an atomic snapshot.
- **Priority separation**: use separate executors on separate threads for different priority classes, and assign operating-system priorities accordingly. A single executor treats all its callbacks equally at the thread level.
- **Priority inversion**: a high-priority callback waiting on a lock held by a lower-priority thread can be delayed by medium-priority work. Use priority-inheritance mutexes on real-time paths.
- **Measure, do not assume**: worst-case latency depends on kernel configuration (a `PREEMPT_RT` kernel reduces scheduling latency), CPU isolation, middleware, and payload size. Benchmark on the target hardware.

**Example (real-time loop isolated from the executor, C++)**

```cpp
#include <pthread.h>
#include <sched.h>
#include <atomic>
#include <chrono>
#include <thread>

std::atomic<bool> running{true};
std::atomic<double> latest_setpoint{0.0};        // written by executor callbacks, read by the RT loop

void control_loop() {
    sched_param sp{};
    sp.sched_priority = 80;
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp);   // requires privileges, check the return value in real code

    auto next = std::chrono::steady_clock::now();
    const auto period = std::chrono::milliseconds(1);
    while (running.load(std::memory_order_relaxed)) {
        double sp_now = latest_setpoint.load(std::memory_order_acquire);
        // compute and write actuator command using sp_now: no locks, no allocation
        (void)sp_now;
        next += period;
        std::this_thread::sleep_until(next);      // absolute deadlines avoid cumulative drift
    }
}
```

An executor callback updates `latest_setpoint` with a release store, and the control thread never waits for the executor. A single `double` in an atomic is sufficient here. A multi-field setpoint would need a sequence lock, a double buffer, or an SPSC queue to avoid torn reads.

---

### Choosing a Model

| Situation | Suggested model |
| --- | --- |
| Light nodes with short callbacks and shared state | Single-threaded executor, which gives automatic mutual exclusion |
| Mixed fast and slow callbacks in one node | Multi-threaded executor with slow callbacks in a separate group |
| Callback that needs a service or action result | Asynchronous call with a completion callback, or coroutine |
| Many concurrent I/O operations (network, serial) | Event loop with non-blocking I/O (`asyncio`, `Boost.Asio`) |
| CPU-heavy computation (planning, vision) | Worker thread or process pool, with results posted back to the event loop |
| Hard real-time control loop | Dedicated real-time thread, SPSC queue or atomic snapshot to the executor side |
| Strict per-object ordering on a thread pool | Strand or mutually exclusive callback group |
| Need for location transparency and supervision | Actor-style message passing instead of raw callbacks |

---

### Testing Callback-Based Systems

1. **Deterministic executors in tests**: drive the loop manually (for example, `executor.spin_once(timeout_sec=0)` in ROS 2, or a fake clock and manual loop pump) so tests control event order.
2. **Inject time**: use a simulated clock so timers fire deterministically. In ROS 2, `use_sim_time` and a published `/clock` topic allow this.
3. **Stress with slow callbacks**: insert artificial delays to expose head-of-line blocking and timeout handling.
4. **Randomized scheduling**: run multi-threaded tests repeatedly with perturbed timing and with ThreadSanitizer enabled.
5. **Assert invariants in callbacks**: for example, "this mutually exclusive section is never entered twice."
6. **Measure latency distributions**: record callback start delays and execution times, and check percentiles, not only averages.

**Example (manual stepping in a ROS 2 test)**

```python
import rclpy
from rclpy.executors import SingleThreadedExecutor
from rclpy.node import Node
from std_msgs.msg import Int32

def test_callback_receives_message():
    rclpy.init()
    try:
        node = Node('test_node')
        received = []
        node.create_subscription(Int32, 'topic', lambda m: received.append(m.data), 10)
        pub = node.create_publisher(Int32, 'topic', 10)

        executor = SingleThreadedExecutor()
        executor.add_node(node)

        pub.publish(Int32(data=7))
        for _ in range(20):                             # bounded polling, never an unbounded wait
            executor.spin_once(timeout_sec=0.05)
            if received:
                break
        assert received == [7]
    finally:
        rclpy.shutdown()
```

**Example (detecting a blocked loop with a watchdog)**

```python
import asyncio
import time

async def loop_lag_monitor(threshold_s: float = 0.05, interval_s: float = 0.01):
    """Reports when the event loop was unable to run this task on time."""
    expected = time.monotonic() + interval_s
    while True:
        await asyncio.sleep(interval_s)
        now = time.monotonic()
        lag = now - expected
        if lag > threshold_s:
            print(f'event loop blocked for {lag * 1000:.1f} ms')
        expected = now + interval_s
```

Running this task alongside the application reveals callbacks that block the loop. `asyncio` also has a debug mode (`PYTHONASYNCIODEBUG=1` or `asyncio.run(..., debug=True)`) that logs slow callbacks.

---

### Design Checklist

- Keep every callback short, non-blocking, and bounded in execution time.
- Decide explicitly which callbacks may overlap, and encode the decision in callback groups, strands, or locks.
- Prefer asynchronous service and action calls with completion handlers over synchronous waits.
- Put slow or CPU-heavy work on worker threads or processes, and post results back through a thread-safe mechanism.
- Give safety-critical and control callbacks their own executor or thread, isolated from bulk data processing.
- Bound every queue, choose `KEEP_LAST` or drop policies by message semantics, and do not assume every message is seen.
- Catch exceptions at callback boundaries, and move hardware to a safe state on failure.
- Manage callback lifetimes: unregister handlers, use weak references for object captures.
- Never hold a lock while calling out to user callbacks.
- Measure callback execution times and loop lag in production builds, not only in tests.
- Verify executor and callback-group semantics against the documentation of the exact framework release.

**Conclusion**

The callback and executor model lets a program react to many asynchronous events without writing explicit thread management for every component. Its central trade-off is between the simplicity of a single-threaded executor, which serializes handlers and avoids data races but suffers head-of-line blocking, and the throughput of a multi-threaded executor, which reintroduces concurrency hazards that callback groups, strands, or locks must contain. Most real failures come from a few recurring mistakes: blocking inside a callback, waiting synchronously on a result the same thread must deliver, sharing state across reentrant callbacks, and ignoring queue growth. In robotics, where a late control tick or a stalled safety monitor has physical consequences, isolating time-critical loops, bounding work per callback, and measuring actual latency are what turn this model from convenient into dependable.

**Next Steps**

- Profile an existing node's callback execution times and compute its utilization $U = \sum_i C_i / T_i$ to see whether a single-threaded executor is sufficient.
- Audit every synchronous service call inside a callback and convert each to an asynchronous call or a separate callback group.
- Add a loop-lag monitor and period-jitter logging to the control path, and review the percentiles under load.

**Related Topics**

- Message passing and actor models
- Race conditions, deadlocks, and livelocks
- Coroutines, futures, and promises (`async`/`await`, C++20 coroutines)
- Reactor and proactor I/O patterns (`epoll`, `io_uring`, IOCP)
- ROS 2 quality-of-service policies and DDS history settings
- Real-time scheduling policies and `PREEMPT_RT` Linux
- Lock-free queues and memory ordering
- Response-time analysis for non-preemptive and ROS 2 executors
- Behavior trees and finite state machines for sequencing asynchronous tasks
- Structured concurrency and cancellation
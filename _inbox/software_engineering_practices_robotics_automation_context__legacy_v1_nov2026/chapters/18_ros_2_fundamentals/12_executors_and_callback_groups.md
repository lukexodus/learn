## Executors and Callback Groups


### Overview

In ROS 2, user code runs inside **callbacks**: subscription handlers, timer handlers, service and action handlers, and other event-driven functions. An **executor** decides which ready callback runs next and on which thread. A **callback group** tells the executor which callbacks of a node may run concurrently and which must be serialized.

Together they determine latency, throughput, determinism, and the presence or absence of data races and deadlocks.

| Concept | Description |
| --- | --- |
| Callback | User function triggered by an event (message, timer expiry, service request, goal, parameter change) |
| Executor | Scheduler that waits for work, selects ready entities, and invokes their callbacks |
| Callback group | Named set of callbacks on a node with a concurrency policy |
| Wait set | Set of middleware entities (subscriptions, timers, services, clients, guard conditions, events) the executor waits on |
| Spin | Running the executor loop: wait for work, take data, execute callback, repeat |
| Ready entity | Entity with data or an expired timer, waiting to be executed |

### Execution Model

```mermaid
flowchart TD
    A["Executor.spin()"] --> B["Collect entities from added nodes<br/>(via callback groups)"]
    B --> C["Build wait set"]
    C --> D["Block until an entity is ready<br/>or timeout"]
    D --> E["Select ready entities"]
    E --> F{"Callback group allows<br/>execution now?"}
    F -- "No (group busy, mutually exclusive)" --> G["Skip; remains pending"]
    F -- Yes --> H["Take data / message"]
    H --> I["Run callback on a thread"]
    I --> J["Release group, loop"]
    G --> D
    J --> D
```

A typical cycle:

1. The executor builds (or updates) a wait set from all nodes added to it.
2. It blocks until at least one entity is ready.
3. It takes the data for ready entities and dispatches callbacks, subject to callback-group rules.
4. It loops until shut down.

[Unverified] Internal details such as wait set rebuild frequency, ready-entity ordering, and how many callbacks are dispatched per wakeup differ between executor implementations and distributions.

### Spinning APIs

#### C++

```cpp
rclcpp::spin(node);                          // single-threaded executor, blocks until shutdown
rclcpp::spin_some(node);                     // run currently available work, then return
rclcpp::spin_until_future_complete(node, fut);

rclcpp::executors::SingleThreadedExecutor exec;
exec.add_node(node);
exec.spin();                                 // blocks
exec.spin_some();                            // non-blocking pass
exec.spin_once(std::chrono::milliseconds(100));  // at most one callback
exec.cancel();                               // request spin to return
exec.remove_node(node);
```

#### Python

```python
import rclpy
from rclpy.executors import SingleThreadedExecutor, MultiThreadedExecutor

rclpy.init()
executor = SingleThreadedExecutor()
executor.add_node(node)
try:
    executor.spin()
finally:
    executor.shutdown()
    rclpy.shutdown()
```

| Call | Behavior |
| --- | --- |
| `spin` | Loop until shutdown or cancel |
| `spin_once` | Wait for and execute at most one unit of work |
| `spin_some` | Execute available work without blocking for new work |
| `spin_until_future_complete` | Spin until a future resolves (or timeout) |

A node can be added to only one executor at a time. Calling `rclcpp::spin(node)` creates a temporary single-threaded executor for that node.

### Executor Types

| Executor | Language | Threading | Notes |
| --- | --- | --- | --- |
| `SingleThreadedExecutor` | C++, Python | One thread, callbacks run sequentially | Default; no data races between callbacks of different groups |
| `MultiThreadedExecutor` | C++, Python | Thread pool; configurable thread count | Parallel callbacks subject to callback-group rules |
| `StaticSingleThreadedExecutor` | C++ | One thread, entity set fixed at spin start | Lower overhead; cannot track entities added later (deprecated or reworked in newer distributions) |
| `EventsExecutor` | C++ (and Python in recent versions) | Event-driven; callbacks triggered by middleware events rather than wait-set polling | Lower overhead and latency; maturity and availability vary by distribution |
| Custom executors | C++ | Implementation-defined | For priorities, deadlines, or real-time scheduling |

[Unverified] Availability, naming, and promotion status of `StaticSingleThreadedExecutor` and `EventsExecutor` have changed across releases. Check the documentation for the target distribution.

#### Single-Threaded

- All callbacks execute one after another on the spinning thread.
- A slow callback delays every other callback on that executor.
- Shared state between callbacks needs no locks (unless other threads touch it).

#### Multi-Threaded

```cpp
rclcpp::executors::MultiThreadedExecutor exec(
  rclcpp::ExecutorOptions(), /*number_of_threads=*/4);
exec.add_node(node);
exec.spin();
```

```python
executor = MultiThreadedExecutor(num_threads=4)
executor.add_node(node)
executor.spin()
```

- Callbacks from different callback groups, and callbacks in reentrant groups, may run at the same time.
- Python callbacks share the interpreter's Global Interpreter Lock (GIL), so CPU-bound Python callbacks do not run in parallel; I/O-bound or blocking-wait callbacks (such as waiting on a future) benefit.
- If the thread count is unspecified, the C++ executor uses the hardware thread count (falling back to a small default if it cannot be determined). [Unverified] Default thread counts vary by implementation.

### Callback Groups

#### Types

| Type | Behavior | Enum |
| --- | --- | --- |
| **Mutually Exclusive** | At most one callback from the group runs at a time, even on a multi-threaded executor | `MutuallyExclusive` |
| **Reentrant** | Callbacks from the group may run concurrently, including several instances of the same callback | `Reentrant` |

```mermaid
flowchart LR
    subgraph ME["Mutually Exclusive group"]
        T1["timer cb"] -.serialized.- S1["sub cb"]
    end
    subgraph RE["Reentrant group"]
        S2["sub cb (instance 1)"]
        S3["sub cb (instance 2)"]
        S4["service cb"]
    end
    EX["MultiThreadedExecutor<br/>thread pool"] --> ME
    EX --> RE
```

Rules:

- Every node has a **default callback group** of type mutually exclusive, which every entity joins unless specified otherwise.
- Callbacks in **different** groups may run in parallel on a multi-threaded executor, even if each group is mutually exclusive.
- On a **single-threaded** executor, group type has no effect on parallelism because only one callback runs at a time, though it still affects ordering constraints in some edge cases.
- Groups are scoped to a node, but the executor serializes or parallelizes across all nodes it hosts.

#### Creating and Assigning Groups

**C++**

```cpp
class Worker : public rclcpp::Node
{
public:
  Worker() : Node("worker")
  {
    me_group_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
    re_group_ = create_callback_group(rclcpp::CallbackGroupType::Reentrant);

    rclcpp::SubscriptionOptions sub_opts;
    sub_opts.callback_group = re_group_;
    sub_ = create_subscription<std_msgs::msg::String>(
      "input", 10, [this](std_msgs::msg::String::ConstSharedPtr msg) { on_input(msg); },
      sub_opts);

    timer_ = create_wall_timer(
      std::chrono::milliseconds(100), [this]() { on_timer(); }, me_group_);

    client_ = create_client<example_interfaces::srv::AddTwoInts>(
      "add_two_ints", rmw_qos_profile_services_default, me_group_);
  }

private:
  rclcpp::CallbackGroup::SharedPtr me_group_, re_group_;
  rclcpp::Subscription<std_msgs::msg::String>::SharedPtr sub_;
  rclcpp::TimerBase::SharedPtr timer_;
  rclcpp::Client<example_interfaces::srv::AddTwoInts>::SharedPtr client_;
  void on_input(std_msgs::msg::String::ConstSharedPtr) {}
  void on_timer() {}
};
```

**Python**

```python
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup

class Worker(Node):
    def __init__(self):
        super().__init__('worker')
        self.me_group = MutuallyExclusiveCallbackGroup()
        self.re_group = ReentrantCallbackGroup()

        self.sub = self.create_subscription(
            String, 'input', self.on_input, 10, callback_group=self.re_group)
        self.timer = self.create_timer(0.1, self.on_timer, callback_group=self.me_group)
        self.client = self.create_client(
            AddTwoInts, 'add_two_ints', callback_group=self.me_group)
        self.srv = self.create_service(
            AddTwoInts, 'serve', self.on_request, callback_group=self.re_group)
```

Every entity constructor accepts a callback group: subscriptions, timers, services, clients, action servers and clients (via their own parameters), and parameter-event handlers where applicable.

**Important lifetime rule (C++):** the node holds only a weak reference to callback groups created with `create_callback_group`. Keep the returned `shared_ptr` alive (for example, as a member), or the group can be destroyed and its entities may stop executing. [Unverified] Exact ownership semantics vary by distribution.

#### Choosing a Group Type

| Situation | Choice |
| --- | --- |
| Callbacks share mutable state and you want to avoid locking | Same mutually exclusive group |
| Callback blocks waiting for a response handled by another callback | Put waiting and handling callbacks in different groups, on a multi-threaded executor |
| Independent stream handlers that should run in parallel | Separate groups, or a reentrant group (with thread-safe code) |
| Service server that should handle several requests at once | Reentrant group on a multi-threaded executor |
| Action server executing long goals while still serving cancel requests | Reentrant group (or separate groups), multi-threaded executor |
| Control loop needing isolation from logging or diagnostics callbacks | Separate group, ideally a separate executor |

### Deadlocks and Starvation

#### Classic Deadlock: Synchronous Call in a Callback

```python
# BAD: blocks the only executor thread waiting for a response that needs that thread
def on_timer(self):
    future = self.client.call_async(req)
    rclpy.spin_until_future_complete(self, future)   # nested spin; fragile
    # or: future.result() called synchronously inside a callback
```

With a single-threaded executor (or the client and the timer in the same mutually exclusive group), the response callback cannot run while the timer callback blocks, so the call never completes.

**Fixes:**

| Fix | Notes |
| --- | --- |
| Use asynchronous completion (`add_done_callback`, C++ `async_send_request` with a callback) | Preferred; nothing blocks |
| Place client and calling callback in different callback groups and use a `MultiThreadedExecutor` | Needed if code must wait synchronously |
| Run blocking work in a separate thread you manage | Keep the executor free |
| Python: use `await` with async callbacks (supported by `rclpy` in recent versions) | [Unverified] Coroutine callback support and semantics vary by distribution |

```python
# Correct pattern: separate groups, multi-threaded executor
self.client_group = MutuallyExclusiveCallbackGroup()
self.timer_group = MutuallyExclusiveCallbackGroup()
self.client = self.create_client(AddTwoInts, 'add', callback_group=self.client_group)
self.timer = self.create_timer(1.0, self.on_timer, callback_group=self.timer_group)

def on_timer(self):
    future = self.client.call_async(req)
    while not future.done():          # other threads service the response
        time.sleep(0.01)
    self.get_logger().info(f'{future.result().sum}')

executor = MultiThreadedExecutor(num_threads=2)
```

#### Starvation and Priority Inversion

- A long-running callback in a mutually exclusive group blocks all other callbacks in that group, including those that may be time-critical (for example, emergency stop handlers).
- Default executors do not implement priorities; ordering is governed by the executor's internal scan order. [Unverified] Some releases have had known fairness issues in which high-rate timers or topics can starve others on a single-threaded executor.
- Mitigations: keep callbacks short, move heavy work to worker threads, isolate critical callbacks on a dedicated executor and thread.

```mermaid
sequenceDiagram
    participant E as Executor (1 thread)
    participant T as Timer cb
    participant R as Service response cb
    E->>T: run timer callback
    T->>T: sends request, waits synchronously for response
    Note over E,R: Response is ready but the only thread is blocked in T
    R--xE: cannot be dispatched
    Note over T: Deadlock (or timeout)
```

### Multiple Executors and Thread Isolation

A robust way to separate timing domains is one executor per domain, each spun on its own thread.

**C++**

```cpp
auto control_node = std::make_shared<ControlNode>();
auto diag_node = std::make_shared<DiagnosticsNode>();

rclcpp::executors::SingleThreadedExecutor control_exec;
rclcpp::executors::SingleThreadedExecutor diag_exec;
control_exec.add_node(control_node);
diag_exec.add_node(diag_node);

std::thread control_thread([&]() { control_exec.spin(); });
std::thread diag_thread([&]() { diag_exec.spin(); });
// Optionally set thread priority and CPU affinity on control_thread here

control_thread.join();
diag_thread.join();
```

**Assigning a callback group to a specific executor**

```cpp
rclcpp::CallbackGroup::SharedPtr rt_group =
  node->create_callback_group(
    rclcpp::CallbackGroupType::MutuallyExclusive,
    /*automatically_add_to_executor_with_node=*/false);

rclcpp::executors::SingleThreadedExecutor rt_exec;
rt_exec.add_callback_group(rt_group, node->get_node_base_interface());
```

Passing `false` for automatic registration keeps the group off the executor that hosts the node, so a dedicated executor can own it. This lets one node split its callbacks across executors and threads.

**Python**

```python
rt_group = MutuallyExclusiveCallbackGroup()
timer = node.create_timer(0.001, control_loop, callback_group=rt_group)

rt_executor = SingleThreadedExecutor()
rt_executor.add_node(node)        # Python adds the node; group selection is via callback groups
```

[Unverified] Finer-grained per-group executor assignment is a C++ capability (`add_callback_group`); `rclpy` executors operate at node level, so separate threads in Python typically mean separate nodes.

```mermaid
flowchart LR
    subgraph T1["Thread 1 (high priority)"]
        X1["Executor A"] --> G1["Control callback group<br/>timer 1 kHz, IMU sub"]
    end
    subgraph T2["Thread 2 (normal)"]
        X2["Executor B"] --> G2["Planning and services group"]
    end
    subgraph T3["Thread 3 (low)"]
        X3["Executor C"] --> G3["Diagnostics and logging group"]
    end
```

### Actions, Services, and Timers in Callback Groups

| Entity | Group-related notes |
| --- | --- |
| Timer | Belongs to one group; a long timer callback under a mutually exclusive group delays other members |
| Subscription | Same; reentrant groups permit overlapping invocations for bursts on multi-threaded executors |
| Service server | Reentrant group plus multi-threaded executor allows concurrent request handling |
| Service client | Response callbacks run in the client's group; keep it distinct from the caller's group if the caller waits |
| Action server | Goal, cancel, and accepted handlers are separate callbacks; long `execute` work should not block the goal and cancel handlers |
| Action client | Goal response, feedback, and result callbacks are separate; use a group that remains serviceable while the caller waits |
| Parameter callbacks | Service-backed; run in the node's parameter-service group |

#### Action Server Pattern

```cpp
action_group_ = create_callback_group(rclcpp::CallbackGroupType::Reentrant);
server_ = rclcpp_action::create_server<MoveTo>(
  this, "move_to",
  handle_goal, handle_cancel, handle_accepted,
  rcl_action_server_get_default_options(),
  action_group_);

// In handle_accepted: start the long-running execute on a worker thread
void handle_accepted(const std::shared_ptr<GoalHandle> gh)
{
  std::thread{[this, gh]() { execute(gh); }}.detach();
}
```

Return from `handle_accepted` quickly; blocking there stalls the executor thread, and cancel requests cannot be processed.

### Thread Safety Patterns

With a multi-threaded executor, any state touched by more than one callback needs protection unless those callbacks share a mutually exclusive group.

```cpp
class Filter : public rclcpp::Node
{
  std::mutex mtx_;
  double state_{0.0};

  void on_sensor(std_msgs::msg::Float64::ConstSharedPtr msg)
  {
    std::lock_guard<std::mutex> lk(mtx_);
    state_ = 0.9 * state_ + 0.1 * msg->data;
  }

  void on_timer()
  {
    double snapshot;
    { std::lock_guard<std::mutex> lk(mtx_); snapshot = state_; }
    publish_output(snapshot);
  }
};
```

| Pattern | Use |
| --- | --- |
| Shared mutually exclusive group | Serializes related callbacks without explicit locks |
| Mutex around shared state | When callbacks are in different or reentrant groups |
| Atomics | Single scalar flags and counters |
| Copy-then-process | Hold the lock only long enough to copy state, then work outside it |
| Message-passing queue to a worker thread | Decouple heavy processing from the executor |

Do not hold a lock while calling into `rclcpp` APIs that may block or trigger further callbacks, and avoid lock-order inversions between callbacks.

### Executors and Composition

In a component container, the container's executor hosts every loaded component.

| Container | Executor |
| --- | --- |
| `component_container` | Single-threaded |
| `component_container_mt` | Multi-threaded |
| `component_container_isolated` | One executor and thread per component |

Callback groups inside each component are honored by the container's executor, so a component can control its own concurrency without knowing which container hosts it. [Unverified] Available container variants depend on the distribution.

### Timing and Latency Considerations

| Factor | Effect |
| --- | --- |
| Callback duration | Directly adds to latency of everything queued behind it on the same thread or group |
| Executor wake-up and scan overhead | Adds jitter; significant at high entity counts or very high rates |
| Queue depth (QoS history) | Messages queue while callbacks are busy; older messages may be dropped |
| Timer catch-up behavior | If a timer callback overruns its period, subsequent expirations may be delayed or coalesced; behavior depends on the timer type and distribution |
| Thread scheduling | OS scheduling policy, priorities, and CPU affinity influence jitter |
| Python GIL | Serializes Python bytecode across threads |

For hard or firm real-time needs, typical practice is to use C++, a dedicated executor thread with real-time scheduling priority (for example, `SCHED_FIFO`), pre-allocated memory, avoidance of dynamic allocation in callbacks, and measurement with tracing tools. [Inference] Standard ROS 2 executors do not by themselves guarantee deterministic timing; guarantees depend on the OS, RMW, hardware, and application design.

#### Setting Thread Priority (Linux, C++ sketch)

```cpp
#include <pthread.h>
#include <sched.h>

void set_realtime(std::thread & t, int priority)
{
  sched_param sch{};
  sch.sched_priority = priority;     // requires appropriate privileges or rtprio limits
  if (pthread_setschedparam(t.native_handle(), SCHED_FIFO, &sch) != 0) {
    // handle error: insufficient permissions, unsupported policy, etc.
  }
}
```

### Observing and Measuring

```bash
ros2 topic hz /scan                     # receive rate
ros2 topic delay /scan                  # header-stamp latency (needs header)
ros2 node info /worker                  # entities (not groups)
top -H -p <pid>                         # per-thread CPU usage
```

| Tool | Purpose |
| --- | --- |
| `ros2_tracing` with LTTng | Callback start/end events, executor activity, timer and message latency |
| `tracetools_analysis` | Post-process traces for callback durations and executor timelines |
| Logging timestamps | Coarse measurement of callback duration and inter-arrival jitter |
| `perf`, `htop`, `strace` | Thread CPU use, scheduling, blocking calls |

A simple in-code duration check:

```cpp
auto t0 = std::chrono::steady_clock::now();
process();
auto dt = std::chrono::steady_clock::now() - t0;
if (dt > std::chrono::milliseconds(5)) {
  RCLCPP_WARN(get_logger(), "slow callback: %ld us",
    std::chrono::duration_cast<std::chrono::microseconds>(dt).count());
}
```

### Testing Executor and Callback Group Behavior

```python
import threading
import time
import rclpy
from rclpy.executors import MultiThreadedExecutor, SingleThreadedExecutor
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.node import Node


def _run(executor_cls, group_cls, n_threads=None):
    rclpy.init()
    node = Node('cbg_test')
    group = group_cls()
    active = {'now': 0, 'max': 0}
    lock = threading.Lock()

    def cb():
        with lock:
            active['now'] += 1
            active['max'] = max(active['max'], active['now'])
        time.sleep(0.2)
        with lock:
            active['now'] -= 1

    node.create_timer(0.05, cb, callback_group=group)
    node.create_timer(0.05, cb, callback_group=group)
    executor = executor_cls(num_threads=n_threads) if n_threads else executor_cls()
    executor.add_node(node)

    end = time.time() + 1.5
    while time.time() < end:
        executor.spin_once(timeout_sec=0.05)

    executor.shutdown()
    node.destroy_node()
    rclpy.shutdown()
    return active['max']


def test_mutually_exclusive_serializes():
    assert _run(MultiThreadedExecutor, MutuallyExclusiveCallbackGroup, 4) == 1


def test_reentrant_allows_parallelism():
    assert _run(MultiThreadedExecutor, ReentrantCallbackGroup, 4) >= 2
```

Note that `spin_once` on a multi-threaded `rclpy` executor dispatches work to its thread pool; timing-based assertions can be sensitive to load, so allow margins. Also test:

- A synchronous service call from a callback on a single-threaded executor times out (demonstrating the deadlock), and succeeds with separate groups and a multi-threaded executor.
- A long-running callback does not prevent a high-priority group on a separate executor from meeting its period.
- Node destruction and executor shutdown complete without hanging threads.

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| Node appears hung, service call never returns | Synchronous wait inside a callback on a single-threaded executor or shared mutually exclusive group | Use async calls, separate groups, or a multi-threaded executor |
| Multi-threaded executor gives no speedup | All entities share the default mutually exclusive group, or Python GIL-bound callbacks | Assign separate or reentrant groups; move CPU-heavy Python to native code or processes |
| Data races after switching to multi-threaded | Shared state previously protected by serialization | Add mutexes or group callbacks in one mutually exclusive group |
| Callbacks stop firing after node constructor returns | Callback group `shared_ptr` not stored (C++) | Keep groups as members |
| Action cancel requests ignored | `execute` or `handle_accepted` blocks the executor thread | Run execution on a worker thread, or use a reentrant group with a multi-threaded executor |
| Timer drifts or bunches | Callback longer than the period, or executor saturated | Shorten the callback, offload work, lower rate, use a dedicated executor |
| Messages dropped under load | Queue depth too small relative to callback stalls | Fix callback duration first; adjust depth modestly |
| Node added to two executors | A node can belong to one executor | Use `add_callback_group` for splitting, or restructure into separate nodes |
| High CPU at idle | Busy-wait spin loops (`while(ok) spin_some()` without sleep) | Use blocking `spin`, or add a rate sleep |
| Shutdown hangs | Worker threads or blocking waits not stopped | Cancel the executor, join threads, use timeouts on waits |
| Reentrant callback re-enters itself unexpectedly | Reentrant group with fast arrival rate | Make the callback thread-safe or switch to mutually exclusive |
| Priority expectations not met | Default executors have no callback priorities | Use separate executors and threads with OS priorities, or a custom executor |

### Choosing a Configuration

| Goal | Recommended setup |
| --- | --- |
| Simple node, light load | `rclcpp::spin(node)` or single-threaded executor, default group |
| Several independent streams, moderate load | Multi-threaded executor, one mutually exclusive group per stream |
| Concurrent service handling | Reentrant group for the service, multi-threaded executor |
| Node that blocks waiting for another callback's result | Separate groups for caller and responder, multi-threaded executor, or redesign to async |
| Hard isolation of control loop | Dedicated executor and thread (priority, affinity), minimal callbacks in its group |
| Minimal overhead, static graph | `StaticSingleThreadedExecutor` or `EventsExecutor` where available and validated |
| Python node with I/O waiting | Multi-threaded executor plus separate groups |
| Python node with heavy computation | Offload to processes or native extensions |

### Best Practices

**Key Points**

- Prefer asynchronous patterns (callbacks and futures) over blocking waits inside callbacks.
- Keep callbacks short; hand off long work to worker threads or separate executors.
- Start with a single-threaded executor; move to multi-threaded only when measurement shows a need.
- Use callback groups deliberately: mutually exclusive groups for state that must be serialized, reentrant groups for genuinely thread-safe, independent work.
- Keep client response callbacks in a different group from callbacks that wait on them.
- Keep references to callback groups you create (C++).
- Isolate time-critical callbacks on their own executor and thread, with explicit priority settings where the platform supports it.
- Document which executor and groups each node expects, because a component's correctness can depend on them.
- Protect shared state with mutexes or atomics whenever callbacks can overlap.
- Measure with tracing rather than guessing; verify callback duration, jitter, and queueing under realistic load.
- Test shutdown paths and blocking behavior explicitly.

### Conclusion

Executors schedule ROS 2 callbacks, and callback groups define the concurrency rules those callbacks obey. The defaults (single-threaded executor, one mutually exclusive group per node) are safe and simple, but they serialize everything and make synchronous waits inside callbacks prone to deadlock. Choosing the right executor, partitioning callbacks into mutually exclusive and reentrant groups, isolating critical work on dedicated executors and threads, and protecting shared state together determine whether a system is responsive, correct, and predictable under load.

### Related Topics

- Real-time programming with ROS 2: memory allocation, scheduling policies, and `rclcpp` real-time patterns
- `EventsExecutor` design and performance characteristics
- Custom executors and scheduling policies (priority, deadline, chain-aware scheduling)
- Composition and component containers: container executors
- Action server and client concurrency patterns
- `ros2_tracing` and LTTng analysis of callback latency
- Async programming in `rclpy` (coroutines, futures, `await`)
- Timers: steady vs system vs ROS time, catch-up semantics
- Lock-free data structures and message handoff between threads
- Intra-process communication and its interaction with executors
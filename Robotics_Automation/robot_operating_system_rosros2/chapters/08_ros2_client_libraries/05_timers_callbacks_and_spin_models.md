## Timers, Callbacks, and Spin Models


### Overview

Every ROS2 node is fundamentally an event-driven program: work happens only when the executor dispatches a callback in response to some trigger — a timer firing, a message arriving, a service request landing, or a goal being submitted. Understanding how timers are declared and how the spin/executor model dispatches callbacks is foundational to reasoning about concurrency, latency, and the deadlock risks that arise when blocking operations are placed inside callback code.

### Timers

A timer triggers a callback at a fixed period, independent of any external event. Timers are the standard mechanism for periodic publishing, polling, or control-loop execution.

**rclpy:**

```python
self.timer = self.create_timer(0.5, self.timer_callback)  # 0.5s period
```

**rclcpp:**

```cpp
timer_ = this->create_wall_timer(500ms, std::bind(&MyNode::timer_callback, this));
```

`create_wall_timer` in C++ explicitly denotes wall-clock time, as distinct from ROS simulated time (relevant when a node uses `use_sim_time` in conjunction with a `/clock` publisher, e.g. under Gazebo simulation) — `rclpy`'s `create_timer` similarly respects the node's configured time source by default.

### The Callback Types

A node accumulates several categories of registered callback, all of which the executor treats as independent units of dispatchable work:

| Callback Type | Trigger | Registered Via |
| --- | --- | --- |
| Timer callback | Fixed period elapses | `create_timer` / `create_wall_timer` |
| Subscription callback | Message arrives on a topic | `create_subscription` |
| Service callback | Request arrives | `create_service` |
| Client response callback | Response/future resolves | `call_async(...).add_done_callback(...)` |
| Action goal/feedback/result callbacks | Goal lifecycle events | `ActionServer`/`ActionClient` construction |

None of these execute "in the background" independently — they only run when something calls `spin()` (or a variant) and the executor's underlying wait-set reports that specific work is ready.

### Spin Variants

```mermaid
flowchart TD
    A["rclpy.spin(node)"] --> B["Blocks forever, dispatches callbacks as ready"]
    C["rclpy.spin_once(node, timeout_sec)"] --> D["Processes at most one ready callback, then returns"]
    E["rclpy.spin_until_future_complete(node, future)"] --> F["Spins only until given future resolves"]
```

- **`spin(node)`** — the standard entry point; blocks the calling thread indefinitely, continuously dispatching whatever callback is next ready.
- **`spin_once(node, timeout_sec=...)`** — processes at most a single ready item of work, then returns control to the caller. Used when integrating ROS2 with an external event loop that also needs CPU time (e.g., a GUI main loop), or to manually drive a request/response wait pattern as seen in service client examples.
- **`spin_until_future_complete(node, future)`** — spins only until a specific `Future` resolves, then returns — the standard pattern for synchronous-style service calls from a `main()` script.

`rclcpp` exposes structurally equivalent variants: `rclcpp::spin(node)`, and `rclcpp::spin_until_future_complete(node, future)`.

### SingleThreadedExecutor: Sequential Dispatch

By default, both `rclpy.spin()` and `rclcpp::spin()` use a `SingleThreadedExecutor` internally. This executor processes **exactly one callback at a time**, regardless of how many timers, subscriptions, or service requests are simultaneously ready. If multiple items become ready concurrently, they queue and are dispatched in the order the executor's wait-set reports them — not necessarily FIFO by arrival time, and not something application code should rely on for ordering guarantees across different callback types.

This has a critical practical consequence: **a long-running or blocking callback stalls every other callback on that node**, including its own timers. A subscription callback that takes 2 seconds to process delays that node's timer-based publishing by at least that long, every time it fires.

### MultiThreadedExecutor: Concurrent Dispatch

```python
from rclpy.executors import MultiThreadedExecutor

executor = MultiThreadedExecutor(num_threads=4)
executor.add_node(node)
executor.spin()
```

```cpp
rclcpp::executors::MultiThreadedExecutor executor;
executor.add_node(node);
executor.spin();
```

A `MultiThreadedExecutor` dispatches multiple callbacks concurrently across a thread pool, addressing the stalling problem above — but introduces standard concurrency concerns: any node state accessed from more than one callback must be protected (locks/mutexes in C++, thread-safe data structures or explicit locking in Python) since callbacks can now genuinely run in parallel rather than being serialized by a single thread.

### Callback Groups (rclcpp, and rclpy from Foxy onward)

Callback groups let a node's callbacks be partitioned into groups with independent concurrency semantics, used together with a `MultiThreadedExecutor`:

- **`MutuallyExclusive`** (default group) — callbacks within this group never run concurrently with each other, even under a multi-threaded executor
- **`Reentrant`** — callbacks within this group may run concurrently with each other and with other groups

```python
from rclpy.callback_groups import ReentrantCallbackGroup

group = ReentrantCallbackGroup()
self.create_subscription(String, 'topic', self.cb, 10, callback_group=group)
```

This is the mechanism that resolves the "blocking service call inside a subscription callback" deadlock described in service/action implementation patterns: placing the blocking client call and the callback that awaits its result into different, non-mutually-exclusive callback groups under a `MultiThreadedExecutor` allows the executor to service the response while the caller's callback is still waiting.

### Timer Jitter and Real-Time Considerations

A timer's period is a target, not a hard real-time guarantee — actual firing intervals are subject to OS scheduling jitter, and if the executor is busy processing a prior callback when a timer's deadline elapses, the timer callback is delayed until the executor becomes free (under `SingleThreadedExecutor`) or a thread becomes available (under `MultiThreadedExecutor`). For applications requiring hard real-time guarantees, this necessitates additional OS-level real-time kernel configuration and careful executor/callback-group design — timers alone provide no such guarantee.

### Execution Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Executor Dispatch Models (svg_diagram)</text>
<rect x="20" y="45" width="280" height="90" class="box" />
<text x="30" y="65" class="txt">SingleThreadedExecutor</text>
<text x="30" y="85" class="txt">Timer -&gt; [queue] -&gt;</text>
<text x="30" y="100" class="txt">Sub -&gt; one thread</text>
<text x="30" y="115" class="txt">Srv -&gt; sequential</text>
<rect x="340" y="45" width="280" height="90" class="box" />
<text x="350" y="65" class="txt">MultiThreadedExecutor</text>
<text x="350" y="85" class="txt">Timer -&gt; Thread 1</text>
<text x="350" y="100" class="txt">Sub -&gt; Thread 2</text>
<text x="350" y="115" class="txt">Srv -&gt; Thread 3 (parallel)</text>
<rect x="20" y="160" width="600" height="35" class="box" />
<text x="30" y="183" class="txt">Callback Groups: MutuallyExclusive (serialized) vs Reentrant (concurrent)</text>
<rect x="20" y="210" width="600" height="35" class="box" />
<text x="30" y="233" class="txt">Blocking work in a callback stalls the whole SingleThreadedExecutor</text>
<rect x="20" y="260" width="600" height="35" class="box" />
<text x="30" y="283" class="txt">Timer periods are targets, not hard real-time guarantees</text>
</svg>

### Common Pitfalls

- Placing blocking I/O, `time.sleep()`/`std::this_thread::sleep_for`, or long computation inside any callback under a `SingleThreadedExecutor`, unintentionally starving all other callbacks on that node
- Assuming timer callbacks fire at exactly the configured period under load — actual firing is delayed by whatever else the executor is processing
- Sharing mutable node state across callbacks without synchronization once a `MultiThreadedExecutor` or `Reentrant` callback group is introduced, producing race conditions absent under the default single-threaded model
- Using `spin_once()` in a tight loop without a sensible `timeout_sec`, causing unnecessary CPU busy-waiting
- Assuming all callback types are dispatched in strict arrival order across a node — cross-type ordering (timer vs. subscription vs. service) is not a guarantee application code should depend on

[Inference] The precise internal scheduling and fairness policy of the default executor (e.g., whether ready timers are always prioritized over ready subscriptions, or vice versa) is an implementation detail that may vary across ROS2 distributions and RMW implementations, so applications with strict ordering requirements between callback types should not assume a specific priority order without verifying it for the target distribution.

**Related Topics**

- Callback Groups: MutuallyExclusive vs. Reentrant in Depth
- Real-Time Considerations and PREEMPT_RT Kernel Configuration
- Lifecycle Nodes and Managed State Transitions
- Composable Nodes and Intra-Process Executor Sharing
- Simulated Time (`use_sim_time`) and the `/clock` Topic
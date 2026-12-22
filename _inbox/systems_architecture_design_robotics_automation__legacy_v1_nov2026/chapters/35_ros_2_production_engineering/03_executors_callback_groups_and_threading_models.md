## Executors, Callback Groups and Threading Models


### Overview

In ROS 2, application code does not run in threads that the developer starts. It runs as **callbacks**: functions that an **executor** invokes when something becomes ready (a message arrives, a timer expires, a service request or response arrives, an action event occurs). The execution model has three layers:

- **Executor**: the scheduler that waits for ready work (through a *wait set*, the `rcl` structure that blocks until any registered entity is ready) and dispatches callbacks onto one or more threads.
- **Callback group**: a per-node grouping that declares which callbacks may run concurrently and which must not.
- **Threading model**: the concrete arrangement of executors, threads, callback groups, and nodes within a process, including scheduling priorities and CPU affinity.

Execution management in ROS 2 is handled by executors. The explicit `Executor` class (in `executor.hpp` for `rclcpp`, `executors.py` for `rclpy`, and `executor.h` for the C library `rclc` used with micro-ROS) offers more control than the spin mechanism in ROS 1, although the basic API is very similar.

**Key Points**

- Almost everything in ROS 2 is a callback. By the ROS documentation's definition, any function whose scheduling and execution is handled by an executor is a callback.
- With a multi-threaded executor, the actual parallelism depends on the callback groups, not on the thread count alone.
- Callbacks belonging to different callback groups, of any type, can always execute in parallel with each other.
- Most production concurrency bugs in ROS 2 (deadlocks, data races, starved timers, latency spikes) come from mismatched executor, callback-group, and shared-state design rather than from the middleware.

### Execution Model

The executor loop turns middleware activity into callback invocations:

```mermaid
sequenceDiagram
    participant MW as Middleware (rmw)
    participant WS as Wait Set (rcl)
    participant EX as Executor
    participant CB as Callback
    loop spin()
        EX->>EX: collect entities from nodes and callback groups
        EX->>WS: wait(timeout)
        MW-->>WS: data, timer expiry or event ready
        WS-->>EX: ready entities
        EX->>EX: choose next ready entity respecting group rules
        EX->>CB: invoke callback (take message or request first)
        CB-->>EX: return
    end
```

Details worth knowing:

1. **Take, then execute.** The executor takes the message, request, or response from the middleware and then calls the user callback with it. Time spent in the callback is time during which that thread executes nothing else.
2. **Polling points.** In wait-set based executors, scheduling decisions happen after each wait. Entities that become ready between waits are seen at the next polling point.
3. **Callback groups gate selection.** An entity whose group is currently blocked (a mutually exclusive group with a running callback) is skipped until the group is free.
4. **Entities in groups not registered with an executor are never serviced.** A callback group that is not attached to any executor is never serviced, so its callbacks never run.

### Executor Types

| Executor | Language | Threads | Notes |
| --- | --- | --- | --- |
| `SingleThreadedExecutor` | rclcpp, rclpy | 1 | Simplest and most predictable; one callback at a time. `spin(node)` helpers use it by default |
| `MultiThreadedExecutor` | rclcpp, rclpy | N | Thread pool; concurrency governed by callback groups |
| `StaticSingleThreadedExecutor` | rclcpp | 1 | Lower overhead by fixing the entity set; availability and status vary by distribution |
| `EventsExecutor` (experimental) | rclcpp (and an experimental variant in rclpy in some distributions) | 1 | Event-queue based; deprecated in Lyrical in favor of the callback-group events executor, with removal planned for ROS M |
| `EventsCBGExecutor` | rclcpp (Lyrical) | 1 to N | Event-queue based, with multiple ROS time sources and multithreading |
| `AsyncNode` (experimental) | rclpy (Lyrical) | Single asyncio event loop | Callbacks run on an asyncio loop instead of an rclpy executor |
| rclc executor | C (micro-ROS) | 1 | Deterministic, configurable execution ordering for embedded targets |

Lyrical Luth introduced the Callback Group Events Executor (`EventsCBGExecutor`) in rclcpp. Like the experimental `EventsExecutor` before it, it uses an events queue to process ready entities, and it adds support for multiple sources of ROS time and for multiple threads. The experimental `EventsExecutor` is now deprecated and slated for removal in ROS M. The documentation states that this executor improves on its predecessor by supporting multiple ROS time sources (including simulated time), addressing slow-running timers that caused a burst of timer events, and supporting multithreading. Like the multi-threaded executor, its parallelism with more than one thread depends on callback groups.

The Lyrical announcement also notes that composable-node component containers can be launched with this executor through a new `--executor-type` argument. Check `--help` on your container executable for the accepted values.

**Example** (constructing the new executor, as shown in the ROS documentation):

```cpp
#include "rclcpp/rclcpp.hpp"

// Single-threaded callback-group events executor
rclcpp::executors::EventsCBGExecutor st_cbg_exec(rclcpp::ExecutorOptions(), 1);

// Multi-threaded callback-group events executor (default thread count)
rclcpp::executors::EventsCBGExecutor mt_cbg_exec;
```

Executor availability, deprecations, and defaults differ across distributions. Before adopting a non-default executor in production, verify support in the distribution you deploy on.

### Callback Groups

A node's callbacks are organized into callback groups. Every node has a default group, and any subscription, timer, service, client, or action endpoint created without an explicit group is placed in it. ROS 2 offers two group types:

| Type | Behavior |
| --- | --- |
| **MutuallyExclusive** | At most one callback from the group executes at any time. The node's default group is of this type |
| **Reentrant** | Callbacks from the group may execute in parallel, including multiple concurrent invocations of the same callback. User code must be thread-safe |

Groups can be created through the node (`create_callback_group` in rclcpp) or by constructing the group type directly in rclpy. In rclpy, the default group is available as `Node.default_callback_group`.

**Concurrency matrix** (for a multi-threaded executor with enough free threads):

| Callback A | Callback B | May A and B overlap? |
| --- | --- | --- |
| Group 1 (MutuallyExclusive) | Group 1 (MutuallyExclusive) | No |
| Group 1 (Reentrant) | Group 1 (Reentrant) | Yes, and A may overlap another instance of A |
| Group 1 (any type) | Group 2 (any type) | Yes |
| Any | Any, on a single-threaded executor | No (only one thread) |

**Distributing groups across executors.** The `Executor` base class in rclcpp provides `add_callback_group`, which lets different groups of a node be assigned to different executors. This is the mechanism for giving control callbacks their own thread (or executor) while perception callbacks share a pool.

```cpp
// Create a group that is NOT automatically added to the executor with the node
auto ctrl_group = node->create_callback_group(
  rclcpp::CallbackGroupType::MutuallyExclusive,
  /*automatically_add_to_executor_with_node=*/false);

// ... create entities using ctrl_group ...

rclcpp::executors::SingleThreadedExecutor control_exec;
control_exec.add_callback_group(ctrl_group, node->get_node_base_interface());
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img">
<title>Callback Groups on a Multi-Threaded Executor (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" stroke="#333333" />
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">Callback Groups on a Multi-Threaded Executor (svg_diagram)</text>
<rect x="20" y="55" width="250" height="95" fill="#dbeafe" stroke="#1e3a8a" />
<text x="145" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Group 1: MutuallyExclusive</text>
<text x="145" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Control timer</text>
<text x="145" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Command subscription</text>
<rect x="20" y="165" width="250" height="95" fill="#dcfce7" stroke="#166534" />
<text x="145" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Group 2: Reentrant</text>
<text x="145" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Sensor subscription</text>
<text x="145" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">(instances may overlap)</text>
<rect x="20" y="275" width="250" height="80" fill="#fef9c3" stroke="#854d0e" />
<text x="145" y="295" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Group 3: MutuallyExclusive</text>
<text x="145" y="320" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Service client response</text>
<rect x="300" y="55" width="150" height="300" fill="#fde68a" stroke="#854d0e" />
<text x="375" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">MultiThreadedExecutor</text>
<text x="375" y="115" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">wait set</text>
<text x="375" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">ready entities</text>
<text x="375" y="165" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">group rules applied</text>
<text x="375" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">dispatch to pool</text>
<line x1="270" y1="100" x2="300" y2="100" stroke="#333333" stroke-width="2" />
<line x1="270" y1="212" x2="300" y2="212" stroke="#333333" stroke-width="2" />
<line x1="270" y1="315" x2="300" y2="315" stroke="#333333" stroke-width="2" />
<rect x="500" y="75" width="200" height="60" fill="#fecaca" stroke="#7f1d1d" />
<text x="600" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Thread 1</text>
<text x="600" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">runs one Group 1 callback</text>
<rect x="500" y="170" width="200" height="60" fill="#fecaca" stroke="#7f1d1d" />
<text x="600" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Thread 2</text>
<text x="600" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">runs a Group 2 callback</text>
<rect x="500" y="265" width="200" height="60" fill="#fecaca" stroke="#7f1d1d" />
<text x="600" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Thread 3</text>
<text x="600" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Group 2 (2nd instance) or Group 3</text>
<line x1="450" y1="105" x2="500" y2="105" stroke="#333333" stroke-width="2" />
<line x1="450" y1="200" x2="500" y2="200" stroke="#333333" stroke-width="2" />
<line x1="450" y1="295" x2="500" y2="295" stroke="#333333" stroke-width="2" />
<text x="360" y="378" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Within Group 1 callbacks never overlap; Group 2 may overlap itself; different groups may overlap each other.</text>
</svg>

### Threading Models

| Model | Structure | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **One node, one single-threaded executor** | Default for `spin(node)` | Deterministic ordering, no data races between callbacks | One slow callback delays everything; blocking calls can deadlock |
| **One node, multi-threaded executor, default group** | All callbacks share the default mutually exclusive group | Looks parallel but behaves serially | Thread pool provides no benefit; a common misconfiguration |
| **One node, multi-threaded executor, several groups** | Callbacks split by concern | Isolates slow work from time-critical work | Requires locking for shared state across groups |
| **Several nodes, one executor** | Typical in composition containers | Fewer processes, intra-process communication | Nodes interfere through shared threads |
| **Executor per concern (per thread)** | Separate executors for control and perception, each in its own thread | Priority and CPU-affinity control per executor | More explicit design, careful shutdown |
| **Process per node** | Isolated processes | Fault and resource isolation | Higher communication overhead, no intra-process path |
| **Asyncio-native (rclpy)** | `AsyncNode` on an asyncio event loop | Natural `await` composition with the asyncio ecosystem | Experimental, not thread-safe |

#### Sizing and feasibility

Let callback $i$ have worst-case execution time $C_i$ and period (or minimum inter-arrival time) $T_i$. Its utilization is $C_i / T_i$, and total utilization is:

$$U = \sum_i \frac{C_i}{T_i}$$

Necessary conditions (not sufficient):

- Single-threaded executor: $U \le 1$.
- Multi-threaded executor with $m$ threads: $U \le m$, and for each mutually exclusive group $g$: $U_g = \sum_{i \in g} C_i / T_i \le 1$.

If a fraction $p$ of the work can run in parallel on $m$ threads, the best-case speedup is bounded (Amdahl's law):

$$S(m) = \frac{1}{(1-p) + p/m}$$

A simplified latency model for a single-threaded wait-set executor: a callback that becomes ready right after a polling point may wait for the whole batch of callbacks ready at that point, plus the one in flight:

$$R_i \lesssim C_i + \sum_{j \ne i} n_j C_j$$

where $n_j$ is the number of pending instances of callback $j$ at the polling point. [Inference] This is a simplified model. Actual selection order and fairness differ between executors and distributions, so measure rather than rely on this bound. As a rule of thumb, the useful thread count is about the number of independent groups with concurrent demand. Threads beyond that remain idle.

### Examples

**Example** (C++: one node, three callback groups, shared state protected):

```cpp
#include <chrono>
#include <memory>
#include <mutex>

#include "rclcpp/rclcpp.hpp"
#include "sensor_msgs/msg/joint_state.hpp"
#include "std_srvs/srv/trigger.hpp"

using namespace std::chrono_literals;

class ArmController : public rclcpp::Node
{
public:
  ArmController() : Node("arm_controller")
  {
    control_group_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
    sensor_group_  = create_callback_group(rclcpp::CallbackGroupType::Reentrant);
    service_group_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);

    // Time-critical control loop in its own mutually exclusive group
    control_timer_ = create_wall_timer(1ms, [this]() { control_step(); }, control_group_);

    // Sensor input: stateless handler with a lock around shared state
    rclcpp::SubscriptionOptions sensor_opts;
    sensor_opts.callback_group = sensor_group_;
    sensor_sub_ = create_subscription<sensor_msgs::msg::JointState>(
      "joint_states", rclcpp::SensorDataQoS(),
      [this](sensor_msgs::msg::JointState::ConstSharedPtr msg) { on_joint_state(*msg); },
      sensor_opts);

    // Client in its own group, so its response is never blocked by the timer
    // (the create_client signature varies slightly across distributions)
    replan_client_ = create_client<std_srvs::srv::Trigger>(
      "replan", rclcpp::ServicesQoS(), service_group_);

    replan_timer_ = create_wall_timer(2s, [this]() { request_replan(); }, service_group_);
  }

private:
  void control_step()
  {
    sensor_msgs::msg::JointState snapshot;
    {
      std::lock_guard<std::mutex> lock(state_mutex_);
      snapshot = latest_;
    }
    // compute and publish commands from snapshot (no lock held)
  }

  void on_joint_state(const sensor_msgs::msg::JointState & msg)
  {
    std::lock_guard<std::mutex> lock(state_mutex_);
    latest_ = msg;
  }

  void request_replan()
  {
    if (!replan_client_->service_is_ready()) { return; }
    auto req = std::make_shared<std_srvs::srv::Trigger::Request>();
    // Non-blocking: the response callback runs later on the executor
    replan_client_->async_send_request(
      req,
      [this](rclcpp::Client<std_srvs::srv::Trigger>::SharedFuture future) {
        RCLCPP_INFO(get_logger(), "replan: %s", future.get()->message.c_str());
      });
  }

  rclcpp::CallbackGroup::SharedPtr control_group_, sensor_group_, service_group_;
  rclcpp::TimerBase::SharedPtr control_timer_, replan_timer_;
  rclcpp::Subscription<sensor_msgs::msg::JointState>::SharedPtr sensor_sub_;
  rclcpp::Client<std_srvs::srv::Trigger>::SharedPtr replan_client_;
  std::mutex state_mutex_;
  sensor_msgs::msg::JointState latest_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<ArmController>();
  rclcpp::executors::MultiThreadedExecutor exec(rclcpp::ExecutorOptions(), 3);
  exec.add_node(node);
  exec.spin();
  rclcpp::shutdown();
  return 0;
}
```

**Example** (Python: equivalent group layout):

```python
import threading

import rclpy
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import JointState
from std_srvs.srv import Trigger


class ArmController(Node):
    def __init__(self):
        super().__init__('arm_controller')
        self.control_group = MutuallyExclusiveCallbackGroup()
        self.sensor_group = ReentrantCallbackGroup()
        self.service_group = MutuallyExclusiveCallbackGroup()
        self.lock = threading.Lock()
        self.latest = None

        self.create_timer(0.01, self.control_step, callback_group=self.control_group)
        self.create_subscription(JointState, 'joint_states', self.on_joint_state,
                                 qos_profile_sensor_data, callback_group=self.sensor_group)
        self.client = self.create_client(Trigger, 'replan', callback_group=self.service_group)
        self.create_timer(2.0, self.request_replan, callback_group=self.service_group)

    def control_step(self):
        with self.lock:
            snapshot = self.latest
        # compute commands from snapshot

    def on_joint_state(self, msg):
        with self.lock:
            self.latest = msg

    async def request_replan(self):
        if not self.client.service_is_ready():
            return
        # await yields to the executor instead of blocking the thread
        response = await self.client.call_async(Trigger.Request())
        self.get_logger().info(f'replan: {response.message}')


def main():
    with rclpy.init():
        node = ArmController()
        executor = MultiThreadedExecutor(num_threads=3)
        executor.add_node(node)
        executor.spin()


if __name__ == '__main__':
    main()
```

The `with rclpy.init():` context-manager form appears in current documentation. Older distributions use `rclpy.init()` and an explicit `rclpy.shutdown()` in a `finally` block.

### Deadlocks and Blocking Calls

The most common ROS 2 concurrency failure is calling a service and waiting for the response from inside a callback.

```cpp
// ANTI-PATTERN: blocks an executor thread while waiting for a response
timer_ = create_wall_timer(1s, [this]() {
  auto fut = client_->async_send_request(req);
  fut.wait();   // the response callback may never get a thread
});
```

Why it deadlocks:

1. **Single-threaded executor.** The only thread is blocked inside the timer callback, so the response can never be processed.
2. **Multi-threaded executor, same mutually exclusive group.** If the timer and the client share one mutually exclusive group (for example the default group), the response callback cannot start while the timer callback is running. Extra threads do not help.
3. **Python synchronous `call()`.** The ROS documentation warns that the synchronous client `call()` API blocks the calling thread until the response arrives, and that calling it from a subscription, timer, or service callback blocks `rclpy.spin` and can deadlock because spin will not preempt the callback. The C++ service API is async-only. The documentation recommends async service clients.

```mermaid
flowchart TD
    A["Callback needs a service response"] --> B{"Can the callback be made asynchronous?"}
    B -->|Yes| C["Use async_send_request with a response callback, or await call_async in rclpy"]
    B -->|No| D{"Multi-threaded executor in use?"}
    D -->|No| E["Restructure: blocking here will deadlock"]
    D -->|Yes| F{"Client in a different callback group than the blocked callback?"}
    F -->|No| E
    F -->|Yes| G["Blocking wait works but consumes a pool thread; ensure spare threads and add a timeout"]
```

Preferred solutions, in order:

1. **Make the flow asynchronous** with response callbacks (C++) or `async def` callbacks with `await` (rclpy).
2. **Separate callback groups plus a multi-threaded executor** when blocking cannot be avoided, with a bounded wait (timeout) and at least one spare thread.
3. **Run the blocking work on a dedicated thread** that is not an executor thread, handing results back through thread-safe queues or guard conditions.

### rclpy Considerations

- **The GIL.** CPython's global interpreter lock means a `MultiThreadedExecutor` provides parallelism only where code releases the GIL (I/O waits, many native extensions such as NumPy operations). CPU-bound pure-Python callbacks do not run in parallel.
- **Coroutine callbacks.** Callbacks declared `async def` suspend at `await` points and let the executor run other work, so awaiting a service future inside a callback does not block the thread.
- **Spinning in threads.** A common pattern is to run `rclpy.spin` in a background thread while the main thread does other work. Protect any shared state, and avoid calling blocking `client.call()` from the executor's own thread.
- **`AsyncNode` (Lyrical, experimental).** Lyrical adds an asyncio-native node API, described as an alternative to the executor-based `Node`. Its callbacks run on the asyncio event loop rather than on rclpy's custom executor, so it composes with other asyncio libraries. You run it with `await node.run()`, the equivalent of `rclpy.spin(node)`. The documentation states that, like asyncio, `AsyncNode` is not thread-safe, and that the API is experimental. Its service creation accepts a `concurrent` flag that defaults to false, and timeouts are applied with `asyncio.timeout()`.

**Example** (sketch based on the documented `AsyncNode` structure; verify signatures against the tutorial for your distribution, since the API is experimental):

```python
import asyncio

import rclpy
from rclpy.experimental import AsyncNode
from std_srvs.srv import Trigger


class TriggerServer(AsyncNode):
    def __init__(self):
        super().__init__('trigger_server')
        self.create_service(Trigger, 'trigger', self.handle)

    async def handle(self, request, response):
        await asyncio.sleep(0.1)   # awaiting does not block other callbacks
        response.success = True
        response.message = 'done'
        return response


async def _async_main():
    with rclpy.init():
        node = TriggerServer()
        await node.run()


asyncio.run(_async_main())
```

On the client side, the same tutorial uses `await client.wait_for_service()` followed by `response = await client.call(request)`.

### Deterministic and Real-Time Execution

Executors are not hard real-time by default, but they can be arranged to give a control loop predictable timing:

- **Dedicated executor and thread for time-critical callbacks**, separate from perception and I/O callbacks.
- **Real-time scheduling and CPU affinity** on that thread, with a preemptible real-time kernel for tight bounds. Setting `SCHED_FIFO` typically requires elevated privileges or capabilities.
- **No blocking or unbounded work** in the critical callback: no dynamic allocation after initialization, no file or network I/O, no service waits, and minimal logging.
- **Lock discipline**: prefer lock-free exchange or short critical sections, and never hold a lock while publishing or calling into the middleware.
- **Thread naming.** Lyrical includes new thread-naming utilities, which make executor threads identifiable in profilers and tools such as `top -H`.

**Example** (control executor on a real-time thread, perception on a pool):

```cpp
#include <pthread.h>
#include <sched.h>
#include <cstdio>
#include <thread>

#include "rclcpp/rclcpp.hpp"

static void make_realtime(std::thread & t, int priority, int cpu)
{
  sched_param sp{};
  sp.sched_priority = priority;
  if (pthread_setschedparam(t.native_handle(), SCHED_FIFO, &sp) != 0) {
    std::perror("pthread_setschedparam (needs privileges)");
  }
  cpu_set_t set;
  CPU_ZERO(&set);
  CPU_SET(cpu, &set);
  if (pthread_setaffinity_np(t.native_handle(), sizeof(set), &set) != 0) {
    std::perror("pthread_setaffinity_np");
  }
}

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);

  auto control_node = std::make_shared<ControlNode>();        // user-defined
  auto perception_node = std::make_shared<PerceptionNode>();  // user-defined

  rclcpp::executors::SingleThreadedExecutor control_exec;
  rclcpp::executors::MultiThreadedExecutor perception_exec(rclcpp::ExecutorOptions(), 3);
  control_exec.add_node(control_node);
  perception_exec.add_node(perception_node);

  std::thread control_thread([&control_exec]() { control_exec.spin(); });
  make_realtime(control_thread, 80, 2);

  perception_exec.spin();       // blocks until shutdown

  control_exec.cancel();
  control_thread.join();
  rclcpp::shutdown();
  return 0;
}
```

Achievable jitter depends on the kernel, hardware, middleware, and load. [Unverified] for any specific figure without measurement on the target system.

### Composition and Executors

Composed (component) nodes loaded into one container share the container's executor. The container variants differ in their executor and isolation:

- A single-threaded container runs all components on one thread.
- A multi-threaded container runs them on a thread pool, and the callback groups of each component determine actual parallelism.
- An isolated container variant gives each component its own executor and thread.

When composing nodes, give time-critical components their own container or executor rather than letting them compete with heavy perception callbacks. With Lyrical, a container can also be started with the new callback-group events executor through the `--executor-type` option.

### Thread Safety Rules

1. **Know your group type.** Assume callbacks in a reentrant group, or in different groups, can run concurrently, and protect shared state accordingly.
2. **Keep critical sections short** and copy data out under the lock, then process without holding it.
3. **Never hold a lock while** publishing, calling a service, or invoking user code that could re-enter the node.
4. **Avoid lock-order inversions.** Define a global lock order if multiple mutexes are needed.
5. **Treat messages as immutable.** Subscriptions receiving shared pointers to const messages (and intra-process delivery) may share one buffer among consumers. Copy before modifying.
6. **Use analysis tools.** Build with ThreadSanitizer for tests. The `rclcpp` implementation itself uses compile-time thread-safety annotations (for example `RCPPUTILS_TSA_GUARDED_BY`), and the same technique with Clang can find lock misuse in application code.

### Observability and Debugging

| Goal | Technique |
| --- | --- |
| See which threads are busy | `top -H -p <pid>` or a profiler, with named threads where available |
| Measure callback duration and latency | Tracing with `ros2_tracing` and its analysis tools |
| Detect executor starvation | Growing subscription queues, missed deadlines (QoS deadline events), message-lost events, timer period drift |
| Find data races | ThreadSanitizer, Clang thread-safety analysis, stress tests with many threads |
| Check message and callback rates | `ros2 topic hz`, `ros2 topic delay` |
| Reproduce rare ordering bugs | Run the executor with a different thread count, inject delays into callbacks, and test under CPU load |

### Choosing an Approach

```mermaid
flowchart TD
    A["Design the node's threading"] --> B{"Any callback blocks, or is long compared with other callbacks' deadlines?"}
    B -->|No| C["Single-threaded executor, default group"]
    B -->|Yes| D{"Work can be made asynchronous?"}
    D -->|Yes| E["Async callbacks or response callbacks on a single-threaded executor"]
    D -->|No| F["Multi-threaded executor with callback groups per concern"]
    F --> G{"Hard timing requirement on one loop?"}
    G -->|Yes| H["Dedicated executor and thread with priority and affinity"]
    G -->|No| I["Shared pool; reentrant groups only for thread-safe handlers"]
    E --> J["Measure with tracing, then adjust"]
    H --> J
    I --> J
    C --> J
```

| Requirement | Recommended starting point |
| --- | --- |
| Simplicity, no shared-state races | Single-threaded executor |
| Slow I/O or heavy computation in some callbacks | Separate callback groups and a multi-threaded executor, or move work to worker threads |
| Control loop with tight timing | Dedicated executor thread with real-time priority |
| Many small nodes in one process | Composition with a multi-threaded container and per-component groups |
| Python node using `await` heavily | `async def` callbacks, or `AsyncNode` if you accept an experimental API |
| Lower CPU use with large entity counts | Evaluate an events-based executor (`EventsCBGExecutor` in Lyrical) against your workload |

### Common Pitfalls

1. **Expecting parallelism from a thread pool alone.** With all entities in one mutually exclusive default group, a multi-threaded executor still runs one callback at a time.
2. **Blocking inside callbacks.** Waiting on futures, sleeping, or doing I/O in a callback stalls its group, and on a single-threaded executor stalls the whole node.
3. **Reentrant groups with unsafe code.** Reentrancy lets several instances of one callback run at once, so unprotected members cause races.
4. **Forgetting to register groups.** A callback group not attached to any executor is never serviced.
5. **Spinning in constructors.** Spinning inside a constructor prevents construction from completing. Spin only from `main` or a dedicated thread.
6. **Holding locks across publishes or service calls**, which creates deadlocks and priority inversion.
7. **Assuming timer catch-up behavior is the same everywhere.** Timer overrun handling differs between executors and distributions, as the Lyrical documentation's note on slow timers causing bursts illustrates.
8. **Relying on experimental executors in production** without checking deprecation notices. The earlier experimental events executor is deprecated in Lyrical.
9. **Too many threads.** Threads beyond the number of independently runnable groups add context-switch overhead without parallelism.

### Verification Notes

- Executor class locations, the dependence of parallelism on callback groups, the `EventsCBGExecutor` description and constructors, the deprecation of the experimental `EventsExecutor`, `add_callback_group` for distributing groups, `AsyncNode` behavior and caveats, the `--executor-type` container option, thread-naming utilities, and the synchronous-call deadlock guidance come from ROS 2 documentation and release material as of October 2026.
- Scheduling order, timer catch-up behavior, constructor signatures (for example `create_client` QoS arguments), executor availability by distribution, and `rclpy` module paths vary by version. Behavior may vary, so verify against your target distribution.
- The latency bound, utilization conditions, and thread-count heuristics are simplified engineering models, not guarantees.

**Conclusion**

Executors turn ready middleware events into callback invocations, and callback groups declare which of those callbacks may overlap. Thread count alone does not create parallelism: the grouping of callbacks does. Reliable systems keep callbacks short and non-blocking, make service interactions asynchronous, place time-critical loops on dedicated executors and threads, protect shared state deliberately, and measure with tracing instead of assuming. Lyrical adds new options (the callback-group events executor in rclcpp, and the experimental asyncio-native `AsyncNode` in rclpy), which are worth evaluating against your workload while the older experimental events executor is phased out.

**Related Topics**

- Quality of Service tuning and queue-depth sizing for slow consumers
- Component composition, containers, and intra-process communication
- Real-time Linux (PREEMPT_RT), priorities, CPU isolation, and memory locking
- `ros2_tracing` and latency analysis of callback chains
- Action servers and clients: goal handling threads and cancellation
- Timers, clocks, and simulated time in multi-clock systems
- Lifecycle nodes and orderly startup and shutdown of executor threads
- micro-ROS and the `rclc` executor with deterministic triggering
- Thread-safety tooling (ThreadSanitizer, Clang thread-safety analysis)
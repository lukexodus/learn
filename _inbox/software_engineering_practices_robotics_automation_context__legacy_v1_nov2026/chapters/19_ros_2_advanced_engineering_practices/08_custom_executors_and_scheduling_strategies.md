## Custom Executors and Scheduling Strategies


An executor is the part of a ROS 2 client library that waits for work (timers firing, messages arriving, service requests, action events) and runs the matching callbacks. Because ROS 2 callbacks run to completion, the executor is also the scheduler for every callback in a process. Custom executors and scheduling strategies let you control callback ordering, concurrency, and the OS-level priority and CPU placement of the threads that run them. This is essential when a robot mixes a hard-deadline control loop with heavy perception or planning work.

This reference covers executor mechanics, callback groups, the built-in executors (including the newest ones), five custom scheduling strategies with code, a response-time analysis, real-time tuning, observability, and pitfalls. Behavior and APIs vary between ROS 2 distributions (Humble, Jazzy, Kilted, Lyrical); verify against your distribution's headers and sources before relying on internals.

---

### Executor Fundamentals

**Refresher.** A *node* owns entities: timers, subscriptions, services, clients, action servers and clients, and other waitables. Each entity has a callback. A *callback group* is a node-level partition of those entities that tells the executor which callbacks may run concurrently. A *wait set* is the middleware-level object the executor blocks on until at least one entity is ready.

Every wait-set-based executor repeats the same loop. Custom scheduling is about changing one of the steps marked "policy".

```mermaid
flowchart TD
    A[Collect entities from nodes and callback groups] --> B[Build or refresh wait set]
    B --> C[Block until an entity is ready or timeout expires]
    C --> D{Any ready entities?}
    D -- No --> C
    D -- Yes --> E[Policy 1: choose next ready entity]
    E --> F{Is its callback group available?}
    F -- No, group busy --> E
    F -- Yes --> G[Policy 2: dispatch to this thread or a worker thread]
    G --> H[Run callback to completion]
    H --> I[Release callback group]
    I --> C
```

There are three independent decision points:

| Decision point | Question | Typical lever |
| --- | --- | --- |
| Ordering | Which ready callback runs next? | Custom executor, custom events queue, standalone wait set |
| Concurrency | How many callbacks run at once, and which ones may overlap? | Callback group type, number of executor threads |
| Placement | Which OS thread, priority, and CPU core runs it? | One executor per thread, `SCHED_FIFO`, CPU affinity |

**Key Points**

- Callbacks are never preempted by the executor. Once a callback starts, it runs until it returns, so scheduling inside one executor is non-preemptive.
- Preemption only happens at the OS level, between threads. This is why partitioning callbacks across several executor threads is the most effective priority mechanism.
- Callback groups constrain concurrency but do not define priority.

---

### Built-in Executors

| Executor | Namespace | Threads | Mechanism |
| --- | --- | --- | --- |
| `SingleThreadedExecutor` | `rclcpp::executors` | 1 | Wait set; default for `rclcpp::spin` |
| `MultiThreadedExecutor` | `rclcpp::executors` | N | Wait set; callback groups gate parallelism |
| `StaticSingleThreadedExecutor` | `rclcpp::executors` | 1 | Wait set built once (older distributions) |
| `EventsExecutor` | `rclcpp::experimental::executors` | 1 | Events queue instead of wait-set polling |
| `EventsCBGExecutor` | `rclcpp::executors` | N | Events queue plus per-callback-group handling (Lyrical and newer) |

Distribution-specific notes:

- In Jazzy and Kilted, the `EventsExecutor` lives in the `rclcpp::experimental::executors` namespace, and its constructor accepts a pluggable events queue and a flag to run timers on a separate thread. This pluggable queue is a supported extension point for custom ordering. [nav2](https://api.nav2.org/jazzy/html/events__executor_8hpp_source.html)[nav2](https://api.nav2.org/kilted/html/events__executor_8hpp_source.html)
- Lyrical Luth (May 2026) added the Callback Group Events Executor, which, like the experimental `EventsExecutor`, uses an events queue to process ready entities. It adds support for multiple sources of ROS time and for multiple threads, and the release notes report 10% to 15% lower CPU usage than the single- and multi-threaded executors. It was promoted out of the experimental namespace and landed in the main source tree. [Release Lyrical Luth +2](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)
- [Unverified] A third-party benchmarking repository states that `StaticSingleThreadedExecutor` was removed in Lyrical. Confirm against the Lyrical release notes before migrating. [github](https://github.com/MShields1986/executor_comparison)
- Kilted added an experimental events executor for `rclpy`, ported from the `rclcpp` concept. [ros](https://docs.ros.org/en/jazzy/Releases/Release-Kilted-Kaiju.html)

**Default ordering.** [Unverified] In the wait-set-based `rclcpp` executors, the next ready entity is typically picked by entity type in a fixed order (timers, then subscriptions, services, clients, waitables), then by node and callback-group registration order. Treat the order as an implementation detail that varies by distribution; check `executor.cpp` in your distribution.

---

### Callback Groups

A callback group has one of two types:

- **MutuallyExclusive**: at most one callback from the group runs at any time, even on a multi-threaded executor.
- **Reentrant**: callbacks from the group may run in parallel, including multiple invocations of the same callback. Shared state needs explicit synchronization.

Callbacks in *different* groups may run concurrently on a multi-threaded executor.

**Example**

```cpp
#include <chrono>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/laser_scan.hpp>

using namespace std::chrono_literals;

class Demo : public rclcpp::Node
{
public:
  Demo() : rclcpp::Node("demo")
  {
    // 'false': do not auto-add these groups to executors that add this node.
    control_group_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive, false);
    sensor_group_  = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive, false);

    timer_ = create_wall_timer(5ms, [this]() { control_step(); }, control_group_);

    rclcpp::SubscriptionOptions opts;
    opts.callback_group = sensor_group_;
    scan_sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
      "scan", rclcpp::SensorDataQoS(),
      [this](sensor_msgs::msg::LaserScan::ConstSharedPtr msg) { on_scan(msg); }, opts);
  }

  rclcpp::CallbackGroup::SharedPtr control_group() const { return control_group_; }
  rclcpp::CallbackGroup::SharedPtr sensor_group() const { return sensor_group_; }

private:
  void control_step() {}
  void on_scan(sensor_msgs::msg::LaserScan::ConstSharedPtr) {}

  rclcpp::CallbackGroup::SharedPtr control_group_, sensor_group_;
  rclcpp::TimerBase::SharedPtr timer_;
  rclcpp::Subscription<sensor_msgs::msg::LaserScan>::SharedPtr scan_sub_;
};
```

Executors then attach to groups, not only to whole nodes:

```cpp
executor.add_callback_group(node->control_group(), node->get_node_base_interface());
```

**Classic deadlock.** Blocking inside a callback on a result that another callback in the same mutually exclusive group must produce can never complete:

```cpp
// Anti-pattern: timer and client response share one MutuallyExclusive group.
void on_timer()
{
  auto future = client_->async_send_request(request_);
  future.wait();   // Blocks this callback; the response callback cannot run -> deadlock.
}
```

Fixes, in order of preference:

1. Make the call asynchronous: pass a response callback to `async_send_request` and continue there.
2. Put the client in a separate callback group and use a multi-threaded executor.
3. Restructure so the callback never waits on its own group.

**Key Points**

- Use mutually exclusive groups to protect non-thread-safe state without locks.
- Use reentrant groups only for callbacks that are stateless or internally synchronized.
- A callback group can be added to only one executor at a time; adding it twice throws.

---

### Scheduling Strategy Catalog

| Strategy | Controls | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Executor per priority class | Placement, coarse ordering | Uses OS preemption; no executor internals touched | Coarse (a few priority levels); needs care with shared state |
| Subclass `rclcpp::Executor` | Ordering | Fine-grained priority among ready callbacks | Depends on protected internals that change across distributions |
| Standalone `rclcpp::WaitSet` loop | Ordering, full control | Public API; fully deterministic order | You re-implement timers, services, and actions; no intra-process or event-handler integration out of the box |
| Custom events queue | Ordering | Keeps the events executor machinery | Experimental API in some distributions |
| Time-triggered pipeline | Ordering, determinism | Static, analyzable schedule | Rigid; data is cached, not event-driven |
| `rclc` executor (micro-ROS) | Ordering, triggers, semantics | Static allocation, deterministic order | C API, constrained feature set |
| `EventsCBGExecutor` | Efficiency, multi-thread | Lower CPU, callback-group aware | No priority mechanism by itself |

---

### Strategy 1: Executor per Priority Class

Partition callbacks into callback groups by criticality, give each group its own executor, and run each executor in a thread with its own OS scheduling policy, priority, and CPU. The kernel then provides the preemption that the executor lacks.

The diagram below shows the architecture.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img" aria-labelledby="t1 d1">
<title id="t1">Executor-per-priority partitioning (svg_diagram)</title>
<desc id="d1">One node with three callback groups, each attached to its own executor and OS thread with a different scheduling priority.</desc>
<rect width="760" height="390" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Executor-per-priority partitioning (svg_diagram)</text>
<rect x="20" y="42" width="720" height="40" rx="6" fill="#eef3fb" stroke="#3b5b92" />
<text x="380" y="67" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Node: ArmController (entities assigned to callback groups)</text>
<line x1="130" y1="82" x2="130" y2="108" stroke="#333333" marker-end="url(#arr)" />
<line x1="380" y1="82" x2="380" y2="108" stroke="#333333" marker-end="url(#arr)" />
<line x1="630" y1="82" x2="630" y2="108" stroke="#333333" marker-end="url(#arr)" />
<rect x="20" y="110" width="220" height="68" rx="6" fill="#fdecea" stroke="#b3382c" />
<text x="130" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">control_cbg (MutuallyExclusive)</text>
<text x="130" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">200 Hz control timer</text>
<rect x="270" y="110" width="220" height="68" rx="6" fill="#fff4e0" stroke="#b9770e" />
<text x="380" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">sensor_cbg (MutuallyExclusive)</text>
<text x="380" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">LaserScan subscription</text>
<rect x="520" y="110" width="220" height="68" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="630" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">planning_cbg (Reentrant)</text>
<text x="630" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">heavy path planning work</text>
<line x1="130" y1="178" x2="130" y2="212" stroke="#333333" marker-end="url(#arr)" />
<line x1="380" y1="178" x2="380" y2="212" stroke="#333333" marker-end="url(#arr)" />
<line x1="630" y1="178" x2="630" y2="212" stroke="#333333" marker-end="url(#arr)" />
<rect x="20" y="214" width="220" height="58" rx="6" fill="#ffffff" stroke="#333333" />
<text x="130" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SingleThreadedExecutor A</text>
<text x="130" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">non-preemptive inside</text>
<rect x="270" y="214" width="220" height="58" rx="6" fill="#ffffff" stroke="#333333" />
<text x="380" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SingleThreadedExecutor B</text>
<text x="380" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">non-preemptive inside</text>
<rect x="520" y="214" width="220" height="58" rx="6" fill="#ffffff" stroke="#333333" />
<text x="630" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">MultiThreadedExecutor C</text>
<text x="630" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">2 worker threads</text>
<line x1="130" y1="272" x2="130" y2="304" stroke="#333333" marker-end="url(#arr)" />
<line x1="380" y1="272" x2="380" y2="304" stroke="#333333" marker-end="url(#arr)" />
<line x1="630" y1="272" x2="630" y2="304" stroke="#333333" marker-end="url(#arr)" />
<rect x="20" y="306" width="220" height="44" rx="6" fill="#f3f3f3" stroke="#333333" />
<text x="130" y="333" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SCHED_FIFO 80, core 2</text>
<rect x="270" y="306" width="220" height="44" rx="6" fill="#f3f3f3" stroke="#333333" />
<text x="380" y="333" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SCHED_FIFO 60, core 3</text>
<rect x="520" y="306" width="220" height="44" rx="6" fill="#f3f3f3" stroke="#333333" />
<text x="630" y="333" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">SCHED_OTHER, cores 0-1</text>
<text x="380" y="376" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">The OS preempts lower-priority threads; callbacks inside one executor run to completion.</text>
</svg>

**Example**

```cpp
#include <pthread.h>
#include <sched.h>
#include <sys/mman.h>

#include <cstdio>
#include <memory>
#include <thread>

#include <rclcpp/rclcpp.hpp>
// "Demo" is the node class defined in the Callback Groups section.

namespace
{
void configure_current_thread(int core, int fifo_priority)
{
  if (core >= 0) {
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(core, &set);
    if (pthread_setaffinity_np(pthread_self(), sizeof(set), &set) != 0) {
      std::fprintf(stderr, "warning: could not set CPU affinity to core %d\n", core);
    }
  }
  if (fifo_priority > 0) {
    sched_param param{};
    param.sched_priority = fifo_priority;
    if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &param) != 0) {
      std::fprintf(stderr, "warning: SCHED_FIFO %d not granted (check rtprio limits)\n",
        fifo_priority);
    }
  }
}
}  // namespace

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);

  // Lock current and future pages to avoid page-fault latency in RT threads.
  if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
    std::fprintf(stderr, "warning: mlockall failed\n");
  }

  auto node = std::make_shared<Demo>();

  rclcpp::executors::SingleThreadedExecutor control_exec;
  rclcpp::executors::SingleThreadedExecutor sensor_exec;

  control_exec.add_callback_group(node->control_group(), node->get_node_base_interface());
  sensor_exec.add_callback_group(node->sensor_group(), node->get_node_base_interface());

  std::thread control_thread([&]() {
    configure_current_thread(/*core=*/2, /*fifo_priority=*/80);
    control_exec.spin();
  });
  std::thread sensor_thread([&]() {
    configure_current_thread(/*core=*/3, /*fifo_priority=*/60);
    sensor_exec.spin();
  });

  control_thread.join();
  sensor_thread.join();
  rclcpp::shutdown();
  return 0;
}
```

OS prerequisites (Linux):

```bash
# /etc/security/limits.conf (or a file in /etc/security/limits.d/)
@realtime  soft  rtprio   99
@realtime  soft  memlock  unlimited
@realtime  hard  rtprio   99
@realtime  hard  memlock  unlimited

sudo groupadd -f realtime
sudo usermod -aG realtime "$USER"   # log out and back in afterwards
```

**Key Points**

- Shared state between executors in different threads needs synchronization. Use a mutex with priority inheritance (`PTHREAD_PRIO_INHERIT`) to bound priority inversion between a high-priority and a low-priority executor thread.
- Keep real-time priorities below critical kernel threads (for example IRQ threads on PREEMPT_RT) unless you have verified the interaction.
- `SCHED_FIFO` threads can starve the system if they spin; keep a lower-priority watchdog or use `sched_rt_runtime_us` limits.

---

### Strategy 2: Subclassing `rclcpp::Executor`

A custom executor derives from `rclcpp::Executor` and overrides `spin()`. The protected helpers `get_next_executable` and `execute_any_executable` give access to the entity selection logic. The built-in selection order cannot be changed through them, so one workable pattern is **drain-then-sort**: block for the first ready callback, opportunistically collect any others that are already ready, sort the batch by your priority function, then execute in order.

**Hazard.** [Unverified] In several distributions, `rclcpp::AnyExecutable` has a destructor that marks its callback group as available again. Copying `AnyExecutable` objects into a container (for example by growing a `std::vector<AnyExecutable>`) can destroy temporaries and release a mutually exclusive group while a callback is still pending, silently breaking mutual exclusion. Hold them by pointer, as below.

**Example**

```cpp
#include <algorithm>
#include <chrono>
#include <functional>
#include <memory>
#include <stdexcept>
#include <vector>

#include <rclcpp/rclcpp.hpp>
#include <rcpputils/scope_exit.hpp>

class PriorityBatchExecutor : public rclcpp::Executor
{
public:
  // Higher return value runs first.
  using PriorityFn = std::function<int(const rclcpp::AnyExecutable &)>;

  explicit PriorityBatchExecutor(
    PriorityFn priority_fn,
    const rclcpp::ExecutorOptions & options = rclcpp::ExecutorOptions())
  : rclcpp::Executor(options), priority_fn_(std::move(priority_fn)) {}

  void spin() override
  {
    if (spinning.exchange(true)) {
      throw std::runtime_error("spin() called while already spinning");
    }
    RCPPUTILS_SCOPE_EXIT(this->spinning.store(false););

    while (rclcpp::ok(this->context_) && spinning.load()) {
      std::vector<std::unique_ptr<rclcpp::AnyExecutable>> batch;

      auto first = std::make_unique<rclcpp::AnyExecutable>();
      if (!get_next_executable(*first)) {   // blocks until work is ready or shutdown
        continue;
      }
      batch.push_back(std::move(first));

      // Non-blocking drain of whatever else is already ready.
      for (;;) {
        auto next = std::make_unique<rclcpp::AnyExecutable>();
        if (!get_next_executable(*next, std::chrono::nanoseconds(0))) {
          break;
        }
        batch.push_back(std::move(next));
      }

      std::stable_sort(
        batch.begin(), batch.end(),
        [this](const auto & a, const auto & b) { return priority_fn_(*a) > priority_fn_(*b); });

      for (auto & exec : batch) {
        execute_any_executable(*exec);
      }
    }
  }

private:
  PriorityFn priority_fn_;
};
```

Usage: derive a priority from the entity, for example `any_exec.timer` for control timers first, then a named subscription.

```cpp
PriorityBatchExecutor executor([](const rclcpp::AnyExecutable & e) {
  if (e.timer) { return 100; }
  if (e.subscription) { return 50; }
  return 0;
});
```

**Key Points**

- This only reorders callbacks that are ready at the same time, and it remains non-preemptive. A long low-priority callback still blocks everything behind it.
- Verify, on your distribution, that a second `get_next_executable` call within the same wait cycle does not return a duplicate of an already-taken entity.
- Protected members such as `get_next_executable`, `execute_any_executable`, and the entity-collection internals have changed between distributions. Pin the distribution and add a build-time test.

---

### Strategy 3: Standalone `rclcpp::WaitSet` Loop

`rclcpp::WaitSet` is a public API for waiting on subscriptions, timers, guard conditions, and other waitables without an executor. A hand-written loop gives complete control over order, so strict fixed-priority polling is straightforward.

**Example**

```cpp
#include <chrono>
#include <functional>
#include <vector>

#include <rclcpp/rclcpp.hpp>
#include <rclcpp/wait_set.hpp>

using namespace std::chrono_literals;

// Channels registered earlier have higher priority.
class FixedPriorityWaitSetLoop
{
public:
  template<typename MsgT>
  void add(
    typename rclcpp::Subscription<MsgT>::SharedPtr sub,
    std::function<void(const MsgT &)> handler)
  {
    wait_set_.add_subscription(sub);
    polls_.push_back([sub, handler]() {
        MsgT msg;
        rclcpp::MessageInfo info;
        if (sub->take(msg, info)) {
          handler(msg);
          return true;
        }
        return false;
      });
  }

  void spin()
  {
    while (rclcpp::ok()) {
      auto result = wait_set_.wait(100ms);
      if (result.kind() != rclcpp::WaitResultKind::Ready) {
        continue;
      }
      // After each handled message, rescan from the highest priority again.
      bool handled = true;
      while (handled && rclcpp::ok()) {
        handled = false;
        for (auto & poll : polls_) {
          if (poll()) {
            handled = true;
            break;
          }
        }
      }
    }
  }

private:
  rclcpp::WaitSet wait_set_;
  std::vector<std::function<bool()>> polls_;
};
```

Create the subscriptions in a callback group that no executor is attached to (`create_callback_group(..., false)`) and pass a no-op callback, because the loop calls `take` itself.

**Key Points**

- This loop gives strict priority order, but it is still non-preemptive, and a message that arrives during a callback waits until that callback returns.
- [Unverified] A hand-rolled loop does not automatically integrate every waitable that executors handle (intra-process buffers, QoS event handlers, action internals). Test your QoS and intra-process settings.
- Periodic work can be driven by computing the `wait` timeout from a `std::chrono::steady_clock` deadline.

---

### Strategy 4: Custom Events Queue

The events executor replaces wait-set polling with a queue of events pushed by the middleware. Because the queue is injectable, a priority queue changes the order in which events are processed while keeping the executor's timer and entity handling.

[Unverified] The `EventsQueue` interface (`enqueue`, `dequeue`, `empty`, `size`) and the `ExecutorEvent` fields below match the experimental headers I am aware of, but the interface is experimental. Check `events_queue.hpp` in your distribution.

**Example**

```cpp
#include <chrono>
#include <condition_variable>
#include <mutex>
#include <queue>
#include <unordered_map>
#include <vector>

#include <rclcpp/experimental/executors/events_executor/events_executor.hpp>
#include <rclcpp/experimental/executors/events_executor/events_queue.hpp>

using rclcpp::experimental::executors::ExecutorEvent;
using rclcpp::experimental::executors::ExecutorEventType;

class PriorityEventsQueue : public rclcpp::experimental::executors::EventsQueue
{
public:
  // Optional per-entity override; falls back to a per-type priority.
  void set_priority(const void * entity_key, int priority)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    overrides_[entity_key] = priority;
  }

  void enqueue(const ExecutorEvent & event) override
  {
    {
      std::lock_guard<std::mutex> lock(mutex_);
      queue_.push(Item{priority_of(event), sequence_++, event});
    }
    cv_.notify_one();
  }

  bool dequeue(ExecutorEvent & event, std::chrono::nanoseconds timeout) override
  {
    std::unique_lock<std::mutex> lock(mutex_);
    if (!cv_.wait_for(lock, timeout, [this]() { return !queue_.empty(); })) {
      return false;
    }
    event = queue_.top().event;
    queue_.pop();
    return true;
  }

  bool empty() const override
  {
    std::lock_guard<std::mutex> lock(mutex_);
    return queue_.empty();
  }

  size_t size() const override
  {
    std::lock_guard<std::mutex> lock(mutex_);
    return queue_.size();
  }

private:
  struct Item
  {
    int priority;
    uint64_t seq;
    ExecutorEvent event;
  };
  struct Compare
  {
    bool operator()(const Item & a, const Item & b) const
    {
      if (a.priority != b.priority) {return a.priority < b.priority;}   // higher first
      return a.seq > b.seq;                                              // FIFO within a level
    }
  };

  int priority_of(const ExecutorEvent & e) const
  {
    auto it = overrides_.find(e.entity_key);
    if (it != overrides_.end()) {return it->second;}
    switch (e.type) {
      case ExecutorEventType::TIMER_EVENT:        return 100;
      case ExecutorEventType::SERVICE_EVENT:      return 60;
      case ExecutorEventType::SUBSCRIPTION_EVENT: return 50;
      default:                                    return 10;
    }
  }

  mutable std::mutex mutex_;
  std::condition_variable cv_;
  std::priority_queue<Item, std::vector<Item>, Compare> queue_;
  std::unordered_map<const void *, int> overrides_;
  uint64_t sequence_{0};
};

// Construction (experimental API, Jazzy/Kilted-style constructor):
// auto queue = std::make_unique<PriorityEventsQueue>();
// rclcpp::experimental::executors::EventsExecutor executor(std::move(queue));
```

**Key Points**

- Ordering only matters when events are queued simultaneously; an empty queue dispatches immediately.
- Starvation is possible with strict priorities. Add aging (raise priority with queue wait time) if low-priority events must eventually run.

---

### Strategy 5: Time-Triggered Pipeline

When determinism matters more than event-driven responsiveness, decouple reception from processing. Subscription callbacks only store the latest message; a single timer callback runs the processing stages in a fixed order. The schedule is static and easy to analyze.

**Example**

```cpp
#include <chrono>
#include <mutex>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/imu.hpp>

using namespace std::chrono_literals;

class CyclicController : public rclcpp::Node
{
public:
  CyclicController() : rclcpp::Node("cyclic_controller")
  {
    imu_sub_ = create_subscription<sensor_msgs::msg::Imu>(
      "imu", rclcpp::SensorDataQoS(),
      [this](sensor_msgs::msg::Imu::ConstSharedPtr msg) {
        std::lock_guard<std::mutex> lock(mutex_);
        latest_imu_ = msg;                        // O(1), no processing here
      });

    cycle_timer_ = create_wall_timer(5ms, [this]() { cycle(); });
  }

private:
  void cycle()
  {
    sensor_msgs::msg::Imu::ConstSharedPtr imu;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      imu = latest_imu_;
    }
    // Fixed order every period: sense -> estimate -> control -> actuate.
    if (imu) {
      estimate(*imu);
    }
    control();
    actuate();
  }

  void estimate(const sensor_msgs::msg::Imu &) {}
  void control() {}
  void actuate() {}

  std::mutex mutex_;
  sensor_msgs::msg::Imu::ConstSharedPtr latest_imu_;
  rclcpp::Subscription<sensor_msgs::msg::Imu>::SharedPtr imu_sub_;
  rclcpp::TimerBase::SharedPtr cycle_timer_;
};
```

**Key Points**

- Worst-case cycle time is the sum of stage costs plus the longest subscription callback that can precede it, which is easy to bound.
- The cost is added latency (up to one period) and dropped intermediate messages.

---

### Strategy 6: The `rclc` Executor (micro-ROS)

In C and micro-ROS environments, the `rclc` executor provides static allocation, a deterministic processing order, trigger conditions, and selectable semantics. Handles are processed in the order in which they were added.

**Example**

```c
#include <rcl/rcl.h>
#include <rclc/rclc.h>
#include <rclc/executor.h>

rclc_executor_t executor;
rcl_allocator_t allocator = rcl_get_default_allocator();

// 3 handles: 2 subscriptions + 1 timer.
rclc_executor_init(&executor, &support.context, 3, &allocator);

// Order of registration = order of processing within one cycle.
rclc_executor_add_subscription(&executor, &imu_sub, &imu_msg, &imu_cb, ON_NEW_DATA);
rclc_executor_add_subscription(&executor, &cmd_sub, &cmd_msg, &cmd_cb, ON_NEW_DATA);
rclc_executor_add_timer(&executor, &control_timer);

// Execute only when all inputs have fresh data.
rclc_executor_set_trigger(&executor, rclc_executor_trigger_all, NULL);

// Read all inputs at the start of a cycle, then process (logical execution time).
rclc_executor_set_semantics(&executor, RCLC_SEMANTICS_LOGICAL_EXECUTION_TIME);

rclc_executor_spin(&executor);
```

**Key Points**

- Trigger conditions (`all`, `any`, `one`, or a custom function) express data-dependent activation, which is useful for sensor fusion.
- Logical execution time semantics make data flow independent of callback execution order within a cycle, improving reproducibility.

---

### Strategy 7: `EventsCBGExecutor`

For general efficiency and multi-threading without a custom scheduler:

The Lyrical release notes show direct instantiation of `rclcpp::executors::EventsCBGExecutor`, and a component container can be launched with `--executor-type events-cbg`. [github](https://github.com/ros2/ros2_documentation/blob/rolling/source/Releases/Release-Lyrical-Luth.rst)

```cpp
rclcpp::init(argc, argv);
rclcpp::executors::EventsCBGExecutor executor;   // Lyrical and newer
executor.add_node(node);
executor.spin();
rclcpp::shutdown();
```

```bash
ros2 run rclcpp_components component_container --executor-type events-cbg
```

The release notes recommend using it with one thread for performance similar to the single-threaded executors. It does not add a priority mechanism: combine it with Strategy 1 when you need OS-level priorities. [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)

---

### Scheduling Theory for Executors

Executor callbacks behave like non-preemptive tasks. Each callback $i$ has worst-case execution time $C_i$ and period or minimum inter-arrival time $T_i$, with deadline $D_i \le T_i$.

Total utilization:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For preemptive rate-monotonic scheduling, a sufficient (not necessary) bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

For preemptive EDF, $U \le 1$ is necessary and sufficient under standard assumptions.

For non-preemptive fixed-priority execution inside one executor, a callback can be blocked by one lower-priority callback that has just started. The blocking term is:

$$B_i = \max_{k \in lp(i)} C_k$$

The queuing delay $w_i$ is found by fixed-point iteration, and the response time follows:

$$w_i^{(m+1)} = B_i + \sum_{j \in hp(i)} \left( \left\lfloor \frac{w_i^{(m)}}{T_j} \right\rfloor + 1 \right) C_j, \qquad R_i = w_i + C_i$$

[Inference] This is the classical non-preemptive fixed-priority analysis applied to an idealized executor model. It ignores executor overhead, DDS latency, and the executor's actual (non-priority) ordering, so treat it as a design estimate, not a guarantee.

**Example**

Three callbacks: a control timer ($C=0.3$ ms, $T=5$ ms), a sensor callback ($C=1.2$ ms, $T=10$ ms), and a planner ($C=8$ ms, $T=100$ ms). Utilization is $0.06 + 0.12 + 0.08 = 0.26$, far below any bound, yet one shared single-threaded executor still fails because of blocking.

```python
import math

def np_fp_response_times(tasks):
    """tasks: list of (name, C, T) in descending priority; times in ms.
    Non-preemptive fixed-priority, deadlines <= periods."""
    results = {}
    for i, (name, c, _t) in enumerate(tasks):
        hp = tasks[:i]
        lp = tasks[i + 1:]
        b = max((x[1] for x in lp), default=0.0)
        w = b
        for _ in range(1000):
            w_next = b + sum((math.floor(w / tj) + 1) * cj for _, cj, tj in hp)
            if abs(w_next - w) < 1e-9:
                break
            w = w_next
        results[name] = w + c
    return results

def p_fp_response_time(c, hp):
    """Preemptive fixed-priority response time; hp is a list of (C, T)."""
    r = c
    while True:
        r_next = c + sum(math.ceil(r / t) * cj for cj, t in hp)
        if abs(r_next - r) < 1e-9:
            return r
        r = r_next

control, sensor, planner = ("control", 0.3, 5), ("sensor", 1.2, 10), ("planner", 8.0, 100)

shared = np_fp_response_times([control, sensor, planner])
print("Single shared executor (non-preemptive):")
for k, v in shared.items():
    print(f"  {k:8s} R = {v:.1f} ms")

split = np_fp_response_times([control, sensor])
planner_r = p_fp_response_time(8.0, [(0.3, 5), (1.2, 10)])
print("Planner isolated in a lower-priority executor thread:")
print(f"  control  R = {split['control']:.1f} ms")
print(f"  sensor   R = {split['sensor']:.1f} ms")
print(f"  planner  R = {planner_r:.1f} ms")
```

**Output**

```text
Single shared executor (non-preemptive):
  control  R = 8.3 ms
  sensor   R = 9.8 ms
  planner  R = 9.5 ms
Planner isolated in a lower-priority executor thread:
  control  R = 1.5 ms
  sensor   R = 1.5 ms
  planner  R = 9.8 ms
```

The control callback misses its 5 ms deadline (8.3 ms) in the shared executor because the planner can block it for 8 ms. Moving the planner to its own lower-priority thread reduces control to 1.5 ms. The remaining blocking comes from the 1.2 ms sensor callback.

---

### Real-Time Tuning Checklist

- **Kernel**: use a PREEMPT_RT kernel for tight latency bounds; measure baseline OS latency with `cyclictest` before attributing jitter to the executor.
- **Memory**: call `mlockall`, pre-fault the stack, and avoid dynamic allocation in callbacks (pre-allocate messages, reserve container capacity). A real-time allocator such as TLSF can be supplied through `rclcpp::ExecutorOptions` memory strategies and publisher/subscription allocators.
- **Isolation**: reserve CPUs with kernel boot parameters (`isolcpus`, `nohz_full`, `rcu_nocbs`) and pin executor threads to them.
- **Logging and I/O**: keep logging, file access, and parameter-server calls out of the hot path.
- **Communication**: prefer intra-process communication or loaned messages for large payloads between nodes in the same process; choose QoS history depths deliberately, because a deep queue hides overload as latency.
- **Locks**: use priority-inheritance mutexes where threads of different priorities share state.
- **Callback budget**: keep every callback short and bounded; push unbounded work to a lower-priority executor.

---

### Observability and Measurement

Do not tune blind. Use `ros2_tracing` (LTTng) to record executor behavior. Relevant tracepoints include `ros2:callback_start`, `ros2:callback_end`, `ros2:rclcpp_executor_wait_for_work`, `ros2:rclcpp_executor_get_next_ready`, and `ros2:rclcpp_executor_execute`.

```bash
sudo apt install ros-${ROS_DISTRO}-ros2trace ros-${ROS_DISTRO}-tracetools-analysis
ros2 trace --session-name executor_study     # press Enter to start; again to stop
```

The `tracetools_analysis` package (`load_file`, `Processor`, `Ros2Handler`, `Ros2DataModelUtil`) turns traces into callback durations and latencies. Compare observed worst-case durations with the $C_i$ values used in your analysis.

For a quick in-process check, measure period error directly:

```cpp
#include <algorithm>
#include <chrono>

class JitterProbe
{
public:
  explicit JitterProbe(std::chrono::nanoseconds period) : period_(period) {}

  void tick()
  {
    const auto now = std::chrono::steady_clock::now();
    if (started_) {
      const auto err = std::chrono::abs((now - last_) - period_);
      max_ = std::max<std::chrono::nanoseconds>(max_, err);
      sum_ += err;
      ++count_;
    }
    last_ = now;
    started_ = true;
  }

  std::chrono::nanoseconds max() const { return max_; }
  std::chrono::nanoseconds mean() const
  {
    return count_ ? sum_ / count_ : std::chrono::nanoseconds{0};
  }

private:
  std::chrono::nanoseconds period_;
  std::chrono::steady_clock::time_point last_{};
  std::chrono::nanoseconds max_{0}, sum_{0};
  std::size_t count_{0};
  bool started_{false};
};
```

Call `tick()` as the first statement of the timer callback and report `max()` and `mean()` periodically from a low-priority thread.

---

### Choosing a Strategy

```mermaid
flowchart TD
    A[Need to control callback scheduling] --> B{Is a hard deadline callback blocked by long callbacks?}
    B -- Yes --> C[Split into callback groups and use one executor thread per priority class]
    B -- No --> D{Is CPU usage or latency of default executors the issue?}
    D -- Yes --> E[Try EventsCBGExecutor or EventsExecutor and measure]
    D -- No --> F{Need strict ordering among simultaneously ready callbacks?}
    F -- Yes --> G{Can you accept experimental or internal APIs?}
    G -- Yes --> H[Custom events queue or Executor subclass]
    G -- No --> I[Standalone WaitSet loop or time-triggered pipeline]
    F -- No --> J[Keep default executors and add callback groups where needed]
    C --> K[Verify with tracing and response-time analysis]
    E --> K
    H --> K
    I --> K
    J --> K
```

---

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Blocking wait on a future inside a mutually exclusive group | Callback hangs forever | Use async callbacks or a separate callback group with a multi-threaded executor |
| Reentrant group with unsynchronized shared state | Data races, intermittent corruption | Add mutexes or switch to a mutually exclusive group |
| One long callback in a high-priority executor | Deadline misses in all callbacks of that executor | Bound callback time; move long work to a lower-priority executor |
| Same node added to two executors | Exception on add | Add callback groups individually, with `automatically_add_to_executor_with_node` set to `false` |
| Copying `AnyExecutable` in a custom executor | Mutual exclusion silently lost | Hold by pointer; do not copy |
| `SCHED_FIFO` thread busy-waiting | System becomes unresponsive | Block in the executor, set RT throttling limits, keep a watchdog |
| Priority inversion through shared locks | Rare, large latency spikes | Priority-inheritance mutexes; lock-free or double-buffered handoff |
| Assuming a fixed internal dispatch order | Breakage after distribution upgrade | Do not rely on default ordering; enforce ordering explicitly |
| Overloaded queue hidden by deep QoS history | Growing latency without drops | Size history deliberately; monitor queue age and callback lateness |

---

### Testing Custom Executors

- Unit-test ordering with `spin_some` or `spin_all` on a test node that publishes a known burst of messages and records handler order. Assert the priority function's expected order.
- Test concurrency guarantees by running two callbacks in the same mutually exclusive group on a multi-threaded executor and asserting they never overlap (an atomic counter that must never exceed 1).
- Run under ThreadSanitizer for custom executors and shared-state code.
- Run soak tests under load (CPU stress on non-isolated cores) while recording maximum callback lateness.
- Pin the ROS 2 distribution in CI. Behavior may vary across distributions, so rerun the suite when upgrading.

---

### Python (`rclpy`) Notes

`rclpy` offers `SingleThreadedExecutor` and `MultiThreadedExecutor(num_threads=N)`, plus `MutuallyExclusiveCallbackGroup` and `ReentrantCallbackGroup`. Because of the Global Interpreter Lock, a multi-threaded `rclpy` executor parallelizes I/O waits but not pure-Python computation. For priority separation, use multiple processes (or move critical loops to C++) rather than threads.

```python
import rclpy
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node


class Worker(Node):
    def __init__(self):
        super().__init__("worker")
        self.fast_group = MutuallyExclusiveCallbackGroup()
        self.slow_group = ReentrantCallbackGroup()
        self.create_timer(0.01, self.fast_tick, callback_group=self.fast_group)
        self.create_timer(1.0, self.slow_tick, callback_group=self.slow_group)

    def fast_tick(self):
        pass

    def slow_tick(self):
        pass


def main():
    rclpy.init()
    node = Worker()
    executor = MultiThreadedExecutor(num_threads=3)
    executor.add_node(node)
    try:
        executor.spin()
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Subclassing `rclpy.executors.Executor` relies on semi-private methods that have changed across distributions, so avoid it for production code unless you pin the distribution.

---

**Conclusion**

Executors are the schedulers of a ROS 2 process, and they are non-preemptive, so the most reliable way to protect time-critical callbacks is to isolate them: callback groups, one executor per priority class, and OS-level real-time threads with CPU affinity. Custom executor subclasses, standalone wait-set loops, and custom events queues refine ordering among ready callbacks but cannot add preemption. Verify every design with response-time analysis and tracing, and expect internal executor APIs to change between distributions.

**Related Topics**

- Callback group design patterns for composable nodes and component containers
- Real-time Linux configuration (PREEMPT_RT, `isolcpus`, `cyclictest`, `sched_rt_runtime_us`)
- Real-time safe memory management (TLSF allocator, pre-allocated messages, loaned messages)
- Intra-process communication and zero-copy transport
- `ros2_tracing` and `tracetools_analysis` workflows
- Response-time analysis of ROS 2 processing chains and end-to-end latency
- micro-ROS and the `rclc` executor trigger and semantics model
- Lifecycle nodes and deterministic start-up/shutdown ordering
- Action server concurrency with multi-threaded executors
- Executor behavior with simulated time and multiple clock sources
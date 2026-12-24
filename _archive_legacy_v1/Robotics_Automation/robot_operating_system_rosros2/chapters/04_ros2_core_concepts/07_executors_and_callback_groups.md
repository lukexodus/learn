## Executors and Callback Groups

### Overview

An executor is the runtime component responsible for waiting on a node's subscriptions, timers, services, and actions, and dispatching their callbacks for execution — it is the mechanism underlying `rclcpp::spin()`/`rclpy.spin()`. Callback groups partition a node's callbacks into sets governing which callbacks may execute concurrently with which others, independent of the executor's own threading model. Together, these determine a node's actual concurrency behavior, and misunderstanding their interaction is a frequent source of deadlocks and unexpected serialization discussed in prior concurrency material. This section covers executor types, callback group semantics, and the combinations that produce correct, deadlock-free concurrent node designs.

### The Role of the Executor

**Key Points**

- Without an executor actively spinning, a node's callbacks never fire, regardless of how many publishers are sending data or how many timers are configured — `rclcpp::spin(node)` / `rclpy.spin(node)` is what actually drives the wait-and-dispatch loop that checks for ready work (an arrived message, an elapsed timer, an incoming service request) and invokes the corresponding callback.
- A single executor instance can manage multiple nodes simultaneously (`executor.add_node(node1); executor.add_node(node2);` in C++, or the equivalent in `rclpy`), which is the mechanism underlying patterns where one process hosts several logically distinct nodes sharing one spin loop, distinct from — though sometimes combined with — component composition.

### Executor Types

| Executor | Threading Model | Behavior |
| --- | --- | --- |
| `SingleThreadedExecutor` | One thread | Processes all callbacks sequentially, one at a time, in the order they become ready; the default and simplest to reason about |
| `MultiThreadedExecutor` | Thread pool | Can execute multiple callbacks concurrently across threads, subject to callback group constraints (below) |
| `StaticSingleThreadedExecutor` | One thread | Like `SingleThreadedExecutor`, but pre-computes the set of waitable entities once rather than rebuilding it each spin iteration, reducing per-iteration overhead for nodes with a large, stable number of subscriptions/timers |

**Example — using a `MultiThreadedExecutor` (C++)**

```cpp
#include "rclcpp/executors/multi_threaded_executor.hpp"

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<MyNode>();

  rclcpp::executors::MultiThreadedExecutor executor;
  executor.add_node(node);
  executor.spin();

  rclcpp::shutdown();
  return 0;
}
```

**Key Points**

- `MultiThreadedExecutor` defaults to a thread pool sized to the number of available CPU cores unless explicitly configured otherwise, though the exact default and configuration API [Unverified] can differ slightly across ROS2 distribution versions and should be checked against the target distribution's documentation.
- `StaticSingleThreadedExecutor` [Inference] is generally preferred over the standard `SingleThreadedExecutor` for performance-sensitive nodes with a fixed, known set of entities at startup, since it avoids the overhead of re-scanning for new/removed waitables on every spin iteration — but it assumes the node's set of subscriptions/timers/services doesn't change dynamically after the executor begins spinning, which is not a universal assumption all node designs satisfy.

### Callback Groups

A callback group is a logical grouping of a node's callbacks (subscriptions, timers, services, actions) that determines whether callbacks *within* that group may run concurrently with each other, independent of which executor type is in use.

**Key Points**

- Every callback belongs to exactly one callback group; if none is explicitly specified when creating a subscription/timer/service, it is placed in the node's **default Mutually Exclusive group**.
- **Mutually Exclusive Callback Group**: callbacks within this group never execute concurrently with each other, even under a `MultiThreadedExecutor` — the executor serializes them, though it may still run them concurrently with callbacks from a *different* group.
- **Reentrant Callback Group**: callbacks within this group may execute concurrently with each other (including, in principle, the same callback re-entering itself if it fires again before a prior invocation completes) — but only actually achieves true parallelism when paired with a `MultiThreadedExecutor`, since a `SingleThreadedExecutor` has only one thread regardless of group configuration.

**Example — creating and using callback groups (C++)**

```cpp
class MyNode : public rclcpp::Node
{
public:
  MyNode() : Node("my_node")
  {
    mutually_exclusive_group_ = this->create_callback_group(
      rclcpp::CallbackGroupType::MutuallyExclusive);
    reentrant_group_ = this->create_callback_group(
      rclcpp::CallbackGroupType::Reentrant);

    rclcpp::SubscriptionOptions options_a;
    options_a.callback_group = mutually_exclusive_group_;
    sub_a_ = this->create_subscription<std_msgs::msg::String>(
      "topic_a", 10, callback_a, options_a);

    rclcpp::SubscriptionOptions options_b;
    options_b.callback_group = reentrant_group_;
    sub_b_ = this->create_subscription<std_msgs::msg::String>(
      "topic_b", 10, callback_b, options_b);
  }

private:
  rclcpp::CallbackGroup::SharedPtr mutually_exclusive_group_;
  rclcpp::CallbackGroup::SharedPtr reentrant_group_;
};
```

### Executor × Callback Group Interaction

```mermaid
flowchart TD
    A[SingleThreadedExecutor] --> B[All callbacks serialize<br/>regardless of group]
    C[MultiThreadedExecutor] --> D[Mutually Exclusive Group]
    C --> E[Reentrant Group]
    D --> F[Callbacks within group<br/>still serialize with each other]
    E --> G[Callbacks within group<br/>may run truly concurrently]
    D -.can run concurrently with.-> E
```

**Key Points**

- This table summarizes the combined behavior, which is the crux of correctly reasoning about ROS2 concurrency:

| Executor | Mutually Exclusive Group | Reentrant Group | Across Different Groups |
| --- | --- | --- | --- |
| `SingleThreadedExecutor` | Serialized (only option — one thread) | Serialized (only option — one thread) | Serialized |
| `MultiThreadedExecutor` | Serialized within the group | May run concurrently within the group | May run concurrently |

- A node with all callbacks in the default Mutually Exclusive group, spun with a `MultiThreadedExecutor`, gains no additional concurrency for those callbacks relative to a `SingleThreadedExecutor` — the thread pool exists but has nothing to parallelize, since the group itself serializes access. Actual concurrency requires *both* a `MultiThreadedExecutor` *and* callbacks distributed across a Reentrant group (or multiple distinct Mutually Exclusive groups, which can run concurrently with each other even though each internally serializes).

### Solving the Service-Call-Deadlock with Callback Groups

The synchronous-service-call-from-within-a-callback deadlock (introduced in prior Services material) can be resolved architecturally using callback groups rather than switching to purely asynchronous calls, when a specific design calls for it.

**Example — isolating a blocking call in its own Reentrant group**

```cpp
class MyNode : public rclcpp::Node
{
public:
  MyNode() : Node("my_node")
  {
    client_group_ = this->create_callback_group(rclcpp::CallbackGroupType::Reentrant);
    client_ = this->create_client<example_interfaces::srv::AddTwoInts>(
      "add_two_ints", rmw_qos_profile_services_default, client_group_);

    timer_group_ = this->create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
    rclcpp::SubscriptionOptions options;
    options.callback_group = timer_group_;
    timer_ = this->create_wall_timer(
      std::chrono::seconds(1),
      [this]() {
        auto request = std::make_shared<example_interfaces::srv::AddTwoInts::Request>();
        auto result = client_->async_send_request(request);
        // With a MultiThreadedExecutor and the client in its own group,
        // a blocking wait here no longer stalls the entire node
      }, timer_group_);
  }

private:
  rclcpp::CallbackGroup::SharedPtr client_group_;
  rclcpp::CallbackGroup::SharedPtr timer_group_;
  rclcpp::Client<example_interfaces::srv::AddTwoInts>::SharedPtr client_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

**Key Points**

- This still requires a `MultiThreadedExecutor` to actually provide the additional thread needed for the response to be processed while the calling callback waits — callback groups alone, under a `SingleThreadedExecutor`, cannot produce genuine concurrency, since there remains only one thread to schedule any of the groups onto.
- [Inference] Most current ROS2 guidance still favors the purely asynchronous (`async_send_request` + future/callback, no blocking wait) pattern as the simpler and more broadly portable solution over multi-group/multi-threaded designs, reserving callback-group-based solutions for cases where a genuinely synchronous-looking call flow is architecturally preferred despite the added executor complexity.

### Choosing an Executor and Grouping Strategy

**Key Points**

- Start with the default (`SingleThreadedExecutor`, default Mutually Exclusive group for everything) unless a specific, identified need — a demonstrated latency problem from serialized callbacks, or an architectural requirement for a blocking call pattern — motivates added complexity, since concurrent designs introduce the full set of race-condition and deadlock hazards covered in prior concurrency material.
- When splitting callbacks across groups, group callbacks that access the *same* shared state into the *same* Mutually Exclusive group (so that group's serialization protects that state), and only place genuinely independent callbacks (no shared state, or already independently synchronized) into a Reentrant group or separate Mutually Exclusive groups.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `MultiThreadedExecutor` shows no performance improvement over `SingleThreadedExecutor` | All callbacks remain in the default Mutually Exclusive group, which serializes regardless of executor thread count | Distribute independent callbacks into separate callback groups (Reentrant or multiple Mutually Exclusive groups) |
| Node deadlocks calling a service from within its own callback | Synchronous blocking call under `SingleThreadedExecutor`, or under `MultiThreadedExecutor` with client and timer sharing the same Mutually Exclusive group | Use async calls, or isolate the client in its own Reentrant group with a `MultiThreadedExecutor` |
| Intermittent data corruption after introducing a `MultiThreadedExecutor` | Shared node member state accessed by multiple callbacks now in a Reentrant group, without mutex protection | Add proper synchronization (mutex/atomic) for any state shared across concurrently-executing callbacks |
| A single slow callback stalls unrelated, independent callbacks | All callbacks in one Mutually Exclusive group under a `SingleThreadedExecutor` | Move genuinely independent callbacks to separate groups and use a `MultiThreadedExecutor` |
| Same callback appears to run on top of itself unexpectedly | Reentrant group allowing true reentrancy on a callback not designed to handle concurrent invocations of itself | Move the callback to a Mutually Exclusive group if self-reentrancy is not intended/safe |

**Related Topics**

- **Concurrency and Multithreading Fundamentals (Mutexes, Race Conditions, Deadlock)**
- **Services and Request/Response Communication: Sync vs Async Calling**
- **Node Composition and Component Containers**
- **Actions and Long-Running Tasks: Execution Threading Patterns**
- **Real-Time Executors and Scheduling Considerations**
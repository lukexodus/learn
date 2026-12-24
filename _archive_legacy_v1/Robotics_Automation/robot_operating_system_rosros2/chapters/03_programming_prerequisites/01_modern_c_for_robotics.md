## Modern C++ for Robotics


### Overview

ROS2's core client library (`rclcpp`) and performance-critical packages rely heavily on C++11-through-C++17/20 idioms — smart pointers, move semantics, lambdas, and templates — rather than older raw-pointer, manual-memory-management C++ styles. This section covers the modern C++ features most directly exercised by ROS2 APIs: smart pointer ownership models, callback and lambda usage, RAII, templates in message-agnostic code, and concurrency primitives relevant to multi-threaded node execution.

### Smart Pointers and Ownership

ROS2's C++ API (`rclcpp`) uses `std::shared_ptr` pervasively for nodes, publishers, subscriptions, and messages, since node lifetimes are managed by the executor rather than by manual `new`/`delete`.

**Key Points**

- A `rclcpp::Node` is virtually always held via `std::shared_ptr<rclcpp::Node>` (or a subclass), because `rclcpp::spin()` and related executor APIs require shared ownership to keep the node alive for the duration of its callbacks.
- Message objects received in subscription callbacks arrive as `std::shared_ptr<const MessageType>` (or `std::unique_ptr` in intra-process, zero-copy configurations), signaling that the callback should not assume exclusive mutable ownership of the data.
- `std::weak_ptr` appears when a node needs to reference another object without extending its lifetime — for instance, a timer callback capturing `this` should generally capture a `std::weak_ptr` to the owning node rather than a raw `this` pointer, to avoid a dangling reference if the node is destroyed while the timer callback is queued.

**Example — creating and spinning a node with `shared_ptr`**

```cpp
#include "rclcpp/rclcpp.hpp"

class MinimalNode : public rclcpp::Node
{
public:
  MinimalNode() : Node("minimal_node") {}
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<MinimalNode>();
  rclcpp::spin(node);
  rclcpp::shutdown();
  return 0;
}
```

`std::make_shared` is preferred over `new MinimalNode()` wrapped in `shared_ptr`, since it performs a single heap allocation for both the object and its control block, rather than two separate allocations.

**Example — safe `weak_ptr` capture in a timer callback**

```cpp
class SensorNode : public rclcpp::Node
{
public:
  SensorNode() : Node("sensor_node")
  {
    timer_ = this->create_wall_timer(
      std::chrono::milliseconds(100),
      [weak_self = weak_from_this()]() {
        if (auto self = weak_self.lock()) {
          RCLCPP_INFO(self->get_logger(), "Tick");
        }
      });
  }

private:
  rclcpp::TimerBase::SharedPtr timer_;
};
```

`weak_from_this()` (available because `rclcpp::Node` inherits from `std::enable_shared_from_this`) obtains a non-owning reference; the lambda checks `lock()` to confirm the node still exists before dereferencing, avoiding undefined behavior if the timer fires after the node's destruction has begun.

### Lambdas and Callbacks

ROS2's subscription, timer, and service APIs accept any callable matching the expected signature, and lambdas are the dominant style in modern examples, replacing older function-pointer or `boost::bind` patterns.

**Example — subscription callback with capture**

```cpp
auto subscription = this->create_subscription<std_msgs::msg::String>(
  "topic", 10,
  [this](std_msgs::msg::String::SharedPtr msg) {
    RCLCPP_INFO(this->get_logger(), "Received: '%s'", msg->data.c_str());
  });
```

**Key Points**

- Capturing `this` is safe within the callback's own class member function *as long as the node's lifetime outlives the subscription* — which `rclcpp` guarantees, since a subscription is destroyed alongside its owning node. This differs from the timer example above, where the queued callback could theoretically outlive an in-progress destruction; both patterns appear in practice, with `weak_ptr` capture being the more defensive choice.
- Member function pointers bound via `std::bind` (`std::bind(&MyClass::callback, this, std::placeholders::_1)`) remain valid and appear in older tutorials, but lambdas are now the more idiomatic and more commonly recommended style due to improved readability and easier capture-list reasoning.

### RAII and Resource Management

Resource Acquisition Is Initialization underlies much of `rclcpp`'s design: publishers, subscriptions, timers, and service clients are all RAII wrappers whose destructors handle DDS-level cleanup (unadvertising topics, releasing discovery resources).

**Key Points**

- Explicit calls to "destroy" a publisher or subscription are rarely necessary; allowing the `SharedPtr` to go out of scope (or resetting it) triggers proper teardown.
- `rclcpp::init()`/`rclcpp::shutdown()` are the primary exceptions to pure RAII in the ROS2 C++ API — they are explicit global lifecycle calls rather than object-scoped, since they govern the underlying DDS participant and signal handling for the entire process.

### Templates in ROS2 Code

Generic, message-type-agnostic utility code is a common use of C++ templates in ROS2 packages — for example, writing a single reusable publisher wrapper for any message type.

**Example — a generic templated publisher helper**

```cpp
template<typename MessageT>
class ThrottledPublisher
{
public:
  ThrottledPublisher(rclcpp::Node * node, const std::string & topic, size_t qos_depth)
  {
    publisher_ = node->create_publisher<MessageT>(topic, qos_depth);
  }

  void publish(const MessageT & msg)
  {
    publisher_->publish(msg);
  }

private:
  typename rclcpp::Publisher<MessageT>::SharedPtr publisher_;
};
```

**Key Points**

- `create_publisher<MessageT>` is itself a template member function of `rclcpp::Node`; wrapping it in a further template (as above) is a common pattern when building reusable infrastructure across many message types without duplicating boilerplate per type.
- The `typename` keyword before `rclcpp::Publisher<MessageT>::SharedPtr` is required because the compiler cannot otherwise know, at template-parsing time, that `SharedPtr` names a type rather than a static member — a standard C++ template disambiguation rule, not something ROS2-specific.

### Move Semantics

Move semantics matter in ROS2 primarily around message passing, particularly for large messages (point clouds, images) where copying is expensive.

**Example — using `std::move` when publishing a large message**

```cpp
auto msg = std::make_unique<sensor_msgs::msg::PointCloud2>();
// ... populate msg ...
publisher_->publish(std::move(msg));
```

**Key Points**

- Publishing via `std::unique_ptr` and `std::move` enables ROS2's intra-process communication optimization: when publisher and subscriber exist in the same process (and are configured for intra-process comms), the message can be transferred by pointer rather than serialized and copied, since ownership transfer via `unique_ptr` guarantees no other reference to the data exists.
- [Inference] This optimization only activates under specific conditions — both nodes in the same process, intra-process communication enabled on the node options, and compatible QoS — so `std::move`-based publishing is a *precondition* for the optimization rather than a guarantee of it; behavior falls back to standard serialization otherwise.

### Concurrency: Callback Groups and Executors

Modern C++ concurrency primitives (`std::mutex`, `std::lock_guard`, `std::atomic`) are commonly needed when a node's data is accessed from multiple callbacks that may run concurrently, which is possible under a `MultiThreadedExecutor` or with reentrant callback groups.

**Example — protecting shared state across callbacks**

```cpp
class StatefulNode : public rclcpp::Node
{
public:
  StatefulNode() : Node("stateful_node")
  {
    sub_ = this->create_subscription<std_msgs::msg::Int32>(
      "input", 10,
      [this](std_msgs::msg::Int32::SharedPtr msg) {
        std::lock_guard<std::mutex> lock(mutex_);
        latest_value_ = msg->data;
      });
  }

private:
  std::mutex mutex_;
  int latest_value_{0};
};
```

**Key Points**

- With the default `SingleThreadedExecutor`, callbacks execute one at a time and explicit locking is technically unnecessary for data accessed only within callbacks — but code is often written defensively with locking anyway to remain correct if the executor model changes later.
- `std::atomic<T>` is a lighter-weight alternative to a mutex for simple flag/counter state shared between callbacks, avoiding lock/unlock overhead for single-variable updates.

### Concurrency Model Diagram

```mermaid
flowchart TD
    A[MultiThreadedExecutor] --> B[Callback Group: Mutually Exclusive]
    A --> C[Callback Group: Reentrant]
    B --> D[Callback 1 - runs alone in group]
    B --> E[Callback 2 - waits for Callback 1]
    C --> F[Callback 3 - may run concurrently]
    C --> G[Callback 4 - may run concurrently with F]
    F -.shared state.-> H[std::mutex / std::atomic required]
    G -.shared state.-> H
```

### C++ Standard and Compiler Considerations

| Aspect | Detail |
| --- | --- |
| Minimum standard | C++17 is the baseline for recent ROS2 distributions (varies by distro; verify against the target distribution's REP) |
| Compiler | GCC is the reference compiler on Ubuntu; Clang is also supported |
| `CMakeLists.txt` declaration | `set(CMAKE_CXX_STANDARD 17)` and `set(CMAKE_CXX_STANDARD_REQUIRED ON)` |
| Structured bindings | Usable for unpacking pairs/tuples returned by some utility APIs (e.g., iterating maps) |
| `auto` return type deduction | Common in short utility/helper functions; used more conservatively in public API headers for readability |

[Unverified] The exact minimum C++ standard enforced can vary slightly between ROS2 distributions and is best confirmed against the specific distribution's REP (ROS Enhancement Proposal) documentation rather than assumed universally.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Segfault in a timer/callback after node appears "destroyed" | Raw `this` captured in a lambda that outlives the node | Capture `weak_from_this()` and `lock()` before use |
| Data race / corrupted shared state under `MultiThreadedExecutor` | Shared member variable accessed from multiple callback groups without synchronization | Guard with `std::mutex`/`std::lock_guard`, or use `std::atomic` for simple types |
| Intra-process zero-copy not activating despite `std::move` | Publisher/subscriber in different processes, or intra-process comms not enabled on node options | Verify `rclcpp::NodeOptions().use_intra_process_comms(true)` and same-process placement |
| Compiler errors referencing "missing typename" in template code | Dependent type name not disambiguated in a template context | Prefix nested dependent types with `typename` |

**Next Steps**

- **`rclcpp` Executors: SingleThreaded vs MultiThreaded vs StaticSingleThreaded**
- **Callback Groups: Mutually Exclusive vs Reentrant**
- **Intra-Process Communication and Zero-Copy Message Passing**
- **Writing Custom Message Types (`.msg`/`.srv`/`.action`) and Generated C++ Bindings**
- **Lifecycle Nodes (`rclcpp_lifecycle`) and Managed State Transitions**
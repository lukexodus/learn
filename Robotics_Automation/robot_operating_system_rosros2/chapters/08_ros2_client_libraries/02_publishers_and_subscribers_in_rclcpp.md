## Publishers and Subscribers in rclcpp

### Overview

`rclcpp` is the C++ client library for ROS2, providing the publisher/subscriber API used for asynchronous, many-to-many data flow between nodes. Functionally it mirrors `rclpy`'s pub/sub model — both sit atop the same underlying DDS middleware and RMW (ROS Middleware) abstraction layer — but `rclcpp` exposes this through templated C++ classes, smart-pointer-managed node lifetimes, and compile-time type binding rather than Python's dynamic typing.

### Basic Publisher

```cpp
#include <chrono>
#include <memory>
#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"

using namespace std::chrono_literals;

class MinimalPublisher : public rclcpp::Node
{
public:
  MinimalPublisher()
  : Node("minimal_publisher"), count_(0)
  {
    publisher_ = this->create_publisher<std_msgs::msg::String>("topic", 10);
    timer_ = this->create_wall_timer(
      500ms, std::bind(&MinimalPublisher::timer_callback, this));
  }

private:
  void timer_callback()
  {
    auto message = std_msgs::msg::String();
    message.data = "Hello World: " + std::to_string(count_++);
    RCLCPP_INFO(this->get_logger(), "Publishing: '%s'", message.data.c_str());
    publisher_->publish(message);
  }
  rclcpp::TimerBase::SharedPtr timer_;
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr publisher_;
  size_t count_;
};

int main(int argc, char * argv[])
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<MinimalPublisher>());
  rclcpp::shutdown();
  return 0;
}
```

`create_publisher<MessageT>(topic_name, qos)` is a template method — the message type is a compile-time template parameter, not a runtime argument as in `rclpy`. This means type mismatches between the declared publisher type and the message passed to `publish()` are caught by the compiler rather than at runtime.

### Basic Subscriber

```cpp
#include <memory>
#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"
using std::placeholders::_1;

class MinimalSubscriber : public rclcpp::Node
{
public:
  MinimalSubscriber()
  : Node("minimal_subscriber")
  {
    subscription_ = this->create_subscription<std_msgs::msg::String>(
      "topic", 10, std::bind(&MinimalSubscriber::topic_callback, this, _1));
  }

private:
  void topic_callback(const std_msgs::msg::String & msg) const
  {
    RCLCPP_INFO(this->get_logger(), "I heard: '%s'", msg.data.c_str());
  }
  rclcpp::Subscription<std_msgs::msg::String>::SharedPtr subscription_;
};

int main(int argc, char * argv[])
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<MinimalSubscriber>());
  rclcpp::shutdown();
  return 0;
}
```

Callback binding uses `std::bind` (or, increasingly common in modern code, a lambda capturing `this`) to register a member function as the subscription's callback. The callback signature typically takes the message by `const &` reference to avoid an unnecessary copy, though `rclcpp` also supports accepting a `std::shared_ptr<const MessageT>` for zero-copy intra-process delivery.

### Ownership and Lifetime: SharedPtr Pattern

Every `rclcpp` entity (`Node`, `Publisher`, `Subscription`, `TimerBase`) is managed via `std::shared_ptr`. Nodes are conventionally constructed with `std::make_shared<T>()` rather than stack allocation, because `rclcpp::spin()` and the executor infrastructure require shared ownership semantics to safely manage node lifetime across callback dispatch.

```cpp
auto node = std::make_shared<MinimalPublisher>();
rclcpp::spin(node);
```

Publisher and subscription handles stored as class members (`rclcpp::Publisher<T>::SharedPtr`) keep the underlying DDS entities alive for the node's lifetime — allowing a raw pointer or local-scope object to go out of scope silently destroys the publisher/subscription, an easy-to-miss C++-specific pitfall with no Python equivalent (Python's reference counting handles this differently, though the analogous "must retain a reference" caution still applies there too).

### The Executor Model

```mermaid
flowchart TD
    A[rclcpp::spin node] --> B[SingleThreadedExecutor default]
    B --> C{Callback ready?}
    C -->|Timer| D[timer_callback executes]
    C -->|Message| E[topic_callback executes]
    C -->|None ready| F[Block on wait set]
    D --> C
    E --> C
    F --> C
```

By default, `rclcpp::spin(node)` uses a `SingleThreadedExecutor`, executing callbacks sequentially on the calling thread — structurally identical to `rclpy`'s default behavior. For concurrent execution:

```cpp
rclcpp::executors::MultiThreadedExecutor executor;
executor.add_node(node);
executor.spin();
```

`rclcpp` additionally exposes **callback groups** (`MutuallyExclusive` vs. `Reentrant`) as a first-class concept for fine-grained control over which callbacks may run concurrently within a `MultiThreadedExecutor` — a more explicit mechanism than what `rclpy` typically surfaces in introductory usage, though the underlying concept exists in both.

### QoS Configuration

```cpp
#include "rclcpp/qos.hpp"

auto qos = rclcpp::QoS(rclcpp::KeepLast(10))
  .reliability(rclcpp::ReliabilityPolicy::Reliable)
  .durability(rclcpp::DurabilityPolicy::Volatile);

publisher_ = this->create_publisher<std_msgs::msg::String>("topic", qos);
```

`rclcpp::QoS` uses a fluent builder pattern rather than a flat constructor argument list. As with `rclpy`, mismatched reliability/durability between publisher and subscriber prevents the DDS layer from matching the endpoints — no exception is thrown; the topic simply shows no delivered messages, diagnosable via:

```bash
ros2 topic info /topic --verbose
```

### Message Field Access

Message types generated from `.msg` files become C++ structs with public members matching field names:

```cpp
// Given Pose2D.msg: float64 x, float64 y, float64 theta
#include "my_package/msg/pose2_d.hpp"

auto msg = my_package::msg::Pose2D();
msg.x = 1.0;
msg.y = 2.0;
msg.theta = 0.0;
publisher_->publish(msg);
```

Note the generated header path and type naming convention: `snake_case.msg` filenames become `PascalCase` C++ types with the header path itself lowercased and underscore-separated (`pose2_d.hpp` for `Pose2D.msg`).

### rclpy vs rclcpp Pub/Sub Comparison

| Aspect | rclpy | rclcpp |
| --- | --- | --- |
| Type binding | Runtime (constructor argument) | Compile-time (template parameter) |
| Object lifetime | Reference-counted (GC) | `std::shared_ptr` explicit |
| Callback binding | Bound method reference | `std::bind` or lambda |
| Default executor | SingleThreadedExecutor | SingleThreadedExecutor |
| Concurrency control | MultiThreadedExecutor | MultiThreadedExecutor + Callback Groups |
| Zero-copy support | Not applicable (Python) | `shared_ptr<const T>` intra-process |

### Publisher/Subscriber Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">rclcpp Pub/Sub (svg_diagram)</text>
<rect x="20" y="50" width="180" height="55" class="box" />
<text x="30" y="70" class="txt">MinimalPublisher</text>
<text x="30" y="85" class="txt">Publisher&lt;String&gt;</text>
<text x="30" y="100" class="txt">::SharedPtr</text>
<rect x="440" y="50" width="180" height="55" class="box" />
<text x="450" y="70" class="txt">MinimalSubscriber</text>
<text x="450" y="85" class="txt">Subscription&lt;String&gt;</text>
<text x="450" y="100" class="txt">::SharedPtr</text>
<rect x="230" y="50" width="180" height="55" class="box" />
<text x="245" y="70" class="txt">RMW / DDS Layer</text>
<text x="245" y="85" class="txt">(discovery, serialization,</text>
<text x="245" y="100" class="txt">QoS enforcement)</text>
<line x1="200" y1="77" x2="230" y2="77" stroke="#38bdf8" />
<line x1="410" y1="77" x2="440" y2="77" stroke="#38bdf8" />
<rect x="20" y="130" width="600" height="35" class="box" />
<text x="30" y="153" class="txt">rclcpp::spin(node) -&gt; Executor dispatches std::bind callback</text>
<rect x="20" y="180" width="600" height="35" class="box" />
<text x="30" y="203" class="txt">QoS must match: ReliabilityPolicy, DurabilityPolicy, HistoryPolicy</text>
</svg>

### Common Pitfalls

- Allowing a `Publisher::SharedPtr` or `Subscription::SharedPtr` to go out of scope (e.g., a local variable in a function rather than a class member), silently tearing down the DDS entity with no runtime warning
- Constructing a node with stack allocation (`MinimalPublisher node;`) instead of `std::make_shared<MinimalPublisher>()`, which breaks compatibility with `rclcpp::spin()`'s shared-ownership expectations
- Capturing `this` in a lambda callback without ensuring the node's lifetime outlives the callback's potential invocation window, risking a dangling pointer if the node is destroyed while callbacks are still queued
- Passing a message by value into a hot-path publish loop when a `const &` or pre-allocated reused message would avoid unnecessary copies — a performance-sensitive concern more pronounced in C++ than in Python's already-boxed objects
- Mismatched QoS between publisher and subscriber causing silent non-delivery, exactly as in `rclpy`, but sometimes harder to spot in C++ since there's no interactive REPL for quick inspection

[Inference] Whether callback signatures accept `const MessageT&`, `std::shared_ptr<const MessageT>`, or `std::unique_ptr<MessageT>` affects whether intra-process zero-copy optimization is actually applied by the middleware, and this behavior can vary by RMW implementation, so performance-critical intra-process pipelines should verify zero-copy is actually occurring rather than assuming it from signature choice alone.

**Related Topics**

- Callback Groups: MutuallyExclusive vs. Reentrant
- Intra-Process Communication and Zero-Copy Messaging
- Composable Nodes (`rclcpp_components`)
- Services and Actions in rclcpp
- Custom Message Definition and Generated Header Conventions
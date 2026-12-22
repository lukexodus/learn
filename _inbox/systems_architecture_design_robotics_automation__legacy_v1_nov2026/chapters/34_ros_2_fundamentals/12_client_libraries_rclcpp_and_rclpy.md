## Client Libraries: rclcpp and rclpy


### Overview

A **ROS 2 client library** is the language-specific API that application code uses to create nodes, publish and subscribe to topics, call services, run actions, read parameters, and schedule callbacks. The two reference client libraries maintained by the ROS 2 core team are:

- **rclcpp**: the C++ client library (C++17 in current distributions).
- **rclpy**: the Python client library (Python 3).

Both are thin, idiomatic layers over a shared C library, **rcl**. This keeps behavior consistent across languages and avoids reimplementing core logic (graph discovery, QoS handling, timers, wait sets, parameters) in each one.

**Key Points**

- Client libraries do not talk to the network directly. They call `rcl`, which calls the **ROS Middleware Interface (rmw)**, which dispatches to a concrete middleware such as DDS or Zenoh.
- Nodes written in different languages interoperate freely, because the wire protocol and message definitions are language-neutral.
- The choice between rclcpp and rclpy is an engineering trade-off between determinism, throughput, and development speed. It is not a compatibility question.

### Layered Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>ROS 2 Client Library Stack (svg_diagram)</title>
<rect x="10" y="10" width="620" height="380" fill="#ffffff" stroke="#333333" />
<text x="320" y="34" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">ROS 2 Client Library Stack (svg_diagram)</text>
<rect x="40" y="50" width="270" height="55" fill="#dbeafe" stroke="#1e3a8a" />
<text x="175" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">User C++ Node (application code)</text>
<rect x="330" y="50" width="270" height="55" fill="#dcfce7" stroke="#166534" />
<text x="465" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">User Python Node (application code)</text>
<rect x="40" y="125" width="270" height="55" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="175" y="157" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">rclcpp (C++ API, executors)</text>
<rect x="330" y="125" width="270" height="55" fill="#bbf7d0" stroke="#166534" />
<text x="465" y="157" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">rclpy (Python API + C extension)</text>
<rect x="40" y="200" width="560" height="50" fill="#fef9c3" stroke="#854d0e" />
<text x="320" y="230" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">rcl (C library: nodes, wait sets, timers, graph, params)</text>
<rect x="40" y="270" width="560" height="45" fill="#fde68a" stroke="#854d0e" />
<text x="320" y="298" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">rmw (middleware abstraction interface)</text>
<rect x="40" y="335" width="175" height="40" fill="#fecaca" stroke="#7f1d1d" />
<text x="127" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">rmw_fastrtps</text>
<rect x="232" y="335" width="175" height="40" fill="#fecaca" stroke="#7f1d1d" />
<text x="320" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">rmw_cyclonedds</text>
<rect x="425" y="335" width="175" height="40" fill="#fecaca" stroke="#7f1d1d" />
<text x="512" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">other rmw (e.g. Zenoh)</text>
</svg>

Message and service types are code-generated from `.msg`, `.srv`, and `.action` files by the `rosidl` toolchain. This produces C++ headers (for example `std_msgs/msg/string.hpp`) for rclcpp and Python modules (for example `std_msgs.msg.String`) for rclpy. Both are backed by language-specific type-support libraries.

```mermaid
flowchart TD
    A[User callback code] --> B[rclcpp / rclpy]
    B --> C[rcl C library]
    C --> D[rmw interface]
    D --> E1[rmw_fastrtps_cpp]
    D --> E2[rmw_cyclonedds_cpp]
    D --> E3[Other rmw implementation]
    E1 --> F[Network / Shared memory]
    E2 --> F
    E3 --> F
```

### Core Concepts Shared by Both Libraries

| Concept | rclcpp | rclpy |
| --- | --- | --- |
| Initialization | `rclcpp::init(argc, argv)` | `rclpy.init(args=args)` |
| Node base class | `rclcpp::Node` | `rclpy.node.Node` |
| Publisher | `create_publisher<MsgT>(topic, qos)` | `create_publisher(MsgT, topic, qos)` |
| Subscription | `create_subscription<MsgT>(topic, qos, cb)` | `create_subscription(MsgT, topic, cb, qos)` |
| Timer | `create_wall_timer(period, cb)` | `create_timer(period_sec, cb)` |
| Service server | `create_service<SrvT>(name, cb)` | `create_service(SrvT, name, cb)` |
| Service client | `create_client<SrvT>(name)` | `create_client(SrvT, name)` |
| Parameters | `declare_parameter<T>(name, default)` | `declare_parameter(name, default)` |
| Logging | `RCLCPP_INFO(get_logger(), ...)` | `self.get_logger().info(...)` |
| Spinning | `rclcpp::spin(node)` | `rclpy.spin(node)` |
| Shutdown | `rclcpp::shutdown()` | `rclpy.shutdown()` / `rclpy.try_shutdown()` |

Note the argument order differs: rclcpp takes the message type as a template parameter, while rclpy takes it as the first argument (publisher, service) or first argument before the callback (subscription).

### Nodes and Lifecycle of a Process

A **node** is the unit of computation in ROS 2. Each node has a name, a namespace, a set of communication endpoints, a parameter set, and a logger. A typical process follows this lifecycle:

1. Initialize the client library context (`init`).
2. Construct one or more nodes.
3. Hand the nodes to an **executor** and spin.
4. On interrupt or `shutdown`, stop spinning, destroy nodes, and release the context.

### Publisher and Subscriber Examples

**Example** (C++ publisher):

```cpp
#include <chrono>
#include <memory>
#include <string>

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"

using namespace std::chrono_literals;

class TalkerNode : public rclcpp::Node
{
public:
  TalkerNode() : Node("talker"), count_(0)
  {
    publisher_ = create_publisher<std_msgs::msg::String>("chatter", 10);
    timer_ = create_wall_timer(500ms, std::bind(&TalkerNode::on_timer, this));
  }

private:
  void on_timer()
  {
    std_msgs::msg::String msg;
    msg.data = "Hello " + std::to_string(count_++);
    RCLCPP_INFO(get_logger(), "Publishing: '%s'", msg.data.c_str());
    publisher_->publish(msg);
  }

  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr publisher_;
  rclcpp::TimerBase::SharedPtr timer_;
  size_t count_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<TalkerNode>());
  rclcpp::shutdown();
  return 0;
}
```

**Example** (C++ subscriber):

```cpp
#include <memory>
#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"

class ListenerNode : public rclcpp::Node
{
public:
  ListenerNode() : Node("listener")
  {
    subscription_ = create_subscription<std_msgs::msg::String>(
      "chatter", 10,
      [this](const std_msgs::msg::String & msg) {
        RCLCPP_INFO(get_logger(), "Heard: '%s'", msg.data.c_str());
      });
  }

private:
  rclcpp::Subscription<std_msgs::msg::String>::SharedPtr subscription_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<ListenerNode>());
  rclcpp::shutdown();
  return 0;
}
```

**Example** (Python publisher):

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class Talker(Node):
    def __init__(self):
        super().__init__('talker')
        self.publisher_ = self.create_publisher(String, 'chatter', 10)
        self.timer = self.create_timer(0.5, self.on_timer)
        self.count = 0

    def on_timer(self):
        msg = String()
        msg.data = f'Hello {self.count}'
        self.count += 1
        self.get_logger().info(f"Publishing: '{msg.data}'")
        self.publisher_.publish(msg)


def main(args=None):
    rclpy.init(args=args)
    node = Talker()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.try_shutdown()


if __name__ == '__main__':
    main()
```

**Example** (Python subscriber):

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class Listener(Node):
    def __init__(self):
        super().__init__('listener')
        self.subscription = self.create_subscription(
            String, 'chatter', self.on_message, 10)

    def on_message(self, msg: String):
        self.get_logger().info(f"Heard: '{msg.data}'")


def main(args=None):
    rclpy.init(args=args)
    node = Listener()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.try_shutdown()


if __name__ == '__main__':
    main()
```

**Output**

```text
[INFO] [talker]: Publishing: 'Hello 0'
[INFO] [listener]: Heard: 'Hello 0'
[INFO] [talker]: Publishing: 'Hello 1'
[INFO] [listener]: Heard: 'Hello 1'
```

(Log formatting varies by distribution and logging configuration.)

### Quality of Service (QoS)

QoS profiles control delivery semantics. Publisher and subscriber profiles must be **compatible**, or no connection is made (the middleware typically raises a QoS incompatibility event and logs a warning).

Commonly used policies:

- **Reliability**: `RELIABLE` (retransmit lost samples) or `BEST_EFFORT` (no retransmit, lower latency).
- **Durability**: `VOLATILE` or `TRANSIENT_LOCAL` (late-joining subscribers receive the last stored samples).
- **History / Depth**: `KEEP_LAST(n)` or `KEEP_ALL`.
- **Deadline, Lifespan, Liveliness**: timing and health contracts.

```cpp
// rclcpp: sensor streams (best-effort, shallow queue)
auto qos = rclcpp::SensorDataQoS();
auto sub = create_subscription<sensor_msgs::msg::LaserScan>(
  "scan", qos, [](sensor_msgs::msg::LaserScan::ConstSharedPtr) {});

// rclcpp: latched-style configuration topic
auto latched = rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local();
auto pub = create_publisher<std_msgs::msg::String>("robot_description", latched);
```

```python
# rclpy equivalents
from rclpy.qos import (QoSProfile, ReliabilityPolicy, DurabilityPolicy,
                       HistoryPolicy, qos_profile_sensor_data)

sensor_sub = self.create_subscription(
    LaserScan, 'scan', self.on_scan, qos_profile_sensor_data)

latched_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL)
```

### Services

Services implement synchronous-style request/response RPC over two hidden topics. Both libraries expose **asynchronous** clients. A callback should never block waiting on a service response unless the executor can run other callbacks concurrently.

**Example** (C++ service client from `main`):

```cpp
#include <chrono>
#include "rclcpp/rclcpp.hpp"
#include "example_interfaces/srv/add_two_ints.hpp"

using AddTwoInts = example_interfaces::srv::AddTwoInts;
using namespace std::chrono_literals;

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = rclcpp::Node::make_shared("add_client");
  auto client = node->create_client<AddTwoInts>("add_two_ints");

  while (!client->wait_for_service(1s)) {
    if (!rclcpp::ok()) { return 1; }
    RCLCPP_INFO(node->get_logger(), "Waiting for service...");
  }

  auto request = std::make_shared<AddTwoInts::Request>();
  request->a = 2;
  request->b = 3;

  auto future = client->async_send_request(request);
  if (rclcpp::spin_until_future_complete(node, future) ==
      rclcpp::FutureReturnCode::SUCCESS)
  {
    RCLCPP_INFO(node->get_logger(), "Sum: %ld", future.get()->sum);
  }
  rclcpp::shutdown();
  return 0;
}
```

**Example** (Python service server and client):

```python
# server
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts


class AddServer(Node):
    def __init__(self):
        super().__init__('add_server')
        self.srv = self.create_service(AddTwoInts, 'add_two_ints', self.handle)

    def handle(self, request, response):
        response.sum = request.a + request.b
        return response
```

```python
# client (called from main, not from inside a callback)
import rclpy
from example_interfaces.srv import AddTwoInts

rclpy.init()
node = rclpy.create_node('add_client')
client = node.create_client(AddTwoInts, 'add_two_ints')
client.wait_for_service()

req = AddTwoInts.Request()
req.a, req.b = 2, 3
future = client.call_async(req)
rclpy.spin_until_future_complete(node, future)
node.get_logger().info(f'Sum: {future.result().sum}')
node.destroy_node()
rclpy.shutdown()
```

### Actions

**Actions** support long-running, preemptible tasks with feedback (for example "navigate to pose" or "execute trajectory"). An action is built from three services (goal, cancel, result) and two topics (feedback, status). Each library provides a server and client implementation:

- C++: `rclcpp_action::create_server<ActionT>` and `rclcpp_action::create_client<ActionT>`, with the `rclcpp_action` package as an extra dependency.
- Python: `rclpy.action.ActionServer` and `rclpy.action.ActionClient`.

A server defines three handlers: goal acceptance (accept or reject), cancel handling, and execution (which publishes feedback and returns a result).

### Parameters

Parameters are typed, per-node configuration values that can be set at launch, from YAML, or at runtime, and that can be observed or validated by callbacks.

```cpp
// rclcpp
declare_parameter<double>("gain", 1.0);
double gain = get_parameter("gain").as_double();

param_cb_handle_ = add_on_set_parameters_callback(
  [](const std::vector<rclcpp::Parameter> & params) {
    rcl_interfaces::msg::SetParametersResult result;
    result.successful = true;
    for (const auto & p : params) {
      if (p.get_name() == "gain" && p.as_double() < 0.0) {
        result.successful = false;
        result.reason = "gain must be non-negative";
      }
    }
    return result;
  });
// member: rclcpp::node_interfaces::OnSetParametersCallbackHandle::SharedPtr param_cb_handle_;
```

```python
# rclpy
from rcl_interfaces.msg import SetParametersResult

self.declare_parameter('gain', 1.0)
gain = self.get_parameter('gain').get_parameter_value().double_value

def on_params(params):
    for p in params:
        if p.name == 'gain' and p.value < 0.0:
            return SetParametersResult(successful=False,
                                       reason='gain must be non-negative')
    return SetParametersResult(successful=True)

self.add_on_set_parameters_callback(on_params)
```

Parameters must be **declared** before use unless the node is created with `allow_undeclared_parameters` enabled.

### Executors and Callback Groups

An **executor** is the scheduler that pulls ready work (messages, timer expirations, service requests, action events) out of the middleware via a wait set and invokes the associated callbacks. A **callback group** controls which callbacks of a node may run concurrently.

**Executor types**

| Executor | rclcpp | rclpy | Behavior |
| --- | --- | --- | --- |
| Single-threaded | `SingleThreadedExecutor` | `SingleThreadedExecutor` | One callback at a time; simplest and most predictable. |
| Multi-threaded | `MultiThreadedExecutor` | `MultiThreadedExecutor` | Thread pool; concurrency governed by callback groups. |
| Static single-threaded | `StaticSingleThreadedExecutor` | n/a | Lower overhead by fixing the entity set at spin time. |
| Events-based | `EventsExecutor` (availability varies by distribution) | availability varies | Event-driven rather than wait-set polling; verify support in your distribution. |

**Callback group types**

- **MutuallyExclusive**: callbacks in the group never run concurrently (the default for a node's default group).
- **Reentrant**: callbacks in the group may run in parallel, including multiple invocations of the same callback. Your code must be thread-safe.

```cpp
// rclcpp: dedicated groups for control vs. diagnostics
auto control_group = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
auto diag_group    = create_callback_group(rclcpp::CallbackGroupType::Reentrant);

control_timer_ = create_wall_timer(1ms, [this]() { control_step(); }, control_group);

rclcpp::SubscriptionOptions opts;
opts.callback_group = diag_group;
diag_sub_ = create_subscription<diagnostic_msgs::msg::DiagnosticArray>(
  "diagnostics", 10, [this](diagnostic_msgs::msg::DiagnosticArray::ConstSharedPtr) {}, opts);

// main()
rclcpp::executors::MultiThreadedExecutor exec(rclcpp::ExecutorOptions(), 4);
exec.add_node(node);
exec.spin();
```

```python
# rclpy
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor

control_group = MutuallyExclusiveCallbackGroup()
diag_group = ReentrantCallbackGroup()

self.create_timer(0.01, self.control_step, callback_group=control_group)
self.create_subscription(DiagnosticArray, 'diagnostics', self.on_diag, 10,
                         callback_group=diag_group)

executor = MultiThreadedExecutor(num_threads=4)
executor.add_node(node)
try:
    executor.spin()
finally:
    executor.shutdown()
```

**Scheduling feasibility.** For callbacks driven by periodic timers on a single-threaded executor, a necessary (not sufficient) condition is that total utilization not exceed one core's capacity:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

where $C_i$ is the worst-case execution time of callback $i$ and $T_i = 1/f_i$ is its period. A 1 kHz control timer has $T = 1\,\text{ms}$, so any other callback sharing that executor and callback group that runs longer than the remaining slack will cause deadline misses. Executor scheduling is not hard real-time by default; actual jitter depends on the OS scheduler, middleware, and system load.

```mermaid
sequenceDiagram
    participant MW as Middleware (rmw)
    participant WS as Wait Set (rcl)
    participant EX as Executor
    participant CB as User Callback
    loop spin()
        EX->>WS: wait(timeout)
        MW-->>WS: data / timer ready
        WS-->>EX: ready entities
        EX->>EX: select next ready entity (respect callback group)
        EX->>CB: invoke callback
        CB-->>EX: return
    end
```

### Zero-Copy and Intra-Process Communication

Within a single process, rclcpp can bypass serialization and the middleware when **intra-process communication** is enabled. This is useful for large messages such as images and point clouds when several nodes are composed into one process.

```cpp
auto options = rclcpp::NodeOptions().use_intra_process_comms(true);
auto node = std::make_shared<MyNode>(options);

// Publish with unique_ptr to allow ownership transfer without copying
auto msg = std::make_unique<sensor_msgs::msg::Image>();
publisher_->publish(std::move(msg));
```

Intra-process communication is an rclcpp feature. rclpy does not provide an equivalent ownership-transfer path (behavior may vary by distribution). Ownership semantics, QoS restrictions (for example around durability), and the number of subscribers affect whether a copy is made.

### Component Composition

rclcpp supports **composable nodes**: nodes built as shared libraries and loaded into a container process at runtime. This reduces process count and enables intra-process communication.

```cpp
#include "rclcpp_components/register_node_macro.hpp"
RCLCPP_COMPONENTS_REGISTER_NODE(my_pkg::TalkerNode)
```

In CMake:

```cmake
rclcpp_components_register_node(talker_component
  PLUGIN "my_pkg::TalkerNode"
  EXECUTABLE talker)
```

Composition is a first-class C++ feature. Python nodes run as standalone processes (or as nodes inside a Python-hosted executor) and are not loaded as components by the standard component container.

### Lifecycle (Managed) Nodes

Managed nodes implement a deterministic state machine (`Unconfigured`, `Inactive`, `Active`, `Finalized`, with transitional states) so that systems can bring up, pause, and tear down components in a controlled order. In C++, derive from `rclcpp_lifecycle::LifecycleNode` and override `on_configure`, `on_activate`, `on_deactivate`, `on_cleanup`, and `on_shutdown`. Python lifecycle support exists in recent distributions but has historically lagged behind C++; verify availability and API in the distribution you target.

### Time, Clocks, and Simulation

- Each node has a clock accessible with `get_clock()` and `now()`.
- Setting the parameter `use_sim_time` to `true` makes the node follow the `/clock` topic (typically published by a simulator) instead of the system clock.
- Wall timers (`create_wall_timer`) use the steady/system clock and ignore simulated time. In rclcpp, `create_timer` with the node clock follows ROS time. In rclpy, `create_timer` uses ROS time by default.
- Prefer `rclcpp::Time` / `rclpy.time.Time` and message header stamps for data synchronization rather than raw system time.

### Build and Packaging

**C++ (`ament_cmake`)**

`package.xml`:

```xml
<depend>rclcpp</depend>
<depend>std_msgs</depend>
<buildtool_depend>ament_cmake</buildtool_depend>
```

`CMakeLists.txt`:

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_pkg)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_executable(talker src/talker.cpp)
target_link_libraries(talker PRIVATE rclcpp::rclcpp ${std_msgs_TARGETS})

install(TARGETS talker DESTINATION lib/${PROJECT_NAME})
ament_package()
```

(Older tutorials use `ament_target_dependencies(talker rclcpp std_msgs)`, which remains common but is being superseded by modern CMake targets in newer distributions.)

**Python (`ament_python`)**

`setup.py`:

```python
from setuptools import find_packages, setup

package_name = 'my_pkg'

setup(
    name=package_name,
    version='0.1.0',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages', ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    entry_points={
        'console_scripts': [
            'talker = my_pkg.talker:main',
        ],
    },
)
```

`package.xml` needs `<exec_depend>rclpy</exec_depend>` and `<exec_depend>std_msgs</exec_depend>`, plus `<buildtool_depend>`/`<export><build_type>ament_python</build_type></export>`.

Build and run:

```bash
colcon build --packages-select my_pkg
source install/setup.bash
ros2 run my_pkg talker
```

### rclcpp vs. rclpy

| Dimension | rclcpp | rclpy |
| --- | --- | --- |
| Language runtime | Compiled C++ | Interpreted Python; calls into a C extension for rcl |
| Latency and jitter | Lower, more controllable | Higher; garbage collection and interpreter overhead add variability |
| Multi-core parallelism | Real parallelism with `MultiThreadedExecutor` | Limited by the GIL for pure-Python work; I/O and native calls can overlap |
| Intra-process zero-copy | Supported | Not equivalent |
| Component composition | Supported | Not via standard component containers |
| Real-time suitability | Feasible with careful design (see below) | Not recommended for hard real-time loops |
| Development speed | Slower (build, templates, memory management) | Faster (scripts, REPL, rich ecosystem such as NumPy and OpenCV) |
| Typical robotics use | Drivers, controllers, perception pipelines, planners | Orchestration, tooling, prototyping, data analysis, tests |
| Feature parity | Reference implementation | Generally close; some features arrive later |

**Choosing between them**

- Use rclcpp for high-rate control loops, hardware drivers, large-message pipelines, and anything needing bounded latency.
- Use rclpy for glue logic, mission and behavior scripts, ML inference wrappers, test harnesses, and rapid prototyping.
- Mixed-language systems are normal. A C++ controller and a Python supervisor can run side by side and exchange topics, services, and actions.

### Real-Time Considerations

ROS 2 client libraries are not hard real-time out of the box. Typical practices when targeting low jitter with rclcpp:

- Run on a real-time kernel (for example PREEMPT_RT on Linux) and set thread priorities and CPU affinity.
- Pre-allocate memory and avoid dynamic allocation, locking, and logging in the critical path after initialization.
- Use fixed-size or loaned messages where the middleware supports them.
- Isolate the control callback in its own callback group, and consider a dedicated executor and thread.
- Measure with tracing tools such as `ros2_tracing` rather than assuming determinism.

Achievable jitter depends on the middleware, the OS configuration, hardware, and workload. [Unverified] for any specific figure without benchmarking on the target system.

### Common Pitfalls

1. **Blocking inside callbacks.** A long computation or a synchronous wait stalls every callback in the same mutually exclusive group, and on a single-threaded executor stalls the entire node.
2. **Deadlocking on service calls.** Calling a service and waiting for the future from inside a callback on a single-threaded executor can deadlock, because the executor cannot process the response while the callback is blocked. Use separate callback groups with a multi-threaded executor, or restructure the flow to be asynchronous.
3. **Spinning in a constructor.** Calling `spin` inside a node's constructor prevents construction from completing. Spin only from `main` or an executor.
4. **Lifetime errors in C++.** Entities such as subscriptions, timers, and clients are held by `shared_ptr`. If you do not store them, they are destroyed immediately and their callbacks stop. Avoid capturing `this` in callbacks that can outlive the node.
5. **QoS mismatch.** A `RELIABLE` subscriber will not connect to a `BEST_EFFORT` publisher. Check `ros2 topic info -v <topic>` to compare profiles.
6. **Thread safety.** With a reentrant group or multiple executors, protect shared state with mutexes or atomics.
7. **Python shutdown races.** Prefer `rclpy.try_shutdown()` in `finally` blocks, since `rclpy.shutdown()` raises if the context was already shut down (for example after a signal handler).
8. **Forgetting declarations.** Reading an undeclared parameter raises an error unless undeclared parameters are explicitly allowed.

### Debugging and Introspection

```bash
ros2 node list
ros2 node info /talker
ros2 topic list -t
ros2 topic echo /chatter
ros2 topic hz /chatter
ros2 param list /talker
ros2 service call /add_two_ints example_interfaces/srv/AddTwoInts "{a: 2, b: 3}"
ros2 doctor --report
```

Logging severity can be set per node at launch, for example `--ros-args --log-level talker:=debug`.

### Testing

- **C++**: use `ament_cmake_gtest` with GoogleTest; construct nodes in-process and spin an executor in a helper thread to exercise callbacks.
- **Python**: use `pytest` (via `ament_cmake_pytest` or `ament_python` test configuration), creating nodes with `rclpy.create_node` and spinning with `rclpy.spin_once` or an executor.
- **System-level**: use `launch_testing` to start real nodes, then assert on topic traffic and process exit codes.

### Other Client Libraries

Beyond the two reference libraries, the ROS 2 ecosystem includes additional client libraries at varying maturity levels:

- **rclc**: a C client library layered on `rcl`, used primarily with micro-ROS on microcontrollers.
- **rclnodejs** (Node.js), **rclrs** (Rust), and other community bindings for languages such as C#, Ada, and Go. Their support status and feature coverage vary and should be verified before adopting them.

**Conclusion**

rclcpp and rclpy are two language front ends over the same core stack (`rcl`, `rmw`, and a pluggable middleware), so they share concepts, QoS semantics, and wire compatibility. rclcpp is the choice for performance-critical and deterministic components, supplemented by features such as intra-process communication and composition. rclpy favors rapid development and integration with Python tooling. Robust robotic systems commonly combine both, with disciplined use of executors, callback groups, and QoS profiles.

**Related Topics**

- Executors and callback group scheduling in depth
- QoS policy compatibility and tuning
- Lifecycle (managed) nodes and system bring-up orchestration
- Component composition and containers
- Launch files (Python, XML, YAML) and parameter files
- Real-time programming with ROS 2 (PREEMPT_RT, tracing with `ros2_tracing`)
- Custom interfaces (`.msg`, `.srv`, `.action`) and `rosidl`
- micro-ROS and `rclc` for embedded targets
- Middleware selection (Fast DDS, Cyclone DDS, Zenoh) and `rmw` configuration
## Component Composition and Intra Process Communication


### Overview

Two related ROS 2 techniques let you trade process isolation for efficiency:

- **Composition** runs several nodes inside one operating-system process. Nodes are written as **components**: classes compiled into shared libraries that a **component container** can load at run time (or that a launch file loads at startup). A container is a process that hosts a `ComponentManager` node, an executor (the scheduler that runs callbacks), and the loaded component nodes.
- **Intra-process communication (IPC)** is an `rclcpp` mechanism that lets a publisher and subscriptions in the same process exchange messages directly in memory, bypassing serialization and the middleware (the RMW layer, which normally performs discovery, serialization, and transport). With the right ownership semantics, a message can travel from publisher to subscriber with zero copies.

Composition is what makes intra-process communication useful in practice. Components from different packages are placed in one process so that large data flows (images, point clouds) stay in memory.

**Key Points**

- Composition is a deployment decision, not a code rewrite. The same component can run in its own process, inside a shared container, or both across configurations.
- Intra-process communication needs publisher and subscriber to be in the same process and to have the feature enabled. It is an `rclcpp` (C++) feature.
- Zero-copy requires message ownership to be transferred with `std::unique_ptr`. Publishing a `const` reference makes a copy first.
- Composition trades fault isolation for performance. A crash in one component takes down the whole container.
- Executor choice inside the container determines whether components run in parallel (see the executor section).

### Why Compose

| Aspect | Separate processes | Composed in one process |
| --- | --- | --- |
| Message path | Serialize, middleware transport, deserialize | In-memory hand-off when intra-process is enabled |
| Large-message cost | Several copies per hop | Zero to few copies |
| Process count and memory overhead | One runtime per node | One runtime shared |
| Fault isolation | Strong | Weak: one crash ends the container |
| Debuggability | Per-process tools, easy restart per node | Shared address space, harder to attribute faults |
| Deployment flexibility | Fixed at build | Decided at launch or load time |
| Language mix | Any client library | C++ components only for standard containers |

**Copy-cost model.** Let $S$ be the message size in bytes, $f$ the publish rate, and $n$ the number of subscribers. A rough model of data copied per second is:

$$W_{inter} \approx f \cdot S \cdot (a + n\,b)$$



$$W_{intra} \approx f \cdot S \cdot \bigl(\delta + (k-1)^{+}\bigr)$$

where $a$ is serialization copies per publish, $b$ is transfer plus deserialization copies per subscriber, $\delta = 1$ if the publisher uses `publish(const Msg&)` (one copy to create an owned message) and $0$ if it publishes a `unique_ptr`, $k$ is the number of subscriptions that require ownership, and $(x)^{+} = \max(x, 0)$. [Inference] This is a simplified model, and real costs depend on the middleware, transport (shared memory versus UDP), and allocator behavior.

As a concrete scale: a 1920x1080 RGB8 image is $1920 \times 1080 \times 3 = 6{,}220{,}800$ bytes, and at 30 Hz one copy of that stream is about 187 MB/s of memory traffic. Each avoided copy per hop is therefore significant on embedded hardware.

### Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img">
<title>Component Container and Intra-Process Path (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" stroke="#333333" />
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">Component Container and Intra-Process Path (svg_diagram)</text>
<rect x="20" y="45" width="510" height="340" fill="#f8fafc" stroke="#1e3a8a" stroke-width="2" />
<text x="275" y="66" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Container process (ComponentManager + executor)</text>
<rect x="40" y="85" width="140" height="60" fill="#dbeafe" stroke="#1e3a8a" />
<text x="110" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Camera component</text>
<rect x="210" y="85" width="140" height="60" fill="#dbeafe" stroke="#1e3a8a" />
<text x="280" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Processor component</text>
<rect x="380" y="85" width="130" height="60" fill="#dbeafe" stroke="#1e3a8a" />
<text x="445" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Detector component</text>
<line x1="180" y1="115" x2="210" y2="115" stroke="#166534" stroke-width="3" />
<line x1="350" y1="115" x2="380" y2="115" stroke="#166534" stroke-width="3" />
<text x="275" y="165" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#166534">unique_ptr hand-off, no serialization</text>
<rect x="40" y="180" width="470" height="45" fill="#dcfce7" stroke="#166534" />
<text x="275" y="207" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Intra-process manager (per-subscription buffers, ownership tracking)</text>
<rect x="40" y="240" width="470" height="45" fill="#fde68a" stroke="#854d0e" />
<text x="275" y="267" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Executor (single, multi-threaded, isolated or events-cbg)</text>
<rect x="40" y="300" width="470" height="60" fill="#fecaca" stroke="#7f1d1d" />
<text x="275" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">rclcpp / rcl / rmw</text>
<text x="275" y="345" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">serialization and middleware for out-of-process peers</text>
<rect x="570" y="120" width="130" height="90" fill="#e5e7eb" stroke="#374151" />
<text x="635" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Other processes</text>
<text x="635" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">RViz, rosbag2,</text>
<text x="635" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">remote nodes</text>
<line x1="530" y1="330" x2="635" y2="330" stroke="#7f1d1d" stroke-width="2" />
<line x1="635" y1="330" x2="635" y2="210" stroke="#7f1d1d" stroke-width="2" />
<text x="590" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">DDS or Zenoh via RMW</text>
<rect x="570" y="235" width="130" height="70" fill="#f3e8ff" stroke="#581c87" />
<text x="635" y="262" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Shared libraries (.so)</text>
<text x="635" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">loaded at run time</text>
</svg>

A container loads components through service calls to its `ComponentManager` node. The manager exposes load, unload, and list services, so tools such as `ros2 component load` and launch actions drive it the same way.

```mermaid
sequenceDiagram
    participant U as User / launch file
    participant C as ComponentManager (container)
    participant L as Class loader
    participant E as Executor
    U->>C: LoadNode request (package, plugin, name, params, remaps, extra args)
    C->>L: open shared library, find registered plugin
    L-->>C: factory for the component class
    C->>C: build NodeOptions from request arguments
    C->>L: instantiate component with NodeOptions
    L-->>C: node instance
    C->>E: add node to executor
    C-->>U: LoadNode response (unique id, full node name)
```

### Writing a Component

A component is an ordinary `rclcpp::Node` subclass with three rules:

1. The constructor takes `const rclcpp::NodeOptions &` and passes it to the `Node` base class. The container uses those options to configure the node (name, namespace, parameters, remaps, intra-process setting).
2. It has no `main()`, never calls `rclcpp::init` or `shutdown`, and never spins. The container owns those.
3. It is registered with `RCLCPP_COMPONENTS_REGISTER_NODE` and built into a **shared library**.

**Example** (a camera component and a processing component using intra-process hand-off):

```cpp
// src/camera.cpp
#include <chrono>
#include <memory>

#include "rclcpp/rclcpp.hpp"
#include "rclcpp_components/register_node_macro.hpp"
#include "sensor_msgs/msg/image.hpp"

using namespace std::chrono_literals;

namespace perception_pkg
{
class Camera : public rclcpp::Node
{
public:
  explicit Camera(const rclcpp::NodeOptions & options)
  : Node("camera", options)
  {
    pub_ = create_publisher<sensor_msgs::msg::Image>("image", rclcpp::SensorDataQoS());
    timer_ = create_wall_timer(33ms, [this]() {
        auto msg = std::make_unique<sensor_msgs::msg::Image>();
        msg->header.stamp = now();
        msg->width = 1920;
        msg->height = 1080;
        msg->encoding = "rgb8";
        msg->step = msg->width * 3;
        msg->data.resize(static_cast<size_t>(msg->step) * msg->height);
        // Transfer ownership: the message is moved, never copied
        pub_->publish(std::move(msg));
      });
  }

private:
  rclcpp::Publisher<sensor_msgs::msg::Image>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};
}  // namespace perception_pkg

RCLCPP_COMPONENTS_REGISTER_NODE(perception_pkg::Camera)
```

```cpp
// src/processor.cpp
#include <memory>

#include "rclcpp/rclcpp.hpp"
#include "rclcpp_components/register_node_macro.hpp"
#include "sensor_msgs/msg/image.hpp"

namespace perception_pkg
{
class Processor : public rclcpp::Node
{
public:
  explicit Processor(const rclcpp::NodeOptions & options)
  : Node("processor", options)
  {
    pub_ = create_publisher<sensor_msgs::msg::Image>("image_processed", rclcpp::SensorDataQoS());
    // UniquePtr callback: this subscription takes ownership of the message
    sub_ = create_subscription<sensor_msgs::msg::Image>(
      "image", rclcpp::SensorDataQoS(),
      [this](sensor_msgs::msg::Image::UniquePtr msg) {
        // modify in place, then pass ownership on
        if (!msg->data.empty()) { msg->data[0] = 255; }
        pub_->publish(std::move(msg));
      });
  }

private:
  rclcpp::Publisher<sensor_msgs::msg::Image>::SharedPtr pub_;
  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr sub_;
};
}  // namespace perception_pkg

RCLCPP_COMPONENTS_REGISTER_NODE(perception_pkg::Processor)
```

**Example** (`CMakeLists.txt`):

```cmake
cmake_minimum_required(VERSION 3.8)
project(perception_pkg)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_components REQUIRED)
find_package(sensor_msgs REQUIRED)

add_library(perception_components SHARED
  src/camera.cpp
  src/processor.cpp)
ament_target_dependencies(perception_components rclcpp rclcpp_components sensor_msgs)

# Register each plugin; the first form also builds a standalone executable
rclcpp_components_register_node(perception_components
  PLUGIN "perception_pkg::Camera"
  EXECUTABLE camera_node)
rclcpp_components_register_nodes(perception_components "perception_pkg::Processor")

install(TARGETS perception_components
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)

ament_package()
```

`package.xml` needs `rclcpp`, `rclcpp_components`, and `sensor_msgs` dependencies. Newer distributions favor modern CMake targets over `ament_target_dependencies`, so check the macros for your distribution.

### Containers, Executors and Loading Components

**Container flavors.** Containers differ in their executor:

- **Component Container**: a single-threaded executor for all components.
- **Component Container Isolated**: a dedicated single-threaded executor for each component.
- **Component Container MT**: a multi-threaded executor.

In Lyrical Luth these variants are selected with an `--executor-type` option on one executable, as the current composition tutorial shows:

```bash
# Multi-threaded executor with 4 threads
ros2 run rclcpp_components component_container --executor-type multi-threaded --ros-args -p thread_num:=4

# Callback-group events executor
ros2 run rclcpp_components component_container --executor-type events-cbg --ros-args -p thread_num:=1

# Isolated: each component gets its own executor
ros2 run rclcpp_components component_container --executor-type multi-threaded --isolated
```

In earlier distributions the same choices were separate executables, for example `component_container_mt` with `-p thread_num:=4`, plus a `--use_multi_threaded_executor` argument for the isolated variant. Use the form your distribution documents.

**Loading and managing components at run time:**

```bash
# Terminal 1: start a container
ros2 run rclcpp_components component_container

# Terminal 2: discover and load
ros2 component types
ros2 component load /ComponentManager perception_pkg perception_pkg::Camera
ros2 component load /ComponentManager perception_pkg perception_pkg::Processor
ros2 component list
ros2 component unload /ComponentManager 1 2
```

**Output**

```text
perception_pkg
  perception_pkg::Camera
  perception_pkg::Processor
/ComponentManager
  1  /camera
  2  /processor
Unloaded component 1 from '/ComponentManager' container
Unloaded component 2 from '/ComponentManager' container
```

The tutorial also shows loading with a custom node name (`--node-name`) or namespace (`--node-namespace`), and starting a container under a different name and namespace with `-r __node:=MyContainer -r __ns:=/ns`, then loading into `/ns/MyContainer`. The load command accepts per-component parameters, remappings, and extra arguments, including the option that enables intra-process communication for that component. Run `ros2 component load --help` for the exact flags in your distribution.

### Composing in Launch Files

Launch files can start a container with components, or load components into an existing container. The ROS documentation's launch guide shows both patterns in XML, YAML, and Python, and notes that its examples use an extra argument to set up intra-process communication between the nodes.

**Example** (Python launch file):

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    container = ComposableNodeContainer(
        name='perception_container',
        namespace='',
        package='rclcpp_components',
        executable='component_container',
        # Lyrical-style executor selection; older distributions use
        # executable='component_container_mt' instead
        arguments=['--executor-type', 'multi-threaded'],
        composable_node_descriptions=[
            ComposableNode(
                package='perception_pkg',
                plugin='perception_pkg::Camera',
                name='camera',
                remappings=[('image', 'camera/image_raw')],
                extra_arguments=[{'use_intra_process_comms': True}]),
            ComposableNode(
                package='perception_pkg',
                plugin='perception_pkg::Processor',
                name='processor',
                remappings=[('image', 'camera/image_raw')],
                extra_arguments=[{'use_intra_process_comms': True}]),
        ],
        output='screen',
        respawn=True)
    return LaunchDescription([container])
```

**Example** (XML launch file):

```xml
<launch>
  <node_container pkg="rclcpp_components" exec="component_container"
                  name="perception_container" namespace="">
    <composable_node pkg="perception_pkg" plugin="perception_pkg::Camera" name="camera">
      <extra_arg name="use_intra_process_comms" value="true"/>
    </composable_node>
    <composable_node pkg="perception_pkg" plugin="perception_pkg::Processor" name="processor">
      <extra_arg name="use_intra_process_comms" value="true"/>
    </composable_node>
  </node_container>
</launch>
```

To add components to a container that is already running (for example one started elsewhere), use the `LoadComposableNodes` action with `target_container` set to the container's full name.

### Intra-Process Communication in Depth

#### Enabling it

Intra-process communication is configured through node options, as the ROS demo shows:

```cpp
rclcpp::NodeOptions options;
options.use_intra_process_comms(true);
auto node = std::make_shared<MyNode>("my_node", options);
```

Components receive their options from the container, so launch files and `ros2 component load` enable it through the `use_intra_process_comms` extra argument. It can also be overridden for a single endpoint:

```cpp
rclcpp::PublisherOptions pub_opts;
pub_opts.use_intra_process_comm = rclcpp::IntraProcessSetting::Disable;   // or Enable / NodeDefault
auto pub = create_publisher<sensor_msgs::msg::Image>("image", 10, pub_opts);
```

A publisher and a subscription use the in-memory path only when both are in the same process (same context) and both have the feature enabled. Otherwise they communicate through the middleware as usual. When a topic has both local and remote subscribers, the publisher serves the local ones in memory and the remote ones through the middleware.

#### Ownership semantics

The `IntraProcessManager` inside `rclcpp` handles delivery. When a message is published, the manager knows how many intra-process subscriptions need it and how many of them require ownership, and it stores messages in a per-subscription buffer until the subscription takes them.

| Publisher call | Subscriber callback | Result |
| --- | --- | --- |
| `publish(std::unique_ptr<Msg>)` | `Msg::UniquePtr` (single subscriber) | Zero-copy: ownership moves to the subscriber |
| `publish(std::unique_ptr<Msg>)` | `Msg::ConstSharedPtr` or `const Msg &` | Zero-copy: the message becomes a shared, read-only object |
| `publish(std::unique_ptr<Msg>)` | Several `ConstSharedPtr` subscribers | Zero-copy: all share one immutable message |
| `publish(std::unique_ptr<Msg>)` | More than one `UniquePtr` subscriber | Copies are needed so each owner has its own message |
| `publish(const Msg &)` | Any | One copy to create an owned message, then as above |

Practical rules:

- Publish with `std::move(unique_ptr)` and do not touch the message afterward.
- Prefer `ConstSharedPtr` callbacks for read-only consumers, since many can share one message without copies.
- Use `UniquePtr` callbacks only for consumers that modify the message in place, and expect copies if several consumers need ownership.
- Never mutate a message received as shared and const.

**Example** (proving zero-copy by comparing addresses):

```cpp
// producer
auto msg = std::make_unique<std_msgs::msg::Int32>();
msg->data = counter_++;
RCLCPP_INFO(get_logger(), "Published %d at %p", msg->data, static_cast<void *>(msg.get()));
pub_->publish(std::move(msg));

// consumer
sub_ = create_subscription<std_msgs::msg::Int32>(
  "number", 10,
  [this](std_msgs::msg::Int32::UniquePtr msg) {
    RCLCPP_INFO(get_logger(), "Received %d at %p", msg->data, static_cast<void *>(msg.get()));
  });
```

**Output**

```text
[producer]: Published 0 at 0x55d1c0a9e2b0
[consumer]: Received 0 at 0x55d1c0a9e2b0
```

Matching addresses indicate that no copy occurred. The ROS demo makes the same point: the intra-process connection can result in zero-copy transport when publishing and subscribing with `std::unique_ptr`. Behavior with several subscribers differs, as described above.

#### Queues, QoS and timing semantics

- **Publishing is non-blocking.** The published message is placed in a queue. The subscriber's callback runs later, on an executor thread belonging to the subscriber's callback group (see the executor section), never inside the publisher's call.
- **Single queue per subscription.** The design documentation points out that intra-process delivery uses a single queue on the subscription side, so the double buffering of the middleware path (queues in both publisher and subscription) cannot be emulated exactly. Queue overflow behavior can therefore differ from the inter-process case.
- **Late joiners.** The ROS demo notes that if a message is published before the subscription is established, the subscription does not receive it, because the default durability is volatile.
- **Transient-local durability.** Early implementations could not be used with transient-local durability. The documented newer `IntraProcessManager` can store a buffer for publishers with transient-local durability, so support has evolved. Verify behavior in your distribution before relying on it, and test late-joiner scenarios explicitly.
- **QoS policies like deadline, liveliness, and lifespan** are implemented by the middleware for the inter-process path. Their behavior on the in-memory path varies by distribution, so test them if you depend on them.
- **Scope.** Python (`rclpy`) nodes do not use this mechanism, and standard component containers load C++ components only. Treat intra-process communication as an `rclcpp` capability unless your distribution's documentation says otherwise.

#### Interaction with introspection

Tools running in other processes (`ros2 topic echo`, `rosbag2`, RViz) are inter-process subscribers. If one is present, the publisher also delivers through the middleware, which reintroduces serialization cost for that subscriber. This is expected, but it means attaching a recorder can change CPU load and latency in a pipeline that otherwise runs entirely in memory. Measure with the recorder attached if it will be present in production.

### Executors, Threading and Latency in a Container

All components in a container share its executor setup:

| Container type | Behavior | Consequence |
| --- | --- | --- |
| Single-threaded | One thread runs every callback of every component | Simple and race-free between components, but one slow callback delays all of them |
| Multi-threaded | A thread pool, with parallelism governed by callback groups | Components in different callback groups can run concurrently; default groups remain mutually exclusive per node |
| Isolated | Each component has its own single-threaded executor | Components cannot block each other's callbacks, at the cost of more threads |
| Callback-group events (`events-cbg`) | Event-queue based, with multi-threading support | Newer option in Lyrical; evaluate against your workload |

Intra-process delivery is serviced by the same executor as everything else. A subscription's callback waits behind other ready work in its executor, so a large in-memory pipeline inside a single-threaded container serializes its stages. For deep pipelines, use isolated or multi-threaded containers, or assign callback groups deliberately, then measure end-to-end latency.

### Composition Design Guidance

**Choosing what to compose:**

- Compose components that exchange large or high-rate data (camera, rectification, detection).
- Keep safety-critical or crash-prone components in separate containers or processes.
- Group by failure domain and by timing needs, not only by package.
- Keep components that need different real-time priorities in different containers (or isolated executors), since scheduling attributes are per thread.

**Shared-process hazards:**

- **Global state.** Static variables, singletons, and global configuration in third-party libraries are shared by every component in the process. Libraries that are not thread-safe or that conflict on initialization can fail only when composed.
- **Symbol and dependency conflicts.** Components with incompatible versions of a shared dependency cannot share a process.
- **Resource contention.** All components share the process's memory allocator, file descriptors, and signal handlers.
- **Crash blast radius.** An unhandled exception or segmentation fault in one component terminates the container. Mitigate with several smaller containers, launch-level respawn, and supervision.
- **Lifecycle.** Components can be lifecycle nodes, which lets a supervisor bring them up and down in order. Destructors must release resources cleanly because components can be unloaded while the container keeps running.

```mermaid
flowchart TD
    A["Candidate set of nodes"] --> B{"Exchange large or high-rate data in memory?"}
    B -->|No| C["Separate processes unless process count is a problem"]
    B -->|Yes| D{"All are C++ components or can be made so?"}
    D -->|No| E["Compose the C++ subset; keep others as separate processes"]
    D -->|Yes| F{"Same failure domain and acceptable shared crash risk?"}
    F -->|No| G["Split into several containers by failure domain"]
    F -->|Yes| H{"Callbacks block or differ in timing needs?"}
    H -->|Yes| I["Multi-threaded or isolated container, callback groups per concern"]
    H -->|No| J["Single-threaded container"]
    G --> K["Enable intra-process comms within each container"]
    I --> K
    J --> K
    E --> K
    K --> L["Measure CPU, memory and latency with and without composition"]
```

### Measuring the Benefit

Do not assume composition helps. Measure.

1. Run the pipeline as separate processes and as a composed container with the same message sizes and rates.
2. Toggle `use_intra_process_comms` on and off in the composed case to separate the effect of sharing a process from the effect of in-memory delivery.
3. Record CPU use (`top -H`, `perf`), memory bandwidth indicators, and end-to-end latency percentiles (not only the mean).
4. Use tracing (for example `ros2_tracing`, which has distinct events for intra-process and middleware publishes) to confirm which path messages took.
5. Repeat with your real recorder, visualizer, and diagnostic tools attached.

### Common Pitfalls

1. **Publishing a `const` reference and expecting zero-copy.** Use `publish(std::move(unique_ptr))`.
2. **Mutating a shared message.** Messages delivered as `ConstSharedPtr` are shared among consumers and must be treated as immutable.
3. **Enabling the feature on only one side.** Publisher and subscription must both have it enabled and be in the same process.
4. **Expecting history for late joiners.** With volatile durability, early messages are not delivered to subscriptions created later.
5. **Several `UniquePtr` subscribers.** Each owner needs its own message, so copies return.
6. **Spinning or calling `rclcpp::init` in a component.** The container owns the lifecycle of the process.
7. **Heavy callbacks in a single-threaded container.** Every component's callbacks wait behind them.
8. **Composing everything.** A single giant container maximizes blast radius and hides timing interference.
9. **Forgetting the registration macro or install rules.** Without registration and a correctly installed shared library, `ros2 component types` will not list the plugin.
10. **Assuming Python nodes participate.** Standard containers load C++ components, and intra-process delivery is an `rclcpp` feature.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Component not listed by `ros2 component types` | Missing registration or library not installed or sourced | `RCLCPP_COMPONENTS_REGISTER_NODE`, CMake register macro, install target, re-source the workspace |
| `ros2 component load` fails | Wrong package or plugin name, or library fails to load | Exact plugin string, library dependencies (`ldd`), container log output |
| Messages are copied despite intra-process | `const &` publish, or several owning subscribers, or feature not enabled on both ends | Publish call, callback signatures, extra arguments in launch |
| No messages between composed nodes | QoS mismatch or timing (published before subscription existed) | `ros2 topic info -v`, durability settings, startup order |
| Latency spikes inside the container | Callbacks blocked behind long work in a shared executor | Container type, callback groups, tracing |
| Whole system dies on one fault | Crash in one component ends the container | Split containers, enable respawn, add supervision |
| Behavior differs between standalone and composed runs | Shared global state or different executor | Third-party libraries, executor type |

### Testing Composed Systems

- **Unit level:** construct the component with explicit `NodeOptions` (including `use_intra_process_comms(true)`), add it to an executor in the test, and spin it from a helper thread.
- **System level:** use `launch_testing` to start the real container and components, then assert on topic traffic and process exit codes. Include a test that runs the same launch file with composition disabled, to ensure components still work standalone.
- **Fault level:** deliberately crash a component in a staging container and verify respawn and downstream behavior.

### Verification Notes

- Container variants and their `--executor-type` command lines for Lyrical, the earlier `component_container_mt` forms, the component load, unload, naming, and namespace options, the launch-file guidance (including `LoadComposableNodes` and the intra-process extra argument), the zero-copy `unique_ptr` demo, the late-subscription behavior, the single-queue design note, the historical transient-local limitation, and the `IntraProcessManager` ownership tracking come from ROS documentation and API material as of October 2026.
- Exact ownership and copy behavior with multiple subscribers, handling of QoS policies on the in-memory path, transient-local support, and CMake macro details vary by distribution. Behavior may vary, so test on your target version.
- The copy-cost formulas are simplified models and the 187 MB/s figure is arithmetic for one example stream. Measure real systems.

**Conclusion**

Composition and intra-process communication let you run several nodes in one process and move messages between them in memory, with zero copies when ownership is transferred through `std::unique_ptr`. The price is weaker fault isolation, shared global state, and the need to design executors and callback groups for the whole container. Used deliberately, with containers split by failure domain and timing needs and with measurements to confirm the gain, they cut CPU load and latency for large data flows without changing component code. Keep components independently runnable so the same code serves both composed and standalone deployments.

**Related Topics**

- Executors, callback groups, and per-component threading policy
- Loaned messages, shared-memory transports, and `rosidl::Buffer` for zero-copy beyond one process
- Quality of Service tuning, including durability and depth
- Lifecycle (managed) nodes as components and supervised bring-up
- Launch system: composable node actions, respawn, and event handlers
- Tracing and latency analysis with `ros2_tracing`
- Fault isolation, supervision, and watchdog design for containers
- Real-time scheduling, priorities, and CPU affinity per container
- Packaging and installing component libraries with `ament_cmake`
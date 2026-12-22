## Composition and Component Containers


### Overview

**Composition** in ROS 2 is the ability to run multiple nodes inside a single OS process instead of one process per node. A node written as a **component** is compiled into a shared library and loaded at runtime into a **component container** (a process hosting an executor). The same component can also be linked into a standalone executable, so one code base supports both deployment styles.

The motivations are lower communication overhead (intra-process delivery without serialization), fewer processes and less memory, more controlled threading, and deployment flexibility.

| Concept | Description |
| --- | --- |
| Component | A node class built into a shared library and registered with `rclcpp_components` (C++), loadable at runtime |
| Container | A process that hosts an executor and exposes services to load, unload, and list components |
| Plugin registration | The mechanism (built on `class_loader` and the ament index) that makes a component discoverable by package and class name |
| Intra-process communication (IPC) | Zero-serialization message passing between nodes in the same process, via `std::unique_ptr` ownership transfer |
| Composable node description | Launch-time description of a component to load (`ComposableNode`) |
| Manual composition | A hand-written `main()` that instantiates several nodes on one executor |

[Unverified] Runtime-loadable composition is fully supported for C++ (`rclcpp_components`). Python `rclpy` nodes are not loadable into the standard C++ containers as components; Python nodes can be composed manually by adding several nodes to one executor in a single process. Support for other client libraries varies by distribution.

### Deployment Models

```mermaid
flowchart TD
    subgraph A["Model 1: One process per node"]
        A1["Process: camera"]
        A2["Process: detector"]
        A3["Process: tracker"]
    end
    subgraph B["Model 2: Runtime composition"]
        B0["component_container process"]
        B1["camera component"]
        B2["detector component"]
        B3["tracker component"]
        B0 --- B1
        B0 --- B2
        B0 --- B3
    end
    subgraph C["Model 3: Manual composition"]
        C0["custom main() process"]
        C1["nodes constructed in code<br/>one shared executor"]
        C0 --- C1
    end
```

| Aspect | Process per node | Runtime composition | Manual composition |
| --- | --- | --- | --- |
| Fault isolation | Strong (crash affects one node) | Weak (crash takes down the container) | Weak |
| Message passing between nodes | Serialized through middleware | Intra-process possible | Intra-process possible |
| Memory and startup overhead | Highest | Lower | Lower |
| Flexibility to change grouping | Restart processes | Load/unload at runtime or relaunch with a different grouping | Recompile |
| Debugging | Simple, per-process tools | Harder (shared process, shared threads) | Moderate |
| Language support | Any | C++ components | Any (same-language nodes) |

### Writing a Component (C++)

A component is an ordinary `rclcpp::Node` subclass with a constructor taking `const rclcpp::NodeOptions &`.

```cpp
// include/my_vision/detector.hpp
#pragma once
#include "rclcpp/rclcpp.hpp"
#include "sensor_msgs/msg/image.hpp"
#include "std_msgs/msg/string.hpp"

namespace my_vision
{
class Detector : public rclcpp::Node
{
public:
  explicit Detector(const rclcpp::NodeOptions & options);

private:
  void on_image(sensor_msgs::msg::Image::UniquePtr msg);

  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr sub_;
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr pub_;
  double threshold_;
};
}  // namespace my_vision
```

```cpp
// src/detector.cpp
#include "my_vision/detector.hpp"
#include "rclcpp_components/register_node_macro.hpp"

namespace my_vision
{
Detector::Detector(const rclcpp::NodeOptions & options)
: Node("detector", options)
{
  threshold_ = declare_parameter<double>("threshold", 0.5);
  pub_ = create_publisher<std_msgs::msg::String>("detections", 10);
  sub_ = create_subscription<sensor_msgs::msg::Image>(
    "image", rclcpp::SensorDataQoS(),
    [this](sensor_msgs::msg::Image::UniquePtr msg) { on_image(std::move(msg)); });
}

void Detector::on_image(sensor_msgs::msg::Image::UniquePtr msg)
{
  auto out = std::make_unique<std_msgs::msg::String>();
  out->data = "frame " + std::to_string(msg->header.stamp.sec);
  pub_->publish(std::move(out));
}
}  // namespace my_vision

// Registers the class with the component system. Must be in a .cpp file, once per class.
RCLCPP_COMPONENTS_REGISTER_NODE(my_vision::Detector)
```

Requirements for a well-behaved component:

- Constructor signature is `explicit Class(const rclcpp::NodeOptions & options)`, and the options are passed to the `rclcpp::Node` base. This is how the container injects the node name, namespace, remaps, parameters, and IPC settings.
- No blocking work and no `rclcpp::spin` in the constructor. The container owns the executor.
- No `main()`, no global state that assumes one instance, and no `rclcpp::init`/`shutdown` calls.
- Declare parameters in the constructor so launch-supplied overrides are applied.
- Prefer relative topic names so namespaces and remaps work per instance.

### Build Configuration

#### `CMakeLists.txt`

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_vision)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_components REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(std_msgs REQUIRED)

add_library(detector_component SHARED src/detector.cpp)
target_include_directories(detector_component PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include>)
ament_target_dependencies(detector_component
  rclcpp rclcpp_components sensor_msgs std_msgs)

# Registers the plugin and (optionally) generates a standalone executable
rclcpp_components_register_node(
  detector_component
  PLUGIN "my_vision::Detector"
  EXECUTABLE detector_node)

install(TARGETS detector_component
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)

install(DIRECTORY include/ DESTINATION include)

ament_package()
```

| CMake function | Effect |
| --- | --- |
| `rclcpp_components_register_node(target PLUGIN ... EXECUTABLE ...)` | Registers the plugin in the ament index and generates a standalone executable that instantiates the component in its own process |
| `rclcpp_components_register_nodes(target "ns::ClassA" "ns::ClassB")` | Registers several plugins for one library without creating executables |

[Unverified] Library install destinations (`lib` versus `lib/${PROJECT_NAME}`) and the preferred target-linking idiom (`target_link_libraries` with imported targets versus `ament_target_dependencies`) vary by distribution.

#### `package.xml`

```xml
<depend>rclcpp</depend>
<depend>rclcpp_components</depend>
<depend>sensor_msgs</depend>
<depend>std_msgs</depend>
```

#### Verify Registration

```bash
ros2 component types                 # lists all registered component plugins
ros2 component types my_vision
# my_vision
#   my_vision::Detector
```

### Component Containers

#### Container Executables (from `rclcpp_components`)

| Executable | Executor | Use |
| --- | --- | --- |
| `component_container` | Single-threaded | Simple, deterministic, no data races between components |
| `component_container_mt` | Multi-threaded | Parallel callbacks across components; requires thread-safe components |
| `component_container_isolated` | One executor (and thread) per loaded component | Stronger execution isolation between components |

[Unverified] Availability of the `isolated` container and of additional executables (for example, event-based executor variants) depends on the distribution.

#### Container Services

A container exposes management services under its fully qualified name:

| Service | Type | Purpose |
| --- | --- | --- |
| `<container>/_container/load_node` | `composition_interfaces/srv/LoadNode` | Load a component |
| `<container>/_container/unload_node` | `composition_interfaces/srv/UnloadNode` | Unload by unique ID |
| `<container>/_container/list_nodes` | `composition_interfaces/srv/ListNodes` | List loaded components and IDs |

```mermaid
sequenceDiagram
    participant U as User / Launch
    participant C as Container process
    participant L as class_loader
    participant N as Component instance
    U->>C: LoadNode(package, plugin, name, namespace, params, remaps, extra_args)
    C->>L: locate library via ament index, load shared object
    L-->>C: factory for plugin class
    C->>N: construct Node(NodeOptions)
    C->>C: add node to executor
    C-->>U: success, unique_id, full_node_name
    Note over U,C: Later: UnloadNode(unique_id) removes the node from the executor and destroys it
```

### Loading Components

#### Command Line

```bash
# Terminal 1: start a container
ros2 run rclcpp_components component_container

# Terminal 2: load and inspect components
ros2 component list
ros2 component load /ComponentManager my_vision my_vision::Detector
ros2 component load /ComponentManager my_vision my_vision::Detector \
  --node-name detector_left --node-namespace /left \
  -p threshold:=0.7 -r image:=/left/image_raw \
  -e use_intra_process_comms:=true
ros2 component list /ComponentManager
ros2 component unload /ComponentManager 1
```

| Flag | Meaning |
| --- | --- |
| `--node-name`, `--node-namespace` | Name and namespace for the new instance |
| `-r from:=to` | Remapping for this component only |
| `-p name:=value` | Parameter override for this component only |
| `-e key:=value` | Extra argument (for example, `use_intra_process_comms:=true`) |

The default container node name is `/ComponentManager`; launch files usually set an explicit name.

#### Standalone Executable Generated by CMake

```bash
ros2 run my_vision detector_node
```

The generated executable hosts a single instance of the component, which demonstrates that composition is a deployment choice rather than a code change.

### Composition from Launch Files

#### Python: Container Plus Composable Nodes

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    container = ComposableNodeContainer(
        name='vision_container',
        namespace='',
        package='rclcpp_components',
        executable='component_container_mt',
        composable_node_descriptions=[
            ComposableNode(
                package='my_vision',
                plugin='my_vision::Detector',
                name='detector',
                parameters=[{'threshold': 0.6}],
                remappings=[('image', '/camera/image_raw')],
                extra_arguments=[{'use_intra_process_comms': True}],
            ),
            ComposableNode(
                package='my_vision',
                plugin='my_vision::Tracker',
                name='tracker',
                extra_arguments=[{'use_intra_process_comms': True}],
            ),
        ],
        output='screen',
    )
    return LaunchDescription([container])
```

#### Loading into an Existing Container

```python
from launch_ros.actions import LoadComposableNodes

load_extra = LoadComposableNodes(
    target_container='vision_container',          # container FQN or name
    composable_node_descriptions=[
        ComposableNode(
            package='my_vision', plugin='my_vision::Visualizer', name='viz'),
    ],
)
```

`LoadComposableNodes` calls the container's `load_node` service. If the container has not started yet, the load can fail or wait depending on the launch_ros version. [Unverified] Retry and wait semantics vary by distribution; order the actions or use an event handler when startup races occur.

#### XML and YAML

```xml
<launch>
  <node_container pkg="rclcpp_components" exec="component_container_mt"
                  name="vision_container" namespace="" output="screen">
    <composable_node pkg="my_vision" plugin="my_vision::Detector" name="detector">
      <param name="threshold" value="0.6"/>
      <remap from="image" to="/camera/image_raw"/>
      <extra_arg name="use_intra_process_comms" value="true"/>
    </composable_node>
  </node_container>
</launch>
```

```yaml
launch:
  - node_container:
      pkg: rclcpp_components
      exec: component_container_mt
      name: vision_container
      namespace: ""
      composable_node:
        - pkg: my_vision
          plugin: my_vision::Detector
          name: detector
          param:
            - {name: threshold, value: 0.6}
```

#### Parameters in a Container

Parameters for components follow the component's FQN in YAML files, not the container's. A component named `detector` in namespace `/` has FQN `/detector`.

```yaml
/detector:
  ros__parameters:
    threshold: 0.6
```

### Intra-Process Communication

When a publisher and a subscription are in the same process and both have IPC enabled, `rclcpp` can deliver messages by moving `std::unique_ptr` ownership, avoiding serialization and, for single consumers, avoiding copies.

#### Enabling

```cpp
// Per node, via NodeOptions (manual composition)
auto options = rclcpp::NodeOptions().use_intra_process_comms(true);
auto node = std::make_shared<my_vision::Detector>(options);
```

```python
# Per composable node, via extra_arguments (launch)
extra_arguments=[{'use_intra_process_comms': True}]
```

#### Publishing for Zero-Copy Delivery

```cpp
// Publish a unique_ptr and move it: no copy when there is one intra-process subscriber
auto msg = std::make_unique<sensor_msgs::msg::Image>();
// ... fill msg ...
pub_->publish(std::move(msg));

// Subscribe with a UniquePtr callback to take ownership without copying
sub_ = create_subscription<sensor_msgs::msg::Image>(
  "image", 10, [](sensor_msgs::msg::Image::UniquePtr msg) { /* owns msg */ });
```

#### Copy Behavior

| Situation | Result |
| --- | --- |
| One intra-process subscriber, publisher uses `unique_ptr`, subscriber takes `UniquePtr` | No copy |
| Multiple intra-process subscribers | At least one copy; the message is shared or copied depending on callback signatures |
| Publishing a `const &` or `shared_ptr` | The middleware or `rclcpp` copies the message into a `unique_ptr` for IPC |
| Subscriber in a different process | Normal serialized transport through the RMW; the publisher still publishes to the middleware |

[Unverified] Exact copy counts depend on callback signatures, subscriber counts, and the distribution's IPC implementation; measure rather than assume.

#### Constraints and Caveats

- IPC has historically restricted some QoS combinations (for example, durability settings); [Unverified] the set of supported QoS policies for IPC varies by distribution.
- IPC-only delivery is bypassed for subscribers in other processes: the publisher sends through the middleware as well. Tools such as `ros2 topic echo` (a separate process) still receive messages via the RMW.
- Intra-process visibility requires both endpoints to be in the **same context** (process, same `rclcpp::Context`) and to have IPC enabled.
- Matching by topic name means remapping and namespaces must resolve to the same final topic name.

### Executors and Threading in Containers

| Container | Threading behavior | Implications |
| --- | --- | --- |
| `component_container` | All callbacks from all components run sequentially on one thread | One slow callback delays every component; no data races between components |
| `component_container_mt` | A thread pool runs callbacks; callback groups govern concurrency | Components must be thread-safe; default mutually-exclusive callback groups serialize callbacks within a component |
| `component_container_isolated` | Each component gets its own executor and thread | Isolates timing between components; higher thread count |

**Guidance**

- Use callback groups inside components to control intra-component concurrency; the container's executor respects them.
- Avoid blocking calls (synchronous service calls, long computations) in callbacks of a shared single-threaded container, because they stall every component.
- Consider placing latency-critical or heavy components in separate containers to bound interference.

```mermaid
flowchart LR
    subgraph P1["Container A (multi-threaded): perception"]
        C1["camera"] -- "IPC" --> C2["detector"] -- "IPC" --> C3["tracker"]
    end
    subgraph P2["Container B (single-threaded): control"]
        C4["planner"] -- "IPC" --> C5["controller"]
    end
    C3 -- "RMW (serialized)" --> C4
```

Grouping rule of thumb: components that exchange large, high-rate messages belong in the same container; components with different criticality or failure behavior belong in separate containers.

### Manual Composition

```cpp
#include "rclcpp/rclcpp.hpp"
#include "my_vision/detector.hpp"
#include "my_vision/tracker.hpp"

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);

  rclcpp::ExecutorOptions exec_opts;
  rclcpp::executors::MultiThreadedExecutor exec(exec_opts, 4);   // 4 threads

  auto opts = rclcpp::NodeOptions().use_intra_process_comms(true);
  auto detector = std::make_shared<my_vision::Detector>(opts);
  auto tracker = std::make_shared<my_vision::Tracker>(opts);

  exec.add_node(detector);
  exec.add_node(tracker);
  exec.spin();

  rclcpp::shutdown();
  return 0;
}
```

Manual composition offers full control over executors, priorities, and thread affinity, at the cost of recompiling to change grouping. It can be combined with component classes: the same classes registered as components can be instantiated directly here.

Python manual composition:

```python
import rclpy
from rclpy.executors import MultiThreadedExecutor
from my_py_pkg.a import NodeA
from my_py_pkg.b import NodeB

def main():
    rclpy.init()
    executor = MultiThreadedExecutor(num_threads=2)
    executor.add_node(NodeA())
    executor.add_node(NodeB())
    try:
        executor.spin()
    finally:
        executor.shutdown()
        rclpy.shutdown()
```

Python nodes in one process share the GIL, so CPU-bound callbacks do not gain parallelism from a multi-threaded executor. [Unverified] IPC is a C++ feature; `rclpy` does not provide zero-copy intra-process delivery.

### Composition and Lifecycle Nodes

A lifecycle node can be a component; the same registration macro applies, and the node exposes its lifecycle services under its name.

```cpp
class SensorDriver : public rclcpp_lifecycle::LifecycleNode
{
public:
  explicit SensorDriver(const rclcpp::NodeOptions & options)
  : rclcpp_lifecycle::LifecycleNode("sensor_driver", options) {}
  // on_configure / on_activate / ... overrides
};
RCLCPP_COMPONENTS_REGISTER_NODE(SensorDriver)
```

The container's `load_node` path constructs the node and adds `get_node_base_interface()` to the executor. [Unverified] Support for loading `LifecycleNode`-derived components into the stock containers, and automatic lifecycle management of loaded components, varies by distribution. Nav2 provides its own composition and lifecycle-manager arrangement.

### Design Guidelines for Components

**Key Points**

- Write every reusable node as a component; ship a standalone executable through `rclcpp_components_register_node` for debugging and simple deployments.
- Accept `NodeOptions` and forward them to the base constructor so names, namespaces, remaps, parameters, and IPC flags work.
- Do not rely on global or static mutable state, because multiple instances and multiple components can coexist in one process.
- Do not call `rclcpp::init`, `rclcpp::shutdown`, or `rclcpp::spin` inside components.
- Use `UniquePtr` publish and subscribe signatures on high-bandwidth paths to enable zero-copy IPC.
- Keep callbacks short and thread-safe; use callback groups and mutexes where the container may be multi-threaded.
- Expose configuration through parameters, not constructor arguments that only `main()` could supply.
- Handle shutdown in destructors: release hardware and threads the component created.

### Choosing a Composition Strategy

| Situation | Recommended approach |
| --- | --- |
| Large messages (images, point clouds) flowing through a pipeline on one machine | Runtime composition with IPC in one container |
| Need crash isolation between unrelated subsystems | Separate containers or separate processes |
| Safety-critical and non-critical code on one machine | Separate processes; avoid sharing a container |
| Development and debugging of one node | Standalone executable from `rclcpp_components_register_node` |
| Fixed, performance-tuned deployment with custom executors or priorities | Manual composition |
| Python-only nodes | Manual composition in one process, or separate processes |
| Hardware driver plus consumers with startup ordering needs | Lifecycle components, with a lifecycle manager |

### Introspection and Debugging

```bash
ros2 component types
ros2 component list
ros2 node list
ros2 node info /vision_container
ros2 topic info /detections --verbose
ros2 service list | grep _container
ros2 param list /detector
```

- `ros2 component list` shows each container and its loaded components with unique IDs.
- `ros2 topic info --verbose` lists endpoint node names; nodes hosted in one container share a process (verify with `ps` or `top`).
- Attach a debugger or profiler to the container process once, and all hosted components are covered.

### Testing Composition

```python
# test/test_composition.py (launch_testing)
import unittest
import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import pytest
from launch_ros.descriptions import ComposableNode


@pytest.mark.launch_test
def generate_test_description():
    container = launch_ros.actions.ComposableNodeContainer(
        name='test_container', namespace='',
        package='rclcpp_components', executable='component_container',
        composable_node_descriptions=[
            ComposableNode(package='my_vision', plugin='my_vision::Detector',
                           name='detector')],
        output='screen')
    return launch.LaunchDescription([container, launch_testing.actions.ReadyToTest()])


class TestLoaded(unittest.TestCase):
    def test_node_registered(self):
        import rclpy
        rclpy.init()
        node = rclpy.create_node('checker')
        names = []
        import time
        end = time.time() + 10.0
        while time.time() < end and '/detector' not in names:
            rclpy.spin_once(node, timeout_sec=0.2)
            names = [f'{ns.rstrip("/")}/{n}' for n, ns in node.get_node_names_and_namespaces()]
        assert '/detector' in names
        node.destroy_node()
        rclpy.shutdown()
```

Additional test ideas: unit-test the component class by constructing it directly with `NodeOptions`; test that IPC delivers messages without serialization by checking message identity (pointer equality) between publisher and subscriber in one process; test load/unload cycles for resource leaks.

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| Component not found when loading | Plugin not registered, package not installed, or workspace not sourced | Check `ros2 component types`; ensure the registration macro and CMake function are present and the package is built and sourced |
| `class_loader` cannot open library | Library path or install destination wrong, or missing dependency at runtime | Verify install rules and `ldd` output; ensure `LD_LIBRARY_PATH` includes the install space (sourcing the workspace sets it) |
| Registration macro in a header | Macro must appear in exactly one translation unit | Put `RCLCPP_COMPONENTS_REGISTER_NODE` in a `.cpp` file |
| Parameters not applied | YAML keyed on the container name or the wrong component name | Key on the component FQN; check name and namespace set in `ComposableNode` |
| IPC seems to have no effect | IPC not enabled on both endpoints, nodes in different processes, or message published by `const &` | Enable `use_intra_process_comms` on both, verify same container, publish `unique_ptr` |
| One slow callback stalls the whole pipeline | Single-threaded container with blocking work | Use `component_container_mt`, callback groups, or split into containers |
| Deadlock when a component calls a service hosted in the same single-threaded container | Synchronous call blocks the only executor thread | Use async calls, callback groups with a multi-threaded container, or separate containers |
| Data race between components | Shared state accessed from a multi-threaded container without locking | Add mutexes, use atomics, or use a single-threaded container |
| Crash in one component kills others | All share one process | Isolate risky components into separate containers |
| `LoadComposableNodes` fails at startup | Container not ready when the load request is sent | Order actions, use event handlers, or include the nodes in the container description |
| Duplicate node names | Same component loaded twice without distinct names | Set `name` or `namespace` per instance |
| Subscriber in another process misses IPC-published data | Assumption that IPC bypasses the middleware | Remember publishers still use the RMW for out-of-process subscribers; check QoS compatibility |
| Component cannot be unloaded cleanly | Threads or resources owned by the component outlive it | Stop and join threads in the destructor; avoid static resources |

### Best Practices

**Key Points**

- Design for both deployment modes: components by default, standalone executable as a convenience.
- Group components by data flow and failure domain, not by repository or package.
- Enable IPC only where it matters (large, high-rate messages on the same host) and verify gains with measurements.
- Choose the container executor deliberately: single-threaded for simplicity and determinism, multi-threaded or isolated for throughput and timing isolation.
- Keep components free of process-level assumptions (signal handlers, globals, `main()`-only configuration).
- Use launch files as the single source of truth for which components run in which container, with YAML parameter files keyed on component FQNs.
- Give each container and component an explicit name and namespace.
- Include composition checks in CI: load each component into a container, run a smoke test, and unload it.
- Profile and trace at the container level, because components share threads and memory.

### Conclusion

Composition lets one C++ code base run either as independent processes or as many nodes inside shared containers, with the choice made at launch time. Components register as plugins, containers load them through standard services, and intra-process communication can remove serialization and copies on hot data paths. The trade-off is reduced fault isolation and shared threading, so grouping decisions, executor selection, callback groups, and thread-safe component design determine whether composition improves or degrades a system.

### Related Topics

- Intra-process communication internals, loaned messages, and zero-copy transport
- Executors, callback groups, and real-time scheduling in `rclcpp`
- Lifecycle nodes as components and lifecycle managers
- Nav2 composition mode and its bond-based lifecycle management
- `image_transport` and type-adapted messages for efficient pipelines
- Launch system: `ComposableNodeContainer`, `LoadComposableNodes`, and event handlers
- Plugin systems: `pluginlib` and `class_loader`
- Profiling and tracing with `ros2_tracing` and LTTng
- Process isolation, containers (Docker), and safety partitioning
- Parameters and namespaces for multiple component instances
## Node Composition and Component Containers

### Overview

Node composition allows multiple nodes to run as separate objects within a single OS process, rather than each as its own independent process — a deployment optimization that trades away process-level isolation for reduced communication overhead and lower resource footprint. This is achieved through **component containers**, host processes that dynamically load node "components" as shared libraries at runtime. This section covers the composition architecture, writing a composable node, container types, and the performance and operational trade-offs relative to running nodes as separate processes.

### Why Composition Exists

**Key Points**

- When a publisher and subscriber run in *separate* processes, every message crosses process boundaries via DDS, which involves serialization, network-stack traversal (even over loopback for same-machine communication), and deserialization — overhead that is often negligible for low-rate, small messages but can dominate processing time for high-throughput pipelines (large point clouds, high-resolution image streams at high frame rates).
- When the same publisher and subscriber run as components in the *same* process, ROS2 can use intra-process communication: rather than serializing a message, the publisher can pass a pointer (via `std::unique_ptr`, transferring ownership) directly to the subscriber, avoiding both serialization and network-stack overhead entirely.
- [Inference] This makes composition primarily a tool for latency- and throughput-sensitive perception/processing chains — a camera driver feeding an image-rectification node feeding a feature-detection node, for instance — rather than a default deployment style for loosely-coupled, independently-versioned nodes where process isolation's benefits (independent crash/restart, clear resource boundaries) outweigh the communication savings.

### Writing a Composable Node

A composable node is written almost identically to a standalone node — it still subclasses `rclcpp::Node` — but is packaged as a shared library and registered for dynamic loading rather than compiled into a standalone executable with its own `main()`.

**Example — a composable node class**

```cpp
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_components/register_node_macro.hpp"

class ImageProcessorComponent : public rclcpp::Node
{
public:
  explicit ImageProcessorComponent(const rclcpp::NodeOptions & options)
  : Node("image_processor", options)
  {
    subscription_ = this->create_subscription<sensor_msgs::msg::Image>(
      "image_raw", 10,
      [this](sensor_msgs::msg::Image::UniquePtr msg) {
        // process msg; UniquePtr signals possible zero-copy delivery
      });
  }

private:
  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr subscription_;
};

RCLCPP_COMPONENTS_REGISTER_NODE(ImageProcessorComponent)
```

**Key Points**

- The constructor must accept `const rclcpp::NodeOptions &` (rather than no arguments, as a simple standalone-node tutorial might show) and forward it to the base `Node` constructor — `NodeOptions` is what carries the intra-process-communication flag and other container-supplied configuration.
- `RCLCPP_COMPONENTS_REGISTER_NODE` registers the class with `pluginlib`'s plugin infrastructure under the hood, making it discoverable by name at runtime by any component container — this macro, plus a corresponding entry in the package's plugin XML manifest, is what differs from a standalone node's plain `main()`-based executable.
- Accepting the message as `sensor_msgs::msg::Image::UniquePtr` (rather than `SharedPtr`) in the callback signature signals to `rclcpp` that this subscription is eligible for zero-copy intra-process delivery, since unique ownership guarantees no other code retains a reference to the same data — a `SharedPtr` callback signature remains valid but forgoes this optimization path.

### CMake Registration for Composable Nodes

**Example — `CMakeLists.txt` additions for a composable node package**

```cmake
add_library(image_processor_component SHARED src/image_processor_component.cpp)
ament_target_dependencies(image_processor_component rclcpp rclcpp_components sensor_msgs)

rclcpp_components_register_nodes(image_processor_component "ImageProcessorComponent")

install(TARGETS image_processor_component
  LIBRARY DESTINATION lib
)
```

**Key Points**

- The target is declared as a **library** (`SHARED`), not an executable, since it will be dynamically loaded by a container process rather than run directly — attempting `ros2 run my_pkg image_processor_component` on this target fails, since there is no standalone executable to run.
- `rclcpp_components_register_nodes` generates the plugin description XML that pairs the shared library with the fully-qualified class name, which the container process consults at load time to resolve a component name to the correct library and symbol.

### Component Containers

A container is a standalone executable (`component_container`, or variants) whose sole job is hosting dynamically-loaded components; it is started like any other node executable but exposes services for loading/unloading components at runtime.

**Example — starting a container and loading components manually via CLI**

```bash
ros2 run rclcpp_components component_container

# In another terminal:
ros2 component load /ComponentManager my_pkg image_processor_component::ImageProcessorComponent
ros2 component list
ros2 component unload /ComponentManager 1
```

**Example — composing multiple nodes into one container via a launch file (the common production pattern)**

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
        composable_node_descriptions=[
            ComposableNode(
                package='my_pkg',
                plugin='my_pkg::CameraDriverComponent',
                name='camera_driver'
            ),
            ComposableNode(
                package='my_pkg',
                plugin='my_pkg::ImageProcessorComponent',
                name='image_processor',
                extra_arguments=[{'use_intra_process_comms': True}]
            ),
        ],
    )
    return LaunchDescription([container])
```

**Key Points**

- Declaring components together inside a single `ComposableNodeContainer` in a launch file is the standard production pattern, since it avoids the manual, imperative `ros2 component load` CLI sequence and expresses the composition declaratively alongside the rest of the system's launch configuration.
- `use_intra_process_comms: True` must be explicitly set (per-component or container-wide, depending on API version) for the zero-copy optimization to actually activate between components sharing that container — composition alone (running in the same process) does not automatically enable it; both intra-process communication and compatible message ownership semantics (the `UniquePtr` callback signature shown above) must align.

### Container Variants

| Container Type | Behavior |
| --- | --- |
| `component_container` | Standard single-threaded container; components' callbacks execute via a `SingleThreadedExecutor` (or similar) shared across all loaded components |
| `component_container_mt` | Multi-threaded variant, using a `MultiThreadedExecutor`, allowing components' callbacks to execute concurrently |
| `component_container_isolated` | Runs each loaded component's callbacks on its own dedicated executor/thread, isolating one component's callback processing from another's within the same process |

**Key Points**

- [Inference] Choosing between these involves the same concurrency trade-offs as executor selection for a standalone node (discussed in prior concurrency material): a shared single-threaded container is simplest to reason about but means one slow component's callback can delay others sharing that container, while the multi-threaded or isolated variants reduce that risk at the cost of needing the same synchronization discipline (mutexes, thread-safety) any multi-threaded ROS2 code requires.

### Composition Architecture

```mermaid
flowchart TD
    subgraph Container["component_container Process"]
        A[CameraDriverComponent]
        B[ImageProcessorComponent]
        C[FeatureDetectorComponent]
        A -->|"intra-process: UniquePtr, zero-copy"| B
        B -->|"intra-process: UniquePtr, zero-copy"| C
    end
    D[Separate Process: rviz2] -.->|"DDS: serialized, inter-process"| C
```

### Standalone vs Composed Deployment Trade-offs

| Aspect | Separate Processes | Composed (Same Container) |
| --- | --- | --- |
| Communication overhead | DDS serialization + transport, even on loopback | Potential zero-copy pointer passing |
| Fault isolation | One node crashing doesn't directly affect others | One component crashing can bring down the entire container process |
| Independent restart | Trivial — restart just that process | Requires reloading the specific component within the container, or restarting the whole container |
| Resource overhead | Higher (separate process memory, DDS participant per process) | Lower (shared process memory, potentially shared DDS participant) |
| Debugging with per-process tools (`gdb`, `perf`) | Straightforward — attach to the specific process | Requires attaching to the shared container process and distinguishing components within it |

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Component fails to load with a `pluginlib` error | Missing or incorrect plugin XML registration, or library not installed to the expected path | Verify `rclcpp_components_register_nodes` was called and the package's plugin description is correctly exported |
| Expected zero-copy performance gain not observed | `use_intra_process_comms` not enabled, or callback still uses `SharedPtr` rather than `UniquePtr` signature | Enable intra-process comms on the node options; ensure subscription callback accepts `UniquePtr` |
| One component's fault crashes unrelated components | All components loaded into the same container process, no isolation | Use `component_container_isolated`, or move the fault-prone component to its own separate process/container |
| `ros2 run my_pkg my_component` fails — "no executable found" | Composable nodes are built as shared libraries, not executables | Load via a component container instead (`ros2 component load` or a `ComposableNodeContainer` launch description) |
| Container becomes a single point of failure for otherwise-independent nodes | Over-aggressive composition of loosely-related nodes into one container purely for perceived simplicity | Reserve composition for genuinely latency/throughput-coupled pipelines; keep independent nodes in separate processes |

**Next Steps**

- **Intra-Process Communication and Zero-Copy Message Passing in Depth**
- **Executors: SingleThreaded vs MultiThreaded vs StaticSingleThreaded**
- **`pluginlib`: Writing and Registering Custom Plugins**
- **Launch File Design for Composed and Mixed-Process Systems**
- **Performance Profiling ROS2 Pipelines: Identifying Composition Candidates**
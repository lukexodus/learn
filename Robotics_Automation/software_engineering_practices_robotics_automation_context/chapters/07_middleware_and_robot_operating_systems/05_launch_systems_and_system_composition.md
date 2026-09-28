## Launch Systems and System Composition


### Overview

The ROS2 **launch system** provides a declarative and programmatic way to start, configure, and coordinate multiple nodes as a single system, replacing the need to manually invoke `ros2 run` for every process. **System composition** extends this by allowing multiple nodes to be loaded as plugins into a single OS process (a **component container**), eliminating inter-process serialization overhead for tightly coupled nodes. Together these form the standard mechanism for assembling a runnable robotics application from independently developed packages.

### Launch System Architecture

```mermaid
flowchart TD
    LF[Launch File .py] --> LD[LaunchDescription]
    LD --> A1[Node Action]
    LD --> A2[IncludeLaunchDescription]
    LD --> A3[DeclareLaunchArgument]
    LD --> A4[TimerAction]
    LD --> A5[EventHandler]
    A1 --> P1[OS Process: node_a]
    A2 --> LF2[nested_launch.py]
    LF2 --> A6[Node Action]
    A6 --> P2[OS Process: node_b]
```

**Key Points**

- A launch file is Python code (or, less commonly, XML/YAML) that constructs a `LaunchDescription` — a tree of **actions** to execute
- Launch files can include other launch files (`IncludeLaunchDescription`), enabling composable, reusable bringup configurations across packages
- The launch system is itself asyncio-based; actions execute concurrently unless explicitly ordered via event handlers

### Basic Launch File (Python)

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_py_pkg',
            executable='my_node',
            name='my_node',
            output='screen',
            parameters=[{'max_speed': 2.0}],
            remappings=[('/cmd_vel', '/robot/cmd_vel')]
        ),
        Node(
            package='my_cpp_pkg',
            executable='sensor_driver',
            name='sensor_driver',
            output='screen'
        ),
    ])
```

**Key Points**

- `name=` overrides the node's default name for this launch invocation, useful for running multiple instances of the same executable
- `remappings=` rewires topic/service/action names at launch time without modifying source code
- `parameters=` accepts either inline dicts or paths to YAML files, and can mix both in a list

### Launch Arguments and Conditional Logic

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch.conditions import IfCondition
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch_ros.actions import Node
from ament_index_python.packages import get_package_share_directory

def generate_launch_description():
    use_sim_time = LaunchConfiguration('use_sim_time')
    enable_rviz = LaunchConfiguration('enable_rviz')

    return LaunchDescription([
        DeclareLaunchArgument(
            'use_sim_time', default_value='false',
            description='Use simulation clock if true'),
        DeclareLaunchArgument(
            'enable_rviz', default_value='true',
            description='Launch RViz visualization'),

        Node(
            package='my_py_pkg',
            executable='my_node',
            parameters=[{'use_sim_time': use_sim_time}]
        ),

        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(
                PathJoinSubstitution([
                    get_package_share_directory('rviz_launch_pkg'),
                    'launch', 'rviz.launch.py'
                ])
            ),
            condition=IfCondition(enable_rviz)
        ),
    ])
```

```bash
ros2 launch my_pkg bringup.launch.py use_sim_time:=true enable_rviz:=false
```

**Key Points**

- `LaunchConfiguration` is a deferred substitution — its value is resolved at launch time, not at Python-import time, which allows the same launch file to be parameterized from the command line
- `get_package_share_directory` resolves the *installed* share path of a package (`install/<pkg>/share/<pkg>`), not its source location — this is why launch/config files must be explicitly listed in `data_files` (Python) or `install()` (CMake) to be found at runtime
- `IfCondition` / `UnlessCondition` gate whole actions or sub-launch inclusions on a boolean-valued substitution

### Event Handlers for Sequencing

```python
from launch.actions import RegisterEventHandler, LogInfo
from launch.event_handlers import OnProcessStart, OnProcessExit
from launch_ros.actions import Node

driver_node = Node(package='my_cpp_pkg', executable='sensor_driver')
processing_node = Node(package='my_py_pkg', executable='processor')

ld_actions = [
    driver_node,
    RegisterEventHandler(
        OnProcessStart(
            target_action=driver_node,
            on_start=[LogInfo(msg='Driver started, launching processor...'),
                      processing_node]
        )
    ),
]
```

**Key Points**

- By default, all top-level actions in a `LaunchDescription` start concurrently; `RegisterEventHandler` with `OnProcessStart`/`OnProcessExit` is the standard way to impose ordering (e.g., wait for a driver to initialize before starting a dependent node)
- This coordination happens entirely within the launch process' lifetime — it does not persist once `ros2 launch` exits, unlike a supervisor/init system

---

## System Composition (Component Containers)

### Concept

A **component** is a node implemented as a shared library (`.so`) conforming to the `rclcpp_components` plugin interface, rather than a standalone executable. Multiple components can be loaded into a single **component container** process, allowing them to communicate via direct in-process function calls (when using compatible QoS and zero-copy-eligible message types) rather than DDS serialization/deserialization.

```mermaid
flowchart LR
    subgraph Standalone Processes
        N1[Process: node_a] -.DDS.-> N2[Process: node_b]
    end
    subgraph Component Container
        C1[Component A] ==in-process==> C2[Component B]
    end
```

**Key Points**

- Intra-process communication avoids serialization when message ownership can be transferred (e.g., via `unique_ptr` in C++), which materially reduces latency for high-frequency, large-payload topics such as image or point cloud streams
- Composition is a C++-first feature; `rclcpp_components` is mature, while Python component composition support is comparatively limited [Unverified: exact current parity depends on the specific ROS2 distribution]

### Defining a Composable Node (C++)

```cpp
// talker_component.hpp
#include <rclcpp/rclcpp.hpp>
#include <std_msgs/msg/string.hpp>

namespace composition
{
class Talker : public rclcpp::Node
{
public:
  explicit Talker(const rclcpp::NodeOptions & options)
  : Node("talker", options)
  {
    publisher_ = create_publisher<std_msgs::msg::String>("chatter", 10);
    timer_ = create_wall_timer(
      std::chrono::milliseconds(500),
      [this]() {
        auto msg = std_msgs::msg::String();
        msg.data = "hello from component";
        publisher_->publish(msg);
      });
  }

private:
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr publisher_;
  rclcpp::TimerBase::SharedPtr timer_;
};
}  // namespace composition

#include "rclcpp_components/register_node_macro.hpp"
RCLCPP_COMPONENTS_REGISTER_NODE(composition::Talker)
```

```cmake
# CMakeLists.txt excerpt
add_library(talker_component SHARED src/talker_component.cpp)
target_compile_definitions(talker_component PRIVATE "COMPOSITION_BUILDING_DLL")
ament_target_dependencies(talker_component rclcpp rclcpp_components std_msgs)
rclcpp_components_register_nodes(talker_component "composition::Talker")

install(TARGETS talker_component
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)
```

**Key Points**

- `RCLCPP_COMPONENTS_REGISTER_NODE` exposes the class to the plugin loader via `class_loader`, making it discoverable by name at runtime
- The library must be built as `SHARED`, not a standalone executable target, for the container to dynamically load it

### Loading Components at Runtime

```bash
# Start an empty container
ros2 run rclcpp_components component_container --ros-args -r __node:=my_container

# Load components into it dynamically
ros2 component load /my_container composition talker_component::Talker
ros2 component list
ros2 component unload /my_container 1
```

### Loading Components via Launch File

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode

def generate_launch_description():
    container = ComposableNodeContainer(
        name='my_container',
        namespace='',
        package='rclcpp_components',
        executable='component_container',
        composable_node_descriptions=[
            ComposableNode(
                package='composition',
                plugin='composition::Talker',
                name='talker'
            ),
            ComposableNode(
                package='composition',
                plugin='composition::Listener',
                name='listener'
            ),
        ],
        output='screen'
    )
    return LaunchDescription([container])
```

**Key Points**

- Defining composition declaratively at launch time (rather than manual `ros2 component load` calls) is standard practice for production bringup, since it makes the process topology reproducible and version-controlled
- Swapping between standalone-process and composed deployment for the same set of nodes typically requires only a launch-file change, not source code changes, provided nodes are written as composable components from the start

### Standalone vs. Composed: Decision Considerations

**Example**

| Factor | Standalone Process | Composed (Container) |
| --- | --- | --- |
| Inter-node latency | DDS serialization overhead | In-process, near-zero copy |
| Fault isolation | A crashing node does not affect others | A crashing component can bring down the whole container |
| Independent restart | `ros2 run` per node | Requires container-level restart or dynamic unload/reload |
| Debugging | Attach debugger to one process | All components share one PID |
| Use case | Loosely coupled, independently deployed nodes | Tightly coupled, high-bandwidth pipelines (e.g., sensor driver → image processing) |

[Inference] Fault isolation is typically the deciding factor against composition for safety-critical nodes where a crash must not cascade into unrelated subsystems, since ROS2 does not provide out-of-the-box process-level sandboxing between components sharing a container.

---

**Related Topics**

- Lifecycle nodes (`rclcpp_lifecycle`) and managed state transitions in composed systems
- Quality of Service (QoS) profile compatibility across intra-process vs. inter-process links
- `ros2 launch` testing framework (`launch_testing`) for automated bringup verification
- Executor models (`SingleThreadedExecutor`, `MultiThreadedExecutor`, `StaticSingleThreadedExecutor`) and their interaction with component containers
- Namespacing and remapping strategies for multi-robot launch configurations
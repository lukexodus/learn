## Launch Files and System Composition


### Overview

A ROS 2 robotic system is almost never a single process. It is a graph of many nodes (drivers, perception, planning, control, supervision) that must be started in the right order, with the right parameters, namespaces, and topic names. The **launch system** automates this. A **launch file** is a declarative (or programmatic) description of which processes to start, how to configure them, and how to react to their lifecycle events.

**System composition** is a related but distinct concern: instead of running each node as its own operating-system process, several nodes can be loaded into one process as **components** (shared libraries that register a node class). This reduces inter-process communication overhead and allows zero-copy transfer between nodes in the same process.

This topic covers both: writing launch files in Python, XML, and YAML; structuring a multi-package system with includes, arguments, namespaces, and remapping; handling process events; and composing nodes into container processes.

**Key Points**

- A launch description is a tree of **actions** (start a node, include another file, set an environment variable, register an event handler).
- **Substitutions** are values evaluated lazily at launch time (arguments, environment variables, package paths, conditions).
- **Launch arguments** parameterize a launch file; **include** lets large systems be assembled from smaller files.
- **Composable nodes** load into a **component container** and can share a process, while a standalone node runs as its own process. Both are launched with the same system.
- Launch files describe startup. They do not provide runtime supervision beyond event handlers, so production systems often add lifecycle management or an external supervisor.

### Launch System Architecture

The `launch` package provides the core framework (actions, substitutions, events, conditions) and `launch_ros` adds ROS-specific actions such as `Node`, `ComposableNodeContainer`, `LifecycleNode`, and `SetRemap`. Launch can be driven by Python, XML, or YAML front ends, which all produce the same internal action tree.

```mermaid
flowchart TD
    A["ros2 launch pkg file"] --> B["Front end: Python / XML / YAML"]
    B --> C["LaunchDescription (tree of actions)"]
    C --> D["LaunchService"]
    D --> E["Evaluate substitutions and conditions"]
    E --> F["Execute actions"]
    F --> G["ExecuteProcess / Node"]
    F --> H["ComposableNodeContainer + LoadComposableNodes"]
    F --> I["IncludeLaunchDescription"]
    F --> J["RegisterEventHandler"]
    G --> K["Process events: start, exit, stdout"]
    H --> K
    K --> J
    J --> F
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<title>Launch Hierarchy for a Multi-Package System (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14">Launch Hierarchy for a Multi-Package System (svg_diagram)</text>
<rect x="260" y="45" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="67" text-anchor="middle" font-weight="bold">system.launch.py</text>
<text x="360" y="83" text-anchor="middle" font-size="10">top-level, arguments, namespace</text>
<rect x="30" y="160" width="190" height="55" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="125" y="183" text-anchor="middle" font-weight="bold">drivers.launch.py</text>
<text x="125" y="200" text-anchor="middle" font-size="10">standalone nodes</text>
<rect x="265" y="160" width="190" height="55" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="360" y="183" text-anchor="middle" font-weight="bold">perception.launch.py</text>
<text x="360" y="200" text-anchor="middle" font-size="10">composable nodes in a container</text>
<rect x="500" y="160" width="190" height="55" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="595" y="183" text-anchor="middle" font-weight="bold">navigation.launch.py</text>
<text x="595" y="200" text-anchor="middle" font-size="10">lifecycle nodes + event handlers</text>
<rect x="265" y="265" width="190" height="50" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="360" y="287" text-anchor="middle" font-weight="bold">Component container</text>
<text x="360" y="303" text-anchor="middle" font-size="10">one process, several nodes</text>
<line x1="320" y1="95" x2="150" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="360" y1="95" x2="360" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="400" y1="95" x2="570" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="360" y1="215" x2="360" y2="263" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
</svg>

### Python Launch Files

Python launch files are the most flexible format. The file defines `generate_launch_description()` and returns a `LaunchDescription`.

#### Minimal Launch File

**Example**

```python
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package="demo_nodes_cpp",
            executable="talker",
            name="talker",
            output="screen",
        ),
        Node(
            package="demo_nodes_cpp",
            executable="listener",
            name="listener",
            output="screen",
        ),
    ])
```

Run it with:

```bash
ros2 launch my_robot_bringup minimal.launch.py
```

If the file is installed in a package, `ros2 launch <package> <file>` resolves it. A file can also be launched by path: `ros2 launch ./minimal.launch.py`.

#### The `Node` Action

| Argument | Purpose |
| --- | --- |
| `package`, `executable` | Which executable to run |
| `name` | Override the node name |
| `namespace` | Place the node in a namespace |
| `parameters` | List of YAML paths and/or dictionaries (applied in order) |
| `remappings` | List of `(from, to)` tuples for topics, services, and actions |
| `arguments` | Extra command-line arguments passed to the executable |
| `env_vars` / `additional_env` | Environment variables for the process (name varies by distribution) |
| `output` | `"screen"` or `"log"` |
| `respawn`, `respawn_delay` | Restart the process if it exits |
| `condition` | Only run if the condition is true |
| `prefix` | Command prefix such as `gdb -ex run --args` or `valgrind` |
| `ros_arguments` | Arguments placed after `--ros-args` |

### Launch Arguments, Substitutions, and Conditions

**Launch arguments** let the caller customize behavior (`ros2 launch pkg file.launch.py use_sim:=true`). They are declared with `DeclareLaunchArgument` and read with `LaunchConfiguration`, a **substitution** evaluated at launch time rather than when the file is parsed.

#### Common Substitutions

| Substitution | Resolves to |
| --- | --- |
| `LaunchConfiguration("name")` | Value of a launch argument |
| `PathJoinSubstitution([...])` | A joined filesystem path |
| `FindPackageShare("pkg")` | The share directory of an installed package |
| `EnvironmentVariable("VAR", default_value="")` | Environment variable |
| `TextSubstitution(text="...")` | A literal string |
| `PythonExpression([...])` | Evaluates a Python expression string |
| `Command([...])` | Output of a shell command |
| `ThisLaunchFileDir()` | Directory of the current launch file |

#### Conditions

`IfCondition` and `UnlessCondition` take a substitution that evaluates to a boolean-like string (`true`, `1`, `True`, ...).

**Example**

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition, UnlessCondition
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    use_sim = LaunchConfiguration("use_sim")
    robot_ns = LaunchConfiguration("robot_ns")

    params_file = PathJoinSubstitution(
        [FindPackageShare("my_robot_control"), "config", "controller.yaml"]
    )

    return LaunchDescription([
        DeclareLaunchArgument("use_sim", default_value="false",
                              description="Use simulated hardware"),
        DeclareLaunchArgument("robot_ns", default_value="robot1",
                              description="Robot namespace"),
        DeclareLaunchArgument("max_velocity", default_value="1.5"),

        Node(
            package="my_robot_hardware",
            executable="real_driver",
            namespace=robot_ns,
            condition=UnlessCondition(use_sim),
        ),
        Node(
            package="my_robot_hardware",
            executable="sim_driver",
            namespace=robot_ns,
            condition=IfCondition(use_sim),
        ),
        Node(
            package="my_robot_control",
            executable="velocity_controller",
            namespace=robot_ns,
            parameters=[
                params_file,
                {
                    "use_sim_time": ParameterValue(use_sim, value_type=bool),
                    "max_velocity": ParameterValue(
                        LaunchConfiguration("max_velocity"), value_type=float),
                },
            ],
        ),
    ])
```

**Key Points**

- `LaunchConfiguration` values are strings until resolved. Use `ParameterValue(..., value_type=...)` to give parameters the intended type.
- Because substitutions are lazy, Python operations on them at parse time (for example `if use_sim == "true"`) do not behave as expected. Use conditions, `PythonExpression`, or `OpaqueFunction` instead.
- Later entries in `parameters` override earlier ones.

#### `OpaqueFunction` for Parse-Time Logic

When logic needs the **resolved** value of an argument (for example to build a list of nodes in a loop), `OpaqueFunction` runs a Python function at launch time with access to the `LaunchContext`:

```python
from launch.actions import OpaqueFunction

def spawn_robots(context, *args, **kwargs):
    count = int(LaunchConfiguration("robot_count").perform(context))
    return [
        Node(package="my_robot_control", executable="velocity_controller",
             namespace=f"robot{i}", name="velocity_controller")
        for i in range(count)
    ]

# inside generate_launch_description():
#   DeclareLaunchArgument("robot_count", default_value="2"),
#   OpaqueFunction(function=spawn_robots),
```

### Composing Launch Files

#### Including Other Launch Files

`IncludeLaunchDescription` pulls in another launch file and can pass launch arguments to it. `GroupAction` with `PushRosNamespace` applies a namespace to everything in the group, and `SetRemap` applies remappings to everything that follows in the group scope.

**Example**

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, GroupAction, IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import PushRosNamespace, SetRemap
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    def include(pkg, file, args=None):
        return IncludeLaunchDescription(
            PythonLaunchDescriptionSource(
                PathJoinSubstitution([FindPackageShare(pkg), "launch", file])),
            launch_arguments=(args or {}).items(),
        )

    robot_group = GroupAction([
        PushRosNamespace(LaunchConfiguration("robot_ns")),
        SetRemap(src="/cmd_vel", dst="cmd_vel_safe"),
        include("my_robot_hardware", "drivers.launch.py",
                {"use_sim": LaunchConfiguration("use_sim")}),
        include("my_robot_perception", "perception.launch.py"),
        include("my_robot_navigation", "navigation.launch.py"),
    ])

    return LaunchDescription([
        DeclareLaunchArgument("use_sim", default_value="false"),
        DeclareLaunchArgument("robot_ns", default_value="robot1"),
        robot_group,
    ])
```

**Rules**

- Included files can be Python, XML, or YAML. Use the matching `*LaunchDescriptionSource`, or `AnyLaunchDescriptionSource` to let launch detect the format.
- By default, launch arguments are **scoped**: an argument declared in an included file does not leak to the parent unless passed explicitly. Scoping details can be adjusted with `GroupAction(scoped=...)`.
- Launch files must be installed by the package (`install(DIRECTORY launch DESTINATION share/${PROJECT_NAME})` for `ament_cmake`, or `data_files` for `ament_python`) for `FindPackageShare` to find them.

#### Remapping

Remappings rewrite names at node start. Examples:

```python
Node(
    package="my_robot_perception",
    executable="detector",
    remappings=[
        ("image_raw", "/camera/front/image_raw"),
        ("detections", "perception/detections"),
    ],
)
```

Relative names (`image_raw`) are resolved against the node's namespace. Fully qualified names begin with `/`. Because remapping works on resolved topic names, a typo silently produces a disconnected graph, so confirm connections with `ros2 topic info` and `rqt_graph`.

### XML and YAML Launch Files

The same concepts exist in declarative form, useful for simple, review-friendly configuration.

**Example** (XML, `system.launch.xml`)

```xml
<launch>
  <arg name="use_sim" default="false"/>
  <arg name="robot_ns" default="robot1"/>

  <group>
    <push-ros-namespace namespace="$(var robot_ns)"/>

    <node pkg="my_robot_hardware" exec="real_driver" name="driver"
          unless="$(var use_sim)"/>
    <node pkg="my_robot_hardware" exec="sim_driver" name="driver"
          if="$(var use_sim)"/>

    <node pkg="my_robot_control" exec="velocity_controller" name="velocity_controller">
      <param from="$(find-pkg-share my_robot_control)/config/controller.yaml"/>
      <param name="max_velocity" value="1.5"/>
      <remap from="cmd_vel" to="cmd_vel_safe"/>
    </node>
  </group>

  <include file="$(find-pkg-share my_robot_navigation)/launch/navigation.launch.xml"/>
</launch>
```

**Example** (YAML, `system.launch.yaml`)

```yaml
launch:
  - arg:
      name: use_sim
      default: "false"
  - arg:
      name: robot_ns
      default: robot1
  - group:
      - push-ros-namespace:
          namespace: $(var robot_ns)
      - node:
          pkg: my_robot_control
          exec: velocity_controller
          name: velocity_controller
          param:
            - from: $(find-pkg-share my_robot_control)/config/controller.yaml
            - name: max_velocity
              value: 1.5
          remap:
            - from: cmd_vel
              to: cmd_vel_safe
```

| Format | Strengths | Limitations |
| --- | --- | --- |
| Python | Full language, loops, `OpaqueFunction`, custom actions | More verbose, harder to review and to analyze statically |
| XML | Concise, familiar from ROS 1 `roslaunch` | Limited logic (substitutions and conditions only) |
| YAML | Concise, consistent with parameter files | Same logic limits as XML |

The set of supported tags and attributes in XML and YAML varies by distribution, so confirm against the `launch_xml` and `launch_yaml` documentation for your release.

### Event Handling

Launch emits events (process started, process exited, process I/O) and lets you register handlers that return follow-up actions. This enables sequenced startup and coordinated shutdown.

**Example** (start a downstream node only after a dependency exits cleanly, and shut down if the driver crashes)

```python
from launch import LaunchDescription
from launch.actions import EmitEvent, RegisterEventHandler, LogInfo
from launch.event_handlers import OnProcessExit, OnProcessStart
from launch.events import Shutdown
from launch_ros.actions import Node


def generate_launch_description():
    calibrator = Node(package="my_robot_tools", executable="calibrate", name="calibrate")
    controller = Node(package="my_robot_control", executable="velocity_controller")
    driver = Node(package="my_robot_hardware", executable="real_driver")

    start_controller_after_calibration = RegisterEventHandler(
        OnProcessExit(
            target_action=calibrator,
            on_exit=[
                LogInfo(msg="Calibration finished, starting controller"),
                controller,
            ],
        )
    )

    shutdown_on_driver_failure = RegisterEventHandler(
        OnProcessExit(
            target_action=driver,
            on_exit=[
                LogInfo(msg="Driver exited, shutting down"),
                EmitEvent(event=Shutdown(reason="driver exited")),
            ],
        )
    )

    return LaunchDescription([
        start_controller_after_calibration,
        shutdown_on_driver_failure,
        calibrator,
        driver,
    ])
```

**Key Points**

- A handler fires on the matching event, so ordering is event-driven rather than based on fixed delays. `TimerAction` is available when a delay is genuinely needed, but it is a fragile substitute for waiting on a real readiness signal.
- `OnProcessStart` fires when the process is spawned, not when the node is ready to serve. For readiness, use lifecycle transitions or a service availability check.
- `OnProcessExit` handlers receive the event, so the handler can inspect the return code (via a callable) before deciding on a response.

### Lifecycle Nodes in Launch

`LifecycleNode` launches a managed node. Launch can then drive state transitions via `ChangeState` events, which provides a reliable readiness mechanism.

**Example**

```python
import launch
import lifecycle_msgs.msg
from launch.actions import EmitEvent, RegisterEventHandler
from launch.event_handlers import OnStateTransition
from launch_ros.actions import LifecycleNode
from launch_ros.events.lifecycle import ChangeState
from launch_ros.event_handlers import OnStateTransition as RosOnStateTransition


def generate_launch_description():
    driver = LifecycleNode(
        package="my_robot_hardware", executable="lifecycle_driver",
        name="driver", namespace="", output="screen",
    )

    configure = EmitEvent(event=ChangeState(
        lifecycle_node_matcher=launch.events.matches_action(driver),
        transition_id=lifecycle_msgs.msg.Transition.TRANSITION_CONFIGURE))

    activate_after_configure = RegisterEventHandler(
        RosOnStateTransition(
            target_lifecycle_node=driver,
            start_state="configuring", goal_state="inactive",
            entities=[EmitEvent(event=ChangeState(
                lifecycle_node_matcher=launch.events.matches_action(driver),
                transition_id=lifecycle_msgs.msg.Transition.TRANSITION_ACTIVATE))]))

    return launch.LaunchDescription([driver, activate_after_configure, configure])
```

Import locations for the event-handler classes differ slightly between distributions, so adjust imports to the installed `launch_ros` version.

### System Composition with Components

#### Process Models

| Model | Processes | IPC between nodes | Fault isolation | Typical use |
| --- | --- | --- | --- | --- |
| One process per node | N | Middleware (network or shared memory) | Strong | Development, untrusted or crash-prone nodes |
| Composition (one container) | 1 | In-process; optional intra-process zero-copy | Weak (one crash takes down all) | Pipelines, high-bandwidth data (images, point clouds) |
| Mixed | Several containers + standalone | Mixed | Chosen per group | Production systems |

#### What a Component Is

A **component** is a node class compiled into a shared library and registered with `rclcpp_components`. Because it is not an executable with its own `main`, the same node can be launched as a standalone process or loaded into a container at runtime. Components must accept `rclcpp::NodeOptions` in their constructor.

**Example** (C++ component)

```cpp
// src/image_filter.cpp
#include <memory>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/image.hpp>
#include <rclcpp_components/register_node_macro.hpp>

namespace my_robot_perception {

class ImageFilter : public rclcpp::Node {
public:
  explicit ImageFilter(const rclcpp::NodeOptions & options)
  : Node("image_filter", options) {
    pub_ = create_publisher<sensor_msgs::msg::Image>("image_filtered", 10);
    sub_ = create_subscription<sensor_msgs::msg::Image>(
      "image_raw", 10,
      [this](sensor_msgs::msg::Image::UniquePtr msg) {
        // process in place, then hand ownership onward
        pub_->publish(std::move(msg));
      });
  }

private:
  rclcpp::Publisher<sensor_msgs::msg::Image>::SharedPtr pub_;
  rclcpp::Subscription<sensor_msgs::msg::Image>::SharedPtr sub_;
};

}  // namespace my_robot_perception

RCLCPP_COMPONENTS_REGISTER_NODE(my_robot_perception::ImageFilter)
```

**`CMakeLists.txt` fragment**

```cmake
find_package(rclcpp_components REQUIRED)
find_package(sensor_msgs REQUIRED)

add_library(image_filter SHARED src/image_filter.cpp)
ament_target_dependencies(image_filter rclcpp rclcpp_components sensor_msgs)

rclcpp_components_register_node(
  image_filter
  PLUGIN "my_robot_perception::ImageFilter"
  EXECUTABLE image_filter_node)   # optional: also build a standalone executable

install(TARGETS image_filter
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)
```

`rclcpp_components_register_node` writes the plugin metadata that containers use to discover the component, and (with `EXECUTABLE`) can generate a standalone executable for the same class. Python nodes are not loaded as components by the standard C++ container; composition is primarily a C++ (`rclcpp`) feature.

#### Container Types

| Executable | Executor | Notes |
| --- | --- | --- |
| `component_container` | Single-threaded | Simplest; callbacks are serialized |
| `component_container_mt` | Multi-threaded | Callbacks can run concurrently; protect shared state |
| `component_container_isolated` | One executor per loaded component | Isolates scheduling between components (availability varies by distribution) |

#### Composing at Runtime with the CLI

```bash
# Start an empty container
ros2 run rclcpp_components component_container

# In another shell: discover and load
ros2 component types
ros2 component load /ComponentManager my_robot_perception my_robot_perception::ImageFilter
ros2 component list
ros2 component unload /ComponentManager 1
```

Runtime loading goes through the container's `~/_container/load_node` service, so any client with access to the graph can load and unload components.

#### Composing in a Launch File

**Example**

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer, LoadComposableNodes
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    container = ComposableNodeContainer(
        name="perception_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",
        composable_node_descriptions=[
            ComposableNode(
                package="my_robot_perception",
                plugin="my_robot_perception::ImageFilter",
                name="image_filter",
                parameters=[{"kernel_size": 5}],
                remappings=[("image_raw", "/camera/front/image_raw")],
                extra_arguments=[{"use_intra_process_comms": True}],
            ),
            ComposableNode(
                package="my_robot_perception",
                plugin="my_robot_perception::Detector",
                name="detector",
                extra_arguments=[{"use_intra_process_comms": True}],
            ),
        ],
        output="screen",
    )

    # Add more components to an existing container later or from another file
    extra = LoadComposableNodes(
        target_container="perception_container",
        composable_node_descriptions=[
            ComposableNode(package="my_robot_perception",
                           plugin="my_robot_perception::Tracker",
                           name="tracker"),
        ],
    )

    return LaunchDescription([container, extra])
```

`LoadComposableNodes` requires the target container to exist; launch waits for the container's load service before sending requests.

### Intra-Process Communication

When publisher and subscriber live in the **same process** and `use_intra_process_comms` is enabled, messages can be handed over as `std::unique_ptr` without serialization or copies.

Rules that determine whether a copy is avoided (for the standard `rclcpp` implementation):

- The publisher must publish with `publish(std::unique_ptr<MsgT>)` (or `std::move` of a message). Publishing a `const &` forces a copy.
- With **one** intra-process subscriber taking `UniquePtr`, ownership moves without a copy.
- With **multiple** subscribers (or subscribers that take shared or const-reference types), at least one copy is generally made so each receives valid data.
- Intra-process delivery is controlled by QoS compatibility; some QoS settings (for example certain durability combinations) may not be supported on the intra-process path. Verify for your distribution.
- Intra-process and inter-process delivery can coexist: nodes in the same process use the fast path while external subscribers receive through the middleware.

The latency benefit of avoiding serialization grows with message size. For a payload of $s$ bytes, the copy cost scales roughly as $O(s)$ per subscriber, so large images and point clouds benefit most. [Inference: measured gains depend heavily on message size, CPU, memory bandwidth, and RMW; benchmark your own pipeline.]

### Choosing Between Standalone Nodes and Components

```mermaid
flowchart TD
    A["New node in the system"] --> B{"High-bandwidth or latency-critical link to another node?"}
    B -- Yes --> C{"Can both be written in C++ with rclcpp?"}
    C -- Yes --> D["Compose in same container, enable intra-process"]
    C -- No --> E["Separate processes, consider shared-memory transport"]
    B -- No --> F{"Is the node crash-prone or untrusted?"}
    F -- Yes --> G["Standalone process (fault isolation)"]
    F -- No --> H{"Many small nodes, startup/footprint matters?"}
    H -- Yes --> I["Group into a container"]
    H -- No --> J["Standalone process (simplest)"]
```

**Trade-offs**

- **Pros of composition:** lower latency and CPU for large messages, fewer processes, lower memory footprint, shared executor control.
- **Cons of composition:** a crash or deadlock in one component affects the whole container, shared address space complicates debugging, and resource contention is harder to attribute.
- **Mitigation:** place related, trusted nodes in one container, and keep risky or third-party nodes in separate processes or separate containers.

### Parameters, Namespaces, and Names in Composed Systems

- Parameters supplied through `ComposableNode(parameters=[...])` apply to that component only. A YAML file must use the component's fully qualified node name as its key (for example `/robot1/image_filter`), not the container's name.
- Namespaces set on the container do not automatically apply to its components. Set `namespace` on each `ComposableNode` (or use `PushRosNamespace` in a surrounding `GroupAction`) as appropriate.
- Two components with the same name and namespace in one graph conflict. Give each a unique name.

### Debugging and Inspection

```bash
# Show launch arguments and their defaults
ros2 launch my_robot_bringup system.launch.py --show-args

# Print the launch description without running (tree of actions)
ros2 launch my_robot_bringup system.launch.py --print-description

# Run with debug logging for the launch system itself
ros2 launch my_robot_bringup system.launch.py --debug

# Pass arguments
ros2 launch my_robot_bringup system.launch.py use_sim:=true robot_ns:=robot2

# Inspect the running graph
ros2 node list
ros2 topic list -t
ros2 component list
rqt_graph
```

**Output** (illustrative; formatting varies by distribution)



```
$ ros2 launch my_robot_bringup system.launch.py --show-args
Arguments (pass arguments as '<name>:=<value>'):
    'use_sim':
        Use simulated hardware
        (default: 'false')
    'robot_ns':
        Robot namespace
        (default: 'robot1')
```

### Testing Launch Files

The `launch_testing` package lets a test start a launch description, wait for processes, and assert on exit codes and output.

**Example**

```python
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import pytest


@pytest.mark.launch_test
def generate_test_description():
    node = launch_ros.actions.Node(
        package="demo_nodes_cpp", executable="talker", name="talker")
    return launch.LaunchDescription([
        node,
        launch_testing.actions.ReadyToTest(),
    ]), {"talker": node}


class TestTalkerOutput(unittest.TestCase):
    def test_prints_publishing(self, proc_output, talker):
        proc_output.assertWaitFor("Publishing", process=talker, timeout=10)


@launch_testing.post_shutdown_test()
class TestExitCodes(unittest.TestCase):
    def test_exit_code(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

A lighter check for syntax errors is simply importing the file and calling `generate_launch_description()` in a unit test, which catches many typos without starting any process.

### Packaging and Installation

For `ament_python` packages, install launch and config files via `setup.py`:

```python
import os
from glob import glob
from setuptools import setup

package_name = "my_robot_bringup"

setup(
    name=package_name,
    version="0.1.0",
    packages=[package_name],
    data_files=[
        ("share/ament_index/resource_index/packages", ["resource/" + package_name]),
        ("share/" + package_name, ["package.xml"]),
        (os.path.join("share", package_name, "launch"), glob("launch/*.launch.*")),
        (os.path.join("share", package_name, "config"), glob("config/*.yaml")),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
)
```

For `ament_cmake` packages:

```cmake
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})
```

Add `<exec_depend>` entries in `package.xml` for every package the launch file starts or includes (`launch`, `launch_ros`, and each node package).

### Recommended Structure for Larger Systems



```
my_robot_bringup/
├── launch/
│   ├── system.launch.py          # top-level, arguments, namespace
│   ├── drivers.launch.py         # hardware or simulation
│   ├── perception.launch.py      # composable pipeline
│   └── navigation.launch.py      # lifecycle-managed stack
├── config/
│   ├── controller.yaml
│   ├── perception.yaml
│   └── robot_specific/
│       ├── robot1.yaml
│       └── robot2.yaml
├── package.xml
└── setup.py / CMakeLists.txt
```

**Guidelines**

- Keep a dedicated **bringup package** that contains only launch and configuration, so node packages stay reusable.
- Expose a small set of top-level arguments (`use_sim`, `robot_ns`, `params_file`) and pass them down explicitly.
- Layer configuration: a base YAML file for defaults, a robot-specific YAML for overrides, and launch arguments for per-run values. Later entries override earlier ones.
- Use `use_sim_time` consistently across all nodes in a simulated run, and let a single launch argument set it.
- Prefer event handlers and lifecycle transitions over fixed `TimerAction` delays for startup ordering.
- Document every launch argument with a `description`.

### Common Pitfalls

- **Launch file not found:** the file was not installed, or the package was not rebuilt and re-sourced. Check `share/<pkg>/launch` under the install space.
- **Arguments treated as strings:** `LaunchConfiguration("x")` is a string until typed. Wrap in `ParameterValue(..., value_type=...)` for parameters, and use `PythonExpression` or `OpaqueFunction` for logic.
- **Parse-time vs. launch-time evaluation:** comparing a `LaunchConfiguration` with `==` in Python always evaluates to `False` because it is an object, not a resolved string.
- **Parameter file does not apply:** the YAML key does not match the node's fully qualified name (namespace missing), or `ros__parameters` is missing. Mismatches fail silently.
- **Namespace not applied to components:** container namespace and component namespace are independent.
- **Remapping typos:** produce a valid but disconnected graph, with no error message.
- **`OnProcessStart` mistaken for readiness:** use lifecycle transitions or service-availability checks.
- **Container crash takes down the pipeline:** compose only nodes that can share a failure domain.
- **Component constructor signature:** components must take `const rclcpp::NodeOptions &` and pass it to the base class, otherwise parameters, remappings, and intra-process settings from the launch file are ignored.
- **Duplicate node names:** collisions cause warnings and unpredictable behavior. Use unique names or namespaces.
- **Intra-process copy surprises:** publishing by const reference or using multiple subscribers reintroduces copies. Verify with profiling.
- **Environment differences:** launch inherits the caller's environment. Set `RMW_IMPLEMENTATION`, `ROS_DOMAIN_ID`, and similar variables explicitly with `SetEnvironmentVariable` when reproducibility matters.

**Conclusion**

Launch files turn a collection of independent nodes into a reproducible system. Parameterizing them with arguments and substitutions, assembling them from includes and namespaces, and using event handlers and lifecycle transitions for ordering give a robust startup story. Composition complements launch by letting tightly coupled, high-bandwidth nodes share a process and use intra-process communication, at the cost of weaker fault isolation. A sound architecture applies composition selectively, keeps launch and configuration in a dedicated bringup package, and verifies behavior with launch tests and graph inspection tools.

**Related Topics**

- Lifecycle (managed) nodes and orchestrated startup
- Executors, callback groups, and scheduling inside component containers
- Intra-process communication and loaned messages (zero-copy transports)
- Shared-memory RMW configuration (for example Cyclone DDS and Fast DDS shared memory)
- `launch_testing` for integration testing of whole systems
- Process supervision and respawn strategies in deployed robots (systemd, container orchestration)
- Multi-robot launch patterns (namespaces, domain IDs, discovery configuration)
- `ros2_control` controller manager launch and spawner workflow
- Configuration layering and parameter file management at fleet scale
## Migration from ROS 1 and the ROS 1 Bridge


### Overview

Migrating from ROS 1 to ROS 2 covers the build system, client libraries, message definitions, parameters, launch files, tooling, and the surrounding ecosystem (navigation, manipulation, simulation). Large systems rarely move in a single step, so ROS 2 provides the **ROS 1 Bridge** (`ros1_bridge`). It is a process that is both a ROS 1 node and a ROS 2 node and forwards messages and service calls between the two graphs, so ported and unported components can coexist during the transition.

The bridge's lifecycle is tied to ROS 1 itself. `ros1_bridge` requires ROS 1, and ROS Noetic reached end-of-life in May 2025. The bridge is a temporary tool for staged migration, not a permanent architecture. [ros](https://index.ros.org/p/ros1_bridge/)

**Key Points**

- ROS 1 and ROS 2 are not source-compatible or wire-compatible. They differ in build tooling, APIs, transport (TCPROS/UDPROS vs DDS/RTPS), discovery (central master vs distributed discovery), and lifecycle features.
- Migration strategies are **big-bang** (port everything, then switch) or **incremental** (port in layers while a bridge links the two worlds).
- The bridge only converts message and service types it was built with. Custom interfaces need extra build steps.
- Platform support for the bridge is narrow and shrinking, so plan the migration around that constraint.

### Platform Support and Distribution Selection

The Ubuntu version determines whether the bridge is usable at all, because the bridge needs ROS 1 and ROS 2 installed or buildable on the same system.

- Ubuntu 20.04 with Noetic is the fully supported combination for `ros1_bridge`. [ros](https://index.ros.org/p/ros1_bridge/)
- Ubuntu 22.04 is only partially supported and requires building from source. The ROS 2 documentation includes a guide on using `ros1_bridge` with upstream ROS on Ubuntu 22.04. [ros](https://index.ros.org/p/ros1_bridge/)[ros](https://docs.ros.org/en/kilted/Releases/End-of-Life.html)
- Ubuntu 24.04 has no ROS 1 support and is therefore not compatible with `ros1_bridge`. [ros](https://index.ros.org/p/ros1_bridge/)

| Target ROS 2 distro | Notes | End of life |
| --- | --- | --- |
| Humble Hawksbill | LTS, Ubuntu 22.04 | 31 May 2027 |
| Jazzy Jalisco | LTS, Ubuntu 24.04, no bridge support per the package index | 31 May 2029 |
| Kilted Kaiju | Non-LTS, Ubuntu 24.04 | 31 December 2026 |
| Lyrical Luth | Release listed for May 2026 | Check the current release page [ros 2 +3](https://endoflife.date/ros-2) |

Releases in odd-numbered years are normal releases supported for about 1.5 years. [Inference] Even-year releases such as Lyrical therefore follow the LTS pattern, but confirm the exact lifetime and Ubuntu mapping in the official release documentation. [endoflife](https://endoflife.date/ros-2)

**Key Points**

- For a long-lived product, target an LTS distribution and verify its support dates before committing.
- If you rely on the bridge during migration, plan where the bridge will run: a 20.04 host, a container, or a source build on 22.04. A modern ROS 2 distro on 24.04 cannot host the bridge natively.
- Support tables change between releases, so re-check the `ros1_bridge` package index and ROS 2 documentation before you start.

### Migration Strategy

```mermaid
flowchart TD
    A[Inventory ROS 1 workspace: packages, deps, interfaces] --> B[Choose target ROS 2 distro and Ubuntu version]
    B --> C{Strategy}
    C -->|Small system, few third-party deps| D[Big-bang port]
    C -->|Large system, many deps, fleet in service| E[Incremental port with ros1_bridge]
    E --> F[Port message, service, action packages first]
    F --> G[Port leaf nodes: drivers, perception]
    G --> H[Port middle layer: localization, planning, control]
    H --> I[Port top layer: launch, UI, tooling, bringup]
    D --> J[Parity testing: bag replay, integration tests]
    I --> J
    J --> K[Retire bridge, ROS 1 hosts, and compatibility shims]
```

**Big-bang vs. incremental**

| Aspect | Big-bang | Incremental with bridge |
| --- | --- | --- |
| Duration of dual-stack | None | Months to years |
| Risk | High, since everything changes at once | Lower per step |
| Infrastructure cost | Low | Bridge host, extra CI, dual workspaces |
| Runtime overhead | None | Extra serialization, copies, a single point of failure |
| Best for | Small codebases, research prototypes | Production fleets, large stacks |

**Layer ordering for incremental migration**

1. **Interfaces**: port `.msg`, `.srv`, and `.action` packages first, because every other package depends on them. Keep ROS 1 and ROS 2 versions in sync so the bridge can map them.
2. **Leaf components**: drivers and perception nodes have few dependents and are easy to validate in isolation.
3. **Middle layer**: state estimation, planning, control, and behavior logic.
4. **Top layer**: launch and bringup, operator tooling, visualization config, deployment.

[Inference] Porting bottom-up (leaves first) usually minimizes the number of bridged topics at any moment, but the best order depends on your dependency graph and which components have ROS 2 equivalents.

### Pre-Migration Assessment

Build an inventory before porting anything:

- **Packages**: list every package in the workspace and classify it as first-party, third-party with ROS 2 support, third-party without ROS 2 support, or abandoned.
- **Interfaces**: list all custom messages, services, and actions, and check them against ROS 2 naming rules (see the interfaces section).
- **Dependencies**: run `rosdep` and `rospack depends` on the ROS 1 side, then find the ROS 2 equivalent of each dependency.
- **Features in use**: nodelets, `dynamic_reconfigure`, latched topics, `actionlib`, `message_filters`, `tf` (v1), `rospy` threading assumptions, `rosbag` workflows, and parameter-server usage across nodes.
- **Real-time and performance constraints**: record baseline latency, CPU, and bandwidth to compare after migration.

**Example: dependency inventory script**

```bash
#!/usr/bin/env bash
# Run inside a sourced ROS 1 (Noetic) workspace
set -euo pipefail

for pkg in $(catkin_topological_order ~/catkin_ws/src --only-names); do
  echo "== $pkg =="
  rospack depends1 "$pkg" || true
done > ros1_dependency_report.txt

echo "Wrote ros1_dependency_report.txt"
```

### ROS 1 and ROS 2 Concept Mapping

| Concern | ROS 1 | ROS 2 |
| --- | --- | --- |
| Discovery and coordination | `roscore` master | Distributed discovery in the RMW layer, scoped by `ROS_DOMAIN_ID` |
| Build system | `catkin`, `catkin_make`, `catkin_tools` | `ament_cmake` / `ament_python`, `colcon` |
| Package manifest | `package.xml` (format 1 or 2) | `package.xml` (format 2 or 3) |
| Client libraries | `roscpp`, `rospy` | `rclcpp`, `rclpy` (on `rcl` and an RMW) |
| Transport | TCPROS / UDPROS | DDS (RTPS) or other RMW such as Zenoh |
| Parameters | Global parameter server | Parameters owned by each node |
| Launch | XML `roslaunch` | Python, XML, or YAML launch files |
| Actions | `actionlib` (built on topics) | Native actions (`rclcpp_action`, `rclpy.action`) |
| Nodelets | `nodelet` | Composable nodes and component containers |
| Latched topics | `latch=true` | QoS durability `transient_local` |
| Runtime reconfiguration | `dynamic_reconfigure` | Parameters with set-parameter callbacks |
| Transforms | `tf`, `tf2` | `tf2` |
| Recording | `rosbag` (`.bag`) | `rosbag2` (SQLite3 or MCAP storage) |
| Lifecycle management | None built in | Managed (lifecycle) nodes |
| Security | None | SROS2 (DDS-Security) |
| Quality of service | Fixed TCP behavior, `queue_size` | Configurable QoS profiles |

**Command-line mapping**

| ROS 1 | ROS 2 |
| --- | --- |
| `roscore` | None required |
| `rosrun pkg exe` | `ros2 run pkg exe` |
| `roslaunch pkg file.launch` | `ros2 launch pkg file.launch.py` |
| `rostopic list / echo / hz` | `ros2 topic list / echo / hz` |
| `rosnode list / info` | `ros2 node list / info` |
| `rosservice call` | `ros2 service call` |
| `rosparam get / set` | `ros2 param get / set` |
| `rosmsg show` | `ros2 interface show` |
| `rosbag record / play` | `ros2 bag record / play` |
| `rospack find` | `ros2 pkg prefix` |
| `roswtf` | `ros2 doctor` |
| `catkin_make` | `colcon build` |
| `source devel/setup.bash` | `source install/setup.bash` |

### Build System Migration

**ROS 1 `CMakeLists.txt`**

```cmake
cmake_minimum_required(VERSION 3.0.2)
project(my_pkg)

find_package(catkin REQUIRED COMPONENTS roscpp std_msgs)
catkin_package()

include_directories(${catkin_INCLUDE_DIRS})
add_executable(talker src/talker.cpp)
target_link_libraries(talker ${catkin_LIBRARIES})

install(TARGETS talker
  RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION})
```

**ROS 2 `CMakeLists.txt`**

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_pkg)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_executable(talker src/talker.cpp)
ament_target_dependencies(talker rclcpp std_msgs)

install(TARGETS talker
  DESTINATION lib/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
```

Newer distributions favor imported CMake targets (for example `target_link_libraries(talker PRIVATE rclcpp::rclcpp ${std_msgs_TARGETS})`) over `ament_target_dependencies`. Availability depends on the distribution, so check your target's documentation.

**ROS 2 `package.xml` (format 3)**

```xml
<?xml version="1.0"?>
<package format="3">
  <name>my_pkg</name>
  <version>0.1.0</version>
  <description>Migrated package</description>
  <maintainer email="dev@example.com">Dev Team</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>std_msgs</depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

**Key differences**

- Install executables to `lib/${PROJECT_NAME}` so `ros2 run` can find them.
- Call `ament_package()` last in the file.
- Replace `catkin_package(...)` export logic with `ament_export_dependencies`, `ament_export_include_directories`, and `ament_export_targets`.
- Use `<buildtool_depend>ament_cmake</buildtool_depend>` and an `<export><build_type>` tag.
- Pure-Python packages use `ament_python` with `setup.py` entry points instead of `catkin_install_python`.

### C++ API Migration

**ROS 1 talker**

```cpp
#include <ros/ros.h>
#include <std_msgs/String.h>
#include <string>

int main(int argc, char** argv) {
  ros::init(argc, argv, "talker");
  ros::NodeHandle nh;
  ros::Publisher pub = nh.advertise<std_msgs::String>("chatter", 10);

  ros::Rate rate(1.0);
  int count = 0;
  while (ros::ok()) {
    std_msgs::String msg;
    msg.data = "hello " + std::to_string(count++);
    pub.publish(msg);
    ROS_INFO("%s", msg.data.c_str());
    ros::spinOnce();
    rate.sleep();
  }
  return 0;
}
```

**ROS 2 talker (component-style class)**

```cpp
#include <chrono>
#include <memory>
#include <string>

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/string.hpp"

using namespace std::chrono_literals;

class Talker : public rclcpp::Node {
public:
  Talker() : Node("talker"), count_(0) {
    pub_ = create_publisher<std_msgs::msg::String>("chatter", 10);
    timer_ = create_wall_timer(1s, [this]() {
      std_msgs::msg::String msg;
      msg.data = "hello " + std::to_string(count_++);
      RCLCPP_INFO(get_logger(), "%s", msg.data.c_str());
      pub_->publish(msg);
    });
  }

private:
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
  int count_;
};

int main(int argc, char** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<Talker>());
  rclcpp::shutdown();
  return 0;
}
```

**Common API translations**

| ROS 1 | ROS 2 |
| --- | --- |
| `#include <std_msgs/String.h>` | `#include "std_msgs/msg/string.hpp"` |
| `std_msgs::String` | `std_msgs::msg::String` |
| `ros::NodeHandle nh` | Inherit from `rclcpp::Node` (or hold a node `SharedPtr`) |
| `nh.advertise<T>(topic, queue)` | `create_publisher<T>(topic, qos)` |
| `nh.subscribe(topic, queue, cb)` | `create_subscription<T>(topic, qos, cb)` |
| `ros::Rate` loop with `spinOnce` | Timer callbacks (`create_wall_timer`) |
| `ros::Time::now()` | `this->now()` (honors `use_sim_time`) |
| `ROS_INFO(...)` | `RCLCPP_INFO(get_logger(), ...)` |
| `ros::ok()` | `rclcpp::ok()` |
| `boost::shared_ptr` / `ConstPtr` | `std::shared_ptr`, `Msg::SharedPtr`, `Msg::ConstSharedPtr` |
| `ros::spin()` / `ros::MultiThreadedSpinner` | `rclcpp::spin()` with a `SingleThreadedExecutor` or `MultiThreadedExecutor` |
| `nodelet::Nodelet` | `rclcpp::Node` registered as a component |

**Services: synchronous calls become asynchronous**

ROS 1 allowed `client.call(req, res)` to block. ROS 2 clients return a future, and blocking on it inside a callback on a single-threaded executor can deadlock.

```cpp
auto request = std::make_shared<example_interfaces::srv::AddTwoInts::Request>();
request->a = 2;
request->b = 3;

auto future = client_->async_send_request(
  request,
  [this](rclcpp::Client<example_interfaces::srv::AddTwoInts>::SharedFuture result) {
    RCLCPP_INFO(get_logger(), "Sum: %ld", result.get()->sum);
  });
```

Use callback groups and a `MultiThreadedExecutor` if you need to wait on a result inside another callback.

### Python API Migration

**ROS 1 (`rospy`)**

```python
import rospy
from std_msgs.msg import String

def cb(msg):
    rospy.loginfo(msg.data)

rospy.init_node('listener')
rospy.Subscriber('chatter', String, cb)
rospy.spin()
```

**ROS 2 (`rclpy`)**

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class Listener(Node):
    def __init__(self):
        super().__init__('listener')
        self.create_subscription(String, 'chatter', self.on_msg, 10)

    def on_msg(self, msg: String):
        self.get_logger().info(msg.data)


def main():
    rclpy.init()
    node = Listener()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
```

For an `ament_python` package, expose the entry point in `setup.py`:

```python
entry_points={
    'console_scripts': [
        'listener = my_pkg.listener:main',
    ],
},
```

### Interface Migration (Messages, Services, Actions)

ROS 2 interface definitions are stricter than ROS 1.

**Rules to check**

- Message, service, and action file names use CamelCase.
- Field names are lowercase alphanumerics with underscores, and cannot start with a digit or end with an underscore.
- Constants are uppercase.
- The bare `Header` shorthand is replaced by `std_msgs/Header`.
- The `time` and `duration` primitives become `builtin_interfaces/Time` and `builtin_interfaces/Duration`.
- ROS 2 adds bounded strings and arrays (`string<=16`, `int32[<=5]`) and default values.

**ROS 1 `RobotStatus.msg`**

```text
Header header
time last_update
duration uptime
uint8 STATE_IDLE=0
uint8 STATE_ACTIVE=1
uint8 state
float64 battery_voltage
```

**ROS 2 `RobotStatus.msg`**

```text
std_msgs/Header header
builtin_interfaces/Time last_update
builtin_interfaces/Duration uptime
uint8 STATE_IDLE=0
uint8 STATE_ACTIVE=1
uint8 state
float64 battery_voltage
```

**ROS 2 interface package build files**

```cmake
find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(std_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/RobotStatus.msg"
  DEPENDENCIES builtin_interfaces std_msgs
)

ament_export_dependencies(rosidl_default_runtime)
ament_package()
```

```xml
<buildtool_depend>ament_cmake</buildtool_depend>
<buildtool_depend>rosidl_default_generators</buildtool_depend>
<exec_depend>rosidl_default_runtime</exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
<depend>builtin_interfaces</depend>
<depend>std_msgs</depend>
```

**Actions**

- ROS 1 `.action` files use the same three-part layout (goal, result, feedback separated by `---`) and are ported mostly unchanged after applying the naming and type rules above.
- ROS 2 actions are a first-class concept built on services and topics. Servers and clients use `rclcpp_action` or `rclpy.action`, and goal identifiers are handled by the framework.
- Server code is restructured around three handlers: goal acceptance, cancellation, and execution.

### Parameters

ROS 1 parameters live on a global server and are accessible from any node. In ROS 2, each node declares and owns its parameters.

**ROS 2 parameter declaration**

```cpp
Controller() : Node("controller") {
  declare_parameter<double>("max_speed", 1.0);
  declare_parameter<std::string>("frame_id", "base_link");

  max_speed_ = get_parameter("max_speed").as_double();

  param_cb_ = add_on_set_parameters_callback(
    [this](const std::vector<rclcpp::Parameter>& params) {
      rcl_interfaces::msg::SetParametersResult result;
      result.successful = true;
      for (const auto& p : params) {
        if (p.get_name() == "max_speed") {
          if (p.as_double() <= 0.0) {
            result.successful = false;
            result.reason = "max_speed must be positive";
          } else {
            max_speed_ = p.as_double();
          }
        }
      }
      return result;
    });
}
```

**ROS 2 YAML parameter file**

```yaml
controller:
  ros__parameters:
    max_speed: 1.5
    frame_id: base_link
```

**Key Points**

- Parameters must be declared before use (unless the node allows undeclared parameters).
- `dynamic_reconfigure` is replaced by parameter set callbacks and parameter descriptors with ranges.
- Nodes that read parameters belonging to other nodes need parameter clients, or a redesign so each node reads its own configuration.

### Launch File Migration

**ROS 1 XML launch**

```xml
<launch>
  <arg name="speed" default="1.0"/>
  <node pkg="my_pkg" type="talker" name="talker" output="screen">
    <param name="speed" value="$(arg speed)"/>
    <remap from="chatter" to="/robot/chatter"/>
  </node>
</launch>
```

**ROS 2 Python launch**

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument('speed', default_value='1.0'),
        Node(
            package='my_pkg',
            executable='talker',
            name='talker',
            output='screen',
            parameters=[{
                'speed': ParameterValue(LaunchConfiguration('speed'), value_type=float),
            }],
            remappings=[('chatter', '/robot/chatter')],
        ),
    ])
```

**Key Points**

- `type` becomes `executable`, and `pkg` becomes `package`.
- Launch substitutions evaluate to strings, so wrap them in `ParameterValue` with a `value_type` when a typed parameter is needed.
- Include other launch files with `IncludeLaunchDescription`, and use `GroupAction` with `PushRosNamespace` for namespacing.
- ROS 2 launch also supports XML and YAML formats, which can ease migration of simple files.

### Quality of Service

ROS 1 offered essentially one reliable transport behavior controlled by `queue_size`. ROS 2 exposes explicit QoS policies that must be compatible between publisher and subscriber.

| ROS 1 behavior | ROS 2 QoS equivalent |
| --- | --- |
| `queue_size` | History `KEEP_LAST` with `depth` |
| Latched publisher (`latch=true`) | Reliable + `transient_local` durability, depth 1 |
| Default TCPROS reliability | Reliable |
| High-rate sensor streams with tolerated loss | `SensorDataQoS` (best effort) |

```cpp
// Equivalent of a latched map publisher
auto qos = rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local();
map_pub_ = create_publisher<nav_msgs::msg::OccupancyGrid>("map", qos);

// High-rate sensor stream
scan_sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
  "scan", rclcpp::SensorDataQoS(), callback);
```

QoS mismatches (for example, a reliable subscriber paired with a best-effort publisher) prevent a connection without a code error, so use `ros2 topic info -v` to inspect offered and requested QoS.

### Other Component Migrations

| ROS 1 component | ROS 2 replacement |
| --- | --- |
| `nodelet` | Composable nodes with `rclcpp_components` and `component_container` |
| `actionlib` | `rclcpp_action` / `rclpy.action` |
| `dynamic_reconfigure` | Parameters and callbacks |
| `tf` | `tf2`, `tf2_ros` |
| `rosbag` | `rosbag2` |
| `navigation` stack | Nav2 |
| MoveIt | MoveIt 2 |
| `ros_control` | `ros2_control` |
| `gazebo_ros` | Gazebo with `ros_gz` packages |
| RViz | RViz 2 |
| `smach` | Behavior trees (for example BehaviorTree.CPP) or ROS 2 state-machine libraries |
| `message_filters` | `message_filters` (ROS 2 port) |

Package availability and API stability differ by library and distribution, so check each dependency against your target release.

**Composition example**

```cpp
#include "rclcpp_components/register_node_macro.hpp"
RCLCPP_COMPONENTS_REGISTER_NODE(Talker)
```

```cmake
find_package(rclcpp_components REQUIRED)
add_library(talker_component SHARED src/talker.cpp)
ament_target_dependencies(talker_component rclcpp rclcpp_components std_msgs)
rclcpp_components_register_node(talker_component
  PLUGIN "Talker"
  EXECUTABLE talker_node)
```

### Bag File Migration

ROS 1 `.bag` files can be converted to ROS 2 bag format for regression tests and replay.

```bash
pip install rosbags

# Convert (flag names vary between rosbags versions; check --help)
rosbags-convert --src run1.bag --dst run1_ros2

# Inspect and replay
ros2 bag info run1_ros2
ros2 bag play run1_ros2 --clock
```

ROS 1 bags embed message definitions, which helps conversion, but custom messages that were renamed or restructured during the port need explicit handling. Verify converted timestamps and topic names before using bags as test fixtures.

### The ROS 1 Bridge

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img">
<title>ROS 1 Bridge Topology (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">ROS 1 Bridge Topology (svg_diagram)</text>
<rect x="20" y="50" width="220" height="280" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="130" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">ROS 1 graph (Noetic)</text>
<rect x="40" y="96" width="180" height="40" rx="5" fill="#ffffff" stroke="#b91c1c" />
<text x="130" y="121" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">roscore (master)</text>
<rect x="40" y="156" width="180" height="40" rx="5" fill="#ffffff" stroke="#b91c1c" />
<text x="130" y="181" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Legacy driver node</text>
<rect x="40" y="216" width="180" height="40" rx="5" fill="#ffffff" stroke="#b91c1c" />
<text x="130" y="241" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Legacy planner node</text>
<text x="130" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TCPROS / UDPROS</text>
<rect x="290" y="50" width="220" height="280" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="400" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">ros1_bridge process</text>
<rect x="310" y="96" width="180" height="40" rx="5" fill="#ffffff" stroke="#b45309" />
<text x="400" y="121" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">ROS 1 node (roscpp)</text>
<rect x="310" y="156" width="180" height="60" rx="5" fill="#ffffff" stroke="#b45309" />
<text x="400" y="181" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Per-type converters</text>
<text x="400" y="201" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">(generated at build time)</text>
<rect x="310" y="236" width="180" height="40" rx="5" fill="#ffffff" stroke="#b45309" />
<text x="400" y="261" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">ROS 2 node (rclcpp)</text>
<text x="400" y="304" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Topics and services only</text>
<rect x="560" y="50" width="220" height="280" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="670" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">ROS 2 graph</text>
<rect x="580" y="96" width="180" height="40" rx="5" fill="#ffffff" stroke="#15803d" />
<text x="670" y="121" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Ported perception node</text>
<rect x="580" y="156" width="180" height="40" rx="5" fill="#ffffff" stroke="#15803d" />
<text x="670" y="181" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Nav2 / ros2_control</text>
<rect x="580" y="216" width="180" height="40" rx="5" fill="#ffffff" stroke="#15803d" />
<text x="670" y="241" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Operator tools (RViz 2)</text>
<text x="670" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DDS / RTPS (per RMW)</text>
<line x1="240" y1="176" x2="288" y2="176" stroke="#111111" stroke-width="2" marker-end="url(#arrow)" />
<line x1="288" y1="200" x2="240" y2="200" stroke="#111111" stroke-width="2" marker-end="url(#arrow)" />
<line x1="510" y1="176" x2="558" y2="176" stroke="#111111" stroke-width="2" marker-end="url(#arrow)" />
<line x1="558" y1="200" x2="510" y2="200" stroke="#111111" stroke-width="2" marker-end="url(#arrow)" />
</svg>

The bridge is a single process containing a ROS 1 node and a ROS 2 node. For each bridged topic or service it creates a subscriber and publisher (or a client and server) on each side, with a generated converter between the two message types.

**How it works**

1. The converters are generated at build time for each pair of ROS 1 and ROS 2 types the bridge knows about. A message type missing at build time cannot be bridged.
2. Pairs are matched by package and name conventions (for example `std_msgs/String` and `std_msgs/msg/String`) and by compatible field layouts. Custom mapping rules cover renamed types.
3. At run time the bridge forwards messages in both directions, converting field by field, so each message is deserialized, copied, and serialized again.

#### Bridge Modes

| Executable | Behavior |
| --- | --- |
| `dynamic_bridge` | Watches both graphs and bridges a topic only when a matching publisher exists on one side and a subscriber on the other. Options extend this to bridge all topics. |
| `parameter_bridge` | Bridges only topics and services listed in a configuration loaded on the ROS 1 parameter server. |
| `static_bridge` | A fixed example bridge for a specific type pair, intended mainly for demonstration. |

Useful `dynamic_bridge` flags (run `ros2 run ros1_bridge dynamic_bridge -- --help` for the list in your version):

- `--bridge-all-topics`: bridge every topic with a known type, regardless of whether anyone is listening.
- `--bridge-all-1to2-topics` / `--bridge-all-2to1-topics`: bridge all topics in one direction only.
- `--print-pairs`: print the message and service type pairs the bridge was built with.
- `--multi-threads`: run the bridge with multiple threads.

#### Running the Dynamic Bridge

**Example**

```bash
# Terminal 1: ROS 1 master
source /opt/ros/noetic/setup.bash
roscore

# Terminal 2: bridge (source ROS 1 first, then ROS 2, in the same shell)
source /opt/ros/noetic/setup.bash
source /opt/ros/humble/setup.bash
export ROS_MASTER_URI=http://localhost:11311
ros2 run ros1_bridge dynamic_bridge

# Terminal 3: ROS 1 publisher
source /opt/ros/noetic/setup.bash
rosrun roscpp_tutorials talker

# Terminal 4: ROS 2 subscriber
source /opt/ros/humble/setup.bash
ros2 run demo_nodes_cpp listener
```

**Output**

The ROS 2 listener prints the strings published by the ROS 1 talker. If the bridge was started with neither `--bridge-all-topics` nor a matching endpoint on both sides, the topic is not forwarded.

Exact distro names and sourcing details depend on your installation. Treat the commands above as a pattern and adapt them to your environment.

#### Parameter Bridge Configuration

```yaml
# bridge.yaml
topics:
  - topic: /chatter
    type: std_msgs/msg/String
    queue_size: 100
  - topic: /scan
    type: sensor_msgs/msg/LaserScan
    queue_size: 10

services_1_to_2:
  - service: /legacy_get_status
    type: my_srvs/GetStatus

services_2_to_1:
  - service: /add_two_ints
    type: roscpp_tutorials/TwoInts
```

```bash
# After roscore is running and both environments are sourced
rosparam load bridge.yaml
ros2 run ros1_bridge parameter_bridge
```

[Unverified] The exact type-name syntax for services and the optional per-topic `qos` settings vary between `ros1_bridge` versions. Check the README matching your installed version.

#### Custom Message Support

Because converters are generated at build time, custom interface packages need three things:

1. A ROS 1 version and a ROS 2 version of the interface package, with matching names and field layouts (or explicit mapping rules).
2. Both packages visible in the environment when the bridge is built.
3. A build of `ros1_bridge` from source in a separate workspace, after sourcing both ROS distributions and the workspaces that contain the interfaces.

```bash
# 1. Build ROS 2 workspace without the bridge
source /opt/ros/humble/setup.bash
colcon build --symlink-install --packages-skip ros1_bridge

# 2. In a new shell: source ROS 1 (with your ROS 1 interfaces), then ROS 2 and its workspace
source /opt/ros/noetic/setup.bash
source ~/catkin_ws/devel/setup.bash
source /opt/ros/humble/setup.bash
source ~/ros2_ws/install/setup.bash

# 3. Build the bridge so it picks up the new interfaces
colcon build --symlink-install --packages-select ros1_bridge --cmake-force-configure

# 4. Verify the pair list includes your types
ros2 run ros1_bridge dynamic_bridge --print-pairs
```

**Mapping rules**

When names or fields differ between ROS 1 and ROS 2 versions, an interface package can export a mapping file.

```xml
<!-- package.xml -->
<export>
  <ros1_bridge mapping_rules="mapping_rules.yaml"/>
</export>
```

```yaml
# mapping_rules.yaml
-
  ros1_package_name: 'my_msgs'
  ros2_package_name: 'my_msgs'
-
  ros1_package_name: 'my_msgs'
  ros1_message_name: 'OldStatus'
  ros2_package_name: 'my_msgs'
  ros2_message_name: 'RobotStatus'
  fields_1_to_2:
    battery: 'battery_voltage'
```

Verify the schema against the documentation for your installed `ros1_bridge`.

#### Deployment Patterns

| Pattern | Description | Trade-offs |
| --- | --- | --- |
| Single legacy host | ROS 1 and ROS 2 installed side by side on Ubuntu 20.04 | Best fit for the bridge's support matrix, but limits you to older ROS 2 distributions |
| Containerized | ROS 1 stack, bridge, and ROS 2 stack in separate containers with host networking | Decouples from the host OS, but needs careful network and DDS discovery configuration |
| Dedicated bridge machine | A separate computer runs only the bridge | Isolates bridge load, but adds a network hop and a single point of failure |
| Source build on 22.04 | Build ROS 1 and the bridge from source against Humble | Documented by the ROS 2 project, but the maintenance burden falls on you |

**Example: containerized layout**

```yaml
# docker-compose.yml (illustrative)
services:
  roscore:
    image: ros:noetic-ros-base
    network_mode: host
    command: roscore

  ros1_app:
    image: my_org/ros1_app:noetic
    network_mode: host
    environment:
      - ROS_MASTER_URI=http://localhost:11311
    command: roslaunch my_ros1_pkg app.launch

  bridge:
    image: my_org/ros1_bridge:humble   # custom image containing Noetic + Humble + your message packages
    network_mode: host
    environment:
      - ROS_MASTER_URI=http://localhost:11311
      - ROS_DOMAIN_ID=10
    command: >
      bash -c "source /opt/ros/noetic/setup.bash &&
               source /opt/ros/humble/setup.bash &&
               ros2 run ros1_bridge dynamic_bridge"
```

The bridge image here is a custom build. Prebuilt bridge images exist for some older distributions, but availability changes, so verify before depending on them.

#### Bridge Limitations

- **Topics and services only**: parameters are not bridged, and ROS 1 actions are not bridged to ROS 2 actions by the bridge itself. [Unverified] Third-party action bridges may exist, so check current community options if you depend on actions.
- **QoS translation is lossy**: ROS 1 has no QoS model, so the bridge maps behaviors like latching onto ROS 2 durability and applies default settings elsewhere. Check `ros2 topic info -v` on bridged topics.
- **Build-time type set**: unknown or mismatched message definitions are not forwarded.
- **Performance overhead**: every message is copied and re-serialized, and there is no zero-copy path through the bridge.
- **Single point of failure**: if the bridge crashes, every bridged flow stops.
- **No security on the ROS 1 side**: ROS 1 has no authentication or encryption, so the bridge connects a secured ROS 2 graph to an unprotected one. Treat the bridge host as a trust boundary and isolate the network segment.
- **Time handling**: ROS 1 `time` and `duration` map to `builtin_interfaces`, but simulated-time behavior (`/clock`, `use_sim_time`) must be configured consistently on both sides.
- **Platform constraints**: see the platform support section. The bridge is unavailable on Ubuntu 24.04 based on the package index.

#### Bridge Performance Considerations

[Inference] The bridge adds latency roughly equal to one extra receive, deserialize, convert, serialize, and publish cycle:

$$L_{bridge} \approx L_{recv} + L_{deser} + L_{convert} + L_{ser} + L_{publish}$$

Bandwidth is the main risk for large messages. For payload size $s$ bytes at rate $f$ Hz, the bridge must handle $f \cdot s$ bytes per second in each bridged direction.

For an uncompressed 1920×1080 RGB8 image ($s = 1920 \times 1080 \times 3 = 6{,}220{,}800$ bytes) at 30 Hz:

$$f \cdot s = 30 \times 6{,}220{,}800 = 186{,}624{,}000 \text{ B/s} \approx 1.49 \text{ Gbit/s}$$

This is why raw images and dense point clouds are poor candidates for bridging. Options include porting the producer or consumer so they live in the same graph, bridging compressed topics, and reducing resolution or rate on the bridged copy. Measure on your own hardware, since results depend on CPU, message size, and the RMW in use.

### Testing and Validation

**Parity testing with bag replay**

```bash
# Capture reference output from the ROS 1 system
rosbag record -O ros1_reference.bag /odom /cmd_vel /scan

# Convert and replay against the ported ROS 2 stack
rosbags-convert --src ros1_reference.bag --dst ros1_reference_ros2
ros2 bag play ros1_reference_ros2 --clock

# Record ROS 2 outputs, then compare numerically (script of your choice)
ros2 bag record -o ros2_result /odom /cmd_vel
```

**Test layers**

- **Unit tests**: port `gtest`/`rostest` tests to `ament_cmake_gtest`, `ament_cmake_pytest`, and `launch_testing`.
- **Interface tests**: round-trip messages through the bridge and compare field values, including edge cases such as empty arrays, large arrays, and zero timestamps.
- **Integration tests**: run ROS 1 and ROS 2 components together through the bridge in CI.
- **Performance tests**: compare latency, CPU, and memory against the baseline recorded during assessment.
- **Static checks**: add `ament_lint_auto` linters (copyright, cpplint, uncrustify, flake8, pep257) to the build.

**CI skeleton**

```yaml
# .github/workflows/ci.yml (illustrative)
name: ci
on: [push, pull_request]
jobs:
  ros2-build:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4
      - uses: ros-tooling/setup-ros@v0.7
        with:
          required-ros-distributions: humble
      - uses: ros-tooling/action-ros-ci@v0.4
        with:
          target-ros2-distro: humble
```

Action version tags change over time, so pin the versions you have verified.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Topic not bridged | `dynamic_bridge` requires endpoints on both sides, or the type is unknown | Start both ends, use `--bridge-all-topics`, or run `--print-pairs` to check the type |
| Custom message not bridged | Bridge built before the interfaces existed, or definitions do not match | Rebuild the bridge with both interface packages sourced; add mapping rules |
| Bridge exits at start | `ROS_MASTER_URI` unset, or `roscore` not running | Start `roscore` first and export the URI |
| Library or symbol errors | Wrong sourcing order, or mixed environments in one shell | Source ROS 1, then ROS 2, in a clean shell |
| Subscriber receives nothing | QoS mismatch (best effort vs reliable) | Inspect with `ros2 topic info -v` and align QoS |
| Late joiners miss static data (maps, `tf_static`) | Latching and durability not matching | Use `transient_local` on the ROS 2 side and check how the bridge handles latched topics |
| Nodes in different containers cannot see each other | DDS discovery blocked (multicast, network namespace) | Use host networking or configure discovery explicitly |
| High CPU or latency on bridged images | Large payloads being converted | Bridge compressed data, reduce rate, or port the endpoints |
| Time-related anomalies | Mixed sim time and wall time | Configure `/clock` and `use_sim_time` consistently |
| `ros2 topic list` empty for bridged items | Wrong `ROS_DOMAIN_ID` | Match the domain ID across the bridge and ROS 2 nodes |

### Best Practices

- Treat the bridge as scaffolding with an end date. Track bridged topics and remove them as endpoints move to ROS 2.
- Bridge only what you need through `parameter_bridge` or restricted flags, rather than `--bridge-all-topics` in production.
- Keep ROS 1 and ROS 2 interface packages in one repository with matching definitions, so type mappings stay in step.
- Port interfaces first, and avoid renaming messages and fields during the port unless you also maintain mapping rules.
- Put the bridge on a dedicated, monitored process with restart policy and health checks.
- Isolate the ROS 1 network segment. ROS 1 has no authentication, and the bridge exposes data to it.
- Use the migration to adopt ROS 2 features instead of writing a line-for-line port: composable nodes, lifecycle nodes, validated parameters, explicit QoS, launch testing, and tracing.
- Record baselines early and compare after each stage.
- Document the support status of each dependency (ported, replaced, dropped) in the repository.

### Migration Checklist

| Phase | Checklist items |
| --- | --- |
| Assess | Inventory packages, interfaces, and dependencies; choose the target distro; decide big-bang or incremental |
| Prepare | Set up dual-environment build or Docker images; port interfaces; capture baseline bags and metrics |
| Port | Convert build files, node code, parameters, launch files, QoS, and tests layer by layer |
| Bridge | Build the bridge with all custom types; configure `parameter_bridge`; monitor it |
| Validate | Run bag-replay parity tests, integration tests, and performance comparisons |
| Cut over | Move remaining ROS 1 components, remove bridged pairs one at a time, retire the bridge |
| Harden | Add lifecycle management, security (SROS2), CI, and observability |

**Conclusion**

Migrating from ROS 1 to ROS 2 involves many coordinated changes: build tooling, APIs, interfaces, parameters, launch, QoS, and ecosystem packages. The `ros1_bridge` lets a system migrate in stages, but it depends on ROS 1 and a narrow platform matrix, and it adds overhead and a single point of failure. A successful migration inventories the system first, ports interfaces before consumers, limits what crosses the bridge, validates against recorded data, and removes the bridge as soon as the last ROS 1 component is gone.

**Related Topics**

- ROS 2 component composition and container design
- Lifecycle (managed) nodes for deterministic startup and shutdown
- QoS profile design and compatibility debugging
- Nav2 and MoveIt 2 migration from the ROS 1 navigation and MoveIt stacks
- `ros2_control` migration from `ros_control`
- `rosbag2` storage plugins (SQLite3 vs MCAP) and bag conversion workflows
- Zenoh-based and other alternative RMW layers for ROS 2
- Containerized ROS development and multi-distro Docker workflows
- SROS2 security for ROS 2 graphs bridged to legacy systems
- Real-time executors and callback-group design in `rclcpp`
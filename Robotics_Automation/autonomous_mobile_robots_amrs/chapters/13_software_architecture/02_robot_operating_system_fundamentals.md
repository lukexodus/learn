## Robot Operating System Fundamentals


### Overview

The Robot Operating System (ROS) is an open-source middleware framework and ecosystem of tools, libraries, and conventions for building robot software. Despite the name, it is not an operating system: it runs on top of a host OS (typically Linux) and provides process management, inter-process communication, package management, build tooling, hardware abstraction conventions, and a large catalog of reusable algorithms (navigation, SLAM, perception, manipulation).

For Autonomous Mobile Robots (AMRs), ROS supplies the plumbing that connects sensors, estimators, planners, controllers, and fleet interfaces, so teams can compose a system from independent, replaceable components. Two generations exist: **ROS 1** (Noetic Ninjemys was the final distribution, reaching end of life in 2025) and **ROS 2**, the current generation, redesigned for real-time capability, multi-robot deployment, security, and production use. This document focuses on ROS 2 and notes ROS 1 differences where useful.

**Key Points**

- ROS is a graph of independent processes (nodes) exchanging typed messages over named channels (topics, services, actions).
- ROS 2 uses DDS (Data Distribution Service) or alternative middleware through the RMW abstraction, giving configurable Quality of Service (QoS) and decentralized discovery without a central master.
- Standard message types, coordinate frame conventions (REP documents), and the `tf2` transform library provide interoperability across packages and vendors.
- Distributions are released on a regular cadence, with long-term support (LTS) releases suitable for production. Supported distributions, package availability, and APIs vary by release; confirm against the current official documentation.

### ROS 1 versus ROS 2

| Aspect | ROS 1 | ROS 2 |
| --- | --- | --- |
| Discovery | Central `roscore` master | Decentralized (DDS discovery) |
| Transport | Custom TCPROS/UDPROS | DDS/RTPS via RMW (Zenoh option available) |
| QoS | Minimal | Rich per-endpoint QoS policies |
| Real-time support | Limited | Designed for real-time-capable executors and allocation strategies |
| Multi-robot | Awkward (single master) | Native via domains, namespaces, discovery configuration |
| Security | None built in | SROS 2 (DDS-Security) |
| Lifecycle | None standard | Managed (lifecycle) nodes |
| Build system | catkin | ament / colcon |
| Platforms | Linux mainly | Linux, Windows, macOS, RTOS via micro-ROS |
| Languages | C++, Python | C++ (`rclcpp`), Python (`rclpy`), others via client libraries |

[Inference] Most new AMR development targets ROS 2, and ROS 1 systems are typically migrated or bridged using `ros1_bridge` during transition.

### Layered Architecture

```mermaid
flowchart TD
    A[User application: nodes, launch files, parameters] --> B[Client libraries: rclcpp, rclpy]
    B --> C[rcl: common C client library]
    C --> D[rmw: middleware abstraction interface]
    D --> E[RMW implementations: Fast DDS, Cyclone DDS, Connext, Zenoh]
    E --> F[Transport: UDP, shared memory, TCP]
    F --> G[Operating system: Linux, Windows, macOS, RTOS]
```

- **Client libraries** (`rclcpp`, `rclpy`) expose the API used by application code.
- **`rcl`** implements common logic once in C, so language bindings stay thin.
- **`rmw`** isolates middleware specifics, allowing the vendor to be switched with an environment variable (`RMW_IMPLEMENTATION`) without recompiling application code.

### Computation Graph Concepts

The running system forms a **computation graph** of peer nodes connected by named communication endpoints.

| Concept | Definition |
| --- | --- |
| Node | A process (or component in a process) that performs one focused task |
| Topic | Named, typed, many-to-many streaming channel (publish/subscribe) |
| Message | Typed data structure defined in `.msg` files |
| Service | Synchronous-style request/response call, defined in `.srv` files |
| Action | Long-running goal with feedback, result, and cancel, defined in `.action` files |
| Parameter | Named, typed configuration value owned by a node |
| Interface | Collective term for message, service, and action definitions |
| Namespace | Prefix that groups names, used to isolate robots or subsystems |
| Domain ID | Integer partitioning DDS participants (`ROS_DOMAIN_ID`) |
| Launch file | Script (Python, XML, or YAML) that starts and configures many nodes |
| Package | Unit of software distribution containing nodes, libraries, and resources |
| Workspace | Directory tree where packages are built and overlaid |

```mermaid
flowchart LR
    L[/lidar_driver/] -- /scan --> S[/slam_node/]
    W[/wheel_odometry/] -- /odom --> S
    S -- /map --> P[/planner_server/]
    S -- tf: map to odom --> C[/controller_server/]
    P -- /plan --> C
    C -- /cmd_vel --> B[/base_driver/]
    N[/navigator/] -. action: NavigateToPose .-> P
```

### Communication Mechanisms

#### Topics (Publish/Subscribe)

Topics provide asynchronous, one-to-many streaming. Publishers and subscribers are decoupled: neither knows the other's identity. Subscribers must use a compatible message type and compatible QoS.

Use topics for continuous data: sensor readings, odometry, velocity commands, and state.

#### Services

A service is a request/response pair. A client sends a request and receives one response. Services suit short, quick operations such as querying a value, triggering a map save, or toggling a mode. Blocking a callback while waiting for a service response can deadlock a single-threaded executor, so use asynchronous client calls.

#### Actions

Actions support long-running, preemptable tasks with three parts: **goal** (with acceptance or rejection), **feedback** (periodic progress), and **result** (final outcome), plus **cancel**. Navigation to a pose, docking, and manipulation use actions. Internally, an action is composed of services (send goal, cancel, get result) and topics (feedback, status).

#### Parameters

Each node declares typed parameters with defaults, optional descriptors (ranges, read-only flags), and callbacks that validate changes at runtime. Parameters are set through YAML files, launch arguments, or the CLI, and changed dynamically where the node permits.

#### Choosing a Mechanism

| Need | Mechanism |
| --- | --- |
| Continuous sensor or state stream | Topic |
| One-shot query or command with immediate reply | Service |
| Long task with progress and cancellation | Action |
| Tunable configuration | Parameter |

### Interface Definitions

Interfaces are defined in plain text and compiled into language-specific code at build time.

```text
# my_msgs/msg/AmrStatus.msg
std_msgs/Header header
string robot_id
float32 battery_level        # 0.0 to 1.0
geometry_msgs/Pose2D pose
uint8 MODE_IDLE = 0
uint8 MODE_NAVIGATING = 1
uint8 MODE_ERROR = 2
uint8 mode
```

```text
# my_msgs/srv/SetMode.srv
uint8 mode
---
bool success
string message
```

```text
# my_msgs/action/Dock.action
string station_id
---
bool docked
---
float32 distance_remaining
```

Guidelines: prefer standard packages (`std_msgs`, `geometry_msgs`, `sensor_msgs`, `nav_msgs`, `tf2_msgs`) before defining custom types, include a `std_msgs/Header` (timestamp and frame ID) on sensor-derived data, and place custom interfaces in a dedicated interface package to avoid circular dependencies.

### Quality of Service (QoS)

QoS profiles define delivery behavior for each publisher and subscriber. Endpoints connect only if their policies are compatible.

| Policy | Options | Meaning |
| --- | --- | --- |
| Reliability | `RELIABLE`, `BEST_EFFORT` | Retransmit lost samples or accept loss |
| Durability | `VOLATILE`, `TRANSIENT_LOCAL` | Whether late-joining subscribers receive prior samples |
| History | `KEEP_LAST` (depth N), `KEEP_ALL` | How many samples are stored |
| Deadline | duration | Expected maximum period between messages |
| Lifespan | duration | Age after which samples are discarded |
| Liveliness | `AUTOMATIC`, `MANUAL_BY_TOPIC` plus lease duration | How endpoint aliveness is asserted |

Predefined profiles include `SensorDataQoS` (best effort, small depth, for high-rate sensors), the default profile (reliable, keep last 10), and the `transient_local` pattern used for latched data such as maps.

**Compatibility rule**: a `RELIABLE` subscriber cannot match a `BEST_EFFORT` publisher, whereas a `BEST_EFFORT` subscriber can match either. Similarly, a `TRANSIENT_LOCAL` subscriber needs a `TRANSIENT_LOCAL` publisher. A common bug is a silent non-connection caused by mismatched QoS, diagnosable with `ros2 topic info -v`.

### Nodes: A Minimal Example

**Example**

A Python node that subscribes to laser scans and publishes a stop command when an obstacle is close.

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist


class SafetyStop(Node):
    def __init__(self):
        super().__init__('safety_stop')
        self.declare_parameter('stop_distance', 0.5)
        self.sub = self.create_subscription(
            LaserScan, 'scan', self.on_scan, qos_profile_sensor_data)
        self.pub = self.create_publisher(Twist, 'cmd_vel_safety', 10)

    def on_scan(self, msg: LaserScan):
        limit = self.get_parameter('stop_distance').value
        valid = [r for r in msg.ranges if msg.range_min < r < msg.range_max]
        if valid and min(valid) < limit:
            self.pub.publish(Twist())          # zero velocity
            self.get_logger().warn(f'Obstacle at {min(valid):.2f} m: stopping')


def main():
    rclpy.init()
    node = SafetyStop()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
```

**Output**

```text
[WARN] [1718000000.123456789] [safety_stop]: Obstacle at 0.42 m: stopping
```

This node is a teaching example only. Certified protective stopping belongs on safety-rated hardware rather than in a general-purpose ROS node.

### C++ Node Equivalent (Structure)

```cpp
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/laser_scan.hpp>
#include <geometry_msgs/msg/twist.hpp>

class SafetyStop : public rclcpp::Node {
public:
  SafetyStop() : Node("safety_stop") {
    declare_parameter("stop_distance", 0.5);
    sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
        "scan", rclcpp::SensorDataQoS(),
        [this](sensor_msgs::msg::LaserScan::ConstSharedPtr msg) { onScan(*msg); });
    pub_ = create_publisher<geometry_msgs::msg::Twist>("cmd_vel_safety", 10);
  }

private:
  void onScan(const sensor_msgs::msg::LaserScan &msg) {
    double limit = get_parameter("stop_distance").as_double();
    double nearest = std::numeric_limits<double>::infinity();
    for (float r : msg.ranges)
      if (r > msg.range_min && r < msg.range_max) nearest = std::min<double>(nearest, r);
    if (nearest < limit) pub_->publish(geometry_msgs::msg::Twist());
  }
  rclcpp::Subscription<sensor_msgs::msg::LaserScan>::SharedPtr sub_;
  rclcpp::Publisher<geometry_msgs::msg::Twist>::SharedPtr pub_;
};

int main(int argc, char **argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<SafetyStop>());
  rclcpp::shutdown();
}
```

### Executors, Callbacks, and Concurrency

An **executor** pulls ready work (subscription callbacks, timers, service requests) and runs it.

| Executor | Behavior | Notes |
| --- | --- | --- |
| `SingleThreadedExecutor` | Runs callbacks one at a time | No data races between callbacks; a slow callback delays all others |
| `MultiThreadedExecutor` | Runs callbacks on a thread pool | Requires thread-safe shared state |
| Events executor (C++) | Event-queue driven instead of polling wait sets | [Unverified] Availability and maturity depend on the distribution |

**Callback groups** control concurrency inside a node:

- **Mutually exclusive**: callbacks in the group never run simultaneously.
- **Reentrant**: callbacks may run in parallel.

Design rules: keep callbacks short, avoid blocking calls (sleep, synchronous service waits) inside callbacks, and move heavy computation to worker threads or dedicated nodes. A single-threaded executor with a callback that waits on a service response served by the same node is a classic deadlock.

### Composition and Intra-Process Communication

**Composable nodes** are libraries loaded into a container process rather than standalone executables. Nodes in the same process can exchange messages via pointer passing (intra-process communication), which avoids serialization and copying for large payloads such as images and point clouds.

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode

def generate_launch_description():
    return LaunchDescription([
        ComposableNodeContainer(
            name='perception_container',
            namespace='',
            package='rclcpp_components',
            executable='component_container_mt',
            composable_node_descriptions=[
                ComposableNode(package='my_pkg', plugin='my_pkg::Deskew',
                               name='deskew',
                               extra_arguments=[{'use_intra_process_comms': True}]),
                ComposableNode(package='my_pkg', plugin='my_pkg::Downsample',
                               name='downsample',
                               extra_arguments=[{'use_intra_process_comms': True}]),
            ],
        )
    ])
```

[Inference] Latency and CPU savings from composition depend on message size and QoS combination, so measure on the target hardware.

### Lifecycle (Managed) Nodes

A lifecycle node exposes a defined state machine so a manager can configure, activate, deactivate, and clean it up in a controlled order.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Unconfigured --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
```

- **Unconfigured**: node exists but holds no resources.
- **Inactive**: resources allocated, parameters loaded, not processing data.
- **Active**: publishing and processing.
- **Finalized**: terminal state before destruction.

Navigation2 uses a lifecycle manager to bring up its servers in order and to restart the navigation stack after a failure.

### Coordinate Frames and tf2

Robots involve many coordinate frames (world, odometry, base, sensors). The `tf2` library maintains a time-buffered tree of transforms and answers queries such as "where was the LiDAR frame relative to the map frame at time $t$?".

Standard AMR frame conventions (REP 105):

| Frame | Meaning |
| --- | --- |
| `map` | Global, drift-corrected, may jump when localization updates |
| `odom` | Locally smooth and continuous, drifts over time |
| `base_link` | Rigidly attached to the robot body |
| `base_footprint` | Ground projection of the base (optional) |
| sensor frames (`laser`, `camera_link`, `imu_link`) | Attached to sensors |

The transform chain is:

$${}^{map}T_{base\_link} = {}^{map}T_{odom} \cdot {}^{odom}T_{base\_link}$$

Odometry publishes `odom` to `base_link`; localization or SLAM publishes `map` to `odom`. This split lets local controllers use smooth odometry while localization corrects global drift without pose discontinuities. Frames form a tree: each frame has exactly one parent, and static transforms (sensor mounts) are published by `static_transform_publisher` or from a robot description.

**Example**

```python
import rclpy
from rclpy.node import Node
from tf2_ros import Buffer, TransformListener

class PoseReader(Node):
    def __init__(self):
        super().__init__('pose_reader')
        self.buffer = Buffer()
        self.listener = TransformListener(self.buffer, self)
        self.timer = self.create_timer(1.0, self.tick)

    def tick(self):
        try:
            t = self.buffer.lookup_transform('map', 'base_link', rclpy.time.Time())
            p = t.transform.translation
            self.get_logger().info(f'x={p.x:.2f} y={p.y:.2f}')
        except Exception as e:
            self.get_logger().warn(f'transform unavailable: {e}')
```

**Output**

```text
[INFO] [pose_reader]: x=3.42 y=1.07
```

Common `tf2` pitfalls: extrapolation errors when requesting a time outside the buffer, missing parent frames, two publishers of the same transform, and inconsistent timestamps. `use_sim_time` must be consistent across all nodes when replaying recorded data.

### Robot Description (URDF and Xacro)

The robot's kinematic and geometric structure is described in **URDF** (Unified Robot Description Format), an XML document of links and joints, often generated with **Xacro** macros. `robot_state_publisher` reads the description and publishes the static and joint-driven transforms.

```xml
<robot name="amr">
  <link name="base_link">
    <visual><geometry><cylinder length="0.2" radius="0.3"/></geometry></visual>
    <collision><geometry><cylinder length="0.2" radius="0.3"/></geometry></collision>
  </link>
  <link name="laser"/>
  <joint name="laser_joint" type="fixed">
    <parent link="base_link"/>
    <child link="laser"/>
    <origin xyz="0.15 0 0.25" rpy="0 0 0"/>
  </joint>
</robot>
```

URDF also drives visualization (RViz) and simulation (Gazebo), so accurate collision geometry and inertial properties matter beyond visuals.

### Launch System

Launch files start multiple nodes with parameters, remappings, namespaces, and conditional logic.

**Example**

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument('robot_ns', default_value='amr1'),
        DeclareLaunchArgument('use_sim_time', default_value='false'),
        Node(
            package='my_pkg', executable='safety_stop',
            namespace=LaunchConfiguration('robot_ns'),
            parameters=[{'stop_distance': 0.6,
                         'use_sim_time': LaunchConfiguration('use_sim_time')}],
            remappings=[('scan', 'lidar/scan')],
            output='screen',
        ),
    ])
```

Run with:

```bash
ros2 launch my_pkg safety.launch.py robot_ns:=amr7 use_sim_time:=true
```

Launch files can include other launch files, set environment variables, register event handlers (restart on exit), and start lifecycle transitions.

### Workspace, Packages, and Build System

ROS 2 builds with **colcon** using the **ament** build system (`ament_cmake` for C++, `ament_python` for Python).

```bash
# Create a workspace and build
mkdir -p ~/amr_ws/src && cd ~/amr_ws/src
ros2 pkg create --build-type ament_python safety_pkg --dependencies rclpy sensor_msgs geometry_msgs
cd ~/amr_ws
rosdep install --from-paths src --ignore-src -y     # install dependencies
colcon build --symlink-install                       # build (symlinks help Python iteration)
source install/setup.bash                            # overlay the workspace
```

Typical package layout:

```text
safety_pkg/
├── package.xml            # metadata, dependencies
├── setup.py / CMakeLists.txt
├── safety_pkg/            # Python module (or src/ and include/ for C++)
├── launch/
├── config/                # YAML parameter files
└── test/
```

`package.xml` declares dependencies so `rosdep` can resolve them. Workspaces overlay one another: sourcing a workspace prepends its packages, and an overlay package shadows an underlay package of the same name.

### Command-Line Tools

| Command | Purpose |
| --- | --- |
| `ros2 node list` / `ros2 node info /node` | Inspect running nodes and their endpoints |
| `ros2 topic list -t` | List topics with types |
| `ros2 topic echo /scan` | Print messages |
| `ros2 topic hz /scan` / `bw` / `delay` | Measure rate, bandwidth, delay |
| `ros2 topic info -v /scan` | Show endpoints and QoS (diagnoses incompatibility) |
| `ros2 service call /set_mode my_msgs/srv/SetMode "{mode: 1}"` | Call a service |
| `ros2 action send_goal` | Send an action goal |
| `ros2 param get/set/dump` | Read, write, and export parameters |
| `ros2 run` / `ros2 launch` | Start nodes and launch files |
| `ros2 bag record/play/info` | Record and replay data |
| `ros2 doctor` | Diagnose the environment and middleware |
| `ros2 lifecycle set /node configure` | Drive lifecycle transitions |
| `ros2 run tf2_tools view_frames` | Dump the transform tree |

### Recording and Replay (rosbag2)

`ros2 bag` records topics into a bag (SQLite3 or MCAP storage plugins) and replays them with original timing, enabling repeatable debugging and offline algorithm evaluation.

```bash
ros2 bag record -o run1 /scan /odom /tf /tf_static
ros2 bag play run1 --clock          # publish /clock for simulated time
ros2 run my_pkg slam_node --ros-args -p use_sim_time:=true
```

When replaying, record `/tf_static` with a durable QoS and set `use_sim_time` on every node, otherwise timestamps mismatch and transforms fail. [Unverified] Default storage plugin and supported options differ by distribution.

### Visualization and Debugging Tools

- **RViz2**: 3D visualization of maps, scans, paths, transforms, and markers.
- **Foxglove Studio** and web-based viewers: [Unverified] capabilities and licensing change over time.
- **rqt** plugins: graph viewer (`rqt_graph`), console, plot, parameter reconfigure.
- **PlotJuggler**: time-series plotting of topics and bags.
- **`ros2_tracing`** (LTTng-based): low-overhead tracing of callbacks and message flow for latency analysis.
- Logging: named loggers with severities (DEBUG, INFO, WARN, ERROR, FATAL) configurable at runtime.

### Discovery, Domains, and Networking

- **Discovery** is automatic among participants sharing a `ROS_DOMAIN_ID`. Default discovery uses multicast, which is unreliable on many Wi-Fi networks and across subnets.
- **`ROS_LOCALHOST_ONLY`** or the newer automatic discovery range setting restricts traffic to the local machine or subnet. [Unverified] Exact variable names have changed across distributions; verify in the current documentation.
- **Discovery Server** (Fast DDS) and **Zenoh** bridges reduce discovery traffic and support wide-area or constrained networks.
- **Namespaces and remapping** separate multiple robots on one network; combine with distinct domain IDs when hard isolation is needed.

```bash
export ROS_DOMAIN_ID=42
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
ros2 run demo_nodes_cpp talker
```

### Real-Time Considerations

ROS 2 supports real-time-capable design but does not make a system real-time by itself.

- Run control loops on a **PREEMPT_RT** Linux kernel or an RTOS with fixed-priority scheduling (`SCHED_FIFO`) and CPU affinity.
- Avoid dynamic memory allocation, blocking I/O, and non-real-time-safe calls in the critical path; use pre-allocated messages and real-time-safe allocators.
- Separate real-time control (for example through `ros2_control`) from best-effort perception and planning.
- **micro-ROS** brings ROS 2 concepts to microcontrollers (through XRCE-DDS), often used for motor controllers and sensor boards.

[Inference] Worst-case latency depends on kernel configuration, DDS implementation, and system load, so verify by measurement (for example with cyclictest and `ros2_tracing`).

### ros2_control

`ros2_control` provides a framework for hardware interfaces and controllers:

- **Hardware interface** plugins expose joint or wheel command and state interfaces to a **controller manager**.
- **Controllers** (for example `diff_drive_controller`) subscribe to `cmd_vel`, compute wheel commands, and publish odometry.
- Controllers are loaded, configured, and activated at runtime (lifecycle-based), and run in a periodic real-time loop.

This separates device drivers from control logic, which is the hardware abstraction layer pattern applied to ROS.

### Navigation2 as a Reference AMR Stack

Navigation2 (Nav2) is the standard ROS 2 navigation framework for AMRs:

| Component | Role |
| --- | --- |
| Behavior tree navigator | Orchestrates navigation tasks and recovery |
| Planner server | Computes global paths (plugins) |
| Controller server | Follows paths and avoids local obstacles (plugins) |
| Smoother server | Refines paths |
| Costmap 2D | Layered occupancy and inflation representation |
| Behavior server | Recovery behaviors (spin, back up, wait) |
| Map server and AMCL (or SLAM Toolbox) | Map serving and localization |
| Lifecycle manager | Ordered startup, shutdown, and fault recovery |
| Waypoint follower / route server | Multi-goal missions |

Nav2 relies on `tf2`, actions, lifecycle nodes, plugins (`pluginlib`), and behavior trees, so it exercises most core ROS 2 concepts. [Unverified] Plugin names and default algorithms change between releases.

### Testing and Quality

| Practice | Tools |
| --- | --- |
| Unit tests | `gtest` / `pytest` via `ament_cmake_gtest`, `launch_testing` |
| Integration tests | `launch_testing` starts nodes and asserts on behavior |
| Linters and static analysis | `ament_lint`, `clang-tidy`, `cppcheck`, `flake8` |
| Simulation | Gazebo, Isaac Sim, Webots with ROS 2 bridges |
| Record-and-replay regression | `ros2 bag` with fixed scenarios |
| Continuous integration | `colcon test` in CI containers |
| Fault injection | Kill nodes, drop or delay messages, corrupt data |

### Security (SROS 2)

SROS 2 integrates DDS-Security to provide authentication, encryption, and access control.

- Each node gets an identity certificate signed by a certificate authority.
- **Permissions** files specify which topics, services, and actions each identity may publish, subscribe, or call.
- Enable via `ROS_SECURITY_ENABLE` and `ROS_SECURITY_STRATEGY` with a keystore directory.

[Inference] Security adds handshake and encryption overhead; measure the effect on latency and CPU for high-rate topics.

### Deployment Practices

- **Containers** (Docker) pin distributions and dependencies for reproducible deployments, with host networking or a discovery-server configuration for DDS.
- **Systemd services** or launch-based supervisors restart the stack on boot and on failure.
- **Version pinning**: tie the ROS distribution, package versions, and configuration to a release artifact.
- **Fleet configuration**: per-robot parameter overlays, namespaces, and central logging.
- **Over-the-air updates** with rollback, signed artifacts, and staged rollouts.
- **Long-term support**: choose an LTS distribution for production and plan upgrade windows, since APIs and packages can change between distributions.

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| Subscriber receives nothing | QoS mismatch (reliable versus best effort, durability) | Inspect with `ros2 topic info -v`; align QoS |
| Nodes cannot see each other | Different `ROS_DOMAIN_ID`, multicast blocked, firewall | Match domains, use discovery server or unicast peers |
| Transform lookup fails | Missing frame, extrapolation, timestamp skew | Check tree with `view_frames`; verify clocks and `use_sim_time` |
| Callbacks stall | Blocking call in a single-threaded executor | Use async calls, callback groups, or a multi-threaded executor |
| Growing latency | Deep queues with a slow consumer | Reduce depth, use best-effort for sensor streams, process faster |
| Duplicate transforms | Two nodes publish the same parent-child pair | Ensure one authoritative publisher per transform |
| Replay behaves differently | Mixed wall and simulated time | Set `use_sim_time` on all nodes and publish `/clock` |
| Large messages slow | Serialization and network copy | Composition with intra-process comms, compression, or shared memory |
| Parameters ignored | Wrong node name, namespace, or undeclared parameter | Check the parameter file's node key and declare parameters |

### Illustration: ROS 2 Graph for a Simple AMR

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" font-family="sans-serif" font-size="12">
<text x="350" y="20" text-anchor="middle" font-weight="bold">ROS 2 Computation Graph (svg_diagram)</text>
<rect x="20" y="60" width="110" height="45" rx="20" fill="#dbeafe" stroke="#1e40af" />
<text x="75" y="87" text-anchor="middle">lidar_driver</text>
<rect x="20" y="200" width="110" height="45" rx="20" fill="#dbeafe" stroke="#1e40af" />
<text x="75" y="227" text-anchor="middle">base_driver</text>
<rect x="250" y="60" width="110" height="45" rx="20" fill="#dcfce7" stroke="#166534" />
<text x="305" y="87" text-anchor="middle">slam_node</text>
<rect x="250" y="200" width="110" height="45" rx="20" fill="#dcfce7" stroke="#166534" />
<text x="305" y="227" text-anchor="middle">controller</text>
<rect x="480" y="60" width="110" height="45" rx="20" fill="#fef9c3" stroke="#854d0e" />
<text x="535" y="87" text-anchor="middle">planner</text>
<rect x="480" y="200" width="110" height="45" rx="20" fill="#fee2e2" stroke="#991b1b" />
<text x="535" y="227" text-anchor="middle">navigator</text>
<line x1="130" y1="82" x2="250" y2="82" stroke="#333" marker-end="url(#ra)" />
<text x="190" y="75" text-anchor="middle">/scan</text>
<line x1="360" y1="82" x2="480" y2="82" stroke="#333" marker-end="url(#ra)" />
<text x="420" y="75" text-anchor="middle">/map</text>
<line x1="535" y1="105" x2="360" y2="215" stroke="#333" marker-end="url(#ra)" />
<text x="470" y="150" text-anchor="middle">/plan</text>
<line x1="250" y1="222" x2="130" y2="222" stroke="#333" marker-end="url(#ra)" />
<text x="190" y="215" text-anchor="middle">/cmd_vel</text>
<line x1="480" y1="222" x2="360" y2="222" stroke="#333" stroke-dasharray="4" marker-end="url(#ra)" />
<text x="420" y="240" text-anchor="middle">action</text>
<line x1="75" y1="200" x2="270" y2="105" stroke="#333" stroke-dasharray="4" marker-end="url(#ra)" />
<text x="140" y="150" text-anchor="middle">/odom</text>
<text x="350" y="290" text-anchor="middle">Solid: topics. Dashed: odometry topic and action interface. Nodes are peers with no central master.</text>
</svg>

### Conclusion

ROS 2 provides a peer-to-peer computation graph in which nodes exchange typed data through topics, services, and actions, configured with parameters, started with launch files, and coordinated through lifecycle management. QoS policies, executors, and composition control timing and performance, while `tf2`, URDF, and standard message conventions keep spatial reasoning consistent across packages. Tooling for building (colcon), recording (rosbag2), visualizing (RViz2), tracing, and testing supports the full development cycle, and stacks such as Navigation2 and `ros2_control` supply production-grade AMR functionality. Effective use depends on matching QoS, respecting the frame tree, avoiding blocking callbacks, separating real-time control from best-effort computation, and keeping safety-critical functions on independently verified hardware. Behavior and available features vary by distribution, middleware, and platform, so confirm against the official documentation for the release in use.

### Related Topics

- DDS internals, RTPS discovery, and RMW tuning (Fast DDS, Cyclone DDS, Zenoh)
- ROS 2 executors, callback groups, and the events executor
- Navigation2 architecture and behavior tree customization
- `ros2_control` hardware interfaces and controller development
- `tf2` in depth: time travel, static transforms, and frame design
- micro-ROS and microcontroller integration
- SROS 2 keystores, governance, and permissions
- Real-time Linux, `ros2_tracing`, and latency analysis
- Simulation with Gazebo, Isaac Sim, and ROS 2 bridges
- Containerized deployment and CI/CD for ROS 2 fleets
- Migrating from ROS 1 to ROS 2 with `ros1_bridge`
## Node Design and Message Passing


### Overview

An Autonomous Mobile Robot (AMR) software stack is normally decomposed into many small, independently executing processes or threads called **nodes**. Each node encapsulates one responsibility (reading a LiDAR, estimating pose, planning a path, gating velocity commands), and nodes exchange data through a middleware using **message passing**. This decomposition is the core of the robotics **computation graph** model.

This reference uses ROS 2 (Robot Operating System 2) as the primary implementation vehicle because it is the most widely used AMR middleware and the basis of the Nav2 navigation stack. The design principles apply equally to other message-passing frameworks (LCM, YARP, MOOS-IvP, ZeroMQ-based systems, Zenoh-based systems). Behavior described here may vary by ROS 2 distribution, RMW (ROS Middleware) implementation, and operating system.

### Foundational Concepts

- **Node**: an executable unit of computation that owns publishers, subscribers, services, actions, timers, and parameters, and participates in the computation graph under a unique fully qualified name.
- **Message**: a typed, serializable data structure defined in an interface file (`.msg`, `.srv`, `.action`) and exchanged between nodes.
- **Topic**: a named, typed, many-to-many asynchronous channel used for publish/subscribe communication.
- **RMW / DDS**: ROS 2 delegates discovery, serialization, and transport to a middleware layer. Most RMW implementations are built on the Data Distribution Service (DDS) standard, which is a data-centric publish/subscribe protocol with configurable Quality of Service (QoS). The default RMW varies by distribution (commonly eProsima Fast DDS or Eclipse Cyclone DDS).
- **Executor**: the component that waits for events (messages, timers, service requests) and dispatches the matching callbacks to threads.

### Node Design Principles

**Key Points**

1. **Single responsibility.** A node should do one job with a clear input and output contract. A node that reads a sensor, filters it, and plans a path cannot be reused, tested, or restarted independently.
2. **Right granularity.** Too many tiny nodes increase serialization overhead, discovery traffic, and latency. Too few create monoliths with poor fault isolation. A common heuristic: split at boundaries where the *rate*, *failure mode*, *real-time criticality*, or *ownership* changes (for example, a 1 kHz motor loop versus a 1 Hz global planner).
3. **Loose coupling through interfaces.** Nodes depend on message types and topic names, never on each other's internals. Use remapping rather than hard-coded topic names.
4. **Explicit configuration.** Every tunable (thresholds, frames, topic names, timeouts) is a declared parameter with a default, not a compile-time constant.
5. **Fail-safe defaults.** If an input goes stale, a safety-relevant node should output the safe value (for example, zero velocity), not repeat the last command.
6. **Minimal hidden state.** Keep state in well-defined member variables, protect it under concurrent callbacks, and make it observable (publish diagnostics).
7. **Deterministic timing.** Prefer message timestamps (`header.stamp`) over wall-clock arrival time for sensor fusion. Use ROS time so simulation and bag replay work.
8. **Separation of algorithm and middleware.** Put pure logic in plain library classes with no ROS dependency, and keep the node as a thin adapter. This makes unit testing trivial.

### Reference AMR Node Graph

A typical AMR navigation graph consists of drivers, estimators, planners, controllers, and a safety layer.

```mermaid
flowchart LR
    LIDAR["lidar_driver"] -->|"/scan"| LOC["localization"]
    IMU["imu_driver"] -->|"/imu/data"| EKF["ekf_odometry"]
    WHEEL["wheel_odometry"] -->|"/wheel/odom"| EKF
    EKF -->|"/odom"| LOC
    LIDAR -->|"/scan"| COST["costmap_server"]
    LOC -->|"/tf map to odom"| COST
    COST -->|"/costmap"| PLAN["global_planner"]
    PLAN -->|"/plan"| CTRL["local_controller"]
    COST -->|"/local_costmap"| CTRL
    CTRL -->|"/cmd_vel_raw"| GATE["velocity_gate"]
    LIDAR -->|"/scan"| GATE
    GATE -->|"/cmd_vel"| BASE["motor_driver"]
    BASE --> WHEEL
```

The same publish/subscribe idea in its smallest form:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 275" width="700" height="275" font-family="sans-serif" font-size="13">
<text x="20" y="30" font-size="15" font-weight="bold">Publish/Subscribe Graph (svg_diagram)</text>
<rect x="20" y="95" width="120" height="50" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="80" y="125" text-anchor="middle">lidar_driver</text>
<line x1="140" y1="120" x2="170" y2="120" stroke="#333" marker-end="url(#arrow)" />
<ellipse cx="210" cy="120" rx="40" ry="20" fill="#fff4d6" stroke="#333" />
<text x="210" y="125" text-anchor="middle">/scan</text>
<line x1="250" y1="120" x2="280" y2="120" stroke="#333" marker-end="url(#arrow)" />
<rect x="280" y="95" width="120" height="50" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="340" y="125" text-anchor="middle">localizer</text>
<line x1="400" y1="120" x2="430" y2="120" stroke="#333" marker-end="url(#arrow)" />
<ellipse cx="470" cy="120" rx="40" ry="20" fill="#fff4d6" stroke="#333" />
<text x="470" y="125" text-anchor="middle">/pose</text>
<line x1="510" y1="120" x2="540" y2="120" stroke="#333" marker-end="url(#arrow)" />
<rect x="540" y="95" width="140" height="50" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="610" y="125" text-anchor="middle">global_planner</text>
<line x1="210" y1="140" x2="280" y2="205" stroke="#333" marker-end="url(#arrow)" />
<rect x="280" y="185" width="120" height="50" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="340" y="215" text-anchor="middle">costmap_server</text>
<text x="20" y="262" font-size="12" fill="#555">Rectangles = nodes, ellipses = topics, arrows = data flow direction</text>
</svg>

### Communication Primitives

ROS 2 offers four interaction styles. Choosing the right one is a central design decision.

| Primitive | Pattern | Coupling | Typical AMR use |
| --- | --- | --- | --- |
| **Topic** | Asynchronous many-to-many publish/subscribe | Loose, no delivery confirmation to publisher | Sensor streams, odometry, velocity commands, maps |
| **Service** | Synchronous-style request/response, one server | Tight in time, short-lived | Clear costmap, save map, set initial pose |
| **Action** | Long-running goal with feedback, result, and cancel | Tight in time, preemptable | Navigate to pose, dock, follow waypoints |
| **Parameter** | Per-node key/value configuration, runtime-changeable | Node-local | Speed limits, tolerances, frame names |

**Key Points**

- Use **topics** for continuous data and anything with multiple consumers.
- Use **services** only for quick operations. A service that blocks for seconds stalls its callback group and the caller.
- Use **actions** for anything that takes long enough that the caller needs progress, or needs to cancel. Actions are built on top of services (goal, cancel, result) and topics (feedback, status).
- Do not use parameters as a data channel. They are for configuration.

Action lifecycle from a client's perspective:

```mermaid
sequenceDiagram
    participant C as Action Client
    participant S as Action Server
    C->>S: SendGoal
    S-->>C: GoalAccepted
    loop while executing
        S-->>C: Feedback
    end
    S-->>C: Result
    Note over C,S: Client may send CancelGoal at any time before completion
```

### Message Design

Messages are the public API of a node. Design them deliberately.

**Standard interfaces first.** Reuse `sensor_msgs/LaserScan`, `sensor_msgs/Imu`, `nav_msgs/Odometry`, `geometry_msgs/Twist`, `geometry_msgs/PoseStamped`, and `nav_msgs/Path` wherever they fit. Standard types let existing tools (RViz, rosbag, Nav2) work without adapters.

**Headers.** Any message that represents a measurement or estimate at an instant should carry a `std_msgs/Header`:

- `stamp`: the time the data was *measured* (not the time it was published).
- `frame_id`: the coordinate frame the data is expressed in.

**Custom interfaces.** When a custom message is needed:



```
# msg/BatteryStatus.msg
std_msgs/Header header
float32 voltage_v
float32 current_a
float32 state_of_charge      # 0.0 to 1.0
uint8 charging_state
uint8 CHARGING_STATE_UNKNOWN=0
uint8 CHARGING_STATE_DISCHARGING=1
uint8 CHARGING_STATE_CHARGING=2
```

Design rules:

1. Encode units in field names or documentation, and use SI units.
2. Use constants for enumerations instead of magic numbers.
3. Prefer fixed-size types for real-time paths. Unbounded `string` and dynamic arrays cause allocation during (de)serialization.
4. Keep messages small and cohesive. Do not create one giant "RobotState" message that forces every consumer to receive everything.
5. Interface changes are breaking changes. Version by creating new types rather than silently changing fields (message type hashes differ between definitions, so mismatched types will not communicate).

### Quality of Service

QoS policies control how the middleware delivers messages. Publishers and subscribers must have **compatible** policies to connect.

| Policy | Options | Meaning |
| --- | --- | --- |
| **Reliability** | `RELIABLE`, `BEST_EFFORT` | Retransmit lost samples, or accept loss for lower latency |
| **Durability** | `VOLATILE`, `TRANSIENT_LOCAL` | Whether late-joining subscribers receive previously published samples |
| **History** | `KEEP_LAST(N)`, `KEEP_ALL` | How many samples are queued |
| **Depth** | integer | Queue size when using `KEEP_LAST` |
| **Deadline** | duration | Expected maximum period between samples |
| **Lifespan** | duration | Samples older than this are discarded |
| **Liveliness** | `AUTOMATIC`, `MANUAL_BY_TOPIC` plus lease duration | How a publisher proves it is alive |

**Compatibility rules (offered by publisher, requested by subscriber):**

| Publisher | Subscriber | Connects? |
| --- | --- | --- |
| RELIABLE | RELIABLE | Yes |
| RELIABLE | BEST_EFFORT | Yes |
| BEST_EFFORT | BEST_EFFORT | Yes |
| BEST_EFFORT | RELIABLE | **No** |
| VOLATILE | TRANSIENT_LOCAL | **No** |
| TRANSIENT_LOCAL | VOLATILE | Yes |

**Recommended profiles for AMRs:**

- **High-rate sensor streams** (`/scan`, camera, point clouds): `SensorDataQoS()` (best effort, small depth). A dropped scan is superseded by the next one, and retransmission would only add latency.
- **Commands and events** (`/cmd_vel`, mode changes): reliable, small depth.
- **Latched-style data** (static map, `/tf_static`, robot description): reliable plus `TRANSIENT_LOCAL`, so nodes starting later still receive the last sample.
- **Safety heartbeat**: reliable or best effort with a `Deadline` and `Liveliness` policy so a silent publisher triggers a callback.

A frequent cause of "no data" bugs is a QoS incompatibility. ROS 2 emits an incompatible-QoS event and warning, and `ros2 topic info -v` shows each endpoint's QoS.

### Transport, Discovery, and Serialization

1. **Discovery.** Nodes announce endpoints (publishers, subscribers) and match by topic name, type, and QoS. DDS discovery is peer-to-peer by default and uses multicast on a local network. On Wi-Fi or across subnets, multicast is often unreliable, so use a discovery server, unicast peer lists, or an alternative RMW. Isolate fleets and robots with `ROS_DOMAIN_ID` (and, in newer distributions, `ROS_AUTOMATIC_DISCOVERY_RANGE` and `ROS_STATIC_PEERS`).
2. **Serialization.** Messages are converted to a wire format (CDR in DDS-based RMWs) when they cross process boundaries. Cost scales with message size.
3. **Transport.** UDP for network communication, and optionally shared memory between processes on the same host (RMW dependent [Unverified for your RMW and version]).
4. **Intra-process communication.** When publisher and subscriber live in the same process (composed nodes), ROS 2 can pass a pointer instead of serializing, enabling zero-copy delivery for `std::unique_ptr` messages.

### Concurrency Model

Callbacks are executed by an **executor**. The choice determines thread safety and latency.

- **SingleThreadedExecutor**: one callback at a time. No data races between callbacks in one node, but a slow callback delays all others.
- **MultiThreadedExecutor**: callbacks run in parallel subject to **callback groups**.
- **Callback groups**:
  - `MutuallyExclusive`: callbacks in the group never run concurrently.
  - `Reentrant`: callbacks in the group may run concurrently, including several instances of the same callback.
- **Static/event-based executors** exist in newer distributions for lower overhead [behavior and availability vary by distribution].

**Deadlock warning.** Calling a service synchronously (`future.get()` or `spin_until_future_complete`) from inside a callback that shares a mutually exclusive group with the response handler will deadlock. Use asynchronous calls, or put the client in a separate callback group and run a multi-threaded executor.

**Example**

```cpp
// Separate groups so a slow planning timer does not block sensor intake
auto sensor_group = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
auto planning_group = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);

rclcpp::SubscriptionOptions sub_opts;
sub_opts.callback_group = sensor_group;

scan_sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
  "scan", rclcpp::SensorDataQoS(),
  [this](sensor_msgs::msg::LaserScan::ConstSharedPtr m) { on_scan(m); }, sub_opts);

plan_timer_ = create_wall_timer(std::chrono::milliseconds(200),
  [this]() { replan(); }, planning_group);

// In main():
rclcpp::executors::MultiThreadedExecutor exec(rclcpp::ExecutorOptions(), 4);
exec.add_node(node);
exec.spin();
```

Shared state accessed from more than one group still needs a mutex.

### Managed (Lifecycle) Nodes

A **managed node** exposes a deterministic state machine so a supervisor can bring up and tear down the system in order. The primary states are **Unconfigured**, **Inactive**, **Active**, and **Finalized**, with transitions `configure`, `activate`, `deactivate`, `cleanup`, and `shutdown`.

- `on_configure`: allocate resources, create publishers, timers, load parameters.
- `on_activate`: start producing output (lifecycle publishers only publish while Active).
- `on_deactivate`: stop output but keep resources.
- `on_cleanup`: release resources, return to Unconfigured.

Nav2 uses lifecycle nodes and a lifecycle manager so the costmaps, planners, and controllers start in a defined order, and a failed configure can be detected before the robot moves.

**Example**

```cpp
#include <chrono>
#include "rclcpp_lifecycle/lifecycle_node.hpp"
#include "sensor_msgs/msg/laser_scan.hpp"

using namespace std::chrono_literals;
using CallbackReturn =
  rclcpp_lifecycle::node_interfaces::LifecycleNodeInterface::CallbackReturn;

class LidarDriver : public rclcpp_lifecycle::LifecycleNode
{
public:
  LidarDriver() : rclcpp_lifecycle::LifecycleNode("lidar_driver") {}

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    pub_ = create_publisher<sensor_msgs::msg::LaserScan>("scan", rclcpp::SensorDataQoS());
    timer_ = create_wall_timer(100ms, [this]() { publish_scan(); });
    // open device handle here; return FAILURE if it cannot be opened
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override
  {
    pub_->on_activate();   // messages are dropped while inactive
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override
  {
    pub_->on_deactivate();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_cleanup(const rclcpp_lifecycle::State &) override
  {
    timer_.reset();
    pub_.reset();
    return CallbackReturn::SUCCESS;
  }

private:
  void publish_scan()
  {
    sensor_msgs::msg::LaserScan msg;
    msg.header.stamp = now();
    msg.header.frame_id = "laser_link";
    // fill from hardware ...
    pub_->publish(msg);
  }

  rclcpp_lifecycle::LifecyclePublisher<sensor_msgs::msg::LaserScan>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

Drive it from the command line with `ros2 lifecycle set /lidar_driver configure` and then `activate`.

### Timing, Latency, and Bandwidth

Message passing introduces delay and finite capacity. Quantify both when designing a node graph.

**End-to-end latency** of a pipeline with $n$ hops:

$$L_{e2e} = L_{sensor} + \sum_{i=1}^{n}\left(L_{ser,i} + L_{net,i} + L_{deser,i} + L_{queue,i} + L_{proc,i}\right)$$

**Data staleness** at a consumer at time $t_{now}$ for a message stamped $t_{stamp}$ is $\Delta = t_{now} - t_{stamp}$. Safety-critical nodes should compare $\Delta$ against a timeout and fall back to a safe action.

**Bandwidth** of a topic with message size $S$ bytes and rate $f$ Hz is $B = f \cdot S$.

For a $640 \times 480$ RGB image (`rgb8`, 3 bytes per pixel) at 30 Hz:

$$S = 640 \cdot 480 \cdot 3 = 921{,}600 \text{ bytes}, \qquad B = 30 \cdot 921{,}600 \approx 27.6 \text{ MB/s} \approx 221 \text{ Mbit/s}$$

This is why raw images should not cross a Wi-Fi link, and why compressed transports or in-process composition are used for vision pipelines.

**Queueing.** By Little's law, the average number of messages in a system is $L = \lambda W$, where $\lambda$ is the arrival rate and $W$ is the average time a message spends in the system. If a callback's service rate $\mu$ is lower than the arrival rate ($\lambda > \mu$), a `KEEP_LAST(N)` queue overflows and the oldest samples are discarded. The worst-case age of a queued sample is approximately $N/\mu$. For control and perception, a small depth keeps data fresh.

**Latency and stopping distance.** A robot moving at speed $v$ with end-to-end reaction latency $t_L$ and maximum deceleration $a$ travels

$$d_{stop} = v\,t_L + \frac{v^2}{2a}$$

before stopping. For $v = 1.0\ \text{m/s}$, $t_L = 0.15\ \text{s}$, $a = 1.0\ \text{m/s}^2$:

$$d_{stop} = 1.0 \cdot 0.15 + \frac{1.0^2}{2 \cdot 1.0} = 0.15 + 0.5 = 0.65\ \text{m}$$

The safety node's stop threshold must exceed this distance plus a margin.

**Time synchronization.** Fuse sensors by timestamp, not arrival order. Use `message_filters` with `ApproximateTimeSynchronizer` (or exact-time) and `tf2` lookups at the measurement stamp. All nodes should honor the `use_sim_time` parameter so simulation and log replay drive a common clock.

### Implementation Examples

#### C++ Safety Gate Node

A node that subscribes to raw velocity commands and a LiDAR scan and publishes a gated command. It fails safe when scan data is stale.

**Example**

```cpp
#include <algorithm>
#include <cmath>
#include <limits>
#include <memory>

#include "geometry_msgs/msg/twist.hpp"
#include "rclcpp/rclcpp.hpp"
#include "sensor_msgs/msg/laser_scan.hpp"

class VelocityGate : public rclcpp::Node
{
public:
  VelocityGate() : Node("velocity_gate")
  {
    stop_distance_ = declare_parameter<double>("stop_distance", 0.65);
    half_angle_ = declare_parameter<double>("half_angle", 0.35);   // rad
    scan_timeout_ = declare_parameter<double>("scan_timeout", 0.3); // s

    scan_sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
      "scan", rclcpp::SensorDataQoS(),
      [this](sensor_msgs::msg::LaserScan::ConstSharedPtr msg) { on_scan(*msg); });

    cmd_sub_ = create_subscription<geometry_msgs::msg::Twist>(
      "cmd_vel_raw", 10,
      [this](geometry_msgs::msg::Twist::ConstSharedPtr msg) { on_cmd(*msg); });

    cmd_pub_ = create_publisher<geometry_msgs::msg::Twist>("cmd_vel", 10);
  }

private:
  void on_scan(const sensor_msgs::msg::LaserScan & scan)
  {
    float min_r = std::numeric_limits<float>::infinity();
    for (size_t i = 0; i < scan.ranges.size(); ++i) {
      const double angle = scan.angle_min + static_cast<double>(i) * scan.angle_increment;
      if (std::abs(angle) > half_angle_) {
        continue;
      }
      const float r = scan.ranges[i];
      if (std::isfinite(r) && r >= scan.range_min && r <= scan.range_max) {
        min_r = std::min(min_r, r);
      }
    }
    front_min_ = min_r;
    last_scan_time_ = now();
    have_scan_ = true;
  }

  void on_cmd(const geometry_msgs::msg::Twist & cmd)
  {
    auto out = cmd;
    const bool stale =
      !have_scan_ || (now() - last_scan_time_).seconds() > scan_timeout_;
    if (stale || (cmd.linear.x > 0.0 && front_min_ < stop_distance_)) {
      out.linear.x = 0.0;   // inhibit forward motion
    }
    cmd_pub_->publish(out);
  }

  double stop_distance_, half_angle_, scan_timeout_;
  float front_min_{std::numeric_limits<float>::infinity()};
  bool have_scan_{false};
  rclcpp::Time last_scan_time_;
  rclcpp::Subscription<sensor_msgs::msg::LaserScan>::SharedPtr scan_sub_;
  rclcpp::Subscription<geometry_msgs::msg::Twist>::SharedPtr cmd_sub_;
  rclcpp::Publisher<geometry_msgs::msg::Twist>::SharedPtr cmd_pub_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<VelocityGate>());
  rclcpp::shutdown();
  return 0;
}
```

Both callbacks live in the default mutually exclusive group of a single-threaded executor, so the shared members need no mutex here. If a multi-threaded executor is used, guard `front_min_`, `last_scan_time_`, and `have_scan_`.

#### Python Speed Monitor with Custom QoS and Dynamic Parameters

**Example**

```python
import math

import rclpy
from rcl_interfaces.msg import SetParametersResult
from nav_msgs.msg import Odometry
from rclpy.node import Node
from rclpy.qos import (DurabilityPolicy, HistoryPolicy, QoSProfile,
                       ReliabilityPolicy)
from std_msgs.msg import Bool, Float32


class SpeedMonitor(Node):
    def __init__(self):
        super().__init__('speed_monitor')
        self.declare_parameter('max_speed', 1.0)

        qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=5,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.VOLATILE,
        )
        self.speed_pub = self.create_publisher(Float32, 'speed', 10)
        self.over_pub = self.create_publisher(Bool, 'overspeed', 10)
        self.create_subscription(Odometry, 'odom', self.on_odom, qos)
        self.add_on_set_parameters_callback(self.on_params)

    def on_params(self, params):
        for p in params:
            if p.name == 'max_speed' and p.value <= 0.0:
                return SetParametersResult(successful=False,
                                           reason='max_speed must be > 0')
        return SetParametersResult(successful=True)

    def on_odom(self, msg: Odometry):
        vx = msg.twist.twist.linear.x
        vy = msg.twist.twist.linear.y
        speed = math.hypot(vx, vy)
        self.speed_pub.publish(Float32(data=speed))
        limit = self.get_parameter('max_speed').value
        self.over_pub.publish(Bool(data=speed > limit))


def main():
    rclpy.init()
    node = SpeedMonitor()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
```

#### Launch File with Remapping, Parameters, and Composition

**Example**

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer, Node
from launch_ros.descriptions import ComposableNode


def generate_launch_description():
    gate = Node(
        package='amr_safety',
        executable='velocity_gate',
        name='velocity_gate',
        parameters=[{'stop_distance': 0.65, 'scan_timeout': 0.3,
                     'use_sim_time': False}],
        remappings=[('scan', '/front_lidar/scan'),
                    ('cmd_vel', '/base/cmd_vel')],
    )

    perception = ComposableNodeContainer(
        name='perception_container',
        namespace='',
        package='rclcpp_components',
        executable='component_container_mt',
        composable_node_descriptions=[
            ComposableNode(
                package='amr_perception',
                plugin='amr_perception::ScanFilter',
                name='scan_filter',
                extra_arguments=[{'use_intra_process_comms': True}],
            ),
            ComposableNode(
                package='amr_perception',
                plugin='amr_perception::Costmapper',
                name='costmapper',
                extra_arguments=[{'use_intra_process_comms': True}],
            ),
        ],
    )
    return LaunchDescription([gate, perception])
```

Composition loads several nodes into one process. With intra-process communication enabled, messages published as `std::unique_ptr` between composed nodes can avoid serialization and copying.

### Diagnostics and Testing

**Command-line introspection**

| Command | Purpose |
| --- | --- |
| `ros2 node list` / `ros2 node info /velocity_gate` | Inspect graph membership and endpoints |
| `ros2 topic list -t` | List topics with types |
| `ros2 topic info /scan -v` | Show endpoints and their QoS |
| `ros2 topic hz /scan` | Measure publish rate |
| `ros2 topic delay /scan` | Measure age of stamped messages |
| `ros2 topic bw /scan` | Measure bandwidth |
| `ros2 param list` / `ros2 param set` | Inspect and change parameters |
| `ros2 doctor --report` | Check configuration and network setup |
| `ros2 run rqt_graph rqt_graph` | Visualize the computation graph |
| `ros2 bag record -a` / `ros2 bag play` | Record and replay for offline debugging |

**Output** (illustrative)



```
average rate: 10.012
  min: 0.099s max: 0.101s std dev: 0.00069s window: 11
```

A tight standard deviation indicates a steady sensor driver. Large jitter points to scheduling contention, network loss, or an overloaded executor.

**Testing strategy**

1. **Unit tests** on pure algorithm classes with no middleware dependency.
2. **Node-level tests** with `launch_testing`: launch the node, publish synthetic messages, assert on outputs (for example, that `linear.x` becomes 0 when a scan reports an obstacle at 0.3 m, and when no scan arrives for longer than the timeout).
3. **Simulation integration tests** with `use_sim_time` in a simulator such as Gazebo.
4. **Replay tests** using recorded bags to reproduce field failures deterministically.
5. **Fault injection**: kill nodes, drop topics, add latency, and confirm the robot degrades safely.

### Common Pitfalls

1. **QoS mismatch** causing silent non-delivery (best-effort publisher with reliable subscriber).
2. **Using wall time instead of ROS time**, which breaks simulation and bag replay.
3. **Blocking inside callbacks** (long computation, synchronous service calls), which starves other callbacks and can deadlock.
4. **Deep queues on real-time streams**, which hide overload by delivering stale data.
5. **Publishing the receive time in `header.stamp`** instead of the measurement time, which corrupts fusion and TF lookups.
6. **Hard-coded topic names and frames**, which prevent reuse and multi-robot namespacing.
7. **Multicast discovery over Wi-Fi**, which causes missing nodes and discovery storms. Configure unicast peers or a discovery server.
8. **Unbounded fields in high-rate messages**, which introduce allocation jitter.
9. **Forgetting fail-safe behavior** for stale or missing inputs in safety-relevant nodes.
10. **Overusing services for streaming data**, which couples nodes and prevents multiple consumers.

### Security

ROS 2 supports secured communication through SROS2, which provides authentication, encryption, and access control for nodes and topics using DDS Security. Enable it for fleets on shared networks, and restrict each node's permissions to the topics it actually needs. Configuration details vary by RMW and distribution.

**Key Points**

- A node is a single-responsibility unit whose public contract is its topics, services, actions, and parameters.
- Choose topics for streams, services for short requests, actions for long-running preemptable tasks, and parameters for configuration.
- Message design determines interoperability: reuse standard types, always stamp measurements, use SI units, and treat interface changes as breaking.
- QoS must be chosen per data class and must be compatible between endpoints. Sensor data is typically best effort, commands reliable, and static data transient local.
- Executors and callback groups control concurrency. Avoid blocking callbacks and synchronous calls that can deadlock.
- Lifecycle nodes give deterministic startup and shutdown ordering.
- Latency, staleness, and bandwidth can be estimated analytically and must be budgeted against safety requirements such as stopping distance.
- Composition with intra-process communication reduces overhead for high-bandwidth pipelines.

**Conclusion**

A robust AMR software architecture depends on well-scoped nodes that communicate through carefully designed, correctly configured message channels. Decisions about granularity, interface type, QoS, threading, and lifecycle directly determine latency, fault isolation, testability, and ultimately safety. Verify timing and delivery behavior empirically on the target hardware, since results depend on the RMW, network, and platform.

**Related Topics**

- Behavior trees and finite state machines for task orchestration
- TF2 and coordinate frame management
- Nav2 architecture (planner, controller, behavior, and lifecycle servers)
- Sensor fusion and time synchronization with message_filters
- Real-time executors and scheduling on Linux (PREEMPT_RT, CPU pinning)
- DDS tuning, discovery servers, and alternative RMW implementations (Zenoh)
- Multi-robot namespacing and fleet communication
- Diagnostics aggregation and health monitoring
- SROS2 security policies
- Data recording, replay, and log analysis with rosbag2
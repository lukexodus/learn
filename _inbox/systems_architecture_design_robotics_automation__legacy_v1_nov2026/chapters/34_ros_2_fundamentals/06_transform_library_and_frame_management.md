## Transform Library and Frame Management


### Overview

A robot is a collection of rigid bodies (base, wheels, arm links, sensors) that move relative to each other and to the world. Every sensor measurement and every command is expressed in some **coordinate frame**. Fusing a lidar scan with an odometry estimate, or commanding a gripper to a pose seen by a camera, requires converting data between frames.

**TF2** is the ROS 2 transform library. It maintains a time-varying tree of coordinate frames, buffers the history of transforms, and answers queries such as "where was frame `camera_link` relative to `map` at time $t$?". TF2 replaces the original `tf` library of ROS 1 and is the only transform library in ROS 2.

A **transform** here is a rigid-body transform (rotation plus translation) between a **parent frame** and a **child frame**. Transforms are published on two topics:

- `/tf`: dynamic transforms that change over time (odometry, joint-driven links).
- `/tf_static`: transforms that never change (fixed sensor mounts). This topic uses a transient-local (latched-like) QoS so late joiners still receive the data.

**Key Points**

- Frames form a **tree** (a directed acyclic graph with one parent per frame), not a general graph.
- TF2 buffers transforms over a time window (10 seconds by default) and interpolates between samples.
- Conventions for names and axes are defined by REP 103 (units and coordinate conventions), REP 105 (mobile-base frames), and REP 120 (humanoid frames).
- A transform's **timestamp** matters as much as its values; most TF errors are timing errors.

### Mathematical Foundations

#### Rigid-Body Transforms

A 3D rigid-body transform from frame $B$ to frame $A$ consists of a rotation $R \in SO(3)$ and a translation $\mathbf{t} \in \mathbb{R}^3$. A point $\mathbf{p}_B$ expressed in $B$ maps to frame $A$ as:

$$\mathbf{p}_A = R_{AB}\,\mathbf{p}_B + \mathbf{t}_{AB}$$

where $\mathbf{t}_{AB}$ is the position of the origin of $B$ expressed in $A$. In homogeneous coordinates this is one matrix multiplication:

$$\begin{bmatrix}\mathbf{p}_A \\ 1\end{bmatrix} = T_{AB}\begin{bmatrix}\mathbf{p}_B \\ 1\end{bmatrix},\qquad T_{AB} = \begin{bmatrix} R_{AB} & \mathbf{t}_{AB} \\ \mathbf{0}^\top & 1\end{bmatrix}$$

#### Composition and Inversion

Chaining transforms along a path in the tree is matrix multiplication. For a path $A \to B \to C$:

$$T_{AC} = T_{AB}\,T_{BC}$$

The inverse (needed to traverse an edge from child to parent) has a closed form that avoids a general matrix inverse:

$$T_{AB}^{-1} = T_{BA} = \begin{bmatrix} R_{AB}^\top & -R_{AB}^\top\,\mathbf{t}_{AB} \\ \mathbf{0}^\top & 1\end{bmatrix}$$

Matrix multiplication is **not commutative**, so the order of composition matters. TF2 performs the chain automatically when you look up a transform between two frames that share a common ancestor.

#### Rotation Representations

TF2 and ROS messages store rotations as **unit quaternions** $q = (x, y, z, w)$ (ROS ordering, with the scalar part last). Quaternions avoid gimbal lock and interpolate cleanly. They must be normalized:

$$\lVert q \rVert = \sqrt{x^2 + y^2 + z^2 + w^2} = 1$$

A quaternion of all zeros (the default-constructed value in many message types) is invalid and causes TF2 to reject the transform. Use $(0, 0, 0, 1)$ for identity.

Roll-pitch-yaw (fixed-axis $X$, $Y$, $Z$ rotations) is convenient for human input but should be converted to a quaternion before publishing. For a pure yaw rotation $\psi$ about $Z$:

$$q = \left(0,\; 0,\; \sin\tfrac{\psi}{2},\; \cos\tfrac{\psi}{2}\right)$$

#### Interpolation

When a query timestamp falls between two buffered samples, TF2 interpolates linearly for translation and uses spherical linear interpolation (**slerp**) for rotation:

$$\mathbf{t}(\alpha) = (1-\alpha)\,\mathbf{t}_0 + \alpha\,\mathbf{t}_1,\qquad q(\alpha) = \mathrm{slerp}(q_0, q_1, \alpha),\quad \alpha = \frac{t - t_0}{t_1 - t_0}$$

TF2 does **not extrapolate** into the future. A query for a time newer than the latest sample fails with an extrapolation exception (or a limited extrapolation into the past, depending on the case).

### The Frame Tree

#### Standard Mobile-Robot Frames (REP 105)

```mermaid
flowchart TD
    map["map (global, discontinuous)"] --> odom["odom (continuous, drifts)"]
    odom --> base_footprint["base_footprint (2D projection)"]
    base_footprint --> base_link["base_link (robot body)"]
    base_link --> laser["laser_link (lidar)"]
    base_link --> imu["imu_link (IMU)"]
    base_link --> camera["camera_link"]
    camera --> camera_optical["camera_optical_frame"]
    base_link --> arm_base["arm_base_link"]
    arm_base --> arm_link1["arm_link_1"]
    arm_link1 --> arm_link2["arm_link_2"]
    arm_link2 --> gripper["gripper_tcp"]
```

| Frame | Purpose | Characteristics |
| --- | --- | --- |
| `earth` | Global reference for multi-map systems | Optional; used for GPS-scale systems |
| `map` | Fixed world frame | Globally consistent but may **jump** when localization corrects drift |
| `odom` | Fixed frame from dead reckoning | **Continuous** (no jumps) but drifts over time |
| `base_link` | Rigidly attached to the robot body | Origin conventionally at the center of rotation or body center |
| `base_footprint` | Optional ground projection of `base_link` | Common in Nav2 and mobile-base URDFs |

**Guidelines from REP 105**

- The tree runs `map → odom → base_link`. Each frame has exactly one parent.
- `odom → base_link` is published by the odometry source (wheel encoders, visual or lidar odometry, EKF).
- `map → odom` is published by the **localization** component (for example AMCL or SLAM). It publishes the *correction*, not `map → base_link` directly, so `odom → base_link` stays continuous.
- Use `odom` for short-term local control (smooth, no jumps) and `map` for long-term global goals.

```mermaid
sequenceDiagram
    participant Odom as Odometry node
    participant Loc as Localization (AMCL/SLAM)
    participant TF as /tf
    participant Nav as Navigation / Controller
    Odom->>TF: odom to base_link (high rate, continuous)
    Loc->>TF: map to odom (correction, lower rate)
    Nav->>TF: lookup map to base_link
    TF-->>Nav: T_map_odom composed with T_odom_base
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="sans-serif" font-size="12">
<title>Frame Tree and Transform Chaining (svg_diagram)</title>
<rect x="0" y="0" width="700" height="330" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14">Frame Tree and Transform Chaining (svg_diagram)</text>
<rect x="40" y="130" width="90" height="40" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="155" text-anchor="middle">map</text>
<rect x="190" y="130" width="90" height="40" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="235" y="155" text-anchor="middle">odom</text>
<rect x="340" y="130" width="100" height="40" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="390" y="155" text-anchor="middle">base_link</text>
<rect x="510" y="60" width="110" height="40" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="565" y="85" text-anchor="middle">laser_link</text>
<rect x="510" y="200" width="110" height="40" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="565" y="225" text-anchor="middle">camera_link</text>
<line x1="130" y1="150" x2="188" y2="150" stroke="#374151" stroke-width="1.5" marker-end="url(#tfarrow)" />
<line x1="280" y1="150" x2="338" y2="150" stroke="#374151" stroke-width="1.5" marker-end="url(#tfarrow)" />
<line x1="440" y1="140" x2="508" y2="90" stroke="#374151" stroke-width="1.5" marker-end="url(#tfarrow)" />
<line x1="440" y1="160" x2="508" y2="215" stroke="#374151" stroke-width="1.5" marker-end="url(#tfarrow)" />

<text x="159" y="122" text-anchor="middle" font-size="10">T_map_odom</text>

<text x="159" y="108" text-anchor="middle" font-size="10">(localization)</text>

<text x="309" y="122" text-anchor="middle" font-size="10">T_odom_base</text>

<text x="309" y="108" text-anchor="middle" font-size="10">(odometry)</text>

<text x="490" y="105" text-anchor="middle" font-size="10">static</text>

<text x="490" y="205" text-anchor="middle" font-size="10">static</text>

<text x="350" y="285" text-anchor="middle" font-size="11">T_map_laser = T_map_odom · T_odom_base · T_base_laser (composed by TF2 on lookup)</text>

</svg>

#### Axis Conventions (REP 103)

- Body frames: $x$ forward, $y$ left, $z$ up.
- Units: meters, radians, seconds.
- **Optical frames** (camera): $z$ forward (along the optical axis), $x$ right, $y$ down. This differs from the body convention, so a camera typically has two frames, `camera_link` (body-style) and `camera_optical_frame` (optical), related by a fixed rotation.

### TF2 Architecture

```mermaid
flowchart LR
    subgraph Broadcasters
        B1["TransformBroadcaster (dynamic)"]
        B2["StaticTransformBroadcaster"]
        B3["robot_state_publisher (URDF)"]
    end
    B1 --> T1["/tf topic"]
    B2 --> T2["/tf_static topic (transient local)"]
    B3 --> T1
    B3 --> T2
    T1 --> L["TransformListener"]
    T2 --> L
    L --> BUF["tf2_ros::Buffer (time-indexed history)"]
    BUF --> Q["lookupTransform / canTransform / transform"]
    Q --> APP["Application nodes"]
```

| Component | Role |
| --- | --- |
| `TransformBroadcaster` | Publishes dynamic transforms on `/tf` |
| `StaticTransformBroadcaster` | Publishes fixed transforms on `/tf_static` |
| `Buffer` | Stores transform history per frame pair and answers queries |
| `TransformListener` | Subscribes to `/tf` and `/tf_static` and fills the `Buffer` |
| `tf2_ros::MessageFilter` | Delays message processing until the needed transform is available |
| `tf2_geometry_msgs`, `tf2_sensor_msgs` | Type-specific `doTransform` implementations |
| `robot_state_publisher` | Publishes link transforms derived from a URDF and joint states |

The transform message type is `geometry_msgs/msg/TransformStamped`, which contains a `Header` (timestamp and **parent** frame as `frame_id`), a `child_frame_id`, and a `Transform` (translation and rotation).

### Publishing Transforms

#### Dynamic Broadcaster (Python)

**Example** (publish `odom → base_link` from a simple odometry estimate)

```python
import math

import rclpy
from rclpy.node import Node
from geometry_msgs.msg import TransformStamped
from tf2_ros import TransformBroadcaster


def yaw_to_quaternion(yaw: float):
    return (0.0, 0.0, math.sin(yaw / 2.0), math.cos(yaw / 2.0))


class OdomBroadcaster(Node):
    def __init__(self):
        super().__init__("odom_broadcaster")
        self.broadcaster = TransformBroadcaster(self)
        self.x, self.y, self.yaw = 0.0, 0.0, 0.0
        self.create_timer(0.02, self.tick)  # 50 Hz

    def tick(self):
        # replace with real odometry integration
        self.x += 0.001
        self.yaw += 0.0005

        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = "odom"          # parent
        t.child_frame_id = "base_link"      # child
        t.transform.translation.x = self.x
        t.transform.translation.y = self.y
        t.transform.translation.z = 0.0
        qx, qy, qz, qw = yaw_to_quaternion(self.yaw)
        t.transform.rotation.x = qx
        t.transform.rotation.y = qy
        t.transform.rotation.z = qz
        t.transform.rotation.w = qw
        self.broadcaster.sendTransform(t)


def main():
    rclpy.init()
    node = OdomBroadcaster()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

#### Dynamic Broadcaster (C++)

```cpp
#include <chrono>
#include <cmath>
#include <memory>

#include <geometry_msgs/msg/transform_stamped.hpp>
#include <rclcpp/rclcpp.hpp>
#include <tf2/LinearMath/Quaternion.h>
#include <tf2_geometry_msgs/tf2_geometry_msgs.hpp>
#include <tf2_ros/transform_broadcaster.h>

using namespace std::chrono_literals;

class OdomBroadcaster : public rclcpp::Node {
public:
  OdomBroadcaster() : Node("odom_broadcaster") {
    broadcaster_ = std::make_unique<tf2_ros::TransformBroadcaster>(*this);
    timer_ = create_wall_timer(20ms, [this]() {
      x_ += 0.001;
      yaw_ += 0.0005;

      geometry_msgs::msg::TransformStamped t;
      t.header.stamp = now();
      t.header.frame_id = "odom";
      t.child_frame_id = "base_link";
      t.transform.translation.x = x_;
      t.transform.translation.y = 0.0;
      t.transform.translation.z = 0.0;

      tf2::Quaternion q;
      q.setRPY(0.0, 0.0, yaw_);
      t.transform.rotation.x = q.x();
      t.transform.rotation.y = q.y();
      t.transform.rotation.z = q.z();
      t.transform.rotation.w = q.w();

      broadcaster_->sendTransform(t);
    });
  }

private:
  std::unique_ptr<tf2_ros::TransformBroadcaster> broadcaster_;
  rclcpp::TimerBase::SharedPtr timer_;
  double x_{0.0}, yaw_{0.0};
};

int main(int argc, char ** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<OdomBroadcaster>());
  rclcpp::shutdown();
  return 0;
}
```

The `tf2_geometry_msgs` header name (`.hpp` versus `.h`) differs between distributions, so adjust the include to the installed version.

#### Static Transforms

Fixed sensor mounts should use the static broadcaster. Static transforms are published once, latched through transient-local QoS, and do not consume bandwidth afterward.

**Command line**

```bash
# translation x y z, then yaw pitch roll (radians), parent, child
ros2 run tf2_ros static_transform_publisher \
  --x 0.20 --y 0.0 --z 0.15 --yaw 0.0 --pitch 0.0 --roll 0.0 \
  --frame-id base_link --child-frame-id laser_link
```

The older positional form (`x y z yaw pitch roll parent child`) still exists in some distributions but is deprecated in newer ones. Prefer the named-argument form.

**Example** (Python)

```python
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import TransformStamped
from tf2_ros.static_transform_broadcaster import StaticTransformBroadcaster


class SensorMounts(Node):
    def __init__(self):
        super().__init__("sensor_mounts")
        self.static_broadcaster = StaticTransformBroadcaster(self)

        laser = TransformStamped()
        laser.header.stamp = self.get_clock().now().to_msg()
        laser.header.frame_id = "base_link"
        laser.child_frame_id = "laser_link"
        laser.transform.translation.x = 0.20
        laser.transform.translation.z = 0.15
        laser.transform.rotation.w = 1.0      # identity rotation

        # sendTransform accepts a list, so related statics go out together
        self.static_broadcaster.sendTransform([laser])
```

**Key Points**

- Publish all static transforms **together** from one broadcaster when possible. Multiple static publishers in one process share a single latched message set, but separate processes can overwrite each other's data on a given topic depending on implementation and QoS. [Inference: behavior varies by distribution; verify with `ros2 topic echo /tf_static --qos-durability transient_local`.]
- Never publish a fixed mount on `/tf` at high rate. It wastes bandwidth and risks timestamp issues.

#### URDF and `robot_state_publisher`

For robots described by a URDF (Unified Robot Description Format, an XML kinematic tree), `robot_state_publisher` is the standard source of link transforms. It takes the URDF through the `robot_description` parameter and subscribes to `/joint_states` (`sensor_msgs/msg/JointState`).

- **Fixed joints** become `/tf_static` transforms.
- **Movable joints** (revolute, prismatic, continuous) become `/tf` transforms computed from the latest joint positions.

```xml
<robot name="mobile_manipulator">
  <link name="base_link"/>
  <link name="laser_link"/>
  <link name="arm_base_link"/>
  <link name="arm_link_1"/>

  <joint name="laser_joint" type="fixed">
    <parent link="base_link"/>
    <child link="laser_link"/>
    <origin xyz="0.20 0 0.15" rpy="0 0 0"/>
  </joint>

  <joint name="arm_mount" type="fixed">
    <parent link="base_link"/>
    <child link="arm_base_link"/>
    <origin xyz="0.0 0 0.30" rpy="0 0 0"/>
  </joint>

  <joint name="arm_joint_1" type="revolute">
    <parent link="arm_base_link"/>
    <child link="arm_link_1"/>
    <origin xyz="0 0 0.10" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-3.14" upper="3.14" effort="10.0" velocity="1.0"/>
  </joint>
</robot>
```

**Launch**

```python
from launch import LaunchDescription
from launch.substitutions import Command, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    urdf = PathJoinSubstitution([FindPackageShare("my_robot_description"), "urdf", "robot.urdf.xacro"])
    robot_description = ParameterValue(Command(["xacro ", urdf]), value_type=str)

    return LaunchDescription([
        Node(
            package="robot_state_publisher",
            executable="robot_state_publisher",
            parameters=[{"robot_description": robot_description,
                         "use_sim_time": False}],
        ),
    ])
```

For fixed-only URDFs with no joint publisher, no `/joint_states` messages are needed. For movable joints, a joint state publisher (hardware driver, `ros2_control` joint state broadcaster, or `joint_state_publisher` for testing) must provide values. Joints without published states are not transformed until data arrives.

### Looking Up Transforms

#### Buffer and Listener

A `Buffer` and `TransformListener` pair must be created and **kept alive** for the lifetime of the node. The listener subscribes in the background, so it must be spinning through the node's executor.

**Example** (Python)

```python
import rclpy
from rclpy.duration import Duration
from rclpy.node import Node
from rclpy.time import Time
from tf2_ros import Buffer, TransformListener
from tf2_ros import LookupException, ConnectivityException, ExtrapolationException


class PoseReporter(Node):
    def __init__(self):
        super().__init__("pose_reporter")
        self.tf_buffer = Buffer()                          # default cache: 10 s
        self.tf_listener = TransformListener(self.tf_buffer, self)
        self.create_timer(0.5, self.report)

    def report(self):
        try:
            # Time() means "latest available transform"
            t = self.tf_buffer.lookup_transform(
                "map", "base_link", Time(), timeout=Duration(seconds=0.1))
        except (LookupException, ConnectivityException, ExtrapolationException) as e:
            self.get_logger().warning(f"TF unavailable: {e}")
            return
        p = t.transform.translation
        self.get_logger().info(f"base_link in map: x={p.x:.2f} y={p.y:.2f} z={p.z:.2f}")
```

#### Lookup Semantics

`lookup_transform(target_frame, source_frame, time)` returns the transform that **maps data from `source_frame` into `target_frame`**. Equivalently, it gives the pose of `source_frame` expressed in `target_frame`. Direction errors are one of the most common TF mistakes, so state the convention in comments.

| Time argument | Meaning |
| --- | --- |
| `Time()` (zero) | The latest transform available for the whole chain |
| A specific stamp | The interpolated transform at that time (must lie in the buffered range) |
| `now()` | Usually fails because the latest data is slightly older than `now()` (extrapolation error) |

#### Time Travel: Advanced Lookups

`lookup_transform_full` allows different timestamps for source and target, with a **fixed frame** that is assumed stationary between them. This answers questions such as "where was the object I saw 200 ms ago, relative to where the robot is now?":

```python
t = self.tf_buffer.lookup_transform_full(
    target_frame="base_link", target_time=Time(),            # robot now
    source_frame="camera_link", source_time=image_stamp,     # camera at image time
    fixed_frame="odom",                                      # stationary reference
    timeout=Duration(seconds=0.1))
```

The `fixed_frame` must not be moving between the two times (typically `odom` or `map`).

#### Waiting for Availability

| Method | Behavior |
| --- | --- |
| `can_transform(target, source, time)` | Non-blocking check (returns `bool`) |
| `lookup_transform(..., timeout=...)` | Blocks up to the timeout while waiting |
| `wait_for_transform_async(...)` | Returns a future, so no blocking inside callbacks |
| `tf2_ros::MessageFilter` | Buffers incoming messages until their transform is available |

In `rclpy`, a blocking `lookup_transform` with a timeout inside a callback of a single-threaded executor can block the very thread that must deliver `/tf` messages. Use a separate callback group with a multi-threaded executor, or the asynchronous API, to avoid this deadlock-like behavior. Details vary by `rclpy` version.

#### C++ Lookup

```cpp
#include <memory>
#include <rclcpp/rclcpp.hpp>
#include <tf2/exceptions.h>
#include <tf2_ros/buffer.h>
#include <tf2_ros/transform_listener.h>
#include <geometry_msgs/msg/transform_stamped.hpp>

class PoseReporter : public rclcpp::Node {
public:
  PoseReporter() : Node("pose_reporter") {
    tf_buffer_ = std::make_unique<tf2_ros::Buffer>(get_clock());
    tf_listener_ = std::make_shared<tf2_ros::TransformListener>(*tf_buffer_);
    timer_ = create_wall_timer(std::chrono::milliseconds(500), [this]() {
      try {
        auto t = tf_buffer_->lookupTransform(
          "map", "base_link", tf2::TimePointZero);        // latest
        RCLCPP_INFO(get_logger(), "x=%.2f y=%.2f",
                    t.transform.translation.x, t.transform.translation.y);
      } catch (const tf2::TransformException & ex) {
        RCLCPP_WARN(get_logger(), "TF unavailable: %s", ex.what());
      }
    });
  }

private:
  std::unique_ptr<tf2_ros::Buffer> tf_buffer_;
  std::shared_ptr<tf2_ros::TransformListener> tf_listener_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

### Transforming Data

Looking up a transform and applying it by hand is error-prone. TF2 provides `transform()` (Python) and `Buffer::transform` (C++) for supported message types, which look up the appropriate transform using the message's own header.

**Example** (transform a `PoseStamped` into `map`)

```python
from geometry_msgs.msg import PoseStamped
import tf2_geometry_msgs  # registers PoseStamped and related types with tf2

def to_map(self, pose_in_camera: PoseStamped) -> PoseStamped:
    # uses pose_in_camera.header.frame_id and .stamp as the source frame and time
    return self.tf_buffer.transform(
        pose_in_camera, "map", timeout=Duration(seconds=0.2))
```

The following types are supported when the corresponding `tf2_*` package is imported or included:

| Package | Types |
| --- | --- |
| `tf2_geometry_msgs` | `PointStamped`, `PoseStamped`, `PoseWithCovarianceStamped`, `Vector3Stamped`, `QuaternionStamped`, `TransformStamped`, `WrenchStamped` and others |
| `tf2_sensor_msgs` | `PointCloud2` (`do_transform_cloud`) |
| `tf2_eigen`, `tf2_kdl` | Conversions to Eigen and KDL types |

#### Points Versus Vectors

Points and free vectors transform differently. A point is rotated **and** translated. A direction vector (velocity, force, normal) is only **rotated**, since translation does not affect a direction. Use `PointStamped` for positions and `Vector3Stamped` for directions, and do not store a velocity in a `Point`.

#### Message Filters

When subscribing to sensor data stamped in some frame and needing it in another, the transform might not have arrived yet. `tf2_ros::MessageFilter` queues messages until the transform is available:

```cpp
#include <message_filters/subscriber.h>
#include <tf2_ros/message_filter.h>
#include <sensor_msgs/msg/laser_scan.hpp>

// members:
// message_filters::Subscriber<sensor_msgs::msg::LaserScan> scan_sub_;
// std::shared_ptr<tf2_ros::MessageFilter<sensor_msgs::msg::LaserScan>> filter_;

scan_sub_.subscribe(this, "scan");
filter_ = std::make_shared<tf2_ros::MessageFilter<sensor_msgs::msg::LaserScan>>(
  scan_sub_, *tf_buffer_, "base_link", 10,
  get_node_logging_interface(), get_node_clock_interface());
filter_->registerCallback(
  [this](const sensor_msgs::msg::LaserScan::ConstSharedPtr & scan) {
    // transform to "base_link" is guaranteed available for scan->header.stamp
  });
```

The constructor signature varies between distributions. Check the `tf2_ros` documentation for the installed release.

### Timing and Clocks

#### Timestamps

Every transform carries a timestamp that should reflect **when the pose was valid**, not when the message was sent. For sensor-derived transforms, use the measurement time (for example the encoder reading time).

Consequences:

- A sensor message stamped at time $t_s$ can be transformed only if the transform chain is available at $t_s$ (within the buffer window).
- If transforms arrive with latency, lookups at $t_s$ may fail with `ExtrapolationException` until newer transform samples arrive. A timeout in the lookup (or a message filter) gives the transform time to arrive.
- Clock mismatches between machines produce errors such as "extrapolation into the future" or "extrapolation into the past". Synchronize clocks (NTP or PTP) in multi-computer systems.

#### Simulated Time

In simulation or bag replay, nodes should use the simulation clock published on `/clock`. Set `use_sim_time:=true` on **every** node that uses TF (including `robot_state_publisher`, listeners, and the broadcasters). Mixed wall-time and sim-time nodes cause continuous extrapolation errors.

```bash
ros2 bag play my_bag --clock
ros2 run my_pkg my_node --ros-args -p use_sim_time:=true
```

#### Buffer Duration

The default `Buffer` cache is 10 seconds. Increase it (`Buffer(cache_time=Duration(seconds=30))` in Python) if consumers need lookups far in the past. A longer cache uses more memory in proportion to frame count and publish rate.

### Exceptions and Their Meaning

| Exception | Typical cause | Typical remedy |
| --- | --- | --- |
| `LookupException` | Frame does not exist in the buffer (never published, typo, wrong name) | Verify frame names with `view_frames`; check broadcaster is running |
| `ConnectivityException` | Frames exist but are in **disconnected trees** (no common ancestor) | Add the missing link transform |
| `ExtrapolationException` | Requested time is outside the buffered range | Use `Time()` for latest, add a timeout, check clock sync and `use_sim_time` |
| `InvalidArgumentException` | Invalid input such as non-normalized quaternion or empty frame id | Normalize quaternion; set frame ids |
| `TimeoutException` | `lookup_transform` waited too long | Increase timeout or investigate publisher rate |

### Command-Line and GUI Tools

```bash
# Print a continuously updated transform (parent first, then child)
ros2 run tf2_ros tf2_echo map base_link

# Write the current frame tree to frames_<timestamp>.pdf and .gv
ros2 run tf2_tools view_frames

# Monitor publish rates and delays for all frames
ros2 run tf2_ros tf2_monitor

# Inspect the raw topics
ros2 topic echo /tf
ros2 topic echo /tf_static --qos-durability transient_local --qos-reliability reliable
ros2 topic hz /tf

# Visualize in RViz2: add "TF" display, set Fixed Frame to map or odom
ros2 run rviz2 rviz2
```

**Output** (illustrative; formatting varies by distribution)



```
$ ros2 run tf2_ros tf2_echo odom base_link
At time 1718040000.123456789
- Translation: [1.250, 0.340, 0.000]
- Rotation: in Quaternion (xyzw) [0.000, 0.000, 0.087, 0.996]
- Rotation: in RPY (radian) [0.000, 0.000, 0.174]
- Rotation: in RPY (degree) [0.000, 0.000, 9.969]
- Matrix:
  0.985 -0.174  0.000  1.250
  0.174  0.985  0.000  0.340
  0.000  0.000  1.000  0.000
  0.000  0.000  0.000  1.000
```

`view_frames` produces a graph that shows each frame, its parent, publisher node, average rate, and buffer length. It is the first tool to use when a transform lookup fails.

### Common Frame-Management Design Rules

#### Tree Structure

- Each frame has **exactly one parent**. Two broadcasters publishing different parents for the same child causes the tree to flip between parents and is an error. TF2 warns about "TF_REPEATED_DATA" or about multiple authorities depending on the condition.
- The tree must be **connected** for any pair of frames you want to relate.
- Avoid cycles. A cycle makes the structure invalid.
- Do not publish `map → base_link` and `map → odom` and `odom → base_link` together. The third would give `base_link` two parents. The standard pattern is `map → odom → base_link`, where localization publishes only `map → odom`.

#### Naming

- Use lowercase with underscores (`base_link`, `camera_optical_frame`).
- ROS 2 does not allow a leading slash in frame ids. A frame id like `/base_link` is invalid in TF2.
- For multi-robot systems, prefix frames with the robot identifier (`robot1/base_link`, `robot1/odom`) so trees do not collide, or run each robot in its own namespace with remapped `/tf` and `/tf_static` topics, using a relay or aggregator for global views.

```mermaid
flowchart TD
    world["world / map (shared)"] --> r1odom["robot1/odom"]
    world --> r2odom["robot2/odom"]
    r1odom --> r1base["robot1/base_link"]
    r2odom --> r2base["robot2/base_link"]
    r1base --> r1laser["robot1/laser_link"]
    r2base --> r2laser["robot2/laser_link"]
```

#### Publication Rates

| Transform kind | Typical rate |
| --- | --- |
| Static mounts | Once (latched) |
| Odometry `odom → base_link` | 20 to 100 Hz |
| Localization `map → odom` | 5 to 20 Hz (or at scan-match rate) |
| Joint-driven arm links | Rate of `/joint_states` |

[Inference: rates are typical values, not requirements. Choose according to controller bandwidth and sensor timing.]

Because `map → odom` is a correction, localization nodes commonly publish it with a **future-dated** timestamp (a small offset such as 0.1 seconds) so consumers that look up the latest transform do not hit extrapolation errors at the leading edge. This is a convention used by some stacks and should be documented where used.

#### Sensor Fusion Layout

A typical stack separates responsibilities:

| Component | Publishes | Consumes |
| --- | --- | --- |
| Wheel odometry driver | Odometry topic (optionally `odom → base_link`) | Encoders |
| EKF (for example `robot_localization`) | `odom → base_link` (fused) | Wheel odometry, IMU |
| SLAM / AMCL | `map → odom` | Lidar scan, `odom → base_link`, map |
| `robot_state_publisher` | Static and joint transforms inside the robot | URDF, joint states |

Only **one** component should publish each parent-child pair. When an EKF publishes `odom → base_link`, disable the transform publication in the raw odometry driver.

### Frames in Messages

Any message with a `std_msgs/Header` should set `header.frame_id` to the frame in which its data is expressed, and `header.stamp` to when the data was valid.

| Message | Data frame |
| --- | --- |
| `sensor_msgs/LaserScan` | Frame of the lidar (`laser_link`) |
| `sensor_msgs/Image`, `CameraInfo` | Optical frame (`camera_optical_frame`) |
| `sensor_msgs/Imu` | IMU frame (`imu_link`) |
| `nav_msgs/Odometry` | `header.frame_id` is the odom frame (pose), `child_frame_id` is the body frame (twist) |
| `geometry_msgs/PoseStamped` (goal) | Typically `map` |
| `geometry_msgs/Twist` (command) | **No header**; interpreted in the controlled body frame (`base_link`), so the frame is implicit |

An empty or wrong `frame_id` is a frequent cause of silent errors: data appears correct in the sensor frame but is rotated or offset when visualized in `map`.

### Practical Example: Camera Detection to Map Pose

This example converts a detection (a 3D point in the optical frame at image time) into a point in `map`, using the stamp of the image and a short wait for transforms.

```python
import rclpy
from rclpy.duration import Duration
from rclpy.node import Node
from geometry_msgs.msg import PointStamped
from tf2_ros import Buffer, TransformListener, TransformException
import tf2_geometry_msgs  # noqa: F401  (registers geometry_msgs types)


class DetectionToMap(Node):
    def __init__(self):
        super().__init__("detection_to_map")
        self.tf_buffer = Buffer()
        self.tf_listener = TransformListener(self.tf_buffer, self)
        self.sub = self.create_subscription(
            PointStamped, "detection_camera", self.on_detection, 10)
        self.pub = self.create_publisher(PointStamped, "detection_map", 10)

    def on_detection(self, msg: PointStamped):
        # msg.header.frame_id == "camera_optical_frame", msg.header.stamp == image time
        try:
            out = self.tf_buffer.transform(msg, "map", timeout=Duration(seconds=0.2))
        except TransformException as e:
            self.get_logger().warning(f"Dropping detection: {e}")
            return
        self.pub.publish(out)


def main():
    rclpy.init()
    node = DetectionToMap()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

The `transform()` call looks up `camera_optical_frame → map` at `msg.header.stamp`, so the result is consistent even if the robot has moved since the image was captured, provided the chain `map → odom → base_link → ... → camera_optical_frame` has data at that time.

### Testing and Validation

- **Unit tests:** populate a `tf2_ros::Buffer` directly with `setTransform` (C++) or `set_transform` (Python) and assert on `lookup_transform` results, without running a graph.
- **Quaternion checks:** assert $\lVert q \rVert \approx 1$ for every published transform.
- **Round trip:** transforming a point from `A` to `B` and back to `A` should return the original within numerical tolerance.
- **Graph checks in CI:** use `launch_testing` to start the stack, then assert that `can_transform("map", "<leaf frame>", Time())` becomes true within a timeout.

**Example** (Python buffer test)

```python
import math
import pytest
from rclpy.duration import Duration
from rclpy.time import Time
from geometry_msgs.msg import TransformStamped
from tf2_ros import Buffer


def make_tf(parent, child, x, stamp_ns=0):
    t = TransformStamped()
    t.header.frame_id = parent
    t.child_frame_id = child
    t.header.stamp = Time(nanoseconds=stamp_ns).to_msg()
    t.transform.translation.x = x
    t.transform.rotation.w = 1.0
    return t


def test_chain_composition():
    buf = Buffer(cache_time=Duration(seconds=10))
    buf.set_transform(make_tf("map", "odom", 1.0), "test")
    buf.set_transform(make_tf("odom", "base_link", 2.0), "test")
    result = buf.lookup_transform("map", "base_link", Time())
    assert result.transform.translation.x == pytest.approx(3.0)


def test_inverse_direction():
    buf = Buffer()
    buf.set_transform(make_tf("map", "odom", 1.0), "test")
    result = buf.lookup_transform("odom", "map", Time())
    assert result.transform.translation.x == pytest.approx(-1.0)
```

### Common Pitfalls

- **Swapped target and source:** `lookup_transform("a", "b", ...)` gives the pose of `b` in `a`, which is the transform that maps points from `b` into `a`. Reversing the arguments returns the inverse.
- **Unnormalized or zero quaternion:** a default-constructed `TransformStamped` has rotation $(0, 0, 0, 0)$, which TF2 rejects. Set `w = 1.0` at minimum.
- **Missing or unfilled frame ids:** empty `frame_id` or `child_frame_id` is rejected.
- **Leading slash in frame ids:** not allowed in ROS 2 TF2.
- **Two parents for one child:** produces flickering transforms. Ensure a single authority.
- **Using `now()` for latest:** use `Time()` (time zero) for "latest available". `now()` typically triggers extrapolation errors.
- **Listener created too late or destroyed:** the buffer fills only after the listener starts, so the first lookups may fail. Create the listener in the constructor and keep it as a member.
- **Blocking lookups in single-threaded callbacks:** can starve the subscription that supplies `/tf`. Use a multi-threaded executor with a separate callback group, async waits, or a message filter.
- **Mixed `use_sim_time`:** every TF participant must share the same time source.
- **Clock skew across machines:** leads to extrapolation errors that disappear locally. Synchronize clocks.
- **Publishing static data on `/tf`:** wastes bandwidth and can expire from late-joiner buffers. Use `/tf_static`.
- **Publishing at wall time with delayed data:** stamp with the measurement time to avoid transform errors downstream.
- **Treating points and vectors alike:** velocities and normals must not be translated.
- **Disconnected sensor frames:** a sensor driver that publishes data in `lidar_frame` without any transform to `base_link` causes `ConnectivityException` downstream. Always attach sensor frames to the robot tree.
- **Multi-robot collisions:** two robots publishing `base_link` on a shared `/tf` produce conflicts. Use frame prefixes or namespaces with topic remapping.
- **Version differences:** header names, `static_transform_publisher` argument style, and message-filter constructors vary between distributions, so verify against the installed release.

**Conclusion**

TF2 gives a ROS 2 system a single, time-aware source of truth for spatial relationships. A sound design follows REP 103 and REP 105, keeps the frame graph a connected tree with one authority per edge, publishes fixed mounts through `/tf_static`, takes link geometry from the URDF through `robot_state_publisher`, and lets localization publish only `map → odom`. Consumers must respect timing by using message timestamps, tolerating small delays through timeouts or message filters, and keeping every node on the same clock. With these rules and the inspection tools (`view_frames`, `tf2_echo`, `tf2_monitor`, RViz2), most transform failures can be located quickly.

**Related Topics**

- URDF, Xacro, and robot description authoring
- `robot_localization` (EKF/UKF) and sensor fusion pipelines
- Nav2 coordinate frame requirements and costmap transforms
- `ros2_control` joint state broadcasting and kinematic chains
- Camera calibration, hand-eye calibration, and extrinsics estimation
- Time synchronization (NTP, PTP) and `message_filters` approximate/exact synchronizers
- Lie groups $SE(3)$ and $SO(3)$ for pose representation and optimization
- MoveIt 2 planning-scene frames and collision objects
- Multi-robot TF architectures and namespace-aware relays
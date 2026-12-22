## Coordinate Frames and the TF2 Library


### Overview

Robots reason about geometry in many coordinate systems at once: the world, the robot base, each sensor, each joint link, and each tracked object. A **coordinate frame** is a named reference system with an origin and three orthogonal axes. A **transform** expresses the pose of one frame relative to another. **TF2** (`tf2`, `tf2_ros`, `tf2_geometry_msgs`) is the ROS 2 library that publishes, stores, and queries transforms between frames over time, so any node can ask "where was frame A relative to frame B at time $t$?"

| Concept | Description |
| --- | --- |
| Frame | Named coordinate system identified by a `frame_id` string (for example, `base_link`) |
| Transform | Rigid-body relationship (translation plus rotation) between a parent and a child frame |
| TF tree | Directed acyclic graph of frames in which every frame has at most one parent |
| Broadcaster | Publishes transforms to `/tf` (dynamic) or `/tf_static` (fixed) |
| Listener | Subscribes to `/tf` and `/tf_static` and fills a buffer |
| Buffer | Time-indexed cache of transforms, answering lookup queries |
| Lookup | Query for the transform between two frames at a given time |
| Transform of data | Converting a point, vector, pose, or other stamped data from one frame into another |

### Math Foundations

#### Rigid-Body Transforms

A transform from frame $B$ to frame $A$ (the pose of $B$ expressed in $A$) consists of a rotation $R \in SO(3)$ and a translation $t \in \mathbb{R}^3$. A point $p_B$ expressed in $B$ is expressed in $A$ as:

$$p_A = R_{AB}\, p_B + t_{AB}$$

Using homogeneous coordinates, this is a single matrix product:

$$\begin{bmatrix} p_A \\ 1 \end{bmatrix} = T_{AB} \begin{bmatrix} p_B \\ 1 \end{bmatrix}, \qquad T_{AB} = \begin{bmatrix} R_{AB} & t_{AB} \\ 0 & 1 \end{bmatrix}$$

Composition and inversion follow:

$$T_{AC} = T_{AB}\, T_{BC}, \qquad T_{AB}^{-1} = \begin{bmatrix} R_{AB}^{\top} & -R_{AB}^{\top} t_{AB} \\ 0 & 1 \end{bmatrix}$$

TF2 uses these rules to chain transforms along the tree between any two connected frames, inverting segments that are traversed from child to parent.

#### Naming Convention Used in This Reference

`T_AB` (or "transform from B to A") is the pose of frame B expressed in frame A. A TF message with `header.frame_id = A` and `child_frame_id = B` carries $T_{AB}$. Naming conventions differ between libraries and papers; always check which direction a function uses.

#### Rotation Representations

| Representation | Parameters | Pros | Cons |
| --- | --- | --- | --- |
| Quaternion $(x, y, z, w)$ | 4 (unit norm) | No gimbal lock, compact, smooth interpolation (slerp) | Not human-readable; double cover ($q$ and $-q$ are the same rotation) |
| Rotation matrix | 9 (orthonormal) | Direct point transformation | Redundant, needs re-orthonormalization |
| Euler angles (roll, pitch, yaw) | 3 | Human-readable | Gimbal lock, convention-dependent |
| Axis-angle / rotation vector | 3 | Minimal, good for small updates | Singular near $\pi$ rotations |

TF2 messages store rotations as quaternions. A quaternion must be normalized: an all-zero or non-unit quaternion (the default-constructed message has $w = 0$) is invalid, and TF2 rejects or warns about it. Always set $w = 1$ for identity.

For a yaw-only rotation by angle $\psi$ about $z$:

$$q = \left(0,\ 0,\ \sin\tfrac{\psi}{2},\ \cos\tfrac{\psi}{2}\right)$$

### Standard Frames (REP 105 and REP 103)

**REP 103** fixes units and orientation conventions: meters, radians, seconds; right-handed frames. For a body frame, $x$ forward, $y$ left, $z$ up. For optical (camera) frames, $z$ forward, $x$ right, $y$ down.

**REP 105** defines the standard mobile-robot frames:

| Frame | Role | Properties |
| --- | --- | --- |
| `earth` | Global frame for multi-map systems (optional) | Fixed |
| `map` | World-fixed frame | Globally consistent over long periods; pose estimate can jump (for example, after a localization correction) |
| `odom` | World-fixed frame in which odometry is integrated | Continuous and smooth (no jumps), drifts over time |
| `base_link` | Rigidly attached to the robot body | Moves with the robot |
| Sensor and link frames (`lidar_link`, `camera_link`, ...) | Attached to parts of the robot | Typically static relative to `base_link`, or driven by joints |

The expected tree is:

```mermaid
flowchart TD
    earth["earth (optional)"] --> map
    map --> odom
    odom --> base_link
    base_link --> lidar_link
    base_link --> imu_link
    base_link --> camera_link
    camera_link --> camera_optical_frame
    base_link --> arm_base
    arm_base --> arm_link_1
    arm_link_1 --> arm_link_2
    arm_link_2 --> tool0
```

Key responsibilities:

- **`odom` to `base_link`** is published by the odometry source (wheel odometry, visual odometry, or a local EKF). It is smooth but drifts.
- **`map` to `odom`** is published by the localization component (for example, AMCL or SLAM). It absorbs drift by jumping as needed, which keeps `map` to `base_link` globally consistent while `odom` to `base_link` stays smooth.
- Exactly **one publisher per edge** of the tree. The component that publishes `odom` to `base_link` must not also publish `map` to `base_link`, because `base_link` would then have two parents.

### Architecture of TF2 in ROS 2

```mermaid
flowchart LR
    B1["Broadcaster:<br/>robot_state_publisher<br/>(joint-driven transforms)"] --> TF["/tf"]
    B2["Broadcaster:<br/>odometry node"] --> TF
    B3["Broadcaster:<br/>localization (map to odom)"] --> TF
    SB["Static broadcaster:<br/>sensor mounting"] --> TFS["/tf_static"]
    TF --> L["TransformListener"]
    TFS --> L
    L --> BUF["tf2_ros::Buffer<br/>(time-indexed cache)"]
    BUF --> Q["lookupTransform / canTransform / transform"]
```

| Topic | Message type | QoS (typical) | Content |
| --- | --- | --- | --- |
| `/tf` | `tf2_msgs/msg/TFMessage` | Reliable, volatile, keep last with a deep-ish queue (for example, 100) | Dynamic transforms that change over time |
| `/tf_static` | `tf2_msgs/msg/TFMessage` | Reliable, **transient local**, keep last (for example, 100) | Transforms that never change; late-joining listeners still receive them |

[Unverified] Exact default QoS depths for `/tf` and `/tf_static` differ by distribution and by the `tf2_ros` version; check `ros2 topic info /tf --verbose` on your system.

The transient-local durability on `/tf_static` is the reason static transforms need to be published only once, yet still reach nodes that start later.

#### Message Definitions



```
# geometry_msgs/msg/TransformStamped
std_msgs/Header header            # stamp and parent frame_id
string child_frame_id
geometry_msgs/Transform transform # translation (Vector3) + rotation (Quaternion)
```



```
# tf2_msgs/msg/TFMessage
geometry_msgs/TransformStamped[] transforms
```

### Broadcasting Transforms

#### Dynamic Broadcaster (C++)

```cpp
#include <memory>
#include "geometry_msgs/msg/transform_stamped.hpp"
#include "rclcpp/rclcpp.hpp"
#include "tf2/LinearMath/Quaternion.h"
#include "tf2_ros/transform_broadcaster.h"

class OdomBroadcaster : public rclcpp::Node
{
public:
  OdomBroadcaster() : Node("odom_broadcaster")
  {
    broadcaster_ = std::make_unique<tf2_ros::TransformBroadcaster>(*this);
    timer_ = create_wall_timer(std::chrono::milliseconds(20), [this]() { publish(); });
  }

private:
  void publish()
  {
    geometry_msgs::msg::TransformStamped t;
    t.header.stamp = this->now();
    t.header.frame_id = "odom";          // parent
    t.child_frame_id = "base_link";      // child

    t.transform.translation.x = x_;
    t.transform.translation.y = y_;
    t.transform.translation.z = 0.0;

    tf2::Quaternion q;
    q.setRPY(0.0, 0.0, yaw_);
    t.transform.rotation.x = q.x();
    t.transform.rotation.y = q.y();
    t.transform.rotation.z = q.z();
    t.transform.rotation.w = q.w();

    broadcaster_->sendTransform(t);
    // ... integrate x_, y_, yaw_ from wheel data
  }

  double x_{0.0}, y_{0.0}, yaw_{0.0};
  std::unique_ptr<tf2_ros::TransformBroadcaster> broadcaster_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

#### Dynamic Broadcaster (Python)

```python
import math
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import TransformStamped
from tf2_ros import TransformBroadcaster


def quaternion_from_yaw(yaw: float):
    return (0.0, 0.0, math.sin(yaw / 2.0), math.cos(yaw / 2.0))   # (x, y, z, w)


class OdomBroadcaster(Node):
    def __init__(self):
        super().__init__('odom_broadcaster')
        self.br = TransformBroadcaster(self)
        self.x = self.y = self.yaw = 0.0
        self.create_timer(0.02, self.publish)

    def publish(self):
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = 'odom'
        t.child_frame_id = 'base_link'
        t.transform.translation.x = self.x
        t.transform.translation.y = self.y
        t.transform.translation.z = 0.0
        qx, qy, qz, qw = quaternion_from_yaw(self.yaw)
        t.transform.rotation.x = qx
        t.transform.rotation.y = qy
        t.transform.rotation.z = qz
        t.transform.rotation.w = qw
        self.br.sendTransform(t)
```

#### Static Broadcaster (Python)

```python
from tf2_ros.static_transform_broadcaster import StaticTransformBroadcaster

class SensorMount(Node):
    def __init__(self):
        super().__init__('sensor_mount')
        self.sb = StaticTransformBroadcaster(self)
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = 'base_link'
        t.child_frame_id = 'lidar_link'
        t.transform.translation.x = 0.25
        t.transform.translation.z = 0.40
        t.transform.rotation.w = 1.0            # identity rotation (must be a valid quaternion)
        self.sb.sendTransform(t)
```

#### Command-Line Static Publisher

```bash
# Modern syntax (named arguments)
ros2 run tf2_ros static_transform_publisher \
  --x 0.25 --y 0 --z 0.40 --roll 0 --pitch 0 --yaw 0 \
  --frame-id base_link --child-frame-id lidar_link

# Quaternion form
ros2 run tf2_ros static_transform_publisher \
  --x 0.25 --y 0 --z 0.40 --qx 0 --qy 0 --qz 0 --qw 1 \
  --frame-id base_link --child-frame-id lidar_link
```

[Unverified] Older distributions use positional arguments (`x y z yaw pitch roll parent child`); the named-argument form is preferred in newer releases and the positional form is deprecated. Check `--help` on your distribution.

```python
# In a launch file
Node(package='tf2_ros', executable='static_transform_publisher',
     arguments=['--x', '0.25', '--z', '0.40',
                '--frame-id', 'base_link', '--child-frame-id', 'lidar_link'])
```

#### Broadcasting Guidelines

| Guideline | Reason |
| --- | --- |
| Stamp dynamic transforms with the time they are valid for | Listeners interpolate by stamp |
| Publish at a steady rate that matches the dynamics | Sparse transforms force interpolation over long gaps |
| One publisher per child frame | A frame can have only one parent; conflicting publishers cause jumping or errors |
| Use static broadcasters for fixed mounts | Avoids needless bandwidth and stale-stamp issues |
| Do not use a leading slash in frame IDs | TF2 frame names are plain strings; `/base_link` is rejected in ROS 2 |
| Use consistent frame names across URDF, drivers, and configs | Name mismatches are the most common TF failure |

### Listening and Looking Up Transforms

#### Listener and Buffer (C++)

```cpp
#include "tf2_ros/buffer.h"
#include "tf2_ros/transform_listener.h"
#include "tf2/exceptions.h"
#include "geometry_msgs/msg/transform_stamped.hpp"

class Lookup : public rclcpp::Node
{
public:
  Lookup() : Node("lookup")
  {
    buffer_ = std::make_unique<tf2_ros::Buffer>(get_clock());
    listener_ = std::make_shared<tf2_ros::TransformListener>(*buffer_);
    timer_ = create_wall_timer(std::chrono::milliseconds(100), [this]() { tick(); });
  }

private:
  void tick()
  {
    try {
      // Latest available transform: pass tf2::TimePointZero
      geometry_msgs::msg::TransformStamped t =
        buffer_->lookupTransform("map", "base_link", tf2::TimePointZero);
      RCLCPP_INFO(get_logger(), "x=%.2f y=%.2f",
        t.transform.translation.x, t.transform.translation.y);
    } catch (const tf2::TransformException & ex) {
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000, "TF: %s", ex.what());
    }
  }

  std::unique_ptr<tf2_ros::Buffer> buffer_;
  std::shared_ptr<tf2_ros::TransformListener> listener_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

#### Listener and Buffer (Python)

```python
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from rclpy.time import Time
from tf2_ros import Buffer, TransformListener, TransformException


class Lookup(Node):
    def __init__(self):
        super().__init__('lookup')
        self.buffer = Buffer()
        self.listener = TransformListener(self.buffer, self)
        self.create_timer(0.1, self.tick)

    def tick(self):
        try:
            # Time() means "latest available"
            t = self.buffer.lookup_transform('map', 'base_link', Time())
            self.get_logger().info(
                f'x={t.transform.translation.x:.2f} y={t.transform.translation.y:.2f}')
        except TransformException as ex:
            self.get_logger().warn(f'TF: {ex}', throttle_duration_sec=2.0)
```

#### Lookup Semantics

`lookupTransform(target_frame, source_frame, time)` returns the transform that converts data **from `source_frame` into `target_frame`**; equivalently, it is the pose of `source_frame` expressed in `target_frame`. This argument order is a frequent source of inverted-transform bugs.

| Time argument | Meaning |
| --- | --- |
| `tf2::TimePointZero` / `Time()` | The latest transform available for each edge on the path (may mix times across edges) |
| A specific stamp | Interpolated transform at that instant; requires data on both sides of the stamp (or at the stamp) for each edge |
| `now()` | Usually fails because the newest data is slightly older than the current time; prefer the message's own stamp or `TimePointZero` |

```cpp
// Wait up to 100 ms for the transform at the message's timestamp
auto t = buffer_->lookupTransform(
  "base_link", msg->header.frame_id, msg->header.stamp,
  tf2::durationFromSec(0.1));
```

Blocking lookups with a timeout require that the listener's subscription callbacks can run concurrently; `tf2_ros::TransformListener` by default spins its own thread (`spin_thread = true`), which makes blocking lookups safe from a node callback. [Unverified] Thread behavior differs by distribution and by whether a custom node and executor are supplied.

#### Checking Availability

```cpp
std::string why;
if (buffer_->canTransform("map", "base_link", tf2::TimePointZero, &why)) { /* ok */ }
else { RCLCPP_WARN(get_logger(), "no transform: %s", why.c_str()); }
```

```python
if self.buffer.can_transform('map', 'base_link', Time(), timeout=Duration(seconds=1.0)):
    ...
```

#### Asynchronous Lookup

For callbacks that must not block, use `waitForTransform` with a callback (C++) or `Buffer.wait_for_transform_async` (Python), or use `message_filters::MessageFilter` (next section).

### Transforming Data

TF2 converts not only raw transforms but any stamped geometry data. Conversions rely on type-specific packages (`tf2_geometry_msgs`, `tf2_sensor_msgs`, `tf2_eigen`, `tf2_kdl`).

#### C++

```cpp
#include "tf2_geometry_msgs/tf2_geometry_msgs.hpp"

geometry_msgs::msg::PoseStamped in, out;
in.header.frame_id = "camera_link";
in.header.stamp = this->now();          // or the sensor stamp
in.pose.orientation.w = 1.0;
in.pose.position.x = 1.0;

try {
  out = buffer_->transform(in, "map", tf2::durationFromSec(0.2));
} catch (const tf2::TransformException & ex) {
  RCLCPP_WARN(get_logger(), "%s", ex.what());
}
```

#### Python

```python
import tf2_geometry_msgs  # noqa: F401  (registers PoseStamped, PointStamped, ... with tf2_ros)
from geometry_msgs.msg import PointStamped

p = PointStamped()
p.header.frame_id = 'lidar_link'
p.header.stamp = self.get_clock().now().to_msg()
p.point.x = 2.0

p_map = self.buffer.transform(p, 'map', timeout=Duration(seconds=0.2))
```

| Data type | Package |
| --- | --- |
| `PointStamped`, `PoseStamped`, `Vector3Stamped`, `PoseWithCovarianceStamped` | `tf2_geometry_msgs` |
| `PointCloud2` | `tf2_sensor_msgs` |
| Eigen types | `tf2_eigen` |
| KDL types | `tf2_kdl` |

Covariance transformation and point-cloud transformation are supported for specific types; unsupported message types require a manual conversion using the looked-up transform.

#### Manual Application of a Transform

```python
import numpy as np
from scipy.spatial.transform import Rotation as R

def apply(ts, xyz):
    q = ts.transform.rotation
    t = ts.transform.translation
    rot = R.from_quat([q.x, q.y, q.z, q.w])              # scipy order is (x, y, z, w)
    return rot.apply(xyz) + np.array([t.x, t.y, t.z])
```

### Waiting for Transforms Correctly: `MessageFilter`

A common task is to process a sensor message only when the required transform is available at the message's timestamp.

```cpp
#include "message_filters/subscriber.h"
#include "tf2_ros/message_filter.h"

message_filters::Subscriber<sensor_msgs::msg::LaserScan> scan_sub_;
std::shared_ptr<tf2_ros::MessageFilter<sensor_msgs::msg::LaserScan>> filter_;

// In the constructor:
scan_sub_.subscribe(this, "scan", rmw_qos_profile_sensor_data);
filter_ = std::make_shared<tf2_ros::MessageFilter<sensor_msgs::msg::LaserScan>>(
  scan_sub_, *buffer_, "odom", /*queue_size=*/10,
  get_node_logging_interface(), get_node_clock_interface());
filter_->registerCallback([this](const sensor_msgs::msg::LaserScan::ConstSharedPtr & scan) {
  auto t = buffer_->lookupTransform("odom", scan->header.frame_id, scan->header.stamp);
  // process scan in the odom frame
});
```

The filter holds each message until the transform into the target frame at `header.stamp` is available, then delivers it. [Unverified] The constructor signature has changed across distributions; consult the headers for your distribution.

### Time, Interpolation, and Buffering

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as tf2 Buffer
    participant C as Client (lookup at t_q)
    P->>B: T(t1)
    P->>B: T(t2)
    C->>B: lookup(target, source, t_q) where t1 <= t_q <= t2
    B->>B: interpolate (lerp translation, slerp rotation)
    B-->>C: T(t_q)
    C->>B: lookup(..., t_q) where t_q > newest stamp
    B-->>C: ExtrapolationException (future)
```

| Behavior | Detail |
| --- | --- |
| Storage | Each edge has a time-ordered cache, default length about 10 seconds (configurable via the `Buffer` constructor) |
| Interpolation | Linear for translation, spherical linear (slerp) for rotation |
| Extrapolation | Not performed; queries outside the cached time range raise an exception |
| Chains | For a path over multiple edges at time $t$, each edge is interpolated at $t$ independently; all edges need data spanning $t$ |
| Static transforms | Valid for all times |
| Backward time jump | The buffer clears (for example, after a simulation reset or a bag loop) |
| `use_sim_time` | Buffer and all broadcasters must share the same clock domain |

#### Common Exceptions

| Exception | Meaning |
| --- | --- |
| `LookupException` | A frame does not exist in the buffer (no data or wrong name) |
| `ConnectivityException` | Frames exist but are not connected in one tree (disjoint trees or a missing link) |
| `ExtrapolationException` | Requested time is outside the cached range (future or past) |
| `InvalidArgumentException` | Malformed input (for example, empty frame ID, unnormalized quaternion) |
| `TimeoutException` | Waiting for a transform exceeded the timeout |

### Robot Description and `robot_state_publisher`

A URDF describes links (rigid bodies) and joints (connections). `robot_state_publisher` reads the URDF from the `robot_description` parameter and listens to `/joint_states`, publishing:

- **Fixed joints** as static transforms on `/tf_static`.
- **Movable joints** (revolute, prismatic, continuous) as dynamic transforms on `/tf`, computed by forward kinematics from joint positions.

```xml
<robot name="mobile_arm">
  <link name="base_link"/>
  <link name="lidar_link"/>
  <link name="arm_base"/>
  <link name="arm_link_1"/>

  <joint name="lidar_joint" type="fixed">
    <parent link="base_link"/>
    <child link="lidar_link"/>
    <origin xyz="0.25 0 0.40" rpy="0 0 0"/>
  </joint>

  <joint name="arm_joint_1" type="revolute">
    <parent link="arm_base"/>
    <child link="arm_link_1"/>
    <origin xyz="0 0 0.10" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-3.14" upper="3.14" effort="10" velocity="1.0"/>
  </joint>
</robot>
```

```python
# Launch: robot_state_publisher from a xacro file
from launch.substitutions import Command, FindExecutable, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare

robot_description = ParameterValue(
    Command([FindExecutable(name='xacro'), ' ',
             PathJoinSubstitution([FindPackageShare('my_description'), 'urdf', 'robot.urdf.xacro'])]),
    value_type=str)

Node(package='robot_state_publisher', executable='robot_state_publisher',
     parameters=[{'robot_description': robot_description, 'use_sim_time': False}])
```

Pipeline: `joint_state_publisher` (or a hardware interface or controller) publishes `/joint_states`, then `robot_state_publisher` publishes link transforms, then listeners query any link pair. URDF link names become TF frame names.

### Multi-Robot and Namespaces

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Shared `/tf` with prefixed frame IDs | Frames named `robot1/base_link`, `robot2/base_link` on a single global tree | Simple global queries; requires consistent prefixing in URDFs and drivers |
| Namespaced `tf` topics | Remap `/tf` to `/robot1/tf` per robot (and `/tf_static`) | Clean isolation; needs a relay or merge node for a combined view |

```python
GroupAction([
    PushRosNamespace('robot1'),
    SetRemap(src='/tf', dst='tf'),
    SetRemap(src='/tf_static', dst='tf_static'),
    Node(package='robot_state_publisher', executable='robot_state_publisher',
         parameters=[{'frame_prefix': 'robot1/'}]),
])
```

`robot_state_publisher` supports a `frame_prefix` parameter. [Unverified] Whether a given third-party node honors `tf_prefix`-style parameters or namespaced TF topics varies; verify node by node.

### Command-Line Tools

```bash
ros2 run tf2_ros tf2_echo map base_link              # print the transform repeatedly
ros2 run tf2_tools view_frames                       # write frames.pdf / frames.gv of the current tree
ros2 run tf2_ros tf2_monitor                         # publishing rates and delays per frame
ros2 run tf2_ros tf2_monitor map base_link
ros2 topic echo /tf_static --once
ros2 topic hz /tf
ros2 topic info /tf_static --verbose
ros2 run rviz2 rviz2                                 # set Fixed Frame, enable the TF display
```

| Tool | Answers |
| --- | --- |
| `tf2_echo A B` | What is the current transform for this pair? Is it available? |
| `view_frames` | What does the tree look like? Are there multiple trees or missing links? |
| `tf2_monitor` | Who publishes which frame, at what rate, with how much latency? |
| RViz TF display | Visual sanity check of axes and hierarchy |
| `ros2 topic echo /tf` | Raw stamps and values; detect duplicate publishers |

### Quaternion and Euler Utilities

```cpp
#include "tf2/LinearMath/Quaternion.h"
#include "tf2/LinearMath/Matrix3x3.h"
#include "tf2_geometry_msgs/tf2_geometry_msgs.hpp"

tf2::Quaternion q;
q.setRPY(roll, pitch, yaw);
q.normalize();

tf2::Quaternion q_in;
tf2::fromMsg(pose.orientation, q_in);
double r, p, y;
tf2::Matrix3x3(q_in).getRPY(r, p, y);
```

```python
from tf_transformations import euler_from_quaternion, quaternion_from_euler   # package availability varies
from scipy.spatial.transform import Rotation as R

yaw = R.from_quat([q.x, q.y, q.z, q.w]).as_euler('xyz')[2]
```

[Unverified] `tf_transformations` is a community package that is not part of core ROS 2 and has had varying availability by distribution; `scipy.spatial.transform` or hand-written conversions are common alternatives.

Roll, pitch, yaw extraction is ambiguous near pitch of $\pm 90^\circ$ (gimbal lock). Prefer quaternions or matrices for computation and Euler angles only for display and simple planar (yaw-only) cases.

### Coordinate Conventions Across Domains

| Domain | Typical convention | Conversion note |
| --- | --- | --- |
| ROS body frame (REP 103) | $x$ forward, $y$ left, $z$ up | Reference |
| ROS optical frame | $z$ forward, $x$ right, $y$ down | Fixed rotation between `camera_link` and `camera_optical_frame` |
| Aerospace NED | $x$ north, $y$ east, $z$ down | ROS ENU versus NED requires an axis swap and sign flip |
| OpenCV camera | $z$ forward, $x$ right, $y$ down | Same as ROS optical frame |
| Unity/Unreal, graphics engines | Often left-handed | Handedness conversion must be explicit |

The fixed rotation from a body-style camera frame to an optical frame (roll $-90^\circ$, yaw $-90^\circ$ in a $z$-up body convention) is commonly published as a static transform:

$$R_{\text{link}\to\text{optical}}: \ \text{RPY} = \left(-\tfrac{\pi}{2},\ 0,\ -\tfrac{\pi}{2}\right)$$

### Design Patterns

```mermaid
flowchart TD
    A["Need a geometric relationship?"] --> B{"Fixed for the lifetime<br/>of the robot?"}
    B -- Yes --> C["Static transform<br/>(URDF fixed joint or static broadcaster)"]
    B -- No --> D{"Driven by joints?"}
    D -- Yes --> E["robot_state_publisher<br/>from /joint_states"]
    D -- No --> F{"Estimated by sensing?"}
    F -- Yes --> G["Estimator node broadcasts on /tf<br/>(odometry, localization)"]
    F -- No --> H["Application node broadcasts<br/>(for example, detected object frame)"]
```

| Pattern | Description |
| --- | --- |
| Sensor-to-base static mounts | Calibrated extrinsics from URDF or calibration files, published once |
| Odometry plus localization split | Smooth `odom` to `base_link`, corrective `map` to `odom` |
| Detected-object frames | A perception node broadcasts `object_N` relative to the camera frame so planners query it like any other frame |
| Look-up at message time | Always use the data's stamp to place sensor data in the world correctly even with latency |
| Goal transformation at use | Keep goals in a world-fixed frame (`map`) and transform into `base_link` each control step |
| Transform caching | Cache static transforms after the first successful lookup to avoid repeated exceptions and overhead |

### Testing TF Code

```python
import rclpy
from rclpy.duration import Duration
from rclpy.time import Time
from geometry_msgs.msg import TransformStamped
from tf2_ros import Buffer, StaticTransformBroadcaster, TransformListener
import tf2_ros


def test_chain_lookup():
    rclpy.init()
    node = rclpy.create_node('tf_test')
    buf = Buffer()

    # Insert transforms directly into the buffer (no middleware required)
    t1 = TransformStamped()
    t1.header.frame_id = 'map'; t1.child_frame_id = 'odom'
    t1.transform.translation.x = 1.0; t1.transform.rotation.w = 1.0
    t2 = TransformStamped()
    t2.header.frame_id = 'odom'; t2.child_frame_id = 'base_link'
    t2.transform.translation.y = 2.0; t2.transform.rotation.w = 1.0

    buf.set_transform_static(t1, 'test')
    buf.set_transform_static(t2, 'test')

    out = buf.lookup_transform('map', 'base_link', Time())
    assert abs(out.transform.translation.x - 1.0) < 1e-9
    assert abs(out.transform.translation.y - 2.0) < 1e-9

    inv = buf.lookup_transform('base_link', 'map', Time())
    assert abs(inv.transform.translation.x + 1.0) < 1e-9 or abs(inv.transform.translation.y + 2.0) < 1e-9

    node.destroy_node()
    rclpy.shutdown()


def test_unconnected_frames_raise():
    buf = Buffer()
    try:
        buf.lookup_transform('a', 'b', Time())
        assert False, 'expected an exception'
    except tf2_ros.TransformException:
        pass
```

What to test:

| Case | Expected |
| --- | --- |
| Composition of a known chain | Result equals the manual matrix product |
| Inverse lookup | Translation and rotation equal the inverse transform |
| Interpolation between two stamps | Midpoint matches linear and slerp results |
| Extrapolation beyond the newest stamp | Exception raised |
| Disjoint trees | `ConnectivityException` or `LookupException` |
| Quaternion validity | Published rotations are normalized |
| Frame naming | No leading slashes; names match URDF |
| Simulation time | Broadcasters and listener share `use_sim_time` |

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| "Frame does not exist" | Wrong name, missing broadcaster, or publisher not yet running | `view_frames` and `tf2_echo`; wait with a timeout |
| Two parents for one frame | Two nodes publish the same child (for example, EKF and wheel odometry both publish `odom` to `base_link`) | Disable one broadcaster; keep one publisher per child |
| Disconnected trees | A link is missing (for example, no `base_link` to `lidar_link`) | Add the missing static or dynamic transform |
| Inverted transform | Confusing `lookupTransform(target, source)` argument order | Write the expected direction in a comment; test with a known offset |
| Extrapolation into the future | Querying with `now()` while the newest transform is older | Use the data's stamp, a timeout, or `TimePointZero` |
| Extrapolation into the past | Cache too short or stale data | Increase the cache duration, process data sooner |
| Zero quaternion warnings | Message default-constructed without setting `w = 1` | Set `rotation.w = 1.0` for identity |
| Mismatched clocks | Some nodes use sim time and others system time | Set `use_sim_time` consistently |
| Transform of data fails though TF works | Missing type-specific package or (Python) missing `import tf2_geometry_msgs` | Import the package; install the `tf2_*` dependency |
| Leading slash in frame ID | ROS 1 habit | Use plain names like `base_link` |
| Static transform missing for late joiners | Static publisher using volatile QoS or a custom topic | Use `StaticTransformBroadcaster` (transient local) |
| High CPU or bandwidth from `/tf` | Many broadcasters at high rates, or fixed transforms sent dynamically | Move fixed frames to `/tf_static`, reduce rates |
| Jitter in `map` frame | Localization corrections applied directly to `base_link` | Apply corrections on `map` to `odom`, keep `odom` to `base_link` smooth |
| Euler angle flips | Gimbal lock or angle wrapping | Work with quaternions and normalize |
| Timestamps of 0 | Stamp not set on broadcaster messages | Stamp with `now()` or the measurement time |
| Blocking lookup hangs | Listener not spinning (custom executor, `spin_thread=false`) | Let the listener spin, use async waits, or a multi-threaded executor |

### Best Practices

**Key Points**

- Follow REP 103 and REP 105: right-handed frames, SI units, and the `map`, `odom`, `base_link` hierarchy.
- Maintain a single tree with exactly one parent per frame and one publisher per edge.
- Put fixed relationships in URDF fixed joints or static broadcasters; reserve `/tf` for time-varying transforms.
- Stamp transforms and sensor data with acquisition or validity time, and query with the data's stamp.
- Give lookups a timeout or use `MessageFilter` rather than assuming immediate availability.
- Catch `tf2::TransformException` on every lookup and throttle the resulting log messages.
- Normalize quaternions and always set `w = 1` for identity; avoid Euler angles for computation.
- Keep frame names identical across URDF, drivers, calibration files, and configs, without leading slashes.
- Use `view_frames`, `tf2_echo`, and `tf2_monitor` as first-line diagnostics.
- Keep all nodes on one time source (`use_sim_time` consistently set), and handle bag loops and simulation resets.
- Decide the multi-robot strategy (prefixes or namespaced TF) at the start of a project.
- Write unit tests that insert known transforms into a `Buffer` and verify lookups, inversions, and interpolation.

### Conclusion

TF2 provides a time-aware, distributed representation of the robot's geometry: broadcasters publish edges of a frame tree, the buffer caches them over time, and listeners query or apply transforms between any two connected frames at any cached instant. Correct use rests on clean frame conventions (REP 103 and REP 105), a single-parent tree, precise timestamps, valid quaternions, and careful handling of lookup direction, availability, and clock domains. With static mounts in URDF, dynamic estimates on `/tf`, and message-time queries, a system can consistently place sensor data, goals, and kinematic chains in whichever frame an algorithm needs.

### Related Topics

- URDF, Xacro, and SDF robot descriptions
- `robot_state_publisher` and `joint_state_publisher`
- Forward and inverse kinematics (KDL, MoveIt 2)
- Sensor calibration and extrinsic estimation (hand-eye, camera-lidar)
- Localization and SLAM (AMCL, `robot_localization`, Cartographer, SLAM Toolbox) and their TF contracts
- `message_filters` and time synchronization
- Nav2 use of `map`, `odom`, and `base_link` frames
- Point-cloud and image transformations (`tf2_sensor_msgs`, `image_geometry`)
- Lie groups $SE(3)$, quaternion algebra, and interpolation methods
- Multi-robot TF architectures and fleet-level frame management
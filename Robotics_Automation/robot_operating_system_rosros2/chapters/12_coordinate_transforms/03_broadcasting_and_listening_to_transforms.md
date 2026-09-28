## Broadcasting and Listening to Transforms

### Overview

Coordinate transform broadcasting and listening form the publish-subscribe mechanism underlying the `tf2` library in ROS2. A **transform broadcaster** publishes the relationship between two coordinate frames (translation and rotation) as a `TransformStamped` message on the `/tf` or `/tf_static` topics. A **transform listener** subscribes to these topics, buffers incoming transforms into a searchable data structure, and allows any node to query the relationship between arbitrary frames at arbitrary points in time, even if no single publisher ever directly published that specific frame pair.

This decoupling is the core design principle of `tf2`: individual nodes only need to know the transform between frames they directly control (e.g., a wheel encoder node publishes `odom` → `base_link`), while consumers can request transforms between any two connected frames (e.g., `map` → `laser_frame`) via chained lookups.

### Core Concepts

**Transform Frame Convention**

A `TransformStamped` message describes the pose of a `child_frame_id` relative to its parent `frame_id`. This defines a directed edge in the transform tree:

$$T_{parent}^{child}$$

Every frame in the tree must have exactly one parent, forming a strict tree structure (not a general graph). Attempting to publish two different parents for the same child frame results in a `tf2` error at lookup time.

**Static vs. Dynamic Transforms**

- **Dynamic transforms** (`/tf` topic): Published continuously for relationships that change over time, such as `odom` → `base_link`. These carry a `Duration` cache (default 10 seconds) so listeners can interpolate or extrapolate over recent history.
- **Static transforms** (`/tf_static` topic): Published once (latched, using a QoS transient-local durability policy) for fixed relationships, such as `base_link` → `laser_frame` for a rigidly mounted sensor. Static transforms are valid for all time and do not require repeated publishing.

### Broadcasting Transforms

**Dynamic Broadcaster (Python)**

```python
import rclpy
from rclpy.node import Node
from tf2_ros import TransformBroadcaster
from geometry_msgs.msg import TransformStamped
import math

class OdomBroadcaster(Node):
    def __init__(self):
        super().__init__('odom_tf_broadcaster')
        self.broadcaster = TransformBroadcaster(self)
        self.timer = self.create_timer(0.05, self.broadcast_transform)
        self.x = 0.0
        self.theta = 0.0

    def broadcast_transform(self):
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = 'odom'
        t.child_frame_id = 'base_link'

        t.transform.translation.x = self.x
        t.transform.translation.y = 0.0
        t.transform.translation.z = 0.0

        t.transform.rotation.z = math.sin(self.theta / 2.0)
        t.transform.rotation.w = math.cos(self.theta / 2.0)

        self.broadcaster.sendTransform(t)
        self.x += 0.001

def main():
    rclpy.init()
    node = OdomBroadcaster()
    rclpy.spin(node)
    rclpy.shutdown()
```

**Key Points**

- `header.stamp` must reflect the time the transform is valid for, not necessarily wall-clock "now" — this timestamp is what listeners use for time-based interpolation.
- `header.frame_id` is the **parent**; `child_frame_id` is the **child**. Reversing these silently corrupts the tree.
- The quaternion (`x, y, z, w`) must be normalized; `tf2` does not automatically renormalize malformed quaternions, and downstream lookups may produce `[Unverified]` numerically unstable results if it is not.

**Static Broadcaster (C++)**

```cpp
#include "rclcpp/rclcpp.hpp"
#include "tf2_ros/static_transform_broadcaster.h"
#include "geometry_msgs/msg/transform_stamped.hpp"

class StaticFramePublisher : public rclcpp::Node {
public:
  StaticFramePublisher() : Node("static_tf_publisher") {
    broadcaster_ = std::make_shared<tf2_ros::StaticTransformBroadcaster>(this);

    geometry_msgs::msg::TransformStamped t;
    t.header.stamp = this->get_clock()->now();
    t.header.frame_id = "base_link";
    t.child_frame_id = "laser_frame";
    t.transform.translation.x = 0.12;
    t.transform.translation.z = 0.08;
    t.transform.rotation.w = 1.0;

    broadcaster_->sendTransform(t);
  }

private:
  std::shared_ptr<tf2_ros::StaticTransformBroadcaster> broadcaster_;
};
```

Static broadcasts require only a single `sendTransform()` call; the underlying publisher uses `TRANSIENT_LOCAL` durability so any listener joining later still receives the message.

**Command-Line Static Publisher**

For quick setup or launch-file integration without custom code:

```bash
ros2 run tf2_ros static_transform_publisher --x 0.12 --y 0 --z 0.08 --roll 0 --pitch 0 --yaw 0 --frame-id base_link --child-frame-id laser_frame
```

### Listening to Transforms

The listener side combines a `Buffer` (the data structure holding transform history) with a `TransformListener` (the subscriber that populates the buffer).

**Python Listener with Lookup**

```python
import rclpy
from rclpy.node import Node
from tf2_ros.buffer import Buffer
from tf2_ros.transform_listener import TransformListener
from tf2_ros import TransformException
import rclpy.time

class FrameLookup(Node):
    def __init__(self):
        super().__init__('frame_lookup')
        self.buffer = Buffer()
        self.listener = TransformListener(self.buffer, self)
        self.timer = self.create_timer(1.0, self.lookup)

    def lookup(self):
        try:
            t = self.buffer.lookup_transform(
                'map',           # target frame
                'laser_frame',   # source frame
                rclpy.time.Time())  # latest available
            self.get_logger().info(
                f"x={t.transform.translation.x:.3f}, "
                f"y={t.transform.translation.y:.3f}")
        except TransformException as ex:
            self.get_logger().warn(f'Lookup failed: {ex}')
```

**Key Points**

- `lookup_transform(target, source, time)` returns $T_{target}^{source}$ — the pose of `source` expressed in `target`'s coordinate frame.
- Passing `rclpy.time.Time()` (zero time) requests the **latest available** transform rather than a specific timestamp.
- The `TransformListener` constructor subscribes internally to both `/tf` and `/tf_static`; no manual subscription setup is required.
- `Buffer` maintains a rolling cache window (default 10 seconds for dynamic transforms); requesting a timestamp older than the cache raises `ExtrapolationException`.

**Common Exceptions**

| Exception | Cause |
| --- | --- |
| `LookupException` | One of the requested frames does not exist in the tree |
| `ConnectivityException` | Frames exist but are not connected (disjoint trees) |
| `ExtrapolationException` | Requested time is outside the buffered time range |

### Time Synchronization and `waitForTransform`

Because dynamic transforms arrive asynchronously, a lookup issued immediately at node startup often fails since the buffer has not yet received enough messages to interpolate. The idiomatic fix is to poll with a timeout rather than looping tight retries:

```python
from rclpy.duration import Duration

t = self.buffer.lookup_transform(
    'map', 'laser_frame',
    rclpy.time.Time(),
    timeout=Duration(seconds=1.0))
```

The `timeout` parameter blocks (via the buffer's internal condition variable) until either the transform becomes available or the timeout elapses, avoiding busy-waiting.

### Transform Tree Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="monospace">
<text x="20" y="20" font-size="13" fill="#333">Transform Tree Broadcasting/Listening (svg_diagram)</text>
<rect x="270" y="45" width="100" height="36" rx="4" fill="#e8f0fe" stroke="#4285f4" />
<text x="320" y="68" font-size="12" text-anchor="middle" fill="#1a1a1a">map</text>
<rect x="270" y="120" width="100" height="36" rx="4" fill="#e8f0fe" stroke="#4285f4" />
<text x="320" y="143" font-size="12" text-anchor="middle" fill="#1a1a1a">odom</text>
<rect x="270" y="195" width="100" height="36" rx="4" fill="#e8f0fe" stroke="#4285f4" />
<text x="320" y="218" font-size="12" text-anchor="middle" fill="#1a1a1a">base_link</text>
<rect x="130" y="270" width="100" height="36" rx="4" fill="#fef7e0" stroke="#f9ab00" />
<text x="180" y="293" font-size="12" text-anchor="middle" fill="#1a1a1a">laser_frame</text>
<rect x="400" y="270" width="100" height="36" rx="4" fill="#fef7e0" stroke="#f9ab00" />
<text x="450" y="293" font-size="12" text-anchor="middle" fill="#1a1a1a">camera_frame</text>
<line x1="320" y1="81" x2="320" y2="120" stroke="#666" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="330" y="105" font-size="10" fill="#555">dynamic</text>
<line x1="320" y1="156" x2="320" y2="195" stroke="#666" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="330" y="180" font-size="10" fill="#555">dynamic</text>
<line x1="290" y1="231" x2="200" y2="270" stroke="#999" stroke-width="1.5" stroke-dasharray="4,2" marker-end="url(#arrow)" />
<text x="220" y="255" font-size="10" fill="#555">static</text>
<line x1="350" y1="231" x2="430" y2="270" stroke="#999" stroke-width="1.5" stroke-dasharray="4,2" marker-end="url(#arrow)" />
<text x="380" y="255" font-size="10" fill="#555">static</text>
<text x="20" y="300" font-size="10" fill="#777">solid = /tf (dynamic) dashed = /tf_static</text>

</svg>

### Message Flow

```mermaid
sequenceDiagram
    participant Odom as Odom Node (Broadcaster)
    participant Static as Static Publisher
    participant Topic_tf as /tf topic
    participant Topic_tfs as /tf_static topic
    participant Buffer as tf2 Buffer
    participant Consumer as Consumer Node

    Odom->>Topic_tf: sendTransform(odom->base_link, stamp=t)
    Static->>Topic_tfs: sendTransform(base_link->laser_frame, latched)
    Topic_tf-->>Buffer: TransformListener callback
    Topic_tfs-->>Buffer: TransformListener callback
    Consumer->>Buffer: lookup_transform(map, laser_frame, time)
    Buffer-->>Consumer: interpolated TransformStamped
```

### Practical Considerations

- **Multiple broadcasters for the same frame**: Only one node should broadcast a given `child_frame_id`. Two nodes broadcasting `odom` → `base_link` simultaneously causes the buffer to receive conflicting, interleaved data, producing erratic lookup results. `[Inference]` This is a common source of intermittent TF errors in multi-node robot stacks where responsibility for a frame was not clearly assigned.
- **Broadcast rate**: Dynamic transforms should be published at a rate at least matching the consumer's expected update rate (commonly 20–50 Hz for `odom` → `base_link` in mobile robotics) to avoid extrapolation errors.
- **`use_sim_time`**: When running with simulated clocks (e.g., Gazebo), both broadcaster and listener nodes must have the `use_sim_time` parameter set consistently; a mismatch causes all lookups to fail with extrapolation exceptions since timestamps will be drawn from different clock sources.

**Related Topics**

- tf2 Static vs. Dynamic Transform Trees
- Time Travel and Transform Interpolation in tf2
- The `robot_state_publisher` and URDF-Driven Static Transforms
- Debugging Transform Trees with `tf2_tools view_frames` and `tf2_echo`
- Quaternion Representations and Conversions in ROS2
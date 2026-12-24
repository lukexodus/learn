## TF2 Concepts and Transform Trees


### Overview

`tf2` is ROS2's library for tracking multiple coordinate frames over time and computing transforms between any two of them — answering questions like "where is the camera relative to the robot's base?" or "what was the robot's position relative to the map 2 seconds ago?" It maintains a **transform tree**: a directed, strictly hierarchical structure where every frame has exactly one parent (except the root), and any two frames' relative transform can be computed by traversing the tree between them, composing transforms along the path.

### Frames, Transforms, and the Tree Structure

A **frame** is a named coordinate system (`base_link`, `camera_link`, `map`, `odom`). A **transform** describes the translation and rotation from a parent frame to a child frame at a specific point in time. Collectively, all currently-known transforms form a tree:

```mermaid
flowchart TD
    A[map] --> B[odom]
    B --> C[base_link]
    C --> D[camera_link]
    C --> E[lidar_link]
    C --> F[wheel_left]
    C --> G[wheel_right]
```

Because it is strictly a tree (never a general graph with multiple parents or cycles), the transform between any two frames is unique and computable by finding their common ancestor and composing transforms along both paths — this structural constraint is what makes `tf2`'s lookup efficient and unambiguous, at the cost of requiring careful design to avoid ever publishing two competing parents for the same frame.

### Static vs. Dynamic Transforms

- **Static transforms** — fixed for the lifetime of the system (a camera rigidly mounted to a robot's chassis, a LIDAR's fixed offset from `base_link`). Published once via `/tf_static` with `TRANSIENT_LOCAL` durability, so late-joining subscribers still receive them without needing the publisher to republish continuously.
- **Dynamic transforms** — change over time (the robot's pose in the world as it moves, a moving joint's frame). Published continuously via `/tf`, each with a timestamp reflecting when that particular transform was valid.

`robot_state_publisher` is the most common source of both kinds simultaneously — publishing `/tf_static` for a URDF's `fixed` joints and continuously updated `/tf` for non-`fixed` joints as `/joint_states` arrives.

### The Standard `map` → `odom` → `base_link` Convention

A widely followed convention in ROS2 navigation systems splits the robot's pose into two composed transforms rather than one:

```mermaid
flowchart LR
    A["map (global, may jump)"] -->|"published by localization (AMCL, SLAM)"| B["odom (continuous, drifts)"]
    B -->|"published by odometry source (wheel encoders, IMU fusion)"| C["base_link (robot's physical frame)"]
```

- **`map` → `odom`** — published by a localization system (e.g., AMCL, a SLAM algorithm), corrects for accumulated odometry drift by periodically "jumping" the `odom` frame's estimated position within `map`; this transform can change discontinuously as localization corrects itself
- **`odom` → `base_link`** — published by an odometry source (wheel encoders, IMU-fused estimation), continuous and smooth but drifts unboundedly over time since it has no absolute reference

This split exists because downstream consumers benefit differently from each property: a local motion controller wants continuity (no sudden jumps) even at the cost of long-term drift, while global path planning wants absolute correctness (even if that means occasional discontinuous jumps as localization corrects). Combining both properties into a single frame would force every consumer to accept the worse of the two tradeoffs.

### Looking Up Transforms Programmatically — rclpy

```python
from tf2_ros import TransformListener, Buffer
from tf2_ros import LookupException, ConnectivityException, ExtrapolationException

class FrameListener(Node):
    def __init__(self):
        super().__init__('frame_listener')
        self.tf_buffer = Buffer()
        self.tf_listener = TransformListener(self.tf_buffer, self)

    def get_transform(self):
        try:
            t = self.tf_buffer.lookup_transform(
                'base_link', 'camera_link', rclpy.time.Time())
            return t
        except (LookupException, ConnectivityException, ExtrapolationException) as e:
            self.get_logger().warn(f'Could not transform: {e}')
            return None
```

`Buffer` maintains a rolling window of recently received transforms; `TransformListener` subscribes to `/tf` and `/tf_static`, populating that buffer automatically in the background. `lookup_transform(target_frame, source_frame, time)` queries the buffer, returning the transform needed to convert a point from `source_frame` into `target_frame` — `rclpy.time.Time()` (representing "latest available") is commonly used when the absolute latest known transform is acceptable rather than a specific historical timestamp.

### Looking Up Transforms — rclcpp

```cpp
#include "tf2_ros/transform_listener.h"
#include "tf2_ros/buffer.h"

tf2_ros::Buffer tf_buffer(this->get_clock());
tf2_ros::TransformListener tf_listener(tf_buffer);

try {
  geometry_msgs::msg::TransformStamped transform =
    tf_buffer.lookupTransform("base_link", "camera_link", tf2::TimePointZero);
} catch (const tf2::TransformException & ex) {
  RCLCPP_WARN(this->get_logger(), "Could not transform: %s", ex.what());
}
```

### Broadcasting Transforms

```python
from tf2_ros import TransformBroadcaster
from geometry_msgs.msg import TransformStamped

def broadcast_transform(self):
    t = TransformStamped()
    t.header.stamp = self.get_clock().now().to_msg()
    t.header.frame_id = 'base_link'
    t.child_frame_id = 'sensor_link'
    t.transform.translation.x = 0.1
    t.transform.rotation.w = 1.0
    self.tf_broadcaster.sendTransform(t)
```

`TransformBroadcaster` (dynamic) and `StaticTransformBroadcaster` (static, `/tf_static`) are the publishing-side counterparts — any node needing to announce a frame relationship (a custom sensor mount, a computed localization result) uses one of these rather than manually constructing and publishing `/tf` messages by hand.

### Common Diagnostic Tools

```bash
ros2 run tf2_tools view_frames
ros2 run tf2_ros tf2_echo base_link camera_link
ros2 run rqt_tf_tree rqt_tf_tree
```

`view_frames` generates a static PDF snapshot of the entire currently-active tree; `tf2_echo` continuously prints the live transform between two named frames; `rqt_tf_tree` provides an interactive, continuously updating GUI view — all three are standard first steps when transforms appear missing, delayed, or unexpectedly disconnected.

### TF2 Tree Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Standard TF2 Tree (svg_diagram)</text>
<rect x="240" y="35" width="160" height="35" class="box" />
<text x="270" y="57" class="txt">map</text>
<rect x="240" y="100" width="160" height="35" class="box" />
<text x="265" y="122" class="txt">odom</text>
<rect x="240" y="165" width="160" height="35" class="box" />
<text x="245" y="187" class="txt">base_link</text>
<rect x="60" y="230" width="140" height="35" class="box" />
<text x="75" y="252" class="txt">camera_link</text>
<rect x="440" y="230" width="140" height="35" class="box" />
<text x="455" y="252" class="txt">lidar_link</text>
<line x1="320" y1="70" x2="320" y2="100" stroke="#38bdf8" />
<text x="330" y="90" class="txt">localization (jumps)</text>
<line x1="320" y1="135" x2="320" y2="165" stroke="#38bdf8" />
<text x="330" y="155" class="txt">odometry (drifts, continuous)</text>
<line x1="280" y1="200" x2="150" y2="230" stroke="#38bdf8" />
<line x1="360" y1="200" x2="500" y2="230" stroke="#38bdf8" />
<text x="150" y="220" class="txt">static (fixed)</text>
</svg>

### Common Pitfalls

- Publishing two different transforms for the same frame from separate nodes (e.g., two competing sources both claiming to publish `odom → base_link`), violating the strict single-parent tree constraint and producing undefined/conflicting lookup results
- Requesting a transform at a timestamp too far in the past (older than the buffer's retention window) or too far in the future, raising an `ExtrapolationException` — a common runtime error when a message's timestamp and the transform lookup timestamp are more out of sync than the buffer can accommodate
- Using `rclpy.time.Time()` ("latest available") when a specific historical timestamp (matching a sensor message's own timestamp) is actually required for correctness, silently using a slightly different transform than the one truly valid at the moment the sensor data was captured
- Forgetting `TransformListener` must remain in scope (held as an instance attribute) for as long as transform lookups are needed — an object that goes out of scope stops receiving `/tf` updates, similar to the publisher/subscriber lifetime caveat elsewhere in `rclpy`/`rclcpp`
- Conflating `map`, `odom`, and `base_link`'s distinct roles — treating `odom` as if it were globally accurate (ignoring its inherent drift) or expecting `map → odom` to be perfectly smooth (ignoring that localization corrections can and do introduce discontinuous jumps by design

[Inference] The exact default buffer retention duration for `tf2_ros::Buffer`/`Buffer` and precise extrapolation-tolerance behavior can be configured and has had minor default-value differences across ROS2 distributions, so an application sensitive to exact timing tolerances should explicitly configure and verify buffer duration rather than rely on an assumed default.

**Related Topics**

- Static vs. Dynamic Transform Broadcasting in Depth
- `map`/`odom`/`base_link` Convention in Navigation2
- Time Synchronization and `use_sim_time` Across the TF Tree
- Diagnosing Transform Errors: Lookup, Connectivity, Extrapolation Exceptions
- Robot State and Joint State Publishing
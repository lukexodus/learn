## Time Synchronization Across Transforms

### Overview

Every `TransformStamped` message carries a timestamp representing the instant at which that spatial relationship was valid. Because sensor data, odometry updates, and control loops all arrive asynchronously and at different rates, `tf2` must reconcile lookups requested for a specific point in time against a buffer of transforms published at different, often non-matching, timestamps. This section covers how `tf2` performs time-based interpolation and extrapolation, and the practical patterns used to keep multi-node systems temporally consistent.

### The Timestamp Contract

`header.stamp` on a broadcast `TransformStamped` message must represent the time at which the transform was physically true — not necessarily the wall-clock time at which the message was constructed or sent. For a wheel-odometry broadcaster, this is the time the encoder reading was sampled; for a static mount, it is technically valid for all time, which is why static transforms bypass timestamp interpolation entirely.

$$T_{parent}^{child}(t)$$

A lookup request specifies a `target_frame`, `source_frame`, and query time $t_q$. `tf2` must locate (or synthesize) $T_{target}^{source}(t_q)$ from the discrete set of timestamped samples it has buffered.

### Interpolation Within the Buffer

For dynamic transforms, the `Buffer` stores a time-ordered history (default 10-second window) per edge in the tree. When a lookup falls between two buffered samples, `tf2` performs **linear interpolation** on translation and **spherical linear interpolation (SLERP)** on the rotation quaternion:

$$p(t_q) = p_1 + \frac{t_q - t_1}{t_2 - t_1}(p_2 - p_1)$$

For rotation, SLERP is used instead of linear interpolation because quaternions must remain unit-norm to represent valid rotations — linearly interpolating quaternion components directly would produce a non-normalized, physically invalid intermediate rotation:

$$q(t_q) = \frac{\sin((1-\alpha)\Omega)}{\sin\Omega}q_1 + \frac{\sin(\alpha\Omega)}{\sin\Omega}q_2$$

where $\alpha = \frac{t_q - t_1}{t_2 - t_1}$ and $\Omega$ is the angle between $q_1$ and $q_2$.

**Key Points**

- Interpolation only occurs when $t_q$ falls strictly between two buffered timestamps for that edge.
- If $t_q$ falls outside the buffered range, `tf2` raises `ExtrapolationException` rather than extrapolating beyond known data by default — extrapolation is a data integrity safeguard, not a missing feature.

### Requesting "Latest Available" Time

Passing a zero-value time object (`rclpy.time.Time()` in Python, `tf2::TimePointZero` in C++) instructs `tf2` to skip interpolation and return the most recently buffered transform for that edge, regardless of how old it is:

```python
t = self.buffer.lookup_transform(
    'map', 'base_link',
    rclpy.time.Time())  # latest available, no interpolation
```

This is the common pattern for real-time control loops where using the freshest available data matters more than exact temporal alignment, but it introduces implicit temporal error equal to the age of the most recent sample — this age is not surfaced automatically and should be checked separately if precision matters.

### The `timeout` Parameter and Blocking Waits

Requesting a specific timestamp immediately after a node starts (or immediately after a sensor event) frequently fails because the buffer has not yet accumulated the necessary bracketing samples. The `timeout` argument blocks the calling thread (via an internal condition variable notified on each new transform) until either the required data arrives or the timeout elapses:

```python
from rclpy.duration import Duration

try:
    t = self.buffer.lookup_transform(
        'map', 'laser_frame',
        scan_msg.header.stamp,      # exact sensor timestamp
        timeout=Duration(seconds=0.2))
except TransformException as ex:
    self.get_logger().warn(f'Timed out waiting for transform: {ex}')
```

**Key Points**

- Always query using the sensor message's own `header.stamp` when transforming sensor data (e.g., a `LaserScan` or `PointCloud2`), rather than "now," to correctly account for sensor latency and ensure the transform matches the instant the data was actually captured.
- A `timeout` converts a hard failure into a bounded wait, which is preferable to an application-level retry loop since it avoids busy-polling and unnecessary CPU usage.

### Extrapolation Errors: Future vs. Past

| Error Message Pattern | Meaning | Typical Fix |
| --- | --- | --- |
| `... would require extrapolation into the future` | Query time is newer than the latest buffered sample | Add a bounded `timeout`, or reduce query rate relative to broadcast rate |
| `... would require extrapolation into the past` | Query time is older than the oldest buffered sample (cache expired) | Increase the `Buffer` cache duration, or query sooner after data capture |

The cache duration is configurable at `Buffer` construction:

```python
from rclpy.duration import Duration
self.buffer = Buffer(cache_time=Duration(seconds=30.0))
```

Increasing this window trades memory for tolerance of delayed lookups, useful in systems with variable processing latency (e.g., a perception pipeline that may lag behind sensor capture by several seconds under load).

### Clock Source Consistency (`use_sim_time`)

All timestamp comparisons in `tf2` assume every participating node draws from the same clock source. In simulated environments (e.g., Gazebo), the simulation publishes a `/clock` topic, and every node must set `use_sim_time:=true` to synchronize against it rather than the system wall clock:

```mermaid
flowchart LR
    A[Simulator] -->|publishes| B["/clock topic"]
    B --> C[Broadcaster Node<br/>use_sim_time=true]
    B --> D[Listener Node<br/>use_sim_time=true]
    C -->|"TransformStamped<br/>stamp = sim_time"| E["/tf"]
    D -->|"lookup_transform(t)<br/>t = sim_time"| E
```

If even one node in the pipeline omits `use_sim_time`, its timestamps are drawn from the system wall clock while every other node uses simulated time — these two time bases diverge arbitrarily and immediately produce spurious extrapolation errors that can be difficult to trace, since the transform tree topology itself is entirely correct.

```bash
ros2 param get /my_node use_sim_time
ros2 topic hz /clock
```

### Message Filters for Time-Aligned Sensor Fusion

When a node must wait for a transform to become available *and* process an incoming sensor message together, polling inside the message callback is inefficient. The `tf2_ros::MessageFilter` (via `message_filters`) subscribes to a topic and buffers messages until the required transform is available, then invokes the callback with both:

```cpp
#include "message_filters/subscriber.h"
#include "tf2_ros/message_filter.h"

message_filters::Subscriber<sensor_msgs::msg::LaserScan> scan_sub(node, "scan");
tf2_ros::MessageFilter<sensor_msgs::msg::LaserScan> tf_filter(
    scan_sub, tf_buffer, "map", 10, node);
tf_filter.registerCallback(std::bind(&MyNode::scanCallback, this, std::placeholders::_1));
```

`[Inference]` This pattern is generally preferable to manual `try`/`except` polling loops around `lookup_transform` for high-rate sensor topics, since it avoids repeatedly discarding and reprocessing messages while waiting for a transform, though the exact performance gap depends on message rate and transform update frequency.

**Key Points**

- Interpolation applies only to dynamic transforms; static transforms have no time dimension and always resolve immediately.
- Query using the data's own capture timestamp, not the processing-time "now," when transforming sensor data.
- Clock source mismatches (`use_sim_time`) produce symptoms identical to genuine timing bugs and should be ruled out early in debugging.

**Related Topics**

- Broadcasting and Listening to Transforms
- Debugging Transform Tree Issues
- `message_filters` and Multi-Sensor Time Synchronization
- Quaternion SLERP and Rotation Interpolation Mathematics
- ROS2 `/clock` Topic and Simulated Time Configuration
## Sensor Driver Integration Patterns


### Overview

A sensor driver is the software layer that interfaces with physical sensor hardware — over USB, Ethernet, serial, CAN, or a vendor SDK — and exposes its data to the rest of the ROS2 graph as standard messages on well-known topics. Well-designed driver integration follows conventions that make sensors interchangeable at the application layer: a perception pipeline written against `sensor_msgs/msg/LaserScan` should work identically regardless of which physical lidar vendor produced the data. This section covers the structural patterns, lifecycle conventions, and composability techniques used across mature ROS2 sensor driver packages.

### The Driver Node Pattern

A sensor driver is typically implemented as a single ROS2 node responsible for three concerns: opening and maintaining the hardware connection, converting raw hardware data into standard ROS2 message types, and publishing at an appropriate rate with correctly populated headers.

```mermaid
flowchart TD
    subgraph Driver["Sensor Driver Node"]
        HW[Hardware I/O Layer<br/>USB/Serial/Ethernet/SDK]
        Conv[Message Conversion]
        Pub[Publisher]
    end
    subgraph Hardware["Physical Sensor"]
        Device[Camera/Lidar/IMU Hardware]
    end
    subgraph ROS2["ROS2 Graph"]
        Topic["sensor_msgs/msg/* Topic"]
        TFStatic["Static TF: sensor_frame"]
    end
    Device -->|raw bytes/vendor SDK callback| HW
    HW --> Conv
    Conv --> Pub
    Pub --> Topic
    Driver -.->|declares mounting offset| TFStatic
```

**Key Points**

- Separating the hardware I/O layer from message conversion logic is standard practice, since it allows the conversion and publishing logic to be unit-tested against synthetic raw data without requiring the physical sensor to be connected.
- A driver node should declare and publish its own sensor frame's static transform (or expect it to be declared alongside it, e.g., via a robot's URDF/Xacro), so that consumers can immediately look up `sensor_frame` → `base_link` without depending on a separate, easily-forgotten configuration step.

### Standard Message Types and `header.frame_id`

Correctly populating `header.stamp` and `header.frame_id` on every published message is the single most important convention a driver must follow, since these two fields are what allow `tf2` and time-synchronization tooling (e.g., `message_filters`) to correctly relate sensor data to the rest of the robot's state.

```python
def publish_scan(self, raw_ranges, capture_time):
    msg = LaserScan()
    msg.header.stamp = capture_time      # NOT rclpy "now()" at publish time
    msg.header.frame_id = 'laser_frame'  # must match a real TF frame
    msg.angle_min = self.angle_min
    msg.angle_max = self.angle_max
    msg.range_min = self.range_min
    msg.range_max = self.range_max
    msg.ranges = raw_ranges
    self.publisher.publish(msg)
```

**Key Points**

- `header.stamp` should reflect the time the physical measurement was captured, not the time the message happens to be constructed or published — for a driver with any appreciable internal processing latency, using publish-time instead of capture-time systematically biases every downstream time-based transform lookup.
- `header.frame_id` must exactly match the frame name used in the robot's URDF/SDF and TF tree; a mismatched or default (empty) `frame_id` is a common integration bug that surfaces later as a `tf2` `LookupException` rather than at the driver itself.

### Composable Nodes for Zero-Copy Performance

High-bandwidth sensors (cameras, especially at high resolution/frame rate, and 3D lidar) benefit from being implemented as **composable nodes** (`rclcpp_components`) rather than standalone processes, since composable nodes running in the same process as their consumers can pass messages via intra-process communication, avoiding a serialize/deserialize/copy cycle that a standard inter-process DDS transport would otherwise require.

```cpp
#include "rclcpp_components/register_node_macro.hpp"

namespace my_camera_driver {
class CameraDriverNode : public rclcpp::Node {
  // ... driver implementation
};
}

RCLCPP_COMPONENTS_REGISTER_NODE(my_camera_driver::CameraDriverNode)
```

```xml
<!-- launch composition -->
<node_container pkg="rclcpp_components" exec="component_container" name="perception_container">
  <composable_node pkg="my_camera_driver" plugin="my_camera_driver::CameraDriverNode" name="camera"/>
  <composable_node pkg="my_perception_pkg" plugin="my_perception_pkg::DetectorNode" name="detector"/>
</node_container>
```

**Key Points**

- `[Inference]` The zero-copy benefit of composable nodes is most significant for large messages (raw images, point clouds) published at high rates; for low-bandwidth sensors like a simple IMU or single-point range sensor, the standard DDS transport overhead is unlikely to be a meaningful bottleneck, so the added deployment complexity of composition may not be justified.
- Composing a driver and its immediate consumer into the same container is a deliberate architectural choice that trades some deployment flexibility (they must now run in the same process) for reduced latency and CPU overhead — this tradeoff should be made deliberately per-sensor rather than applied uniformly across a whole system.

### Lifecycle Nodes for Managed Sensor State

Sensor drivers that must support explicit connect/disconnect, calibration, or reconfiguration sequences are commonly implemented as **managed lifecycle nodes** (`rclcpp_lifecycle`), which expose standard `configure`, `activate`, `deactivate`, and `cleanup` transitions rather than doing all hardware setup implicitly in the constructor.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure (open device, allocate buffers)
    Inactive --> Active: activate (start publishing)
    Active --> Inactive: deactivate (stop publishing, keep device open)
    Inactive --> Unconfigured: cleanup (close device)
    Active --> [*]: shutdown
    Inactive --> [*]: shutdown
    Unconfigured --> [*]: shutdown
```

**Key Points**

- The lifecycle pattern allows a supervising process (e.g., a system-wide health monitor or a `nav2`-style bringup manager) to explicitly control when a sensor begins publishing data, which is valuable for sensors requiring a stabilization or calibration period after power-on that should complete before data is trusted by downstream consumers.
- Not every driver needs the full lifecycle pattern; simple sensors with negligible startup overhead are commonly implemented as plain nodes that begin publishing immediately in their constructor, reserving lifecycle management for sensors where explicit staged startup provides a genuine benefit.

### Parameter-Driven Configuration

Mature driver packages expose hardware configuration (resolution, frame rate, exposure, filtering thresholds, frame ID, topic remapping) as ROS2 parameters rather than hardcoded values, allowing the same driver binary to be reused across different physical sensor mounting configurations via a launch-time YAML file:

```yaml
camera_driver:
  ros__parameters:
    frame_id: "camera_optical_frame"
    width: 1280
    height: 720
    fps: 30.0
    exposure_auto: true
```

**Key Points**

- Exposing `frame_id` itself as a parameter (rather than hardcoding it) is what allows the same driver package to be reused across multiple instances of the same sensor type on a single robot (e.g., a front and rear camera), differentiated only by launch-time parameter and topic-remapping configuration.

### Diagnostics Integration

Production-grade drivers commonly publish to `/diagnostics` (via the `diagnostic_updater` package) reporting hardware connection status, data rate, and error conditions, allowing a system-wide diagnostic aggregator to surface sensor health without every consumer needing to independently infer it from data absence or staleness.

```cpp
#include "diagnostic_updater/diagnostic_updater.hpp"

diagnostic_updater::Updater updater(this);
updater.setHardwareID("my_lidar_serial_123");
updater.add("Connection Status", this, &LidarDriver::checkConnection);
```

**Key Points**

- Publishing structured diagnostics is preferable to consumers each independently implementing their own staleness-detection heuristics (e.g., "if no message in N seconds, assume disconnected") since it centralizes sensor health logic in the one place with the most direct knowledge of the hardware's actual state, rather than duplicating imperfect inference logic across every downstream consumer.

### Driver Integration Checklist

| Concern | Convention |
| --- | --- |
| Timestamp | Capture time, not publish time |
| Frame ID | Matches TF tree exactly; exposed as a parameter |
| Message type | Standard `sensor_msgs`/`geometry_msgs` types, not custom types, unless no standard type fits |
| High-bandwidth data | Consider composable node + intra-process comms |
| Startup/calibration | Consider lifecycle node if staged startup matters |
| Configuration | ROS2 parameters, not hardcoded/recompiled values |
| Health reporting | `/diagnostics` via `diagnostic_updater` |

**Related Topics**

- Broadcasting and Listening to Transforms
- Simulating Cameras, Lidar, and IMU
- Time Synchronization Across Transforms
- Composable Nodes and Intra-Process Communication
- ROS2 Lifecycle Node Management
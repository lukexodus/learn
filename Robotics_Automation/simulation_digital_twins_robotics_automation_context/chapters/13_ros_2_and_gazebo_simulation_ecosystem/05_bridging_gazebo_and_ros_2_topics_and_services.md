## Bridging Gazebo and ROS 2 Topics and Services

### Overview

Gazebo's native communication layer, `gz-transport`, is architecturally independent of ROS 2's DDS-based `rclcpp`/`rclpy` messaging — the two systems use different serialization formats (Protobuf-based `gz.msgs` vs. ROS 2 IDL-generated messages), different discovery mechanisms, and different topic naming conventions. `ros_gz_bridge` is the standard translation layer that maps between these two messaging domains, allowing simulated sensor and actuator data published on `gz-transport` topics to appear as native ROS 2 topics (and vice versa), without requiring Gazebo plugins to depend on ROS 2 directly or ROS 2 nodes to depend on `gz-transport`.

### Key Points

- **Message type mapping is explicit, not automatic**: each bridged topic requires a declared correspondence between a `gz.msgs` type and a ROS 2 message type; the bridge only supports a maintained list of type pairs with known-compatible field layouts.
- **Bidirectional or unidirectional per topic**: each bridge entry specifies a direction — `GZ_TO_ROS`, `ROS_TO_GZ`, or bidirectional — allowing fine-grained control over which topics flow which way (e.g., sensor data flows Gazebo→ROS 2, velocity commands flow ROS 2→Gazebo).
- **Runs as a standard ROS 2 node**: the bridge itself (`parameter_bridge` or the newer `ros_gz_bridge` component-based node) is a regular ROS 2 process, so it participates in ROS 2 discovery, respects QoS settings, and can be composed into a larger process via ROS 2 component composition.
- **Services and static topics also bridgeable**: beyond continuous topic streams, discrete service calls (e.g., spawning/deleting entities, setting simulation pose) can be bridged via `ros_gz_bridge`'s service bridging capability.
- **Performance cost at high throughput**: each bridged message is deserialized from one format and re-serialized into the other, which is a measurable per-message cost for very high-frequency or large-payload topics (e.g., raw point clouds, high-resolution camera streams at high frame rates).

### Bridge Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">ros_gz_bridge Translation Architecture (svg_diagram)</text>
<rect x="40" y="80" width="240" height="200" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="160" y="105" font-size="13" text-anchor="middle" font-weight="bold">Gazebo Simulation</text>
<text x="160" y="130" font-size="10" text-anchor="middle">gz-transport domain</text>
<text x="160" y="155" font-size="10" text-anchor="middle">/camera → gz.msgs.Image</text>
<text x="160" y="175" font-size="10" text-anchor="middle">/lidar → gz.msgs.LaserScan</text>
<text x="160" y="195" font-size="10" text-anchor="middle">/model/.../pose → gz.msgs.Pose</text>
<text x="160" y="215" font-size="10" text-anchor="middle">/world/.../control (service)</text>
<text x="160" y="235" font-size="10" text-anchor="middle">→ gz.msgs.WorldControl</text>
<rect x="340" y="120" width="220" height="120" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="450" y="150" font-size="13" text-anchor="middle" font-weight="bold">ros_gz_bridge</text>
<text x="450" y="170" font-size="10" text-anchor="middle">Type-mapped translation</text>
<text x="450" y="185" font-size="10" text-anchor="middle">gz.msgs ⇄ ROS 2 msg/srv</text>
<text x="450" y="205" font-size="10" text-anchor="middle">Per-topic direction control</text>
<text x="450" y="225" font-size="10" text-anchor="middle">Runs as ROS 2 node</text>
<rect x="620" y="80" width="240" height="200" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="740" y="105" font-size="13" text-anchor="middle" font-weight="bold">ROS 2 Graph</text>
<text x="740" y="130" font-size="10" text-anchor="middle">DDS domain</text>
<text x="740" y="155" font-size="10" text-anchor="middle">/camera/image_raw</text>
<text x="740" y="170" font-size="10" text-anchor="middle">sensor_msgs/msg/Image</text>
<text x="740" y="190" font-size="10" text-anchor="middle">/scan</text>
<text x="740" y="205" font-size="10" text-anchor="middle">sensor_msgs/msg/LaserScan</text>
<text x="740" y="225" font-size="10" text-anchor="middle">/cmd_vel (geometry_msgs/Twist)</text>
<line x1="280" y1="160" x2="340" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrowb)" />
<line x1="280" y1="185" x2="340" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#arrowb)" />
<line x1="560" y1="170" x2="620" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrowb)" />
<line x1="560" y1="190" x2="620" y2="190" stroke="#333" stroke-width="1.5" marker-end="url(#arrowb)" />
<line x1="620" y1="230" x2="560" y2="210" stroke="#333" stroke-width="1.5" marker-end="url(#arrowb)" />
<line x1="340" y1="210" x2="280" y2="230" stroke="#333" stroke-width="1.5" marker-end="url(#arrowb)" />
</svg>

### Bridging Methods

There are two primary invocation modes:

**1. Command-line ad hoc bridging** — direct topic-by-topic specification for quick testing:

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /camera@sensor_msgs/msg/Image@gz.msgs.Image \
  /cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist \
  /scan@sensor_msgs/msg/LaserScan@gz.msgs.LaserScan
```

The `@` symbol denotes bidirectional bridging; `[` denotes `GZ_TO_ROS` only; `]` denotes `ROS_TO_GZ` only.

**2. YAML configuration file** — the recommended approach for persistent, multi-topic setups, since it is version-controllable and supports remapping:

```yaml
# bridge_config.yaml
- ros_topic_name: "camera/image_raw"
  gz_topic_name: "camera"
  ros_type_name: "sensor_msgs/msg/Image"
  gz_type_name: "gz.msgs.Image"
  direction: GZ_TO_ROS

- ros_topic_name: "camera/camera_info"
  gz_topic_name: "camera_info"
  ros_type_name: "sensor_msgs/msg/CameraInfo"
  gz_type_name: "gz.msgs.CameraInfo"
  direction: GZ_TO_ROS

- ros_topic_name: "cmd_vel"
  gz_topic_name: "model/mobile_robot/cmd_vel"
  ros_type_name: "geometry_msgs/msg/Twist"
  gz_type_name: "gz.msgs.Twist"
  direction: ROS_TO_GZ

- ros_topic_name: "scan"
  gz_topic_name: "lidar"
  ros_type_name: "sensor_msgs/msg/LaserScan"
  gz_type_name: "gz.msgs.LaserScan"
  direction: GZ_TO_ROS

- ros_topic_name: "clock"
  gz_topic_name: "clock"
  ros_type_name: "rosgraph_msgs/msg/Clock"
  gz_type_name: "gz.msgs.Clock"
  direction: GZ_TO_ROS
```

```bash
ros2 run ros_gz_bridge parameter_bridge --ros-args \
  -p config_file:=/path/to/bridge_config.yaml
```

### Launch-File Integration

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    bridge = Node(
        package='ros_gz_bridge',
        executable='parameter_bridge',
        parameters=[{
            'config_file': '/path/to/bridge_config.yaml',
            'qos_overrides./camera/image_raw.publisher.reliability': 'best_effort',
        }],
        output='screen',
    )
    return LaunchDescription([bridge])
```

QoS can be overridden per bridged topic, which is important since `gz-transport` defaults may not match the QoS expectations of downstream ROS 2 consumers (e.g., a Nav2 costmap subscriber expecting `BEST_EFFORT` sensor QoS).

### Commonly Bridged Message Type Pairs

| ROS 2 Type | Gazebo Type | Typical Topic |
| --- | --- | --- |
| `sensor_msgs/msg/Image` | `gz.msgs.Image` | Camera RGB output |
| `sensor_msgs/msg/CameraInfo` | `gz.msgs.CameraInfo` | Camera intrinsics |
| `sensor_msgs/msg/LaserScan` | `gz.msgs.LaserScan` | 2D LiDAR |
| `sensor_msgs/msg/PointCloud2` | `gz.msgs.PointCloudPacked` | 3D LiDAR / depth camera |
| `sensor_msgs/msg/Imu` | `gz.msgs.IMU` | IMU sensor |
| `nav_msgs/msg/Odometry` | `gz.msgs.Odometry` | Ground-truth or estimated odometry |
| `geometry_msgs/msg/Twist` | `gz.msgs.Twist` | Velocity commands |
| `geometry_msgs/msg/Pose` | `gz.msgs.Pose` | Entity pose |
| `tf2_msgs/msg/TFMessage` | `gz.msgs.Pose_V` | Transform trees |
| `rosgraph_msgs/msg/Clock` | `gz.msgs.Clock` | Simulation clock (for `use_sim_time`) |

### Service Bridging

Beyond topics, discrete Gazebo world operations exposed as `gz-transport` services can be bridged to ROS 2 services via a separate service-bridge mechanism (`ros_gz_bridge`'s service bridging, distinct from the topic `parameter_bridge`):

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /world/default/control@ros_gz_interfaces/srv/ControlWorld
```

```python
# Example: pausing simulation via bridged service from a ROS 2 node
from ros_gz_interfaces.srv import ControlWorld

client = node.create_client(ControlWorld, '/world/default/control')
client.wait_for_service()
request = ControlWorld.Request()
request.world_control.pause = True
future = client.call_async(request)
```

### Bridging Flow

```mermaid
flowchart TD
    A[Gazebo system plugin publishes sensor data<br/>on gz-transport topic] --> B[ros_gz_bridge subscribes<br/>to gz-transport topic]
    B --> C[Deserialize gz.msgs Protobuf message]
    C --> D[Convert fields to matching<br/>ROS 2 message type]
    D --> E[Publish on ROS 2 DDS topic<br/>with configured QoS]
    E --> F[Downstream ROS 2 nodes<br/>consume as native topic]

    G[ROS 2 node publishes command,<br/>e.g. /cmd_vel] --> H[ros_gz_bridge subscribes<br/>via DDS]
    H --> I[Convert to gz.msgs Protobuf format]
    I --> J[Publish on gz-transport topic]
    J --> K[Gazebo control plugin, e.g. DiffDrive,<br/>consumes command]
```

### Simulated Clock Synchronization

For simulated time to correctly drive ROS 2 nodes (rather than wall-clock time), the `/clock` topic must be bridged and all participating ROS 2 nodes configured with `use_sim_time: true`:

```yaml
- ros_topic_name: "clock"
  gz_topic_name: "clock"
  ros_type_name: "rosgraph_msgs/msg/Clock"
  gz_type_name: "gz.msgs.Clock"
  direction: GZ_TO_ROS
```

```python
Node(
    package='my_perception_pkg',
    executable='my_perception_node',
    parameters=[{'use_sim_time': True}],
)
```

Without this, ROS 2 nodes using `rclcpp::Clock`/`rclpy` timers will use wall-clock time even while the simulator runs at a different real-time factor, causing timestamp mismatches in message headers, TF lookups, and rate-dependent control logic.

### Design Considerations

- **Explicit type declaration is a maintenance surface**: adding a new sensor or message type not already in the bridge's supported type list requires either waiting for upstream support or contributing a new type conversion, since the bridge cannot generically convert arbitrary Protobuf/ROS 2 message pairs.
- **Namespace and remapping discipline**: bridged topic names should follow a deliberate ROS 2 naming convention distinct from raw Gazebo topic paths (which include verbose world/model/link path segments), typically achieved via the `ros_topic_name` remapping field in the YAML config.
- **High-throughput topics warrant profiling**: [Inference] for topics such as dense point clouds or high-resolution/high-frame-rate camera feeds, the bridge's serialization/deserialization overhead can become a bottleneck relative to native in-process communication, and should be measured under target load rather than assumed acceptable.
- **Bidirectional topics require care around feedback loops**: a topic bridged bidirectionally where both Gazebo and a ROS 2 node might publish could create message loops or ambiguous authority over a value; unidirectional bridging is preferred wherever the data flow is naturally one-way (most sensor data, most commands).
- **Behavior may vary by Gazebo/ROS 2 version pairing**: [Unverified] supported message type pairs and bridge configuration syntax have evolved across `ros_gz_bridge` releases tied to specific Gazebo/ROS 2 distro combinations; always confirm the type support list against the specific version pairing in use.

### Related Topics

- Gazebo ECS plugin architecture and sensor system plugins
- ROS 2 QoS policy configuration for sensor data streams
- `ros2_control`'s `gz_ros2_control` hardware interface bridging
- TF2 transform tree construction from simulated pose data
- Multi-robot namespacing across bridged topics
- Custom message type bridging and Protobuf-to-IDL conversion
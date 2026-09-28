## ros_gz Bridge for ROS2 Integration

### Overview

`ros_gz_bridge` is the network bridge package that translates messages between the ROS2 graph and Gazebo Transport, the independent pub-sub middleware used internally by Gazebo Sim. Because `gz-sim`'s ECS and messaging layer have no built-in awareness of ROS2, every interaction between a ROS2 node and simulated sensors, actuators, or world state passes through this bridge process. It ships as part of the `ros_gz` metapackage alongside `ros_gz_sim` (launch/spawn utilities) and `ros_gz_image` (image-specific transport helpers).

### Architecture

```mermaid
flowchart LR
    subgraph GZ["Gazebo Transport"]
        GZTopic["gz.msgs.* topics"]
    end
    subgraph Bridge["ros_gz_bridge (parameter_bridge process)"]
        Reg[Type Pairing Table]
        Conv[Message Converter]
    end
    subgraph ROS["ROS2 Graph (DDS)"]
        ROSTopic["ROS2 msg topics"]
    end
    GZTopic <-->|subscribe/publish| Conv
    Conv <-->|subscribe/publish| ROSTopic
    Reg -.->|defines valid pairs| Conv
```

The bridge runs as a standalone ROS2 node (`parameter_bridge`) that simultaneously holds a Gazebo Transport node and a ROS2 node internally, subscribing on one side and republishing on the other for each configured topic pair. It performs no logic beyond type conversion — no filtering, no rate limiting, no coordinate transformation (aside from the specific `override_frame_id` feature covered below).

### Bridge Direction Syntax

Each bridged topic is specified as `<topic>@<ros_type>@<gz_type>` (or with `[`/`]` for one-way), where the ROS type uses `/msg/` package notation and the Gazebo type uses `gz.msgs.*` notation:

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /chatter@std_msgs/msg/String@gz.msgs.StringMsg
```

| Operator | Direction |
| --- | --- |
| `@` | Bidirectional — ROS2 ↔ Gazebo |
| `[` | Gazebo → ROS2 only |
| `]` | ROS2 → Gazebo only |

```bash
# Gazebo -> ROS2 only (e.g. sensor data, world state)
ros2 run ros_gz_bridge parameter_bridge \
  /camera/image@sensor_msgs/msg/Image[gz.msgs.Image

# ROS2 -> Gazebo only (e.g. actuator commands)
ros2 run ros_gz_bridge parameter_bridge \
  /cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist
```

**Key Points**

- One-way bridging in the correct direction avoids unnecessary message traffic and potential feedback loops — a sensor topic bridged bidirectionally would allow a misbehaving ROS2 node to publish fabricated sensor data back into Gazebo Transport, which is rarely desired.
- The internally-replicated topic name on the ROS2 side matches the Gazebo Transport topic name by default; renaming requires either ROS2-side topic remapping or reconfiguring the Gazebo-side `<topic>` in the sensor's SDF declaration.

### Supported Message Type Pairings

The bridge maintains a fixed internal pairing table between ROS2 and Gazebo message types; only registered pairs can be bridged. Representative pairings include:

| ROS2 Type | Gazebo Type |
| --- | --- |
| `std_msgs/msg/String` | `gz.msgs.StringMsg` |
| `std_msgs/msg/Float64` | `gz.msgs.Double` |
| `geometry_msgs/msg/Twist` | `gz.msgs.Twist` |
| `geometry_msgs/msg/Wrench` | `gz.msgs.Wrench` |
| `sensor_msgs/msg/Image` | `gz.msgs.Image` |
| `sensor_msgs/msg/LaserScan` | `gz.msgs.LaserScan` |
| `sensor_msgs/msg/Imu` | `gz.msgs.IMU` |
| `sensor_msgs/msg/PointCloud2` | `gz.msgs.PointCloudPacked` |
| `rosgraph_msgs/msg/Clock` | `gz.msgs.Clock` |
| `tf2_msgs/msg/TFMessage` | `gz.msgs.Pose_V` |

**Key Points**

- Attempting to bridge a ROS2/Gazebo type combination not present in this table fails at bridge startup; new pairings require an upstream contribution to `ros_gz_bridge` itself rather than being user-configurable at runtime.
- `ros2 run ros_gz_bridge parameter_bridge -h` lists the currently compiled-in pairing table for the installed version, which is the authoritative reference over any static documentation since the table has grown across releases.

### Clock Synchronization

Gazebo Sim publishes simulated time on a Gazebo Transport clock topic. If Gazebo detects an existing publisher already present on `/clock` at startup, it publishes only under the fully-qualified `/world/<worldname>/clock` topic instead of the bare `/clock` topic, which is why an explicit unidirectional bridge is standard practice to guarantee ROS2 nodes receive Gazebo as the sole time source:

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock
```

An alternative configuration exists using the bridge's `override_timestamps_with_wall_time` parameter (default `false`), which stamps all outgoing bridged message headers with wall-clock time instead of propagating simulated timestamps — useful specifically when Gazebo must communicate with an external system that expects real time rather than simulated time.

**Key Points**

- Every ROS2 node intended to operate on simulated time must additionally set `use_sim_time:=true`; bridging the `/clock` topic alone does not automatically make consuming nodes honor it.

### Launch-File Integration

The `ros_gz_sim` package provides a launch file wrapper for starting Gazebo Sim from ROS2 launch infrastructure:

```python
from launch import LaunchDescription
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch_ros.actions import Node
from ament_index_python.packages import get_package_share_directory
import os

def generate_launch_description():
    gz_sim = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            os.path.join(get_package_share_directory('ros_gz_sim'),
                         'launch', 'gz_sim.launch.py')),
        launch_arguments={'gz_args': 'my_world.sdf'}.items()
    )

    bridge = Node(
        package='ros_gz_bridge',
        executable='parameter_bridge',
        arguments=[
            '/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock',
            '/cmd_vel@geometry_msgs/msg/Twist]gz.msgs.Twist',
            '/scan@sensor_msgs/msg/LaserScan[gz.msgs.LaserScan',
        ],
        output='screen'
    )

    return LaunchDescription([gz_sim, bridge])
```

**Key Points**

- Bundling multiple topic arguments into a single `parameter_bridge` invocation is preferable to launching one bridge process per topic, since each bridge instance carries its own ROS2 node and DDS discovery overhead.
- Bridge arguments can alternatively be loaded from a YAML configuration file via the `config_file` parameter, which is more maintainable than a long inline argument list once a project bridges more than a handful of topics.

### Spawning Models from ROS2

The `create` executable in `ros_gz_sim` inserts models into a running simulation, sourced from a local file, Gazebo Fuel, or a ROS2 parameter (e.g., a URDF published on `robot_description`):

```bash
ros2 run ros_gz_sim create \
  -world default \
  -file 'https://fuel.ignitionrobotics.org/1.0/openrobotics/models/Gazebo'
```

```bash
ros2 run ros_gz_sim create -world default -topic robot_description
```

### Image Bridging and Frame Conventions

Image and camera-info topics carry an additional consideration beyond generic type conversion: ROS2 image consumers expect frames following REP-103's z-forward optical convention, while Gazebo's native sensor frame typically differs. The bridge exposes an `override_frame_id` parameter specifically to redirect a bridged image/camera-info message's `frame_id` field to a separately-defined optical frame (established via a static transform publisher), rather than requiring the underlying SDF sensor pose itself to be changed.

```bash
ros2 run rqt_image_view rqt_image_view /rgbd_camera/image
```

### Debugging Bridge Connectivity

```mermaid
flowchart TD
    A[No data on ROS2 topic] --> B{gz topic -l shows the Gazebo topic?}
    B -->|No| C[Sensor/publisher not active in Gazebo - check SDF, unpause sim]
    B -->|Yes| D{Bridge process running with correct topic+types?}
    D -->|No| E[Check parameter_bridge arguments and type pairing table]
    D -->|Yes| F{ros2 topic list shows the ROS2 topic?}
    F -->|No| G[Check bridge direction operator - wrong direction silently no-ops]
    F -->|Yes| H[Check QoS compatibility between bridge publisher and subscriber]
```

**Key Points**

- Verifying data exists on the native Gazebo Transport side first (`gz topic -l`, `gz topic -e -t <topic>`) isolates whether an issue is upstream in the simulator or downstream in the bridge/ROS2 configuration — this mirrors the general principle of checking each layer independently rather than debugging end-to-end.
- A bridge direction mismatch (e.g., bridging a sensor topic as ROS2→Gazebo only) fails silently from the ROS2 side's perspective — no error is raised, but the expected topic simply never appears with data, which can be mistaken for a sensor configuration problem.

**Related Topics**

- Modern Gazebo Sim Architecture
- SDF World and Model Format
- Simulating Cameras, Lidar, and IMU
- ROS2 Control Integration with Gazebo Sim (`gz_ros2_control`)
- Broadcasting and Listening to Transforms
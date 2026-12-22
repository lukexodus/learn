## Visualization Tools (Foxglove, PlotJuggler, RViz)


### Purpose and Scope

Robotic systems produce high-rate, multi-modal data: point clouds, camera frames, coordinate transforms, joint states, control signals, and diagnostics. Text logs alone cannot expose problems such as a misaligned sensor frame, an oscillating controller, or a perception pipeline that drifts out of sync. Visualization tools turn the data into spatial and temporal views that a human can inspect.

This reference covers three tools that cover different parts of the problem:

| Tool | Primary strength | Data model | Typical question answered |
| --- | --- | --- | --- |
| **RViz / RViz2** | ROS-native 3D scene and TF inspection | Live ROS topics only | "Is the robot where I think it is, and do my frames line up?" |
| **PlotJuggler** | Fast numeric time-series analysis | Live streams and recorded files | "How did this signal behave over time, and how do two signals relate?" |
| **Foxglove** | Multi-panel, multi-source, sync-aware inspection | Live (WebSocket) and recorded (MCAP) | "What happened across all sensors at time $t$, and can I share it?" |

Behavior, defaults, and feature availability vary by ROS distribution and tool version. Verify specifics against the documentation of the version you deploy.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" role="img" aria-label="Visualization tool landscape">
<rect x="0" y="0" width="760" height="360" fill="#f8f9fb" stroke="#c9ced6" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Visualization Tool Landscape (svg_diagram)</text>
<rect x="40" y="60" width="200" height="90" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="140" y="92" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">RViz2</text>
<text x="140" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">3D scene, TF, markers</text>
<text x="140" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Live ROS graph only</text>
<rect x="280" y="60" width="200" height="90" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="380" y="92" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">PlotJuggler</text>
<text x="380" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Time series, transforms, Lua</text>
<text x="380" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Live + files</text>
<rect x="520" y="60" width="200" height="90" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="620" y="92" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Foxglove</text>
<text x="620" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Panels: 3D, Plot, Image, Log</text>
<text x="620" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Live + MCAP, extensions</text>
<rect x="40" y="220" width="320" height="70" rx="8" fill="#f3e8ff" stroke="#9333ea" />
<text x="200" y="250" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Live robot (ROS 2 graph)</text>
<text x="200" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">DDS topics, TF, parameters</text>
<rect x="400" y="220" width="320" height="70" rx="8" fill="#fee2e2" stroke="#dc2626" />
<text x="560" y="250" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Recorded data</text>
<text x="560" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">rosbag2 (MCAP / SQLite), CSV, ULog</text>
<line x1="140" y1="220" x2="140" y2="150" stroke="#374151" stroke-width="2" />
<line x1="200" y1="220" x2="380" y2="150" stroke="#374151" stroke-width="2" />
<line x1="260" y1="220" x2="560" y2="150" stroke="#374151" stroke-width="2" />
<line x1="470" y1="220" x2="400" y2="150" stroke="#374151" stroke-width="2" stroke-dasharray="6 4" />
<line x1="560" y1="220" x2="620" y2="150" stroke="#374151" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Solid line: live path. Dashed line: recorded-data path.</text>
</svg>

### Foundational Concepts

These concepts underpin all three tools.

- **Topic and message**: In ROS 2, nodes exchange typed messages over named topics using a publish/subscribe pattern. Each visualization tool subscribes to topics or reads them from a recording.
- **rosbag2 and MCAP**: rosbag2 is the ROS 2 recording system. It supports multiple storage backends, including SQLite3 (`.db3`) and MCAP (`.mcap`). MCAP is an open, self-describing container format that stores message schemas alongside the data, so a recording can be decoded without the original message packages.
- **TF2**: The transform library maintains a tree of coordinate frames over time. A pose in frame `base_link` is expressed in frame `map` by chaining transforms along the tree:

$$^{map}T_{base} = {}^{map}T_{odom}\,{}^{odom}T_{base}$$

- **URDF**: An XML robot description of links and joints. RViz and Foxglove can render it as a robot model.
- **QoS (Quality of Service)**: DDS policies such as reliability (`reliable` / `best_effort`), durability (`volatile` / `transient_local`), and history depth. A subscriber with incompatible QoS to a publisher receives no data. This is the most common cause of an "empty" display.
- **Simulated time**: When replaying a recording, nodes and tools should use the `/clock` topic and the parameter `use_sim_time:=true` so that timestamps are consistent.

### Data Flow Overview

```mermaid
flowchart LR
    subgraph Robot
        S[Sensors and Drivers] --> N[ROS 2 Nodes]
        N --> T[(Topics, TF, Params)]
    end
    T -->|DDS| RV[RViz2]
    T -->|ROS 2 plugin| PJ[PlotJuggler]
    T -->|foxglove_bridge WebSocket| FG[Foxglove]
    T -->|ros2 bag record| B[(rosbag2 MCAP)]
    B -->|ros2 bag play| T
    B -->|open file| PJ
    B -->|open file| FG
```

---

### RViz and RViz2

#### Overview

RViz (ROS Visualization) is the standard 3D visualization tool of the ROS ecosystem. RViz2 is the ROS 2 generation. It is a Qt application that renders a 3D scene using OGRE. It displays data by subscribing to live ROS topics and placing the results in a common frame.

Key traits:

- **Plugin architecture**: Displays, tools, panels, and view controllers are plugins loaded through `pluginlib`.
- **Frame-centric**: Everything is drawn relative to a **Fixed Frame**. If the transform from a message's `frame_id` to the Fixed Frame is unavailable, the data is not drawn.
- **Live only**: RViz2 does not read bag files directly. To inspect a recording, replay it with `ros2 bag play` and let RViz2 subscribe to the replayed topics.

#### Installation and Launch

```bash
sudo apt install ros-$ROS_DISTRO-rviz2
ros2 run rviz2 rviz2
ros2 run rviz2 rviz2 -d ~/robot_ws/config/debug.rviz
ros2 run rviz2 rviz2 -d debug.rviz --ros-args -p use_sim_time:=true
```

#### Core Concepts

**Fixed Frame and Target Frame**

- *Fixed Frame* is the world-fixed reference in which data is accumulated and transformed. Choose a frame that does not move relative to the world, typically `map` or `odom`.
- *Target Frame* (in the view settings) is the frame the camera follows. Setting it to `base_link` keeps the robot centered.

**Common Displays**

| Display | Message type | Use |
| --- | --- | --- |
| Grid | n/a | Ground reference |
| TF | `tf2_msgs/TFMessage` | Show frames, axes, and parent/child links |
| RobotModel | URDF via `robot_description` | Render robot links and joints |
| LaserScan | `sensor_msgs/LaserScan` | 2D lidar |
| PointCloud2 | `sensor_msgs/PointCloud2` | 3D lidar, depth cameras |
| Image / Camera | `sensor_msgs/Image` | Camera views, optionally overlaid in 3D |
| Map | `nav_msgs/OccupancyGrid` | Occupancy grid |
| Path | `nav_msgs/Path` | Planned and executed trajectories |
| Odometry | `nav_msgs/Odometry` | Pose history with covariance |
| Pose / PoseArray | `geometry_msgs/Pose*` | Single or multiple poses, such as particle filters |
| Marker / MarkerArray | `visualization_msgs/Marker*` | Custom debug geometry |
| InteractiveMarkers | `visualization_msgs/InteractiveMarker*` | Draggable handles |

**Tools**

- *Move Camera*, *Select*, *Focus Camera*, *Measure*
- *2D Pose Estimate*: publishes an initial pose, typically on `/initialpose`
- *2D Goal Pose*: publishes a navigation goal, typically on `/goal_pose`
- *Publish Point*: publishes a clicked point on `/clicked_point`

**View Controllers**: Orbit, FPS, TopDownOrtho, XYOrbit, and ThirdPersonFollower.

#### QoS Handling

Each topic-based display has QoS settings (Reliability Policy, History Policy, Depth, Durability Policy). Typical correct settings:

| Data | Publisher QoS (typical) | RViz display setting |
| --- | --- | --- |
| Sensor streams (lidar, camera) | `best_effort`, `volatile` | Reliability: Best Effort |
| Map from a map server | `reliable`, `transient_local` | Durability: Transient Local |
| TF (`/tf`) | `reliable`, `volatile` | Default |
| `/tf_static` | `reliable`, `transient_local` | Default |

If a display shows a status warning and no data, compare publisher and subscriber QoS with `ros2 topic info /scan --verbose`.

#### Configuration Files

RViz stores its state in `.rviz` YAML files. They contain displays, topics, colors, view settings, and window layout. Store them in version control with the robot's launch package.

```yaml
Visualization Manager:
  Class: ""
  Displays:
    - Class: rviz_default_plugins/Grid
      Name: Grid
      Enabled: true
    - Class: rviz_default_plugins/TF
      Name: TF
      Enabled: true
    - Class: rviz_default_plugins/LaserScan
      Name: LaserScan
      Enabled: true
      Topic:
        Value: /scan
        Depth: 5
        Reliability Policy: Best Effort
        History Policy: Keep Last
        Durability Policy: Volatile
  Global Options:
    Fixed Frame: map
    Frame Rate: 30
  Views:
    Current:
      Class: rviz_default_plugins/Orbit
```

Generate the file from the GUI via **File → Save Config As**. Hand-written files are fragile because the schema is plugin-defined and varies by version.

#### Launching RViz2 from a Launch File

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    rviz_config = LaunchConfiguration("rviz_config")
    use_sim_time = LaunchConfiguration("use_sim_time")

    return LaunchDescription([
        DeclareLaunchArgument("rviz_config", default_value="/opt/robot/config/debug.rviz"),
        DeclareLaunchArgument("use_sim_time", default_value="false"),
        Node(
            package="rviz2",
            executable="rviz2",
            name="rviz2",
            arguments=["-d", rviz_config],
            parameters=[{"use_sim_time": use_sim_time}],
            output="screen",
        ),
    ])
```

#### Publishing Debug Markers

Markers let application code draw its own geometry, such as goals, obstacles, or planner state.

```python
import rclpy
from rclpy.node import Node
from visualization_msgs.msg import Marker, MarkerArray


class DebugMarkers(Node):
    def __init__(self):
        super().__init__("debug_markers")
        self.pub = self.create_publisher(MarkerArray, "/debug/markers", 10)
        self.create_timer(0.1, self.tick)

    def tick(self):
        stamp = self.get_clock().now().to_msg()

        goal = Marker()
        goal.header.frame_id = "map"
        goal.header.stamp = stamp
        goal.ns = "planner"
        goal.id = 0
        goal.type = Marker.SPHERE
        goal.action = Marker.ADD
        goal.pose.position.x = 2.0
        goal.pose.position.y = 1.0
        goal.pose.orientation.w = 1.0      # zero quaternion is invalid
        goal.scale.x = goal.scale.y = goal.scale.z = 0.3
        goal.color.r = 1.0
        goal.color.a = 1.0                 # alpha 0 is fully transparent
        goal.lifetime.sec = 1              # 0 means "forever"

        label = Marker()
        label.header = goal.header
        label.ns = "planner"
        label.id = 1
        label.type = Marker.TEXT_VIEW_FACING
        label.action = Marker.ADD
        label.pose.position.x = 2.0
        label.pose.position.y = 1.0
        label.pose.position.z = 0.5
        label.pose.orientation.w = 1.0
        label.scale.z = 0.2
        label.color.r = label.color.g = label.color.b = label.color.a = 1.0
        label.text = "goal"
        label.lifetime.sec = 1

        self.pub.publish(MarkerArray(markers=[goal, label]))


def main():
    rclpy.init()
    rclpy.spin(DebugMarkers())


if __name__ == "__main__":
    main()
```

**Key Points (markers)**

- A marker is identified by the pair (`ns`, `id`). Reusing the pair updates the marker rather than adding a new one.
- Use `Marker.DELETEALL` to clear stale markers.
- Always set a valid `frame_id`, a non-zero alpha, and a normalized orientation quaternion.

#### Diagnosing TF Problems

```bash
ros2 run tf2_tools view_frames
ros2 run tf2_ros tf2_echo map base_link
ros2 topic echo /tf_static --once
ros2 topic hz /tf
```

| RViz symptom | Likely cause |
| --- | --- |
| "Fixed Frame [map] does not exist" | No node publishes the frame, or `use_sim_time` is mismatched |
| "Message Filter dropping message" | Transform not available at message timestamp, or clock mismatch |
| Data drawn at the wrong place | Wrong `frame_id` in the message, or incorrect static transform |
| Display shows nothing but status is OK | Alpha, size, or decay-time settings; data outside the camera view |

#### Performance Tips

- Reduce point cloud *Size*, set *Style* to Points or Flat Squares, and lower *Decay Time*.
- Lower the display's queue depth and the global *Frame Rate*.
- Avoid running RViz2 on the robot's main compute board. Run it on an operator workstation connected over the network.
- Disable unused displays instead of deleting them, so the layout stays reusable.

#### Extending RViz

New displays are written as `pluginlib` plugins that derive from `rviz_common::Display` (C++). They are registered through an exported plugin description XML file. Use this path only for visualizations that Markers cannot express, because plugins are compiled against a specific RViz version.

#### Limitations

- No time-series plotting and no timeline scrubbing.
- Cannot open bag files directly.
- Network use is heavy because it uses raw DDS topics, and Wi-Fi links often struggle with large messages.
- Remote use needs X forwarding, VNC, or a display container.

---

### PlotJuggler

#### Overview

PlotJuggler is a Qt-based tool for visualizing and analyzing time series. It uses a drag-and-drop workflow and OpenGL rendering. According to the project, it can handle thousands of time series and millions of samples, can load files or connect to streams, and can be extended with plugins.

Its data sources include CSV files, PX4 ULog files, and streaming protocols such as MQTT, WebSockets, ZeroMQ, and UDP, with support for formats like JSON, CBOR, BSON, and MessagePack. It also integrates with ROS, supporting both ROS 1 and ROS 2 bags and live topics. [github](https://github.com/sfuhrer/PlotJuggler)[github](https://github.com/nuclearsandwich-ros/plotjuggler-release)

PlotJuggler is released under the Mozilla Public License 2.0, which allows closed-source plugins, although some dependencies such as Qt fall under the LGPL. [ros](https://docs.ros.org/en/jazzy/p/plotjuggler)

#### Installation

```bash
sudo apt install ros-$ROS_DISTRO-plotjuggler-ros
sudo snap install plotjuggler
ros2 run plotjuggler plotjuggler
```

The snap build works with ROS 2 with some limitations, and binary installers (AppImage, Windows, macOS, and Debian packages) are published on the release page. The ROS-specific plugins live in a separate repository (`plotjuggler-ros-plugins`), which matters when compiling from source. If the ROS data-source options are missing, the usual cause is a build or package that lacks the ROS plugins. [ros](https://docs.ros.org/en/jazzy/p/plotjuggler)[ros](https://docs.ros.org/en/jazzy/p/plotjuggler)

#### Basic Workflow

1. **Choose a data source**: *Data → Load data* for a file (CSV, rosbag, ULog), or select a streaming plugin in the *Streaming* section and press **Start**.
2. **Select topics**: for ROS 2, pick topics and fields. Select only what you need, because large messages inflate memory.
3. **Drag fields onto a plot**: each numeric leaf of a message appears in the left-hand tree. Drag one or more onto the canvas.
4. **Arrange the layout**: split plots, group them in tabs, and link time axes.
5. **Inspect**: use the time tracker (a vertical cursor) to read values across all plots at the same timestamp.
6. **Save the layout**: export an XML layout to reuse across sessions.

**XY plots**: dragging a field with the right mouse button (or `Alt` drag, version-dependent) creates an XY plot. For example, plot `pose.position.y` against `pose.position.x` to see a trajectory.

#### Streaming ROS 2 Topics

The ROS 2 topic subscriber plugin lets you choose topics at connection time. Important options:

- **Buffer length (seconds)**: how much history is retained. A long buffer on high-rate topics increases memory use.
- **Use header stamp**: use the message `header.stamp` as the time axis rather than the arrival time. This is usually the right choice for sensor data because arrival time includes network jitter.
- **Discard large arrays**: prevents very large array fields (images, point clouds) from being expanded into time series.
- **Renaming rules**: normalize names, for example to strip leading namespaces.

**Key Points**

- Plotting by receive time shows transport jitter. Plotting by header stamp shows sensor timing.
- PlotJuggler plots numeric fields. It is not an image or point cloud viewer.

#### Transform Editor

The Transform Editor applies per-series transforms in the UI. Commonly used ones are:

- First derivative and integral
- Moving average, moving variance, and moving RMS
- Scale / offset
- Outlier removal
- Absolute value

The exact set depends on the PlotJuggler version. The underlying math is standard:

$$\dot{x}_k \approx \frac{x_k - x_{k-1}}{t_k - t_{k-1}}$$



$$\bar{x}_k = \frac{1}{N}\sum_{i=0}^{N-1} x_{k-i}$$

The numerical derivative amplifies noise, so apply a moving average before differentiating noisy signals such as encoder ticks.

#### Custom Function Editor (Lua)

The Custom Function Editor supports multi-input, single-output functions written in a Lua-based scripting language. In the editor, the selected series provides the variables `time` and `value`. Additional series, once added as sources, are exposed as `v1`, `v2`, and so on (names are UI-defined, so check the editor's help text in your version). [github](https://github.com/nuclearsandwich-ros/plotjuggler-release)

**Example**: planar speed from odometry components. Select `/odom/twist/twist/linear/x` as the main series and add `/odom/twist/twist/linear/y` as the first additional series.

```lua
-- Function body
return math.sqrt(value * value + v1 * v1)
```

**Example**: running low-pass filter using global state. In the *Global code* box define the persistent variable, then use it in the function.

```lua
-- Global code
alpha = 0.1
prev = nil
```

```lua
-- Function body
if prev == nil then
  prev = value
end
prev = alpha * value + (1 - alpha) * prev
return prev
```

The filter implements the exponential moving average:

$$y_k = \alpha x_k + (1-\alpha)\,y_{k-1}$$

Behavior of global-variable persistence across re-evaluation can vary by version [Unverified], so test the filter on a known signal before trusting it.

#### Republishing and Reactive Tools

- **Republishing**: PlotJuggler can republish data loaded from a file onto live topics through a publisher plugin. This allows synchronized playback to other tools such as RViz2.
- **Reactive scripting**: newer releases include Lua-based reactive scripts that run when the time cursor moves [Unverified for a specific version]. Check the release notes of your build.

#### Command-Line Usage

```bash
ros2 run plotjuggler plotjuggler --help
ros2 run plotjuggler plotjuggler -n -d run_042.mcap -l pid_tuning.xml
```

Flag names such as `-n` (no recent files), `-d` (data file), and `-l` (layout) are version-dependent. Confirm with `--help`.

#### Typical Analyses

| Task | Approach |
| --- | --- |
| PID tuning | Plot setpoint, measurement, and output together. Look at overshoot, settling time, and oscillation |
| IMU noise | Plot raw accelerations. Apply a moving RMS to see noise floor changes |
| Timestamp jitter | Plot the derivative of `header.stamp` (the period) and compare against the nominal period |
| Latency | Add a custom function: `value - v1` where `v1` is a downstream timestamp |
| Run comparison | Load two recordings, apply a time offset to align events, and overlay |
| Trajectory | XY plot of position, colored or segmented by time |

#### Limitations

- Numeric time series only. No native 3D, image, or map view.
- Large bags consume memory because loaded series are held in RAM.
- A snap build may lack features present in a source build with all ROS plugins.

---

### Foxglove

#### Overview

Foxglove is a visualization and data platform for robotics. Its main pieces are:

- **The Foxglove app** (desktop and web) with configurable panels and saved layouts
- **`foxglove_bridge`**, a WebSocket server for live ROS data
- **The Foxglove WebSocket protocol** and **MCAP**, both open specifications
- **SDKs** for logging and streaming from non-ROS systems
- **Extensions** for custom panels, message converters, and topic aliases
- **Cloud services** for storing, streaming, and sharing robot data

Foxglove supports two ways to visualize ROS 2: a live connection through the Foxglove Bridge, or opening recorded `.mcap` files. [foxglove](https://docs.foxglove.dev/docs/getting-started/frameworks/ros2?modality=recorded)

Product packaging, pricing, and licensing of the Foxglove app have changed over time. The app's source availability has changed since earlier open-source releases, and community forks of the earlier open-source code exist [Unverified, check current status and licensing before adopting a fork].

#### Live Connection with foxglove_bridge

`foxglove_bridge` is a C++ node that exposes the ROS graph over WebSocket.

```bash
sudo apt install ros-$ROS_DISTRO-foxglove-bridge
ros2 launch foxglove_bridge foxglove_bridge_launch.xml
```

By default the bridge subscribes to all topics in the ROS system and makes them available to Foxglove. For robot-side deployment, add it to the launch file so it starts whenever the robot is on. [foxglove](https://docs.foxglove.dev/docs/getting-started/ros2)[foxglove](https://docs.foxglove.dev/docs/getting-started/frameworks/ros2?modality=recorded)

In the app, choose **Open connection → Foxglove WebSocket** and enter `ws://ROBOT_IP:8765` (or `ws://localhost:8765` when running on the same machine).

Foxglove can connect to rosbridge too, but the Foxglove team recommends the Foxglove Bridge for better features, performance, and stability. Rosbridge needs only a single open port, and the native ROS 2 connection option is hidden behind a feature flag in recent releases. [foxglove](https://docs.foxglove.dev/docs/getting-started/frameworks/ros2?modality=recorded)[foxglove](https://docs.foxglove.dev/docs/connecting-to-data/frameworks/ros2)

**Why the Foxglove WebSocket protocol rather than rosbridge**

The Foxglove WebSocket protocol is similar to rosbridge but adds support for more schema formats (such as ROS 2 `.msg` and `.idl`), parameters, graph introspection, and non-ROS systems. It also supports publishing back to the ROS stack and reading and setting ROS parameters. [ros](https://docs.ros.org/en/iron/p/foxglove_bridge/standard_docs/README.html)[foxglove](https://docs.foxglove.dev/docs/connecting-to-data/frameworks/ros2)

#### Bridge Configuration

```bash
ros2 launch foxglove_bridge foxglove_bridge_launch.xml \
  port:=8765 \
  topic_whitelist:="['^/scan$','^/odom$','^/tf.*','^/camera/.*compressed$']" \
  send_buffer_limit:=20000000
```

| Parameter | Meaning | Notes |
| --- | --- | --- |
| `port` | TCP port for the WebSocket server | Defaults to 8765; 0 selects a random port. |
| `address` | Bind address | Use `127.0.0.1` to accept only local connections (default can listen on all interfaces) |
| `send_buffer_limit` | Per-connection send buffer in bytes | Messages are dropped when the buffer is full to avoid delivering stale data; the default is about 10 MB. |
| `topic_whitelist` | Regex list of topics to expose | Reduces bandwidth and exposure |
| `asset_uri_allowlist` | URIs the bridge may serve (for example URDF meshes) | See security note below |
| `certfile`, `keyfile`, `tls` | Enable `wss://` | Needed for HTTPS web app use against remote hosts [ros](https://docs.ros.org/en/iron/p/foxglove_bridge/standard_docs/README.html)[ros](https://docs.ros.org/en/iron/p/foxglove_bridge/standard_docs/README.html) |

Parameter names and defaults can change between releases. Check the README of the installed distribution.

**Security note**: The bridge resolves `package://`, `file://`, and `http(s)://` URIs through the resource retriever, so the allowlist must be configured carefully to avoid exposing confidential files over the WebSocket. Do not expose the bridge port to the public internet. Prefer an SSH tunnel: [ros](https://docs.ros.org/en/iron/p/foxglove_bridge/standard_docs/README.html)

```bash
ssh -N -L 8765:localhost:8765 user@robot
# then connect Foxglove to ws://localhost:8765
```

#### WebSocket Protocol Flow

```mermaid
sequenceDiagram
    participant C as Foxglove App
    participant S as foxglove_bridge
    C->>S: WebSocket connect (subprotocol foxglove.websocket.v1)
    S-->>C: serverInfo (capabilities, session ID)
    S-->>C: advertise (channels: topic, encoding, schema)
    C->>S: subscribe (channel IDs, subscription IDs)
    loop while subscribed
        S-->>C: messageData (binary: subscription ID, timestamp, payload)
    end
    C->>S: unsubscribe
```

Each advertised channel carries its schema, which is why panels can decode custom message types without local copies of the message packages.

#### Recorded Data with MCAP

SQLite3 (`.db3`) bags do not store message definitions, so custom message types cannot easily be played back, whereas MCAP files include them. [foxglove](https://docs.foxglove.dev/docs/getting-started/frameworks/ros2?modality=recorded)

```bash
sudo apt install ros-$ROS_DISTRO-rosbag2-storage-mcap
ros2 bag record -s mcap -a -o run_042
ros2 bag record -s mcap --storage-preset-profile zstd_fast /scan /odom /tf /tf_static
mcap info run_042/run_042_0.mcap
mcap convert old_run.db3 old_run.mcap
mcap doctor run_042/run_042_0.mcap
```

The `mcap convert` command searches `$AMENT_PREFIX_PATH` for message definitions, and you can add extra search paths with the `--ament-prefix-path` option. Compression presets such as `zstd_fast` depend on the installed `rosbag2_storage_mcap` version. [foxglove](https://docs.foxglove.dev/docs/getting-started/frameworks/ros2)

For replay with other tools or for simulation-style playback:

```bash
ros2 bag play run_042 --clock --loop
```

#### Panels

| Panel | Purpose |
| --- | --- |
| 3D | Point clouds, markers, TF, URDF, images projected in 3D, occupancy grids |
| Image | Camera streams with annotation overlays |
| Plot | Time series, with x-axis by timestamp, index, or another field |
| State Transitions | Discrete state changes over time |
| Raw Messages | Full message inspection |
| Log | Human-readable log messages (`/rosout`, `foxglove.Log`) |
| Map | Geographic position from `foxglove.LocationFix` |
| Table, Topic Graph, Diagnostics | Tabular view, node/topic graph, `diagnostic_msgs` views |
| Parameters, Publish, Service Call, Teleop | Interact with a live system |
| Data Source Info | Topic list with counts and time ranges |

A **layout** is a saved arrangement of panels and their settings. Layouts can be exported as JSON and shared with a team, which makes debugging setups reproducible.

**Variables**: layouts can define global variables (for example a selected frame name) that panels and scripts read, allowing one layout to adapt to several robots.

#### User Scripts

User scripts are TypeScript functions that transform messages into a new output topic; they are saved with a layout and only execute when the output topic is used by a panel. They handle both frame-by-frame playback and full-range loading for panels such as Plot. [foxglove](https://docs.foxglove.dev/docs/visualization/user-scripts)

```typescript
import { Input } from "./types";

type Output = { magnitude: number };

export const inputs = ["/imu/data"];
export const output = "/derived/accel_magnitude";

export default function script(event: Input<"/imu/data">): Output {
  const a = event.message.linear_acceleration;
  return { magnitude: Math.sqrt(a.x * a.x + a.y * a.y + a.z * a.z) };
}
```

Debugging tip: `log()` output does not appear when a Plot panel invokes the script across the whole range, so inspect the output topic in a Raw Messages panel instead. [foxglove](https://docs.foxglove.dev/docs/visualization/user-scripts)

#### Extensions

Extensions can add custom panels, message converters, topic aliases, data loaders (WASM binaries that read custom file formats), and reusable user-script utilities. They are written in JavaScript or TypeScript and packaged as `.foxe` files. [foxglove](https://docs.foxglove.dev/docs/extensions)

**Custom panel skeleton**

```typescript
import { ExtensionContext, PanelExtensionContext } from "@foxglove/extension";

function initPanel(context: PanelExtensionContext): () => void {
  context.watch("currentFrame");
  context.subscribe([{ topic: "/odom" }]);

  context.onRender = (renderState, done) => {
    const frame = renderState.currentFrame ?? [];
    // update DOM here using the latest messages
    done();
  };

  return () => {
    // cleanup
  };
}

export function activate(extensionContext: ExtensionContext): void {
  extensionContext.registerPanel({ name: "example-panel", initPanel });
}
```

**Schema converter** (maps a custom message to a built-in Foxglove schema, so built-in panels can display it)

```typescript
export function activate(extensionContext: ExtensionContext): void {
  extensionContext.registerMessageConverter({
    type: "schema",
    fromSchemaName: "sensors.MyGps",
    toSchemaName: "foxglove.LocationFix",
    converter: (msg: { lat: number; lon: number; alt: number }) => ({
      latitude: msg.lat,
      longitude: msg.lon,
      altitude: msg.alt,
      frame_id: "gps",
      position_covariance: [0, 0, 0, 0, 0, 0, 0, 0, 0],
      position_covariance_type: 0,
    }),
  });
}
```

Message converters run on demand, only when a panel subscribes to the topic. Topic converters, a newer extension type, are similar to user scripts but work across layouts and support code reuse, development in an IDE, and third-party modules. Use a user script for quick, layout-local experiments and a topic converter for logic shared across a team. [foxglove](https://docs.foxglove.dev/docs/extensions)[foxglove](https://docs.foxglove.dev/changelog/page/5)

#### Foxglove SDK (Non-ROS and Custom Logging)

The Foxglove SDK provides Rust, Python, and C++ APIs. It lets any process write MCAP files and/or serve a live WebSocket stream without ROS. The sketch below shows the general shape in Python. The SDK is pre-1.0 [Unverified for current releases], so verify function names against its reference. [foxglove](https://docs.foxglove.dev/changelog/page/5)

```python
import math
import time

import foxglove

server = foxglove.start_server()                    # live WebSocket server
writer = foxglove.open_mcap("run_042.mcap", allow_overwrite=True)

t0 = time.time()
try:
    while time.time() - t0 < 10.0:
        t = time.time() - t0
        foxglove.log("/controller/state", {
            "setpoint": 1.0,
            "measurement": 1.0 - math.exp(-t),
            "output": 0.5 * math.exp(-t),
        })
        time.sleep(0.02)
finally:
    writer.close()
    server.stop()
```

This pattern is useful for PLC bridges, embedded controllers, simulation tools, and test rigs that are not ROS nodes. A single process can write the MCAP file and serve the live stream at once.

#### Bandwidth Planning for Live Streaming

The aggregate network load of a live session is the sum of per-topic data rates:

$$B = \sum_{i} f_i \, s_i$$

where $f_i$ is the publish rate (Hz) and $s_i$ the average message size (bytes).

**Example**: one raw `rgb8` 1920×1080 camera at 30 Hz.

$$B = 30 \times (1920 \times 1080 \times 3) = 186{,}624{,}000 \ \text{B/s} \approx 1.49 \ \text{Gbit/s}$$

Streaming that over Wi-Fi is impractical. Publishing a JPEG-compressed image (`sensor_msgs/CompressedImage`) reduces the rate to roughly tens of Mbit/s depending on content and quality [Inference: the exact value depends on scene content and compression settings]. Practical rules:

- Stream compressed images, or downsampled point clouds, to the visualization client.
- Use `topic_whitelist` so only visualized topics cross the network.
- Keep the full-fidelity data in the on-robot recording.

#### Browser Considerations

A web app served over HTTPS generally cannot connect to an insecure `ws://` endpoint on a non-local host because of browser mixed-content rules (`localhost` is typically exempt). Use the desktop app, a `wss://` endpoint with TLS configured on the bridge, or an SSH tunnel to `localhost`.

#### Limitations

- Does not replace RViz2 for interactive tools such as the *2D Goal Pose* workflow or interactive markers (support varies by version).
- Dependence on vendor-specific packaging, account, and cloud features for some functions. Evaluate against your organization's data-handling policy.
- Dropped messages under bandwidth pressure are by design. The bridge favors fresh data.

---

### Choosing the Right Tool

| Need | Best choice | Reason |
| --- | --- | --- |
| Debug a TF tree or sensor mounting | RViz2 | Native TF display and frame diagnostics |
| Tune a controller from logged data | PlotJuggler | Fast plotting, transforms, scripted derived signals |
| Inspect a field failure from a log file | Foxglove | MCAP with embedded schemas, synchronized panels |
| Remote debugging of a robot over a network | Foxglove | WebSocket, topic filtering, drop-on-congestion design |
| Quick custom 3D overlay from code | RViz2 markers | Simple publisher |
| Compare two runs numerically | PlotJuggler | Overlay with time offset |
| Share a reproducible view with a team | Foxglove layouts, or a committed `.rviz` / PlotJuggler XML | Versionable configuration |
| Visualize a non-ROS system | Foxglove SDK, or PlotJuggler streaming plugins | Not tied to ROS |

These tools are complementary. A common workflow records once to MCAP, uses Foxglove for broad inspection, PlotJuggler for quantitative signal analysis, and RViz2 (with `ros2 bag play`) for ROS-native TF and navigation debugging.

---

### Observability Integration Patterns

#### Record-First Pattern

Run an always-on or trigger-based recorder on the robot with a curated topic list. Visualize afterwards. This avoids dependence on network quality during the incident.

```bash
ros2 bag record -s mcap --storage-preset-profile zstd_fast \
  --max-bag-duration 300 -o /data/logs/run \
  /tf /tf_static /scan /odom /imu/data /diagnostics /rosout /camera/image/compressed
```

#### Reproducible Views as Code

Commit view configurations next to the code:



```
robot_ws/src/robot_bringup/
├── launch/debug.launch.py
└── config/
    ├── debug.rviz                  # RViz2 layout
    ├── pid_tuning.xml              # PlotJuggler layout
    └── foxglove_layout.json        # Foxglove layout export
```

#### Combined Bring-Up Launch

```python
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package="foxglove_bridge",
            executable="foxglove_bridge",
            parameters=[{
                "port": 8765,
                "topic_whitelist": ["^/scan$", "^/odom$", "^/tf.*", "^/diagnostics$"],
            }],
            output="screen",
        ),
        Node(
            package="rviz2",
            executable="rviz2",
            arguments=["-d", "/opt/robot/config/debug.rviz"],
            output="screen",
        ),
    ])
```

#### Diagnostics Visualization

Nodes can publish `diagnostic_msgs/DiagnosticArray` on `/diagnostics`. Foxglove's Diagnostics panels show status levels, and PlotJuggler can plot numeric `KeyValue` entries after they are expanded into series. RViz2 has no native diagnostics display.

#### Time Handling During Replay

```bash
ros2 bag play run_042 --clock
ros2 run rviz2 rviz2 -d debug.rviz --ros-args -p use_sim_time:=true
```

If one component uses wall time and another uses `/clock`, transforms appear "from the future" or "too old," and displays go blank.

#### Containers and Headless Use

RViz2 in a container needs access to the host display:

```bash
xhost +local:docker
docker run --rm -it --net=host \
  -e DISPLAY=$DISPLAY -e QT_X11_NO_MITSHM=1 \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  robot-dev:latest ros2 run rviz2 rviz2
```

For automated screenshots in CI, run under a virtual X server such as `xvfb-run`. OpenGL driver support in headless environments varies [Inference: software rendering with Mesa is commonly used but is slow].

---

### End-to-End Example: Mobile Robot Diagnosis

**Scenario**: A differential-drive robot with a 2D lidar, wheel odometry, and an IMU drifts to the left during autonomous navigation.

**Steps**

1. Record a run on the robot:

```bash
ros2 bag record -s mcap -o drift_run /tf /tf_static /scan /odom /imu/data /cmd_vel
```

2. Open the MCAP file in Foxglove. Add a 3D panel (scan, TF, URDF), a Plot panel with `/cmd_vel.angular.z` and `/odom.twist.twist.angular.z`, and a Raw Messages panel. Scrub the timeline to confirm the commanded and measured turn rates diverge.
3. Open the same file in PlotJuggler. Plot `/imu/data.angular_velocity.z` against `/odom.twist.twist.angular.z`. Apply a moving average to each and compute the difference with a custom function:

```lua
return value - v1
```

4. A persistent non-zero difference suggests a calibration error in wheel separation or radius, rather than random noise [Inference: other causes such as wheel slip are possible and require additional evidence].
5. Replay with `ros2 bag play drift_run --clock` and open RViz2 with `use_sim_time:=true` to check that `base_link` and `laser` frames are consistent with the physical mounting.

**Output**: Evidence of a systematic yaw-rate bias in odometry relative to the IMU, plus a confirmed frame layout. The fix is to recalibrate the odometry parameters and re-run the same recording-and-analysis workflow to verify improvement.

---

### Troubleshooting Reference

| Tool | Symptom | Checks |
| --- | --- | --- |
| RViz2 | Display empty, no error | QoS mismatch (`ros2 topic info -v`), Fixed Frame, alpha/size, `use_sim_time` |
| RViz2 | Robot model white or missing | `robot_description` parameter, `robot_state_publisher` running, mesh URIs resolvable |
| RViz2 | High CPU and lag | Reduce point cloud size and decay, lower frame rate, reduce displays |
| PlotJuggler | ROS 2 streaming option missing | Install `ros-$ROS_DISTRO-plotjuggler-ros`, or build with ROS plugins |
| PlotJuggler | X-axis looks jittery | Enable header stamp as time source |
| PlotJuggler | Out of memory | Lower buffer length, load fewer topics, discard large arrays |
| Foxglove | Cannot connect | Bridge running, port reachable, firewall, `ws` vs `wss`, SSH tunnel |
| Foxglove | Gaps in streamed data | Send buffer exceeded; lower topic rate, compress, or whitelist fewer topics |
| Foxglove | Custom messages not decoded from a file | Recording was `.db3`; convert to MCAP with message definitions available |
| Foxglove | Mesh/URDF not loading | Asset URI allowlist, package resolvability on the bridge host |

---

### Best Practices

- Record with MCAP so recordings are self-describing and portable.
- Use compressed image topics for any network-based visualization.
- Keep visualization on a separate machine from latency-sensitive control computers.
- Restrict network exposure of the bridge (`address`, `topic_whitelist`, asset allowlist, TLS, tunnels).
- Version-control layouts and configuration files.
- Use the header timestamp as the time axis when analyzing sensor behavior.
- Document the frame tree and QoS conventions of the system so display settings are predictable.
- Treat visualization as a diagnostic aid. Complement it with structured logs, metrics, and automated checks for anything that must be monitored continuously.

### Common Pitfalls

- Choosing a moving frame (such as `base_link`) as RViz's Fixed Frame, which makes trails and accumulated data smear.
- Leaving marker alpha at 0 or the orientation quaternion at all zeros.
- Comparing signals recorded with different clock sources.
- Differentiating noisy data without smoothing.
- Exposing a debugging bridge on an untrusted network.
- Assuming a `.db3` bag will display custom message types in a tool that has no access to the original message packages.

---

**Key Points**

- RViz2 answers spatial and TF questions on a live ROS graph. PlotJuggler answers quantitative, temporal questions. Foxglove unifies live and recorded multi-modal inspection with sharable layouts and extensions.
- QoS compatibility, frame availability, and time-source consistency determine whether data appears at all.
- MCAP carries message schemas, which makes recordings portable across tools.
- Bandwidth is $B = \sum_i f_i s_i$, so compress or filter before streaming over a network.
- Commit tool configuration files alongside the code to keep diagnostics reproducible.

**Conclusion**

No single visualization tool covers all diagnostic needs. A practical observability workflow records data in a self-describing format, uses a bridge or recorder for access, and chooses RViz2, PlotJuggler, or Foxglove according to whether the question is spatial, numeric, or cross-modal.

**Related Topics**

- MCAP file format internals (chunks, indexes, channels, schemas) and the `mcap` CLI
- rosbag2 recording configuration, splitting, compression, and storage plugins
- TF2 debugging and frame-tree design
- QoS profiles and DDS tuning for sensor data
- ROS 2 logging (`rcl` logging, `/rosout`) and structured logging
- `diagnostic_updater`, `diagnostic_aggregator`, and `rqt_robot_monitor`
- Foxglove extension development and `@foxglove/schemas`
- Foxglove SDK integration for non-ROS controllers
- PlotJuggler plugin development with the sample-plugins repository
- Remote visualization security (TLS, tunnels, authentication)
- Metrics and tracing for robotics (Prometheus, OpenTelemetry, `ros2_tracing`)
- Automated regression checks that analyze recordings in CI
## Visualization Tools


### Overview

Robotic systems produce data that is hard to judge from numbers alone: point clouds, occupancy grids, coordinate frames, trajectories, joint states, camera images, and diagnostic signals. **Visualization tools** render this data so a developer can confirm that sensors, transforms, estimators, and planners behave as intended. They are used during development, debugging, calibration, field testing, and post-mortem analysis of recorded data.

In ROS 2, visualization tools are ordinary ROS 2 nodes or applications that subscribe to topics (and sometimes call services or set parameters). They fall into four groups:

- **3D scene visualizers**: RViz2, which renders transforms, sensor data, robot models, maps, and markers in a single scene.
- **Plugin-based GUI frameworks and plotting tools**: `rqt` and its plugins, plus time-series tools such as PlotJuggler.
- **Graph and structure viewers**: `rqt_graph`, `rqt_tf_tree`, and `tf2_tools view_frames`.
- **Web and cross-platform tools**: Foxglove Studio (through `foxglove_bridge`), and simulators with built-in visualization (Gazebo, Webots, Isaac Sim).

**Key Points**

- Visualization is a *consumer* of data. It should never be required for the robot to operate, and it should be possible to run it on a separate machine.
- A visualizer displays data in a chosen **fixed frame**. Data stamped in other frames can only be shown if the TF tree connects them at the data's timestamp.
- Visualization topics (markers, images, clouds) are often large. Their cost on the robot is a design consideration, not an afterthought.
- Subscriber QoS must be compatible with publisher QoS, or the display will stay empty without an error message.
- Names, defaults, and plugin availability differ between distributions, so confirm with the documentation for the installed release.

### Architecture of Visualization in ROS 2

```mermaid
flowchart LR
    subgraph Robot["Robot computer"]
        S["Sensor drivers"] --> P["Perception / SLAM / Planning"]
        P --> M["Marker, map, path publishers"]
        S --> T["/tf, /tf_static"]
        P --> T
    end
    subgraph Net["Network (DDS or WebSocket)"]
        R["Topics: images, clouds, markers, maps, tf"]
    end
    subgraph Ws["Workstation"]
        RV["RViz2"]
        RQ["rqt / rqt_graph / rqt_plot"]
        PJ["PlotJuggler"]
        FG["Foxglove Studio"]
    end
    M --> R
    S --> R
    T --> R
    R --> RV
    R --> RQ
    R --> PJ
    R -->|"foxglove_bridge (WebSocket)"| FG
    B["rosbag2 recordings"] -->|"ros2 bag play"| R
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="sans-serif" font-size="12">
<title>Choosing a Visualization Tool (svg_diagram)</title>
<rect x="0" y="0" width="720" height="360" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14">Choosing a Visualization Tool (svg_diagram)</text>
<rect x="260" y="45" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="68" text-anchor="middle" font-weight="bold">What do you need to see?</text>
<text x="360" y="84" text-anchor="middle" font-size="10">data type and question</text>
<rect x="20" y="170" width="150" height="65" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="95" y="194" text-anchor="middle" font-weight="bold">Spatial scene</text>
<text x="95" y="211" text-anchor="middle" font-size="10">TF, clouds, maps, URDF</text>
<text x="95" y="225" text-anchor="middle" font-size="10">→ RViz2</text>
<rect x="190" y="170" width="150" height="65" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="265" y="194" text-anchor="middle" font-weight="bold">Time series</text>
<text x="265" y="211" text-anchor="middle" font-size="10">signals, errors, rates</text>
<text x="265" y="225" text-anchor="middle" font-size="10">→ PlotJuggler / rqt_plot</text>
<rect x="360" y="170" width="150" height="65" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="435" y="194" text-anchor="middle" font-weight="bold">Graph structure</text>
<text x="435" y="211" text-anchor="middle" font-size="10">nodes, topics, frames</text>
<text x="435" y="225" text-anchor="middle" font-size="10">→ rqt_graph / view_frames</text>
<rect x="530" y="170" width="170" height="65" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="615" y="194" text-anchor="middle" font-weight="bold">Remote / mixed panels</text>
<text x="615" y="211" text-anchor="middle" font-size="10">browser, bag exploration</text>
<text x="615" y="225" text-anchor="middle" font-size="10">→ Foxglove</text>
<line x1="320" y1="95" x2="100" y2="168" stroke="#374151" stroke-width="1.5" marker-end="url(#vzarrow)" />
<line x1="345" y1="95" x2="265" y2="168" stroke="#374151" stroke-width="1.5" marker-end="url(#vzarrow)" />
<line x1="375" y1="95" x2="435" y2="168" stroke="#374151" stroke-width="1.5" marker-end="url(#vzarrow)" />
<line x1="400" y1="95" x2="610" y2="168" stroke="#374151" stroke-width="1.5" marker-end="url(#vzarrow)" />

<text x="360" y="300" text-anchor="middle" font-size="11">Tools are complementary: most debugging sessions combine two or three of them.</text>

</svg>

### Foundations: Frames, Time, and QoS in Visualization

Three concepts determine whether a display shows data at all.

#### Fixed Frame and Target Frame

A 3D visualizer needs a **fixed frame**, a frame that is stationary in the world, in which all data is drawn. Data stamped in other frames is transformed into the fixed frame using TF2. For a point $\mathbf{p}_s$ in a sensor frame $S$ displayed in fixed frame $F$:

$$\mathbf{p}_F = R_{FS}\,\mathbf{p}_S + \mathbf{t}_{FS}$$

where $R_{FS}$ and $\mathbf{t}_{FS}$ come from the TF tree at the timestamp of the data. A **TF2** (transform library) lookup fails if the frames are not connected or the transform is not available at that timestamp, and the display reports the failure in its status.

| Choice | Typical value | Effect |
| --- | --- | --- |
| Fixed frame `map` | Global, can jump when localization corrects | Good for viewing the global result, bad for judging local smoothness |
| Fixed frame `odom` | Continuous, drifts | Good for local motion and controller debugging |
| Fixed frame `base_link` | Moves with the robot | Good for viewing sensors relative to the body |

#### Time

Displays use message timestamps. In simulation or when replaying a bag, nodes (including visualizers) must use the simulated clock:

```bash
ros2 bag play run_01 --clock
ros2 run rviz2 rviz2 --ros-args -p use_sim_time:=true
```

A mixed wall-time and sim-time setup causes TF extrapolation errors and empty displays.

#### Quality of Service

Visualization subscribers choose a QoS profile that must be compatible with the publisher's.

| Data | Typical publisher QoS | Subscriber must use |
| --- | --- | --- |
| Sensor streams (scan, image, cloud) | Best effort (`sensor_data` profile), volatile | Best effort or compatible |
| Maps (`nav_msgs/OccupancyGrid`) | Reliable, transient local | Transient local, otherwise a late-joining viewer never receives the map |
| `/tf_static` | Reliable, transient local | Transient local |
| Markers | Often reliable, volatile | Reliable or best effort per publisher |

A reliable subscriber cannot receive from a best-effort publisher; a volatile subscriber cannot receive the retained sample of a transient-local publisher. Inspect with `ros2 topic info <topic> --verbose`.

### RViz2

**RViz2** is the standard 3D visualization tool. It is configured through **displays** (one per data source), a **fixed frame**, **tools** (interaction), and **views** (cameras). Configurations are saved as `.rviz` files.

#### Launching

```bash
ros2 run rviz2 rviz2
ros2 run rviz2 rviz2 -d ~/ros2_ws/src/my_robot_bringup/rviz/robot.rviz
ros2 run rviz2 rviz2 --ros-args -p use_sim_time:=true
```

On machines without a capable GPU or in virtual machines, rendering problems are common. Setting `LIBGL_ALWAYS_SOFTWARE=1` forces software rendering as a fallback, at lower performance.

#### Core Displays

| Display | Message type | Notes |
| --- | --- | --- |
| Grid | none | Reference plane |
| TF | `tf2` data | Shows frames as axes and parent-child links |
| RobotModel | URDF through `robot_description` | Needs `robot_state_publisher` running |
| LaserScan | `sensor_msgs/LaserScan` | Style and size configurable |
| PointCloud2 | `sensor_msgs/PointCloud2` | Color by intensity, axis, or RGB |
| Image / Camera | `sensor_msgs/Image` | Camera display overlays on the 3D scene if `CameraInfo` and TF are valid |
| Map | `nav_msgs/OccupancyGrid` | Requires transient-local durability for static maps |
| Path | `nav_msgs/Path` | Planned or executed trajectory |
| Pose / PoseArray | `geometry_msgs/PoseStamped`, `PoseArray` | Arrows for orientation and particle sets |
| Odometry | `nav_msgs/Odometry` | History of poses, optional covariance |
| Marker / MarkerArray | `visualization_msgs/Marker`, `MarkerArray` | Arbitrary shapes from user code |
| Axes, Polygon, Range, Wrench, Effort, Illuminance, and others | various | Specialized sensors and quantities |

#### Display Topic QoS Settings

Each topic-based display has a **Topic** subtree with fields for **Depth**, **History Policy**, **Reliability Policy**, and **Durability Policy**. When a display shows no data but `ros2 topic hz` confirms activity, mismatched QoS is the first suspect.

#### Interaction Tools

| Tool | Function |
| --- | --- |
| Move Camera, Interact | Navigate the view; interact with interactive markers |
| Select, Focus Camera | Select displays' items; focus on a point |
| Measure | Distance between two points in the scene |
| 2D Pose Estimate | Publish an initial pose, commonly on `/initialpose` |
| 2D Goal Pose | Publish a navigation goal, commonly on `/goal_pose` |
| Publish Point | Publish a clicked point on `/clicked_point` |

These tools publish on conventional topic names that navigation and localization stacks listen to. The topic names are configurable in the tool properties.

#### Saved Configuration

A `.rviz` file is a YAML document describing displays, their properties, the fixed frame, and the view.

```yaml
Panels:
  - Class: rviz_common/Displays
    Name: Displays
Visualization Manager:
  Class: ""
  Global Options:
    Fixed Frame: odom
    Frame Rate: 30
  Displays:
    - Class: rviz_default_plugins/Grid
      Name: Grid
      Enabled: true
    - Class: rviz_default_plugins/TF
      Name: TF
      Enabled: true
      Show Names: true
    - Class: rviz_default_plugins/RobotModel
      Name: RobotModel
      Enabled: true
      Description Topic:
        Value: /robot_description
        Durability Policy: Transient Local
    - Class: rviz_default_plugins/LaserScan
      Name: LaserScan
      Enabled: true
      Topic:
        Value: /scan
        Reliability Policy: Best Effort
      Size (m): 0.05
  Views:
    Current:
      Class: rviz_default_plugins/Orbit
      Distance: 8.0
```

The exact property names and class strings vary by version. The most reliable way to produce a correct file is to configure RViz2 in the GUI and save it (File → Save Config).

#### Launching RViz2 from a Launch File

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    rviz_config = PathJoinSubstitution(
        [FindPackageShare("my_robot_bringup"), "rviz", "robot.rviz"])

    return LaunchDescription([
        DeclareLaunchArgument("use_rviz", default_value="true"),
        DeclareLaunchArgument("use_sim_time", default_value="false"),
        Node(
            package="rviz2",
            executable="rviz2",
            name="rviz2",
            arguments=["-d", rviz_config],
            parameters=[{"use_sim_time": ParameterValue(
                LaunchConfiguration("use_sim_time"), value_type=bool)}],
            condition=IfCondition(LaunchConfiguration("use_rviz")),
            output="screen",
        ),
    ])
```

Install the `rviz` directory from the package (`install(DIRECTORY rviz DESTINATION share/${PROJECT_NAME})`) so `FindPackageShare` can find the config.

### Publishing Visualization Data from Nodes

Application code publishes **visualization messages** that tools render. This lets planners and estimators expose their internal state.

#### Markers

`visualization_msgs/msg/Marker` describes one shape: type, pose, scale, color, lifetime, frame, and an `(ns, id)` pair that identifies it. Publishing a marker with the same `ns` and `id` updates it. `MarkerArray` carries several in one message.

| Marker type | Typical use |
| --- | --- |
| `ARROW` | Vectors, headings, forces |
| `CUBE`, `SPHERE`, `CYLINDER` | Obstacles, goals, waypoints |
| `LINE_STRIP`, `LINE_LIST` | Paths, bounding box edges |
| `POINTS`, `SPHERE_LIST`, `CUBE_LIST` | Many small primitives in one marker (efficient) |
| `TEXT_VIEW_FACING` | Labels that face the camera |
| `MESH_RESOURCE` | Meshes from a URI |
| `TRIANGLE_LIST` | Custom surfaces |

**Example** (Python: publish a waypoint sphere and a path as markers)

```python
import rclpy
from rclpy.duration import Duration
from rclpy.node import Node
from geometry_msgs.msg import Point
from visualization_msgs.msg import Marker, MarkerArray


class WaypointViz(Node):
    def __init__(self):
        super().__init__("waypoint_viz")
        self.pub = self.create_publisher(MarkerArray, "waypoint_markers", 10)
        self.waypoints = [(1.0, 0.0), (2.0, 1.0), (3.0, 1.0), (4.0, 0.0)]
        self.create_timer(0.5, self.publish_markers)

    def publish_markers(self):
        stamp = self.get_clock().now().to_msg()
        array = MarkerArray()

        # One SPHERE_LIST for all waypoints
        spheres = Marker()
        spheres.header.frame_id = "map"
        spheres.header.stamp = stamp
        spheres.ns = "waypoints"
        spheres.id = 0
        spheres.type = Marker.SPHERE_LIST
        spheres.action = Marker.ADD
        spheres.pose.orientation.w = 1.0           # identity; a zero quaternion is invalid
        spheres.scale.x = spheres.scale.y = spheres.scale.z = 0.2
        spheres.color.r, spheres.color.g, spheres.color.b, spheres.color.a = 0.1, 0.8, 0.2, 1.0
        spheres.lifetime = Duration(seconds=1.0).to_msg()
        spheres.points = [Point(x=x, y=y, z=0.0) for x, y in self.waypoints]
        array.markers.append(spheres)

        # LINE_STRIP connecting them
        line = Marker()
        line.header.frame_id = "map"
        line.header.stamp = stamp
        line.ns = "waypoint_path"
        line.id = 1
        line.type = Marker.LINE_STRIP
        line.action = Marker.ADD
        line.pose.orientation.w = 1.0
        line.scale.x = 0.05                        # line width
        line.color.r, line.color.g, line.color.b, line.color.a = 0.9, 0.5, 0.1, 1.0
        line.lifetime = Duration(seconds=1.0).to_msg()
        line.points = list(spheres.points)
        array.markers.append(line)

        self.pub.publish(array)


def main():
    rclpy.init()
    node = WaypointViz()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Key Points**

- Color alpha `a = 0` makes a marker invisible. Default-constructed markers have zero alpha and zero scale and render nothing.
- Set `pose.orientation.w = 1.0`. A zero quaternion is invalid and can cause the marker to be rejected or misrendered.
- `lifetime` of zero means "forever". Stale markers accumulate unless deleted with `action = DELETE` or `DELETEALL`, or given a finite lifetime.
- Prefer list types (`POINTS`, `SPHERE_LIST`, `LINE_LIST`) over thousands of separate markers. Fewer messages and objects reduce CPU and network cost.
- `header.frame_id` and `header.stamp` follow the same TF rules as any other data. A stamp of zero requests the latest available transform.

#### Interactive Markers

`interactive_markers` lets users drag, rotate, and click handles in RViz2, with callbacks delivered to the node. They are used for manual goal setting, teleoperation of a gripper pose, and parameter tuning in 3D. The server publishes marker descriptions; feedback returns on a feedback topic. Usage details vary by distribution.

#### Other Visualization Messages

| Message | Purpose |
| --- | --- |
| `nav_msgs/Path` | A sequence of poses, drawn as a line |
| `nav_msgs/OccupancyGrid` | 2D grid map, drawn as a colored plane |
| `geometry_msgs/PoseArray` | Particle clouds, candidate poses |
| `sensor_msgs/PointCloud2` | 3D point data with optional per-point fields |
| `sensor_msgs/Image` | Camera and debug images (drawn overlays, segmentation masks) |
| `diagnostic_msgs/DiagnosticArray` | Health reports for diagnostic viewers |

### Robot Model Visualization

The **RobotModel** display renders a URDF (Unified Robot Description Format) model and moves its links according to TF.

```mermaid
sequenceDiagram
    participant JS as Joint state source
    participant RSP as robot_state_publisher
    participant TF as /tf and /tf_static
    participant RV as RViz2 RobotModel display
    RSP->>RSP: Parse URDF from robot_description
    JS->>RSP: /joint_states
    RSP->>TF: Link transforms (fixed to static, movable to dynamic)
    RV->>RSP: Read robot_description (topic or parameter)
    TF-->>RV: Transforms for each link
    RV->>RV: Render meshes at link poses
```

Requirements for a correct model display:

1. `robot_state_publisher` is running with the `robot_description` parameter.
2. A joint state source publishes `/joint_states` for all movable joints.
3. Mesh files referenced by `package://` URIs are installed and resolvable from the visualizer's machine.
4. The Fixed Frame is a frame in the model's tree (or a frame connected to it).
5. For testing without hardware, `joint_state_publisher_gui` provides sliders for each joint.

```bash
ros2 run joint_state_publisher_gui joint_state_publisher_gui
```

A model that appears white or missing meshes usually indicates missing `package://` resources on the visualizer machine or no `robot_description` received (check the Description Topic durability setting).

### rqt and Plugins

**rqt** is a Qt-based framework hosting plugins as dockable panels. A layout can be saved as a **perspective**.

```bash
rqt                                  # main window; add plugins from the Plugins menu
rqt --list-plugins
rqt --clear-config                   # reset layout if the UI is corrupted
ros2 run rqt_gui rqt_gui --force-discover
```

| Plugin | Purpose |
| --- | --- |
| `rqt_graph` | Node and topic connection graph |
| `rqt_console` | Log viewer with level and text filters (subscribes to `/rosout`) |
| `rqt_plot` | Simple time-series plotting of numeric topic fields |
| `rqt_topic` | Topic list with rates and bandwidth |
| `rqt_publisher` | GUI for publishing messages |
| `rqt_service_caller` | GUI for calling services |
| `rqt_reconfigure` | GUI for live parameters |
| `rqt_tf_tree` | Frame tree viewer |
| `rqt_image_view` | Image topic viewer |
| `rqt_bag` | Bag file inspection (availability varies by distribution) |
| `rqt_robot_monitor` | Diagnostics viewer |
| `rqt_py_console` | Embedded Python console |

#### `rqt_graph`

```bash
ros2 run rqt_graph rqt_graph
```

Useful options: group by namespace, hide dead-end topics, hide debug nodes and topics, and show only nodes or nodes plus topics. The graph reflects discovery at the moment of refresh, so press refresh after starting new nodes. Hidden entities (names starting with `_`) are filtered unless the filter is relaxed.

#### `rqt_image_view`

```bash
ros2 run rqt_image_view rqt_image_view
ros2 run rqt_image_view rqt_image_view /camera/image_raw
```

Image topics are large, and the view subscribes with its own QoS settings. If a best-effort camera driver shows nothing, check the QoS of the subscription in the plugin or use `image_transport` to select a compressed transport.

#### `rqt_plot`

```bash
ros2 run rqt_plot rqt_plot /odom/twist/twist/linear/x /cmd_vel/linear/x
```

`rqt_plot` suits quick checks of a few numeric fields. For many signals, high rates, or bag-based analysis, PlotJuggler is generally a better fit.

### Plotting and Time-Series Analysis

#### PlotJuggler

**PlotJuggler** is a standalone time-series tool with a ROS 2 plugin, supporting live topics and bag files.

```bash
sudo apt install ros-<distro>-plotjuggler-ros      # package name may vary
ros2 run plotjuggler plotjuggler
ros2 run plotjuggler plotjuggler --ros-args -p use_sim_time:=true
```

Capabilities:

- Load one or more bag files, or stream live ROS 2 topics.
- Drag any numeric field from the data tree onto a plot; XY plots are supported.
- Apply transforms (derivative, integral, moving average, scaling) and custom Lua functions.
- Synchronize several plots with a shared time cursor.
- Save and reuse layout files.

Typical diagnostic plots in robotics:

| Plot | What it shows |
| --- | --- |
| Commanded versus measured velocity | Tracking error and lag |
| Control effort against time | Saturation, oscillation |
| IMU angular rate and acceleration | Noise, bias, vibration |
| Odometry versus fused pose (XY plot) | Drift and filter correction |
| `header.stamp` minus receive time | Latency (needs synchronized clocks) |

#### Quantitative Quantities Worth Plotting

For a tracked reference $r(t)$ and measurement $y(t)$, the tracking error is $e(t) = r(t) - y(t)$. A scalar summary over a window $[0, T]$ is the root-mean-square error:

$$\mathrm{RMSE} = \sqrt{\frac{1}{T}\int_0^T e(t)^2\,dt}$$

which for $N$ discrete samples becomes $\sqrt{\tfrac{1}{N}\sum_{k=1}^{N} e_k^2}$. Plotting $e(t)$ together with the summary value makes controller retuning comparisons concrete, since the plot shows *when* the error occurs and the RMSE gives a single comparable number.

### Foxglove

**Foxglove** is a visualization platform (desktop and web) that connects to ROS 2 through `foxglove_bridge`, a WebSocket server that exposes topics, services, and parameters to a client.

```bash
sudo apt install ros-<distro>-foxglove-bridge       # package name may vary
ros2 launch foxglove_bridge foxglove_bridge_launch.xml port:=8765
```

In Foxglove, open a connection of type "Foxglove WebSocket" to `ws://<robot-ip>:8765`. Bag files (including MCAP) can also be opened directly without a running ROS graph.

| Aspect | RViz2 | Foxglove |
| --- | --- | --- |
| Runs as | Native ROS 2 node on the workstation | Desktop or browser client over WebSocket |
| Needs ROS installed locally | Yes | No |
| Remote connection | DDS across the network | One WebSocket port (often easier through firewalls) |
| Panels | 3D scene focused | 3D, plots, images, logs, raw messages, maps, and more in one layout |
| Offline bag exploration | Needs replay | Opens bag files directly |
| License and hosting | Open source (Apache-2.0) | Client features and licensing vary; check current terms |

[Unverified: Foxglove's licensing and feature tiers change over time. Check the vendor documentation.]

### Visualizing Common Subsystems

#### Transforms

```bash
ros2 run tf2_tools view_frames                 # writes frames_<time>.pdf and .gv
ros2 run rqt_tf_tree rqt_tf_tree
ros2 run tf2_ros tf2_echo map base_link
```

In RViz2, the TF display shows axes and parent-child arrows. Frames shown in a different color or named in a status error are disconnected or stale. Enable *Show Names* and *Show Arrows*, and use the frame list to hide frames that clutter the view.

#### Sensor Data

| Sensor | Display | Key checks |
| --- | --- | --- |
| 2D lidar | `LaserScan` | Frame alignment with the map, range and angle limits, rate |
| 3D lidar | `PointCloud2` | Color by intensity, decay time, consistent frame |
| Camera | `Image`, `Camera` | Encoding, `CameraInfo` calibration, optical frame orientation |
| Depth camera | `PointCloud2` and `Image` | Depth scale, registration with color |
| IMU | `Imu` display or plots | Orientation sanity, gravity direction, noise |
| GPS | `NavSatFix` plotted or on a map layer | Fix status and covariance |

**Optical frames** use a different axis convention (z forward, x right, y down) than body frames (x forward, y left, z up). A point cloud that appears rotated by 90 degrees often indicates a missing or wrong optical-to-body transform.

#### Maps and Navigation

For Nav2 or SLAM Toolbox, a typical RViz2 setup includes:

- **Map** display (`/map`, transient-local durability).
- **Costmap** displays (`/global_costmap/costmap`, `/local_costmap/costmap`).
- **Path** displays for global and local plans.
- **PoseArray** or particle cloud for localization (for example AMCL particles).
- **2D Pose Estimate** and **Goal Pose** tools to initialize and command.
- **TF** display with `map`, `odom`, and `base_link`.

The relationship between `map → odom` and `odom → base_link` is visible directly: if the robot model jumps in a `map`-fixed view while moving smoothly in an `odom`-fixed view, localization corrections are being applied discretely, which is expected behavior for a correction frame.

#### Manipulation

MoveIt 2 provides an RViz2 plugin (MotionPlanning) for planning-scene display, interactive goal states, trajectory preview, and collision objects. Its panels and display classes come from the `moveit_ros_visualization` package.

#### Diagnostics

`diagnostic_msgs/DiagnosticArray` messages published on `/diagnostics` are shown with `rqt_robot_monitor`. Each entry has a level (`OK`, `WARN`, `ERROR`, `STALE`), a name, a message, and key-value pairs. Hardware drivers and the `diagnostic_updater` library commonly produce them.

### Remote and Headless Visualization

| Scenario | Approach |
| --- | --- |
| Robot has no display | Run visualization on a workstation in the same ROS domain; DDS discovery connects them |
| Network blocks multicast | Configure unicast peers (Cyclone DDS) or a discovery server (Fast DDS), or use `foxglove_bridge` over a single TCP port |
| Limited bandwidth | Use `image_transport` compressed transports, throttle topics, downsample point clouds (voxel filter), visualize on the robot and stream only video |
| Display over SSH | X11 forwarding (`ssh -X`) works but is slow for 3D; software rendering may be needed |
| Containers | Pass through the X11 socket and GPU, or use a web-based client |
| Cloud or CI | Render with a virtual display (`xvfb-run`) for screenshot-based checks |

```bash
ssh -X user@robot
LIBGL_ALWAYS_SOFTWARE=1 ros2 run rviz2 rviz2
```

Clocks on both machines should be synchronized (NTP or PTP). Otherwise, stamped data appears to come from the future or the past and TF lookups fail.

### Performance Considerations

Visualization can consume significant CPU, GPU, memory, and network resources.

The bandwidth of a topic is $B = f \cdot s$, where $f$ is the publication rate and $s$ is the serialized message size. A 640×480 RGB8 image is $640 \times 480 \times 3 = 921{,}600$ bytes, so at 30 Hz it needs about 27.6 MB/s, roughly 221 Mbit/s, per subscriber on a unicast transport. Several viewers multiply this load.

Practical measures:

- **Throttle** visualization topics to the minimum useful rate (for example 5 Hz for a debug cloud).
- **Downsample** point clouds before publishing to RViz2 (voxel grid filter).
- **Compress** images (`image_transport` with JPEG or PNG, or `compressed_image_transport`).
- **Limit history** and decay time for accumulating displays (clouds, odometry, path).
- **Use list-type markers** instead of thousands of individual markers.
- **Disable unused displays** in RViz2. Disabled displays do not subscribe.
- **Publish visualization only when needed.** Check `get_subscription_count()` and skip building expensive visualization messages when no one is listening.
- **Use a separate machine** for the viewer, so rendering does not compete with control and perception processes.
- **Lower RViz2 frame rate** (Global Options) on weak hardware.

**Example** (publish only when someone is listening)

```python
def publish_debug_cloud(self, cloud):
    if self.debug_pub.get_subscription_count() == 0:
        return                     # skip the expensive conversion and publish
    self.debug_pub.publish(self.to_msg(cloud))
```

In C++, the equivalent is `publisher->get_subscription_count() > 0`. For intra-process communication, the count behavior depends on the implementation, so verify for the installed release.

### Debugging Workflows

```mermaid
flowchart TD
    A["Display is empty or wrong"] --> B{"Display status OK? (RViz2 status field)"}
    B -- "Error: transform" --> B1["Check Fixed Frame, view_frames, use_sim_time, timestamps"]
    B -- "Warning: no messages" --> C{"ros2 topic hz shows data?"}
    C -- No --> C1["Publisher not running or wrong topic/namespace"]
    C -- Yes --> D{"QoS compatible? ros2 topic info -v"}
    D -- No --> D1["Set display Reliability/Durability to match"]
    D -- Yes --> E{"Data in expected frame and range?"}
    E -- No --> E1["Check header.frame_id, units, optical vs body axes"]
    E -- Yes --> F["Check display settings: color, size, alpha, decay, channel selection"]
```

| Symptom | Likely cause | Check |
| --- | --- | --- |
| "Fixed Frame [x] does not exist" | Frame name wrong, no TF yet | `ros2 run tf2_ros tf2_echo`, spelling, `view_frames` |
| "Transform [sender=...] ... extrapolation into the future" | Clock mismatch, sim time mixed with wall time | `use_sim_time` on all nodes, `/clock`, NTP |
| Display shows "No messages received" | QoS mismatch or no publisher | `ros2 topic info -v`, display QoS fields |
| Map missing for late-joining RViz2 | Durability volatile on subscriber | Set Durability Policy to Transient Local |
| Robot model is white boxes | Mesh `package://` not resolvable | Package installed and sourced on the viewer machine |
| Point cloud rotated 90° | Optical frame confusion | Frame ids, static transforms |
| Markers do not appear | Zero alpha, zero scale, zero quaternion, wrong frame | Marker fields, `lifetime`, `ns/id` |
| Markers remain after the cause is gone | Infinite lifetime | Use `DELETE`/`DELETEALL` or set `lifetime` |
| RViz2 crashes or is blank | GPU or driver issue | `LIBGL_ALWAYS_SOFTWARE=1`, update drivers |
| Image appears but is wrong color | Encoding mismatch (bgr8 versus rgb8) | `ros2 topic echo --once --field encoding` |
| Everything lags | Heavy topics or low hardware capacity | Throttle, downsample, check `topic bw`, move viewer off robot |

### Testing and Automation

Visual correctness is hard to assert automatically, but some checks are practical:

- **Message-level tests:** verify that marker messages have nonzero scale, valid orientation, nonzero alpha, and the expected frame. These checks run without a GUI.
- **Configuration checks in CI:** validate `.rviz` files load (YAML parses) and reference existing topics in a launch-test environment. [Inference: a full GUI test needs a virtual display such as `xvfb`.]
- **Screenshot regression:** RViz2 can be driven with a virtual display and a screenshot compared against a reference image, with tolerance for rendering differences across GPUs and drivers.
- **Bag-based review:** record a bag during a test run and attach it to the CI artifacts, so developers can open the same data in Foxglove or RViz2.

**Example** (Python unit test for a marker builder)

```python
from visualization_msgs.msg import Marker

def make_goal_marker(x, y, frame="map"):
    m = Marker()
    m.header.frame_id = frame
    m.ns, m.id = "goal", 0
    m.type, m.action = Marker.SPHERE, Marker.ADD
    m.pose.position.x, m.pose.position.y = x, y
    m.pose.orientation.w = 1.0
    m.scale.x = m.scale.y = m.scale.z = 0.3
    m.color.r, m.color.a = 1.0, 1.0
    return m

def test_goal_marker_is_renderable():
    m = make_goal_marker(1.0, 2.0)
    assert m.header.frame_id == "map"
    assert m.color.a > 0.0
    assert min(m.scale.x, m.scale.y, m.scale.z) > 0.0
    assert abs(m.pose.orientation.w) > 0.0
```

### Design Guidance

- **Treat visualization as part of the interface.** Publish the intermediate results that make an algorithm inspectable (candidate paths, costs, associations, uncertainty ellipses).
- **Keep visualization separate from core logic**, gated by parameters or subscriber counts, so production runs pay no unnecessary cost.
- **Store `.rviz` configs and `rqt` perspectives** in the bringup package, versioned alongside launch files, so teammates share the same view.
- **Use consistent colors and namespaces** for markers (for example, green for goals, red for obstacles), which makes multi-component scenes readable.
- **Prefer a fixed frame suited to the question:** `odom` for smoothness, `map` for global correctness, `base_link` for sensor mounting.
- **Record bags with the topics you need to visualize later**, including `/tf`, `/tf_static`, and the relevant visualization topics if recomputation is expensive.
- **Document each configuration** with a short note stating its purpose and the topics it expects.

### Common Pitfalls

- **Wrong Fixed Frame:** the frame does not exist or is not connected to the data's frame.
- **Mismatched time sources:** `use_sim_time` set on some nodes only, producing extrapolation errors.
- **QoS mismatch:** the display subscribes with a reliability or durability setting the publisher does not offer.
- **Missing `/tf_static` or `robot_description`:** late-joining viewers never receive transient-local data if their durability setting is volatile.
- **Invisible markers:** zero alpha, zero scale, or an unset orientation.
- **Marker accumulation:** infinite lifetimes or reused ids that were never deleted.
- **Overloading the network:** high-rate raw images and dense point clouds sent to several viewers.
- **Optical versus body frame axes:** sensor data appears rotated.
- **Missing meshes on the viewer machine:** `package://` URIs resolve only where the package is installed and sourced.
- **Stale `rqt` or RViz2 layout files:** after a plugin or package change, a saved layout may fail to load. Reset the configuration.
- **GPU or OpenGL problems in VMs, containers, and remote sessions:** use software rendering or a different client.
- **Assuming visual agreement implies correctness:** a plausible-looking display can hide small numeric errors. Combine visualization with plots, assertions, and logged metrics.
- **Distribution differences:** display class names, plugin availability, and default QoS handling change across releases. Verify against the installed version.

**Conclusion**

Visualization tools make the state of a ROS 2 system visible. RViz2 renders spatial data through TF, markers, maps, and sensor displays. `rqt` and PlotJuggler cover graph structure, logs, and signals over time. Foxglove adds browser-based, remote, and bag-centered workflows. Dependable visualization rests on correct frames, a consistent time source, compatible QoS, and an awareness of bandwidth and CPU cost. Applications should publish well-formed visualization messages (valid scale, color, orientation, lifetime, and frame), gate expensive output on subscriber count, and keep saved configurations under version control. Used together with the command-line tools and recorded bags, these tools shorten the path from an unexpected behavior to its cause.

**Related Topics**

- RViz2 plugin development (custom displays, panels, and tools)
- `interactive_markers` and 3D user interaction
- `image_transport` and compressed image pipelines
- Foxglove extensions and MCAP-based analysis workflows
- Gazebo, Webots, and Isaac Sim visualization and sensor rendering
- MoveIt 2 MotionPlanning plugin and planning-scene visualization
- Diagnostics aggregation and `rqt_robot_monitor`
- Point cloud processing and downsampling for display (PCL, voxel filters)
- Bag-based post-mortem analysis and metric extraction pipelines
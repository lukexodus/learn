## RViz2 Visualization Basics


### Overview

RViz2 is ROS2's primary 3D visualization tool, rendering sensor data, robot models, coordinate frames, planned paths, and arbitrary marker geometry within a spatial view driven directly by live topic data. Unlike `rqt`'s 2D, panel-based introspection (covered in prior material), RViz2 specifically visualizes data with inherent spatial or 3D structure — point clouds, laser scans, robot geometry, transform trees — making it the standard tool for visually verifying perception output, localization correctness, and planned motion before or alongside deploying to real hardware. This section covers the display panel model, commonly used display types, fixed frame selection, and saved configuration files.

### Launching RViz2

**Example**

```bash
rviz2                                    # launch with a blank/default configuration
rviz2 -d ~/my_workspace/config/robot.rviz  # launch with a saved configuration file
```

**Key Points**

- RViz2 can be launched standalone from a terminal or included as a node within a launch file (`Node(package='rviz2', executable='rviz2', arguments=['-d', config_path])`), the latter being the common pattern for bundling a project-specific default view alongside the rest of a system's bring-up.

### The Display Panel Model

**Key Points**

- RViz2's core interaction model is the **Displays panel**: a list of individually-added, individually-configured "Display" items, each subscribing to one topic and rendering that topic's data according to its type-specific visualization logic (a `LaserScan` display renders points along scan rays; a `RobotModel` display renders the robot's URDF-defined geometry at its current joint states).
- Each display item has its own settings (topic name, color, size, QoS overrides, display-specific options like point size for a point cloud) accessible by expanding that item in the panel — displays are added via the "Add" button, selecting either "By display type" (choosing a visualization type directly) or "By topic" (RViz2 suggests compatible display types based on a topic's message type).

```mermaid
flowchart TD
    A[RViz2 Displays Panel] --> B[RobotModel display]
    A --> C[LaserScan display]
    A --> D[PointCloud2 display]
    A --> E[TF display]
    A --> F[Path display]
    A --> G[Marker / MarkerArray display]
    B -->|subscribes| B1["/robot_description"]
    C -->|subscribes| C1["/scan"]
    D -->|subscribes| D1["/points"]
    F -->|subscribes| F1["/planned_path"]
```

### Fixed Frame: The Foundational Setting

**Key Points**

- The **Fixed Frame** setting (in the Global Options section of the Displays panel) determines the coordinate frame all other displayed data is transformed into for rendering — every display's data, regardless of its own `frame_id`, is shown relative to this chosen frame via `tf2` lookups, so an incorrect or unavailable Fixed Frame is the single most common reason RViz2 shows nothing, or shows data in visually nonsensical positions.
- A common Fixed Frame choice is a stable, non-moving frame like `odom` or `map` (rather than a frame attached to the moving robot itself, like `base_link`), since a Fixed Frame attached to the robot causes the *world* to appear to move around a stationary robot in the view — appropriate for some use cases (inspecting sensor data relative to the robot's own body) but disorienting for others (watching the robot navigate through a static map).
- If the Fixed Frame field shows red/error styling, it means `tf2` has no transform information for that frame name at all (a typo, or the frame genuinely doesn't exist in the currently running system's TF tree) — this is the first thing to check when RViz2's 3D view appears completely empty despite displays being added and topics being published.

### Core Display Types

| Display Type | Subscribes To | Renders |
| --- | --- | --- |
| **RobotModel** | `/robot_description` (a parameter, not a topic, in most configurations) + TF | The robot's 3D geometry per its URDF, posed according to current joint states via TF |
| **TF** | The `/tf` and `/tf_static` topics | Coordinate frame axes and their parent-child relationships as a visual tree |
| **LaserScan** | `sensor_msgs/msg/LaserScan` | 2D scan points, positioned via the scan's frame and TF |
| **PointCloud2** | `sensor_msgs/msg/PointCloud2` | 3D point clouds, with configurable coloring (by height, by intensity, by RGB field if present) |
| **Image** | `sensor_msgs/msg/Image` | A 2D image feed in its own sub-panel (not spatially positioned in the 3D view) |
| **Path** | `nav_msgs/msg/Path` | A connected line through a sequence of poses — commonly a planned or traveled trajectory |
| **Odometry** | `nav_msgs/msg/Odometry` | Pose and covariance visualization, often as an arrow plus an uncertainty ellipse |
| **Map** | `nav_msgs/msg/OccupancyGrid` | A 2D occupancy grid rendered as a flat, colored plane |
| **Marker / MarkerArray** | `visualization_msgs/msg/Marker(Array)` | Arbitrary custom shapes (spheres, cubes, lines, text, meshes) for application-specific visualization |

**Key Points**

- **RobotModel** is typically the first display added for any humanoid or articulated robot project, since it is what makes RViz2's view recognizably show "the robot" rather than an abstract point in space — it depends on the `robot_state_publisher` node (which combines URDF and joint states into the TF tree) already running and publishing the necessary transforms.
- **Marker/MarkerArray** is the general-purpose escape hatch for visualizing anything not covered by a dedicated standard display type — a custom perception result, a debug visualization of an internal algorithm's intermediate state, a labeled waypoint — published by application code directly as `visualization_msgs` messages rather than requiring a new RViz2 plugin to be written.

### TF Display and the Coordinate Frame Tree

**Key Points**

- The **TF** display renders every known coordinate frame as a small 3D axis triad (commonly colored red/green/blue for X/Y/Z), connected by lines showing parent-child relationships — this is frequently the very first display added when debugging an unfamiliar robot's setup, since a broken or missing transform (a sensor frame not connected to the robot's base frame, for instance) is immediately visually apparent as a disconnected or missing axis triad, whereas the same problem might otherwise only manifest as a confusing downstream symptom (a point cloud rendering in the wrong location).
- Enabling "Show Names" and adjusting the marker scale in the TF display's options is commonly necessary on a complex robot with many frames, since the default rendering can become visually cluttered with overlapping, unlabeled triads.

### Saving and Loading Configurations

**Key Points**

- RViz2 configurations (which displays are added, their settings, the Fixed Frame, camera view angle, panel layout) are saved as `.rviz` files (`File > Save Config As`), analogous to `rqt` perspectives covered in prior material — a project-specific `.rviz` file checked into the package's `config/` directory (following the workspace layout conventions from prior Development Environment material) lets any team member launch directly into a consistent, purpose-built view rather than reconstructing it manually.
- A common pattern includes a project's default `.rviz` configuration as an argument in the same launch file that brings up the rest of the robot's stack, so `ros2 launch my_robot_pkg bringup.launch.py` opens RViz2 pre-configured for that specific robot's sensors and displays, rather than a generic blank view.

### RViz2 in the Broader Toolchain

```mermaid
flowchart LR
    A[Live ROS2 Topics<br/>scan, image, points, tf] --> B[RViz2]
    C[Saved .rviz config] --> B
    B --> D[3D visual verification:<br/>sensor alignment, localization, planned paths]
    D --> E{Looks correct?}
    E -->|No| F[Debug via TF display,<br/>topic info --verbose, rqt_graph]
    E -->|Yes| G[Proceed with confidence<br/>to next development step]
```

**Key Points**

- RViz2 complements, rather than replaces, the CLI and `rqt` introspection tools from prior material — a QoS mismatch preventing a display from showing data is still diagnosed via `ros2 topic info --verbose`, not within RViz2 itself, which will simply show an empty or non-updating display without directly explaining why.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| 3D view is completely empty despite displays added | Fixed Frame field shows an error (frame doesn't exist in the current TF tree) | Verify the Fixed Frame name against `ros2 run tf2_tools view_frames` or the TF display's actual available frames; correct typos |
| Robot model doesn't appear despite RobotModel display added | `robot_state_publisher` not running, or `/robot_description` parameter not set | Verify `robot_state_publisher` is running and publishing; check its logs for URDF parsing errors |
| Point cloud/scan appears in the wrong location or orientation | Incorrect or missing TF transform for the sensor's frame relative to the Fixed Frame | Inspect the TF display for a broken or missing link in the frame tree between the sensor frame and the Fixed Frame |
| View appears to show the world moving around a stationary robot | Fixed Frame set to a robot-attached frame (e.g., `base_link`) rather than a world-fixed frame (`odom`/`map`) | Change Fixed Frame to a stable, non-robot-attached frame for navigation-style visualization |
| Team members' RViz2 views inconsistent across machines | No shared `.rviz` configuration checked into version control | Save and commit a project-standard `.rviz` file, loaded via `-d` at launch |

**Related Topics**

- **TF2: Coordinate Frame Transforms and the `/tf`/`/tf_static` Topics**
- **`robot_state_publisher` and URDF-Based Robot Description**
- **`visualization_msgs`: Custom Markers for Application-Specific Visualization**
- **`rqt` Tools and Plugins: 2D Introspection Complementing RViz2's 3D View**
- **Sensor Data Types (`sensor_msgs`) and Their RViz2 Display Mappings**
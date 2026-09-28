## Runtime Introspection and Visualization Tools


### Conceptual Overview

Runtime introspection and visualization tools allow a developer to observe the live internal state, data flow, and structural topology of a running system without halting it or reading through logs after the fact — complementing breakpoint-based debugging (which stops execution) and log aggregation (which captures discrete textual events) with a continuous, often graphical view of what a system is doing *right now*. In robotics specifically, this category is dominated by tools that render spatial and graph-structured data — sensor point clouds, coordinate frame trees, node communication topology — because textual logs alone cannot convey whether a robot's perceived obstacle map actually matches its physical surroundings.

**Key Points**

- Introspection tools generally fall into two categories: **structural** (what nodes/processes exist, how are they connected, what is the shape of the system) and **data-value** (what specific values are flowing through the system right now — sensor readings, computed poses, control commands).
- Because these tools observe a live system rather than replaying a static file, they typically operate with lower overhead than a full debugger attach, but still introduce some intrusiveness (subscribing to a high-frequency topic to visualize it consumes bandwidth and CPU), which becomes a real design consideration on resource-constrained onboard computers.

### RViz2: Spatial Visualization

**RViz2** is the standard 3D visualization tool in the ROS 2 ecosystem, rendering spatial data — point clouds, occupancy grids, robot models (URDF), coordinate frames (TF), planned trajectories, and camera feeds — overlaid in a shared 3D scene, subscribing directly to live ROS 2 topics rather than requiring a special export step.

```bash
ros2 run rviz2 rviz2
```

```mermaid
flowchart TD
    A[LiDAR sensor node] -->|/scan topic| D[RViz2]
    B[Localization node] -->|/tf topic| D
    C[Costmap node] -->|/local_costmap topic| D
    D --> E[Rendered 3D scene:<br/>robot pose + obstacles + sensor data overlaid]
```

**Key Points**

- RViz2 "Displays" are plugin-based (LaserScan display, PointCloud2 display, RobotModel display, Path display, etc.), each independently subscribing to a topic and rendering it in the shared TF-referenced 3D scene — meaning correct visualization depends on a correctly published and connected TF tree, not just correct sensor data.
- Saved RViz2 configuration files (`.rviz`) let a team standardize which displays and topics are shown by default for a given robot, reducing setup friction when a new developer needs to visually debug an unfamiliar robot for the first time.

### TF2: Coordinate Frame Introspection

Because a robot's perception, planning, and control components typically reason about position in different reference frames (sensor frame, base link, odometry frame, map frame), ROS 2's **TF2** library maintains and broadcasts the transform tree between these frames, and dedicated introspection tools diagnose problems in this tree — a very common source of "the robot behaves as if it doesn't know where it is" bugs.

```bash
ros2 run tf2_tools view_frames
# generates frames.pdf showing the full TF tree, publish rates, and frame ages
```

```bash
ros2 run tf2_ros tf2_echo map base_link
# prints the live transform between two specific frames, continuously updating
```

A disconnected TF tree (two frames with no path between them, or a transform that has gone stale beyond its expected publish rate) is a frequent root cause of downstream failures — e.g., a costmap silently failing to update — that surfaces far more clearly through `view_frames`/`tf2_echo` than by reading logs from the individual nodes involved, since each node in isolation may report no error while the overall transform chain is broken.

### Node Graph and Topology Introspection

```bash
ros2 node list
ros2 node info /planning_node
ros2 topic list
ros2 topic info /cmd_vel --verbose   # shows publisher and subscriber counts
```

**rqt_graph** renders the live publisher/subscriber topology as an interactive graph, which is often the fastest way to answer "is this node actually connected to what I think it's connected to" — a class of integration bug that is easy to introduce (a typo in a topic name silently creates two disconnected topics rather than an error) and hard to spot from source code alone since both sides of a topic mismatch appear individually correct.

```mermaid
flowchart LR
    A[camera_driver] -->|/camera/image_raw| B[perception_node]
    B -->|/detected_objects| C[planning_node]
    C -->|/cmd_vel| D[motor_controller]
    E[joystick_node] -.->|/cmd_vel_teleop - unconnected!| F[Nothing subscribes]
```

### rqt: The Introspection Plugin Framework

**rqt** is a Qt-based framework hosting a suite of introspection plugins beyond `rqt_graph`:

- **rqt_console**: live-filtered view of `/rosout` log output, filterable by node and severity without needing a separate log aggregation stack for local development.
- **rqt_plot**: real-time plotting of numeric topic fields (e.g., plotting `/odom/twist/twist/linear/x` live as the robot moves) — useful for visually spotting oscillation, noise, or drift in a control signal that would be tedious to detect from raw numeric log output.
- **rqt_reconfigure**: live-adjusts `ROS 2` parameters exposed via the parameter server on a running node, allowing a developer to tune a PID gain or threshold and observe the effect immediately without restarting the node.
- **rqt_bag**: a GUI for browsing and replaying rosbag files with a timeline view, complementary to the command-line `ros2 bag play`/`record`.

```bash
ros2 run rqt_plot rqt_plot /odom/twist/twist/linear/x
```

### Web-Based and Cross-Platform Visualization: Foxglove Studio

**Foxglove Studio** has become a widely adopted alternative/complement to RViz2, offering a browser-based or desktop-app visualization environment that connects to a live ROS 1/ROS 2 system or to a recorded bag file through the same interface, with panel-based layouts (3D view, plot, raw message inspector, state transitions) that can be customized and shared as layout files.

```mermaid
flowchart TD
    A[Live robot via rosbridge / native ROS 2 connection] --> C[Foxglove Studio]
    B[Recorded .bag / .mcap file] --> C
    C --> D[3D panel]
    C --> E[Plot panel]
    C --> F[Raw message panel]
    C --> G[State transitions panel]
```

[Inference] Foxglove's appeal in team/fleet contexts stems partly from its browser accessibility (no local ROS installation required to view a shared layout) and partly from native support for the `.mcap` recording format, which is designed for more efficient indexed random-access seeking through large recordings than the legacy `.bag` format — a meaningful advantage when investigating a specific timestamp within a multi-hour field recording rather than replaying from the beginning.

### Non-ROS Runtime Introspection: General-Purpose Tools

For components outside the ROS graph (Python backend services, Node.js dashboards), general-purpose runtime introspection tools remain relevant:

- **`py-spy`**: samples a running Python process's call stack without requiring the process to have been started with any special instrumentation, useful for diagnosing why a long-running Python node appears hung, without attaching a full debugger (which would pause execution):

```bash
py-spy dump --pid 12345
py-spy top --pid 12345   # live, continuously-updating view, similar to `top`
```

- **Chrome DevTools Protocol / `node --inspect`**: for Node.js-based fleet dashboards, allows live heap snapshots, CPU profiling, and breakpoint debugging of a running server process via a browser-based inspector.
- **`perf` (Linux)**: system-level CPU profiling applicable to any compiled binary, useful for diagnosing whether a control loop's CPU usage pattern matches expectations, orthogonal to but complementary to ROS-specific tools.

### Live Parameter and State Introspection

```bash
ros2 param list /planning_node
ros2 param get /planning_node max_velocity
ros2 param set /planning_node max_velocity 0.5
```

**Key Points**

- Live parameter introspection/modification is distinct from static configuration file inspection — it reflects the parameter's *actual current value inside the running process*, which can diverge from a YAML config file on disk if the parameter was changed at runtime via `rqt_reconfigure` or a `ros2 param set` call and never persisted back to the file, a discrepancy that has caused confusion when a developer assumes a config file is ground truth for a live system's behavior.

### Common Pitfalls

- **Visualization tool bandwidth competing with production traffic**: subscribing RViz2 or Foxglove to high-bandwidth topics (raw point clouds, uncompressed camera feeds) over the same network link a robot uses for control-critical traffic can itself degrade the system being observed, particularly over Wi-Fi to a mobile robot — a form of the observer effect analogous to breakpoint-induced timing disruption in embedded debugging.
- **Misreading a disconnected TF tree as a sensor fault**: because TF tree breaks and sensor data faults produce visually similar symptoms in RViz2 (missing or misplaced data), `view_frames`/`tf2_echo` should be checked early in diagnosis rather than assuming the sensor itself is at fault.
- **Trusting a stale RViz2/Foxglove view as current**: if a topic's publisher has silently died, most visualization panels continue displaying the last received message indefinitely rather than clearly indicating staleness, unless a message-age/timeout indicator is explicitly configured — leading to a developer debugging against data that no longer reflects reality.
- **Assuming `rqt_graph`'s snapshot is complete**: nodes and connections that come and go dynamically (a node that only briefly subscribes to a topic during a specific behavior state) may not appear in a single point-in-time graph snapshot, giving an incomplete picture of the system's full connectivity across all operating modes.
- **Runtime parameter changes not persisted**: adjusting a parameter live via `rqt_reconfigure` for debugging and then forgetting the change is not saved to the underlying YAML config means the "fix" silently reverts on the next process restart, a discrepancy that is easy to overlook mid-investigation.

**Related Topics**

- TF tree design patterns and common transform tree anti-patterns (multiple parents for one frame)
- `.mcap` file format internals and comparison with legacy rosbag `.bag` format
- Custom rqt/Foxglove panel development for domain-specific visualization needs
- Simulation-based introspection (Gazebo/Ignition state inspection) versus physical-robot introspection
- Profiling tools for real-time performance analysis (Tracetools, LTTng integration with ROS 2)
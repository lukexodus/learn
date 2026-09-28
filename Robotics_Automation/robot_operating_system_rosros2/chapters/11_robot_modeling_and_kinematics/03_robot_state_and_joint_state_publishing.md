## Robot State and Joint State Publishing

### Overview

Robot state publishing is the mechanism by which a robot's kinematic model (defined in URDF) is combined with live joint position data to produce a continuously updated set of coordinate frame transforms — the `tf2` transform tree — that every other component in the system (visualization, planning, perception) relies on to reason about where each part of the robot physically is. Two ROS2 packages divide this responsibility: `joint_state_publisher` produces or forwards joint position values, and `robot_state_publisher` combines those values with the URDF model to compute and broadcast the resulting `tf2` transforms.

### The Division of Responsibility

```mermaid
flowchart TD
    A["URDF (robot_description parameter)"] --> B[robot_state_publisher]
    C["/joint_states topic (sensor_msgs/JointState)"] --> B
    B --> D["tf2 transform tree (/tf, /tf_static)"]
    E["joint_state_publisher or hardware driver"] --> C
    F["joint_state_publisher_gui (manual slider control)"] --> C
```

- **`joint_state_publisher`** — subscribes to nothing by default; either publishes fixed/default joint positions for testing, or (more commonly in a real system) is bypassed entirely in favor of the actual hardware driver or `ros2_control` publishing real joint measurements directly to `/joint_states`
- **`robot_state_publisher`** — subscribes to `/joint_states` and the static `robot_description` parameter (the URDF), and publishes the corresponding `tf2` transforms for every link in the kinematic tree, recomputed continuously as new joint state messages arrive

### The `sensor_msgs/msg/JointState` Message



```
# JointState.msg
std_msgs/Header header
string[] name
float64[] position
float64[] velocity
float64[] effort
```

Each element of `name` corresponds by index to the same-index elements of `position`/`velocity`/`effort` — a joint state message reports the current position (and optionally velocity/effort) of some subset of the robot's named joints, matched against the joint names declared in the URDF. `robot_state_publisher` only needs the `name` and `position` fields to compute forward kinematics; `velocity`/`effort` are commonly left empty unless a downstream consumer specifically requires them.

### Running `robot_state_publisher`

```python
from launch_ros.actions import Node
from launch.substitutions import Command, PathJoinSubstitution
from launch_ros.substitutions import FindPackageShare

robot_description = Command([
    'xacro ',
    PathJoinSubstitution([FindPackageShare('my_robot_description'), 'urdf', 'robot.urdf.xacro'])
])

Node(
    package='robot_state_publisher',
    executable='robot_state_publisher',
    parameters=[{
        'robot_description': robot_description,
        'use_sim_time': False
    }]
)
```

`robot_state_publisher` publishes two related but distinct kinds of transform:

- **`/tf`** — dynamic transforms, corresponding to non-`fixed` joints whose position changes over time as new `/joint_states` messages arrive
- **`/tf_static`** — transforms for `fixed` joints, published once (with `TRANSIENT_LOCAL` durability so late subscribers still receive them) since these never change for the lifetime of the robot description

### Testing Without Real Hardware: `joint_state_publisher_gui`

```python
Node(
    package='joint_state_publisher_gui',
    executable='joint_state_publisher_gui',
)
```

`joint_state_publisher_gui` opens a simple GUI with a slider per non-fixed joint, publishing manually-adjusted values to `/joint_states` — the standard tool for visually verifying a URDF's kinematic structure in RViz before any real hardware or simulator is involved, letting a developer manually move each joint and confirm the model articulates as expected.

```mermaid
flowchart LR
    A["joint_state_publisher_gui (manual sliders)"] --> B["/joint_states topic"]
    B --> C[robot_state_publisher]
    C --> D["/tf, /tf_static"]
    D --> E["RViz (visual verification)"]
```

### Joint State Sources in a Real System

In a deployed system (as opposed to a bench-testing/visualization setup), `/joint_states` is typically published by:

- **`ros2_control`'s controller manager**, aggregating readings from hardware interface plugins for each actuator
- **A vendor-specific hardware driver node**, if the robot uses a driver not integrated with `ros2_control`
- **A simulator** (Gazebo), publishing simulated joint positions as if they were real sensor readings, so the same `robot_state_publisher`/`tf2` pipeline works identically whether the robot is real or simulated

This design — `robot_state_publisher` being agnostic to *where* `/joint_states` values come from — is precisely what allows the same URDF-driven visualization and downstream consumers (navigation, MoveIt) to function unmodified across simulated and real hardware deployments.

### Verifying the Transform Tree

```bash
ros2 run tf2_tools view_frames
ros2 run tf2_ros tf2_echo base_link wheel_left
```

`view_frames` generates a PDF visualization of the entire currently-active `tf2` tree — a common first diagnostic step when a robot's frames don't appear correctly in RViz, revealing whether expected frames are present, correctly parented, or unexpectedly disconnected/duplicated.

```bash
ros2 topic echo /joint_states
```

Directly inspecting `/joint_states` confirms whether joint data is actually being published at all — a `robot_state_publisher` with no incoming `/joint_states` messages will still publish `/tf_static` (fixed joints) but no dynamic `/tf` transforms for movable joints, a common source of "some frames show up, others don't" confusion.

### Robot State Publishing Pipeline Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Robot State Pipeline (svg_diagram)</text>
<rect x="20" y="45" width="180" height="45" class="box" />
<text x="30" y="65" class="txt">URDF</text>
<text x="30" y="80" class="txt">(robot_description param)</text>
<rect x="240" y="45" width="180" height="45" class="box" />
<text x="250" y="65" class="txt">Hardware/Sim/GUI</text>
<text x="250" y="80" class="txt">-&gt; /joint_states</text>
<rect x="90" y="120" width="260" height="40" class="box" />
<text x="100" y="140" class="txt">robot_state_publisher</text>
<text x="100" y="153" class="txt">(forward kinematics)</text>
<line x1="110" y1="90" x2="180" y2="120" stroke="#38bdf8" />
<line x1="330" y1="90" x2="270" y2="120" stroke="#38bdf8" />
<rect x="20" y="190" width="260" height="40" class="box" />
<text x="30" y="210" class="txt">/tf (dynamic transforms)</text>
<text x="30" y="223" class="txt">for non-fixed joints</text>
<rect x="340" y="190" width="260" height="40" class="box" />
<text x="350" y="210" class="txt">/tf_static (fixed joints)</text>
<text x="350" y="223" class="txt">TRANSIENT_LOCAL durability</text>
<line x1="180" y1="160" x2="150" y2="190" stroke="#38bdf8" />
<line x1="260" y1="160" x2="470" y2="190" stroke="#38bdf8" />
</svg>

### Common Pitfalls

- Running `robot_state_publisher` without any node publishing to `/joint_states`, resulting in only static (`fixed`-joint) transforms appearing, with all movable joints missing from `/tf` and RViz showing links stuck at their zero-position offsets
- Running both `joint_state_publisher_gui` and a real hardware driver simultaneously by mistake, causing two independent, conflicting publishers on `/joint_states`
- Forgetting `use_sim_time: True` (or a corresponding launch argument) when running against a simulator with simulated clock, causing `robot_state_publisher`'s transform timestamps to mismatch the simulator's time source and producing `tf2` extrapolation warnings/errors downstream
- Assuming joint names in `/joint_states` messages must appear in a fixed order matching the URDF — `robot_state_publisher` matches by name string, not position, so this is not actually a requirement, but a genuine name mismatch (typo, differing naming convention between URDF and the joint state source) silently drops that joint's transform with no obvious error
- Not accounting for `/tf_static`'s `TRANSIENT_LOCAL` durability when writing a custom subscriber — a subscriber using `VOLATILE` durability QoS may miss fixed-joint transforms published before it started listening

[Inference] The precise default behavior of `joint_state_publisher` (whether it publishes default/zero positions automatically when no other source exists, versus requiring explicit configuration) has had some behavioral differences across ROS2 distributions and package versions, so exact default-value behavior should be verified against the specific package version in use rather than assumed uniform.

**Related Topics**

- `tf2` Fundamentals: Frames, Transforms, and Time
- `ros2_control` Hardware Interfaces and Controller Manager
- URDF Fundamentals and Xacro-Generated Models
- Diagnosing Transform Tree Issues with `tf2_tools` and `tf2_echo`
- Simulated Time (`use_sim_time`) Synchronization Across Nodes
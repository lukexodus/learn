## Diagnostics and Robot State Publishing


### Overview

Two infrastructure concerns appear in nearly every ROS 2 robot, and both are about making the system *observable and consistent* rather than about producing motion or perception:

1. **Robot state publishing** answers "what is the robot's geometry right now?" A URDF (usually generated from xacro) describes links and joints; `robot_state_publisher` combines that model with joint positions from `sensor_msgs/msg/JointState` messages and publishes the resulting coordinate-frame transforms on `/tf` and `/tf_static`. Every other component (navigation, perception, manipulation, visualization) relies on these transforms.
2. **Diagnostics** answers "is the robot healthy right now?" Nodes report structured health status (`diagnostic_msgs/msg/DiagnosticArray`) on `/diagnostics`; an aggregator groups and summarizes them on `/diagnostics_agg`; monitors, supervisors, and operators consume the result.

| Component | Package | Role |
| --- | --- | --- |
| `robot_state_publisher` | `robot_state_publisher` | URDF + joint states to TF; republishes `robot_description` |
| `joint_state_publisher` / `_gui` | `joint_state_publisher`, `joint_state_publisher_gui` | Default or slider-driven joint states for testing and visualization |
| `xacro` | `xacro` | Macro/parameter expansion for URDF |
| `tf2_ros` (`static_transform_publisher`, broadcasters, listeners, buffers) | `tf2_ros` | Transform distribution and lookup |
| `diagnostic_updater` | `diagnostic_updater` | Library for nodes to publish periodic diagnostic tasks |
| `diagnostic_aggregator` | `diagnostic_aggregator` | Groups, summarizes, and time-outs diagnostics |
| `rqt_robot_monitor`, `rqt_runtime_monitor` | `rqt_robot_monitor`, `rqt_runtime_monitor` | Operator GUIs for diagnostics |

**Key Points**

- `robot_state_publisher` publishes transforms only for joints that appear in the URDF; moving joints require a `JointState` source, while fixed joints are published once on `/tf_static`.
- `/tf_static` uses a transient-local (latched) QoS profile so that late-starting nodes still receive the static transforms; publishers and subscribers of static transforms must keep QoS compatible.
- Diagnostic status levels are `OK`, `WARN`, `ERROR`, and `STALE`; diagnostics are advisory observability data, not a substitute for safety-rated protection functions.
- Parameter names, executable names, and launch conventions vary between ROS 2 distributions (Foxy, Galactic, Humble, Iron, Jazzy, Rolling); verify against the installed packages.

### Architecture

(svg_diagram) Robot state and diagnostics data paths:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="920" height="470" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Robot State and Diagnostics Data Paths (svg_diagram)</title>
<text x="460" y="24" text-anchor="middle" font-size="16" font-weight="bold">Robot State and Diagnostics Data Paths (svg_diagram)</text>

<text x="20" y="56" font-weight="bold" fill="`#15803d`">Robot state publishing</text>

<rect x="20" y="70" width="140" height="56" rx="8" fill="#f1f5f9" stroke="#475569" />
<text x="90" y="94" text-anchor="middle">URDF / xacro</text>
<text x="90" y="112" text-anchor="middle" font-size="11">robot model</text>
<rect x="200" y="70" width="170" height="56" rx="8" fill="#e6f7ec" stroke="#15803d" />
<text x="285" y="94" text-anchor="middle">robot_state_publisher</text>
<text x="285" y="112" text-anchor="middle" font-size="11">param: robot_description</text>
<rect x="20" y="170" width="140" height="56" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="90" y="194" text-anchor="middle">Joint state source</text>
<text x="90" y="212" text-anchor="middle" font-size="11">ros2_control / driver / JSP</text>
<rect x="430" y="50" width="130" height="44" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="495" y="77" text-anchor="middle">/tf (dynamic)</text>
<rect x="430" y="108" width="130" height="44" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="495" y="130" text-anchor="middle">/tf_static</text>
<text x="495" y="145" text-anchor="middle" font-size="10">transient local</text>
<rect x="620" y="70" width="270" height="56" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="755" y="94" text-anchor="middle">TF consumers</text>
<text x="755" y="112" text-anchor="middle" font-size="11">Nav2, MoveIt, RViz, perception, SLAM</text>
<line x1="160" y1="98" x2="198" y2="98" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="90" y1="170" x2="250" y2="128" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<text x="140" y="160" font-size="11">/joint_states</text>
<line x1="370" y1="90" x2="428" y2="74" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="370" y1="106" x2="428" y2="128" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="560" y1="74" x2="618" y2="92" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="560" y1="130" x2="618" y2="108" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />

<text x="20" y="276" font-weight="bold" fill="`#b91c1c`">Diagnostics</text>

<rect x="20" y="290" width="180" height="60" rx="8" fill="#fde8e8" stroke="#b91c1c" />
<text x="110" y="314" text-anchor="middle">Application nodes</text>
<text x="110" y="332" text-anchor="middle" font-size="11">diagnostic_updater tasks</text>
<rect x="250" y="290" width="130" height="60" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="315" y="316" text-anchor="middle">/diagnostics</text>
<text x="315" y="334" text-anchor="middle" font-size="11">DiagnosticArray</text>
<rect x="430" y="290" width="170" height="60" rx="8" fill="#e6f7ec" stroke="#15803d" />
<text x="515" y="314" text-anchor="middle">diagnostic_aggregator</text>
<text x="515" y="332" text-anchor="middle" font-size="11">analyzers: group, timeout</text>
<rect x="650" y="270" width="240" height="44" rx="8" fill="#fff4e5" stroke="#c2410c" />
<text x="770" y="297" text-anchor="middle">/diagnostics_agg, /diagnostics_toplevel_state</text>
<rect x="650" y="334" width="110" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="705" y="356" text-anchor="middle">rqt_robot_</text>
<text x="705" y="372" text-anchor="middle">monitor</text>
<rect x="780" y="334" width="110" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="835" y="356" text-anchor="middle">Health</text>
<text x="835" y="372" text-anchor="middle">supervisor</text>
<line x1="200" y1="320" x2="248" y2="320" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="380" y1="320" x2="428" y2="320" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="600" y1="312" x2="648" y2="294" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="740" y1="314" x2="710" y2="332" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="800" y1="314" x2="830" y2="332" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<rect x="20" y="410" width="870" height="40" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="455" y="435" text-anchor="middle" font-size="12">TF health (rate, age, completeness) is itself a diagnostic: the two lanes meet in the health supervisor</text>
</svg>

### Mathematical Foundations

#### Forward Kinematics via Transform Chains

Each joint in a URDF defines a fixed `origin` transform from the parent link frame to the joint frame, followed by a joint-dependent motion $T_{joint}(q)$. The transform from a parent link to a child link is

$${}^{parent}T_{child}(q) = T_{origin} \, T_{joint}(q)$$

and the pose of any link relative to a root link is the product along the chain:

$${}^{root}T_{link_n} = \prod_{i=1}^{n} {}^{link_{i-1}}T_{link_i}(q_i)$$

For a revolute or continuous joint rotating by angle $q$ about a unit axis $\mathbf{a}$ (the `axis` element), the rotation matrix follows Rodrigues' formula:

$$R(q) = I + \sin(q)\,[\mathbf{a}]_\times + (1 - \cos(q))\,[\mathbf{a}]_\times^2$$

where $[\mathbf{a}]_\times$ is the skew-symmetric matrix of $\mathbf{a}$. For a prismatic joint with displacement $d$, the translation is $\mathbf{t} = d\,\mathbf{a}$. `robot_state_publisher` performs this chain evaluation (through its kinematic tree) and publishes each parent-to-child transform individually; TF consumers compose them as needed.

A mimic joint couples a follower joint to a leader:

$$q_{follower} = m \cdot q_{leader} + c$$

where $m$ is the `multiplier` and $c$ the `offset` of the `mimic` element.

#### Transform Interpolation and Staleness

TF buffers store a time history of each transform and linearly interpolate (spherical linear interpolation for rotation) between samples. A lookup at time $t$ succeeds if $t$ lies within the buffered interval; a request beyond the latest sample requires extrapolation, which TF refuses by default (an "extrapolation into the future" error). Transform age is

$$\text{age} = t_{now} - t_{stamp}$$

and is a useful health metric.

#### Diagnostic Frequency Check

A frequency diagnostic estimates the publication rate over a sliding window of $n$ intervals:

$$\hat{f} = \frac{N_{events}}{t_{end} - t_{start}}$$

With configured bounds $f_{min}$, $f_{max}$ and fractional tolerance $\epsilon$, a typical check reports `OK` when

$$f_{min}(1 - \epsilon) \le \hat{f} \le f_{max}(1 + \epsilon)$$

and `WARN` otherwise (zero events in the window is commonly reported as `ERROR` or "no events"). Exact semantics are implemented in `diagnostic_updater::FrequencyStatus`; check the installed version for edge-case behavior.

#### Staleness in Aggregation

The aggregator marks an item `STALE` when no update arrived within its configured `timeout` $T$:

$$t_{now} - t_{last\_update} > T \;\Rightarrow\; \text{level} = \text{STALE}$$

A group's level is derived from its members (the worst member level in the standard analyzers, with staleness handled separately).

### Part I: Robot State Publishing

#### URDF and Xacro

URDF (Unified Robot Description Format) is an XML description of a robot's kinematic tree: `<link>` elements (with visual, collision, and inertial properties) connected by `<joint>` elements.

| Joint type | Motion | `joint_states` required | Notes |
| --- | --- | --- | --- |
| `fixed` | none | no | Published once on `/tf_static` |
| `revolute` | rotation, with limits | yes | Requires `<limit>` with `lower`, `upper`, `effort`, `velocity` |
| `continuous` | unlimited rotation | yes | Wheels, rotating turrets |
| `prismatic` | translation, with limits | yes | Requires `<limit>` |
| `floating`, `planar` | 6-DoF / planar | not through `joint_states` | Generally not handled by `robot_state_publisher`; publish these transforms from the node that estimates them (for example localization) |

Xacro adds properties, math, macros, includes, and arguments. Using it keeps wheel, sensor, and arm definitions DRY and parametrizable per robot variant.

**Example: xacro robot description (`diff_bot.urdf.xacro`)**

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="diff_bot">

  <xacro:property name="wheel_radius" value="0.05"/>
  <xacro:property name="wheel_width"  value="0.03"/>
  <xacro:property name="wheel_sep"    value="0.30"/>

  <!-- Planar projection of the robot on the ground (REP 120 style base_footprint) -->
  <link name="base_footprint"/>

  <link name="base_link">
    <visual>
      <geometry><box size="0.40 0.25 0.10"/></geometry>
      <material name="body"><color rgba="0.2 0.4 0.8 1.0"/></material>
    </visual>
    <collision>
      <geometry><box size="0.40 0.25 0.10"/></geometry>
    </collision>
    <inertial>
      <mass value="8.0"/>
      <inertia ixx="0.06" ixy="0" ixz="0" iyy="0.13" iyz="0" izz="0.17"/>
    </inertial>
  </link>

  <joint name="base_joint" type="fixed">
    <parent link="base_footprint"/>
    <child link="base_link"/>
    <origin xyz="0 0 0.06" rpy="0 0 0"/>
  </joint>

  <!-- Wheel macro: side is "left" or "right"; y is the lateral offset -->
  <xacro:macro name="wheel" params="side y">
    <link name="${side}_wheel">
      <visual>
        <origin rpy="1.5708 0 0"/>
        <geometry><cylinder radius="${wheel_radius}" length="${wheel_width}"/></geometry>
      </visual>
      <collision>
        <origin rpy="1.5708 0 0"/>
        <geometry><cylinder radius="${wheel_radius}" length="${wheel_width}"/></geometry>
      </collision>
      <inertial>
        <mass value="0.4"/>
        <inertia ixx="0.0004" ixy="0" ixz="0" iyy="0.0005" iyz="0" izz="0.0004"/>
      </inertial>
    </link>
    <joint name="${side}_wheel_joint" type="continuous">
      <parent link="base_link"/>
      <child link="${side}_wheel"/>
      <origin xyz="0 ${y} -0.01" rpy="0 0 0"/>
      <axis xyz="0 1 0"/>
    </joint>
  </xacro:macro>

  <xacro:wheel side="left"  y="${ wheel_sep / 2}"/>
  <xacro:wheel side="right" y="${-wheel_sep / 2}"/>

  <!-- Fixed sensors -->
  <link name="laser"/>
  <joint name="laser_joint" type="fixed">
    <parent link="base_link"/>
    <child link="laser"/>
    <origin xyz="0.10 0 0.08" rpy="0 0 0"/>
  </joint>

  <link name="imu_link"/>
  <joint name="imu_joint" type="fixed">
    <parent link="base_link"/>
    <child link="imu_link"/>
    <origin xyz="0 0 0.02" rpy="0 0 0"/>
  </joint>

  <!-- Pan mast: one movable joint carrying a camera -->
  <link name="mast_link">
    <visual>
      <origin xyz="0 0 0.05"/>
      <geometry><cylinder radius="0.01" length="0.10"/></geometry>
    </visual>
  </link>
  <joint name="pan_joint" type="revolute">
    <parent link="base_link"/>
    <child link="mast_link"/>
    <origin xyz="0.15 0 0.05" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-1.57" upper="1.57" effort="1.0" velocity="2.0"/>
  </joint>

  <link name="camera_link"/>
  <joint name="camera_joint" type="fixed">
    <parent link="mast_link"/>
    <child link="camera_link"/>
    <origin xyz="0.02 0 0.10" rpy="0 0 0"/>
  </joint>
</robot>
```

**Validating and inspecting the model**

```bash
xacro diff_bot.urdf.xacro > /tmp/diff_bot.urdf
check_urdf /tmp/diff_bot.urdf
urdf_to_graphviz /tmp/diff_bot.urdf /tmp/diff_bot     # produces a PDF of the kinematic tree
```

**Output** (illustrative)

```text
robot name is: diff_bot
---------- Successfully Parsed XML ---------------
root Link: base_footprint has 1 child(ren)
    child(1):  base_link
        child(1):  left_wheel
        child(2):  right_wheel
        child(3):  laser
        child(4):  imu_link
        child(5):  mast_link
            child(1):  camera_link
```

**Modeling guidance**

- Keep `base_footprint` (ground projection) and `base_link` (robot body) as separate frames if navigation stacks expect a footprint frame.
- Place sensor frames according to the vendor's documented optical or measurement origin; camera optical frames conventionally follow x right, y down, z forward and are connected to a body-convention camera link by a fixed rotation.
- Model inertia and collision geometry carefully if the URDF is also used by simulators or controllers; visual meshes can remain detailed while collision geometry stays simple.
- Use package-relative mesh URIs (`package://my_robot_description/meshes/...`) so the model resolves on any machine.

#### robot_state_publisher

**Inputs**

- Parameter `robot_description` (string): the URDF XML text.
- Topic `joint_states` (`sensor_msgs/msg/JointState`).

**Outputs**

- `/tf`: transforms for movable joints, driven by `joint_states`.
- `/tf_static`: transforms for fixed joints, published once.
- Topic `robot_description` (`std_msgs/msg/String`, transient-local QoS): republished URDF so that other nodes (RViz, simulators, planners) can obtain the model without reading a parameter from another node.

**Common parameters**

| Parameter | Meaning |
| --- | --- |
| `robot_description` | URDF string |
| `publish_frequency` | Maximum rate for publishing dynamic transforms (Hz); default is commonly 20 |
| `use_tf_static` | Publish fixed joints on `/tf_static` (default true) |
| `ignore_timestamp` | Use the current time for transforms instead of the `JointState` header stamp |
| `frame_prefix` | Prefix added to all frame names; used for multi-robot namespacing |
| `use_sim_time` | Use `/clock` |

[Unverified] The exact throttling relationship between `publish_frequency` and incoming `joint_states` rate has differed across releases; measure `/tf` with `ros2 topic hz` for the installed version.

**Behavior to remember**

- Only joints in the URDF produce transforms; names in `JointState` that are not in the URDF are ignored (with a warning).
- Movable joints with no received state produce no transform until a value arrives. Absent TF edges then break the tree for consumers, so every non-fixed joint must have a state source (a real driver, simulation, `joint_state_publisher`, or `joint_state_broadcaster`).
- Partial `JointState` messages are acceptable; the node keeps the last known position for each joint.
- Header stamps in `JointState` become TF stamps. Stamps from a different clock domain (wall time vs. simulated time) cause lookup failures.

**Example: launch file (xacro expansion into the parameter)**

```python
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition
from launch.substitutions import Command, LaunchConfiguration
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    pkg = get_package_share_directory('diff_bot_description')
    xacro_file = os.path.join(pkg, 'urdf', 'diff_bot.urdf.xacro')

    use_sim_time = LaunchConfiguration('use_sim_time')
    use_jsp = LaunchConfiguration('use_jsp')

    # ParameterValue(..., value_type=str) prevents the XML text from being parsed as YAML.
    robot_description = ParameterValue(Command(['xacro ', xacro_file]), value_type=str)

    return LaunchDescription([
        DeclareLaunchArgument('use_sim_time', default_value='false'),
        DeclareLaunchArgument('use_jsp', default_value='false',
                              description='Run joint_state_publisher (testing only)'),

        Node(
            package='robot_state_publisher',
            executable='robot_state_publisher',
            name='robot_state_publisher',
            output='screen',
            parameters=[{
                'robot_description': robot_description,
                'use_sim_time': use_sim_time,
                'publish_frequency': 50.0,
            }],
        ),

        Node(
            package='joint_state_publisher',
            executable='joint_state_publisher',
            name='joint_state_publisher',
            condition=IfCondition(use_jsp),
            parameters=[{'use_sim_time': use_sim_time}],
        ),
    ])
```

**Verification commands**

```bash
ros2 launch diff_bot_description state_publisher.launch.py use_jsp:=true
ros2 run tf2_tools view_frames                     # writes frames_<timestamp>.pdf
ros2 run tf2_ros tf2_echo base_link camera_link
ros2 topic echo /tf_static --qos-durability transient_local --qos-reliability reliable --once
ros2 topic info -v /tf_static
ros2 param get /robot_state_publisher robot_description
```

#### Joint State Sources

| Source | Use | Notes |
| --- | --- | --- |
| Hardware driver or `ros2_control` `joint_state_broadcaster` | Real robots | The broadcaster publishes measured joint states from hardware interfaces on `joint_states` |
| Simulator plugins (Gazebo) | Simulation | Typically through a ros2_control plugin or a joint-state publisher plugin |
| `joint_state_publisher` | Visualization/testing | Publishes default (zero) positions for all non-fixed joints and can aggregate other topics through `source_list` |
| `joint_state_publisher_gui` | Interactive testing | Sliders within joint limits; never run it together with a real driver on the same topic |
| Custom node | Special devices | Must publish consistent joint names, header stamps, and units (radians, meters) |

`joint_state_publisher` options include `rate`, `source_list` (topics to merge), `publish_default_positions`, `use_mimic_tags`, and `delta`. Parameter names may differ between versions.

**Example: custom joint state publisher (Python)**

```python
import math
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import JointState


class SimJointStates(Node):
    """Publishes wheel and pan joint states for testing a robot_state_publisher setup."""

    WHEELS = ('left_wheel_joint', 'right_wheel_joint')
    PAN = 'pan_joint'

    def __init__(self):
        super().__init__('sim_joint_states')
        rate = self.declare_parameter('rate_hz', 50.0).value
        self.wheel_speed = self.declare_parameter('wheel_speed_rad_s', 2.0).value
        self.pan_amp = self.declare_parameter('pan_amplitude_rad', 1.0).value   # within +/-1.57 limit
        self.pub = self.create_publisher(JointState, 'joint_states', 10)
        self.t0 = self.get_clock().now()
        self.create_timer(1.0 / rate, self.tick)

    def tick(self):
        now = self.get_clock().now()
        t = (now - self.t0).nanoseconds * 1e-9

        msg = JointState()
        msg.header.stamp = now.to_msg()
        msg.name = [*self.WHEELS, self.PAN]
        msg.position = [self.wheel_speed * t, self.wheel_speed * t,
                        self.pan_amp * math.sin(0.5 * t)]
        msg.velocity = [self.wheel_speed, self.wheel_speed,
                        0.5 * self.pan_amp * math.cos(0.5 * t)]
        self.pub.publish(msg)


def main():
    rclpy.init()
    rclpy.spin(SimJointStates())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

When the node uses `use_sim_time`, `self.get_clock().now()` follows `/clock`, which keeps joint state stamps consistent with the rest of a simulated system.

#### TF2 Broadcasting and Lookup

Transforms that do not come from the URDF (for example `odom` to `base_link`, or a calibration result) are published through `tf2_ros` broadcasters.

**Static transform from the command line (named-argument form in recent distributions)**

```bash
ros2 run tf2_ros static_transform_publisher \
  --x 0.1 --y 0 --z 0.2 --roll 0 --pitch 0 --yaw 0 \
  --frame-id base_link --child-frame-id gps_link
```

Older releases used positional arguments (`x y z yaw pitch roll frame_id child_frame_id`); the positional form is deprecated in newer releases.

**Dynamic broadcast and lookup (Python)**

```python
import rclpy
from rclpy.duration import Duration
from rclpy.node import Node
from rclpy.time import Time
from geometry_msgs.msg import TransformStamped
from tf2_ros import Buffer, TransformBroadcaster, TransformListener, TransformException


class FrameDemo(Node):
    def __init__(self):
        super().__init__('frame_demo')
        self.broadcaster = TransformBroadcaster(self)
        self.buffer = Buffer()
        self.listener = TransformListener(self.buffer, self)
        self.create_timer(0.05, self.publish_frame)
        self.create_timer(1.0, self.lookup)

    def publish_frame(self):
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id = 'base_link'
        t.child_frame_id = 'tool_calibrated'
        t.transform.translation.x = 0.25
        t.transform.rotation.w = 1.0
        self.broadcaster.sendTransform(t)

    def lookup(self):
        try:
            tf = self.buffer.lookup_transform(
                'base_footprint', 'camera_link', Time(), timeout=Duration(seconds=0.2))
            p = tf.transform.translation
            self.get_logger().info(f'camera in footprint: x={p.x:.3f} y={p.y:.3f} z={p.z:.3f}')
        except TransformException as exc:
            self.get_logger().warn(f'lookup failed: {exc}', throttle_duration_sec=2.0)


def main():
    rclpy.init()
    rclpy.spin(FrameDemo())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

`Time()` requests the latest available transform; to transform sensor data at its capture time, pass the message header stamp and a timeout so the buffer can wait for the transform to arrive.

#### Transform Tree Design Rules

1. **Tree, not graph**: each frame has exactly one parent. Two publishers for the same child frame produce flickering or inconsistent transforms.
2. **Single publisher per edge**: URDF edges belong to `robot_state_publisher`; `odom` to `base_link` belongs to the odometry or state estimator; `map` to `odom` belongs to the localization system.
3. **Stable frame names**: define names once and reuse them in URDF, drivers, estimators, and navigation configuration.
4. **Static vs dynamic**: anything that never changes at runtime belongs in the URDF or a static publisher; avoid publishing constant transforms at a high rate on `/tf`.
5. **Stamp discipline**: stamp transforms with the time they are valid; do not stamp with `Time(0)` in broadcasters. Use simulated time consistently.
6. **Namespacing**: for multi-robot systems use `frame_prefix` (or a prefix xacro argument) and namespace-scoped nodes; remember that `/tf` and `/tf_static` are global topics unless remapped.
7. **Joint names are an API**: controllers, URDF, and `JointState` publishers must agree exactly.

#### Startup Behavior and QoS

```mermaid
sequenceDiagram
    participant L as Launch
    participant X as xacro
    participant R as robot_state_publisher
    participant J as Joint state source
    participant C as Late-starting TF consumer
    L->>X: expand diff_bot.urdf.xacro
    X-->>L: URDF XML string
    L->>R: start node with robot_description parameter
    R->>R: parse URDF, build kinematic tree
    R-->>R: publish fixed joints on /tf_static (transient local)
    R-->>R: publish robot_description topic (transient local)
    J->>R: /joint_states (name, position, stamp)
    R-->>R: publish movable joint transforms on /tf
    Note over C: starts several seconds later
    C->>R: subscribe /tf_static (transient local)
    R-->>C: latched static transforms delivered immediately
    C->>R: subscribe /tf (volatile)
    R-->>C: dynamic transforms from now on
```

If a custom node publishes static transforms with a volatile QoS profile, late subscribers never see them. Use `tf2_ros::StaticTransformBroadcaster` (C++) or `StaticTransformBroadcaster` (Python), which apply the correct QoS profile.

#### Common State Publishing Problems

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| RViz "No transform from [X] to [Fixed Frame]" | Missing joint state or missing static transform | Check `ros2 topic echo /joint_states`, `view_frames`, and frame names |
| Robot model appears at the origin with all joints at zero | Only default joint states are being published | Start the real joint state source; do not leave `joint_state_publisher` running with a driver |
| Two `joint_states` publishers fight (jitter) | `joint_state_publisher_gui` or default publisher running with a driver | Run one authoritative source or merge through `source_list` |
| Transform lookups fail with "extrapolation into the future/past" | Clock mismatch, latency, or insufficient timeout | Align `use_sim_time`; add lookup timeouts; check publisher rates |
| URDF parse failure | Invalid XML, xacro error, missing `<limit>` for revolute joint | Run `xacro` and `check_urdf` in CI |
| `robot_description` parameter parsed as a number or list | Launch passes the xacro output without `ParameterValue(..., value_type=str)` | Wrap the `Command` substitution as shown |
| Late-started nodes miss fixed transforms | Static transforms published with incompatible QoS | Use the standard static broadcaster or `robot_state_publisher` |
| Multiple robots share frame names | No prefix or namespace | Use `frame_prefix`, namespaced launch, and per-robot URDF arguments |

### Part II: Diagnostics

#### Message Model

`diagnostic_msgs/msg/DiagnosticArray`:

- `header`: stamp of the report.
- `status[]`: array of `DiagnosticStatus`.

`diagnostic_msgs/msg/DiagnosticStatus`:

| Field | Meaning |
| --- | --- |
| `level` | `OK` (0), `WARN` (1), `ERROR` (2), `STALE` (3) |
| `name` | Unique name of the component or check, conventionally `node_name: task_name` when produced by `diagnostic_updater` |
| `message` | Short human-readable summary |
| `hardware_id` | Identifier of the physical device (serial number, bus address) or empty if not applicable |
| `values[]` | `KeyValue` pairs (`key`, `value`), both strings, with detailed measurements |

In Python, the `level` field of a received message is a `bytes` value (the message type is `byte`), so comparisons should use the generated constants (`DiagnosticStatus.OK`) or convert with `int.from_bytes`.

**Semantics (recommended convention)**

| Level | Meaning | Typical response |
| --- | --- | --- |
| `OK` | Operating within expected bounds | none |
| `WARN` | Degraded or approaching a limit; operation can continue | notify, schedule maintenance, reduce workload |
| `ERROR` | Fault; function impaired or unsafe to continue | stop or switch to a safe behavior, raise alarm |
| `STALE` | No recent update (the reporter may have failed) | treat as unknown; typically as severe as `ERROR` for critical components |

#### diagnostic_updater

`diagnostic_updater` is the library nodes use to publish diagnostics. An `Updater` holds a list of **diagnostic tasks**; a timer calls every task periodically (default about 1 Hz; configurable through the updater's period or the `diagnostic_updater.period` parameter, depending on the version), collects their statuses, prefixes names with the node name, and publishes one `DiagnosticArray`.

**Provided tasks**

| Class | Purpose |
| --- | --- |
| `FunctionDiagnosticTask` / member-function callbacks | Arbitrary user checks |
| `FrequencyStatus` | Event rate within bounds |
| `TimeStampStatus` | Header stamps neither too old nor too far in the future, and monotonic |
| `TopicDiagnostic` | Combined frequency and timestamp checks; call `tick(stamp)` for each message |
| `DiagnosedPublisher` | Publisher wrapper that ticks automatically on publish |
| `CompositeDiagnosticTask` | Combine several tasks into one status |

**Example: C++ motor driver node with a custom check and a topic diagnostic**

```cpp
#include <chrono>
#include <cmath>
#include <memory>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/joint_state.hpp>
#include <diagnostic_msgs/msg/diagnostic_status.hpp>
#include <diagnostic_updater/diagnostic_updater.hpp>
#include <diagnostic_updater/publisher.hpp>

using diagnostic_msgs::msg::DiagnosticStatus;
using namespace std::chrono_literals;

class MotorDriverNode : public rclcpp::Node
{
public:
  MotorDriverNode()
  : Node("motor_driver_node"), updater_(this)
  {
    temp_warn_c_  = declare_parameter<double>("temp_warn_c", 60.0);
    temp_error_c_ = declare_parameter<double>("temp_error_c", 80.0);
    min_freq_     = declare_parameter<double>("min_joint_state_hz", 40.0);
    max_freq_     = declare_parameter<double>("max_joint_state_hz", 60.0);

    pub_ = create_publisher<sensor_msgs::msg::JointState>("joint_states", 10);

    updater_.setHardwareID("motor_driver_0");
    updater_.add("Driver", this, &MotorDriverNode::checkDriver);

    topic_diag_ = std::make_unique<diagnostic_updater::TopicDiagnostic>(
      "joint_states", updater_,
      diagnostic_updater::FrequencyStatusParam(&min_freq_, &max_freq_, 0.1, 10),
      diagnostic_updater::TimeStampStatusParam());

    timer_ = create_wall_timer(20ms, std::bind(&MotorDriverNode::tick, this));
  }

private:
  void tick()
  {
    // Placeholder for reading the real device
    t_ += 0.02;
    temp_c_ = 40.0 + 2.0 * std::fmod(t_, 30.0);   // simulated warm-up ramp
    voltage_v_ = 24.0 - 0.1 * std::sin(t_);

    sensor_msgs::msg::JointState msg;
    msg.header.stamp = now();
    msg.name = {"left_wheel_joint", "right_wheel_joint"};
    msg.position = {t_, t_};
    pub_->publish(msg);
    topic_diag_->tick(msg.header.stamp);   // accepts the header stamp in recent releases
  }

  void checkDriver(diagnostic_updater::DiagnosticStatusWrapper & stat)
  {
    if (!connected_) {
      stat.summary(DiagnosticStatus::ERROR, "Driver link lost");
    } else if (temp_c_ >= temp_error_c_) {
      stat.summary(DiagnosticStatus::ERROR, "Over-temperature");
    } else if (temp_c_ >= temp_warn_c_) {
      stat.summary(DiagnosticStatus::WARN, "Temperature high");
    } else {
      stat.summary(DiagnosticStatus::OK, "Driver nominal");
    }
    stat.add("Temperature (C)", temp_c_);
    stat.add("Bus voltage (V)", voltage_v_);
    stat.add("Connected", connected_ ? "true" : "false");
  }

  diagnostic_updater::Updater updater_;
  std::unique_ptr<diagnostic_updater::TopicDiagnostic> topic_diag_;
  rclcpp::Publisher<sensor_msgs::msg::JointState>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
  double temp_warn_c_, temp_error_c_, min_freq_, max_freq_;
  double t_{0.0}, temp_c_{40.0}, voltage_v_{24.0};
  bool connected_{true};
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<MotorDriverNode>());
  rclcpp::shutdown();
  return 0;
}
```

The `TopicDiagnostic` tick overloads and constructor argument types differ slightly between releases; consult the installed `diagnostic_updater/publisher.hpp`.

`package.xml` and `CMakeLists.txt` dependencies:

```xml
<depend>rclcpp</depend>
<depend>sensor_msgs</depend>
<depend>diagnostic_msgs</depend>
<depend>diagnostic_updater</depend>
```

```cmake
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(diagnostic_msgs REQUIRED)
find_package(diagnostic_updater REQUIRED)

add_executable(motor_driver_node src/motor_driver_node.cpp)
ament_target_dependencies(motor_driver_node rclcpp sensor_msgs diagnostic_msgs diagnostic_updater)
install(TARGETS motor_driver_node DESTINATION lib/${PROJECT_NAME})
```

**Example: Python task using `diagnostic_updater`**

```python
import rclpy
from rclpy.node import Node
from diagnostic_msgs.msg import DiagnosticStatus
from diagnostic_updater import Updater, DiagnosticStatusWrapper


class LidarMonitor(Node):
    def __init__(self):
        super().__init__('lidar_monitor')
        self.rpm = 600.0
        self.updater = Updater(self)
        self.updater.setHardwareID('lidar_sn_12345')
        self.updater.add('Spin', self.check_spin)
        self.create_timer(0.5, self.simulate)

    def simulate(self):
        self.rpm = 600.0   # replace with a real reading

    def check_spin(self, stat: DiagnosticStatusWrapper):
        if self.rpm < 300.0:
            stat.summary(DiagnosticStatus.ERROR, 'Motor stalled')
        elif self.rpm < 500.0:
            stat.summary(DiagnosticStatus.WARN, 'Low spin rate')
        else:
            stat.summary(DiagnosticStatus.OK, 'Spinning')
        stat.add('RPM', f'{self.rpm:.0f}')
        return stat          # the Python API expects the status to be returned


def main():
    rclpy.init()
    rclpy.spin(LidarMonitor())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

**Output** (illustrative, `ros2 topic echo /diagnostics --once`)

```text
header:
  stamp: {sec: 1727800100, nanosec: 500000000}
  frame_id: ''
status:
- level: "\0"
  name: 'lidar_monitor: Spin'
  message: Spinning
  hardware_id: lidar_sn_12345
  values:
  - {key: RPM, value: '600'}
- level: "\0"
  name: 'lidar_monitor: heartbeat'
  message: Alive
  hardware_id: lidar_sn_12345
  values:
  - {key: Heartbeat, value: ''}
```

(The updater typically adds a "heartbeat" status; presentation details vary by release.)

**Design guidance for diagnostic tasks**

- Keep callbacks **fast and non-blocking**: they run on the updater's timer. Read cached state updated by the main logic; do not perform blocking I/O inside a diagnostic callback.
- Report **raw values** (`values[]`) along with the summary so operators and log analysis can see the numbers behind a level.
- Set **thresholds as parameters**, not constants.
- Use `hardware_id` to tie a status to a physical unit so fleet analysis can follow a part across robots.
- Do not report `ERROR` for transient glitches; require persistence (debounce) in the node's logic before escalating.
- Report health for the things that matter operationally: sensor rates and timestamps, actuator temperature/voltage/current, communication links, battery, compute load (CPU, memory, disk, thermal), time synchronization, localization confidence, and TF freshness.

#### diagnostic_aggregator

With many nodes publishing flat lists on `/diagnostics`, the aggregator organizes statuses into a tree (a hierarchy of categories), applies timeouts, and publishes a summarized view on `/diagnostics_agg` together with a single overall status on `/diagnostics_toplevel_state`.

**Analyzers** (configured by plugin type)

| Plugin | Function |
| --- | --- |
| `diagnostic_aggregator/GenericAnalyzer` | Matches statuses by `startswith`, `contains`, `name`, or `regex`; groups them under a `path`; handles `timeout` and expected items |
| `diagnostic_aggregator/AnalyzerGroup` | Nests several analyzers under a common path |
| `diagnostic_aggregator/DiscardAnalyzer` | Drops matching statuses |
| `diagnostic_aggregator/IgnoreAnalyzer` | Matches without reporting them |

Frequently used `GenericAnalyzer` options include `path`, `startswith`, `contains`, `name`, `regex`, `expected` (items that must be present), `timeout` (seconds before `STALE`), `num_items` (expected count), `remove_prefix`, `find_and_remove_prefix`, and `discard_stale`.

**Example: aggregator configuration (`analyzers.yaml`)**

```yaml
analyzers:
  ros__parameters:
    path: Robot
    motors:
      type: diagnostic_aggregator/GenericAnalyzer
      path: Motors
      startswith: ['motor_driver_node:']
      timeout: 5.0
    sensors:
      type: diagnostic_aggregator/GenericAnalyzer
      path: Sensors
      startswith: ['lidar_monitor:', 'imu_monitor:']
      timeout: 5.0
    compute:
      type: diagnostic_aggregator/GenericAnalyzer
      path: Compute
      contains: ['cpu', 'memory', 'ntp']
      timeout: 10.0
```

The top-level YAML key corresponds to the aggregator node's name in the distributions where it is named `analyzers`; confirm with `ros2 node list` after launch.

**Example: launch file**

```python
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    cfg = os.path.join(get_package_share_directory('diff_bot_bringup'), 'config', 'analyzers.yaml')
    return LaunchDescription([
        Node(package='diagnostic_aggregator', executable='aggregator_node',
             output='screen', parameters=[cfg]),
        Node(package='diff_bot_bringup', executable='motor_driver_node', output='screen'),
        Node(package='diff_bot_bringup', executable='lidar_monitor.py', output='screen'),
    ])
```

**Viewing**

```bash
ros2 run rqt_robot_monitor rqt_robot_monitor      # tree of aggregated status
ros2 run rqt_runtime_monitor rqt_runtime_monitor  # raw, unaggregated statuses
ros2 topic echo /diagnostics_agg
ros2 topic echo /diagnostics_toplevel_state
```

Aggregated names include the analyzer path (for example `/Robot/Motors/motor_driver_node: Driver`). Subscribers that match names should be tolerant of path layout changes.

#### Common Diagnostics Publishers

[Unverified] ROS 2 provides a subset of the ROS 1 `diagnostic_common_diagnostics` utilities (for example CPU and NTP monitors) in `diagnostic_common_diagnostics`; availability varies by distribution. Many drivers (cameras, LiDARs, GNSS, motor controllers) publish their own diagnostics through `diagnostic_updater`; check each driver's documentation for names and hardware IDs. Where a monitoring tool is missing, a small node using `psutil` and `diagnostic_updater` can report CPU load, memory, disk usage, and temperature.

#### Consuming Diagnostics: Health Supervisor

A supervisory node turns aggregated diagnostics into system-level decisions, such as inhibiting autonomy or requesting a controlled stop.

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus
from std_msgs.msg import Bool

LEVEL_NAMES = {0: 'OK', 1: 'WARN', 2: 'ERROR', 3: 'STALE'}


def level_int(status: DiagnosticStatus) -> int:
    lvl = status.level
    return lvl if isinstance(lvl, int) else int.from_bytes(lvl, 'little')


class HealthSupervisor(Node):
    """Requests a stop when a critical diagnostic group reports ERROR or STALE."""

    def __init__(self):
        super().__init__('health_supervisor')
        self.critical = self.declare_parameter('critical_prefixes', ['/Robot/Motors']).value
        self.debounce_s = self.declare_parameter('debounce_sec', 1.0).value

        self.stop_pub = self.create_publisher(Bool, 'health/stop_request', QoSProfile(depth=1))
        self.create_subscription(DiagnosticArray, '/diagnostics_agg', self.on_diag, 10)
        self.bad_since = None
        self.stop_requested = False

    def on_diag(self, msg: DiagnosticArray):
        worst = 0
        offender = ''
        for st in msg.status:
            if any(st.name.startswith(p) for p in self.critical):
                lvl = level_int(st)
                if lvl > worst:
                    worst, offender = lvl, st.name

        now = self.get_clock().now()
        if worst >= 2:                       # ERROR or STALE
            if self.bad_since is None:
                self.bad_since = now
            persisted = (now - self.bad_since).nanoseconds * 1e-9 >= self.debounce_s
            if persisted and not self.stop_requested:
                self.get_logger().error(
                    f'Critical diagnostic {LEVEL_NAMES[worst]}: {offender}; requesting stop')
                self.stop_requested = True
        else:
            self.bad_since = None
            self.stop_requested = False

        self.stop_pub.publish(Bool(data=self.stop_requested))


def main():
    rclpy.init()
    rclpy.spin(HealthSupervisor())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

Diagnostics-based supervision is **advisory software-level monitoring**. Functions that protect people or equipment (emergency stop, safety-rated speed and separation monitoring, motor torque-off) must be implemented in safety-rated hardware or controllers according to the applicable standards, not solely in a ROS 2 diagnostics path.

#### TF Health as a Diagnostic

A robot with a broken transform tree often appears to "work" until a navigation or manipulation action fails. A small monitor that checks required transforms and publishes a diagnostic status catches this early:

```python
import rclpy
from rclpy.duration import Duration
from rclpy.node import Node
from rclpy.time import Time
from diagnostic_msgs.msg import DiagnosticStatus
from diagnostic_updater import Updater, DiagnosticStatusWrapper
from tf2_ros import Buffer, TransformListener, TransformException


class TfHealth(Node):
    def __init__(self):
        super().__init__('tf_health')
        self.pairs = [('map', 'odom'), ('odom', 'base_link'), ('base_link', 'laser')]
        self.max_age = self.declare_parameter('max_age_sec', 0.5).value
        self.buffer = Buffer()
        self.listener = TransformListener(self.buffer, self)
        self.updater = Updater(self)
        self.updater.setHardwareID('tf_tree')
        self.updater.add('Required transforms', self.check)

    def check(self, stat: DiagnosticStatusWrapper):
        worst, msg = DiagnosticStatus.OK, 'All required transforms available'
        for parent, child in self.pairs:
            try:
                tf = self.buffer.lookup_transform(parent, child, Time(), timeout=Duration(seconds=0.0))
                age = (self.get_clock().now() - Time.from_msg(tf.header.stamp)).nanoseconds * 1e-9
                stat.add(f'{parent}->{child} age (s)', f'{age:.3f}')
                # Static transforms keep their original stamp, so only flag age for dynamic edges.
                if age > self.max_age and (parent, child) != ('base_link', 'laser'):
                    worst, msg = max(worst, DiagnosticStatus.WARN), f'Stale: {parent}->{child}'
            except TransformException:
                stat.add(f'{parent}->{child}', 'missing')
                worst, msg = DiagnosticStatus.ERROR, f'Missing: {parent}->{child}'
        stat.summary(worst, msg)
        return stat


def main():
    rclpy.init()
    rclpy.spin(TfHealth())
    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

In Python, the `level` constants are `bytes`, so `max()` between them compares byte strings lexicographically; this works for the single-byte values 0 to 3, but converting to integers is clearer in production code.

### Integrated Bringup Layout

A recommended launch structure composes the pieces:

```mermaid
flowchart TD
    BR[bringup.launch.py] --> DESC[state_publisher.launch.py]
    BR --> HW[hardware drivers + ros2_control]
    BR --> EST[state estimation: odom to base_link, map to odom]
    BR --> DIAG[diagnostics.launch.py]
    DESC --> RSP[robot_state_publisher]
    HW --> JSB[joint_state_broadcaster]
    JSB -->|joint_states| RSP
    RSP -->|tf, tf_static| TFBUS[(TF)]
    EST --> TFBUS
    HW -->|diagnostic_updater| DT[(diagnostics)]
    EST -->|diagnostic_updater| DT
    TFH[tf_health] --> DT
    DT --> AGG[diagnostic_aggregator]
    AGG --> MON[rqt_robot_monitor]
    AGG --> SUP[health_supervisor]
    SUP -->|stop request| BEH[behavior / navigation layer]
```

### Testing and Continuous Integration

**URDF and xacro**

- Run `xacro` and `check_urdf` in CI on every robot variant and argument combination.
- Add a unit test that loads the URDF (for example with `urdf_parser_py` or `urdfdom` bindings) and asserts expected link and joint names, joint limits, and the absence of duplicate frames.
- Add a launch test that starts `robot_state_publisher` plus a test joint state publisher and asserts that expected transforms appear within a timeout (using a `tf2_ros.Buffer`).

**Diagnostics**

- Unit-test diagnostic callbacks by constructing a `DiagnosticStatusWrapper`, invoking the function with controlled inputs, and asserting the level, message, and values.
- Launch-test the aggregator: publish synthetic `DiagnosticArray` messages, verify the grouped output, then stop publishing and assert that items become `STALE` after the configured timeout.
- Track diagnostic names and hardware IDs as an interface; treat renames as breaking changes for dashboards and supervisors.

**Fault injection**

- Kill a driver node and confirm the corresponding group turns `STALE` within the expected timeout and that the supervisor reacts.
- Publish `JointState` with unknown names and with out-of-order stamps to verify the system's tolerance.
- Delay `/clock` or `/tf` to rehearse TF extrapolation errors.

### Common Diagnostics Problems

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Nothing appears in `rqt_robot_monitor` | Aggregator not running, or analyzer paths match no statuses | Echo `/diagnostics`; verify `startswith`/`contains` against actual names (`node: task`) |
| All items immediately `STALE` | Timeout shorter than the publish period, or clock mismatch | Increase `timeout` above the updater period; align `use_sim_time` |
| Statuses missing from the aggregated tree | Not matched by any analyzer (no catch-all group) | Add a catch-all analyzer or fix prefixes |
| Level comparisons fail in Python | `level` is `bytes` | Compare to `DiagnosticStatus.OK` etc. or convert with `int.from_bytes` |
| Updater callbacks slow the node | Blocking I/O in a callback | Cache values from the main loop; keep callbacks short |
| Frequency diagnostics flap between OK and WARN | Window too short or bounds too tight | Increase window size, widen bounds or tolerance |
| Diagnostic flood in logs | Updater period too small or too many tasks | Use roughly 1 Hz; consolidate related checks with `CompositeDiagnosticTask` |
| Duplicate names from multiple instances | Same node name or task name across robots | Namespace nodes, include the robot id in `hardware_id` |

### Software Engineering Practices

1. **Treat frames and diagnostic names as public interfaces.** Version and document them; review changes like API changes.
2. **Own each transform in exactly one place.** Keep an explicit table (edge, publisher, rate, static or dynamic) in the repository documentation.
3. **Generate the URDF, do not hand-edit it.** Keep xacro as the source of truth, with arguments for variants (sensor options, wheel size, prefixes).
4. **Separate description from bringup.** Put URDF, meshes, and `state_publisher.launch.py` in a `*_description` package; hardware-specific drivers and diagnostics in bringup packages.
5. **Make health observable by default.** Every driver and estimator publishes at least a liveness and a quality diagnostic; supervisors consume `/diagnostics_agg`.
6. **Keep thresholds in parameter files** with the rationale and source (datasheet value, field measurement) in comments.
7. **Export diagnostics to fleet monitoring.** [Inference] Bridging `/diagnostics_agg` into a metrics system (for example a Prometheus exporter with Grafana dashboards) is a common pattern for fleets; implement it as a separate node so the robot's critical path does not depend on it.
8. **Record `/diagnostics_agg`, `/tf_static`, and `/robot_description` in every bag** (along with `/tf` and `/joint_states`) so field incidents can be reconstructed offline.
9. **Gate releases on observability checks**: URDF validity, expected frame set, expected diagnostic groups present and `OK` in simulation.

**Conclusion**

Robot state publishing and diagnostics are the shared infrastructure that makes a ROS 2 system coherent and supportable. `robot_state_publisher`, driven by an xacro-generated URDF and a reliable joint state source, provides the single authoritative description of the robot's geometry through TF; disciplined frame ownership, correct clocks, and correct QoS keep the transform tree consistent. `diagnostic_updater` and `diagnostic_aggregator` give every node a uniform way to report health and give operators and supervisors a structured, time-aware picture of the whole robot. Treating frame names, joint names, and diagnostic names as versioned interfaces, testing them in CI, and recording them in logs turns these utilities into a dependable foundation. Package details differ between ROS 2 distributions, so confirm names and parameters against the installed release.

**Related Topics**

- `ros2_control`: hardware interfaces, controllers, and `joint_state_broadcaster`
- `tf2` internals: buffer timing, interpolation, `tf2_ros` message filters, and `tf2_tools`
- REP 103, REP 105, and REP 120 (units, mobile base frames, humanoid frames)
- URDF extensions: SRDF for MoveIt, Gazebo/SDF conversion, transmission and `ros2_control` tags
- Multi-robot namespacing, `frame_prefix`, and remapping `/tf`
- Lifecycle (managed) nodes and diagnostics for node state
- `ros2_tracing` and latency analysis for TF and diagnostics paths
- Logging, rosbag2 recording policies, and fleet-level telemetry export
- Watchdogs, heartbeats, and safety-rated monitoring architectures (functional safety standards)
- Health-aware behavior trees and graceful degradation strategies
## URDF Fundamentals


### Overview

URDF (Unified Robot Description Format) is an XML-based specification for describing a robot's physical structure — its links (rigid bodies), joints (connections between links), visual appearance, collision geometry, and inertial properties. URDF is the foundational model consumed by visualization tools (RViz), simulators (Gazebo), kinematics libraries (`tf2`, `robot_state_publisher`, `KDL`, `MoveIt`), and planning/control systems throughout the ROS2 ecosystem — a single description feeding many downstream tools rather than each tool requiring its own robot model format.

### Basic Structure: Links and Joints

A URDF document is fundamentally a tree of `<link>` elements connected by `<joint>` elements, forming a kinematic tree rooted at a single base link:

```xml
<?xml version="1.0"?>
<robot name="simple_robot">

  <link name="base_link">
    <visual>
      <geometry>
        <box size="0.4 0.2 0.1"/>
      </geometry>
    </visual>
    <collision>
      <geometry>
        <box size="0.4 0.2 0.1"/>
      </geometry>
    </collision>
    <inertial>
      <mass value="1.0"/>
      <inertia ixx="0.01" ixy="0.0" ixz="0.0" iyy="0.01" iyz="0.0" izz="0.01"/>
    </inertial>
  </link>

  <link name="wheel_left">
    <visual>
      <geometry>
        <cylinder radius="0.05" length="0.02"/>
      </geometry>
    </visual>
  </link>

  <joint name="left_wheel_joint" type="continuous">
    <parent link="base_link"/>
    <child link="wheel_left"/>
    <origin xyz="0.0 0.15 -0.05" rpy="1.5708 0 0"/>
    <axis xyz="0 0 1"/>
  </joint>

</robot>
```

Every `<joint>` declares exactly one `<parent>` and one `<child>` link, forming directed edges in the kinematic tree — URDF does not permit closed kinematic loops (parallel mechanisms) natively, since the format enforces a strict tree structure rather than an arbitrary graph.

### Link Sub-Elements

- **`<visual>`** — defines what the link looks like when rendered (RViz, Gazebo's visual rendering); geometry can be a primitive (`<box>`, `<cylinder>`, `<sphere>`) or a `<mesh>` referencing an external `.dae`/`.stl` file
- **`<collision>`** — defines the geometry used for physics/collision computation; often a simplified primitive shape even when `<visual>` uses a detailed mesh, since collision checking on complex meshes is computationally expensive
- **`<inertial>`** — mass and the 3x3 inertia tensor (`ixx`, `ixy`, `ixz`, `iyy`, `iyz`, `izz`), required for any link intended to participate in physics simulation (Gazebo) with realistic dynamics; a link intended purely for visualization/kinematics without simulation can often omit or use placeholder inertial values, though this depends on the specific downstream tool's requirements

### Joint Types

| Type | Degrees of Freedom | Description |
| --- | --- | --- |
| `fixed` | 0 | Rigid connection, no relative motion; commonly used for sensor mounts or purely structural links |
| `revolute` | 1 (rotational, bounded) | Rotates about an axis within `<limit>` lower/upper bounds |
| `continuous` | 1 (rotational, unbounded) | Rotates about an axis without limit — wheels, continuously spinning joints |
| `prismatic` | 1 (translational, bounded) | Slides along an axis within `<limit>` bounds |
| `floating` | 6 | Unconstrained relative motion; rarely used directly in typical robot description |
| `planar` | 3 (2 translational + 1 rotational) | Motion constrained to a plane |

`revolute` and `prismatic` joints require a `<limit>` element specifying `lower`, `upper`, `effort`, and `velocity` bounds:

```xml
<joint name="arm_joint_1" type="revolute">
  <parent link="base_link"/>
  <child link="arm_link_1"/>
  <origin xyz="0 0 0.1" rpy="0 0 0"/>
  <axis xyz="0 0 1"/>
  <limit lower="-1.57" upper="1.57" effort="10.0" velocity="1.0"/>
</joint>
```

### Coordinate Frames and `<origin>`

The `<origin>` element, appearing within both `<joint>` and inside `<visual>`/`<collision>`, specifies a translation (`xyz`) and rotation (`rpy` — roll, pitch, yaw in radians) offset. Within a `<joint>`, `<origin>` defines the transform from the parent link's frame to the child link's frame at the joint's zero (rest) position — this is the static offset applied regardless of the joint's current motion state, with the joint's own rotation/translation (per its `type` and current value) applied on top of it.

```mermaid
flowchart TD
    A[base_link frame] -->|joint origin xyz/rpy + joint motion| B[wheel_left frame]
    A -->|joint origin xyz/rpy + joint motion| C[wheel_right frame]
    A -->|joint origin xyz/rpy + joint motion| D[arm_link_1 frame]
    D -->|joint origin xyz/rpy + joint motion| E[arm_link_2 frame]
```

This kinematic tree of frames is precisely what `robot_state_publisher` consumes to broadcast the `tf2` transform tree at runtime, computing each link's frame relative to its parent based on current joint positions.

### Xacro: Macro-Based URDF Generation

Hand-writing raw URDF for any robot with repeated structures (four identical wheels, a symmetric arm) is verbose and error-prone. **Xacro** (XML Macros) is a preprocessing tool that adds macros, properties (constants), and simple math/conditionals to URDF authoring, producing plain URDF as its output:

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="simple_robot">

  <xacro:property name="wheel_radius" value="0.05"/>
  <xacro:property name="wheel_length" value="0.02"/>

  <xacro:macro name="wheel" params="prefix y_offset">
    <link name="${prefix}_wheel">
      <visual>
        <geometry>
          <cylinder radius="${wheel_radius}" length="${wheel_length}"/>
        </geometry>
      </visual>
    </link>
    <joint name="${prefix}_wheel_joint" type="continuous">
      <parent link="base_link"/>
      <child link="${prefix}_wheel"/>
      <origin xyz="0 ${y_offset} -0.05" rpy="1.5708 0 0"/>
      <axis xyz="0 0 1"/>
    </joint>
  </xacro:macro>

  <xacro:wheel prefix="left" y_offset="0.15"/>
  <xacro:wheel prefix="right" y_offset="-0.15"/>

</robot>
```

The `${...}` syntax evaluates xacro properties and simple expressions at preprocessing time. A `.urdf.xacro` file is converted to plain URDF via:

```bash
xacro my_robot.urdf.xacro > my_robot.urdf
```

or, more commonly in a running system, loaded directly as a parameter using the `xacro` command substituted inline within a launch file, avoiding a separate manual conversion step for every edit.

### Loading URDF Into a Running System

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
    parameters=[{'robot_description': robot_description}]
)
```

`Command([...])` invokes the `xacro` CLI tool at launch time and captures its stdout (the generated plain URDF/XML text) as the value passed into the `robot_description` parameter — the standard pattern for feeding a xacro-authored robot model into `robot_state_publisher`, which then publishes both the static `/robot_description` parameter and the corresponding `tf2` frames.

### URDF Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">URDF Kinematic Tree (svg_diagram)</text>
<rect x="240" y="35" width="160" height="35" class="box" />
<text x="255" y="57" class="txt">base_link</text>
<rect x="40" y="110" width="140" height="35" class="box" />
<text x="55" y="132" class="txt">wheel_left</text>
<rect x="240" y="110" width="140" height="35" class="box" />
<text x="255" y="132" class="txt">wheel_right</text>
<rect x="440" y="110" width="160" height="35" class="box" />
<text x="455" y="132" class="txt">arm_link_1</text>
<line x1="320" y1="70" x2="110" y2="110" stroke="#38bdf8" />
<line x1="320" y1="70" x2="320" y2="110" stroke="#38bdf8" />
<line x1="320" y1="70" x2="520" y2="110" stroke="#38bdf8" />
<text x="130" y="95" class="txt">continuous</text>
<text x="330" y="95" class="txt">continuous</text>
<text x="440" y="95" class="txt">revolute</text>
<rect x="440" y="180" width="160" height="35" class="box" />
<text x="455" y="202" class="txt">arm_link_2</text>
<line x1="520" y1="145" x2="520" y2="180" stroke="#38bdf8" />
<text x="530" y="167" class="txt">revolute</text>
<rect x="20" y="240" width="600" height="35" class="box" />
<text x="30" y="263" class="txt">joint origin (xyz, rpy) defines parent-to-child transform at zero position</text>
</svg>

### Common Pitfalls

- Omitting or using placeholder `<inertial>` values on links intended for physics simulation, causing unrealistic or unstable dynamics behavior in Gazebo despite a visually correct model
- Forgetting that URDF enforces a strict tree structure — attempting to describe a closed kinematic loop (parallel linkage, four-bar mechanism) directly in URDF is not supported without additional workarounds or a different modeling approach (e.g., separate constraint handling)
- Confusing the joint's static `<origin>` offset with the joint's dynamic motion — the `<origin>` is fixed regardless of the joint's current value; the joint's own rotation/translation about its `<axis>` is applied on top of that fixed offset, not instead of it
- Using overly detailed mesh geometry for `<collision>` rather than simplified primitives, causing significant physics computation overhead in simulation
- Editing generated plain `.urdf` output directly rather than the source `.xacro` file, losing changes on the next regeneration and defeating the purpose of using macros for repeated structures

[Inference] Some newer URDF-adjacent features and stricter validation behaviors (e.g., certain sensor or transmission tag conventions used for simulation/hardware-interface integration) have evolved and are sometimes documented separately from core URDF itself, so any advanced tag beyond the core link/joint/visual/collision/inertial set should be checked against the specific downstream tool's (Gazebo version, `ros2_control`) current documentation rather than assumed universally supported.

**Related Topics**

- Xacro Macros, Properties, and Conditional Logic in Depth
- `robot_state_publisher` and the `tf2` Transform Tree
- `ros2_control` Hardware Interfaces and `<transmission>` Tags
- Inertial Property Calculation for Simulation Accuracy
- SDF (Simulation Description Format) vs. URDF for Gazebo
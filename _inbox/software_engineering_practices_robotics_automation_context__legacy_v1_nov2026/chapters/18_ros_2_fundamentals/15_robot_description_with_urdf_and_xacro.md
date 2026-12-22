## Robot Description with URDF and Xacro


### Overview

The **Unified Robot Description Format (URDF)** is an XML schema that describes a robot's kinematic tree, visual geometry, collision geometry, and inertial properties. **Xacro (XML Macros)** is a preprocessor that adds properties, math expressions, macros, includes, arguments, and conditionals to XML. Xacro output is plain URDF. ROS 2 tooling consumes only the expanded URDF, never raw Xacro.

A robot description is the single source of truth for:

- **TF frames**: `robot_state_publisher` converts the description plus joint states into transforms.
- **Visualization**: RViz2 renders the `RobotModel` display from it.
- **Control**: `ros2_control` reads joint names and interfaces from `<ros2_control>` tags embedded in the description.
- **Simulation**: Gazebo spawns models from the description, converted internally to SDF.
- **Planning**: MoveIt 2 and Nav2 derive kinematics, collision checking, and footprints from it.

**Key Points**

- URDF describes a **tree** only: every link has exactly one parent joint and there is exactly one root link. Closed kinematic chains cannot be expressed.
- Units are SI: meters, kilograms, radians, seconds, newton-meters.
- Xacro runs at launch time (or in CI) via the `xacro` executable, producing a URDF string that is passed to `robot_state_publisher` as the `robot_description` parameter.
- Link names become TF frame names. Joint names become `JointState` names and `ros2_control` joint names. Keep them consistent across all consumers.
- Behavior of simulation plugins, `ros2_control` hardware interfaces, and some executables differs between ROS 2 distributions and package versions. Verify against the documentation of the installed distribution.

### Description Pipeline

```mermaid
flowchart LR
    X["*.urdf.xacro files"] -->|"xacro + args"| U["Expanded URDF string"]
    U -->|"robot_description parameter"| RSP["robot_state_publisher"]
    J["/joint_states"] --> RSP
    RSP -->|"/tf"| TF["TF2 tree"]
    RSP -->|"/tf_static"| TF
    RSP -->|"/robot_description topic"| RV["RViz2 RobotModel"]
    U --> CM["controller_manager (ros2_control)"]
    U --> GZ["Gazebo spawner"]
    TF --> NAV["Nav2 / MoveIt 2 / perception"]
    CM -->|"joint state broadcaster"| J
    GZ -->|"simulated joint states"| J
```

### Coordinate Conventions

Two ROS Enhancement Proposals govern how descriptions should be structured.

- **REP-103 (Standard Units and Coordinate Conventions)**: SI units; right-handed frames; for body frames, $x$ forward, $y$ left, $z$ up. Optical frames use $z$ forward, $x$ right, $y$ down.
- **REP-105 (Coordinate Frames for Mobile Platforms)**: `base_link` is rigidly attached to the robot body. `odom` is a continuous, drifting world-fixed frame. `map` is a globally consistent frame. `base_footprint` is a common optional frame at the ground-plane projection of the robot.

**Rotation convention.** The `rpy` attribute is roll, pitch, yaw about the fixed axes $x$, $y$, $z$ (extrinsic), equivalent to:

$$R = R_z(\psi)\,R_y(\theta)\,R_x(\phi)$$

**Joint transform.** A joint's `<origin>` defines where the joint frame sits relative to the parent link frame. The child link frame coincides with the joint frame when the joint position is zero. For joint position $q$ and joint axis $\hat{a}$:

$$T_{parent}^{child}(q) = T_{origin}\,T_{joint}(q)$$

where $T_{joint}(q) = \mathrm{Rot}(\hat{a}, q)$ for revolute and continuous joints, and $T_{joint}(q) = \mathrm{Trans}(q\,\hat{a})$ for prismatic joints.

### URDF Element Reference

#### robot

The root element. `name` is required. All links, joints, materials, transmissions, and extension tags are direct children.

```xml
<robot name="diffbot">
  <!-- materials, links, joints, ros2_control, gazebo -->
</robot>
```

#### link

A rigid body. All three sub-elements are optional, but each serves a different consumer.

| Sub-element | Consumer | Notes |
| --- | --- | --- |
| `<visual>` | RViz2, Gazebo rendering | May appear multiple times per link. Meshes allowed. |
| `<collision>` | Gazebo, MoveIt 2, Nav2 costmap tooling | Use simplified primitives or convex meshes for speed. |
| `<inertial>` | Physics simulators | Required for dynamic simulation of non-fixed bodies. |

```xml
<link name="base_link">
  <visual>
    <origin xyz="0 0 0" rpy="0 0 0"/>
    <geometry><box size="0.4 0.3 0.1"/></geometry>
    <material name="blue"/>
  </visual>
  <collision>
    <origin xyz="0 0 0" rpy="0 0 0"/>
    <geometry><box size="0.4 0.3 0.1"/></geometry>
  </collision>
  <inertial>
    <origin xyz="0 0 0" rpy="0 0 0"/>   <!-- center of mass in link frame -->
    <mass value="5.0"/>
    <inertia ixx="0.0417" ixy="0" ixz="0" iyy="0.0708" iyz="0" izz="0.1042"/>
  </inertial>
</link>
```

An empty link such as `<link name="base_footprint"/>` is valid and is common for pure reference frames.

#### geometry

| Primitive | Attributes | Local axis convention |
| --- | --- | --- |
| `<box>` | `size="x y z"` | Centered at the origin, extents along $x$, $y$, $z$. |
| `<cylinder>` | `radius`, `length` | Axis of symmetry along local $z$. |
| `<sphere>` | `radius` | Centered at the origin. |
| `<mesh>` | `filename`, optional `scale="sx sy sz"` | STL, Collada (DAE), and OBJ are commonly supported. Format support varies by consumer. |

Mesh paths should use the `package://<package_name>/meshes/<file>` URI form so they resolve through the ament index. Absolute `file://` paths break portability. Meshes exported in millimeters need `scale="0.001 0.001 0.001"`.

#### material

Materials are defined once (by name) and referenced from visuals.

```xml
<material name="blue"><color rgba="0.1 0.3 0.8 1.0"/></material>
<material name="textured"><texture filename="package://diffbot_description/meshes/tex.png"/></material>
```

Defining the same material name in multiple included files can produce duplicate-definition warnings in some tools. Keep materials in one dedicated file.

#### joint

```xml
<joint name="left_wheel_joint" type="continuous">
  <parent link="base_link"/>
  <child link="left_wheel_link"/>
  <origin xyz="0 0.17 -0.03" rpy="0 0 0"/>
  <axis xyz="0 1 0"/>
  <limit effort="5.0" velocity="20.0"/>
  <dynamics damping="0.01" friction="0.01"/>
</joint>
```

| Type | DOF | Motion | `<limit>` requirement |
| --- | --- | --- | --- |
| `fixed` | 0 | None | Not used |
| `revolute` | 1 | Rotation with bounded range | `lower`, `upper`, `effort`, `velocity` required |
| `continuous` | 1 | Unbounded rotation | `effort` and `velocity` optional |
| `prismatic` | 1 | Translation along axis | `lower`, `upper`, `effort`, `velocity` required |
| `floating` | 6 | Free motion | Rarely supported by tooling |
| `planar` | 3 | Translation in a plane plus rotation about its normal | Rarely supported by tooling |

Support for `floating` and `planar` joints is limited across the toolchain and varies by tool and version. Model a floating base with a virtual odometry frame published through TF instead.

Optional joint children:

- `<mimic joint="..." multiplier="..." offset="..."/>`: slaves one joint to another (for example, gripper fingers). Honoring varies by consumer.
- `<calibration>` and `<safety_controller>`: seldom used in ROS 2 stacks.

#### Extension elements

Elements outside the core schema are ignored by the URDF parser but read by specific consumers:

- `<ros2_control>`: hardware interface declaration, read by `controller_manager`.
- `<gazebo>`: simulator-specific properties and plugins, read by the Gazebo spawner.
- `<transmission>`: legacy ROS 1 construct; not needed with `ros2_control`.

### Inertial Properties

The `<inertia>` tensor is specified about the center of mass, expressed in the axes of the `<inertial>` origin frame. It must be physically valid: positive mass, positive-definite tensor, and principal moments satisfying the triangle inequality (for example $I_{xx} + I_{yy} \ge I_{zz}$). Invalid tensors cause unstable or rejected simulation models.

For a solid box of mass $m$ with extents $x$, $y$, $z$:

$$I_{xx} = \frac{m}{12}(y^2 + z^2),\quad I_{yy} = \frac{m}{12}(x^2 + z^2),\quad I_{zz} = \frac{m}{12}(x^2 + y^2)$$

For a solid cylinder of mass $m$, radius $r$, length $h$ (axis along local $z$):

$$I_{xx} = I_{yy} = \frac{m}{12}(3r^2 + h^2),\quad I_{zz} = \frac{1}{2}m r^2$$

For a solid sphere of mass $m$ and radius $r$:

$$I_{xx} = I_{yy} = I_{zz} = \frac{2}{5}m r^2$$

For meshes, compute inertia from CAD or with mesh-analysis tools. Do not estimate with zero or placeholder values for simulated bodies. A frequent shortcut is `ixx=iyy=izz=1.0` for every link, which produces unrealistic dynamics.

### Xacro

Declare the namespace on the root element: `xmlns:xacro="http://www.ros.org/wiki/xacro"`. By convention, files use the `.urdf.xacro` extension for top-level descriptions and `.xacro` for included fragments.

#### Feature summary

| Feature | Syntax | Purpose |
| --- | --- | --- |
| Property | `<xacro:property name="r" value="0.05"/>` | Named constant |
| Expression | `${2 * r}`, `${pi / 2}` | Python expression, with math functions such as `sin`, `cos`, `sqrt`, `radians` available |
| Argument | `<xacro:arg name="use_sim" default="false"/>` | Command-line parameter, set via `use_sim:=true` |
| Argument use | `$(arg use_sim)` | Substitute an argument value |
| Package path | `$(find pkg)` | Resolve a package share directory through the ament index |
| Environment | `$(env VAR)`, `$(optenv VAR default)` | Read environment variables |
| Relative path | `$(dirname)` | Directory of the current file, for relative includes |
| Macro | `<xacro:macro name="m" params="a b:=1 *blk">` | Reusable fragment, with default values via `:=` |
| Macro call | `<xacro:m a="x"> ... </xacro:m>` | Expand the macro |
| Block insertion | `<xacro:insert_block name="blk"/>` | Insert a block parameter (`*` for one element; `**` accepts multiple child elements) |
| Include | `<xacro:include filename="..."/>` | Merge another file |
| Conditional | `<xacro:if value="${expr}">`, `<xacro:unless value="...">` | Conditional inclusion |
| YAML loading | `${xacro.load_yaml('/path/file.yaml')}` | Load structured data into a property |

**Scoping notes**

- Properties defined at file level are global to the expansion. Macros read them at expansion time.
- Macro parameters shadow global properties of the same name. Avoid naming a macro parameter `prefix` when a global `prefix` property exists.
- Inside a macro, `<xacro:property ... scope="parent"/>` or `scope="global"` exports a value outward.
- Define a derived property after the properties it depends on, for readability and to avoid undefined-symbol errors.
- Python 3 semantics apply: `/` yields a float, `//` yields integer division.
- Float expansion can produce long decimals (for example `-0.030000000000000006`). Use `${'%.4f' % value}` where clean output matters.

#### Invoking Xacro

```bash
xacro urdf/diffbot.urdf.xacro                      # print expanded URDF
xacro urdf/diffbot.urdf.xacro use_sim:=true > /tmp/diffbot.urdf
xacro -o /tmp/diffbot.urdf urdf/diffbot.urdf.xacro prefix:=r1_
```

### Worked Example: Differential-Drive Robot

#### Package layout

```text
diffbot_description/
├── CMakeLists.txt
├── package.xml
├── config/
│   └── controllers.yaml
├── launch/
│   └── display.launch.py
├── meshes/                      # optional
├── rviz/
│   └── display.rviz
└── urdf/
    ├── diffbot.urdf.xacro       # top-level: arguments, properties, base, wheels, caster
    ├── common_inertials.xacro   # reusable inertia macros
    ├── lidar.xacro              # reusable sensor macro
    └── diffbot.ros2_control.xacro
```

#### Kinematic tree

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 300" width="620" height="300" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Differential Drive Kinematic Tree (svg_diagram)</title>
<rect width="620" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="10" y="18" font-size="13" font-weight="bold" fill="#222222">Differential Drive Kinematic Tree (svg_diagram)</text>
<line x1="310" y1="64" x2="310" y2="92" stroke="#555555" stroke-width="1.5" />
<line x1="310" y1="126" x2="80" y2="190" stroke="#555555" stroke-width="1.5" />
<line x1="310" y1="126" x2="235" y2="190" stroke="#555555" stroke-width="1.5" />
<line x1="310" y1="126" x2="390" y2="190" stroke="#555555" stroke-width="1.5" />
<line x1="310" y1="126" x2="545" y2="190" stroke="#555555" stroke-width="1.5" />
<rect x="235" y="30" width="150" height="34" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="310" y="45" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">base_footprint</text>
<text x="310" y="58" font-size="9" text-anchor="middle" fill="#333333">root link</text>
<rect x="235" y="92" width="150" height="34" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="310" y="107" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">base_link</text>
<text x="310" y="120" font-size="9" text-anchor="middle" fill="#333333">via base_joint (fixed)</text>
<rect x="10" y="190" width="140" height="58" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="80" y="206" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">left_wheel_link</text>
<text x="80" y="221" font-size="10" text-anchor="middle" fill="#333333">left_wheel_joint</text>
<text x="80" y="235" font-size="10" text-anchor="middle" fill="#333333">continuous</text>
<rect x="165" y="190" width="140" height="58" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="235" y="206" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">right_wheel_link</text>
<text x="235" y="221" font-size="10" text-anchor="middle" fill="#333333">right_wheel_joint</text>
<text x="235" y="235" font-size="10" text-anchor="middle" fill="#333333">continuous</text>
<rect x="320" y="190" width="140" height="58" rx="5" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="390" y="206" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">caster_link</text>
<text x="390" y="221" font-size="10" text-anchor="middle" fill="#333333">caster_joint</text>
<text x="390" y="235" font-size="10" text-anchor="middle" fill="#333333">fixed</text>
<rect x="475" y="190" width="140" height="58" rx="5" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="545" y="206" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">lidar_link</text>
<text x="545" y="221" font-size="10" text-anchor="middle" fill="#333333">lidar_joint</text>
<text x="545" y="235" font-size="10" text-anchor="middle" fill="#333333">fixed</text>
<rect x="10" y="262" width="12" height="12" fill="#fff3e0" stroke="#e65100" />
<text x="28" y="272" font-size="10" fill="#333333">continuous joint (1 DOF, driven)</text>
<rect x="220" y="262" width="12" height="12" fill="#e8f5e9" stroke="#2e7d32" />
<text x="238" y="272" font-size="10" fill="#333333">fixed joint (0 DOF)</text>
<text x="10" y="290" font-size="10" fill="#555555">Each link has exactly one parent joint; the structure is a tree.</text>
</svg>

#### common_inertials.xacro

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro">

  <!-- Solid box: x, y, z are full extents along the link axes -->
  <xacro:macro name="box_inertia" params="m x y z">
    <inertia ixx="${m * (y*y + z*z) / 12.0}" ixy="0.0" ixz="0.0"
             iyy="${m * (x*x + z*z) / 12.0}" iyz="0.0"
             izz="${m * (x*x + y*y) / 12.0}"/>
  </xacro:macro>

  <!-- Solid cylinder: axis of symmetry along local z -->
  <xacro:macro name="cylinder_inertia" params="m r h">
    <inertia ixx="${m * (3*r*r + h*h) / 12.0}" ixy="0.0" ixz="0.0"
             iyy="${m * (3*r*r + h*h) / 12.0}" iyz="0.0"
             izz="${m * r*r / 2.0}"/>
  </xacro:macro>

  <!-- Solid sphere -->
  <xacro:macro name="sphere_inertia" params="m r">
    <inertia ixx="${2.0 * m * r*r / 5.0}" ixy="0.0" ixz="0.0"
             iyy="${2.0 * m * r*r / 5.0}" iyz="0.0"
             izz="${2.0 * m * r*r / 5.0}"/>
  </xacro:macro>

</robot>
```

#### lidar.xacro

The `*origin` block parameter lets each call site supply its own mounting pose.

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro">

  <xacro:macro name="lidar" params="name parent *origin">
    <link name="${prefix}${name}">
      <visual>
        <geometry><cylinder radius="0.035" length="0.04"/></geometry>
        <material name="dark_grey"/>
      </visual>
      <collision>
        <geometry><cylinder radius="0.035" length="0.04"/></geometry>
      </collision>
      <inertial>
        <mass value="0.15"/>
        <xacro:cylinder_inertia m="0.15" r="0.035" h="0.04"/>
      </inertial>
    </link>
    <joint name="${prefix}${name}_joint" type="fixed">
      <parent link="${prefix}${parent}"/>
      <child link="${prefix}${name}"/>
      <xacro:insert_block name="origin"/>
    </joint>
  </xacro:macro>

</robot>
```

#### diffbot.ros2_control.xacro

The same description serves simulation, mock hardware, and real hardware through conditionals. Plugin names for simulation and for real hardware are placeholders or version-dependent. Replace them with the ones available in the installed distribution.

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro">

  <xacro:macro name="wheel_interfaces" params="joint">
    <joint name="${prefix}${joint}">
      <command_interface name="velocity">
        <param name="min">-10</param>
        <param name="max">10</param>
      </command_interface>
      <state_interface name="velocity"/>
      <state_interface name="position"/>
    </joint>
  </xacro:macro>

  <xacro:macro name="diffbot_ros2_control">
    <ros2_control name="DiffBotSystem" type="system">
      <hardware>
        <xacro:if value="$(arg use_sim)">
          <plugin>gz_ros2_control/GazeboSimSystem</plugin>
        </xacro:if>
        <xacro:unless value="$(arg use_sim)">
          <xacro:if value="$(arg use_mock_hardware)">
            <plugin>mock_components/GenericSystem</plugin>
          </xacro:if>
          <xacro:unless value="$(arg use_mock_hardware)">
            <plugin>diffbot_hardware/DiffBotSystem</plugin> <!-- placeholder -->
            <param name="serial_port">/dev/ttyUSB0</param>
          </xacro:unless>
        </xacro:unless>
      </hardware>
      <xacro:wheel_interfaces joint="left_wheel_joint"/>
      <xacro:wheel_interfaces joint="right_wheel_joint"/>
    </ros2_control>

    <xacro:if value="$(arg use_sim)">
      <gazebo>
        <!-- Plugin filename/name differ across Gazebo and ROS 2 distribution pairings -->
        <plugin filename="gz_ros2_control-system"
                name="gz_ros2_control::GazeboSimROS2ControlPlugin">
          <parameters>$(find diffbot_description)/config/controllers.yaml</parameters>
        </plugin>
      </gazebo>
    </xacro:if>
  </xacro:macro>

</robot>
```

#### diffbot.urdf.xacro

```xml
<?xml version="1.0"?>
<robot name="diffbot" xmlns:xacro="http://www.ros.org/wiki/xacro">

  <!-- Launch-time arguments -->
  <xacro:arg name="prefix" default=""/>
  <xacro:arg name="use_sim" default="false"/>
  <xacro:arg name="use_mock_hardware" default="true"/>
  <xacro:property name="prefix" value="$(arg prefix)"/>

  <xacro:include filename="$(find diffbot_description)/urdf/common_inertials.xacro"/>
  <xacro:include filename="$(find diffbot_description)/urdf/lidar.xacro"/>
  <xacro:include filename="$(find diffbot_description)/urdf/diffbot.ros2_control.xacro"/>

  <!-- Dimensions (meters) and masses (kilograms) -->
  <xacro:property name="base_length"      value="0.40"/>
  <xacro:property name="base_width"       value="0.30"/>
  <xacro:property name="base_height"      value="0.10"/>
  <xacro:property name="base_mass"        value="5.0"/>
  <xacro:property name="ground_clearance" value="0.03"/>
  <xacro:property name="wheel_radius"     value="0.05"/>
  <xacro:property name="wheel_width"      value="0.04"/>
  <xacro:property name="wheel_mass"       value="0.5"/>
  <xacro:property name="caster_radius"    value="0.03"/>
  <xacro:property name="caster_mass"      value="0.1"/>

  <!-- Derived values -->
  <xacro:property name="wheel_separation" value="${base_width + wheel_width}"/>
  <xacro:property name="base_z"           value="${ground_clearance + base_height / 2}"/>
  <xacro:property name="wheel_z"          value="${wheel_radius - base_z}"/>

  <!-- Materials -->
  <material name="blue"><color rgba="0.1 0.3 0.8 1.0"/></material>
  <material name="dark_grey"><color rgba="0.2 0.2 0.2 1.0"/></material>
  <material name="red"><color rgba="0.8 0.1 0.1 1.0"/></material>

  <!-- Root frame at ground level -->
  <link name="${prefix}base_footprint"/>

  <joint name="${prefix}base_joint" type="fixed">
    <parent link="${prefix}base_footprint"/>
    <child link="${prefix}base_link"/>
    <origin xyz="0 0 ${base_z}" rpy="0 0 0"/>
  </joint>

  <link name="${prefix}base_link">
    <visual>
      <geometry><box size="${base_length} ${base_width} ${base_height}"/></geometry>
      <material name="blue"/>
    </visual>
    <collision>
      <geometry><box size="${base_length} ${base_width} ${base_height}"/></geometry>
    </collision>
    <inertial>
      <mass value="${base_mass}"/>
      <xacro:box_inertia m="${base_mass}" x="${base_length}" y="${base_width}" z="${base_height}"/>
    </inertial>
  </link>

  <!-- Drive wheel macro: y_sign = +1 (left) or -1 (right) -->
  <xacro:macro name="wheel" params="side y_sign">
    <link name="${prefix}${side}_wheel_link">
      <visual>
        <origin xyz="0 0 0" rpy="${pi / 2} 0 0"/>  <!-- cylinder z-axis -> link y-axis -->
        <geometry><cylinder radius="${wheel_radius}" length="${wheel_width}"/></geometry>
        <material name="dark_grey"/>
      </visual>
      <collision>
        <origin xyz="0 0 0" rpy="${pi / 2} 0 0"/>
        <geometry><cylinder radius="${wheel_radius}" length="${wheel_width}"/></geometry>
      </collision>
      <inertial>
        <origin xyz="0 0 0" rpy="${pi / 2} 0 0"/>  <!-- aligns tensor with rotated cylinder -->
        <mass value="${wheel_mass}"/>
        <xacro:cylinder_inertia m="${wheel_mass}" r="${wheel_radius}" h="${wheel_width}"/>
      </inertial>
    </link>
    <joint name="${prefix}${side}_wheel_joint" type="continuous">
      <parent link="${prefix}base_link"/>
      <child link="${prefix}${side}_wheel_link"/>
      <origin xyz="0 ${y_sign * wheel_separation / 2} ${wheel_z}" rpy="0 0 0"/>
      <axis xyz="0 1 0"/>
      <dynamics damping="0.01" friction="0.01"/>
    </joint>
  </xacro:macro>

  <xacro:wheel side="left"  y_sign="1"/>
  <xacro:wheel side="right" y_sign="-1"/>

  <!-- Passive caster modeled as a fixed sphere -->
  <link name="${prefix}caster_link">
    <visual>
      <geometry><sphere radius="${caster_radius}"/></geometry>
      <material name="red"/>
    </visual>
    <collision>
      <geometry><sphere radius="${caster_radius}"/></geometry>
    </collision>
    <inertial>
      <mass value="${caster_mass}"/>
      <xacro:sphere_inertia m="${caster_mass}" r="${caster_radius}"/>
    </inertial>
  </link>
  <joint name="${prefix}caster_joint" type="fixed">
    <parent link="${prefix}base_link"/>
    <child link="${prefix}caster_link"/>
    <origin xyz="${base_length / 2 - 0.05} 0 ${caster_radius - base_z}" rpy="0 0 0"/>
  </joint>

  <!-- Sensor -->
  <xacro:lidar name="lidar_link" parent="base_link">
    <origin xyz="0.12 0 ${base_height / 2 + 0.02}" rpy="0 0 0"/>
  </xacro:lidar>

  <!-- Control and simulation hooks -->
  <xacro:diffbot_ros2_control/>

</robot>
```

**Output**

Expanded fragment of the left wheel joint (digits may vary slightly with floating-point formatting):

```xml
<joint name="left_wheel_joint" type="continuous">
  <parent link="base_link"/>
  <child link="left_wheel_link"/>
  <origin xyz="0 0.17 -0.03" rpy="0 0 0"/>
  <axis xyz="0 1 0"/>
  <dynamics damping="0.01" friction="0.01"/>
</joint>
```

Expected inertia values from the macros (approximate):

| Body | $I_{xx}$ | $I_{yy}$ | $I_{zz}$ |
| --- | --- | --- | --- |
| Base box (5 kg, 0.40 × 0.30 × 0.10 m) | ≈ 0.0417 | ≈ 0.0708 | ≈ 0.1042 |
| Wheel cylinder (0.5 kg, r = 0.05 m, h = 0.04 m) | ≈ 3.79e-4 | ≈ 3.79e-4 | ≈ 6.25e-4 |

**Derived kinematic parameters.** The wheel geometry parameters feed the differential-drive kinematic model. With wheel radius $r$, wheel separation $L$, and wheel angular velocities $\omega_L$, $\omega_R$:

$$v = \frac{r}{2}(\omega_R + \omega_L),\qquad \omega = \frac{r}{L}(\omega_R - \omega_L)$$

Here $r = 0.05$ m and $L = 0.34$ m. A controller configuration must use the same values as the description.

### ROS 2 Integration

#### robot_state_publisher

`robot_state_publisher` is a node that:

1. Takes the expanded URDF via the `robot_description` string parameter.
2. Subscribes to `/joint_states` (`sensor_msgs/msg/JointState`).
3. Publishes transforms for fixed joints on `/tf_static` and for movable joints on `/tf`.
4. Publishes the description on the `/robot_description` topic, typically with transient-local durability so late-joining subscribers receive it. Verify QoS behavior on the installed distribution.

Common parameters:

| Parameter | Purpose |
| --- | --- |
| `robot_description` | URDF XML as a string |
| `use_sim_time` | Use simulation clock |
| `publish_frequency` | Rate for movable-joint transforms (default is on the order of 20 Hz; verify per distribution) |
| `frame_prefix` | Prepends a prefix to published TF frame names without editing the URDF |

If `/joint_states` lacks a joint, the frames beneath that joint are not published, and RViz2 reports missing transforms for those links.

A `frame_prefix` renames TF frames only. Joint names used by `ros2_control` and `JointState` remain as written in the URDF. For multi-robot setups where joint names must also be unique, apply a Xacro `prefix` argument instead (as in the example).

#### Launch file

`Command` output is an XML string. Wrapping it in `ParameterValue(..., value_type=str)` prevents the launch system from attempting to parse the string as YAML.

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition, UnlessCondition
from launch.substitutions import (
    Command, FindExecutable, LaunchConfiguration, PathJoinSubstitution,
)
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    pkg_share = FindPackageShare("diffbot_description")
    xacro_file = PathJoinSubstitution([pkg_share, "urdf", "diffbot.urdf.xacro"])
    rviz_config = PathJoinSubstitution([pkg_share, "rviz", "display.rviz"])

    gui = LaunchConfiguration("gui")
    use_sim_time = LaunchConfiguration("use_sim_time")

    robot_description = ParameterValue(
        Command([
            FindExecutable(name="xacro"), " ", xacro_file,
            " use_sim:=false use_mock_hardware:=true",
        ]),
        value_type=str,
    )

    return LaunchDescription([
        DeclareLaunchArgument("gui", default_value="true"),
        DeclareLaunchArgument("use_sim_time", default_value="false"),
        Node(
            package="robot_state_publisher",
            executable="robot_state_publisher",
            parameters=[{
                "robot_description": robot_description,
                "use_sim_time": ParameterValue(use_sim_time, value_type=bool),
            }],
        ),
        Node(package="joint_state_publisher_gui",
             executable="joint_state_publisher_gui",
             condition=IfCondition(gui)),
        Node(package="joint_state_publisher",
             executable="joint_state_publisher",
             condition=UnlessCondition(gui)),
        Node(package="rviz2", executable="rviz2",
             arguments=["-d", rviz_config], output="screen"),
    ])
```

`joint_state_publisher` and `joint_state_publisher_gui` synthesize `/joint_states` for movable joints when no hardware or simulator is publishing them. They are for visualization and debugging only. Do not run them alongside a real joint state source, because conflicting publishers produce flickering transforms.

#### Installing the package

```cmake
cmake_minimum_required(VERSION 3.8)
project(diffbot_description)
find_package(ament_cmake REQUIRED)
install(DIRECTORY urdf meshes launch rviz config
  DESTINATION share/${PROJECT_NAME})
ament_package()
```

```xml
<!-- package.xml (dependencies) -->
<buildtool_depend>ament_cmake</buildtool_depend>
<exec_depend>xacro</exec_depend>
<exec_depend>robot_state_publisher</exec_depend>
<exec_depend>joint_state_publisher</exec_depend>
<exec_depend>joint_state_publisher_gui</exec_depend>
<exec_depend>rviz2</exec_depend>
```

`$(find diffbot_description)` and `package://diffbot_description/...` resolve only after the package is built, installed, and the workspace overlay is sourced.

#### RViz2 configuration

- Add a **RobotModel** display. Set **Description Source** to `Topic` and **Description Topic** to `/robot_description`.
- Set **Fixed Frame** to a frame present in the TF tree (for example `base_footprint`).
- Add a **TF** display to inspect frames.
- For the topic-based description source, set the topic's durability policy to `Transient Local` if the model does not appear.

### Controllers and Simulation

A minimal `controllers.yaml` for the example (parameter names follow the `ros2_control` diff-drive controller, verify against the installed version):

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100
    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster
    diff_drive_controller:
      type: diff_drive_controller/DiffDriveController

diff_drive_controller:
  ros__parameters:
    left_wheel_names: ["left_wheel_joint"]
    right_wheel_names: ["right_wheel_joint"]
    wheel_separation: 0.34     # must match base_width + wheel_width in the URDF
    wheel_radius: 0.05         # must match wheel_radius in the URDF
    base_frame_id: base_link
    odom_frame_id: odom
```

Duplicated constants such as `wheel_separation` are a drift risk. Either load the YAML into Xacro with `xacro.load_yaml` and derive URDF values from it, or add a CI test that asserts the two agree.

Spawning in Gazebo typically uses the `ros_gz_sim` package's `create` executable with `-topic robot_description` (exact arguments depend on the installed `ros_gz` version). Gazebo Classic reached end of life in January 2025. Plugin names differ between Gazebo Classic (`gazebo_ros2_control`), Gazebo Fortress (`ign_ros2_control`), and newer Gazebo releases (`gz_ros2_control`).

### Sensor Frames

Sensor drivers publish data in a named frame, so the description must contain a link with that exact name.

For cameras, REP-103 requires an optical frame ($z$ forward, $x$ right, $y$ down) distinct from the body-oriented link frame ($x$ forward, $y$ left, $z$ up):

```xml
<joint name="camera_optical_joint" type="fixed">
  <parent link="camera_link"/>
  <child link="camera_optical_frame"/>
  <origin xyz="0 0 0" rpy="${-pi / 2} 0 ${-pi / 2}"/>
</joint>
```

Mount IMU, GPS, and LiDAR links at their physical positions. The `frame_id` in each driver's configuration must match the link name (including any Xacro prefix).

### Programmatic Processing and Testing

Xacro can be invoked as a Python library for automation, code generation, and CI.

```python
import xacro

doc = xacro.process_file(
    "urdf/diffbot.urdf.xacro",
    mappings={"use_sim": "false", "use_mock_hardware": "true"},
)
urdf_xml = doc.toxml()
```

A pytest-based structural test for a description package:

```python
import os
import xml.etree.ElementTree as ET

import pytest
import xacro
from ament_index_python.packages import get_package_share_directory


@pytest.fixture(scope="module")
def robot():
    path = os.path.join(
        get_package_share_directory("diffbot_description"),
        "urdf", "diffbot.urdf.xacro",
    )
    return ET.fromstring(xacro.process_file(path).toxml())


def test_unique_names(robot):
    links = [l.get("name") for l in robot.findall("link")]
    joints = [j.get("name") for j in robot.findall("joint")]
    assert len(links) == len(set(links))
    assert len(joints) == len(set(joints))


def test_single_root(robot):
    links = {l.get("name") for l in robot.findall("link")}
    children = {j.find("child").get("link") for j in robot.findall("joint")}
    assert len(links - children) == 1


def test_each_link_has_one_parent(robot):
    children = [j.find("child").get("link") for j in robot.findall("joint")]
    assert len(children) == len(set(children))


def test_inertial_mass_positive(robot):
    for link in robot.findall("link"):
        inertial = link.find("inertial")
        if inertial is not None:
            assert float(inertial.find("mass").get("value")) > 0.0
```

### Validation and Debugging

```bash
# Expand and validate structure (check_urdf and urdf_to_graphviz ship with liburdfdom-tools)
xacro urdf/diffbot.urdf.xacro > /tmp/diffbot.urdf
check_urdf /tmp/diffbot.urdf
urdf_to_graphviz /tmp/diffbot.urdf /tmp/     # emits a Graphviz tree; output naming varies by version

# Inspect the live TF tree and a specific transform
ros2 run tf2_tools view_frames
ros2 run tf2_ros tf2_echo base_footprint lidar_link

# Confirm what robot_state_publisher is serving
ros2 param get /robot_state_publisher robot_description
ros2 topic echo /robot_description --qos-durability transient_local --once
```

**Output**

Representative `check_urdf` result (child ordering may differ):

```text
robot name is: diffbot
---------- Successfully Parsed XML ---------------
root Link: base_footprint has 1 child(ren)
    child(1):  base_link
        child(1):  caster_link
        child(2):  left_wheel_link
        child(3):  lidar_link
        child(4):  right_wheel_link
```

#### Common failures

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `xacro: Undefined substitution argument` or `NameError` on a symbol | Property or argument used before definition, or misspelled | Define dependencies first; check spelling and scope |
| `No transform from [x] to [fixed frame]` in RViz2 | Missing `/joint_states` entry for a movable joint, or wrong Fixed Frame | Publish all movable joints; select an existing frame |
| Robot appears white or colorless in RViz2 | Material referenced but not defined, or defined after use in some tools | Define materials at the top level before links |
| Meshes missing | Wrong `package://` URI or package not installed or sourced | Install `meshes/` in CMake; source the overlay |
| `Error: link [x] has no inertial` or Gazebo model falls through floor | Missing `<inertial>` or `<collision>` | Add physically valid inertial and collision elements |
| Parse error: multiple root links | Disconnected link or a parent/child typo | Run `check_urdf`; fix joint references |
| Wheel spins about the wrong axis | `<axis>` not aligned with the visual's rotated frame | Check `rpy` on visual and `<axis xyz>` together |
| Everything rotated by 90° | Confusing `rpy` with intrinsic order | Re-derive using $R = R_z R_y R_x$ |
| Robot description parameter fails to load as a string | `Command` output parsed as YAML | Wrap with `ParameterValue(..., value_type=str)` |
| Unstable physics or exploding simulation | Non-positive-definite or implausible inertia, zero damping on high-DOF joints | Recompute inertia; add damping |

### Design Guidelines

- **Separate the description from bringup.** Keep URDF, meshes, and RViz configuration in a `<robot>_description` package and launch logic in a separate bringup package.
- **Split by concern.** Place common properties, inertial macros, per-sensor macros, `ros2_control`, and simulation tags in separate `.xacro` files included by one top-level file.
- **Parameterize with arguments.** Expose `prefix`, `use_sim`, `use_mock_hardware`, and similar switches rather than maintaining duplicate descriptions.
- **Keep one description for all modes.** Real hardware, mock hardware, and simulation should differ only in conditionals within `<ros2_control>` and `<gazebo>` blocks.
- **Use simple collision geometry.** Primitives or low-polygon convex meshes reduce planning and simulation cost. Use detailed meshes for visuals only.
- **Compute inertia from real data.** Use CAD-derived values for each link, or the primitive formulas above as an approximation.
- **Name frames predictably.** Follow REP-105 for `base_link`, `odom`, and `map`, and use suffixes such as `_link` and `_optical_frame` consistently.
- **Test in CI.** Expand every Xacro configuration, run `check_urdf`, and run structural assertions as shown above.
- **Avoid absolute paths.** Use `package://` and `$(find ...)` exclusively.

### Limitations

- URDF cannot express closed kinematic chains or parallel mechanisms. SDF supports them, but ROS 2 consumers of URDF do not.
- URDF has no standard representation for surface friction, sensors, lights, or world content. Those require simulator-specific extension tags that are not portable across simulators.
- `<mimic>` joint handling varies by consumer.
- There is no built-in composition of multiple robots; handle that with Xacro prefixes and TF frame planning.
- Xacro is evaluated once, before nodes start. A description cannot change at runtime without regenerating and republishing `robot_description`.

**Conclusion**

URDF defines a robot's rigid-body tree in an XML format that every ROS 2 visualization, control, simulation, and planning component can read. Xacro turns that format into a maintainable, parameterized source through properties, macros, includes, arguments, and conditionals. A production-quality description keeps SI units, REP-103 and REP-105 conventions, valid inertia, simplified collision geometry, and a single Xacro source for simulation, mock, and real hardware. Automated structural tests keep that description consistent as the robot evolves.

**Related Topics**

- TF2 and static or dynamic transform broadcasting
- `ros2_control` architecture: hardware interfaces, controller manager, and controller chaining
- Gazebo integration: `ros_gz` bridges, sensor plugins, and world files
- SDF versus URDF: capabilities and conversion
- MoveIt 2 setup: SRDF, kinematics plugins, and collision matrices
- Nav2 footprint, costmap, and sensor-frame configuration
- ROS 2 launch system: substitutions, conditions, and composable nodes
- CI for robot descriptions: `launch_testing`, `colcon test`, and URDF linting
- Mesh preparation: CAD export, decimation, and convex decomposition
- Dynamic parameter loading with `xacro.load_yaml` for single-source robot configuration
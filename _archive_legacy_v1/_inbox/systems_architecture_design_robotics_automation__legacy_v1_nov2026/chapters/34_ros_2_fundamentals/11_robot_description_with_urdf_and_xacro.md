## Robot Description with URDF and Xacro


### Overview

A robot's software stack needs a machine-readable model of the robot's body: which rigid parts exist, how they are connected, how they can move, what they look like, how heavy they are, and where sensors are mounted. In ROS 2 this model is conventionally written in **URDF** (Unified Robot Description Format), an XML dialect that describes a kinematic **tree** of **links** (rigid bodies) connected by **joints**. **Xacro** (XML Macros) is a preprocessor that adds properties, math, macros, conditionals, and file inclusion to URDF, so large descriptions stay compact, parameterized, and maintainable.

The robot description feeds many consumers:

- **`robot_state_publisher`**: converts the URDF plus joint states into TF transforms.
- **RViz2**: renders the robot model (RobotModel display).
- **Simulators** (Gazebo and others): build physics bodies, collisions, and sensors from it.
- **MoveIt 2 and Nav2**: use the kinematic structure, joint limits, collision geometry, and footprint.
- **`ros2_control`**: reads `<ros2_control>` blocks to know which hardware interfaces exist.

**Key Points**

- URDF describes a **tree** (one parent per link, no closed kinematic loops). Parallel mechanisms need other formats (such as SDF) or approximations.
- URDF is a **static description**. It does not contain runtime state; joint positions arrive via `/joint_states`.
- Xacro files are expanded to plain URDF before use: `xacro robot.urdf.xacro > robot.urdf`.
- Conventions come from REP 103 (SI units, right-handed axes: x forward, y left, z up) and REP 105 (mobile-base frames).
- Tag support and tool behavior vary between distributions and consumers (RViz2, Gazebo, MoveIt), so verify against the documentation of the installed release.

### Architecture of the Robot Description Pipeline

```mermaid
flowchart TD
    X["robot.urdf.xacro (+ included .xacro files)"] --> XP["xacro preprocessor"]
    XP --> U["Expanded URDF (XML string)"]
    U --> P["robot_description parameter"]
    P --> RSP["robot_state_publisher"]
    JS["/joint_states"] --> RSP
    RSP --> TF["/tf and /tf_static"]
    RSP --> RD["/robot_description topic (transient local)"]
    RD --> RV["RViz2 RobotModel"]
    TF --> RV
    P --> SIM["Simulator spawn (Gazebo)"]
    P --> MI["MoveIt 2 / ros2_control"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="sans-serif" font-size="12">
<title>URDF Link-Joint Tree for a Mobile Manipulator (svg_diagram)</title>
<rect x="0" y="0" width="720" height="360" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14">URDF Link-Joint Tree for a Mobile Manipulator (svg_diagram)</text>
<rect x="290" y="45" width="140" height="40" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="70" text-anchor="middle">base_link</text>
<rect x="40" y="160" width="130" height="40" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="105" y="185" text-anchor="middle">left_wheel_link</text>
<rect x="190" y="160" width="130" height="40" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="255" y="185" text-anchor="middle">right_wheel_link</text>
<rect x="340" y="160" width="110" height="40" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="395" y="185" text-anchor="middle">laser_link</text>
<rect x="470" y="160" width="130" height="40" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="535" y="185" text-anchor="middle">arm_base_link</text>
<rect x="470" y="270" width="130" height="40" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="535" y="295" text-anchor="middle">arm_link_1</text>
<rect x="620" y="270" width="90" height="40" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="665" y="295" text-anchor="middle">tool0</text>
<line x1="320" y1="85" x2="130" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#urdfarrow)" />
<line x1="340" y1="85" x2="260" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#urdfarrow)" />
<line x1="375" y1="85" x2="395" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#urdfarrow)" />
<line x1="400" y1="85" x2="520" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#urdfarrow)" />
<line x1="535" y1="200" x2="535" y2="268" stroke="#374151" stroke-width="1.5" marker-end="url(#urdfarrow)" />
<line x1="600" y1="290" x2="618" y2="290" stroke="#374151" stroke-width="1.5" marker-end="url(#urdfarrow)" />

<text x="210" y="115" text-anchor="middle" font-size="10">continuous joints</text>

<text x="440" y="115" text-anchor="middle" font-size="10">fixed</text>

<text x="560" y="240" text-anchor="middle" font-size="10">revolute</text>

<text x="360" y="345" text-anchor="middle" font-size="11">Each arrow is a joint (parent to child). Every link except the root has exactly one parent joint.</text>

</svg>

### URDF Fundamentals

#### Core Elements

| Element | Purpose |
| --- | --- |
| `<robot name="...">` | Root element; contains all links and joints |
| `<link>` | A rigid body with optional `<visual>`, `<collision>`, `<inertial>` |
| `<joint>` | Connection between a parent and a child link, with type, origin, axis, limits |
| `<material>` | Named color or texture |
| `<transmission>` | Maps joints to actuators (legacy; `ros2_control` tags are preferred) |
| `<gazebo>` | Simulator-specific extensions attached to a link or joint |
| `<ros2_control>` | Hardware interface description for `ros2_control` |

#### Link Structure

A link has three optional sub-elements, each with a distinct consumer:

| Sub-element | Used by | Notes |
| --- | --- | --- |
| `<visual>` | RViz2, simulators' rendering | Can use detailed meshes |
| `<collision>` | Physics engines, MoveIt, collision checking | Use simple primitives or convex meshes for speed |
| `<inertial>` | Physics engines, dynamics libraries | Mass, center of mass, inertia tensor |

```xml
<link name="base_link">
  <visual>
    <origin xyz="0 0 0.05" rpy="0 0 0"/>
    <geometry>
      <box size="0.40 0.30 0.10"/>
    </geometry>
    <material name="blue"/>
  </visual>
  <collision>
    <origin xyz="0 0 0.05" rpy="0 0 0"/>
    <geometry>
      <box size="0.40 0.30 0.10"/>
    </geometry>
  </collision>
  <inertial>
    <origin xyz="0 0 0.05" rpy="0 0 0"/>
    <mass value="5.0"/>
    <inertia ixx="0.0542" ixy="0" ixz="0" iyy="0.0842" iyz="0" izz="0.1250"/>
  </inertial>
</link>
```

#### Geometry Primitives

| Tag | Parameters |
| --- | --- |
| `<box>` | `size="x y z"` (meters) |
| `<cylinder>` | `radius`, `length` (axis along local z) |
| `<sphere>` | `radius` |
| `<mesh>` | `filename="package://pkg/meshes/part.stl"`, optional `scale="sx sy sz"` |

Meshes are referenced with a `package://` URI, which is resolved through the ament index. The package containing meshes must be **installed** (`install(DIRECTORY meshes DESTINATION share/${PROJECT_NAME})`) and **sourced** on every machine that renders or simulates the model. Supported mesh formats vary by consumer: STL and Collada (DAE) are widely supported; OBJ and glTF support varies.

#### Joint Types

| Type | Motion | Requires |
| --- | --- | --- |
| `fixed` | None (rigid attachment) | `parent`, `child`, `origin` |
| `revolute` | Rotation about an axis within limits | `axis`, `<limit lower upper effort velocity>` |
| `continuous` | Unlimited rotation about an axis (wheels) | `axis` (limit optional, `effort`/`velocity` may be given) |
| `prismatic` | Linear sliding within limits | `axis`, `<limit ...>` |
| `planar` | Motion in a plane perpendicular to the axis | `axis` |
| `floating` | Six degrees of freedom | None |

```xml
<joint name="left_wheel_joint" type="continuous">
  <parent link="base_link"/>
  <child link="left_wheel_link"/>
  <origin xyz="0 0.17 0.0" rpy="-1.5708 0 0"/>
  <axis xyz="0 0 1"/>
  <dynamics damping="0.01" friction="0.0"/>
</joint>
```

Key joint attributes:

- **`<origin xyz rpy>`**: the transform from the **parent link frame to the joint frame**, which is also the child link's frame. `rpy` is fixed-axis roll, pitch, yaw in radians.
- **`<axis xyz>`**: the joint motion axis expressed in the **joint (child) frame**.
- **`<limit>`**: `lower` and `upper` (rad or m), `effort` (N·m or N), `velocity` (rad/s or m/s). For revolute and prismatic joints, `effort` and `velocity` are required by the schema.
- **`<mimic joint="..." multiplier="..." offset="...">`**: slaves a joint to another (for example gripper fingers).
- **`<dynamics damping friction>`** and **`<safety_controller>`**: optional dynamics and soft-limit information; support depends on the consumer.

### Kinematics and Frames in URDF

#### Frame Semantics

Every link defines a coordinate frame, and TF publishes each joint as a transform from the parent link to the child link. The `origin` of a joint gives the **fixed** part of this transform. For movable joints, the joint variable adds a rotation or translation about or along `axis`.

For a revolute joint with angle $\theta$ about unit axis $\hat{a}$, the child frame relative to the parent is:

$$T_{\text{parent,child}}(\theta) = T_{\text{origin}} \cdot \begin{bmatrix} R(\hat{a},\theta) & \mathbf{0} \\ \mathbf{0}^\top & 1 \end{bmatrix}$$

where $R(\hat{a},\theta)$ is given by Rodrigues' formula:

$$R(\hat{a},\theta) = I + \sin\theta\,[\hat{a}]_\times + (1-\cos\theta)\,[\hat{a}]_\times^2$$

and $[\hat{a}]_\times$ is the skew-symmetric matrix of $\hat{a}$. For a prismatic joint with displacement $d$ along $\hat{a}$, the variable part is a pure translation $d\,\hat{a}$.

The forward kinematics of a serial chain of $n$ joints is the product of these transforms:

$$T_{0,n}(\mathbf{q}) = \prod_{i=1}^{n} T_{\text{origin},i}\,T_{\text{joint},i}(q_i)$$

`robot_state_publisher` evaluates this for every link from the latest joint positions, and publishes the results to TF.

#### Choosing Link Frames

- Put the **root link** at a natural reference: `base_link` for mobile robots (often the center of the drive axle or the body center) or a `base_footprint` link projected onto the ground, as in many Nav2 setups.
- Follow REP 103: x forward, y left, z up for body frames. Camera **optical frames** (z forward, x right, y down) are separate links attached with a fixed rotation.
- Add explicit **tool or attachment frames** (`tool0`, `gripper_tcp`, `camera_optical_frame`) as empty links joined by fixed joints, so consumers have unambiguous frames to reference.

#### Camera Optical Frame Example

```xml
<link name="camera_link"/>
<link name="camera_optical_frame"/>

<joint name="camera_mount" type="fixed">
  <parent link="base_link"/>
  <child link="camera_link"/>
  <origin xyz="0.20 0 0.15" rpy="0 0 0"/>
</joint>

<!-- body convention (x fwd, y left, z up) to optical (z fwd, x right, y down) -->
<joint name="camera_optical_joint" type="fixed">
  <parent link="camera_link"/>
  <child link="camera_optical_frame"/>
  <origin xyz="0 0 0" rpy="-1.5707963 0 -1.5707963"/>
</joint>
```

### Inertial Properties

Physics simulators and dynamics solvers need physically plausible `<inertial>` blocks. An error here causes unstable simulation, jittering, or explosive behavior.

- `mass` is in kilograms.
- `origin` of `<inertial>` is the **center of mass**, expressed in the link frame.
- The inertia tensor entries (`ixx`, `iyy`, `izz`, `ixy`, `ixz`, `iyz`) are in kg·m², **about the center of mass**, expressed in the frame of the inertial `origin`.
- The tensor must be **positive definite** and satisfy the triangle inequality for principal moments (for example $I_{xx} + I_{yy} \ge I_{zz}$).

Closed-form inertia for common solids of mass $m$ (about the center of mass, axes aligned with the body):

| Shape | $I_{xx}$ | $I_{yy}$ | $I_{zz}$ |
| --- | --- | --- | --- |
| Box, sides $w$ (x), $d$ (y), $h$ (z) | $\tfrac{1}{12}m(d^2+h^2)$ | $\tfrac{1}{12}m(w^2+h^2)$ | $\tfrac{1}{12}m(w^2+d^2)$ |
| Solid cylinder, radius $r$, length $L$ (axis z) | $\tfrac{1}{12}m(3r^2+L^2)$ | $\tfrac{1}{12}m(3r^2+L^2)$ | $\tfrac{1}{2}m r^2$ |
| Solid sphere, radius $r$ | $\tfrac{2}{5}m r^2$ | $\tfrac{2}{5}m r^2$ | $\tfrac{2}{5}m r^2$ |

For example, the box in the earlier link ($m = 5$ kg, $w = 0.40$, $d = 0.30$, $h = 0.10$) gives $I_{xx} = \tfrac{1}{12}\cdot 5\,(0.30^2 + 0.10^2) \approx 0.0417$. Note that the earlier example used illustrative values; compute your own with these formulas (or CAD tools such as mesh-based inertia calculators) for real robots.

When a tensor is expressed about a point other than the center of mass, the **parallel-axis theorem** applies:

$$I_{\text{point}} = I_{\text{com}} + m\left(\lVert \mathbf{d} \rVert^2 \, E_3 - \mathbf{d}\,\mathbf{d}^\top\right)$$

where $\mathbf{d}$ is the offset vector from the center of mass to the point and $E_3$ is the $3\times 3$ identity matrix.

**Guidelines**

- Never leave `mass` at zero for simulated moving links, and never set all inertia entries to zero. Many simulators ignore or reject such links.
- Very small inertias on light links with large joint torques cause numerical instability. Use realistic values.
- Estimate inertias from CAD or from mesh volume and density rather than guessing.
- Links used only as reference frames (empty links with no `<inertial>`) are acceptable when attached by fixed joints. Simulators typically merge them into their parent.

### Materials and Appearance

```xml
<material name="blue">
  <color rgba="0.1 0.2 0.8 1.0"/>
</material>
<material name="dark_grey">
  <color rgba="0.2 0.2 0.2 1.0"/>
</material>
```

Define each named material once at the top of the file (or in an included xacro file) and reference it by name elsewhere. Materials with textures reference image files through `package://` URIs. Material names must be consistent: the same name with different colors in different places produces conflicting definitions.

### A Complete Minimal URDF

The following differential-drive base with a lidar is a self-contained URDF (no xacro).

```xml
<?xml version="1.0"?>
<robot name="diff_bot">

  <material name="body_blue"><color rgba="0.1 0.2 0.8 1.0"/></material>
  <material name="wheel_black"><color rgba="0.1 0.1 0.1 1.0"/></material>
  <material name="lidar_red"><color rgba="0.8 0.1 0.1 1.0"/></material>

  <link name="base_footprint"/>

  <joint name="base_joint" type="fixed">
    <parent link="base_footprint"/>
    <child link="base_link"/>
    <origin xyz="0 0 0.08" rpy="0 0 0"/>
  </joint>

  <link name="base_link">
    <visual>
      <geometry><box size="0.40 0.30 0.10"/></geometry>
      <material name="body_blue"/>
    </visual>
    <collision>
      <geometry><box size="0.40 0.30 0.10"/></geometry>
    </collision>
    <inertial>
      <mass value="5.0"/>
      <inertia ixx="0.0417" ixy="0" ixz="0" iyy="0.0708" iyz="0" izz="0.0958"/>
    </inertial>
  </link>

  <link name="left_wheel_link">
    <visual>
      <geometry><cylinder radius="0.08" length="0.04"/></geometry>
      <material name="wheel_black"/>
    </visual>
    <collision>
      <geometry><cylinder radius="0.08" length="0.04"/></geometry>
    </collision>
    <inertial>
      <mass value="0.5"/>
      <inertia ixx="0.00080" ixy="0" ixz="0" iyy="0.00080" iyz="0" izz="0.00160"/>
    </inertial>
  </link>

  <joint name="left_wheel_joint" type="continuous">
    <parent link="base_link"/>
    <child link="left_wheel_link"/>
    <origin xyz="0 0.17 -0.00" rpy="-1.5708 0 0"/>
    <axis xyz="0 0 1"/>
  </joint>

  <link name="right_wheel_link">
    <visual>
      <geometry><cylinder radius="0.08" length="0.04"/></geometry>
      <material name="wheel_black"/>
    </visual>
    <collision>
      <geometry><cylinder radius="0.08" length="0.04"/></geometry>
    </collision>
    <inertial>
      <mass value="0.5"/>
      <inertia ixx="0.00080" ixy="0" ixz="0" iyy="0.00080" iyz="0" izz="0.00160"/>
    </inertial>
  </link>

  <joint name="right_wheel_joint" type="continuous">
    <parent link="base_link"/>
    <child link="right_wheel_link"/>
    <origin xyz="0 -0.17 -0.00" rpy="-1.5708 0 0"/>
    <axis xyz="0 0 -1"/>
  </joint>

  <link name="laser_link">
    <visual>
      <geometry><cylinder radius="0.04" length="0.05"/></geometry>
      <material name="lidar_red"/>
    </visual>
    <collision>
      <geometry><cylinder radius="0.04" length="0.05"/></geometry>
    </collision>
    <inertial>
      <mass value="0.2"/>
      <inertia ixx="0.00010" ixy="0" ixz="0" iyy="0.00010" iyz="0" izz="0.00016"/>
    </inertial>
  </link>

  <joint name="laser_joint" type="fixed">
    <parent link="base_link"/>
    <child link="laser_link"/>
    <origin xyz="0.12 0 0.075" rpy="0 0 0"/>
  </joint>

</robot>
```

**Key Points**

- The two wheel joints use opposite axis signs (`0 0 1` and `0 0 -1`) because each wheel's local z points outward after the same `-π/2` roll rotation. With this arrangement, a positive joint velocity on both wheels drives the robot forward. The exact sign convention depends on how the controller is configured, so confirm direction with a test.
- A passive caster is typically omitted in simulation (use a low-friction sphere collision), or added as another link with a fixed joint.
- The `inertia` values here are illustrative and approximate. Compute real values for your own geometry.

### Xacro

#### Why Xacro

Plain URDF has no variables, arithmetic, or reuse. A robot with two wheels, four legs, or a repeated sensor mount ends up with copy-pasted blocks that drift apart. Xacro addresses this with:

| Feature | Syntax | Use |
| --- | --- | --- |
| Namespace declaration | `<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="...">` | Required on the root element |
| Properties | `<xacro:property name="wheel_radius" value="0.08"/>` | Named constants |
| Substitution | `${wheel_radius}` | Insert a value |
| Math | `${2 * pi * wheel_radius}` | Python-evaluated expressions (`pi`, `sin`, `cos`, `sqrt`, ...) |
| Macros | `<xacro:macro name="wheel" params="prefix reflect">` | Reusable blocks |
| Block parameters | `params="*origin"` with `<xacro:insert_block name="origin"/>` | Pass XML blocks to a macro |
| Includes | `<xacro:include filename="$(find pkg)/urdf/part.xacro"/>` | Split files |
| Arguments | `<xacro:arg name="use_sim" default="false"/>` and `$(arg use_sim)` | Command-line parameters |
| Conditionals | `<xacro:if value="${use_sim}">...</xacro:if>` and `<xacro:unless>` | Optional sections |
| Environment/paths | `$(find pkg)`, `$(env VAR)`, `$(optenv VAR default)` | Resolve paths and environment variables |
| Default parameter values | `params="side:=left"` | Optional macro arguments |

#### Preprocessing

```bash
xacro robot.urdf.xacro                              # print expanded URDF
xacro robot.urdf.xacro use_sim:=true > robot.urdf   # pass xacro arguments
check_urdf robot.urdf                               # validate structure (urdfdom tools)
urdf_to_graphviz robot.urdf                         # produce a PDF of the link/joint tree
```

In ROS 2 launch files, expansion happens through the `Command` substitution (see the launch section).

#### Parameterized Differential-Drive Robot in Xacro

**Example** (`urdf/diff_bot.urdf.xacro`)

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="diff_bot">

  <!-- Command-line arguments -->
  <xacro:arg name="use_sim" default="false"/>
  <xacro:arg name="prefix" default=""/>

  <!-- Properties (SI units) -->
  <xacro:property name="body_length" value="0.40"/>
  <xacro:property name="body_width"  value="0.30"/>
  <xacro:property name="body_height" value="0.10"/>
  <xacro:property name="body_mass"   value="5.0"/>
  <xacro:property name="wheel_radius" value="0.08"/>
  <xacro:property name="wheel_width"  value="0.04"/>
  <xacro:property name="wheel_mass"   value="0.5"/>
  <xacro:property name="wheel_offset_y" value="${body_width / 2 + wheel_width / 2}"/>

  <!-- Reusable inertia macros -->
  <xacro:macro name="box_inertia" params="m w d h">
    <inertial>
      <mass value="${m}"/>
      <inertia ixx="${m * (d*d + h*h) / 12.0}" ixy="0" ixz="0"
               iyy="${m * (w*w + h*h) / 12.0}" iyz="0"
               izz="${m * (w*w + d*d) / 12.0}"/>
    </inertial>
  </xacro:macro>

  <xacro:macro name="cylinder_inertia" params="m r l">
    <inertial>
      <mass value="${m}"/>
      <inertia ixx="${m * (3*r*r + l*l) / 12.0}" ixy="0" ixz="0"
               iyy="${m * (3*r*r + l*l) / 12.0}" iyz="0"
               izz="${m * r*r / 2.0}"/>
    </inertial>
  </xacro:macro>

  <!-- Wheel macro: 'reflect' is +1 (left) or -1 (right) -->
  <xacro:macro name="wheel" params="side reflect">
    <link name="$(arg prefix)${side}_wheel_link">
      <visual>
        <geometry><cylinder radius="${wheel_radius}" length="${wheel_width}"/></geometry>
        <material name="wheel_black"/>
      </visual>
      <collision>
        <geometry><cylinder radius="${wheel_radius}" length="${wheel_width}"/></geometry>
      </collision>
      <xacro:cylinder_inertia m="${wheel_mass}" r="${wheel_radius}" l="${wheel_width}"/>
    </link>

    <joint name="$(arg prefix)${side}_wheel_joint" type="continuous">
      <parent link="$(arg prefix)base_link"/>
      <child link="$(arg prefix)${side}_wheel_link"/>
      <origin xyz="0 ${reflect * wheel_offset_y} 0" rpy="-${pi/2} 0 0"/>
      <axis xyz="0 0 ${reflect}"/>
    </joint>
  </xacro:macro>

  <!-- Sensor mount macro using a block parameter for the origin -->
  <xacro:macro name="lidar" params="name parent *origin">
    <link name="${name}">
      <visual>
        <geometry><cylinder radius="0.04" length="0.05"/></geometry>
        <material name="lidar_red"/>
      </visual>
      <collision>
        <geometry><cylinder radius="0.04" length="0.05"/></geometry>
      </collision>
      <xacro:cylinder_inertia m="0.2" r="0.04" l="0.05"/>
    </link>
    <joint name="${name}_joint" type="fixed">
      <parent link="${parent}"/>
      <child link="${name}"/>
      <xacro:insert_block name="origin"/>
    </joint>
  </xacro:macro>

  <!-- Materials -->
  <material name="body_blue"><color rgba="0.1 0.2 0.8 1.0"/></material>
  <material name="wheel_black"><color rgba="0.1 0.1 0.1 1.0"/></material>
  <material name="lidar_red"><color rgba="0.8 0.1 0.1 1.0"/></material>

  <!-- Body -->
  <link name="$(arg prefix)base_footprint"/>
  <joint name="$(arg prefix)base_joint" type="fixed">
    <parent link="$(arg prefix)base_footprint"/>
    <child link="$(arg prefix)base_link"/>
    <origin xyz="0 0 ${wheel_radius}" rpy="0 0 0"/>
  </joint>

  <link name="$(arg prefix)base_link">
    <visual>
      <geometry><box size="${body_length} ${body_width} ${body_height}"/></geometry>
      <material name="body_blue"/>
    </visual>
    <collision>
      <geometry><box size="${body_length} ${body_width} ${body_height}"/></geometry>
    </collision>
    <xacro:box_inertia m="${body_mass}" w="${body_length}" d="${body_width}" h="${body_height}"/>
  </link>

  <!-- Instantiate macros -->
  <xacro:wheel side="left"  reflect="1"/>
  <xacro:wheel side="right" reflect="-1"/>

  <xacro:lidar name="$(arg prefix)laser_link" parent="$(arg prefix)base_link">
    <origin xyz="0.12 0 0.075" rpy="0 0 0"/>
  </xacro:lidar>

  <!-- Simulator-only section -->
  <xacro:if value="$(arg use_sim)">
    <gazebo reference="$(arg prefix)base_link">
      <material>Gazebo/Blue</material>
    </gazebo>
  </xacro:if>

</robot>
```

**Key Points**

- Xacro properties and arithmetic are evaluated by Python, so `/` between integers can behave as integer or float division depending on the version. Use a float literal (`12.0`) to be explicit.
- `$(arg prefix)` is substituted at xacro time. Prefixing link and joint names with an argument enables multiple robots in one description, or multiple arms on one robot, without name collisions.
- A macro **must be defined before it is used** within a file. Order of definition matters, and included files are expanded at the point of inclusion.
- Macro parameters starting with `*` are XML blocks, and each block may be inserted exactly once with `xacro:insert_block`.
- The `<gazebo>` extension tag syntax and the material names it uses depend on the simulator generation (Gazebo Classic versus newer Gazebo). Verify for the target simulator.

#### Splitting into Multiple Files

A scalable layout separates reusable parts from the top-level assembly:



```
my_robot_description/
├── package.xml
├── CMakeLists.txt
├── urdf/
│   ├── my_robot.urdf.xacro          # top-level assembly
│   ├── common/
│   │   ├── materials.xacro
│   │   ├── inertials.xacro
│   │   └── macros.xacro
│   ├── base/
│   │   └── diff_base.xacro
│   ├── sensors/
│   │   ├── lidar.xacro
│   │   └── camera.xacro
│   ├── arm/
│   │   └── arm.xacro
│   └── control/
│       └── ros2_control.xacro
├── meshes/
│   ├── visual/
│   └── collision/
├── rviz/
│   └── robot.rviz
├── config/
│   └── controllers.yaml
└── launch/
    └── display.launch.py
```

```xml
<!-- my_robot.urdf.xacro -->
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="my_robot">
  <xacro:arg name="use_sim" default="false"/>

  <xacro:include filename="$(find my_robot_description)/urdf/common/materials.xacro"/>
  <xacro:include filename="$(find my_robot_description)/urdf/common/inertials.xacro"/>
  <xacro:include filename="$(find my_robot_description)/urdf/base/diff_base.xacro"/>
  <xacro:include filename="$(find my_robot_description)/urdf/sensors/lidar.xacro"/>
  <xacro:include filename="$(find my_robot_description)/urdf/control/ros2_control.xacro"/>

  <xacro:diff_base/>
  <xacro:lidar name="laser_link" parent="base_link">
    <origin xyz="0.12 0 0.075" rpy="0 0 0"/>
  </xacro:lidar>
  <xacro:my_robot_ros2_control use_sim="$(arg use_sim)"/>
</robot>
```

In `$(find pkg)`, the package must be installed or discoverable through the ament index.

#### Xacro Pitfalls Specific to Expansion

- **Unexpanded `${...}` in output**: a property name is misspelled or the macro/property is defined after use.
- **`xmlns:xacro` missing on the root**: xacro cannot recognize its own tags.
- **Duplicate block insertion**: a `*block` parameter inserted twice fails.
- **Numbers as strings**: expressions like `${"0.1" * 2}` yield strings. Keep numeric properties as numbers.
- **Scientific notation and precision**: very small inertias printed in exponent form are fine, but verify they match intent.
- **Version differences**: xacro handles `${x}` evaluations through Python expressions, and some deprecated forms (for example the old `<xacro:property>` without `name`) produce warnings. Check release notes of the installed xacro.

### Publishing the Description: `robot_state_publisher`

`robot_state_publisher` takes the expanded URDF in its `robot_description` parameter and subscribes to `/joint_states`.

- **Fixed joints** become transforms on `/tf_static`.
- **Movable joints** (revolute, continuous, prismatic) become transforms on `/tf`, updated whenever a joint state arrives.
- It also publishes the description string on the **`/robot_description` topic** (transient-local durability) in recent releases, so late-joining consumers can retrieve it. [Unverified: topic availability depends on the distribution; older releases use only the parameter.]
- A movable joint with no `/joint_states` entry has no dynamic transform until data arrives. Mimic joints are computed from their master joint.

#### Launch File: Display in RViz2

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition
from launch.substitutions import Command, LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    pkg = FindPackageShare("my_robot_description")
    xacro_file = PathJoinSubstitution([pkg, "urdf", "my_robot.urdf.xacro"])
    rviz_config = PathJoinSubstitution([pkg, "rviz", "robot.rviz"])

    use_sim = LaunchConfiguration("use_sim")
    use_gui = LaunchConfiguration("gui")

    # ParameterValue(..., value_type=str) prevents launch from trying to parse the XML as YAML
    robot_description = ParameterValue(
        Command(["xacro ", xacro_file, " use_sim:=", use_sim]),
        value_type=str)

    return LaunchDescription([
        DeclareLaunchArgument("use_sim", default_value="false"),
        DeclareLaunchArgument("gui", default_value="true",
                              description="Show joint_state_publisher_gui sliders"),

        Node(
            package="robot_state_publisher",
            executable="robot_state_publisher",
            parameters=[{"robot_description": robot_description,
                         "use_sim_time": ParameterValue(use_sim, value_type=bool)}],
            output="screen",
        ),
        Node(
            package="joint_state_publisher_gui",
            executable="joint_state_publisher_gui",
            condition=IfCondition(use_gui),
        ),
        Node(
            package="rviz2",
            executable="rviz2",
            arguments=["-d", rviz_config],
            output="screen",
        ),
    ])
```

**Key Points**

- Use `ParameterValue(..., value_type=str)` for `robot_description`. Without it, launch may interpret the XML text as YAML, which can fail or mangle the string.
- `joint_state_publisher_gui` provides interactive sliders for every non-fixed joint, which is the standard way to test a description without hardware.
- With real hardware or `ros2_control`, replace it with the hardware driver or the `joint_state_broadcaster`, which publishes `/joint_states`.

#### Installing Resources

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_robot_description)

find_package(ament_cmake REQUIRED)

install(DIRECTORY urdf meshes launch rviz config
  DESTINATION share/${PROJECT_NAME})

ament_package()
```

Add `<exec_depend>` entries for `robot_state_publisher`, `joint_state_publisher_gui`, `xacro`, and `rviz2` in `package.xml`. If a file is not installed, `FindPackageShare` and `package://` URIs cannot locate it at runtime.

### Visualization and Validation

```bash
# Expand and validate
xacro urdf/my_robot.urdf.xacro > /tmp/my_robot.urdf
check_urdf /tmp/my_robot.urdf

# Show the tree and a graph of links and joints
urdf_to_graphviz /tmp/my_robot.urdf
# writes my_robot.gv and my_robot.pdf

# View in RViz2
ros2 launch my_robot_description display.launch.py

# Inspect what robot_state_publisher produces
ros2 run tf2_tools view_frames
ros2 run tf2_ros tf2_echo base_link laser_link
ros2 param get /robot_state_publisher robot_description
```

**Output** (illustrative)



```
$ check_urdf /tmp/my_robot.urdf
robot name is: diff_bot
---------- Successfully Parsed XML ---------------
root Link: base_footprint has 1 child(ren)
    child(1):  base_link
        child(1):  left_wheel_link
        child(2):  right_wheel_link
        child(3):  laser_link
```

In RViz2:

1. Set **Fixed Frame** to `base_link` or `base_footprint`.
2. Add a **RobotModel** display. Set its Description Topic to `/robot_description`, with **Durability Policy = Transient Local**.
3. Add a **TF** display to check frame axes.
4. Toggle **Visual Enabled** and **Collision Enabled** to compare both representations.

Collision geometry is often the cause of "the robot cannot reach this pose" in planners. Verify it visually.

### Integration with `ros2_control`

Hardware interfaces for controllers are declared in the URDF inside a `<ros2_control>` tag. The tag lists a hardware plugin and, per joint, the command and state interfaces.

```xml
<ros2_control name="DiffBotSystem" type="system">
  <hardware>
    <xacro:if value="$(arg use_sim)">
      <plugin>gz_ros2_control/GazeboSimSystem</plugin>
    </xacro:if>
    <xacro:unless value="$(arg use_sim)">
      <plugin>my_robot_hardware/DiffBotSystemHardware</plugin>
      <param name="serial_port">/dev/ttyUSB0</param>
    </xacro:unless>
  </hardware>

  <joint name="left_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-10.0</param>
      <param name="max">10.0</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>

  <joint name="right_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-10.0</param>
      <param name="max">10.0</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

**Notes**

- The simulation plugin name and the set of accepted parameters depend on the simulator generation and the installed `ros2_control` release.
- The controller manager reads the description from the `robot_description` parameter or topic, so xacro arguments such as `use_sim` select the right hardware plugin without maintaining two descriptions.
- Joint names in controller YAML files must match joint names in the URDF exactly (including any `prefix`).

### Integration with Simulators

Gazebo reads the URDF at spawn time, converting it to its own representation (SDF) internally.

| Element | Simulator behavior |
| --- | --- |
| `<collision>` | Defines physics shapes; simple shapes are faster and more stable |
| `<inertial>` | Defines dynamics; missing or unrealistic values cause instability |
| `<visual>` | Rendering only |
| `<gazebo reference="link">` | Per-link simulator options (friction, material, sensors in older plugins) |
| `<joint>` `<dynamics>` | Damping and friction |
| Sensors | Declared in `<gazebo>` blocks with simulator-specific plugin names |
| Fixed joints | Often merged, so child frames may be lost unless preserved by a flag |

Details such as spawn commands, sensor plugin names, and fixed-joint lumping options differ between Gazebo Classic and the newer Gazebo generation and between ROS distributions. Consult the documentation for the installed combination.

### Integration with MoveIt 2 and Nav2

| Consumer | What it reads from the description |
| --- | --- |
| MoveIt 2 | Kinematic chain, joint limits, collision geometry; additionally uses an SRDF (Semantic Robot Description Format) for planning groups, end effectors, and disabled collision pairs |
| Nav2 | Not the URDF directly; uses the frame tree (`base_link`, sensor frames) and footprint parameters (which must match the robot's physical footprint) |
| `robot_localization`, SLAM | Sensor frames and the transform from `base_link` to sensors |

For MoveIt 2, the SRDF is a separate XML file (also xacro-capable) generated by the MoveIt Setup Assistant. Joint limits for planning can come from the URDF `<limit>` tags or from a `joint_limits.yaml` that overrides them with acceleration and jerk limits.

### Multi-Robot and Reuse Patterns

- **Prefix argument**: apply `$(arg prefix)` to every link and joint name, so two copies of the same robot description can coexist in one graph (`robot1/base_link`, `robot2/base_link`), as long as TF frame names remain unique.
- **Namespaced `robot_state_publisher`**: launch one per robot with `namespace` and with `frame_prefix` parameter set, so TF frames do not collide.
- **Macros for repeated structures**: legs, fingers, wheels, and arm modules are defined once and instantiated with different parameters.
- **Variants through arguments**: sensors, tool types, and hardware vs. simulation selected with `xacro:if` blocks driven by arguments.

### Mesh Preparation Guidelines

| Guideline | Reason |
| --- | --- |
| Use separate **visual** and **collision** meshes | Visual meshes can be detailed; collision meshes should be simplified (convex hulls or primitives) |
| Keep triangle counts low for collision | Physics and collision checking cost scale with geometry complexity |
| Use meters and the link's local frame origin | Mesh scale mismatches (mm vs m) are a common failure; use `scale` in `<mesh>` to correct |
| Center meshes at the link origin or offset with `<origin>` | Prevents unexpected displacement |
| Use STL or DAE | Broadly supported by RViz2, simulators, and MoveIt |
| Embed or reference textures with care | Relative texture paths in DAE files are a frequent source of missing textures |

### Testing and Validation

- **Structural check in CI**: run `xacro` then `check_urdf` on the expanded output for each argument combination (`use_sim:=true` and `false`).
- **Name checks**: assert unique link and joint names, consistent prefixes, and that every joint referenced in controller YAML exists.
- **Physical plausibility**: script checks that every moving link has positive mass and a positive-definite inertia tensor.
- **Frame checks**: confirm expected frames exist (`base_link`, `laser_link`, `camera_optical_frame`) by parsing the expanded URDF or by listing TF after launch.

**Example** (Python test using `urdf_parser_py` or standard XML parsing)

```python
import subprocess
import xml.etree.ElementTree as ET
import numpy as np


def expand(path, **args):
    cmd = ["xacro", path] + [f"{k}:={v}" for k, v in args.items()]
    return subprocess.check_output(cmd, text=True)


def test_urdf_inertias_valid():
    root = ET.fromstring(expand("urdf/my_robot.urdf.xacro", use_sim="false"))
    for link in root.findall("link"):
        inertial = link.find("inertial")
        if inertial is None:
            continue
        m = float(inertial.find("mass").get("value"))
        assert m > 0.0, f"{link.get('name')}: mass must be positive"
        i = inertial.find("inertia")
        I = np.array([
            [float(i.get("ixx")), float(i.get("ixy")), float(i.get("ixz"))],
            [float(i.get("ixy")), float(i.get("iyy")), float(i.get("iyz"))],
            [float(i.get("ixz")), float(i.get("iyz")), float(i.get("izz"))],
        ])
        eig = np.linalg.eigvalsh(I)
        assert np.all(eig > 0.0), f"{link.get('name')}: inertia not positive definite"
        # triangle inequality on principal moments
        a, b, c = sorted(eig)
        assert a + b >= c - 1e-9, f"{link.get('name')}: violates triangle inequality"


def test_tree_has_single_root():
    root = ET.fromstring(expand("urdf/my_robot.urdf.xacro", use_sim="false"))
    links = {l.get("name") for l in root.findall("link")}
    children = {j.find("child").get("link") for j in root.findall("joint")}
    assert len(links - children) == 1, "URDF must have exactly one root link"
```

### Alternative and Complementary Formats

| Format | Characteristics | Typical use |
| --- | --- | --- |
| **URDF** | Tree of links and joints; limited physics and sensor semantics | ROS-centric description, RViz2, TF, MoveIt |
| **Xacro** | Preprocessor producing URDF | Parameterized, modular descriptions |
| **SDF** (Simulation Description Format) | Supports closed loops, worlds, sensors, and richer physics | Gazebo worlds and models |
| **SRDF** | Semantic additions to a URDF (planning groups, named poses, collision exclusions) | MoveIt |
| **MJCF** (MuJoCo) | Physics-engine-native format | MuJoCo simulation |
| **USD** | Scene description for large scenes | Isaac Sim; URDF importers exist |

Converters exist between URDF and SDF (for example `gz sdf -p`), but conversions of sensors, plugins, and simulator-specific tags are often lossy and need manual review. [Inference: expect to hand-maintain simulator-specific sections.]

### Design Guidance

- **Put the description in its own package** (`my_robot_description`), separate from drivers and bringup. Other packages then depend on it without pulling in unrelated code.
- **Use xacro from the start** for anything beyond a toy robot. Parameterize dimensions, masses, and mount positions so variants stay consistent.
- **Name frames consistently** and follow REP 103 and REP 105 (`base_link`, `base_footprint`, `<sensor>_link`, `<sensor>_optical_frame`).
- **Keep one root link**, usually `base_link` or `base_footprint`.
- **Separate visual and collision geometry**, and simplify the latter.
- **Calibrate** sensor mounting transforms. Nominal CAD values rarely match the assembled robot, and calibration results (for example camera extrinsics) should feed back into xacro properties or a calibration file included by xacro.
- **Keep units SI** everywhere. Use properties with unit-bearing names (`wheel_radius_m` is optional but helps) and comment unusual conversions.
- **Avoid duplicated truth.** The footprint for Nav2, the wheel radius for odometry parameters, and the geometry here should come from one source where possible (for example reading xacro properties through a shared YAML file consumed by both xacro and the controller configuration).
- **Version the description with the hardware.** Keep tags or branches per hardware revision, and record which description version produced a bag file (attach it to recordings).

### Common Pitfalls

- **Forgetting to install resource directories:** `urdf/`, `meshes/`, `launch/`, and `rviz/` must be installed under `share/<package>`. Otherwise `FindPackageShare` and `package://` lookups fail.
- **`package://` mesh not found on the viewer machine:** the description package is not installed or not sourced there, so RViz2 shows white boxes or nothing.
- **Passing XML as a plain launch parameter value:** without `ParameterValue(..., value_type=str)`, launch can misparse the URDF as YAML.
- **Stale `robot_description`:** after editing xacro, rebuild if the files are copied (non-symlink install) and restart `robot_state_publisher`. Late-joining RViz2 may also read a cached description if durability is misconfigured.
- **Missing `/joint_states`:** movable joints have no transform, so links appear at the origin or the model is in pieces. Run `joint_state_publisher_gui` or the real joint state source.
- **Two sources for the same transform:** `robot_state_publisher` already publishes link transforms. Publishing the same parent-child pair elsewhere gives conflicting TF parents.
- **Wrong joint origin vs. axis frame:** the `origin` is in the parent frame, while the `axis` is in the joint (child) frame. Mixing these produces joints that rotate about the wrong direction.
- **Wheel direction sign errors:** after rolling the wheel frame, the local z points outward on one side and inward on the other. Verify forward motion with a test command.
- **Zero or unrealistic inertia:** unstable simulation, links that explode, or solvers that reject the model.
- **Overly detailed collision meshes:** slow planning and simulation.
- **Mass and inertia not matching geometry:** a heavy link with tiny inertia or the reverse causes unnatural dynamics.
- **Wrong units:** meshes in millimeters rendered 1000 times too large. Fix with `scale` or re-export.
- **Closed kinematic loops:** unsupported in URDF. Use SDF, add a virtual cut joint with constraints in the simulator, or use `mimic` where appropriate.
- **Macro used before definition, or missing `xmlns:xacro`:** expansion errors.
- **Duplicate names:** two links or joints with the same name (often from macros without a prefix) make the URDF invalid.
- **Ignoring joint limits:** missing `<limit>` on revolute or prismatic joints is invalid, and wrong limits cause planners to reject or clip trajectories.
- **Simulator and hardware descriptions diverging:** maintain one xacro with conditionals instead of two files that drift.
- **Version differences:** `<ros2_control>` plugin names, simulator tags, and `robot_state_publisher` topic behavior change between distributions. Verify against the installed release.

**Conclusion**

URDF gives ROS 2 a common, tool-readable model of a robot's structure, geometry, and dynamics, and xacro makes that model modular and parameterized. A well-built description package defines a single-rooted link and joint tree following REP 103 and REP 105, separates visual and collision geometry, provides physically plausible inertias, exposes variants through xacro arguments, and installs all resources it references. `robot_state_publisher` turns the description and joint states into TF, RViz2 and simulators render it, `ros2_control` and MoveIt 2 attach their configuration to it, and CI checks (xacro expansion, `check_urdf`, inertia validation) keep it consistent as the robot evolves.

**Related Topics**

- SRDF and MoveIt 2 planning-group configuration
- `ros2_control` hardware interfaces, controllers, and `joint_state_broadcaster`
- Gazebo (Classic and new generation) model spawning, sensors, and plugins
- SDF and cross-format conversion (URDF to SDF, MJCF, USD)
- Transform Library (TF2) frame conventions and `robot_state_publisher` internals
- Robot calibration: kinematic, camera extrinsics, and hand-eye calibration
- CAD-to-URDF export workflows and mesh optimization
- Inertia estimation from CAD and system identification
- Multi-robot description reuse and namespaced frame strategies
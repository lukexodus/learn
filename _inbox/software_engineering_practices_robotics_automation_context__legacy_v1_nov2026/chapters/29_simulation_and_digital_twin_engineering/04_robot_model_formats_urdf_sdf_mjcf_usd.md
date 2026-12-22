## Robot Model Formats (URDF, SDF, MJCF, USD)


### Purpose and Scope

A **robot model format** is a machine-readable description of a robot: its rigid bodies, how they connect, how they look, how they collide, and how they behave dynamically. Simulation, motion planning, control, visualization, and digital-twin synchronization all consume these descriptions. The four dominant formats come from different ecosystems and make different trade-offs:

| Format | Full name | Origin / stewardship | Syntax | Primary ecosystem |
| --- | --- | --- | --- | --- |
| URDF | Unified Robot Description Format | Willow Garage / ROS community | XML | ROS, MoveIt, RViz, ros2_control |
| SDF | SDFormat (Simulation Description Format) | Open Robotics / Gazebo | XML | Gazebo (Gz Sim, formerly Ignition; Gazebo Classic) |
| MJCF | MuJoCo XML Format | MuJoCo (Google DeepMind) | XML | MuJoCo, MJX, MuJoCo Warp, RL benchmarks |
| USD | Universal Scene Description (OpenUSD) | Pixar, now an open standard with Alliance for OpenUSD (AOUSD) involvement | `.usda` (text), `.usdc` (binary), `.usdz` (package) | NVIDIA Omniverse, Isaac Sim, Isaac Lab, DCC tools |

A single format rarely covers a full digital-twin workflow, so production pipelines usually keep one canonical source and generate or convert to the others.

**Key Points**

- URDF describes a single robot as a kinematic tree. It is the ROS lingua franca but is limited for simulation.
- SDF describes robots, sensors, lights, and whole worlds, with explicit frame semantics and support for closed kinematic loops.
- MJCF is a physics-centric format with rich actuator, contact, tendon, and constraint modeling. Its compiler infers many parameters.
- USD is a layered, composable scene-graph format. Physics comes from schemas (UsdPhysics, plus engine-specific schemas such as PhysX), and it is the natural carrier for photorealistic digital twins.
- Conversions between formats are often lossy. Validation and round-trip testing are part of good engineering practice.

### Format Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="sans-serif" font-size="13">
<title>Robot Model Format Landscape (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Robot Model Format Landscape (svg_diagram)</text>
<rect x="300" y="48" width="300" height="40" rx="8" fill="#e8eaf6" stroke="#3949ab" />
<text x="450" y="73" text-anchor="middle" fill="#1a237e">Authoring: CAD / Xacro / generators</text>
<line x1="450" y1="88" x2="125" y2="130" stroke="#555" marker-end="url(#arr)" />
<line x1="450" y1="88" x2="345" y2="130" stroke="#555" marker-end="url(#arr)" />
<line x1="450" y1="88" x2="565" y2="130" stroke="#555" marker-end="url(#arr)" />
<line x1="450" y1="88" x2="785" y2="130" stroke="#555" marker-end="url(#arr)" />
<rect x="30" y="130" width="190" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="125" y="160" text-anchor="middle" font-weight="bold" fill="#0d47a1">URDF</text>
<text x="125" y="182" text-anchor="middle" fill="#0d47a1">XML, kinematic tree</text>
<text x="125" y="202" text-anchor="middle" fill="#0d47a1">ROS ecosystem</text>
<rect x="250" y="130" width="190" height="90" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="345" y="160" text-anchor="middle" font-weight="bold" fill="#1b5e20">SDF / SDFormat</text>
<text x="345" y="182" text-anchor="middle" fill="#1b5e20">XML, robots + worlds</text>
<text x="345" y="202" text-anchor="middle" fill="#1b5e20">Gazebo ecosystem</text>
<rect x="470" y="130" width="190" height="90" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="565" y="160" text-anchor="middle" font-weight="bold" fill="#e65100">MJCF</text>
<text x="565" y="182" text-anchor="middle" fill="#e65100">XML, physics-centric</text>
<text x="565" y="202" text-anchor="middle" fill="#e65100">MuJoCo ecosystem</text>
<rect x="690" y="130" width="190" height="90" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="785" y="160" text-anchor="middle" font-weight="bold" fill="#4a148c">USD / OpenUSD</text>
<text x="785" y="182" text-anchor="middle" fill="#4a148c">Layered scene graph</text>
<text x="785" y="202" text-anchor="middle" fill="#4a148c">Omniverse / Isaac</text>
<line x1="125" y1="220" x2="125" y2="290" stroke="#555" marker-end="url(#arr)" />
<line x1="345" y1="220" x2="345" y2="290" stroke="#555" marker-end="url(#arr)" />
<line x1="565" y1="220" x2="565" y2="290" stroke="#555" marker-end="url(#arr)" />
<line x1="785" y1="220" x2="785" y2="290" stroke="#555" marker-end="url(#arr)" />
<rect x="30" y="290" width="190" height="60" rx="8" fill="#fafafa" stroke="#777" />
<text x="125" y="315" text-anchor="middle" fill="#222">RViz / MoveIt</text>
<text x="125" y="335" text-anchor="middle" fill="#222">Pinocchio / ros2_control</text>
<rect x="250" y="290" width="190" height="60" rx="8" fill="#fafafa" stroke="#777" />
<text x="345" y="315" text-anchor="middle" fill="#222">Gazebo Sim</text>
<text x="345" y="335" text-anchor="middle" fill="#222">sensors + worlds</text>
<rect x="470" y="290" width="190" height="60" rx="8" fill="#fafafa" stroke="#777" />
<text x="565" y="315" text-anchor="middle" fill="#222">MuJoCo / MJX</text>
<text x="565" y="335" text-anchor="middle" fill="#222">RL and control research</text>
<rect x="690" y="290" width="190" height="60" rx="8" fill="#fafafa" stroke="#777" />
<text x="785" y="315" text-anchor="middle" fill="#222">Isaac Sim / Isaac Lab</text>
<text x="785" y="335" text-anchor="middle" fill="#222">Omniverse digital twins</text>
<rect x="30" y="375" width="850" height="48" rx="8" fill="none" stroke="#777" stroke-dasharray="6,4" />
<text x="455" y="396" text-anchor="middle" font-size="12" fill="currentColor">Converters and importers: URDF to SDF (gz sdf), URDF to MJCF (MuJoCo compiler),</text>
<text x="455" y="413" text-anchor="middle" font-size="12" fill="currentColor">URDF / MJCF to USD (Isaac Sim importers). Conversions are often lossy.</text>
</svg>

### Concepts Shared by All Formats

#### Bodies, Joints, and Frames

All four formats describe an articulated system as **rigid bodies** (links) connected by **joints**. A joint constrains the relative motion of two bodies to a subspace such as a rotation about an axis (revolute), a translation along an axis (prismatic), or all six degrees of freedom (floating/free). Each body carries a local coordinate frame, and joint definitions specify where in each body's frame the joint sits.

For a serial chain, forward kinematics composes fixed offsets with joint-dependent transforms:

$$T_{0 \to n}(q) = \prod_{i=1}^{n} T_{\text{origin},i}\; T_{\text{joint},i}(q_i)$$

For a revolute joint with unit axis $\hat{a}$ and angle $q$, the joint rotation is given by Rodrigues' formula:

$$R(\hat{a}, q) = \mathbf{1} + \sin q \,[\hat{a}]_\times + (1 - \cos q)\,[\hat{a}]_\times^2$$

where $[\hat{a}]_\times$ is the skew-symmetric cross-product matrix of $\hat{a}$.

#### Inertial Properties

Each link supplies mass $m$, center of mass (COM) position, and a symmetric rotational inertia tensor about the COM:

$$I_C = \begin{bmatrix} I_{xx} & I_{xy} & I_{xz} \\ I_{xy} & I_{yy} & I_{yz} \\ I_{xz} & I_{yz} & I_{zz} \end{bmatrix}$$

A physically valid tensor is positive definite, and its principal moments $I_1, I_2, I_3$ satisfy the triangle inequalities, for example $I_1 + I_2 \ge I_3$. Moving the reference point from the COM to another point displaced by $\mathbf{r}$ uses the parallel axis theorem:

$$I_O = I_C + m\left(\lVert \mathbf{r} \rVert^2 \mathbf{1}_3 - \mathbf{r}\mathbf{r}^{T}\right)$$

Closed-form inertias for common primitives, with box side lengths $l_x, l_y, l_z$, cylinder radius $r$ and length $L$ along $z$, and sphere radius $r$:

$$I^{\text{box}}_{xx} = \tfrac{1}{12} m (l_y^2 + l_z^2),\quad
I^{\text{cyl}}_{xx} = I^{\text{cyl}}_{yy} = \tfrac{1}{12} m (3r^2 + L^2),\quad
I^{\text{cyl}}_{zz} = \tfrac{1}{2} m r^2,\quad
I^{\text{sph}} = \tfrac{2}{5} m r^2$$

These parameters feed the rigid-body equations of motion that every simulator integrates:

$$M(q)\,\ddot{q} + C(q,\dot{q})\,\dot{q} + g(q) = \tau + J_c^{T} f_c$$

Here $M$ is the joint-space mass matrix built from link inertias, $g$ is gravity loading, $\tau$ is actuator and joint-friction torque, and $J_c^T f_c$ is the contact contribution.

#### Visual vs Collision Geometry

Every format separates (or allows separating) **visual** geometry, used for rendering, from **collision** geometry, used for contact. Collision geometry should be simpler: primitives, convex hulls, or convex decompositions. High-polygon meshes in collision slow simulation and can produce unstable contact.

#### Kinematic Topology

| Capability | URDF | SDF | MJCF | USD |
| --- | --- | --- | --- | --- |
| Tree structure | Required (single root) | Supported | Native (nested bodies) | Via joints between bodies |
| Closed loops | Not supported | Supported via joints between any links | Via `equality` constraints (`connect`, `weld`) | Joints between arbitrary bodies, with exclusion flags for articulation loops |
| Multiple robots in one file | No | Yes (models, worlds) | Yes (multiple bodies, `attach`) | Yes (scene graph) |

#### Units and Conventions

| Item | URDF | SDF | MJCF | USD |
| --- | --- | --- | --- | --- |
| Length / mass | meters / kg | meters / kg | meters / kg (SI, unless scaled) | Stage-defined: `metersPerUnit`, `kilogramsPerUnit` |
| Angles in file | radians | radians (optional `degrees` attribute on poses) | **degrees by default** (`compiler angle`) | Transform ops can be degrees; UsdPhysics angular limits are degrees |
| Orientation spec | `rpy` (fixed-axis) | `roll pitch yaw` | Quaternion `w x y z`, or `euler`, `axisangle`, `xyaxes`, `zaxis` | Quaternion (real first) or Euler ops |
| Up axis | Z by ROS convention | Z by Gazebo convention | Z by convention | Stage-defined `upAxis` (the fallback is Y) |

Two USD defaults often cause scale errors. The fallback `metersPerUnit` is 0.01 (centimeters), and the fallback `upAxis` is `Y`. Robotics stages should always set both explicitly.

The URDF `rpy` convention is $R = R_z(\text{yaw})\,R_y(\text{pitch})\,R_x(\text{roll})$, which is an extrinsic X-Y-Z rotation. MuJoCo's `eulerseq` treats lowercase letters as intrinsic and uppercase as extrinsic, so URDF-equivalent Euler angles in MJCF require `eulerseq="XYZ"` or a reordered intrinsic sequence.

### URDF

#### Structure

A URDF file has a root `<robot>` element containing `<link>`, `<joint>`, `<material>`, and (by extension) `<transmission>`, `<gazebo>`, and `<ros2_control>` elements.

- **`<link>`** contains `<inertial>` (with `<origin>`, `<mass>`, `<inertia>`), zero or more `<visual>` elements, and zero or more `<collision>` elements.
- **`<joint>`** has a `type` (`revolute`, `continuous`, `prismatic`, `fixed`, `floating`, `planar`), a `<parent>` and `<child>` link, an `<origin xyz rpy>` placing the joint frame in the parent frame, an `<axis xyz>` expressed in the joint frame, and optionally `<limit>`, `<dynamics>`, `<mimic>`, and `<safety_controller>`.
- **Geometry** primitives are `box`, `cylinder`, `sphere`, and `mesh` (with `filename` and `scale`). Mesh paths often use `package://pkg_name/path` URIs resolved by the ROS package system.

The `<limit>` element requires `effort` and `velocity` for revolute and prismatic joints. `lower` and `upper` are position limits (in radians or meters). `continuous` joints have no position limits.

#### Example: Two-Link Arm

This arm is reused across the SDF, MJCF, and USD sections so the formats can be compared directly. Both joints rotate about +Y, and the links extend along +X at zero joint angle.

```xml
<?xml version="1.0"?>
<robot name="arm2">
  <link name="base_link">
    <inertial>
      <origin xyz="0 0 0" rpy="0 0 0"/>
      <mass value="5.0"/>
      <inertia ixx="0.0083333" ixy="0" ixz="0" iyy="0.0083333" iyz="0" izz="0.0083333"/>
    </inertial>
    <visual>
      <geometry><box size="0.1 0.1 0.1"/></geometry>
    </visual>
    <collision>
      <geometry><box size="0.1 0.1 0.1"/></geometry>
    </collision>
  </link>

  <link name="link1">
    <inertial>
      <origin xyz="0.2 0 0" rpy="0 0 0"/>
      <mass value="1.0"/>
      <inertia ixx="0.00041667" ixy="0" ixz="0" iyy="0.01354167" iyz="0" izz="0.01354167"/>
    </inertial>
    <visual>
      <origin xyz="0.2 0 0" rpy="0 0 0"/>
      <geometry><box size="0.4 0.05 0.05"/></geometry>
    </visual>
    <collision>
      <origin xyz="0.2 0 0" rpy="0 0 0"/>
      <geometry><box size="0.4 0.05 0.05"/></geometry>
    </collision>
  </link>

  <link name="link2">
    <inertial>
      <origin xyz="0.15 0 0" rpy="0 0 0"/>
      <mass value="0.5"/>
      <inertia ixx="0.00013333" ixy="0" ixz="0" iyy="0.00381667" iyz="0" izz="0.00381667"/>
    </inertial>
    <visual>
      <origin xyz="0.15 0 0" rpy="0 0 0"/>
      <geometry><box size="0.3 0.04 0.04"/></geometry>
    </visual>
    <collision>
      <origin xyz="0.15 0 0" rpy="0 0 0"/>
      <geometry><box size="0.3 0.04 0.04"/></geometry>
    </collision>
  </link>

  <link name="tool"/>

  <joint name="shoulder" type="revolute">
    <parent link="base_link"/>
    <child link="link1"/>
    <origin xyz="0 0 0" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="-1.5708" upper="1.5708" effort="20" velocity="3.0"/>
    <dynamics damping="0.1" friction="0.0"/>
  </joint>

  <joint name="elbow" type="revolute">
    <parent link="link1"/>
    <child link="link2"/>
    <origin xyz="0.4 0 0" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="-2.0944" upper="2.0944" effort="10" velocity="3.0"/>
    <dynamics damping="0.1" friction="0.0"/>
  </joint>

  <joint name="tool_fixed" type="fixed">
    <parent link="link2"/>
    <child link="tool"/>
    <origin xyz="0.3 0 0" rpy="0 0 0"/>
  </joint>
</robot>
```

The base link has no joint to the world. A simulator or a ROS-side convention decides whether it is fixed or floating. URDF itself has no standard "world" attachment, which is a common source of confusion.

#### Xacro: Parameterizing URDF

**Xacro** (XML Macros) is a preprocessor for URDF that provides properties, math expressions, macros, conditionals, and includes. It removes the duplication that makes raw URDF hard to maintain.

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="arm2">
  <xacro:property name="link1_len" value="0.4"/>
  <xacro:property name="link1_mass" value="1.0"/>

  <xacro:macro name="box_inertial" params="m x y z">
    <inertial>
      <origin xyz="${x/2} 0 0" rpy="0 0 0"/>
      <mass value="${m}"/>
      <inertia ixx="${m*(y*y+z*z)/12}" ixy="0" ixz="0"
               iyy="${m*(x*x+z*z)/12}" iyz="0"
               izz="${m*(x*x+y*y)/12}"/>
    </inertial>
  </xacro:macro>

  <link name="link1">
    <xacro:box_inertial m="${link1_mass}" x="${link1_len}" y="0.05" z="0.05"/>
  </link>
</robot>
```

Expand with `xacro arm2.urdf.xacro > arm2.urdf`.

#### Extensions: Gazebo, ros2_control, and SRDF

URDF is intentionally minimal, so simulator and controller data lives in extension tags:

```xml
<ros2_control name="arm_system" type="system">
  <hardware>
    <plugin>mock_components/GenericSystem</plugin>
  </hardware>
  <joint name="shoulder">
    <command_interface name="position"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

- `<ros2_control>` declares hardware interfaces for controller managers.
- `<gazebo reference="link_name">` carries simulator-specific properties such as materials, friction, and plugins. Plugin names and filenames are version-dependent.
- **SRDF** (Semantic Robot Description Format) is a separate companion file used by MoveIt. It defines planning groups, named poses, end effectors, and allowed collision pairs. It does not replace URDF.

#### Limitations

- Tree structure only, with a single root and no closed loops.
- No standard way to describe sensors, worlds, surface friction, contact parameters, actuator models, or soft bodies.
- No formal frame-reference mechanism. Every joint pose is relative to the parent link.
- Parsers differ in strictness, so results can vary by library and version.

#### Tooling

| Tool | Role |
| --- | --- |
| `check_urdf` | Parses and prints the link tree, and fails on structural errors |
| `urdf_to_graphviz` | Renders the link/joint graph |
| `robot_state_publisher` | Publishes TF transforms from joint states |
| RViz | Visualizes the model |
| `urdfdom`, `urdf_parser_py`, `yourdfpy` | Parser libraries (C++ and Python) |
| Pinocchio, Drake, KDL | Dynamics and kinematics libraries that load URDF |

### SDF (SDFormat)

#### Structure and Scope

SDF is the native format of Gazebo. A top-level `<sdf version="...">` contains a `<world>`, a `<model>`, an `<actor>`, or a `<light>`. A **world** includes physics settings, scene settings, gravity, lights, and models. A **model** contains links, joints, nested models, explicit frames, and plugins.

Elements frequently used in robot models:

- **`<link>`** contains `<inertial>`, `<visual>`, `<collision>`, `<sensor>`, and `<pose>`.
- **`<joint>`** has types such as `fixed`, `revolute`, `prismatic`, `continuous`, `ball`, `universal`, `screw`, `gearbox`, and `revolute2`. Exact availability varies with the SDFormat version.
- **`<sensor>`** types include `camera`, `depth_camera`, `rgbd_camera`, `gpu_lidar`, `imu`, `contact`, `force_torque`, `altimeter`, `magnetometer`, `navsat`, and others. Each sensor has `update_rate`, a topic, and type-specific parameters.
- **`<plugin>`** attaches behavior such as diff-drive controllers and joint controllers. Names and filenames depend on the Gazebo release.
- **`<include>`** pulls in models by URI, for example from a local path or Gazebo Fuel.

#### Frame Semantics

SDFormat 1.7 introduced explicit frame semantics. Poses can specify `relative_to`, and `<frame>` elements can be declared with `attached_to`. This makes poses well-defined rather than implicitly relative to a parent. By default:

- Link poses are relative to the model frame.
- Joint poses are relative to the child link frame.
- Joint axis vectors are expressed in the joint frame (or in another frame via `expressed_in`).

Frame graphs must be acyclic. For example, defining a link's pose relative to a joint whose pose defaults to being relative to that same link creates a cycle. The fix is to give the joint an explicit `relative_to` of the parent link.

#### Example: Two-Link Arm

```xml
<?xml version="1.0"?>
<sdf version="1.9">
  <model name="arm2">
    <link name="base_link">
      <pose>0 0 1 0 0 0</pose>
      <inertial>
        <mass>5.0</mass>
        <inertia>
          <ixx>0.0083333</ixx><iyy>0.0083333</iyy><izz>0.0083333</izz>
          <ixy>0</ixy><ixz>0</ixz><iyz>0</iyz>
        </inertia>
      </inertial>
      <visual name="v"><geometry><box><size>0.1 0.1 0.1</size></box></geometry></visual>
      <collision name="c"><geometry><box><size>0.1 0.1 0.1</size></box></geometry></collision>
    </link>

    <joint name="world_fix" type="fixed">
      <parent>world</parent>
      <child>base_link</child>
    </joint>

    <joint name="shoulder" type="revolute">
      <pose relative_to="base_link">0 0 0 0 0 0</pose>
      <parent>base_link</parent>
      <child>link1</child>
      <axis>
        <xyz>0 1 0</xyz>
        <limit>
          <lower>-1.5708</lower><upper>1.5708</upper>
          <effort>20</effort><velocity>3.0</velocity>
        </limit>
        <dynamics><damping>0.1</damping></dynamics>
      </axis>
    </joint>

    <link name="link1">
      <pose relative_to="shoulder"/>
      <inertial>
        <pose>0.2 0 0 0 0 0</pose>
        <mass>1.0</mass>
        <inertia>
          <ixx>0.00041667</ixx><iyy>0.01354167</iyy><izz>0.01354167</izz>
          <ixy>0</ixy><ixz>0</ixz><iyz>0</iyz>
        </inertia>
      </inertial>
      <visual name="v">
        <pose>0.2 0 0 0 0 0</pose>
        <geometry><box><size>0.4 0.05 0.05</size></box></geometry>
      </visual>
      <collision name="c">
        <pose>0.2 0 0 0 0 0</pose>
        <geometry><box><size>0.4 0.05 0.05</size></box></geometry>
      </collision>
    </link>

    <joint name="elbow" type="revolute">
      <pose relative_to="link1">0.4 0 0 0 0 0</pose>
      <parent>link1</parent>
      <child>link2</child>
      <axis>
        <xyz>0 1 0</xyz>
        <limit>
          <lower>-2.0944</lower><upper>2.0944</upper>
          <effort>10</effort><velocity>3.0</velocity>
        </limit>
        <dynamics><damping>0.1</damping></dynamics>
      </axis>
    </joint>

    <link name="link2">
      <pose relative_to="elbow"/>
      <inertial>
        <pose>0.15 0 0 0 0 0</pose>
        <mass>0.5</mass>
        <inertia>
          <ixx>0.00013333</ixx><iyy>0.00381667</iyy><izz>0.00381667</izz>
          <ixy>0</ixy><ixz>0</ixz><iyz>0</iyz>
        </inertia>
      </inertial>
      <visual name="v">
        <pose>0.15 0 0 0 0 0</pose>
        <geometry><box><size>0.3 0.04 0.04</size></box></geometry>
      </visual>
      <collision name="c">
        <pose>0.15 0 0 0 0 0</pose>
        <geometry><box><size>0.3 0.04 0.04</size></box></geometry>
      </collision>
    </link>

    <frame name="tool" attached_to="link2">
      <pose>0.3 0 0 0 0 0</pose>
    </frame>

    <plugin filename="gz-sim-joint-state-publisher-system"
            name="gz::sim::systems::JointStatePublisher"/>
  </model>
</sdf>
```

The `world_fix` joint anchors the base to the world. Plugin filenames follow Gazebo's naming scheme and change between releases.

#### Physics and Surface Properties

SDF carries parameters that URDF lacks:

```xml
<collision name="foot_collision">
  <geometry><sphere><radius>0.03</radius></sphere></geometry>
  <surface>
    <friction>
      <ode><mu>1.0</mu><mu2>1.0</mu2></ode>
    </friction>
    <contact><ode><kp>1e6</kp><kd>100</kd></ode></contact>
  </surface>
</collision>
```

Which physics engine honors which parameters depends on the engine plugin (DART, Bullet, and others). Behavior may vary by Gazebo release and engine.

#### Conversion and Tooling

- `gz sdf -k model.sdf` checks validity.
- `gz sdf -p model.urdf` prints the SDF converted from a URDF. The converter lumps fixed-joint children into parent links unless told otherwise (for example via `<gazebo>` extension flags that preserve fixed joints).
- Gazebo Classic reached end of life in January 2025. New work targets Gz Sim, whose SDF versions are newer and whose plugin APIs differ.

### MJCF

#### Structure

An MJCF file has a root `<mujoco>` element. Common top-level sections:

| Section | Purpose |
| --- | --- |
| `<compiler>` | Parsing options: `angle`, `meshdir`, `autolimits`, `inertiafromgeom`, `balanceinertia`, `fusestatic`, `discardvisual`, `eulerseq` |
| `<option>` | Simulation options: `timestep`, `gravity`, `integrator`, solver settings, flags |
| `<default>` | Hierarchical default classes applied to elements, selected via `class` or `childclass` |
| `<asset>` | Meshes, textures, materials, height fields |
| `<worldbody>` | The body tree, with geoms, sites, joints, cameras, and lights |
| `<contact>` | Explicit contact pairs and exclusions |
| `<equality>` | Constraints: `connect`, `weld`, `joint`, `tendon` |
| `<tendon>` | Fixed and spatial tendons |
| `<actuator>` | `motor`, `position`, `velocity`, `intvelocity`, `damper`, `cylinder`, `muscle`, `general` |
| `<sensor>` | Sensors on joints, sites, bodies, and so on |
| `<keyframe>` | Named state snapshots |

#### Bodies, Joints, and Geoms

MJCF nests bodies hierarchically. A child body is placed relative to its parent via `pos` and an orientation (`quat`, `euler`, `axisangle`, `xyaxes`, or `zaxis`). **Joints are children of the body they move**, which is the reverse of URDF's parent/child joint element. A body with no joint is welded to its parent. Joint types are `free` (6 DoF, 7 position coordinates and 6 velocity coordinates), `ball` (3 DoF, 4 position coordinates), `slide`, and `hinge`.

**Geoms** are collision and visual primitives: `plane`, `hfield`, `sphere`, `capsule`, `ellipsoid`, `cylinder`, `box`, `mesh`, and `sdf`. **Sites** are massless reference points, used for sensors and actuator attachment.

If a body has no explicit `<inertial>`, the compiler derives mass and inertia from its geoms using `mass` or `density` (default density 1000 kg/m³). Mesh geoms contribute through their volume. This is convenient, but it differs from formats where inertias are always explicit.

#### Contact Model

MuJoCo uses a soft, convex constraint-based contact model. Key per-geom parameters:

- `contype` and `conaffinity` are bitmasks. Two geoms may collide if `(contype1 & conaffinity2) || (contype2 & conaffinity1)` is nonzero. By default, geoms in the same body or in directly connected parent/child bodies are excluded.
- `friction` takes three coefficients (sliding, torsional, rolling).
- `condim` selects the contact dimensionality (1, 3, 4, or 6).
- `solref` (time constant, damping ratio) and `solimp` shape constraint softness.

#### Actuators

The `general` actuator produces a force:

$$F = g \cdot u + b_0 + b_1 \cdot \ell + b_2 \cdot \dot{\ell}$$

where $u$ is the control input, $\ell$ and $\dot{\ell}$ are actuator length and velocity (joint position and velocity for a joint transmission), $g$ is `gainprm[0]`, and $b_0, b_1, b_2$ are `biasprm`. The `position` shortcut expands to a PD law:

$$F = k_p\,(u - \ell) - k_v\,\dot{\ell}$$

A `motor` actuator is the special case $F = g \cdot u$, with `gear` scaling the transmission to joint torque.

Joint attributes such as `damping`, `frictionloss`, `stiffness`, and `armature` model passive dynamics. `armature` adds to the diagonal of the joint-space mass matrix and is the usual way to represent reflected rotor inertia $N^2 I_{\text{rotor}}$ for a geared actuator.

#### Example: Two-Link Arm

```xml
<mujoco model="arm2">
  <compiler angle="degree" autolimits="true"/>
  <option gravity="0 0 -9.81" timestep="0.002" integrator="implicitfast"/>

  <default>
    <joint damping="0.1"/>
    <geom rgba="0.7 0.7 0.85 1"/>
  </default>

  <worldbody>
    <geom name="floor" type="plane" size="2 2 0.1"/>
    <body name="base_link" pos="0 0 1">
      <geom type="box" size="0.05 0.05 0.05" mass="5"/>
      <body name="link1">
        <joint name="shoulder" type="hinge" axis="0 1 0" range="-90 90"/>
        <geom type="box" size="0.2 0.025 0.025" pos="0.2 0 0" mass="1.0"/>
        <body name="link2" pos="0.4 0 0">
          <joint name="elbow" type="hinge" axis="0 1 0" range="-120 120"/>
          <geom type="box" size="0.15 0.02 0.02" pos="0.15 0 0" mass="0.5"/>
          <site name="tool" pos="0.3 0 0" size="0.01"/>
        </body>
      </body>
    </body>
  </worldbody>

  <actuator>
    <motor name="shoulder_motor" joint="shoulder" gear="1" ctrlrange="-20 20"/>
    <motor name="elbow_motor" joint="elbow" gear="1" ctrlrange="-10 10"/>
  </actuator>

  <sensor>
    <jointpos name="shoulder_q" joint="shoulder"/>
    <jointvel name="shoulder_qd" joint="shoulder"/>
    <framepos name="tool_pos" objtype="site" objname="tool"/>
  </sensor>
</mujoco>
```

Box geoms use half-extents for `size`, so `0.2 0.025 0.025` yields the 0.4 × 0.05 × 0.05 m link from the URDF. Because the geoms are boxes with the specified masses, the compiler computes the same inertias that the URDF specifies explicitly.

A position-controlled alternative replaces the motors with PD actuators:

```xml
<actuator>
  <position name="shoulder_pos" joint="shoulder" kp="60" kv="6"/>
  <position name="elbow_pos" joint="elbow" kp="30" kv="3"/>
</actuator>
```

Controls for `position` actuators are in the actuator's own units, which for hinge joints are radians internally. Check the `compiler angle` interaction in the MuJoCo documentation for your version.

#### Python Usage

```python
import mujoco
import numpy as np

model = mujoco.MjModel.from_xml_path("arm2.xml")
data = mujoco.MjData(model)

data.ctrl[:] = [0.0, 0.0]
for _ in range(500):
    mujoco.mj_step(model, data)

site_id = model.site("tool").id
print("qpos:", data.qpos)
print("tool position:", data.site_xpos[site_id])
```

**Output** (representative; values depend on model parameters and MuJoCo version)

```text
qpos: [-0.9  -0.1]
tool position: [0.28  0.0  0.71]
```

#### Programmatic Model Editing

Recent MuJoCo releases provide `mujoco.MjSpec` for building and editing models programmatically, plus `<attach>` and `<replicate>` for composing models. Both are version-dependent, so confirm availability against your installed version.

#### Importing URDF

MuJoCo's compiler can load a URDF directly. Because URDF has no place for MuJoCo-specific settings, the URDF can include a `<mujoco><compiler .../></mujoco>` extension element to set options such as `meshdir`, `balanceinertia`, and `discardvisual`. Typical gaps after import:

- No actuators, sensors, or friction parameters.
- Meshes are used as convex hulls for collision.
- Fixed-joint children may be merged unless `fusestatic` is disabled.

A common workflow is to load the URDF once, save the compiled MJCF with `mujoco.mj_saveLastXML`, and then add actuators, contact parameters, and sensors by hand.

**MuJoCo Menagerie** is a curated collection of tuned MJCF robot models and is a useful reference for idiomatic parameterization.

### USD

#### Core Model

USD is a scene description framework rather than a robot-specific format. Understanding its data model is a prerequisite for robot work:

- **Stage:** The composed, in-memory scene produced from one or more layers.
- **Layer:** A file or in-memory container of opinions about prims (`.usda` text, `.usdc` binary crate, `.usdz` zero-compression package).
- **Prim:** A node in the namespace hierarchy (for example `/World/Arm/link1`). Prims have a type (such as `Xform`, `Mesh`, `Cube`) and may have applied API schemas.
- **Attribute and relationship:** Prims hold typed attributes and relationships (path pointers to other prims).
- **Schemas:** Typed schemas define what a prim *is* (IsA schemas such as `UsdGeomXform`). API schemas add capabilities to a prim (applied schemas such as `UsdPhysicsRigidBodyAPI`).
- **Composition arcs:** Layers combine through arcs, resolved in strength order **LIVRPS**: Local, Inherits, VariantSets, References, Payloads, Specializes. A stronger opinion overrides a weaker one for the same attribute.

For robot assets, composition is the central advantage: a base robot layer can be referenced into a scene, and separate layers can override physics parameters, sensors, materials, or variants without editing the original.

#### UsdPhysics

Physics is expressed through the UsdPhysics schema family (part of core OpenUSD), with engine-specific extensions such as NVIDIA's PhysX schemas.

| Concept | Schema / attribute |
| --- | --- |
| World physics | `UsdPhysicsScene` (`physics:gravityDirection`, `physics:gravityMagnitude`) |
| Dynamic body | `PhysicsRigidBodyAPI` (`physics:rigidBodyEnabled`, `physics:kinematicEnabled`, velocities) |
| Mass properties | `PhysicsMassAPI` (`physics:mass`, `physics:density`, `physics:centerOfMass`, `physics:diagonalInertia`, `physics:principalAxes`) |
| Collision | `PhysicsCollisionAPI`, `PhysicsMeshCollisionAPI` (`physics:approximation`: `convexHull`, `convexDecomposition`, `meshSimplification`, and others) |
| Material | `PhysicsMaterialAPI` (static and dynamic friction, restitution, density) |
| Joints | `PhysicsRevoluteJoint`, `PhysicsPrismaticJoint`, `PhysicsSphericalJoint`, `PhysicsFixedJoint`, `PhysicsDistanceJoint`, and generic `PhysicsJoint` for 6-DoF-style limits |
| Joint actuation | `PhysicsDriveAPI` (multiple-apply, instance name such as `angular`): `type`, `stiffness`, `damping`, `maxForce`, `targetPosition`, `targetVelocity` |
| Articulation | `PhysicsArticulationRootAPI`, marking the root of a reduced-coordinate articulation |

Joints use relationships `physics:body0` and `physics:body1`, plus local frames `physics:localPos0/localRot0` (in body0's frame) and `physics:localPos1/localRot1` (in body1's frame). An omitted body means the world. The joint axis is expressed in the joint's local frame. Revolute limits are in **degrees**.

A drive implements a PD law, clipped by `maxForce`:

$$\tau = k_p\,(q_{\text{target}} - q) + k_d\,(\dot{q}_{\text{target}} - \dot{q})$$

UsdPhysics angular quantities use degrees, and angular drive gains are therefore expressed per degree. Simulators that work internally in radians rescale them, so check your backend's documentation before copying gains between formats.

#### Transform Conventions

USD transforms are authored as ordered **xform ops** (`xformOp:translate`, `xformOp:orient`, `xformOp:rotateXYZ`, `xformOp:scale`) listed in `xformOpOrder`. USD uses row-vector matrix conventions, so op composition order can surprise engineers used to column-vector math. `Gf.Quatf` takes the real part first. Rotation ops such as `rotateXYZ` use degrees.

#### Example: Building the Two-Link Arm with `pxr`

```python
from pxr import Usd, UsdGeom, UsdPhysics, Gf, Sdf

stage = Usd.Stage.CreateNew("arm2.usda")
UsdGeom.SetStageUpAxis(stage, UsdGeom.Tokens.z)
UsdGeom.SetStageMetersPerUnit(stage, 1.0)
UsdPhysics.SetStageKilogramsPerUnit(stage, 1.0)

world = UsdGeom.Xform.Define(stage, "/World")
stage.SetDefaultPrim(world.GetPrim())

scene = UsdPhysics.Scene.Define(stage, "/World/PhysicsScene")
scene.CreateGravityDirectionAttr(Gf.Vec3f(0.0, 0.0, -1.0))
scene.CreateGravityMagnitudeAttr(9.81)


def add_link(path, translate, size, geom_offset, mass, com, inertia):
    xf = UsdGeom.Xform.Define(stage, path)
    xf.AddTranslateOp().Set(Gf.Vec3d(*translate))
    prim = xf.GetPrim()
    UsdPhysics.RigidBodyAPI.Apply(prim)
    mass_api = UsdPhysics.MassAPI.Apply(prim)
    mass_api.CreateMassAttr(mass)
    mass_api.CreateCenterOfMassAttr(Gf.Vec3f(*com))
    mass_api.CreateDiagonalInertiaAttr(Gf.Vec3f(*inertia))

    geom = UsdGeom.Cube.Define(stage, path + "/geom")
    geom.CreateSizeAttr(1.0)
    geom.AddTranslateOp().Set(Gf.Vec3d(*geom_offset))
    geom.AddScaleOp().Set(Gf.Vec3f(*size))
    UsdPhysics.CollisionAPI.Apply(geom.GetPrim())
    return prim


def add_revolute(path, parent, child, pos_in_parent, lo_deg, hi_deg,
                 kp, kd, max_force):
    j = UsdPhysics.RevoluteJoint.Define(stage, path)
    j.CreateBody0Rel().SetTargets([Sdf.Path(parent)])
    j.CreateBody1Rel().SetTargets([Sdf.Path(child)])
    j.CreateLocalPos0Attr(Gf.Vec3f(*pos_in_parent))
    j.CreateLocalRot0Attr(Gf.Quatf.GetIdentity())
    j.CreateLocalPos1Attr(Gf.Vec3f(0.0, 0.0, 0.0))
    j.CreateLocalRot1Attr(Gf.Quatf.GetIdentity())
    j.CreateAxisAttr("Y")
    j.CreateLowerLimitAttr(lo_deg)   # degrees
    j.CreateUpperLimitAttr(hi_deg)   # degrees
    drive = UsdPhysics.DriveAPI.Apply(j.GetPrim(), "angular")
    drive.CreateTypeAttr("force")
    drive.CreateStiffnessAttr(kp)
    drive.CreateDampingAttr(kd)
    drive.CreateMaxForceAttr(max_force)
    drive.CreateTargetPositionAttr(0.0)


base = add_link("/World/base_link", (0, 0, 1), (0.1, 0.1, 0.1), (0, 0, 0),
                5.0, (0, 0, 0), (0.0083333, 0.0083333, 0.0083333))
add_link("/World/link1", (0, 0, 1), (0.4, 0.05, 0.05), (0.2, 0, 0),
         1.0, (0.2, 0, 0), (0.00041667, 0.01354167, 0.01354167))
add_link("/World/link2", (0.4, 0, 1), (0.3, 0.04, 0.04), (0.15, 0, 0),
         0.5, (0.15, 0, 0), (0.00013333, 0.00381667, 0.00381667))

anchor = UsdPhysics.FixedJoint.Define(stage, "/World/world_fix")
anchor.CreateBody1Rel().SetTargets([Sdf.Path("/World/base_link")])
anchor.CreateLocalPos0Attr(Gf.Vec3f(0.0, 0.0, 1.0))
anchor.CreateLocalRot0Attr(Gf.Quatf.GetIdentity())
anchor.CreateLocalPos1Attr(Gf.Vec3f(0.0, 0.0, 0.0))
anchor.CreateLocalRot1Attr(Gf.Quatf.GetIdentity())

UsdPhysics.ArticulationRootAPI.Apply(base)

add_revolute("/World/shoulder", "/World/base_link", "/World/link1",
             (0, 0, 0), -90.0, 90.0, 1000.0, 50.0, 20.0)
add_revolute("/World/elbow", "/World/link1", "/World/link2",
             (0.4, 0, 0), -120.0, 120.0, 500.0, 25.0, 10.0)

stage.GetRootLayer().Save()
```

The placement of `ArticulationRootAPI` and the handling of a fixed base differ between physics backends, so follow the documentation of the engine you target. The drive gains are illustrative and use the per-degree UsdPhysics convention.

**Output** (excerpt of `arm2.usda`, formatting approximate)

```usda
def PhysicsRevoluteJoint "shoulder" (
    prepend apiSchemas = ["PhysicsDriveAPI:angular"]
)
{
    token physics:axis = "Y"
    rel physics:body0 = </World/base_link>
    rel physics:body1 = </World/link1>
    float physics:lowerLimit = -90
    float physics:upperLimit = 90
    point3f physics:localPos0 = (0, 0, 0)
    quatf physics:localRot0 = (1, 0, 0, 0)
    point3f physics:localPos1 = (0, 0, 0)
    quatf physics:localRot1 = (1, 0, 0, 0)
    float drive:angular:physics:stiffness = 1000
    float drive:angular:physics:damping = 50
    float drive:angular:physics:maxForce = 20
    float drive:angular:physics:targetPosition = 0
}
```

#### Layered Robot Assets

A common asset structure keeps geometry, physics, and sensors in separate layers:

| Layer | Contents |
| --- | --- |
| Base | Meshes, materials, link hierarchy |
| Physics | Rigid-body, collision, mass, joint, and drive schemas |
| Sensor | Cameras, lidar prims, IMU prims |
| Scene override | Per-experiment overrides (gains, masses, friction) |

Because overrides are non-destructive, domain randomization and variant testing can be expressed as layers or variant sets rather than edited copies.

#### Isaac Sim and Isaac Lab

NVIDIA Isaac Sim reads USD natively and provides importers for URDF and MJCF that generate a USD asset (links as prims, joints as UsdPhysics joints with PhysX drive settings). Isaac Lab builds robot learning environments on those assets. Importer options (fixed-base flag, fixed-joint merging, collision approximations, default drive gains) significantly affect the result, and their names are version-dependent.

Newer physics-engine efforts (for example NVIDIA's Newton, developed with Google DeepMind and Disney Research) aim to bridge USD and MJCF-style workflows. [Unverified] Their exact supported schema coverage and file-format support are evolving and should be checked against current documentation.

#### Limitations

- UsdPhysics defines the data, but each engine interprets joints, drives, and contact parameters in its own way. A USD robot is not guaranteed to behave identically across backends.
- Angular and linear unit conventions are mixed (degrees for angular limits and drives, stage units for linear quantities).
- No built-in guarantee of a tree topology. Articulation-versus-maximal-coordinate handling is backend-specific.

### Comparative Analysis

| Capability | URDF | SDF | MJCF | USD |
| --- | --- | --- | --- | --- |
| Describes worlds/scenes | No | Yes | Partially (worldbody, assets) | Yes (native) |
| Sensors | No (extension tags) | Yes (native) | Yes (sensor section, simulator-level) | Via schemas and prims (platform-specific) |
| Actuator models | No (`transmission`, `ros2_control`) | Via plugins | Yes (rich, native) | Drives (PD); other models via engine schemas |
| Contact and friction parameters | Not in standard | Yes (`surface`) | Yes (`friction`, `solref`, `solimp`, `condim`) | `PhysicsMaterialAPI` plus engine schemas |
| Closed loops | No | Yes | Via equality constraints | Via joints with exclusion flags |
| Tendons / deformables | No | Limited | Yes (tendons, flex bodies) | Engine-specific schemas |
| Composition / overrides | Xacro (preprocessor) | `include`, nested models | `include`, `default`, `attach` (version-dependent) | Native (layers, references, variants) |
| Rendering fidelity | Basic meshes and materials | Moderate (PBR materials) | Basic | High (PBR, MDL, full DCC pipeline) |
| Typical strengths | ROS integration, ubiquity | Full Gazebo scenes with sensors | Fast, accurate contact-rich simulation, RL | Photorealism, digital twins, asset pipelines |
| Typical weaknesses | Underspecified, tree-only | Gazebo-centric | Less standardized for scenes, compiler inference | Heavy toolchain, backend-dependent physics |

**Selection guidance**

| Scenario | Natural primary format |
| --- | --- |
| ROS 2 control, MoveIt planning, TF publishing | URDF (+ SRDF, Xacro) |
| Multi-robot Gazebo simulation with sensors and worlds | SDF |
| Contact-rich manipulation or locomotion, large-scale RL, system identification | MJCF |
| Photorealistic synthetic data, factory digital twins, Omniverse workflows | USD |

### Conversion and Interoperability

#### Common Paths

| From → To | Typical tool | Notes |
| --- | --- | --- |
| Xacro → URDF | `xacro` | Standard preprocessing step |
| URDF → SDF | `gz sdf -p`, Gazebo spawners | Fixed joints may be lumped. Sensors and plugins must be added. |
| URDF → MJCF | MuJoCo compiler, then `mj_saveLastXML` | Add actuators, sensors, and contact tuning manually |
| URDF → USD | Isaac Sim URDF importer, Isaac Lab converter | Set fixed-base, drive gains, and collision options |
| MJCF → USD | Isaac Sim MJCF importer, other converters | Feature coverage varies. [Unverified] Verify support for tendons and equality constraints on your version. |
| SDF → URDF | No official lossless path | Lossy. Use only for kinematic/inertial export. |
| CAD → URDF | CAD exporters (for example SolidWorks add-ins, Onshape-based exporters) | Verify inertias and frames afterward |

#### What Gets Lost

Converting from a richer format to a poorer one drops information. Converting to a richer format forces defaults:

- URDF to anything: simulators fill in friction, damping, armature, and contact settings with defaults that may differ from your hardware.
- SDF to URDF: sensors, plugins, worlds, and closed loops disappear.
- MJCF to URDF: actuators, tendons, equality constraints, and contact settings disappear.
- To USD: joint limits and gains need unit conversion (radians to degrees), and collision approximations must be chosen.

#### Canonical Source Pipeline

```mermaid
flowchart LR
    CAD["CAD / parametric source"] --> XACRO["Xacro / generators"]
    XACRO --> URDF["URDF (kinematics + inertia)"]
    URDF --> LINT["Validate: check_urdf, inertia lint"]
    LINT --> SDF["SDF: sensors, worlds"]
    LINT --> MJCF["MJCF: actuators, contacts"]
    LINT --> USD["USD: scene, materials, physics schema"]
    SDF --> GZ["Gazebo Sim"]
    MJCF --> MJ["MuJoCo / MJX"]
    USD --> ISAAC["Isaac Sim / Isaac Lab"]
    GZ --> SYSID["System identification and sim-to-real comparison"]
    MJ --> SYSID
    ISAAC --> SYSID
    SYSID --> XACRO
```

Keeping one canonical parameter source, such as Xacro properties or a Python generator, avoids drift between formats. System identification results feed back as updated masses, damping, and friction values.

### Validation and Quality Assurance

#### Inertia Lint

```python
import numpy as np

def check_inertia(I, mass, tol=1e-9):
    """Check physical plausibility of a 3x3 COM inertia tensor."""
    I = np.asarray(I, dtype=float)
    problems = []
    if mass <= 0:
        problems.append("mass must be positive")
    if not np.allclose(I, I.T, atol=tol):
        problems.append("tensor is not symmetric")
    w = np.linalg.eigvalsh(I)  # ascending principal moments
    if np.any(w <= 0):
        problems.append(f"not positive definite: {w}")
    elif w[0] + w[1] < w[2] - tol:
        problems.append(f"violates triangle inequality: {w}")
    return problems

I_link1 = np.diag([0.00041667, 0.01354167, 0.01354167])
print(check_inertia(I_link1, 1.0) or "OK")
```

**Output**

```text
OK
```

#### Cross-Format Forward Kinematics Test

A cheap, powerful regression test loads the same robot through two parsers and compares end-effector poses at random joint configurations. This example uses Pinocchio for URDF and MuJoCo for MJCF:

```python
import numpy as np
import pinocchio as pin
import mujoco

urdf_model = pin.buildModelFromUrdf("arm2.urdf")
urdf_data = urdf_model.createData()
tool_fid = urdf_model.getFrameId("tool")

mj_model = mujoco.MjModel.from_xml_path("arm2.xml")
mj_data = mujoco.MjData(mj_model)
site_id = mj_model.site("tool").id

rng = np.random.default_rng(0)
for _ in range(100):
    q = np.array([rng.uniform(-1.5, 1.5), rng.uniform(-2.0, 2.0)])

    pin.forwardKinematics(urdf_model, urdf_data, q)
    pin.updateFramePlacements(urdf_model, urdf_data)
    p_urdf = urdf_data.oMf[tool_fid].translation

    mj_data.qpos[:] = q
    mujoco.mj_kinematics(mj_model, mj_data)
    p_mj = mj_data.site_xpos[site_id] - mj_data.xpos[mj_model.body("base_link").id]

    assert np.allclose(p_urdf, p_mj, atol=1e-6), (q, p_urdf, p_mj)
print("FK agrees across URDF and MJCF")
```

The MJCF base sits at a world height of 1.0 m, so the test subtracts the base body position to compare in the base frame. The same approach applies to SDF (via Gazebo or `sdformat` bindings) and USD (via physics-engine queries).

#### Validation Checklist

| Check | Tool / method |
| --- | --- |
| Structural validity | `check_urdf`, `gz sdf -k`, MuJoCo compile (load without error), USD `usdchecker` |
| Inertial plausibility | Inertia lint (positive definite, triangle inequality), compare against CAD mass properties |
| Frame correctness | Visualize frames (RViz, Gazebo, MuJoCo viewer, Omniverse viewport), run FK comparison tests |
| Joint limits and axes | Sweep each joint through its limits, confirm direction and range |
| Collision geometry | Check mesh simplification, convex decomposition, and self-collision pairs |
| Units | Confirm mesh scale (mm vs m), stage `metersPerUnit`, `angle` settings |
| Dynamics sanity | Drop test, free-swing pendulum period, step response compared against hardware |
| Version control | Pin simulator, SDFormat, and USD versions in CI. Behavior may vary across versions. |

### Common Pitfalls

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Robot explodes or jitters on spawn | Invalid or tiny inertias, mass ratios that are too extreme, self-collision between adjacent links | Lint inertias, add armature, exclude adjacent collision pairs, increase solver iterations or reduce timestep |
| Robot appears 100× too large or small | Mesh authored in mm, or USD `metersPerUnit` left at fallback | Set mesh `scale`, set stage units explicitly |
| Joints rotate the wrong way | Axis defined in the wrong frame, or quaternion/Euler convention mismatch | Visualize axes, review `rpy` vs MJCF `eulerseq` |
| Joint limits wildly wrong in MuJoCo or USD | Radians vs degrees confusion | Check `compiler angle` and UsdPhysics degree units |
| Robot falls through floor | Missing collision geometry, `contype`/`conaffinity` mismatch, or collisions disabled | Inspect collision groups and masks |
| Arm sags or oscillates versus hardware | Actuator model mismatch (ideal torque vs PD with limits), missing joint friction or armature | Identify gains and damping on hardware, model them explicitly |
| Fixed-joint children disappear after import | Importer merged fixed links | Disable fixed-joint merging, or keep frames as sites/frames |
| Mesh collisions slow or unstable | High-poly collision meshes | Use primitives or convex decomposition |
| ROS TF tree breaks | Multiple roots or disconnected links in URDF | Ensure a single root and all links are connected |

### Digital Twin Considerations

A digital twin needs more than geometry. Model fidelity can be thought of in tiers:

1. **Kinematic twin:** Correct link frames, joint axes, and limits. URDF is enough.
2. **Dynamic twin:** Accurate masses, inertias, friction, damping, armature, and actuator models, usually refined by system identification against hardware logs.
3. **Sensor twin:** Sensor placement, noise, latency, and update rates (SDF sensors, USD sensor prims, or simulator-specific configuration).
4. **Environment twin:** The scene, materials, lighting, and surrounding equipment. USD and SDF worlds are strongest here.

Engineering practices that keep the twin trustworthy:

- Keep parameters that change with hardware revisions (masses, offsets, gains) in a single source and regenerate every format from it.
- Record the origin of each parameter (CAD, measured, identified) alongside the model, for example in comments or a sidecar metadata file.
- Keep domain-randomization ranges separate from the nominal model, for example as USD override layers or MJCF default classes, so the nominal twin stays clean.
- Compare simulated and real trajectories under identical commands and treat the discrepancy as a tracked metric.

### Conclusion

URDF, SDF, MJCF, and USD overlap but are not interchangeable. URDF is the minimal ROS-centric kinematic and inertial description. SDF extends the idea to complete simulation worlds with sensors and explicit frame semantics. MJCF packs rich physics modeling into a compact, compiler-assisted format. USD provides a composable, high-fidelity scene description that suits digital twins and asset pipelines. Robust engineering practice means choosing a canonical source, generating the others from it, validating inertias and frames automatically, and testing across formats with round-trip kinematic comparisons. Version-specific behavior, importer defaults, and engine interpretations vary, so pin versions and verify against current documentation.

**Related Topics**

- SRDF and MoveIt semantic configuration
- Xacro advanced patterns (conditionals, includes, parameter files)
- Collision geometry preparation (convex decomposition with V-HACD or CoACD, mesh simplification)
- System identification for mass, friction, and actuator parameters
- Domain randomization and sim-to-real transfer
- Physics engines compared (DART, Bullet, PhysX, MuJoCo, Drake)
- Sensor simulation (camera, lidar, IMU noise models)
- Articulated-body dynamics algorithms (RNEA, ABA, CRBA)
- OpenUSD composition (LIVRPS, variants, payloads) for robot asset libraries
- Gazebo Fuel and model repositories
- MuJoCo MJX and GPU-accelerated simulation
- Isaac Lab environment design and asset conversion
- CI pipelines for robot model validation
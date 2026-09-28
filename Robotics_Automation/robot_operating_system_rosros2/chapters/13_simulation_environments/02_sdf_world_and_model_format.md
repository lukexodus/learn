## SDF World and Model Format


### Overview

**SDFormat** (Simulation Description Format, `.sdf`) is the XML-based markup language used by Gazebo Sim to describe worlds, models, and their physical, visual, and sensory properties. It is a declarative format: an `.sdf` file specifies the static initial state and structure of a simulation — links, joints, geometry, inertial properties, plugins — which the `SdfEntityCreator` parses into the live ECS entity/component graph at load time. SDF is distinct from URDF (used natively by ROS2's `robot_state_publisher`), though URDF files are commonly converted to SDF internally when spawned into Gazebo Sim.

### Top-Level Document Structure

Every SDF file is wrapped in a versioned root element:

```xml
<?xml version="1.0" ?>
<sdf version="1.9">
  <world name="default">
    <!-- world contents: lights, physics, models, plugins -->
  </world>
</sdf>
```

A single `.sdf` file may contain one `<world>`, one standalone `<model>` (for a reusable model file, e.g. `model.sdf` paired with `model.config`), or multiple `<model>` elements nested inside a `<world>`.

**Key Points**

- The `version` attribute on `<sdf>` determines which element schema is applied by the parser; mismatched versions across included models can cause silent default-value substitution for renamed or restructured tags.
- A `<world>` is not itself a `<model>` — it is the container establishing global simulation settings (physics engine, gravity, ambient light, scene) under which models are instantiated.

### World-Level Elements

```xml
<world name="default">
  <physics name="1ms" type="ode">
    <max_step_size>0.001</max_step_size>
    <real_time_factor>1.0</real_time_factor>
  </physics>

  <gravity>0 0 -9.8</gravity>

  <light type="directional" name="sun">
    <cast_shadows>true</cast_shadows>
    <pose>0 0 10 0 0 0</pose>
    <diffuse>0.8 0.8 0.8 1</diffuse>
    <direction>-0.5 0.1 -0.9</direction>
  </light>

  <include>
    <uri>model://ground_plane</uri>
  </include>

  <model name="my_robot">
    <!-- model definition -->
  </model>
</world>
```

**Key Points**

- `<physics>` selects the physics engine (`ode`, `bullet`, `dartsim`, `tpe`) and step parameters. `max_step_size` directly trades off simulation accuracy against real-time performance — smaller steps improve numerical stability at the cost of throughput.
- `<include><uri>model://name</uri></include>` pulls in a model by name from configured resource paths (local model database or Gazebo Fuel), avoiding duplication of common assets like a ground plane.

### Model Structure: Links, Joints, and Kinematic Trees

A model is composed of **links** (rigid bodies) connected by **joints** (kinematic/dynamic constraints):

```xml
<model name="simple_arm">
  <link name="base_link">
    <inertial>
      <mass>1.0</mass>
      <inertia>
        <ixx>0.1</ixx><iyy>0.1</iyy><izz>0.1</izz>
        <ixy>0</ixy><ixz>0</ixz><iyz>0</iyz>
      </inertia>
    </inertial>
    <collision name="base_collision">
      <geometry>
        <box><size>0.2 0.2 0.1</size></box>
      </geometry>
    </collision>
    <visual name="base_visual">
      <geometry>
        <box><size>0.2 0.2 0.1</size></box>
      </geometry>
      <material>
        <ambient>0.3 0.3 0.3 1</ambient>
      </material>
    </visual>
  </link>

  <link name="arm_link">
    <pose>0 0 0.15 0 0 0</pose>
    <inertial>
      <mass>0.5</mass>
      <inertia>
        <ixx>0.01</ixx><iyy>0.01</iyy><izz>0.01</izz>
        <ixy>0</ixy><ixz>0</ixz><iyz>0</iyz>
      </inertia>
    </inertial>
    <collision name="arm_collision">
      <geometry><cylinder><radius>0.02</radius><length>0.3</length></cylinder></geometry>
    </collision>
    <visual name="arm_visual">
      <geometry><cylinder><radius>0.02</radius><length>0.3</length></cylinder></geometry>
    </visual>
  </link>

  <joint name="shoulder_joint" type="revolute">
    <parent>base_link</parent>
    <child>arm_link</child>
    <axis>
      <xyz>0 0 1</xyz>
      <limit>
        <lower>-1.57</lower>
        <upper>1.57</upper>
        <effort>10.0</effort>
        <velocity>1.0</velocity>
      </limit>
    </axis>
  </joint>
</model>
```

**Key Points**

- Every dynamic link requires an `<inertial>` block with a plausible mass and inertia tensor; omitting it or leaving mass at zero commonly causes unstable or non-physical behavior once the physics engine begins stepping the model.
- `<collision>` and `<visual>` are independent geometries under the same link — using a simplified collision mesh (box/cylinder primitives) while keeping a detailed visual mesh is standard practice for physics performance.
- Joint `type` determines degrees of freedom: `revolute` (1 rotational DOF with limits), `continuous` (unlimited rotation), `prismatic` (1 translational DOF), `fixed` (0 DOF, rigid attachment), `universal` and `ball` (2 and 3 rotational DOF respectively).

### Joint Types Reference

| Type | DOF | Common Use |
| --- | --- | --- |
| `fixed` | 0 | Rigidly attaching a sensor or accessory to a link |
| `revolute` | 1 rotational, bounded | Robot arm joints, wheel steering |
| `continuous` | 1 rotational, unbounded | Drive wheels |
| `prismatic` | 1 translational | Linear actuators, sliding rails |
| `ball` | 3 rotational | Spherical joints |
| `universal` | 2 rotational | Constant-velocity-style linkages |

### Sensors and Plugins

Sensors and behavior-injecting plugins attach to links or models via `<sensor>` and `<plugin>` elements, which the ECS parses into corresponding entities with sensor/system-configuration components:

```xml
<link name="camera_link">
  <sensor name="camera" type="camera">
    <camera>
      <horizontal_fov>1.047</horizontal_fov>
      <image>
        <width>640</width>
        <height>480</height>
      </image>
      <clip>
        <near>0.1</near>
        <far>100</far>
      </clip>
    </camera>
    <always_on>true</always_on>
    <update_rate>30</update_rate>
    <topic>camera/image</topic>
  </sensor>
</link>

<plugin filename="gz-sim-diff-drive-system"
        name="gz::sim::systems::DiffDrive">
  <left_joint>left_wheel_joint</left_joint>
  <right_joint>right_wheel_joint</right_joint>
  <wheel_separation>0.4</wheel_separation>
  <wheel_radius>0.1</wheel_radius>
</plugin>
```

**Key Points**

- `<plugin filename="..." name="...">` is the mechanism by which an ECS system (see coverage of Gazebo Sim's system plugin lifecycle) is attached to a specific model or world entity — the `filename` identifies the shared library and `name` identifies the fully-qualified C++ class implementing the system interfaces.
- `<topic>` on a sensor overrides the default auto-generated Gazebo Transport topic name, which matters when bridging to ROS2 with `ros_gz_bridge` and expecting a specific, predictable topic string.
- `update_rate` on a sensor is independent of the physics step rate; a sensor's true achievable rate is bounded by the physics `max_step_size`, so requesting a sensor rate higher than the physics step rate does not produce more actual updates than the step rate allows.

### Reusable Models: `model.config` and Fuel

A standalone reusable model directory follows a conventional layout:

```mermaid
flowchart TD
    A["my_robot_model/"] --> B["model.config"]
    A --> C["model.sdf"]
    A --> D["meshes/"]
    A --> E["materials/"]
    B -->|declares| F["name, version, SDF file reference, author, description"]
```

`model.config` is metadata (name, version, author, referenced SDF file) that lets the model be discovered by name via `<include><uri>model://my_robot_model</uri></include>`, referenced from a local `GZ_SIM_RESOURCE_PATH` directory, or downloaded from Gazebo Fuel, an online model repository, by URI.

### Poses and Coordinate Frames in SDF

Every `<pose>` element specifies a 6-DOF offset as `x y z roll pitch yaw`, expressed relative to the parent frame (link pose relative to model origin, model pose relative to world origin, unless `relative_to` is explicitly specified):

```xml
<pose relative_to="base_link">0 0 0.2 0 0 1.5708</pose>
```

$$T = \begin{bmatrix} R(\text{roll}, \text{pitch}, \text{yaw}) & \mathbf{t} \\ 0 & 1 \end{bmatrix}$$

The `relative_to` attribute (SDF ≥1.7) allows a pose to be expressed relative to any named frame in the model rather than only the implicit parent, which is the SDF-native mechanism most directly analogous to the parent/child transform chaining performed at runtime by `tf2`.

### `<gazebo_ros>` Export Tags and Resource Paths

For packages built alongside ROS2, a `package.xml` `<export>` entry can register model and plugin search paths automatically:

```xml
<export>
  <gazebo_ros gazebo_model_path="${prefix}/../"/>
</export>
```

This appends to the `GZ_SIM_RESOURCE_PATH` and `GZ_SIM_SYSTEM_PLUGIN_PATH` environment variables, which Gazebo Sim consults when resolving `model://` URIs and `<plugin filename="...">` shared library lookups respectively, letting a model reference a package-relative resource by package name in its URI rather than requiring an absolute or manually-exported path.

### URDF vs. SDF

| Aspect | URDF | SDF |
| --- | --- | --- |
| Native consumer | ROS2 (`robot_state_publisher`, MoveIt) | Gazebo Sim |
| World description | Not supported (robot description only) | Full worlds: lights, physics, multiple models |
| Closed kinematic loops | Not supported | Supported |
| Plugin syntax | `<gazebo>` extension tags embedded in URDF | Native `<plugin>` elements |

`[Inference]` Because URDF has no native world or closed-loop-joint concept, most ROS2 + Gazebo Sim workflows author the robot description in URDF (often via `xacro`) for compatibility with `robot_state_publisher`, and rely on Gazebo Sim's internal URDF-to-SDF conversion at spawn time — meaning SDF-specific features (e.g., `relative_to` poses or multi-model worlds) still require direct `.world.sdf` authoring even in a predominantly URDF-based project.

**Key Points**

- SDF is the authoritative format for anything Gazebo Sim itself loads; URDF remains the authoritative format for anything ROS2's TF/robot-description ecosystem consumes, and translation between the two happens at specific integration boundaries (spawn time, `xacro` processing) rather than being a universal 1:1 mapping.

**Related Topics**

- Modern Gazebo Sim Architecture
- URDF and Xacro for Robot Description
- Writing Custom Gazebo Sim System Plugins
- Physics Engine Configuration (ODE, Bullet, DART, TPE)
- Spawning and Managing Models via `ros_gz_sim`
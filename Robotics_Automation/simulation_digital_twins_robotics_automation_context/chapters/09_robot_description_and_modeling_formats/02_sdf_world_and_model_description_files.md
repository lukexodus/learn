## SDF World and Model Description Files


### Overview

The Simulation Description Format (SDF) is an XML-based format, native to Gazebo, for describing complete simulation environments — not just a single robot's kinematics (URDF's scope), but the **world** (physics engine settings, lighting, ground plane, multiple models, their absolute poses) and each **model** within it, with richer native physics parameters than URDF supports. SDF is maintained by Open Robotics as `sdformat`, a versioned C++ specification and parsing library.

### Key Points

- SDF has two top-level organizing concepts distinct from URDF's single-robot scope: a `<world>` (an environment containing zero or more models, physics settings, lighting) and a `<model>` (a self-contained, reusable description of one physical entity — a robot, a table, a ground plane), where a world in SDFormat is an environment in which models can be instantiated and simulated by a physics engine. [sdformat](https://sdformat.org/tutorials/specification/spec_world/)
- Unlike URDF, SDF's `<model>` structure can represent **kinematic loops** and richer physics parameters (contact stiffness/damping, friction cone details) natively, since it was designed specifically as a simulator description format rather than a general-purpose robot-description interchange format.
- Models can be defined **inline** within a world file, or **included by reference** from separate reusable model files via the `<include>` tag — the latter is standard practice for anything reused across multiple worlds or duplicated multiple times within one world.
- SDF and URDF are related but distinct formats: many ROS-based robots are authored in URDF (or Xacro) and converted to SDF for Gazebo consumption, sometimes gaining Gazebo-specific tags (as discussed under URDF best practices) or losing/gaining fidelity in the conversion depending on which format-specific features are used.

### World Files

#### Purpose and Coordinate Frame

One of a world's most fundamental properties is that it contains the world coordinate frame, defined as the canonical inertial frame of reference for all dynamic bodies in the world; when a model is inserted into a world as a direct child of `<world>`, its pose is expressed relative to this frame. This is the top-level reference frame against which every model's absolute placement is defined — analogous to how a URDF's root link anchors that robot's own internal tree, but here anchoring potentially many independent models within a shared scene. [sdformat](https://sdformat.org/tutorials/specification/spec_world/)

```mermaid
flowchart TD
    A["World coordinate frame (canonical inertial reference)"] --> B["Model: ground_plane (pose relative to world)"]
    A --> C["Model: robot_arm (pose relative to world)"]
    A --> D["Model: table (pose relative to world)"]
    C --> E["Internal link/joint tree (robot's own kinematic structure)"]
    D --> F["Internal link tree (static or simple rigid structure)"]
```

#### Minimal World Structure

```xml
<?xml version="1.0" ?>
<sdf version="1.9">
  <world name="my_world">
    <physics name="default_physics" type="ode">
      <max_step_size>0.001</max_step_size>
      <real_time_factor>1.0</real_time_factor>
    </physics>
    <light name="sun" type="directional">
      <cast_shadows>true</cast_shadows>
      <direction>-0.5 0.1 -0.9</direction>
    </light>
    <model name="ground_plane">
      <static>true</static>
      <link name="link">
        <collision name="collision">
          <geometry><plane><normal>0 0 1</normal></plane></geometry>
        </collision>
        <visual name="visual">
          <geometry><plane><normal>0 0 1</normal><size>100 100</size></geometry>
        </visual>
      </link>
    </model>
  </world>
</sdf>
```

Key world-level elements:

- **`<physics>`**: names the physics engine backend (`ode`, `bullet`, `simbody`, `dartsim`) and its global parameters — step size, real-time factor target, solver iteration counts. This is the world-level analog of the solver-configuration concerns discussed throughout contact modeling (step size directly relates to the stability bounds discussed for penalty contact, mass-spring systems, and stiff constraint solving generally).
- **`<light>`**: scene lighting for rendering; not physically consulted by the dynamics solver, analogous to URDF's `<visual>` being rendering-only.
- **`<gravity>`**: world-level gravity vector, if non-default.
- **`<scene>`**: rendering-only environment settings (sky, ambient/background color, shadows).

#### Inline vs. Included Models

Models can be defined directly inside the `<world>` tag, which is the simplest approach requiring only a single file, but has drawbacks: if multiple instances of the same model at different poses are desired, the entire model text must be duplicated, and models defined in a world file cannot be reused in other worlds or SDF files. [sdformat](https://sdformat.org/tutorials/specification/spec_world/)

```xml
<world name="simple_world">
  <model name="box">
    <pose>0 0 1 0 0 0</pose>
    <link name="body">...</link>
  </model>
</world>
```

To mitigate these issues, SDFormat introduced the `<include>` tag inside `<world>`, allowing a model authored once in its own standalone file (with a `model.config` and `model.sdf`, the standard model-directory convention) to be referenced and instantiated multiple times at different poses: [sdformat](https://sdformat.org/tutorials/specification/spec_world/)

```xml
<world name="warehouse_world">
  <include>
    <uri>model://pallet</uri>
    <pose>1 0 0 0 0 0</pose>
    <name>pallet_1</name>
  </include>
  <include>
    <uri>model://pallet</uri>
    <pose>3 0 0 0 0 0</pose>
    <name>pallet_2</name>
  </include>
</world>
```

This mirrors the same reusability motivation as Xacro macros in URDF (discussed under URDF best practices), but at the level of whole reusable model files rather than XML macro expansion within a single description.

```mermaid
flowchart TD
    A["Reusable model directory: model.config + model.sdf"] --> B["include in world_1.sdf at pose A"]
    A --> C["include in world_1.sdf at pose B (second instance)"]
    A --> D["include in world_2.sdf (reused across worlds)"]
```

### Model Files

#### Structure

An SDF `<model>` bundles one or more links, joints connecting them, and model-level metadata, structurally similar to URDF's link/joint tree but with additional native elements:

```xml
<model name="simple_arm">
  <static>false</static>
  <link name="base_link">
    <inertial>
      <mass>2.0</mass>
      <inertia><ixx>0.02</ixx><iyy>0.02</iyy><izz>0.02</izz>
                <ixy>0</ixy><ixz>0</ixz><iyz>0</iyz></inertia>
    </inertial>
    <collision name="base_collision">
      <geometry><cylinder><radius>0.1</radius><length>0.2</length></cylinder></geometry>
    </collision>
    <visual name="base_visual">
      <geometry><cylinder><radius>0.1</radius><length>0.2</length></cylinder></geometry>
    </visual>
  </link>
  <link name="arm_link">
    ...
  </link>
  <joint name="shoulder" type="revolute">
    <parent>base_link</parent>
    <child>arm_link</child>
    <axis><xyz>0 0 1</xyz>
      <limit><lower>-1.57</lower><upper>1.57</upper></limit>
    </axis>
  </joint>
</model>
```

- **`<static>`**: a model-level flag (with no direct URDF equivalent) marking the entire model as immovable/non-dynamic — used for ground planes, fixed environment structures, or scenery, letting the physics engine skip dynamics integration for that model entirely rather than requiring an artificially high mass/inertia workaround.
- **`<collision>` and `<visual>`** mirror URDF's separation of rendering vs. physics geometry, with the same best practice (simplified collision geometry) applying identically.
- **`<surface>`** (nested within `<collision>`): SDF's native mechanism for specifying **contact physics parameters directly on the geometry** — friction coefficients, and contact stiffness/damping parameters (conceptually the same compliant-contact parameters discussed under soft contact modeling, expressed here as native SDF elements rather than requiring a Gazebo-specific extension tag as URDF would).

```xml
<collision name="base_collision">
  <geometry>...</geometry>
  <surface>
    <friction>
      <ode><mu>0.8</mu><mu2>0.8</mu2></ode>
    </friction>
    <contact>
      <ode><kp>1e6</kp><kd>100</kd></ode>
    </contact>
  </surface>
</collision>
```

This native `<surface>` support is a key practical distinction from URDF: URDF has no standard element for contact stiffness/friction and must rely on `<gazebo>` extension tags (as discussed under URDF best practices) to express the same information, whereas SDF expresses it as a first-class part of the collision element itself.

#### Kinematic Loops

Unlike URDF's strict single-parent tree constraint, SDF's joint model can express closed kinematic loops directly — a joint's `<parent>` and `<child>` reference link names by string rather than being constrained to a strict tree-traversal structure, allowing a model description where more than one joint ultimately connects back to the same link, representing parallel mechanisms (four-bar linkages, parallel manipulators) natively rather than requiring the workarounds discussed under URDF's structural limitations.

### Worlds vs. Models: Division of Responsibility

| Concern | Belongs In | Rationale |
| --- | --- | --- |
| Physics engine choice, step size, solver iterations | `<world>` | Global simulation-wide settings, not tied to any one entity |
| Lighting, sky, ambient scene properties | `<world>` | Rendering-only, scene-wide |
| Ground plane, static scenery | `<model>` (often `<static>true</static>`), included into a `<world>` | A specific physical entity, reusable across worlds |
| Robot kinematic/dynamic structure | `<model>` | Self-contained, reusable entity definition |
| Absolute placement of a specific model instance | `<world>`'s `<include><pose>` or inline `<model><pose>` | Placement is a world-specific concern even for a reusable model |
| Contact/friction parameters for a specific link's geometry | `<model>`'s `<collision><surface>` | Physical property of that specific geometry, not world-global |

### SDF vs. URDF Comparison

| Aspect | URDF | SDF |
| --- | --- | --- |
| Scope | Single robot's kinematic/dynamic description | Full simulation environment: world + multiple models |
| Kinematic loops | Not supported (strict tree) | Supported natively |
| Native contact/friction parameters | No (requires Gazebo extension tags) | Yes (`<surface>` element) |
| Multi-model scene composition | Not applicable (single robot scope) | Native (`<world>` containing multiple `<model>` via inline or `<include>`) |
| Ecosystem | ROS-native, wide tool support (MoveIt, ros2_control, RViz) | Gazebo-native; increasingly used as an interchange target from URDF |
| Macro/templating | Via separate Xacro layer | No native equivalent; relies on `<include>` reuse and, in some workflows, external templating |

### Practical Workflow: URDF-to-SDF

A common practical pattern in ROS+Gazebo pipelines is authoring the robot's core kinematic structure in URDF/Xacro (for ROS tool compatibility — MoveIt, ros2_control, TF) and converting or exporting to SDF specifically for Gazebo simulation, attaching Gazebo-specific `<gazebo>` extension tags (sensor plugins, contact surface parameters) to the URDF source so the conversion carries the necessary simulator-specific information through. [Inference] The precise fidelity and feature parity of this conversion (particularly around `<surface>`-equivalent parameters and any closed-loop mechanisms) depends on the specific Gazebo/sdformat version and conversion tooling in use, and should be validated against current documentation for the target version rather than assumed to be lossless.

### Related Topics

- URDF structure and best practices (comparison and conversion source format)
- Semantic Robot Description Format (SRDF) and Allowed Collision Matrix
- Soft contact and compliant contact models (native SDF `<surface>` stiffness/damping parameters)
- Gazebo physics engine configuration and plugin architecture
- MJCF and MuJoCo model authoring conventions
- Reusable model repositories and the `model.config`/`model.sdf` convention
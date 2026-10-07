## URDF and Robot Description Formats


### Conceptual Overview

A robot description format is a structured, machine-readable specification of a robot's physical and kinematic properties — its links (rigid bodies), joints (connections between links and their degrees of freedom), visual geometry, collision geometry, and inertial properties. URDF (Unified Robot Description Format) is the primary such format in the ROS/ROS 2 ecosystem, expressed as an XML document that downstream tools (visualizers, simulators, motion planners, controllers) parse to build a kinematic and dynamic model of the robot.

The description is not merely documentation — it is consumed programmatically by core ROS 2 infrastructure, most importantly `robot_state_publisher`, which uses the URDF's kinematic tree to compute and broadcast the transform (TF) tree relating every link's coordinate frame to every other link's, given the current joint states.

### URDF Structure

A URDF document is a tree of `<link>` elements connected by `<joint>` elements, rooted at a single base link.

**Links** describe a rigid body and typically contain three sub-elements:

- `<visual>` — geometry and material used for rendering (in RViz, simulators, etc.); this can be a simplified or highly detailed mesh purely for appearance.
- `<collision>` — geometry used for physics/collision computation; conventionally simplified relative to the visual mesh (primitive shapes or decimated meshes) for computational efficiency.
- `<inertial>` — mass, center of mass, and the 3x3 inertia tensor, required for any dynamics-aware consumer (physics simulation, dynamics-based controllers).

**Joints** describe the kinematic relationship between a parent link and a child link, and specify the joint type, which determines its degrees of freedom:

| Joint Type | Degrees of Freedom | Description |
| --- | --- | --- |
| `fixed` | 0 | Rigid connection, no relative motion |
| `revolute` | 1 (bounded rotation) | Rotates about an axis within specified limits |
| `continuous` | 1 (unbounded rotation) | Rotates about an axis without limits (e.g., a wheel) |
| `prismatic` | 1 (bounded translation) | Slides along an axis within specified limits |
| `floating` | 6 | Unconstrained translation and rotation |
| `planar` | 3 | Motion constrained to a plane |

Each non-fixed joint also carries limits (position, velocity, effort), dynamics parameters (damping, friction), and the origin transform describing the joint's position/orientation relative to its parent link's frame.

### Minimal URDF Example

```xml
<?xml version="1.0"?>
<robot name="simple_arm">

  <link name="base_link">
    <visual>
      <geometry><cylinder radius="0.1" length="0.05"/></geometry>
    </visual>
    <collision>
      <geometry><cylinder radius="0.1" length="0.05"/></geometry>
    </collision>
    <inertial>
      <mass value="1.0"/>
      <inertia ixx="0.01" ixy="0.0" ixz="0.0" iyy="0.01" iyz="0.0" izz="0.01"/>
    </inertial>
  </link>

  <link name="arm_link">
    <visual>
      <geometry><box size="0.05 0.05 0.3"/></geometry>
    </visual>
    <collision>
      <geometry><box size="0.05 0.05 0.3"/></geometry>
    </collision>
    <inertial>
      <mass value="0.5"/>
      <inertia ixx="0.005" ixy="0.0" ixz="0.0" iyy="0.005" iyz="0.0" izz="0.001"/>
    </inertial>
  </link>

  <joint name="base_to_arm" type="revolute">
    <parent link="base_link"/>
    <child link="arm_link"/>
    <origin xyz="0 0 0.025" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-1.57" upper="1.57" effort="10.0" velocity="1.0"/>
  </joint>

</robot>
```

### Kinematic Tree Diagram

```mermaid
flowchart TD
    A[base_link] -->|joint: base_to_arm, revolute| B[arm_link]
    B -->|joint: arm_to_forearm, revolute| C[forearm_link]
    C -->|joint: forearm_to_wrist, revolute| D[wrist_link]
    D -->|joint: wrist_to_gripper, fixed| E[gripper_link]
    E -->|joint: gripper_to_finger_l, prismatic| F[finger_left]
    E -->|joint: gripper_to_finger_r, prismatic| G[finger_right]
```

### XACRO: Macro-Based URDF Generation

Hand-writing raw URDF for robots with repeated structures (multiple identical fingers, symmetric legs) or many numeric parameters becomes unwieldy and error-prone. XACRO (XML Macros) is a preprocessing language that generates URDF from a more maintainable template containing macros, properties, and simple math expressions, and is nearly universal in real-world ROS 2 robot descriptions.

Typical XACRO usage patterns include:

- `<xacro:property>` for named constants (link lengths, masses) reused across the file.
- `<xacro:macro>` for parameterized, reusable link/joint blocks (e.g., a single "wheel" macro instantiated four times with different origin offsets).
- Arithmetic expressions inline in attribute values (e.g., computing an inertia tensor from a mass and dimensions formula rather than hardcoding it).
- File inclusion (`<xacro:include>`) to split a large robot description into logical files (e.g., separate files per sensor, per limb, or per gripper variant).

The XACRO file is processed at build or launch time into a flat URDF/XML string, which is what `robot_state_publisher` and other consumers actually receive — XACRO itself is never parsed directly by downstream tools.

### Beyond Kinematics: Simulation and Hardware Extensions

Raw URDF, as originally designed, only specifies kinematic and inertial properties adequate for visualization and simple TF computation. Two extension mechanisms exist for simulation-specific and hardware-specific metadata that URDF alone does not capture:

- **Gazebo-specific tags** (`<gazebo>` elements): Attach simulator plugins, contact/friction coefficients, sensor plugin configuration (camera, LiDAR, IMU simulation), and material/visual properties specific to the physics engine, embedded inline within the URDF/XACRO tree.
- **`ros2_control` tags** (`<ros2_control>` elements): Declare hardware interfaces (position/velocity/effort command and state interfaces per joint) that the `ros2_control` framework's controller manager uses to bind actual or simulated hardware to controllers, decoupling the control software stack from whether the underlying joint is real hardware or a simulated one.

### SDF as an Alternative/Complementary Format

SDF (Simulation Description Format), used natively by Gazebo, is a more expressive alternative to URDF that natively supports closed kinematic loops, multiple robots or non-robot models in a single file (e.g., full world descriptions), and more detailed physics/sensor specification without requiring simulator-specific extension tags bolted onto URDF.

**[Inference]** Because URDF's tree-only kinematic structure cannot natively represent closed-loop mechanisms (e.g., four-bar linkages, some parallel grippers) without workaround joints, projects involving such mechanisms typically either author natively in SDF or introduce approximating fixed/mimic joints in URDF to preserve tree structure while approximating the mechanical constraint.

### How URDF Is Consumed at Runtime

```mermaid
flowchart LR
    A[XACRO source files] -->|xacro processing| B[Flattened URDF / XML string]
    B --> C[robot_description parameter]
    C --> D[robot_state_publisher]
    C --> E[Gazebo / simulator]
    C --> F[MoveIt motion planning]
    C --> G[ros2_control controller_manager]

    D -->|joint_states + kinematic tree| H[TF tree broadcast]
    H --> I[RViz visualization]
    H --> F
    G -->|hardware_interface bindings| J[Real or simulated joint actuators]
```

The `robot_description` parameter — typically the flattened URDF string loaded once at launch — is the shared source of truth passed to every one of these consumers, which is why keeping a single canonical XACRO source (rather than divergent, hand-maintained URDF copies) is the standard practice for avoiding kinematic model drift between visualization, simulation, and planning.

### Common Pitfalls

1. **Missing or zero inertial values**: A link with no `<inertial>` block, or with a zero-mass/zero-inertia specification, causes physics simulators to treat it as massless, which frequently produces unstable or nonsensical simulation behavior even though visualization and TF still work fine.
2. **Collision geometry copied directly from visual meshes**: Using high-polygon visual meshes as collision geometry is a common performance mistake; collision geometry should generally be simplified (primitives or decimated convex hulls) since collision checking runs far more frequently than rendering.
3. **Joint axis/origin sign errors**: Incorrect joint axis direction or origin offset is a frequent source of a robot's TF tree or simulated motion not matching physical expectations, and is best debugged by visually inspecting the TF tree and coordinate frames in RViz.
4. **Divergent hand-maintained URDF copies**: Editing generated URDF output directly instead of the XACRO source reintroduces exactly the maintainability problem XACRO exists to solve.

**Related Topics / Next Steps:**

- ROS2 architecture and DDS communication (how robot_description is distributed as a parameter)
- Nodes, topics, services, and actions (robot_state_publisher's topic-based TF broadcasting)
- ros2_control framework: hardware interfaces and controller lifecycle
- TF2: coordinate frame transformation library and buffer/listener architecture
- Gazebo/SDF simulation integration and sensor plugin configuration
- MoveIt motion planning: consuming URDF for collision-aware planning
- Xacro macro authoring patterns for symmetric/repeated robot structures
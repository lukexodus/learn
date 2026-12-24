## Scene Description and Robot Description Languages: URDF, SDF, USD, MJCF


### Purpose and Role in Simulation Pipelines

Robot and scene description languages are declarative formats that encode the kinematic, dynamic, visual, and (in some cases) behavioral properties of robots and environments, separately from the simulation engine that consumes them. This separation allows a single robot model to be reused across multiple tools (motion planners, visualizers, physics simulators, and real hardware controllers) without redefining the robot's structure for each one.

All four formats addressed here (URDF, SDF, USD, MJCF) solve a similar core problem — describing rigid bodies, joints connecting them, and visual/collision geometry — but differ substantially in scope, extensibility, and the ecosystems that consume them.

### URDF (Unified Robot Description Format)

URDF is an XML-based format originating from the ROS (Robot Operating System) ecosystem, used to describe a single robot as a tree-structured kinematic chain.

**Core structural elements**:

- `<link>`: A rigid body, containing `<visual>` (rendering geometry and material), `<collision>` (simplified geometry for physics/collision checks), and `<inertial>` (mass, center of mass, inertia tensor) sub-elements.
- `<joint>`: A connection between exactly two links (a parent and a child), specifying joint type (`revolute`, `prismatic`, `continuous`, `fixed`, `floating`, `planar`), axis of motion, and motion limits (position, velocity, effort).

```xml
<robot name="simple_arm">
  <link name="base_link">
    <inertial>
      <mass value="1.0"/>
      <origin xyz="0 0 0"/>
      <inertia ixx="0.1" iyy="0.1" izz="0.1" ixy="0" ixz="0" iyz="0"/>
    </inertial>
    <visual>
      <geometry><cylinder radius="0.05" length="0.2"/></geometry>
    </visual>
    <collision>
      <geometry><cylinder radius="0.05" length="0.2"/></geometry>
    </collision>
  </link>

  <link name="upper_arm"/>

  <joint name="shoulder_joint" type="revolute">
    <parent link="base_link"/>
    <child link="upper_arm"/>
    <origin xyz="0 0 0.1" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="-1.57" upper="1.57" effort="10" velocity="1.0"/>
  </joint>
</robot>
```

**Key Points**

- URDF strictly enforces a tree topology: no closed kinematic loops (parallel linkages) are representable natively, since each link may have only one parent joint.
- URDF has no native concept of a full scene, terrain, lighting, or non-robot environment objects — it describes exactly one robot.
- Physics engine–specific parameters (friction coefficients, contact stiffness, actuator dynamics) are not part of the core specification and are typically supplied through simulator-specific extension tags (e.g., Gazebo's `<gazebo>` tags embedded within URDF files).
- The **Xacro** (XML Macro) preprocessor is commonly used alongside URDF to add macros, parameters, and conditional logic, since raw URDF has no native support for these and large robots produce highly repetitive XML otherwise.

### SDF (Simulation Description Format)

SDF is an XML-based format developed primarily for the Gazebo simulator, designed to describe complete simulation worlds rather than a single robot in isolation.

**Core structural elements**:

- `<world>`: The top-level container, holding one or more `<model>` elements, lighting, physics engine parameters, and global properties (gravity, atmosphere).
- `<model>`: A collection of `<link>` elements connected by `<joint>` elements — conceptually similar to URDF's link/joint structure, but permitting more general topologies.
- Explicit `<physics>` tags for solver type, step size, and iteration count, directly embedded in the format rather than bolted on as extensions.

**Key Points**

- SDF supports **closed kinematic loops** and multiple independent models within a single world file, addressing URDF's tree-only limitation.
- SDF natively includes environment description: terrain, static obstacles, lighting, and multiple robots coexisting in one file — a genuine "scene description," not just a "robot description."
- Because SDF and URDF address overlapping but non-identical concerns, ROS/Gazebo workflows commonly convert URDF to SDF at load time; Gazebo internally represents all models as SDF regardless of the input format.
- SDF versioning (e.g., SDF 1.x specification revisions) has changed element naming and structure over time, so cross-version compatibility should be verified against the target simulator's supported SDF version. [Unverified: exact version compatibility matrix depends on the specific Gazebo/Ignition release in use]

### MJCF (MuJoCo XML Configuration Format / MuJoCo Modeling Language)

MJCF is the native XML format for the MuJoCo physics engine, designed with an emphasis on efficient, analytically well-defined multi-body dynamics, particularly for contact-rich manipulation and locomotion tasks common in reinforcement learning research.

**Core structural elements**:

- `<mujoco>` root, containing `<worldbody>` for the kinematic/geometric tree, `<actuator>` for motor definitions, `<sensor>` for simulated sensor outputs, and `<asset>` for meshes/textures.
- Bodies are nested directly within `<body>` elements, forming the kinematic tree implicitly through XML nesting rather than explicit parent/child link references.

```xml
<mujoco>
  <worldbody>
    <body name="upper_arm" pos="0 0 0.1">
      <joint name="shoulder" type="hinge" axis="0 1 0" range="-90 90"/>
      <geom type="cylinder" size="0.05 0.1"/>
      <body name="forearm" pos="0 0 0.2">
        <joint name="elbow" type="hinge" axis="0 1 0" range="0 150"/>
        <geom type="cylinder" size="0.04 0.1"/>
      </body>
    </body>
  </worldbody>
  <actuator>
    <motor joint="shoulder" gear="50"/>
    <motor joint="elbow" gear="30"/>
  </actuator>
</mujoco>
```

**Key Points**

- MJCF's implicit tree-via-nesting structure is more concise than URDF/SDF's explicit parent/child joint references, but this same implicit structure makes MJCF files less directly interoperable with non-MuJoCo tools without conversion.
- MuJoCo's solver formulation (soft contact model, generalized coordinates) gives MJCF-described dynamics particular numerical characteristics distinct from SDF/URDF-driven engines like ODE, Bullet, or DART, meaning identical-looking models can behave differently across engines. [Inference: the extent of behavioral divergence is model- and contact-configuration-dependent]
- MJCF is widely used in reinforcement learning benchmarks (e.g., locomotion and dexterous manipulation tasks) due to MuJoCo's simulation speed and stable contact handling, which is directly relevant to sim-to-real robotics research.
- Conversion tools exist between URDF and MJCF (and are integrated into some robotics frameworks), but joint types, actuator dynamics, and default parameters frequently require manual reconciliation after conversion, since the underlying physics assumptions are not identical between engines. [Inference: reconciliation effort varies by model complexity]

### USD (Universal Scene Description)

USD is an open-source framework originally developed by Pixar for large-scale visual effects and animation pipelines, later adopted by NVIDIA (as the foundation of Omniverse) and increasingly by the robotics simulation community for high-fidelity, composable scene description.

**Core architectural concepts**:

- **Layers and composition**: USD scenes are built from multiple layers that can be non-destructively combined (referenced, layered, overridden) — a fundamentally different model from the single-file XML approach of URDF/SDF/MJCF. This allows separate teams to author geometry, materials, physics, and animation independently, composed together at load time.
- **Prims (Primitives)**: The basic scene graph node type, forming a hierarchical namespace. Prims can represent geometry, transforms, materials, lights, or (via schema extension) physics properties.
- **Schemas**: USD's extensibility mechanism. **PhysicsSchema** (UsdPhysics) extends core USD to describe rigid bodies, joints, and collision properties, enabling USD to serve as a robot/physics description format in addition to its original visual scope.

```usd
def Xform "Robot" {
    def Xform "UpperArm" (prepend apiSchemas = ["PhysicsRigidBodyAPI", "PhysicsMassAPI"]) {
        float3 physics:velocity = (0, 0, 0)
        def Cylinder "Geom" { double radius = 0.05; double height = 0.2 }

        def PhysicsRevoluteJoint "ShoulderJoint" {
            rel physics:body0 = </Robot/Base>
            rel physics:body1 = </Robot/UpperArm>
            uniform token physics:axis = "Y"
        }
    }
}
```

**Key Points**

- USD's scope extends well beyond robot kinematics: it is simultaneously a scene description, an animation format, a materials/shading format (via MaterialX integration), and — through UsdPhysics — a physics description format, making it substantially broader in ambition than URDF, SDF, or MJCF.
- NVIDIA Isaac Sim uses USD as its native scene format, with URDF-to-USD importers provided to bring existing ROS robot models into Omniverse-based simulation pipelines.
- USD's composition arcs (references, payloads, variants) allow constructing large-scale environments (e.g., an entire warehouse digital twin) from reusable, independently-versioned asset layers — a capability without a direct equivalent in URDF/SDF/MJCF's flatter file structures.
- The learning curve and tooling complexity of USD is generally considered higher than the other three formats due to its broader scope and composition semantics. [Inference: relative learning-curve comparisons are subjective and depend on prior familiarity with layered scene-graph systems]

### Comparative Summary

| Format | Primary Origin/Ecosystem | Scope | Kinematic Topology | Native Physics Params |
| --- | --- | --- | --- | --- |
| URDF | ROS | Single robot | Tree only | Minimal (extension-based) |
| SDF | Gazebo/Ignition | Full world (multi-robot, terrain) | Tree + closed loops | Native, per-engine solver config |
| MJCF | MuJoCo | Single model/scene | Tree (implicit via nesting) | Native, MuJoCo-solver-specific |
| USD | Pixar / NVIDIA Omniverse | Full scene (visual + physics + animation) | Tree + closed loops (via UsdPhysics) | Native, via PhysicsSchema |

### Interoperability and Conversion Considerations

```mermaid
flowchart LR
    URDF["URDF (ROS robot model)"] -->|importer| SDF["SDF (Gazebo world)"]
    URDF -->|importer| USD["USD (Isaac Sim / Omniverse)"]
    URDF -->|converter| MJCF["MJCF (MuJoCo)"]
    SDF -->|internal representation| Gazebo["Gazebo Classic / Ignition"]
    USD -->|native format| Isaac["NVIDIA Isaac Sim"]
    MJCF -->|native format| MuJoCo["MuJoCo Engine"]
```

**Example**

A common robotics workflow authors a robot once in URDF (leveraging existing ROS tooling for motion planning and visualization via RViz), then converts it for simulation-specific purposes: to SDF for Gazebo-based sensor and physics simulation, to USD for high-fidelity Isaac Sim rendering and large-scale parallel RL training, or to MJCF for contact-dynamics-sensitive reinforcement learning research. Each conversion step typically requires validating inertial parameters, joint limits, and collision geometry, since default assumptions (e.g., implicit damping, contact stiffness) differ across target engines. [Inference: the specific validation steps needed depend on which parameters the source format left unspecified and which defaults the target engine assumes]

**Conclusion**

No single format currently serves all robotics simulation needs equally well: URDF remains the interchange standard for robot kinematic structure within ROS-centric tooling, SDF extends this to full-world simulation for Gazebo, MJCF trades broader interoperability for high-performance contact dynamics favored in RL research, and USD offers the broadest scene-composition and visual-fidelity capabilities at the cost of increased format complexity. Format choice in practice is typically dictated by the target simulator and downstream tooling rather than by the description language's features in isolation.

**Related Topics**

- Xacro macros and parametrized URDF generation
- ROS 2 `robot_state_publisher` and TF (transform tree) integration
- Physics engine comparison: ODE, Bullet, DART, MuJoCo, PhysX
- NVIDIA Omniverse Nucleus and USD composition arcs
- Sim-to-real transfer and domain randomization
- Collision mesh simplification (convex decomposition) for real-time physics
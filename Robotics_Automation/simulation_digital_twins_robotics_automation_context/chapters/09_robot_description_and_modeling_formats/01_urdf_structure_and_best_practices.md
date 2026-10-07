## URDF Structure and Best Practices

<syllabot_broad_topic/>

### Overview

The Unified Robot Description Format (URDF) is an XML-based specification, native to ROS, for describing a robot's kinematic and dynamic structure — links, joints, visual/collision geometry, and inertial properties. It is the most widely used robot description format in ROS-based robotics and, by extension, in simulators that consume ROS-standard robot descriptions (Gazebo, MuJoCo via importers, Isaac Sim via importers). This item covers URDF's core structural elements and the practical conventions that separate a well-formed, simulation-ready description from one that merely parses without error.

### Key Points

- A URDF describes a robot as a **tree of links connected by joints** — this is a hard structural constraint: URDF cannot represent kinematic loops (closed chains) natively, which is a common source of confusion when modeling parallel mechanisms or closed-loop linkages.
- Each link separates **visual geometry** (for rendering), **collision geometry** (for physics/collision detection), and **inertial properties** (mass, center of mass, inertia tensor) — conflating these (e.g., using the detailed visual mesh directly as collision geometry) is a frequent and costly modeling mistake, directly connecting to the collision geometry simplification practices discussed under self-collision handling.
- URDF alone has **no notion of self-collision exclusion, sensors as first-class semantic entities, or non-tree kinematic structures** — these gaps are why the Semantic Robot Description Format (SRDF) and various simulator-specific extensions (Gazebo `<gazebo>` tags, Xacro macros) exist alongside it.
- **Xacro** (XML Macros) is the near-universal practical layer on top of raw URDF, since hand-writing repetitive robot descriptions (e.g., four nearly-identical wheel assemblies, or a 7-DOF arm's serial link pattern) in raw URDF is error-prone and unmaintainable at scale.

### Core Structural Elements

#### Links

A `<link>` represents a single rigid body in the kinematic tree, with up to three child elements:

```xml
<link name="upper_arm_link">
  <visual>
    <geometry>
      <mesh filename="package://my_robot_description/meshes/upper_arm.dae"/>
    </geometry>
    <material name="grey"/>
  </visual>
  <collision>
    <geometry>
      <cylinder radius="0.05" length="0.3"/>
    </geometry>
  </collision>
  <inertial>
    <mass value="1.2"/>
    <origin xyz="0 0 0.15" rpy="0 0 0"/>
    <inertia ixx="0.01" ixy="0.0" ixz="0.0" iyy="0.01" iyz="0.0" izz="0.002"/>
  </inertial>
</link>
```

- **`<visual>`**: geometry for rendering only, commonly a detailed mesh (`.dae`, `.stl`). Never consulted by the physics/collision engine.
- **`<collision>`**: geometry used by the physics engine's broad/narrow-phase collision detection. Best practice, directly connecting to the collision-geometry-simplification principle discussed for self-collision handling, is to use **simplified primitives (box, cylinder, sphere) or a low-poly convex hull** here rather than the full visual mesh — a detailed visual mesh used directly as collision geometry is a common and significant source of simulation slowdown and instability (expensive per-contact narrow-phase mesh queries, and non-convex meshes causing degenerate or unstable contact generation).
- **`<inertial>`**: mass, center-of-mass offset (`origin`), and the 6 independent components of the symmetric inertia tensor (`ixx, ixy, ixz, iyy, iyz, izz`). This block is **mandatory for any link that should move dynamically** in a physics simulation — a link with no `<inertial>` block (or a zero/degenerate inertia tensor) is treated as having negligible or undefined mass properties, which is a frequent cause of simulation instability (a "massless" dynamic link causes ill-conditioned or explosively unstable dynamics, directly connecting to the mass-ratio-extreme solver instability discussed under contact simulation failure modes).

#### Joints

A `<joint>` connects exactly one parent link to exactly one child link, defining their relative kinematic relationship:

```xml
<joint name="shoulder_joint" type="revolute">
  <parent link="base_link"/>
  <child link="upper_arm_link"/>
  <origin xyz="0 0 0.5" rpy="0 0 0"/>
  <axis xyz="0 1 0"/>
  <limit lower="-1.57" upper="1.57" effort="50" velocity="2.0"/>
  <dynamics damping="0.1" friction="0.05"/>
</joint>
```

**Joint types**:

| Type | Degrees of Freedom | Typical Use |
| --- | --- | --- |
| `fixed` | 0 | Rigidly attaching sensors, tool flanges, structural elements with no relative motion |
| `revolute` | 1 (bounded rotation) | Standard robot arm joints with limits |
| `continuous` | 1 (unbounded rotation) | Wheels, continuously rotating joints with no limit |
| `prismatic` | 1 (bounded translation) | Linear actuators, sliding joints |
| `floating` | 6 (full 3D pose) | Rarely used directly; more common as the conceptual "joint" connecting a free-floating base link to the world in mobile/legged robot descriptions |
| `planar` | 3 (2D translation + rotation) | Constrained planar motion, uncommon in practice |

- **`origin`**: the joint's frame position/orientation relative to the parent link's frame — this is where the child link's own origin is placed, and is a frequent source of modeling errors when authors confuse "joint origin" with "child link's visual mesh origin" (the mesh's own origin, as authored in its file, may not coincide with where the joint frame should be, requiring careful alignment during authoring or an explicit offset).
- **`axis`**: the rotation (revolute/continuous) or translation (prismatic) axis, expressed in the joint's own frame, not the parent or world frame — a common source of unintended motion direction if this distinction is overlooked.
- **`limit`**: required for revolute and prismatic joints, specifying `lower`/`upper` bounds (radians or meters), `effort` (maximum force/torque, used by some controllers and physics engines for actuator saturation), and `velocity` (maximum joint velocity).
- **`dynamics`**: optional `damping` and `friction` coefficients applied at the joint itself, distinct from and in addition to any contact friction the robot's links might separately experience — this is friction/damping intrinsic to the joint mechanism (e.g., bearing friction), not surface contact friction.

```mermaid
flowchart TD
    A["base_link"] -->|"fixed joint"| B["torso_link"]
    B -->|"revolute: shoulder_joint"| C["upper_arm_link"]
    C -->|"revolute: elbow_joint"| D["forearm_link"]
    D -->|"revolute: wrist_joint"| E["end_effector_link"]
    B -->|"fixed joint"| F["sensor_mount_link"]
    F -->|"fixed joint"| G["camera_link"]
```

This tree structure — every link except the root has exactly one parent joint — is the fundamental constraint mentioned earlier: URDF cannot express a closed kinematic loop (e.g., a four-bar linkage or a parallel manipulator) directly, since that would require a link to have effectively two parents. Such mechanisms are typically handled either by modeling only the "primary" open-chain path in URDF and imposing the closing constraint separately in the simulator (e.g., via a simulator-specific loop-closure constraint), or via simulator-specific extensions outside pure URDF.

### Best Practices

#### Separation of Visual and Collision Geometry

As emphasized above: author detailed meshes for `<visual>`, but deliberately author simpler primitives or decomposed convex hulls for `<collision>`. This isn't merely a performance nicety — it directly determines simulation stability and speed, connecting to both the bounding volume hierarchy discussion (simpler collision geometry means cheaper, more stable narrow-phase queries) and the self-collision handling discussion (simplified proxies are standard practice specifically because self-collision queries run at high frequency).

#### Correct and Consistent Inertial Properties

Every dynamically-moving link needs a physically plausible inertia tensor, not a placeholder. Common mistakes:

- **Zero or near-zero inertia**: causes instability (as noted above) since the physics engine has no meaningful rotational resistance to solve against.
- **Inertia tensor not aligned with the link's actual mass distribution**: for simple primitive shapes, standard closed-form inertia tensor formulas (for a solid cylinder, box, sphere, etc.) should be used rather than guessed values; for complex mesh geometry, CAD tools or mesh-based inertia calculators (which integrate density over the mesh volume) should generate these values rather than hand-estimation.
- **Center of mass origin mismatch**: the `<inertial><origin>` should reflect the link's actual center of mass location relative to the link's own joint-defined frame, not simply left at the link's geometric/visual origin if these differ (e.g., an asymmetric bracket with an off-center mass distribution).

#### Naming Conventions and Frame Consistency

- Use clear, consistent naming for links and joints (e.g., `<side>_<segment>_link` and `<side>_<segment>_joint` for symmetric structures like arms or legs) — this matters beyond readability, since many downstream tools (MoveIt, controllers, TF frame lookups) rely on predictable naming patterns, and inconsistent naming is a common source of configuration friction in downstream tooling.
- Maintain a consistent convention for coordinate frame orientation across links (e.g., always X-forward, Z-up per link) — inconsistent per-link frame conventions make debugging kinematics and authoring joint `axis`/`origin` values substantially more error-prone.

#### Xacro for Maintainability

Raw URDF's lack of macros, variables, or conditional logic makes it impractical for any robot with repeated structure (multiple identical legs/wheels/fingers) or configuration variants (a robot description parameterized by an optional attached tool or sensor). **Xacro** addresses this by providing:

- **Macros** (`<xacro:macro>`) for repeated structural patterns (e.g., a single wheel-assembly macro instantiated four times with different position parameters).
- **Properties/variables** (`<xacro:property>`) for shared constants (link dimensions, mass values) referenced throughout the description, avoiding magic numbers duplicated across multiple links.
- **Conditional inclusion** (`<xacro:if>`) for optional components (e.g., including a gripper's URDF fragment only when a "with_gripper" parameter is set).

Xacro files are processed (expanded) into final flat URDF/XML before being consumed by ROS tools or simulators — the macro/property layer exists purely for authoring convenience and is not itself a runtime format.

```mermaid
flowchart TD
    A["Xacro source: macros, properties, conditionals"] --> B["xacro processing (expansion)"]
    B --> C["Flat, fully-expanded URDF XML"]
    C --> D["Consumed by ROS tools, Gazebo, MoveIt, simulator importers"]
```

#### Simulator-Specific Extension Tags

Raw URDF has no notion of simulator-specific properties (contact stiffness/damping parameters, sensor plugin configuration, actuator transmission details for a specific control framework). These are conventionally added via simulator-specific extension tags — most commonly `<gazebo>` tags referencing a specific link or joint by name, containing simulator-specific parameters (e.g., Gazebo's own friction coefficients, sensor plugin definitions) that general URDF-consuming tools ignore but Gazebo specifically parses. Other simulators (Isaac Sim, MuJoCo) typically provide their own importers that either consume such extension tags where compatible or require separate simulator-native configuration for anything URDF has no native representation for (contact stiffness/damping parameters, particularly, since these are exactly the kind of physically-meaningful-but-simulator-specific parameters discussed under soft contact modeling).

[Unverified] The specific set of extension tags and import behavior supported by any given simulator version changes over time; authoritative details should be confirmed against that simulator's current documentation rather than assumed to be stable across versions.

### What URDF Does Not Cover

Understanding URDF's scope boundaries is itself a best practice, since a frequent source of confusion is expecting URDF to express something it structurally cannot:

- **Self-collision exclusion (Allowed Collision Matrix)**: not part of URDF; handled by SRDF (as discussed under self-collision handling for articulated robots).
- **Closed kinematic loops / parallel mechanisms**: not representable in the tree structure; requires simulator-specific loop-closure handling or approximation as an open chain.
- **Sensors as rich semantic entities** (camera intrinsics, sensor noise models): URDF's native `<sensor>`-adjacent support is minimal; rich sensor configuration is typically layered on via simulator-specific extension tags or entirely separate configuration files.
- **Soft/deformable links**: URDF assumes rigid-body links throughout; representing a robot with a genuinely soft/compliant structural element requires either an approximating rigid-link chain (as discussed for simplified cable models) or entirely separate, simulator-specific deformable-body description mechanisms outside URDF proper.

### Comparison: URDF vs. Related Formats

| Format | Scope | Relationship to URDF |
| --- | --- | --- |
| URDF | Kinematic tree, visual/collision/inertial per link | Base format |
| Xacro | Macro/templating layer | Preprocesses into URDF |
| SRDF | Self-collision matrix, planning groups, named poses | Companion file, references URDF link/joint names |
| SDF (Simulation Description Format) | Broader scene/world description, supports closed loops, more native physics parameters | Gazebo's native format; can import/export relative to URDF with some feature loss in each direction |
| MJCF (MuJoCo XML) | MuJoCo's native robot/scene format | Distinct schema; typically requires conversion/import tooling from URDF |

### Related Topics

- Semantic Robot Description Format (SRDF) and Allowed Collision Matrix generation
- Self-collision handling for articulated robots (collision geometry simplification rationale)
- Simulation Description Format (SDF) and Gazebo-specific modeling
- MJCF and MuJoCo model authoring conventions
- Inertial parameter estimation and identification for robot links
- Robot transmission and actuator modeling for ros2_control integration
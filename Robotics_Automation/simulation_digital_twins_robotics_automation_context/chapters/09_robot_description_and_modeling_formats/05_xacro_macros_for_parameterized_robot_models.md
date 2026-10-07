## Xacro Macros for Parameterized Robot Models

### Overview

Xacro (XML Macros) is a preprocessing language layered on top of URDF, developed to address URDF's lack of macros, variables, and conditional logic. As established under URDF structure and best practices, raw URDF's verbosity and repetition become unmanageable for robots with symmetric or repeated structure (multi-fingered hands, quadruped legs, sensor arrays) or configuration variants (a base robot description with optional attachments). Xacro solves this by introducing macro definition, property substitution, arithmetic expressions, and conditional inclusion, all resolved by a preprocessing step that expands a Xacro source file into flat, standard URDF XML before any URDF-consuming tool ever sees it.

### Key Points

- Xacro is **strictly a preprocessing/authoring-time layer** — it has no runtime existence; the `xacro` processing step expands all macros, properties, and conditionals into a fully flat URDF/XML document, and every downstream consumer (Gazebo, RViz, MoveIt, robot_state_publisher) only ever sees the expanded result, never the Xacro source's macro structure.
- The three core mechanisms — **macros** (`<xacro:macro>`), **properties** (`<xacro:property>`), and **conditionals** (`<xacro:if>`/`<xacro:unless>`) — map directly onto the three main repetition patterns Xacro was created to solve: repeated structural patterns, shared constants, and optional/variant configuration.
- Macro parameters can have **default values**, letting a macro be called with only the arguments that actually vary per-instance while falling back to sensible defaults for the rest — this is what makes macros practical for symmetric structures (e.g., a wheel macro called four times, varying only position and a left/right reflection parameter).
- Because expansion happens before any URDF parser sees the file, **Xacro-specific syntax errors and macro-logic bugs surface only at expansion time**, not at authoring time in an XML editor — a practical debugging consideration distinct from ordinary URDF authoring, where the raw file itself is always valid, parseable XML.

### The Expansion Pipeline

```mermaid
flowchart TD
    A["Xacro source (.xacro): macros, properties, conditionals, arithmetic"] --> B["xacro command-line/ROS tool processes the file"]
    B --> C["All macros expanded, properties substituted, conditionals resolved"]
    C --> D["Flat, standard URDF XML output"]
    D --> E["Consumed by robot_state_publisher, RViz, MoveIt, Gazebo, USD/SDF converters"]
```

This pipeline is why Xacro's constructs (loops, conditionals, macro calls) never appear as configuration options a downstream tool has to understand — by the time any URDF consumer sees the file, it's ordinary URDF with every macro call already substituted by its expanded content.

### Properties: Shared Constants

`<xacro:property>` defines a named value referenced elsewhere in the file via `${name}` syntax, eliminating magic numbers duplicated across multiple links/joints:

```xml
<xacro:property name="wheel_radius" value="0.05"/>
<xacro:property name="wheel_width" value="0.03"/>
<xacro:property name="wheel_mass" value="0.5"/>

<link name="front_left_wheel">
  <visual>
    <geometry>
      <cylinder radius="${wheel_radius}" length="${wheel_width}"/>
    </geometry>
  </visual>
  <inertial>
    <mass value="${wheel_mass}"/>
    <inertia ixx="${wheel_mass * wheel_radius * wheel_radius / 2}"
             iyy="${wheel_mass * wheel_radius * wheel_radius / 2}"
             izz="${wheel_mass * wheel_radius * wheel_radius}"
             ixy="0" ixz="0" iyz="0"/>
  </inertial>
</link>
```

Properties support inline arithmetic expressions (as shown in the inertia calculation above), letting derived quantities (moments of inertia computed from mass and dimensions using standard closed-form formulas for simple primitives, as emphasized under URDF best practices) be expressed directly in terms of the properties they depend on, rather than pre-computed and hand-copied — reducing the risk of an inconsistency if a dimension changes but a dependent value isn't manually recalculated.

### Macros: Repeated Structural Patterns

`<xacro:macro>` defines a reusable template, instantiated (called) with `<xacro:macro_name .../>` wherever needed, with parameters substituted into the macro body at each call site:

```xml
<xacro:macro name="wheel" params="prefix x_offset y_offset">
  <link name="${prefix}_wheel_link">
    <visual>
      <geometry>
        <cylinder radius="${wheel_radius}" length="${wheel_width}"/>
      </geometry>
    </visual>
    <collision>
      <geometry>
        <cylinder radius="${wheel_radius}" length="${wheel_width}"/>
      </geometry>
    </collision>
    <inertial>
      <mass value="${wheel_mass}"/>
      <inertia ixx="0.001" iyy="0.001" izz="0.001" ixy="0" ixz="0" iyz="0"/>
    </inertial>
  </link>
  <joint name="${prefix}_wheel_joint" type="continuous">
    <parent link="base_link"/>
    <child link="${prefix}_wheel_link"/>
    <origin xyz="${x_offset} ${y_offset} 0" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
  </joint>
</xacro:macro>

<xacro:wheel prefix="front_left"  x_offset="0.2"  y_offset="0.15"/>
<xacro:wheel prefix="front_right" x_offset="0.2"  y_offset="-0.15"/>
<xacro:wheel prefix="rear_left"   x_offset="-0.2" y_offset="0.15"/>
<xacro:wheel prefix="rear_right"  x_offset="-0.2" y_offset="-0.15"/>
```

A single macro definition here produces four complete link/joint pairs, each with correctly-namespaced link and joint names (via the `prefix` parameter substituted into `${prefix}_wheel_link`), directly addressing the naming-convention consistency concern raised under URDF best practices — since the naming pattern is defined once in the macro body, every instantiation automatically follows it, rather than relying on an author manually keeping four hand-written copies consistent.

```mermaid
flowchart TD
    A["xacro:macro 'wheel' defined once with parameters: prefix, x_offset, y_offset"] --> B["Call 1: prefix=front_left"]
    A --> C["Call 2: prefix=front_right"]
    A --> D["Call 3: prefix=rear_left"]
    A --> E["Call 4: prefix=rear_right"]
    B --> F["Expanded: front_left_wheel_link + front_left_wheel_joint"]
    C --> G["Expanded: front_right_wheel_link + front_right_wheel_joint"]
    D --> H["Expanded: rear_left_wheel_link + rear_left_wheel_joint"]
    E --> I["Expanded: rear_right_wheel_link + rear_right_wheel_joint"]
```

#### Default Parameter Values

Macro parameters can specify defaults, so a call site need only override what actually varies:

```xml
<xacro:macro name="sensor_mount" params="name parent_link *origin mount_type:='camera'">
  <link name="${name}_mount"/>
  <joint name="${name}_mount_joint" type="fixed">
    <parent link="${parent_link}"/>
    <child link="${name}_mount"/>
    <xacro:insert_block name="origin"/>
  </joint>
</xacro:macro>
```

Here `mount_type` defaults to `'camera'` unless a call explicitly overrides it, and the `*origin` parameter (prefixed with `*`) is a **block parameter** — accepting an entire XML block (e.g., an `<origin xyz="..." rpy="..."/>` element) passed in at the call site and inserted via `<xacro:insert_block name="origin"/>`, useful when the varying content is itself a structured XML fragment rather than a simple scalar value.

### Conditionals: Optional Components

`<xacro:if>` and `<xacro:unless>` (typically driven by a top-level property or an `xacro` command-line argument) conditionally include or exclude XML content at expansion time, supporting configuration variants from a single source file:

```xml
<xacro:property name="has_gripper" value="true"/>

<xacro:if value="${has_gripper}">
  <xacro:include filename="$(find my_robot_description)/urdf/gripper.xacro"/>
  <xacro:gripper parent_link="wrist_link"/>
</xacro:if>
```

This lets one Xacro source describe both a gripper-equipped and a bare-wrist variant of the same arm, selected by a single property toggle rather than maintaining two separately-authored, largely-duplicated URDF files — directly analogous to how a software codebase might use a build flag to include/exclude an optional module, applied here to robot description authoring.

### Include: Composing Multi-File Descriptions

`<xacro:include>` pulls in macro definitions and properties from another Xacro file, enabling a robot description to be split across multiple files by concern (e.g., a `materials.xacro` for shared color/material definitions, a `wheel.xacro` for the wheel macro, a `sensors.xacro` for sensor-mounting macros), assembled into a top-level robot description file that includes each part and instantiates the needed macros:

```xml
<robot name="my_robot" xmlns:xacro="http://www.ros.org/wiki/xacro">
  <xacro:include filename="$(find my_robot_description)/urdf/materials.xacro"/>
  <xacro:include filename="$(find my_robot_description)/urdf/wheel.xacro"/>
  <xacro:include filename="$(find my_robot_description)/urdf/sensors.xacro"/>

  <link name="base_link">...</link>
  <xacro:wheel prefix="front_left" x_offset="0.2" y_offset="0.15"/>
  ...
</robot>
```

This modular-file composition is the Xacro-layer analog of SDF's `<include>`-based reusable model files and MJCF's `<include>` meta-element (both discussed in their respective format items) — all three formats converge on the same practical need (reusable, composable sub-descriptions) despite differing significantly in how their base formats are otherwise structured.

### Practical Best Practices

- **Namespace macro-internal link/joint names via a prefix parameter**, as shown in the wheel example, to avoid name collisions when a macro is instantiated multiple times — an unprefixed macro that hard-codes link names (e.g., always producing a link literally named `wheel_link`) would produce duplicate, colliding names the moment it's called more than once.
- **Keep macros focused and composable** rather than authoring a single monolithic macro for an entire robot — smaller macros (one per repeated substructure: a wheel, a finger, a sensor mount) compose more flexibly and are easier to test/debug in isolation than one large macro attempting to parameterize an entire robot's variation space.
- **Prefer properties over hard-coded literals for any value referenced more than once**, even values that don't yet vary across a macro's instantiations — this anticipates future parameterization needs and centralizes the single source of truth for a given dimension or constant, directly reducing the risk of the kind of inconsistency-after-a-dimension-change concern raised under URDF's inertial-property best practices.
- **Validate the expanded output**, not just the Xacro source — since Xacro-specific errors surface at expansion time and the expanded URDF is what every downstream tool actually consumes, it's good practice to periodically inspect (or run standard URDF validation tooling against) the fully-expanded output, particularly after nontrivial macro or conditional logic changes, rather than assuming correctness from the Xacro source's apparent correctness alone.

### Xacro vs. Alternative Parameterization Approaches

| Approach | Mechanism | Comparable To |
| --- | --- | --- |
| Xacro macros/properties | XML-embedded macro language, expanded via preprocessing | Xacro's own long-standing standard role in ROS/URDF |
| MJCF `<default>` classes | Native format-level attribute inheritance, no separate expansion step | Conceptually similar goal (reduce repetition), different mechanism (runtime-resolved defaults vs. preprocessing) |
| USD composition (layers/references) | Native scene-graph-level referencing and override, no textual macro expansion | Broader-scope reuse (whole assets/scenes, not just XML fragments), different underlying model entirely |
| External scripting/templating (e.g., a Python script generating URDF) | Ad hoc, outside any standard robot-description tooling | More flexible but non-standard; loses Xacro's ROS-ecosystem tooling integration (e.g., `xacro` command availability in launch files) |

### Related Topics

- URDF structure and best practices (base format Xacro extends)
- SDF world and model description files (comparable `<include>`-based reuse mechanism)
- MJCF format for MuJoCo-based models (comparable native `<default>` class mechanism)
- OpenUSD and Universal Scene Description for robotics (comparable composition/layering approach at a broader scope)
- ROS launch file integration and runtime Xacro argument passing
- Inertial parameter calculation for primitive and composite link geometries
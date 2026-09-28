## Xacro Macros and Parameterized Models

### Overview

Xacro (XML Macros) is a preprocessing language layered on top of URDF that adds macros, named properties, arithmetic expressions, and conditional inclusion — none of which exist in plain URDF/XML. Xacro files are never consumed directly by simulators or `robot_state_publisher`; they are processed by the `xacro` tool into plain URDF XML, which is what all downstream ROS2 tooling actually consumes. Understanding xacro means understanding it strictly as a text-generation preprocessing step over URDF, not a runtime robot description format in its own right.

### Properties: Named Constants

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="my_robot">

  <xacro:property name="wheel_radius" value="0.05"/>
  <xacro:property name="wheel_length" value="0.02"/>
  <xacro:property name="wheel_mass" value="0.2"/>
  <xacro:property name="PI" value="3.14159265"/>

  <link name="wheel_left">
    <visual>
      <geometry>
        <cylinder radius="${wheel_radius}" length="${wheel_length}"/>
      </geometry>
    </visual>
  </link>

</robot>
```

`${expression}` is xacro's substitution syntax, evaluated at preprocessing time — it supports basic arithmetic (`${wheel_radius * 2}`), string concatenation, and references to other properties, but is not a general-purpose scripting language; complex computation is better done by generating the xacro/URDF from an external tool rather than pushing arbitrary logic into `${...}` expressions.

### Macros: Reusable Structural Templates

```xml
<xacro:macro name="wheel" params="prefix parent x_offset y_offset">
  <link name="${prefix}_wheel">
    <visual>
      <geometry>
        <cylinder radius="${wheel_radius}" length="${wheel_length}"/>
      </geometry>
      <origin xyz="0 0 0" rpy="1.5708 0 0"/>
    </visual>
    <collision>
      <geometry>
        <cylinder radius="${wheel_radius}" length="${wheel_length}"/>
      </geometry>
    </collision>
    <inertial>
      <mass value="${wheel_mass}"/>
      <inertia ixx="0.001" ixy="0" ixz="0" iyy="0.001" iyz="0" izz="0.001"/>
    </inertial>
  </link>

  <joint name="${prefix}_wheel_joint" type="continuous">
    <parent link="${parent}"/>
    <child link="${prefix}_wheel"/>
    <origin xyz="${x_offset} ${y_offset} 0" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
  </joint>
</xacro:macro>

<xacro:wheel prefix="front_left" parent="base_link" x_offset="0.2" y_offset="0.15"/>
<xacro:wheel prefix="front_right" parent="base_link" x_offset="0.2" y_offset="-0.15"/>
<xacro:wheel prefix="rear_left" parent="base_link" x_offset="-0.2" y_offset="0.15"/>
<xacro:wheel prefix="rear_right" parent="base_link" x_offset="-0.2" y_offset="-0.15"/>
```

A macro is invoked with `<xacro:macro_name param="value" .../>` syntax, expanding into the full link/joint block once per invocation. This eliminates the repetition and copy-paste error risk of writing four nearly-identical wheel link/joint blocks by hand — any change to the wheel's shared structure (adding a sensor, adjusting the collision geometry) is made once in the macro definition rather than four times.

### Macro Expansion Flow

```mermaid
flowchart TD
    A["robot.urdf.xacro (macro definitions + property values)"] --> B["xacro preprocessor"]
    B --> C["Macro invocations expanded inline"]
    C --> D["Properties substituted with literal values"]
    D --> E["Plain URDF XML output"]
    E --> F["robot_state_publisher / Gazebo / RViz consume plain URDF"]
```

### Conditional Blocks

```xml
<xacro:property name="use_lidar" value="true"/>

<xacro:if value="${use_lidar}">
  <link name="lidar_link">
    <visual>
      <geometry>
        <cylinder radius="0.03" length="0.05"/>
      </geometry>
    </visual>
  </link>
  <joint name="lidar_joint" type="fixed">
    <parent link="base_link"/>
    <child link="lidar_link"/>
    <origin xyz="0.1 0 0.1" rpy="0 0 0"/>
  </joint>
</xacro:if>
```

`<xacro:if value="...">` / `<xacro:unless value="...">` conditionally include a block of XML based on a boolean-evaluated expression at preprocessing time — commonly combined with a xacro argument (see below) so a single description file can produce variant robot models (with or without a given sensor) from the same source.

### Xacro Arguments: Command-Line/Launch-Time Overrides

```xml
<xacro:arg name="use_lidar" default="true"/>
<xacro:property name="use_lidar" value="$(arg use_lidar)"/>
```

`<xacro:arg>` declares a value overridable from the `xacro` command line, distinct from `<xacro:property>` which is fixed at authoring time within the file itself:

```bash
xacro robot.urdf.xacro use_lidar:=false > robot_no_lidar.urdf
```

This is the mechanism for producing configurable model variants (a robot with an optional attachment, a simulated vs. real-hardware variant) from a single `.xacro` source, analogous in spirit to `DeclareLaunchArgument` in the launch system but operating at URDF-generation time rather than node-launch time.

### Nested Macro Composition

Macros can invoke other macros, enabling hierarchical composition — for example, an "arm" macro composed of several "joint + link" macro invocations, itself invoked once per arm on a dual-arm robot:

```xml
<xacro:macro name="arm_segment" params="prefix parent length">
  <link name="${prefix}_link">
    <visual>
      <geometry><cylinder radius="0.02" length="${length}"/></geometry>
    </visual>
  </link>
  <joint name="${prefix}_joint" type="revolute">
    <parent link="${parent}"/>
    <child link="${prefix}_link"/>
    <origin xyz="0 0 ${length}" rpy="0 0 0"/>
    <axis xyz="0 0 1"/>
    <limit lower="-${PI}" upper="${PI}" effort="10" velocity="1"/>
  </joint>
</xacro:macro>

<xacro:macro name="full_arm" params="prefix parent">
  <xacro:arm_segment prefix="${prefix}_segment1" parent="${parent}" length="0.3"/>
  <xacro:arm_segment prefix="${prefix}_segment2" parent="${prefix}_segment1_link" length="0.25"/>
</xacro:macro>

<xacro:full_arm prefix="left_arm" parent="base_link"/>
<xacro:full_arm prefix="right_arm" parent="base_link"/>
```

### Including Xacro Files Across Multiple Files

```xml
<xacro:include filename="$(find my_robot_description)/urdf/wheel.xacro"/>
<xacro:include filename="$(find my_robot_description)/urdf/sensors.xacro"/>
```

`<xacro:include>` splits large robot descriptions across multiple files by concern (wheels, sensors, arm segments), each defining its own set of macros/properties, assembled by a single top-level `.urdf.xacro` file that includes them all — the standard organizational pattern for any robot description beyond trivial complexity.

### Xacro Composition Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Xacro File Composition (svg_diagram)</text>
<rect x="220" y="35" width="200" height="35" class="box" />
<text x="235" y="57" class="txt">robot.urdf.xacro</text>
<rect x="20" y="100" width="160" height="35" class="box" />
<text x="30" y="122" class="txt">wheel.xacro</text>
<rect x="240" y="100" width="160" height="35" class="box" />
<text x="250" y="122" class="txt">sensors.xacro</text>
<rect x="460" y="100" width="160" height="35" class="box" />
<text x="470" y="122" class="txt">arm.xacro</text>
<line x1="320" y1="70" x2="100" y2="100" stroke="#38bdf8" />
<line x1="320" y1="70" x2="320" y2="100" stroke="#38bdf8" />
<line x1="320" y1="70" x2="540" y2="100" stroke="#38bdf8" />
<rect x="20" y="160" width="600" height="35" class="box" />
<text x="30" y="183" class="txt">xacro CLI: property substitution, macro expansion, if/unless resolved</text>
<rect x="20" y="205" width="600" height="35" class="box" />
<text x="30" y="228" class="txt">Output: single flat plain URDF XML file (no xacro syntax remains)</text>
</svg>

### Common Pitfalls

- Editing the generated plain `.urdf` output directly instead of the source `.xacro` file, losing all changes the next time the file is regenerated from source
- Confusing `<xacro:property>` (fixed at file-authoring time) with `<xacro:arg>` (overridable from the `xacro` command line), leading to confusion about why a value doesn't change when passed as a launch/command-line override
- Overusing `${...}` arithmetic expressions for logic genuinely better expressed by generating the xacro from an external script or configuration source, producing hard-to-read nested expressions
- Naming collisions between macro parameter names and globally-defined properties, where a macro's local `params` shadow or unexpectedly interact with a same-named outer `<xacro:property>`
- Deeply nesting macros without clear naming conventions for generated link/joint names, making the final expanded URDF difficult to debug when link names become long, auto-generated concatenations that are hard to trace back to their originating macro invocation

[Inference] The precise set of supported xacro expression syntax (available math functions, string operations) and any stricter validation added to newer xacro tool versions can evolve, so an expression relying on less common xacro syntax features should be verified against the specific xacro package version in use rather than assumed universally supported across all ROS2 distributions.

**Related Topics**

- URDF Fundamentals
- `robot_state_publisher` and Launch-Time Xacro Processing via `Command`
- Configurable Robot Variants via `xacro:arg` and Launch Arguments
- `ros2_control` Transmission Tags in Macro-Generated URDF
- Organizing Multi-File Robot Description Packages
## XML and YAML Launch Formats

### Overview

Alongside Python, ROS2's launch system supports declarative XML and YAML launch file formats. Both are parsed into the same underlying `LaunchDescription` object graph that Python launch files construct programmatically — they are alternative **surface syntaxes** over the identical launch execution engine, not separate systems. XML launch files carry the most direct lineage from ROS1's `roslaunch` XML format, easing migration; YAML offers a more concise, less verbose declarative alternative. Neither format provides the full imperative expressiveness of Python (loops, arbitrary computation, `OpaqueFunction`), which is the primary tradeoff against Python launch files.

### XML Launch File Structure

```xml
<!-- bringup.launch.xml -->
<launch>
  <arg name="use_sim_time" default="false" description="Use simulation clock if true"/>

  <node pkg="my_package" exec="my_node" name="custom_node_name" output="screen">
    <param name="use_sim_time" value="$(var use_sim_time)"/>
    <remap from="/original_topic" to="/remapped_topic"/>
  </node>

  <include file="$(find-pkg-share other_package)/launch/other.launch.xml">
    <arg name="use_sim_time" value="$(var use_sim_time)"/>
  </include>
</launch>
```

Key XML elements:

- `<launch>` — root element, analogous to `LaunchDescription`
- `<arg>` — declares a launch argument, analogous to `DeclareLaunchArgument`
- `<node>` — declares a node to run, analogous to the `Node` action (`pkg`/`exec` map to `package`/`executable`)
- `<param>` — sets a parameter on the enclosing node
- `<remap>` — declares a topic/service/parameter remapping
- `<include>` — includes another launch file, analogous to `IncludeLaunchDescription`
- `$(var name)` — substitution syntax referencing a declared argument's value
- `$(find-pkg-share package_name)` — substitution resolving to a package's installed share directory, analogous to `FindPackageShare`

### YAML Launch File Structure

```yaml
# bringup.launch.yaml
launch:
  - arg:
      name: use_sim_time
      default: "false"
      description: Use simulation clock if true

  - node:
      pkg: my_package
      exec: my_node
      name: custom_node_name
      output: screen
      param:
        - name: use_sim_time
          value: $(var use_sim_time)
      remap:
        - from: /original_topic
          to: /remapped_topic

  - include:
      file: $(find-pkg-share other_package)/launch/other.launch.yaml
      arg:
        - name: use_sim_time
          value: $(var use_sim_time)
```

YAML mirrors the same conceptual structure as XML — a top-level `launch:` list of entries, each keyed by the action type (`arg`, `node`, `include`, `group`, etc.) — using YAML's native mapping/list syntax rather than XML tags and attributes. The `$(var ...)` and `$(find-pkg-share ...)` substitution syntax is shared identically across both formats.

### Substitution Syntax Reference

Both XML and YAML formats use the same `$(...)` substitution syntax, distinct from Python's substitution *objects*:

| Substitution | Purpose | Python Equivalent |
| --- | --- | --- |
| `$(var name)` | Resolve a declared argument's value | `LaunchConfiguration('name')` |
| `$(find-pkg-share pkg)` | Resolve package's installed share directory | `FindPackageShare('pkg')` |
| `$(find-pkg-prefix pkg)` | Resolve package's installed prefix directory | `FindPackagePrefix('pkg')` (rarer) |
| `$(env VAR_NAME)` | Resolve an environment variable | `EnvironmentVariable('VAR_NAME')` |
| `$(eval 'expression')` | Evaluate a Python expression string | `PythonExpression([...])` |

### Conditionals in XML and YAML

```xml
<node pkg="my_package" exec="rviz_node" if="$(var launch_rviz)"/>
<node pkg="my_package" exec="headless_monitor" unless="$(var launch_rviz)"/>
```

```yaml
- node:
    pkg: my_package
    exec: rviz_node
    if: $(var launch_rviz)
- node:
    pkg: my_package
    exec: headless_monitor
    unless: $(var launch_rviz)
```

`if`/`unless` attributes (XML) or keys (YAML) are the direct analog of Python's `IfCondition`/`UnlessCondition`, evaluated against the same true/false substitution resolution rules.

### Groups and Namespacing

```xml
<group>
  <push-ros-namespace namespace="robot1"/>
  <include file="$(find-pkg-share robot_bringup)/launch/robot.launch.xml"/>
</group>
```

```yaml
- group:
    - push-ros-namespace:
        namespace: robot1
    - include:
        file: $(find-pkg-share robot_bringup)/launch/robot.launch.yaml
```

This is the XML/YAML equivalent of Python's `GroupAction` + `PushRosNamespace` pattern used for multi-robot bring-up with a shared per-robot launch description instantiated under different namespaces.

### Cross-Format Inclusion

A Python launch file can include an XML or YAML launch file, and vice versa, using the appropriately matched source-wrapper class on the Python side (`XMLLaunchDescriptionSource`, `YAMLLaunchDescriptionSource`) or plain `<include>`/`include:` on the XML/YAML side, since the launch system auto-detects the target file's format by extension when included from XML or YAML.

```mermaid
flowchart TD
    A["Python: generate_launch_description()"] --> B[LaunchDescription object graph]
    C["XML: <launch> root"] --> B
    D["YAML: launch: list"] --> B
    B --> E[Launch execution engine]
    E --> F[Same runtime: Node, Include, EventHandler processing]
```

### Choosing Between Formats

| Consideration | Python | XML | YAML |
| --- | --- | --- | --- |
| Imperative logic (loops, computation) | Full support | None (declarative only) | None (declarative only) |
| Conciseness for simple bring-up | Verbose | Moderate | Most concise |
| ROS1 `roslaunch` migration familiarity | Low | High | Low |
| `OpaqueFunction`-style dynamic branching | Supported | Not supported | Not supported |
| Editor/schema tooling (XML validation) | N/A | Available via XSD-like tooling in some editors | Less mature |

[Inference] Feature parity for the newest substitution types and event-handler constructs between Python and the XML/YAML formats is not always immediate — new Python-side launch features have historically sometimes preceded their XML/YAML equivalents by a release or more, so a specific advanced feature's availability in XML/YAML should be checked against the target ROS2 distribution's launch package documentation rather than assumed to exist wherever the Python equivalent does.

### Format Comparison Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:11px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Three Surface Syntaxes, One Engine (svg_diagram)</text>
<rect x="20" y="45" width="180" height="55" class="box" />
<text x="30" y="65" class="txt">Python (.launch.py)</text>
<text x="30" y="80" class="txt">generate_launch_description()</text>
<text x="30" y="93" class="txt">Full imperative logic</text>
<rect x="230" y="45" width="180" height="55" class="box" />
<text x="240" y="65" class="txt">XML (.launch.xml)</text>
<text x="240" y="80" class="txt">&lt;launch&gt;&lt;node .../&gt;&lt;/launch&gt;</text>
<text x="240" y="93" class="txt">roslaunch-familiar</text>
<rect x="440" y="45" width="180" height="55" class="box" />
<text x="450" y="65" class="txt">YAML (.launch.yaml)</text>
<text x="450" y="80" class="txt">launch: [- node: ...]</text>
<text x="450" y="93" class="txt">Most concise</text>
<line x1="110" y1="100" x2="320" y2="140" stroke="#38bdf8" />
<line x1="320" y1="100" x2="320" y2="140" stroke="#38bdf8" />
<line x1="530" y1="100" x2="320" y2="140" stroke="#38bdf8" />
<rect x="140" y="140" width="360" height="45" class="box" />
<text x="150" y="160" class="txt">Same LaunchDescription object graph</text>
<text x="150" y="175" class="txt">Same execution engine, event handlers, substitutions</text>
<rect x="20" y="205" width="600" height="35" class="box" />
<text x="30" y="228" class="txt">Cross-format inclusion supported: Python can include XML/YAML and vice versa</text>
</svg>

### Common Pitfalls

- Assuming XML/YAML support arbitrary Python logic equivalent to `OpaqueFunction` — they are strictly declarative, and genuinely dynamic branching requires either restructuring into simpler `if`/`unless` conditions or moving that portion of the system to a Python launch file
- Mismatching `$(var name)` substitution syntax with Python's `LaunchConfiguration('name')` object syntax when porting a launch file between formats, since the two are not interchangeable text but conceptually equivalent constructs requiring translation
- Forgetting file extension conventions (`.launch.xml`, `.launch.yaml`) that some tooling and auto-detection logic relies on for correctly dispatching to the right parser during inclusion
- Expecting identical attribute/key names across XML and YAML without checking — while conceptually aligned, exact key naming (e.g., `pkg`/`exec` in both formats vs. `package`/`executable` in Python) requires care when translating between all three
- Relying on advanced newer launch features in XML/YAML without confirming they've been backported to those parsers, given historical Python-first feature rollout patterns in the launch system's development

**Related Topics**

- ROS1 `roslaunch` to ROS2 Launch Migration Considerations
- Python Launch File Fundamentals
- Launch Arguments and Conditionals
- `GroupAction` and Namespacing Across All Three Formats
- Editor Tooling and Schema Validation for XML/YAML Launch Files
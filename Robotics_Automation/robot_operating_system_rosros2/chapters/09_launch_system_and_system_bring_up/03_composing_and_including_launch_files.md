## Composing and Including Launch Files

### Overview

Real-world ROS2 systems rarely fit in a single launch file — a full robot bring-up typically involves drivers, perception, navigation, and visualization, each potentially maintained in a separate package with its own launch file. `IncludeLaunchDescription` is the mechanism for composing these into a single hierarchical launch graph: a top-level launch file includes several sub-launch files, each of which may itself include further sub-launch files, forming a tree rather than a flat list of actions.

### Basic Inclusion

```python
from launch import LaunchDescription
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch_ros.substitutions import FindPackageShare
from launch.substitutions import PathJoinSubstitution

def generate_launch_description():
    sensor_launch = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            PathJoinSubstitution([
                FindPackageShare('sensor_package'),
                'launch',
                'sensors.launch.py'
            ])
        )
    )

    return LaunchDescription([sensor_launch])
```

`PythonLaunchDescriptionSource` wraps the path to a `.py` launch file so `IncludeLaunchDescription` knows how to load and execute it. `FindPackageShare` resolves the installed package's `share/` directory at launch time, avoiding hardcoded absolute paths that would break on any machine other than the one the launch file was authored on.

### Including XML or YAML Launch Files

ROS2's launch system is polyglot at the inclusion boundary — a Python launch file can include an XML or YAML launch file (and vice versa), using the matching source wrapper:

```python
from launch.launch_description_sources import (
    PythonLaunchDescriptionSource, XMLLaunchDescriptionSource, YAMLLaunchDescriptionSource
)

xml_include = IncludeLaunchDescription(
    XMLLaunchDescriptionSource('/path/to/legacy.launch.xml')
)
yaml_include = IncludeLaunchDescription(
    YAMLLaunchDescriptionSource('/path/to/config.launch.yaml')
)
```

This allows a system to be composed from packages that chose different launch file formats without forcing a project-wide rewrite — common when integrating a third-party or vendor-supplied package that ships XML launch files into an otherwise Python-based system.

### Passing Arguments Into Included Files

```python
included_launch = IncludeLaunchDescription(
    PythonLaunchDescriptionSource(
        PathJoinSubstitution([
            FindPackageShare('navigation_package'),
            'launch',
            'navigation.launch.py'
        ])
    ),
    launch_arguments={
        'use_sim_time': LaunchConfiguration('use_sim_time'),
        'params_file': LaunchConfiguration('nav_params_file'),
    }.items()
)
```

The `launch_arguments` dict maps argument names declared inside the *included* file's own `DeclareLaunchArgument` calls to values supplied by the *including* file — which may themselves be `LaunchConfiguration` references, propagating a top-level CLI flag transparently through multiple nesting levels. Values not explicitly forwarded fall back to whatever default the included file declared for that argument.

### Composition Hierarchy

```mermaid
flowchart TD
    A["bringup.launch.py (top-level)"] --> B["sensors.launch.py"]
    A --> C["navigation.launch.py"]
    A --> D["visualization.launch.py"]
    C --> E["controller.launch.py"]
    C --> F["planner.launch.py"]
    B --> G[Node: lidar_driver]
    B --> H[Node: camera_driver]
```

Each node in this tree is either a `LaunchDescription`-returning file or a leaf action (`Node`, `ExecuteProcess`, etc.). The launch system flattens this tree at execution time into a single set of concurrently-managed processes — inclusion is a source-organization convenience, not a runtime process-isolation boundary; all included nodes still run as independent OS processes launched by the same top-level `ros2 launch` invocation, unless explicitly composed into a shared container (a separate, unrelated mechanism from launch-file inclusion).

### GroupAction and Namespacing

`GroupAction` applies a shared namespace, set of remappings, or condition to a whole block of actions or included launch files at once, avoiding repetition:

```python
from launch.actions import GroupAction
from launch_ros.actions import PushRosNamespace

robot1_group = GroupAction([
    PushRosNamespace('robot1'),
    IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            PathJoinSubstitution([FindPackageShare('robot_bringup'), 'launch', 'robot.launch.py'])
        )
    )
])

robot2_group = GroupAction([
    PushRosNamespace('robot2'),
    IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            PathJoinSubstitution([FindPackageShare('robot_bringup'), 'launch', 'robot.launch.py'])
        )
    )
])
```

This pattern — the same included launch file instantiated twice under different namespaces via `GroupAction`/`PushRosNamespace` — is the standard approach for multi-robot bring-up from a single shared per-robot launch description, rather than duplicating the underlying launch file's contents.

### Installing Launch Files for Discovery

**Python packages (`setup.py`):**

```python
data_files=[
    ('share/' + package_name + '/launch', glob('launch/*.launch.py')),
]
```

**CMake packages (`CMakeLists.txt`):**

```cmake
install(DIRECTORY launch
  DESTINATION share/${PROJECT_NAME}
)
```

Without this installation step, `FindPackageShare` and `ros2 launch <package> <file>` cannot locate the launch file even if it is present and correct in the package's source tree — a build/install configuration issue distinct from any error in the launch file's own logic.

### Composition Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Launch File Composition Tree (svg_diagram)</text>
<rect x="220" y="35" width="200" height="35" class="box" />
<text x="235" y="57" class="txt">bringup.launch.py</text>
<rect x="20" y="100" width="180" height="35" class="box" />
<text x="30" y="122" class="txt">sensors.launch.py</text>
<rect x="230" y="100" width="180" height="35" class="box" />
<text x="245" y="122" class="txt">navigation.launch.py</text>
<rect x="440" y="100" width="180" height="35" class="box" />
<text x="450" y="122" class="txt">visualization.launch.py</text>
<line x1="320" y1="70" x2="110" y2="100" stroke="#38bdf8" />
<line x1="320" y1="70" x2="320" y2="100" stroke="#38bdf8" />
<line x1="320" y1="70" x2="530" y2="100" stroke="#38bdf8" />
<rect x="230" y="160" width="180" height="35" class="box" />
<text x="245" y="182" class="txt">controller.launch.py</text>
<line x1="320" y1="135" x2="320" y2="160" stroke="#38bdf8" />
<rect x="20" y="220" width="600" height="35" class="box" />
<text x="30" y="243" class="txt">launch_arguments={...} propagates values down the include tree</text>
<rect x="20" y="265" width="600" height="30" class="box" />
<text x="30" y="285" class="txt">GroupAction + PushRosNamespace -&gt; multi-instance namespacing</text>
</svg>

### Common Pitfalls

- Forgetting to install the `launch/` directory (missing `data_files` entry or `install(DIRECTORY ...)` call), leaving the launch file undiscoverable via `ros2 launch` despite existing in source
- Not forwarding a needed argument through `launch_arguments={...}` at every level of a multi-layer include chain, causing a CLI override to silently apply only partially through the system
- Assuming `IncludeLaunchDescription` provides process isolation or namespacing by itself — namespacing requires explicit `PushRosNamespace`/`GroupAction`, and process isolation is simply the default (every `Node` is its own OS process regardless of inclusion structure)
- Including the same launch file twice without namespacing (e.g., for a two-robot system) and ending up with name collisions on topics, services, or node names since nothing about plain inclusion deduplicates or renames entities automatically
- Mixing XML/YAML/Python launch file inclusion without verifying that all the substitutions and conditions used are actually supported equivalently across the different launch description source types

[Inference] Feature parity between Python, XML, and YAML launch description formats (particularly for newer substitution types or `OpaqueFunction`-equivalent imperative logic) is not necessarily complete in every ROS2 distribution, so a launch file relying on advanced Python-specific constructs may not have a direct XML/YAML equivalent when interoperability with those formats is required.

**Related Topics**

- `GroupAction`, `PushRosNamespace`, and Multi-Robot Namespacing
- YAML and XML Launch File Syntax
- Parameter File Loading and `params_file` Conventions
- Event Handlers for Coordinated Process Startup/Shutdown
- `ComposableNodeContainer` vs. Standalone Node Launch Composition
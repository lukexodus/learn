## Python Launch File Fundamentals


### Overview

ROS2's launch system replaces ROS1's XML-only `roslaunch` with a Python-based framework (`launch` + `launch_ros`) capable of programmatically describing, configuring, and starting a set of nodes and processes as a single coordinated system. A launch file is not a config file interpreted by a fixed schema — it is executable Python code that constructs and returns a `LaunchDescription` object, giving it full access to conditionals, loops, environment inspection, and arbitrary computation at launch-construction time.

### Minimal Launch File Structure

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_package',
            executable='my_node',
            name='my_node',
            output='screen'
        )
    ])
```

Every launch file must define a `generate_launch_description()` function returning a `LaunchDescription` — this is the entry point `ros2 launch` looks for when invoking the file. The list passed to `LaunchDescription` contains **actions**, the fundamental unit of "things to do" in the launch system.

### Launching

```bash
ros2 launch my_package my_launch_file.launch.py
```

The `.launch.py` suffix is a convention, not a hard requirement, but is expected by tooling and package installation rules (`data_files` entries in `setup.py`, or `install(DIRECTORY launch ...)` in `CMakeLists.txt`) that make launch files discoverable via `ros2 launch <package> <file>`.

### The Node Action

```python
Node(
    package='my_package',
    executable='my_node',
    name='custom_node_name',
    namespace='my_ns',
    output='screen',
    parameters=[{'my_param': 42}],
    remappings=[('/original_topic', '/remapped_topic')],
    arguments=['--ros-args', '--log-level', 'debug'],
)
```

- `package` / `executable` — identifies which built executable to run, resolved via the `ament_index` (same discovery mechanism used by `ros2 run`)
- `name` — overrides the node's default name at runtime (equivalent to `__node:=` remapping)
- `namespace` — prefixes the node's topics/services/parameters with a namespace
- `output='screen'` — routes the node's stdout/stderr to the launch terminal (default behavior otherwise logs to file only, depending on distro defaults)
- `parameters` — a list of dicts and/or YAML file paths, loaded into the node at startup
- `remappings` — a list of `(from, to)` tuples for topic/service/parameter name remapping

### Launch Arguments

`DeclareLaunchArgument` exposes a configurable value that can be overridden from the command line, enabling a single launch file to serve multiple deployment configurations without editing source:

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node

def generate_launch_description():
    use_sim_time = LaunchConfiguration('use_sim_time')

    return LaunchDescription([
        DeclareLaunchArgument(
            'use_sim_time',
            default_value='false',
            description='Use simulation clock if true'),

        Node(
            package='my_package',
            executable='my_node',
            parameters=[{'use_sim_time': use_sim_time}]
        )
    ])
```

```bash
ros2 launch my_package my_launch_file.launch.py use_sim_time:=true
```

`LaunchConfiguration('use_sim_time')` is a **substitution** — a lazily-evaluated placeholder resolved only at launch execution time, not at Python-parse time. This distinction matters: printing a `LaunchConfiguration` object directly in the launch file's Python code yields a substitution object, not the resolved string value, since resolution happens inside the launch runtime's execution context.

### Substitutions

Substitutions are the launch system's mechanism for deferring value resolution until actual launch time, allowing values to depend on other launch arguments, environment variables, or computed paths:

```python
from launch.substitutions import (
    LaunchConfiguration, PathJoinSubstitution, EnvironmentVariable
)
from launch_ros.substitutions import FindPackageShare

config_path = PathJoinSubstitution([
    FindPackageShare('my_package'),
    'config',
    'params.yaml'
])
```

Common substitutions:

- `LaunchConfiguration(name)` — resolves a declared launch argument's current value
- `FindPackageShare(package_name)` — resolves to the installed `share/<package_name>` directory of a package, the standard way to locate config/param files without hardcoding absolute paths
- `PathJoinSubstitution([...])` — joins path segments, itself accepting other substitutions as elements
- `EnvironmentVariable(name)` — resolves an OS environment variable's value
- `TextSubstitution(text=...)` — wraps a literal string as a substitution (often implicit; plain strings are auto-converted where a substitution is expected)

### Including Other Launch Files

Larger systems compose launch files hierarchically via `IncludeLaunchDescription`, avoiding monolithic single-file launch descriptions:

```python
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch_ros.substitutions import FindPackageShare
from launch.substitutions import PathJoinSubstitution

included_launch = IncludeLaunchDescription(
    PythonLaunchDescriptionSource(
        PathJoinSubstitution([
            FindPackageShare('other_package'),
            'launch',
            'other_launch_file.launch.py'
        ])
    ),
    launch_arguments={'use_sim_time': 'true'}.items()
)
```

### Conditional Actions

Actions can be conditionally included based on a launch configuration's resolved value, using `IfCondition` / `UnlessCondition`:

```python
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration

Node(
    package='my_package',
    executable='debug_node',
    condition=IfCondition(LaunchConfiguration('debug_mode'))
)
```

The condition is evaluated at launch time against the resolved substitution — a string `'true'`/`'false'` (launch arguments are always strings unless explicitly cast), which `IfCondition` interprets accordingly.

### Launch System Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Launch File Composition (svg_diagram)</text>
<rect x="20" y="40" width="600" height="35" class="box" />
<text x="30" y="63" class="txt">ros2 launch my_package my_launch_file.launch.py use_sim_time:=true</text>
<rect x="20" y="90" width="280" height="35" class="box" />
<text x="30" y="113" class="txt">generate_launch_description()</text>
<rect x="340" y="90" width="280" height="35" class="box" />
<text x="350" y="113" class="txt">Returns LaunchDescription([...])</text>
<line x1="300" y1="107" x2="340" y2="107" stroke="#38bdf8" />
<rect x="20" y="140" width="180" height="40" class="box" />
<text x="30" y="160" class="txt">DeclareLaunchArgument</text>
<text x="30" y="173" class="txt">(default values)</text>
<rect x="230" y="140" width="180" height="40" class="box" />
<text x="240" y="160" class="txt">Node(...)</text>
<text x="240" y="173" class="txt">(with substitutions)</text>
<rect x="440" y="140" width="180" height="40" class="box" />
<text x="450" y="160" class="txt">IncludeLaunchDescription</text>
<text x="450" y="173" class="txt">(nested launch files)</text>
<rect x="20" y="200" width="600" height="35" class="box" />
<text x="30" y="223" class="txt">Substitutions resolved lazily at launch execution time, not parse time</text>
<rect x="20" y="250" width="600" height="35" class="box" />
<text x="30" y="273" class="txt">Launch system starts/monitors processes; IfCondition gates inclusion</text>
</svg>

### Common Pitfalls

- Treating a `LaunchConfiguration` object as a resolved Python string at parse time (e.g., trying to branch on it with plain `if` statements in `generate_launch_description()`), when it is actually a lazily-resolved substitution requiring `IfCondition`/`UnlessCondition` or `OpaqueFunction` for genuine conditional logic
- Hardcoding absolute file paths to config/param files instead of using `FindPackageShare`, breaking portability across machines and installation prefixes
- Forgetting to install the `launch/` directory in `setup.py` (Python packages) or `CMakeLists.txt`'s `install(DIRECTORY launch ...)` (CMake packages), making the launch file invisible to `ros2 launch` despite existing in the source tree
- Assuming launch arguments have typed values — they are strings by default; numeric or boolean comparisons require explicit conversion or condition substitutions rather than native Python type checks
- Deeply nesting `IncludeLaunchDescription` calls without clear namespace/argument passing conventions, making it difficult to trace which included file ultimately set a given parameter value

[Inference] The default `output` behavior for nodes (whether unset defaults to screen or log-file-only) and certain substitution class names/import paths have shifted somewhat across ROS2 distributions as the launch system has matured, so exact defaults and available substitution classes should be checked against the specific target distribution's `launch`/`launch_ros` package documentation.

**Related Topics**

- `OpaqueFunction` for Imperative Launch-Time Logic
- Event Handlers and Process Lifecycle Actions (`OnProcessExit`, `RegisterEventHandler`)
- Parameter Files (YAML) vs. Inline Parameter Dicts
- `ComposableNodeContainer` and Launch-Time Composition
- Namespacing and Remapping Strategies for Multi-Robot Systems
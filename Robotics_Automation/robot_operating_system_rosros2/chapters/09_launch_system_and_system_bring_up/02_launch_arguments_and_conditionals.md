## Launch Arguments and Conditionals

### Overview

Launch arguments (`DeclareLaunchArgument`) and conditionals (`IfCondition`/`UnlessCondition`) together give a ROS2 launch file the ability to behave as a parameterized, branching system description rather than a fixed sequence of actions. Launch arguments expose command-line-overridable values into the launch graph; conditionals gate whether a given action executes at all, based on the resolved value of a substitution. Both operate on the launch system's **deferred resolution** model — arguments and conditions are not evaluated at Python-parse time, but at actual launch execution time, which is the source of most beginner confusion in this area.

### Declaring Launch Arguments

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration

def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument(
            'use_sim_time',
            default_value='false',
            description='Use simulation (Gazebo) clock if true'),
        DeclareLaunchArgument(
            'robot_name',
            default_value='robot1',
            description='Namespace/identifier for this robot instance'),
        # ... actions referencing LaunchConfiguration('use_sim_time') etc.
    ])
```

Every `DeclareLaunchArgument` produces a value overridable from the CLI:

```bash
ros2 launch my_package bringup.launch.py use_sim_time:=true robot_name:=robot2
```

The `description` field is surfaced by `ros2 launch --show-args <package> <file>`, which lists all declared arguments, their defaults, and descriptions without actually launching anything — a useful discovery step before invoking an unfamiliar launch file.

### LaunchConfiguration: Referencing Argument Values

```python
from launch.substitutions import LaunchConfiguration

use_sim_time = LaunchConfiguration('use_sim_time')
```

`LaunchConfiguration('use_sim_time')` does **not** immediately return `'true'` or `'false'` as a Python string — it returns a `Substitution` object that only resolves to its actual string value when the launch system executes that specific action. This is why the following is a common beginner mistake:

```python
# INCORRECT: this checks the truthiness of the Substitution OBJECT,
# not its eventually-resolved string value — always evaluates True
if LaunchConfiguration('use_sim_time'):
    ...
```

Genuine conditional branching requires either `IfCondition`/`UnlessCondition` attached to an action, or an `OpaqueFunction` that defers actual Python logic until launch execution time (see below).

### IfCondition and UnlessCondition

```python
from launch.conditions import IfCondition, UnlessCondition
from launch_ros.actions import Node

Node(
    package='my_package',
    executable='rviz_node',
    condition=IfCondition(LaunchConfiguration('launch_rviz'))
),
Node(
    package='my_package',
    executable='headless_monitor',
    condition=UnlessCondition(LaunchConfiguration('launch_rviz'))
)
```

`IfCondition` evaluates its substitution's resolved string against a small set of recognized truthy values (`'true'`, `'1'` are treated as true; `'false'`, `'0'` as false — case handling and exact accepted tokens should be verified against the target distribution). `UnlessCondition` is the logical negation, included as an action **only when** the condition evaluates false — a convenient pattern for mutually exclusive alternative node choices without duplicating a `DeclareLaunchArgument`.

### Combining Conditions with PythonExpression

For conditions more complex than a single boolean flag, `PythonExpression` evaluates an arbitrary Python expression string built from substitutions:

```python
from launch.substitutions import PythonExpression

condition=IfCondition(
    PythonExpression([
        "'", LaunchConfiguration('robot_name'), "' == 'robot1' and ",
        LaunchConfiguration('use_sim_time')
    ])
)
```

This constructs and evaluates a Python boolean expression at launch time from concatenated substitution values — powerful but easy to make unreadable; used sparingly and usually reserved for genuinely compound conditions that don't warrant restructuring the launch file's argument structure instead.

### OpaqueFunction: Imperative Logic at Launch Time

When conditional logic needs to do more than gate a single action — e.g., choosing between entirely different sets of nodes, or computing a derived value from an argument — `OpaqueFunction` wraps a Python function that receives the **launch context**, inside which `LaunchConfiguration` values are already resolved to plain strings:

```python
from launch.actions import OpaqueFunction, DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node

def launch_setup(context, *args, **kwargs):
    use_sim_time_str = LaunchConfiguration('use_sim_time').perform(context)
    if use_sim_time_str == 'true':
        return [Node(package='my_package', executable='sim_bridge_node')]
    else:
        return [Node(package='my_package', executable='real_hw_driver_node')]

def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument('use_sim_time', default_value='false'),
        OpaqueFunction(function=launch_setup)
    ])
```

`.perform(context)` is the explicit resolution call — it converts a `Substitution` into its actual string value, but only works correctly when called from within a launch-time execution context (such as inside an `OpaqueFunction`'s callback), not at module-level parse time.

### Argument Resolution Flow

```mermaid
flowchart TD
    A["ros2 launch pkg file.launch.py use_sim_time:=true"] --> B[Parse CLI overrides]
    B --> C[generate_launch_description executes]
    C --> D["DeclareLaunchArgument registers defaults + overrides"]
    D --> E["LaunchDescription entities queued, substitutions still unresolved"]
    E --> F[Launch executor begins processing entities]
    F --> G["IfCondition/UnlessCondition evaluated -> resolved bool"]
    F --> H["OpaqueFunction called -> perform(context) resolves values"]
    G --> I[Action included or skipped]
    H --> I
```

### Nested Arguments Across Included Launch Files

```python
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource

IncludeLaunchDescription(
    PythonLaunchDescriptionSource('/path/to/other.launch.py'),
    launch_arguments={
        'use_sim_time': LaunchConfiguration('use_sim_time'),
        'robot_name': 'fixed_value_override'
    }.items()
)
```

`launch_arguments` on `IncludeLaunchDescription` forwards values — including live `LaunchConfiguration` references from the parent file — into the included file's own `DeclareLaunchArgument` defaults, enabling a top-level launch file to propagate a single flag through several layers of included sub-launch files without each layer needing to independently redeclare and thread the same argument by hand.

### Argument and Conditional Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Argument Resolution (svg_diagram)</text>
<rect x="20" y="40" width="600" height="35" class="box" />
<text x="30" y="63" class="txt">CLI: ros2 launch pkg file.launch.py flag:=true</text>
<rect x="20" y="90" width="280" height="40" class="box" />
<text x="30" y="110" class="txt">DeclareLaunchArgument('flag',</text>
<text x="30" y="123" class="txt">default_value='false')</text>
<rect x="340" y="90" width="280" height="40" class="box" />
<text x="350" y="110" class="txt">LaunchConfiguration('flag')</text>
<text x="350" y="123" class="txt">= unresolved Substitution</text>
<line x1="300" y1="110" x2="340" y2="110" stroke="#38bdf8" />
<rect x="20" y="150" width="280" height="40" class="box" />
<text x="30" y="170" class="txt">IfCondition(...) attached</text>
<text x="30" y="183" class="txt">to Node action</text>
<rect x="340" y="150" width="280" height="40" class="box" />
<text x="350" y="170" class="txt">OpaqueFunction + .perform()</text>
<text x="350" y="183" class="txt">for imperative branching</text>
<rect x="120" y="210" width="400" height="40" class="box" />
<text x="130" y="230" class="txt">Resolved only at launch execution time,</text>
<text x="130" y="243" class="txt">never at Python module-parse time</text>
<line x1="160" y1="190" x2="220" y2="210" stroke="#38bdf8" />
<line x1="480" y1="190" x2="420" y2="210" stroke="#38bdf8" />
</svg>

### Common Pitfalls

- Using a bare Python `if LaunchConfiguration(...):` statement outside an `OpaqueFunction`, which always evaluates truthy since it tests the `Substitution` object's existence, not its resolved value
- Assuming `IfCondition`/`UnlessCondition` perform type-aware boolean parsing — they compare against specific string tokens, so an argument value like `'True'` (capitalized) or `'yes'` may not be recognized as true depending on the exact accepted token set
- Forgetting to forward an argument through `launch_arguments={...}` on every level of `IncludeLaunchDescription` nesting, causing a CLI override at the top level to silently not propagate to a deeply nested included file
- Overusing `PythonExpression` for compound conditions to the point of unreadable string-concatenated logic, when restructuring into an `OpaqueFunction` would be clearer and easier to debug
- Calling `.perform(context)` outside of a valid launch execution context (e.g., at module import time), which fails since no context exists yet to resolve against

[Inference] The exact set of string tokens `IfCondition`/`UnlessCondition` treat as true/false, and whether this evaluation is case-sensitive, are implementation details of the `launch` package that could differ subtly across ROS2 distributions, so argument values intended to drive conditionals should be tested explicitly on the target distribution rather than assumed from general Python truthy conventions.

**Related Topics**

- `OpaqueFunction` and Deferred Execution Context
- `PythonExpression` and Compound Substitution Logic
- Nested Launch File Composition and Argument Propagation
- YAML Parameter Files vs. Launch Argument-Driven Parameters
- `ros2 launch --show-args` and Launch File Introspection
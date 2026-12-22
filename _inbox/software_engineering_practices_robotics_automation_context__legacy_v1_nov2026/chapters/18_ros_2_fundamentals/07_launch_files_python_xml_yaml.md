## Launch Files


### Overview

A **launch file** describes a set of ROS 2 actions (typically starting nodes, setting parameters, remapping names, including other launch files, and reacting to events) that the `ros2 launch` tool executes as one coordinated system. The launch system is implemented by the `launch` package (generic, not ROS-specific) and `launch_ros` (ROS-specific actions such as `Node`, `ComposableNodeContainer`, and `LifecycleNode`).

Three front-end formats exist, all of which are parsed into the same internal representation of **actions**, **substitutions**, **conditions**, and **event handlers**:

| Format | Extension | Strengths | Limitations |
| --- | --- | --- | --- |
| Python | `.launch.py` (convention) | Full programming power, loops, conditionals, complex logic, custom actions | More verbose, can hide logic, harder to statically analyze |
| XML | `.launch.xml` | Declarative, familiar to ROS 1 users, concise | Limited logic, fewer features exposed |
| YAML | `.launch.yaml` | Declarative, concise, easy to generate and diff | Limited logic, fewer features exposed |

[Unverified] Feature parity between the three formats is high but not complete; the set of supported tags and substitutions varies by distribution. Consult the launch documentation for your distribution.

### Launch System Architecture

```mermaid
flowchart TD
    CLI["ros2 launch pkg file [args]"] --> LS["LaunchService"]
    LS --> FE["Frontend parser<br/>(Python / XML / YAML)"]
    FE --> LD["LaunchDescription<br/>(list of entities)"]
    LD --> ACT["Actions<br/>Node, ExecuteProcess, IncludeLaunchDescription,<br/>SetParameter, GroupAction, ..."]
    LD --> SUB["Substitutions<br/>LaunchConfiguration, EnvironmentVariable,<br/>FindPackageShare, PathJoinSubstitution, ..."]
    LD --> COND["Conditions<br/>IfCondition, UnlessCondition"]
    LD --> EH["Event handlers<br/>OnProcessExit, OnProcessStart, OnShutdown, ..."]
    ACT --> PROC["OS processes<br/>(one per node/executable)"]
    PROC --> EV["Events<br/>ProcessStarted, ProcessExited, ..."]
    EV --> EH
```

Key terms:

| Term | Description |
| --- | --- |
| **Action** | A unit of work performed at launch time (start a process, set a parameter, include a file) |
| **Substitution** | A value resolved lazily at launch time (launch argument, env var, package path) |
| **Condition** | A predicate that enables or disables an action |
| **Event** | A notification emitted by the launch system (process started, exited, shutdown) |
| **Event handler** | A registered reaction to an event |
| **Launch argument** | A named, documented value passed on the command line (`name:=value`) |
| **Launch configuration** | The resolved value of a launch argument or a set-by-launch variable |

### Running Launch Files

```bash
ros2 launch <package> <launch_file> [name:=value ...]
ros2 launch my_pkg robot.launch.py use_sim:=true robot_name:=arm1
ros2 launch /absolute/path/to/robot.launch.xml
ros2 launch my_pkg robot.launch.py --show-args       # list declared arguments
ros2 launch my_pkg robot.launch.py --print           # print description without running
ros2 launch my_pkg robot.launch.py --debug           # verbose launch logging
```

`--show-args` (or `-s`) lists arguments with their descriptions and defaults, which is why every argument should be declared with a `description`.

### Installing Launch Files

A launch file is found by `ros2 launch` only if it is installed into the package's `share` directory.

**`ament_cmake`:**

```cmake
install(DIRECTORY launch config
  DESTINATION share/${PROJECT_NAME})
```

**`ament_python` (`setup.py`):**

```python
import os
from glob import glob

data_files=[
    ('share/ament_index/resource_index/packages', ['resource/' + package_name]),
    ('share/' + package_name, ['package.xml']),
    (os.path.join('share', package_name, 'launch'),
        glob('launch/*.launch.py') + glob('launch/*.launch.xml') + glob('launch/*.launch.yaml')),
    (os.path.join('share', package_name, 'config'), glob('config/*.yaml')),
],
```

**`package.xml` dependencies:**

```xml
<exec_depend>ros2launch</exec_depend>
<exec_depend>launch</exec_depend>
<exec_depend>launch_ros</exec_depend>
<!-- XML/YAML frontends -->
<exec_depend>launch_xml</exec_depend>
<exec_depend>launch_yaml</exec_depend>
```

Without `--symlink-install`, edits to launch files require rebuilding so the install-space copy is refreshed.

### Python Launch Files

#### Structure

A Python launch file defines `generate_launch_description()` returning a `LaunchDescription`.

```python
# launch/robot.launch.py
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    pkg_share = get_package_share_directory('my_robot_bringup')
    default_params = os.path.join(pkg_share, 'config', 'controller.yaml')

    robot_name = LaunchConfiguration('robot_name')
    params_file = LaunchConfiguration('params_file')
    use_sim_time = LaunchConfiguration('use_sim_time')

    return LaunchDescription([
        DeclareLaunchArgument(
            'robot_name', default_value='arm1',
            description='Namespace and identifier for this robot'),
        DeclareLaunchArgument(
            'params_file', default_value=default_params,
            description='Path to the controller parameter file'),
        DeclareLaunchArgument(
            'use_sim_time', default_value='false',
            choices=['true', 'false'],
            description='Use simulation clock'),

        Node(
            package='my_robot_control',
            executable='controller',
            name='controller',
            namespace=robot_name,
            output='screen',
            parameters=[params_file, {'use_sim_time': use_sim_time}],
            remappings=[('cmd_vel', 'cmd_vel_nav')],
            arguments=['--ros-args', '--log-level', 'info'],
        ),
    ])
```

#### Core Actions

| Action | Import | Purpose |
| --- | --- | --- |
| `Node` | `launch_ros.actions` | Start a ROS 2 node |
| `LifecycleNode` | `launch_ros.actions` | Start a managed node with lifecycle event support |
| `ComposableNodeContainer` | `launch_ros.actions` | Start a component container with loaded components |
| `LoadComposableNodes` | `launch_ros.actions` | Load components into an existing container |
| `ExecuteProcess` | `launch.actions` | Run any executable (not necessarily a ROS node) |
| `IncludeLaunchDescription` | `launch.actions` | Include another launch file |
| `DeclareLaunchArgument` | `launch.actions` | Declare a command-line argument |
| `SetLaunchConfiguration` | `launch.actions` | Set a configuration value at launch time |
| `SetEnvironmentVariable` | `launch.actions` | Set an environment variable for subsequent actions |
| `SetParameter` | `launch_ros.actions` | Set a parameter for all nodes in scope |
| `SetRemap` | `launch_ros.actions` | Apply a remap to all nodes in scope |
| `PushRosNamespace` | `launch_ros.actions` | Prefix namespace for nodes in a group |
| `GroupAction` | `launch.actions` | Scope a set of actions (namespaces, conditions, remaps) |
| `TimerAction` | `launch.actions` | Delay actions by a period |
| `RegisterEventHandler` | `launch.actions` | Attach event handlers |
| `EmitEvent` | `launch.actions` | Emit an event (for example, shutdown) |
| `LogInfo` | `launch.actions` | Print a message during launch |
| `OpaqueFunction` | `launch.actions` | Run arbitrary Python at launch time |
| `Shutdown` | `launch.actions` | Request launch termination |

#### Node Action Parameters

| Argument | Meaning |
| --- | --- |
| `package`, `executable` | What to run (required) |
| `name` | Node name (overrides the name set in code) |
| `namespace` | Namespace prefix |
| `parameters` | List of dicts and/or YAML file paths; later entries override earlier ones |
| `remappings` | List of `(from, to)` tuples |
| `arguments` | Extra command-line arguments |
| `additional_env` | Environment variables for this process |
| `output` | `'screen'`, `'log'`, or `'both'` |
| `emulate_tty` | Force line-buffered terminal-style output (useful for Python node output) |
| `respawn`, `respawn_delay` | Restart the process when it exits |
| `condition` | `IfCondition` or `UnlessCondition` |
| `prefix` | Command prefix (for example, `'xterm -e'`, `'gdb -ex run --args'`, `'valgrind'`) |
| `on_exit` | Action(s) to run on exit |

#### Substitutions

| Substitution | Purpose | Example |
| --- | --- | --- |
| `LaunchConfiguration('x')` | Value of argument `x` | `LaunchConfiguration('robot_name')` |
| `EnvironmentVariable('HOME', default_value='')` | Environment variable |  |
| `FindPackageShare('pkg')` | Package share directory | `FindPackageShare('my_pkg')` |
| `PathJoinSubstitution([...])` | Join path components | `PathJoinSubstitution([FindPackageShare('my_pkg'), 'config', 'p.yaml'])` |
| `TextSubstitution(text='...')` | Literal text |  |
| `PythonExpression(['...'])` | Evaluate a Python expression | `PythonExpression(["'", mode, "' == 'sim'"])` |
| `Command(['cmd', 'args'])` | Output of a shell command | `Command(['xacro ', urdf_path])` |
| `FindExecutable(name='ros2')` | Path to an executable |  |
| `ThisLaunchFileDir()` | Directory of the current launch file |  |
| `AndSubstitution`, `OrSubstitution`, `NotSubstitution` | Boolean composition | (availability varies by distribution) |

Substitutions are **lazy**: they are resolved when the action executes, not when `generate_launch_description()` runs. Python string operations on a `LaunchConfiguration` object therefore do not work; use `PythonExpression`, `PathJoinSubstitution`, or an `OpaqueFunction` to process values.

#### Conditions

```python
from launch.conditions import IfCondition, UnlessCondition

Node(
    package='rviz2', executable='rviz2',
    condition=IfCondition(LaunchConfiguration('gui')),
)

Node(
    package='my_pkg', executable='sim_bridge',
    condition=UnlessCondition(LaunchConfiguration('hardware')),
)
```

Condition strings accept `true`/`false` (case-insensitive), `1`/`0`, and related spellings.

#### Including Other Launch Files

```python
from launch.actions import IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource, AnyLaunchDescriptionSource
from launch.substitutions import PathJoinSubstitution
from launch_ros.substitutions import FindPackageShare

IncludeLaunchDescription(
    PythonLaunchDescriptionSource(
        PathJoinSubstitution([FindPackageShare('my_nav'), 'launch', 'nav.launch.py'])),
    launch_arguments={
        'use_sim_time': LaunchConfiguration('use_sim_time'),
        'map': '/maps/lab.yaml',
    }.items(),
)
```

`AnyLaunchDescriptionSource` selects the frontend from the file extension, which lets a Python launch file include XML or YAML files (and the reverse).

#### Namespaces and Groups

```python
from launch.actions import GroupAction
from launch_ros.actions import PushRosNamespace, SetRemap, SetParameter

GroupAction(
    actions=[
        PushRosNamespace('robot1'),
        SetParameter(name='use_sim_time', value=True),
        SetRemap(src='scan', dst='lidar/scan'),
        Node(package='my_pkg', executable='driver', name='driver'),
        Node(package='my_pkg', executable='filter', name='filter'),
    ],
    condition=IfCondition(LaunchConfiguration('enable_robot1')),
)
```

Actions inside a `GroupAction` inherit the namespace, parameter, and remap settings; those settings do not leak outside the group (scoped by default). Use `scoped=False` to disable scoping.

#### Delays and Ordering

```python
from launch.actions import TimerAction

TimerAction(period=3.0, actions=[
    Node(package='my_pkg', executable='planner'),
])
```

Timers are a blunt tool: they encode assumptions about startup time. Prefer event handlers or lifecycle transitions where a real readiness signal exists.

#### Event Handlers

```python
from launch.actions import RegisterEventHandler, EmitEvent, LogInfo
from launch.event_handlers import OnProcessExit, OnProcessStart, OnShutdown
from launch.events import Shutdown

driver = Node(package='my_pkg', executable='driver', name='driver')
planner = Node(package='my_pkg', executable='planner', name='planner')

ld = LaunchDescription([
    driver,
    RegisterEventHandler(OnProcessStart(
        target_action=driver,
        on_start=[LogInfo(msg='driver started; starting planner'), planner])),
    RegisterEventHandler(OnProcessExit(
        target_action=driver,
        on_exit=[LogInfo(msg='driver exited'), EmitEvent(event=Shutdown())])),
    RegisterEventHandler(OnShutdown(
        on_shutdown=[LogInfo(msg='shutting down')])),
])
```

`OnProcessStart` fires when the OS process starts, not when the node has completed initialization or discovery. It is not a substitute for a readiness check.

#### Lifecycle Nodes

```python
from launch_ros.actions import LifecycleNode
from launch_ros.events.lifecycle import ChangeState
from launch_ros.event_handlers import OnStateTransition
from lifecycle_msgs.msg import Transition
import launch

node = LifecycleNode(package='my_pkg', executable='managed', name='managed', namespace='')

configure = EmitEvent(event=ChangeState(
    lifecycle_node_matcher=launch.events.matches_action(node),
    transition_id=Transition.TRANSITION_CONFIGURE))

activate_on_inactive = RegisterEventHandler(OnStateTransition(
    target_lifecycle_node=node, goal_state='inactive',
    entities=[EmitEvent(event=ChangeState(
        lifecycle_node_matcher=launch.events.matches_action(node),
        transition_id=Transition.TRANSITION_ACTIVATE))]))

ld = LaunchDescription([node, activate_on_inactive, configure])
```

#### Composable Nodes

```python
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode

ComposableNodeContainer(
    name='vision_container',
    namespace='',
    package='rclcpp_components',
    executable='component_container_mt',     # multi-threaded container
    composable_node_descriptions=[
        ComposableNode(
            package='my_vision', plugin='my_vision::Detector', name='detector',
            parameters=[{'threshold': 0.6}],
            remappings=[('image', '/camera/image_raw')],
            extra_arguments=[{'use_intra_process_comms': True}]),
        ComposableNode(
            package='my_vision', plugin='my_vision::Tracker', name='tracker'),
    ],
    output='screen',
)
```

#### Using `OpaqueFunction` for Logic on Resolved Values

```python
from launch.actions import OpaqueFunction

def launch_setup(context, *args, **kwargs):
    # Resolve substitutions into Python values
    n = int(LaunchConfiguration('num_robots').perform(context))
    nodes = []
    for i in range(n):
        nodes.append(Node(
            package='my_pkg', executable='robot',
            name=f'robot_{i}', namespace=f'robot{i}',
            parameters=[{'id': i}]))
    return nodes

def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument('num_robots', default_value='2'),
        OpaqueFunction(function=launch_setup),
    ])
```

`OpaqueFunction` is the standard way to perform loops, string processing, or file reads that depend on argument values.

#### Loading a URDF with Xacro

```python
from launch.substitutions import Command, PathJoinSubstitution, FindExecutable
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare

robot_description = ParameterValue(
    Command([
        FindExecutable(name='xacro'), ' ',
        PathJoinSubstitution([FindPackageShare('my_description'), 'urdf', 'arm.urdf.xacro']),
        ' ', 'use_sim:=', LaunchConfiguration('use_sim')]),
    value_type=str)

Node(package='robot_state_publisher', executable='robot_state_publisher',
     parameters=[{'robot_description': robot_description}])
```

`ParameterValue(..., value_type=str)` prevents the launch system from trying to parse the XML output as YAML.

### XML Launch Files

#### Basic Structure

```xml
<!-- launch/robot.launch.xml -->
<launch>
  <arg name="robot_name" default="arm1" description="Robot namespace"/>
  <arg name="use_sim_time" default="false" description="Use simulation clock"/>
  <arg name="params_file"
       default="$(find-pkg-share my_robot_bringup)/config/controller.yaml"/>
  <arg name="gui" default="true"/>

  <group>
    <push-ros-namespace namespace="$(var robot_name)"/>
    <set_env name="RCUTILS_COLORIZED_OUTPUT" value="1"/>

    <node pkg="my_robot_control" exec="controller" name="controller" output="screen">
      <param from="$(var params_file)"/>
      <param name="use_sim_time" value="$(var use_sim_time)"/>
      <remap from="cmd_vel" to="cmd_vel_nav"/>
    </node>

    <node pkg="rviz2" exec="rviz2" if="$(var gui)"/>
  </group>

  <include file="$(find-pkg-share my_nav)/launch/nav.launch.py">
    <arg name="use_sim_time" value="$(var use_sim_time)"/>
  </include>
</launch>
```

#### XML Tag Reference

| Tag | Purpose |
| --- | --- |
| `<launch>` | Root element |
| `<arg name= default= description= value= />` | Declare an argument (or set when nested in `<include>`) |
| `<let name= value= />` | Set a launch configuration variable |
| `<node pkg= exec= name= namespace= output= respawn= args= />` | Start a node |
| `<param name= value= />`, `<param from= />` | Inline parameter, or parameter file |
| `<remap from= to= />` | Remapping |
| `<env name= value= />` | Environment variable for this node |
| `<set_env name= value= />` | Set environment variable for scope |
| `<unset_env name= />` | Remove an environment variable |
| `<executable cmd= output= />` | Run a non-ROS executable |
| `<include file= >` | Include another launch file |
| `<group>` | Scope for namespaces, conditions |
| `<push-ros-namespace namespace= />` | Push namespace |
| `<set_remap from= to= />`, `<set_parameter name= value= />` | Scoped remap or parameter |
| `<composable_node_container>` and `<composable_node>` | Composition |
| `<load_composable_node target= >` | Load into an existing container |
| `<timer period= >` | Delayed group |
| `<log message= />` | Log message |

Tag names and attribute spellings have small variations (for example, `exec` versus `executable` in older versions, underscores versus hyphens). [Unverified] Verify exact spellings against the launch XML documentation for your distribution.

#### XML Substitutions

| Syntax | Meaning |
| --- | --- |
| `$(var name)` | Launch configuration value |
| `$(env NAME)` / `$(env NAME default)` | Environment variable |
| `$(optenv NAME default)` | Optional environment variable |
| `$(find-pkg-share pkg)` | Package share directory |
| `$(find-pkg-prefix pkg)` | Package install prefix |
| `$(dirname)` | Directory of the current launch file |
| `$(command 'cmd args')` | Command output |
| `$(eval 'expr')` | Python expression evaluation |
| `$(exec-in-pkg pkg exe)` | Executable path (availability varies) |

Conditions use `if="$(var gui)"` and `unless="$(var headless)"`.

#### XML Composable Nodes Example

```xml
<launch>
  <node_container pkg="rclcpp_components" exec="component_container_mt"
                  name="vision_container" namespace="" output="screen">
    <composable_node pkg="my_vision" plugin="my_vision::Detector" name="detector">
      <param name="threshold" value="0.6"/>
      <remap from="image" to="/camera/image_raw"/>
      <extra_arg name="use_intra_process_comms" value="true"/>
    </composable_node>
  </node_container>
</launch>
```

### YAML Launch Files

#### Basic Structure

```yaml
# launch/robot.launch.yaml
launch:
  - arg:
      name: robot_name
      default: arm1
      description: Robot namespace
  - arg:
      name: use_sim_time
      default: "false"
  - arg:
      name: params_file
      default: $(find-pkg-share my_robot_bringup)/config/controller.yaml

  - group:
      - push-ros-namespace:
          namespace: $(var robot_name)
      - node:
          pkg: my_robot_control
          exec: controller
          name: controller
          output: screen
          param:
            - from: $(var params_file)
            - name: use_sim_time
              value: $(var use_sim_time)
          remap:
            - from: cmd_vel
              to: cmd_vel_nav

  - include:
      file: $(find-pkg-share my_nav)/launch/nav.launch.py
      arg:
        - name: use_sim_time
          value: $(var use_sim_time)
```

YAML launch files use the same tag names and the same `$(...)` substitution syntax as XML. The root key is `launch:` containing a list of entities.

#### YAML Conditions and Composition

```yaml
launch:
  - arg: {name: gui, default: "true"}
  - node:
      pkg: rviz2
      exec: rviz2
      if: $(var gui)
  - node_container:
      pkg: rclcpp_components
      exec: component_container_mt
      name: vision_container
      namespace: ""
      composable_node:
        - pkg: my_vision
          plugin: my_vision::Detector
          name: detector
          param:
            - {name: threshold, value: 0.6}
```

**YAML pitfalls:**

- Quote values such as `"false"`, `"true"`, `"1.0"`, and `""` when a string is intended, because unquoted scalars are parsed into YAML booleans, numbers, or null before launch sees them.
- Indentation errors produce parse errors or silently change structure.

### Format Comparison on the Same Task

| Task | Python | XML | YAML |
| --- | --- | --- | --- |
| Declare argument | `DeclareLaunchArgument('x', default_value='1')` | `<arg name="x" default="1"/>` | `- arg: {name: x, default: "1"}` |
| Use argument | `LaunchConfiguration('x')` | `$(var x)` | `$(var x)` |
| Start node | `Node(package=..., executable=...)` | `<node pkg= exec= />` | `- node: {pkg:, exec:}` |
| Conditional | `condition=IfCondition(...)` | `if="$(var x)"` | `if: $(var x)` |
| Loop over N robots | Python `for` / `OpaqueFunction` | Not supported directly | Not supported directly |
| Include | `IncludeLaunchDescription(...)` | `<include file=/>` | `- include: {file:}` |
| Event handlers | `RegisterEventHandler(...)` | Limited or unsupported | Limited or unsupported |
| Lifecycle transitions | `EmitEvent`, `OnStateTransition` | Limited | Limited |

[Inference] A common team convention is to use XML or YAML for simple bringup files that mostly compose other files, and Python when logic, loops, event handling, or value processing is needed.

### Launch Arguments and Configuration Flow

```mermaid
flowchart LR
    CLI["CLI: name:=value"] --> ARG["DeclareLaunchArgument<br/>(default, choices, description)"]
    ARG --> LC["LaunchConfiguration"]
    LC --> SUBST["Substitutions in<br/>Node / Include / Condition"]
    SUBST --> INC["IncludeLaunchDescription<br/>launch_arguments"]
    INC --> CHILD["Child launch file<br/>DeclareLaunchArgument (same name)"]
    CHILD --> CHILDNODES["Child nodes"]
```

Rules:

- Arguments are **not** global across included files by default. An included file must declare its own arguments, and the parent passes values via `launch_arguments` (Python) or nested `<arg>` tags (XML and YAML).
- An argument passed on the command line to `ros2 launch` applies to the top-level file. Forward it explicitly to included files.
- Argument names are strings; types are not enforced beyond optional `choices`.

### Parameters in Launch

Precedence within a `Node`'s `parameters` list: later items override earlier items. Precedence relative to other sources is documented in the parameters topic: defaults in code are overridden by launch-provided files and dicts, which are in turn overridden by runtime parameter sets.

```python
Node(
    package='my_pkg', executable='node',
    parameters=[
        PathJoinSubstitution([FindPackageShare('my_pkg'), 'config', 'base.yaml']),
        PathJoinSubstitution([FindPackageShare('my_pkg'), 'config', [LaunchConfiguration('robot'), '.yaml']]),
        {'speed_limit': LaunchConfiguration('speed_limit')},
    ],
)
```

Launch substitutions produce strings. The launch system converts the string to a typed parameter value by YAML-style evaluation; to force a string type (for example, an all-digit identifier), wrap with `ParameterValue(value, value_type=str)`.

### Organizing Launch Files in a Project



```
my_robot_bringup/
├── launch/
│   ├── robot.launch.py            # top-level entry point
│   ├── drivers.launch.py          # hardware or simulated drivers
│   ├── navigation.launch.yaml     # includes nav stack
│   └── perception.launch.xml
├── config/
│   ├── base.yaml
│   ├── robot_a.yaml
│   └── robot_b.yaml
├── rviz/
│   └── default.rviz
└── package.xml
```

**Key Points**

- Keep one top-level launch file per deployment scenario (real robot, simulation, test rig) that composes smaller launch files.
- Give each included file a single responsibility and a small set of documented arguments.
- Keep parameter values in YAML config files, not hardcoded in launch files.
- Place launch files in a `*_bringup` package so that description and implementation packages stay free of deployment decisions.

### Debugging and Introspection

```bash
ros2 launch my_pkg robot.launch.py --show-args
ros2 launch my_pkg robot.launch.py --print
ros2 launch my_pkg robot.launch.py --debug
ros2 node list
ros2 param dump /controller
ros2 topic info -v /cmd_vel
ros2 run rqt_graph rqt_graph
```

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| `file not found` from `ros2 launch` | Launch file not installed, or workspace not sourced | Check the `install(DIRECTORY ...)` rule or `data_files`; source the workspace |
| Changes to launch file ignored | Install-space copy is stale | Rebuild, or use `--symlink-install` |
| Node starts with wrong parameters | Node name in YAML does not match the `name`/`namespace` set in launch | Use `/**` wildcards or the fully qualified name; check `ros2 param list` |
| `LaunchConfiguration` used in an f-string or `+` and produces garbage | Substitutions are lazy objects | Use `PathJoinSubstitution`, `TextSubstitution`, `PythonExpression`, or `OpaqueFunction` |
| Node output missing or delayed | Output buffering | Set `output='screen'` and `emulate_tty=True`; for Python nodes also consider `PYTHONUNBUFFERED=1` |
| Argument not passed to included file | Argument not forwarded | Add `launch_arguments` or nested `<arg>` |
| All-digit string parameter parsed as int | YAML-style conversion | Wrap with `ParameterValue(..., value_type=str)` |
| YAML launch booleans misinterpreted | Unquoted scalars | Quote string values |
| Duplicate node names | Same node launched twice without distinct names or namespaces | Set `name` and `namespace` or use `PushRosNamespace` |
| Process does not exit on Ctrl-C | Child ignores SIGINT | Check node signal handling; launch escalates to SIGTERM and SIGKILL after timeouts |

### Shutdown and Process Behavior

- Pressing Ctrl-C sends SIGINT to child processes; the launch system escalates to SIGTERM and then SIGKILL after configurable timeouts (`sigterm_timeout` and `sigkill_timeout` on `ExecuteProcess` and `Node`, default values vary by version).
- `respawn=True` restarts a process that exits; pair with `respawn_delay` to avoid tight crash loops.
- `on_exit` handlers or `OnProcessExit` with `Shutdown()` make a critical node's exit terminate the entire launch.

### Testing Launch Files

#### Static Check: Launch File Parses

```python
# test/test_launch_files.py
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchService
from launch.launch_description_sources import AnyLaunchDescriptionSource


def test_launch_description_loads():
    path = os.path.join(get_package_share_directory('my_robot_bringup'),
                        'launch', 'robot.launch.py')
    source = AnyLaunchDescriptionSource(path)
    desc = source.get_launch_description(LaunchService().context)
    assert desc is not None
```

#### Integration Test with `launch_testing`

```python
import unittest
import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import launch_testing.asserts
import pytest


@pytest.mark.launch_test
def generate_test_description():
    node = launch_ros.actions.Node(
        package='demo_nodes_cpp', executable='talker', name='talker')
    return launch.LaunchDescription([
        node,
        launch_testing.actions.ReadyToTest(),
    ]), {'talker': node}


class TestTalkerOutput(unittest.TestCase):
    def test_prints_publishing(self, proc_output):
        proc_output.assertWaitFor('Publishing', timeout=10)


@launch_testing.post_shutdown_test()
class TestExit(unittest.TestCase):
    def test_exit_code(self, proc_info):
        launch_testing.asserts.assertExitCodes(proc_info)
```

Register in CMake:

```cmake
find_package(launch_testing_ament_cmake REQUIRED)
add_launch_test(test/test_talker.py)
```

### Security and Reliability Considerations

- `Command` substitutions and `OpaqueFunction` execute arbitrary commands and code at launch time; treat launch files from untrusted sources as executable code.
- Avoid embedding credentials in launch files or YAML; use environment variables or secret stores, and do not commit them.
- Pin node and package versions through the workspace's dependency manifests rather than relying on launch-time behavior.

### Best Practices

**Key Points**

- Declare every argument with a `description` and, where applicable, `choices`, so `--show-args` is useful documentation.
- Prefer substitutions (`FindPackageShare`, `PathJoinSubstitution`) over hardcoded absolute paths.
- Keep launch files thin: composition and wiring only, with configuration in YAML parameter files.
- Use `GroupAction` with `PushRosNamespace` for multi-robot setups rather than duplicating files.
- Use event handlers or lifecycle transitions for ordering when a readiness signal exists; use `TimerAction` only as a last resort.
- Give every node an explicit `name` (and `namespace` where relevant) to make parameters, remaps, and logs predictable.
- Set `output='screen'` (and `emulate_tty=True` where needed) during development for visible logs.
- Standardize on one format per project for top-level files, and document the convention.
- Test that every launch file loads in CI, and add `launch_testing` tests for critical bringup paths.

### Conclusion

Launch files are the composition layer of a ROS 2 system: they declare which nodes run, how they are named, configured, connected, and ordered, and how the system reacts to process events. Python launch files provide full programmability, while XML and YAML offer concise declarative alternatives built on the same underlying actions and substitutions. Clear arguments, YAML-based configuration, scoped namespaces, and automated launch tests make bringup reproducible and maintainable across simulation, test rigs, and hardware.

### Related Topics

- Composable nodes and component containers in launch
- Lifecycle management and orchestrated bringup
- Parameters and dynamic reconfiguration
- `launch_testing` and integration testing strategies
- Multi-robot launch patterns and namespacing
- `RewrittenYaml` and Nav2-style launch patterns
- `ros2_control` controller spawner launch sequences
- Custom launch actions, substitutions, and event handlers
- Launching under `systemd`, containers, and supervisors
- Logging configuration (`RCUTILS_LOGGING_*` variables) and log levels from launch
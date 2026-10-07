## Package Structure and Launch Systems


### Conceptual Overview

A ROS 2 package is the fundamental unit of software organization and distribution — a directory containing a manifest, source code, and (depending on build type) compiled or interpreted artifacts, all discoverable and buildable through the `colcon` build tool and `ament` build system. A launch system, distinct from packages themselves, is the mechanism by which multiple nodes across multiple packages are started together, configured, and composed into a running robot software system. Together, package structure and launch systems answer two separate but related questions: how is code organized and built, and how is a running system assembled from that code at runtime.

### Package Structure: Build Types

ROS 2 supports two primary package build types, distinguished by their manifest and build configuration:

- **`ament_cmake`**: C++ (or mixed C++/Python) packages, built via CMake with `ament` extensions. The package manifest is `package.xml`, and build instructions live in `CMakeLists.txt`.
- **`ament_python`**: Pure Python packages, using a `setup.py`/`setup.cfg` (or `pyproject.toml`-based) Python packaging structure alongside the same `package.xml` manifest, without requiring a CMake build step.

### Canonical Package Layout (ament_python)

```plaintext
my_robot_pkg/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/
│   └── my_robot_pkg
├── my_robot_pkg/
│   ├── __init__.py
│   ├── my_node.py
│   └── my_other_node.py
├── launch/
│   └── my_robot_launch.py
├── config/
│   └── params.yaml
└── test/
    └── test_my_node.py
```

### Canonical Package Layout (ament_cmake)

```plaintext
my_robot_pkg/
├── package.xml
├── CMakeLists.txt
├── include/
│   └── my_robot_pkg/
│       └── my_node.hpp
├── src/
│   └── my_node.cpp
├── launch/
│   └── my_robot_launch.py
├── config/
│   └── params.yaml
├── urdf/
│   └── robot.urdf.xacro
└── test/
    └── test_my_node.cpp
```

### The package.xml Manifest

Regardless of build type, every package declares its identity and dependencies in `package.xml`:

```xml
<?xml version="1.0"?>
<package format="3">
  <name>my_robot_pkg</name>
  <version>0.1.0</version>
  <description>Example robot control package</description>
  <maintainer email="dev@example.com">Dev Name</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>sensor_msgs</depend>
  <depend>geometry_msgs</depend>

  <exec_depend>launch_ros</exec_depend>

  <test_depend>ament_lint_auto</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

Dependency tags distinguish build-time-only dependencies (`build_depend`), runtime-only dependencies (`exec_depend`), and dependencies needed at both stages (`depend`), which `rosdep` and `colcon` use to resolve build order and required system packages across a workspace.

### Workspace and Build Structure

Packages are organized into a **workspace** — typically a directory with a `src/` subdirectory containing one or more package directories (often as separate git repositories or submodules), built collectively with `colcon build`. This produces `build/`, `install/`, and `log/` directories at the workspace root, with the `install/` directory containing the sourceable overlay (`install/setup.bash`) that makes the workspace's packages available on the ROS 2 environment.

```mermaid
flowchart TB
    A[Workspace root] --> B[src/]
    A --> C[build/ - generated]
    A --> D[install/ - generated]
    A --> E[log/ - generated]

    B --> F[package_one/]
    B --> G[package_two/]
    B --> H[package_three/]

    F --> I[package.xml + CMakeLists.txt or setup.py]
    G --> I
    H --> I

    D --> J[install/setup.bash - sourced to activate workspace overlay]
```

### Launch Systems: Purpose and Design

A launch file exists to start, configure, and coordinate multiple nodes — potentially from multiple packages — as a single logical operation, rather than requiring each node to be manually started with `ros2 run` and manually configured with correct parameters and remappings. ROS 2's launch system (`launch` and `launch_ros`) is itself a Python-based framework, meaning launch files are Python scripts that construct and return a `LaunchDescription` object describing what to start and how.

### Minimal Launch File Example

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_robot_pkg',
            executable='my_node',
            name='my_node_instance',
            output='screen',
            parameters=[{'update_rate': 20.0}],
        ),
        Node(
            package='my_robot_pkg',
            executable='my_other_node',
            name='my_other_node_instance',
            output='screen',
            remappings=[('/input_topic', '/sensor/scan')],
        ),
    ])
```

### Composable Launch Patterns

Real-world launch files rarely stand alone; they typically compose smaller launch files together and parameterize behavior via launch arguments, allowing the same launch file to serve development, simulation, and production deployment with different configuration.

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node
import os
from ament_index_python.packages import get_package_share_directory

def generate_launch_description():
    use_sim_time = LaunchConfiguration('use_sim_time')

    declare_use_sim_time = DeclareLaunchArgument(
        'use_sim_time',
        default_value='false',
        description='Use simulation clock if true'
    )

    nav2_bringup = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            os.path.join(
                get_package_share_directory('nav2_bringup'),
                'launch', 'navigation_launch.py'
            )
        ),
        launch_arguments={'use_sim_time': use_sim_time}.items()
    )

    robot_state_publisher = Node(
        package='robot_state_publisher',
        executable='robot_state_publisher',
        parameters=[{'use_sim_time': use_sim_time}],
    )

    return LaunchDescription([
        declare_use_sim_time,
        nav2_bringup,
        robot_state_publisher,
    ])
```

Key building blocks in this pattern:

- **`DeclareLaunchArgument`**: Exposes a command-line-overridable parameter to the launch file (e.g., `ros2 launch my_pkg my_launch.py use_sim_time:=true`).
- **`LaunchConfiguration`**: A substitution referencing a declared launch argument's current value, resolved at launch time rather than at file-authoring time.
- **`IncludeLaunchDescription`**: Composes another package's launch file into this one, forwarding relevant launch arguments — this is how large systems (e.g., a full Nav2 bringup, as covered under navigation stack fundamentals) are assembled from smaller, independently maintained launch files.

### Launch System Architecture

```mermaid
flowchart TB
    A[ros2 launch my_pkg top_level_launch.py arg:=value] --> B[LaunchDescription: Python object]

    B --> C[DeclareLaunchArgument entries]
    B --> D[Node actions]
    B --> E[IncludeLaunchDescription: nested launch files]
    B --> F[Other Actions: TimerAction, GroupAction, etc.]

    E --> G[Included package's own LaunchDescription]
    G --> H[Further nested Node / Include actions]

    D --> I[Process spawned: package + executable]
    H --> I

    C -.resolved via LaunchConfiguration.-> D
    C -.resolved via LaunchConfiguration.-> E
```

### Parameter Files vs. Inline Parameters

Rather than specifying every node parameter inline in the launch file (which becomes unwieldy for nodes with many parameters), it is common practice to externalize parameters into a YAML file loaded at launch:

```yaml
# config/params.yaml
my_node_instance:
  ros__parameters:
    update_rate: 20.0
    frame_id: "base_link"
    use_sim_time: false
```

```python
Node(
    package='my_robot_pkg',
    executable='my_node',
    name='my_node_instance',
    parameters=[os.path.join(
        get_package_share_directory('my_robot_pkg'), 'config', 'params.yaml'
    )],
)
```

This separation allows parameter tuning without touching launch file source, and allows the same launch file to load different parameter sets (e.g., per-robot calibration values) by varying only which YAML file path is passed in.

### Practical Design Guidance

1. Keep one package's launch files focused on that package's own nodes, and compose larger systems via `IncludeLaunchDescription` rather than duplicating another package's node-starting logic.
2. Externalize tunable parameters to YAML config files rather than hardcoding them inline, especially for nodes with more than a handful of parameters.
3. Use `DeclareLaunchArgument` for anything that legitimately varies between deployments (simulation vs. real hardware, robot namespace, sim-time flag) rather than maintaining separate near-duplicate launch files for each variant.
4. Respect the `build_depend`/`exec_depend`/`depend` distinction in `package.xml` — overly broad `depend` tags on packages only needed at build time unnecessarily bloat runtime dependency resolution.
5. Follow the standard directory conventions (`launch/`, `config/`, `urdf/`) even though they are not strictly enforced, since tooling and community expectations (and colleagues reading the repository) assume this layout.

**Related Topics / Next Steps:**

- ROS2 architecture and DDS communication (what the launched nodes ultimately communicate over)
- Nodes, topics, services, and actions (the primitives instantiated by launch-file Node actions)
- URDF and robot description formats (typically loaded via a dedicated launch file argument)
- colcon build system and workspace overlay management
- ros2_control launch integration for hardware/simulation switching
- Parameter YAML file structure and namespacing conventions
- Composable nodes and component container launch patterns
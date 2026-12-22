## Workspaces, Overlays, and Packages


### Overview

ROS 2 organizes software around three related concepts:

- **Package**: the smallest unit of build, distribution, and release. A package bundles source code, interfaces, launch files, configuration, and metadata.
- **Workspace**: a directory tree containing one or more packages that are built together with `colcon`.
- **Overlay**: a workspace layered on top of another workspace (the **underlay**) so that its packages shadow those of the same name below it, without modifying the underlay.

The environment mechanism that makes these layers work is **sourcing** a setup script, which prepends install prefixes to variables such as `AMENT_PREFIX_PATH`, `CMAKE_PREFIX_PATH`, `PATH`, `LD_LIBRARY_PATH`, and `PYTHONPATH`. Exact variable contents and ordering may vary by ROS 2 distribution, platform, and shell.

### Packages

#### What a Package Contains

A ROS 2 package is identified by a `package.xml` manifest and a build-system-specific file. Typical contents:

| Item | Purpose |
| --- | --- |
| `package.xml` | Metadata, dependencies, maintainers, license, build type |
| `CMakeLists.txt` | Build rules for `ament_cmake` packages |
| `setup.py`, `setup.cfg`, `resource/<pkg>` | Build rules and ament index marker for `ament_python` packages |
| `src/`, `include/<pkg>/` | C++ sources and public headers |
| `<pkg>/` (Python module dir) | Python sources |
| `launch/` | Launch files (Python, XML, YAML) |
| `config/` | Parameter YAML files |
| `msg/`, `srv/`, `action/` | Interface definitions |
| `urdf/`, `meshes/`, `rviz/` | Robot description and visualization assets |
| `test/` | Unit and integration tests |

#### Build Types

The `<export><build_type>` tag in `package.xml` selects how `colcon` builds the package:

- `ament_cmake`: C++ packages, and packages that generate interfaces.
- `ament_python`: pure Python packages built with setuptools.
- `cmake`: plain CMake packages (no ament macros).

#### Package Manifest (`package.xml`, format 3)

```xml
<?xml version="1.0"?>
<?xml-model href="http://download.ros.org/schema/package_format3.xsd" schematypens="http://www.w3.org/2001/XMLSchema"?>
<package format="3">
  <name>robot_arm_controller</name>
  <version>0.1.0</version>
  <description>Joint-level controller for a 6-DOF robot arm</description>
  <maintainer email="dev@example.com">Robotics Team</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>sensor_msgs</depend>
  <depend>std_msgs</depend>

  <exec_depend>robot_arm_description</exec_depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

#### Dependency Tags

| Tag | Meaning |
| --- | --- |
| `<depend>` | Shorthand for build, build_export, and exec dependency |
| `<build_depend>` | Needed to compile this package |
| `<build_export_depend>` | Needed by packages that compile against this package's headers |
| `<exec_depend>` | Needed at runtime |
| `<buildtool_depend>` | Build tool (e.g., `ament_cmake`) |
| `<test_depend>` | Needed only for tests |
| `<doc_depend>` | Needed only for documentation |

Dependency keys are resolved by `rosdep` against the rosdep database to system packages (apt, pip, etc.) or to other ROS packages.

#### Creating Packages

```bash
cd ~/ros2_ws/src

# C++ package with an executable node
ros2 pkg create --build-type ament_cmake --node-name arm_node \
  --dependencies rclcpp sensor_msgs robot_arm_controller

# Python package with an executable node
ros2 pkg create --build-type ament_python --node-name arm_node \
  --dependencies rclpy sensor_msgs robot_arm_py
```

#### Minimal `ament_cmake` Package

```cmake
cmake_minimum_required(VERSION 3.8)
project(robot_arm_controller)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(sensor_msgs REQUIRED)

add_executable(arm_node src/arm_node.cpp)
ament_target_dependencies(arm_node rclcpp sensor_msgs)

install(TARGETS arm_node
  DESTINATION lib/${PROJECT_NAME})

install(DIRECTORY launch config
  DESTINATION share/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
```

Note: in newer distributions, `target_link_libraries` with imported targets (e.g., `rclcpp::rclcpp`) is the recommended approach, and `ament_target_dependencies` may be deprecated. Check the documentation for your distribution.

#### Minimal `ament_python` Package

```python
# setup.py
from setuptools import find_packages, setup
import os
from glob import glob

package_name = 'robot_arm_py'

setup(
    name=package_name,
    version='0.1.0',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages',
            ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
        (os.path.join('share', package_name, 'launch'), glob('launch/*.py')),
        (os.path.join('share', package_name, 'config'), glob('config/*.yaml')),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='Robotics Team',
    maintainer_email='dev@example.com',
    description='Python arm controller',
    license='Apache-2.0',
    entry_points={
        'console_scripts': [
            'arm_node = robot_arm_py.arm_node:main',
        ],
    },
)
```

#### The Ament Index

When a package installs, it drops a marker file under `share/ament_index/resource_index/packages/<pkg>`. Tools such as `ros2 pkg list`, `ros2 run`, and `ros2 launch` locate packages by searching each prefix in `AMENT_PREFIX_PATH` for these markers. Functions like `get_package_share_directory()` (Python) or `ament_index_cpp::get_package_share_directory()` (C++) use the same index.

```python
from ament_index_python.packages import get_package_share_directory
import os

share = get_package_share_directory('robot_arm_controller')
params = os.path.join(share, 'config', 'params.yaml')
```

### Workspaces

#### Canonical Layout



```
ros2_ws/
├── src/                 # Source space: you author packages here
│   ├── robot_arm_controller/
│   └── robot_arm_description/
├── build/               # Build space: intermediate artifacts (per package)
├── install/             # Install space: final artifacts + setup scripts
│   ├── setup.bash
│   ├── local_setup.bash
│   ├── setup.sh, setup.zsh, setup.ps1 ...
│   └── robot_arm_controller/
└── log/                 # Build logs
```

The three generated directories are created by `colcon build` and are normally excluded from version control.

#### Spaces

| Space | Directory | Role |
| --- | --- | --- |
| Source | `src/` | Human-authored package sources |
| Build | `build/` | CMake/setuptools intermediates, isolated per package |
| Install | `install/` | Files placed by `install()` rules; this is what you source |
| Log | `log/` | Timestamped build logs, `latest_build` symlink |

#### Creating and Building a Workspace

```bash
# 1. Create the workspace
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws

# 2. Populate src/ (example: clone a repository)
git clone https://github.com/example/robot_arm.git src/robot_arm

# 3. Install dependencies declared in package.xml files
sudo rosdep init        # once per machine, if not yet initialized
rosdep update
rosdep install --from-paths src --ignore-src -r -y

# 4. Build
colcon build --symlink-install

# 5. Source the result (in a fresh shell, after sourcing the underlay)
source install/setup.bash
```

#### Common `colcon` Options

| Command | Effect |
| --- | --- |
| `colcon build --symlink-install` | Symlinks Python sources, launch files, and config files into `install/` so edits take effect without rebuilding |
| `colcon build --packages-select pkg_a` | Build only the named packages |
| `colcon build --packages-up-to pkg_a` | Build `pkg_a` and all its dependencies |
| `colcon build --packages-above pkg_a` | Build `pkg_a` and everything that depends on it |
| `colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release` | Pass CMake arguments |
| `colcon build --event-handlers console_direct+` | Stream compiler output live |
| `colcon build --parallel-workers 4` | Limit parallel package builds |
| `colcon test` | Run tests for built packages |
| `colcon test-result --verbose` | Show test failures |
| `colcon list` | List discovered packages |
| `colcon graph` | Print the package dependency graph |

`--symlink-install` does not help C++ sources: compiled artifacts must still be rebuilt.

#### Dependency Ordering

`colcon` parses the dependency tags in each `package.xml`, builds a topological order, and builds independent packages in parallel. A missing or wrong dependency tag can cause intermittent build failures that depend on scheduling order.

### Underlays and Overlays

#### Concepts

- **Underlay**: a workspace or installation that is sourced first, providing base packages (for example, the system ROS 2 installation at `/opt/ros/<distro>`).
- **Overlay**: a workspace sourced afterward, layered on top. If the overlay contains a package with the same name as one in the underlay, the overlay's version takes precedence.

Because `setup.bash` of an overlay *prepends* its prefix to `AMENT_PREFIX_PATH`, package lookup finds the overlay first.

#### Layering Diagram

```mermaid
flowchart BT
    A["/opt/ros/distro (underlay)<br/>rclcpp, nav2, tf2, ..."] --> B["~/base_ws/install (overlay of A, underlay of C)<br/>shared drivers, forks"]
    B --> C["~/dev_ws/install (overlay)<br/>your packages, patched nav2"]
    C --> D["Shell environment<br/>AMENT_PREFIX_PATH = dev_ws : base_ws : /opt/ros/distro"]
```

#### Workflow

```bash
# Underlay: the distribution
source /opt/ros/<distro>/setup.bash

# Build the overlay workspace
cd ~/dev_ws
colcon build --symlink-install

# Activate the overlay (open a NEW terminal first, then source the underlay,
# then the overlay)
source /opt/ros/<distro>/setup.bash
source ~/dev_ws/install/local_setup.bash
```

#### `setup.bash` vs `local_setup.bash`

| Script | Behavior |
| --- | --- |
| `install/setup.bash` | Sources the setup scripts of all underlays recorded at build time, then this workspace |
| `install/local_setup.bash` | Sources only this workspace's prefix; does not source its underlays |

Use `local_setup.bash` when you want explicit control over which underlays are active, or to avoid re-sourcing the same underlay repeatedly.

#### The Build-Time Environment Matters

`colcon` records the environment's prefix chain when it builds. A workspace built in a shell that had an underlay sourced treats that underlay as its dependency. To avoid accidental linkage, build in a clean shell where only the intended underlays are sourced.

#### Verifying Active Layers

```bash
echo $AMENT_PREFIX_PATH | tr ':' '\n'
echo $CMAKE_PREFIX_PATH | tr ':' '\n'

ros2 pkg prefix nav2_bringup          # Which prefix provides this package?
ros2 pkg list | sort | head
ros2 pkg executables robot_arm_controller
```

If `ros2 pkg prefix` reports your workspace's `install/` directory for a package that also exists in `/opt/ros/<distro>`, the overlay is shadowing the underlay as intended.

#### Overriding a System Package

Example: patch a package shipped with the distribution.

```bash
mkdir -p ~/patched_ws/src
cd ~/patched_ws/src
git clone -b <matching-branch> https://github.com/ros-navigation/navigation2.git
# Edit only what you need, optionally leaving only the package(s) to override

cd ~/patched_ws
source /opt/ros/<distro>/setup.bash
rosdep install --from-paths src --ignore-src -r -y
colcon build --packages-up-to nav2_bt_navigator --symlink-install
source install/local_setup.bash
```

Keep the overlay branch aligned with the distribution's release to maintain ABI and interface compatibility. [Inference] Overriding a package but not the packages that link against it can cause ABI mismatches; rebuild dependents with `--packages-above` when the override changes public headers or interfaces.

#### Shadowing Pitfalls

| Symptom | Likely Cause | Mitigation |
| --- | --- | --- |
| Old behavior persists after rebuild | Shell sourced before build finished, or stale overlay earlier in path | Open a fresh terminal and re-source |
| `Package not found` | Workspace not sourced, or sourced in a different terminal | Source `install/setup.bash` and check `AMENT_PREFIX_PATH` |
| Duplicate package warnings | Same package name in multiple `src/` directories | Remove the duplicate or use `COLCON_IGNORE` |
| Mysterious link errors | Workspace built against a different underlay than the one now sourced | Clean rebuild in a clean shell |
| Wrong overlay wins | Sourcing order reversed | Source underlays first, overlays last |

### Multi-Workspace Strategies

#### Chained Workspaces



```
/opt/ros/<distro>   (binary install, apt)
      ▲
~/vendor_ws         (third-party drivers built from source, rarely changes)
      ▲
~/app_ws            (your application packages, changes constantly)
```

Benefits: fast incremental builds for `app_ws`, isolation of rarely changing code, and a clear ownership boundary. Build and source in order, and source `app_ws` last.

#### Ignoring Packages

Place an empty `COLCON_IGNORE` file in a directory to exclude it from discovery:

```bash
touch src/experimental_pkg/COLCON_IGNORE
```

#### Metapackages

A package containing only `package.xml` (and a minimal build file) whose `<exec_depend>` entries pull in a group of packages.

```xml
<package format="3">
  <name>robot_arm_bringup_meta</name>
  <version>0.1.0</version>
  <description>Metapackage grouping arm packages</description>
  <maintainer email="dev@example.com">Robotics Team</maintainer>
  <license>Apache-2.0</license>
  <buildtool_depend>ament_cmake</buildtool_depend>
  <exec_depend>robot_arm_controller</exec_depend>
  <exec_depend>robot_arm_description</exec_depend>
  <export><build_type>ament_cmake</build_type></export>
</package>
```

### Project Organization Conventions

A common split for robotics projects:

| Package Suffix | Contents |
| --- | --- |
| `_msgs` / `_interfaces` | `.msg`, `.srv`, `.action` definitions only (keeps interface dependencies light) |
| `_description` | URDF/Xacro, meshes, RViz configs |
| `_bringup` | Launch files and system-level configuration |
| `_driver` | Hardware interface nodes |
| `_control` | Controllers and control logic |
| `_navigation` / `_planning` | Higher-level autonomy |
| `_tests` / `_integration` | Integration and system tests |

Keeping interfaces in dedicated packages prevents circular dependencies and lets downstream packages depend on messages without pulling in implementation code.

### Interface Packages



```
robot_arm_interfaces/
├── CMakeLists.txt
├── package.xml
├── msg/JointCommand.msg
└── srv/SetMode.srv
```

```cmake
find_package(rosidl_default_generators REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/JointCommand.msg"
  "srv/SetMode.srv"
  DEPENDENCIES std_msgs
)

ament_export_dependencies(rosidl_default_runtime)
```

```xml
<buildtool_depend>rosidl_default_generators</buildtool_depend>
<exec_depend>rosidl_default_runtime</exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
```

### Testing Within Workspaces

```bash
colcon build --packages-select robot_arm_controller
colcon test --packages-select robot_arm_controller
colcon test-result --verbose
```

Test output is written to `build/<pkg>/test_results/` and `log/`. Linters registered through `ament_lint_auto` (e.g., `ament_cppcheck`, `ament_flake8`, `ament_copyright`) run as tests.

### Reproducibility and CI

#### Repository Manifests with `vcstool`

```yaml
# robot_arm.repos
repositories:
  robot_arm:
    type: git
    url: https://github.com/example/robot_arm.git
    version: main
  vendor_driver:
    type: git
    url: https://github.com/example/vendor_driver.git
    version: v1.4.2
```

```bash
mkdir -p ~/ros2_ws/src && cd ~/ros2_ws
vcs import src < robot_arm.repos
```

Pin `version` to tags or commit hashes for reproducible builds.

#### Example CI Script

```bash
#!/usr/bin/env bash
set -euo pipefail

source /opt/ros/${ROS_DISTRO}/setup.bash
rosdep update
rosdep install --from-paths src --ignore-src -r -y
colcon build --event-handlers console_cohesion+ \
  --cmake-args -DCMAKE_BUILD_TYPE=Release
colcon test
colcon test-result --verbose
```

#### Container-Based Workspaces

```dockerfile
FROM ros:humble-ros-base
WORKDIR /ws
COPY src src
RUN apt-get update && rosdep install --from-paths src --ignore-src -r -y \
    && rm -rf /var/lib/apt/lists/*
RUN . /opt/ros/humble/setup.sh && colcon build --merge-install
RUN echo 'source /ws/install/setup.bash' >> /root/.bashrc
```

Replace `humble` with your target distribution. `--merge-install` places all packages into a single `install/` prefix, which shortens environment variables but removes per-package isolation.

### Isolated vs Merged Install

| Mode | Command | Result |
| --- | --- | --- |
| Isolated (default) | `colcon build` | `install/<pkg>/` per package; longer path variables, strong isolation |
| Merged | `colcon build --merge-install` | Single `install/` prefix; shorter paths, possible file collisions between packages |

### Debugging Workspace Problems

```bash
# Which package is being used, and from where?
ros2 pkg prefix <pkg>

# Are there conflicting copies?
colcon list --paths-only | sort | uniq -d
colcon list --names-only | sort | uniq -d

# Inspect the dependency graph
colcon graph
colcon graph --dot | dot -Tpng -o graph.png

# Rebuild cleanly
rm -rf build install log
colcon build --symlink-install

# Check executables registered by a package
ros2 pkg executables <pkg>

# Environment sanity check
printenv | grep -E 'AMENT|CMAKE_PREFIX|ROS_'
ros2 doctor
```

### Best Practices

**Key Points**

- Source the underlay first, build the overlay in a clean shell, and source the overlay last.
- Keep one underlay per concern (distribution, vendor code, application code) to shorten rebuilds.
- Never source more than one workspace at build time unless it is intentionally an underlay.
- Declare every dependency in `package.xml` and run `rosdep` so builds are reproducible across machines.
- Prefer `--symlink-install` for Python and resource-heavy development; do clean rebuilds before releases.
- Separate interface packages from implementation packages.
- Do not commit `build/`, `install/`, or `log/`.
- Do not add `source install/setup.bash` for multiple unrelated workspaces to `~/.bashrc`; this causes unpredictable shadowing.
- Pin source dependencies (tags or commits) in `.repos` files.

### Worked Example: Overlay Patch Workflow

**Example**

Goal: apply a local fix to `robot_arm_description` from a workspace underlay without modifying it.

```bash
# Underlay: vendor workspace already built and installed
source /opt/ros/humble/setup.bash
source ~/vendor_ws/install/setup.bash

# Overlay workspace
mkdir -p ~/patch_ws/src
cp -r ~/vendor_ws/src/robot_arm_description ~/patch_ws/src/

# Edit the URDF in the copy
sed -i 's/<mass value="1.0"\/>/<mass value="1.2"\/>/' \
  ~/patch_ws/src/robot_arm_description/urdf/arm.urdf.xacro

cd ~/patch_ws
colcon build --symlink-install --packages-select robot_arm_description

# Activate overlay in a fresh terminal
source /opt/ros/humble/setup.bash
source ~/vendor_ws/install/setup.bash
source ~/patch_ws/install/local_setup.bash

ros2 pkg prefix robot_arm_description
```

**Output**



```
/home/user/patch_ws/install/robot_arm_description
```

The printed prefix points to the overlay, confirming the patched package shadows the vendor version.

### Package Lookup Flow

```mermaid
sequenceDiagram
    participant U as User
    participant R as ros2 run / launch
    participant A as Ament Index
    participant P as AMENT_PREFIX_PATH
    U->>R: ros2 run robot_arm_controller arm_node
    R->>A: locate package "robot_arm_controller"
    A->>P: scan prefixes in order (overlay first)
    P-->>A: first prefix with package marker
    A-->>R: prefix path
    R->>R: exec lib/robot_arm_controller/arm_node
```

### Conclusion

Packages provide modular, declarative units of code; workspaces provide the build container and reproducible build pipeline; overlays give a controlled way to extend or patch existing installations. Correct sourcing order, accurate dependency declarations, and clean separation of layers prevent the majority of environment-related failures in ROS 2 projects.

### Related Topics

- `colcon` configuration files (`colcon-defaults.yaml`, `colcon.meta`) and mixins
- `rosdep` keys, custom rosdep sources, and `rosdep` for CI
- `vcstool` and `.repos` based workspace bootstrapping
- Launch files and parameter handling inside packages
- Custom interface design (`.msg`, `.srv`, `.action`) and `rosidl`
- `ament_cmake` exports, `ament_export_targets`, and installable libraries
- Component composition and `rclcpp_components`
- Testing with `launch_testing` and `ament_lint`
- Cross-compilation and sysroot-based workspaces
- Docker and devcontainer workflows for ROS 2 development
- Release management with `bloom` and the ROS build farm
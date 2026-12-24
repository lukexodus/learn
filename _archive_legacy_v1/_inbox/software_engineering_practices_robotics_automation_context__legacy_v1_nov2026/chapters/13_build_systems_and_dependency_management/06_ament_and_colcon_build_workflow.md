## Ament and Colcon Build Workflow


### Overview

**ROS 2** (Robot Operating System 2) organizes robot software into **packages**. Two cooperating tool families build them:

- **ament** is the ROS 2 build and packaging framework. It provides CMake macros and libraries (`ament_cmake`, `ament_cmake_python`), Python packaging conventions (`ament_python`), the package index and environment tooling (`ament_index`), and linting and testing integrations (`ament_lint`, `ament_cmake_gtest`, `ament_cmake_pytest`).
- **colcon** (collective construction) is the command-line **build orchestrator**. It discovers packages in a workspace, computes the dependency order, invokes each package's native build tool (CMake, `setuptools`, and others) in that order, and generates environment setup scripts.

In short: ament defines *how a single package is described and built*, and colcon defines *how many packages are built together*. Neither replaces the compiler. CMake (usually with Make or Ninja) and Python's build backends remain the actual executors.

**Key Points**

- Every ROS 2 package declares its metadata and dependencies in `package.xml` (REP 149 format 3 is the current common choice).
- The build type (`ament_cmake`, `ament_python`, `cmake`) is declared in the `<export><build_type>` element of `package.xml`.
- colcon builds in topological order using `package.xml` dependencies, and can parallelize independent packages.
- Workspaces are **overlaid**: an *underlay* (for example, the system ROS 2 installation) is sourced first, and the workspace's `install/` directory is sourced on top as an *overlay*.
- Command names, flags, and defaults can differ between ROS 2 distributions and colcon versions. Verify against your distribution's documentation.

### Architecture and Data Flow

```mermaid
flowchart TD
    A[Workspace src/ with packages] --> B[colcon discovers packages]
    B --> C[Parse package.xml: names, deps, build_type]
    C --> D[Topological ordering and job scheduling]
    D --> E{build_type}
    E -- ament_cmake --> F[cmake configure + build + install]
    E -- ament_python --> G[setuptools build + install]
    E -- cmake --> H[plain CMake build + install]
    F --> I[install/pkg_name/]
    G --> I
    H --> I
    I --> J[Generate setup.bash / local_setup.bash per package]
    J --> K[install/setup.bash overlay]
    K --> L[ros2 run / launch / test]
    B --> M[build/ log/ directories]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="t3">
<title id="t3">ROS 2 Workspace Directory Roles (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">ROS 2 Workspace Directory Roles (svg_diagram)</text>
<rect x="20" y="45" width="150" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">src/</text>
<text x="95" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">source packages</text>
<rect x="200" y="45" width="150" height="60" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="275" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">build/</text>
<text x="275" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">intermediate artifacts</text>
<rect x="380" y="45" width="150" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="455" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">install/</text>
<text x="455" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">runnable overlay</text>
<rect x="560" y="45" width="140" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="630" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">log/</text>
<text x="630" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">build and test logs</text>
<line x1="170" y1="75" x2="200" y2="75" stroke="#111" stroke-width="2" />
<line x1="350" y1="75" x2="380" y2="75" stroke="#111" stroke-width="2" />
<rect x="20" y="150" width="680" height="50" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="360" y="180" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111">Underlay: /opt/ros/&lt;distro&gt;/setup.bash (sourced first)</text>
<rect x="20" y="215" width="680" height="50" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="360" y="245" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111">Overlay: ~/ws/install/setup.bash (sourced second, takes precedence)</text>
<line x1="455" y1="105" x2="455" y2="215" stroke="#111" stroke-width="1.5" stroke-dasharray="5,4" />
</svg>

### Workspace Layout

```text
robot_ws/
├── src/
│   ├── motion_msgs/          # ament_cmake: interfaces (.msg/.srv/.action)
│   │   ├── package.xml
│   │   ├── CMakeLists.txt
│   │   └── msg/JointCommand.msg
│   ├── motion_control/       # ament_cmake: C++ node and library
│   │   ├── package.xml
│   │   ├── CMakeLists.txt
│   │   ├── include/motion_control/pid.hpp
│   │   ├── src/pid.cpp
│   │   ├── src/controller_node.cpp
│   │   ├── launch/controller.launch.py
│   │   ├── config/params.yaml
│   │   └── test/test_pid.cpp
│   └── perception_py/        # ament_python: Python node
│       ├── package.xml
│       ├── setup.py
│       ├── setup.cfg
│       ├── resource/perception_py
│       ├── perception_py/__init__.py
│       ├── perception_py/detector.py
│       └── test/test_detector.py
├── build/     # generated
├── install/   # generated
└── log/       # generated
```

Rules of thumb:

- Keep `build/`, `install/`, and `log/` out of version control.
- Use `src/` for all sources, and always invoke `colcon` from the workspace root (the directory *containing* `src/`).
- Two packages in one workspace must not share a name.

### The Package Manifest: `package.xml`

```xml
<?xml version="1.0"?>
<?xml-model href="http://download.ros.org/schema/package_format3.xsd" schematypens="http://www.w3.org/2001/XMLSchema"?>
<package format="3">
  <name>motion_control</name>
  <version>0.1.0</version>
  <description>PID-based joint controller</description>
  <maintainer email="dev@example.com">Robotics Team</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>std_msgs</depend>
  <depend>motion_msgs</depend>
  <depend>eigen</depend>

  <test_depend>ament_cmake_gtest</test_depend>
  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

Dependency tags, each with different semantics:

| Tag | Meaning |
| --- | --- |
| `<buildtool_depend>` | Tool needed to run the build (e.g., `ament_cmake`) |
| `<build_depend>` | Needed at compile time (headers, libraries) |
| `<build_export_depend>` | Needed by packages that compile against this package's headers |
| `<exec_depend>` | Needed at runtime |
| `<depend>` | Shorthand for build, build_export, and exec |
| `<test_depend>` | Needed only for tests |
| `<member_of_group>` / `<group_depend>` | Group membership and group dependencies |

Dependency keys such as `eigen` are **rosdep keys**, which map to distribution-specific system packages (for example, `libeigen3-dev` on Ubuntu). The mapping is maintained in the rosdistro/rosdep database.

### `ament_cmake` Packages

#### `CMakeLists.txt`

```cmake
cmake_minimum_required(VERSION 3.8)
project(motion_control)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

set(CMAKE_CXX_STANDARD 17)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)
find_package(motion_msgs REQUIRED)
find_package(Eigen3 REQUIRED)

# Reusable library
add_library(pid src/pid.cpp)
target_include_directories(pid PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
ament_target_dependencies(pid PUBLIC rclcpp std_msgs)
target_link_libraries(pid PUBLIC Eigen3::Eigen)

# Executable node
add_executable(controller_node src/controller_node.cpp)
target_link_libraries(controller_node pid)
ament_target_dependencies(controller_node motion_msgs)

# Install rules
install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS pid
  EXPORT export_${PROJECT_NAME}
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)
install(TARGETS controller_node
  DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY launch config
  DESTINATION share/${PROJECT_NAME})

# Tests
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()

  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(test_pid test/test_pid.cpp)
  target_link_libraries(test_pid pid)
endif()

# Must be last
ament_export_targets(export_${PROJECT_NAME} HAS_LIBRARY_TARGET)
ament_export_dependencies(rclcpp std_msgs Eigen3)
ament_package()
```

Important details:

- `ament_package()` must be the **last** call. It generates the package's index entries and CMake config files so that downstream packages can call `find_package(motion_control)`.
- Executables are installed to `lib/<package_name>` so that `ros2 run <package> <executable>` can locate them through the ament index.
- Installing `launch/` and `config/` into `share/<package_name>` allows `FindPackageShare` and `get_package_share_directory` to resolve them.
- `ament_target_dependencies` is commonly used in many ROS 2 distributions. [Version-dependent] Newer guidance in recent distributions favors linking imported targets directly with `target_link_libraries(... PUBLIC rclcpp::rclcpp)`, and `ament_target_dependencies` may be deprecated in future releases. Check the documentation for your distribution.
- `BUILD_TESTING` is `ON` by default in CMake's `CTest` module, and colcon toggles it through `--cmake-args -DBUILD_TESTING=OFF` when required.

#### Interface Packages (`.msg`, `.srv`, `.action`)

```text
# motion_msgs/msg/JointCommand.msg
builtin_interfaces/Time stamp
string[] joint_names
float64[] position
float64[] velocity
float64[] effort
```

```cmake
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/JointCommand.msg"
  DEPENDENCIES builtin_interfaces
)

ament_export_dependencies(rosidl_default_runtime)
ament_package()
```

```xml
<buildtool_depend>ament_cmake</buildtool_depend>
<buildtool_depend>rosidl_default_generators</buildtool_depend>
<depend>builtin_interfaces</depend>
<exec_depend>rosidl_default_runtime</exec_exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
```

A correction to the snippet above: the runtime dependency line should read `<exec_depend>rosidl_default_runtime</exec_depend>`. The interface package must be built before packages that use its generated types, and colcon derives that order from the `<depend>` entries in the consumers' manifests.

### `ament_python` Packages

```python
# perception_py/setup.py
from setuptools import find_packages, setup
import os
from glob import glob

package_name = 'perception_py'

setup(
    name=package_name,
    version='0.1.0',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages', ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
        (os.path.join('share', package_name, 'launch'), glob('launch/*.launch.py')),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='Robotics Team',
    maintainer_email='dev@example.com',
    description='Object detector node',
    license='Apache-2.0',
    tests_require=['pytest'],
    entry_points={
        'console_scripts': [
            'detector = perception_py.detector:main',
        ],
    },
)
```

```ini
# setup.cfg
[develop]
script_dir=$base/lib/perception_py
[install]
install_scripts=$base/lib/perception_py
```

```xml
<!-- package.xml (export section) -->
<export>
  <build_type>ament_python</build_type>
</export>
```

Notes:

- The empty file `resource/<package_name>` is the marker that registers the package in the ament index.
- `setup.cfg` directs console scripts to `lib/<package_name>`, matching where `ros2 run` looks.
- With `--symlink-install`, colcon links Python sources into `install/` so edits take effect without rebuilding. [Version-dependent] Some newer `setuptools` versions changed `develop` behavior, and colcon or ROS distributions may show deprecation warnings. Check current guidance for your setup.

### Colcon Workflow

#### Environment Setup

```bash
# 1. Source the underlay (system ROS 2 installation)
source /opt/ros/<distro>/setup.bash

# 2. Install system dependencies from package.xml files
sudo rosdep init          # once per machine
rosdep update
rosdep install --from-paths src --ignore-src -r -y

# 3. Build
cd ~/robot_ws
colcon build --symlink-install

# 4. Source the overlay (in each new shell)
source install/setup.bash

# 5. Run
ros2 run motion_control controller_node
```

`<distro>` stands for your installed ROS 2 distribution name.

#### Selecting Packages

| Command | Effect |
| --- | --- |
| `colcon build --packages-select motion_control` | Build only the named package |
| `colcon build --packages-up-to motion_control` | Build the package and all its dependencies |
| `colcon build --packages-above motion_msgs` | Build the package and everything depending on it |
| `colcon build --packages-skip perception_py` | Skip packages |
| `colcon build --packages-select-regex '^motion_'` | Select by regular expression |
| `colcon build --packages-select-by-dep rclcpp` | Packages depending on a given package |
| `colcon list --topological-order` | Show the computed build order |
| `colcon graph` | Print the dependency graph |

`--packages-up-to` is the typical choice for a fast iteration loop, because it does not rebuild unrelated packages.

#### Build Options

```bash
# Pass CMake arguments to all CMake-based packages
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=ON

# Per-package CMake arguments (via package selection and repeated invocations)
colcon build --packages-select motion_control \
    --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo

# Use Ninja instead of Make
colcon build --cmake-args -G Ninja

# Generate compile_commands.json for clangd/clang-tidy
colcon build --cmake-args -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

# Control parallelism
colcon build --parallel-workers 4              # concurrent packages
MAKEFLAGS="-j2" colcon build                   # jobs per package (Make)
colcon build --executor sequential             # one package at a time

# Live output for debugging
colcon build --event-handlers console_direct+ console_cohesion-
```

Parallelism has two layers, and they multiply: `--parallel-workers` controls how many packages build simultaneously, while `MAKEFLAGS` or Ninja's `-j` controls jobs inside each package. On memory-limited robot computers, a high product of the two can trigger out-of-memory kills. An approximate worst-case concurrent compile process count is:

$$N_{proc} \approx W_{pkg} \times J_{pkg}$$

where $W_{pkg}$ is the number of parallel package workers and $J_{pkg}$ is the per-package job count. Tune both when building large C++ workspaces on constrained hardware.

#### Build Types and Symlink Install

- `--symlink-install` creates symlinks from `install/` to source files for non-compiled resources (Python scripts, launch files, YAML configs). Editing them takes effect immediately without a rebuild. Compiled binaries are still copied from `build/`.
- `--merge-install` places all packages into a single `install/` prefix instead of one subdirectory per package. This shortens environment variables such as `AMENT_PREFIX_PATH` and `LD_LIBRARY_PATH`, but can cause file-collision problems when two packages install identically named files. [Inference] The isolated default is safer in general.

#### Testing

```bash
colcon test --packages-select motion_control
colcon test-result --verbose                 # summarize results
colcon test --ctest-args -R test_pid         # run a subset with CTest
colcon test --pytest-args -k detector        # subset for pytest-based tests
colcon test --event-handlers console_direct+ # show test output live
```

- `colcon test` runs whatever tests were registered at build time (`ament_add_gtest`, `ament_add_pytest_test`, lint tests through `ament_lint_auto`).
- Results are stored under `build/<pkg>/` and `log/`, and `colcon test-result` aggregates JUnit-style XML.
- Linters (`ament_cpplint`, `ament_uncrustify`, `ament_flake8`, `ament_copyright`, `ament_xmllint`, and so on) run as tests. Failing style checks then fail the test stage in CI.

**Example**: a GTest for the PID library

```cpp
// test/test_pid.cpp
#include <gtest/gtest.h>
#include "motion_control/pid.hpp"

TEST(PidTest, ProportionalOnly) {
  motion_control::Pid pid(2.0, 0.0, 0.0);
  EXPECT_DOUBLE_EQ(pid.update(1.0, 0.0, 0.01), 2.0);
}

TEST(PidTest, ClampsOutput) {
  motion_control::Pid pid(100.0, 0.0, 0.0, /*limit=*/5.0);
  EXPECT_LE(pid.update(10.0, 0.0, 0.01), 5.0);
}
```

The `Pid` class here is an illustrative placeholder, not a ROS-provided type.

### Environment Overlays and the Ament Index

Sourcing `install/setup.bash` prepends the workspace to environment variables so that tools find the workspace's packages before the underlay's:

| Variable | Purpose |
| --- | --- |
| `AMENT_PREFIX_PATH` | Ordered list of install prefixes searched for packages |
| `CMAKE_PREFIX_PATH` | Where `find_package` searches for CMake config files |
| `LD_LIBRARY_PATH` | Shared library search path at runtime (Linux) |
| `PYTHONPATH` | Python module search path |
| `PATH` | Executable search path |

The **ament index** is a set of marker files under `share/ament_index/resource_index/<resource_type>/`. For instance, each package registers a file under `resource_index/packages/`. `ros2` tools and libraries resolve packages, plugins, and interfaces by scanning these directories across every prefix in `AMENT_PREFIX_PATH`.

Practical consequences:

- **Source order matters.** Source the underlay first, then the overlay. If you build a workspace in a shell where a *different* overlay is already sourced, the build can pick up unintended packages.
- **Do not build in a shell that has the same workspace's `install/` sourced from a previous build** when packages were renamed or removed. Stale environment entries can cause confusing results, so open a clean shell.
- `local_setup.bash` sources only that prefix, while `setup.bash` also sources the prefixes it was built against (its underlays).

### Launch Files and Parameters

```python
# launch/controller.launch.py
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    params = PathJoinSubstitution(
        [FindPackageShare('motion_control'), 'config', 'params.yaml'])
    return LaunchDescription([
        DeclareLaunchArgument('use_sim_time', default_value='false'),
        Node(
            package='motion_control',
            executable='controller_node',
            name='controller',
            parameters=[params, {'use_sim_time': LaunchConfiguration('use_sim_time')}],
            output='screen',
        ),
    ])
```

```yaml
# config/params.yaml
controller:
  ros__parameters:
    kp: 2.5
    ki: 0.1
    kd: 0.05
    control_rate_hz: 1000
```

The top-level YAML key must match the node name (or use the wildcard `/**`). Launch files are installed into `share/<pkg>/launch` by the `install(DIRECTORY ...)` rule shown earlier, so a missing install rule is a common reason a launch file is "not found".

### Cross-Compilation and Deployment Considerations

Cross-compiling a ROS 2 workspace (for example, x86-64 host to aarch64 robot) typically uses a CMake toolchain file and a sysroot that contains the target's ROS 2 installation and system libraries:

```bash
colcon build \
  --merge-install \
  --cmake-args \
    -DCMAKE_TOOLCHAIN_FILE=$PWD/toolchain/aarch64.cmake \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_TESTING=OFF
```

Considerations:

- The sysroot must contain the same ROS 2 distribution and library versions as the target robot image.
- Python packages with native extensions and interface packages with generated Python typesupport need special handling in cross builds. [Unverified] Support and required workarounds vary by distribution.
- An alternative is **native builds inside an emulated or containerized aarch64 environment** (QEMU user-mode with Docker `buildx`), which is slower but simpler.
- Deploy by copying the `install/` directory (or packaging it as `.deb` through `bloom`, or into a container image) and sourcing it on the robot.

### Continuous Integration Workflow

```bash
#!/usr/bin/env bash
set -euo pipefail

source /opt/ros/<distro>/setup.bash
rosdep update
rosdep install --from-paths src --ignore-src -r -y

colcon build \
  --event-handlers console_cohesion+ \
  --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

colcon test --event-handlers console_direct+
colcon test-result --verbose
```

Recommended pipeline stages:

1. **Dependency install** with `rosdep` in a container image pinned to the target distribution.
2. **Build** with warnings enabled, and optionally `-DCMAKE_CXX_FLAGS="-Werror"` for first-party packages.
3. **Unit and lint tests** with `colcon test` and JUnit publishing from `build/*/test_results` or via `colcon test-result`.
4. **Sanitizer builds** (ASan, UBSan, TSan) using `--cmake-args -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer"` in a separate workspace directory. Use `--build-base` and `--install-base` to keep configurations apart.
5. **Coverage** by adding `--coverage` flags and collecting with `lcov` or `gcovr`.
6. **Caching**: use `ccache` through `-DCMAKE_CXX_COMPILER_LAUNCHER=ccache` and cache the `build/` and ccache directories between CI runs.

Separate build and install trees are useful for parallel configurations:

```bash
colcon build --build-base build_asan --install-base install_asan \
  --cmake-args -DCMAKE_BUILD_TYPE=Debug \
               -DCMAKE_CXX_FLAGS="-fsanitize=address -fno-omit-frame-pointer"
```

### Comparison With Other Build Workflows

| Aspect | colcon + ament | Plain CMake + Ninja | Meson + Ninja | Bazel |
| --- | --- | --- | --- | --- |
| Scope | Multi-package workspace orchestrator | Single project | Single project (with subprojects) | Whole monorepo graph |
| Dependency metadata | `package.xml` + rosdep | `find_package`, FetchContent | `dependency()`, wraps | `MODULE.bazel` / `BUILD` files |
| Cross-package ordering | Automatic (topological from manifests) | Manual / superbuild | Subprojects | Automatic |
| Runtime environment | Overlay setup scripts, ament index | Install prefix | Install prefix | Runfiles |
| Ecosystem fit | Native to ROS 2 | General | General | Large monorepos, needs ROS integration effort |
| Hermeticity | Low (relies on system packages and sourced environment) | Low | Low | High when configured |

**Key Points**

- colcon and ament optimize for **ecosystem compatibility** (ROS 2 messaging, launch, parameters, plugins) rather than hermeticity. Reproducibility comes from pinned distribution containers, `rosdep` keys, and version-controlled `.repos` files.
- Multi-repository workspaces are typically assembled with **vcstool** from a `.repos` file, pinned to commit hashes for reproducibility:

```yaml
# robot.repos
repositories:
  motion_control:
    type: git
    url: https://github.com/example/motion_control.git
    version: 3f2a9c1   # pin to a commit for reproducibility
  motion_msgs:
    type: git
    url: https://github.com/example/motion_msgs.git
    version: v0.1.0
```

```bash
vcs import src < robot.repos
```

### Best Practices for Robotics and Automation Projects

- **Declare all dependencies accurately** in `package.xml`. Missing entries can build on your machine (because of packages in the sourced environment) but fail in clean CI or on the robot.
- **Split interfaces from implementation**: keep `.msg`/`.srv`/`.action` in dedicated interface packages so that other components can depend on them without pulling in node code.
- **Use a clean shell for every build**: source only the underlay, then build, then source the overlay to run.
- **Prefer `--packages-up-to`** during development and a full build with tests in CI.
- **Use `--symlink-install`** for Python and configuration-heavy iteration, but validate a non-symlink install in CI, since symlinks can hide missing install rules.
- **Install everything a node needs at runtime** (launch files, YAML, meshes, URDF) through `install(DIRECTORY ...)` rules. Tests that run from the source tree can pass while the installed deployment fails.
- **Enable linters and warnings** early with `ament_lint_auto`. Consistent style and static checks are cheaper to maintain from the start.
- **Set explicit build types** (`Release` or `RelWithDebInfo`) for real-time controllers. ROS 2's default when `CMAKE_BUILD_TYPE` is unset may produce unoptimized code, which can break control-loop timing budgets. [Inference] Behavior depends on the package's CMake defaults.
- **Isolate hardware-dependent tests**: gate them with CMake options or environment variables so that `colcon test` on CI hardware-free runners does not fail.
- **Pin environments**: container images per ROS 2 distribution, `.repos` files with commit hashes, and recorded versions of colcon and `rosdep` data.
- **Control resource usage** on embedded targets with `--parallel-workers` and `MAKEFLAGS`.
- **Keep node executables thin**: put logic in libraries (as in the `pid` library) so it can be unit tested without running ROS middleware.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `Package 'x' not found` at runtime | Overlay not sourced, or package not installed | `source install/setup.bash`; check `ros2 pkg list`, `AMENT_PREFIX_PATH` |
| `find_package(x)` fails at build | Missing `<depend>` / rosdep install, or underlay not sourced | Add dependency to `package.xml`; run `rosdep install`; source underlay |
| `ros2 run` says executable not found | Executable not installed to `lib/<pkg>` | Fix `install(TARGETS ... DESTINATION lib/${PROJECT_NAME})` or `setup.cfg` |
| Launch file or YAML not found | Missing install rule for `launch/` or `config/` | Install directories to `share/${PROJECT_NAME}` |
| Message type not found / stale generated code | Interface package not rebuilt or overlay stale | Rebuild with `--packages-above <interface_pkg>`; re-source |
| Python edits not reflected | Built without `--symlink-install`, or stale `build/` | Use `--symlink-install`; rebuild affected package |
| Weird behavior after renaming a package | Stale `build/`, `install/`, or environment | Delete `build/ install/ log/` for that package, open a new shell |
| Duplicate package names warning | Same package present in several `src/` subfolders | Remove duplicates or use `COLCON_IGNORE` in the unwanted directory |
| Out-of-memory during build | Too many parallel packages times jobs | Lower `--parallel-workers`, set `MAKEFLAGS=-j1` for heavy packages |
| `ament_package()` errors or missing exports | Called before targets are declared, or not called last | Move `ament_package()` to the end of `CMakeLists.txt` |
| Lint tests fail unexpectedly | Formatting, copyright header, or XML schema issues | Run the specific `ament_*` tool locally; fix or configure exclusions |
| Different behavior between debug and release | Default build type or undefined behavior | Set `CMAKE_BUILD_TYPE` explicitly; run sanitizers |

Useful diagnostic commands:

```bash
colcon list                           # packages found
colcon graph --dot | dot -Tsvg > g.svg
ros2 pkg prefix motion_control        # where a package is installed
ros2 pkg executables motion_control   # executables registered under lib/<pkg>
printenv AMENT_PREFIX_PATH | tr ':' '\n'
cat log/latest_build/motion_control/stdout_stderr.log
```

`COLCON_IGNORE` is an empty file that, when placed in a directory, tells colcon to skip that directory during package discovery.

### Practical Exercise

**Example**: create, build, and run a two-package workspace

```bash
# Create workspace and packages
mkdir -p ~/robot_ws/src && cd ~/robot_ws/src
ros2 pkg create --build-type ament_cmake motion_control \
    --dependencies rclcpp std_msgs
ros2 pkg create --build-type ament_python perception_py \
    --dependencies rclpy std_msgs

# Resolve dependencies, then build with tests
cd ~/robot_ws
source /opt/ros/<distro>/setup.bash
rosdep install --from-paths src --ignore-src -r -y
colcon build --symlink-install \
    --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

# Inspect ordering and run tests
colcon list --topological-order
colcon test
colcon test-result --verbose

# Overlay and run
source install/setup.bash
ros2 run motion_control controller_node
```

**Output** (abbreviated)

```text
Starting >>> motion_control
Starting >>> perception_py
Finished <<< perception_py [0.85s]
Finished <<< motion_control [6.42s]

Summary: 2 packages finished [6.9s]

Summary: 5 tests, 0 errors, 0 failures, 0 skipped
```

The `controller_node` executable and its source come from your own implementation, since `ros2 pkg create` generates only the package skeleton. Exact output format, timings, and available templates vary by ROS 2 distribution and tool versions.

**Conclusion**

ament defines how each ROS 2 package declares dependencies, builds, installs, and registers itself in the ament index, while colcon orchestrates building and testing many such packages in dependency order and produces overlay environments for running them. Together they form the standard ROS 2 build workflow. Robust use of this workflow depends on accurate `package.xml` manifests, correct install rules, disciplined environment sourcing, explicit build types, and pinned inputs (containers, `.repos` files, and `rosdep` data). These practices make builds repeatable across developer machines, CI, and robot hardware.

**Related Topics**

- REP 149 (`package.xml` format 3) and REP 2000 (ROS 2 releases and target platforms)
- `rosdep`, rosdistro, and custom rosdep sources for private packages
- `vcstool` and `.repos` files for multi-repository workspaces
- `bloom` and Debian/RPM packaging of ROS 2 packages
- `ament_cmake_auto` and `ament_cmake_python` helpers
- Interface generation with `rosidl` and typesupport internals
- Launch system in depth (`launch`, `launch_ros`, composable nodes)
- Composable nodes, component containers, and intra-process communication
- `ament_lint` tool suite and `clang-tidy` integration
- ROS 2 cross-compilation, sysroots, and container-based builds
- `colcon` extensions and mixins (`colcon-mixin`) for shared build configurations
- `ccache`, `sccache`, and CI caching strategies for large workspaces
- Comparing colcon workflows with Bazel-based ROS 2 integrations
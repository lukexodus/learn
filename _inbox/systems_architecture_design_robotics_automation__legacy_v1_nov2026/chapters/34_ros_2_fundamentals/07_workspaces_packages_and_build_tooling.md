## Workspaces, Packages and Build Tooling


### Overview

Every ROS 2 system is built from many separately developed software units: drivers, algorithms, message definitions, launch files, and configuration. Three concepts organize them:

- **Package**: the smallest unit of build, installation, and distribution. A package has a manifest (`package.xml`), a build-type declaration, and source or resource files.
- **Workspace**: a directory that contains the source of many packages and is built as a single unit. Building produces `build/`, `install/`, and `log/` directories next to `src/`.
- **Build tooling**: the toolchain that resolves dependencies, builds packages in topological order, installs artifacts, and sets up the runtime environment. The core tools are **colcon** (the meta-build tool), **ament** (the ROS 2 build and package system, with `ament_cmake` and `ament_python`), **rosdep** (system dependency resolver), and **vcstool** (multi-repository checkout).

**Key Points**

- ROS 2 is built with **colcon**, which replaces ROS 1's `catkin_make` and `catkin build`.
- Build types are `ament_cmake` (C/C++ and interface packages), `ament_python` (pure Python), and `cmake` (plain CMake without ament).
- Workspaces **overlay** one another: a user workspace can shadow packages from an underlay such as the installed ROS distribution.
- Environment setup is done by **sourcing** generated shell scripts; nothing is discovered automatically at runtime.
- Behavior and option names vary between distributions (Humble, Iron, Jazzy, Rolling), so verify against the documentation of the installed release.

### Architecture of the Build System

```mermaid
flowchart TD
    A["Workspace src/ (packages)"] --> B["colcon: discover packages"]
    B --> C["Parse package.xml, build dependency graph"]
    C --> D["Topological ordering"]
    D --> E["Per-package build via build type"]
    E --> F1["ament_cmake: cmake + make/ninja"]
    E --> F2["ament_python: setuptools"]
    E --> F3["cmake: plain CMake"]
    F1 --> G["install/ space"]
    F2 --> G
    F3 --> G
    G --> H["Generated setup scripts (local_setup, setup)"]
    H --> I["Source to extend environment variables"]
    I --> J["ros2 run / launch / pkg tools"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="sans-serif" font-size="12">
<title>Workspace Layout and Overlay Chain (svg_diagram)</title>
<rect x="0" y="0" width="720" height="360" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14">Workspace Layout and Overlay Chain (svg_diagram)</text>
<rect x="30" y="50" width="200" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="130" y="75" text-anchor="middle" font-weight="bold">Underlay</text>
<text x="130" y="93" text-anchor="middle" font-size="10">/opt/ros/&lt;distro&gt;</text>
<rect x="260" y="50" width="200" height="60" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="360" y="75" text-anchor="middle" font-weight="bold">Overlay 1</text>
<text x="360" y="93" text-anchor="middle" font-size="10">~/deps_ws/install</text>
<rect x="490" y="50" width="200" height="60" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="590" y="75" text-anchor="middle" font-weight="bold">Overlay 2 (active)</text>
<text x="590" y="93" text-anchor="middle" font-size="10">~/ros2_ws/install</text>
<line x1="230" y1="80" x2="258" y2="80" stroke="#374151" stroke-width="1.5" marker-end="url(#wsarrow)" />
<line x1="460" y1="80" x2="488" y2="80" stroke="#374151" stroke-width="1.5" marker-end="url(#wsarrow)" />
<rect x="200" y="150" width="320" height="170" rx="8" fill="#f3f4f6" stroke="#6b7280" />
<text x="360" y="172" text-anchor="middle" font-weight="bold">~/ros2_ws</text>
<text x="240" y="198" font-size="11">src/ (sources, version controlled)</text>
<text x="240" y="218" font-size="11">build/ (intermediate, per package)</text>
<text x="240" y="238" font-size="11">install/ (final artifacts, setup scripts)</text>
<text x="240" y="258" font-size="11">log/ (build and test logs)</text>
<text x="360" y="296" text-anchor="middle" font-size="10">Later-sourced overlays take precedence for duplicate package names.</text>
</svg>

### Packages

#### Package Anatomy

A ROS 2 package is identified by a `package.xml` file. A typical C++ package:



```
my_robot_control/
├── CMakeLists.txt
├── package.xml
├── include/my_robot_control/
│   └── velocity_controller.hpp
├── src/
│   ├── velocity_controller.cpp
│   └── main.cpp
├── config/
│   └── controller.yaml
├── launch/
│   └── controller.launch.py
└── test/
    └── test_controller.cpp
```

A typical Python package:



```
my_robot_tools/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/
│   └── my_robot_tools            # empty marker file
├── my_robot_tools/
│   ├── __init__.py
│   └── calibrate.py
└── test/
    ├── test_copyright.py
    ├── test_flake8.py
    └── test_pep257.py
```

The `resource/<package_name>` marker file registers the package in the **ament index**, a set of marker files under `share/ament_index/resource_index/` that lets tools find installed packages and resources at runtime.

#### Build Types

| Build type | Language | Typical contents | Declared in |
| --- | --- | --- | --- |
| `ament_cmake` | C/C++, mixed, interface definitions | Libraries, executables, `.msg/.srv/.action`, components | `package.xml` `<export><build_type>` |
| `ament_python` | Python | Nodes, scripts, launch and config data files | `package.xml` and `setup.py` |
| `cmake` | C/C++ without ament | Third-party libraries wrapped as ROS packages | `package.xml` |

Interface packages (custom messages, services, actions) must use `ament_cmake`. A pure `ament_python` package cannot generate interfaces.

#### Creating Packages

```bash
cd ~/ros2_ws/src

# C++ package with a node
ros2 pkg create --build-type ament_cmake --node-name main \
  --dependencies rclcpp std_msgs my_robot_control

# Python package with a node
ros2 pkg create --build-type ament_python --node-name calibrate \
  --dependencies rclpy my_robot_tools

# Library-only C++ package (no node)
ros2 pkg create --build-type ament_cmake --library-name my_lib my_robot_utils
```

Some options (such as `--library-name`, `--license`, and `--maintainer-email`) differ by distribution. Run `ros2 pkg create --help` on the installed release.

### The Package Manifest (`package.xml`)

The manifest declares identity, maintainers, license, dependencies, and the build type. Format 3 is the current standard.

```xml
<?xml version="1.0"?>
<?xml-model href="http://download.ros.org/schema/package_format3.xsd"
            schematypens="http://www.w3.org/2001/XMLSchema"?>
<package format="3">
  <name>my_robot_control</name>
  <version>0.1.0</version>
  <description>Velocity controller for the my_robot platform</description>
  <maintainer email="dev@example.com">Developer</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>geometry_msgs</depend>
  <depend>my_robot_interfaces</depend>

  <build_depend>eigen3_cmake_module</build_depend>
  <exec_depend>launch_ros</exec_depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>
  <test_depend>ament_cmake_gtest</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

#### Dependency Tags

| Tag | When it is needed |
| --- | --- |
| `<buildtool_depend>` | Tools that run on the build host (`ament_cmake`, `ament_python`) |
| `<build_depend>` | Needed to compile (headers, CMake packages) |
| `<build_export_depend>` | Needed by packages that depend on this one at build time (for example headers in a public interface) |
| `<exec_depend>` | Needed at runtime only (launch dependencies, shared libraries) |
| `<depend>` | Shorthand for build, build-export, and exec combined |
| `<test_depend>` | Needed only for tests |
| `<doc_depend>` | Needed only to build documentation |
| `<member_of_group>` / `<group_depend>` | Group membership, for example `rosidl_interface_packages` |

The dependency graph that colcon builds is derived from these tags, so **an undeclared dependency can cause build-order failures** that appear only in clean builds or on other machines.

### `ament_cmake` Packages

#### Complete `CMakeLists.txt` Example

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_robot_control)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 1. Find dependencies
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(my_robot_interfaces REQUIRED)

# 2. Library (reusable, testable)
add_library(velocity_controller src/velocity_controller.cpp)
target_include_directories(velocity_controller PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
ament_target_dependencies(velocity_controller
  rclcpp geometry_msgs my_robot_interfaces)

# 3. Executable
add_executable(controller_node src/main.cpp)
target_link_libraries(controller_node velocity_controller)

# 4. Install
install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS velocity_controller
  EXPORT export_${PROJECT_NAME}
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)
install(TARGETS controller_node DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})

# 5. Export for downstream packages
ament_export_targets(export_${PROJECT_NAME} HAS_LIBRARY_TARGET)
ament_export_dependencies(rclcpp geometry_msgs my_robot_interfaces)
ament_export_include_directories(include/${PROJECT_NAME})

# 6. Tests
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()

  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(test_controller test/test_controller.cpp)
  target_link_libraries(test_controller velocity_controller)
endif()

ament_package()
```

**Key Points**

- `ament_package()` must be the **last** call in the file.
- Executables must be installed to `lib/${PROJECT_NAME}` so that `ros2 run <pkg> <exe>` finds them.
- Launch files, configs, URDFs, and other data are installed to `share/${PROJECT_NAME}`. Files that are not installed are **not available** from the `install/` space.
- Headers belong under `include/<package_name>/`, and the install destination and export must match. The exact include layout convention varies across distributions and guidelines, so check the target distro's documentation.
- Newer CMake style (modern targets with `ament_export_targets`) is preferred over the older `ament_export_libraries` approach. Both appear in existing code.
- `ament_target_dependencies` is widely used. Newer distributions encourage linking imported targets directly (for example `rclcpp::rclcpp`) with `target_link_libraries`. [Unverified: whether `ament_target_dependencies` is deprecated depends on the distribution.]

### `ament_python` Packages

#### `setup.py`

```python
import os
from glob import glob
from setuptools import find_packages, setup

package_name = "my_robot_tools"

setup(
    name=package_name,
    version="0.1.0",
    packages=find_packages(exclude=["test"]),
    data_files=[
        ("share/ament_index/resource_index/packages", ["resource/" + package_name]),
        ("share/" + package_name, ["package.xml"]),
        (os.path.join("share", package_name, "launch"), glob("launch/*.launch.py")),
        (os.path.join("share", package_name, "config"), glob("config/*.yaml")),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
    maintainer="Developer",
    maintainer_email="dev@example.com",
    description="Calibration and utility tools",
    license="Apache-2.0",
    tests_require=["pytest"],
    entry_points={
        "console_scripts": [
            "calibrate = my_robot_tools.calibrate:main",
        ],
    },
)
```

#### `setup.cfg`

```ini
[develop]
script_dir=$base/lib/my_robot_tools
[install]
install_scripts=$base/lib/my_robot_tools
```

This directs console scripts into `lib/<package>`, where `ros2 run` expects them.

**Key Points**

- Each entry in `console_scripts` becomes an executable that `ros2 run my_robot_tools calibrate` can start.
- Data files (launch, config) must be listed in `data_files`. Without this, they will not be installed.
- Newer setuptools versions have deprecated `setup.py`-driven installation workflows. The ROS 2 tooling may emit deprecation warnings that depend on the distribution and setuptools version.
- Pure Python packages can use `--symlink-install` so that edits to Python sources take effect without rebuilding.

### Workspace Layout



```
~/ros2_ws/
├── src/            # your packages (and cloned repositories)
├── build/          # per-package intermediate build files
├── install/        # final artifacts and environment scripts
└── log/            # logs from each build and test run
```

Only `src/` should be committed to version control. Add `build/`, `install/`, and `log/` to `.gitignore`.

#### Standard Workflow

```bash
# 1. Create a workspace
mkdir -p ~/ros2_ws/src && cd ~/ros2_ws

# 2. Get sources (single repo or a repos file)
git clone https://github.com/example/my_robot.git src/my_robot
# or: vcs import src < my_robot.repos

# 3. Install system dependencies declared in package.xml files
sudo rosdep init          # once per machine, if not already done
rosdep update
rosdep install --from-paths src --ignore-src -r -y

# 4. Build
colcon build --symlink-install

# 5. Overlay the workspace
source install/setup.bash

# 6. Use it
ros2 pkg list | grep my_robot
ros2 run my_robot_tools calibrate
```

### Overlays, Underlays, and Environment Setup

#### How Sourcing Works

Sourcing `install/setup.bash` modifies environment variables so tools and the runtime can find your packages:

| Variable | Role |
| --- | --- |
| `AMENT_PREFIX_PATH` | List of install prefixes searched for packages (ament index) |
| `CMAKE_PREFIX_PATH` | CMake search path for `find_package` |
| `LD_LIBRARY_PATH` | Shared-library search path at runtime |
| `PYTHONPATH` | Python module search path |
| `PATH` | Executable search path |
| `COLCON_PREFIX_PATH` | Prefixes known to colcon |

Order determines precedence. The **last sourced** workspace appears first in the lists, so its packages shadow identically named packages from earlier workspaces.

#### `setup` Versus `local_setup`

| Script | Behavior |
| --- | --- |
| `install/setup.bash` | Sets up this workspace **and all workspaces it was built against** (chained) |
| `install/local_setup.bash` | Sets up **only this workspace's** packages, without its underlays |

Use `setup.bash` in normal work. Use `local_setup.bash` when you deliberately want to layer workspaces in a specific order.

#### Overlay Rules

1. **Source the underlay first** (`source /opt/ros/<distro>/setup.bash`), then build the overlay workspace in a **fresh shell** where the underlay is sourced, then source the overlay.
2. Build a workspace in a shell where **only the intended underlays are sourced**. Sourcing an unrelated workspace beforehand can leak unwanted packages into the build.
3. If you add a package that overrides an underlay package, rebuild any packages that depend on it, so they link against the overlay version.
4. A new terminal needs the sourcing repeated. Many users add `source /opt/ros/<distro>/setup.bash` to `~/.bashrc`, but sourcing a development workspace automatically can hide environment mistakes.

### colcon: Usage and Options

#### Core Commands

```bash
colcon build                    # build all packages
colcon test                     # run tests for built packages
colcon test-result --verbose    # summarize results
colcon list                     # list discovered packages
colcon graph                    # print the dependency graph
colcon info                     # workspace info
```

#### Frequently Used Build Options

| Option | Effect |
| --- | --- |
| `--packages-select pkg1 pkg2` | Build only the named packages |
| `--packages-up-to pkg` | Build `pkg` and everything it depends on |
| `--packages-above pkg` | Build `pkg` and everything that depends on it |
| `--packages-skip pkg` | Skip named packages |
| `--symlink-install` | Symlink resources (Python, launch, config) instead of copying |
| `--cmake-args -DCMAKE_BUILD_TYPE=Release` | Pass arguments to CMake |
| `--parallel-workers N` | Number of packages built concurrently |
| `--event-handlers console_direct+` | Stream compiler output live |
| `--merge-install` | Put all packages under a single `install/` prefix |
| `--continue-on-error` | Keep building packages that do not depend on failed ones |
| `--cmake-clean-cache` / `--cmake-force-configure` | Force reconfiguration |
| `--base-paths`, `--build-base`, `--install-base` | Customize locations |

#### Build Type Selection

```bash
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug
```

A default `colcon build` does not necessarily set a CMake build type, which can leave C++ code **unoptimized** in some configurations. Set `Release` or `RelWithDebInfo` explicitly for performance measurements and deployment.

#### Symlink Install: What It Does and Does Not Do

`--symlink-install` creates symlinks in `install/` that point back to source files, for:

- Python source files (`ament_python`).
- Launch files, YAML configs, URDFs, and other files installed with `install(DIRECTORY ...)` or `data_files`.

It does **not** remove the need to rebuild when:

- C++ code changes (needs recompilation).
- You add a **new** file that needs installing (CMake or `setup.py` must be re-run).
- Interface (`.msg/.srv/.action`) files change.

#### Defaults via Configuration

`colcon` reads `defaults.yaml` (for example in `~/.colcon/defaults.yaml` or the path set by `COLCON_DEFAULTS_FILE`):

```yaml
build:
  symlink-install: true
  cmake-args:
    - "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
    - "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON"
  event-handlers:
    - console_cohesion+
```

Command-line arguments override values in the defaults file.

#### Parallelism and Resource Control

Compiling large C++ packages in parallel can exhaust memory. Limit concurrency when needed:

```bash
colcon build --parallel-workers 2 --executor sequential
MAKEFLAGS="-j2" colcon build
```

The relationship between `--parallel-workers` (packages in parallel) and `MAKEFLAGS` (jobs within a package) means the total number of compiler processes is roughly their product. [Inference: tune both together on memory-constrained machines such as embedded boards.]

### Dependency Management with rosdep

**rosdep** maps the abstract dependency names in `package.xml` (for example `libeigen3-dev` or `python3-yaml` keys) to concrete packages for your operating system, and installs them.

```bash
sudo rosdep init
rosdep update
rosdep install --from-paths src --ignore-src -r -y --rosdistro $ROS_DISTRO
rosdep check --from-paths src --ignore-src
rosdep resolve eigen
```

| Flag | Purpose |
| --- | --- |
| `--from-paths src` | Scan the listed paths for `package.xml` files |
| `--ignore-src` | Do not install packages that are already present as sources in the workspace |
| `-r` | Continue past errors for individual keys |
| `-y` | Assume yes to prompts |

Custom keys can be added through a local rosdep source file referenced from `/etc/ros/rosdep/sources.list.d/`. This is how private packages and libraries are mapped in an organization.

### Multi-Repository Workspaces with vcstool

**vcstool** clones and updates many repositories from a `.repos` file, making a workspace reproducible.

```yaml
# my_robot.repos
repositories:
  my_robot/my_robot_interfaces:
    type: git
    url: https://github.com/example/my_robot_interfaces.git
    version: v1.2.0
  my_robot/my_robot_control:
    type: git
    url: https://github.com/example/my_robot_control.git
    version: main
  third_party/some_driver:
    type: git
    url: https://github.com/example/some_driver.git
    version: 4f2c1ab
```

```bash
vcs import src < my_robot.repos
vcs pull src
vcs status src
vcs export --exact src > my_robot_locked.repos   # pin exact commits
```

Pinning each repository to a **tag or commit hash** gives reproducible builds. Branch names move, so use them only for active development.

### Testing and Linting Integration

colcon runs tests registered by each build type.

```bash
colcon build --packages-select my_robot_control
colcon test --packages-select my_robot_control
colcon test-result --all --verbose
```

| Test type | Tooling |
| --- | --- |
| C++ unit tests | `ament_cmake_gtest` (`ament_add_gtest`), `ament_cmake_gmock` |
| Python unit tests | `pytest` (through `ament_python`) |
| Lint and style | `ament_lint_auto`, `ament_cpplint`, `ament_uncrustify`, `ament_flake8`, `ament_pep257`, `ament_copyright` |
| Static analysis | `ament_cppcheck`, `ament_clang_tidy` (optional) |
| Integration tests | `launch_testing`, `launch_testing_ament_cmake` |

**Example** (a minimal gtest)

```cpp
#include <gtest/gtest.h>
#include "my_robot_control/velocity_controller.hpp"

TEST(VelocityControllerTest, ClampsToLimit) {
  my_robot_control::VelocityController c(/*max=*/1.0);
  EXPECT_DOUBLE_EQ(c.clamp(2.5), 1.0);
  EXPECT_DOUBLE_EQ(c.clamp(-2.5), -1.0);
}
```

For C++ packages, linting tests only exist if you enable `BUILD_TESTING` and call `ament_lint_auto_find_test_dependencies()`. Python packages need the lint packages listed as `<test_depend>` entries.

### Build Performance and Reproducibility

- **Incremental builds:** rebuild only what changed with `--packages-select` or `--packages-up-to`. Avoid deleting `build/` unless needed.
- **Compiler cache:** `ccache` can dramatically reduce rebuild times:

```bash
  colcon build --cmake-args -DCMAKE_C_COMPILER_LAUNCHER=ccache \
                            -DCMAKE_CXX_COMPILER_LAUNCHER=ccache
```

- **Faster generators:** `-G Ninja` is often faster than Makefiles for large builds.
- **Compile database:** `-DCMAKE_EXPORT_COMPILE_COMMANDS=ON` produces `compile_commands.json` for language servers and `clang-tidy`.
- **Reproducibility:** pin dependencies with a locked `.repos` file, build in containers (Docker) with a fixed base image, and record the OS and compiler versions.
- **Cross-compilation:** possible with a CMake toolchain file and a sysroot, but requires configuring every dependency for the target architecture. Setup details vary widely with distribution and target platform.

### Continuous Integration Sketch

```yaml
# example CI job (generic pseudo-configuration)
steps:
  - checkout
  - run: |
      source /opt/ros/$ROS_DISTRO/setup.bash
      rosdep update
      rosdep install --from-paths src --ignore-src -r -y
      colcon build --event-handlers console_cohesion+ \
                   --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo
      colcon test --event-handlers console_cohesion+
      colcon test-result --verbose
```

Cache `build/` and `install/` (or the ccache directory) between runs to shorten pipelines, and run lint checks as a separate fast stage.

### Debugging the Build Environment

```bash
# Where is a package installed, and from which workspace?
ros2 pkg prefix my_robot_control
ros2 pkg executables my_robot_control

# Inspect the environment
echo $AMENT_PREFIX_PATH | tr ':' '\n'
echo $COLCON_PREFIX_PATH | tr ':' '\n'

# Verify a package manifest and graph
colcon list --packages-select my_robot_control
colcon graph | head

# Verbose CMake or compile output
colcon build --packages-select my_robot_control \
  --event-handlers console_direct+ --cmake-args -DCMAKE_VERBOSE_MAKEFILE=ON

# Find missing runtime libraries
ldd install/my_robot_control/lib/my_robot_control/controller_node | grep "not found"
```

**Output** (illustrative)



```
$ ros2 pkg prefix my_robot_control
/home/user/ros2_ws/install/my_robot_control

$ ros2 pkg executables my_robot_control
my_robot_control controller_node
```

### Packaging and Distribution

| Method | Use case |
| --- | --- |
| Source distribution (git + `.repos`) | Development, research, reproducible workspaces |
| Debian packages (`bloom`) | Release into the ROS build farm and apt repositories |
| Docker images | Deployment and reproducible environments |
| Colcon bundle / install-space copy | Simple deployments on identical targets |

`bloom` is the tool for releasing packages into the ROS buildfarm (it generates Debian and RPM metadata from `package.xml`). A release requires a clean, tagged, properly versioned repository. Details of the release process are specific to the ROS distribution and buildfarm policy.

### Design Guidance for Workspaces and Packages

- **Separate concerns:** put interfaces (`*_interfaces`), core logic libraries, node executables, and bringup/launch configuration in distinct packages.
- **Keep node packages thin:** logic goes in a library that can be unit-tested without a running ROS graph.
- **Minimize dependencies:** each `<depend>` increases build time and coupling. Prefer `<exec_depend>` and `<test_depend>` when the dependency is not needed at compile time.
- **Declare every dependency** that you `find_package` or import, so the graph colcon computes is correct.
- **Use meta-packages sparingly:** a package that only declares `<exec_depend>` entries gives a single install target for a stack.
- **One workspace per project or per ROS distribution:** do not mix builds from different distributions in one workspace.
- **Version carefully:** keep `package.xml` versions in sync with release tags where release tooling is used.
- **Name consistently:** package names use lowercase letters, digits, and underscores, and start with a letter.

### Common Pitfalls

- **Forgetting to source:** `package not found` after a successful build almost always means `install/setup.bash` was not sourced in the current shell.
- **Building with a wrong environment:** building in a shell where another workspace is sourced can pull in unintended packages. Use a clean shell with only the intended underlays.
- **Stale environment after adding packages:** after adding a package or an executable, re-source `install/setup.bash`. A shell that sourced the workspace before the package existed may not find it.
- **Executable not found by `ros2 run`:** the executable was not installed to `lib/<package>` (`install(TARGETS ... DESTINATION lib/${PROJECT_NAME})` or `setup.cfg` for Python).
- **Launch or config file missing at runtime:** the file was not installed to `share/<package>`, or the Python `data_files` entry is missing.
- **Missing dependency declarations:** the build succeeds locally (the dependency is on the machine) but fails in CI or on another machine. Run `rosdep install` and a clean build in a container to detect this.
- **Wrong build order:** a missing `<depend>` on an interface package causes errors about missing generated headers.
- **Interface package used in the same package:** requires linking the generated type-support target (`rosidl_get_typesupport_target`).
- **Mixed Python versions or virtual environments:** building inside a virtual environment can install into the wrong site-packages. ROS 2 builds are typically done with the system Python of the target distribution.
- **`--symlink-install` surprises:** newly added files are not picked up until re-running the build, and symlinks break if the source tree moves.
- **Old build artifacts:** after renaming or removing packages, stale `build/` and `install/` entries can cause confusing behavior. Remove the affected directories or run a clean build.
- **Duplicate package names:** colcon fails when two packages in the workspace share a name. Remove or exclude one (`COLCON_IGNORE` file in a directory excludes it).
- **Out-of-memory compile failures:** reduce parallelism.
- **Unoptimized builds in production:** set `CMAKE_BUILD_TYPE` explicitly.
- **Distribution differences:** `ament_target_dependencies`, include layouts, Python packaging flows, and CLI option names change between releases. Treat the examples as templates and confirm with the documentation of the installed distribution.

**Conclusion**

Workspaces, packages, and build tooling define how ROS 2 code is organized, built, and made discoverable at runtime. Packages declare their identity and dependencies in `package.xml` and choose a build type (`ament_cmake` or `ament_python`). colcon computes the dependency graph, builds packages in order, and installs into `install/`, while sourcing the generated scripts layers workspaces as overlays on top of underlays. rosdep and vcstool make dependencies and multi-repository sources reproducible. A well-structured project separates interfaces, libraries, nodes, and bringup packages, declares every dependency, installs all runtime resources, pins its sources, and verifies the build in a clean environment.

**Related Topics**

- Writing and releasing packages with `bloom` and the ROS buildfarm
- CMake fundamentals: targets, imported targets, and `ament_cmake` macros
- Python packaging with `setuptools`, entry points, and `pyproject.toml` flows
- Docker and devcontainer-based ROS 2 development environments
- Cross-compilation and sysroots for embedded targets
- Static analysis, linting policies, and code-quality gates in CI
- Debugging and profiling builds: `gdb`, `valgrind`, `ros2 trace`, `ccache`
- Workspace strategies for large organizations: monorepos versus multi-repo with `.repos` files
- Custom interface packages and type-support generation
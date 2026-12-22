## Colcon, Ament, and Rosdep Workflows


### Overview

Three tools form the standard ROS 2 build and dependency workflow. Each one solves a different problem:

| Tool | Layer | Responsibility |
| --- | --- | --- |
| **rosdep** | Dependency resolution | Maps abstract dependency **keys** declared in `package.xml` to concrete system packages (apt, pip, and others) and installs them |
| **colcon** | Workspace orchestration | Discovers packages, builds a dependency graph, runs per-package builds and tests in topological order (optionally in parallel), and generates environment scripts |
| **ament** | Package build conventions | `ament_cmake` and `ament_python` define how a single package is configured, built, installed, linted, and tested. The **ament index** lets packages find each other's installed resources at runtime |

Supporting pieces: `package.xml` (the manifest, REP-149 format 3), `vcstool` (checking out repositories from `.repos` files), `ros-dev-tools` (an apt metapackage that pulls in colcon, rosdep, vcstool, and related tools on supported distributions), and `rosdistro` (the database rosdep reads).

**Key Points**

- **Declare, resolve, build, test, source, run** is the canonical loop. Skipping the "source" step is the most common reason a freshly built package is not found.
- `colcon` does not know how to compile anything itself. It delegates to CMake, setuptools, or other build systems through extensions.
- `rosdep` never reads `CMakeLists.txt` or `setup.py`. It reads only `package.xml`, so a dependency missing from the manifest is invisible to it even if the build uses it.
- `colcon build` can succeed on a machine that already has an undeclared dependency installed and fail everywhere else. Clean-container builds expose such gaps.
- Defaults, flags, and deprecations change between distributions and tool versions. Confirm with `colcon build --help` and `rosdep --help` on the installed system.

### Refreshers for Dependent Concepts

**Package.** The smallest unit colcon builds. A directory containing a `package.xml` that names the package, its version, its dependencies, and its build type.

**Directed acyclic graph (DAG) and topological order.** Packages and their dependencies form a DAG. A topological order lists each package after all of its dependencies. colcon builds in such an order and may run independent branches concurrently. A dependency cycle makes this impossible and is an error.

**Underlay and overlay.** A workspace sourced earlier (for example `/opt/ros/<distro>`) is the underlay. A workspace sourced afterwards is the overlay, and its packages take precedence on shared names. Overlays chain to their underlays through the environment.

**Ament index.** A set of marker files installed under `share/ament_index/resource_index/<resource_type>/<name>` inside each install prefix. Tools such as `ros2 pkg`, launch, and `ament_index_python` use it to locate packages and resources, and the `AMENT_PREFIX_PATH` environment variable lists the prefixes searched.

**CMake imported target.** A named library target (such as `rclcpp::rclcpp`) exported by a package's CMake config. Linking to it brings include directories, compile definitions, and transitive dependencies automatically.

**Entry point (setuptools).** A mapping in `setup.py` from a console-script name to a Python function. For `ament_python` packages, executables are generated from entry points and installed into `lib/<package>/` so `ros2 run` can find them.

### Tool Landscape and Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Colcon, Ament, and Rosdep Pipeline (svg_diagram)</title>
<rect width="720" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="10" y="20" font-size="13" font-weight="bold" fill="#222222">Colcon, Ament, and Rosdep Pipeline (svg_diagram)</text>
<text x="20" y="42" font-size="11" font-weight="bold" fill="#3367d6">1. RESOLVE</text>
<rect x="20" y="48" width="190" height="58" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="115" y="72" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">src/ packages</text>
<text x="115" y="90" font-size="9" text-anchor="middle" fill="#333333">package.xml dependency keys</text>
<rect x="265" y="48" width="190" height="58" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="360" y="72" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">rosdep install</text>
<text x="360" y="90" font-size="9" text-anchor="middle" fill="#333333">key to apt / pip rule lookup</text>
<rect x="510" y="48" width="190" height="58" rx="5" fill="#e8f0fe" stroke="#3367d6" stroke-width="1.5" />
<text x="605" y="72" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">System dependencies</text>
<text x="605" y="90" font-size="9" text-anchor="middle" fill="#333333">apt, pip, other installers</text>
<line x1="210" y1="77" x2="263" y2="77" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<line x1="455" y1="77" x2="508" y2="77" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<path d="M605,106 L605,124 L115,124 L115,141" fill="none" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<text x="20" y="138" font-size="11" font-weight="bold" fill="#2e7d32">2. BUILD</text>
<rect x="20" y="146" width="190" height="58" rx="5" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="115" y="170" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">colcon build</text>
<text x="115" y="188" font-size="9" text-anchor="middle" fill="#333333">graph, order, parallel workers</text>
<rect x="265" y="146" width="190" height="58" rx="5" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="360" y="170" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">ament_cmake / ament_python</text>
<text x="360" y="188" font-size="9" text-anchor="middle" fill="#333333">per-package configure + install</text>
<rect x="510" y="146" width="190" height="58" rx="5" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="605" y="170" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">build/ install/ log/</text>
<text x="605" y="188" font-size="9" text-anchor="middle" fill="#333333">ament index + setup scripts</text>
<line x1="210" y1="175" x2="263" y2="175" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<line x1="455" y1="175" x2="508" y2="175" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<path d="M605,204 L605,222 L115,222 L115,239" fill="none" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<text x="20" y="236" font-size="11" font-weight="bold" fill="#e65100">3. USE</text>
<rect x="20" y="244" width="190" height="58" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="115" y="268" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">source install/setup.bash</text>
<text x="115" y="286" font-size="9" text-anchor="middle" fill="#333333">overlay on the underlay</text>
<rect x="265" y="244" width="190" height="58" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="360" y="268" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">Environment variables</text>
<text x="360" y="286" font-size="9" text-anchor="middle" fill="#333333">AMENT_PREFIX_PATH, PYTHONPATH, ...</text>
<rect x="510" y="244" width="190" height="58" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="605" y="268" font-size="11" font-weight="bold" text-anchor="middle" fill="#111111">ros2 run / launch / test</text>
<text x="605" y="286" font-size="9" text-anchor="middle" fill="#333333">packages found via ament index</text>
<line x1="210" y1="273" x2="263" y2="273" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<line x1="455" y1="273" x2="508" y2="273" stroke="#555555" stroke-width="1.5" marker-end="url(#cap)" />
<text x="10" y="322" font-size="10" fill="#555555">rosdep reads only package.xml. colcon delegates compilation to CMake or setuptools through ament conventions.</text>
</svg>

```mermaid
flowchart TD
    A["Clean shell: source underlay only"] --> B["vcs import src from .repos (optional)"]
    B --> C["sudo apt update; rosdep update"]
    C --> D["rosdep install --from-paths src --ignore-src -r -y"]
    D --> E["colcon build (symlink-install, mixins, cmake-args)"]
    E --> F{"Build succeeded?"}
    F -- No --> F1["Read log/latest_build/PKG/stdout_stderr.log; fix package.xml, CMake, or code"]
    F1 --> E
    F -- Yes --> G["colcon test --return-code-on-test-failure"]
    G --> H["colcon test-result --verbose"]
    H --> I{"All tests pass?"}
    I -- No --> I1["Inspect log/latest_test/PKG; rerun with --packages-select PKG"]
    I1 --> G
    I -- Yes --> J["source install/setup.bash in a new shell"]
    J --> K["ros2 run / ros2 launch"]
```

### Workspace Layout

```text
ws/
├── src/                     # you write and version-control this
│   ├── robot_interfaces/
│   ├── robot_driver/
│   └── robot_tools/
├── build/                   # per-package build trees (CMake caches, objects, Python build dirs)
├── install/                 # per-package install prefixes plus top-level setup scripts
│   ├── setup.bash           # source this: chains underlays and all packages in this workspace
│   ├── local_setup.bash     # this workspace only, without chaining underlays
│   ├── _local_setup_util_sh.py
│   ├── robot_driver/
│   └── ...
└── log/
    ├── latest -> latest_build
    ├── latest_build/        # symlink to the newest build log directory
    └── latest_test/
```

| Concept | Behavior |
| --- | --- |
| **Isolated install** (default) | Each package installs into `install/<pkg>/`. Packages cannot accidentally overwrite each other's files |
| **`--merge-install`** | All packages install into a single `install/` prefix. The environment gets shorter (helpful for Windows path limits) but file collisions between packages become possible |
| **`--symlink-install`** | Files that are not generated by the build (Python sources, launch files, configs, URDFs) are installed as symlinks to `src/`, so edits take effect without rebuilding |
| **`COLCON_IGNORE`** | An empty file with this name in a directory makes colcon skip that directory and its subdirectories |

Build in a **clean shell** that has sourced only the underlay (for example `/opt/ros/<distro>/setup.bash`). Building in a shell that already sourced the same workspace's older `install/` can make CMake find stale copies of the packages being rebuilt and produce confusing mixtures.

### The Package Manifest: package.xml

The manifest declares identity and dependencies. REP-149 format 3 is the current format.

```xml
<?xml version="1.0"?>
<?xml-model href="http://download.ros.org/schema/package_format3.xsd" schematypens="http://www.w3.org/2001/XMLSchema"?>
<package format="3">
  <name>robot_driver</name>
  <version>0.1.0</version>
  <description>Differential drive hardware interface and driver node</description>
  <maintainer email="dev@example.com">Robot Team</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>robot_interfaces</depend>
  <depend>yaml-cpp</depend>
  <build_depend>eigen</build_depend>
  <exec_depend condition="$ROS_VERSION == 2">ros2launch</exec_depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>
  <test_depend>ament_cmake_gtest</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

#### Dependency tags

| Tag | Meaning |
| --- | --- |
| `<buildtool_depend>` | Tool needed to build the package (for example `ament_cmake`, `rosidl_default_generators`) |
| `<build_depend>` | Needed at compile time (headers, libraries) |
| `<build_export_depend>` | Needed by anything that **builds against** this package (public headers include its headers) |
| `<exec_depend>` | Needed at runtime (shared libraries, executables, launch dependencies) |
| `<depend>` | Shorthand for `build_depend` + `build_export_depend` + `exec_depend`. The usual choice for ROS libraries a C++ package uses publicly |
| `<test_depend>` | Needed only for tests |
| `<doc_depend>` | Needed only for documentation generation |
| `<buildtool_export_depend>` | Build tools that dependent packages also need |
| `<group_depend>`, `<member_of_group>` | Dependency on, or membership in, a named group. Interface packages use `rosidl_interface_packages` |
| `<conflict>`, `<replace>` | Package conflicts and replacements |

Attributes:

- **Conditions**: `condition="$ROS_VERSION == 2"` or `"$ROS_DISTRO == jazzy"`. rosdep evaluates conditions using the environment variables `ROS_VERSION`, `ROS_DISTRO`, and `ROS_PYTHON_VERSION`, which are set when the ROS environment is sourced.
- **Versions**: `version_lt`, `version_lte`, `version_eq`, `version_gte`, `version_gt` on dependency tags.

The names inside dependency tags are **rosdep keys**, not necessarily apt package names. `yaml-cpp` and `eigen` are keys that rosdep maps to `libyaml-cpp-dev` and `libeigen3-dev` on Ubuntu.

### Ament: Build Types and Conventions

#### ament_cmake

A full-featured C++ package skeleton using library targets, installation, exports, and tests:

```cmake
cmake_minimum_required(VERSION 3.8)
project(robot_driver)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(robot_interfaces REQUIRED)
find_package(yaml-cpp REQUIRED)

# Library with public headers under include/robot_driver/
add_library(driver_core src/driver_core.cpp)
target_include_directories(driver_core PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
target_compile_features(driver_core PUBLIC cxx_std_17)
ament_target_dependencies(driver_core PUBLIC rclcpp robot_interfaces)
target_link_libraries(driver_core PUBLIC yaml-cpp)

# Node executable
add_executable(driver_node src/driver_node.cpp)
target_link_libraries(driver_node PRIVATE driver_core)

# Installation
install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS driver_core
  EXPORT export_${PROJECT_NAME}
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)
install(TARGETS driver_node DESTINATION lib/${PROJECT_NAME})   # where ros2 run looks
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})

# Exports for downstream packages
ament_export_targets(export_${PROJECT_NAME} HAS_LIBRARY_TARGET)
ament_export_dependencies(rclcpp robot_interfaces yaml-cpp)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  find_package(ament_cmake_gtest REQUIRED)
  ament_lint_auto_find_test_dependencies()
  ament_add_gtest(test_driver_core test/test_driver_core.cpp)
  target_link_libraries(test_driver_core driver_core)
endif()

ament_package()   # must be the last call
```

Key rules:

- **Executables must be installed to `lib/<package_name>/`.** `ros2 run` searches there, and installing to `bin/` makes `ros2 run` fail with "No executable found".
- **Anything runtime-loaded must be installed**: launch files, parameter YAML, URDF/Xacro, meshes, maps, and RViz configs go under `share/<package_name>/`. `--symlink-install` does not replace `install()` rules for files CMake never installed.
- **`ament_package()` goes last**, because it finalizes exports and generates the package config files.
- **Public headers under `include/<package_name>/`** reduce header-name collisions between overlay packages.
- **Dependency parity.** Every `find_package(X)` that the package truly needs should have a matching dependency in `package.xml`. CMake does not check this, and rosdep cannot detect omissions.
- **Newer distributions move toward linking imported targets directly** (`target_link_libraries(tgt PUBLIC rclcpp::rclcpp)`) in place of `ament_target_dependencies`, and may emit deprecation warnings for the older macro. Check the installed distribution's guidance.
- `ament_export_targets(... HAS_LIBRARY_TARGET)` plus `ament_export_dependencies` is the modern export pattern, and downstream packages then link with `robot_driver::driver_core`.

#### ament_python

```text
robot_tools/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/robot_tools             # empty marker file registered in the ament index
├── robot_tools/
│   ├── __init__.py
│   └── status_monitor.py
├── launch/tools.launch.py
└── test/test_flake8.py
```

```python
from glob import glob
from setuptools import find_packages, setup

package_name = "robot_tools"

setup(
    name=package_name,
    version="0.1.0",
    packages=find_packages(exclude=["test"]),
    data_files=[
        ("share/ament_index/resource_index/packages", ["resource/" + package_name]),
        ("share/" + package_name, ["package.xml"]),
        ("share/" + package_name + "/launch", glob("launch/*.launch.py")),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
    maintainer="Robot Team",
    maintainer_email="dev@example.com",
    description="Operator tools",
    license="Apache-2.0",
    tests_require=["pytest"],
    entry_points={
        "console_scripts": [
            "status_monitor = robot_tools.status_monitor:main",
        ],
    },
)
```

```ini
# setup.cfg : install executables where ros2 run expects them
[develop]
script_dir=$base/lib/robot_tools
[install]
install_scripts=$base/lib/robot_tools
```

Rules:

- The **resource marker file** and its `data_files` entry register the package in the ament index. Without them, `ros2 pkg` and `ros2 run` do not see the package.
- **`data_files` is an explicit allowlist.** A new launch file is not installed until it matches a glob or is listed, and it does not appear in the `install/` tree otherwise.
- Use **underscore keys** (`script_dir`, `install_scripts`) in `setup.cfg`. Dash-separated forms trigger setuptools warnings and are slated for removal.
- The `package.xml` for a Python package uses `<buildtool_depend>ament_python</buildtool_depend>`, `<exec_depend>rclpy</exec_depend>`, `<test_depend>python3-pytest</test_depend>`, and `<build_type>ament_python</build_type>` in `<export>`.

**Packaging status.** The Python Packaging Authority is deprecating `setup.py`-based building and installing, the mechanism `ament_python` packages have always used and currently the only one colcon supports for them. A prototype colcon extension that opts in to the standards-based workflow (PEP 517, 621, and 660) was released for testing. On some distributions, every `ament_python` package consequently emits a SetuptoolsDeprecationWarning during build. These warnings are known and generally harmless, and the exact behavior depends on the installed setuptools version. [Inference] Expect the packaging model for `ament_python` to keep evolving, so avoid depending on setuptools internals. [openrobotics](https://discourse.openrobotics.org/t/call-for-testing-standards-based-python-packaging-with-colcon/32008)[readthedocs](https://ros2-tutorial.readthedocs.io/en/latest/create_python_package.html)

#### Hybrid and interface packages

- **`ament_cmake_python`** lets a CMake package also install Python modules via `ament_python_install_package(${PROJECT_NAME})`, useful for C++ libraries with Python helpers.
- **Interface packages** (`.msg`, `.srv`, `.action`) use `rosidl_generate_interfaces`:

```cmake
cmake_minimum_required(VERSION 3.8)
project(robot_interfaces)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/DriveStatus.msg"
  DEPENDENCIES std_msgs)

ament_export_dependencies(rosidl_default_runtime)
ament_package()
```

```xml
<buildtool_depend>ament_cmake</buildtool_depend>
<buildtool_depend>rosidl_default_generators</buildtool_depend>
<depend>std_msgs</depend>
<exec_depend>rosidl_default_runtime</exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
```

Keep interface definitions in a **dedicated package** so that C++ and Python consumers depend on it without circular dependencies.

#### Ament index in practice

```python
from ament_index_python.packages import get_package_share_directory, get_package_prefix

share = get_package_share_directory("robot_driver")    # .../install/robot_driver/share/robot_driver
cfg = share + "/config/driver.yaml"
```

`get_package_share_directory` raises `PackageNotFoundError` when the package is not on `AMENT_PREFIX_PATH`, which usually means the workspace was not sourced.

#### Testing and linting

`ament_lint_auto` finds and runs the lint packages that a package lists as test dependencies. `ament_lint_common` bundles the usual set:

| Linter | Checks |
| --- | --- |
| `ament_copyright` | License headers |
| `ament_cppcheck`, `ament_cpplint`, `ament_uncrustify` / `ament_clang_format` | C++ analysis and style |
| `ament_lint_cmake` | CMake style |
| `ament_flake8`, `ament_pep257` | Python style and docstrings |
| `ament_xmllint` | `package.xml` schema validity |

Test frameworks: GoogleTest via `ament_cmake_gtest`, `ament_cmake_pytest` for Python tests in CMake packages, and pytest for `ament_python` packages. `launch_testing` supports integration tests that start nodes. Lint tests count as tests, so failures appear in `colcon test-result`.

### colcon

#### Installation and discovery

```bash
sudo apt install python3-colcon-common-extensions      # or: sudo apt install ros-dev-tools
colcon version-check                                   # compares installed colcon packages with PyPI
colcon extensions                                      # list loaded extensions
```

#### Core verbs

| Verb | Purpose |
| --- | --- |
| `colcon build` | Build packages |
| `colcon test` | Run tests of built packages |
| `colcon test-result` | Summarize test results from the last run |
| `colcon list` | List discovered packages (`--names-only`, `--topological-order`, `--paths-only`, `--packages-up-to`) |
| `colcon graph` | Print the dependency graph (`--dot` for Graphviz) |
| `colcon info` | Show package metadata |
| `colcon mixin` | Manage named bundles of arguments |
| `colcon extensions`, `colcon extension-points` | Inspect plugins |

Extensions such as `colcon-clean` (workspace cleanup) and `colcon-cd` (jump to a package directory) are installed separately where needed.

#### Selecting packages

```bash
colcon build                                           # everything under src/
colcon build --packages-select robot_driver            # exactly these
colcon build --packages-up-to robot_bringup            # the package and all of its dependencies
colcon build --packages-above robot_interfaces         # the package and everything that depends on it
colcon build --packages-skip robot_sim                 # all except these
colcon build --packages-select-regex "^robot_.*"
colcon build --packages-select-build-failed            # retry only failures from the last run
colcon test  --packages-select-test-failures           # rerun only failed tests
colcon build --packages-select-by-dep rclcpp           # packages that depend on a given package
```

`--packages-select` builds **only** the named packages. After changing an interface package, use `--packages-above` (or `--packages-up-to` the leaf) so dependents are rebuilt and regenerated bindings stay consistent. Building only the changed package can leave dependents compiled against stale headers.

#### Build options

| Option | Effect |
| --- | --- |
| `--symlink-install` | Symlink non-generated files for fast iteration on Python, launch, and config files |
| `--merge-install` | Install all packages into one prefix |
| `--cmake-args -DCMAKE_BUILD_TYPE=Release` | Pass arguments to CMake for every CMake package. Terminate the list with `--` before other options when needed |
| `--cmake-args -DBUILD_TESTING=OFF` | Skip building tests |
| `--cmake-args -DCMAKE_EXPORT_COMPILE_COMMANDS=ON` | Generate `compile_commands.json` for clangd and clang-tidy |
| `--cmake-clean-cache`, `--cmake-force-configure`, `--cmake-clean-first` | Reset or force reconfiguration |
| `--cmake-target <target>` | Build a specific target |
| `--parallel-workers N` | Number of packages built concurrently |
| `--executor sequential` | Build one package at a time |
| `--continue-on-error` | Keep building packages that do not depend on a failed one |
| `--event-handlers console_direct+` | Stream output live. `console_cohesion+` prints each package's output at completion. `status-` and `summary-` toggle those lines |
| `--allow-overriding <pkg>...` | Permit overriding packages that already exist in an underlay |
| `--base-paths <dir>...` | Search directories other than `src` |
| `--build-base`, `--install-base`, `--log-base` | Relocate output directories |
| `--mixin <name>...` | Apply named argument bundles |

#### Mixins and defaults

Mixins package common option sets:

```bash
colcon mixin add default https://raw.githubusercontent.com/colcon/colcon-mixin-repository/master/index.yaml
colcon mixin update default
colcon mixin list
colcon build --mixin rel-with-deb-info compile-commands
```

Available names depend on the mixin repository version, so run `colcon mixin list` to see them. Typical entries cover build types, sanitizers, `compile-commands`, `ccache`, and coverage settings.

Persistent defaults go in a YAML file (`$COLCON_HOME/defaults.yaml`, by default `~/.colcon/defaults.yaml`, or the file named by `COLCON_DEFAULTS_FILE`):

```yaml
build:
  symlink-install: true
  event-handlers:
    - console_cohesion+
  cmake-args:
    - -DCMAKE_BUILD_TYPE=RelWithDebInfo
    - -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
test:
  event-handlers:
    - console_direct+
  return-code-on-test-failure: true
```

Defaults make behavior depend on the machine. Commit CI flags explicitly in the pipeline definition so that local and CI builds do not silently diverge.

#### Testing

```bash
colcon test --packages-select robot_driver --event-handlers console_direct+
colcon test --ctest-args -R "test_driver_core" --pytest-args -k "monitor"
colcon test --retest-until-fail 5            # detect flaky tests by repetition
colcon test --retest-until-pass 3            # tolerate known-flaky tests (use sparingly)
colcon test --return-code-on-test-failure    # non-zero exit when any test fails
colcon test-result --verbose                 # list individual failures
colcon test-result --all                     # include passing tests
```

`colcon test` returns success even when tests fail unless `--return-code-on-test-failure` is passed. CI pipelines that omit the flag report green builds with failing tests.

#### Logs and results

```text
log/latest_build/<pkg>/stdout_stderr.log     # combined compiler and tool output for the package
log/latest_build/<pkg>/command.log           # commands executed
log/latest_build/events.log                  # event stream for the whole run
log/latest_test/<pkg>/...                    # test logs
build/<pkg>/Testing/ and test_results/       # XML test result files
```

When the console output scrolls past, read `stdout_stderr.log` for the failing package directly.

#### Environment scripts

```bash
source install/setup.bash          # chains underlays recorded at build time, then this workspace
source install/local_setup.bash    # this workspace only
```

Sourcing sets or extends `AMENT_PREFIX_PATH`, `CMAKE_PREFIX_PATH`, `PATH`, `LD_LIBRARY_PATH`, `PYTHONPATH`, and `COLCON_PREFIX_PATH`. Open a **new shell** (or re-source) after the first build of a workspace so new packages and new environment hooks take effect. The `ros2` command line and launch rely entirely on these variables.

#### Symlink-install semantics and caveats

- Symlinks apply only to files that the package installs without transformation (Python modules, launch, config, URDF). Compiled artifacts are still copied at install time, so C++ changes need a rebuild.
- Adding a new file to an `ament_python` package that is not in `data_files`, or a new `install()` rule in CMake, requires a rebuild because the install rule must exist before a symlink is created.
- Deleting a source file leaves a dangling symlink until the next build.
- A field report found that the shebang workaround for virtual environments does not cover `--symlink-install`: that editable-style code path keeps the system interpreter in the generated console scripts, so `ros2 run` may use the system Python even with a virtual environment active. When a Python package must run in a specific virtual environment, test with and without symlink installs, and verify the interpreter line of the generated script. [openrobotics](https://discourse.openrobotics.org/t/uv-on-ros-2-a-field-report-on-workspace-level-virtual-environments-five-failure-modes-and-minimal-colcon-ament-proposals/57111)

#### Parallelism and build time

Package build times form a DAG. With $t_p$ the build time of package $p$ and $W$ parallel workers, a lower bound on wall-clock time is:

$$T \;\ge\; \max\!\left(T_{crit},\; \frac{\sum_p t_p}{W}\right),\qquad T_{crit} = \max_{\text{paths}} \sum_{p \in \text{path}} t_p$$

where $T_{crit}$ is the **critical path**, the longest dependency chain. Adding workers beyond the point where the second term falls below $T_{crit}$ cannot reduce build time.

**Example.** A workspace has an interface package (10 s) that all others depend on, a C++ library (120 s) that depends on it, and four independent applications (60 s each) that depend on the library. Then $T_{crit} = 10 + 120 + 60 = 190$ s and $\sum t_p = 10 + 120 + 240 = 370$ s. With $W = 4$, $370/4 = 92.5$ s, so the critical path (190 s) dominates and more workers do not help. Splitting the library into independent parts is what shortens the critical path.

**Memory and CPU.** Each worker may run its own compiler jobs. With $J$ compile jobs per package, the number of simultaneous compiler processes is about $W \cdot J$. Heuristic limits:

$$W \cdot J \lesssim N_{cores},\qquad W \cdot J \cdot m \lesssim M_{RAM}$$

where $m$ is the peak memory of one compile job (template-heavy C++ can need 1 to 3 GB or more per job). Exhausting RAM causes the kernel to kill compilers, which appears as a sudden "Killed" or "internal compiler error". Lower `--parallel-workers` and `MAKEFLAGS=-j`/`CMAKE_BUILD_PARALLEL_LEVEL` first when this occurs. [Inference] The best split between workers and per-package jobs depends on workspace shape, so measure it on the target machine.

### rosdep

#### Concepts

- **Rosdep key**: an abstract dependency name used in `package.xml` (`yaml-cpp`, `python3-numpy`, `rclcpp`).
- **Rules**: YAML data that maps each key to installable names per operating system, version, and installer. The default rules live in the `rosdistro` repository (files such as `base.yaml` and `python.yaml`), and `distribution.yaml` for each ROS distribution maps ROS package names to released packages.
- **Sources**: URLs listed under `/etc/ros/rosdep/sources.list.d/`. `rosdep update` downloads them into a local cache.
- **`--ignore-src`**: skip keys that correspond to packages present in the workspace sources, so rosdep does not try to install a binary copy of something you are building.

Resolution flow for each key declared in the workspace:

```mermaid
flowchart LR
    K["Key from package.xml, e.g. rclcpp or yaml-cpp"] --> S{"Is it a package in src/ and --ignore-src given?"}
    S -- Yes --> SK["Skip: colcon builds it"]
    S -- No --> R{"Rule found in cached rosdep sources for this OS and distro?"}
    R -- No --> ER["Error: Cannot locate rosdep definition for key"]
    R -- Yes --> I{"Installer"}
    I --> A["apt: ros-DISTRO-rclcpp or libyaml-cpp-dev"]
    I --> P["pip: Python package"]
    I --> O["Other: brew, dnf, pacman, and so on"]
    A --> IN["Install missing packages"]
    P --> IN
    O --> IN
```

#### Setup

```bash
sudo rosdep init            # once per machine; creates /etc/ros/rosdep/sources.list.d/20-default.list
rosdep update               # per user; refreshes the local cache (do not run with sudo)
```

Many distribution images (for example the official `ros` Docker images) already run `rosdep init`. Run `rosdep update` regularly, and always in CI, since the cache goes stale as `rosdistro` changes.

#### Commands

```bash
# The canonical call: install everything the workspace needs
rosdep install --from-paths src --ignore-src -r -y --rosdistro $ROS_DISTRO

# Preview without installing
rosdep install --from-paths src --ignore-src --simulate

# Check whether all dependencies are satisfied
rosdep check --from-paths src --ignore-src

# Inspect keys and rules
rosdep keys --from-paths src --ignore-src          # list resolved keys
rosdep resolve yaml-cpp                            # show what a key maps to on this OS
rosdep where-defined yaml-cpp                      # which sources define it
rosdep what-needs yaml-cpp                         # which packages in the cache need it (where supported)
rosdep db                                          # dump the cached database
```

| Option | Meaning |
| --- | --- |
| `--from-paths DIR...` | Scan these directories for `package.xml` files |
| `-i`, `--ignore-src` | Ignore keys satisfied by source packages in the scanned paths |
| `-y`, `--default-yes` | Answer yes to installer prompts |
| `-r` | Continue past errors in individual installs |
| `--rosdistro NAME` | Target ROS distribution, if `ROS_DISTRO` is not set |
| `--skip-keys "k1 k2"` | Do not resolve these keys (for dependencies you provide yourself) |
| `--dependency-types` | Restrict to `build`, `buildtool`, `build_export`, `buildtool_export`, `exec`, `test`, or `doc` |
| `-s`, `--simulate` | Print the installer commands without running them |
| `--reinstall` | Reinstall already installed dependencies |
| `--as-root <installer>:<bool>` | Control whether a given installer (for example `pip`) runs as root |
| `--os=ubuntu:noble` | Override OS detection |
| `rosdep update --include-eol-distros` | Include end-of-life distributions in the cache |

**Output** (representative)

```text
$ rosdep install --from-paths src --ignore-src -r -y
executing command [sudo -H apt-get install -y libyaml-cpp-dev]
...
#All required rosdeps installed successfully

$ rosdep resolve yaml-cpp
#apt
libyaml-cpp-dev

$ rosdep check --from-paths src --ignore-src
All system dependencies have been satisfied
```

`rosdep install` invokes `sudo` itself for system installers. Run it as a normal user.

#### Writing custom rules

Use custom rules for proprietary or internal libraries.

```yaml
# ~/rosdep/my-rules.yaml
vendor_motor_sdk:
  ubuntu:
    jammy: [libvendor-motor-sdk-dev]
    noble: [libvendor-motor-sdk-dev]
python3-fastcrc-pip:
  ubuntu:
    pip:
      packages: [fastcrc]
```

Register the file by adding a line to a sources list **before** the default entry. Sources are consulted in filename order, and the first rule found for a key wins:

```bash
echo "yaml file:///home/dev/rosdep/my-rules.yaml" | sudo tee /etc/ros/rosdep/sources.list.d/10-local.list
rosdep update
rosdep resolve vendor_motor_sdk
```

Then declare `<depend>vendor_motor_sdk</depend>` in `package.xml`. For CI, commit the rules file to the repository and register it in the container build.

#### Pip dependencies and PEP 668

rosdep can resolve keys to pip packages. It treats pip as a system-level package manager and installs globally as root, and on Python 3.11 and later that requires pip's break-system-packages option because of PEP 668. The recommended approach is the `PIP_BREAK_SYSTEM_PACKAGES` environment variable. When sudo strips environment variables, setting `break-system-packages = true` in `/etc/pip.conf` is the alternative. [ros](https://docs.ros.org/en/independent/api/rosdep/html/pip_and_pep_668.html)

```bash
PIP_BREAK_SYSTEM_PACKAGES=1 rosdep install --from-paths src --ignore-src -r -y
# or, system-wide
printf "[install]\nbreak-system-packages = true\n" | sudo tee -a /etc/pip.conf
```

Trade-offs:

- Allowing system-wide pip installs risks conflicts with distribution-managed Python packages. Prefer apt-provided `python3-*` rosdep keys when they exist.
- Pinning pip dependencies in a virtual environment keeps the system interpreter clean, but ROS Python packages then need the virtual environment to see the system ROS packages (for example with system site packages) and the shebang caveat for entry points applies.
- Skip pip-resolved keys in rosdep (`--skip-keys`) and manage them with a lockfile when strict reproducibility matters.

### Worked Example: Three-Package Workspace

#### Layout and dependencies

```text
ws/src/
├── robot_interfaces/   (ament_cmake, rosidl)    DriveStatus.msg
├── robot_driver/       (ament_cmake, C++)       depends on rclcpp, robot_interfaces, yaml-cpp
└── robot_tools/        (ament_python)           depends on rclpy, robot_interfaces
```

`robot_interfaces/msg/DriveStatus.msg`:

```text
std_msgs/Header header
float32 left_velocity
float32 right_velocity
bool estop
```

`robot_tools/package.xml` (dependencies shown):

```xml
<buildtool_depend>ament_python</buildtool_depend>
<exec_depend>rclpy</exec_depend>
<exec_depend>robot_interfaces</exec_depend>
<test_depend>ament_copyright</test_depend>
<test_depend>ament_flake8</test_depend>
<test_depend>ament_pep257</test_depend>
<test_depend>python3-pytest</test_depend>
<export>
  <build_type>ament_python</build_type>
</export>
```

#### Inspecting the graph

```bash
cd ~/ws
colcon list --topological-order --names-only
colcon graph
colcon graph --dot | dot -Tpng -o graph.png
```

**Output** (representative)

```text
$ colcon list --topological-order --names-only
robot_interfaces
robot_driver
robot_tools

$ colcon graph
robot_driver      + robot_interfaces
robot_interfaces  +
robot_tools       + robot_interfaces
```

`robot_driver` and `robot_tools` both depend on `robot_interfaces` and not on each other, so colcon can build them in parallel after the interface package finishes.

#### Bootstrap script

```bash
#!/usr/bin/env bash
# bootstrap.sh : reproducible fresh-clone build
set -euo pipefail

source /opt/ros/"${ROS_DISTRO:?set ROS_DISTRO}"/setup.bash   # underlay only
cd "$(dirname "$0")"

# 1. Fetch sources (optional)
[ -f robot.repos ] && vcs import src < robot.repos

# 2. Resolve system dependencies
sudo apt-get update
rosdep update
PIP_BREAK_SYSTEM_PACKAGES=1 rosdep install --from-paths src --ignore-src -r -y

# 3. Build
colcon build --symlink-install \
  --event-handlers console_cohesion+ \
  --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

# 4. Test
source install/setup.bash
colcon test --event-handlers console_direct+ --return-code-on-test-failure
colcon test-result --verbose
```

**Output** (representative; times vary)

```text
Starting >>> robot_interfaces
Finished \<\<< robot_interfaces [4.12s]
Starting \>\>> robot_driver
Starting >>> robot_tools
Finished <<< robot_tools [1.05s]
Finished <<< robot_driver [18.7s]

Summary: 3 packages finished [19.9s]
  1 package had stderr output: robot_tools
```

"stderr output" for `robot_tools` is typically the setuptools deprecation warning described earlier and is not a failure.

### CI Integration

A containerized GitHub Actions job (action versions and runner labels change over time, so pin and review them):

```yaml
name: build-and-test
on: [push, pull_request]

jobs:
  ros:
    runs-on: ubuntu-24.04
    container: ros:jazzy
    defaults:
      run:
        shell: bash            # the container default shell may be sh, which lacks 'source'
    steps:
      - uses: actions/checkout@v4
        with:
          path: ws/src/my_robot
      - name: Install dependencies
        run: |
          apt-get update
          rosdep update
          cd ws
          PIP_BREAK_SYSTEM_PACKAGES=1 rosdep install --from-paths src --ignore-src -r -y
      - name: Build
        run: |
          source /opt/ros/jazzy/setup.bash
          cd ws
          colcon build --event-handlers console_cohesion+ \
            --cmake-args -DCMAKE_BUILD_TYPE=Release
      - name: Test
        run: |
          source /opt/ros/jazzy/setup.bash
          cd ws
          colcon test --event-handlers console_direct+ --return-code-on-test-failure
          colcon test-result --verbose
```

CI guidelines:

- Build in a **fresh container** so undeclared dependencies surface as failures.
- Cache `ccache` directories and downloaded sources, not `install/` from different compiler or distribution versions.
- Upload `log/` and `test_results` as artifacts on failure.
- Pin the distribution image tag, and rerun periodically against a newer image to catch drift.

### Docker Layering Pattern

```dockerfile
FROM ros:jazzy

# Layer 1: dependency manifests only, so rosdep results cache until a package.xml changes
WORKDIR /ws
COPY src/robot_interfaces/package.xml src/robot_interfaces/package.xml
COPY src/robot_driver/package.xml     src/robot_driver/package.xml
COPY src/robot_tools/package.xml      src/robot_tools/package.xml
RUN apt-get update && \
    PIP_BREAK_SYSTEM_PACKAGES=1 rosdep install --from-paths src --ignore-src -r -y && \
    rm -rf /var/lib/apt/lists/*

# Layer 2: sources and build
COPY src/ src/
RUN . /opt/ros/jazzy/setup.sh && colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
```

Copying only manifests first makes the expensive dependency layer reusable until dependencies change. Running `rosdep update` may be needed on images where the cache is missing or stale.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `colcon: command not found` | Not installed | `sudo apt install python3-colcon-common-extensions` or install `ros-dev-tools` |
| `Could not find a package configuration file provided by "X"` | Dependency not installed or not declared | Add `<depend>` to `package.xml`, run `rosdep install`, source the underlay |
| `Cannot locate rosdep definition for [key]` | Misspelled key, missing rule, or stale cache | Run `rosdep update`. Check the key with `rosdep resolve`. Add a custom rule or use `--skip-keys` |
| rosdep fails installing pip packages on newer Ubuntu | PEP 668 externally-managed environment | Use `PIP_BREAK_SYSTEM_PACKAGES=1` or `/etc/pip.conf`, or prefer apt keys |
| `package 'X' not found` from `ros2 run` or launch | Workspace not sourced, or package not installed | `source install/setup.bash` in the same shell. Check `ros2 pkg list` |
| `No executable found` | Executable not installed to `lib/<pkg>/` | Fix `install(TARGETS ... DESTINATION lib/${PROJECT_NAME})` or `setup.cfg` script directories |
| `ModuleNotFoundError` for your own Python module | Package not in `find_packages`, not sourced, or stale environment | Check `packages=` in `setup.py`, rebuild, re-source |
| Launch file or YAML not found at runtime | Not installed | Add to `install(DIRECTORY ...)` or `data_files` |
| Edits to Python files do not take effect | Built without `--symlink-install`, or old environment | Rebuild with `--symlink-install` or rebuild after each change |
| `Duplicate package names not supported` | The same package appears twice under `src/` | Remove the duplicate or add `COLCON_IGNORE` |
| Warning that a package overrides one in an underlay | A source package shadows an installed binary | Intentional: add `--allow-overriding <pkg>`. Otherwise remove the duplicate |
| Dependents fail after an interface change | Built only the changed package | Rebuild with `--packages-above <pkg>` |
| `Killed` or internal compiler error during build | Out of memory | Reduce `--parallel-workers` and per-package jobs |
| Tests pass locally, fail in CI | Undeclared dependency, different environment, or order-dependent tests | Build in a clean container, review `package.xml`, run with `--retest-until-fail` |
| CI is green but tests failed | `--return-code-on-test-failure` missing | Add the flag and run `colcon test-result` |
| Stale behavior after dependency upgrades | Old CMake caches | `--cmake-clean-cache` or remove the package's `build/` and `install/` directories |
| `rosdep init` reports it already exists | Initialized earlier | Skip it and run `rosdep update` |
| rosdep cannot reach rules | Proxy or network restrictions | Configure proxy variables for `rosdep update`, or mirror the sources locally |

### Best Practices

- Keep `package.xml` honest. Declare every direct dependency with the narrowest tag that is correct, and validate with a build in a clean container.
- Prefer apt-based rosdep keys over pip keys for system-wide installs, and isolate pip dependencies when exact versions matter.
- Build and test in **clean shells**. Source only the underlay before building, and source the overlay in a new shell for running.
- Use `--symlink-install` for development, and a non-symlink build for release artifacts and CI, so install rules are exercised.
- Install everything the runtime needs under `share/<pkg>/` with explicit rules, and treat symlinks as a development convenience.
- Put interfaces in their own package, and rebuild dependents with `--packages-above` after interface changes.
- Pass `--return-code-on-test-failure` in CI, and archive `log/` on failure.
- Set explicit CMake build types (`Release` or `RelWithDebInfo`). Default builds can be unoptimized and slow at runtime.
- Use `ccache` and mixins for faster rebuilds, and keep workspace-specific defaults in version-controlled scripts.
- Document the distribution and OS the workspace targets, and pin images in CI.

### Limitations

- rosdep resolves dependencies, not versions, in most cases. It installs whatever version the OS repositories provide, so exact version control needs other mechanisms (container images, lockfiles, vendored sources).
- rosdep cannot see dependencies that exist only in `CMakeLists.txt`, `setup.py`, or source includes.
- colcon provides no sandboxing. Builds use the host environment, so environment differences change results.
- `--symlink-install` has edge cases around new files, deleted files, and interpreter selection for Python entry points.
- `ament_python` currently depends on setuptools behaviors that are deprecated upstream, and the supported workflow may change as standards-based Python packaging support matures.
- Parallel builds interact with memory limits. Compile failures from out-of-memory conditions can look like random errors.
- Behavior and options vary by tool version and distribution. Script against documented options, and review release notes when upgrading.

**Conclusion**

The ROS 2 build workflow separates concerns cleanly. `package.xml` declares what a package needs, rosdep turns those declarations into installed system packages, ament conventions turn each package's sources into a standard installed layout and index entries, and colcon orchestrates the whole graph in dependency order, with tests and environment scripts on top. Reliable workflows hinge on a few habits: keep manifests accurate, build in clean shells and containers, install every runtime resource explicitly, rebuild dependents after interface changes, fail CI on test failures, and treat `--symlink-install` and pip-based dependencies as conveniences with known caveats. With those habits, a fresh clone builds the same way on a developer laptop, in CI, and on the robot.

**Related Topics**

- REP-149 package manifest format and REP-2000 platform support
- CMake for ROS 2: modern target-based exports, `ament_cmake_auto`, and install layouts
- Python packaging for ROS 2: `ament_python`, `ament_cmake_python`, and the move to pyproject-based builds
- `rosidl` interface generation and cross-language type support
- vcstool and `.repos` files for multi-repository workspaces
- Bloom, rosdistro, and the ROS build farm for releasing packages
- Cross-compilation and sysroots for embedded targets
- Docker and devcontainer workflows for reproducible ROS 2 environments
- ccache, sanitizers, and coverage builds with colcon mixins
- Testing with `launch_testing`, GoogleTest, and pytest in `colcon test`
- Virtual environments, Pixi, and other alternatives for Python dependency management alongside ROS 2
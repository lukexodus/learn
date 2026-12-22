## Package Design and Repository Organization


### Scope and Motivation

Package design and repository organization determine how a ROS 2 robotics codebase is decomposed, built, tested, released, and maintained. Poor boundaries cause long build times, circular dependencies, hard-to-reuse code, and fragile deployments. Good boundaries let teams work in parallel, swap hardware or simulators, and release components independently.

This reference covers:

- Package anatomy and build types
- Decomposition principles and package roles
- Dependency declaration and dependency-direction analysis
- Interface, library, and component separation
- Launch and configuration packaging
- Mono-repo versus multi-repo strategies
- Workspace tooling, CI, branching, versioning, and documentation
- Common anti-patterns and a design checklist

Behavior described here may vary by ROS 2 distribution, `colcon`, and `ament_cmake` version. Verify against the documentation of the distribution you target.

### Core Terminology

| Term | Definition |
| --- | --- |
| Package | The smallest buildable and releasable unit, identified by a `package.xml` manifest and a build type. |
| Workspace | A directory (usually containing `src/`) where `colcon` builds multiple packages into `build/`, `install/`, and `log/`. |
| Repository | A version-controlled collection of one or more packages. |
| Underlay / Overlay | An underlay is an already-sourced environment such as `/opt/ros/<distro>`. An overlay is a workspace layered on top, which can shadow underlay packages. |
| `ament` | The ROS 2 build and packaging system, providing `ament_cmake`, `ament_python`, the ament index, and linting tools. |
| `colcon` | The command-line build tool that discovers packages, orders them topologically, and builds and tests them. |
| `rosdep` | A tool that resolves manifest dependency keys to system or ROS packages and installs them. |
| Metapackage | A package that only declares runtime dependencies to group other packages. It contains no code. |
| Composable node (component) | A node compiled into a shared library and loaded into a container process at runtime. |
| Interface package | A package that defines `.msg`, `.srv`, and `.action` files and generates language bindings via `rosidl`. |

### Package Anatomy

#### Build Types

| Build type | Typical use | Key files |
| --- | --- | --- |
| `ament_cmake` | C++ libraries, nodes, interfaces, mixed packages, resource-only packages | `CMakeLists.txt`, `package.xml` |
| `ament_python` | Pure Python nodes and libraries | `setup.py`, `setup.cfg`, `resource/<pkg>`, `package.xml` |
| `cmake` | Plain CMake projects with no ament integration | `CMakeLists.txt`, `package.xml` |

`ament_cmake` can also install Python modules using `ament_cmake_python`, so mixed C++/Python packages do not need to be split.

#### `ament_cmake` Layout (C++)

```text
acme_amr_planning_core/
├── CMakeLists.txt
├── package.xml
├── README.md
├── CHANGELOG.rst
├── include/
│   └── acme_amr_planning_core/
│       ├── planner.hpp
│       └── visibility_control.hpp
├── src/
│   └── planner.cpp
└── test/
    └── test_planner.cpp
```

Headers live under `include/<package_name>/` so that includes read `#include <acme_amr_planning_core/planner.hpp>`. Installing headers into a package-specific directory avoids header collisions when overlays shadow underlay packages.

#### `ament_python` Layout

```text
acme_amr_tools/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/
│   └── acme_amr_tools          # empty marker file, name equals package name
├── acme_amr_tools/
│   ├── __init__.py
│   └── calibrate.py
└── test/
    ├── test_copyright.py
    ├── test_flake8.py
    └── test_pep257.py
```

A representative `setup.py`:

```python
from glob import glob
from setuptools import find_packages, setup

package_name = "acme_amr_tools"

setup(
    name=package_name,
    version="0.1.0",
    packages=find_packages(exclude=["test"]),
    data_files=[
        ("share/ament_index/resource_index/packages", ["resource/" + package_name]),
        ("share/" + package_name, ["package.xml"]),
        ("share/" + package_name + "/config", glob("config/*.yaml")),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
    maintainer="Robotics Team",
    maintainer_email="robotics@example.com",
    description="Command-line tools for the AMR platform",
    license="Apache-2.0",
    entry_points={
        "console_scripts": [
            "calibrate = acme_amr_tools.calibrate:main",
        ],
    },
)
```

#### Generating a Skeleton

```bash
ros2 pkg create --build-type ament_cmake \
  --license Apache-2.0 \
  --library-name acme_amr_planning_core \
  --dependencies rclcpp \
  acme_amr_planning_core
```

Common flags include `--build-type`, `--dependencies`, `--node-name`, `--library-name`, `--license`, `--description`, and `--destination-directory`. Available flags vary by distribution.

### Package Decomposition Principles

#### Guiding Principles

1. **Single responsibility.** A package should change for one reason, such as "planning algorithm changes" or "motor driver protocol changes".
2. **Separate interfaces from implementations.** Message, service, and action definitions go in dedicated packages so consumers can depend on the contract without depending on the implementation.
3. **Separate algorithm cores from ROS wrappers.** Pure C++ or Python libraries with no `rclcpp` or `rclpy` dependency are unit-testable, reusable outside ROS, and insulated from middleware API changes.
4. **Separate robot-agnostic code from robot-specific configuration.** Algorithms live in generic packages. Robot-specific URDFs, parameters, and launch files live in description, config, and bringup packages.
5. **Depend toward stability.** Frequently changing packages (applications, bringup) depend on rarely changing ones (interfaces, core libraries), never the reverse.
6. **Keep the build graph acyclic and shallow.** `colcon` rejects cyclic dependencies. Deep chains lengthen the critical build path.
7. **Make the public API explicit.** Topics, services, actions, parameters, TF frames, and exported headers are the package's contract. Document them and treat changes as API changes.

#### Standard Package Roles

| Role | Suggested name | Contents | Typical dependencies |
| --- | --- | --- | --- |
| Interfaces | `<proj>_interfaces` or `<proj>_msgs` | `.msg`, `.srv`, `.action` files | `builtin_interfaces`, `geometry_msgs`, `std_msgs` |
| Core library | `<proj>_<feature>_core` | ROS-agnostic algorithms | Eigen, STL, third-party libs |
| ROS wrapper | `<proj>_<feature>` or `<proj>_<feature>_ros` | Nodes, components, lifecycle nodes | `rclcpp`, core library, interfaces |
| Description | `<proj>_description` | URDF/xacro, meshes, RViz configs | `xacro` (exec), `robot_state_publisher` (exec) |
| Hardware | `<proj>_hardware` | `ros2_control` hardware interfaces, drivers, pluginlib descriptions | `hardware_interface`, `pluginlib`, vendor SDKs |
| Bringup | `<proj>_bringup` | Launch files, top-level params | `exec_depend` only |
| Config variants | `<proj>_config_<variant>` | Per-robot or per-site parameters and maps | `exec_depend` only |
| Simulation | `<proj>_simulation` | Worlds, models, simulator bridges | Simulator integration packages |
| Tools | `<proj>_tools` | CLI utilities, calibration, diagnostics | `rclpy` or `rclcpp` |
| Integration tests | `<proj>_integration_tests` | `launch_testing` system tests | `launch_testing_ament_cmake`, bringup |
| Metapackage | `<proj>` | Dependency list only | `exec_depend` on the above |
| Vendor | `<lib>_vendor` | Wraps a non-ROS third-party library | The third-party library |

#### Layered Architecture for Robot Software

Dependencies flow downward in the following diagram. Lower layers are more stable and are depended on by more packages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Layered package architecture (svg_diagram)">
<title>Layered Package Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Layered Package Architecture (svg_diagram)</text>
<rect x="100" y="45" width="500" height="44" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="350" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Bringup and Config: launch, params, robot variants</text>
<rect x="100" y="104" width="500" height="44" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="350" y="131" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Application and Behavior: mission logic, state machines</text>
<rect x="100" y="163" width="500" height="44" rx="6" fill="#fbcfe8" stroke="#9d174d" />
<text x="350" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Planning and Control: planners, controllers</text>
<rect x="100" y="222" width="500" height="44" rx="6" fill="#ddd6fe" stroke="#5b21b6" />
<text x="350" y="249" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Perception and State Estimation: localization, filters</text>
<rect x="100" y="281" width="500" height="44" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="350" y="308" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Drivers and Hardware Interfaces: ros2_control, sensors</text>
<rect x="100" y="340" width="500" height="44" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="350" y="367" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Interfaces and Core Libraries: msgs, srvs, actions, pure algorithms</text>
<line x1="350" y1="89" x2="350" y2="103" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="148" x2="350" y2="162" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="207" x2="350" y2="221" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="266" x2="350" y2="280" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="325" x2="350" y2="339" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="680" y1="50" x2="680" y2="380" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="690" y="70" font-family="sans-serif" font-size="11" fill="#111827">changes often</text>
<text x="690" y="378" font-family="sans-serif" font-size="11" fill="#111827">stable</text>
<text x="380" y="408" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Arrows point from dependent package to dependency</text>
</svg>

Cross-layer communication between peer features, such as behavior triggering planning, should normally go through ROS interfaces (topics, services, actions) defined in the interface package. Build-time dependencies between peer feature packages should be avoided.

### Dependency Management

#### `package.xml` Dependency Tags (Format 3)

| Tag | Meaning | When to use |
| --- | --- | --- |
| `<buildtool_depend>` | Tool needed to build, such as `ament_cmake` | Always for the build system |
| `<depend>` | Shorthand for build, build-export, and exec | Library whose headers appear in your public headers, or needed both at build and run time |
| `<build_depend>` | Needed only at build time | Header-only or static-only use that does not leak into your public API |
| `<build_export_depend>` | Needed by packages that build against you | Your public headers include the dependency's headers |
| `<exec_depend>` | Needed only at run time | Launch dependencies, plugins, `xacro`, `robot_state_publisher` |
| `<test_depend>` | Needed only for tests | `ament_lint_auto`, `ament_cmake_gtest`, `launch_testing` |
| `<doc_depend>` | Needed to build documentation | Doxygen, Sphinx tooling |
| `<member_of_group>` / `<group_depend>` | Group membership and group dependencies | Interface packages join `rosidl_interface_packages` |

A frequent source of bugs is a missing declaration that goes unnoticed because the dependency exists in the developer's sourced environment. It fails only in a clean container or on the buildfarm. Always validate dependencies in a clean environment (see the CI section).

#### Example Manifest: ROS Wrapper Package

```xml
<?xml version="1.0"?>
<?xml-model href="http://download.ros.org/schema/package_format3.xsd" schematypens="http://www.w3.org/2001/XMLSchema"?>
<package format="3">
  <name>acme_amr_planning</name>
  <version>0.1.0</version>
  <description>ROS 2 wrapper nodes for the AMR global planner</description>
  <maintainer email="robotics@example.com">Robotics Team</maintainer>
  <license>Apache-2.0</license>
  <url type="repository">https://github.com/acme/acme_amr</url>
  <url type="bugtracker">https://github.com/acme/acme_amr/issues</url>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>rclcpp_components</depend>
  <depend>nav_msgs</depend>
  <depend>acme_amr_interfaces</depend>
  <depend>acme_amr_planning_core</depend>

  <exec_depend>launch_ros</exec_depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>
  <test_depend>ament_cmake_gtest</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

#### Metapackage Manifest

In ROS 2, a metapackage is an ordinary package containing only `exec_depend` entries and a minimal build file.

```xml
<?xml version="1.0"?>
<package format="3">
  <name>acme_amr</name>
  <version>0.1.0</version>
  <description>Metapackage for the AMR software stack</description>
  <maintainer email="robotics@example.com">Robotics Team</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <exec_depend>acme_amr_interfaces</exec_depend>
  <exec_depend>acme_amr_description</exec_depend>
  <exec_depend>acme_amr_planning</exec_depend>
  <exec_depend>acme_amr_control</exec_depend>
  <exec_depend>acme_amr_bringup</exec_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

Its `CMakeLists.txt` is:

```cmake
cmake_minimum_required(VERSION 3.8)
project(acme_amr)
find_package(ament_cmake REQUIRED)
ament_package()
```

#### Quantifying Dependency Direction

For a package $p$, define:

- Afferent coupling $C_a(p)$: the number of packages that depend on $p$.
- Efferent coupling $C_e(p)$: the number of packages $p$ depends on.

The instability metric (from Robert C. Martin's package-design principles) is:

$$I(p) = \frac{C_e(p)}{C_a(p) + C_e(p)}$$

$I = 0$ means maximally stable (depended on by many, depends on none), as with an interface package. $I = 1$ means maximally unstable, as with a bringup package. The Stable Dependencies Principle states that a package should depend only on packages at least as stable as itself:

$$I(\text{dependency}) \le I(\text{dependent})$$

Violations suggest that a stable package is tied to volatile code, so a refactor (extract an interface or core library) is likely warranted. These metrics are a heuristic aid and not an ROS-specific standard.

#### Tooling for Dependency Inspection

```bash
# List packages in build order
colcon list --topological-order --names-only

# Render the dependency graph (requires Graphviz)
colcon graph --dot | dot -Tpng -o deps.png

# Show which dependency keys rosdep would resolve
rosdep keys --from-paths src --ignore-src

# Install all declared dependencies
rosdep install --from-paths src --ignore-src -y --rosdistro <distro>
```

#### Example Dependency Graph

```mermaid
flowchart TD
    interfaces[acme_amr_interfaces]
    description[acme_amr_description]
    planning_core[acme_amr_planning_core]
    planning[acme_amr_planning]
    control[acme_amr_control]
    localization[acme_amr_localization]
    behavior[acme_amr_behavior]
    hardware[acme_amr_hardware]
    bringup[acme_amr_bringup]
    itests[acme_amr_integration_tests]

    planning --> planning_core
    planning --> interfaces
    control --> interfaces
    localization --> interfaces
    behavior --> interfaces
    hardware --> interfaces
    bringup -.->|exec_depend| planning
    bringup -.->|exec_depend| control
    bringup -.->|exec_depend| localization
    bringup -.->|exec_depend| behavior
    bringup -.->|exec_depend| hardware
    bringup -.->|exec_depend| description
    itests -.->|test_depend| bringup
```

Note that `behavior` depends only on `interfaces`, not on `planning`. It requests plans through an action defined in the interface package, which keeps the two packages decoupled at build time.

### Interface Packages

Dedicated interface packages let multiple languages and teams share one contract and avoid pulling node implementations into consumers.

```text
acme_amr_interfaces/
├── CMakeLists.txt
├── package.xml
├── msg/
│   └── PlannerStatus.msg
├── srv/
│   └── ResetMap.srv
└── action/
    └── NavigateToPose.action
```

`CMakeLists.txt`:

```cmake
cmake_minimum_required(VERSION 3.8)
project(acme_amr_interfaces)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(geometry_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/PlannerStatus.msg"
  "srv/ResetMap.srv"
  "action/NavigateToPose.action"
  DEPENDENCIES builtin_interfaces geometry_msgs
)

ament_export_dependencies(rosidl_default_runtime)
ament_package()
```

`package.xml` essentials:

```xml
<buildtool_depend>ament_cmake</buildtool_depend>
<buildtool_depend>rosidl_default_generators</buildtool_depend>

<depend>builtin_interfaces</depend>
<depend>geometry_msgs</depend>

<exec_depend>rosidl_default_runtime</exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
```

Interface design guidelines:

- Keep interface packages free of logic and free of heavy dependencies.
- Prefer reusing standard messages (`geometry_msgs`, `sensor_msgs`, `nav_msgs`) before inventing new ones.
- Use `builtin_interfaces/Time` and `std_msgs/Header` conventions for timestamps and frames.
- Treat message changes as breaking changes. Adding or removing fields changes the type hash and wire compatibility. Plan deprecation periods and version your releases accordingly.
- Do not place interface definitions inside a node package. Doing so forces consumers to depend on the node's runtime dependencies and makes cyclic dependencies likely.

### Library, Node, and Component Separation

A recommended internal structure for a feature is three layers:

1. **Core library** (`*_core`): ROS-agnostic algorithms with plain C++ types. It has no `rclcpp` dependency.
2. **Component library** (in the ROS wrapper package): a class deriving from `rclcpp::Node` or `rclcpp_lifecycle::LifecycleNode` that adapts the core to topics, services, and parameters.
3. **Executable** (generated or minimal): `main()` that spins the component, or a container that loads it.

Registering the node as a component lets integrators choose between one process per node and composition into shared containers. Composition reduces serialization and copying through intra-process communication, though the achievable gain depends on message sizes and QoS settings [Unverified: benchmark in your own system].

#### Core Library `CMakeLists.txt`

```cmake
cmake_minimum_required(VERSION 3.8)
project(acme_amr_planning_core)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(Eigen3 REQUIRED)

add_library(${PROJECT_NAME} src/planner.cpp)
target_include_directories(${PROJECT_NAME} PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
target_compile_features(${PROJECT_NAME} PUBLIC cxx_std_17)
target_link_libraries(${PROJECT_NAME} PUBLIC Eigen3::Eigen)

install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS ${PROJECT_NAME}
  EXPORT export_${PROJECT_NAME}
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)

ament_export_targets(export_${PROJECT_NAME} HAS_LIBRARY_TARGET)
ament_export_dependencies(Eigen3)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  find_package(ament_cmake_gtest REQUIRED)
  ament_lint_auto_find_test_dependencies()

  ament_add_gtest(test_planner test/test_planner.cpp)
  target_link_libraries(test_planner ${PROJECT_NAME})
endif()

ament_package()
```

Key points of this build file:

- Installing headers to `include/${PROJECT_NAME}` and exporting the matching `INSTALL_INTERFACE` path keeps header directories package-specific.
- `ament_export_targets` with `HAS_LIBRARY_TARGET` lets downstream packages link with `acme_amr_planning_core::acme_amr_planning_core`.
- `ament_package()` must be the last call.
- Public headers that include a dependency's headers require that dependency in `ament_export_dependencies` and `<build_export_depend>` or `<depend>`.

#### ROS Wrapper `CMakeLists.txt`

```cmake
cmake_minimum_required(VERSION 3.8)
project(acme_amr_planning)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_components REQUIRED)
find_package(nav_msgs REQUIRED)
find_package(acme_amr_interfaces REQUIRED)
find_package(acme_amr_planning_core REQUIRED)

add_library(planner_component SHARED src/planner_component.cpp)
target_include_directories(planner_component PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
target_link_libraries(planner_component PUBLIC
  acme_amr_planning_core::acme_amr_planning_core)
ament_target_dependencies(planner_component
  rclcpp rclcpp_components nav_msgs acme_amr_interfaces)

rclcpp_components_register_node(planner_component
  PLUGIN "acme_amr_planning::PlannerComponent"
  EXECUTABLE planner_node)

install(TARGETS planner_component
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin)
install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})

ament_package()
```

`ament_target_dependencies` is the long-standing idiom. Newer distributions steer toward `target_link_libraries` with imported targets such as `rclcpp::rclcpp` and `${pkg_TARGETS}` for generated interface packages. The recommended idiom is distribution-dependent, so check the documentation of your target distribution.

#### Reducing Boilerplate with `ament_cmake_auto`

`ament_cmake_auto` provides `ament_auto_find_build_dependencies()`, `ament_auto_add_library()`, and `ament_auto_package()`, which derive `find_package` calls from `package.xml`. This reduces duplication but makes dependency linkage implicit. Teams commonly choose one style per repository for consistency.

#### Symbol Visibility

For shared libraries, define a `visibility_control` header with macros (for example `ACME_AMR_PLANNING_CORE_PUBLIC`) that map to `__declspec(dllexport/dllimport)` on Windows and `__attribute__((visibility("default")))` on GCC/Clang. `ros2 pkg create --library-name` generates such a header in recent distributions. Even Linux-only teams benefit from limiting exported symbols, because it clarifies the public API and reduces accidental coupling.

### Launch, Configuration, and Bringup Packages

Bringup packages assemble the system. They contain launch files and parameter files, and declare only `exec_depend` entries.

```text
acme_amr_bringup/
├── CMakeLists.txt
├── package.xml
├── launch/
│   ├── robot.launch.py
│   ├── navigation.launch.py
│   └── simulation.launch.py
└── config/
    ├── planner.yaml
    └── controllers.yaml
```

`launch/navigation.launch.py`:

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    use_sim_time = LaunchConfiguration("use_sim_time")
    params = PathJoinSubstitution(
        [FindPackageShare("acme_amr_bringup"), "config", "planner.yaml"]
    )

    container = ComposableNodeContainer(
        name="navigation_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",
        composable_node_descriptions=[
            ComposableNode(
                package="acme_amr_planning",
                plugin="acme_amr_planning::PlannerComponent",
                name="planner",
                parameters=[params, {"use_sim_time": use_sim_time}],
            ),
        ],
        output="screen",
    )

    return LaunchDescription(
        [
            DeclareLaunchArgument("use_sim_time", default_value="false"),
            container,
        ]
    )
```

`config/planner.yaml`:

```yaml
/**:
  ros__parameters:
    use_sim_time: false

planner:
  ros__parameters:
    max_speed_mps: 0.8
    inflation_radius_m: 0.35
```

Installing launch and config directories:

```cmake
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})
```

Guidelines:

- Use `FindPackageShare` (or `get_package_share_directory`) to locate installed resources. Never hard-code absolute file-system paths.
- Use relative topic names and namespaces, and remap in launch files, so a node can be reused across robots.
- Declare launch arguments for variant selection (simulation vs. hardware, robot model, namespace).
- For multiple robot variants or deployment sites, create `*_config_<variant>` packages so that code packages never contain site-specific values.
- Document every parameter, including type, units, default, and valid range. Parameter-declaration libraries such as `generate_parameter_library` can generate typed accessors and documentation from a YAML schema.

### Repository Organization

#### Mono-Repo versus Multi-Repo

| Aspect | Mono-repo (many packages, one repository) | Multi-repo (one or few packages per repository) |
| --- | --- | --- |
| Atomic cross-package changes | Single commit and pull request | Coordinated PRs across repositories |
| Versioning | Often one version for the whole repository | Independent versions per repository |
| CI scope | Can grow large; needs selective builds (`--packages-up-to`) | Small and fast per repository |
| Reuse by other projects | Consumers clone more than they need | Fine-grained reuse |
| Access control | Coarse | Fine |
| Dependency drift | Low (everything at one commit) | Higher; requires pinning (`.repos` files) |
| Release tooling | Bloom supports multiple packages per repository | Simple one-to-one mapping |

A pragmatic pattern is to use a mono-repo for tightly coupled first-party packages (interfaces, description, planning, control, bringup) and separate repositories for independently reusable libraries, drivers, or forks of third-party code, tied together by a `.repos` file [Inference: this suits most small and medium teams but is not mandated].

#### Reference Mono-Repo Layout

```text
acme_amr/                              # repository root
├── .github/
│   └── workflows/ci.yaml
├── .devcontainer/
├── docker/
│   └── Dockerfile
├── docs/
├── .clang-format
├── .pre-commit-config.yaml
├── .gitignore
├── colcon_defaults.yaml
├── acme_amr.repos                     # external dependencies
├── CONTRIBUTING.md
├── LICENSE
├── README.md
├── acme_amr/                          # metapackage
├── acme_amr_interfaces/
├── acme_amr_description/
├── acme_amr_hardware/
├── acme_amr_localization/
├── acme_amr_planning_core/
├── acme_amr_planning/
├── acme_amr_control/
├── acme_amr_behavior/
├── acme_amr_simulation/
├── acme_amr_bringup/
├── acme_amr_config_warehouse_a/
├── acme_amr_tools/
└── acme_amr_integration_tests/
```

Packages are discovered recursively by `colcon`, so they may sit at the repository root or in a subdirectory. Many upstream ROS 2 repositories keep one package per top-level directory.

#### Workspace Layout

```text
amr_ws/
├── src/
│   ├── acme_amr/                      # first-party mono-repo clone
│   └── third_party/                   # imported via vcs
│       └── some_driver/
├── build/                             # generated
├── install/                           # generated
└── log/                               # generated
```

Never commit `build/`, `install/`, or `log/`.

#### Managing External Repositories with `.repos` and `vcs`

`acme_amr.repos`:

```yaml
repositories:
  third_party/some_driver:
    type: git
    url: https://github.com/vendor/some_driver.git
    version: 2.3.1
  third_party/internal_fork:
    type: git
    url: https://github.com/acme/internal_fork.git
    version: acme/fixes-for-jazzy
```

```bash
mkdir -p amr_ws/src && cd amr_ws
git clone https://github.com/acme/acme_amr.git src/acme_amr
vcs import src/third_party < src/acme_amr/acme_amr.repos
rosdep update
rosdep install --from-paths src --ignore-src -y --rosdistro <distro>
colcon build --symlink-install
source install/setup.bash
```

Pin `version` to tags or commit hashes for reproducible builds. Branch names move, which can silently change CI results.

#### Repository-Level Files

| File | Purpose |
| --- | --- |
| `README.md` | Overview, build instructions, package table, supported distributions |
| `LICENSE` | License text; must match `<license>` in each `package.xml` (SPDX identifiers such as `Apache-2.0`) |
| `CONTRIBUTING.md` | Branching, review, coding-style, and test expectations |
| `CHANGELOG.rst` (per package) | Release notes in the format consumed by `catkin_generate_changelog` and `bloom` |
| `.gitignore` | Excludes `build/`, `install/`, `log/`, editor files, and generated artifacts |
| `.clang-format`, `.pre-commit-config.yaml` | Formatting and hook configuration |
| `colcon_defaults.yaml` | Shared `colcon` defaults (via the `COLCON_DEFAULTS_FILE` environment variable) |
| `COLCON_IGNORE` | An empty file placed in a directory to exclude it from `colcon` discovery |

`colcon_defaults.yaml` example:

```yaml
build:
  symlink-install: true
  cmake-args:
    - -DCMAKE_BUILD_TYPE=RelWithDebInfo
    - -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
```

`.gitignore` essentials:

```text
build/
install/
log/
.vscode/
.idea/
__pycache__/
*.pyc
```

### Naming Conventions

REP 144 (ROS package naming) establishes the baseline: package names use lowercase letters, digits, and underscores, start with a letter, and avoid consecutive underscores. Practical conventions on top:

- Prefix every package with a project or organization identifier (`acme_amr_*`) to prevent collisions in shared workspaces and on the buildfarm.
- Use consistent role suffixes: `_interfaces` or `_msgs`, `_description`, `_bringup`, `_hardware`, `_simulation`, `_tools`, `_core`, `_vendor`.
- Use C++ namespaces that mirror the package name (`acme_amr_planning::PlannerComponent`).
- Name executables and launch files by function (`planner_node`, `navigation.launch.py`).
- Use `lower_snake_case` for topics, services, parameters, and frames, and keep names relative so they remap cleanly.

### Testing Layout

| Test level | Location | Tooling | Example |
| --- | --- | --- | --- |
| Unit (C++) | `<pkg>/test/` | `ament_cmake_gtest` | Planner cost function on synthetic grids |
| Unit (Python) | `<pkg>/test/` | `pytest` | Calibration math |
| Lint and style | `<pkg>/test/` or via `ament_lint_auto` | `ament_lint_common`, `ament_flake8`, `ament_pep257`, `ament_cpplint`, `ament_uncrustify`, `ament_xmllint`, `ament_copyright` | Formatting and license headers |
| Component integration | `<pkg>/test/` | `launch_testing`, `launch_testing_ament_cmake` | Node publishes expected output when fed input |
| System integration | `<proj>_integration_tests/` | `launch_testing`, simulation | Full stack navigates in simulation |

Keep system-level tests in a dedicated package that depends on bringup via `test_depend`. This way production packages never inherit simulation or test-only dependencies. Because the core library has no ROS dependency, it can be unit-tested quickly without a ROS graph.

```bash
colcon test --packages-select acme_amr_planning_core --event-handlers console_direct+
colcon test-result --verbose
```

### Quality Tooling and Continuous Integration

A CI pipeline should build from a clean environment so that undeclared dependencies are caught. This GitHub Actions example uses official ROS container images:

```yaml
name: ci
on:
  push:
    branches: [main, humble, jazzy]
  pull_request:

jobs:
  build-and-test:
    runs-on: ubuntu-24.04
    strategy:
      fail-fast: false
      matrix:
        ros_distro: [humble, jazzy]
    container: ros:${{ matrix.ros_distro }}-ros-base
    defaults:
      run:
        shell: bash
    steps:
      - uses: actions/checkout@v4
        with:
          path: ws/src/acme_amr
      - name: Install dependencies
        working-directory: ws
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths src --ignore-src -y --rosdistro ${{ matrix.ros_distro }}
      - name: Build
        working-directory: ws
        run: |
          source /opt/ros/${{ matrix.ros_distro }}/setup.bash
          colcon build --event-handlers console_cohesion+
      - name: Test
        working-directory: ws
        run: |
          source /opt/ros/${{ matrix.ros_distro }}/setup.bash
          colcon test --event-handlers console_direct+
          colcon test-result --verbose
```

Additional recommendations:

- Run linters and formatters locally through `pre-commit`, and again in CI.
- Build with warnings enabled (`-Wall -Wextra -Wpedantic`), and consider treating warnings as errors in CI.
- Add sanitizer builds (ASan, UBSan, TSan) as separate CI jobs.
- Use `--packages-up-to` or `--packages-above` with changed-package detection to limit CI scope in large mono-repos.
- Cache dependency layers or build a prebuilt dependency image to reduce CI time [Unverified: gains depend on your infrastructure].
- Run at least one job per supported distribution.

`pre-commit` example (pin each `rev` to a current release):

```yaml
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.6.0
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-xml
      - id: check-yaml
      - id: check-merge-conflict
```

### Versioning, Branching, and Release

#### Versioning

- Every `package.xml` carries a `<version>` in `MAJOR.MINOR.PATCH` form. Semantic versioning is the usual convention: breaking API changes bump MAJOR, backward-compatible additions bump MINOR, and fixes bump PATCH.
- In a mono-repo, `catkin_prepare_release` (from `catkin_pkg`) bumps all package versions and updates changelogs together. Many projects keep versions synchronized across a repository.
- Interface changes are the most disruptive. Plan deprecation cycles and keep old and new definitions available during migration.

#### Branching

A common model mirrors upstream ROS 2 practice:

- `main` (or `rolling`) tracks development against the newest distribution or Rolling.
- One branch per supported distribution (for example `humble`, `jazzy`) receives backported fixes.
- Short-lived feature branches merge by pull request.

Supported distributions and their end-of-life dates are defined in REP 2000 (ROS 2 Releases and Target Platforms). Check it when choosing which distributions to support, because LTS versus non-LTS status determines your maintenance window.

#### Release and Quality

- Releasing to the ROS build farm uses `bloom`, which expects well-formed `package.xml` files, changelogs, and tags.
- REP 149 defines `package.xml` format 3. REP 2004 defines package quality categories (levels 1 to 5) covering versioning policy, change control, documentation, testing, and dependency quality. Using these as a checklist is useful even for internal packages.
- Every dependency key in `package.xml` must resolve through `rosdep`. Non-ROS libraries either exist as system packages or are wrapped in a `*_vendor` package.

### Documentation

| Artifact | Location | Notes |
| --- | --- | --- |
| Package README | `<pkg>/README.md` | Purpose, quick start, **public API contract** |
| API reference | Generated with Doxygen and Sphinx, orchestrated by `rosdoc2` and an optional `rosdoc2.yaml` | Configured per package |
| Architecture docs | `docs/` | Layer diagram, dependency rules, deployment topology |
| Changelog | `<pkg>/CHANGELOG.rst` | Release history |

A package README should document at minimum:

| Section | Content |
| --- | --- |
| Nodes / components | Names, plugin class, lifecycle states |
| Subscribed topics | Name, type, QoS |
| Published topics | Name, type, QoS |
| Services and actions | Name, type |
| Parameters | Name, type, default, units, range |
| TF frames | Frames consumed and broadcast |
| Launch files | Purpose and arguments |

### Worked Example: Splitting a Monolithic Package

**Example**

Starting point: a single package `acme_nav` containing messages, planning algorithms, ROS nodes, URDF, launch files, and drivers. Symptoms: a driver change rebuilds the planner, the planner cannot be tested without a ROS graph, and a simulation-only dependency leaks into the hardware deployment.

Refactoring steps:

1. **Extract interfaces.** Move all `.msg`, `.srv`, `.action` files into `acme_amr_interfaces`. Update consumers to depend on it.
2. **Extract the core library.** Move ROS-free planning logic into `acme_amr_planning_core` with an exported CMake target.
3. **Create the ROS wrapper.** Leave `acme_amr_planning` as a thin composable node that links the core and interfaces.
4. **Isolate robot-specific assets.** Move URDF, meshes, and RViz configs into `acme_amr_description`.
5. **Isolate hardware.** Move drivers and `ros2_control` plugins into `acme_amr_hardware`.
6. **Create bringup.** Move launch files and parameters into `acme_amr_bringup`, declaring `exec_depend` entries only.
7. **Add a metapackage** `acme_amr` listing runtime dependencies.
8. **Add an integration test package** that depends on bringup via `test_depend`.
9. **Validate the graph.** Confirm it is acyclic and that dependency direction is toward the interfaces and core libraries.

Verification:

```bash
cd amr_ws
colcon list --topological-order --names-only
colcon build --symlink-install
colcon test --packages-select acme_amr_planning_core acme_amr_planning
colcon test-result --verbose
```

**Output**

Illustrative output of `colcon list` (exact ordering depends on the dependency graph and tool version):

```text
acme_amr_interfaces
acme_amr_description
acme_amr_planning_core
acme_amr_hardware
acme_amr_localization
acme_amr_control
acme_amr_planning
acme_amr_behavior
acme_amr_bringup
acme_amr_integration_tests
acme_amr
```

Observations after the split:

- Changing `acme_amr_hardware` no longer triggers a rebuild of `acme_amr_planning_core`, because there is no dependency path between them.
- `acme_amr_planning_core` tests run without launching ROS.
- A hardware-only deployment can install the stack without simulation packages.

### Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| God package containing everything | Slow builds, unclear ownership, unwanted dependencies | Split by role and responsibility |
| Interfaces defined inside a node package | Consumers pull in node runtime dependencies; cycles likely | Dedicated interface package |
| Cyclic dependencies | `colcon` fails to order packages | Extract shared contract into a lower-level package |
| Undeclared dependencies that work locally | Build fails in clean CI or on the buildfarm | Declare every dependency; build in a clean container |
| Using `<depend>` for everything | Over-exports dependencies | Use `build_depend`, `exec_depend`, `test_depend` precisely |
| Hard-coded absolute paths in launch or code | Breaks across machines and install layouts | `FindPackageShare` / `get_package_share_directory` |
| Installing headers to a shared `include/` root | Header collisions with overlays | Install under `include/<package_name>` |
| Forgetting to install `launch/` and `config/` | Works with `--symlink-install` in-tree, fails in a real install | `install(DIRECTORY ...)` or `data_files` entries |
| Test-only dependencies as runtime dependencies | Bloated deployments | `test_depend` |
| Site-specific values in algorithm packages | Prevents reuse | Config packages per variant |
| Committing `build/`, `install/`, `log/` | Repository bloat and stale artifacts | `.gitignore` |
| Branch-based `.repos` pins | Non-reproducible builds | Pin to tags or commits |
| Absolute topic names inside nodes | Cannot namespace or remap cleanly | Relative names; remap in launch |
| One repository per tightly coupled package | Constant multi-PR coordination | Group coupled packages in one repository |

### Design Checklist

- Each package has one clear responsibility and a role-based name with a project prefix.
- Interfaces, core libraries, ROS wrappers, description, hardware, bringup, and config are separate packages.
- The dependency graph is acyclic, and dependency direction follows the stability ordering $I(\text{dependency}) \le I(\text{dependent})$.
- Every dependency is declared in `package.xml` with the narrowest appropriate tag and resolves via `rosdep`.
- Public headers are installed under `include/<package_name>`, targets are exported, and shared library symbols have explicit visibility.
- Nodes are composable components where deployment flexibility matters.
- Launch files, parameters, and resources are installed and located through package-share lookups.
- Each package documents its API contract (topics, services, actions, parameters, frames).
- Unit, lint, and integration tests exist at the appropriate level, and system tests live in a separate package.
- CI builds from a clean image on every supported distribution and runs `colcon test`.
- External repositories are pinned in a `.repos` file.
- Versioning, changelogs, branching, and supported distributions follow a documented policy.

**Key Points**

- A package is the unit of build, dependency, and release. Design its boundary around a single reason to change.
- Separate interfaces, core logic, ROS adapters, hardware, description, and bringup so that changes stay local and reuse stays easy.
- Declare dependencies precisely and verify them in clean environments, because overlay sourcing hides missing declarations.
- Let dependencies flow toward stable packages (interfaces and core libraries), and keep the graph acyclic.
- Choose mono-repo for tightly coupled first-party packages and multi-repo with pinned `.repos` files for independently reusable or third-party code.
- Automate formatting, linting, testing, and multi-distribution builds in CI.
- Treat topics, services, actions, parameters, and exported headers as a versioned public API.

**Conclusion**

Sound package design and repository organization are the structural foundation of maintainable ROS 2 systems. Dedicated interface packages, ROS-agnostic core libraries, thin composable wrappers, and role-specific description, hardware, and bringup packages keep the dependency graph clean and the build fast. A repository layout with pinned external dependencies, clean-environment CI, documented branching, and disciplined versioning makes the system reproducible and releasable. Applying these practices from the start avoids refactors that are expensive once many packages and teams depend on one another.

**Related Topics**

- Lifecycle (managed) nodes and deterministic startup and shutdown
- Component composition and intra-process communication tuning
- `ros2_control` hardware interface and controller packaging
- `pluginlib` plugin packaging and exported plugin descriptions
- Parameter schemas and `generate_parameter_library`
- `launch_testing` and system-level integration testing
- Docker and devcontainer workflows for ROS 2 workspaces
- Release automation with `bloom` and the ROS build farm
- Binary and API/ABI compatibility management
- Static analysis, sanitizers, and code coverage in CI
- Multi-robot and fleet configuration management
- Vendor packages and third-party dependency management
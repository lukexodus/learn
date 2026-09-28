## ROS1 catkin Build System

### Overview

catkin is ROS 1's official build system, built on top of CMake with additional macros and conventions to handle ROS-specific package structure, cross-package dependency resolution, and message/service code generation. It is the direct architectural predecessor to `ament_cmake`, the primary ROS 2 build system, and understanding catkin's workspace and build model clarifies both what changed and what carried over during the transition to `ament`/`colcon`.

### Workspace Structure

A catkin workspace follows a fixed directory convention:



```
catkin_ws/
├── src/            # Package source code lives here
├── build/          # CMake build artifacts (generated)
├── devel/          # Development-space overlay (generated)
│   └── setup.bash  # Sourced to use packages without installing
└── install/        # Optional install-space output (generated, if enabled)
```

- **`src/`**: Contains one subdirectory per ROS package, each with its own `package.xml` and `CMakeLists.txt`.
- **`build/`**: Intermediate CMake/Make build files, analogous in purpose to `colcon`'s per-package build directories.
- **`devel/`**: A "development space" — an overlay allowing built packages to be used directly from the workspace without a full install step, sourced via `devel/setup.bash`. This concept has a rough analog in `colcon`'s `install/setup.bash`, though `colcon` does not have a separate devel-space concept by default.

### catkin_make and catkin build

Two primary build invocation tools exist for catkin workspaces:

- **`catkin_make`**: The original build tool, invoking a single, unified CMake/Make pass across the entire workspace. Simpler but builds packages somewhat less independently.

```bash
cd ~/catkin_ws
catkin_make
source devel/setup.bash
```

- **`catkin build`** (from the `catkin_tools` package): A more modern, actively preferred replacement offering per-package build isolation, parallel builds, better incremental build performance, and clearer error reporting per package — conceptually the closer analog to `colcon build`'s per-package build model.

```bash
cd ~/catkin_ws
catkin build
source devel/setup.bash
```

[Inference: `catkin build` is generally recommended over `catkin_make` for new ROS 1 development due to its more granular build model, though `catkin_make` remains present in many existing ROS 1 tutorials and legacy projects.]

### package.xml and CMakeLists.txt

Every catkin package requires two manifest/build files, whose ROS 2 (`ament_cmake`) counterparts are structurally similar but not identical:

```xml
<!-- package.xml -->
<package format="2">
  <name>my_package</name>
  <version>1.0.0</version>
  <description>Example catkin package</description>
  <maintainer email="dev@example.com">Developer</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>catkin</buildtool_depend>
  <depend>roscpp</depend>
  <depend>std_msgs</depend>
</package>
```

```cmake
# CMakeLists.txt
cmake_minimum_required(VERSION 3.0.2)
project(my_package)

find_package(catkin REQUIRED COMPONENTS
  roscpp
  std_msgs
)

catkin_package(
  INCLUDE_DIRS include
  LIBRARIES my_package
  CATKIN_DEPENDS roscpp std_msgs
)

include_directories(include ${catkin_INCLUDE_DIRS})

add_executable(my_node src/my_node.cpp)
target_link_libraries(my_node ${catkin_LIBRARIES})
```

The `catkin_package()` macro call is the key catkin-specific addition to standard CMake, registering the package's exported includes, libraries, and dependencies so that downstream packages in the same workspace can find and link against it correctly.

### Message and Service Generation

catkin integrates `.msg` and `.srv` file compilation into the build process via dedicated CMake macros:

```cmake
find_package(catkin REQUIRED COMPONENTS
  message_generation
  std_msgs
)

add_message_files(
  FILES
  MyMessage.msg
)

generate_messages(
  DEPENDENCIES
  std_msgs
)

catkin_package(
  CATKIN_DEPENDS message_runtime std_msgs
)
```

This generates language-specific bindings (C++ headers, Python modules) from the `.msg`/`.srv` definitions at build time, conceptually equivalent to `rosidl_generate_interfaces` in `ament_cmake`, though the macro names and package dependencies (`message_generation`/`message_runtime` versus `rosidl_default_generators`/`rosidl_default_runtime`) differ.

### Dependency Resolution: rosdep

catkin workspaces rely on `rosdep`, the same system-level dependency resolution tool later carried forward into ROS 2, to install non-ROS system dependencies declared in `package.xml`:

```bash
rosdep install --from-paths src --ignore-src -r -y
```

This tool's usage pattern is essentially unchanged between ROS 1 and ROS 2, making it one of the more directly portable pieces of build tooling knowledge across the migration.

### catkin Versus ament_cmake: Key Differences

```mermaid
flowchart LR
    subgraph ROS1["ROS 1 Build Stack"]
        A[package.xml] --> B[catkin CMake macros]
        B --> C[catkin_make / catkin build]
        C --> D[devel/ overlay]
    end
    subgraph ROS2["ROS 2 Build Stack"]
        E[package.xml format 3] --> F[ament_cmake macros]
        F --> G[colcon build]
        G --> H[install/ overlay]
    end
```

| Aspect | catkin (ROS 1) | ament_cmake (ROS 2) |
| --- | --- | --- |
| Build invocation tool | `catkin_make` / `catkin build` | `colcon build` |
| Workspace overlay | `devel/` space (or optional install space) | `install/` space (isolated per-package by default) |
| Core registration macro | `catkin_package()` | `ament_package()` |
| Message generation | `message_generation`/`message_runtime` | `rosidl_default_generators`/`rosidl_default_runtime` |
| Cross-workspace overlay | `source devel/setup.bash` chains | `source install/setup.bash` chains |
| Per-package build isolation | Partial (`catkin build` improves on `catkin_make`) | Full, by default, via `colcon` |

The shift from `devel`-space (a symlink/overlay concept unique to catkin) to `ament`'s isolated per-package `install` space is one of the more conceptually significant build-system changes to account for when porting a ROS 1 package's build configuration to ROS 2.

### Workspace Overlaying

Both catkin and `colcon` support chaining multiple workspaces (a common pattern: a base ROS installation overlaid by a custom workspace, itself potentially overlaid by a project-specific workspace), sourced in order:

```bash
source /opt/ros/noetic/setup.bash
source ~/catkin_ws/devel/setup.bash
```

This underlying overlay concept transfers conceptually to ROS 2's `colcon` workspaces, even though the specific paths and generated files differ.

### Common Pitfalls (Historical/Migration Context)

- Mixing `catkin_make` and `catkin build` artifacts in the same workspace `build/`/`devel/` directories, which can produce confusing, hard-to-diagnose build errors; a full workspace clean is typically required when switching tools.
- Forgetting to re-source `devel/setup.bash` after adding a new package to the workspace, causing "package not found" errors despite a successful build.
- Assuming `catkin_package()` and `ament_package()` are drop-in equivalents during migration; while conceptually similar, the macro arguments and dependency export mechanisms differ enough to require careful, line-by-line translation rather than a search-and-replace port.
- Porting message/service definitions without updating the generator dependency names (`message_generation` to `rosidl_default_generators`), a common early-stage migration build failure.

**Related Topics**

- ROS1 Architecture and roscore
- ROS1 to ROS2 Migration Strategies
- `ament_cmake` and `colcon` Build System
- `rosdep` Dependency Management
- Message and Service Interface Definition (`.msg`/`.srv`)
- Workspace Overlaying Patterns
- Package Manifest Format Differences (package.xml v1/v2 vs v3)
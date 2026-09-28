## CMake Build System Basics


### Overview

CMake is the build system underlying `ament_cmake`, the build type used by all C++ ROS2 packages. Understanding raw CMake fundamentals is prerequisite to understanding how `ament_cmake` layers ROS2-specific conventions (message generation, export targets, install rules) on top of it. This section covers core CMake concepts — the build process model, targets, `find_package`, and install rules — before addressing the `ament_cmake`-specific extensions that make a package consumable within a ROS2 workspace.

### The CMake Build Model

CMake is a *build system generator*, not a build system itself: `CMakeLists.txt` describes a project's structure abstractly, and CMake translates that description into native build files (Makefiles, Ninja files) for the target platform, which are then invoked by a separate build tool.

```mermaid
flowchart TD
    A[CMakeLists.txt] --> B[cmake configure step]
    B --> C[Generated build files: Makefile / build.ninja]
    C --> D[make / ninja invoked]
    D --> E[Compiler invocations: gcc/g++/clang]
    E --> F[Object files .o]
    F --> G[Linker]
    G --> H[Executable or library artifact]
```

**Key Points**

- The "configure" step (running `cmake`) checks compiler availability, resolves dependencies via `find_package`, and generates the actual build files; the "build" step (running `make`/`ninja`) performs the compilation and linking described by those generated files.
- `colcon build` wraps both steps per-package automatically; a developer working outside `colcon` (rare in ROS2 workflows, but relevant for understanding what's happening underneath) would otherwise manually run `cmake -B build -S .` followed by `cmake --build build`.

### Minimal `CMakeLists.txt` Structure

**Example — a bare (non-ROS2) CMake project**

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_project)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_executable(my_program src/main.cpp)
```

**Key Points**

- `cmake_minimum_required` must be the first command in the file; it declares the minimum CMake version whose policy behaviors the project assumes, since CMake's command semantics have changed across versions and older projects may rely on now-deprecated behavior.
- `add_executable` declares a *target* — CMake's fundamental unit of buildable output — associating a name with one or more source files.

### Targets, Libraries, and Linking

CMake models dependencies as a graph of targets, where an executable or library can depend on other libraries via `target_link_libraries`.

**Example — a library plus an executable that links it**

```cmake
add_library(my_math_lib src/math_utils.cpp)
target_include_directories(my_math_lib PUBLIC include)

add_executable(my_program src/main.cpp)
target_link_libraries(my_program my_math_lib)
```

**Key Points**

- `PUBLIC`, `PRIVATE`, and `INTERFACE` visibility keywords on `target_include_directories`/`target_link_libraries` control whether a property (an include path, a linked dependency) propagates to *consumers* of the target: `PUBLIC` applies to both the target itself and anything linking against it; `PRIVATE` applies only internally; `INTERFACE` applies only to consumers, not the target itself.
- Modern CMake (post-2.8.12, and near-universal in current ROS2 packages) favors this target-based, property-propagating style over older "directory-global" commands like bare `include_directories()`, since target-based properties don't leak unintentionally into unrelated targets in the same directory.

### `find_package` and Dependency Resolution

`find_package` locates externally-installed libraries (system libraries, other ROS2 packages) and exposes them as importable targets or variables.

**Example**

```cmake
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_executable(talker src/talker.cpp)
ament_target_dependencies(talker rclcpp std_msgs)
```

**Key Points**

- `REQUIRED` causes CMake's configure step to fail with a clear error if the package cannot be located, rather than silently proceeding with a missing dependency and failing obscurely later at compile or link time.
- `ament_target_dependencies` is an `ament_cmake`-provided convenience macro that applies the include directories, library links, and compile definitions associated with each named dependency to the given target in one call — the ROS2-specific alternative to manually calling `target_include_directories`/`target_link_libraries` for each dependency separately. [Inference] Some newer ROS2 examples favor pure `target_link_libraries` with imported targets (e.g., `rclcpp::rclcpp`) directly, since this aligns better with modern CMake's target-based philosophy, but `ament_target_dependencies` remains widely documented and used.

### `ament_cmake`-Specific Structure

**Example — a complete minimal ROS2 C++ package `CMakeLists.txt`**

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_robot_pkg)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_executable(talker src/talker.cpp)
ament_target_dependencies(talker rclcpp std_msgs)

install(TARGETS
  talker
  DESTINATION lib/${PROJECT_NAME}
)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
```

**Key Points**

- `install(TARGETS ... DESTINATION lib/${PROJECT_NAME})` is the specific install path convention `ros2 run` depends on to locate executables — placing a binary anywhere else means `ros2 run my_robot_pkg talker` will not find it, even though the binary compiled successfully.
- `ament_package()` **must be the final call** in the file; it registers the package with the `ament` resource index and performs environment-hook setup (so that `source install/setup.bash` correctly exposes this package), which requires all preceding `install()` and dependency declarations to have already executed.
- The `BUILD_TESTING` conditional block is a standard convention gating lint/test dependencies so that a consumer of the built package (rather than a developer of it) does not need `ament_lint_auto` and its transitive dependencies installed merely to use the package.

### Generating Interfaces (`.msg`/`.srv`) in CMake

**Example — a package that defines custom message types**

```cmake
find_package(rosidl_default_generators REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/CustomMessage.msg"
  "srv/CustomService.srv"
  DEPENDENCIES std_msgs
)
```

**Key Points**

- `rosidl_generate_interfaces` invokes `rosidl`'s code generation, producing C++ (and, with the corresponding Python generator, Python) bindings for the declared interfaces at build time — the generated headers do not exist in the source tree and are not version-controlled, consistent with the `.gitignore` guidance for generated files.
- A package defining both custom messages and C++ nodes that *use* those messages typically must be split into two packages (an interfaces-only package and a logic package depending on it), since a package cannot cleanly depend on interfaces generated within itself in the same CMake configure pass in all build configurations — [Unverified] this restriction and its exact scope has evolved across `rosidl`/CMake versions, so current ROS2 documentation for the target distribution should be checked for the authoritative current guidance.

### Build Types and Compiler Flags

| `CMAKE_BUILD_TYPE` | Effect |
| --- | --- |
| `Debug` (default if unset) | No optimization, debug symbols included — required for `gdb` source-level stepping |
| `Release` | Full optimization (`-O3` typically), no debug symbols |
| `RelWithDebInfo` | Optimized, but retains debug symbols — common compromise for profiling optimized code |
| `MinSizeRel` | Optimizes for binary size rather than speed |

**Example — setting build type via `colcon`**

```bash
colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo
```

[Inference] `RelWithDebInfo` is frequently preferred over pure `Release` during active development on performance-sensitive nodes, since debugging fully-optimized `-O3` code can produce misleading step-through behavior due to instruction reordering and inlining, while pure `Debug` builds may be too slow for realistic real-time behavior testing on hardware.

### CMake Dependency Graph (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Target Dependency Graph (svg_diagram)</text>
<rect x="260" y="50" width="180" height="50" rx="6" fill="#e3eefc" stroke="#3b6ea5" stroke-width="1.5" />
<text x="350" y="80" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">talker (executable)</text>
<rect x="60" y="140" width="160" height="50" rx="6" fill="#fdf1e0" stroke="#c98a2b" stroke-width="1.5" />
<text x="140" y="170" text-anchor="middle" font-size="11" fill="#222">rclcpp (find_package)</text>
<rect x="260" y="140" width="160" height="50" rx="6" fill="#fdf1e0" stroke="#c98a2b" stroke-width="1.5" />
<text x="340" y="170" text-anchor="middle" font-size="11" fill="#222">std_msgs (find_package)</text>
<rect x="460" y="140" width="180" height="50" rx="6" fill="#fdf1e0" stroke="#c98a2b" stroke-width="1.5" />
<text x="550" y="170" text-anchor="middle" font-size="11" fill="#222">ament_cmake (find_package)</text>
<line x1="300" y1="100" x2="150" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="345" y1="100" x2="345" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="390" y1="100" x2="540" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />

<text x="350" y="230" text-anchor="middle" font-size="11" fill="#555">ament_target_dependencies(talker rclcpp std_msgs) applies</text>

<text x="350" y="246" text-anchor="middle" font-size="11" fill="#555">include paths and link flags from each resolved dependency.</text>

</svg>

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `ros2 run` reports executable not found despite successful build | Missing or incorrect `install(TARGETS ...)` destination | Ensure `DESTINATION lib/${PROJECT_NAME}` matches the package name exactly |
| `find_package(rclcpp REQUIRED)` fails | ROS2 environment not sourced before running `cmake`/`colcon build` | Source `/opt/ros/<distro>/setup.bash` in the build shell |
| Changes to `CMakeLists.txt` don't take effect | Stale CMake cache from a prior configure | `rm -rf build/ install/` and rebuild, or `colcon build --cmake-clean-cache` |
| Custom message types not visible to a node in the same package | Interface generation and consuming logic combined in one package/CMake pass | Split into a dedicated interface-only package, depended on by the logic package |
| Linker errors for symbols that "should" exist | Missing `target_link_libraries`/`ament_target_dependencies` entry for the owning library | Confirm every used library is explicitly linked, not merely `find_package`-d |

**Next Steps**

- **`ament_cmake` Export Targets and Downstream Consumption**
- **Writing Custom `.msg`/`.srv`/`.action` Interfaces with `rosidl`**
- **CMake `find_package` Config-Mode vs Module-Mode Resolution**
- **Cross-Compilation Considerations for Embedded Robot Targets**
- **`colcon` Build Argument Passthrough to CMake (`--cmake-args`)**
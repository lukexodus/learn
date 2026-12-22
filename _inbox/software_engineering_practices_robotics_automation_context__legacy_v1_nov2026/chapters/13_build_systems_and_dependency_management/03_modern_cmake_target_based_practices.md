## Modern CMake Target Based Practices


**Modern CMake** (commonly dated from CMake 3.0 onward, with many refinements through 3.x) is a style of writing `CMakeLists.txt` files in which the **target** is the unit of design. A target is an object (an executable, a library, or a pseudo-target) that owns its sources, include directories, compile definitions, compile options, and link dependencies. Requirements declared on a target can **propagate** to whatever links against it, so dependency relationships are expressed once and consumed automatically. This replaces the older "global variable" style (`include_directories`, `link_directories`, `CMAKE_CXX_FLAGS` edits, `${FOO_LIBRARIES}` variables) that leaks settings across a whole directory tree. In robotics and automation, where a single repository may hold firmware, real-time libraries, ROS 2 packages, simulators, and tools built for several architectures, target-based design keeps each component's requirements local and explicit. Command availability, policy defaults, and feature support vary by CMake version, so verify against the documentation for the version pinned in your project (`cmake --version`).

### Why Target-Based Design

**Key Points**

- **Locality:** A target declares what it needs; nothing else in the project is silently modified.
- **Transitivity:** Include paths, definitions, options, and libraries required by a dependency flow to consumers via usage requirements, without hand-written plumbing.
- **Composability:** Libraries can be embedded via `add_subdirectory`, fetched via `FetchContent`, or installed and found via `find_package`, and consumers link to the same target name in each case.
- **Correct build ordering:** Linking to a target establishes a build-order dependency automatically.
- **Tool friendliness:** IDEs, `clang-tidy`, dependency-graph tools (`--graphviz`), and package managers understand targets.
- **Trade-offs:** The model requires understanding propagation keywords, and legacy third-party `Find` modules that only set variables must be wrapped in imported targets.

### Legacy Style vs. Target-Based Style

| Concern | Legacy (directory/global scope) | Modern (target scope) |
| --- | --- | --- |
| Include paths | `include_directories(inc)` | `target_include_directories(tgt PUBLIC inc)` |
| Libraries | `link_directories(...)`, `link_libraries(...)`, `${LIB}` variables | `target_link_libraries(tgt PRIVATE dep::dep)` |
| Definitions | `add_definitions(-DFOO)` | `target_compile_definitions(tgt PRIVATE FOO)` |
| Flags | `set(CMAKE_CXX_FLAGS "... -Wall")` | `target_compile_options(tgt PRIVATE -Wall)` |
| Language standard | `set(CMAKE_CXX_FLAGS "-std=c++17")` | `target_compile_features(tgt PUBLIC cxx_std_17)` |
| Sources | `file(GLOB ...)` into variables | `target_sources(tgt PRIVATE ...)` with explicit lists |
| Dependency results | `${PKG_INCLUDE_DIRS}`, `${PKG_LIBRARIES}` | Imported targets such as `Pkg::Pkg` |

```plaintext
# Legacy: every target in this directory (and below) gets these settings
include_directories(${EIGEN3_INCLUDE_DIR} include)
add_definitions(-DUSE_EIGEN)
link_libraries(pthread)
add_library(kinematics src/kinematics.cpp)
add_executable(planner src/planner.cpp)
target_link_libraries(planner kinematics)   # unclear what is public vs. private

# Modern: each requirement attached to the target that owns it
add_library(kinematics src/kinematics.cpp)
target_include_directories(kinematics PUBLIC include)
target_compile_definitions(kinematics PUBLIC USE_EIGEN)
target_link_libraries(kinematics PUBLIC Eigen3::Eigen)

add_executable(planner src/planner.cpp)
target_link_libraries(planner PRIVATE kinematics)
```

### The Target Model

```mermaid
flowchart TD
    subgraph Target["A CMake target"]
        S[SOURCES]
        I[INCLUDE_DIRECTORIES]
        D[COMPILE_DEFINITIONS]
        O[COMPILE_OPTIONS]
        F[COMPILE_FEATURES]
        L[LINK_LIBRARIES]
    end
    subgraph Iface["Usage requirements seen by consumers"]
        II[INTERFACE_INCLUDE_DIRECTORIES]
        ID[INTERFACE_COMPILE_DEFINITIONS]
        IO[INTERFACE_COMPILE_OPTIONS]
        IF[INTERFACE_COMPILE_FEATURES]
        IL[INTERFACE_LINK_LIBRARIES]
    end
    I -->|PUBLIC copies to| II
    D -->|PUBLIC copies to| ID
    O -->|PUBLIC copies to| IO
    F -->|PUBLIC copies to| IF
    L -->|PUBLIC copies to| IL
    Iface --> C[Consumer target that links to this one]
```

#### Target Kinds

| Kind | Created by | Notes |
| --- | --- | --- |
| Executable | `add_executable` | Produces a program |
| Static / shared / module library | `add_library(name STATIC|SHARED|MODULE ...)` | Without a type keyword, `BUILD_SHARED_LIBS` decides |
| Object library | `add_library(name OBJECT ...)` | Compiles sources to objects without archiving; consumed via `$<TARGET_OBJECTS:name>` or, in newer CMake, by linking |
| Interface library | `add_library(name INTERFACE)` | No compiled output; carries only usage requirements (header-only libraries, warning bundles) |
| Imported target | `add_library(name IMPORTED ...)` | Represents an existing external library; produced by `find_package` |
| Alias target | `add_library(ns::name ALIAS real)` | Read-only alternate name |
| Custom target | `add_custom_target` | Runs commands (flashing, docs, codegen) |

### Propagation Keywords: PRIVATE, PUBLIC, INTERFACE

| Keyword | Used to build the target itself | Propagated to consumers | Typical case |
| --- | --- | --- | --- |
| `PRIVATE` | Yes | No | Implementation-only dependency or header |
| `PUBLIC` | Yes | Yes | Dependency that appears in the target's public headers |
| `INTERFACE` | No | Yes | Header-only libraries, requirements that only consumers need |

```plaintext
add_library(motion src/motion.cpp)

target_include_directories(motion
  PUBLIC  include            # public headers: consumers need this path
  PRIVATE src)               # internal headers: hidden from consumers

target_link_libraries(motion
  PUBLIC  Eigen3::Eigen      # Eigen types appear in motion's public API
  PRIVATE spdlog::spdlog)    # logging is an implementation detail

target_compile_features(motion PUBLIC cxx_std_17)     # public API needs C++17
target_compile_definitions(motion PRIVATE MOTION_BUILDING)
```

```mermaid
flowchart LR
    APP[app executable] -->|PRIVATE| MOTION[motion]
    MOTION -->|PUBLIC| EIGEN[Eigen3::Eigen]
    MOTION -->|PRIVATE| SPDLOG[spdlog::spdlog]
    EIGEN -.->|include paths + features flow to app| APP
    SPDLOG -.->|not visible to app| STOP[ ]
    style STOP fill:none,stroke:none
```

**Key Points**

- Decision rule: if a dependency's header is included from one of your **public** headers, use `PUBLIC`; if only from `.cpp` files or private headers, use `PRIVATE`; if the target has no compiled sources (header-only), use `INTERFACE`.
- Over-using `PUBLIC` leaks dependencies and forces consumers to build against things they do not need, slowing builds and enlarging the dependency graph.
- Under-using it causes "header not found" errors in consumers.
- Static libraries record their `PRIVATE` link dependencies as link-only requirements so final executables still link correctly (the `$<LINK_ONLY:...>` mechanism is applied automatically).
- Always give an explicit keyword to every `target_link_libraries` call in a project; mixing keyword and plain (keyword-less) signatures on the same target is an error.

### Structuring a Project Around Targets

```plaintext
robot_platform/
├── CMakeLists.txt
├── cmake/
│   ├── CompilerWarnings.cmake
│   └── robot_platformConfig.cmake.in
├── libs/
│   ├── motion/
│   │   ├── CMakeLists.txt
│   │   ├── include/robot/motion/planner.hpp
│   │   └── src/planner.cpp
│   └── sensors/
│       ├── CMakeLists.txt
│       ├── include/robot/sensors/imu.hpp
│       └── src/imu.cpp
├── apps/
│   └── controller/
│       ├── CMakeLists.txt
│       └── main.cpp
└── tests/
    └── CMakeLists.txt
```

```plaintext
# Top-level CMakeLists.txt
cmake_minimum_required(VERSION 3.21)
project(robot_platform VERSION 1.0.0 LANGUAGES CXX)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}/cmake")
include(CompilerWarnings)

option(ROBOT_BUILD_TESTS "Build tests" ${PROJECT_IS_TOP_LEVEL})

add_subdirectory(libs/sensors)
add_subdirectory(libs/motion)
add_subdirectory(apps/controller)

if(ROBOT_BUILD_TESTS)
  include(CTest)
  add_subdirectory(tests)
endif()
```

```plaintext
# libs/sensors/CMakeLists.txt
add_library(sensors)
add_library(robot::sensors ALIAS sensors)

target_sources(sensors PRIVATE src/imu.cpp)
target_include_directories(sensors
  PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
target_compile_features(sensors PUBLIC cxx_std_17)
target_link_libraries(sensors PRIVATE robot::warnings)
```

```plaintext
# libs/motion/CMakeLists.txt
add_library(motion)
add_library(robot::motion ALIAS motion)

target_sources(motion PRIVATE src/planner.cpp)
target_include_directories(motion
  PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
target_link_libraries(motion
  PUBLIC  robot::sensors
  PRIVATE robot::warnings)
```

```plaintext
# apps/controller/CMakeLists.txt
add_executable(controller main.cpp)
target_link_libraries(controller PRIVATE robot::motion robot::warnings)
```

**Key Points**

- `PROJECT_IS_TOP_LEVEL` (CMake 3.21+) distinguishes a standalone build from one embedded in a parent project, so tests and examples can default to off when consumed as a subproject.
- Use `CMAKE_CURRENT_SOURCE_DIR` and `PROJECT_SOURCE_DIR` (not `CMAKE_SOURCE_DIR`) inside reusable subdirectories so they keep working when embedded elsewhere.
- Mirror the include layout with a project-named subdirectory (`include/robot/motion/planner.hpp`, included as `<robot/motion/planner.hpp>`) to avoid header name collisions.
- Declaring `add_library(sensors)` first and adding sources with `target_sources` keeps the target declaration and its contents separate and works well with per-subdirectory organization.

### Alias Targets and Namespaces

```plaintext
add_library(motion src/planner.cpp)
add_library(robot::motion ALIAS motion)     # in-tree name matches the installed name
```

**Key Points**

- The `::` in a name has special meaning: CMake treats a `Namespace::name` argument to `target_link_libraries` as a target and reports an error at generate time if it does not exist, instead of silently treating it as a plain library name (`-lname`). This turns typos and missing `find_package` calls into clear errors.
- Use the **same** namespaced name whether the library comes from `add_subdirectory`, `FetchContent`, or `find_package`, so consumers do not change when the sourcing method changes.
- When exporting, set the `NAMESPACE` in `install(EXPORT ...)` to match the alias namespace.
- Alias targets are read-only; properties must be set on the real target.

### Interface Libraries for Shared Requirements

An `INTERFACE` library packages requirements that do not belong to any single compiled artifact.

```plaintext
# Header-only library
add_library(units INTERFACE)
add_library(robot::units ALIAS units)
target_include_directories(units INTERFACE
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
target_compile_features(units INTERFACE cxx_std_17)

# Warning bundle applied by opt-in
add_library(robot_warnings INTERFACE)
add_library(robot::warnings ALIAS robot_warnings)
target_compile_options(robot_warnings INTERFACE
  $<$<CXX_COMPILER_ID:GNU,Clang,AppleClang>:-Wall -Wextra -Wpedantic -Wconversion -Wshadow>
  $<$<CXX_COMPILER_ID:MSVC>:/W4>)

# Sanitizer bundle, enabled by an option
add_library(robot_sanitizers INTERFACE)
if(ROBOT_ENABLE_SANITIZERS AND CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
  target_compile_options(robot_sanitizers INTERFACE -fsanitize=address,undefined -fno-omit-frame-pointer)
  target_link_options(robot_sanitizers INTERFACE -fsanitize=address,undefined)
endif()
```

**Key Points**

- Warning and sanitizer bundles attached with `PRIVATE` linkage apply to your targets only; they do not leak into consumers or third-party code fetched into the same build.
- Prefer `target_link_options` (3.13+) over stuffing linker flags into compile flags.
- Header-only libraries use `INTERFACE` for every property because they have nothing to compile.

### Compile Features and Language Standards

```plaintext
target_compile_features(motion PUBLIC cxx_std_17)

set_target_properties(motion PROPERTIES
  CXX_EXTENSIONS OFF)                  # request -std=c++17 rather than gnu++17
```

- `cxx_std_17` states a **minimum** requirement. CMake selects a suitable flag and does not downgrade a higher standard already required by another target, so consumers transitively get the highest requirement.
- Setting `CMAKE_CXX_STANDARD` globally is acceptable for a top-level application but discouraged inside reusable libraries, where `target_compile_features` communicates the true requirement.
- Requirements are `PUBLIC` when public headers use the feature, `PRIVATE` when only the implementation does.

### Generator Expressions in Target Properties

**Generator expressions** are evaluated at generate time, after all targets and configurations are known.

| Expression | Use |
| --- | --- |
| `$<BUILD_INTERFACE:...>` / `$<INSTALL_INTERFACE:...>` | Different paths in the build tree vs. the installed tree |
| `$<CONFIG:Debug>` and `$<$<CONFIG:Debug>:...>` | Per-configuration values, valid for multi-config generators |
| `$<CXX_COMPILER_ID:GNU,Clang>` | Compiler-conditional settings |
| `$<TARGET_FILE:tgt>` | Path to a built artifact |
| `$<TARGET_PROPERTY:tgt,PROP>` | Read a target property |
| `$<BOOL:val>`, `$<AND:...>`, `$<OR:...>`, `$<NOT:...>` | Logic |
| `$<COMPILE_LANGUAGE:CXX>` | Apply options to one language only |
| `$<LINK_ONLY:tgt>` | Link dependency without usage requirements |

```plaintext
target_compile_definitions(controller PRIVATE
  $<$<CONFIG:Debug>:ROBOT_TRACE=1>
  $<$<CONFIG:Release>:NDEBUG>)

target_compile_options(controller PRIVATE
  $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>)      # not passed to C or ASM files
```

**Key Points**

- Use generator expressions instead of testing `CMAKE_BUILD_TYPE` at configure time; `CMAKE_BUILD_TYPE` is empty under multi-config generators (Visual Studio, Xcode, Ninja Multi-Config).
- Generator expressions cannot be evaluated by `message()` at configure time; use `file(GENERATE ...)` or a custom target for debugging their result.
- Quote expressions containing spaces or semicolons appropriately.

### Imported Targets and Dependency Consumption

```plaintext
find_package(Eigen3 3.3 REQUIRED NO_MODULE)
find_package(Threads REQUIRED)
find_package(fmt CONFIG REQUIRED)

target_link_libraries(motion
  PUBLIC  Eigen3::Eigen
  PRIVATE fmt::fmt Threads::Threads)
```

**Key Points**

- Prefer **config-mode** packages that ship exported targets. Link `Package::Target` names, never raw `${PACKAGE_LIBRARIES}` and `${PACKAGE_INCLUDE_DIRS}` variables when a target exists.
- Package target names and components differ by library and version (for example OpenCV, Boost, PCL); consult the package's documentation or config file.
- `find_package(... REQUIRED)` should sit near the top of the project (or in a dedicated dependencies file) so configuration fails early.
- Use `CMAKE_PREFIX_PATH` or `<Package>_DIR` to direct the search to non-standard prefixes, including ROS workspaces.

#### Wrapping a Legacy Library in an Imported Target

When a library provides no CMake config, create an imported target once and use it everywhere.

```plaintext
find_path(VENDORSDK_INCLUDE_DIR vendor/sdk.h)
find_library(VENDORSDK_LIBRARY NAMES vendorsdk)

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(VendorSDK
  REQUIRED_VARS VENDORSDK_LIBRARY VENDORSDK_INCLUDE_DIR)

if(VendorSDK_FOUND AND NOT TARGET VendorSDK::VendorSDK)
  add_library(VendorSDK::VendorSDK UNKNOWN IMPORTED)
  set_target_properties(VendorSDK::VendorSDK PROPERTIES
    IMPORTED_LOCATION "${VENDORSDK_LIBRARY}"
    INTERFACE_INCLUDE_DIRECTORIES "${VENDORSDK_INCLUDE_DIR}")
endif()
mark_as_advanced(VENDORSDK_INCLUDE_DIR VENDORSDK_LIBRARY)
```

This pattern is common for vendor SDKs (cameras, LiDARs, motor-drive libraries) shipped as prebuilt binaries. Match the compiler, ABI, and floating-point settings the vendor library was built with.

#### `pkg-config` Integration

```plaintext
find_package(PkgConfig REQUIRED)
pkg_check_modules(SERIAL REQUIRED IMPORTED_TARGET libserialport)
target_link_libraries(driver PRIVATE PkgConfig::SERIAL)
```

`IMPORTED_TARGET` makes the result behave like any other target.

### Managing Third-Party Dependencies with FetchContent

```plaintext
include(FetchContent)
FetchContent_Declare(
  fmt
  GIT_REPOSITORY https://github.com/fmtlib/fmt.git
  GIT_TAG        10.2.1                # pin a tag or commit hash
  FIND_PACKAGE_ARGS CONFIG)            # 3.24+: try find_package first, fall back to download
FetchContent_MakeAvailable(fmt)

target_link_libraries(motion PRIVATE fmt::fmt)
```

**Key Points**

- Because consumers link `fmt::fmt` in every scenario, the choice between a system package, a vendored copy, and a downloaded copy is a build-configuration decision rather than a code change.
- `FetchContent` fetches at configure time and needs network access unless sources are pre-populated (`FETCHCONTENT_SOURCE_DIR_<NAME>`) or mirrored, which matters for air-gapped robot build farms.
- `EXCLUDE_FROM_ALL` (as a `FetchContent_Declare`/`add_subdirectory` option) keeps unneeded third-party targets, tests, and install rules out of your default build; some libraries also need their own options disabled (for example, tests and examples).
- Package-manager integrations (Conan, vcpkg) produce config files or toolchain settings that satisfy `find_package` calls without changing your target declarations.

### Sources, Globbing, and Generated Files

```plaintext
# Preferred: explicit lists
target_sources(motion
  PRIVATE
    src/planner.cpp
    src/trajectory.cpp
  PUBLIC
    FILE_SET HEADERS                 # 3.23+: headers as a file set
    BASE_DIRS include
    FILES include/robot/motion/planner.hpp)
```

**Key Points**

- `file(GLOB ...)` is discouraged for source lists because the build system cannot detect added or removed files without a re-configure; `CONFIGURE_DEPENDS` mitigates this with a performance cost. Explicit lists make version-control diffs and reviews clearer.
- **File sets** (`FILE_SET HEADERS`, CMake 3.23+) let the same declaration drive include directories and installation of public headers; on older CMake versions use `install(DIRECTORY ...)`.
- Generated headers and sources belong in `CMAKE_CURRENT_BINARY_DIR`, added to the target through `target_sources` and `target_include_directories`, with the generating command declared through `add_custom_command(OUTPUT ...)` so dependency tracking works.

```plaintext
configure_file(version.hpp.in "${CMAKE_CURRENT_BINARY_DIR}/generated/robot/version.hpp" @ONLY)
target_include_directories(motion PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_BINARY_DIR}/generated>)
```

### Symbol Visibility and Shared Libraries

```plaintext
include(GenerateExportHeader)
add_library(motion SHARED src/planner.cpp)

set_target_properties(motion PROPERTIES
  CXX_VISIBILITY_PRESET hidden
  VISIBILITY_INLINES_HIDDEN ON
  POSITION_INDEPENDENT_CODE ON
  VERSION ${PROJECT_VERSION}
  SOVERSION ${PROJECT_VERSION_MAJOR})

generate_export_header(motion EXPORT_FILE_NAME "${CMAKE_CURRENT_BINARY_DIR}/generated/robot/motion_export.h")
target_include_directories(motion PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_BINARY_DIR}/generated>)
```

**Key Points**

- Hiding symbols by default and exporting only the public API reduces binary size, load time, and accidental ABI commitments; it also makes Windows and Unix behavior consistent.
- `SOVERSION` encodes ABI compatibility on Unix-like systems; bump it when the ABI breaks.
- Use `BUILD_SHARED_LIBS` as a **user-facing** switch; do not hard-code `SHARED` or `STATIC` in reusable libraries unless there is a reason.
- `POSITION_INDEPENDENT_CODE` is required when a static library is linked into a shared library (on most platforms).

### Installing and Exporting Targets

Correctly expressed targets can be installed once and consumed by others through `find_package`.

```plaintext
include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

install(TARGETS sensors motion
  EXPORT robot_platformTargets
  FILE_SET HEADERS
  LIBRARY  DESTINATION ${CMAKE_INSTALL_LIBDIR}
  ARCHIVE  DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME  DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

install(EXPORT robot_platformTargets
  FILE robot_platformTargets.cmake
  NAMESPACE robot::
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/robot_platform)

write_basic_package_version_file(
  "${CMAKE_CURRENT_BINARY_DIR}/robot_platformConfigVersion.cmake"
  VERSION ${PROJECT_VERSION}
  COMPATIBILITY SameMajorVersion)

configure_package_config_file(
  "${CMAKE_CURRENT_LIST_DIR}/cmake/robot_platformConfig.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/robot_platformConfig.cmake"
  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/robot_platform)

install(FILES
  "${CMAKE_CURRENT_BINARY_DIR}/robot_platformConfig.cmake"
  "${CMAKE_CURRENT_BINARY_DIR}/robot_platformConfigVersion.cmake"
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/robot_platform)
```

```plaintext
# cmake/robot_platformConfig.cmake.in
@PACKAGE_INIT@
include(CMakeFindDependencyMacro)
find_dependency(Eigen3 3.3)            # re-find PUBLIC dependencies for consumers
include("${CMAKE_CURRENT_LIST_DIR}/robot_platformTargets.cmake")
check_required_components(robot_platform)
```

```plaintext
# A consumer project
find_package(robot_platform 1.0 REQUIRED)
add_executable(my_app main.cpp)
target_link_libraries(my_app PRIVATE robot::motion)
```

```mermaid
flowchart LR
    A[Library targets with BUILD/INSTALL_INTERFACE] --> B[install TARGETS + EXPORT]
    B --> C[install EXPORT with NAMESPACE robot::]
    C --> D[robot_platformTargets.cmake]
    E[Config.cmake.in + find_dependency] --> F[robot_platformConfig.cmake]
    D --> G[Consumer: find_package robot_platform]
    F --> G
    G --> H[Imported targets robot::motion, robot::sensors]
```

**Key Points**

- Every `PUBLIC` or `INTERFACE` dependency must be re-found in the package config with `find_dependency`, otherwise consumers get unresolved imported targets.
- Export sets fail at generate time if a target's interface properties contain absolute source-tree or build-tree paths; `BUILD_INTERFACE`/`INSTALL_INTERFACE` prevent this.
- Validate the installed package by configuring and building a tiny consumer project against an install prefix in CI.

### Modular Use of Functions for Repeated Patterns

Wrap recurring target setup in functions so projects stay consistent while remaining target-based.

```plaintext
function(robot_add_library name)
  cmake_parse_arguments(ARG "" "" "SOURCES;PUBLIC_DEPS;PRIVATE_DEPS" ${ARGN})

  add_library(${name} ${ARG_SOURCES})
  add_library(robot::${name} ALIAS ${name})

  target_include_directories(${name} PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
  target_link_libraries(${name}
    PUBLIC  ${ARG_PUBLIC_DEPS}
    PRIVATE ${ARG_PRIVATE_DEPS} robot::warnings)
  target_compile_features(${name} PUBLIC cxx_std_17)
endfunction()

robot_add_library(kinematics
  SOURCES src/kinematics.cpp
  PUBLIC_DEPS Eigen3::Eigen)
```

Use `function()` (own variable scope) rather than `macro()` (textual substitution in the caller's scope) unless macro semantics are needed, and parse arguments with `cmake_parse_arguments`.

### Cross-Compilation and Embedded Targets

Toolchain files retarget an unchanged target graph.

```plaintext
# cmake/aarch64-toolchain.cmake
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)
set(CMAKE_SYSROOT /opt/sysroots/aarch64)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
```

```plaintext
# Firmware target with a linker script and post-build artifacts
add_executable(firmware src/main.c src/startup.c)
target_link_options(firmware PRIVATE
  -T${CMAKE_CURRENT_SOURCE_DIR}/linker.ld
  -Wl,--gc-sections -Wl,-Map=$<TARGET_FILE_DIR:firmware>/firmware.map)
target_compile_options(firmware PRIVATE -ffunction-sections -fdata-sections)
set_target_properties(firmware PROPERTIES SUFFIX ".elf" LINK_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/linker.ld)

add_custom_command(TARGET firmware POST_BUILD
  COMMAND ${CMAKE_OBJCOPY} -O binary $<TARGET_FILE:firmware> $<TARGET_FILE_DIR:firmware>/firmware.bin
  COMMAND ${CMAKE_SIZE_UTIL} $<TARGET_FILE:firmware>
  COMMENT "Generating firmware.bin")
```

**Key Points**

- `LINK_DEPENDS` makes the target relink when the linker script changes.
- Bare-metal projects usually set `CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY` in the toolchain file, because compiler checks cannot link a complete program.
- Host-side tools built in the same tree (code generators) must be built for the **build** machine; in a cross build, either build them in a separate native configuration or import them from a native build.
- Keep hardware-affecting custom targets (flashing, actuator tests) out of the default `all` target, and depend on the firmware target explicitly.
- `CMAKE_SIZE_UTIL` availability depends on the CMake version and toolchain; verify or locate the tool with `find_program`.

### ROS 2 and Target-Based Practices

```plaintext
cmake_minimum_required(VERSION 3.16)
project(my_robot_driver)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(geometry_msgs REQUIRED)

add_library(driver_core src/driver_core.cpp)
target_include_directories(driver_core PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>)
target_link_libraries(driver_core PUBLIC
  rclcpp::rclcpp
  ${geometry_msgs_TARGETS})

add_executable(driver_node src/driver_node.cpp)
target_link_libraries(driver_node PRIVATE driver_core)

install(TARGETS driver_core EXPORT export_${PROJECT_NAME}
  ARCHIVE DESTINATION lib LIBRARY DESTINATION lib RUNTIME DESTINATION bin)
install(TARGETS driver_node DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})

ament_export_targets(export_${PROJECT_NAME})
ament_export_dependencies(rclcpp geometry_msgs)
ament_package()
```

**Key Points**

- Recent ROS 2 distributions provide imported targets (`rclcpp::rclcpp`, `<pkg>::<pkg>` and `<pkg>_TARGETS` variables) and recommend `target_link_libraries` over `ament_target_dependencies`, which remains available in older code. The exact recommended pattern, header install layout, and available macros depend on the distribution; check its documentation.
- Exported targets and `ament_export_dependencies` let downstream packages consume your library with `find_package` and `target_link_libraries` like any other.
- Executables must be installed under `lib/${PROJECT_NAME}` for `ros2 run` to find them.

### Testing Targets with CTest

```plaintext
include(CTest)
include(GoogleTest)

add_executable(test_planner test_planner.cpp)
target_link_libraries(test_planner PRIVATE robot::motion GTest::gtest_main robot::warnings)
gtest_discover_tests(test_planner PROPERTIES LABELS unit TIMEOUT 30)
```

- Test executables are ordinary targets, so they inherit the include paths and dependencies of the libraries they link.
- Keep tests out of installed exports and out of consumers' builds by guarding with `BUILD_TESTING` or a project-specific option.
- Use labels (`unit`, `integration`, `hil`) so CI can run hardware-independent tests separately from hardware-in-the-loop tests.

### Inspecting and Debugging Targets

```plaintext
get_target_property(inc motion INTERFACE_INCLUDE_DIRECTORIES)
get_target_property(libs motion INTERFACE_LINK_LIBRARIES)
message(STATUS "motion include dirs: ${inc}")
message(STATUS "motion link libs:    ${libs}")

# Evaluate a generator expression for inspection
file(GENERATE OUTPUT "${CMAKE_BINARY_DIR}/debug_$<CONFIG>.txt"
     CONTENT "opts: $<TARGET_PROPERTY:motion,COMPILE_OPTIONS>\n")
```

| Technique | Command |
| --- | --- |
| Dependency graph | `cmake --graphviz=deps.dot build` then render with Graphviz |
| Actual compile/link commands | `cmake --build build --verbose` or inspect `build/compile_commands.json` |
| List targets | `cmake --build build --target help` |
| Debug `find_package` | `cmake -DCMAKE_FIND_DEBUG_MODE=ON ...` (3.17+) |
| Trace execution | `cmake --trace-expand` or `--trace-source=<file>` |
| Show cache | `cmake -LAH build` |

### Common Pitfalls and Anti-Patterns

| Anti-pattern | Problem | Modern replacement |
| --- | --- | --- |
| `include_directories`, `link_directories`, `add_definitions` | Directory-wide leakage | `target_include_directories`, `target_link_libraries` with targets, `target_compile_definitions` |
| Editing `CMAKE_CXX_FLAGS` in a library | Overrides users' and toolchains' settings | `target_compile_options`, `target_compile_features` |
| Linking raw library paths or names (`-lfoo`, `/usr/lib/libfoo.so`) | Missing usage requirements, non-portable | Imported targets |
| Keyword-less `target_link_libraries(tgt dep)` | Ambiguous propagation, cannot be mixed with keyword form | Explicit `PRIVATE`/`PUBLIC`/`INTERFACE` |
| Everything `PUBLIC` | Leaky dependencies, slower builds | Apply the decision rule and default to `PRIVATE` |
| Using `CMAKE_SOURCE_DIR` in subprojects | Breaks when embedded | `PROJECT_SOURCE_DIR`, `CMAKE_CURRENT_SOURCE_DIR` |
| Absolute paths in `INTERFACE_INCLUDE_DIRECTORIES` | Export errors, non-relocatable packages | `BUILD_INTERFACE` / `INSTALL_INTERFACE` |
| Testing `CMAKE_BUILD_TYPE` under multi-config generators | Wrong behavior | Generator expressions such as `$<CONFIG:Debug>` |
| Global `file(GLOB)` source lists | Stale builds | Explicit `target_sources` lists |
| Un-namespaced installed targets | Collisions and silent link-name fallback | `NAMESPACE` plus `ALIAS` targets |
| Modifying imported targets from other packages | Fragile, order-dependent | Wrap with your own interface target |
| Forgetting `find_dependency` in package config | Consumers fail to resolve transitive targets | Re-find all `PUBLIC` dependencies |
| Custom commands with undeclared outputs or inputs | Missed rebuilds | Declare `OUTPUT` and `DEPENDS` |

### Migrating a Legacy Project

1. **Raise the minimum version** in `cmake_minimum_required` to the lowest version you actually support, and address policy warnings.
2. **Identify implicit globals:** search for `include_directories`, `link_directories`, `link_libraries`, `add_definitions`, and `CMAKE_CXX_FLAGS` edits.
3. **Introduce targets per component** with explicit sources and public headers.
4. **Convert include and link settings** to `target_*` commands with correct keywords.
5. **Replace `${PKG_LIBRARIES}` variables** with imported targets, wrapping legacy packages as shown earlier.
6. **Add alias and namespace names**, then change internal consumers to use them.
7. **Move flags into interface targets** (warnings, sanitizers) and link them where wanted.
8. **Add install and export rules**, then verify with a consumer test project.
9. **Introduce presets and CI checks** to keep the structure from regressing.

### Best Practices Checklist

- Treat targets as objects: attach every source, include path, definition, option, and dependency to a target.
- Use `PRIVATE` by default; use `PUBLIC` only when a dependency appears in public headers; use `INTERFACE` for header-only and consumer-only requirements.
- Always use explicit keywords in `target_link_libraries`.
- Link to imported and alias targets with namespaced names (`robot::motion`, `Eigen3::Eigen`).
- Use `BUILD_INTERFACE` and `INSTALL_INTERFACE` for include directories on exported targets.
- Express language requirements with `target_compile_features`; avoid setting global flags in reusable code.
- Package warnings, sanitizers, and hardening options as `INTERFACE` targets and opt in per target.
- Prefer config-mode `find_package`; wrap legacy dependencies in imported targets once.
- Keep source lists explicit, and generated files inside the build tree.
- Hide symbols by default and export a deliberate public API for shared libraries.
- Provide install rules, an export set, and a package config with `find_dependency` for every reusable library, then test the installed package.
- Use `PROJECT_IS_TOP_LEVEL` or project-specific options so libraries embed cleanly and skip tests and examples when consumed as subprojects.
- Keep toolchain details in toolchain files and shared configuration in presets, not in target definitions.
- Keep hardware-affecting custom targets (flashing, actuator tests) out of the default build.
- Inspect the graph with `--graphviz` and `get_target_property` when propagation is unclear.

**Conclusion**

Modern CMake organizes a build around targets that carry their own requirements and propagate them to consumers through `PRIVATE`, `PUBLIC`, and `INTERFACE` usage requirements. Combined with imported and alias targets, generator expressions, interface libraries for shared settings, `BUILD_INTERFACE`/`INSTALL_INTERFACE` for relocatable exports, and package configs for distribution, this style yields build descriptions that are local, composable, and reproducible across desktops, CI, robot computers, and microcontrollers. In robotics projects it lets firmware, real-time libraries, ROS 2 packages, and tools share components without leaking flags or hidden dependencies, and lets the same target graph be retargeted through toolchain files. Command availability, policy behavior, and idiomatic patterns evolve between CMake releases and ROS 2 distributions, so confirm details against the documentation for the versions you use.

**Related Topics**

- CMake Toolchain Files and Cross-Compilation Sysroots
- CMake Presets and Multi-Configuration Workflows
- Package Config Files, Export Sets, and Relocatable Packages
- Dependency Management with FetchContent, Conan, and vcpkg
- Generator Expressions in Depth
- ROS 2 `ament_cmake` and Exported Targets
- Symbol Visibility and Shared Library Versioning
- CTest, GoogleTest, and Labels for Hardware-in-the-Loop Testing
- Static Analysis and Sanitizer Integration via Interface Targets
- CMake File Sets and Module Support in Newer Releases
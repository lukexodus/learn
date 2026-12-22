## CMake Fundamentals


CMake is an open-source, cross-platform **meta-build system**. It does not compile code itself; it reads a declarative description of a project (`CMakeLists.txt`) and **generates** native build files (Makefiles, Ninja files, Visual Studio or Xcode projects) that a build tool then executes. It is the de facto standard for C and C++ in robotics and automation, including ROS 2 (`ament_cmake`), embedded firmware (Zephyr, Pico SDK, STM32 projects), and most major libraries (OpenCV, PCL, Eigen, OMPL). Command names, policy defaults, generator availability, and feature support vary across CMake versions, so verify against the documentation for the version pinned in your project (`cmake --version`).

### Why CMake Matters in Robotics and Automation

**Key Points**

- **Portability:** One description builds on Linux, Windows, and macOS with GCC, Clang, MSVC, and cross-compilers.
- **Cross-compilation:** Toolchain files retarget the same project to AArch64 robot computers or bare-metal MCUs.
- **Dependency discovery:** `find_package` locates libraries (Eigen, Boost, OpenCV, ROS 2 packages) and exposes them as imported targets.
- **Ecosystem integration:** IDEs (CLion, VS Code, Visual Studio), `clang-tidy`, language servers, CI systems, and package managers (Conan, vcpkg) understand CMake.
- **Testing and packaging:** CTest, CPack, and install rules are built in.
- **Trade-offs:** The scripting language has quirks (string-based values, evolving idioms), and legacy directory-scoped commands coexist with modern target-based ones.

### The CMake Workflow

```mermaid
flowchart LR
    A[CMakeLists.txt + modules + toolchain file] --> B[Configure step: cmake -S . -B build]
    B --> C[CMakeCache.txt: cached variables]
    B --> D[Generate step: Makefiles / build.ninja / .sln]
    D --> E[Build step: cmake --build build]
    E --> F[Compiler + linker invocations]
    F --> G[Executables, libraries, firmware ELF]
    G --> H[Test: ctest]
    G --> I[Install: cmake --install]
    I --> J[Package: cpack]
```

| Phase | What happens |
| --- | --- |
| **Configure** | CMake executes `CMakeLists.txt`, detects the compiler, evaluates `find_package`, and populates the cache |
| **Generate** | CMake writes native build files for the chosen generator |
| **Build** | The native tool (Make, Ninja, MSBuild) compiles and links; invoked via `cmake --build` |
| **Test / Install / Package** | `ctest`, `cmake --install`, and `cpack` |

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release   # configure + generate (out-of-source)
cmake --build build --parallel                             # build
ctest --test-dir build --output-on-failure                 # test
cmake --install build --prefix /opt/robot                  # install
```

**Key Points**

- **Out-of-source builds** (`-B build`) keep generated files separate from source, allow several configurations side by side, and make cleaning trivial (`rm -rf build`).
- `-S` names the source directory and `-B` the build directory (CMake 3.13 and later).
- Re-running configure is cheap; cached values in `CMakeCache.txt` persist until changed or deleted.

### Anatomy of a Minimal Project

```plaintext
robot_ctrl/
├── CMakeLists.txt
├── include/robot_ctrl/pid.hpp
├── src/pid.cpp
├── src/main.cpp
└── tests/test_pid.cpp
```

```plaintext
cmake_minimum_required(VERSION 3.16)
project(robot_ctrl VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_library(pid src/pid.cpp)
target_include_directories(pid PUBLIC include)

add_executable(controller src/main.cpp)
target_link_libraries(controller PRIVATE pid)
```

| Command | Purpose |
| --- | --- |
| `cmake_minimum_required` | Declares the minimum CMake version and sets policy behavior; must come first |
| `project` | Names the project, sets version and enabled languages; defines `PROJECT_NAME`, `PROJECT_SOURCE_DIR`, and related variables |
| `add_library` / `add_executable` | Create **targets** |
| `target_include_directories` | Attach include paths to a target |
| `target_link_libraries` | Declare link dependencies (and propagate usage requirements) |

### The CMake Language

CMake scripting is command-based; every value is fundamentally a **string**, and lists are semicolon-separated strings.

#### Variables and Scope

```plaintext
set(MY_VAR "hello")                 # normal variable, directory/function scope
set(SOURCES a.cpp b.cpp c.cpp)      # list: "a.cpp;b.cpp;c.cpp"
message(STATUS "Value: ${MY_VAR}")  # dereference with ${}
set(CACHE_VAR "x" CACHE STRING "Description")   # cache entry, visible to users (-D)
unset(MY_VAR)

list(APPEND SOURCES d.cpp)
list(LENGTH SOURCES n)
list(FILTER SOURCES EXCLUDE REGEX "test_")
foreach(src IN LISTS SOURCES)
  message(STATUS "src: ${src}")
endforeach()
```

| Variable kind | Behavior |
| --- | --- |
| Normal | Scoped to the current directory and functions; child directories inherit a copy |
| Cache | Stored in `CMakeCache.txt`; persists across runs; set with `-DNAME=value` |
| Environment | `$ENV{HOME}`; read from (and optionally set in) the process environment |
| Function scope | `function()` creates a new scope; `macro()` does textual substitution in the caller's scope |

```plaintext
function(add_robot_test name)
  add_executable(${name} tests/${name}.cpp)
  target_link_libraries(${name} PRIVATE pid)
  add_test(NAME ${name} COMMAND ${name})
endfunction()

add_robot_test(test_pid)
```

#### Control Flow and Generator Expressions

```plaintext
if(CMAKE_SYSTEM_NAME STREQUAL "Linux" AND NOT DEFINED ENV{CI})
  message(STATUS "Linux developer build")
elseif(WIN32)
  message(STATUS "Windows build")
endif()

option(ENABLE_SIM "Build simulation support" OFF)
if(ENABLE_SIM)
  target_compile_definitions(controller PRIVATE WITH_SIM=1)
endif()

target_compile_options(pid PRIVATE
  $<$<CXX_COMPILER_ID:GNU,Clang>:-Wall -Wextra>
  $<$<CXX_COMPILER_ID:MSVC>:/W4>)
```

**Generator expressions** (`$<...>`) are evaluated at **generate time**, not configure time, so they can depend on the build configuration or target properties. Common forms include `$<CONFIG:Debug>`, `$<BOOL:...>`, `$<TARGET_FILE:tgt>`, `$<BUILD_INTERFACE:...>`, and `$<INSTALL_INTERFACE:...>`.

**Key Points**

- Quote arguments that may contain spaces or be empty (`"${var}"`); unquoted list expansion splits on semicolons.
- `if(VAR)` and `if(${VAR})` differ: the former tests the variable's value or definition, the latter dereferences first. Prefer the unexpanded form for variables.
- `option()` creates a boolean cache entry intended for users to toggle.

### Targets and Usage Requirements (Modern CMake)

The central idea of modern CMake is the **target**: an object carrying its own properties (sources, include paths, compile definitions, options, link dependencies). Properties marked as **usage requirements** propagate to consumers.

| Keyword | Applies to the target itself | Propagates to consumers |
| --- | --- | --- |
| `PRIVATE` | Yes | No |
| `PUBLIC` | Yes | Yes |
| `INTERFACE` | No | Yes |

```plaintext
add_library(kinematics src/kinematics.cpp)
target_include_directories(kinematics
  PUBLIC  include            # consumers need these headers
  PRIVATE src/internal)      # implementation-only headers
target_compile_features(kinematics PUBLIC cxx_std_17)
target_compile_definitions(kinematics PRIVATE KINEMATICS_BUILD)
target_link_libraries(kinematics
  PUBLIC  Eigen3::Eigen      # appears in public headers
  PRIVATE fmt::fmt)          # implementation detail

add_executable(planner src/planner.cpp)
target_link_libraries(planner PRIVATE kinematics)   # inherits include path, C++17, Eigen
```

```mermaid
flowchart TD
    P[planner executable] -->|PRIVATE link| K[kinematics library]
    K -->|PUBLIC| E[Eigen3::Eigen]
    K -->|PRIVATE| F[fmt::fmt]
    E -.->|usage requirements propagate| P
    F -.->|not propagated| X[ ]
    style X fill:none,stroke:none
```

**Key Points**

- Prefer `target_*` commands over directory-scoped commands (`include_directories`, `link_libraries`, `add_definitions`, global `CMAKE_CXX_FLAGS` edits), which affect every target in a directory and hide dependencies.
- Linking to a target (`Eigen3::Eigen`) transports its include paths, definitions, and transitive dependencies automatically.
- Choose `PUBLIC` only when a dependency appears in the target's public headers; otherwise use `PRIVATE`.
- `target_compile_features(... cxx_std_17)` states a requirement rather than forcing a specific flag.

#### Library Types and Alias Targets

```plaintext
add_library(mathlib STATIC a.cpp)           # .a / .lib
add_library(mathlib_dyn SHARED a.cpp)       # .so / .dll / .dylib
add_library(mathlib_obj OBJECT a.cpp)       # object files only
add_library(header_only INTERFACE)          # no compiled sources
target_include_directories(header_only INTERFACE include)

add_library(robot::kinematics ALIAS kinematics)   # namespaced alias, matches installed names
```

- `add_library(name)` without a type uses `BUILD_SHARED_LIBS` (`OFF` by default), letting users choose at configure time.
- Shared-library builds on Windows require symbol export handling (`WINDOWS_EXPORT_ALL_SYMBOLS` or generated export headers via `GenerateExportHeader`).
- `set_target_properties(kinematics PROPERTIES POSITION_INDEPENDENT_CODE ON)` enables `-fPIC` when a static library will be linked into a shared one.

### Project Structure with Subdirectories

```plaintext
# top-level CMakeLists.txt
cmake_minimum_required(VERSION 3.16)
project(robot_platform LANGUAGES CXX)

add_subdirectory(libs/kinematics)
add_subdirectory(apps/controller)

include(CTest)              # defines BUILD_TESTING option and enables testing
if(BUILD_TESTING)
  add_subdirectory(tests)
endif()
```

```plaintext
# libs/kinematics/CMakeLists.txt
add_library(kinematics src/kinematics.cpp)
target_include_directories(kinematics PUBLIC include)
```

| Variable | Meaning |
| --- | --- |
| `CMAKE_SOURCE_DIR` / `CMAKE_BINARY_DIR` | Top-level source and build directories |
| `PROJECT_SOURCE_DIR` | Directory of the most recent `project()` call |
| `CMAKE_CURRENT_SOURCE_DIR` / `CMAKE_CURRENT_BINARY_DIR` | Directory currently being processed |
| `CMAKE_CURRENT_LIST_DIR` | Directory of the current list file (robust inside included files) |

**Key Points**

- Targets defined in one subdirectory are usable by later ones without extra plumbing.
- Avoid using `CMAKE_SOURCE_DIR` inside reusable subprojects; it breaks when the project is embedded in another via `add_subdirectory`. Use `PROJECT_SOURCE_DIR` or `CMAKE_CURRENT_SOURCE_DIR`.

### Source File Management

```plaintext
file(GLOB_RECURSE SRC CONFIGURE_DEPENDS src/*.cpp)   # convenient, but see note
target_sources(controller PRIVATE ${SRC})

# Explicit list (preferred for reliability)
target_sources(controller PRIVATE
  src/main.cpp
  src/state_machine.cpp)
```

**Key Points**

- The CMake documentation discourages `file(GLOB)` for source lists because the build system does not know when files are added or removed; `CONFIGURE_DEPENDS` (3.12+) re-checks at build time at some cost. Explicit lists are more predictable and produce clearer version-control diffs.
- `target_sources` lets subdirectories append sources to a target defined elsewhere.

### Build Types and Configurations

| Build type | Typical flags (GCC/Clang) | Use |
| --- | --- | --- |
| `Debug` | `-g` | Debugging |
| `Release` | `-O3 -DNDEBUG` | Production |
| `RelWithDebInfo` | `-O2 -g -DNDEBUG` | Profiling and field diagnostics |
| `MinSizeRel` | `-Os -DNDEBUG` | Size-constrained firmware |

Exact flags depend on compiler and CMake version.

```plaintext
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE RelWithDebInfo CACHE STRING "Build type" FORCE)
endif()
```

**Key Points**

- **Single-config generators** (Makefiles, Ninja) choose the type at configure time via `CMAKE_BUILD_TYPE`.
- **Multi-config generators** (Visual Studio, Xcode, Ninja Multi-Config) choose it at build time: `cmake --build build --config Release`. Use generator expressions such as `$<CONFIG:Debug>` rather than testing `CMAKE_BUILD_TYPE` in those cases.
- An unset `CMAKE_BUILD_TYPE` on single-config generators typically yields no optimization flags, a frequent cause of unexpectedly slow robot binaries.

### Finding and Using Dependencies

```plaintext
find_package(Eigen3 3.3 REQUIRED NO_MODULE)       # config mode: uses Eigen3Config.cmake
find_package(Threads REQUIRED)                    # bundled module
find_package(OpenCV 4 REQUIRED COMPONENTS core imgproc)
find_package(PkgConfig REQUIRED)
pkg_check_modules(SERIAL REQUIRED IMPORTED_TARGET libserialport)

target_link_libraries(vision PRIVATE
  Eigen3::Eigen
  Threads::Threads
  opencv_core opencv_imgproc     # target names depend on the OpenCV package version
  PkgConfig::SERIAL)
```

| Mode | Mechanism |
| --- | --- |
| **Config mode** | Finds `<Package>Config.cmake` or `<package>-config.cmake` shipped by the library; preferred |
| **Module mode** | Uses a `Find<Package>.cmake` script (bundled with CMake or your project) |
| `pkg-config` | Reads `.pc` files via `pkg_check_modules` |

Search locations are influenced by `CMAKE_PREFIX_PATH`, `<Package>_DIR`, `CMAKE_MODULE_PATH`, and (when cross-compiling) `CMAKE_FIND_ROOT_PATH`.

```bash
cmake -S . -B build -DCMAKE_PREFIX_PATH="/opt/ros/humble;/opt/deps"
```

**Key Points**

- Prefer imported targets (`Eigen3::Eigen`) over raw variables (`${EIGEN3_INCLUDE_DIRS}`); targets carry their transitive requirements.
- `REQUIRED` aborts configuration if the package is missing; omit it for optional features and test `Package_FOUND`.
- Imported target names and variables differ between packages and versions; consult each package's documentation or its Config file.

#### FetchContent and Dependency Providers

```plaintext
include(FetchContent)
FetchContent_Declare(
  googletest
  GIT_REPOSITORY https://github.com/google/googletest.git
  GIT_TAG        v1.14.0)          # pin a tag or commit hash
FetchContent_MakeAvailable(googletest)

target_link_libraries(tests PRIVATE GTest::gtest_main)
```

- `FetchContent` downloads and builds a dependency **at configure time** as part of your project (network access required unless sources are pre-populated).
- Pin exact tags or commit hashes for reproducibility; consider vendored or cached sources for offline or air-gapped robot build systems.
- Recent CMake versions can route `find_package`/`FetchContent` through **dependency providers** (for example, Conan or vcpkg integration); check your version's documentation.

### Compiler Options, Definitions, and Warnings

```plaintext
add_library(project_warnings INTERFACE)
target_compile_options(project_warnings INTERFACE
  $<$<CXX_COMPILER_ID:GNU,Clang,AppleClang>:-Wall -Wextra -Wpedantic -Wconversion>
  $<$<CXX_COMPILER_ID:MSVC>:/W4>)

target_link_libraries(controller PRIVATE project_warnings)
target_compile_definitions(controller PRIVATE
  ROBOT_MODEL="ur5e"
  $<$<CONFIG:Debug>:ENABLE_TRACE>)

set_target_properties(controller PROPERTIES
  INTERPROCEDURAL_OPTIMIZATION ON        # LTO where supported
  CXX_VISIBILITY_PRESET hidden
  VISIBILITY_INLINES_HIDDEN ON)
```

**Key Points**

- Attaching warning flags through an `INTERFACE` target lets you opt targets in explicitly and keeps third-party code from inheriting your strictness.
- Avoid setting `CMAKE_CXX_FLAGS` globally in reusable projects; it overrides users' preferences and toolchain settings.
- Check LTO support with `CheckIPOSupported` before enabling `INTERPROCEDURAL_OPTIMIZATION`.

### Configuring Files and Passing Build Metadata

`configure_file` substitutes CMake variables into a template at configure time.

```plaintext
# version.hpp.in
#pragma once
#define ROBOT_VERSION "@PROJECT_VERSION@"
#cmakedefine ENABLE_SIM
```

```plaintext
configure_file(version.hpp.in ${CMAKE_CURRENT_BINARY_DIR}/generated/version.hpp @ONLY)
target_include_directories(controller PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/generated)
```

- `@VAR@` is replaced with the variable's value; `#cmakedefine VAR` becomes `#define VAR` or a commented-out line depending on whether the variable is true.
- Generated files must live in the **build** directory, not the source tree.

#### Custom Commands and Targets

```plaintext
add_custom_command(
  OUTPUT  ${CMAKE_CURRENT_BINARY_DIR}/msgs.pb.cc ${CMAKE_CURRENT_BINARY_DIR}/msgs.pb.h
  COMMAND protoc --cpp_out=${CMAKE_CURRENT_BINARY_DIR} -I ${CMAKE_CURRENT_SOURCE_DIR} msgs.proto
  DEPENDS msgs.proto
  COMMENT "Generating protobuf sources")

add_library(msgs ${CMAKE_CURRENT_BINARY_DIR}/msgs.pb.cc)

add_custom_target(flash
  COMMAND openocd -f interface/stlink.cfg -f target/stm32f4x.cfg
          -c "program $<TARGET_FILE:firmware> verify reset exit"
  DEPENDS firmware
  COMMENT "Flashing firmware")
```

- `add_custom_command(OUTPUT ...)` runs when the outputs are needed and inputs changed; `add_custom_target` always runs when requested.
- `$<TARGET_FILE:tgt>` resolves to the built file path at generate time.
- Hardware-affecting custom targets (flashing, actuator tests) should not be part of the default `all` build.

### Testing with CTest

```plaintext
include(CTest)                              # or: enable_testing()

add_executable(test_pid tests/test_pid.cpp)
target_link_libraries(test_pid PRIVATE pid GTest::gtest_main)

include(GoogleTest)
gtest_discover_tests(test_pid)              # registers each gtest case as a CTest test

add_test(NAME cli_help COMMAND controller --help)
set_tests_properties(cli_help PROPERTIES TIMEOUT 10 PASS_REGULAR_EXPRESSION "Usage")
```

```bash
ctest --test-dir build --output-on-failure --parallel 4
ctest --test-dir build -R pid              # run tests matching a regex
ctest --test-dir build -L unit             # run tests by label
```

**Key Points**

- Tests should return a non-zero exit status on failure; CTest treats that as a failed test.
- Use labels, timeouts, and `FIXTURES_REQUIRED` for test ordering and shared setup.
- Hardware-in-the-loop tests can be separated with labels so CI selects the appropriate subset.

### Installing and Exporting Packages

```plaintext
include(GNUInstallDirs)

install(TARGETS kinematics
  EXPORT robotTargets
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

install(DIRECTORY include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

install(EXPORT robotTargets
  FILE robotTargets.cmake
  NAMESPACE robot::
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/robot)

include(CMakePackageConfigHelpers)
write_basic_package_version_file(robotConfigVersion.cmake
  VERSION ${PROJECT_VERSION} COMPATIBILITY SameMajorVersion)
configure_package_config_file(cmake/robotConfig.cmake.in robotConfig.cmake
  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/robot)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/robotConfig.cmake
              ${CMAKE_CURRENT_BINARY_DIR}/robotConfigVersion.cmake
        DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/robot)
```

Consumers then use the installed library like any other:

```plaintext
find_package(robot 1.0 REQUIRED)
target_link_libraries(my_app PRIVATE robot::kinematics)
```

```mermaid
flowchart LR
    A[Library project] -->|install TARGETS + EXPORT| B[Installed libs + headers]
    A -->|install EXPORT + package config| C[robotConfig.cmake + robotTargets.cmake]
    C --> D[Consumer: find_package robot]
    B --> D
    D --> E[Imported target robot::kinematics]
```

**Key Points**

- `BUILD_INTERFACE` and `INSTALL_INTERFACE` generator expressions let include directories differ between the build tree and the installed layout:

```plaintext
target_include_directories(kinematics PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
```

- `GNUInstallDirs` provides portable install paths (`lib`, `lib64`, `bin`, `include`) per platform convention.
- Set `CMAKE_INSTALL_PREFIX` (or pass `--prefix` to `cmake --install`) to choose the destination; use `DESTDIR` for staged installs when building packages.
- `CPack` can wrap the install step into `.deb`, `.rpm`, `.zip`, or `.tar.gz` artifacts.

### Cross-Compilation and Toolchain Files

A **toolchain file** describes the target system and compilers, and is supplied at the first configure.

```plaintext
# aarch64-toolchain.cmake
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)
set(CMAKE_SYSROOT      /opt/sysroots/aarch64)

set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)    # run build-machine tools (protoc, python)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)     # search target sysroot for libraries
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
```

```bash
cmake -S . -B build-arm -G Ninja \
      -DCMAKE_TOOLCHAIN_FILE=$PWD/aarch64-toolchain.cmake \
      -DCMAKE_BUILD_TYPE=Release
cmake --build build-arm
```

```plaintext
# Bare-metal Cortex-M variant (fragment)
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_C_COMPILER arm-none-eabi-gcc)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)   # compiler checks cannot link a full program
set(CMAKE_C_FLAGS_INIT "-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16")
```

**Key Points**

- The toolchain file must be specified on the **first** configure of a build directory; changing it later usually requires a fresh build directory.
- `CMAKE_CROSSCOMPILING` becomes true when `CMAKE_SYSTEM_NAME` is set manually, letting scripts skip checks that need to run target binaries (`try_run`).
- Emulators can be registered with `CMAKE_CROSSCOMPILING_EMULATOR` (for example `qemu-aarch64`) so CTest can run cross-built tests.
- Compiler triplets and sysroot layouts depend on your distribution or SDK.

### Presets

`CMakePresets.json` (CMake 3.19+; later schema versions add features) stores shared configure, build, and test settings in version control.

```plaintext
{
  "version": 6,
  "configurePresets": [
    {
      "name": "dev",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/build/dev",
      "cacheVariables": {
        "CMAKE_BUILD_TYPE": "Debug",
        "CMAKE_EXPORT_COMPILE_COMMANDS": "ON"
      }
    },
    {
      "name": "robot-arm64",
      "inherits": "dev",
      "binaryDir": "${sourceDir}/build/arm64",
      "toolchainFile": "${sourceDir}/cmake/aarch64-toolchain.cmake",
      "cacheVariables": { "CMAKE_BUILD_TYPE": "Release" }
    }
  ],
  "buildPresets": [ { "name": "dev", "configurePreset": "dev" } ],
  "testPresets":  [ { "name": "dev", "configurePreset": "dev",
                      "output": { "outputOnFailure": true } } ]
}
```

```bash
cmake --preset robot-arm64
cmake --build --preset dev
ctest --preset dev
cmake --list-presets
```

Personal overrides go in `CMakeUserPresets.json`, which is typically excluded from version control. The supported `"version"` field depends on the installed CMake release.

### Modules and Reusable CMake Code

```plaintext
list(APPEND CMAKE_MODULE_PATH ${CMAKE_CURRENT_LIST_DIR}/cmake)
include(CompilerWarnings)        # loads cmake/CompilerWarnings.cmake
include(CheckCXXSourceCompiles)

check_cxx_source_compiles("
  #include <atomic>
  int main() { std::atomic<int> a{0}; return a.is_lock_free() ? 0 : 1; }"
  HAS_LOCKFREE_INT)
```

- `include(file)` executes another CMake script in the current scope; `include(Module)` searches `CMAKE_MODULE_PATH` and CMake's bundled modules.
- Bundled modules include `CheckIncludeFile`, `CheckCXXCompilerFlag`, `GNUInstallDirs`, `CMakePackageConfigHelpers`, `FetchContent`, `GoogleTest`, and `CheckIPOSupported`.
- Custom `Find<Package>.cmake` modules should create **imported targets** rather than only exporting variables.

### Debugging and Inspecting a CMake Build

| Technique | Command |
| --- | --- |
| Show cache and options | `cmake -L -N build` or `cmake -LAH build` |
| Verbose build commands | `cmake --build build --verbose` or `VERBOSE=1 make` |
| Trace variable and command flow | `cmake --trace-expand ...` or `cmake --trace-source=CMakeLists.txt` |
| Print messages | `message(STATUS ...)`, `message(WARNING ...)`, `message(FATAL_ERROR ...)` |
| Debug `find_package` | `cmake -DCMAKE_FIND_DEBUG_MODE=ON ...` (3.17+) |
| Graph target dependencies | `cmake --graphviz=deps.dot build` |
| List targets | `cmake --build build --target help` |
| Examine compile commands | `build/compile_commands.json` |
| Interactive cache editing | `ccmake build` or `cmake-gui` |

```plaintext
message(STATUS "C++ compiler: ${CMAKE_CXX_COMPILER} (${CMAKE_CXX_COMPILER_ID} ${CMAKE_CXX_COMPILER_VERSION})")
get_target_property(inc kinematics INTERFACE_INCLUDE_DIRECTORIES)
message(STATUS "kinematics include dirs: ${inc}")
```

### CMake in ROS 2 (`ament_cmake`)

ROS 2 packages use CMake with ament macros layered on top; `colcon` orchestrates building many packages in dependency order.

```plaintext
cmake_minimum_required(VERSION 3.8)
project(my_robot_driver)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(geometry_msgs REQUIRED)

add_executable(driver_node src/driver_node.cpp)
ament_target_dependencies(driver_node rclcpp geometry_msgs)   # or target_link_libraries with imported targets

install(TARGETS driver_node DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
```

**Key Points**

- `ament_package()` must be called last; it generates the package's CMake config and index resources.
- Newer ROS 2 distributions recommend `target_link_libraries` with exported imported targets in place of `ament_target_dependencies`; check the guidance for your distribution.
- Executables must be installed to `lib/${PROJECT_NAME}` for `ros2 run` to find them.
- Build with `colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release`.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| In-source builds | Polluted source tree, hard-to-clean state | Always use `-B build` |
| Directory-wide `include_directories`/`link_libraries` | Hidden coupling, leaky flags | Use `target_*` commands |
| Wrong `PUBLIC`/`PRIVATE` choice | Missing headers for consumers or over-exposed dependencies | Match visibility to whether a dependency appears in public headers |
| Unset `CMAKE_BUILD_TYPE` (single-config) | Unoptimized binaries | Set a default or use presets |
| `file(GLOB)` without awareness | New files not detected | List sources explicitly or use `CONFIGURE_DEPENDS` |
| Editing `CMAKE_CXX_FLAGS` globally | Overrides toolchain/user flags | Use target options and `_INIT` variables in toolchain files |
| Changing toolchain in an existing build dir | Stale cache, inconsistent results | Use a new build directory |
| Stale `CMakeCache.txt` | Old paths or options persist | Delete cache or build directory when in doubt |
| Hard-coded absolute paths | Breaks on other machines/CI | Use variables, `find_package`, and presets |
| Missing `-DCMAKE_PREFIX_PATH` for non-standard installs | `find_package` failures | Set prefix path or `<Package>_DIR` |
| Unquoted variable expansion | Argument splitting bugs | Quote `"${var}"` unless a list is intended |
| Relying on `FetchContent` without pinning | Non-reproducible builds | Pin tags/hashes and cache sources |

### Best Practices Checklist

- Declare a realistic `cmake_minimum_required` version and use modern, target-based commands.
- Build out-of-source, and enable `CMAKE_EXPORT_COMPILE_COMMANDS` for tooling.
- Express dependencies with `PUBLIC`/`PRIVATE`/`INTERFACE` accurately; link to imported targets.
- Give every installable library a namespaced alias (`robot::kinematics`) and export a package config.
- Use `find_package` (config mode preferred) rather than hard-coded paths; pin dependency versions.
- Attach warnings and hardening options through `INTERFACE` targets, and enforce strictness in CI.
- Keep toolchain specifics in toolchain files and shared workflows in `CMakePresets.json`.
- Register tests with CTest, use labels to separate unit, integration, and hardware-in-the-loop tests.
- Keep flashing and other hardware-affecting actions out of the default build target.
- Prefer explicit source lists, and keep generated files in the build tree.
- Test the installed package by building a small consumer project against it in CI.
- Record compiler and CMake versions in build metadata for reproducibility.

**Conclusion**

CMake provides a portable, declarative way to describe C and C++ projects, generate native build files, and drive compilation, testing, installation, and packaging across desktops, robot computers, and microcontrollers. Its modern, target-centric model, in which each target carries its own sources, options, and dependencies and propagates usage requirements via `PUBLIC`, `PRIVATE`, and `INTERFACE`, is the key to maintainable builds. Combined with `find_package` and imported targets for dependencies, toolchain files for cross-compilation, presets for shared workflows, CTest for verification, and export/install rules for distribution, CMake underpins the build pipelines of most robotics software, including ROS 2. Command behavior, policies, and available features differ across CMake versions and generators and should be verified against the documentation for the version in use.

**Related Topics**

- CMake Presets and Multi-Configuration Workflows
- Toolchain Files and Cross-Compilation Sysroots
- Dependency Management with Conan and vcpkg
- CMake Package Config Files and Export Sets
- CTest, GoogleTest, and CI Test Reporting
- ROS 2 `ament_cmake` and colcon Workspaces
- Ninja and Compiler Caching (ccache, sccache)
- CPack and Artifact Packaging (deb, rpm, tarball)
- CMake for Embedded Targets (Zephyr, Pico SDK, STM32)
- Static Analysis Integration (clang-tidy, cppcheck) via CMake
## Build Systems and Dependency Management


### Overview

Build systems automate the transformation of source code into executable artifacts, while dependency management resolves, fetches, and versions the external libraries a project relies on. In robotics, these two concerns are tightly coupled: a robotics stack typically spans multiple languages (C++, Python, sometimes Rust), must cross-compile for embedded targets (ARM-based SBCs, microcontrollers), and depends on middleware (ROS 2), hardware drivers, and numerical libraries with strict ABI and version constraints. Getting this wrong produces "works on my machine" failures that are especially costly on physical hardware where iteration is slow.

### Core Concepts

**Build system responsibilities:**

- Dependency graph resolution — determining compilation order from source-file dependencies
- Incremental builds — recompiling only what changed
- Cross-compilation — producing binaries for a target architecture different from the host
- Configuration management — Debug/Release, sanitizers, feature flags
- Artifact packaging — producing libraries, executables, or installable packages

**Dependency management responsibilities:**

- Version resolution — satisfying version constraints across a dependency graph
- Fetching — retrieving source or binary packages from registries or version control
- Isolation — preventing conflicts between projects with differing version needs
- Reproducibility — lockfiles that pin exact resolved versions

### Build Systems in Robotics C++

#### CMake

CMake is the de facto standard build system generator for robotics C++ code, and is the build backend expected by ROS 2's `ament_cmake` and by most robotics middleware.

CMake does not compile code directly; it generates native build files (Makefiles, Ninja files, Visual Studio projects) from a declarative `CMakeLists.txt`.

```cmake
cmake_minimum_required(VERSION 3.16)
project(motion_controller LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Eigen3 REQUIRED)
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)

add_library(motion_core src/pid_controller.cpp src/trajectory.cpp)
target_include_directories(motion_core PUBLIC include)
target_link_libraries(motion_core PUBLIC Eigen3::Eigen)

add_executable(controller_node src/controller_node.cpp)
target_link_libraries(controller_node PRIVATE motion_core rclcpp::rclcpp)

install(TARGETS controller_node DESTINATION lib/${PROJECT_NAME})
```

**Key Points**

- `find_package` locates dependencies via CMake config files or `pkg-config`-style modules; robotics libraries (Eigen, PCL, OpenCV, ROS 2 packages) ship these configs
- `target_link_libraries` with `PUBLIC`/`PRIVATE`/`INTERFACE` scoping propagates include paths and compile definitions transitively — `PUBLIC` dependencies leak to consumers, `PRIVATE` do not
- CMake toolchain files (`-DCMAKE_TOOLCHAIN_FILE=...`) redirect the compiler, sysroot, and search paths for cross-compilation to embedded ARM targets

**Ninja as a backend:** CMake is frequently paired with Ninja (`cmake -G Ninja`) rather than Make, since Ninja's build graph execution is faster for large robotics monorepos with thousands of translation units.

#### Colcon (ROS 2 workspace builder)

Colcon is not a build system itself — it is a meta-build tool that orchestrates building many CMake/Python packages in a workspace, resolving inter-package dependency order.

```mermaid
flowchart LR
    A[colcon build] --> B[Parse package.xml in each package]
    B --> C[Topologically sort by dependency]
    C --> D[Invoke CMake/ament_cmake per package]
    D --> E[Invoke setup.py for Python packages]
    E --> F[install/ with merged environment hooks]
```

```bash
colcon build --symlink-install --cmake-args -DCMAKE_BUILD_TYPE=Release
source install/setup.bash
```

`--symlink-install` symlinks Python files and resource files into `install/` instead of copying, so edits to Python nodes take effect without rebuilding — a meaningful iteration-speed gain during robotics development.

### Dependency Management for C++

C++ historically lacked a standard package manager, forcing robotics teams toward system package managers or vendored dependencies. Two modern tools address this:

#### vcpkg

Microsoft-maintained; integrates directly with CMake via a toolchain file.

```bash
vcpkg install eigen3 opencv4 ceres
```

```cmake
cmake -B build -DCMAKE_TOOLCHAIN_FILE=[vcpkg_root]/scripts/buildsystems/vcpkg.cmake
```

#### Conan

A dedicated package manager with a lockfile-based dependency graph resolver, well-suited to robotics teams needing reproducible binary artifacts across CI and embedded targets.

```ini
# conanfile.txt
[requires]
eigen/3.4.0
opencv/4.8.0

[generators]
CMakeDeps
CMakeToolchain
```

```bash
conan install . --output-folder=build --build=missing
cmake --preset conan-release
```

**Key Points**

- Conan's `--build=missing` compiles from source only when a prebuilt binary for the exact compiler/ABI/settings combination is unavailable, which matters heavily when cross-compiling for ARM robotics targets where prebuilt binaries are scarce
- Both tools solve C++'s lack of ABI stability by keying cached binaries to a full "fingerprint" of compiler, standard library, and build settings

#### ROS 2's `rosdep`

`rosdep` is not a general package manager — it maps ROS package dependencies declared in `package.xml` to the host OS's native package manager (`apt` on Ubuntu, the standard ROS 2 deployment target).

```xml
<!-- package.xml -->
<depend>eigen</depend>
<depend>rclcpp</depend>
<exec_depend>python3-numpy</exec_depend>
```

```bash
rosdep install --from-paths src --ignore-src -r -y
```

`rosdep` resolves the abstract key `eigen` to the correct `apt` package name (`libeigen3-dev`) via a keys database — this indirection lets `package.xml` stay OS-agnostic.

### Build Systems and Dependency Management in Python

Python's role in robotics is prototyping, perception/ML pipelines, and high-level orchestration rather than real-time control.

#### pip and requirements files

```text
# requirements.txt
numpy==1.26.4
opencv-python==4.9.0.80
torch==2.2.0
```

Pinned versions (`==`) are standard practice in robotics ML pipelines because perception model behavior can shift subtly across library versions — an unpinned upgrade can silently degrade inference accuracy on deployed hardware.

#### Poetry

Poetry manages dependency resolution, virtual environments, and packaging together, with a lockfile guaranteeing reproducibility.

```toml
# pyproject.toml
[tool.poetry.dependencies]
python = "^3.10"
numpy = "^1.26"
opencv-python = "^4.9"

[build-system]
requires = ["poetry-core"]
build-backend = "poetry.core.masonry.api"
```

```bash
poetry install       # reads poetry.lock for exact resolution
poetry add scipy
```

**Key Points**

- Poetry's `poetry.lock` records exact resolved versions and hashes; committing it (unlike a loose `requirements.txt`) ensures every machine — dev laptop, CI runner, onboard compute — installs identical dependency trees
- [Inference] Robotics teams that mix Python tooling with ROS 2 often find Poetry's isolated virtualenv model friction-prone against `colcon`'s workspace-level Python environment, since ROS 2 expects Python packages to be importable from its own `install/` overlay rather than an isolated venv; this is a common source of integration complexity rather than a universally solved problem

### Cross-Compilation for Embedded/Robotics Targets

Robotics compute often spans a development host (x86_64 workstation) and a deployment target (ARM-based single-board computer or microcontroller), requiring cross-compilation.

```cmake
# arm-toolchain.cmake
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(CMAKE_C_COMPILER aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)
set(CMAKE_FIND_ROOT_PATH /opt/sysroots/aarch64)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
```

```bash
cmake -B build-arm -DCMAKE_TOOLCHAIN_FILE=arm-toolchain.cmake
```

The `FIND_ROOT_PATH_MODE` settings force CMake's `find_package`/`find_library` calls to search the target sysroot rather than the host filesystem, preventing accidental linking against host-architecture libraries.

**Docker-based cross-build:** A common robotics pattern uses multi-stage Docker builds with QEMU emulation (`docker buildx --platform linux/arm64`) or dedicated cross-compilation containers pre-loaded with an ARM sysroot, standardizing the toolchain across a team without every developer configuring one locally.

### Build System Comparison

| Tool | Role | Typical Robotics Use |
| --- | --- | --- |
| CMake | Build file generator | Core C++ compilation, all ROS 2 C++ packages |
| Ninja | Build executor | Fast backend for CMake, large monorepos |
| Colcon | Workspace orchestrator | Building multi-package ROS 2 workspaces |
| Bazel | Build system + dependency graph | Large-scale monorepos (e.g., some autonomous vehicle stacks) needing hermetic, reproducible builds |
| vcpkg / Conan | C++ package manager | Pulling Eigen, OpenCV, Ceres, PCL |
| rosdep | System dependency resolver | Mapping ROS deps to apt packages |
| pip / Poetry | Python package manager | ML/perception pipelines, tooling scripts |

[Inference] Bazel sees adoption primarily at larger robotics/AV organizations where build reproducibility and remote caching across thousands of targets justify its steeper configuration overhead; smaller robotics teams typically find CMake/colcon sufficient.

### Reproducibility and CI Integration

A robust robotics build pipeline typically layers these tools:

```mermaid
flowchart TD
    A[package.xml + CMakeLists.txt] --> B[rosdep install]
    B --> C[System deps via apt]
    A --> D[Conan/vcpkg install]
    D --> E[C++ library deps]
    C --> F[colcon build]
    E --> F
    F --> G[install/ overlay]
    G --> H[Docker image build]
    H --> I[Deploy to robot / CI test]
```

**Key Points**

- Pinning at every layer — OS base image digest, `apt` package versions where possible, Conan/vcpkg lockfiles, Python lockfiles — is what makes a robotics build reproducible from CI to physical hardware
- CI systems for robotics commonly build inside the exact same container image that will run on-robot, eliminating drift between the tested artifact and the deployed one

### Common Pitfalls

- **ABI mismatches:** Linking a library built with one compiler/standard-library ABI against code built with another causes crashes or corruption that manifest only at runtime, not link time, in C++
- **Diamond dependency conflicts:** Two dependencies requiring incompatible versions of a shared transitive dependency (e.g., two ROS packages requiring different Eigen versions) — Conan and vcpkg's resolvers detect this at install time; raw CMake `find_package` does not
- **Stale `install/` overlays in ROS 2:** Forgetting to re-source `install/setup.bash` after a rebuild silently runs against a stale build
- **Unpinned Python ML dependencies:** A `pip install` without version pins can quietly change model output between training and deployment environments

**Related Topics**

- ROS 2 workspace architecture and the `ament` build system in depth
- Docker/OCI containerization for reproducible robotics deployments
- Continuous integration pipelines for hardware-in-the-loop testing
- Real-time operating system (RTOS) toolchains and cross-compilation for microcontrollers (FreeRTOS, Zephyr)
- Package versioning strategies (semantic versioning) in multi-repo robotics monorepos
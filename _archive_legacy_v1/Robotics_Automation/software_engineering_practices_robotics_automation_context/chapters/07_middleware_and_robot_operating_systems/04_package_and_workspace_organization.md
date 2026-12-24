## Package and Workspace Organization


### Overview

ROS2 organizes code into **packages** (the smallest unit of build/distribution) grouped inside a **workspace** (a directory tree that overlays multiple package sources and their build/install artifacts). Understanding this layering — workspace → package → build system → overlay chaining — is foundational to avoiding dependency conflicts, stale-binary bugs, and broken `colcon` builds in any non-trivial ROS2 project.

### Workspace Directory Structure

```mermaid
flowchart TD
    WS[ros2_ws/] --> SRC[src/]
    WS --> BUILD[build/]
    WS --> INSTALL[install/]
    WS --> LOG[log/]
    SRC --> P1[package_a/]
    SRC --> P2[package_b/]
    SRC --> P3[package_c/]
    BUILD --> BP1[package_a build artifacts]
    INSTALL --> IP1[package_a/ lib, share, bin]
    INSTALL --> SETUP[setup.bash / local_setup.bash]
```

**Key Points**

- `src/` — source packages (checked into version control)
- `build/` — intermediate build artifacts, one subdirectory per package; safe to delete and rebuild
- `install/` — the final installed layout (`lib/`, `share/`, `bin/`, `include/`); this is what `source`d setup scripts point into
- `log/` — build and test logs per invocation, useful for diagnosing failed builds

None of `build/`, `install/`, or `log/` should be committed to version control; only `src/` is source-controlled.

### Package Types

ROS2 supports two package build types, distinguished by their manifest and build system:

**Ament CMake (C++)**



```
my_cpp_pkg/
├── CMakeLists.txt
├── package.xml
├── include/my_cpp_pkg/
├── src/
└── launch/
```

**Ament Python**



```
my_py_pkg/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/my_py_pkg
├── my_py_pkg/
│   ├── __init__.py
│   └── my_node.py
└── launch/
```

### The package.xml Manifest

Every package requires a `package.xml` declaring its identity, dependencies, and build type.

```xml
<?xml version="1.0"?>
<package format="3">
  <name>my_py_pkg</name>
  <version>0.1.0</version>
  <description>Example package for parameter handling</description>
  <maintainer email="luke@example.com">Luke</maintainer>
  <license>Apache-2.0</license>

  <depend>rclpy</depend>
  <depend>std_msgs</depend>
  <exec_depend>example_interfaces</exec_depend>
  <test_depend>ament_copyright</test_depend>
  <test_depend>ament_flake8</test_depend>
  <test_depend>ament_pep257</test_depend>

  <export>
    <build_type>ament_python</build_type>
  </export>
</package>
```

**Key Points**

- `<depend>` implies both build and exec dependency; use `<build_depend>`, `<exec_depend>`, or `<test_depend>` when the requirement differs by phase
- `<build_type>` in `<export>` tells `colcon` which build system (`ament_cmake` or `ament_python`) to invoke
- `format="3"` is the current schema version; older manifests may use `format="2"`, which has different tag semantics

### setup.py for Python Packages

```python
from setuptools import find_packages, setup

package_name = 'my_py_pkg'

setup(
    name=package_name,
    version='0.1.0',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages',
            ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
        ('share/' + package_name + '/launch', ['launch/my_launch.py']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='Luke',
    maintainer_email='luke@example.com',
    description='Example package for parameter handling',
    license='Apache-2.0',
    tests_require=['pytest'],
    entry_points={
        'console_scripts': [
            'my_node = my_py_pkg.my_node:main',
        ],
    },
)
```

**Key Points**

- `entry_points['console_scripts']` is what makes `ros2 run my_py_pkg my_node` resolve to `my_py_pkg/my_node.py:main`
- `data_files` must explicitly list every launch file, config file, or resource to be installed — files not listed here are invisible to the installed package even if present in `src/`

### colcon Build Workflow

```bash
# From the workspace root (ros2_ws/), not inside src/
cd ~/ros2_ws
colcon build

# Build a single package and its dependencies
colcon build --packages-select my_py_pkg
colcon build --packages-up-to my_py_pkg

# Symlink install: edits to Python files take effect without rebuilding
colcon build --symlink-install

# Source the overlay
source install/setup.bash
```

**Key Points**

- `--symlink-install` is standard practice during active development for Python packages, since it avoids a full rebuild on every source edit — C++ still requires recompilation regardless of this flag
- `--packages-select` scopes the build to named packages only; `--packages-up-to` includes their transitive dependencies, which is the safer default for incremental builds in large workspaces

### Workspace Overlaying

ROS2 supports layering multiple workspaces, where a later-sourced (**overlay**) workspace's packages take precedence over an earlier-sourced (**underlay**), typically the system-wide ROS2 install.

```mermaid
flowchart BT
    A["/opt/ros/humble (underlay)"] --> B["~/ros2_ws (overlay)"]
    B --> C["~/project_ws (overlay)"]
    style A fill:#334155,stroke:#64748b
    style B fill:#1e3a5f,stroke:#64748b
    style C fill:#1e3a5f,stroke:#64748b
```

```bash
source /opt/ros/humble/setup.bash      # underlay
source ~/ros2_ws/install/setup.bash    # overlay 1
source ~/project_ws/install/setup.bash # overlay 2 (highest precedence)
```

**Key Points**

- Sourcing order matters: each subsequent `source` call extends `AMENT_PREFIX_PATH` such that later-sourced paths are searched first for package resolution
- A package with the same name present in both an underlay and overlay resolves to the overlay's version — this is a common source of "why is my old code still running" confusion when a package exists both in `/opt/ros/<distro>` and a local workspace
- `colcon build` in an overlay workspace does not require re-sourcing the underlay first if a fresh terminal already sources it via `.bashrc`, but a stale terminal that never sourced the overlay will silently resolve to underlay packages

### Package Dependency Isolation Anti-Patterns

**Example**

A monorepo strategy — placing multiple loosely related packages (e.g., a document-management backend package alongside a robotics driver package) inside one `src/` tree — is workable for a workspace, but conflates two distinct concerns: workspace-level build parallelism versus package-level dependency isolation. Each package's `package.xml` should declare only its own direct dependencies; relying on a sibling package's transitively pulled-in dependency being present in the same workspace is fragile and breaks under `--packages-select` scoped builds. [Inference] Cross-package coupling of this kind typically surfaces as build failures once a package is built in isolation outside its original workspace context.

### rosdep for System Dependency Resolution

```bash
# From workspace root, resolves all package.xml <depend> tags to apt/pip packages
rosdep install --from-paths src --ignore-src -r -y
```

**Key Points**

- `rosdep` reads every `package.xml` in `src/` and cross-references dependency names against a distro-specific rules database (`rosdistro`) to install system packages, decoupling ROS2 dependency declarations from any single package manager
- `--ignore-src` skips dependencies that are themselves present as source packages in the workspace, avoiding an attempt to `apt install` something being built locally

### Recommended Workspace Layout for Multi-Package Projects

```plaintext
project_ws/
├── src/
│   ├── project_bringup/      # launch files, top-level configuration
│   ├── project_msgs/         # custom .msg/.srv/.action definitions
│   ├── project_description/  # URDF/xacro, meshes
│   ├── project_control/      # controllers, hardware interfaces
│   └── project_perception/   # sensor processing nodes
```

**Key Points**

- Separating interface definitions (`project_msgs`) into their own package is standard practice, since interface packages typically have far fewer dependencies than the nodes consuming them, which speeds up builds and avoids circular dependency issues between a message package and its consumers
- A dedicated `_bringup` package centralizing launch files keeps deployment configuration decoupled from individual node implementation packages

---

**Related Topics**

- Custom interface packages (`.msg`, `.srv`, `.action`) and the `rosidl` generation pipeline
- ROS2 launch system architecture (Python launch files, `IncludeLaunchDescription`, launch arguments)
- Composable nodes and component containers for intra-process package composition
- Continuous integration for `colcon` workspaces (`colcon test`, `ament_lint`)
- Cross-compilation and Docker-based workspace builds for embedded targets
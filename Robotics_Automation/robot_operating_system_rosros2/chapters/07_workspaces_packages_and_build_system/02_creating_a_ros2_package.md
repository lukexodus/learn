## Creating a ROS2 Package

### Overview

A ROS2 package is the fundamental unit of software organization in ROS2 — a directory containing code, configuration, and metadata that the build system (`colcon`) and dependency system (`rosdep`, `ament`) understand as a single buildable, installable, and shareable unit. Every node, library, message definition, or launch file lives inside a package.

Packages exist within a **workspace** (typically `~/ros2_ws/src/`), and each package must declare a unique name across the ROS2 index it participates in.

### Package Types

ROS2 supports two primary build types, distinguished by their manifest and build system:

| Type | Build System | Manifest `<build_type>` | Typical Use |
| --- | --- | --- | --- |
| CMake (C++) | `ament_cmake` | `ament_cmake` | C++ nodes, mixed C++/Python, message packages |
| Python | `ament_python` | `ament_python` | Pure Python nodes and libraries |

There is also `ament_cmake_python`, used when a CMake package needs to install Python modules alongside C++ artifacts.

### Creating a Package with `ros2 pkg create`

The `ros2 pkg create` CLI tool scaffolds a compliant package structure automatically.

**Python package:**

```bash
cd ~/ros2_ws/src
ros2 pkg create --build-type ament_python --node-name my_node my_package
```

**C++ package:**

```bash
cd ~/ros2_ws/src
ros2 pkg create --build-type ament_cmake --node-name my_node my_package
```

Key flags:

- `--build-type` — selects `ament_python` or `ament_cmake`
- `--node-name` — generates a boilerplate executable node with that name
- `--dependencies` — pre-populates dependency entries in the manifest, e.g. `--dependencies rclpy std_msgs`
- `--license` — sets the license field (e.g. `Apache-2.0`)
- `--maintainer-name` / `--maintainer-email` — populates maintainer metadata

### Resulting Directory Structure

**Python package:**



```
my_package/
├── package.xml
├── setup.py
├── setup.cfg
├── resource/
│   └── my_package
├── my_package/
│   ├── __init__.py
│   └── my_node.py
└── test/
    ├── test_copyright.py
    ├── test_flake8.py
    └── test_pep257.py
```

**C++ package:**



```
my_package/
├── package.xml
├── CMakeLists.txt
├── include/
│   └── my_package/
├── src/
│   └── my_node.cpp
└── test/
```

### The `package.xml` Manifest

Every package requires a `package.xml` following the `package_format3` schema. This file declares metadata and dependencies consumed by `rosdep` and `ament`.

```xml
<?xml version="1.0"?>
<?xml-stylesheet type="text/xsl" href="http://download.ros.org/schema/package_format3.xsd"?>
<package format="3">
  <name>my_package</name>
  <version>0.0.1</version>
  <description>Package description</description>
  <maintainer email="dev@example.com">KiiroNi</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <depend>rclcpp</depend>
  <depend>std_msgs</depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

**Dependency tag semantics:**

- `<depend>` — shorthand for build + export + exec dependency combined
- `<build_depend>` — needed only at compile time
- `<exec_depend>` — needed only at runtime
- `<build_export_depend>` — needed by downstream packages that build against this one
- `<test_depend>` — needed only for testing
- `<buildtool_depend>` — the build tool itself (`ament_cmake` or `ament_python`)

### Python Package: `setup.py`

```python
from setuptools import find_packages, setup

package_name = 'my_package'

setup(
    name=package_name,
    version='0.0.1',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages',
            ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='KiiroNi',
    maintainer_email='dev@example.com',
    description='Package description',
    license='Apache-2.0',
    tests_require=['pytest'],
    entry_points={
        'console_scripts': [
            'my_node = my_package.my_node:main',
        ],
    },
)
```

The `entry_points['console_scripts']` list is what makes `ros2 run my_package my_node` resolve to the `main()` function inside `my_package/my_node.py`. Without this entry, the executable will not be discoverable even if the file exists.

### C++ Package: `CMakeLists.txt`

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_package)

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_executable(my_node src/my_node.cpp)
ament_target_dependencies(my_node rclcpp std_msgs)

install(TARGETS
  my_node
  DESTINATION lib/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
```

`ament_package()` must be the final call — it registers the package with the `ament` index and generates the environment hooks needed for `source install/setup.bash` to expose it.

### Building the Package

From the workspace root (not inside `src/`):

```bash
cd ~/ros2_ws
colcon build --packages-select my_package
```

Common flags:

- `--symlink-install` — symlinks Python files instead of copying, so edits are picked up without rebuilding (Python packages only)
- `--packages-select` — restrict build to specific packages
- `--packages-up-to` — build a package and its dependency chain
- `--event-handlers console_direct+` — stream build output live

After building, source the overlay:

```bash
source install/setup.bash
```

### Naming Constraints

Package names must:

- Contain only lowercase alphanumeric characters and underscores
- Not start with a digit
- Not collide with an existing package name in the workspace or installed distribution

Violating these constraints causes `ament_index` registration failures or ambiguous resolution when multiple packages share a name across overlaid workspaces.

### Package Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;rx:6;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:13px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Package Structure (svg_diagram)</text>
<rect x="10" y="35" width="600" height="30" class="box" />
<text x="20" y="55" class="txt">my_package/ (package root)</text>
<rect x="40" y="75" width="260" height="30" class="box" />
<text x="50" y="95" class="txt">package.xml (manifest)</text>
<rect x="320" y="75" width="260" height="30" class="box" />
<text x="330" y="95" class="txt">setup.py / CMakeLists.txt</text>
<rect x="40" y="115" width="260" height="30" class="box" />
<text x="50" y="135" class="txt">my_package/ (source modules)</text>
<rect x="320" y="115" width="260" height="30" class="box" />
<text x="330" y="135" class="txt">src/ , include/ (C++ only)</text>
<rect x="40" y="155" width="260" height="30" class="box" />
<text x="50" y="175" class="txt">resource/my_package (marker)</text>
<rect x="320" y="155" width="260" height="30" class="box" />
<text x="330" y="175" class="txt">test/ (linting + unit tests)</text>
<rect x="180" y="200" width="280" height="30" class="box" />
<text x="190" y="220" class="txt">colcon build --packages-select</text>
<line x1="170" y1="105" x2="180" y2="200" stroke="#38bdf8" stroke-width="1" />
<line x1="450" y1="105" x2="320" y2="200" stroke="#38bdf8" stroke-width="1" />
</svg>

### Build and Discovery Flow

```mermaid
flowchart TD
    A[ros2 pkg create] --> B[package.xml + setup.py/CMakeLists.txt]
    B --> C[colcon build]
    C --> D[install/ directory generated]
    D --> E[source install/setup.bash]
    E --> F[ament_index registers package]
    F --> G[ros2 run my_package my_node]
    F --> H[ros2 pkg list / ros2 pkg prefix]
```

### Common Pitfalls

- Forgetting to add the `resource/<package_name>` marker file in Python packages, which breaks `ament_index` discovery even if `setup.py` is otherwise correct
- Omitting `ament_target_dependencies()` in CMake, causing linker errors despite `find_package()` succeeding
- Building from inside `src/` instead of the workspace root, which produces a malformed `build/`/`install/` layout
- Mismatched package name between the directory, `package.xml`'s `<name>`, and `setup.py`'s `package_name` variable, which causes silent resolution failures

[Inference] Exact linter behavior (`ament_lint_auto` rule sets) can vary slightly between ROS2 distributions (e.g., Humble vs. Jazzy), so generated `test/` boilerplate should be re-checked against the target distribution's linting package versions.

**Related Topics**

- Workspace Overlays and Underlays
- `colcon` Build Arguments and Parallelism
- Writing Custom Message and Service Definitions
- `ament_cmake` vs `ament_cmake_python` Hybrid Packages
- Package Dependency Management with `rosdep`
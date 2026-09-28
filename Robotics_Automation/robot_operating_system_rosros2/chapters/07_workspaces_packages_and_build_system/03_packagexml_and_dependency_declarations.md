## package.xml and Dependency Declarations

### Overview

`package.xml` is the canonical metadata manifest required in every ROS2 package. It is consumed by three distinct tools for three distinct purposes: `ament_index` for package discovery, `rosdep` for system dependency resolution, and `colcon` for build-order (topological) sequencing across a workspace. A malformed or incomplete `package.xml` will not necessarily break compilation of an individual package, but it will break workspace-wide dependency resolution and installation on other machines.

### Schema and Format Version

Current ROS2 packages use `format="3"` of the package schema, declared via the XML root element and optionally validated against an XSD:

```xml
<?xml version="1.0"?>
<?xml-stylesheet type="text/xsl" href="http://download.ros.org/schema/package_format3.xsd"?>
<package format="3">
  ...
</package>
```

Format 3 (over format 1/2) added support for conditional dependencies and the `<member_of_group>` tag. `colcon` and `rosdep` both parse whichever format is declared, but format 3 is the current default emitted by `ros2 pkg create` and is recommended for all new packages.

### Required Elements

Every valid manifest must contain:

```xml
<name>my_package</name>
<version>0.0.1</version>
<description>One-line description of the package</description>
<maintainer email="dev@example.com">KiiroNi</maintainer>
<license>Apache-2.0</license>
```

- `<name>` must exactly match the package's directory name and (for Python) the `package_name` variable in `setup.py`. Mismatches cause silent `ament_index` resolution failures.
- `<version>` follows semantic versioning (`MAJOR.MINOR.PATCH`).
- `<license>` accepts SPDX identifiers (`Apache-2.0`, `MIT`, `BSD-3-Clause`) or free text for proprietary/unlicensed code.
- Multiple `<maintainer>` tags are permitted; at least one is required.

### Dependency Tag Types

The dependency declarations are the manifest's primary functional role — they tell `rosdep` what to install and `colcon` in what order to build packages.

| Tag | Scope | When It Applies |
| --- | --- | --- |
| `<depend>` | build + build_export + exec | Default; used when a dependency is needed at compile time, propagates to downstream consumers, and is needed at runtime |
| `<build_depend>` | build only | Compile-time only, e.g. a header-only library not needed at runtime |
| `<build_export_depend>` | downstream build only | Needed by consumers of this package's exported headers/interfaces, but not by this package's own build |
| `<exec_depend>` | runtime only | Needed only when running the built node, e.g. a Python package invoked via subprocess |
| `<test_depend>` | test only | Needed only during `colcon test`, e.g. `ament_lint_auto`, `pytest` |
| `<buildtool_depend>` | build tool | The build system itself: `ament_cmake` or `ament_python` |
| `<doc_depend>` | documentation | Needed only for generating docs (e.g. Sphinx, Doxygen) |

`<depend>` is shorthand — the underlying tooling expands it into all three of build, build_export, and exec at parse time. Using `<depend>` everywhere is common in simple packages, but large or performance-sensitive packages narrow scope deliberately to avoid pulling unnecessary dependencies into downstream consumers' build graphs.

### Example: Mixed Dependency Declaration

```xml
<buildtool_depend>ament_cmake</buildtool_depend>

<depend>rclcpp</depend>
<depend>std_msgs</depend>
<depend>sensor_msgs</depend>

<build_depend>eigen</build_depend>

<exec_depend>python3-yaml</exec_depend>

<test_depend>ament_lint_auto</test_depend>
<test_depend>ament_lint_common</test_depend>
<test_depend>ament_cmake_gtest</test_depend>

<export>
  <build_type>ament_cmake</build_type>
</export>
```

### Conditional Dependencies (Format 3)

Format 3 permits `condition` attributes evaluated against environment variables, enabling OS- or ROS-distro-specific dependencies:

```xml
<exec_depend condition="$ROS_DISTRO == humble">some-humble-only-pkg</exec_depend>
<exec_depend condition="$ROS_PYTHON_VERSION == 3">python3-numpy</exec_depend>
```

This is primarily used by packages that must support multiple ROS2 distributions or platforms from a single manifest.

### The `<export>` Block

The `<export>` element carries build-system-specific metadata not covered by the standard tags. Its most critical child is `<build_type>`:

```xml
<export>
  <build_type>ament_python</build_type>
</export>
```

`ament` reads this to decide whether to invoke the CMake or Python build path for the package. Omitting it or mismatching it against the actual `buildtool_depend` produces build failures that are often misdiagnosed as CMake or setuptools bugs rather than manifest errors.

### rosdep Integration

`rosdep` cross-references every `<depend>`, `<build_depend>`, and `<exec_depend>` key against its dependency database (`rosdistro` YAML index files) to resolve ROS package names into system package manager names (`apt`, `pip`, `brew`, etc.):

```bash
rosdep install --from-paths src --ignore-src -r -y
```

This command recursively scans every `package.xml` under `src/`, resolves each dependency key, and installs the appropriate system packages. A dependency key not found in any `rosdep` source list (e.g., a private/internal package) triggers a `Cannot locate rosdep definition` error — resolved either by adding a local `rosdep` YAML source or by ensuring the dependency is itself a buildable package within the same workspace, in which case `--ignore-src` correctly skips it since it will be built from source rather than installed as a system package.

### Dependency Resolution and Build Ordering

`colcon` parses the dependency graph across all `package.xml` files in a workspace to perform topological sorting before building:

```mermaid
flowchart LR
    A[colcon build invoked] --> B[Scan all package.xml in src/]
    B --> C[Build dependency graph from depend tags]
    C --> D[Topologically sort packages]
    D --> E[Build packages in dependency order]
    E --> F[Skip/parallelize independent branches]
```

A circular dependency between two packages' `<depend>` declarations will cause `colcon` to fail the build with a cycle-detection error rather than attempting to guess an order.

### Manifest Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">package.xml Consumers (svg_diagram)</text>
<rect x="220" y="35" width="200" height="35" class="box" />
<text x="235" y="58" class="txt">package.xml</text>
<rect x="20" y="110" width="180" height="40" class="box" />
<text x="30" y="130" class="txt">ament_index</text>
<text x="30" y="145" class="txt">(package discovery)</text>
<rect x="230" y="110" width="180" height="40" class="box" />
<text x="245" y="130" class="txt">rosdep</text>
<text x="245" y="145" class="txt">(system deps → apt/pip)</text>
<rect x="440" y="110" width="180" height="40" class="box" />
<text x="450" y="130" class="txt">colcon</text>
<text x="450" y="145" class="txt">(build order graph)</text>
<line x1="300" y1="70" x2="110" y2="110" stroke="#38bdf8" />
<line x1="300" y1="70" x2="320" y2="110" stroke="#38bdf8" />
<line x1="300" y1="70" x2="530" y2="110" stroke="#38bdf8" />
<rect x="20" y="190" width="180" height="35" class="box" />
<text x="30" y="212" class="txt">ros2 pkg list</text>
<rect x="230" y="190" width="180" height="35" class="box" />
<text x="245" y="212" class="txt">apt-get install ...</text>
<rect x="440" y="190" width="180" height="35" class="box" />
<text x="450" y="212" class="txt">Topologically ordered build</text>
<line x1="110" y1="150" x2="110" y2="190" stroke="#38bdf8" />
<line x1="320" y1="150" x2="320" y2="190" stroke="#38bdf8" />
<line x1="530" y1="150" x2="530" y2="190" stroke="#38bdf8" />
</svg>

### Common Pitfalls

- Using `<depend>` when `<build_depend>` or `<exec_depend>` would be more accurate, unnecessarily widening downstream build requirements
- Forgetting `<test_depend>` entries for linters, causing `colcon test` failures that look like missing tools rather than missing manifest declarations
- `<name>` not matching the actual package directory or `setup.py` name, causing `ament_index` to register the package under a name nothing else references
- Missing `<build_type>` in `<export>`, causing `ament` to guess or fail on the wrong build path
- Declaring a dependency key that has no corresponding `rosdep` rule and is not itself a workspace package, producing unresolved `rosdep install` errors

[Inference] The exact set of dependency keys resolvable by `rosdep` depends on the installed `rosdistro` index snapshot, so a key that resolves on one machine or ROS distribution may fail to resolve on another without an updated or supplemented `rosdep` source list.

**Related Topics**

- `rosdep` Custom Rule Files and Local Overrides
- Workspace Overlays and Underlays
- `colcon` Dependency Graph Visualization (`colcon graph`)
- Format 2 vs Format 3 Manifest Differences
- Cross-Distribution Package Compatibility (Humble/Iron/Jazzy)
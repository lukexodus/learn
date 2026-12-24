## Gazebo for ROS Native Simulation


### Conceptual Overview

Gazebo is the long-standing, ROS-ecosystem-native simulation platform, distinguished from newer GPU-parallel learning-focused simulators (Isaac Sim, MJX, Genesis) by its tight, historically co-evolved integration with ROS/ROS 2 rather than by raw parallel throughput. Where Isaac Lab and MJX are primarily optimized for massively parallel policy training, Gazebo's core value proposition is being the default, "batteries-included" simulator that speaks ROS 2's native communication primitives directly, making it the conventional first choice for single-robot or modest-scale system-level testing, sensor simulation, and integration work within a ROS 2 stack.

### Naming and Versioning History

Gazebo's naming has changed significantly over its lifetime, which is important context for interpreting documentation and compatibility tables, since older "Gazebo Classic" and the renamed "Ignition"/current "Gazebo" line are distinct codebases with different architectures. The project underwent a rename from "Ignition" to "Gazebo" for its modern codebase, and details about this renaming process are documented separately by the project. Version code names in current use include Fortress, Garden, Harmonic, and Ionic, each corresponding to a specific ROS 2 distribution compatibility window.

### ROS 2 / Gazebo Version Compatibility

Because Gazebo and ROS 2 are versioned and released independently, compatibility between specific ROS 2 distributions and specific Gazebo versions is an explicit, actively maintained mapping rather than a fixed 1:1 relationship:

| ROS 2 Distro | Gazebo Version | Distribution Channel |
| --- | --- | --- |
| Humble | Fortress | packages.ros.org |
| Humble | Harmonic | Gazebo packages (separate channel) |
| Jazzy | Harmonic | packages.ros.org |
| Kilted | Ionic | packages.ros.org |
| Rolling | Harmonic / Ionic / Jetty | Mixed; varies by branch, some source-only |

This table reflects that a given ROS 2 distribution is not locked to exactly one Gazebo version — for example, Humble can pair with either Fortress or Harmonic depending on which packages are installed — and that newer ROS 2 distributions increasingly default to newer Gazebo versions (Harmonic, then Ionic) as the ecosystem migrates forward.

### The ros_gz Integration Layer

Integration between ROS 2 and Gazebo is provided by the `ros_gz` repository, which is described as holding packages that provide integration between ROS and Gazebo. It includes several distinct sub-packages, each responsible for a specific integration concern:

- **`ros_gz`**: Metapackage which provides all the other packages.
- **`ros_gz_bridge`**: Bidirectional transport bridge between Gazebo Transport and ROS — this is the core mechanism translating Gazebo's internal pub/sub messaging into ROS 2 topics and vice versa.
- **`ros_gz_image`**: Unidirectional transport bridge specifically for images from Gazebo Transport to ROS, using `image_transport`.
- **`ros_gz_sim`**: Convenient launch files and executables for using Gazebo Sim with ROS.
- **`ros_gz_sim_demos`**: Demos using the ROS-Gazebo integration.
- **`ros_gz_point_cloud`**: Plugins for publishing point clouds to ROS from Gazebo Sim simulations.

A naming-history detail worth noting for anyone reading older documentation or code: `ros_ign` prefixed packages are shim packages that redirect to their `ros_gz` counterpart, and under most circumstances the `ros_gz` counterpart is what should actually be used going forward.

### Integration Architecture

```mermaid
flowchart TB
    subgraph ROS2["ROS 2 Stack"]
        A[Nodes: Nav2, MoveIt, custom application code]
        B[Standard ROS 2 topics/services/actions]
    end

    subgraph Bridge["ros_gz Integration Layer"]
        C[ros_gz_bridge: bidirectional topic translation]
        D[ros_gz_image: unidirectional image transport]
        E[ros_gz_point_cloud: point cloud publishing]
        F[ros_gz_sim: launch files and executables]
    end

    subgraph Gazebo["Gazebo Sim - gz-sim"]
        G[Physics engine: rigid-body + contact solver]
        H[Sensor plugins: camera, LiDAR, IMU, contact sensors]
        I[gz-sim system plugins: e.g. gz-sim-*-system]
        J[Gazebo Transport: internal pub/sub messaging]
    end

    subgraph Control["ros2_control Integration"]
        K[gz_ros2_control: GazeboSimSystem plugin]
        L[ros2_control controller_manager]
    end

    A <--> B
    B <--> C
    B <--> D
    B <--> E
    C <--> J
    D <--> J
    E <--> J
    J <--> G
    J <--> H
    I --> J
    K <--> J
    K --> L
    L --> A
```

### ros2_control Integration via gz_ros2_control

For robots whose control architecture is built on `ros2_control` (as introduced under URDF and robot description formats' `<ros2_control>` extension tags), Gazebo integration is provided by a dedicated package rather than the general-purpose `ros_gz_bridge`:

`gz_ros2_control` is a ROS 2 package for integrating the `ros2_control` controller architecture with the Gazebo simulator. This package provides a Gazebo-Sim system plugin which instantiates a `ros2_control` controller manager and connects it to a Gazebo model — meaning the same controllers written against `ros2_control`'s hardware interface abstraction can run unmodified against either simulated (Gazebo) or real hardware, with the plugin handling the simulation-specific binding.

This package's naming has also evolved alongside the broader Ignition-to-Gazebo rename: the plugin is named `ign_ros2_control`/`IgnitionSystem` on older Fortress-era distributions and `gz_ros2_control`/`GazeboSimSystem` on newer Harmonic-era distributions — a distinction that matters directly for URDF/XACRO authoring, since XACRO properties keyed on the `ROS_DISTRO` environment variable are a documented pattern for selecting the correct plugin name so that the same robot model definition can serve both an older Humble/Fortress demo and a newer Jazzy/Harmonic one without maintaining two separate model files.

### Compatibility Matrix for gz_ros2_control

| ROS 2 Version | Gazebo Version | Plugin/Package Naming |
| --- | --- | --- |
| Humble | Fortress | `ign_ros2_control` / `IgnitionSystem` |
| Humble | Harmonic | `gz_ros2_control` / `GazeboSimSystem` (build from source) |
| Jazzy | Harmonic | `gz_ros2_control` / `GazeboSimSystem` |
| Kilted | Ionic | `gz_ros2_control` / `GazeboSimSystem` |
| Rolling | (tracks latest) | `gz_ros2_control` / `GazeboSimSystem` |

### Building a Custom Simulation Model or Plugin: Practical Considerations

Real-world Gazebo integration work frequently involves porting or maintaining custom simulation plugins (e.g., sensor models, power system simulation, custom actuator dynamics) across Gazebo version boundaries, since the underlying API surface changes between major versions (Ignition Fortress vs. Gazebo Harmonic). Concretely documented aspects of this migration include:

- **Namespace changes**: Older Ignition-era plugins reference `ignition::gazebo`-style namespaces, while Harmonic-era plugins target `gz::sim`, `gz::rendering`, and `gz::sensors` namespaces, along with `gz/` header paths rather than the older `ignition/` paths.
- **Registration macro changes**: Plugin registration uses `GZ_ADD_PLUGIN` macros and `gz`-prefixed console macros in the Harmonic-era API, differing from the equivalent Fortress-era macros.
- **Message include changes**: Because newer Gazebo message library versions no longer provide message types transitively through a single umbrella include, each message type used by a plugin requires its own explicit include statement.
- **Dual-targeting a single codebase**: It is possible to maintain one set of plugin sources that builds against both an older (Fortress/Humble) and newer (Harmonic/Jazzy) target by using compatibility headers that map newer macro/namespace names onto their older equivalents when the newer ones are absent, combined with build-system logic (in `CMakeLists.txt`/`package.xml`) that selects the correct system packages per distribution.

**[Inference]** This pattern of maintaining dual-targeting compatibility shims (rather than simply dropping support for older distributions) suggests that in practice, robotics projects with existing Humble/Fortress-based deployments often cannot migrate wholesale to Harmonic/Jazzy on a fixed timeline, making backward-compatible plugin authoring a recurring practical concern rather than a one-time migration task.

### Typical Integration Workflow

1. Confirm the target ROS 2 distribution's supported Gazebo version(s) from the current compatibility matrix, since a distribution may support more than one Gazebo version through different package channels.
2. Author or adapt the robot's URDF/XACRO description, including `<gazebo>` extension tags for sensor plugins and physics properties, and `<ros2_control>` tags for controller hardware interface bindings (as covered under URDF and robot description formats).
3. Install the matching `ros_gz` packages for the target ROS 2/Gazebo pairing, and `gz_ros2_control` if using the `ros2_control` framework.
4. Use `ros_gz_sim`'s launch files and executables to spawn the robot model into a running Gazebo world from a ROS 2 launch file, following the composable launch patterns described under package structure and launch systems.
5. Configure `ros_gz_bridge` topic mappings for any additional sensor or actuator topics not already covered by dedicated packages (`ros_gz_image`, `ros_gz_point_cloud`).
6. For any custom simulation plugin, target the namespace, header path, and registration macro conventions matching the specific Gazebo version in use, using compatibility shims if multi-version support is required.

### Common Pitfalls

1. **Version mismatch between installed ROS 2 packages and Gazebo binaries**: Since some ROS 2/Gazebo pairings are only available from source rather than as prebuilt binaries, assuming a binary package exists for every combination in the compatibility matrix can lead to failed installations; the matrix should be checked for the specific "binaries hosted at" column before assuming apt-installability.
2. **Stale or missing launch files after an upgrade**: Package layouts and included launch files can change between Gazebo releases tied to a given ROS 2 distribution, so a tutorial written against one Gazebo version's `ros_gz_sim` launch files may not have identical files present in a different version's installed package share directory.
3. **Confusing `ros_ign` and `ros_gz` packages**: Because `ros_ign` packages are compatibility shims rather than the primary maintained packages, defaulting to `ros_gz` packages directly (rather than the older `ros_ign` names) avoids relying on a redirect layer that may eventually be deprecated.
4. **Hardcoding plugin/package names across distributions**: As shown in the `ign_ros2_control` vs. `gz_ros2_control` naming difference, hardcoding one distribution's plugin name in a shared model file breaks portability; XACRO conditionals keyed on `ROS_DISTRO` are the documented pattern for handling this.

**Related Topics / Next Steps:**

- URDF and robot description formats (Gazebo-specific `<gazebo>` and `<ros2_control>` extension tags)
- Package structure and launch systems (ros_gz_sim launch file composition patterns)
- Physics engine fundamentals and contact solvers (Gazebo's underlying rigid-body/contact solver)
- ros2_control framework and hardware interface abstraction
- Sensor plugin simulation: camera, LiDAR, IMU, and contact sensor modeling in Gazebo
- Sim-to-real transfer considerations specific to Gazebo's physics fidelity
- Cross-version plugin migration strategies (Ignition/Fortress to Gazebo/Harmonic)
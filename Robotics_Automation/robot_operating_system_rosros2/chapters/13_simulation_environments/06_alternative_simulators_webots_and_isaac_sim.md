## Alternative Simulators Webots and Isaac Sim


### Overview

While Gazebo Sim is the historically default ROS2 simulator, two other simulators are widely used in production robotics workflows: **Webots**, a self-contained physics/robotics simulator with a mature ROS2 driver package, and **NVIDIA Isaac Sim**, a GPU-accelerated simulator built on the Omniverse platform emphasizing photorealistic rendering and synthetic data generation for perception/learning pipelines. Both take fundamentally different architectural approaches from Gazebo Sim's ECS model and from each other.

### Webots Architecture

Webots is a standalone simulator (not itself built on ROS) with its own physics engine, scene description format (`.wbt` worlds, `.proto` reusable object definitions), and a **controller** process model: each simulated robot runs a separate controller process that communicates with the Webots simulation engine over an internal IPC protocol.

```mermaid
flowchart TD
    subgraph WebotsEngine["Webots Simulation Engine"]
        Physics[Physics + Rendering]
        World[".wbt World / .proto Objects"]
    end
    subgraph Controllers["Controller Processes"]
        C1[Robot Controller Process]
    end
    subgraph ROS2Integration["webots_ros2_driver"]
        Node[WebotsNode]
        Plugins[Ros2Camera, Ros2Lidar, Ros2IMU, etc.]
    end
    Physics <-->|IPC protocol| C1
    C1 -->|driver plugin loaded into controller| Node
    Node -->|standard rclcpp publishers| ROS2Topics["ROS2 Topics"]
    Plugins --> Node
```

**ROS2 integration** is provided by the `webots_ros2_driver` package, which automatically creates a ROS2 interface out of a Webots robot model, allows the interface to be configured directly in URDF files, and allows the interface to be extended using the `pluginlib` plugin mechanism. Rather than a separate bridge process translating between two independent message systems (as with `ros_gz_bridge`), the driver plugin loads directly inside the robot's controller process and publishes standard ROS2 messages via `rclcpp` from within that process.

**Key Points**

- Because URDF directly configures the ROS2 interface (topic names, sensor plugin bindings), most `webots_ros2` projects work from URDF as the single robot description source rather than requiring a separate SDF-equivalent authoring step.
- Built-in sensor plugin classes (`Ros2Camera`, `Ros2Lidar`, `Ros2IMU`, `Ros2GPS`, `Ros2DistanceSensor`, `Ros2RangeFinder`, `Ros2RGBD`, and others) map Webots' native device API directly to corresponding ROS2 message types, without an intermediate transport-translation layer.
- A `Ros2Supervisor` node exposes simulation-control capabilities (resetting, spawning) as ROS2 services, playing a role loosely analogous to Gazebo Sim's User Commands system.

**Launching a Webots + ROS2 controller (conceptual pattern):**

```python
from launch import LaunchDescription
from webots_ros2_driver.webots_launcher import WebotsLauncher
from webots_ros2_driver.webots_controller import WebotsController

def generate_launch_description():
    webots = WebotsLauncher(world='my_world.wbt')

    driver = WebotsController(
        robot_name='my_robot',
        parameters=[{'robot_description': 'path/to/robot.urdf'}]
    )

    return LaunchDescription([webots, driver])
```

**`ros2_control` integration**: the `webots_ros2_control` package provides a `ros2_control` hardware-interface plugin for Webots, allowing standard `ros2_control` controllers (joint trajectory controllers, diff-drive controllers) to command a simulated Webots robot exactly as they would command real hardware, which is the same architectural pattern used by `gz_ros2_control` for Gazebo Sim.

### Isaac Sim Architecture

Isaac Sim is built on NVIDIA's **Omniverse** platform, using **USD (Universal Scene Description)** as its native scene format rather than SDF or a Webots-style proprietary format, and relies on **OmniGraph**, a node-graph visual scripting system, to wire simulation data to external interfaces including ROS2.

```mermaid
flowchart TD
    subgraph Omniverse["Isaac Sim / Omniverse"]
        USD["USD Scene (Stage)"]
        OG[OmniGraph Nodes]
        RTX[RTX Renderer / PhysX]
    end
    subgraph Bridge["ROS 2 Bridge Extension"]
        BridgeExt[omni.isaac.ros2_bridge]
    end
    subgraph ROS2["ROS 2 Graph"]
        Topics[ROS 2 Topics/Services]
    end
    USD --> RTX
    RTX --> OG
    OG -->|ROS2 OmniGraph nodes| BridgeExt
    BridgeExt <--> Topics
```

Isaac Sim connects to ROS2 through a **ROS 2 Bridge Extension**, and this workflow — importing assets, setting up and interacting with the scene — can be performed either in the GUI or in headless mode with Python scripting. After importing a robot and adding sensors, developers use Python scripting or ROS2 OmniGraph Nodes provided with the Bridge Extension to connect the simulation scene and robot to ROS2.

**Robot description**: Isaac Sim uses a **URDF importer** to bring in robot models, where URDF is described as the XML file format commonly used in ROS2 and the robotics community to represent a robot's links, joints, visual and collision meshes, and materials in hierarchical structure; custom Isaac Sim-specific tags for sensors can optionally be added directly to the URDF.

**Key Points**

- Only one ROS or ROS2 bridge extension can be enabled at a time in a given Isaac Sim session — enabling ROS2 Humble after previously running ROS2 with a different distribution requires fully shutting down and restarting Isaac Sim, not just toggling the extension.
- Isaac Sim ships an internal, minimal set of ROS2 libraries that can enable the ROS2 Bridge even without a system-level ROS2 installation, which is particularly useful in containerized workflows where simulation and robot software run in separate containers and the Isaac Sim container interacts with ROS2 software running in another container once the bridge is enabled.
- Do not source a ROS2 environment in the same terminal that launches Isaac Sim, standalone Python scripts, or Isaac Cortex — doing so can cause startup errors from conflicting symbols between the sourced ROS2 installation and Isaac Sim's internal ROS2 libraries.

**Enabling the internal ROS2 bridge (representative invocation):**

```bash
export ROS_DOMAIN_ID=0
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
source ~/IsaacSim-ros_workspaces/humble_ws/install/local_setup.bash
./isaac-sim.sh --ros-bridge=ros2
```

`[Unverified]` Exact launch flags, supported ROS2 distributions, and the internal-vs-system-ROS2 configuration options vary across Isaac Sim releases; current setup steps should be checked against NVIDIA's own release-specific documentation rather than assumed stable across versions.

### Comparison Across the Three Simulators

| Aspect | Gazebo Sim | Webots | Isaac Sim |
| --- | --- | --- | --- |
| Native scene format | SDFormat | `.wbt` / `.proto` | USD |
| Core architecture | Entity-Component-System | Per-robot controller processes | USD stage + OmniGraph node graph |
| ROS2 integration mechanism | Separate `ros_gz_bridge` process (Gazebo Transport ↔ ROS2) | In-process `webots_ros2_driver` plugin (direct `rclcpp`) | ROS2 Bridge Extension + OmniGraph ROS2 nodes |
| Robot description | SDF (URDF convertible) | URDF (configures the ROS2 interface directly) | URDF (imported into USD via importer) |
| Primary strength | Open-source, tight ROS2 ecosystem alignment, ECS extensibility | Simplicity, mature cross-platform controller model, education use | Photorealistic rendering, GPU-accelerated physics, synthetic data / perception training |
| `ros2_control` support | `gz_ros2_control` | `webots_ros2_control` | Supported via Isaac Sim's own ROS2/OmniGraph pathway |

**Key Points**

- The three simulators differ most fundamentally in how ROS2 messages actually get produced: Gazebo Sim's bridge process is fully decoupled from the simulator internals, Webots' driver plugin runs `rclcpp` directly inside the robot's own controller process, and Isaac Sim's OmniGraph approach exposes ROS2 connectivity as visually composable graph nodes rather than either a separate bridge or an in-process client library call.
- `[Inference]` Isaac Sim's USD/OmniGraph/RTX-centric design generally makes it a stronger fit for projects prioritizing photorealistic synthetic data generation or GPU-parallelized reinforcement learning at scale, while Gazebo Sim and Webots are typically favored for classical robotics development, education, and open-source-first ROS2 workflows, though the appropriate choice ultimately depends on project-specific rendering, physics fidelity, and licensing requirements.

**Related Topics**

- Modern Gazebo Sim Architecture
- SDF World and Model Format
- ros_gz Bridge for ROS2 Integration
- URDF and Xacro for Robot Description
- `ros2_control` Hardware Interface Abstraction
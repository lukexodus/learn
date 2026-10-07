## Gazebo Simulator Architecture and Plugin System


### Overview

Modern Gazebo (the successor to "Gazebo Classic," developed under the umbrella formerly known as Ignition Gazebo) is a modular, library-based robotics simulator composed of independent libraries — physics, rendering, sensors, GUI, transport — each of which can be used standalone or composed together via the `gz-sim` library. Gazebo Sim is an open source robotics simulator through which users have access to high fidelity physics, rendering, and sensor models, with multiple points of entry to simulation including a graphical user interface, plugins, and asynchronous message passing and services. Gazebo Sim is derived from Gazebo Classic and represents over 16 years of development and experience in robotics and simulation, as part of the broader Gazebo project. Its architecture centers on an Entity-Component-System (ECS) model, with nearly all simulation behavior — physics stepping, sensor generation, robot control interfaces — implemented as **plugins** ("systems" in ECS terminology) loaded at runtime rather than compiled into a monolithic simulator core. [github](https://github.com/gazebosim/gz-sim/)[github](https://github.com/gazebosim/gz-sim/)

### Key Points

- **Library-based, not monolithic**: Dynamics simulation is provided through the separate Gazebo Physics library, advanced 3D graphics through Gazebo Rendering (supporting engines such as OGRE v2), and sensor/noise models through Gazebo Sensors. Each can, in principle, be swapped or used independently of the full simulator. [github](https://github.com/gazebosim/gz-sim/)
- **Entity-Component-System (ECS) core**: The simulation world is represented as entities (models, links, joints, sensors) with attached components (pose, velocity, geometry, material); systems (plugins) operate on entities matching a given component signature each simulation step.
- **Everything is a plugin**: Users and developers can develop custom plugins for robot, sensor, and environment control, and the graphical interface itself is built from plugin-based GUI panels. [github](https://github.com/gazebosim/gz-sim/)
- **Versioned collections**: Gazebo ties compatible versions of its constituent libraries (`gz-sim`, `gz-physics`, `gz-rendering`, `gz-sensors`, `gz-transport`, `gz-msgs`, etc.) together under a single named release collection (e.g., Fortress, Garden, Harmonic, Ionic), analogous to how ROS 2 groups packages into a distro. The Harmonic collection, for example, is a set of Gazebo libraries compatible with each other. [github](https://github.com/gazebosim/gz-harmonic)
- **Transport-based messaging**: Inter-process and inter-plugin communication uses `gz-transport`, a publish/subscribe and service-call messaging layer independent of (but bridgeable to) ROS 2's DDS-based communication.

### Constituent Library Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">Gazebo Modular Library Architecture (svg_diagram)</text>
<rect x="330" y="55" width="240" height="60" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="450" y="80" font-size="14" text-anchor="middle" font-weight="bold">gz-sim</text>
<text x="450" y="98" font-size="10" text-anchor="middle">ECS core, orchestration, plugin loader</text>
<rect x="40" y="160" width="180" height="70" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="130" y="185" font-size="12" text-anchor="middle" font-weight="bold">gz-physics</text>
<text x="130" y="203" font-size="10" text-anchor="middle">DART, Bullet,</text>
<text x="130" y="217" font-size="10" text-anchor="middle">TPE engine plugins</text>
<rect x="240" y="160" width="180" height="70" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="330" y="185" font-size="12" text-anchor="middle" font-weight="bold">gz-rendering</text>
<text x="330" y="203" font-size="10" text-anchor="middle">OGRE / OGRE2</text>
<text x="330" y="217" font-size="10" text-anchor="middle">scene graph, materials</text>
<rect x="440" y="160" width="180" height="70" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="530" y="185" font-size="12" text-anchor="middle" font-weight="bold">gz-sensors</text>
<text x="530" y="203" font-size="10" text-anchor="middle">Camera, LiDAR, IMU,</text>
<text x="530" y="217" font-size="10" text-anchor="middle">noise model generation</text>
<rect x="640" y="160" width="180" height="70" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="730" y="185" font-size="12" text-anchor="middle" font-weight="bold">gz-gui</text>
<text x="730" y="203" font-size="10" text-anchor="middle">Qt-based plugin panels</text>
<text x="730" y="217" font-size="10" text-anchor="middle">(scene view, plotting)</text>
<rect x="240" y="260" width="380" height="60" rx="6" fill="#e2e8f0" stroke="#4a5568" />
<text x="430" y="285" font-size="12" text-anchor="middle" font-weight="bold">gz-transport / gz-msgs</text>
<text x="430" y="303" font-size="10" text-anchor="middle">Pub/sub + service messaging layer (independent of DDS)</text>
<rect x="240" y="350" width="380" height="60" rx="6" fill="#bee3f8" stroke="#2c5282" />
<text x="430" y="375" font-size="12" text-anchor="middle" font-weight="bold">ros_gz_bridge</text>
<text x="430" y="393" font-size="10" text-anchor="middle">Translates gz-transport ⇄ ROS 2 (rclcpp/DDS)</text>
<line x1="450" y1="115" x2="130" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="115" x2="330" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="115" x2="530" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="115" x2="730" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="430" y1="230" x2="430" y2="260" stroke="#333" stroke-width="1.5" />
<line x1="430" y1="320" x2="430" y2="350" stroke="#333" stroke-width="1.5" />
</svg>

### Entity-Component-System (ECS) Model

Gazebo's simulation state is organized as:

- **Entities**: Lightweight integer IDs representing simulation objects — a model, a link, a joint, a visual, a sensor, or the world itself.
- **Components**: Plain data attached to entities — `Pose`, `LinearVelocity`, `Geometry`, `Material`, `Name`, `ParentEntity`, etc. Components hold no behavior, only data.
- **Systems**: The actual logic, implemented as plugins conforming to one or more interface types (`ISystemConfigure`, `ISystemPreUpdate`, `ISystemUpdate`, `ISystemPostUpdate`), which query entities matching a component signature and act on them each simulation step.

This separation allows new behavior to be added by writing a system that queries existing component types, without modifying the core simulator or the entities/components it operates on.

```cpp
// Example: minimal Gazebo system plugin skeleton
#include <gz/sim/System.hh>
#include <gz/sim/Model.hh>
#include <gz/plugin/Register.hh>

class SimpleThrusterPlugin
    : public gz::sim::System,
      public gz::sim::ISystemConfigure,
      public gz::sim::ISystemPreUpdate
{
public:
  void Configure(const gz::sim::Entity &entity,
                 const std::shared_ptr<const sdf::Element> &sdf,
                 gz::sim::EntityComponentManager &ecm,
                 gz::sim::EventManager &eventMgr) override
  {
    this->model = gz::sim::Model(entity);
    // Read <thrust_force> parameter from SDF
    this->thrustForce = sdf->Get<double>("thrust_force", 10.0).first;
  }

  void PreUpdate(const gz::sim::UpdateInfo &info,
                 gz::sim::EntityComponentManager &ecm) override
  {
    if (info.paused) return;
    auto link = this->model.LinkByName(ecm, "base_link");
    // Apply a world-frame force to the link each step
    link.AddWorldForce(ecm, gz::math::Vector3d(this->thrustForce, 0, 0));
  }

private:
  gz::sim::Model model{gz::sim::kNullEntity};
  double thrustForce{0.0};
};

GZ_ADD_PLUGIN(SimpleThrusterPlugin,
              gz::sim::System,
              SimpleThrusterPlugin::ISystemConfigure,
              SimpleThrusterPlugin::ISystemPreUpdate)
```

### Plugin Types and Update Phases

| Interface | Called | Typical Use |
| --- | --- | --- |
| `ISystemConfigure` | Once, at load time | Reading SDF parameters, initializing publishers/subscribers |
| `ISystemPreUpdate` | Before physics step | Applying control inputs, forces, external commands |
| `ISystemUpdate` | During physics step | Custom physics-adjacent logic (rare; most logic uses Pre/Post) |
| `ISystemPostUpdate` | After physics step | Reading updated state, publishing sensor data or telemetry |
| `ISystemReset` | On world reset | Resetting internal plugin state |

Because plugins declare which phase(s) they participate in, Gazebo can schedule and, where safe, parallelize independent systems within a simulation step.

### Loading Plugins via SDF

Plugins are attached to models, sensors, or the world itself through the Simulation Description Format (SDF) world/model file:

```xml
<model name="mobile_robot">
  <link name="base_link">
    <!-- link definition -->
  </link>

  <plugin filename="gz-sim-diff-drive-system"
          name="gz::sim::systems::DiffDrive">
    <left_joint>left_wheel_joint</left_joint>
    <right_joint>right_wheel_joint</right_joint>
    <wheel_separation>0.4</wheel_separation>
    <wheel_radius>0.1</wheel_radius>
    <topic>cmd_vel</topic>
  </plugin>

  <plugin filename="gz-sim-joint-state-publisher-system"
          name="gz::sim::systems::JointStatePublisher">
  </plugin>
</model>
```

Common built-in system plugins include `DiffDrive` (differential-drive control), `JointStatePublisher`, `JointController`, `ApplyLinkWrench`, `Sensors` (drives all attached sensor plugins), and `Physics` (drives the configured physics engine).

### Physics Engine Plugin Abstraction

`gz-physics` itself is plugin-based: the physics *engine* (DART, Bullet, or the lightweight Trivial Physics Engine "TPE") is loaded as a swappable backend behind a common abstract interface, allowing a world file to switch physics engines without modifying model definitions.

```xml
<physics name="default_physics" type="dart">
  <max_step_size>0.001</max_step_size>
  <real_time_factor>1.0</real_time_factor>
</physics>
```

### ROS 2 Integration via ros_gz_bridge

Since Gazebo's native transport (`gz-transport`) is independent of ROS 2's DDS-based communication, integration is provided through `ros_gz_bridge`, a translation node that maps `gz-transport` topics/services to ROS 2 topics/services and vice versa.

```yaml
# bridge configuration example
- ros_topic_name: "/cmd_vel"
  gz_topic_name: "/model/mobile_robot/cmd_vel"
  ros_type_name: "geometry_msgs/msg/Twist"
  gz_type_name: "gz.msgs.Twist"
  direction: ROS_TO_GZ

- ros_topic_name: "/camera/image_raw"
  gz_topic_name: "/camera"
  ros_type_name: "sensor_msgs/msg/Image"
  gz_type_name: "gz.msgs.Image"
  direction: GZ_TO_ROS
```

```bash
ros2 run ros_gz_bridge parameter_bridge --ros-args -p config_file:=bridge_config.yaml
```

This bridge pattern is what allows simulated sensor plugins (camera, LiDAR, IMU) attached via SDF to appear as standard ROS 2 topics consumable by any ROS 2 perception or navigation stack, without those plugins needing native ROS 2 dependencies.

### Simulation Flow with Plugin Hooks

```mermaid
flowchart TD
    A[Load SDF world file] --> B[Instantiate entities + components in ECS]
    B --> C[Load and Configure all attached system plugins]
    C --> D[Simulation Loop Start]
    D --> E[PreUpdate: control/command plugins apply inputs]
    E --> F[Physics engine steps world via gz-physics]
    F --> G[Update phase: any mid-step system logic]
    G --> H[PostUpdate: sensor plugins generate data, publish via gz-transport]
    H --> I[ros_gz_bridge translates relevant topics to ROS 2]
    I --> J{Simulation continues?}
    J -- Yes --> D
    J -- No --> K[World reset or shutdown]
```

### Named Release Collections

Similar to ROS 2 distributions, Gazebo bundles compatible library versions under named collections (Citadel, Fortress, Garden, Harmonic, Ionic, and successors), each with defined Ubuntu compatibility and support windows. The current gz-sim repository, for instance, targets Ubuntu Noble (24.04) in its build status. As with ROS 2, a given Gazebo collection is typically certified against one or two specific ROS 2 distros (e.g., Harmonic with Jazzy/Iron), and this pairing should be verified against official compatibility documentation before deployment, since collection-to-distro pairings are updated as new releases ship. [github](https://github.com/gazebosim/gz-sim/)

### Command-Line Tooling

```bash
# Launch a world
gz sim shapes.sdf

# List running topics
gz topic -l

# Echo a topic
gz topic -e -t /world/default/model/mobile_robot/pose

# Call a service (e.g., world control: pause/step)
gz service -s /world/default/control \
  --reqtype gz.msgs.WorldControl \
  --reptype gz.msgs.Boolean \
  --timeout 2000 \
  --req 'pause: true'
```

### Design Considerations

- **Plugin granularity encourages composition over modification**: since nearly all robot- and sensor-specific behavior is a loadable plugin rather than core simulator code, extending Gazebo for a new sensor type or actuator model typically means writing a new system plugin rather than patching the simulator itself.
- **ECS performance characteristics**: [Inference] the ECS architecture's cache-friendly, batch-query design is intended to scale better with large numbers of entities (e.g., multi-robot or large sensor-rich scenes) than a traditional object-oriented per-entity update model, though actual performance depends on specific system implementation and physics engine choice.
- **Bridge overhead**: The `ros_gz_bridge` translation layer introduces a serialization/deserialization step between `gz-transport` and ROS 2 DDS messages; for very high-frequency topics (e.g., raw point clouds at high rates), this can be a throughput bottleneck that should be profiled for demanding applications.
- **Physics engine choice trade-off**: DART and Bullet offer more accurate constraint solving for complex articulated systems, while TPE trades physical fidelity for significantly lower computational cost, useful for large-scale or real-time-critical scenarios. [Unverified] Specific accuracy/performance trade-offs between engines depend on the scenario and should be benchmarked per use case rather than assumed from general reputation.

### Next Steps

- SDF (Simulation Description Format) world and model authoring
- Writing custom Gazebo system plugins in C++ and Python
- `ros_gz_bridge` configuration for custom message types
- Gazebo-ROS 2 distro compatibility matrix
- Physics engine selection and tuning (DART vs. Bullet vs. TPE)
- Multi-robot simulation and namespace management in Gazebo
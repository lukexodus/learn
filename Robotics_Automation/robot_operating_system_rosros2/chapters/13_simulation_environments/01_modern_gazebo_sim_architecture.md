## Modern Gazebo Sim Architecture


### Overview

Modern Gazebo — officially "Gazebo Sim" (package `gz-sim`, formerly known as "Ignition Gazebo") — is the successor to the legacy "Gazebo Classic" simulator. It is built around an **Entity-Component-System (ECS)** architecture rather than the monolithic plugin model used by Gazebo Classic. Robots, sensors, lights, and the world itself are all represented as entities with attached data components, and behavior is implemented by systems that read and write those components each simulation step. This chapter covers the ECS design, the system plugin lifecycle, and the boundary between Gazebo Sim and ROS2 via `ros_gz_bridge`.

### Entity-Component-System Fundamentals

In the ECS pattern used by Gazebo Sim:

- **Entity**: An identifier representing anything in the simulation — a model, link, joint, sensor, light, or actor. An entity itself holds no data; it is anything in the simulation scene, and components are its characteristics such as pose, name, or geometry. [gazebosim](https://gazebosim.org/docs/all/architecture)
- **Component**: A discrete piece of data attached to an entity (e.g., `Pose`, `Name`, `Geometry`, `LinearVelocity`).
- **System**: Logic that operates on entities matching a given component signature, executed once per simulation step.
- **Entity Component Manager (ECM)**: The central data structure providing query and mutation access to all entities and components.

Systems act on entities and components; server plugins have access to all entities and their components and make modifications to those components — for example, a system could apply force to an entity by setting a component, which the physics system then picks up and reacts to by moving the entity. This indirect communication pattern — mutating shared state rather than calling methods directly on other systems — is the defining characteristic of the architecture, and it means the modification of entities and components is how server plugins communicate with each other. [gazebosim](https://gazebosim.org/docs/all/architecture)[gazebosim](https://gazebosim.org/docs/all/architecture)

```mermaid
flowchart TD
    subgraph ECM["Entity Component Manager"]
        E1[Entity: Model] --> C1[Pose Component]
        E1 --> C2[Name Component]
        E2[Entity: Link] --> C3[Inertial Component]
        E2 --> C4[Collision Component]
        E3[Entity: Sensor] --> C5[Camera Component]
    end
    SysPhysics[Physics System] -->|reads/writes Pose| ECM
    SysSensors[Sensors System] -->|reads Pose, writes SensorData| ECM
    SysUserCmd[User Commands System] -->|inserts/deletes Entities| ECM
    SysBroadcast[Scene Broadcaster System] -->|reads all| ECM
```

### The Simulation Loop

A loop runs in the backend that executes the systems, where some systems propose changes to entities and their components while others handle and apply those changes — this is called the simulation loop. Physics, User Commands, and the Scene Broadcaster are the systems launched by default in the backend, providing baseline simulation stepping, GUI-driven entity manipulation (insert/delete/move), and world-state streaming to connected clients, respectively. [gazebosim](https://gazebosim.org/docs/all/architecture)[gazebosim](https://gazebosim.org/docs/all/architecture)

### System Plugin Interfaces

In Gazebo, all systems are loaded as plugins at runtime, and each system is associated with an entity in simulation — systems can be attached to World, Model, Sensor, or Actor entities. A system plugin implements a subset of four lifecycle interfaces beyond the base `System` class: [gazebosim](https://gazebosim.org/api/sim/8/createsystemplugins.html)

| Interface | Access | Timing |
| --- | --- | --- |
| `ISystemConfigure` | Read-write access to world entities and components | Executed once the moment the plugin is loaded; used to parse SDF parameters and register events |
| `ISystemPreUpdate` | Read-write access to world entities and components | Where systems specify what they'd like to happen at the current sim time; used for control signal injection before physics runs |
| `ISystemUpdate` | Read-write access to world entities and components | Used for the physics simulation step |
| `ISystemPostUpdate` | Read-only access to world entities and components | Captures everything that happened at the current sim time; used to read results out for sensors/controllers |
| `ISystemReset` | Read-write access to world entities and components | Executed once the moment the plugin is reset |

**Key Points**

- `gz::sim::UpdateInfo::simTime` does not refer to the current wall-clock or even current sim time — it refers to the time reached after the PreUpdate and Update calls have finished. This distinction matters when a system needs to reason about "now" versus the time boundary it is computing toward. [gazebosim](https://gazebosim.org/api/sim/8/createsystemplugins.html)
- The read-only constraint on `PostUpdate` is enforced by convention/API design as a way to prevent systems that consume final-state data (sensors, loggers) from introducing feedback loops within a single step.

### Minimal System Plugin Skeleton (C++)

```cpp
#include <gz/sim/System.hh>
#include <gz/sim/Model.hh>
#include <gz/sim/components/Pose.hh>

namespace gz { namespace sim { namespace systems {

class MySystem
    : public System,
      public ISystemConfigure,
      public ISystemPreUpdate
{
  public: void Configure(const Entity &_entity,
                          const std::shared_ptr<const sdf::Element> &_sdf,
                          EntityComponentManager &_ecm,
                          EventManager &_eventMgr) override
  {
    this->model = Model(_entity);
  }

  public: void PreUpdate(const UpdateInfo &_info,
                          EntityComponentManager &_ecm) override
  {
    if (_info.paused) return;
    auto poseComp = _ecm.Component<components::Pose>(this->model.Entity());
    // read or modify poseComp->Data() here
  }

  private: Model model{kNullEntity};
};

}}}

GZ_ADD_PLUGIN(gz::sim::systems::MySystem,
              gz::sim::System,
              gz::sim::systems::MySystem::ISystemConfigure,
              gz::sim::systems::MySystem::ISystemPreUpdate)
```

**Key Points**

- Declaring which interfaces a plugin implements is done via multiple inheritance from the corresponding `ISystem*` classes, combined with a `GZ_ADD_PLUGIN` registration macro that exposes the class to the runtime plugin loader.
- The ECM is passed into every lifecycle method, rather than being a globally accessible singleton — this keeps systems testable and avoids implicit global state.

### Reading Components: The `OdometryPublisher` Pattern

A canonical example of ECS usage is the built-in odometry publisher system, which holds a `Model` interface obtained by wrapping the entity passed into `Configure()`, then on each update reads the model's `Pose` component and republishes it as an odometry message. The general pattern — obtain a typed entity handle in `Configure`, query components in `PreUpdate`/`PostUpdate` — is the standard idiom across nearly all built-in systems. [github](https://github.com/gazebosim/gz-sim/commit/4fde8523ad90add3c59244e0224fe0bb8118c768)

### SDF as the Entity Description Format

Gazebo Sim worlds and models are described in **SDFormat** (`.sdf`) XML files. The `SdfEntityCreator` class, part of the ECM's internal machinery, is responsible for parsing an SDF file's model/link/joint hierarchy and instantiating the corresponding entities and initial components — this is the bridge between the static world description and the live entity graph the simulation loop operates on.

```bash
gz sim shapes.sdf
```

### GUI Systems vs. Server Systems

Gazebo Sim separates the physics/logic backend from the rendering GUI as distinct processes. A `GuiSystem` differs structurally from a regular server `System` — GUI systems run in a separate process from the physics backend and receive world-state updates over the network rather than direct ECM access, meaning any interaction the GUI performs (e.g., dragging a model) must round-trip through a service call (typically via the User Commands system) rather than mutating components directly.

### ROS2 Integration via `ros_gz_bridge`

Because `gz-sim`'s ECS and Gazebo Transport messaging are entirely independent of ROS2, all ROS2 interoperability goes through the `ros_gz_bridge` package, which performs bidirectional message-type translation between Gazebo Transport (`gz.msgs.*`) and ROS2 message types.

```mermaid
flowchart LR
    subgraph GZ["Gazebo Sim Process"]
        ECM[Entity Component Manager]
        Sensors[Sensors System] --> GZTopic["gz.msgs.Image<br/>/rgbd_camera/image"]
    end
    subgraph Bridge["ros_gz_bridge (parameter_bridge)"]
        Translate[Type Conversion Layer]
    end
    subgraph ROS["ROS2 Graph"]
        ROSTopic["sensor_msgs/msg/Image<br/>/rgbd_camera/image"]
        Node[Consumer Node]
    end
    GZTopic --> Translate --> ROSTopic --> Node
```

**Bridging a topic**, specifying both the ROS and Gazebo type explicitly:

```bash
ros2 run ros_gz_bridge parameter_bridge \
  /rgbd_camera/image@sensor_msgs/msg/Image[gz.msgs.Image
```

The internal Gazebo topic name is replicated into a ROS2 topic with the same name when bridged this way. The direction operator matters: [readthedocs](https://ros2-tutorial.readthedocs.io/en/latest/gazebo/ros_gz_bridge.html)

- `@` bridges bidirectionally
- `[` bridges Gazebo → ROS2 only
- `]` bridges ROS2 → Gazebo only

**Clock synchronization**: if Gazebo detects another publisher already exists on `/clock` during startup, it will only create the fully-qualified `/world/<worldname>/clock` topic instead, so a unidirectional bridge is typically created explicitly: [ros](https://docs.ros.org/en/rolling/p/ros_gz_bridge)

```bash
ros2 run ros_gz_bridge parameter_bridge /clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock
```

**Frame ID handling for sensors**: the bridge exposes an `override_frame_id` parameter allowing the `frame_id` field of bridged Image or CameraInfo messages to be overridden, which is commonly used because ROS image conventions expect a z-forward optical frame per REP-0103, requiring a static transform publisher to bridge Gazebo's native camera frame convention to the ROS optical frame convention. [ros](https://docs.ros.org/en/humble/p/ros_gz_bridge/)[ros](https://docs.ros.org/en/humble/p/ros_gz_bridge/)

**Spawning models from ROS2 launch:**

```bash
ros2 launch ros_gz_sim gz_sim.launch.py gz_args:="shapes.sdf"
ros2 run ros_gz_sim create -world default -file 'https://fuel.ignitionrobotics.org/1.0/openrobotics/models/Gazebo'
```

**Key Points**

- The bridge is a separate translation process (`parameter_bridge`), not a built-in Gazebo Sim system — this keeps ROS2 as an optional, decoupled integration rather than a core dependency of `gz-sim` itself.
- Package versioning as of mid-2026 shows `ros_gz_bridge` at the `0.244.x` series actively maintained for the Humble distribution, with recent changes including sensor_msgs bounds fixes and GID filtering to prevent bridge loops. [ros](https://index.ros.org/p/ros_gz_bridge/)

### Migration Terminology Note

`[Unverified]` Naming across Gazebo's history has shifted between "Gazebo Classic," "Ignition Gazebo," and "Gazebo Sim" / `gz-sim` across major versions; command-line invocations may appear as `gz sim`, `ign gazebo`, or historic `gazebo` depending on the installed distribution version, and legacy tutorials referencing `ignition::msgs` or `IGNITION_GAZEBO_VISIBLE` correspond to the same underlying architecture under the older naming scheme.

**Related Topics**

- SDFormat World and Model Description Syntax
- Writing Custom Gazebo Sim System Plugins
- `ros_gz_bridge` Message Type Pairing Reference
- ROS2 Control Integration with Gazebo Sim (`gz_ros2_control`)
- Sensor Simulation Systems (Camera, LiDAR, IMU) in Gazebo Sim
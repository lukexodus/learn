## Legacy Gazebo Classic Context

### Overview

Gazebo Classic (versions numbered 1 through 11, with Gazebo 11 as the final release) is the original monolithic robot simulator historically bundled with ROS and ROS2 tutorials prior to the ECS-based rewrite covered under Modern Gazebo Sim Architecture. It remains present in a large body of legacy launch files, tutorials, and third-party packages, so recognizing its architecture and knowing how it differs from Gazebo Sim is necessary for maintaining or migrating older ROS2 codebases.

### Architectural Differences from Gazebo Sim

Gazebo Classic used a **plugin-based, non-ECS architecture**: plugins directly inherited from concrete base classes tied to specific entity kinds (`ModelPlugin`, `WorldPlugin`, `SensorPlugin`, `VisualPlugin`) and called methods directly on physics/model objects, rather than mutating shared entity/component state read by independent systems.

```mermaid
flowchart TD
    subgraph Classic["Gazebo Classic (pre-ECS)"]
        CP[ModelPlugin] -->|direct method calls| CM[physics::ModelPtr]
        CM --> CL[physics::LinkPtr]
    end
    subgraph Sim["Gazebo Sim (ECS)"]
        SP[System: Configure/PreUpdate/PostUpdate] -->|reads/writes components via ECM| SE[Entity + Components]
    end
```

In the migration from the old code to the new ECS pattern, a plugin previously declared as inheriting from `ModelPlugin` is instead declared using multiple inheritance to indicate it will act as a system in the entity-component-system pattern, further specifying which system interfaces it implements — the plugin supplies implementations of `Configure()`, `PreUpdate()`, and `PostUpdate()` rather than a single `Load()` method.

**Key Points**

- The old code's `Load()` method was called once per plugin instance for startup configuration, such as pulling parameters from the plugin's SDF block — this role is now split across the `ISystemConfigure::Configure()` interface in the new ECS model.
- Namespace and symbol changes accompanied the architectural shift: legacy code lived under `gazebo::` with `GAZEBO_VISIBLE` export macros, while the ECS-based rewrite uses `gz::sim::systems::` (or the earlier `ignition::gazebo::` during the transitional "Ignition Gazebo" naming period) with corresponding `IGNITION_GAZEBO_VISIBLE`-style macros.

### Naming History

| Era | Name | Command | Namespace |
| --- | --- | --- | --- |
| Original | Gazebo (Classic), through Gazebo 11 | `gazebo` | `gazebo::` |
| Transitional | Ignition Gazebo | `ign gazebo` | `ignition::gazebo::` |
| Current | Gazebo Sim (`gz-sim`) | `gz sim` | `gz::sim::` |

`[Unverified]` Exact version boundaries and terminology in currently-circulating tutorials vary considerably by publication date; a document referencing `ign gazebo` or `ignition::msgs` describes the same underlying ECS lineage as current Gazebo Sim, not Gazebo Classic, despite the superficial naming similarity to "Ignition" being easy to conflate with either era.

### ROS Integration Differences

Gazebo Classic integrated with ROS1 and early ROS2 via the `gazebo_ros_pkgs` package family (`gazebo_ros`, `gazebo_ros_control`, `gazebo_plugins`), which loaded ROS-aware plugins directly inside the Gazebo Classic process — meaning ROS message publishing happened from within Gazebo Classic's own plugin code using the `roscpp`/`rclcpp` client library linked directly into the simulator.

This differs structurally from the current approach, which uses `ros_gz_bridge` as an entirely separate, decoupled process performing Gazebo-Transport-to-ROS2 message translation rather than linking ROS2 client libraries into the simulator itself.

```mermaid
flowchart LR
    subgraph ClassicIntegration["Gazebo Classic + ROS"]
        GC[gazebo process] -->|rclcpp linked in-process| RT1[ROS2 Topics]
        GCPlugin[gazebo_ros_control plugin] --> GC
    end
    subgraph ModernIntegration["Gazebo Sim + ROS2"]
        GS[gz sim process] -->|Gazebo Transport| BR[ros_gz_bridge<br/>separate process]
        BR -->|translated| RT2[ROS2 Topics]
    end
```

**Key Points**

- The in-process integration model of Gazebo Classic meant ROS distribution compatibility was tightly coupled to Gazebo Classic version compatibility; the decoupled bridge model removes that direct coupling, since `ros_gz_bridge` only needs to track Gazebo Transport's message definitions rather than being compiled against a specific simulator's internal APIs.
- Legacy `<gazebo>` tags embedded directly inside URDF files (e.g., `<gazebo reference="wheel_link"><mu1>...</mu1></gazebo>`) are a Gazebo Classic-era convention for injecting simulator-specific parameters into an otherwise simulator-agnostic URDF; SDF's native elements serve the equivalent role for Gazebo Sim.

### End-of-Life Status

`[Unverified]` Gazebo Classic (culminating in Gazebo 11) has been community-communicated as reaching end-of-life status, with new development and official ROS2 tutorial content directed toward Gazebo Sim; exact final support dates and any distribution-specific extended support arrangements should be verified against Open Robotics' current announcements rather than assumed from general community knowledge, since support timelines are the kind of detail that can shift.

**Key Points**

- New ROS2 projects are generally directed toward Gazebo Sim rather than Gazebo Classic; encountering Gazebo Classic in the field typically indicates either an older, unmigrated codebase or a specific third-party plugin/sensor model that has not yet been ported to the ECS-based system-plugin model.

### Recognizing Legacy Code Patterns

| Indicator | Classic | Sim |
| --- | --- | --- |
| Plugin base class | `gazebo::ModelPlugin`, `WorldPlugin` | `gz::sim::System` + `ISystem*` interfaces |
| Launch command | `gazebo world.sdf` | `gz sim world.sdf` |
| ROS integration package | `gazebo_ros_pkgs` | `ros_gz` (`ros_gz_bridge`, `ros_gz_sim`) |
| Physics/model access | Direct `physics::ModelPtr` method calls | ECM component queries |
| Startup plugin hook | `Load(ModelPtr, ElementPtr)` | `Configure(Entity, sdf::Element, ECM, EventManager)` |

**Key Points**

- These indicators are the fastest way to triage an unfamiliar codebase or tutorial: seeing `physics::ModelPtr` or a `Load()` override is a reliable signal the code targets Gazebo Classic and will require architectural translation, not just a namespace rename, to run under Gazebo Sim.

**Related Topics**

- Modern Gazebo Sim Architecture
- SDF World and Model Format
- ros_gz Bridge for ROS2 Integration
- Migrating `gazebo_ros_control` Plugins to `gz_ros2_control`
- Writing Custom Gazebo Sim System Plugins
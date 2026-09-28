## Simulation Environments (Gazebo, Isaac Sim)


### Why Simulation Is a Core Architectural Concern, Not a Testing Afterthought

Simulation environments are load-bearing infrastructure in robotic software architecture, not merely a convenience for testing. They provide the concrete substrate that makes the Hardware Abstraction Layer pattern (discussed under software design patterns for robotics) actually deliverable: a control stack developed against a simulated `IMotorDriver` implementation must produce physically plausible, comparable behavior to the real hardware implementation, or the entire simulate-first development workflow collapses. Simulation architecture therefore sits at the intersection of physics engine design, rendering, middleware integration (ROS2/DDS, discussed elsewhere in this chapter), and — increasingly — large-scale parallel execution for reinforcement learning.

Two simulators dominate current robotics practice with substantially different architectural philosophies: **Gazebo**, an open-source, CPU-oriented, modular ROS-native simulator, and **NVIDIA Isaac Sim**, a GPU-accelerated, USD-based platform built on the Omniverse ecosystem, oriented toward photorealism, sensor fidelity, and massively parallel training.

### Gazebo: Architecture and Evolution

#### Naming History and Version Lineage

Gazebo's naming has changed substantially and remains a common source of confusion in documentation and tutorials. Development forked in 2017 into "Gazebo," the original monolithic architecture, and "Ignition," a modernized collection of loosely coupled libraries. The Ignition name was introduced specifically to differentiate this new architectural approach from the prior codebase, which was retroactively termed Gazebo Classic. Following a 2022 trademark dispute over "Ignition," the fork names were swapped: the original became "Gazebo Classic," and the modernized fork reclaimed the "Gazebo" name. Gazebo Classic was discontinued in 2025. [Gazebo (simulator) - Wikipedia +3](https://en.wikipedia.org/wiki/Gazebo_(simulator))

Current Gazebo releases use an alphabetic codename scheme (Harmonic, Ionic, Jetty), with Harmonic, Ionic, and Jetty supported on Ubuntu 24.04 as of recent releases. For any Gazebo-related work, "Gazebo" without qualification now refers to the modern (formerly Ignition) architecture; "Gazebo Classic" must be stated explicitly to refer to the legacy codebase. [PX4 Autopilot](https://docs.px4.io/main/en/sim_gazebo_gz/)

```mermaid
graph LR
    A[Gazebo pre-2017] --> B[Gazebo Classic]
    A --> C[Ignition]
    C -->|2022 rename| D[Gazebo - current]
    B -->|EOL 2025| E[Discontinued]
    D --> F[Harmonic]
    D --> G[Ionic]
    D --> H[Jetty]
```

#### Entity-Component-System Architecture

Modern Gazebo's core architectural departure from Gazebo Classic is its adoption of an **Entity-Component-System (ECS)** pattern, whose entity-component system architecture provides greater flexibility than Classic Gazebo's plugin system. In an ECS, simulated objects (entities) are bare identifiers; behavior and data are attached as independent components (Pose, Velocity, Geometry, Inertial), and systems operate over entities matching a given component signature each simulation step — a structural pattern that decouples "what an entity has" from "what logic acts on it," making the simulator's physics, rendering, and sensor subsystems independently extensible plugins operating over the same shared entity data rather than a single monolithic update loop. [LinkedIn](https://www.linkedin.com/posts/andreas-bihlmaier_gazebo-harmonic-released-open-robotics-activity-7115304743857438723-2PFb)

#### Modular Library Architecture

In Gazebo Physics, physics engines are integrated as plugins, so any engine can be integrated without changing the core source code; in Gazebo Rendering, render engines are integrated as plugins similarly. This plugin-based decomposition is Gazebo's own instance of the Hardware Abstraction Layer and Strategy patterns applied internally: `gz-physics` abstracts over concrete physics backends (DART, Bullet, and others), and `gz-rendering` abstracts over rendering backends (OGRE2, and others), so neither is hardcoded into the simulation core. [Gazebo](https://gazebosim.org/docs/harmonic/comparison/)

```mermaid
graph TB
    Core["gz-sim Core - ECS (svg_diagram)"] --> Physics["gz-physics (svg_diagram)"]
    Core --> Rendering["gz-rendering (svg_diagram)"]
    Core --> Sensors["gz-sensors (svg_diagram)"]
    Core --> Transport["gz-transport (svg_diagram)"]
    Physics --> DART[DART Backend]
    Physics --> Bullet[Bullet Backend]
    Rendering --> OGRE2[OGRE2 Backend]
    Transport --> ROSGZ["ros_gz Bridge (svg_diagram)"]
    ROSGZ --> ROS2["ROS2 Graph (svg_diagram)"]
```

#### ROS2 Integration Pattern

Gazebo does not embed ROS2 directly; integration runs through **`ros_gz`**, a bridge package that translates between Gazebo's own transport layer (`gz-transport`, itself a separate pub-sub middleware, distinct from DDS) and ROS2 topics/services. ROS integration is provided through the ros_gz packages. This bridge pattern is a direct instance of the Adapter pattern discussed under software design patterns for robotics: sensor data generated inside Gazebo's simulation loop is republished onto ROS2 topics with equivalent message types, so a perception or control node written against real ROS2 sensor topics needs no code change to consume simulated data — the same architectural HAL benefit as the abstract motor driver interface example given previously. [Gazebo](https://gazebosim.org/docs/harmonic/comparison/)

#### Migration Mechanics

Because the Ignition-to-Gazebo rename touched namespaces, package names, and CLI tools, migrating an existing codebase is a mechanical but nontrivial exercise: whenever the name Ignition or ign is used, the Gazebo counterpart is substituted, preserving case, so ign-gazebo (Ignition Gazebo) became gz-sim (Gazebo Sim), and C++ namespaces migrate from ignition::gazebo to gz::sim. [Inference] Codebases still referencing `ignition::` namespaces or the `ign` CLI are very likely running an end-of-life Gazebo Classic-era or early-Ignition toolchain and should be flagged for migration during any architecture review. [Gazebo](https://gazebosim.org/docs/harmonic/migration_from_ignition/)[Gazebo](https://gazebosim.org/docs/harmonic/migration_from_ignition/)

### NVIDIA Isaac Sim: Architecture and Ecosystem

#### Foundation: Omniverse and OpenUSD

Isaac Sim is not a standalone simulator in the way Gazebo is — it is built on NVIDIA Omniverse, a collection of libraries and microservices that serves as the foundational platform for physical AI applications, built on OpenUSD, the open standard for describing and composing 3D worlds, which enables interoperability across tools, pipelines, and simulation environments through a common data layer. Universal Scene Description (USD), originally developed by Pixar for film production, is the architectural backbone: every object, robot, sensor, and environment in an Isaac Sim scene is represented as a node in a shared, composable USD scene graph rather than a simulator-specific proprietary format. [Nvidia](https://perspectives.nvidia.com/physical-ai/omniverse/)

All assets must be converted to OpenUSD before use with Isaac Sim, with meters as the default unit. This is an explicit architectural trade-off: USD's composability and cross-tool interoperability (CAD imports, external asset libraries) come at the cost of a mandatory conversion step for any non-native asset, contrasted with Gazebo's more direct use of SDFormat/URDF. [Isaac Sim](https://docs.isaacsim.omniverse.nvidia.com/latest/introduction/reference_architecture.html)

```mermaid
graph TB
    subgraph Foundation["Omniverse Platform (svg_diagram)"]
        USD["OpenUSD Scene Graph (svg_diagram)"]
        PhysX["PhysX SDK - GPU Physics (svg_diagram)"]
        RTX["RTX/OptiX Renderer (svg_diagram)"]
    end
    subgraph Products["Built on Omniverse (svg_diagram)"]
        IsaacSim["Isaac Sim - simulation, sim-to-real (svg_diagram)"]
        IsaacLab["Isaac Lab - RL training (svg_diagram)"]
        Cosmos["NVIDIA Cosmos - world models, synthetic data (svg_diagram)"]
    end
    Foundation --> Products
    USD --> IsaacSim
    PhysX --> IsaacSim
    RTX --> IsaacSim
    IsaacSim --> IsaacLab
```

#### Physics and Rendering Pipeline

For each discrete-time step of the simulation, Physics advances the PhysX SDK objects given their current state and additional inputs such as control-policy torques, and the updated state is written back to USD by default, where it can be further processed by a reinforcement-learning policy or other extensions such as the Omniverse RTX Renderer. Omniverse Physics propagates runtime changes to physics parameters in USD back to the PhysX SDK objects — a bidirectional synchronization loop between the declarative USD scene state and the imperative PhysX simulation state, distinct from Gazebo's ECS where physics and scene representation are more tightly unified within `gz-sim` itself. [Isaac Sim](https://docs.isaacsim.omniverse.nvidia.com/5.1.0/physics/index.html)[Isaac Sim](https://docs.isaacsim.omniverse.nvidia.com/5.1.0/physics/index.html)

Isaac Sim incorporates the PhysX 5 physics engine and RTX-based real-time ray tracing, enabling high-fidelity LiDAR simulation with millimeter-level precision, and by adopting the USD standard, supports physically accurate simulation of multimodal sensors including RGB-D cameras and IMUs. [arxiv](https://arxiv.org/pdf/2507.00917)

#### Massively Parallel Simulation for Learning

A defining architectural capability distinguishing Isaac Sim from Gazebo is native support for thousands of concurrent simulated environments on a single GPU, purpose-built for reinforcement and imitation learning workflows. The platform scales from single-instance studies to thousands of concurrent environments, facilitating advanced reinforcement and imitation learning research, with Orbit (the environment manager underlying Isaac Lab) supporting over 4096 concurrent environments with batched sensing and drop-in integration with RL libraries. Multi-camera, high-throughput rendering is achieved by tiling output in a single GPU framebuffer and reshuffling tensors into per-environment outputs, achieving tens of thousands of frames per second in large-scale learning. [Emergent Mind](https://www.emergentmind.com/topics/nvidia-isaac-sim)[Emergent Mind](https://www.emergentmind.com/topics/nvidia-isaac-sim)

This tiled-framebuffer batching is architecturally significant: it is what makes GPU-parallel RL training tractable — thousands of physically independent simulation instances execute their physics step and render their sensor output within the same GPU kernel dispatch, rather than as thousands of separate simulator processes, which would be prohibitively expensive to schedule and synchronize using a CPU-oriented simulator like Gazebo.

```mermaid
graph LR
    Policy["RL Policy (batched)"] -->|actions| Envs["N Parallel PhysX Environments (svg_diagram)"]
    Envs -->|physics step, all N simultaneously| Tiled["Tiled GPU Framebuffer (svg_diagram)"]
    Tiled -->|reshuffle| Obs["Per-Environment Observations (svg_diagram)"]
    Obs --> Policy
```

#### Recent Architectural Modularization

NVIDIA announced a modular, library-based architecture for Omniverse at GTC 2026, exposing core components — ovrtx (RTX rendering), ovphysx (PhysX-based simulation), and ovstorage (data pipelines) — as standalone, headless-first C APIs with C++ and other language bindings. This is a direct architectural response to a limitation of the earlier, more monolithic Omniverse Kit framework: while the Omniverse Kit framework remains the ideal choice for developers building entirely new, feature-rich applications, the standalone libraries empower teams to integrate simulation into their existing stacks, with early use by industrial ISVs and Isaac Lab suggesting that modular libraries make it easier to integrate simulation into existing products and training pipelines. The physics library specifically can be embedded standalone into an existing simulation tool to add GPU-accelerated, USD-native physics without a rendering or GUI dependency, via the ovPHYSICS library, which delivers modular access to NVIDIA PhysX and NVIDIA Warp. This mirrors, at Omniverse's own platform level, the same plugin-decoupling philosophy Gazebo pursued in its Classic-to-modern architectural transition. [Integrate Physical AI Capabilities into Existing Apps with NVIDIA Omniverse Libraries | NVIDIA Technical Blog +2](https://developer.nvidia.com/blog/integrate-physical-ai-capabilities-into-existing-apps-with-nvidia-omniverse-libraries/)

#### Recent Feature Direction

A new Joint Inspector window was added as a searchable, dockable joint table with PhysX and MuJoCo backend toggles, per-axis columns, and multi-row editing in a recent Isaac Sim release — notable as an indicator that Isaac Sim's physics abstraction is extending toward supporting MuJoCo as an alternative physics backend alongside native PhysX, following the same physics-engine-as-pluggable-backend pattern Gazebo established earlier via `gz-physics`. [Isaac Sim](https://docs.isaacsim.omniverse.nvidia.com/6.0.0/overview/release_notes.html)

### Comparative Architecture Summary

| Dimension | Gazebo | Isaac Sim |
| --- | --- | --- |
| Core paradigm | Entity-Component-System | USD scene graph + PhysX |
| Physics execution | CPU-oriented (plugin-based backends: DART, Bullet) | GPU-accelerated PhysX 5, GPU-parallel across environments |
| Rendering | OGRE2 (plugin-based) | RTX/OptiX ray tracing |
| Native middleware | `gz-transport`, bridged to ROS2 via `ros_gz` | Omniverse Kit / extension framework; ROS2 bridge extensions available |
| Asset format | SDFormat, URDF import | OpenUSD (mandatory conversion) |
| Parallel/RL-scale simulation | Not a primary design target | Core design target (Isaac Lab, thousands of concurrent envs) |
| Licensing/openness | Fully open-source | NVIDIA platform; GPU-dependent (CUDA/RTX hardware) |
| Typical architectural fit | ROS2-native robotics development, CPU-only CI/testing pipelines | Photorealistic sensor simulation, sim-to-real RL/imitation learning at scale |

### Architectural Selection Criteria

The choice between Gazebo and Isaac Sim in a robotic software architecture is rarely either/or in mature organizations — the two occupy different points in the simulation-fidelity/compute-cost/purpose space:

- **Gazebo** fits architectures where the priority is tight ROS2 integration, open-source licensing, lower compute requirements (viable on CPU-only CI runners), and functional (not photorealistic) validation of navigation, manipulation logic, and multi-robot coordination.
- **Isaac Sim** fits architectures where photorealistic sensor data is required (training perception models that must transfer to real cameras/lidar), where reinforcement learning at scale is part of the development pipeline (requiring thousands of parallel environment instances), or where GPU-accelerated contact-rich physics (deformables, fine manipulation) exceeds what CPU physics engines handle efficiently.

[Inference] Given the differing design centers, some production robotics architectures use both: Gazebo for fast, ROS2-integrated functional testing in CI and early development, and Isaac Sim for sensor-realistic validation and RL policy training later in the pipeline — though bridging the two (ensuring the robot model, sensor configuration, and physics parameters stay consistent across both simulators) is itself a nontrivial architectural and maintenance cost that should be weighed against running a single simulator throughout.

**Key Points**

- Gazebo's naming has changed twice (Gazebo → Ignition → Gazebo, with the legacy line retroactively named "Gazebo Classic"); "Gazebo" unqualified now means the modern, ECS-based, ROS2-bridged simulator, and Gazebo Classic reached end-of-life in 2025.
- Modern Gazebo's Entity-Component-System architecture and plugin-based physics/rendering backends are a direct application of the Hardware Abstraction Layer and Strategy patterns at the simulator's own internal architecture level.
- Gazebo integrates with ROS2 via the `ros_gz` bridge (an Adapter pattern instance), not natively — Gazebo's own transport (`gz-transport`) is a separate middleware from DDS/ROS2.
- Isaac Sim is built on NVIDIA Omniverse and OpenUSD, using PhysX for GPU-accelerated physics and RTX for photorealistic rendering, with all assets requiring USD conversion.
- Isaac Sim's tiled-framebuffer, GPU-parallel execution of thousands of simultaneous environments is architecturally purpose-built for reinforcement/imitation learning at scale, a capability Gazebo does not natively target.
- Recent Omniverse architecture (2026) is modularizing into standalone, headless-first libraries (ovrtx, ovphysx, ovstorage), paralleling Gazebo's earlier plugin decoupling, and Isaac Sim's physics layer is extending toward pluggable backends (PhysX, MuJoCo).
- Simulator choice is an architectural trade-off between open-source ROS2-native tooling with modest compute needs (Gazebo) and GPU-dependent photorealistic, massively parallel simulation for learning (Isaac Sim), with some organizations using both at different pipeline stages.

**Related Topics**

- SDFormat and URDF robot description formats and their conversion to OpenUSD
- `ros_gz` bridge architecture and message-type mapping details
- Isaac Lab reinforcement learning environment design and RL library integration
- Domain randomization and sim-to-real transfer techniques
- Synthetic data generation with Omniverse Replicator
- GPU-accelerated physics engines: PhysX, MuJoCo, and Warp compared
## Comparing Physics Engines: PhysX, Bullet, ODE, DART, MuJoCo, Newton

### Purpose of a Comparative Framework

No single physics engine dominates every robotics simulation use case; each engine reflects deliberate design tradeoffs among simulation speed, contact/friction accuracy, GPU parallelism, ease of integration with specific description formats, and target application (game physics, offline research, real-time reinforcement learning at scale). Understanding these tradeoffs is necessary for selecting an appropriate engine for a given robotics simulation task, since engine choice has pipeline-wide consequences for description format compatibility, achievable simulation throughput, and contact-model fidelity.

### PhysX (NVIDIA)

**PhysX** is NVIDIA's proprietary physics engine, originally developed for game physics and later extended with GPU-accelerated rigid body and particle simulation capabilities, now serving as the default physics backend within NVIDIA Isaac Sim and the broader Omniverse ecosystem.

**Key Points**

- PhysX's GPU-accelerated rigid body pipeline allows simulating large numbers of parallel environment instances simultaneously on a single GPU — a capability directly exploited by Isaac Gym-style massively parallel reinforcement learning training, where thousands of independent simulated robots run concurrently to accelerate sample collection.
- As a mature, long-standing engine originally built for real-time game physics, PhysX emphasizes robustness and performance across a very broad range of scene types (rigid bodies, cloth, particles, vehicles), rather than specializing narrowly in the contact-rich manipulation dynamics that some robotics-focused engines prioritize. [Inference: this breadth-versus-specialization characterization reflects PhysX's general design lineage rather than a fixed limitation, since NVIDIA has continued extending PhysX's robotics-relevant capabilities]
- Tight integration with USD (via Omniverse/Isaac Sim) makes PhysX a natural choice for pipelines already centered on USD-based scene description, though this same tight coupling makes it less commonly used as a standalone engine outside the NVIDIA ecosystem compared to engine-agnostic alternatives like Bullet or ODE.

### Bullet Physics

**Bullet** is a long-established, open-source, general-purpose physics engine widely used across robotics, gaming, film, and visual effects, and historically a common physics backend choice within Gazebo and other ROS-adjacent simulation tools.

**Key Points**

- Bullet implements a sequential-impulse (Projected Gauss-Seidel-style) iterative constraint solver, as covered under constraint solvers, making it representative of the mainstream real-time iterative-solver approach rather than an outlier architecture.
- Its broad, general-purpose design and long-standing open-source availability have made it a common default or interchangeable backend option within multiple robotics simulation frameworks (historically including Gazebo, and PyBullet as a popular Python-accessible interface for robotics research and reinforcement learning), rather than being tied to any single proprietary ecosystem.
- Bullet is generally considered adequate but not best-in-class for high-fidelity contact-rich manipulation compared to more specialized engines such as MuJoCo, reflecting its design lineage as a broadly capable general-purpose engine rather than one optimized specifically for precise robotic contact dynamics. [Inference: relative fidelity comparisons between engines are somewhat task- and configuration-dependent, and Bullet's suitability varies by specific application]

### ODE (Open Dynamics Engine)

**ODE** is one of the older open-source rigid body physics engines still in active use, historically significant as an early widely-adopted option for robotics and game physics simulation, and historically available as one of Gazebo's selectable physics backends alongside Bullet.

**Key Points**

- ODE uses a maximal-coordinate formulation with an LCP-based constraint solver, conceptually similar in solver philosophy to Bullet, though the two engines have diverged in implementation details, performance characteristics, and feature sets over their respective development histories. [Inference: the precise current feature and performance differences between ODE and Bullet require checking each project's current documentation, since both have continued independent development]
- ODE's relatively long history and open-source availability have made it a common baseline or legacy option in older robotics simulation tooling, though newer robotics-focused pipelines increasingly favor more actively developed alternatives with stronger GPU acceleration or contact-fidelity characteristics. [Inference: the degree to which ODE remains actively chosen for new projects versus being primarily a legacy option is difficult to state precisely without current adoption data]

### DART (Dynamic Animation and Robotics Toolkit)

**DART** is an open-source physics engine originating from robotics and computer animation research, distinguished by its use of **generalized (reduced) coordinates** and Lagrangian/Featherstone-style articulated-body dynamics formulations rather than the maximal-coordinate approach common in Bullet and ODE.

**Key Points**

- DART's generalized-coordinate foundation makes it particularly well-suited to simulating articulated robots (serial-chain manipulators, legged robots) with exact joint-constraint satisfaction by construction, aligning closely with the generalized-coordinates concepts covered under Lagrangian mechanics and kinematics, rather than requiring iterative constraint solving to maintain joint validity.
- DART has been used as a research-oriented engine in robotics and biomechanics/animation contexts requiring accurate articulated dynamics, and serves as one of the selectable physics backends within some robotics simulation frameworks (including certain Gazebo configurations). [Unverified: DART's current adoption breadth and specific integration status across current robotics tooling should be checked against current project documentation, since simulation-tool backend support evolves over time]

### MuJoCo

**MuJoCo** (Multi-Joint dynamics with Contact), now maintained by Google DeepMind and released as open source, is a physics engine specifically designed around fast, stable, and (to a significant degree) differentiable simulation of contact-rich articulated systems, using its own smooth/regularized contact formulation as covered under constraint solvers.

**Key Points**

- MuJoCo uses generalized coordinates (similar in spirit to DART) combined with a distinctive smooth contact model that avoids hard complementarity conditions, favoring numerical smoothness and simulation speed — a design philosophy explicitly oriented toward the needs of reinforcement learning research, where very large numbers of simulation steps must be run efficiently and reliably without numerical failures interrupting long training runs.
- MJCF, MuJoCo's native description format (covered under scene description languages), is tightly coupled to the engine's specific modeling assumptions, meaning models are frequently authored natively in MJCF or converted from URDF, with some manual reconciliation of joint types and dynamics parameters typically required after conversion.
- MuJoCo has become a dominant choice specifically within academic and industrial reinforcement learning research for locomotion and manipulation benchmarks, reflecting its speed and stability advantages for that specific workload, though this specialization is distinct from (and not necessarily a strict advantage over) other engines' strengths in different contexts, such as massively parallel GPU environment instancing or broad general-purpose scene compatibility. [Inference: "dominant" reflects general research-community adoption patterns rather than a universal or exclusive claim]

### Newton

**Newton** is a GPU-accelerated, open-source physics engine built on NVIDIA Warp and OpenUSD, co-developed by NVIDIA, Disney Research, and Google DeepMind, designed to handle contact-rich manipulation and locomotion tasks including deformable and soft-body interactions such as cloth and delicate objects. The project was contributed to the Linux Foundation's collaborative project portfolio as an open source initiative supporting multiple physics solvers within an extensible architecture. [nvidia](https://developer.nvidia.com/blog/?p=113754)[appdevelopermagazine](https://appdevelopermagazine.com/linux-foundation-unveils-newton-to-boost-robot-learning/amp/)

**Key Points**

- Newton integrates directly into NVIDIA Isaac Sim as a compatible, GPU-accelerated physics backend operating alongside PhysX, rather than replacing it — Isaac Sim provides the simulation environment in which Newton runs, with Isaac Lab then using that environment for scaled robot learning. [nvidia](https://perspectives.nvidia.com/isaac-sim/newtons-integration-isaac-sim-and-isaac-lab/)
- Newton's extensible architecture includes the Kamino solver, purpose-built to handle complex closed-chain mechanisms such as robots with parallel linkage kinematics — for example, multi-link walking robots whose leg kinematics include several closed loops each, addressing a class of mechanism (closed kinematic loops) that generalized-coordinate engines such as DART and MuJoCo have historically found more challenging than maximal-coordinate approaches. [nvidia](https://developer.nvidia.com/blog/?p=113754)
- Toyota Research Institute, developer of the Drake physics engine, is partnering with Newton to advance solver development and contact modeling capabilities, reflecting cross-engine research collaboration rather than Newton operating in isolation from the broader physics-engine research community. [appdevelopermagazine](https://appdevelopermagazine.com/linux-foundation-unveils-newton-to-boost-robot-learning/amp/)
- As a comparatively recent entrant (reaching a 1.0 general-availability milestone in 2026) with an explicit design goal of combining GPU-accelerated speed with high contact-fidelity simultaneously — a combination other engines have historically had to trade off against each other — Newton's practical adoption footprint, long-term stability characteristics, and precise performance advantages relative to the more established engines above are still emerging. [Unverified: since Newton is very recently released relative to this reference material's currency, its comparative performance and stability profile against the established engines above should be verified against current documentation and benchmarks before relying on specific claims]

### Comparative Summary

| Engine | Coordinate Formulation | GPU Acceleration | Native Format Affinity | Primary Strength |
| --- | --- | --- | --- | --- |
| PhysX | Maximal (with GPU rigid body pipeline) | Yes, mature | USD (via Omniverse/Isaac Sim) | Broad scene types, massively parallel RL instancing |
| Bullet | Maximal | Limited/partial | Engine-agnostic, widely embedded | General-purpose, long-standing ROS/Gazebo ecosystem presence |
| ODE | Maximal | No (traditionally CPU-based) | Engine-agnostic, legacy Gazebo backend | Long-established open-source baseline |
| DART | Generalized (Featherstone-style) | No (traditionally CPU-based) | Engine-agnostic | Exact articulated joint-constraint satisfaction |
| MuJoCo | Generalized | Partial (increasing over time) | MJCF (native) | Fast, stable, contact-rich RL-oriented simulation |
| Newton | Multi-solver (including closed-loop-capable Kamino) | Yes, GPU-native (Warp-based) | OpenUSD (native) | GPU speed combined with high-fidelity contact/soft-body dynamics |

```mermaid
flowchart TD
    A["Physics Engine Selection"] --> B{"Primary Requirement?"}
    B -->|"Massively parallel RL, USD pipeline"| C["PhysX or Newton"]
    B -->|"General-purpose, broad ROS/Gazebo compatibility"| D["Bullet or ODE"]
    B -->|"Exact articulated dynamics, closed-form joint constraints"| E["DART"]
    B -->|"Fast, stable contact-rich RL research"| F["MuJoCo"]
    B -->|"GPU speed + soft-body/deformable + closed-chain mechanisms"| G["Newton"]
```

### Practical Selection Considerations

**Key Points**

- Engine choice is frequently constrained by the surrounding tooling ecosystem rather than being a fully independent decision: a project already built around ROS/Gazebo has historically gravitated toward Bullet, ODE, or DART as selectable backends, while a project built around NVIDIA Isaac Sim naturally gravitates toward PhysX or Newton, and pure RL research code frequently defaults to MuJoCo given its dominance in published locomotion/manipulation benchmarks. [Inference: these are general ecosystem tendencies rather than strict technical requirements, since format conversion and cross-engine compatibility layers do exist]
- The tradeoff between generalized-coordinate engines (DART, MuJoCo) and maximal-coordinate engines (Bullet, ODE, PhysX) recurs across this entire comparison: generalized coordinates offer exact constraint satisfaction and often better performance for tree-structured serial-chain robots, while maximal coordinates (or hybrid/multi-solver approaches like Newton's Kamino) more naturally accommodate closed kinematic loops and arbitrary object interactions without specialized loop-closure handling.
- Because this is a rapidly evolving space — particularly with Newton's very recent general availability and its explicit multi-solver, extensible architecture — engineers selecting an engine for a new robotics simulation project should verify current benchmarks, solver maturity, and community/ecosystem support directly against each project's current documentation and release notes rather than relying solely on a fixed comparative snapshot. [Inference: this caution is warranted given the specific rapid recent development activity around Newton relative to the other, more established engines discussed]

**Related Topics**

- Role of a physics engine in a simulation pipeline
- Constraint solvers and iterative methods (LCP vs. smooth/differentiable formulations)
- GPU-accelerated parallel simulation and massively parallel RL training (Isaac Gym-style)
- Generalized vs. maximal coordinate articulated dynamics
- Scene description languages (URDF, SDF, USD, MJCF) and engine format affinity
- Sim-to-real transfer and contact-model fidelity requirements
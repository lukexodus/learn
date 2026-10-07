## OpenUSD and Universal Scene Description for Robotics

<syllabot_broad_topic/>

### Overview

OpenUSD (Universal Scene Description) is a 3D scene description architecture originally created by Pixar for film production, open-sourced and since extended to become a dominant scene/asset interchange format for robotics simulation, most notably as the native format underlying NVIDIA Omniverse and Isaac Sim. Unlike URDF, SDF, or MJCF — each designed primarily as a robot/scene *description* format for a specific simulator or ecosystem — USD's foundational design problem was **large-scale collaborative composition**: letting many contributors non-destructively layer, override, and reference content within massive scenes, a capability robotics has increasingly adopted for large digital-twin environments and multi-asset training scenes.

### Key Points

- USD's core architectural innovation is **composition**: scenes are built from layered, referenced, and overridable "layers" rather than a single flat description — a fundamentally different organizing principle from URDF/SDF/MJCF's single-tree-per-file model, aimed at solving concurrent multi-author editing and non-destructive overrides at scale.
- Physics behavior in USD is not baked into the core format but added via **schemas** — typed sets of attributes and relationships applied to prims (USD's basic scene-graph nodes) — with **UsdPhysics** as the standard, simulator-agnostic physics schema (rigid bodies, joints, articulations, collision, materials) and vendor-specific extensions (e.g., PhysX schemas) layered on top for simulator-specific tuning.
- USD represents **articulations** (jointed rigid-body mechanisms, i.e., robots) via `ArticulationRootAPI` applied at an appropriate point in the scene graph, with the articulation's tree structure determined by joint body0/body1 relationships rather than USD scene-graph hierarchy — echoing MJCF's separation of joint-as-DOF from parent-child connectivity, but here the physics tree and the file's organizational hierarchy are explicitly and formally decoupled.
- USD's role in robotics is increasingly as a **data-aggregation and interchange hub** — unifying CAD, URDF-derived kinematics, sensor models, and environment assets into one common representation for large-scale synthetic data generation and training — rather than as a from-scratch robot-authoring format competing directly with URDF for initial kinematic description.

### Composition Architecture

USD's foundational architecture differs from the single-file-tree model of URDF/SDF/MJCF in that a "scene" is assembled from multiple **layers** — separate files or in-memory layers that can be referenced, sublayered (stacked with override precedence), and non-destructively edited without modifying the original source content:

```mermaid
flowchart TD
    A["Base layer: robot geometry and kinematics (authored once)"] --> D["Composed USD Stage"]
    B["Override layer: user's per-scene pose/material tweaks"] --> D
    C["Reference layer: reused environment asset (e.g., warehouse shelf)"] --> D
    D --> E["Final composed scene as seen by consumer (Isaac Sim, Omniverse, etc.)"]
    F["Original base/reference layers remain unmodified"] -.non-destructive.-> D
```

This layering enables workflows specifically relevant to large-scale robotics simulation: an environment authored once (a warehouse, a kitchen) can be referenced into many different training scenes with per-scene object placement overrides, without duplicating or modifying the base environment asset — directly analogous in spirit to SDF's `<include>` model reuse, but generalized into a first-class, multi-layer composition system rather than a single reference-and-instantiate mechanism.

#### File Formats

USD provides a text-based format for direct editing (`.usda`), human-readable and diffable, and a binary-encoded format (`.usd`/`.usdc`) for higher performance and space optimization, with all aspects of USD also accessible through C++ or Python APIs — though typically not necessary for straightforward scene/robot authoring.

### Physics Representation via UsdPhysics Schemas

Physics behavior in a USD scene is described by schemas — typed sets of attributes and relationships applied to prims — and USD Physics Schema (UsdPhysics) is the standard, simulator-agnostic schema layer for annotating assets with physics: `PhysicsScene`, `PhysicsRigidBodyAPI`, `PhysicsCollisionAPI`, `PhysicsMassAPI`, `PhysicsMaterialAPI`, the joint types, and articulation APIs. This mirrors the same conceptual elements found across URDF/SDF/MJCF (rigid bodies, joints, collision geometry, mass properties, materials) but expressed as USD's applied-API-schema pattern rather than dedicated XML elements.

```mermaid
flowchart TD
    A["USD prim (scene graph node)"] --> B["PhysicsRigidBodyAPI: marks prim as a dynamic rigid body"]
    A --> C["PhysicsCollisionAPI: assigns collision geometry role"]
    A --> D["PhysicsMassAPI: explicit mass/inertia properties"]
    A --> E["PhysicsMaterialAPI: friction/restitution material properties"]
    F["Joint prims: FixedJoint, RevoluteJoint, PrismaticJoint, SphericalJoint, D6Joint"] --> G["body0/body1 relationships define connectivity"]
    G --> H["ArticulationRootAPI applied at appropriate scene-graph point"]
    H --> I["Reduced-coordinate articulation simulated by physics backend (e.g., PhysX)"]
```

#### Joints and Articulations

USD Physics defines standard joint types including fixed, revolute, prismatic, spherical, distance, and a general 6-DOF (D6) joint, alongside custom joint support. Critically, **an articulation's tree structure is defined solely by the joints' body0/body1 relationships — the USD scene-graph hierarchy has no effect on the articulation structure itself** (only on how the scene is parsed/organized), meaning prims may be organized in the file however is convenient for authoring without that organization dictating the physical kinematic tree — a more explicit and formal decoupling of "file organization" from "physical connectivity" than even MJCF's nested-body model provides, since MJCF's nesting *is* its connectivity mechanism, whereas USD's joint relationships stand entirely apart from prim nesting.

**ArticulationRootAPI**, applied to a scene-graph node, marks the subtree rooted there for inclusion in one or more reduced-coordinate articulations. Reduced-coordinate simulation (where the articulation's configuration is determined by its root body pose and joint angles rather than the independent world pose of every link) typically yields higher fidelity than simulating each link as an independently-constrained rigid body, since it has zero joint error by design and handles large mass ratios between jointed bodies more robustly — directly relevant to the mass-ratio-extreme solver instability discussed under contact simulation failure modes, since reduced-coordinate articulation formulation sidesteps that particular failure mode by construction rather than requiring the numerical mitigations (regularization, careful conditioning) needed in a maximal-coordinate rigid-body-plus-constraints formulation.

For a fixed-base articulation (e.g., a robot arm bolted to the floor), the root API is applied either to the fixed joint connecting the articulation base to the world, or to an ancestor of that fixed joint in the USD hierarchy; for a floating-base articulation (a mobile or legged robot), the root API is applied directly to the root link instead.

#### Extended, Simulator-Specific Schemas

Beyond the standard UsdPhysics layer, simulator/runtime-specific schemas extend it with additional tuning parameters not part of the core cross-vendor specification — for example, PhysX-specific schemas add solver and GPU settings, continuous-collision-detection and sleep-threshold configuration, and contact/rest-offset parameters, shipped as separate schema layers so that the core UsdPhysics representation remains simulator-agnostic while simulator-specific behavior is still fully expressible for those consuming the extended layer. This layered-schema approach is architecturally similar in motivation to URDF's `<gazebo>` extension-tag pattern (core format plus simulator-specific additions) but implemented through USD's native applied-schema mechanism rather than an ad hoc XML extension convention.

### USD's Role in Robotics Pipelines

#### Data Ingestion and Aggregation

A primary practical role for USD in current robotics workflows is as a **data ingestion and aggregation hub**: unifying fragmented CAD files, URDF-described robot kinematics, sensor models, and environment/IoT data into one common, simulation-ready representation — serving as a gateway format that lets assets originally authored in disparate tools and formats be combined into a single coherent scene for downstream simulation, synthetic data generation, or training.

```mermaid
flowchart TD
    A["CAD design files"] --> E["USD ingestion / conversion"]
    B["URDF robot kinematics"] --> E
    C["Sensor models"] --> E
    D["Environment assets (warehouse, scene geometry)"] --> E
    E --> F["Unified USD stage"]
    F --> G["Isaac Sim / Omniverse simulation, synthetic data generation, RL training"]
```

This ingestion role is distinct from USD being the *original authoring format* for a robot's kinematics — a robot is still commonly designed and initially described in URDF (leveraging its mature ROS tooling ecosystem for control, planning, and visualization), then converted or ingested into USD specifically for large-scale simulation, rendering, and synthetic-data pipelines where USD's composition and asset-reuse strengths are most valuable.

#### Scale and Composition for Training Environments

USD's composition system is specifically suited to building environments that scale to very large numbers of referenced objects for varied training scenarios — non-destructively assembling many instances of reused assets (shelving units, props, robot variants) across a large scene without duplicating the underlying asset data, which is directly relevant to reinforcement-learning and synthetic-data-generation workloads that require large numbers of scene variations for domain randomization (as discussed under deformable-object manipulation and sim-to-real transfer).

#### Standardization Efforts

Given USD's growing role as a robotics interchange format, community and industry standardization work has emerged specifically to define conventions for robotics asset interoperability — establishing schema and profile conventions so a single USD-authored asset (a robot, a sensor, an environment prop) behaves consistently across different consuming tools and simulators, addressing the same fragmentation concern that motivated URDF's original standardization within the ROS ecosystem, but now at the broader, cross-simulator USD level.

[Unverified] The specific governance body, schema conventions, and adoption status of any particular robotics-specific USD standardization effort are actively evolving; current details should be verified against the relevant standards body's published documentation rather than assumed stable, given the pace of change in this space.

### Comparison: USD vs. URDF/SDF/MJCF

| Aspect | URDF | SDF | MJCF | USD |
| --- | --- | --- | --- | --- |
| Primary origin/purpose | ROS robot kinematic description | Gazebo world/model simulation description | MuJoCo native model format | Pixar film production; adopted for large-scale scene composition |
| Core organizing principle | Single-tree link/joint XML | World containing models, inline or included | Nested body XML tree | Layered, referenced, composable scene graph ("layers" and "prims") |
| Physics representation | Native geometry/inertial elements | Native `<surface>` contact parameters | Native joint/geom/solref-solimp elements | Applied API schemas (UsdPhysics + vendor extensions) |
| Kinematic tree vs. file structure | Tree structure IS the file structure | Joint parent/child by name reference | Nesting largely defines connectivity | Explicitly decoupled — joint body0/body1 relationships define the physics tree independent of prim hierarchy |
| Multi-author/large-scene collaboration | Not a design goal | Limited (world composition via include) | Not a design goal | Core design goal (non-destructive layering, overrides) |
| Primary robotics ecosystem | ROS (MoveIt, ros2_control, RViz) | Gazebo | MuJoCo, Isaac Lab (RL) | NVIDIA Omniverse, Isaac Sim, cross-vendor 3D content tools (Apple, Adobe, Autodesk) |

### Practical Workflow Considerations

- **Units and scale**: one of the most important considerations when working with USD for robots in a physics runtime is ensuring consistent scene units (USD supports flexible unit conventions per-stage), since a mismatch between a robot asset's authored units and the consuming physics runtime's assumptions is a common and easily-overlooked source of scale-related simulation errors — directly analogous in consequence, though different in root cause, to the mass-ratio and stiffness-scale numerical concerns discussed under general contact simulation failure modes.
- **Conversion fidelity from URDF**: as with SDF, converting an existing URDF-authored robot into USD (to leverage USD-based simulation/rendering pipelines) carries the same general fidelity-preservation concerns raised for URDF-to-SDF conversion — verifying that inertial properties, joint limits, and collision geometry survive the conversion process as intended is a standard practical validation step.
- **Choosing UsdPhysics vs. vendor-extended schemas**: authoring against the base UsdPhysics schema maximizes cross-tool portability, while adopting vendor-specific extended schemas (PhysX-specific tuning) trades some of that portability for access to simulator-specific fidelity/performance features — a decision to make deliberately based on whether the asset needs to remain simulator-agnostic or is being authored for a specific target pipeline.

### Related Topics

- URDF structure and best practices (common source format for USD ingestion)
- SDF world and model description files (comparison of composition/reuse mechanisms)
- MJCF format for MuJoCo-based models (comparison of joint-vs-hierarchy decoupling)
- Reduced-coordinate vs. maximal-coordinate articulation formulations
- Domain randomization and large-scale synthetic data generation for robot learning
- NVIDIA Isaac Sim and Omniverse simulation pipeline architecture
## Exporting CAD models for simulation and rendering

### Overview

Exporting CAD models for simulation and rendering is the process of translating parametric, engineering-focused CAD data into formats that downstream simulators and renderers can consume efficiently — geometry, materials, hierarchy, physics metadata, and (where relevant) animation. Most 3D pipelines export from CAD to intermediate formats like glTF, FBX, or OBJ, while most modern robotics simulators — NVIDIA Isaac Sim, Omniverse, and other USD-native runtimes among them — expect OpenUSD as their native scene format, so the conversion step between CAD output and simulator input is where pipelines most commonly lose time, fidelity, or physics metadata if not handled deliberately.

### Two Distinct Export Targets: Simulation vs. Rendering

CAD export requirements diverge depending on the downstream use:

- **Simulation-oriented export** prioritizes correct mass properties, collision geometry, joint/kinematic structure, and physically accurate scale/units over visual detail. A simulator needs to know how a part behaves physically, not how it looks under studio lighting.
- **Rendering-oriented export** prioritizes visual fidelity: PBR (physically based rendering) materials, texture maps, and high-polygon-count geometry for photorealistic output, typically used for synthetic data generation, marketing visualization, or digital-twin walkthroughs.

A production pipeline commonly authors **both** a simplified simulation representation and a higher-fidelity visual representation from the same source CAD, rather than trying to force one export to serve both purposes.

### Common Export Format Landscape

| Format | Geometry | PBR materials | Physics metadata | Scene hierarchy | Typical role |
| --- | --- | --- | --- | --- | --- |
| **glTF/GLB** | Triangles + UVs | Native (PBR core) | Only via extensions | Native | Cleanest source format for rendering-oriented pipelines |
| **FBX** | Triangles/polygons | Vendor-specific extensions | Not standard | Native | Widely supported by game engines and simulation tools, but proprietary and lossy outside Autodesk tooling |
| **OBJ** | Triangles/polygons | Lambert/Phong only | Not supported | Flat by default | Universal geometry exchange; loses materials, hierarchy, physics |
| **STEP** (ISO 10303) | Precise solid/B-rep geometry | Not applicable | Not supported | Assembly structure preserved | CAD-to-CAD interchange, dimensionally precise |
| **STL** | Triangulated mesh | None | None | None | 3D printing and simple mesh exchange |
| **URDF/SDF** | Referenced meshes (visual + collision) | Basic | Joint types, limits, inertials | Kinematic tree | ROS-ecosystem robot description |
| **OpenUSD (.usd/.usda/.usdc/.usdz)** | Full solid/mesh support | Full PBR + MaterialX | USDPhysics schemas (CollisionAPI, RigidBodyAPI, mass properties) | Native, scalable (layers, references) | Emerging cross-tool standard for simulation + rendering combined |

The practical implication of format capability differences: glTF is generally the cleanest source format for rendering-focused conversion, FBX is widely supported but its proprietary nature makes non-Autodesk conversions lossy, and OBJ is fine for raw geometry but loses everything else — materials, hierarchy, and physics metadata alike.

### Export Pipeline Architecture

```mermaid
flowchart TD
    A[Source CAD Assembly] --> B{Export Target}
    B -->|CAD interchange| C[STEP - precise B-rep geometry]
    B -->|Robotics/ROS| D[URDF/SDF - kinematic + basic physics]
    B -->|Rendering/game engine| E[glTF/GLB or FBX - PBR materials]
    B -->|USD-native simulator| F[OpenUSD - full scene + physics]
    C --> G[CAD-to-CAD reimport, dimensional interchange]
    D --> H[ROS / Gazebo / MuJoCo / PyBullet]
    E --> I[Conversion Tooling: Omniverse, Blender, CLI, AI-automated]
    I --> F
    D --> J[URDF Importer]
    J --> F
    F --> K[Isaac Sim / Omniverse-based Simulation]
    F --> L[RTX Photorealistic Rendering]
    F --> M[SimReady Validation: CollisionAPI, RigidBodyAPI, joint hierarchy, mass properties]
```

### CAD → OpenUSD: Practical Conversion Paths

For a CAD asset (STEP, Fusion 360, or similar) headed toward a USD-native simulator, the general guidance is to export to OpenUSD via an appropriate conversion path before validating simulation-readiness. Several conversion paths exist depending on the source format already in hand:

- **Already in OpenUSD** — validate directly against target simulator requirements.
- **URDF source** — import into USD using a dedicated URDF Importer Extension rather than hand-authoring USD physics schemas from scratch.
- **MJCF source** — similarly converted via a defined conversion pattern into SimReady-conformant USD.
- **CAD source (STEP, Fusion 360, etc.)** — exported to OpenUSD through CAD-specific export tooling or an intermediate format (glTF/FBX/OBJ) plus a subsequent USD conversion step, since most CAD tools do not natively write USD.

**Conversion methods for GLTF/FBX/OBJ → OpenUSD** commonly fall into four categories: using Omniverse's own import/conversion tooling, using Blender as an intermediate conversion hub, command-line conversion utilities, and increasingly, AI-automated conversion assistants that handle format-specific quirks automatically.

### SimReady Validation as a Post-Export Step

Once a CAD-derived asset reaches OpenUSD, validation against a simulation-readiness specification is a recommended step before it is trusted in a physics pipeline. A roboticist or robot software engineer can run validation rules against OpenUSD assets to confirm correct `CollisionAPI`, `RigidBodyAPI`, joint hierarchies, and mass properties before loading into a simulation application, catching USD-level problems before runtime rather than during a live simulation session. This distinction matters because an asset can be visually correct and hierarchically well-formed while still being physically invalid (missing collision geometry, zero/incorrect mass, malformed joint hierarchy) — problems that only a physics-aware validation pass, not a visual inspection, will catch.

### CAD → URDF: A Persistently Imperfect Path

Direct CAD-to-URDF export tooling (e.g., SolidWorks' URDF exporter) is widely used but is commonly described by practitioners as requiring post-processing to produce a fully correct URDF. Reported real-world issues include joint frames ending up rotated incorrectly (often traced to copy-pasted symmetric parts, such as mirrored leg assemblies, where axis orientation wasn't correctly re-derived) and meshes that are not exported properly and require manual re-linking or re-export. Open-source alternatives to vendor-specific exporters exist and are often preferred specifically to avoid dependency on commercial CAD tooling for this step, though maturity and coverage vary by tool and CAD source system.

**Key Points**

- Treat any automated CAD-to-robot-description export as a **first draft**, not a final artifact — visually inspect joint axes and mesh placement in the target simulator before trusting the export.
- Mesh export correctness (especially for mirrored/symmetric assemblies) deserves particular scrutiny, since axis and orientation errors in these cases are a recurring, easy-to-miss failure mode.
- Where available, open-source or vendor-neutral export tooling reduces dependency risk compared to relying solely on a single commercial CAD vendor's exporter.

### Geometry Simplification for Simulation-Grade Export

Automated asset-pipeline workflows increasingly separate visual and collision geometry as a first-class export step: simplifying complex CAD assembly geometry into optimized collision meshes while preserving precise mass and inertia properties, producing simulation-ready digital twins with significantly reduced manual rigging effort compared to fully manual preparation. This reflects a broader industry framework in which OpenUSD serves as the shared interoperability layer, RTX-class rendering handles visual/sensor simulation fidelity, and a physics layer (e.g., PhysX or GPU-accelerated physics engines) handles scalable simulation — with each stage consuming the same underlying asset data rather than maintaining separate, drifting copies.

### Common Pitfalls

- **Assuming one export serves both rendering and simulation** — a single high-polygon, texture-rich export intended for photorealistic rendering is typically the wrong input for physics simulation collision geometry, and vice versa; author or derive both deliberately.
- **Losing physics metadata through lossy intermediate formats** — OBJ and, to a lesser extent, FBX either don't support or only partially support physics-relevant metadata (collision flags, mass properties); routing an export through these formats en route to a physics-aware target can silently drop information that must be re-added manually.
- **Trusting automated CAD-to-URDF exporters without validation** — as documented practitioner experience shows, exported joint frames and meshes can be subtly wrong (particularly for mirrored/symmetric parts) even when the export process completes without errors.
- **Skipping SimReady-style validation before runtime** — visually plausible USD assets can still contain malformed physics schemas (missing `CollisionAPI`/`RigidBodyAPI`, incorrect joint hierarchies, wrong mass properties); a validation pass catches these before they manifest as confusing runtime simulation bugs.
- **Ignoring unit and coordinate-frame conventions across the export chain** — each format and tool in a CAD → intermediate → USD/URDF pipeline may assume different default units or up-axis conventions; verify consistency end-to-end rather than only at the final import step.

**Related Topics**

- CAD fundamentals for mechanical assemblies (source data quality for export)
- OpenUSD, SimReady, and the OpenUSD Exchange SDK for cross-tool interoperability
- Cross-simulator model portability and benchmarking (URDF/MJCF/USD conversion tooling)
- Collision geometry generation and convex decomposition for simulation
- PBR material authoring and MaterialX for photorealistic rendering pipelines
- Synthetic data generation and domain randomization pipelines (downstream consumer of rendering-grade exports)
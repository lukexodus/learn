## Photogrammetry and 3D scanning for real-world asset capture

### Overview

Photogrammetry and 3D scanning are techniques for converting real-world objects, environments, or structures into digital 3D representations, as an alternative to manually modeling assets in CAD or DCC (digital content creation) software. For simulation and robotics purposes, this matters because it lets teams capture the exact geometry, appearance, and scale of real objects and environments — a factory floor, a specific warehouse shelving unit, a target manipulation object — rather than approximating them by hand, improving both visual fidelity for perception training and dimensional accuracy for physics simulation.

### Core Capture Methods

Four capture methods dominate current practice, each producing a different kind of output and suited to different downstream uses: the deliverable decides the method, not the other way around — pick what is being built first, and the capture method follows from that; choosing the technology before defining the deliverable is described as the most common and most expensive mistake in commissioning 3D capture work.

- **Traditional photogrammetry (Structure from Motion, SfM)** — reconstructs 3D geometry from a set of overlapping 2D photographs, producing an editable polygonal mesh with texture maps. Photogrammetry gives an editable mesh — the right call when the output has to enter a 3D pipeline (game, film, product visualization) or needs to be measured and modified, making it the natural fit for CAD-adjacent and simulation asset pipelines that require conventional mesh-based collision and visual geometry.
- **LiDAR scanning** — uses laser time-of-flight or phase-based ranging to directly capture point-cloud geometry, often producing higher dimensional accuracy than image-based methods, particularly at larger scales (buildings, terrain) or in low-texture environments where photogrammetry struggles.
- **Neural Radiance Fields (NeRF)** — Neural Radiance Fields, since their introduction in 2020, have gained significant attention due to their capability to generate high-fidelity reconstructions from multi-view imagery, representing a scene as a continuous neural network (MLP) rather than explicit geometry, enabling photorealistic novel-view synthesis but with comparatively heavy rendering cost and limited direct mesh extractability.
- **3D Gaussian Splatting (3DGS)** — introduced in 2023, proposes an alternative explicit scene representation based on a collection of anisotropic Gaussian primitives optimized directly in 3D space, allowing efficient rendering and scalable modeling of complex scenes while maintaining high visual quality. Unlike traditional 3D modeling based on polygonal meshes, or NeRF's neural-network scene approximation, Gaussian Splatting represents a scene as a collection of millions of 3D Gaussian distributions (ellipsoids), enabling real-time rendering — commonly exceeding 100 FPS — while preserving strong visual fidelity, addressing a major performance bottleneck found in earlier view-synthesis methods.

### Capture Method Comparison

| Method | Output type | Editability | Dimensional accuracy | Rendering speed | Best fit |
| --- | --- | --- | --- | --- | --- |
| Photogrammetry (SfM) | Editable polygon mesh + textures | High | Good (scale-dependent on markers/references) | Standard real-time mesh rendering | Assets entering a conventional 3D/simulation pipeline requiring editing or measurement |
| LiDAR scanning | Point cloud (often meshed downstream) | Moderate | Very high, especially at scale | Depends on downstream processing | Survey-accurate as-built models, large structures, low-texture scenes |
| NeRF | Implicit neural volumetric representation | Low | Moderate | Slower, MLP-dependent rendering | Photoreal novel-view synthesis where mesh extraction isn't the goal |
| 3D Gaussian Splatting | Explicit Gaussian primitive cloud | Low-moderate (emerging meshing methods) | Moderate-high | Very fast (real-time, 100+ FPS) | Photoreal, real-time capture; VR/AR walkthroughs; live-feeling reconstructions |

### Capture-to-Simulation Pipeline

```mermaid
flowchart TD
    A[Real-world object / scene] --> B{Capture Method}
    B -->|Photos, overlapping views| C[Photogrammetry / SfM]
    B -->|Laser ranging| D[LiDAR Scan]
    B -->|Multi-view images| E[NeRF Training]
    B -->|Multi-view images| F[3D Gaussian Splatting]
    C --> G[Editable Polygon Mesh + Textures]
    D --> H[Point Cloud]
    E --> I[Implicit Volumetric Representation]
    F --> J[Gaussian Primitive Cloud]
    G --> K[Mesh Cleanup / Retopology / Simplification]
    H --> K
    J --> L[Meshing / MILo-style splat-to-mesh conversion - emerging]
    K --> M[Collision Geometry Generation]
    K --> N[Visual/Render Geometry]
    M --> O[Simulator Import: URDF/SDF/USD]
    N --> O
    L --> P[Photoreal Rendering / Perception Training Environments]
    I --> P
    O --> Q[Physics Simulation]
```

### Robotics and Simulation Applications

- **Perception training environments** — companies developing autonomous vehicles need substantial data to test perception algorithms; Gaussian Splatting can reconstruct real city blocks from sensor data, creating a photorealistic simulation environment in which vision models can be tested to ensure they correctly identify hazards in complex 3D scenarios, illustrating a direct pipeline from real-world capture to synthetic perception-training environments.
- **Real-time robotic vision** — reconstruction techniques originally developed for offline scene capture are increasingly being adapted for real-time robotic vision applications, bridging the gap between robotic perception and natural 3D scene understanding as capture and rendering speeds improve.
- **Cultural heritage and complex-geometry reconstruction** — recent comparative research evaluates different 3DGS methods specifically for complex geometry and less-cooperative surfaces relative to standard SfM/photogrammetry procedures, including emerging meshing methods (such as Mesh-in-the-Loop Gaussian Splatting) that convert Gaussian splat representations into traditional meshes for detailed and efficient surface reconstruction — relevant to robotics teams needing to convert splat captures into simulator-compatible geometry.
- **Reality-capture asset fusion** — practical field workflows increasingly fuse multiple capture sources (e.g., drone aerial surveys combined with ground-level scans) into a single unified 3DGS model, useful for capturing large environments (warehouses, outdoor facility yards) at both macro and detail scale for digital-twin and simulation use.

### Choosing a Capture Method for a Simulation Asset

**Key Points**

- **If the asset must enter a physics simulation with collision geometry and mass properties**, photogrammetry (producing an editable mesh) or LiDAR (producing a precise point cloud, then meshed) are currently the more direct paths, since simulators generally expect explicit mesh or primitive collision geometry rather than implicit neural or splat representations.
- **If the goal is a photoreal visual/perception-training environment** where the robot's control policy doesn't need to physically interact with fine capture detail, Gaussian Splatting or NeRF-based reconstructions can deliver higher visual fidelity per unit of capture effort, particularly for large or complex environments.
- **Survey accuracy requirements favor LiDAR.** Applications needing precise, verifiable real-world scale and dimensional accuracy (facility digital twins used for physical clearance checks, as-built validation) generally warrant LiDAR capture over purely image-based methods, especially at building or site scale.
- **Hybrid capture is increasingly common.** Combining methods — e.g., LiDAR for structural accuracy plus photogrammetry or splatting for visual detail — is an established practice for complex or large-scale environments rather than an edge case.

### Common Pitfalls

- **Choosing the capture technology before defining the deliverable** — this is explicitly identified as the most common and costly mistake in commissioning 3D capture work; the target use (editable simulation asset vs. photoreal walkthrough vs. survey-accurate as-built model) should determine the method, not vendor preference or technology trendiness.
- **Assuming Gaussian Splatting or NeRF output is directly simulation-ready** — both are primarily rendering/view-synthesis representations; converting them into physics-usable collision and mass-property data typically requires an additional meshing step (e.g., emerging splat-to-mesh methods), which is not yet as mature or standardized as traditional photogrammetry mesh output.
- **Underestimating capture conditions' effect on reconstruction quality** — poor lighting, insufficient view overlap, reflective or low-texture surfaces, and motion during capture all degrade reconstruction quality across all four methods, though the specific failure modes differ (e.g., photogrammetry struggles more with low-texture surfaces, LiDAR is comparatively more robust to this).
- **Neglecting scale calibration** — image-based methods (photogrammetry, NeRF, 3DGS) reconstruct geometry in an arbitrary or relative scale unless calibrated with known reference measurements or markers; a mismatch here produces a visually correct but physically incorrectly scaled asset, silently breaking downstream physics simulation.
- **Treating splat/NeRF assets as drop-in mesh replacements in existing pipelines** — established simulation and rendering pipelines built around polygonal meshes generally cannot ingest raw Gaussian splat or NeRF representations without conversion or specialized rendering support, which can constrain which simulators or renderers a captured asset is actually usable in.

**Related Topics**

- Procedural environment and scene generation (complementary approach to real-world capture)
- Exporting CAD models for simulation and rendering (shared downstream mesh/collision pipeline)
- Mesh cleanup, retopology, and simplification for simulation-ready geometry
- Structure from Motion (SfM) fundamentals and multi-view camera calibration
- Digital twin creation from reality-capture data for industrial and facility simulation
- Splat-to-mesh conversion methods (e.g., Mesh-in-the-Loop Gaussian Splatting) for physics-compatible output
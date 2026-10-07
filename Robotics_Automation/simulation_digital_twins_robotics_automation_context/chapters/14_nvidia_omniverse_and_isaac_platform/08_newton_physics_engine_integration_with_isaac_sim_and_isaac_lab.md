## Newton physics engine integration with Isaac Sim and Isaac Lab

### Overview

Newton is a GPU-accelerated, extensible, and differentiable physics simulation engine designed for robotics, research, and advanced simulation workflows, built on top of NVIDIA Warp and integrating MuJoCo Warp. It is an open-source, community-driven project with contributions from NVIDIA, Google DeepMind, and Disney Research, managed through the Linux Foundation. Newton 1.0 GA was announced at NVIDIA GTC 2026, delivering an accelerated, production-ready foundation for dexterous manipulation and locomotion tasks. Within the Omniverse/Isaac ecosystem, Newton functions as an alternative, pluggable physics backend that developers can select alongside NVIDIA's existing PhysX SDK, targeting contact-rich manipulation and locomotion for industrial robotics.

### Position in the Isaac Stack

Newton integrates directly into NVIDIA Isaac Sim as a compatible, GPU-accelerated physics backend, operating at the Isaac Sim level alongside PhysX. Isaac Sim is the simulation framework where Newton runs — providing the physics environment that Isaac Lab can then use for scaled robot learning. In other words:

- **Isaac Sim** hosts the Newton solver as a swappable backend against a common OpenUSD scene description.
- **Isaac Lab** (the robot-learning framework built atop Isaac Sim) consumes whichever physics backend is active — PhysX or Newton — to run large-scale, parallelized reinforcement learning (RL) and imitation learning (IL) environments.

```mermaid
flowchart TD
    A[OpenUSD Scene: robot + environment description] --> B[Isaac Sim]
    B --> C{Physics Backend}
    C -->|Default| D[PhysX SDK]
    C -->|Alternative| E[Newton Engine]
    E --> F[NVIDIA Warp compute layer]
    E --> G[MuJoCo-Warp / XPBD / Featherstone / SemiImplicit solvers]
    B --> H[Isaac Lab]
    H --> I[Parallelized RL/IL Environments]
    I --> J[Trained Policy]
    J --> K[Sim-to-real deployment e.g. Unitree G1]
```

### Foundational Technologies

- **NVIDIA Warp** — Newton is powered by NVIDIA Warp, an open-source developer framework for building and accelerating data generation and spatial computing in Python; Warp supplies the GPU compute kernels underlying Newton's solvers.
- **OpenUSD** — OpenUSD's flexible data model and composition engine aggregates the data needed for describing robots and their surrounding environments, giving Newton, PhysX, and rendering a shared scene representation.
- **MuJoCo-Warp** — a GPU-ported version of the MuJoCo physics engine integrated into Newton; the Isaac Lab integration currently focuses primarily on the MuJoCo-Warp solver as its primary validated path.

### Solver Architecture

Newton provides high-performance simulation with multiple solver implementations, including **XPBD**, **MuJoCo (via MuJoCo-Warp)**, **Featherstone**, and **SemiImplicit**. In the Isaac Lab integration specifically, solvers are exposed through a common abstraction:

- **MJWarp Solver** — the primary, validated solver path.
- **Kamino Solver** — beta support on selected classic tasks.
- **VBD Solver** — an experimental solver for cloth and soft bodies, available through `isaaclab_contrib.deformable`, usable in coupled configurations (MJWarp + VBD or Featherstone + VBD).

Each solver is exposed as a small subclass of `NewtonManager`, which is the developer-facing abstraction for adding a new solver or a coupled solver within Isaac Lab's multi-backend architecture.

### Isaac Sim Integration Details

Isaac Sim integrates Newton through three key extensions, centered on:

- **`isaacsim.physics.newton`** — the Newton physics backend implementation, which:
  - Parses the USD stage from the scene and builds corresponding Newton simulation objects.
  - Synchronizes simulation state with **Fabric** (Omniverse's runtime data layer) for rendering and data access.
  - Provides a tensor-based API — `isaacsim.physics.newton.tensors` — compatible with NumPy, PyTorch, and Warp, enabling direct GPU-resident state read/write for RL training loops without CPU round-trips.

This architecture is intended to enable consistent simulation behavior between an original MJCF robot asset (natively MuJoCo) and its converted MJC-USD counterpart (running under Newton), reducing fidelity drift when porting MuJoCo-authored robot models into the Isaac/OpenUSD pipeline.

**Key Points**

- Newton integration in Isaac Sim is explicitly marked **experimental**; the API and features may change in future releases.
- Many Isaac Sim features and workflows that do not use the experimental core API are not yet supported with the Newton backend, though support is being actively developed release-over-release.
- The Newton backend has been validated only against a limited set of robots at present. [Unverified: exact robot/task coverage is release-dependent — consult the version-specific Isaac Sim physics documentation before committing a production workload to the Newton backend.]

### Isaac Lab Integration Details

This integration is available on the develop branch of Isaac Lab as part of Isaac Lab 3.0 Beta and is under active development; in later beta releases (3.0 Beta2) it is described as **beta and under active development** rather than purely experimental, reflecting rapid maturation. Only a focused, validated set of classic RL and flat-terrain locomotion reinforcement learning environments ships with the integration at this stage — broader manipulation and imitation-learning task coverage is planned but not yet complete.

**Cross-backend policy validation.** A notable validation milestone reported by NVIDIA: Newton simulation has been validated against PhysX by transferring learned policies from Newton to PhysX and vice versa, and a Newton-trained locomotion policy has been successfully deployed to a Unitree G1 humanoid robot — i.e., an actual sim-to-real transfer, not only a sim-to-sim comparison.

**Practical caveats during the beta phase:**

- Breaking changes and incomplete documentation should be expected while both Newton and the Isaac Lab integration are under heavy development.
- Official support and structured debugging assistance are expected to follow once the framework reaches an official release rather than during the beta window.

### Perceptive RL: Tiled Camera Sensor

Alongside physics, the Newton 1.0 GA release introduced a **Warp-based tiled camera sensor** supporting high-throughput simplified rendering with channels for RGB, depth, albedo, surface normals, and instance segmentation. Designed to scale vision-based RL policies, it enables end-to-end perceptive training pipelines to run on the NVIDIA DGX platform, with a ray-tracing-based rendering backend supporting multiple scene representations, including triangle meshes and Gaussian splats. This lets a single environment stack produce both physics state and batched visual observations across many parallel simulated environments for perceptive (vision-based) policy training.

### Example: Selecting Newton as the Physics Backend (Isaac Lab, conceptual)

```python
# Conceptual configuration snippet — refer to the version-pinned Isaac Lab
# release docs for exact class/argument names, as the API is in active beta.
from isaaclab.sim import SimulationCfg
from isaaclab_contrib.physics_backends.newton import NewtonManager, MJWarpSolverCfg

sim_cfg = SimulationCfg(
    physics_backend="newton",              # switch from default PhysX to Newton
    newton_solver=MJWarpSolverCfg(          # primary validated solver path
        substeps=4,
        solver_iterations=8,
    ),
)

# NewtonManager mediates USD stage parsing, Fabric state sync, and
# tensor-based state access (NumPy / PyTorch / Warp) for the RL loop.
manager = NewtonManager(sim_cfg)
```

**Example**

- Locomotion training workflows on flat terrain are the current reference use case for validating Newton within Isaac Lab, since they exercise contact-rich rigid-body dynamics (foot-ground contact) without yet requiring full deformable-object support.
- Soft-body/cloth handling (e.g., via the experimental VBD solver) is positioned as a forward-looking capability for manipulation tasks involving deformable materials, distinct from the currently validated locomotion path.

### When to Choose Newton vs. PhysX

| Consideration | PhysX (default) | Newton |
| --- | --- | --- |
| Maturity | Production-grade, long-standing Isaac Sim default | Experimental (Isaac Sim) / Beta (Isaac Lab) |
| Solver diversity | Single unified solver | Multiple solvers: XPBD, MuJoCo-Warp, Featherstone, SemiImplicit |
| Differentiability | Not differentiable | Differentiable simulation (research/RL gradient use cases) |
| MJCF/MuJoCo asset fidelity | Requires conversion, fidelity may drift | Designed for closer MJCF-to-USD behavioral consistency |
| Soft body / cloth | Mature PhysX deformable support | Experimental via VBD solver |
| Ecosystem governance | NVIDIA-owned | Linux Foundation, multi-org (NVIDIA, Google DeepMind, Disney Research) |
| Recommended use today | General production robotics simulation | Research, RL policy experimentation, contact-rich locomotion research |

### Common Pitfalls

- **Assuming full feature parity with PhysX** — many Isaac Sim workflows built on non-experimental core APIs are not yet supported under the Newton backend; verify feature coverage before migrating an existing PhysX-based project.
- **Building on beta APIs without pinning versions** — because breaking changes are expected during the beta phase, pin the exact Isaac Lab/Isaac Sim release and re-validate after any upgrade.
- **Mixing MJCF and native-USD asset expectations** — asset conversion pathways (MJCF → MJC-USD) are intended to preserve behavior, but discrepancies can appear until the Newton integration exits beta; benchmark converted assets against native MuJoCo behavior before trusting results.
- **Treating solver choice as interchangeable without testing** — the MJWarp solver is the only solver path currently described as fully validated for RL locomotion; Kamino and VBD carry weaker guarantees at this stage.

**Related Topics**

- NVIDIA Warp GPU compute framework fundamentals
- OpenUSD scene composition for robotics (stages, layers, schemas)
- Isaac Lab reinforcement learning environment design and manager-based task architecture
- PhysX SDK physics simulation in Isaac Sim (baseline comparison)
- Sim-to-real policy transfer methodology and validation benchmarks
- Tiled/batched perceptive sensor pipelines for vision-based RL at scale
- Deformable-body and cloth simulation techniques (VBD solver)
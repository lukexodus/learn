## Cross-simulator model portability and benchmarking

### Overview

Cross-simulator model portability is the practice of authoring, converting, and validating robot descriptions and scenes so they can move between simulation platforms — MuJoCo, Isaac Sim, Gazebo, PyBullet, CoppeliaSim, Webots, and others — without losing physical correctness. Benchmarking, in this context, is the complementary discipline of quantitatively comparing simulators (or the same model across simulators) on dimensions like contact fidelity, throughput, and sim-to-real transfer quality. Four formats dominate robot and scene description today — URDF, SDF, MJCF, and OpenUSD — and they are not interchangeable: each was designed with different scope, expressiveness, and target ecosystem in mind, so portability is fundamentally a conversion and validation problem, not a simple file-copy operation.

### The Four Dominant Description Formats

| Format | Origin | Primary scope | Native ecosystem | Physics expressiveness |
| --- | --- | --- | --- | --- |
| **URDF** (Unified Robot Description Format) | ROS community / Willow Garage, 2009 | A single robot: links, joints, inertial properties, collision and visual geometry | ROS / ROS 2, MoveIt 2, ros2_control, Gazebo | Basic (inertial, collision) |
| **SDF** (Simulation Description Format) | Open Robotics | Whole worlds: multiple models, lights, sensors, environment physics | Gazebo-centric | Rich (inertia, sensors) |
| **MJCF** (MuJoCo XML Format) | MuJoCo / DeepMind, 2012 | Robot + scene physics, tuned for fast contact modeling | MuJoCo, dm_control, Isaac Lab via MJX | Excellent contact model |
| **OpenUSD** (Universal Scene Description) | Pixar / NVIDIA | Whole scenes and assets, built to scale to huge environments | Isaac Sim, Omniverse | USDPhysics schemas; full PBR/MaterialX rendering |

URDF describes a single robot and is the ROS default; SDF extends URDF-like description to whole worlds for Gazebo; MJCF is MuJoCo's format, tuned for fast contact physics; and OpenUSD is a general scene format that scales to huge environments and is emerging as the cross-tool standard. A common practical recommendation is to author in OpenUSD and convert outward when portability across multiple tools is required — though in ROS-centric organizations, URDF remains the more common source of truth given its ecosystem depth.

### Simulator Format Support (Illustrative Landscape)

Academic survey data compiled across common simulation tools shows a clear adoption pattern: of the tools surveyed, the large majority support URDF, reflecting its wide adoption, while SDF, OpenUSD, and MJCF support is comparatively narrower and more tool-specific. Despite URDF being ubiquitous, it lacks the rigor of a formal standard — there are no official guidelines on naming conventions, coding patterns, or folder layout for multi-file URDF models, which is itself a source of portability friction even within the URDF ecosystem.

```mermaid
flowchart TD
    A[Source Robot Description] --> B{Author Format}
    B -->|ROS-centric team| C[URDF - source of truth]
    B -->|MuJoCo-RL-centric team| D[MJCF - source of truth]
    B -->|Omniverse/Isaac-centric team| E[OpenUSD - source of truth]
    C --> F[Conversion Tooling]
    D --> F
    E --> F
    F --> G[URDF to MJCF]
    F --> H[URDF/MJCF to USD]
    F --> I[USD to other targets]
    G --> J[MuJoCo / MJX training]
    H --> K[Isaac Sim / Isaac Lab]
    I --> L[Other USD-compatible tools]
    J --> M[Cross-simulator Benchmark Suite]
    K --> M
    L --> M
    M --> N[Validated, portable robot model]
```

### Conversion Tooling and Workflows

**URDF → OpenUSD (NVIDIA ecosystem).** The SimReady open specification, built on OpenUSD, addresses the interoperability problem by defining a shared set of rules for how physics, collisions, and materials are embedded in a 3D asset; because these properties travel with the asset, content authored to the SimReady specification works across every simulation environment without modification. Supporting tooling includes the **OpenUSD Exchange SDK** (for building interoperable data-exchange solutions) and the **Omniverse Asset Importer** (loading common formats like FBX, OBJ, and GLTF directly into USD). As of Isaac Sim 6.0, robot asset migration is explicitly treated as an import/export validation problem rather than a simple API swap — the URDF/MJCF importer and URDF exporter implementations were substantially reworked, with new code expected to use `URDFImporter` and `URDFImporterConfig` directly rather than deprecated Kit-command patterns.

```python
# Isaac Sim 6.0+ URDF import pattern
from isaacsim.asset.importer.urdf import URDFImporter, URDFImporterConfig

config = URDFImporterConfig(
    urdf_path="/path/to/robot.urdf",
    usd_path="/path/to/output",
    fix_base=None,             # None = Source, True = Fixed, False = Mobile
    merge_fixed_joints=False,
    merge_mesh=False,
)

usd_path = URDFImporter(config).import_urdf()
print(f"Imported robot to {usd_path}")
```

**URDF → MJCF.** Community and third-party tooling exists specifically for this conversion path, handling meshes, joint-type mapping (URDF revolute/prismatic → MJCF hinge/slide), and actuator generation:

```bash
urdf2mjcf robot.urdf --output robot.mjcf \
  --mesh-dir ./meshes \
  --add-actuators \
  --collision-margin 0.001
```

**Single intermediate representation, multiple targets.** Some newer conversion tools use one simulator-agnostic intermediate representation to drive multiple output backends from a single source, so that USD and MJCF describe the same physical robot rather than being produced by two independently-drifting conversion paths, with output checked in CI against reference implementations (e.g., an Isaac Lab URDF importer golden comparison and MuJoCo's native URDF loader) to catch conversion regressions.

### ROS 2–Specific Guidance

For teams centered on ROS 2, URDF remains the default, supported by MoveIt 2, ros2_control, and Gazebo/Ignition tooling, while MJCF is more expressive on contact, articulation, and actuator modeling — which matters specifically for RL policy training in MuJoCo. Bridging packages exist so MJCF-based simulation can still participate in a ROS 2 stack: one wraps MuJoCo inside the `ros2_control` hardware interface, another provides a Gazebo-style ROS 2 simulation bridge, and community packages connect MuJoCo to RViz and MoveIt. Isaac Sim itself is built on OpenUSD with USDPhysics schemas as its canonical runtime format — URDF and MJCF can be imported and are converted to USD on import, but USD is what the simulator natively operates on; for Isaac Lab GPU-parallel training, MJX consumes MJCF directly, which is part of why MJCF is gaining traction even within the NVIDIA learning stack. The common convergence pattern: pick a single source of truth — URDF if the ROS 2 stack is the center of gravity, MJCF if MuJoCo-based RL is — and convert on demand for other targets, rather than hand-maintaining multiple parallel description files.

### Benchmarking Across Simulators

Cross-simulator benchmarking evaluates platforms along dimensions that matter for the target task rather than a single aggregate score. Representative axes used in current comparative evaluations of humanoid-robotics simulators include:

- **GPU-parallel environment throughput** — number of parallel environments per GPU and steps per second, often the single biggest determinant of how quickly a large training run completes.
- **Contact fidelity for dexterous manipulation** — per-geometry friction, configurable contact parameters, and accuracy of multi-finger contact resolution, critical for in-hand manipulation and fingertip grasping tasks.
- **Whole-body locomotion accuracy** — bipedal contact behavior, foot-slip modeling, and terrain interaction, which determines whether locomotion policies transfer to real hardware.
- **Learning-stack integration** — native task suites and compatibility with common RL libraries and foundation-model training pipelines.
- **Asset format and ecosystem maturity** — how directly a simulator ingests URDF, MJCF, SDF, or USD, and how mature its conversion/import tooling is.

As one representative example from this style of comparative evaluation: MJX is characterized as a contact-precision benchmark for humanoid simulation, offering per-geometry friction and configurable solver reference/impedance parameters, with a native articulation hierarchy handling many-degree-of-freedom whole-body chains cleanly and strong GPU-parallel throughput under JAX — while its visual rendering and sensor simulation are described as functional rather than full-fidelity, and its asset ecosystem skews toward MuJoCo's own reference model repository, meaning ingesting arbitrary OpenUSD content requires conversion. This illustrates the general benchmarking principle: no simulator leads on every axis simultaneously, and a benchmark's usefulness depends on weighting the axes that match the actual project goal.

### Sim-to-Sim Validation as a Portability Check

A particularly strong portability/benchmarking practice is **sim-to-sim policy transfer validation**: training a control policy in one simulator and testing whether it performs comparably when deployed unmodified (or with only interface-level adaptation) in a different simulator. This surfaces conversion or fidelity mismatches that static format comparison alone would miss, and is a documented validation step in at least one current multi-solver physics integration (bidirectional policy transfer testing between two different physics backends within the same simulation platform), serving as a template for cross-simulator (not just cross-backend) validation more broadly.

### Common Pitfalls

- **Treating format conversion as lossless by default** — converting URDF to MJCF or USD can silently drop or approximate details (joint limits, actuator dynamics, collision mesh simplification) unless the conversion tool explicitly preserves them; always validate converted models against the original rather than assuming fidelity.
- **Ignoring URDF's lack of formal standardization** — because URDF has no official guidelines for naming conventions or multi-file layout, models "harvested from the wild" often use inconsistent conventions that trip up automated conversion tooling; inspecting and normalizing a URDF before conversion reduces downstream errors.
- **Assuming a simulator's "supports X format" claim means native, lossless support** — some tools support a format only via a supplied translation layer rather than natively, which can behave differently from a simulator's primary native format in edge cases.
- **Benchmarking on a single axis** — comparing simulators purely on raw FPS or a single fidelity metric obscures trade-offs (e.g., a simulator with excellent contact fidelity but weak visual rendering) that matter for the actual downstream task; always benchmark against the task-relevant axis set.
- **Skipping physical-parameter re-validation after conversion** — even a structurally correct conversion (right joints, right meshes) can behave differently under a different solver's contact model, actuator gains, or timestep; sim-to-sim policy transfer testing is a practical way to catch this before committing to real-hardware deployment.

**Related Topics**

- OpenUSD, SimReady, and the OpenUSD Exchange SDK for cross-tool asset interoperability
- Newton physics engine integration with Isaac Sim and Isaac Lab (multi-solver sim-to-sim validation)
- MuJoCo and MuJoCo Playground for research-grade physics (MJCF authoring and MJX throughput)
- Synthetic data generation and domain randomization pipelines (portability considerations for scene assets)
- ROS 2 robot description pipelines (URDF, MoveIt 2, ros2_control) and simulator bridging packages
- Comparative benchmarking methodology for robotics simulators (fidelity, speed, and licensing trade-offs)
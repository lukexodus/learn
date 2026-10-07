## Isaac Sim Scene Composition and Asset Workflows


### Overview

Isaac Sim, NVIDIA's Omniverse-based robotics simulator, represents robots and environments as OpenUSD (USD) stages, letting users import robots and scenes from URDF, MJCF, Onshape CAD, or USD directly, simulate with PhysX or Newton, add RTX and physics-based sensors, generate synthetic data, prepare robots for Isaac Lab, and validate robot stacks with ROS 2. Scene composition in this context refers to the process of assembling robots, environment geometry, physics properties, and sensors into a coherent, well-structured USD stage — following USD composition patterns (references, payloads, kind/model hierarchy) designed to keep large robotics scenes both physically correct and performant.

### Key Points

- **Multi-format robot import**: robots can enter Isaac Sim's USD-based scene either natively in USD, or converted from URDF, MJCF, or Onshape CAD via dedicated importers, standardizing on USD as the common in-simulator representation regardless of source format.
- **Composition-first asset structuring**: Isaac Sim composition ensures assets are structured with optimal performance and proper USD composition patterns for Isaac Sim environments, drawing specifically on USD references and payloads, USD kind and model hierarchy, and `UsdGeom Xformable` as the core composition mechanisms.
- **SimReady as an asset-readiness standard**: NVIDIA's SimReady framework defines a set of capabilities and profiles (e.g., "Prop Robotics PhysX," "Robot Body Isaac") that an asset should satisfy to be considered properly prepared for simulation use, covering physics, articulation, materials, and semantic labeling.
- **Physics authoring via USD schemas**: physical properties (rigid body, mass, collision geometry) are applied to assets through USD Physics schemas (`PhysicsRigidBodyAPI`, `PhysicsMassAPI`, `PhysicsCollisionAPI`), keeping physics configuration part of the same composable scene description as geometry.
- **Upstream asset prep vs. downstream scene assembly**: a distinct workflow stage exists for preparing individual assets into a simulation-ready state (mass, friction, collision decomposition) before they are assembled into a full scene — tooling exists for both stages, and a scene assembly step generally assumes assets already arrive in a reasonably prepared state.

### Scene Composition Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">Isaac Sim Scene Composition Workflow (svg_diagram)</text>
<rect x="40" y="60" width="180" height="80" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="130" y="85" font-size="12" text-anchor="middle" font-weight="bold">Source Formats</text>
<text x="130" y="105" font-size="10" text-anchor="middle">URDF, MJCF,</text>
<text x="130" y="120" font-size="10" text-anchor="middle">Onshape CAD, raw mesh</text>
<rect x="260" y="60" width="180" height="80" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="350" y="85" font-size="12" text-anchor="middle" font-weight="bold">Import / AI Asset Prep</text>
<text x="350" y="105" font-size="10" text-anchor="middle">URDF Importer,</text>
<text x="350" y="120" font-size="10" text-anchor="middle">asset-prep pipelines</text>
<rect x="480" y="60" width="200" height="80" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="580" y="85" font-size="12" text-anchor="middle" font-weight="bold">SimReady USD Asset</text>
<text x="580" y="105" font-size="10" text-anchor="middle">Physics schemas, materials,</text>
<text x="580" y="120" font-size="10" text-anchor="middle">semantic labels applied</text>
<rect x="720" y="60" width="150" height="80" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="795" y="90" font-size="11" text-anchor="middle" font-weight="bold">Asset Library</text>
<text x="795" y="110" font-size="10" text-anchor="middle">Reusable, referenceable</text>
<rect x="140" y="190" width="620" height="90" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="450" y="215" font-size="13" text-anchor="middle" font-weight="bold">Scene Assembly (USD Composer / Isaac Sim Stage)</text>
<text x="450" y="235" font-size="10" text-anchor="middle">References/payloads compose robot + environment assets into one stage</text>
<text x="450" y="250" font-size="10" text-anchor="middle">Kind/model hierarchy organizes sub-assemblies; Xformable sets placement</text>
<text x="450" y="265" font-size="10" text-anchor="middle">Physics validated under gravity/contact</text>
<rect x="40" y="320" width="240" height="80" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="160" y="345" font-size="12" text-anchor="middle" font-weight="bold">PhysX / Newton</text>
<text x="160" y="365" font-size="10" text-anchor="middle">Physics simulation</text>
<text x="160" y="380" font-size="10" text-anchor="middle">execution</text>
<rect x="330" y="320" width="240" height="80" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="450" y="345" font-size="12" text-anchor="middle" font-weight="bold">RTX / Physics Sensors</text>
<text x="450" y="365" font-size="10" text-anchor="middle">Attached to composed</text>
<text x="450" y="380" font-size="10" text-anchor="middle">robot/environment prims</text>
<rect x="620" y="320" width="240" height="80" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="740" y="345" font-size="12" text-anchor="middle" font-weight="bold">Replicator / ROS 2</text>
<text x="740" y="365" font-size="10" text-anchor="middle">Synthetic data, or</text>
<text x="740" y="380" font-size="10" text-anchor="middle">live robot control</text>
<line x1="220" y1="100" x2="260" y2="100" stroke="#333" stroke-width="1.5" />
<line x1="440" y1="100" x2="480" y2="100" stroke="#333" stroke-width="1.5" />
<line x1="680" y1="100" x2="720" y2="100" stroke="#333" stroke-width="1.5" />
<line x1="580" y1="140" x2="450" y2="190" stroke="#333" stroke-width="1.2" />
<line x1="795" y1="140" x2="600" y2="190" stroke="#333" stroke-width="1.2" />
<line x1="200" y1="280" x2="160" y2="320" stroke="#333" stroke-width="1.2" />
<line x1="450" y1="280" x2="450" y2="320" stroke="#333" stroke-width="1.2" />
<line x1="700" y1="280" x2="740" y2="320" stroke="#333" stroke-width="1.2" />
</svg>

### USD Composition Mechanisms Used in Isaac Sim

| Mechanism | Role in Scene Composition |
| --- | --- |
| References | Non-destructively include a reusable asset (a robot model, a prop) into a scene multiple times without duplicating underlying data |
| Payloads | Deferred, lazily loaded references — allow large environment or robot assemblies to be excluded from initial stage load until explicitly needed, reducing load time and memory footprint |
| Kind / Model Hierarchy | Classifies prims (`component`, `group`, `assembly`, `subcomponent`) to establish a navigable, semantically meaningful scene hierarchy distinct from pure geometric nesting |
| `UsdGeom Xformable` | The transform interface underlying all spatially placed prims, governing how position/rotation/scale operations compose across a prim hierarchy |

### Robot Import Workflow (URDF Example)

```python
# Isaac Sim standalone Python script: importing a URDF robot
from isaacsim.asset.importer.urdf import _urdf

urdf_interface = _urdf.acquire_urdf_interface()
import_config = _urdf.ImportConfig()
import_config.merge_fixed_joints = False
import_config.fix_base = False
import_config.import_inertia_tensor = True
import_config.self_collision = False

result, robot_stage_path = urdf_interface.parse_and_import_file(
    "/path/to/robot.urdf",
    import_config,
)
```

```python
# Referencing an existing USD asset into the current stage
from pxr import Usd, Sdf

stage = Usd.Stage.GetCurrent()
robot_prim = stage.DefinePrim("/World/MobileRobot", "Xform")
robot_prim.GetReferences().AddReference(
    assetPath="omniverse://localhost/Library/Robots/mobile_robot.usd"
)
```

### Physics Schema Application

```python
from pxr import UsdPhysics, PhysxSchema

# Apply rigid body physics to a prim
rigid_body_api = UsdPhysics.RigidBodyAPI.Apply(robot_prim)
rigid_body_api.CreateRigidBodyEnabledAttr(True)

# Apply mass properties
mass_api = UsdPhysics.MassAPI.Apply(robot_prim)
mass_api.CreateMassAttr(12.5)  # kg

# Apply collision geometry to a child mesh prim
collision_api = UsdPhysics.CollisionAPI.Apply(chassis_mesh_prim)
```

Physical properties are authored via standard USD Physics schemas (`PhysicsRigidBodyAPI`, `PhysicsMassAPI`, `PhysicsCollisionAPI`), letting mass, friction, and collision geometry be set interactively or programmatically, and validated by observing the asset's behavior under gravity and contact within the simulator.

### Environment Scene Assembly

```python
from pxr import Usd, UsdGeom

stage = Usd.Stage.CreateNew("warehouse_scene.usd")

# Establish a semantically organized hierarchy
world = UsdGeom.Xform.Define(stage, "/World")
environment = UsdGeom.Xform.Define(stage, "/World/Environment")
robots = UsdGeom.Xform.Define(stage, "/World/Robots")

# Reference a pre-authored, SimReady environment asset (using a payload
# for lazy loading, since environment geometry can be large)
env_prim = stage.GetPrimAtPath("/World/Environment")
env_prim.GetPayloads().AddPayload(
    assetPath="omniverse://localhost/Library/Environments/warehouse.usd"
)

# Reference the robot asset, instanced at a specific pose
robot_prim = stage.DefinePrim("/World/Robots/robot_01", "Xform")
robot_prim.GetReferences().AddReference(
    assetPath="omniverse://localhost/Library/Robots/mobile_robot.usd"
)
UsdGeom.XformCommonAPI(robot_prim).SetTranslate((2.0, 1.5, 0.0))
```

### SimReady Asset Readiness Model

The SimReady framework defines **capabilities** (e.g., Core, Physics Bodies, Hierarchy, Non-Visual Sensors, Semantic Labels, Isaac Sim composition) and **profiles** that bundle relevant capabilities for a target use case (e.g., "Prop Robotics Neutral," "Prop Robotics PhysX," "Robot Body Isaac"). An asset satisfying the appropriate profile is expected to compose cleanly and behave correctly once brought into an Isaac Sim scene, without requiring ad hoc fixes during scene assembly.

| SimReady Capability (illustrative) | Concern Addressed |
| --- | --- |
| Core / Visualization | Baseline geometry and material correctness |
| Physics Bodies | Rigid body, mass, and collision setup |
| Hierarchy | Proper kind/model-hierarchy structuring |
| Non-Visual Sensors | Attachment points/metadata for sensors beyond cameras |
| Semantic Labels | Class/instance labeling for synthetic data generation |
| Isaac Sim Composition | Structuring for optimal performance and correct composition patterns specifically within Isaac Sim |

### Asset Preparation and Scene Assembly as Distinct Stages

Scene assembly tooling (an Omniverse USD-composing application) is generally understood as a scene-assembly step for assembling and previewing composed USD scenes interactively, while a separate upstream stage handles preparing individual raw assets (arbitrary meshes, images, or text-described objects) into a SimReady state — inferring materials, estimating mass from volume and material density, computing friction, and generating convex collision decomposition — before those assets are brought into scene assembly. This division of labor means scene assembly work generally assumes assets already arrive in a reasonably SimReady state; when they don't, scene assembly effort shifts toward per-asset physics authoring rather than composition itself.

### Composition and Asset Workflow

```mermaid
flowchart TD
    A[Raw asset: mesh, URDF, MJCF, or CAD] --> B{Already SimReady?}
    B -- No --> C[Asset preparation:<br/>apply physics schemas, materials,<br/>generate collision geometry]
    B -- Yes --> D[Reference or payload into scene stage]
    C --> D
    D --> E[Organize via kind/model hierarchy]
    E --> F[Set placement via Xformable transforms]
    F --> G[Attach sensors: RTX camera,<br/>physics-based LiDAR/IMU]
    G --> H[Validate physics behavior:<br/>gravity, contact, articulation]
    H --> I{Behaves correctly?}
    I -- No --> C
    I -- Yes --> J[Scene ready for simulation:<br/>Replicator SDG, ROS 2 control, or Isaac Lab training]
```

### Design Considerations

- **Payloads for large environments, references for reusable robots**: since payloads support deferred loading, they are generally preferred for large environment geometry that need not always be resident, while direct references suit smaller, frequently reused assets like robot models or props that should load immediately with the stage.
- **Kind/model hierarchy discipline pays off at scale**: [Inference] establishing a consistent kind/model hierarchy (rather than an ad hoc, purely geometric prim nesting) becomes increasingly important as scenes grow in asset count, since it is what enables efficient selection, referencing, and semantic queries (e.g., "select all robot assemblies") in large multi-asset scenes.
- **Physics validation is iterative**: newly imported or authored assets should be checked under simple physics conditions (dropping under gravity, basic contact) before being relied upon in complex multi-robot scenarios, since incorrect mass properties or malformed collision geometry often only become apparent once physics is actually exercised.
- **Import fidelity varies by source format**: [Unverified] the completeness of joint, inertia, and collision information carried over during URDF/MJCF/CAD import can vary depending on how thoroughly the source file specifies these properties; imported assets should be inspected rather than assumed fully SimReady immediately after import.
- **Tooling and schema surface evolves rapidly**: given the pace of updates to Isaac Sim, SimReady specifications, and associated USD schemas, specific API calls and capability/profile names should be checked against current documentation for the Isaac Sim version in active use.

### Related Topics

- SimReady Foundation capabilities and profiles in depth
- URDF/MJCF importer configuration options
- USD Physics schema reference (rigid body, joints, articulations)
- Omniverse Replicator synthetic data generation from composed scenes
- Isaac Lab robot learning environment preparation
- ROS 2 bridge integration for composed Isaac Sim scenes
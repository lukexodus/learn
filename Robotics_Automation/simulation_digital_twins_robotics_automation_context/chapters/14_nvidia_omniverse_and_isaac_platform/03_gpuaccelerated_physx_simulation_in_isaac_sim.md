## GPU-Accelerated PhysX Simulation in Isaac Sim


### Overview

Isaac Sim's core dynamics simulation has historically relied on NVIDIA PhysX, a GPU-accelerated rigid body and articulation physics engine designed to parallelize contact solving, collision detection, and constraint resolution across thousands of CUDA cores. As of recent Isaac Sim releases, a second GPU-accelerated engine — Newton, built on NVIDIA Warp — is available as an alternative physics backend alongside PhysX, giving Isaac Sim a multi-backend physics architecture rather than a single fixed engine. Both approaches share the same underlying goal in a robotics simulation context: exploiting GPU parallelism to simulate large numbers of rigid bodies, articulated robots, and contact-rich interactions fast enough to support real-time interactive simulation and, more importantly for machine learning workflows, thousands of parallel simulation environments for reinforcement learning and policy training.

### Key Points

- **GPU parallelism as the core value proposition**: rather than simulating one robot or scene at a time, GPU-accelerated physics is architected to simulate many environments simultaneously in parallel on the GPU, which is the foundation of large-scale robot learning workflows (e.g., training thousands of parallel simulated robots for reinforcement learning).
- **Multi-backend architecture**: Isaac Sim now supports multiple registered physics engines simultaneously, with APIs to list all registered physics engines with their active status and query or switch between different physics backends dynamically, rather than a single hardcoded physics engine.
- **PhysX remains a core backend**: PhysX continues to provide rigid body dynamics, articulation, and contact simulation as one of the available backends, particularly within Isaac Sim's traditional Kit-based application context.
- **Newton as a GPU-native, Warp-built alternative**: Newton is an open-source, GPU-accelerated physics simulation engine built upon NVIDIA Warp, specifically targeting roboticists and simulation researchers, extending and generalizing Warp's earlier `warp.sim` module and integrating MuJoCo Warp as its primary backend, while emphasizing GPU-based computation, OpenUSD support, differentiability, and user-defined extensibility.
- **Newton is a Linux Foundation project**: unlike PhysX (an NVIDIA-proprietary engine historically), Newton is community-built and maintained under the Linux Foundation, with Apache-2.0 licensed code, positioning it as an open, extensible alternative within the same Isaac Sim ecosystem.
- **CUDA graph capture for step performance**: Newton's Isaac Sim integration provides CUDA graph capture optimization for physics stepping specifically to improve GPU performance, alongside tensor-based interfaces designed directly for machine learning workflows.

### Multi-Backend Physics Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">Isaac Sim Multi-Backend Physics Architecture (svg_diagram)</text>
<rect x="290" y="55" width="320" height="60" rx="6" fill="#e2e8f0" stroke="#4a5568" />
<text x="450" y="80" font-size="13" text-anchor="middle" font-weight="bold">USD Stage (Physics Schemas)</text>
<text x="450" y="98" font-size="10" text-anchor="middle">RigidBodyAPI, MassAPI, CollisionAPI, Joints</text>
<rect x="60" y="160" width="320" height="140" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="220" y="185" font-size="13" text-anchor="middle" font-weight="bold">PhysX Backend</text>
<text x="220" y="210" font-size="10" text-anchor="middle">GPU-accelerated rigid body,</text>
<text x="220" y="225" font-size="10" text-anchor="middle">articulation, contact solving</text>
<text x="220" y="245" font-size="10" text-anchor="middle">Deep Kit/RTX integration</text>
<text x="220" y="265" font-size="10" text-anchor="middle">Established Isaac Sim default</text>
<text x="220" y="285" font-size="10" text-anchor="middle">for many workflows</text>
<rect x="520" y="160" width="320" height="140" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="680" y="185" font-size="13" text-anchor="middle" font-weight="bold">Newton Backend</text>
<text x="680" y="210" font-size="10" text-anchor="middle">Built on NVIDIA Warp;</text>
<text x="680" y="225" font-size="10" text-anchor="middle">XPBD and MuJoCo Warp solvers</text>
<text x="680" y="245" font-size="10" text-anchor="middle">CUDA graph capture,</text>
<text x="680" y="265" font-size="10" text-anchor="middle">tensor-based ML interfaces</text>
<text x="680" y="285" font-size="10" text-anchor="middle">Linux Foundation, open-source</text>
<rect x="290" y="330" width="320" height="70" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="450" y="355" font-size="12" text-anchor="middle" font-weight="bold">Physics Engine Management API</text>
<text x="450" y="375" font-size="10" text-anchor="middle">get_available_physics_engines / get_active_physics_engine</text>
<text x="450" y="390" font-size="9" text-anchor="middle">runtime query and switching</text>
<line x1="400" y1="115" x2="220" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="500" y1="115" x2="680" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="220" y1="300" x2="400" y2="330" stroke="#333" stroke-width="1.2" />
<line x1="680" y1="300" x2="500" y2="330" stroke="#333" stroke-width="1.2" />
</svg>

### GPU-Parallel Simulation Concept

The central architectural idea behind GPU-accelerated physics for robotics is running many simulation instances (environments) concurrently on the GPU, each with its own copy of a robot and scene, rather than simulating a single instance at high fidelity. This is what enables workflows such as training a locomotion policy across thousands of parallel simulated quadrupeds simultaneously (as seen in Isaac Lab's reinforcement learning environments), producing far more experience per wall-clock second than sequential single-environment simulation would allow.

```python
# Conceptual illustration: querying and switching physics backends
import isaacsim.physics.newton as newton_physics

available_engines = newton_physics.get_available_physics_engines()
print(available_engines)
# e.g., {"physx": {"active": True}, "newton": {"active": False}}

active_engine = newton_physics.get_active_physics_engine()
print(f"Currently active: {active_engine}")

# Acquire the Newton-specific physics interface for direct control
physics_interface = newton_physics.acquire_physics_interface()
```

### Newton Physics Configuration

```python
# Conceptual NewtonConfig usage pattern
from isaacsim.physics.newton import NewtonConfig

config = NewtonConfig(
    capture_graph_physics_step=True,   # CUDA graph capture for GPU performance
    physics_frequency=120,             # simulation stepping rate
    solver="mujoco_warp",              # or "xpbd"
)
```

Key Newton extension settings include CUDA graph capture for physics stepping (enabled by default to improve GPU performance) and automatic backend switching on startup; texture loading into Newton is disabled by default since Newton's own material textures serve only its internal viewer rather than Kit's Hydra-based rendering, and enabling it was measured to add substantial overhead — on a four-conveyor test scene, `world.reset()` took roughly 37.5 seconds with texture loading enabled versus 8.5 seconds with it disabled.

### PhysX vs. Newton Comparison

| Aspect | PhysX Backend | Newton Backend |
| --- | --- | --- |
| Underlying technology | NVIDIA proprietary physics engine | Built on NVIDIA Warp; integrates MuJoCo Warp |
| Licensing/governance | NVIDIA-maintained | Linux Foundation project, Apache-2.0 licensed, community-built |
| Solver options | PhysX's native rigid body/articulation solver | XPBD and MuJoCo Warp backends |
| ML/tensor integration | Available via Isaac Lab's PhysX tensor APIs | Native tensor-based interfaces designed for ML workflows |
| Performance optimization | GPU-parallel contact/constraint solving | CUDA graph capture for physics stepping |
| Kit/rendering integration | Deep native integration with Kit and RTX rendering | USD stage integration via a dedicated NewtonStage object; rendering handled through Kit's Hydra pipeline, not Newton's own viewer |
| Differentiability | Not a primary design goal | Explicitly emphasized as a design goal |

### Stage and Simulation Interface

```python
# Accessing the Newton stage object for physics-USD coordination
newton_stage = newton_physics.acquire_stage()

# The stage object manages the physics scene representation
# and coordinates with the broader Isaac Sim USD workflow,
# including Fabric synchronization and PhysX tracker coordination
# when both engines interact with the same underlying USD data
```

### Physics Stepping Workflow

```mermaid
flowchart TD
    A[USD stage with physics schemas applied] --> B[Select active physics backend:<br/>PhysX or Newton]
    B --> C{Backend = PhysX?}
    C -- Yes --> D[PhysX GPU rigid body/articulation solver steps scene]
    C -- No --> E[Newton: XPBD or MuJoCo Warp solver steps scene<br/>optionally via captured CUDA graph]
    D --> F[Updated transforms/velocities written back to USD/Fabric]
    E --> F
    F --> G[Kit renders via Hydra using updated stage state]
    F --> H[Tensor-based state exposed for RL/ML training loop]
    H --> I{Training or evaluation continues?}
    I -- Yes --> B
    I -- No --> J[Simulation episode complete]
```

### Performance-Relevant Configuration Parameters

| Parameter Category | Examples | Effect |
| --- | --- | --- |
| Performance settings | CUDA graph capture, physics frequency, substep control | Directly affects GPU step throughput and simulation accuracy/speed trade-off |
| USD integration | Fabric synchronization, PhysX tracker coordination, joint processing options | Governs how physics state stays consistent with the USD stage and rendering pipeline |
| Contact parameters | Stiffness, damping, friction coefficients, restitution | Affects contact realism and numerical stability of the solver |
| Joint settings | Limit parameters, armature values | Affects articulated robot joint behavior and solver stability |

### Design Considerations

- **Backend choice depends on workflow priorities**: [Inference] PhysX's long-established integration with Kit and RTX rendering may suit interactive visualization-heavy workflows, while Newton's tensor-native interfaces and CUDA graph capture optimization are more directly aimed at large-scale parallel training workflows; the appropriate choice depends on whether the priority is interactive fidelity or training throughput, and should be evaluated for the specific target task.
- **Texture loading trade-off is a concrete, measured example of a broader pattern**: enabling features aimed at Newton's own internal viewer (rather than Kit's Hydra rendering pipeline) can introduce significant, measurable overhead unrelated to the actual physics computation — a reminder to disable backend-specific features not actually needed for a given rendering pipeline.
- **Dual-backend state consistency**: since both PhysX and Newton can interact with the same underlying USD/Fabric data, configuration settings explicitly addressing "PhysX tracker coordination" during Newton operation suggest that maintaining consistent physics state across a potential backend switch requires deliberate synchronization rather than being fully transparent.
- **Rapid ecosystem evolution**: [Unverified] given the active, frequent development visible in both the Newton project and Isaac Sim/Isaac Lab's integration of it (including package restructuring and dependency changes), specific APIs, default settings, and backend capabilities should be verified against current documentation for the exact Isaac Sim version in use, since this is an actively evolving part of the platform.
- **GPU memory and hardware scaling**: [Inference] the number of parallel environments simulatable via GPU-accelerated physics is bounded by available GPU memory and compute, meaning large-scale parallel training workflows should be sized and tested against the specific target GPU rather than assumed to scale without limit.

### Related Topics

- Isaac Lab reinforcement learning environment architecture
- NVIDIA Warp GPU kernel programming for simulation
- Tensor-based physics state APIs for ML training loops
- USD Physics schema authoring (rigid body, joints, articulations)
- CUDA graph capture optimization techniques
- Fabric and USD synchronization in multi-backend physics contexts
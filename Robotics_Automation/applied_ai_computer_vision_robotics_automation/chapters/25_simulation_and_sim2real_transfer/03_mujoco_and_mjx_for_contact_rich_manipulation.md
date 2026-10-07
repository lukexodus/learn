## MuJoCo and MJX for Contact Rich Manipulation


### Conceptual Overview

MuJoCo (Multi-Joint dynamics with Contact) is a general-purpose physics engine aimed at facilitating research and development in robotics, biomechanics, graphics and animation, machine learning, and other areas that demand fast and accurate simulation of articulated structures interacting with their environment. Initially developed by Roboti LLC, it was acquired and made freely available by Google DeepMind in October 2021, and open sourced in May 2022. Its distinguishing technical strength for robotics — and the reason it is treated separately from general-purpose physics engines in this chapter — is its convex, optimization-based contact model, which is particularly well suited to contact-rich manipulation: tasks where the robot's performance depends critically on fine-grained, stable, and differentiable contact behavior (in-hand manipulation, dexterous grasping, tool use, insertion tasks).

MJX (MuJoCo XLA) is the GPU/TPU-accelerated, massively parallel evolution of MuJoCo built on Google's JAX framework, designed specifically to make MuJoCo usable at the scale reinforcement learning and other data-hungry robot learning methods require.

### Why MuJoCo for Contact-Rich Manipulation Specifically

As covered under physics engine fundamentals, MuJoCo's contact model reduces frictional contact resolution to a convex optimization problem rather than a strict linear or nonlinear complementarity problem, allowing soft contacts and other constraints, and providing a uniquely-defined inverse facilitating data analysis and control applications. For contact-rich manipulation specifically, this translates into practical advantages:

- **Per-geom friction and configurable contact parameters**: fine-grained control over how individual contact surfaces behave, rather than a single global friction coefficient — critical for in-hand manipulation, tool use, and fingertip grasping, where different contact surfaces of a hand (fingertip pads vs. palm vs. object surface) may need distinct friction and compliance characteristics.
- **Native articulation hierarchy**: MuJoCo's generalized-coordinates representation handles multi-DoF whole-body or multi-fingered hand chains cleanly, in contrast to engines built around an over-specified Cartesian representation where joint constraints are imposed numerically.
- **Stable resolution under heavy, simultaneous contact**: because the underlying solve is a convex optimization rather than an iterative complementarity solve prone to divergence, MuJoCo is comparatively robust when many robot joints are simultaneously in frictional contact with the floor or with manipulated objects — a claimed advantage over solvers that produce erroring or unstable ("jittery") behavior under similarly dense contact scenarios.

**[Inference]** The "per-geom friction and configurable solref/solimp parameters" characterization suggests MuJoCo exposes contact softness/stiffness as explicit, per-contact-pair tunable parameters rather than a single global setting — this level of granularity is plausibly why it has become a reference point specifically for dexterous-hand and fingertip-grasping research, where different parts of a manipulator's surface genuinely need different contact behavior.

### MJX: JAX-Based Massively Parallel MuJoCo

MJX (MuJoCo XLA) provides a JAX API for various implementations of MuJoCo, found under the `mjx` directory in the MuJoCo repository. MJX allows users to run MuJoCo on all compute hardware supported by the XLA compiler.

Two implementations currently exist under the MJX umbrella:

| Implementation | Hardware Support | Autodiff | Notes |
| --- | --- | --- | --- |
| **MJX-JAX** | Nvidia and AMD GPUs, Apple Silicon, Google Cloud TPUs | Supported | Pure JAX re-implementation of MuJoCo |
| **MJX-Warp** | Optimized specifically for NVIDIA GPUs | Not supported (no plans for auto-diff) | Uses MuJoCo Warp, the most fully-featured hardware-accelerated MuJoCo implementation; resolves key performance bottlenecks around contacts and constraints exhibited in MJX-JAX |

MJX is distributed as a separate package called `mujoco-mjx` on PyPI. It depends on the main `mujoco` package for model compilation and visualization, and also depends on MuJoCo Warp for the Warp implementation.

### Installation

```bash
# Base MJX (JAX implementation)
pip install mujoco-mjx

# MJX with Warp backend for NVIDIA-optimized performance
pip install mujoco-mjx[warp]
```

### Basic MJX-Warp Usage Pattern

```python
import mujoco
from mujoco import mjx

mj_model = mujoco.MjModel.from_xml_path("scene.xml")

# Put model and data onto device, selecting the Warp backend
model = mjx.put_model(mj_model, impl='warp')
data = mjx.make_data(
    mj_model,
    impl='warp',
    naconmax=8192,   # max number of contacts across all parallel worlds combined
    njmax=512,       # max number of constraints per world
)
```

The `naconmax` and `njmax` parameters are specific to sizing the parallel simulation's contact and constraint buffers ahead of time — the maximum number of contacts for all worlds combined, and the maximum number of constraints per world, respectively — and if developing a new scene, these parameters should be tuned appropriately for the scene's actual contact density, since undersizing them will silently drop or fail to resolve contacts beyond the allocated buffer.

### GPU-Parallel Simulation Architecture

```mermaid
flowchart TB
    A[MJCF model definition] --> B[mujoco.MjModel: CPU compilation]
    B --> C{MJX Backend Selection}

    C -->|impl='jax'| D[MJX-JAX: pure JAX re-implementation]
    C -->|impl='warp'| E[MJX-Warp: MuJoCo Warp, NVIDIA-optimized]

    D --> F[jax.jit + jax.vmap batching]
    E --> F

    F --> G[Thousands of parallel simulated environments on single GPU]

    G --> H{Downstream Use}
    H -->|Reinforcement Learning| I[Vectorized rollout collection]
    H -->|Sampling-based MPC| J[Massively parallel trajectory sampling]
    H -->|Gradient-based optimization| K[Autodiff through MJX-JAX only]

    I --> L[Policy update]
    J --> M[Real-time control command]
    K --> L
```

### Application: Sampling-Based Model Predictive Control

MJX's massive parallelism has enabled a specific class of contact-rich manipulation controller that was previously impractical: sampling-based MPC using thousands of simulated rollouts per control step, rather than a single gradient-based trajectory optimization.

Sampling-based Model Predictive Control (SMPC) is a promising strategy for contact-rich robotic manipulation, combining gradient-free optimization with massively parallel GPU simulation. One documented system presents an MPC framework that leverages JAX for large-scale parallelization and efficient computation, coupled with the high-fidelity MuJoCo MJX simulator, deployed on a Franka Research 3 robot executing a contact-rich "Push-T" manipulation task through a complete real-to-sim-to-real pipeline. This kind of deployment is notable specifically because most prior sampling-based MPC work relies on simplified dynamics or remains confined to simulation, whereas this system was validated with physical hardware.

**[Unverified]** How broadly sampling-based MPC using MJX generalizes beyond the specific Push-T-style contact-rich manipulation task demonstrated is not established from the single system described in the sources reviewed; task-specific tuning of sampling distributions and cost functions is a plausible remaining requirement not detailed here.

### Comparative Position Among GPU-Parallel Simulators

Within the broader landscape of GPU-parallel simulators used for robot learning (alongside Isaac Lab, Genesis, and Gazebo), MJX occupies a specific niche centered on contact fidelity rather than visual/scene-composition fidelity:

MJX is positioned as the contact-precision benchmark for humanoid and dexterous-manipulation simulation, offering per-geom friction, configurable `solref` and `solimp` parameters, and a native articulation hierarchy that handles multi-DoF whole-body chains cleanly, with GPU-parallel execution under JAX providing strong throughput for headless training. Native MJCF authoring is characterized as more expressive than URDF specifically on the contact-modeling axis.

Acknowledged limitations of this same positioning: visual rendering and sensor simulation in MJX are functional rather than full-fidelity, scene composition is leaner than Isaac Sim's, and the asset ecosystem skews toward MuJoCo Menagerie reference models, with ingesting arbitrary OpenUSD content requiring conversion.

| Dimension | MJX Strength | MJX Limitation |
| --- | --- | --- |
| Contact fidelity for dexterous manipulation | Best-in-class per-geom friction and contact parameter control | — |
| GPU-parallel throughput | Strong, JAX-native vectorization | — |
| Visual/sensor realism | — | Functional but not full-fidelity vs. RTX-based rendering |
| Scene composition/asset ecosystem | — | Leaner than Isaac Sim; MJCF-centric, OpenUSD needs conversion |
| Differentiability | MJX-JAX supports autodiff | MJX-Warp explicitly does not, with no near-term plan to add it |

### Benchmarking Dexterous Manipulation on MuJoCo

Beyond low-level simulation infrastructure, standardized task benchmarks built specifically on MuJoCo have emerged to evaluate dexterous-hand capabilities that parallel-gripper-oriented benchmarks do not capture. One such benchmark comprises 11 functionally grounded tasks that evaluate tool-use, bimanual coordination, long-horizon execution, and reasoning, developed alongside a low-cost data collection system that gathered a moderate number of trajectories (on the order of 1,000+) across these tasks, with support for domain randomization to assess robustness — reflecting a broader trend of purpose-built dexterous-manipulation benchmarks distinct from general manipulation benchmarks built around simpler parallel-jaw grippers.

### Practical Selection and Design Guidance

1. Favor **MJX-JAX** when autodiff through the simulator is required (e.g., gradient-based trajectory optimization, differentiable policy learning), accepting somewhat lower raw throughput than MJX-Warp on NVIDIA hardware.
2. Favor **MJX-Warp** when maximum throughput on NVIDIA GPUs is the priority and gradients through the simulator are not needed — appropriate for RL rollout collection or sampling-based (gradient-free) MPC.
3. Tune `naconmax` and `njmax` deliberately for a new scene rather than accepting defaults, since these buffer sizes directly bound how many simultaneous contacts/constraints the parallel simulation can represent without silently truncating.
4. When scene composition, photorealistic sensor simulation, or a large pre-existing OpenUSD asset library matters more than raw contact fidelity, prefer Isaac Sim/Isaac Lab; when contact-model precision for dexterous or in-hand manipulation is the priority, prefer MJX.
5. Author models natively in MJCF rather than converting from URDF when contact-modeling expressiveness (per-geom friction, `solref`/`solimp` tuning) is important to the task, since MJCF is described as more expressive than URDF specifically on this axis.

**Related Topics / Next Steps:**

- Physics engine fundamentals and contact solvers (the convex/CCP contact model underlying MuJoCo)
- NVIDIA Isaac Sim and Isaac Lab (comparative GPU-parallel simulation platform)
- Domain randomization for sim-to-real transfer
- Sampling-based Model Predictive Control for contact-rich manipulation
- Dexterous-hand benchmark design and low-cost teleoperation data collection
- MJCF authoring: solref/solimp contact parameter tuning
- Differentiable simulation for gradient-based policy optimization
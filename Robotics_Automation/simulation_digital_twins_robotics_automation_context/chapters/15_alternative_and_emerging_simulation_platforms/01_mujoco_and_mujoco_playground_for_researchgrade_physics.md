## MuJoCo and MuJoCo Playground for research-grade physics

### Overview

MuJoCo (Multi-Joint dynamics with Contact) is a general-purpose physics engine long used in robotics and reinforcement learning (RL) research for its accurate, efficient simulation of articulated rigid-body dynamics with contact. **MuJoCo Playground** extends this foundation into a full open-source robot-learning framework. It is described by its creators as a fully open-source framework for robot learning built with MJX, with the express goal of streamlining simulation, training, and sim-to-real transfer onto robots. The project was developed collaboratively across UC Berkeley, Google DeepMind, the University of Toronto, and the University of Cambridge, and won the Outstanding Demo Paper Award at RSS 2025.

### Core Motivation

The authors frame robot learning via simulation-then-transfer as a four-step recipe: create a simulated environment that matches the real world, encode desired behavior via a reward function, train a policy in simulation, and deploy the policy to the physical robot. They argue that the simulator underlying this recipe must satisfy three properties simultaneously — realism, convenience, and speed — with GPU-based simulation identified as a key accelerant because the median GPU substantially outperforms the median CPU for this class of workload.

### Underlying Technology Stack

MuJoCo Playground is architected as an integrated stack combining a physics engine, a batch renderer, and a library of training environments:

- **MJX (MuJoCo XLA)** — a JAX-based reimplementation of MuJoCo enabling the physics engine to run natively on GPU/TPU accelerators and be vectorized across thousands of parallel simulation instances.
- **MuJoCo Warp** — a newer NVIDIA Warp–based implementation; Playground now supports training with either the MJX JAX implementation or the MuJoCo Warp implementation, giving users a choice of backend depending on their compute environment and toolchain.
- **Madrona batch renderer** — a high-throughput batch renderer integrated into the framework, enabling immediate training of vision-based policies on a single GPU and achieving zero-shot transfer in manipulation tasks without requiring separate distillation steps. Vision-based support is also available via the MJWarp Batch Renderer path.
- **Brax PPO and RSL-RL** — supported RL training backends for policy optimization against Playground environments.
- **ONNX export utilities** — tools for exporting trained policies to ONNX format to support Sim2Sim deployment and downstream real-robot inference pipelines.

### Environment Suite

MuJoCo Playground is built around several categories of simulated environments:

- **DeepMind Control Suite re-implementations** — entry-level RL tasks that help users become familiar with the framework's conventions before moving to robot-specific tasks.
- **Locomotion environments** — including quadruped and bipedal/humanoid locomotion tasks.
- **Manipulation environments** — covering both non-prehensile and dexterous manipulation, including high-fidelity tendon-driven hand models (e.g., a tendon-driven manipulation model referred to in the project documentation as the Tetheria Aero Hand).
- **Vision-based training support** — environments configured for pixel-input policies via the batch renderer path, enabling direct training from simulated camera observations rather than privileged state alone.

### Architecture Diagram

```mermaid
flowchart TD
    A[Robot + scene definition: MJCF/XML] --> B{Physics Backend}
    B -->|JAX path| C[MuJoCo MJX]
    B -->|Warp path| D[MuJoCo Warp]
    C --> E[Vectorized parallel environments]
    D --> E
    E --> F[Madrona / MJWarp Batch Renderer - vision obs]
    E --> G[State-based observations]
    F --> H[RL Training: Brax PPO / RSL-RL]
    G --> H
    H --> I[Trained policy]
    I --> J[ONNX export]
    J --> K[Sim2Sim validation]
    K --> L[Sim-to-real deployment on physical robot]
```

### Sim-to-Real Transfer

A central design goal of Playground is enabling zero-shot sim-to-real transfer — deploying a policy trained purely in simulation directly to physical hardware without additional fine-tuning — from both state and pixel inputs, and the framework has been demonstrated across diverse robot embodiments including quadrupeds, humanoids, dexterous hands, and robotic arms. Reproducibility is treated as a first-class concern: the project provides a complete training pipeline alongside notebooks, hyperparameters, and training curves, intended to enable rapid iteration between simulation and real-world deployment.

### Installation and Getting Started

```bash
# Recommended: install from source for the latest fixes and features
git clone https://github.com/google-deepmind/mujoco_playground
cd mujoco_playground
pip install -e .

# Alternative: direct PyPI install
pip install playground
```

**Key Points**

- Requires Python 3.10 or later.
- With a simple `pip install playground`, researchers can train policies in minutes on a single GPU — a design emphasis on low setup friction relative to many custom RL simulation stacks.
- Installing from source is recommended to pick up the latest MuJoCo bug fixes and Playground feature updates ahead of the next PyPI release.

### Example: Minimal Training Loop (conceptual)

```python
import jax
from mujoco_playground import registry
from brax.training.agents.ppo import train as ppo

# Load a locomotion environment from the Playground registry
env_name = "Go1JoystickFlatTerrain"
env = registry.load(env_name)

# Configure and launch PPO training (illustrative — see project
# notebooks for exact hyperparameter schemas per environment)
make_inference_fn, params, metrics = ppo.train(
    environment=env,
    num_timesteps=50_000_000,
    num_envs=4096,          # GPU-parallelized environment instances
    episode_length=1000,
    seed=0,
)

# Export trained policy for Sim2Sim / deployment validation
# (project tooling provides ONNX export utilities for this step)
```

**Example**

- Quadruped locomotion (e.g., a Unitree Go1-style joystick-controlled flat-terrain task) is a representative Playground benchmark environment used to validate both training throughput and sim-to-real transfer quality.
- The 4096-environment parallelism figure above is illustrative of the scale GPU-vectorized MJX/Warp simulation is designed to support; actual counts depend on GPU memory and per-environment complexity. [Inference: exact recommended environment counts are task- and hardware-dependent and should be tuned against the project's published benchmark configurations rather than assumed universally.]

### Licensing and Attribution

Playground's own code is released under the Apache License, Version 2.0. Certain assets are separately licensed — for example, rough-terrain locomotion textures sourced from Polyhaven are distributed under CC0 — so users integrating custom scenes should verify per-asset licensing rather than assuming a single blanket license applies to all bundled content.

### MuJoCo vs. MuJoCo Playground — Scope Comparison

| Aspect | MuJoCo (core engine) | MuJoCo Playground |
| --- | --- | --- |
| Role | General-purpose physics simulation library | Full robot-learning framework built atop MuJoCo/MJX |
| Parallelism | Traditionally CPU-oriented, single/few-instance | GPU-vectorized, thousands of parallel environments via MJX/Warp |
| Scope | Physics only (dynamics, contact, actuation) | Physics + batch rendering + RL training environments + deployment tooling |
| Target workflow | Custom simulation authoring, system identification | End-to-end RL research and sim-to-real transfer pipeline |
| Vision support | Requires external rendering integration | Integrated batch renderer (Madrona / MJWarp) for pixel-input policies |

### Common Pitfalls

- **Assuming MJX and MuJoCo Warp are drop-in equivalent backends** — while Playground supports both, they have different maturity profiles and performance characteristics; benchmark both paths for a given environment before standardizing on one for a research pipeline.
- **Treating zero-shot sim-to-real as guaranteed** — the framework is designed to *enable* zero-shot transfer, but actual transfer success remains task-, robot-, and reward-design-dependent. [Unverified: transfer fidelity for any specific custom environment depends on physical modeling accuracy and is not automatically guaranteed by the framework alone.]
- **Overlooking per-asset licensing** — mixing CC0 terrain textures with Apache-2.0 framework code is fine as shipped, but custom asset additions should be checked individually before redistribution.
- **Underprovisioning GPU memory** for large parallel-environment counts, which can silently degrade training throughput rather than fail outright.

**Related Topics**

- Reinforcement learning fundamentals: PPO and policy optimization for continuous control
- JAX-based vectorized simulation and the MJX architecture
- Sim-to-real transfer methodology and domain randomization for RL policies
- Comparative evaluation of GPU-accelerated physics backends (MJX, MuJoCo Warp, Isaac's Newton integration)
- ONNX policy export and Sim2Sim validation workflows
- Dexterous manipulation and tendon-driven hand modeling in simulation
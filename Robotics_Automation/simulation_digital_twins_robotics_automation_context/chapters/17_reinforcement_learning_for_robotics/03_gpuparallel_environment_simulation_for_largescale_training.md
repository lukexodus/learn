## GPU-Parallel Environment Simulation for Large-Scale Training


### Overview

Reinforcement learning (RL) for robotics is sample-hungry. Classical pipelines run one simulator instance per CPU core, so wall-clock time is dominated by simulation and by host-to-device data transfer between the simulator (CPU) and the policy network (GPU). **GPU-parallel environment simulation** removes this bottleneck by executing thousands of environment instances simultaneously on a single GPU, keeping physics state, observations, rewards, and policy inference all resident in GPU memory. Tasks that once required a CPU cluster and hours or days (e.g., quadruped locomotion, in-hand dexterous manipulation) can be trained on a single workstation GPU in minutes to hours, though exact speedups depend on hardware, scene complexity, and implementation.

**Key Points**

- Thousands to tens of thousands of environments are stepped in lock-step as batched tensor operations.
- Simulation state lives in GPU memory as tensors; observations and rewards are never copied to the CPU.
- On-policy algorithms such as Proximal Policy Optimization (PPO) benefit most, because they consume large synchronous batches.
- Throughput is commonly reported in environment steps per second (often $10^5$ to $10^6$+ on a single high-end GPU for simple robots) [Inference: figures vary widely with robot, contact count, and sensors].
- Correctness depends on domain randomization, reset logic, and careful handling of sim-to-real gaps, not just raw speed.

### Why GPU Parallelism Matters

**CPU-based pipeline (traditional):**

1. Policy runs on GPU, produces actions.
2. Actions are copied to CPU.
3. $N$ CPU workers step physics.
4. Observations are copied back to GPU.
5. Repeat.

Each step pays inter-process communication and PCIe transfer latency, and $N$ is limited by core count (typically 16 to 128).

**GPU-native pipeline:**

1. Policy network (GPU tensor) outputs an action tensor of shape `[num_envs, action_dim]`.
2. Physics kernels consume the action tensor directly on the GPU.
3. Observation, reward, and done tensors are produced on the GPU.
4. The rollout buffer is written on the GPU; the optimizer reads from it directly.

There is no host round-trip in the training loop, and $N$ is limited by GPU memory and compute rather than core count.

### Architecture

```mermaid
flowchart LR
    subgraph GPU["Single GPU (all tensors resident in VRAM)"]
        P["Policy Network<br/>(batched inference)"] -->|"actions [N, A]"| S["Batched Physics Solver<br/>(N parallel envs)"]
        S --> O["Observation / Reward / Done<br/>Kernels"]
        O -->|"obs [N, D], rew [N], done [N]"| B["Rollout Buffer<br/>[T, N, ...]"]
        O -->|"obs [N, D]"| P
        B --> L["Learner (PPO / SAC)<br/>gradient update"]
        L -->|"updated weights"| P
        S --> R["Reset Logic<br/>(masked, per-env)"]
        R --> S
    end
    DR["Domain Randomization<br/>Parameters"] --> S
    CPU["CPU: launch, logging,<br/>checkpointing only"] -.-> GPU
```

### Core Concepts

#### Data-Parallel Simulation

Each environment is an independent copy of the same scene (same topology, different state). State is stored in structure-of-arrays (SoA) tensors:

| Quantity | Shape |
| --- | --- |
| Joint positions $q$ | `[N, num_dof]` |
| Joint velocities $\dot{q}$ | `[N, num_dof]` |
| Root pose | `[N, 7]` (position + quaternion) |
| Contact forces | `[N, num_bodies, 3]` |
| Actions | `[N, action_dim]` |

Because all environments share a structure, physics kernels launch as one GPU grid where the batch index maps to the environment index, giving coalesced memory access.

#### Lock-Step Stepping

All $N$ environments advance one control step together. If environment $i$ terminates early, it is not stepped in isolation; instead a **reset mask** identifies it, and its state is overwritten from a reset distribution at the next opportunity while the remaining environments continue.

#### Throughput Model

Approximate throughput in environment steps per second:

$$\text{SPS} = \frac{N \cdot k}{t_{\text{physics}}(N) + t_{\text{obs}}(N) + t_{\text{policy}}(N)}$$

where $N$ is the number of environments, $k$ is the number of physics substeps folded into one control step (often absorbed into $t_{\text{physics}}$), and each $t$ term is the GPU time per control step. Throughput increases roughly linearly with $N$ until the GPU saturates, after which $t$ grows proportionally and SPS plateaus.

### Major Frameworks and Simulators

| Framework | Backend | Notes |
| --- | --- | --- |
| NVIDIA Isaac Gym (Preview, legacy) | PhysX GPU pipeline | Pioneered tensor-API GPU RL for robotics; superseded by Isaac Lab |
| NVIDIA Isaac Lab | Isaac Sim / PhysX (Omniverse) | Modular successor supporting GPU-parallel RL, sensors, and rendering |
| MuJoCo MJX | JAX (XLA) | MuJoCo physics reimplemented in JAX; runs on GPU/TPU via `jax.vmap` |
| MuJoCo Warp | NVIDIA Warp | GPU-accelerated MuJoCo implementation [Inference: maturity and feature parity evolve quickly; verify against current documentation] |
| Brax | JAX | Differentiable, fully JIT-compiled physics and RL algorithms |
| ManiSkill (v3) | SAPIEN / PhysX GPU | GPU-parallelized manipulation with parallel rendering |
| Genesis | Custom GPU engine | Generative physics platform emphasizing GPU-parallel speed [Unverified: performance claims vary by benchmark] |
| Newton | NVIDIA Warp | Open-source GPU physics engine effort in the Warp ecosystem [Inference: API and status are evolving] |

### Practical Example 1: Tensor-API Pattern (Isaac-Style)

This example shows the canonical structure of a GPU-parallel RL environment using PyTorch tensors. The physics call is abstracted, since the specific simulator API differs between frameworks and versions.

```python
import torch

class ParallelReachEnv:
    """Minimal GPU-parallel environment skeleton (framework-agnostic pattern)."""

    def __init__(self, num_envs: int, device: str = "cuda:0"):
        self.N = num_envs
        self.device = device
        self.num_dof = 7
        self.max_steps = 200

        # All state as GPU tensors
        self.q = torch.zeros(self.N, self.num_dof, device=device)
        self.qd = torch.zeros(self.N, self.num_dof, device=device)
        self.target = torch.zeros(self.N, 3, device=device)
        self.progress = torch.zeros(self.N, dtype=torch.long, device=device)

        self.obs_dim = 2 * self.num_dof + 3
        self.act_dim = self.num_dof

    def reset_idx(self, env_ids: torch.Tensor):
        """Reset only the environments listed in env_ids (masked reset)."""
        n = env_ids.numel()
        self.q[env_ids] = 0.1 * torch.randn(n, self.num_dof, device=self.device)
        self.qd[env_ids] = 0.0
        self.target[env_ids] = torch.rand(n, 3, device=self.device) - 0.5
        self.progress[env_ids] = 0

    def compute_obs(self):
        return torch.cat([self.q, self.qd, self.target], dim=-1)

    def step(self, actions: torch.Tensor):
        # actions: [N, act_dim], already on GPU
        # --- physics step (placeholder for simulator call) ---
        dt = 0.02
        self.qd += dt * actions.clamp(-1.0, 1.0)
        self.q += dt * self.qd
        # ------------------------------------------------------
        self.progress += 1

        obs = self.compute_obs()
        ee_pos = self.q[:, :3]  # toy forward kinematics
        dist = torch.norm(ee_pos - self.target, dim=-1)
        reward = -dist

        timeout = self.progress >= self.max_steps
        success = dist < 0.02
        done = timeout | success

        # Masked reset of finished envs, without leaving the GPU
        done_ids = done.nonzero(as_tuple=False).squeeze(-1)
        if done_ids.numel() > 0:
            self.reset_idx(done_ids)
            obs = self.compute_obs()  # refresh obs for reset envs

        return obs, reward, done, {"time_outs": timeout}
```

**Key Points**

- No `.cpu()` or `.numpy()` calls occur in the step path.
- Resets are index-based (`reset_idx`) so only terminated environments are re-initialized.
- Time-out terminations are reported separately so the learner can bootstrap the value function correctly instead of treating them as true terminal states.

### Practical Example 2: Rollout Collection and PPO Update

```python
import torch
import torch.nn as nn

class ActorCritic(nn.Module):
    def __init__(self, obs_dim, act_dim, hidden=256):
        super().__init__()
        self.actor = nn.Sequential(
            nn.Linear(obs_dim, hidden), nn.ELU(),
            nn.Linear(hidden, hidden), nn.ELU(),
            nn.Linear(hidden, act_dim),
        )
        self.critic = nn.Sequential(
            nn.Linear(obs_dim, hidden), nn.ELU(),
            nn.Linear(hidden, hidden), nn.ELU(),
            nn.Linear(hidden, 1),
        )
        self.log_std = nn.Parameter(torch.zeros(act_dim))

    def act(self, obs):
        mean = self.actor(obs)
        dist = torch.distributions.Normal(mean, self.log_std.exp())
        a = dist.sample()
        return a, dist.log_prob(a).sum(-1), self.critic(obs).squeeze(-1)


def collect_rollout(env, policy, obs, horizon):
    N = env.N
    dev = env.device
    buf = {
        "obs": torch.zeros(horizon, N, env.obs_dim, device=dev),
        "act": torch.zeros(horizon, N, env.act_dim, device=dev),
        "logp": torch.zeros(horizon, N, device=dev),
        "val": torch.zeros(horizon, N, device=dev),
        "rew": torch.zeros(horizon, N, device=dev),
        "done": torch.zeros(horizon, N, device=dev),
    }
    with torch.no_grad():
        for t in range(horizon):
            a, logp, v = policy.act(obs)
            next_obs, r, d, _ = env.step(a)
            buf["obs"][t], buf["act"][t] = obs, a
            buf["logp"][t], buf["val"][t] = logp, v
            buf["rew"][t], buf["done"][t] = r, d.float()
            obs = next_obs
        last_val = policy.critic(obs).squeeze(-1)
    return buf, obs, last_val


def compute_gae(buf, last_val, gamma=0.99, lam=0.95):
    T, N = buf["rew"].shape
    adv = torch.zeros(T, N, device=buf["rew"].device)
    last_gae = torch.zeros(N, device=buf["rew"].device)
    for t in reversed(range(T)):
        next_val = last_val if t == T - 1 else buf["val"][t + 1]
        nonterminal = 1.0 - buf["done"][t]
        delta = buf["rew"][t] + gamma * next_val * nonterminal - buf["val"][t]
        last_gae = delta + gamma * lam * nonterminal * last_gae
        adv[t] = last_gae
    returns = adv + buf["val"]
    return adv, returns
```

The generalized advantage estimator (GAE) used above is:

$$\hat{A}_t = \sum_{l=0}^{\infty} (\gamma \lambda)^l \delta_{t+l}, \qquad \delta_t = r_t + \gamma V(s_{t+1}) - V(s_t)$$

The PPO clipped surrogate objective optimized on the collected batch is:

$$L^{\text{CLIP}}(\theta) = \mathbb{E}_t\left[\min\left(r_t(\theta)\hat{A}_t,\ \text{clip}(r_t(\theta), 1-\epsilon, 1+\epsilon)\hat{A}_t\right)\right], \quad r_t(\theta) = \frac{\pi_\theta(a_t|s_t)}{\pi_{\theta_{\text{old}}}(a_t|s_t)}$$

With $N$ environments and horizon $T$, each iteration yields a batch of $N \cdot T$ transitions (for example, $4096 \times 24 \approx 98{,}000$), which is then split into mini-batches for several optimization epochs.

### Practical Example 3: JAX-Based Parallelism with vmap

JAX-based simulators (MJX, Brax) achieve parallelism through `jax.vmap` and `jax.jit`, compiling the entire environment step into a fused XLA program.

```python
import jax
import jax.numpy as jnp

def single_env_step(state, action):
    # Pure function: state -> new state (toy dynamics)
    q, qd = state
    qd = qd + 0.02 * jnp.clip(action, -1.0, 1.0)
    q = q + 0.02 * qd
    reward = -jnp.linalg.norm(q)
    return (q, qd), reward

# Vectorize across the environment axis, then compile
batched_step = jax.jit(jax.vmap(single_env_step))

N, dof = 4096, 7
key = jax.random.PRNGKey(0)
q0 = jnp.zeros((N, dof))
qd0 = jnp.zeros((N, dof))
actions = jax.random.normal(key, (N, dof))

(q1, qd1), rewards = batched_step((q0, qd0), actions)
print(rewards.shape)  # (4096,)
```

**Output**

```plaintext
(4096,)
```

To fuse the rollout horizon as well, wrap the loop in `jax.lax.scan`, which lets XLA compile an entire multi-step rollout into a single device program and avoids Python overhead per step.

### Domain Randomization at Scale

GPU-parallel training makes **domain randomization** (DR) cheap because each environment can hold different physical parameters simultaneously. Instead of resampling per episode on the CPU, parameters are stored as per-environment tensors:

| Parameter | Typical Randomization |
| --- | --- |
| Friction coefficient | Uniform over a range per environment |
| Link masses | Scaled by a factor per environment |
| Motor strength / gains | Per-environment multipliers |
| Actuation latency | Per-environment delay buffers |
| Observation noise | Additive Gaussian per step |
| External pushes | Random impulses at intervals |

```python
# Per-environment randomization tensors, sampled at reset
friction = torch.empty(N, device=dev).uniform_(0.4, 1.2)
mass_scale = torch.empty(N, device=dev).uniform_(0.8, 1.2)
kp_scale = torch.empty(N, device=dev).uniform_(0.9, 1.1)

# Applied inside the step, e.g. a PD torque with per-env gain scaling:
torque = kp_scale.unsqueeze(-1) * kp * (q_target - q) - kd * qd
```

**Key Points**

- Randomizing physical properties at runtime may require simulator-specific setter APIs; on some backends, changing certain properties (e.g., body masses) after scene finalization has restrictions or performance costs.
- A curriculum can adjust randomization ranges over training, widening them as the policy improves.
- Excessively wide DR can yield overly conservative policies, so ranges should be validated against measured hardware parameters.

### Terrain and Curriculum

A common large-scale pattern for legged locomotion places many terrain patches (slopes, stairs, rough ground, discrete obstacles) in one scene, with each environment assigned a terrain row/column. A **terrain curriculum** promotes environments to harder terrain when the robot traverses far enough and demotes them on failure:

```mermaid
flowchart TD
    A["Env terminates"] --> B{"Distance traveled<br/>> threshold?"}
    B -- "Yes" --> C["Increase terrain level"]
    B -- "No" --> D{"Distance < fraction<br/>of commanded?"}
    D -- "Yes" --> E["Decrease terrain level"]
    D -- "No" --> F["Keep level"]
    C --> G["Reset env on new terrain"]
    E --> G
    F --> G
```

This keeps every environment at an appropriate difficulty automatically and produces a spread of task difficulties in each batch.

### Performance Engineering

#### Choosing the Number of Environments

- Too few environments underutilize the GPU; too many exceed memory or push per-step latency up without improving SPS.
- Practical range for locomotion tasks: several thousand (e.g., 2,048 to 16,384) environments [Inference: optimum varies by robot, contact complexity, and GPU].
- Rule of thumb: increase $N$ until SPS stops growing, then check that the learning curve per wall-clock time (not just per step) still improves.

#### Memory Considerations

Approximate GPU memory budget:

$$M \approx N \cdot \left( m_{\text{state}} + m_{\text{contacts}} + m_{\text{sensors}} \right) + M_{\text{buffers}} + M_{\text{policy}}$$

Camera and depth sensors dominate memory when enabled, so vision-based tasks support far fewer parallel environments than proprioceptive-only tasks.

#### Bottleneck Checklist

| Symptom | Likely Cause | Mitigation |
| --- | --- | --- |
| Low GPU utilization | Python overhead, small $N$ | Increase $N$, use JIT / CUDA graphs |
| Frequent host syncs | `.item()`, `.cpu()`, Python `if` on tensors | Keep logic tensorized, use masks |
| Slow resets | Per-environment Python loops | Vectorize reset with index tensors |
| Physics dominates | Many contacts, small timestep | Larger timestep, fewer substeps, simplified collision meshes |
| Memory errors | Large $N$ with rendering | Reduce $N$, lower resolution, use tiled rendering |

#### Techniques

- **CUDA graphs / `torch.compile`**: reduce kernel launch overhead for the policy and reward computation [Inference: gains depend on model size and PyTorch version].
- **Mixed precision**: use FP16/BF16 for policy inference where stability permits; physics is typically kept in FP32.
- **Collision simplification**: replace detailed meshes with primitives or convex hulls.
- **Decimation**: run physics at a high rate (e.g., 200 Hz) while the policy acts at a lower rate (e.g., 50 Hz), so physics substeps per control step equal the decimation factor.
- **Tiled rendering**: batch camera rendering across environments into a single large image for vision-based policies.

### Multi-GPU and Distributed Scaling

When a single GPU is insufficient, training scales in two ways:

1. **Data-parallel multi-GPU**: each GPU hosts its own set of environments and a replica of the policy. Gradients are averaged with an all-reduce (e.g., via NCCL) before the optimizer step, so all replicas remain synchronized.
2. **Multi-node**: the same pattern extends across machines, with communication cost growing as network bandwidth becomes the bottleneck.

$$g = \frac{1}{G}\sum_{i=1}^{G} g_i$$

where $g_i$ is the gradient computed on GPU $i$ and $G$ is the number of GPUs. Effective batch size grows to $G \cdot N \cdot T$, so the learning rate and mini-batch settings often need retuning [Inference: linear-scaling heuristics are not universally valid for RL].

### Algorithm Considerations

| Algorithm | Fit for GPU-Parallel Simulation |
| --- | --- |
| PPO | Excellent: consumes large on-policy batches; the dominant choice |
| SAC / TD3 (off-policy) | Viable with large replay buffers on GPU and high update-to-data ratios; often more sample-efficient but less wall-clock-friendly at extreme scale |
| Evolution strategies | Naturally parallel across environments; simple but sample-inefficient |
| Differentiable-simulation methods | Possible on JAX/Warp backends; gradients through contact can be noisy or discontinuous |
| Asymmetric actor-critic | The critic receives privileged simulation state (e.g., terrain, friction) unavailable to the deployed actor |

**Asymmetric actor-critic** is especially natural in GPU simulation because privileged state is already resident in tensors and costs nothing to read.

### Sim-to-Real Considerations

Massive parallelism does not remove the reality gap; it makes it faster to train policies that exploit simulator inaccuracies. Mitigations include:

- Domain randomization over dynamics, latency, and sensor noise.
- Actuator models fitted to real motor data (e.g., a learned actuator network) instead of ideal torque sources.
- Observation delay and noise models matching the real sensing pipeline.
- Regularization terms (action smoothness, torque limits) that discourage brittle high-frequency behaviors.
- Validation on hardware or a higher-fidelity simulator, since simulation-only reward is not a guarantee of real-world performance.

### Common Pitfalls

**Key Points**

- **Reset bias**: if terminated environments reset to easy states only, the training distribution may not match deployment.
- **Time-out handling**: treating time-outs as true terminals biases the value function; bootstrap on time-outs.
- **Synchronized episodes**: if all environments reset at the same step, gradient statistics become correlated; randomize initial episode lengths.
- **Non-determinism**: GPU floating-point reductions and contact solvers may produce run-to-run variation even with fixed seeds; behavior may vary by backend and version.
- **Reward hacking at scale**: with millions of samples per minute, policies find and exploit reward loopholes quickly, so reward terms need monitoring and unit tests.
- **Sensor cost blowup**: enabling cameras or many raycasts can reduce feasible $N$ by orders of magnitude.

### Diagnostic Metrics

Track these during large-scale runs:

| Metric | Purpose |
| --- | --- |
| Steps per second (SPS) | Simulation and training throughput |
| GPU utilization / memory | Detect underuse or memory pressure |
| Mean episode length and return | Learning progress |
| Time-out vs. failure termination rates | Distinguish success/stability from failure |
| Per-reward-term contributions | Debug reward design |
| Terrain / curriculum level distribution | Verify curriculum progress |
| Policy entropy and KL divergence | Detect premature convergence or unstable updates |

### Illustration: Batched Environment Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" role="img" aria-label="GPU-parallel environment layout">
<title>GPU-Parallel Environment Layout (svg_diagram)</title>
<rect x="10" y="10" width="620" height="280" rx="10" fill="#f5f7fa" stroke="#334155" stroke-width="2" />
<text x="320" y="35" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">GPU-Parallel Environment Layout (svg_diagram)</text>
<rect x="30" y="55" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="95" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Env 0</text>
<text x="95" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#334155">q[0], qd[0]</text>
<rect x="175" y="55" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="240" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Env 1</text>
<text x="240" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#334155">q[1], qd[1]</text>
<rect x="320" y="55" width="130" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="385" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Env 2</text>
<text x="385" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#334155">q[2], qd[2]</text>

<text x="490" y="90" font-family="sans-serif" font-size="20" fill="`#0f172a`">...</text>

<rect x="510" y="55" width="100" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="560" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Env N-1</text>
<text x="560" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#334155">q[N-1]</text>
<line x1="95" y1="115" x2="320" y2="170" stroke="#475569" stroke-width="1.5" />
<line x1="240" y1="115" x2="320" y2="170" stroke="#475569" stroke-width="1.5" />
<line x1="385" y1="115" x2="320" y2="170" stroke="#475569" stroke-width="1.5" />
<line x1="560" y1="115" x2="320" y2="170" stroke="#475569" stroke-width="1.5" />
<rect x="170" y="170" width="300" height="50" rx="8" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="320" y="192" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">Batched Physics Kernel (one launch)</text>
<text x="320" y="209" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#334155">thread/block index maps to env index</text>
<line x1="320" y1="220" x2="320" y2="245" stroke="#475569" stroke-width="1.5" />
<rect x="170" y="245" width="300" height="35" rx="8" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<text x="320" y="267" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">obs [N,D] · rew [N] · done [N] (GPU tensors)</text>
</svg>

### Choosing a Stack

| Goal | Reasonable Starting Point |
| --- | --- |
| Legged locomotion with PhysX contact fidelity | Isaac Lab |
| Manipulation with GPU-parallel rendering | ManiSkill or Isaac Lab |
| Research on JAX toolchains, TPU support, or differentiability | MJX or Brax |
| Rapid prototyping of new physics or tasks in Python | Warp-based tooling or Genesis [Inference: ecosystem maturity varies] |

Framework APIs, installation procedures, and supported features change frequently; consult each project's current documentation before adopting a stack, and pin versions for reproducibility.

### Conclusion

GPU-parallel environment simulation turns RL for robotics from a cluster-scale workload into a single-GPU workflow by keeping physics, observations, rewards, and learning entirely on the device. The main engineering concerns are tensorized resets, correct time-out handling, per-environment domain randomization, careful memory budgeting, and validating that fast training translates into robust real-world behavior. Speed amplifies both good and bad design decisions, so reward design, randomization ranges, and sim-to-real validation deserve as much attention as raw throughput.

### Related Topics

- Proximal Policy Optimization (PPO) hyperparameters for massively parallel training
- Domain randomization and automatic domain randomization (ADR)
- Terrain and task curricula for legged locomotion
- Actuator network modeling and system identification
- Asymmetric actor-critic and privileged information distillation (teacher-student)
- Tiled and batched rendering for vision-based RL
- Differentiable simulation for policy optimization
- Multi-GPU and multi-node distributed RL
- JAX-based simulation with MJX and Brax
- Sim-to-real transfer validation and hardware-in-the-loop testing
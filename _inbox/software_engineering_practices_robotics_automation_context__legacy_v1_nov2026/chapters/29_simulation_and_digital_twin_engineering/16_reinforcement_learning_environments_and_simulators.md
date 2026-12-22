## Reinforcement Learning Environments and Simulators


### Scope and Motivation

A **reinforcement learning (RL) environment** is the software component that an RL agent interacts with: it exposes an observation, accepts an action, advances the underlying world, and returns a reward and termination information. In robotics and automation, the environment is almost always backed by a **simulator** (a physics engine, a discrete event model, or a hybrid), because training on physical hardware is slow, expensive, and unsafe during early exploration.

The environment is the **contract** between the learning algorithm and the world. A well-designed environment interface decouples algorithms from simulators, so the same agent code can train on MuJoCo, Isaac Lab, PyBullet, or a real robot with a thin adapter.

| Concern | Why environment design matters |
| --- | --- |
| Sample efficiency | Step throughput (steps per second) bounds how much experience can be collected |
| Learnability | Observation, action, and reward design determine whether a policy can be learned at all |
| Sim-to-real transfer | Mismatch between simulator and reality limits deployed performance |
| Reproducibility | Seeding, versioning, and determinism of the environment decide whether results are comparable |
| Safety | Constraints and termination logic encode what the robot must never do |
| Evaluation | Held-out scenarios and metrics must be separable from training configuration |

### Formal Foundations

#### Markov Decision Process

RL environments formalize sequential decision problems as a **Markov Decision Process (MDP)**, a tuple $(\mathcal{S}, \mathcal{A}, P, r, \gamma)$:

- $\mathcal{S}$: state space
- $\mathcal{A}$: action space
- $P(s' \mid s, a)$: transition dynamics
- $r(s, a, s')$: reward function
- $\gamma \in [0, 1)$: discount factor

The agent seeks a policy $\pi(a \mid s)$ maximizing the expected discounted return:

$$J(\pi) = \mathbb{E}_{\tau \sim \pi}\left[\sum_{t=0}^{T} \gamma^{t} r_t\right]$$

The state-value and action-value functions satisfy the Bellman equations:

$$V^{\pi}(s) = \mathbb{E}_{a \sim \pi}\left[r(s,a) + \gamma\, \mathbb{E}_{s' \sim P}\left[V^{\pi}(s')\right]\right]$$



$$Q^{\pi}(s,a) = r(s,a) + \gamma\, \mathbb{E}_{s' \sim P}\left[\sum_{a'} \pi(a' \mid s')\, Q^{\pi}(s', a')\right]$$

#### Partial Observability

Robots rarely observe the full state. The realistic model is a **Partially Observable MDP (POMDP)** with an observation function $O(o \mid s)$. Policies then need memory or history (frame stacking, recurrent networks, or transformer context) to infer hidden quantities such as velocities, contact state, or payload mass.

#### Episodic Structure: Termination vs. Truncation

Two distinct reasons end an episode, and conflating them corrupts value estimates:

| Signal | Meaning | Bootstrapping at the final step |
| --- | --- | --- |
| **Terminated** | A true terminal state was reached (goal achieved, robot fell, collision) | Target value is zero beyond this step |
| **Truncated** | A time limit or external cutoff ended the episode; the underlying process could continue | Bootstrap from the value of the next state |

Using a single `done` flag for both causes a systematic bias: time-limit truncations are treated as if the future return were zero, which biases value targets, especially for tasks with long horizons. Modern interfaces (Gymnasium) expose both flags separately.

The one-step TD target with correct handling:

$$y_t = r_t + \gamma\,(1 - \text{terminated}_t)\,V(s_{t+1})$$

### Environment Interface Standards

#### Gymnasium

**Gymnasium** (the maintained successor to OpenAI Gym) defines the most widely used single-agent interface. Core API:

| Method / attribute | Purpose |
| --- | --- |
| `reset(seed=None, options=None)` | Start a new episode; returns `(observation, info)` |
| `step(action)` | Advance one step; returns `(observation, reward, terminated, truncated, info)` |
| `observation_space`, `action_space` | Declarations of valid shapes and bounds (`Box`, `Discrete`, `MultiDiscrete`, `MultiBinary`, `Dict`, `Tuple`) |
| `render()` | Produce a visualization (mode set at construction) |
| `close()` | Release resources |
| `metadata`, `spec` | Rendering modes, frame rates, registration info |

Version details (for example, environment ID suffixes such as `-v5`) depend on the installed library version, so confirm against the documentation.

**Example**: A minimal custom environment: planar point robot reaching a goal

```python
import numpy as np
import gymnasium as gym
from gymnasium import spaces

class PointReachEnv(gym.Env):
    """2-D point mass controlled by velocity commands; reach a goal position."""

    metadata = {"render_modes": ["rgb_array"], "render_fps": 30}

    def __init__(self, dt=0.05, max_steps=200, goal_tol=0.05):
        super().__init__()
        self.dt = dt
        self.max_steps = max_steps
        self.goal_tol = goal_tol
        self.max_speed = 1.0
        # Observation: [px, py, vx, vy, gx - px, gy - py]
        high = np.full(6, np.inf, dtype=np.float32)
        self.observation_space = spaces.Box(-high, high, dtype=np.float32)
        # Action: desired acceleration in [-1, 1]^2
        self.action_space = spaces.Box(-1.0, 1.0, shape=(2,), dtype=np.float32)
        self._steps = 0

    def _obs(self):
        rel = self.goal - self.pos
        return np.concatenate([self.pos, self.vel, rel]).astype(np.float32)

    def reset(self, *, seed=None, options=None):
        super().reset(seed=seed)                       # seeds self.np_random
        self.pos = self.np_random.uniform(-1.0, 1.0, size=2)
        self.vel = np.zeros(2)
        self.goal = self.np_random.uniform(-1.0, 1.0, size=2)
        self._steps = 0
        return self._obs(), {}

    def step(self, action):
        action = np.clip(action, -1.0, 1.0)
        self.vel = np.clip(self.vel + action * self.dt, -self.max_speed, self.max_speed)
        self.pos = self.pos + self.vel * self.dt
        self._steps += 1

        dist = np.linalg.norm(self.goal - self.pos)
        reward = -dist - 0.01 * float(np.sum(action**2))   # shaped: distance + effort penalty
        terminated = bool(dist < self.goal_tol)            # true terminal state
        truncated = self._steps >= self.max_steps          # time limit
        if terminated:
            reward += 10.0                                 # success bonus
        return self._obs(), float(reward), terminated, truncated, {"dist": float(dist)}

env = PointReachEnv()
obs, info = env.reset(seed=0)
for _ in range(5):
    obs, r, term, trunc, info = env.step(env.action_space.sample())
print(obs.shape, round(r, 3), term, trunc)
```

**Output** (approximate; depends on the random draw)

```text
(6,) -1.05 False False
```

Key practices demonstrated: all randomness comes from `self.np_random` (so `reset(seed=...)` controls it), `terminated` and `truncated` are separate, and spaces are declared with explicit dtype.

**Example**: Validating an environment against the API

```python
from gymnasium.utils.env_checker import check_env

check_env(PointReachEnv())   # raises or warns on API violations (bounds, dtypes, seeding behavior)
```

#### Wrappers

Wrappers modify an environment without changing its code, enabling composition of preprocessing and logging:

| Wrapper purpose | Examples |
| --- | --- |
| Observation processing | Normalization, frame stacking, flattening dictionaries, adding history |
| Action processing | Rescaling to $[-1,1]$, clipping, action repeat, converting to joint targets |
| Reward processing | Clipping, scaling, adding shaping terms |
| Episode control | Time limits, auto-reset, termination conditions |
| Logging | Episode statistics, video recording |

```python
import gymnasium as gym
from gymnasium.wrappers import TimeLimit, RecordEpisodeStatistics, ClipAction

env = PointReachEnv(max_steps=10_000)
env = TimeLimit(env, max_episode_steps=300)     # sets truncation
env = ClipAction(env)
env = RecordEpisodeStatistics(env)              # adds episode return/length to `info`
```

Order matters: normalization statistics, for instance, must be computed in a consistent place, and saved with the policy, otherwise the deployed policy sees different input scales than the trained one.

#### Vectorized Environments

Vectorized environments step $N$ environment copies and return **batched** arrays, which amortizes policy-inference cost and raises throughput.

| Implementation | Mechanism | Strengths | Limits |
| --- | --- | --- | --- |
| `SyncVectorEnv` | Sequential in one process | Simple, deterministic, easy to debug | No CPU parallelism |
| `AsyncVectorEnv` | One subprocess per env | CPU parallelism | IPC overhead; start-method caveats |
| Native batched simulators | Thousands of envs on GPU in one process | Highest throughput | Limited to supported engines |
| EnvPool-style C++ pools | Thread pool in native code | Very high CPU throughput | Needs env implemented natively |

**Autoreset behavior** differs between libraries and versions: some reset a finished sub-environment immediately and return the first observation of the *next* episode along with the final reward, while others delay the reset until the following step. This affects how final observations and value bootstrapping are handled, so verify it for the installed version.

```python
import gymnasium as gym

envs = gym.make_vec("CartPole-v1", num_envs=8, vectorization_mode="sync")
obs, info = envs.reset(seed=42)
for _ in range(100):
    actions = envs.action_space.sample()
    obs, rewards, terminated, truncated, info = envs.step(actions)
envs.close()
```

The `make_vec` helper and its arguments are version-dependent.

#### Multi-Agent Interfaces

| Interface | Characteristics |
| --- | --- |
| **PettingZoo** | Gymnasium-style API for multi-agent environments; supports AEC (turn-based, one agent acts at a time) and Parallel (simultaneous actions) APIs |
| **RLlib multi-agent API** | Dict-keyed observations, actions, and rewards by agent ID; policy mapping functions |
| **Custom batched tensors** | In GPU simulators, agents are often a tensor dimension for speed |

Multi-agent robotics (fleets, swarms, multi-arm cells) needs decisions about **centralized training with decentralized execution (CTDE)**, parameter sharing between homogeneous agents, and communication constraints.

#### Environment Design Interface Comparison

| Concern | Gymnasium | Isaac Lab (manager-based / direct) | dm_control | Brax / MJX |
| --- | --- | --- | --- | --- |
| Batching | Via vector wrappers | Native (thousands per GPU process) | Typically one env per process | Native, JAX `vmap` |
| Data type | NumPy arrays | PyTorch tensors on GPU | NumPy arrays (`dm_env.TimeStep`) | JAX arrays |
| Randomization | User code | Configurable "events" | User code | User code with PRNG keys |
| Typical use | General RL | Large-scale robot learning | Continuous control benchmarks | Very high-throughput training |

Check each library's documentation for the current API, since interfaces evolve.

### Simulator Landscape for RL

| Simulator | Physics approach | Parallelism | Typical robotics RL use |
| --- | --- | --- | --- |
| **MuJoCo** | Generalized coordinates, soft convex contact | CPU per-instance; **MJX** (JAX) batched on GPU/TPU | Locomotion, manipulation, benchmarks |
| **Brax** | Differentiable, JAX-based, several pipelines | Massive GPU/TPU batching | Fast locomotion experiments |
| **NVIDIA Isaac Sim / Isaac Lab** | PhysX with GPU tensors, RTX rendering | Thousands of envs per GPU | Legged robots, manipulation, vision-based learning |
| **PyBullet** | Bullet engine, maximal-coordinate formulation | CPU per-instance | Lightweight prototyping, education |
| **Gazebo (gz sim)** | Pluggable engines (DART, Bullet variants, others) | Process-level | ROS 2 integrated systems and navigation |
| **ManiSkill** | GPU-parallel manipulation tasks | Batched GPU | Manipulation benchmarks and demos |
| **Genesis, Newton, and other newer GPU engines** | GPU-parallel, evolving feature sets | Batched GPU | Emerging; verify maturity and docs before adopting |
| **CARLA, AirSim-style** | Game-engine based sensors and vehicles | Process-level | Autonomous driving and aerial vehicles |
| **Webots, CoppeliaSim** | Multiple engine backends, built-in robot models | Process-level | Education, prototyping, industrial scenarios |

Recent and fast-moving projects change features and APIs frequently, so feature claims here should be checked against current documentation and release notes before a technology decision.

**Selection criteria:**

1. **Contact fidelity needs:** grasping and in-hand manipulation need accurate contact; locomotion on rigid terrain tolerates simpler models.
2. **Sensor needs:** camera, depth, and lidar require rendering support, which dominates cost.
3. **Throughput needs:** policy-gradient methods typically need billions of samples for hard tasks, so batched GPU simulation can be decisive [Inference: exact needs depend on the task and algorithm].
4. **Integration needs:** ROS 2 stack in the loop favors Gazebo or Isaac Sim with ROS bridges.
5. **Differentiability:** if gradients through physics are wanted, choose a differentiable engine.
6. **License and ecosystem:** consider commercial terms, community support, and available robot assets.

### Designing the Environment: Observations, Actions, Rewards

#### Observation Design

| Choice | Guidance |
| --- | --- |
| Proprioceptive state | Joint positions, velocities, previous action, base orientation (gravity vector in the body frame), commanded targets |
| Exteroceptive state | Height scans, object poses, depth or RGB images, lidar |
| Privileged information | Ground-truth friction, payload, terrain; available in simulation, not on hardware |
| Normalization | Scale to roughly unit variance using fixed or running statistics; save the statistics with the policy |
| History | Stack recent observations or actions to expose velocities and latency |
| Noise | Add sensor-like noise during training for robustness |

**Asymmetric actor-critic** and **teacher-student distillation** exploit privileged information: a critic or teacher sees ground-truth simulation variables during training, while the deployed actor or student uses only sensors available on the real robot.

Prefer representations that are **invariant to irrelevant quantities** (for example, relative goal position instead of absolute coordinates, base-frame quantities instead of world-frame) since they usually generalize better.

#### Action Design

| Action type | Description | Trade-offs |
| --- | --- | --- |
| Joint torques | Direct low-level control | Maximum flexibility; hard to learn; high sim-to-real sensitivity |
| Joint position targets with PD control | Policy outputs target angles; a PD loop tracks them | Smoother exploration, widely used for legged robots; gains become part of the sim-to-real gap |
| Joint velocity targets | Policy outputs velocity commands | Useful for wheeled or velocity-controlled arms |
| Task-space (end-effector) commands | Cartesian pose or twist deltas via inverse kinematics or operational-space control | Easier for manipulation; depends on IK quality and singularity handling |
| High-level skills or waypoints | Policy picks among parameterized skills | Short horizons; needs a skill library |

**Control frequency.** Policies commonly run at a lower rate than physics, with an **action repeat** (decimation) factor. If physics runs at $f_p$ and the policy at $f_c$, the decimation is

$$n_{dec} = \frac{f_p}{f_c}$$

which should be an integer. Typical choices run physics at hundreds of Hz and policies at tens of Hz, but specifics depend on the robot. The real control rate and latency must match what the simulator assumes.

**Action smoothing and rate limits.** Penalizing action changes, or low-pass filtering outputs, avoids jitter that real actuators cannot follow:

$$a_t^{applied} = \alpha\, a_t + (1 - \alpha)\, a_{t-1}^{applied}$$

#### Reward Design

Rewards define what the agent optimizes, and agents readily exploit loopholes (**reward hacking** or specification gaming).

| Reward component | Purpose | Notes |
| --- | --- | --- |
| Task progress | Distance to goal, velocity tracking, object height | Dense signals ease learning |
| Success bonus | Sparse terminal reward | Anchors the true objective |
| Energy / effort | Penalize torque, joint power | Promotes efficiency and hardware safety |
| Smoothness | Penalize action rate, joint acceleration | Reduces jerk |
| Safety / constraint | Penalize collisions, limit violations | Often better handled as constraints (see below) |
| Style / regularization | Penalize deviation from a nominal posture | Shapes natural-looking behavior |

**Reward shaping.** Adding a shaping term $F(s, s') = \gamma\,\Phi(s') - \Phi(s)$ for a potential function $\Phi$ preserves the optimal policy (potential-based reward shaping). Arbitrary shaping terms do not carry this guarantee and can change what is optimal.

**Example**: Velocity-tracking reward with exponential kernels (common in legged-robot training)

```python
import numpy as np

def tracking_reward(v_cmd_xy, v_xy, w_cmd_z, w_z, sigma_v=0.25, sigma_w=0.25):
    lin = np.exp(-np.sum((v_cmd_xy - v_xy) ** 2) / sigma_v)    # in (0, 1], 1 when perfect
    ang = np.exp(-((w_cmd_z - w_z) ** 2) / sigma_w)
    return 1.0 * lin + 0.5 * ang

def regularizers(torques, action, prev_action, joint_acc):
    return (-1e-5 * np.sum(torques ** 2)
            - 1e-2 * np.sum((action - prev_action) ** 2)
            - 2.5e-7 * np.sum(joint_acc ** 2))
```

Weights shown are illustrative placeholders, and good values are task- and robot-specific and found by iteration.

**Reward scale and normalization.** Many algorithms are sensitive to reward magnitude. Reward normalization (dividing by a running estimate of return standard deviation) is common, but it should be applied consistently and recorded.

**Constrained RL.** For safety-critical limits, a **Constrained MDP (CMDP)** adds cost signals $c(s,a)$ with a budget:

$$\max_{\pi}\; J_r(\pi) \quad \text{s.t.} \quad J_c(\pi) = \mathbb{E}\left[\sum_t \gamma^t c_t\right] \le d$$

Lagrangian methods, constrained policy optimization variants, and shielding or safety filters are common approaches. Environments for safe RL typically return the cost in `info` (for example, `info["cost"]`) alongside the reward.

#### Termination and Reset Design

- **Early termination** on failure (fall, self-collision, joint limit) speeds learning by cutting unproductive experience, but can encourage the agent to terminate early if rewards are negative on average. Keep per-step rewards positive or add explicit termination penalties accordingly.
- **Reset distribution.** Initial states should cover the states the policy will encounter, including perturbed and recovery states. Narrow reset distributions yield brittle policies.
- **Curriculum** over difficulty (terrain roughness, goal distance, disturbance magnitude) raises success rates on hard tasks (see Curriculum Learning below).

### Throughput and Performance Engineering

#### Throughput Metrics

$$\text{SPS} = \frac{N_{env} \cdot n_{steps}}{T_{wall}}$$

where SPS is environment steps per second across all environments. Training time to a target number of samples $N_{samples}$ is approximately

$$T_{train} \approx \frac{N_{samples}}{\text{SPS}_{eff}}$$

with $\text{SPS}_{eff}$ including learner time (gradient updates), not only simulation. For on-policy algorithms the learner and simulator often alternate, so end-to-end speed depends on both.

**Example**: Rough sizing: a task needing $2 \times 10^{9}$ samples at an effective $5 \times 10^{4}$ SPS takes about $4 \times 10^{4}$ s (about 11 hours). Real numbers depend on hardware, task, and implementation [Unverified for any specific setup].

#### Where Time Goes

| Component | Typical bottleneck | Mitigation |
| --- | --- | --- |
| Physics stepping | Contact solving, number of bodies | Simplify collision geometry, reduce solver iterations, larger step if stable |
| Rendering | Camera sensors, resolution | Lower resolution, fewer cameras, render only when needed, tiled batch rendering |
| Python overhead | Per-env loops, IPC | Batched tensors, GPU-resident pipelines, native vector envs |
| Host-device transfer | Copying observations between CPU and GPU | Keep simulation, observation computation, and policy on the same device |
| Learner | Large networks, small batches | Larger batches, mixed precision, efficient data loading |

**GPU-resident pipelines.** In frameworks where simulation state, observations, rewards, and resets are all tensors on the GPU, a training step involves no CPU transfer, which can raise throughput by orders of magnitude compared with CPU-based pipelines.

**Example**: A batched environment step in PyTorch style (conceptual structure)

```python
import torch

class BatchedReachEnv:
    """All N environments live in tensors on one device; no Python loop over envs."""

    def __init__(self, num_envs, device="cuda", dt=0.02, max_steps=200):
        self.n, self.dev, self.dt, self.max_steps = num_envs, device, dt, max_steps
        self.pos = torch.zeros(num_envs, 2, device=device)
        self.vel = torch.zeros(num_envs, 2, device=device)
        self.goal = torch.zeros(num_envs, 2, device=device)
        self.steps = torch.zeros(num_envs, dtype=torch.long, device=device)
        self.reset_idx(torch.arange(num_envs, device=device))

    def reset_idx(self, idx):
        k = len(idx)
        self.pos[idx] = torch.rand(k, 2, device=self.dev) * 2 - 1
        self.vel[idx] = 0.0
        self.goal[idx] = torch.rand(k, 2, device=self.dev) * 2 - 1
        self.steps[idx] = 0

    def obs(self):
        return torch.cat([self.pos, self.vel, self.goal - self.pos], dim=-1)

    def step(self, action):                       # action: (N, 2)
        action = action.clamp(-1, 1)
        self.vel = (self.vel + action * self.dt).clamp(-1, 1)
        self.pos = self.pos + self.vel * self.dt
        self.steps += 1

        dist = torch.linalg.norm(self.goal - self.pos, dim=-1)
        reward = -dist
        terminated = dist < 0.05
        truncated = self.steps >= self.max_steps

        done_idx = torch.nonzero(terminated | truncated).squeeze(-1)
        final_obs = self.obs()                    # observation before reset (for bootstrapping)
        if len(done_idx) > 0:
            self.reset_idx(done_idx)
        return self.obs(), reward, terminated, truncated, {"final_obs": final_obs}
```

Returning `final_obs` for truncated episodes lets the learner bootstrap correctly from the true last state instead of the post-reset observation.

#### Containerization and Scale-Out

RL experiments combine well with headless, containerized, and parallel execution: build a pinned image per experiment, run many seeds as independent jobs (Kubernetes Jobs, Slurm arrays, Ray), and collect metrics centrally. Set per-worker thread limits (for example `OMP_NUM_THREADS=1`) to avoid oversubscription, and pin GPU assignments explicitly.

### Domain Randomization and Sim-to-Real

#### The Reality Gap

A policy trained in simulation exploits simulator specifics. Sources of mismatch:

| Gap source | Examples |
| --- | --- |
| Dynamics | Friction, damping, inertia, motor models, backlash, compliance |
| Actuation | Torque limits, bandwidth, delays, PD gain mismatch |
| Sensing | Noise, bias, latency, calibration, quantization, rolling shutter |
| Contact and terrain | Contact stiffness, restitution, surface deformability |
| Visual | Lighting, textures, camera intrinsics, motion blur |
| Latency and timing | Control-loop jitter, communication delay |
| Unmodeled effects | Cable forces, thermal drift, wear |

#### Domain Randomization (DR)

DR trains over a **distribution of simulators** $p(\xi)$, with physical parameters $\xi$ sampled at each episode reset, so the policy learns behavior that works across the distribution:

$$\max_{\pi}\; \mathbb{E}_{\xi \sim p(\xi)}\; \mathbb{E}_{\tau \sim \pi,\, \xi}\left[\sum_t \gamma^t r_t\right]$$

If the real system's parameters lie inside the support of $p(\xi)$ and the policy has enough capacity or adaptivity, transfer can succeed. Too narrow a distribution misses reality, while too wide a distribution makes the problem unnecessarily hard and yields conservative policies.

**Example**: Randomization configuration and sampling

```python
import numpy as np
from dataclasses import dataclass

@dataclass
class RandomizationConfig:
    friction: tuple = (0.4, 1.2)             # multiplicative or absolute range, task-specific
    payload_kg: tuple = (0.0, 2.0)
    kp_scale: tuple = (0.8, 1.2)
    kd_scale: tuple = (0.8, 1.2)
    motor_strength: tuple = (0.9, 1.1)
    action_delay_steps: tuple = (0, 2)       # integer range, inclusive
    obs_noise_std: tuple = (0.0, 0.02)

def sample_params(cfg: RandomizationConfig, rng: np.random.Generator) -> dict:
    return {
        "friction": rng.uniform(*cfg.friction),
        "payload_kg": rng.uniform(*cfg.payload_kg),
        "kp_scale": rng.uniform(*cfg.kp_scale),
        "kd_scale": rng.uniform(*cfg.kd_scale),
        "motor_strength": rng.uniform(*cfg.motor_strength),
        "action_delay_steps": int(rng.integers(cfg.action_delay_steps[0],
                                               cfg.action_delay_steps[1] + 1)),
        "obs_noise_std": rng.uniform(*cfg.obs_noise_std),
    }
```

Ranges above are placeholders. Real ranges should come from measured uncertainty on the specific hardware (system identification), not guesses.

**Variants and related techniques:**

| Technique | Idea |
| --- | --- |
| Uniform DR | Independent uniform ranges per parameter |
| Automatic DR (ADR) | Expand ranges automatically as the policy succeeds, creating a curriculum over randomization |
| Domain adaptation / system identification | Estimate real parameters, then narrow the simulator distribution |
| Adaptive policies (RMA-style, history encoders) | The policy infers latent environment parameters from recent history and adapts online |
| Real-to-sim calibration | Fit simulator parameters to real trajectory data |
| Residual or learned actuator models | Neural network or analytical model of actuator behavior fit to hardware data |
| Fine-tuning on hardware | Short real-world adaptation after sim training |

**Observation-side randomization:** randomize camera pose, lighting, textures, distractors, and image noise for vision policies.

**Verifying that DR helps:** evaluate on **held-out parameter settings** and, if possible, on hardware or a higher-fidelity independent simulator (**sim-to-sim transfer test**), because a policy that works only in the training simulator may be exploiting engine quirks.

### Curriculum and Exploration

| Strategy | Mechanism | Use |
| --- | --- | --- |
| Difficulty curriculum | Increase terrain roughness, goal distance, disturbances based on success rate | Legged locomotion, manipulation |
| Reset-state curriculum | Start episodes nearer to goals or from demonstrated states, progressively widening | Long-horizon, sparse-reward tasks |
| Teacher-student / privileged learning | Train with ground-truth, distill to sensor-only policy | Perception-heavy tasks |
| Demonstrations (imitation + RL) | Warm-start policy or replay buffer with expert data | Manipulation with sparse rewards |
| Intrinsic motivation | Novelty or curiosity bonuses | Sparse-reward exploration |
| Hindsight relabeling (HER) | Relabel goals in goal-conditioned tasks | Sparse goal reaching |

**Example**: Success-rate-driven terrain curriculum

```python
import numpy as np

class TerrainCurriculum:
    def __init__(self, n_levels=10, up_threshold=0.75, down_threshold=0.25):
        self.n_levels = n_levels
        self.up = up_threshold
        self.down = down_threshold

    def update(self, level, success_rate):
        if success_rate > self.up:
            return min(level + 1, self.n_levels - 1)
        if success_rate < self.down:
            return max(level - 1, 0)
        return level
```

Curriculum thresholds should be evaluated over enough episodes to be statistically meaningful, otherwise levels oscillate on noise.

### Algorithms and How Environments Constrain Them

| Algorithm family | Examples | Environment implications |
| --- | --- | --- |
| On-policy policy gradient | PPO, TRPO | Needs large batches; thrives with massively parallel environments; fresh data each update |
| Off-policy actor-critic | SAC, TD3, DDPG | Sample-efficient; works with fewer envs; replay buffer; careful handling of truncation |
| Value-based | DQN and variants | Discrete actions |
| Model-based | Dreamer-style world models, MPC with learned dynamics | Smaller sample counts; needs consistent action/observation formats for model learning |
| Offline RL | CQL, IQL, and others | Fixed datasets; environment used for evaluation only |
| Imitation / behavior cloning | BC, DAgger, diffusion policies | Environment supplies rollouts and evaluation |
| Evolutionary / population-based | ES, CMA-ES, PBT | Highly parallel, need many full-episode rollouts |

**Example**: Training PPO with a standard library on a Gymnasium environment (Stable-Baselines3 style)

```python
import gymnasium as gym
from stable_baselines3 import PPO
from stable_baselines3.common.env_util import make_vec_env
from stable_baselines3.common.vec_env import VecNormalize

def make():
    return PointReachEnv()

venv = make_vec_env(make, n_envs=16, seed=0)
venv = VecNormalize(venv, norm_obs=True, norm_reward=True, clip_obs=10.0)

model = PPO("MlpPolicy", venv, n_steps=256, batch_size=1024,
            gamma=0.99, gae_lambda=0.95, learning_rate=3e-4, seed=0, verbose=0)
model.learn(total_timesteps=500_000)

model.save("point_reach_ppo")
venv.save("point_reach_vecnormalize.pkl")     # normalization statistics must ship with the policy
```

Library names, signatures, and defaults depend on the installed version. The key practice is persisting the normalization statistics with the model.

**Example**: Deterministic evaluation on a separate environment

```python
import numpy as np

def evaluate(model, env, n_episodes=50, seed=1000):
    returns, successes = [], []
    for ep in range(n_episodes):
        obs, _ = env.reset(seed=seed + ep)
        done, ep_ret = False, 0.0
        while not done:
            action, _ = model.predict(obs, deterministic=True)
            obs, r, terminated, truncated, info = env.step(action)
            ep_ret += r
            done = terminated or truncated
        returns.append(ep_ret)
        successes.append(float(terminated))
    return np.mean(returns), np.std(returns, ddof=1), np.mean(successes)
```

Evaluation uses fixed evaluation seeds distinct from training seeds, deterministic action selection, and a fresh environment instance.

### Evaluation, Benchmarking, and Statistical Practice

RL results are notoriously variable across random seeds. Rigorous practice:

1. **Multiple seeds:** report results over several independent training runs (five or more is common, more for high-variance tasks), not one.
2. **Confidence intervals:** use bootstrap confidence intervals over seeds, and report interquartile mean or median rather than only the mean when distributions are heavy-tailed.
3. **Separate train and eval environments**, including held-out randomization parameters and scenarios.
4. **Fixed evaluation protocol:** episode count, seeds, deterministic vs. stochastic policy, and metric definitions stay constant across compared methods.
5. **Report sample counts and compute**, because comparisons at unequal budgets are misleading.
6. **Learning curves with uncertainty bands**, and **performance profiles** or similar aggregate views for many tasks.
7. **Record hyperparameters and tuning budget** for baselines, since under-tuned baselines inflate perceived improvements.

**Example**: Bootstrap confidence interval over per-seed final scores

```python
import numpy as np

def bootstrap_ci(scores, n_boot=10_000, alpha=0.05, seed=0):
    rng = np.random.default_rng(seed)
    scores = np.asarray(scores, dtype=float)
    boots = np.array([rng.choice(scores, size=len(scores), replace=True).mean()
                      for _ in range(n_boot)])
    lo, hi = np.quantile(boots, [alpha / 2, 1 - alpha / 2])
    return scores.mean(), (lo, hi)

final_returns_per_seed = [812.0, 790.5, 845.1, 701.3, 820.9]
print(bootstrap_ci(final_returns_per_seed))
```

**Robotics-specific metrics:**

| Metric | Definition |
| --- | --- |
| Success rate | Fraction of episodes achieving the goal |
| Time to success | Steps or seconds until goal |
| Tracking error | Deviation from commanded velocity or trajectory |
| Cost of transport | Energy per unit weight per distance (legged robots) |
| Safety violations | Collision or limit-violation counts per episode |
| Robustness | Success under perturbations and out-of-distribution parameters |
| Sim-to-real gap | Performance drop from simulation to hardware or held-out simulator |

### Reproducibility and Determinism in RL Environments

RL adds multiple randomness sources: environment resets, simulator noise, action sampling, network initialization, minibatch order, and parallel scheduling.

| Practice | Detail |
| --- | --- |
| Seed everything explicitly | Environment (`reset(seed=...)`), action space (`action_space.seed(...)`), framework RNGs, data loaders |
| Per-environment seeds in vector envs | Derive from a master seed using a seed-sequence mechanism so streams are independent |
| Separate eval seeds | Distinct from training seeds |
| Record versions | Library versions, simulator version, container digest, git SHA |
| Deterministic algorithms when needed | Framework deterministic modes cost performance and may not cover all kernels |
| Expect GPU nondeterminism | Atomic operations and parallel reductions can vary run-to-run; validate statistically across seeds |

Training determinism (identical learning curves from identical seeds) is much harder than **evaluation determinism** (identical rollouts from a fixed checkpoint), and the latter is usually the more valuable for regression testing.

```python
import numpy as np

def derive_env_seeds(master_seed: int, n_envs: int):
    children = np.random.SeedSequence(master_seed).spawn(n_envs)
    return [int(c.generate_state(1)[0]) for c in children]
```

### Safety, Constraints, and Real-World Deployment

Moving a learned policy to hardware adds safety obligations the simulator never enforced.

| Mechanism | Purpose |
| --- | --- |
| Action limits and rate limits | Bound commands regardless of policy output |
| Joint, velocity, and torque limits in the low-level controller | Hardware protection independent of the policy |
| Safety filters / control barrier functions | Project policy actions onto a safe set |
| Shielding | Override unsafe actions based on a verified model |
| Watchdogs and heartbeat | Detect policy or communication failure and revert to a safe behavior |
| Emergency stop path independent of the learned policy | Certified safety function, not dependent on software learning components |
| Staged rollout | Simulation, hardware-in-the-loop, constrained hardware tests (harness, limited workspace), then wider deployment |
| Runtime monitoring | Out-of-distribution detection on observations, anomaly detection on actions |

Learned policies are not formally verified by default, and behavior outside the training distribution can be unpredictable. Safety-critical functions belong in conventional, certified safety systems, with the learned policy operating inside those bounds.

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" role="img" aria-label="Reinforcement learning training architecture with simulator and environment layers">
<title>RL Training Architecture with Environment and Simulator Layers (svg_diagram)</title>
<rect x="0" y="0" width="800" height="450" fill="#fafafa" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">RL Training Architecture with Environment and Simulator Layers (svg_diagram)</text>
<rect x="30" y="50" width="230" height="250" rx="8" fill="#dbe9ff" stroke="#3366aa" />
<text x="145" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Learner</text>
<rect x="50" y="88" width="190" height="42" rx="5" fill="#ffffff" stroke="#3366aa" />
<text x="145" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Policy and value networks</text>
<rect x="50" y="142" width="190" height="42" rx="5" fill="#ffffff" stroke="#3366aa" />
<text x="145" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Rollout buffer / replay</text>
<rect x="50" y="196" width="190" height="42" rx="5" fill="#ffffff" stroke="#3366aa" />
<text x="145" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Optimizer (PPO, SAC, ...)</text>
<text x="145" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">logs, checkpoints, eval</text>
<rect x="300" y="50" width="230" height="250" rx="8" fill="#eef7ee" stroke="#4a8a4a" />
<text x="415" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Environment Layer</text>
<rect x="320" y="88" width="190" height="42" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="415" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Wrappers: normalize, stack</text>
<rect x="320" y="142" width="190" height="42" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="415" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Observation, reward, reset logic</text>
<rect x="320" y="196" width="190" height="42" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="415" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Domain randomization, curriculum</text>
<text x="415" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">N parallel instances / batched</text>
<rect x="570" y="50" width="200" height="250" rx="8" fill="#fff2d9" stroke="#b07a1a" />
<text x="670" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Simulator</text>
<rect x="590" y="88" width="160" height="42" rx="5" fill="#ffffff" stroke="#b07a1a" />
<text x="670" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Physics engine</text>
<rect x="590" y="142" width="160" height="42" rx="5" fill="#ffffff" stroke="#b07a1a" />
<text x="670" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Robot and scene assets</text>
<rect x="590" y="196" width="160" height="42" rx="5" fill="#ffffff" stroke="#b07a1a" />
<text x="670" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Sensors, rendering</text>
<text x="670" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">CPU or GPU</text>
<line x1="260" y1="120" x2="300" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#rl1)" />
<text x="280" y="112" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222222">a</text>
<line x1="300" y1="200" x2="260" y2="200" stroke="#444444" stroke-width="1.5" marker-end="url(#rl1)" />
<text x="280" y="192" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#222222">o, r</text>
<line x1="530" y1="120" x2="570" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#rl1)" />
<line x1="570" y1="200" x2="530" y2="200" stroke="#444444" stroke-width="1.5" marker-end="url(#rl1)" />
<rect x="130" y="340" width="540" height="85" rx="6" fill="#f3e8ff" stroke="#7a4aaa" />
<text x="400" y="362" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Experiment Infrastructure</text>
<text x="400" y="384" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Containers, job scheduler (Kubernetes / Slurm / Ray), many seeds in parallel</text>
<text x="400" y="402" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Experiment tracking, run manifests, held-out evaluation, sim-to-real validation</text>
<line x1="145" y1="300" x2="260" y2="340" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#rl1)" />
</svg>

The following sequence shows one interaction cycle for a batched environment:

```mermaid
sequenceDiagram
    participant L as Learner
    participant P as Policy
    participant E as Vector Environment
    participant S as Simulator
    L->>E: reset(seed)
    E->>S: initialize N scenes (randomized parameters)
    S-->>E: initial states
    E-->>P: observations (N x obs_dim)
    loop each step
        P->>E: actions (N x act_dim)
        E->>S: apply actions, step physics (decimation substeps)
        S-->>E: new states, contacts, sensors
        E->>E: compute rewards, terminated, truncated
        E->>E: reset finished envs (store final_obs)
        E-->>P: observations, rewards, flags
    end
    P-->>L: rollout batch
    L->>L: compute advantages, update policy
```

### Worked Example: Learning a Velocity-Tracking Policy for a Quadruped

**Scenario.** Train a quadruped robot to track commanded planar velocity and yaw rate over uneven terrain, then deploy it on hardware.

**Step 1: Choose the simulator and interface.** Use a GPU-parallel simulator with tensor APIs (for example Isaac Lab or MJX-based tooling) to run thousands of environments in one process. Confirm the robot's model (URDF/USD/MJCF) matches the real hardware's mass, inertia, joint limits, and actuator characteristics.

**Step 2: Define the observation.**

- Actor (deployable): base angular velocity, projected gravity in body frame, velocity commands, joint positions relative to default, joint velocities, previous action. Optionally a short history to expose latency effects.
- Critic (training only): the actor observation plus privileged data such as base linear velocity, terrain height samples, friction coefficients, and external forces. This is an **asymmetric actor-critic**.

**Step 3: Define the action.** Joint position targets (offsets from a nominal pose, scaled) tracked by a PD controller running at the physics rate. Policy frequency tens of Hz, with an integer decimation from the physics step. Low-pass filtering or an action-rate penalty prevents jitter.

**Step 4: Define rewards.**

| Term | Role |
| --- | --- |
| Linear velocity tracking (exponential kernel) | Main task |
| Yaw rate tracking | Main task |
| Torque and joint-acceleration penalties | Efficiency and smoothness |
| Action-rate penalty | Smoothness |
| Foot air-time or gait regularizer | Encourage a stable gait pattern |
| Orientation penalty | Keep the body level |
| Termination penalty (base contact, fall) | Discourage failure |

Weights are tuned empirically, with episode statistics logged per reward term so that individual contributions can be inspected.

**Step 5: Termination and resets.** Terminate on base collision or excessive tilt; truncate on a time limit (with correct bootstrapping). Resample velocity commands periodically within an episode so the policy learns to change commands.

**Step 6: Randomization.** Randomize friction, restitution, payload mass and center of mass, motor strength, PD gains, action latency, observation noise, and random external pushes. Choose ranges from hardware measurements where possible.

**Step 7: Curriculum.** Terrain difficulty levels increase when a robot walks far enough on its current level and decrease when it fails, moving robots between levels automatically.

**Step 8: Train.** On-policy PPO with large parallel batches. Log per-term rewards, episode length, terrain level, success proxy, and value-function statistics. Run multiple seeds, and save the normalization statistics with each checkpoint.

**Step 9: Evaluate.** On held-out randomization parameters, terrains, and push disturbances, using fixed evaluation seeds. Optionally test in a second simulator (**sim-to-sim**) to detect engine-specific exploitation.

**Step 10: Export and deploy.** Export the actor network (for example to ONNX or TorchScript), embed the observation normalization, and run it at the policy rate on the robot's computer, with the low-level PD loop and safety limits running independently. Validate first with the robot supported on a stand, then with a safety tether in a controlled area, and only then in open operation. Monitor joint temperatures, torque saturation, and latency.

**Step 11: Iterate on the gap.** Compare hardware and simulation trajectories for the same commands. If mismatches arise (for example, motor response), improve the actuator model, tighten or shift randomization ranges, or collect real data to fit a learned actuator model, then retrain.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Conflating termination and truncation | Biased value estimates, especially near time limits | Separate flags; bootstrap on truncation |
| Reward hacking | High reward with undesired behavior (spinning, exploiting contacts) | Inspect rollouts, add constraints, redesign terms, examine per-term reward logs |
| Normalization statistics not saved or mismatched | Deployed policy performs badly | Persist and version normalization with the policy |
| Observations differ between sim and hardware | Policy fails at deployment despite good simulation results | Define observations from deployable signals; verify units, frames, filtering, and latency |
| Ignoring actuator and latency models | Jittery or unstable hardware behavior | Model actuators, delays; randomize them; penalize action rate |
| Over-narrow reset distribution | Policy fails outside nominal starts | Wider and perturbed resets |
| Over-wide randomization | Policy conservative, slow to learn, or fails to learn | Calibrate ranges from system identification; use curriculum or ADR |
| Early termination incentives | Agent seeks termination to avoid negative reward | Balance reward signs and add explicit termination penalties |
| Shared RNG across vectorized envs | Correlated episodes | Per-env seeds derived from a seed sequence |
| Evaluating with training seeds and stochastic policy only | Overstated performance | Separate seeds, deterministic evaluation, held-out parameters |
| Single seed results | Cannot distinguish improvement from luck | Multiple seeds with confidence intervals |
| Autoreset misunderstandings in vector envs | Wrong final observations, bad bootstrapping | Check autoreset semantics for the library version; store `final_obs` |
| Rendering dominating cost | Slow training for vision tasks | Lower resolution, fewer cameras, batched rendering, render sparsely |
| CPU–GPU transfers every step | Throughput far below simulator capability | Keep the pipeline GPU-resident |
| Thread oversubscription in many workers | Throughput drops as workers are added | Limit BLAS and OpenMP threads, pin cores |
| Unstable simulation (large time step, stiff contacts) | NaNs, exploding velocities, agent exploiting instabilities | Reduce step size, check solver settings, clamp states, detect and reset invalid environments |
| Treating simulation success as real-world safety | Hardware damage or hazards | Independent safety layers, staged rollout |
| Not recording environment version and config | Results cannot be reproduced | Run manifests with versions, configs, seeds, container digests |

### Practical Checklist

1. Specify the task as an MDP or POMDP: states, observations, actions, rewards, terminations, and horizon.
2. Use a standard interface (Gymnasium-style) with explicit spaces, separate `terminated`/`truncated`, and seeded `reset`.
3. Choose a simulator based on contact fidelity, sensors, throughput, integration, and licensing needs, and verify current documentation.
4. Define observations from signals available on the real robot; use privileged information only for critics or teachers.
5. Choose an action parameterization (typically PD position targets) and a consistent control rate with integer decimation.
6. Design rewards from interpretable terms, log each term, and inspect rollouts for hacking.
7. Make termination logic, reset distributions, and curricula explicit and configurable.
8. Batch environments and keep the pipeline on one device when throughput matters; return `final_obs` for correct bootstrapping.
9. Apply domain randomization with ranges grounded in hardware measurements, and include actuator, latency, and sensor effects.
10. Persist normalization statistics, config, and seeds with every checkpoint.
11. Evaluate with held-out seeds and parameter ranges, deterministic policies, and multiple training seeds with confidence intervals.
12. Test sim-to-sim before hardware, then stage hardware trials with independent safety systems.
13. Containerize, pin versions, and archive run manifests for reproducibility.
14. Monitor training health: reward terms, episode length, entropy or action std, value loss, and constraint costs.

**Key Points**

- An RL environment is the contract between agent and world, formalized as an MDP or POMDP, and a well-designed interface lets algorithms and simulators be swapped independently.
- Correct handling of **termination vs. truncation** is essential for unbiased value estimation, and modern interfaces expose both flags.
- Simulator choice trades off contact fidelity, sensor rendering, throughput, and integration; GPU-batched engines give very high throughput but have narrower feature sets than general-purpose simulators.
- Observation, action, and reward design largely determine learnability and deployability: use deployable observations, PD-target actions with consistent control rates, and interpretable, logged reward terms.
- Reward hacking is common, so inspect behavior directly and consider constraints (CMDPs, safety filters) for hard limits.
- Throughput (steps per second) is a first-class engineering metric, and GPU-resident, batched pipelines remove CPU bottlenecks.
- Domain randomization, system identification, adaptive policies, and realistic actuator and latency models address the sim-to-real gap, and sim-to-sim tests help detect engine-specific exploitation.
- RL results vary strongly across seeds, so use multiple seeds, held-out evaluations, confidence intervals, and recorded configurations.
- Learned policies need independent, conventional safety layers and staged rollout when deployed on real robots.
- Library APIs, simulator features, and newer GPU engines evolve quickly, so verify details against current documentation.

**Conclusion**

Reinforcement learning environments translate a robotics problem into a form an algorithm can learn from, and the simulator behind them determines how fast, how faithfully, and how safely that learning proceeds. Strong results come from treating the environment as an engineered system: a standard interface with correct episode semantics, deployable observations, controllable actions, interpretable rewards, thoughtful resets and curricula, and massive parallelism through batched, GPU-resident simulation. Bridging to reality requires deliberate effort through measured domain randomization, realistic actuator and latency models, sim-to-sim validation, and staged hardware trials under independent safety systems. Statistical rigor, reproducible configurations, and containerized execution make the resulting policies comparable and trustworthy, so that simulation-trained controllers can be iterated on, audited, and deployed with confidence.

**Related Topics**

- Policy optimization algorithms: PPO, SAC, TD3, and their robotics-specific tuning
- Sim-to-real transfer: system identification, adaptive policies, and real-to-sim calibration
- GPU-accelerated physics and tensor-based simulation frameworks
- Reward design, inverse reinforcement learning, and preference-based learning
- Constrained and safe RL: CMDPs, control barrier functions, and shielding
- Imitation learning, offline RL, and diffusion policies for manipulation
- Multi-agent RL: CTDE, PettingZoo, and fleet coordination
- Model-based RL and learned world models for robot control
- Curriculum learning and automatic domain randomization
- Experiment tracking, reproducibility, and statistical evaluation of RL results
- Perception in the loop: rendering pipelines, synthetic data, and visual domain randomization
- Policy export, real-time inference, and deployment on embedded robot computers
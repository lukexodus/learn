## Training and Deploying a Sim-to-Real Reinforcement Learning Policy


### Overview

**Sim-to-real (sim2real) reinforcement learning** is the practice of training a control policy $\pi_\theta(a \mid o)$ in simulation, where data is cheap, parallel, and safe, and then transferring it to a physical robot. The central difficulty is the **reality gap**: the systematic mismatch between simulated and real dynamics, sensing, actuation, and latency that can cause a policy which is optimal in simulation to fail on hardware.

A capstone-grade sim2real project covers the full pipeline:

1. Task and MDP specification (observations, actions, rewards, terminations)
2. Simulation environment construction and **system identification**
3. Massively parallel policy training with **domain randomization** and curriculum
4. Robustness evaluation and **sim-to-sim** cross-validation
5. Policy export, latency-aware deployment, and safety layers
6. Hardware testing, logging, and iterative gap closing
7. Documentation and portfolio packaging (reproducible code, videos, metrics)

**Key Points**

- The dominant modern recipe for locomotion and manipulation is: GPU-parallel simulation + PPO-family algorithm + domain randomization + an actuator/latency model + a conservative deployment stack.
- Most sim2real failures originate from **unmodeled actuator dynamics, latency, and observation noise or mismatch**, not from the RL algorithm itself.
- Sim2real is an iterative engineering loop; the first hardware run is data for the next simulation revision.

### The Reality Gap

The sources of mismatch, roughly in order of how often they dominate:

| Source | Examples | Typical Mitigation |
| --- | --- | --- |
| Actuator dynamics | Motor torque-speed curves, gearbox friction, backlash, PD-gain mismatch, torque saturation | Actuator network, measured motor model, randomized gains |
| Latency and timing | Sensor delay, compute delay, control-loop jitter | Latency randomization, observation history, fixed-rate deployment |
| Contact and friction | Ground friction, restitution, soft terrain, foot slip | Friction/contact randomization, terrain curriculum |
| Inertial parameters | Mass, center of mass, link inertia, payload | Mass/CoM randomization, system ID |
| Sensing | State-estimator drift, IMU bias, camera exposure/color, depth noise | Noise injection, sensor models, image augmentation |
| Unmodeled physics | Cable drag, flex, thermal effects, battery sag | Randomization, residual/adaptive modules |
| Simulator fidelity | Solver approximations, time-step artifacts, penetration | Sim-to-sim tests, smaller time steps, solver tuning |

**Formal view.** Treat the real system as one draw from a distribution over MDPs parameterized by $\xi \in \Xi$ (physical parameters). Robust training seeks:

$$\max_\theta \; \mathbb{E}_{\xi \sim p(\xi)}\; \mathbb{E}_{\tau \sim \pi_\theta,\, \mathcal{M}_\xi}\left[\sum_{t=0}^{T} \gamma^t\, r(s_t, a_t)\right]$$

If the true parameters $\xi^\ast$ lie within the support of $p(\xi)$, the policy is trained on dynamics that cover reality. Too narrow a $p(\xi)$ risks missing $\xi^\ast$; too wide a $p(\xi)$ produces overly conservative or unlearnable behavior.

### End-to-End Pipeline

```mermaid
flowchart TD
    A[Define task, robot, success metrics] --> B[Build simulation model from URDF/MJCF/USD]
    B --> C[System identification and actuator modeling]
    C --> D[Design MDP: obs, actions, rewards, terminations]
    D --> E[Add domain randomization and curriculum]
    E --> F[Train with parallel PPO on GPU]
    F --> G[Evaluate: nominal, perturbed, out-of-distribution]
    G --> H{Robust in sim?}
    H -- No --> D
    H -- Yes --> I[Sim-to-sim validation in second simulator]
    I --> J[Export policy: TorchScript / ONNX]
    J --> K[Deploy on robot with safety layer and fixed-rate loop]
    K --> L[Log real data, compare to sim]
    L --> M{Gap acceptable?}
    M -- No --> C
    M -- Yes --> N[Package results and portfolio]
```

### Task and MDP Design

The problem is modeled as a (partially observable) Markov decision process $(\mathcal{S}, \mathcal{O}, \mathcal{A}, P, r, \gamma)$.

#### Observation Space

Include only signals that are **available and reliable on hardware**, with the same definition and units in simulation and deployment.

- Proprioception: joint positions $q$, joint velocities $\dot{q}$, base angular velocity, projected gravity vector (from IMU orientation)
- Commands: target velocity, target pose, or goal
- Previous action $a_{t-1}$ (helps with smoothness and implicit latency handling)
- Optional: short history of observations, or a learned latent context

**Asymmetric actor-critic.** The critic can receive **privileged information** available only in simulation (true base velocity, friction, terrain height samples, contact forces), while the actor uses only deployable observations:

$$\pi_\theta(a_t \mid o_t^{\text{actor}}), \qquad V_\phi(s_t^{\text{priv}})$$

This gives lower-variance value estimates during training without making the deployed actor depend on unavailable signals.

#### Action Space

Common choices and their sim2real implications:

| Action type | Description | Notes |
| --- | --- | --- |
| Joint position targets to a PD controller | $\tau = K_p(q^{des} - q) - K_d \dot{q}$ | Most common for legged robots; smooth, and PD gains can be matched to hardware |
| Torque | Direct joint torque | Highest fidelity demands; sensitive to actuator model errors |
| Task-space / end-effector deltas | Cartesian velocity or pose deltas, resolved by IK | Common in manipulation; hides joint-level dynamics |
| Residual actions | Learned correction on top of a nominal controller | Stronger safety prior; smaller sim2real gap |

A typical parameterization scales the network output around a default pose:

$$q^{des}_t = q^{default} + \alpha\, a_t, \qquad a_t \in [-1, 1]^n$$

with the action scale $\alpha$ chosen to bound the commanded range.

#### Reward Design

Rewards are usually a weighted sum of task terms and regularization terms:

$$r_t = \sum_i w_i\, r_i(s_t, a_t)$$

Typical terms for a velocity-tracking legged robot:

$$r_{\text{lin}} = \exp\left(-\frac{\|v_{xy}^{cmd} - v_{xy}\|^2}{\sigma_v}\right), \qquad r_{\text{yaw}} = \exp\left(-\frac{(\omega_z^{cmd} - \omega_z)^2}{\sigma_\omega}\right)$$

Regularization penalties that strongly aid sim2real:

- Torque penalty $-\|\tau\|^2$ and joint-acceleration penalty $-\|\ddot{q}\|^2$
- **Action-rate penalty** $-\|a_t - a_{t-1}\|^2$ (smooth commands, less actuator stress)
- Joint-limit and collision penalties
- Base orientation and height terms
- Foot air-time or gait-shaping terms (task dependent)

**Key Points**

- Reward shaping determines **what the policy exploits**. Inspect rollouts for reward hacking (e.g., vibrating to satisfy a velocity metric, exploiting solver artifacts).
- Smoothness penalties are among the most effective practical sim2real regularizers because high-frequency actions excite unmodeled dynamics.
- Log each reward term separately so training diagnostics identify which term dominates.

#### Terminations and Resets

Terminate on falls, self-collision, or joint-limit violations, and use time-outs with correct handling (bootstrapping the value at time-out rather than treating it as a terminal state). Randomize initial states so the policy learns to recover.

### Simulator Selection

| Simulator | Strengths | Typical Use (verify current release features) |
| --- | --- | --- |
| NVIDIA Isaac Lab (on Isaac Sim / PhysX) | GPU-parallel, thousands of environments, rich sensors, USD assets | Locomotion, manipulation, vision-based RL |
| Isaac Gym (legacy, largely superseded by Isaac Lab) | Early GPU-parallel PhysX RL | Older codebases such as legged_gym |
| MuJoCo / MJX / MuJoCo Playground | Accurate contact, fast; MJX runs on GPU/TPU via JAX | Research, sim-to-sim validation, JAX pipelines |
| Genesis | GPU-parallel, multi-physics | Emerging option; [Unverified] maturity varies by release |
| PyBullet | Easy, CPU-based | Prototyping, education |
| Gazebo / Webots | ROS integration, sensor plugins | System-level testing rather than large-scale RL |

Because simulator maturity and APIs change quickly, consult the current documentation for exact class names and configuration syntax. The concepts below apply across simulators.

### System Identification and Actuator Modeling

Closing the actuator gap frequently yields larger sim2real gains than tuning the RL algorithm.

**Rigid-body parameters.** Identify masses, CoM, and inertias from CAD, weighing, and trajectory-based regression. The dynamics are linear in the standard inertial parameters $\pi$:

$$\tau = Y(q, \dot{q}, \ddot{q})\,\pi$$

so $\pi$ can be estimated by least squares from excitation trajectories.

**Actuator model.** A simple idealized motor is PD control with torque saturation:

$$\tau = \operatorname{clip}\left(K_p(q^{des} - q) - K_d \dot{q},\; -\tau_{\max},\; \tau_{\max}\right)$$

More realistic models add speed-dependent torque limits, friction, and delay:

$$\tau_{\max}(\dot{q}) = \tau_{stall}\left(1 - \frac{|\dot{q}|}{\dot{q}_{\max}}\right)$$

**Learned actuator network.** Train a small network on logged hardware data mapping a short history of position errors and velocities to realized torque:

$$\tau_t = f_\psi\left(e_t, e_{t-1}, e_{t-2}, \dot{q}_t, \dot{q}_{t-1}, \dot{q}_{t-2}\right), \qquad e_t = q^{des}_t - q_t$$

The trained network is then embedded in the simulator in place of the analytic PD model. This approach was popularized in work on ANYmal locomotion; verify details against the original literature when citing.

**Data-driven parameter identification.** Fit simulator parameters $\xi$ to real trajectories by minimizing trajectory discrepancy:

$$\xi^\ast = \arg\min_\xi \sum_{k} \left\| s_k^{real} - s_k^{sim}(\xi; a_{0:k}) \right\|^2$$

using gradient-free optimizers (CMA-ES) or Bayesian/SBI-style inference. Approaches such as SimOpt and BayesSim adapt the randomization distribution toward parameters that reproduce real observations.

### Domain Randomization

**Domain randomization (DR)** trains across a distribution of simulator parameters so the policy learns behaviors that work for all sampled variants, and therefore (hopefully) for reality.

Common randomization categories:

| Category | Parameters | Example range (illustrative; tune per robot) |
| --- | --- | --- |
| Physical | Mass scale, CoM offset, link inertia | Mass $\pm 10\text{–}20\%$, CoM $\pm$ a few cm |
| Contact | Friction coefficient, restitution | Friction $\in [0.4, 1.5]$ |
| Actuation | $K_p$, $K_d$ scale, torque limit, motor strength | $\pm 10\text{–}20\%$ |
| Latency | Observation delay, action delay | 0 to 2 control steps |
| Sensor noise | Joint encoder, IMU noise and bias | Gaussian, plus bias random walk |
| External disturbance | Random pushes (velocity impulses) | Every few seconds |
| Visual (if vision used) | Lighting, textures, camera pose, color jitter | Wide, structured augmentation |
| Terrain | Roughness, slope, stairs, stepping stones | Curriculum-controlled |

**Automatic Domain Randomization (ADR)** expands parameter ranges automatically as the policy succeeds at range boundaries, producing a curriculum of increasing difficulty (used in OpenAI's Rubik's Cube work).

**Example: Randomization Sampler**

```python
import numpy as np
from dataclasses import dataclass

@dataclass
class RandRanges:
    mass_scale: tuple = (0.85, 1.15)
    friction: tuple = (0.4, 1.5)
    kp_scale: tuple = (0.85, 1.15)
    kd_scale: tuple = (0.85, 1.15)
    action_delay_steps: tuple = (0, 2)       # integer control steps
    push_vel: tuple = (0.0, 0.6)             # m/s impulse magnitude

def sample_env_params(n_envs, ranges: RandRanges, rng):
    def u(lohi):
        return rng.uniform(lohi[0], lohi[1], size=n_envs)
    return {
        "mass_scale": u(ranges.mass_scale),
        "friction": u(ranges.friction),
        "kp_scale": u(ranges.kp_scale),
        "kd_scale": u(ranges.kd_scale),
        "action_delay": rng.integers(
            ranges.action_delay_steps[0],
            ranges.action_delay_steps[1] + 1, size=n_envs),
        "push_vel": u(ranges.push_vel),
    }

rng = np.random.default_rng(0)
params = sample_env_params(4096, RandRanges(), rng)
print({k: (float(v.min()), float(v.max())) for k, v in params.items()})
```

**Output**

```plaintext
{'mass_scale': (0.85..., 1.15...), 'friction': (0.40..., 1.49...), ...}   # per-environment values within the ranges
```

**Key Points**

- Randomize per-environment at reset (and, for some quantities such as pushes and noise, per step). Each of thousands of parallel environments then carries different physics.
- Start with modest ranges and widen them; verify that nominal-parameter performance does not collapse.
- Randomization is not a substitute for identification: centering ranges on measured values usually outperforms wide, uncentered ranges.

### Curriculum Learning

Curricula make hard tasks learnable and improve final robustness.

- **Terrain curriculum**: environments start on flat ground; a robot that travels far enough is promoted to harder terrain (slopes, rough, stairs), while a robot that fails is demoted.
- **Command curriculum**: expand the range of commanded velocities as tracking reward exceeds a threshold.
- **Disturbance curriculum**: increase push magnitude over training.
- **Reward curriculum**: gradually increase penalty weights (e.g., torque, smoothness) after basic behavior emerges.

A simple promotion rule for a terrain level $\ell_i$ of environment $i$:

$$\ell_i \leftarrow \begin{cases} \ell_i + 1 & \text{if distance traveled} > d_{up} \\ \ell_i - 1 & \text{if distance traveled} < d_{down} \\ \ell_i & \text{otherwise} \end{cases}$$

### Training Algorithm: PPO

**Proximal Policy Optimization (PPO)** is the de facto standard for large-batch, parallel-simulation RL because it is stable, simple to tune, and scales to thousands of environments. Its clipped surrogate objective:

$$L^{CLIP}(\theta) = \mathbb{E}_t\left[\min\left(\rho_t(\theta)\hat{A}_t,\; \operatorname{clip}(\rho_t(\theta),\, 1-\epsilon,\, 1+\epsilon)\hat{A}_t\right)\right], \qquad \rho_t(\theta) = \frac{\pi_\theta(a_t \mid o_t)}{\pi_{\theta_{old}}(a_t \mid o_t)}$$

with advantages from **Generalized Advantage Estimation (GAE)**:

$$\hat{A}_t = \sum_{l=0}^{\infty} (\gamma\lambda)^l\, \delta_{t+l}, \qquad \delta_t = r_t + \gamma V(s_{t+1}) - V(s_t)$$

The full objective adds a value loss and an entropy bonus:

$$L(\theta, \phi) = -L^{CLIP}(\theta) + c_1 \left(V_\phi(s_t) - V_t^{target}\right)^2 - c_2\, H\left[\pi_\theta\right]$$

**Typical hyperparameter ranges for legged locomotion with thousands of parallel environments** (illustrative starting points; tune empirically):

| Hyperparameter | Typical value |
| --- | --- |
| Parallel environments | 2048–8192 |
| Rollout length per env | 24 steps |
| Discount $\gamma$ | 0.99 |
| GAE $\lambda$ | 0.95 |
| Clip $\epsilon$ | 0.2 |
| Learning rate | $10^{-3}$ with adaptive KL-based schedule, or $\sim 3\times10^{-4}$ fixed |
| Epochs / minibatches | 5 / 4 |
| Network | MLP, e.g., [512, 256, 128], ELU activations |
| Initial action std | ~1.0, decaying |

**Alternatives.** SAC and TD3 are off-policy and more sample efficient, useful for real-world fine-tuning or manipulation with limited environments; model-based methods (e.g., Dreamer-style, TD-MPC) can help sample efficiency; imitation learning and RL are often combined (e.g., adversarial motion priors for natural gaits). [Inference] PPO's popularity in GPU-parallel setups stems from its robustness to hyperparameters at large batch sizes rather than from superior sample efficiency.

**Example: Minimal PPO Training Skeleton (PyTorch)**

The environment interface below is abstract: `env` is assumed to be a vectorized GPU environment with batched tensors.

```python
import torch
import torch.nn as nn

class ActorCritic(nn.Module):
    def __init__(self, obs_dim, priv_dim, act_dim):
        super().__init__()
        def mlp(i, o):
            return nn.Sequential(nn.Linear(i, 256), nn.ELU(),
                                 nn.Linear(256, 128), nn.ELU(),
                                 nn.Linear(128, o))
        self.actor = mlp(obs_dim, act_dim)
        self.critic = mlp(obs_dim + priv_dim, 1)   # asymmetric: privileged info
        self.log_std = nn.Parameter(torch.zeros(act_dim))

    def dist(self, obs):
        return torch.distributions.Normal(self.actor(obs), self.log_std.exp())

def gae(rewards, values, dones, last_value, gamma=0.99, lam=0.95):
    T, N = rewards.shape
    adv = torch.zeros_like(rewards)
    last = torch.zeros(N, device=rewards.device)
    for t in reversed(range(T)):
        nv = last_value if t == T - 1 else values[t + 1]
        nonterm = 1.0 - dones[t]
        delta = rewards[t] + gamma * nv * nonterm - values[t]
        last = delta + gamma * lam * nonterm * last
        adv[t] = last
    return adv, adv + values

def ppo_update(model, opt, batch, clip=0.2, vf_coef=1.0, ent_coef=0.0,
               epochs=5, minibatches=4):
    obs, priv, act, old_logp, adv, ret = batch
    adv = (adv - adv.mean()) / (adv.std() + 1e-8)
    n = obs.shape[0]
    for _ in range(epochs):
        idx = torch.randperm(n, device=obs.device).chunk(minibatches)
        for mb in idx:
            d = model.dist(obs[mb])
            logp = d.log_prob(act[mb]).sum(-1)
            ratio = (logp - old_logp[mb]).exp()
            s1 = ratio * adv[mb]
            s2 = ratio.clamp(1 - clip, 1 + clip) * adv[mb]
            pi_loss = -torch.min(s1, s2).mean()
            v = model.critic(torch.cat([obs[mb], priv[mb]], -1)).squeeze(-1)
            v_loss = (v - ret[mb]).pow(2).mean()
            ent = d.entropy().sum(-1).mean()
            loss = pi_loss + vf_coef * v_loss - ent_coef * ent
            opt.zero_grad()
            loss.backward()
            nn.utils.clip_grad_norm_(model.parameters(), 1.0)
            opt.step()
```

In practice, use a maintained implementation (e.g., RSL-RL, rl_games, skrl, Stable-Baselines3, or the framework bundled with your simulator) rather than a hand-written loop. Correctly handling **time-out vs. terminal** bootstrapping and observation normalization are frequent sources of subtle bugs.

### Handling Latency and Partial Observability

Real systems have delays $\delta$ between sensing and actuation. The effective dynamics become:

$$s_{t+1} = f\left(s_t, a_{t-\delta}\right)$$

Strategies:

- **Randomize latency in simulation** (buffer actions and/or observations by a random number of steps per environment).
- Include the **previous action** and a **short observation history** so the policy can infer delays and unobserved states.
- Use **recurrent policies** (GRU/LSTM) or **temporal convolutions**, at the cost of more complex deployment state handling.
- **Teacher-student / privileged learning**: train a teacher with privileged information, then distill to a student that infers latent context from history (used in RMA and in many legged-locomotion systems).

**Rapid Motor Adaptation (RMA).** An adaptation module infers a latent extrinsics vector $z_t$ from recent state-action history so the base policy can adapt online:

$$\hat{z}_t = \phi\left(o_{t-k:t},\, a_{t-k-1:t-1}\right), \qquad a_t = \pi(o_t, \hat{z}_t)$$

where $\phi$ is trained via supervised regression against the privileged encoder's $z_t$.

### Evaluation Before Deployment

Never deploy on the basis of training reward alone. Build an evaluation protocol:

1. **Nominal evaluation**: default parameters, measure task metrics (tracking error, success rate, energy/cost of transport).
2. **Randomized evaluation**: sample many parameter draws, report distributions and worst-case percentiles rather than only means.
3. **Out-of-distribution stress tests**: values outside training ranges (heavier payload, lower friction, larger latency, bigger pushes) to find the failure boundary.
4. **Action-smoothness and safety metrics**: action rate, joint-limit proximity, peak torque, peak velocity, contact-force spikes.
5. **Sim-to-sim transfer**: run the exported policy in a *different* simulator (e.g., train in Isaac Lab, test in MuJoCo). Performance surviving a change of physics engine is strong evidence of robustness. Mismatches typically reveal reliance on simulator-specific contact behavior.
6. **Ablations**: quantify the contribution of each component (DR, actuator net, latency model, smoothness penalty).

```python
import numpy as np

def evaluate(policy_fn, make_env, param_sets, episodes_per_set=5):
    results = []
    for params in param_sets:
        env = make_env(**params)
        for _ in range(episodes_per_set):
            obs, done, ep_ret, steps, fell = env.reset(), False, 0.0, 0, False
            while not done:
                obs, r, done, info = env.step(policy_fn(obs))
                ep_ret += r; steps += 1
                fell = fell or info.get("fell", False)
            results.append({"return": ep_ret, "steps": steps, "fell": fell,
                            **params})
    fall_rate = np.mean([r["fell"] for r in results])
    p5 = np.percentile([r["return"] for r in results], 5)
    return {"fall_rate": fall_rate, "return_p5": p5, "n": len(results)}
```

**Key Points**

- Report **fall rate** and **5th-percentile return** in addition to mean return; robustness is about the tail.
- Set quantitative go/no-go thresholds (e.g., fall rate below a defined limit across randomized evaluation) before touching hardware.

### Policy Export and Deployment Architecture

```mermaid
flowchart LR
    subgraph Robot[Robot Hardware]
        E[Encoders and IMU]
        AC[Joint actuators with low-level PD]
    end
    subgraph Onboard[Onboard Compute]
        SE[State estimation and filtering]
        OB[Observation builder + normalization]
        POL[Policy inference - ONNX / TorchScript]
        SL[Safety layer: limits, rate caps, fault checks]
        CMD[Command interface]
        LOG[Data logger]
    end
    E --> SE --> OB --> POL --> SL --> CMD --> AC
    OB --> LOG
    SL --> LOG
    ES[Operator / e-stop / high-level commands] --> OB
    ES --> SL
```

#### Export

Export the trained actor (not the critic) with its exact **observation normalization statistics** and action scaling.

```python
import torch

class DeployActor(torch.nn.Module):
    """Bundles normalization, actor, and action scaling for export."""
    def __init__(self, actor, obs_mean, obs_var, act_scale, default_q):
        super().__init__()
        self.actor = actor
        self.register_buffer("mean", obs_mean)
        self.register_buffer("std", obs_var.sqrt() + 1e-8)
        self.register_buffer("act_scale", torch.tensor(act_scale))
        self.register_buffer("default_q", default_q)

    def forward(self, obs):
        a = self.actor((obs - self.mean) / self.std)
        a = torch.clamp(a, -1.0, 1.0)
        return self.default_q + self.act_scale * a   # target joint positions

# model.eval() first; trace with a representative input
deploy = DeployActor(model.actor, obs_mean, obs_var, 0.25, default_q).eval()
example = torch.zeros(1, obs_dim)
traced = torch.jit.trace(deploy, example)
traced.save("policy.pt")
torch.onnx.export(deploy, example, "policy.onnx",
                  input_names=["obs"], output_names=["q_target"],
                  opset_version=17)
```

Embedding normalization and scaling inside the exported graph prevents the common bug where deployment uses different preprocessing than training.

#### Real-Time Control Loop

The control loop must run at the **same rate and with the same observation definition** as training (e.g., a 50 Hz policy step with a higher-rate low-level PD loop).

```python
import time
import numpy as np
import onnxruntime as ort

class PolicyRunner:
    def __init__(self, onnx_path, hz=50.0, q_min=None, q_max=None,
                 max_dq_per_step=0.15):
        self.sess = ort.InferenceSession(onnx_path,
                                         providers=["CPUExecutionProvider"])
        self.dt = 1.0 / hz
        self.q_min, self.q_max = q_min, q_max
        self.max_dq = max_dq_per_step
        self.prev_target = None

    def step(self, obs_np):
        target = self.sess.run(None, {"obs": obs_np.astype(np.float32)[None]})[0][0]
        # safety layer: rate limit and joint-limit clamp
        if self.prev_target is not None:
            target = np.clip(target, self.prev_target - self.max_dq,
                                     self.prev_target + self.max_dq)
        if self.q_min is not None:
            target = np.clip(target, self.q_min, self.q_max)
        self.prev_target = target
        return target

    def run(self, get_obs, send_targets, should_stop):
        next_t = time.perf_counter()
        while not should_stop():
            send_targets(self.step(get_obs()))
            next_t += self.dt
            sleep = next_t - time.perf_counter()
            if sleep > 0:
                time.sleep(sleep)     # for hard real-time, use an RT kernel / timer loop
```

**Key Points**

- Deployment code is a place where subtle mismatches hide: joint ordering, sign conventions, unit conversions, default pose, gravity-vector frame, and quaternion convention (xyzw vs. wxyz) must exactly match training.
- Use ROS 2 (e.g., `ros2_control`) or the vendor SDK as the hardware interface where available; ensure inference latency is measured and within the training latency randomization range.
- For hard real-time guarantees, consider a real-time kernel and isolating the control thread; Python is acceptable for prototyping but C++ is common in production.

### Safety Layer and Staged Hardware Testing

Never send raw policy output to hardware without safeguards.

**Safety measures**

- Joint position, velocity, and torque limits enforced **outside** the policy
- Action rate limiter and output low-pass filter
- Watchdog: if observation staleness, NaNs, or timing overruns are detected, hand over to a safe controller (damping or stand)
- Attitude/tilt and contact-based fault detection with automatic shutdown
- Hardware e-stop within reach, a gantry or safety tether/harness for the first trials, and a clear test area
- Soft-start: ramp policy authority (e.g., blend from a stand pose to the policy output over several seconds)

**Staged test plan**

1. **Dry run with robot suspended**: verify sensing, signs, joint ordering, and command flow without ground contact.
2. **Low authority**: reduced action scale or reduced PD gains; observe response.
3. **Ground contact on gantry/tether**: check standing, weight shift, small commands.
4. **Free operation in a controlled area**: gradually increase command magnitude and terrain difficulty.
5. **Stress and repeatability trials**: repeated runs, pushes, payload changes; record statistics.

**Behavioral claims disclaimer.** Real-robot behavior depends on hardware condition, calibration, battery state, firmware, and environment; results will vary between units and over time, and safety validation must be performed for each specific platform.

### Diagnosing and Closing the Gap

After the first hardware trials, compare logged real trajectories with simulated ones under the *same* commands.

| Symptom on hardware | Likely cause | Remedy |
| --- | --- | --- |
| High-frequency jitter/oscillation | Latency mismatch, too-high effective gains, noisy observations | Add latency DR, action-rate penalty, filter observations, reduce gains |
| Robot collapses at start | Wrong default pose, joint-order/sign error, calibration offset | Verify mapping in suspended test; recalibrate zero offsets |
| Drifts or veers steadily | Yaw/IMU bias, asymmetric leg calibration | Recalibrate, add sensor-bias randomization |
| Works then degrades as battery drops | Voltage-dependent torque limit | Randomize torque limits; model battery sag |
| Slips on real floor | Friction outside training range | Widen friction range; add slip-related penalties |
| Behaves differently across robots | Unit-to-unit variation | Stronger DR, adaptation module, per-robot ID |
| Works in Isaac, fails in MuJoCo | Overfits simulator-specific contact | More contact DR, smaller time step, smoother rewards |

**Closing the loop with real data**

- Refit the actuator model or simulator parameters from newly logged data (system ID).
- Narrow or re-center the DR distributions around identified values.
- Optionally **fine-tune on hardware** with a conservative off-policy or low-learning-rate method, but treat this carefully due to safety and sample cost.

### Vision-Based and Manipulation Considerations

For perception-driven policies (e.g., camera-based manipulation), additional gaps arise from rendering and sensor modeling.

- **Visual domain randomization**: textures, lighting, camera intrinsics/extrinsics jitter, distractors, color/brightness augmentation.
- **Depth-based policies** usually transfer better than RGB because depth is less sensitive to appearance; apply realistic depth noise and dropout models.
- **Two-stage training**: train a state-based teacher with privileged simulator state, then distill into a vision-based student (DAgger-style) using rendered observations.
- **Domain adaptation**: image-to-image translation (e.g., CycleGAN-style) or learned latent alignment to map real images to the simulation domain (or vice versa).
- **Contact-rich manipulation**: identify friction and compliance carefully; consider impedance/force-controlled action spaces and residual policies over a compliant controller.

### Reproducibility and Experiment Management

A capstone should be reproducible and auditable.

- Fix and log **random seeds**, simulator version, driver/CUDA version, and dependency lockfiles (`uv.lock`, `requirements.txt`, container image digest)
- Track experiments with W&B, TensorBoard, or MLflow: hyperparameters, reward-term curves, terrain level, evaluation metrics
- Version configuration with a single declarative file (YAML or a structured config system such as Hydra)
- Store the exact exported policy plus observation-normalization statistics with a hash
- Keep hardware logs (ROS bags or parquet) linked to the policy version that generated them

```plaintext
project/
├── assets/            # URDF / MJCF / USD, meshes, actuator data
├── configs/           # env, randomization, PPO, deployment YAML
├── envs/              # environment, reward, observation, curriculum code
├── train/             # training entry points, evaluation scripts
├── sysid/             # identification scripts and datasets
├── deploy/            # export, runtime loop, safety layer, hardware interface
├── logs/              # training runs and real-robot logs
├── reports/           # plots, videos, metrics tables
└── README.md
```

### Portfolio Packaging

A strong capstone deliverable demonstrates engineering rigor, not just a video.

**Recommended contents**

- **Problem statement and success metrics** defined before training
- **System architecture diagram** (simulation, training, deployment)
- **Reality-gap analysis**: which gaps were identified, measured, and mitigated, with data
- **Ablation table** showing the effect of randomization, actuator model, latency handling, and smoothness terms
- **Robustness results**: fall rate and return percentiles across randomized and out-of-distribution tests, plus sim-to-sim results
- **Hardware results**: success rate over multiple trials, failure case videos, and honest discussion of limitations
- **Reproducible repository**: one-command environment setup, pinned versions, documented configs
- **Short demo video** with side-by-side simulation and hardware clips, and a written technical report

**Suggested results table**

| Configuration | Sim fall rate | Sim-to-sim fall rate | Real success (trials) |
| --- | --- | --- | --- |
| Baseline (no DR) | Low | High | Fails |
| + Domain randomization | Low | Moderate | Partial |
| + Actuator network + latency DR | Low | Low | Higher |
| + Smoothness penalties + safety layer | Low | Low | Highest, repeatable |

The table above is a structural template showing the expected trend of an ablation study; populate it with your own measured values.

### Conclusion

A successful sim-to-real RL project treats transfer as a systems-engineering problem: model the actuators and latency accurately, randomize what remains uncertain, train with a stable large-scale algorithm and smoothness-aware rewards, validate across randomized conditions and a second simulator, and deploy through a conservative, well-instrumented safety stack. Iterating between hardware logs and simulator refinement closes the residual gap, and documenting the process with quantitative evidence turns the project into a compelling, reproducible portfolio piece.

### Next Steps

**Related Topics**

- Isaac Lab environment authoring (managers, terrain generators, sensors, task configs)
- MuJoCo Playground / MJX and JAX-based RL pipelines
- Teacher-student distillation and Rapid Motor Adaptation
- Adversarial motion priors and imitation-augmented RL for natural gaits
- Automatic domain randomization and simulation-based inference (BayesSim, SimOpt)
- Learned actuator networks and motor system identification
- Residual RL and hybrid model-based/learned control
- Vision-based sim2real: depth policies, domain adaptation, sim-to-real perception
- Safe RL, control barrier functions, and runtime assurance
- Real-world fine-tuning and offline RL from hardware logs
- ROS 2 `ros2_control` integration and real-time deployment on embedded compute
- Experiment tracking, CI for robotics, and reproducibility tooling
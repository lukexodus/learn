## Sim-to-real transfer


### Overview

Sim-to-real transfer is the practice of training or developing a robot policy, perception model, or controller in simulation and deploying it on physical hardware with acceptable performance. Simulation offers massive parallelism, safe exploration, perfect state labels, and resettable environments. The difficulty is the **reality gap**: systematic differences between the simulated and real system that cause a policy optimized in simulation to degrade, or fail, on hardware.

Typical applications:

- **Legged locomotion:** policies trained with reinforcement learning (RL) across thousands of parallel simulated robots and deployed to quadrupeds and bipeds.
- **Dexterous and contact-rich manipulation:** in-hand reorientation, insertion, and grasping.
- **Vision-based grasping and pick-and-place:** perception networks trained on synthetic images.
- **Aerial robotics:** agile flight and drone racing policies.
- **Autonomous driving:** closed-loop testing and policy training in simulated traffic and sensor models.
- **Warehouse and industrial automation:** validating fleets and workcells in digital twins before commissioning.

**Key Points**

- The reality gap has several independent sources (dynamics, actuation, perception, latency, contact, environment), and each may require a different mitigation.
- No single technique closes the gap in general; practical systems combine several, then validate on hardware.
- Success is measured on the real system, so a hardware evaluation protocol is part of the design.

---

### Sources of the Reality Gap

| Category | Examples | Typical Effect |
| --- | --- | --- |
| Rigid-body dynamics | Mass, inertia, center of mass, link flexibility | Wrong accelerations, unstable gaits |
| Actuation | Motor torque-speed curves, gear backlash, friction, saturation, bandwidth, voltage sag | Commanded torque is not delivered |
| Contact and friction | Friction cone approximation, restitution, compliance, soft ground | Slipping, bouncing, failed grasps |
| Sensing | Noise, bias, quantization, calibration error, dropouts | Policy sees data outside the training distribution |
| Perception (visual) | Lighting, textures, reflections, lens effects, motion blur | Vision model fails on real images |
| Latency and timing | Sensor-to-actuator delay, jitter, control-rate mismatch | Instability, oscillation |
| State estimation | Drift, filter error versus ground truth in simulation | Policy trained on privileged clean state fails on estimated state |
| Environment | Terrain, payload, wear, temperature, unmodeled objects | Distribution shift |
| Numerical | Integrator, time step, solver iterations, constraint softness | Simulator-specific artifacts the policy exploits |

A recurring failure mode is **simulator exploitation**: an optimizer discovers behaviors that rely on solver inaccuracies (for example, energy gain through penetration or unrealistically high friction) that do not exist on hardware.

---

### Formal View

Let a simulator be parameterized by $\boldsymbol{\xi} \in \Xi$ (masses, friction coefficients, delays, and so on). The simulated system is an MDP $\mathcal{M}_{\boldsymbol{\xi}}$, and the real system is an unknown MDP $\mathcal{M}_{real}$, which may lie outside the family $\{\mathcal{M}_{\boldsymbol{\xi}}\}$.

**Standard training** maximizes return at a single nominal parameter:

$$\pi^* = \arg\max_\pi \; J(\pi; \boldsymbol{\xi}_0)$$

**Domain randomization** maximizes expected return over a distribution of parameters $p(\boldsymbol{\xi})$:

$$\pi^* = \arg\max_\pi \; \mathbb{E}_{\boldsymbol{\xi} \sim p(\boldsymbol{\xi})}\left[J(\pi; \boldsymbol{\xi})\right]$$

The hope is that $\mathcal{M}_{real}$ resembles some member of the family well enough that the policy generalizes.

**Robust (adversarial) formulations** optimize the worst case within an uncertainty set:

$$\pi^* = \arg\max_\pi \; \min_{\boldsymbol{\xi} \in \Xi} \; J(\pi; \boldsymbol{\xi})$$

Worst-case objectives are often overly conservative, so practitioners commonly use a risk-sensitive middle ground such as conditional value-at-risk (CVaR) over the sampled parameters.

**Sim-to-real gap** can be described as the difference in performance:

$$\Delta = J_{real}(\pi) - J_{sim}(\pi)$$

A useful diagnostic is how $\Delta$ changes as randomization ranges, model fidelity, and policy capacity change.

---

### Core Techniques

#### 1. Domain Randomization (DR)

DR varies simulator parameters during training so that the policy cannot overfit to any one configuration.

**Visual randomization:** textures, lighting direction and intensity, colors, camera pose and intrinsics, distractor objects, image noise, blur.

**Dynamics randomization:** mass, inertia, center of mass, friction, damping, joint stiffness, motor strength and gains, ground properties, action latency, sensor noise and bias, external pushes.

**Structure of a typical randomization set**

| Parameter | Distribution Style | Notes |
| --- | --- | --- |
| Link mass | Uniform or scaled around nominal (multiplicative) | Include payload changes |
| Friction coefficient | Log-uniform or uniform over a wide range | Contact is a major gap source |
| Motor gain / torque limit | Multiplicative scale factor | Models actuator variation and battery state |
| Action delay | Discrete number of control steps | Sample per episode |
| Observation noise | Gaussian, plus bias drift | Match sensor specs where known |
| Camera pose | Small perturbations around calibrated pose | For vision policies |
| External disturbance | Random pushes at random times | Improves recovery behavior |

**Design considerations**

- Ranges that are too narrow leave the real system outside the training distribution; ranges that are too wide can make the task infeasible or produce overly conservative policies.
- Ranges should be informed by system identification and measurement uncertainty, not chosen arbitrarily.
- Sample parameters **per episode** for dynamics (constant within an episode) and, where appropriate, add within-episode variation for effects such as wear or thermal drift.

#### 2. Automatic and Adaptive Randomization

- **Automatic Domain Randomization (ADR):** start with narrow ranges and expand a parameter's range automatically whenever the policy's performance at the boundary exceeds a threshold, producing a curriculum of increasing difficulty.
- **Bayesian and simulation-based inference approaches:** use real data to fit the posterior over simulator parameters (for example, BayesSim and related methods), then train on that posterior instead of hand-tuned ranges.
- **Adversarial and active randomization:** search for parameter settings where the current policy performs poorly and train on them.

#### 3. System Identification and Calibrated Simulation

Improving the simulator itself narrows the gap directly.

- **Parametric identification:** fit masses, inertias, friction, motor constants, and delays by minimizing the discrepancy between logged real trajectories and simulated rollouts under the same commands:

$$\hat{\boldsymbol{\xi}} = \arg\min_{\boldsymbol{\xi}} \sum_{t} \left\lVert \mathbf{s}_{t}^{real} - \mathbf{s}_{t}^{sim}(\boldsymbol{\xi}; \mathbf{a}_{1:t}) \right\rVert^2_W$$

This is a nonlinear least squares problem, often solved with Levenberg-Marquardt or gradient-free search such as CMA-ES.

- **Actuator modeling:** replace ideal torque sources with a learned or analytic actuator model (for example, a neural network mapping joint position error and velocity history to torque, trained on real actuator data). This is a well-known way to close a large part of the gap for legged robots with series-elastic or geared actuators.
- **Residual dynamics models:** learn a correction on top of the analytic simulator:

$$\mathbf{s}_{t+1} = f_{sim}(\mathbf{s}_t, \mathbf{a}_t) + g_\theta(\mathbf{s}_t, \mathbf{a}_t)$$

- **Real-to-sim scene reconstruction:** build simulation assets from real scans, photogrammetry, or neural scene representations to match geometry and appearance.

#### 4. Domain Adaptation

Domain adaptation aligns the simulated and real data distributions, mainly for perception.

- **Pixel-level translation:** image-to-image networks (for example, CycleGAN-style) translate simulated images toward real appearance, or real images toward the simulated style.
- **Feature-level alignment:** adversarial training (domain-adversarial neural networks) or distribution-matching losses encourage features from both domains to be indistinguishable.
- **Fine-tuning with limited real data:** pretrain in simulation, then fine-tune on a small real dataset.

#### 5. Learning Robust and Adaptive Policies

- **Recurrent or history-conditioned policies:** feed a window of past observations and actions so the policy can implicitly infer hidden dynamics (system identification "in the loop").
- **Rapid Motor Adaptation (RMA)-style two-phase training:**
  1. *Phase 1:* train a base policy with access to privileged environment parameters $\mathbf{e}_t$ (friction, payload, and so on) compressed into a latent vector $\mathbf{z}_t = \mu(\mathbf{e}_t)$.
  2. *Phase 2:* train an adaptation module $\phi$ that estimates $\hat{\mathbf{z}}_t$ from a history of proprioceptive observations and actions, so that the deployed policy needs no privileged information.
- **Teacher-student (privileged learning):** a teacher policy observes ground-truth simulator state; a student policy with only realistic sensor inputs imitates it, often with DAgger-style data aggregation.
- **Meta-learning:** learn an initialization that adapts in a few steps to new dynamics.

#### 6. Robust Control and Safety Layers

- Use learned policies as high-level or reference generators feeding a well-tuned low-level controller (impedance or torque control) that absorbs residual dynamics error.
- Add action smoothing, rate and range limits, joint limit protection, and torque limits.
- Add runtime monitors, control barrier functions, or safety filters that override unsafe commands.
- Regularize the policy (for example, penalties on action rate, joint acceleration, and torque) to prefer smooth behavior that transfers better.

#### 7. Simulation Fidelity and Massively Parallel Training

- Higher-fidelity contact and actuation models reduce the gap but increase compute cost; a fidelity-versus-throughput trade-off is typical.
- GPU-accelerated simulators enable thousands of parallel environments, making broad domain randomization and large-scale RL tractable.
- Fidelity should be targeted: model what matters for the task (for example, actuator dynamics and latency for locomotion, contact and compliance for insertion).

---

### Comparison of Approaches

| Approach | Needs Real Data | Compute Cost | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Domain randomization | None to little | High (many variations) | Simple, no real data required | Range tuning; can be conservative; cannot cover unmodeled effects |
| Automatic / adaptive DR | Optional | High | Reduces manual tuning; curriculum | Needs a reliable success signal |
| System identification | Yes (trajectories) | Low to moderate | Directly reduces the gap; interpretable | Limited by model structure |
| Learned actuator / residual model | Yes | Moderate | Captures unmodeled effects | Data coverage; can extrapolate poorly |
| Domain adaptation (visual) | Unlabeled real images | Moderate | Bridges appearance gap | Training instability; task-relevant features may shift |
| Adaptive / history-based policies | None to little | Moderate | Online adaptation | Limited to the range of trained variation |
| Real-world fine-tuning | Yes (interaction) | Low | Direct correction | Hardware risk, wear, time |

---

### Worked Example: Locomotion Policy with Dynamics Randomization

The following sketch shows a randomization wrapper and a residual actuator model. It is written to be simulator-agnostic; the `sim` object and its methods are placeholders for the API of whichever physics engine is used.

**Example**

```python
import numpy as np
from collections import deque

class RandomizedEnv:
    """Wraps a simulator; resamples dynamics parameters every episode."""

    def __init__(self, sim, rng=None):
        self.sim = sim
        self.rng = rng or np.random.default_rng(0)
        self.action_queue = deque()
        self.delay_steps = 0

    def sample_params(self):
        p = {
            "mass_scale":     self.rng.uniform(0.8, 1.2),
            "friction":       self.rng.uniform(0.4, 1.25),
            "motor_strength": self.rng.uniform(0.85, 1.15),
            "kp_scale":       self.rng.uniform(0.9, 1.1),
            "kd_scale":       self.rng.uniform(0.9, 1.1),
            "delay_steps":    int(self.rng.integers(0, 3)),   # 0-2 control steps
            "obs_noise_std":  self.rng.uniform(0.0, 0.02),
        }
        return p

    def reset(self):
        self.params = self.sample_params()
        self.sim.set_mass_scale(self.params["mass_scale"])        # placeholder API
        self.sim.set_ground_friction(self.params["friction"])     # placeholder API
        self.sim.set_motor_strength(self.params["motor_strength"])
        self.sim.set_pd_gains_scale(self.params["kp_scale"], self.params["kd_scale"])
        self.delay_steps = self.params["delay_steps"]
        self.action_queue.clear()
        obs = self.sim.reset()
        return self._noisy(obs)

    def step(self, action):
        # Model command latency: apply the action from `delay_steps` ago.
        self.action_queue.append(action)
        if len(self.action_queue) > self.delay_steps:
            applied = self.action_queue.popleft()
        else:
            applied = np.zeros_like(action)
        obs, reward, done, info = self.sim.step(applied)
        # Occasional external push to encourage recovery behavior
        if self.rng.random() < 0.002:
            self.sim.apply_random_push(magnitude=self.rng.uniform(20, 60))
        return self._noisy(obs), reward, done, info

    def _noisy(self, obs):
        std = self.params["obs_noise_std"]
        return obs + self.rng.normal(0.0, std, size=obs.shape)
```

**Learned actuator model (residual torque network)**

```python
import torch
import torch.nn as nn

class ActuatorNet(nn.Module):
    """Predicts joint torque from a short history of position error and velocity."""

    def __init__(self, history=3, hidden=32):
        super().__init__()
        in_dim = 2 * history            # [pos_error, velocity] x history
        self.net = nn.Sequential(
            nn.Linear(in_dim, hidden), nn.Softsign(),
            nn.Linear(hidden, hidden), nn.Softsign(),
            nn.Linear(hidden, 1),
        )

    def forward(self, pos_err_hist, vel_hist):
        x = torch.cat([pos_err_hist, vel_hist], dim=-1)
        return self.net(x)

# Training data: real logged (position target, measured position, velocity, measured torque).
# Loss: MSE between predicted torque and measured torque. In simulation, replace the
# ideal PD torque with ActuatorNet output so the policy trains against realistic actuation.
```

**Key Points**

- The delay queue models command latency, a frequent cause of real-world instability.
- Ranges shown are illustrative; derive real ranges from identification data and hardware specifications.
- The actuator network is trained on real hardware data and then embedded in the simulator.

---

### Worked Example: Two-Phase Adaptive Policy (RMA-Style)

**Phase 1 (privileged training):**

$$\mathbf{a}_t = \pi(\mathbf{o}_t, \mathbf{z}_t), \quad \mathbf{z}_t = \mu(\mathbf{e}_t)$$

where $\mathbf{o}_t$ is the deployable observation, and $\mathbf{e}_t$ contains privileged parameters (friction, payload, terrain properties) available only in simulation.

**Phase 2 (adaptation module):**

$$\hat{\mathbf{z}}_t = \phi(\mathbf{o}_{t-k:t-1}, \mathbf{a}_{t-k:t-1}), \quad \mathcal{L} = \lVert \hat{\mathbf{z}}_t - \mathbf{z}_t \rVert^2$$

The base policy $\pi$ and encoder $\mu$ are frozen; $\phi$ is trained by supervised regression on rollouts from the phase 1 policy. At deployment, $\mathbf{a}_t = \pi(\mathbf{o}_t, \hat{\mathbf{z}}_t)$ runs without privileged inputs, and $\phi$ implicitly estimates the environment from recent experience.

---

### Architecture of a Sim-to-Real Pipeline

```mermaid
flowchart TD
    A[Real robot data: logs and specs] --> B[System identification and actuator model]
    B --> C[Calibrated simulator]
    C --> D[Randomization design: ranges and curriculum]
    D --> E[Massively parallel training: RL or imitation]
    E --> F[Policy with history or adaptation module]
    F --> G[Simulated validation: unseen parameters and stress tests]
    G --> H{Meets thresholds?}
    H -- no --> D
    H -- yes --> I[Safety layer: limits, filters, monitors]
    I --> J[Staged hardware deployment: tethered then free]
    J --> K[Real-world evaluation and data logging]
    K --> L{Gap acceptable?}
    L -- yes --> M[Release and monitoring]
    L -- no --> A
```

---

### Sim-to-Real for Vision

| Technique | Description | Notes |
| --- | --- | --- |
| Visual domain randomization | Randomize textures, lighting, camera, distractors | Effective for object localization and grasp networks; needs broad variation |
| Photorealistic rendering | Physically based rendering and ray tracing | Higher fidelity, higher cost; does not guarantee transfer alone |
| Synthetic data augmentation | Combine synthetic and real images in training | Common in practice for detection and segmentation |
| Sensor simulation | Model depth noise, missing depth on reflective surfaces, rolling shutter, lidar dropouts | Depth cameras have characteristic artifacts worth modeling |
| Abstraction of the input | Use segmentation masks, depth, or keypoints as policy input instead of raw RGB | Reduces appearance gap by removing texture and lighting |
| Foundation-model features | Use pretrained visual encoders on both domains | [Inference] May reduce the appearance gap; effect size depends on task and encoder |

---

### Evaluation and Validation Protocol

1. **Simulation sweeps:** evaluate the policy across held-out parameter values, beyond the training ranges, to locate failure boundaries.
2. **Sim-to-sim tests:** transfer the policy between two different physics engines. Failure here often reveals dependence on simulator-specific artifacts and is a cheap proxy for reality-gap sensitivity.
3. **Hardware-in-the-loop (HIL):** run the real controller stack, sensors, and communication against simulated dynamics to catch latency and interface problems.
4. **Staged hardware trials:** begin with gantries, tethers, reduced torque limits, and soft environments; progress to full operation.
5. **Quantitative comparison:** log identical metrics in simulation and reality (success rate, tracking error, energy, cost of transport, contact forces) and compare distributions, not only means.
6. **Statistical rigor:** use enough real trials to report confidence intervals; hardware results are noisy and few trials can mislead.

**Metrics**

| Metric | Purpose |
| --- | --- |
| Task success rate | Primary transfer outcome |
| Tracking error | Controller fidelity |
| Sim-vs-real trajectory divergence | Direct gap measurement |
| Cost of transport / energy | Efficiency and actuator realism |
| Recovery rate from disturbances | Robustness |
| Safety violations and interventions | Deployment readiness |

---

### Practical Design Guidance

- **Start with the largest gaps:** actuator dynamics, latency, and contact usually dominate in locomotion and manipulation; profile the gap before adding randomization everywhere.
- **Measure before randomizing:** center ranges on identified values with realistic uncertainty.
- **Match interfaces:** replicate the real control rate, observation filtering, and action interface (position targets versus torques) in simulation.
- **Avoid privileged inputs at deployment:** anything the policy sees in simulation must be available, with realistic noise, on hardware.
- **Regularize behavior:** penalize jerk, action rate, and torque; these terms make policies smoother and typically more transferable.
- **Use conservative safety limits initially:** relax them only after evidence of stable behavior.
- **Iterate with real data:** treat hardware logs as a resource for improving the simulator, not only as a final test.
- **Version everything:** simulator version, randomization config, random seeds, and policy checkpoints, to make failures reproducible.
- **Behavior variance:** transfer outcomes depend on the robot, simulator, task, randomization design, and training seeds, and may vary substantially between setups.

---

### Common Pitfalls

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Policy works in simulation, falls immediately on hardware | Unmodeled actuator dynamics or latency | Identify actuators; add delay and actuator model; add randomization |
| Jittery or oscillating joints on hardware | Policy exploits simulator's stiff or noise-free control | Action smoothing; noise injection; torque/rate penalties |
| Overly cautious or slow policy | Randomization ranges too wide | Narrow ranges with identification; use ADR-style curriculum |
| Fails on real camera images | Appearance gap; unmodeled sensor artifacts | Visual randomization; sensor noise models; abstract inputs; fine-tune on real images |
| Success in one simulator, failure in another | Reliance on solver artifacts | Sim-to-sim validation; vary solver settings; increase contact randomization |
| Fine-tuning on hardware degrades the policy | Small noisy dataset; catastrophic forgetting | Conservative learning rates; mix sim and real data; regularize toward the original policy |
| Unsafe behavior during first trials | Missing safety layer | Torque and joint limits; tether; safety filters; staged deployment |
| Cannot reproduce results | Unversioned configs and seeds | Log all configuration and use fixed seeds for evaluation |

---

### Limitations and Open Challenges

- **Coverage:** randomization only helps if reality lies within, or near, the randomized family; truly unmodeled phenomena (deformable objects, complex fluids, wear) remain difficult.
- **Contact-rich and deformable tasks:** simulation of contact, friction, and soft bodies remains an active source of large gaps.
- **Sample efficiency of real adaptation:** collecting real data is slow and risks hardware damage.
- **Evaluation cost:** thorough real-world testing is expensive and difficult to standardize across labs.
- **Theoretical guarantees:** formal bounds on sim-to-real performance are limited, and most practical results are empirical.

---

### Conclusion

Sim-to-real transfer combines a calibrated simulator, informed domain randomization, adaptive or history-aware policies, and safety layers, validated through staged hardware evaluation. The most reliable results come from diagnosing which gap sources matter for the specific robot and task, reducing them with system identification and learned actuator models, then covering the remaining uncertainty with randomization and online adaptation. Treating hardware data as feedback into the simulation pipeline turns transfer from a one-shot deployment into an iterative engineering process.

**Related Topics**

- Domain randomization and automatic domain randomization
- System identification and grey-box modeling for robots
- Reinforcement learning for legged locomotion
- Privileged learning and teacher-student distillation
- Rapid motor adaptation and meta-learning
- Physics engines and contact modeling (rigid-body, soft-body, GPU-parallel)
- Digital twins for industrial automation
- Real-to-sim reconstruction and neural scene representations
- Safe reinforcement learning and control barrier functions
- Hardware-in-the-loop testing and validation
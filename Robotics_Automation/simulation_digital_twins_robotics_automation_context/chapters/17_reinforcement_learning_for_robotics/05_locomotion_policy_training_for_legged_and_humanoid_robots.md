## Locomotion Policy Training for Legged and Humanoid Robots


### Problem Formulation

Legged locomotion is framed as a Markov Decision Process (MDP) defined by the tuple $(S, A, P, R, \gamma)$, where the state $S$ captures proprioception and task context, the action $A$ specifies joint-level commands, $P$ is the (unknown) transition dynamics of the robot and environment, $R$ is a designed reward function, and $\gamma$ is the discount factor. Reinforcement learning (RL) seeks a policy $\pi_\theta(a \mid s)$ maximizing expected discounted return:

$$J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_{t=0}^{T} \gamma^t r_t\right]$$

Unlike manipulation or navigation, locomotion policies must satisfy hard physical constraints — underactuation, contact discontinuities, and balance — while operating at control frequencies of 50–1000 Hz. This makes locomotion one of the most demanding domains for deep RL, and it is the domain where **simulation-based training with domain randomization**, followed by sim-to-real transfer, has become the dominant paradigm (as popularized by ETH Zurich's ANYmal work and, more recently, humanoid platforms like Unitree H1/G1, Boston Dynamics Atlas, and Figure).

**Key Points**

- Locomotion RL differs from typical RL benchmarks in reward density, contact-rich dynamics, and safety-criticality.
- Nearly all production locomotion policies today are trained primarily in simulation (massively parallel) and transferred to hardware, rather than trained via real-world interaction.
- The action space is almost always **joint position targets** tracked by a low-level PD controller, not raw torques, because this improves sample efficiency and sim-to-real robustness. [Inference — this is standard practice across ETH/RSL, NVIDIA, and Unitree pipelines, but the precise robustness margin is not universally benchmarked.]

---

### State and Observation Space Design

The observation vector $o_t$ typically separates **proprioceptive** (always available on hardware) from **privileged** (simulation-only) information.

**Proprioceptive observations (available on real hardware):**

- Base angular velocity $\omega \in \mathbb{R}^3$ (from IMU)
- Projected gravity vector $g_b \in \mathbb{R}^3$ (base orientation proxy, avoids discontinuities of Euler angles or quaternions)
- Joint positions $q \in \mathbb{R}^n$ and velocities $\dot{q} \in \mathbb{R}^n$
- Previous action $a_{t-1} \in \mathbb{R}^n$ (for smoothness and to make the MDP closer to Markovian under actuator delay)
- Command/task input $c_t$ (e.g., desired linear velocity $v_x, v_y$, yaw rate $\omega_z$)

**Privileged observations (simulation only, used for teacher policies or value function):**

- Base linear velocity (hard to estimate reliably from real IMU/foot odometry)
- Contact states and contact forces per foot
- Terrain height samples around each foot
- Friction coefficients, payload mass, motor strength scale factors

This asymmetry motivates the **teacher-student** (privileged learning) architecture described below.

**Example** — typical proprioceptive observation vector for a quadruped (ANYmal-style), 45-dimensional single-frame:



```
o_t = [ω(3), g_b(3), v_cmd(3), q(12), q̇(12), a_{t-1}(12)]
```

---

### Action Space and Low-Level Control

$$a_t \rightarrow q^{target}_t = a_t \cdot k_{scale} + q_{default}$$

The policy outputs offsets around a default standing pose, scaled by a small constant (commonly 0.25–0.5 rad), then tracked by joint-level PD control:

$$\tau = k_p (q^{target} - q) - k_d \dot{q}$$

This decomposition means the RL policy operates at a lower frequency (e.g., 50 Hz) while the PD/torque loop runs faster (e.g., 200–1000 Hz), improving both stability and sim-to-real consistency, since the high-frequency contact dynamics are handled by a controller that behaves similarly in sim and reality.

---

### Reward Function Design

Locomotion reward functions are **multi-term and dense**, typically combining:

1. **Task reward** — velocity tracking:



   $$r_{vel} = \exp\left(-\frac{\|v_{cmd} - v_{xy}\|^2}{\sigma^2}\right)$$
2. **Regularization/style terms**:
   - Base orientation/height penalty (keep torso level and at target height)
   - Joint torque penalty ($-\|\tau\|^2$, encourages energy efficiency)
   - Action rate penalty ($-\|a_t - a_{t-1}\|^2$, discourages jitter)
   - Joint acceleration penalty
   - Collision penalty (undesired body-terrain contact)
3. **Gait/contact shaping terms**:
   - Foot air-time reward (encourages natural swing phases, prevents shuffling)
   - Symmetry/periodicity rewards for bipedal or trotting gaits
4. **Survival/termination**:
   - Large negative reward or early episode termination on falling

**Key Points**

- Reward engineering is empirically the single largest driver of final gait quality; most published locomotion papers spend substantial effort on reward-term weighting.
- Overly dense shaping rewards can produce unnatural, "jittery" gaits that exploit the reward rather than walk efficiently — a form of reward hacking specific to this domain. [Inference based on widely reported practitioner experience, not a formally quantified law.]
- An alternative to hand-crafted style terms is **motion imitation** (see below), which replaces manual shaping with reference-trajectory tracking.

---

### Algorithm Choice: PPO as the De Facto Standard

**Proximal Policy Optimization (PPO)** is the dominant algorithm for locomotion RL due to its stability, simplicity, and compatibility with massively parallel GPU simulation. The clipped surrogate objective:

$$L^{CLIP}(\theta) = \mathbb{E}_t\left[\min\left(r_t(\theta)\hat{A}_t,\ \text{clip}(r_t(\theta), 1-\epsilon, 1+\epsilon)\hat{A}_t\right)\right]$$

where $r_t(\theta) = \frac{\pi_\theta(a_t|s_t)}{\pi_{\theta_{old}}(a_t|s_t)}$ is the importance ratio and $\hat{A}_t$ is the advantage estimate (typically via Generalized Advantage Estimation, GAE).

**Why PPO dominates this domain:**

- On-policy, so it tolerates the non-stationarity introduced by domain randomization and curriculum changes.
- Works well with short rollout horizons collected from thousands of parallel simulated environments.
- Empirically more stable than off-policy alternatives (SAC, TD3) under contact-rich, high-dimensional continuous control, though SAC has been used successfully in some real-world sample-efficient settings. [Inference/field consensus — off-policy methods are less commonly reported for full-scale legged locomotion, but not proven categorically worse.]

Actor-critic networks are usually small MLPs (2–3 hidden layers, 128–512 units), since observation spaces are low-dimensional relative to vision-based RL.

---

### Massively Parallel Simulation Training

Modern locomotion RL is trained with **thousands to tens of thousands of parallel simulated robots** on a single GPU, using simulators such as:

- **NVIDIA Isaac Sim / Isaac Lab** (GPU-native PhysX, successor to Isaac Gym) — the current standard for GPU-parallel legged RL.
- **MuJoCo (MJX)** — JAX-based, differentiable, GPU/TPU-parallelizable; growing adoption for research-scale humanoid RL.
- **Genesis** — a newer (2024) high-speed differentiable physics engine targeting robotics RL. [Unverified — recent/niche; check current documentation for production maturity.]

This "one GPU, thousands of environments" pattern (originally demonstrated by Isaac Gym / RSL's `legged_gym`) reduced training wall-clock time for a working quadruped policy from days on CPU clusters to **under 20 minutes on a single GPU** in the canonical ANYmal rough-terrain result. [Fact, widely cited from the "Learning to Walk in Minutes" RSL/ETH paper.]

```mermaid
flowchart LR
    A[Parallel Sim Envs<br/>4096+ instances] --> B[Rollout Buffer]
    B --> C[GAE Advantage Estimation]
    C --> D[PPO Policy/Value Update]
    D --> E[Updated Policy Weights]
    E --> A
    D --> F[Periodic Checkpoint]
    F --> G[Domain Randomization<br/>Curriculum Update]
    G --> A
```

---

### Domain Randomization for Sim-to-Real Transfer

Because no simulator perfectly models real actuator dynamics, contact friction, or sensor noise, **domain randomization (DR)** trains the policy to be robust across a distribution of plausible physical parameters rather than a single nominal model.

**Commonly randomized parameters:**

| Category | Examples |
| --- | --- |
| Dynamics | Mass/inertia of links, center-of-mass offset, joint friction/damping |
| Actuation | Motor strength scaling, PD gain jitter, torque/velocity limits |
| Terrain | Friction coefficient, restitution, terrain height-field profile |
| Sensing | IMU noise, joint encoder noise, observation latency |
| Perturbation | Random external pushes/forces applied mid-episode |
| Latency | Random action-observation delay to emulate real control loop timing |

**Terrain curriculum** is typically implemented as an auto-adaptive difficulty scheme: robots that successfully traverse a terrain tier (e.g., flat → slopes → stairs → discrete obstacles) are promoted to harder tiers, while those that fail are demoted — this avoids wasting simulation budget on terrains far outside the policy's current capability.

$$\phi \sim \mathcal{U}(\phi_{min}, \phi_{max}) \quad \text{sampled per-environment, per-episode}$$

**Key Points**

- DR trades a small amount of simulation-optimal performance for substantially improved zero-shot transfer robustness.
- Excessively wide randomization ranges can make the policy overly conservative or fail to learn at all — DR ranges are usually tuned empirically or scheduled via curriculum (narrow → wide).

---

### Teacher-Student / Privileged Learning Architecture

Because privileged state (true base velocity, terrain geometry, contact forces) is unavailable on real hardware, a common two-stage pipeline is used:

1. **Teacher policy**: trained with full privileged observations via PPO in simulation, achieving high performance since it "cheats" with ground-truth state.
2. **Student policy**: trained via **supervised distillation** (behavior cloning / DAgger-style) to reproduce the teacher's actions using only proprioceptive history, often replacing missing privileged terms with an estimator network trained to regress them from observation history.

$$\mathcal{L}_{student} = \mathbb{E}\left[\|\pi_{student}(o^{prop}_{1:t}) - \pi_{teacher}(o^{priv}_t)\|^2\right]$$

This architecture (used in ETH's blind/perceptive locomotion work and NVIDIA's Isaac-based pipelines) allows the student to implicitly estimate hidden state (like terrain slope) from a history of proprioception, functioning as an implicit state estimator.

```mermaid
flowchart TD
    subgraph Teacher Training
    T1[Privileged Obs] --> T2[Teacher Policy - PPO]
    T2 --> T3[Expert Actions]
    end
    subgraph Student Distillation
    S1[Proprioceptive History] --> S2[Student Policy - MLP/RNN]
    S2 --> S3[Predicted Actions]
    T3 --> S4[Supervised Loss]
    S3 --> S4
    end
    S4 --> S2
```

---

### Motion Imitation / Reference-Based Rewards

For humanoid robots especially, purely hand-designed reward shaping often produces unnatural gaits. **Adversarial Motion Priors (AMP)** and reference-trajectory tracking address this by learning a reward directly from motion capture or animation data.

- A discriminator network is trained to distinguish policy-generated motion clips from real/reference motion clips (mocap or animation).
- The policy is rewarded for producing state transitions the discriminator judges "real":

$$r_{style} = -\log\left(1 - D_\phi(s_t, s_{t+1})\right)$$

- Total reward blends task objective and style: $r = w_{task} \cdot r_{task} + w_{style} \cdot r_{style}$

This approach (introduced by DeepMimic and extended by AMP, then applied to real quadrupeds/humanoids by NVIDIA and multiple humanoid startups in 2023–2025) produces markedly more natural, human-like or animal-like gaits than manually engineered rewards, and reduces reward engineering burden at the cost of requiring quality reference motion data.

**Key Points**

- Reference-based methods are increasingly the default for humanoid whole-body locomotion (walking, running, stair climbing, even dynamic recovery from pushes) because natural human gait data is abundant.
- Retargeting mocap data from human skeletons to robot kinematics (differing DoF counts, limb ratios) is itself a nontrivial preprocessing step, usually solved via inverse kinematics optimization matching end-effector and joint-angle correspondences.

---

### Humanoid-Specific Challenges

Bipedal humanoid locomotion introduces additional difficulty beyond quadrupedal locomotion:

- **Higher-dimensional action space** (20–40+ actuated DoF vs. 12 for a quadruped).
- **Smaller support polygon**, making balance control markedly more sensitive to disturbances and requiring faster reactive corrections.
- **Whole-body coordination**: arm swing, torso lean, and pelvis rotation must coordinate with leg motion for both balance and energy efficiency, unlike quadrupeds where the torso is comparatively passive.
- **Contact-rich manipulation-locomotion coupling** in loco-manipulation tasks (e.g., carrying objects while walking), which couples the locomotion policy's reward/observation design with manipulation objectives.

Common architectural responses:

- Hierarchical policies: a high-level policy sets footstep/velocity commands, a low-level policy executes joint targets (separating slow planning from fast reactive control).
- Residual RL: an RL policy learns a small correction on top of a model-based controller (e.g., Model Predictive Control using a Linear Inverted Pendulum or Centroidal Dynamics model), combining classical control guarantees with RL adaptability. [Inference — this hybrid pattern is reported across several humanoid research groups but is not a single standardized architecture.]

---

### Sim-to-Real Transfer Pipeline Summary

```mermaid
flowchart TD
    A[Simulation Training<br/>PPO + Domain Randomization] --> B[Teacher Policy]
    B --> C[Student Distillation<br/>Proprioceptive-only]
    C --> D[Sim Validation<br/>Held-out terrains/perturbations]
    D --> E[Zero-shot Hardware Deployment]
    E --> F[Real-world Evaluation]
    F -->|Failure modes observed| G[Reward/DR Refinement]
    G --> A
```

**Key Points**

- Deployment is typically **zero-shot** (no real-world fine-tuning) for the initial policy, with iterative refinement in simulation based on observed hardware failure modes — true online real-world RL fine-tuning remains rare due to safety and sample-efficiency constraints.
- Safety monitors (joint limit clamps, torque limits, fall detectors that cut power) are standard supplementary infrastructure around the learned policy, not part of the policy itself.

---

### Evaluation Metrics

- **Tracking error**: deviation between commanded and achieved base velocity.
- **Cost of Transport (CoT)**: $\text{CoT} = \dfrac{P_{mech}}{m g v}$ — mechanical power normalized by weight and speed; used to compare energy efficiency against biological or other robotic baselines.
- **Success rate** across terrain difficulty tiers or push-recovery magnitude.
- **Survival time / distance traveled** before fall, under randomized disturbances.

---

**Next Steps**

- Model Predictive Control (MPC) fundamentals for legged robots (Centroidal Dynamics, Whole-Body Control)
- Sim-to-real gap quantification and system identification techniques
- Domain randomization vs. domain adaptation vs. real-world fine-tuning strategies
- Adversarial Motion Priors (AMP) and motion retargeting pipelines in depth
- GPU-parallel physics simulators: Isaac Lab vs. MuJoCo MJX vs. Genesis architectural comparison
- Hierarchical RL and residual policy learning combined with model-based control
- Robust and safe RL: constrained policy optimization for legged systems
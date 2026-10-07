## Reinforcement Learning for Manipulation Skills


### Overview

Reinforcement learning (RL) trains a policy to choose actions that maximize cumulative reward through interaction with an environment. For manipulation, the policy maps observations (joint states, end-effector pose, camera images, tactile signals, force/torque) to actions (joint torques, joint velocities, Cartesian end-effector deltas, gripper commands). RL is attractive for contact-rich skills such as insertion, pushing, in-hand reorientation, door opening, and assembly, where hand-written controllers need extensive tuning and analytic models of contact are unreliable.

**Key Points**

- RL replaces explicit task programming with a reward signal and a data-collection loop.
- The end-effector shapes the problem: a parallel-jaw gripper has a low-dimensional action space (pose delta plus width), while a multi-fingered hand has 16 to 24+ actuated degrees of freedom and a much harder exploration problem.
- Sample efficiency, safety during exploration, reward specification, and sim-to-real transfer are the four main practical obstacles.
- Practical systems almost always combine RL with priors: demonstrations, residual control on top of a classical controller, pre-trained visual representations, or simulation pre-training.

---

### Problem Formulation

Manipulation is modeled as a Markov Decision Process (MDP) $(\mathcal{S}, \mathcal{A}, P, r, \gamma)$, or as a Partially Observable MDP (POMDP) when the policy sees only sensor observations $o_t$ rather than the full state $s_t$.

- $\mathcal{S}$: true physical state (object pose, contact forces, joint positions and velocities).
- $\mathcal{A}$: commanded actions.
- $P(s_{t+1} \mid s_t, a_t)$: transition dynamics, governed by rigid-body physics and contact.
- $r(s_t, a_t)$: reward.
- $\gamma \in [0,1)$: discount factor.

The objective is to find a policy $\pi_\theta(a \mid o)$ maximizing expected discounted return:

$$J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_{t=0}^{T} \gamma^{t} r(s_t, a_t)\right]$$

The state-action value function and the advantage function are:

$$Q^{\pi}(s,a) = \mathbb{E}_{\pi}\left[\sum_{k=0}^{\infty}\gamma^{k} r_{t+k} \mid s_t = s, a_t = a\right], \quad A^{\pi}(s,a) = Q^{\pi}(s,a) - V^{\pi}(s)$$

where $V^{\pi}(s) = \mathbb{E}_{a\sim\pi}[Q^{\pi}(s,a)]$.

---

### Action Spaces for Manipulation

The choice of action space strongly affects learning speed and safety.

| Action space | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Joint torque | Direct motor torques | Maximum expressiveness, enables learned compliance | Hard to explore, unsafe on hardware, sensitive to latency |
| Joint position/velocity | Targets for a low-level PD loop | Stable, common for sim-to-real | Interaction forces are implicit |
| Cartesian end-effector delta | $\Delta x, \Delta y, \Delta z, \Delta R$ plus gripper | Task-aligned, transfers across arms | Needs inverse kinematics, singularity handling |
| Operational space / impedance parameters | Target pose plus stiffness or damping | Contact-safe, good for insertion and wiping | Larger action dimension, more tuning |
| Parameterized motion primitives | Discrete skill with continuous arguments | Short horizon, sample-efficient | Limits achievable behaviors |
| Residual action | Added to a base controller output | Safe start, uses prior knowledge | Bounded by the base controller structure |

**Key Points**

- Bounded delta actions (for example, a few millimeters per control step) limit damage from random exploration.
- Gripper actions are often handled as a binary open/close command or a continuous width target.
- Control frequency of the policy (commonly 5 to 20 Hz) is lower than the low-level controller (hundreds of Hz to 1 kHz), which handles stabilization.

---

### Observation Design

| Modality | Typical content | Considerations |
| --- | --- | --- |
| Proprioception | Joint angles, velocities, end-effector pose, gripper width | Cheap, low-noise, always include |
| Force/torque | Wrist six-axis wrench | Essential for insertion, wiping, peg-in-hole |
| Tactile | Taxel arrays or gel-sensor images | Informative for in-hand manipulation, high-dimensional |
| RGB / depth images | Wrist and third-person cameras | Needs augmentation, large networks, more data |
| Object state | Pose from a tracker or markers | Easy in simulation, harder in the real world |

[Inference] Providing the policy with a short history of observations (frame stacking or recurrent memory) generally helps when contact state or object velocity cannot be read from a single frame. Gains depend on the task.

---

### Reward Design

Reward specification is often the hardest practical step.

**Sparse reward:** $r = 1$ when the task succeeds, else $0$. It is unambiguous, but exploration is hard because success is rare under random behavior.

**Dense (shaped) reward:** a weighted combination of progress terms. A typical pick-and-place shaping is:

$$r_t = -w_1 \lVert p_{ee} - p_{obj} \rVert - w_2 \lVert p_{obj} - p_{goal} \rVert + w_3 \mathbb{1}_{\text{grasped}} + w_4 \mathbb{1}_{\text{success}} - w_5 \lVert a_t \rVert^2$$

where $p_{ee}$ is the end-effector position, $p_{obj}$ the object position, $p_{goal}$ the target position, and the final term penalizes large actions (smoothness and energy).

**Potential-based shaping** adds a term $F(s,s') = \gamma\Phi(s') - \Phi(s)$ that provably leaves the optimal policy unchanged (Ng et al., 1999), which reduces the risk of reward hacking.

**Other reward sources:**

- **Learned reward from success classifiers:** a vision-based classifier trained on a small set of success and failure images supplies the sparse signal in the real world (as in reward-classifier workflows for real-robot RL).
- **Inverse RL / adversarial imitation:** a discriminator trained to distinguish expert from policy trajectories provides the reward (GAIL, AIRL).
- **Language or vision-language model rewards:** [Inference] foundation-model-derived rewards are an active research area, and their reliability varies by task and model.

**Common pitfalls**

- **Reward hacking:** the policy exploits the reward without solving the task (for example, pushing an object to a position that satisfies a distance term without grasping it).
- **Conflicting terms:** large penalties on action magnitude can make the policy learn to stay still.
- **Unobservable reward terms:** the reward may use privileged information (such as true object pose) that is unavailable at deployment, which is acceptable for training critics but not for the actor's inputs.

---

### Algorithm Families

#### On-policy policy gradient

Proximal Policy Optimization (PPO) maximizes a clipped surrogate objective:

$$L^{CLIP}(\theta) = \mathbb{E}_t\left[\min\left(\rho_t(\theta)\hat{A}_t,\ \mathrm{clip}(\rho_t(\theta), 1-\epsilon, 1+\epsilon)\hat{A}_t\right)\right], \quad \rho_t(\theta) = \frac{\pi_\theta(a_t \mid s_t)}{\pi_{\theta_{old}}(a_t \mid s_t)}$$

PPO is stable and scales well with massively parallel GPU simulation, so it dominates simulation-based training (for example, dexterous in-hand manipulation and legged-plus-arm tasks). It is sample-hungry, so it is less suited to direct real-robot training.

#### Off-policy actor-critic

- **DDPG / TD3:** deterministic policies with a Q-function critic. TD3 adds twin critics, delayed policy updates, and target smoothing to reduce overestimation.
- **Soft Actor-Critic (SAC):** maximizes return plus policy entropy,

$$J_{SAC}(\pi) = \sum_{t}\mathbb{E}\left[r(s_t,a_t) + \alpha\,\mathcal{H}(\pi(\cdot \mid s_t))\right]$$

where $\alpha$ is a temperature controlling exploration. SAC is the common choice for real-robot learning due to its sample efficiency and robustness. Off-policy methods reuse a replay buffer, which also allows mixing in demonstration data.

#### Model-based RL

A learned dynamics model $\hat{P}_\phi(s_{t+1} \mid s_t, a_t)$ is used for planning (model predictive control with the Cross-Entropy Method) or to generate synthetic rollouts. Examples include PETS, MBPO, and latent-world-model approaches such as Dreamer. Model-based methods often improve sample efficiency, but contact discontinuities make long-horizon prediction error significant. [Inference] Their advantage over model-free methods is task-dependent.

#### Value-based and Q-learning with continuous actions

Methods such as QT-Opt estimate $Q(s,a)$ with a network and maximize over actions using sampling-based optimization (CEM) at inference time instead of a policy network. This worked at large scale for vision-based grasping with real-robot data.

#### Offline RL

Offline RL learns from a fixed dataset without further interaction. The key difficulty is distribution shift: the learned policy may choose actions whose values are overestimated because they are absent from the data. Conservative methods penalize out-of-distribution actions (Conservative Q-Learning, CQL), and implicit methods (IQL, AWAC) avoid querying the critic on unseen actions. Offline RL is attractive for manipulation because large datasets of robot logs already exist.

#### Hierarchical RL and skill discovery

A high-level policy selects among low-level skills (reach, grasp, push, insert) or sub-goals. This reduces the effective horizon for long tasks such as assembly or kitchen manipulation.

| Family | Sample efficiency | Stability | Typical use in manipulation |
| --- | --- | --- | --- |
| PPO | Low | High | Massively parallel simulation, sim-to-real |
| SAC / TD3 | Medium to high | Medium | Real-robot fine-tuning, off-policy with demos |
| Model-based | High (in principle) | Variable | Low-data regimes, planning with learned dynamics |
| Offline RL | Uses logged data only | Needs conservatism | Learning from existing datasets |
| Hierarchical | Task-dependent | Task-dependent | Long-horizon, multi-stage tasks |

---

### Learning Pipeline Architecture

```mermaid
flowchart TD
    A[Task Specification] --> B[Reward Design / Success Classifier]
    A --> C[Simulation Environment]
    C --> D[Domain Randomization]
    D --> E[Parallel Rollout Workers]
    E --> F[Replay Buffer / Rollout Storage]
    G[Demonstrations] --> F
    F --> H[Policy and Critic Update]
    H --> I[Updated Policy]
    I --> E
    I --> J{Sim performance sufficient?}
    J -- No --> E
    J -- Yes --> K[Policy Distillation / Export]
    K --> L[Real Robot Deployment]
    L --> M[Safety Layer and Low-Level Controller]
    M --> N[Real-World Fine-Tuning]
    N --> F
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" width="780" height="260" font-family="sans-serif" font-size="12">
<title>Agent-Environment Loop for Manipulation (svg_diagram)</title>
<rect x="0" y="0" width="780" height="260" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold">Agent-Environment Loop for Manipulation (svg_diagram)</text>
<rect x="40" y="80" width="190" height="90" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="135" y="108" text-anchor="middle" font-weight="bold">Policy</text>
<text x="135" y="128" text-anchor="middle">pi(a | o)</text>
<text x="135" y="148" text-anchor="middle">+ critic Q(s, a)</text>
<rect x="300" y="80" width="170" height="90" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="385" y="108" text-anchor="middle" font-weight="bold">Controller</text>
<text x="385" y="128" text-anchor="middle">IK / impedance / PD</text>
<text x="385" y="148" text-anchor="middle">+ safety limits</text>
<rect x="540" y="80" width="200" height="90" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="640" y="108" text-anchor="middle" font-weight="bold">Robot + End-Effector</text>
<text x="640" y="128" text-anchor="middle">Object, contacts,</text>
<text x="640" y="148" text-anchor="middle">sensors</text>
<line x1="230" y1="125" x2="300" y2="125" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="265" y="116" text-anchor="middle" font-size="11">action a</text>
<line x1="470" y1="125" x2="540" y2="125" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="505" y="116" text-anchor="middle" font-size="11">command</text>
<path d="M640,170 L640,215 L135,215 L135,170" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="390" y="208" text-anchor="middle" font-size="11">observation o (proprioception, force/torque, tactile, images) and reward r</text>
</svg>

---

### Core Techniques for Practical Manipulation RL

#### Demonstration-augmented RL

Pure exploration rarely discovers contact-rich solutions. Common remedies:

- **Behavior cloning pre-training:** initialize the policy on demonstrations, then fine-tune with RL.
- **Demonstration-seeded replay buffers:** include expert transitions in off-policy updates (DDPGfD, RLPD).
- **Auxiliary imitation loss:** add a term such as $\lambda \lVert \pi_\theta(s) - a_{demo}\rVert^2$ on demonstration states.
- **Advantage-weighted regression (AWR/AWAC):** weight demonstration and policy samples by exponentiated advantages.

#### Residual reinforcement learning

The executed action is the sum of a hand-designed base controller and a learned correction:

$$a_t = \pi_{base}(s_t) + \pi_{\theta}^{res}(s_t)$$

The base controller supplies coarse motion, and the residual policy learns to compensate for unmodeled effects such as friction, misalignment, and contact variability. Bounding the residual magnitude keeps behavior near the safe baseline.

#### Curriculum and goal-conditioned learning

- **Goal-conditioned policies** $\pi(a \mid s, g)$ train one policy across many goals.
- **Hindsight Experience Replay (HER)** relabels failed trajectories with the achieved state as the goal, turning failures into useful sparse-reward data.
- **Curricula** gradually increase difficulty (for example, shrinking insertion tolerance, increasing object variety, widening the goal distribution).

#### Visual RL

Learning from pixels is data-intensive. Frequently used components:

- Data augmentation (random shifts and crops, as in DrQ and RAD) to regularize the encoder.
- Auxiliary self-supervised losses (contrastive or reconstruction objectives).
- Pre-trained visual representations (for example, models trained on large video or image datasets) as frozen or fine-tuned encoders.
- Asymmetric actor-critic: the critic receives privileged state in simulation, and the actor receives only images.

#### Teacher-student distillation

A teacher policy is trained with privileged information (exact object pose, friction, mass) in simulation. A student policy that uses only deployable sensors is then trained to imitate the teacher (DAgger-style), often with a history encoder that infers hidden parameters. This approach was central to successful sim-to-real dexterous in-hand manipulation.

---

### Sim-to-Real Transfer

| Technique | Mechanism | Notes |
| --- | --- | --- |
| Domain randomization | Randomize mass, friction, damping, delays, object shape, camera pose, lighting | Policy becomes robust to a distribution of dynamics |
| Automatic domain randomization | Gradually widen ranges as performance improves | Reduces manual range tuning |
| System identification | Fit simulator parameters to real data | Narrows the gap, requires real measurements |
| Observation and action noise | Inject sensor noise and actuation latency | Matches real hardware characteristics |
| Adaptation modules | Estimate latent dynamics parameters online from history | Used in teacher-student pipelines |
| Real-world fine-tuning | Continue RL on hardware | Needs safety measures and resets |

Contact simulation is the largest remaining source of mismatch. Soft contacts, deformable objects, and fine friction effects are approximated differently by each physics engine, so transfer success depends on the task and the simulator.

---

### Real-World RL Practicalities

**Safety**

- Workspace bounds and velocity/force limits enforced below the policy in the controller.
- Compliant control (impedance or admittance) so unexpected contact does not cause damage.
- Safe exploration by starting from a base controller or demonstrations and constraining action magnitude.
- Emergency stop and force-threshold termination of episodes.

**Resets**

Episodes need the scene returned to a starting state. Options include human resets, scripted reset motions, a bimanual or secondary arm that resets the scene, reversible task design (a policy for the forward task and one for the reverse), and learned reset policies.

**Sample efficiency**

Reported real-robot learning of single skills (such as insertion or cable routing) with off-policy methods plus demonstrations and reward classifiers has taken from tens of minutes to a few hours of robot time in published work. [Unverified] These figures are specific to the cited tasks and hardware and should not be assumed for a new setup.

**Monitoring**

Log success rate, episode length, contact forces, and policy entropy. Detect drift in the end-effector (worn gripper pads, calibration changes), since policies trained on one configuration can degrade as hardware changes.

---

### End-Effector-Specific Considerations

#### Parallel-jaw grippers

- Compact action space (pose delta plus open/close or width).
- Typical RL tasks: pick-and-place, peg insertion, drawer and door opening, pushing.
- Gripper force is often fixed or low-dimensional, so the policy mainly learns approach and timing.

#### Suction and soft grippers

- Action includes vacuum on/off, with seal state as a binary or analog observation.
- Soft gripper dynamics are hard to simulate accurately, which raises the value of real-world data and of finite-element or learned soft-body models.

#### Multi-fingered hands

- High-dimensional action space (for example, 16 joints for a typical four-finger hand), which makes exploration difficult.
- Techniques that help: motor synergies or low-dimensional action embeddings, teacher-student training, massive parallel simulation, and human-video or teleoperation priors for initialization.
- Tasks include in-hand reorientation, tool use, and regrasping.

#### Tactile-equipped end-effectors

- Tactile observations allow policies to react to slip and contact geometry, which is valuable for in-hand manipulation and insertion under visual occlusion.
- Simulated tactile sensors are an active area, and sim-to-real gaps for tactile images are significant. [Inference] Many pipelines therefore train with low-dimensional contact features or real tactile data.

---

### Implementation Example

**Example**

The following Python example trains a PPO agent on a simple Cartesian reaching-and-pushing task using Gymnasium and Stable-Baselines3. It uses a custom environment so that it runs without a physics simulator. Replace the toy dynamics with a MuJoCo, Isaac Lab, or PyBullet environment for realistic work.

```python
import numpy as np
import gymnasium as gym
from gymnasium import spaces
from stable_baselines3 import PPO
from stable_baselines3.common.env_util import make_vec_env
from stable_baselines3.common.evaluation import evaluate_policy


class PlanarPushEnv(gym.Env):
    """Toy 2D task: move an end-effector to push an object onto a goal.
    Observation: [ee_xy, obj_xy, goal_xy, ee_to_obj_vector] (8 values)
    Action: bounded Cartesian delta [dx, dy] in [-1, 1], scaled to max_step
    """

    metadata = {"render_modes": []}

    def __init__(self, max_step=0.05, horizon=100, contact_radius=0.06, seed=None):
        super().__init__()
        self.max_step = max_step
        self.horizon = horizon
        self.contact_radius = contact_radius
        self.action_space = spaces.Box(-1.0, 1.0, shape=(2,), dtype=np.float32)
        self.observation_space = spaces.Box(-np.inf, np.inf, shape=(8,), dtype=np.float32)
        self.rng = np.random.default_rng(seed)

    def _obs(self):
        rel = self.obj - self.ee
        return np.concatenate([self.ee, self.obj, self.goal, rel]).astype(np.float32)

    def reset(self, seed=None, options=None):
        if seed is not None:
            self.rng = np.random.default_rng(seed)
        self.ee = self.rng.uniform(-0.5, 0.5, size=2)
        self.obj = self.rng.uniform(-0.3, 0.3, size=2)
        self.goal = self.rng.uniform(-0.3, 0.3, size=2)
        self.t = 0
        self.prev_dist = np.linalg.norm(self.obj - self.goal)
        return self._obs(), {}

    def step(self, action):
        action = np.clip(action, -1.0, 1.0)
        delta = action * self.max_step
        new_ee = np.clip(self.ee + delta, -1.0, 1.0)

        # Simplified contact: if the end-effector moves into the object, push it
        to_obj = self.obj - new_ee
        dist_eo = np.linalg.norm(to_obj)
        if dist_eo < self.contact_radius:
            push_dir = to_obj / (dist_eo + 1e-8)
            self.obj = np.clip(self.obj + push_dir * (self.contact_radius - dist_eo), -1.0, 1.0)
        self.ee = new_ee

        dist_og = np.linalg.norm(self.obj - self.goal)
        dist_eo = np.linalg.norm(self.obj - self.ee)

        # Dense shaped reward: approach the object, move the object toward the goal
        progress = self.prev_dist - dist_og
        reward = 5.0 * progress - 0.1 * dist_eo - 0.01 * float(np.sum(action ** 2))
        success = dist_og < 0.05
        if success:
            reward += 10.0
        self.prev_dist = dist_og

        self.t += 1
        terminated = bool(success)
        truncated = self.t >= self.horizon
        return self._obs(), float(reward), terminated, truncated, {"is_success": success}


if __name__ == "__main__":
    vec_env = make_vec_env(PlanarPushEnv, n_envs=8, seed=0)

    model = PPO(
        "MlpPolicy",
        vec_env,
        learning_rate=3e-4,
        n_steps=256,
        batch_size=512,
        n_epochs=10,
        gamma=0.99,
        gae_lambda=0.95,
        clip_range=0.2,
        ent_coef=0.0,
        policy_kwargs=dict(net_arch=dict(pi=[128, 128], vf=[128, 128])),
        verbose=1,
        seed=0,
    )
    model.learn(total_timesteps=300_000)

    eval_env = PlanarPushEnv(seed=123)
    mean_r, std_r = evaluate_policy(model, eval_env, n_eval_episodes=50, deterministic=True)
    print(f"mean reward: {mean_r:.2f} +/- {std_r:.2f}")

    # Success rate over fresh episodes
    successes = 0
    n_trials = 100
    for i in range(n_trials):
        obs, _ = eval_env.reset(seed=1000 + i)
        done = False
        while not done:
            action, _ = model.predict(obs, deterministic=True)
            obs, _, terminated, truncated, info = eval_env.step(action)
            done = terminated or truncated
        successes += int(info["is_success"])
    print(f"success rate: {successes / n_trials:.2%}")

    model.save("planar_push_ppo")
```

**Output**

Illustrative console output (actual values depend on the library versions, hardware, and random seed, and this toy task does not reflect real-robot performance):

```text
mean reward: 14.8 +/- 3.1
success rate: 91.00%
```

#### Residual policy wrapper

The following sketch shows how a residual action is composed with a base controller inside an environment wrapper.

```python
class ResidualWrapper(gym.ActionWrapper):
    """Adds a learned, bounded residual to a hand-designed base controller."""

    def __init__(self, env, base_controller, residual_scale=0.3):
        super().__init__(env)
        self.base_controller = base_controller
        self.residual_scale = residual_scale
        self._last_obs = None

    def reset(self, **kwargs):
        obs, info = self.env.reset(**kwargs)
        self._last_obs = obs
        return obs, info

    def step(self, residual_action):
        base_action = self.base_controller(self._last_obs)
        combined = base_action + self.residual_scale * np.clip(residual_action, -1.0, 1.0)
        obs, reward, terminated, truncated, info = self.env.step(np.clip(combined, -1.0, 1.0))
        self._last_obs = obs
        return obs, reward, terminated, truncated, info
```

---

### Evaluation

| Metric | Description |
| --- | --- |
| Success rate | Fraction of episodes that meet the task criterion, reported with confidence intervals |
| Sample efficiency | Environment steps or robot-hours to reach a target success rate |
| Episode length / time to completion | Efficiency of the learned skill |
| Generalization | Success on unseen objects, positions, and lighting |
| Robustness | Success under perturbations (pushes, sensor noise, latency) |
| Contact safety | Peak force, number of limit violations |
| Reproducibility | Variance across random seeds |

**Example**

A success rate measured on 50 real trials with 44 successes is $\hat{p} = 0.88$. A Wilson 95% interval for a binomial proportion gives approximately $[0.76, 0.94]$, which shows that 50 trials leave substantial uncertainty. Reporting the interval, not only the point estimate, avoids overstating results.

RL results vary strongly across random seeds, so report multiple seeds (commonly 5 or more) with aggregate statistics such as the interquartile mean, not the single best run.

---

### Common Failure Modes and Pitfalls

- **Reward hacking:** policies exploit loopholes, so inspect rollouts, not just reward curves.
- **Exploration failure:** sparse rewards in contact-rich tasks leave the policy with no signal. Use demonstrations, curricula, or shaping.
- **Sim-to-real gap:** policies exploiting simulator artifacts (unrealistic contact stability) fail on hardware. Randomize physics and validate on hardware early.
- **Hardware wear and drift:** gripper pads, calibration, and camera position change over time.
- **Unsafe exploration:** random actions on hardware can cause collisions and damage. Use bounded actions, compliant control, and force thresholds.
- **Catastrophic forgetting during fine-tuning:** adapting to a new object or setup may degrade earlier skills. Use replay of earlier data or multi-task training.
- **Brittle visual policies:** small shifts in camera pose or lighting can break image-based policies without augmentation.
- **Hyperparameter sensitivity:** results from published work may not reproduce without matching implementation details. Behavior varies by library version, simulator, and hardware.

---

### Design Checklist

1. Define the task, the success criterion, and the end-effector's role.
2. Choose an action space that balances expressiveness and safety (Cartesian deltas with a compliant low-level controller are a common default).
3. Select observations, adding force/torque or tactile input for contact-rich tasks.
4. Design the reward, starting with a sparse success signal and adding shaping only as needed.
5. Choose the algorithm: PPO with parallel simulation for sim-to-real, SAC with demonstrations for real-robot learning, offline RL when logged data exists.
6. Add priors: demonstrations, residual control, pre-trained representations, curricula.
7. Apply domain randomization and noise models if training in simulation.
8. Implement safety limits and a reset strategy before touching hardware.
9. Evaluate with multiple seeds, unseen conditions, and confidence intervals.
10. Log data and outcomes continuously for retraining and drift detection.

---

**Conclusion**

Reinforcement learning gives manipulation systems a way to acquire contact-rich skills that are difficult to program by hand, by optimizing behavior directly against a task reward. Practical success depends less on the choice of a single algorithm than on the surrounding design: a safe and well-chosen action space, informative sensing, a reward that cannot be trivially exploited, strong priors from demonstrations or classical controllers, and a sound sim-to-real or real-world training strategy. The end-effector determines how hard the problem is, with simple grippers permitting efficient learning and multi-fingered, tactile-equipped hands demanding stronger priors and larger-scale simulation.

**Related Topics**

- Imitation learning and behavior cloning for manipulation
- Offline reinforcement learning from robot datasets
- Dexterous in-hand manipulation with multi-fingered hands
- Domain randomization and system identification
- Impedance and admittance control for learned contact-rich skills
- Tactile sensing integration in learned policies
- Vision-language-action models for manipulation
- Reward learning, inverse RL, and success classifiers
- Safe reinforcement learning and constrained policy optimization
- Hierarchical and skill-based reinforcement learning
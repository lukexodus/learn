## Reward Shaping and Curriculum Design for Robotic Tasks


### Overview

In reinforcement learning (RL) for robotics, the **reward function** is the primary channel through which a designer communicates task intent to the learning agent, and the **curriculum** determines the distribution of tasks or conditions under which the agent trains. Together they decide whether a policy learns quickly, learns the intended behavior, and transfers to hardware.

- **Reward shaping** modifies or augments the reward signal to accelerate learning, guide exploration, and encode preferences (smoothness, energy efficiency, safety) without changing, or with controlled changes to, the optimal behavior.
- **Curriculum design** orders or adapts training tasks, environment difficulty, or reward terms so the agent progresses from easy to hard, avoiding the stall that occurs when an initial random policy never sees informative feedback.

Robotic tasks are especially demanding: they have continuous high-dimensional action spaces, long horizons, contact-rich dynamics, sparse success criteria (e.g., "object is in the bin"), and hard physical constraints (torque limits, joint limits, collisions). In simulation-heavy pipelines (including GPU-parallel training with thousands of simulated robots), reward and curriculum design are usually the dominant engineering effort after the simulator itself is built.

**Key Points**

- Sparse rewards are faithful to task intent but hard to learn from; dense rewards are easy to learn from but easy to exploit.
- Potential-based reward shaping is the principled way to add guidance without altering the optimal policy.
- Most practical robotics rewards are a weighted sum of task terms, regularization terms, and safety/termination terms.
- Curricula can be manual (scheduled), performance-driven (adaptive), or automatically generated (teacher-student, self-play, goal generation).
- Reward design and curriculum design interact: changing one often requires retuning the other.

### Foundations

#### The RL Objective

An agent interacts with an environment modeled as a Markov Decision Process (MDP) $(\mathcal{S}, \mathcal{A}, P, R, \gamma)$. The policy $\pi_\theta$ maximizes the expected discounted return:

$$J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_{t=0}^{T} \gamma^t r_t\right]$$

where $r_t = R(s_t, a_t, s_{t+1})$. Everything the agent learns is a consequence of $R$; the reward function *is* the specification.

#### Sparse vs. Dense Rewards

| Property | Sparse Reward | Dense Reward |
| --- | --- | --- |
| Example | $+1$ only when the peg is fully inserted | Negative distance between peg and hole every step |
| Alignment with intent | High: rewards only true success | Lower: proxy may not reflect success |
| Learning signal | Rare, high variance | Frequent, informative gradients |
| Exploration burden | Very high | Lower |
| Risk | Agent never discovers reward | Reward hacking, local optima |

Robotic practice usually starts from a dense or semi-dense formulation and adds a success bonus to keep the objective anchored to the true goal.

### Reward Design Principles

#### Anatomy of a Robotics Reward

A common decomposition is:

$$r_t = \underbrace{\sum_i w_i \, r^{\text{task}}_i}_{\text{progress toward goal}} + \underbrace{\sum_j w_j \, r^{\text{reg}}_j}_{\text{style / efficiency}} + \underbrace{\sum_k w_k \, r^{\text{safe}}_k}_{\text{constraints}} + \underbrace{r^{\text{term}}}_{\text{success / failure}}$$

| Category | Examples |
| --- | --- |
| Task progress | Velocity tracking, distance to goal, object height, contact with target |
| Regularization | Torque penalty, joint acceleration penalty, action rate penalty, energy cost |
| Safety / constraints | Joint limit violations, self-collision, base tilt, foot slip |
| Termination | Fall penalty, success bonus, time-out handling |

#### Common Kernel Shapes

How a raw error $e$ (distance, velocity error, angle error) is converted into a reward strongly affects gradients:

| Kernel | Formula | Behavior |
| --- | --- | --- |
| Linear penalty | $-\lVert e \rVert$ | Constant gradient; can dominate other terms far from goal |
| Quadratic penalty | $-\lVert e \rVert^2$ | Gentle near goal, steep far away |
| Exponential (Gaussian) kernel | $\exp(-\lVert e \rVert^2 / \sigma^2)$ | Bounded in $[0,1]$; strong gradient near the goal; saturates far away |
| Inverse / hyperbolic | $\dfrac{1}{1 + \lVert e \rVert^2}$ | Bounded, heavier tail than Gaussian |

**Key Points**

- Bounded positive kernels (Gaussian) tend to make reward scales comparable across terms and are common for tracking objectives.
- Unbounded negative penalties can dominate the return and encourage early termination if the agent finds that dying avoids accumulating penalties.
- The kernel width $\sigma$ is a design parameter that sets the "capture range" of the objective and often warrants tuning.

#### The Survival Bias Problem

If per-step rewards are mostly negative and episodes can terminate early, the agent may prefer to fail quickly. If per-step rewards are mostly positive and episodes are long, the agent may prefer to stall and survive. Designers balance this by:

- Making the *net* per-step reward have the intended sign for desired behavior.
- Adding an explicit termination penalty or alive bonus deliberately, not accidentally.
- Correctly bootstrapping on time-outs so that reaching the episode limit is not treated as a true terminal state.

### Reward Shaping Theory

#### Potential-Based Reward Shaping

Ng, Harada, and Russell (1999) showed that adding a shaping term of the following form preserves the set of optimal policies:

$$F(s, a, s') = \gamma \Phi(s') - \Phi(s)$$

The shaped reward is $R'(s,a,s') = R(s,a,s') + F(s,a,s')$, where $\Phi : \mathcal{S} \to \mathbb{R}$ is a **potential function**. Intuitively, the shaping terms telescope along a trajectory, so the total shaped return differs from the original return only by a term depending on the start state (and the terminal state in the finite-horizon case), which does not change which policy is optimal.

**Example: distance-to-goal potential**

$$\Phi(s) = -\lVert p_{\text{ee}}(s) - p_{\text{goal}} \rVert$$

Moving the end effector closer to the goal yields positive shaping reward; moving away yields negative reward, and cycling through states yields zero net shaping.

**Key Points**

- Policy invariance holds under the stated assumptions (in particular, correct handling of terminal states and consistency of $\gamma$); implementation details such as time-outs and truncation can break the guarantee in practice [Inference: practical violations are common in truncated-horizon training].
- Most hand-designed dense rewards in robotics are *not* potential-based, so they can change the optimal policy. This is often accepted deliberately because the shaped reward encodes preferred behavior (e.g., smoothness).

#### Reward Hacking and Specification Gaming

When the reward is a proxy for the true goal, the agent may exploit gaps. Typical robotics manifestations:

| Symptom | Likely Cause | Mitigation |
| --- | --- | --- |
| Robot vibrates or jitters in place | Reward for velocity or contact frequency without smoothness cost | Action-rate and joint-acceleration penalties |
| Robot flips or slides on its back | Base-height reward without orientation constraint | Orientation penalty, termination on tilt |
| Gripper pushes object into a corner instead of grasping | Reward on object position only | Add grasp/contact-based success criteria |
| Locomotion exploits simulator contact artifacts | Unrealistic contact solver behavior | Domain randomization, foot clearance terms, hardware validation |
| Agent stalls next to the goal | Per-step positive reward for proximity | Success bonus with termination, progress-based reward |

### Reward Terms for Common Robotic Task Families

#### Legged Locomotion (Velocity Tracking)

Given a commanded planar velocity $(v^{\text{cmd}}_x, v^{\text{cmd}}_y)$ and yaw rate $\omega^{\text{cmd}}$:

$$r_{\text{lin}} = \exp\left(-\frac{\lVert v_{xy}^{\text{cmd}} - v_{xy} \rVert^2}{\sigma_v^2}\right), \qquad r_{\text{ang}} = \exp\left(-\frac{(\omega^{\text{cmd}} - \omega_z)^2}{\sigma_\omega^2}\right)$$

Common regularizers:

| Term | Typical Form | Purpose |
| --- | --- | --- |
| Vertical velocity | $-v_z^2$ | Discourage bouncing |
| Roll/pitch rate | $-\lVert \omega_{xy} \rVert^2$ | Keep base stable |
| Torque | $-\lVert \tau \rVert^2$ | Energy efficiency, hardware safety |
| Joint acceleration | $-\lVert \ddot{q} \rVert^2$ | Smooth motion |
| Action rate | $-\lVert a_t - a_{t-1} \rVert^2$ | Smooth commands, reduced jitter |
| Foot air time | Bonus for swing duration near a target | Encourage natural gait |
| Joint-limit proximity | Penalty near limits | Protect hardware |
| Collision | Penalty for body contact | Avoid falls, damage |

#### Manipulation (Reach, Grasp, Lift, Place)

A staged, dense reward for pick-and-place often combines terms whose activation is gated by task progress:

$$r = w_1 \cdot r_{\text{reach}} + w_2 \cdot \mathbb{1}[\text{grasped}] \cdot r_{\text{lift}} + w_3 \cdot \mathbb{1}[\text{grasped}] \cdot r_{\text{place}} + w_4 \cdot \mathbb{1}[\text{success}]$$

where $r_{\text{reach}} = 1 - \tanh(\alpha \lVert p_{\text{ee}} - p_{\text{obj}} \rVert)$ is a common bounded reach term.

**Key Points**

- Gating later-stage rewards on earlier-stage success indicators (grasp before lift reward) prevents the agent from collecting lift reward by flinging the object.
- Discontinuous indicators create reward cliffs; smoothing them (e.g., with a sigmoid of a contact force or gripper closure) can give better gradients.

#### Navigation and Mobile Manipulation

Typical terms include progress toward waypoints (potential-based on geodesic distance), collision penalties, heading alignment, and a goal-reached bonus. Using geodesic distance instead of Euclidean distance avoids local optima caused by walls and obstacles.

### Worked Example: Composable Reward Manager

The following pattern (common in GPU-parallel RL codebases) computes each reward term as a batched tensor function and combines them with configurable weights. Each term returns a tensor of shape `[num_envs]`.

```python
import torch

class RewardManager:
    def __init__(self, terms: dict, device: str = "cuda:0"):
        # terms: name -> (function, weight)
        self.terms = terms
        self.device = device
        self.episode_sums = {k: None for k in terms}

    def compute(self, env) -> torch.Tensor:
        total = torch.zeros(env.num_envs, device=self.device)
        for name, (fn, weight) in self.terms.items():
            value = fn(env) * weight
            total += value
            if self.episode_sums[name] is None:
                self.episode_sums[name] = torch.zeros_like(value)
            self.episode_sums[name] += value  # for logging per-term contribution
        return total


# --- Individual reward terms (all operate on GPU tensors) ---

def track_lin_vel(env, sigma: float = 0.25):
    err = torch.sum((env.cmd_vel_xy - env.base_vel_xy) ** 2, dim=-1)
    return torch.exp(-err / sigma)

def track_ang_vel(env, sigma: float = 0.25):
    err = (env.cmd_yaw_rate - env.base_yaw_rate) ** 2
    return torch.exp(-err / sigma)

def penalize_torque(env):
    return torch.sum(env.torques ** 2, dim=-1)

def penalize_action_rate(env):
    return torch.sum((env.actions - env.last_actions) ** 2, dim=-1)

def penalize_lin_vel_z(env):
    return env.base_vel_z ** 2

def penalize_termination(env):
    return env.reset_buf.float() * (~env.time_out_buf).float()


reward_manager = RewardManager(
    terms={
        "track_lin_vel":      (track_lin_vel,        1.0),
        "track_ang_vel":      (track_ang_vel,        0.5),
        "torque":             (penalize_torque,     -1e-5),
        "action_rate":        (penalize_action_rate, -0.01),
        "lin_vel_z":          (penalize_lin_vel_z,  -2.0),
        "termination":        (penalize_termination, -200.0),
    }
)
```

**Key Points**

- Logging each weighted term separately (`episode_sums`) is essential: it reveals which terms dominate, which are inactive, and which conflict.
- Weights span several orders of magnitude because raw term magnitudes differ (e.g., squared torques are large numerically). Weight tuning is largely about balancing *contributions*, not raw weights.
- Termination penalty applies only to true failures, not time-outs.

### Reward Scaling and Normalization

Policy-gradient methods such as Proximal Policy Optimization (PPO) are sensitive to reward scale via the advantage estimates. Common practices:

| Technique | Description |
| --- | --- |
| Advantage normalization | Normalize advantages per mini-batch to zero mean and unit variance |
| Reward normalization | Divide rewards by a running estimate of return standard deviation |
| Value normalization | Normalize value targets to stabilize critic learning |
| Per-step scaling by control period | Multiply rewards by the control timestep $\Delta t$ so return scale is invariant to control frequency |
| Clipping | Clip extreme rewards to limit outlier influence |

Scaling by $\Delta t$ makes the undiscounted return approximate a time integral of reward rate, so changing the control frequency does not silently rescale the objective.

### Curriculum Design

#### Motivation

An untrained policy acts near-randomly. On a hard task (e.g., climbing stairs, in-hand reorientation), the probability of random success is negligible, so the learning signal is uninformative. A curriculum presents tasks whose difficulty matches the agent's current ability, keeping the agent in the **zone of proximal development**: tasks that are neither trivial nor impossible.

#### Curriculum Dimensions

| Dimension | What Changes | Example |
| --- | --- | --- |
| Task difficulty | Goal distance, obstacle density, terrain roughness | Stairs height grows as the robot succeeds |
| Environment dynamics | Friction, payload, disturbances | Increasing external push magnitude |
| Reward composition | Weights or presence of terms | Enable smoothness penalties only after basic gait emerges |
| Initial state distribution | Where episodes start | Reverse curriculum: start near the goal |
| Task specification | Command range, goal set | Widen commanded velocity range over training |
| Constraints | Torque/joint limits, tolerances | Tighten success tolerance over time |
| Observation availability | Sensor noise, privileged info | Anneal privileged information or noise |

#### Types of Curricula

```mermaid
flowchart TD
    C["Curriculum Strategies"] --> M["Manual / Scheduled"]
    C --> A["Performance-Driven (Adaptive)"]
    C --> G["Automatic Generation"]
    M --> M1["Fixed stages"]
    M --> M2["Linear / exponential ramps"]
    A --> A1["Threshold promotion / demotion"]
    A --> A2["Success-rate targeting"]
    G --> G1["Reverse curriculum"]
    G --> G2["Teacher-student / ALP-GMM"]
    G --> G3["Goal generation (GoalGAN)"]
    G --> G4["Self-play / adversarial"]
    G --> G5["Automatic domain randomization"]
```

##### 1. Manual / Scheduled Curricula

The designer defines stages or a ramp as a function of training iteration:

$$d(k) = d_{\min} + (d_{\max} - d_{\min}) \cdot \min\left(1, \frac{k}{K_{\text{ramp}}}\right)$$

where $d$ is a difficulty parameter, $k$ is the iteration, and $K_{\text{ramp}}$ is the ramp length. Simple and predictable, but it can outpace or lag behind actual agent competence.

##### 2. Performance-Driven (Adaptive) Curricula

Difficulty is adjusted from measured performance. A common pattern in legged locomotion assigns each parallel environment a difficulty level and updates it at reset:

- **Promote** the environment to a harder level if the robot performed well (e.g., traveled beyond a distance threshold).
- **Demote** if it performed poorly (e.g., traveled less than a fraction of the required distance).
- **Hold** otherwise.

```python
import torch

def update_terrain_levels(env, env_ids, up_dist: float, down_frac: float):
    """Adaptive terrain curriculum applied to environments being reset."""
    dist = torch.norm(env.base_pos[env_ids, :2] - env.start_pos[env_ids, :2], dim=-1)
    required = torch.norm(env.cmd_vel_xy[env_ids], dim=-1) * env.max_episode_length_s

    move_up = dist > up_dist
    move_down = (dist < required * down_frac) & ~move_up

    env.terrain_level[env_ids] += move_up.long() - move_down.long()

    # Environments that solve the hardest level are resampled to a random level
    solved = env.terrain_level[env_ids] >= env.max_terrain_level
    env.terrain_level[env_ids[solved]] = torch.randint(
        0, env.max_terrain_level, (int(solved.sum()),), device=env.device
    )
    env.terrain_level[env_ids] = torch.clamp(env.terrain_level[env_ids], min=0)
```

**Key Points**

- Because each parallel environment holds its own level, the training batch contains a spread of difficulties, which stabilizes gradients compared with a global difficulty switch.
- Sending solved environments back to random levels prevents catastrophic forgetting of easier terrain.

##### 3. Reverse Curriculum

Begin episodes near the goal (or at a state from which success is easy), then progressively move the start distribution away. Florensa et al. (2017) introduced this for tasks like key insertion and door opening. It converts a sparse-reward problem into one where the initial policy sees reward, then expands the frontier of solvable states.

##### 4. Automatic Curriculum Generation

| Method | Idea |
| --- | --- |
| Teacher-student / learning progress | A teacher selects tasks maximizing the student's learning progress (e.g., ALP-GMM samples task parameters where recent competence is changing fastest) |
| GoalGAN | A generator proposes goals of intermediate difficulty (success probability neither near 0 nor 1) |
| Self-play / asymmetric self-play | Two agents create increasingly difficult tasks for each other |
| Automatic Domain Randomization (ADR) | Randomization ranges expand automatically when the policy meets a performance threshold; used for large-scale dexterous manipulation |
| Prioritized level replay | Levels with high value-loss or regret are replayed more frequently |

A generic criterion for selecting tasks of appropriate difficulty targets an intermediate success probability $p(\text{success} \mid g)$:

$$\mathcal{G}_{\text{good}} = \{ g : p_{\min} \le p(\text{success} \mid g) \le p_{\max} \}$$

with typical bounds like $p_{\min} = 0.1$, $p_{\max} = 0.9$ [Inference: exact bounds vary by method and task].

#### Reward Curriculum

Instead of (or in addition to) changing the environment, the reward itself can evolve:

- **Term activation schedules**: enable penalties for torque, jerk, or foot slip only after the agent achieves basic task competence, because strong early regularization can trap the policy in a "do nothing" local optimum.
- **Weight annealing**: ramp a penalty weight from near zero to its final value.
- **Tolerance tightening**: shrink success tolerance (e.g., insertion clearance) as the policy improves.

```python
def scheduled_weight(iteration: int, start: int, end: int, w_final: float) -> float:
    """Linearly ramp a reward weight between two training iterations."""
    if iteration <= start:
        return 0.0
    if iteration >= end:
        return w_final
    return w_final * (iteration - start) / (end - start)
```

### Curriculum Workflow

```mermaid
flowchart LR
    A["Define task &<br/>success criterion"] --> B["Design dense reward<br/>with logged terms"]
    B --> C["Train on easy<br/>configuration"]
    C --> D{"Success rate<br/>above threshold?"}
    D -- "No" --> E["Debug reward /<br/>lower difficulty"]
    E --> C
    D -- "Yes" --> F["Increase difficulty<br/>or widen randomization"]
    F --> G{"Final target<br/>distribution reached?"}
    G -- "No" --> C
    G -- "Yes" --> H["Add regularization,<br/>tighten tolerances"]
    H --> I["Sim-to-real validation"]
```

### Interaction Between Reward and Curriculum

| Interaction | Explanation | Practical Response |
| --- | --- | --- |
| Difficulty changes reward statistics | Harder terrain lowers mean reward even when the policy improves | Track success/progress metrics, not raw return, when judging curriculum progress |
| Penalty weights vs. exploration | Strong early penalties suppress exploration | Delay or ramp regularizers |
| Curriculum masks reward flaws | Easy stages may hide exploitable reward terms that appear at full difficulty | Test reward terms at the target difficulty before finalizing |
| Non-stationarity | A moving task distribution makes the value function target drift | Use adequate value-network capacity and normalization; change difficulty gradually |
| Domain randomization ranges | Wide ranges early can make learning unstable | Treat randomization ranges as a curriculum dimension |

### Alternatives and Complements to Hand-Designed Rewards

| Approach | Description | Trade-off |
| --- | --- | --- |
| Imitation / motion priors (e.g., adversarial motion priors) | A discriminator rewards behavior resembling reference motion data | Natural style; requires reference data and adds training complexity |
| Inverse RL | Infer a reward from expert demonstrations | Ill-posed; computationally heavier |
| Learning from preferences (RLHF-style) | Learn reward from human comparisons of trajectories | Reduces manual design; requires human feedback |
| LLM-generated reward code (e.g., Eureka-style) | An LLM writes reward functions that are iteratively refined using training feedback | Automates search; results depend on model quality and evaluation loops [Inference: reliability varies across tasks] |
| Constrained RL | Treat safety terms as constraints (e.g., via Lagrangian methods) instead of weighted penalties | Removes some weight tuning; adds constraint-multiplier dynamics |
| Hierarchical / skill-based RL | Learn reusable skills, then compose | Reduces horizon length; requires skill design |
| Teacher-student distillation | Train a privileged teacher, then distill into a deployable student | Decouples reward design from sensing limits |

A constrained formulation replaces a penalty with a cost budget:

$$\max_\theta J_R(\theta) \quad \text{s.t.} \quad J_C(\theta) \le d$$

where $J_C$ is the expected discounted cost (e.g., joint-limit violations) and $d$ is a threshold.

### Debugging Methodology

**Key Points**

1. **Start with a trivial version** of the task and confirm the policy can solve it before adding terms.
2. **Log every reward term** per episode and inspect their relative magnitudes.
3. **Visualize behavior**, not just curves: record rollouts and check for exploits.
4. **Ablate terms** one at a time to identify which ones drive undesired behavior.
5. **Check termination logic**: verify time-outs are bootstrapped and failures are penalized as intended.
6. **Test the reward with scripted or random policies** to sanity-check its range and sign.
7. **Evaluate on the true success metric**, independent of the shaped reward.
8. **Sweep weights on a log scale**, since sensitivity is typically multiplicative.

| Observed Behavior | Investigate |
| --- | --- |
| Return rises but success rate does not | Reward misaligned with success (reward hacking) |
| Policy stands still | Penalties outweigh task reward, or survival bias |
| Policy falls immediately | Termination penalty too weak or per-step reward net negative |
| Learning plateaus at low difficulty | Curriculum promotion threshold too strict or task jump too large |
| Performance collapses after curriculum step | Difficulty increment too large; add gradual ramp or replay of easier levels |
| High variance between seeds | Reward too sensitive; check scaling and kernel widths |

### Sim-to-Real Considerations

- **Smoothness and torque penalties** are often the difference between a policy that works in simulation and one that is safe on hardware, because they bias solutions toward achievable, low-jerk commands.
- **Latency and noise models** in the curriculum (introduced gradually) prevent policies from depending on unrealistically perfect state feedback.
- **Reward terms relying on privileged state** (e.g., exact contact forces, ground-truth terrain height) are permissible in training, but the deployed policy must not depend on inputs unavailable on the robot; asymmetric actor-critic or teacher-student distillation handles this.
- **Behavior may vary** across simulators, contact models, and hardware; reward weights tuned for one simulator may not transfer, and real-world validation remains necessary.

### Illustration: Reward Term Contributions Over Training

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" role="img" aria-label="Reward term contributions over training">
<title>Reward Term Contributions and Curriculum Stages (svg_diagram)</title>
<rect x="10" y="10" width="620" height="300" rx="10" fill="#f8fafc" stroke="#334155" stroke-width="2" />
<text x="320" y="36" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Reward Term Contributions and Curriculum Stages (svg_diagram)</text>
<line x1="60" y1="260" x2="600" y2="260" stroke="#475569" stroke-width="2" />
<line x1="60" y1="60" x2="60" y2="260" stroke="#475569" stroke-width="2" />
<text x="330" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#334155">Training iteration</text>
<text x="22" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#334155" transform="rotate(-90 22 160)">Term weight / difficulty</text>
<rect x="60" y="60" width="180" height="200" fill="#dbeafe" opacity="0.6" />
<rect x="240" y="60" width="180" height="200" fill="#fde68a" opacity="0.6" />
<rect x="420" y="60" width="180" height="200" fill="#bbf7d0" opacity="0.6" />
<text x="150" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Stage 1: learn task</text>
<text x="330" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Stage 2: harder + smooth</text>
<text x="510" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Stage 3: full target</text>
<polyline points="60,230 240,200 420,150 600,100" fill="none" stroke="#b91c1c" stroke-width="3" />
<text x="604" y="98" font-family="sans-serif" font-size="11" fill="#b91c1c">Difficulty</text>
<polyline points="60,245 240,240 330,200 420,140 600,120" fill="none" stroke="#7c3aed" stroke-width="3" />
<text x="604" y="122" font-family="sans-serif" font-size="11" fill="#7c3aed">Regularizers</text>
<polyline points="60,90 240,95 420,100 600,105" fill="none" stroke="#15803d" stroke-width="3" />
<text x="604" y="108" font-family="sans-serif" font-size="11" fill="#15803d">Task reward</text>
</svg>

### Practical Checklist

| Step | Action |
| --- | --- |
| 1 | Write the true success criterion before writing any shaped reward |
| 2 | Build a dense reward from bounded task terms plus small regularizers |
| 3 | Gate later-stage terms on earlier-stage success indicators |
| 4 | Handle terminations and time-outs explicitly |
| 5 | Log and plot each weighted term |
| 6 | Introduce a curriculum along the dimension that most limits initial learning |
| 7 | Use adaptive promotion/demotion where per-environment difficulty is available |
| 8 | Delay strong regularizers until basic competence appears |
| 9 | Evaluate on the unshaped success metric at target difficulty |
| 10 | Validate on hardware or a higher-fidelity simulator before trusting results |

### Conclusion

Reward shaping and curriculum design are complementary levers on the same problem: making a hard, sparse-feedback robotic task learnable while ensuring the learned behavior matches the designer's intent and remains deployable on physical hardware. Potential-based shaping offers a theoretically safe way to add guidance, while practical robotics rewards usually accept controlled deviations to encode style and safety. Curricula supply the graded difficulty that random initial policies need, and adaptive or automatic methods scale this to large parallel training runs. Robust practice depends on per-term logging, careful termination handling, gradual difficulty changes, evaluation against the true success metric, and continuous checking for reward exploitation.

### Related Topics

- Potential-based shaping and policy invariance proofs
- Constrained RL and safe exploration (Lagrangian, CPO)
- Automatic Domain Randomization (ADR) and domain randomization ranges
- Adversarial motion priors and imitation-based reward design
- Teacher-student distillation and privileged learning
- LLM-assisted reward synthesis (Eureka-style workflows)
- Reverse curriculum generation and goal-conditioned RL
- Hindsight Experience Replay for sparse-reward manipulation
- Terrain generation and difficulty scheduling for legged locomotion
- Sim-to-real validation and actuator modeling
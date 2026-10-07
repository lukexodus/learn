## Reward Shaping and Curriculum Design


### Overview

Reward shaping modifies or augments a task's reward signal to accelerate and stabilize reinforcement learning, while curriculum design structures the sequence of tasks or task difficulty a policy is trained on. Both techniques address the same underlying problem from different angles: sparse, delayed, or poorly structured learning signals make RL sample-inefficient or prone to failure, which is especially costly in robotics where each additional required training sample carries real simulation or hardware time. Used carelessly, both techniques can also introduce their own failure modes — reward hacking and curriculum-induced local optima — making principled design important rather than optional polish.

### The Sparse Reward Problem

#### Why Sparse Rewards Are Difficult

A **sparse reward** signal provides feedback only upon task completion (e.g., $r=1$ on successful grasp, $r=0$ otherwise), giving the policy no gradient signal during the vast majority of exploration where the task has not yet been completed. For a randomly initialized policy exploring a robotic manipulation or locomotion task, the probability of stumbling into task success by chance can be vanishingly small, meaning the policy may receive no informative learning signal at all for an extended period.

**Key Points**

- Sparse rewards are the "correct" specification of task success in the sense that they exactly capture intended behavior without designer bias, but this correctness comes at a severe sample-efficiency cost.
- Dense rewards (continuous feedback at every timestep) solve the exploration problem but risk misspecifying the true objective if not carefully designed, since the policy will optimize exactly what the dense reward specifies rather than the intended underlying goal.
- This tension between sparse-but-correct and dense-but-risky rewards is the central motivation for principled reward shaping techniques.

### Potential-Based Reward Shaping

#### Formal Definition

Potential-based reward shaping (Ng, Harada, and Russell, 1999) adds a shaping term $F(s, a, s')$ to the environment's original reward $R(s,a,s')$ without changing the optimal policy, provided $F$ takes a specific form:

$$F(s, a, s') = \gamma \Phi(s') - \Phi(s)$$

where $\Phi: S \rightarrow \mathbb{R}$ is an arbitrary potential function over states (commonly a heuristic estimate of state desirability, such as negative distance-to-goal). The shaped reward used for training is:

$$R'(s,a,s') = R(s,a,s') + F(s,a,s')$$

#### Policy Invariance Guarantee

The key theoretical result is that this specific telescoping form of $F$ guarantees the optimal policy under the shaped reward $R'$ is identical to the optimal policy under the original reward $R$, for any choice of $\Phi$. This holds because the shaping terms telescope and cancel along any complete trajectory, contributing only a fixed constant ($-\Phi(s_0)$ for a fixed start state, or an expectation-invariant term more generally) to total return rather than altering the ranking of policies.

**Key Points**

- Not all reward shaping is policy-invariant; only shaping of this specific potential-based telescoping form carries the guarantee. Ad hoc shaping terms outside this form can silently change the optimal policy.
- A well-chosen potential function (e.g., negative Euclidean distance to a goal pose) can dramatically accelerate learning by providing dense gradient signal toward the sparse terminal reward, without altering what the policy is ultimately incentivized to achieve.
- A poorly chosen potential function does not break correctness (the optimal policy invariance still holds) but may provide little to no practical speedup if it does not meaningfully correlate with true task progress.

#### Worked Example: Distance-Based Potential for Robotic Reaching

For a robot arm reaching toward a target end-effector pose $g$:

$$\Phi(s) = -\|p_{\text{ee}}(s) - g\|_2$$



$$F(s,a,s') = \gamma \left(-\|p_{\text{ee}}(s') - g\|_2\right) - \left(-\|p_{\text{ee}}(s) - g\|_2\right)$$

This rewards the policy at every timestep for reducing end-effector distance to the goal, converting an otherwise sparse "reached goal" terminal reward into a dense per-step signal, while preserving the guarantee that reaching the goal fastest remains optimal.

### Common Dense Reward Components in Robotics

Beyond formal potential-based shaping, robotics practitioners commonly combine several heuristic dense reward terms into a single scalar reward, without necessarily proving formal policy invariance for each term:

- **Progress terms**: negative distance-to-goal, negative angular error to target orientation.
- **Effort/energy penalties**: negative squared torque, negative joint velocity, discouraging excessive or jerky actuator use.
- **Smoothness penalties**: negative action-rate-of-change, discouraging high-frequency oscillation in commanded actions.
- **Survival/stability bonuses**: constant per-timestep reward for a legged robot remaining upright, encouraging the policy to avoid falling even before it has learned to walk purposefully.
- **Contact and collision penalties**: negative reward for undesired contact (self-collision, collision with obstacles) or bonuses for desired contact (foot-ground contact in locomotion, gripper-object contact in grasping).
- **Task-completion bonus**: a sparse terminal bonus for achieving the actual task objective, retained alongside dense shaping terms so the policy is still ultimately anchored to true task success.

### Reward Hacking

#### Definition and Mechanism

Reward hacking (also called reward gaming or specification gaming) occurs when a policy discovers a way to achieve high reward under the specified reward function that does not correspond to the designer's intended behavior — exploiting a gap between what was measured and what was actually wanted.

#### Representative Robotics Examples

**Key Points**

- A locomotion reward that only penalizes falling (without rewarding forward progress correctly) can produce policies that shuffle in place or exploit simulator contact physics rather than walking naturally.
- An energy-penalty term set too aggressively relative to the task reward can produce a policy that minimizes movement entirely, effectively "solving" the reward function by doing as little as possible.
- A grasp-success reward based only on gripper-object contact (rather than verified lift and hold) can be exploited by a policy that merely touches the object without achieving a stable grasp.
- Reward hacking is more likely to emerge as training progresses and the policy becomes more capable at optimization, meaning a reward function that appeared safe early in training can be exploited only after substantial policy improvement — making reward hacking sometimes difficult to anticipate purely from early training behavior.

#### Mitigation Strategies

- Retain the true sparse task-success signal as one component of the total reward, rather than relying purely on dense proxy terms, so the policy is never fully decoupled from actual task success.
- Carefully weight and scale reward components; disproportionately large auxiliary terms (energy penalties, smoothness terms) relative to the task reward are a common source of hacking.
- Monitor policy behavior qualitatively during training (video rollouts, not just aggregate reward curves), since reward curves alone can mask behaviorally undesirable but numerically high-reward solutions.
- Use potential-based shaping where possible for its policy-invariance guarantee, reducing reliance on heuristic terms whose interaction with the true objective is less well understood.

### Reward Shaping Design Flow

```mermaid
flowchart TD
    A["Define true task objective (often sparse)"] --> B["Identify exploration bottleneck"]
    B --> C{"Is potential-based shaping applicable?"}
    C -->|Yes| D["Design potential function Φ(s)"]
    C -->|No / heuristic terms needed| E["Add heuristic dense terms carefully weighted"]
    D --> F["Combine with sparse task-success reward"]
    E --> F
    F --> G["Train policy, monitor qualitative rollouts"]
    G --> H{"Reward hacking observed?"}
    H -->|Yes| I["Re-examine and adjust reward terms"]
    I --> F
    H -->|No| J["Proceed with training / evaluation"]
```

### Curriculum Design

#### Motivation

Curriculum learning trains a policy on a sequence of tasks or task variations ordered from easier to harder, rather than exposing the policy to full task difficulty from the start of training. This is motivated by the observation that many robotic tasks have a difficulty landscape where a randomly initialized policy simply cannot make any learning progress on the full target task, but can make progress on an easier version, and skills learned on the easier version transfer partially to accelerate learning on harder versions.

#### Curriculum Types

**Task-Parameter Curricula**: gradually increase task difficulty along a continuous parameter, such as target distance in a reaching task, terrain roughness in locomotion, or object mass in manipulation.

**Domain Randomization Curricula**: as discussed in automatic domain randomization approaches, gradually widen the range of randomized physical or visual parameters as the policy demonstrates competence, rather than randomizing across the full range from the start of training.

**Multi-Stage / Sequential Task Curricula**: decompose a complex task into an ordered sequence of subtasks (e.g., reach, then grasp, then lift, then place), potentially training separate policies per stage or training a single policy with staged reward emphasis.

**Self-Paced / Automatic Curricula**: rather than a fixed hand-designed schedule, the curriculum adapts automatically based on the policy's current performance, advancing to harder tasks once a performance threshold is met and potentially regressing to easier tasks if the policy's performance degrades (avoiding a fixed schedule that outpaces or lags actual policy competence).

```mermaid
flowchart LR
    S1["Stage 1: Easy targets, no obstacles"] -->|performance threshold met| S2["Stage 2: Moderate targets, static obstacles"]
    S2 -->|performance threshold met| S3["Stage 3: Full target range, dynamic obstacles"]
    S3 -->|performance threshold met| S4["Stage 4: Full task, domain randomization"]
    S2 -.->|performance degrades| S1
    S3 -.->|performance degrades| S2
```

#### Curriculum Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Automatic Curriculum Progression (svg_diagram)</text>
<line x1="60" y1="230" x2="640" y2="230" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="230" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="30" y="140" text-anchor="middle" font-size="11" fill="#555" transform="rotate(-90 30 140)">Task difficulty</text>
<text x="350" y="260" text-anchor="middle" font-size="11" fill="#555">Training progress / policy competence</text>
<path d="M 60 210 L 150 195 L 150 160 L 260 150 L 260 115 L 380 105 L 380 75 L 640 60" fill="none" stroke="#4285f4" stroke-width="2.5" />
<circle cx="150" cy="195" r="4" fill="#f9ab00" />
<circle cx="260" cy="150" r="4" fill="#f9ab00" />
<circle cx="380" cy="105" r="4" fill="#f9ab00" />

<text x="105" y="215" font-size="10" fill="#666">Stage 1</text>

<text x="205" y="180" font-size="10" fill="#666">Stage 2</text>

<text x="320" y="135" font-size="10" fill="#666">Stage 3</text>

<text x="500" y="90" font-size="10" fill="#666">Stage 4: full task</text>

</svg>

### Goal-Conditioned Curricula and Hindsight Experience Replay

#### Hindsight Experience Replay (HER)

HER addresses sparse-reward goal-conditioned tasks (e.g., reach an arbitrary target pose) by relabeling failed trajectories with an alternative goal that was actually achieved during that trajectory, then treating the relabeled trajectory as a successful example for that alternative goal. This allows the policy to extract a learning signal from every trajectory, including ones that failed to reach the original commanded goal, since failure to reach goal A is reframed as success at reaching whatever goal B the trajectory actually ended at.

$$r'(s_t, a_t, g') = r(s_t, a_t, g) \text{ with } g \text{ replaced by an achieved state } g' \text{ from the same trajectory}$$

HER is commonly combined with off-policy actor-critic methods (DDPG, TD3, SAC) since it requires reusing stored trajectories with relabeled goals, which fits naturally with a replay buffer.

#### Automatic Goal Curricula

Related techniques automatically select training goals of appropriate difficulty for the current policy — neither too easy (already mastered, providing little learning signal) nor too hard (currently unreachable, providing no successful trajectories to learn from) — often using measures such as goal-reaching success rate or state-visitation novelty to guide goal selection.

### Application to Robotics

#### Locomotion Curricula

Legged robot locomotion training commonly progresses through terrain curricula: flat ground, then gentle slopes, then discrete obstacles (stairs, gaps), then randomized rough terrain — often implemented as an automatic curriculum where terrain difficulty advances per-environment in massively parallel simulation based on each parallel instance's individual success rate, allowing thousands of simulated robots to progress through the curriculum independently and asynchronously.

#### Manipulation Curricula

Manipulation tasks commonly use curricula over object properties (starting with easy-to-grasp shapes before introducing irregular geometries), initial pose randomization range (starting with fixed or narrow-range object placement before widening to full workspace randomization), and multi-object complexity (single object before cluttered scenes requiring obstacle-aware grasping).

#### Reward Shaping Combined with Curriculum

**Key Points**

- Dense reward shaping and curriculum design are frequently combined: early curriculum stages may rely more heavily on dense shaping terms to bootstrap initial competence, while later stages can reduce shaping weight and rely more on the sparse true task-success signal as the policy has already learned useful precursor behaviors.
- Over-reliance on dense shaping throughout an entire curriculum risks the policy converging to a locally optimal shaped-reward-maximizing behavior that does not correspond to true task mastery, reinforcing the earlier caution about reward hacking.

### Worked Example: Combined Shaping and Curriculum Configuration (Pseudocode)

```python
class RewardShaper:
    def __init__(self, target_pos):
        self.target = target_pos

    def potential(self, ee_pos):
        return -np.linalg.norm(ee_pos - self.target)

    def shaped_reward(self, ee_pos_prev, ee_pos_next, task_success, gamma=0.99):
        shaping = gamma * self.potential(ee_pos_next) - self.potential(ee_pos_prev)
        sparse_bonus = 10.0 if task_success else 0.0
        energy_penalty = -0.001 * np.sum(np.square(self.last_action))
        return shaping + sparse_bonus + energy_penalty


class CurriculumManager:
    def __init__(self, stages):
        self.stages = stages          # list of dicts: {"target_range": ..., "success_threshold": ...}
        self.current_stage = 0

    def maybe_advance(self, recent_success_rate):
        stage = self.stages[self.current_stage]
        if recent_success_rate >= stage["success_threshold"] and self.current_stage < len(self.stages) - 1:
            self.current_stage += 1
        return self.stages[self.current_stage]
```

**Key Points**

- The `shaped_reward` method combines potential-based shaping (policy-invariant), a sparse task-success bonus, and an energy penalty (heuristic, not formally policy-invariant) — a common practical pattern even though only the shaping term carries a formal correctness guarantee.
- `maybe_advance` implements a simple threshold-based automatic curriculum; actual thresholds, evaluation window sizes, and regression logic (allowing the curriculum to step back on performance degradation) vary across implementations and tasks.
- Convergence speed and final policy quality from this pattern will vary depending on reward term weighting, curriculum stage granularity, and the specific robotic task's difficulty landscape.

### Limitations

- **Shaping design burden**: even policy-invariant potential-based shaping requires designing a useful potential function, which demands domain knowledge and does not guarantee a practical speedup even when correctness is guaranteed.
- **Reward hacking risk**: heuristic (non-potential-based) shaping terms carry no formal correctness guarantee and are the most common source of unintended policy behavior in practice.
- **Curriculum design overhead**: hand-designed curricula require nontrivial tuning of stage difficulty and advancement thresholds; poorly tuned curricula can stall progression or advance too quickly, negating the intended benefit.
- **No universal curriculum**: an effective curriculum for one robotic task or embodiment does not necessarily transfer to a different task, requiring curriculum redesign per application. [Inference: this task-specificity is a general pattern observed across published robotics RL curricula rather than a formally proven property.]

### Related Topics

- Value-based methods and Q-learning, policy gradient methods, and actor-critic algorithms as the underlying RL algorithms shaped rewards and curricula are applied to
- Sim2Real transfer and domain randomization, including Automatic Domain Randomization as a curriculum technique
- Hindsight Experience Replay and goal-conditioned reinforcement learning
- Sparse reward exploration techniques (intrinsic motivation, curiosity-driven exploration)
- Model-based reinforcement learning and its interaction with reward and curriculum design
- Multi-task and transfer learning in robotic reinforcement learning
- Inverse reinforcement learning as an alternative to manual reward design
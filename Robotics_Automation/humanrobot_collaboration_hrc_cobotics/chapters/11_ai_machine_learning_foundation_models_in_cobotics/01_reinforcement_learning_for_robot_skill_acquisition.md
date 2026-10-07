## Reinforcement Learning for Robot Skill Acquisition


### Definition and Scope

Reinforcement learning (RL) for robot skill acquisition is the paradigm in which a cobot learns a control policy — a mapping from observed state to action — through trial-and-error interaction with an environment, guided by a scalar reward signal, rather than through explicit programming or direct human demonstration alone. Within the broader skill-acquisition landscape, RL is distinguished from imitation learning (which learns directly from demonstrated trajectories) by its reliance on exploration and reward optimization, though the two are frequently combined in practice. In HRC specifically, RL introduces distinctive constraints absent from purely simulated or fully autonomous robotics: exploration must respect the physical safety limits governing shared workspaces (per ISO/TS 15066-class force/pressure constraints), and the reward signal may need to account for human comfort, predictability, and trust dynamics, not just task completion efficiency.

### Key Points

- **RL learns policies through interaction, not supervision**: an agent takes actions, observes resulting state transitions and rewards, and updates its policy to maximize cumulative expected reward, without requiring labeled input-output pairs as in supervised learning.
- **Sample efficiency is a central practical constraint on physical hardware**: RL algorithms that require millions of environment interactions to converge are frequently impractical to train directly on physical robots due to time, wear, and safety exposure, motivating simulation-based training and sim-to-real transfer.
- **Safety-constrained exploration is a defining requirement in HRC**, distinguishing cobot RL from RL in unconstrained or fully simulated domains — exploratory actions cannot be allowed to violate the force/pressure and speed/separation limits covered under prior HRC safety material.
- **Reward design directly encodes what "good" collaboration means**: a poorly specified reward function can produce policies that technically maximize the specified reward while violating implicit human-factors goals like legibility (per Situational Awareness and Transparency) or physical comfort (per Physical Ergonomics and Workload Assessment) — a manifestation of the general reward-specification problem in RL.
- **RL and imitation/demonstration learning are frequently combined**, using human demonstrations to initialize or constrain a policy before or alongside reward-driven refinement, reducing the exploration burden and associated safety risk of learning from scratch.

### Core RL Formalism (Markov Decision Process)

An RL problem is typically formalized as a Markov Decision Process (MDP), defined by:

$$MDP = (S, A, P, R, \gamma)$$

Where $S$ is the state space, $A$ is the action space, $P(s'|s,a)$ is the state-transition probability, $R(s,a)$ is the reward function, and $\gamma$ is the discount factor governing the weighting of future versus immediate reward. The agent seeks a policy $\pi(a|s)$ maximizing the expected discounted return:

$$G_t = \sum_{k=0}^{\infty} \gamma^k R(s_{t+k}, a_{t+k})$$

`[Unverified]` Real robotic skill-acquisition tasks frequently violate strict MDP assumptions (full observability, stationary dynamics) in practice; partially observable formulations (POMDPs) or state-estimation preprocessing are common accommodations, though the extent to which this matters varies by task.

### RL Algorithm Families Applied to Robot Skill Acquisition

| Family | Approach | Example Algorithms | Typical Use in HRC |
| --- | --- | --- | --- |
| Value-based | Learns a value function; policy derived implicitly | Q-learning, DQN | Discrete action tasks, less common for continuous manipulation |
| Policy gradient | Directly optimizes a parameterized policy | REINFORCE, PPO, TRPO | Continuous control, widely used for manipulation policies |
| Actor-critic | Combines a learned value estimate (critic) with a policy (actor) | SAC, TD3, A3C | Sample-efficient continuous control, common in robot manipulation research |
| Model-based RL | Learns a model of environment dynamics to plan or generate synthetic experience | MBPO, PETS, Dreamer-family approaches | Improving sample efficiency for physical or simulated training |

`[Unverified]` Soft Actor-Critic (SAC) and Proximal Policy Optimization (PPO) are commonly cited as widely used baseline algorithms in recent robot manipulation RL research due to their relative stability and sample efficiency; the specific state-of-the-art choice continues to evolve, and current best-performing algorithms for a given task should be verified against recent literature rather than assumed fixed.

### Architecture: RL Training Pipeline for Robot Skill Acquisition

```mermaid
flowchart TD
    A[Simulated or Physical Environment] --> B[State Observation]
    B --> C[Policy Network]
    C --> D[Action Selection]
    D --> E[Environment Transition]
    E --> F[Reward Signal Computation]
    F --> G[Experience Buffer / Trajectory Storage]
    G --> H[Policy Update - Gradient Step]
    H --> C
    E --> I{Safety Constraint Violated?}
    I -- Yes --> J[Terminate Episode / Apply Safety Override]
    I -- No --> B
    J --> K[Penalize in Reward / Log Incident]
    K --> H
```

### Sim-to-Real Transfer

Given the sample-inefficiency and safety risk of training directly on physical hardware, RL for robot skill acquisition commonly trains in simulation before deploying (or fine-tuning) on the physical cobot. Core techniques:

- **Domain randomization**: systematically varying simulated physical parameters (friction, mass, sensor noise, visual textures) during training so the learned policy generalizes across the resulting distribution rather than overfitting to a single, idealized simulated environment.
- **System identification**: calibrating simulation parameters to closely match measured physical robot dynamics, narrowing the sim-to-real gap from the opposite direction (making simulation more accurate rather than more varied).
- **Domain adaptation**: adapting a simulation-trained policy using a limited amount of real-world data, positioned as an intermediate step between pure simulation training and full real-world fine-tuning.
- **Progressive/curriculum fine-tuning**: transitioning from simulation to physical hardware in stages of increasing task difficulty or environmental realism, rather than a single abrupt transfer.

`[Unverified]` The relative effectiveness of domain randomization versus system identification versus hybrid approaches is task- and hardware-dependent and remains an active area of robotics research; no single technique is universally established as superior across all manipulation tasks.

### Reward Design for Collaborative Tasks

- **Task-completion reward components**: standard reward terms for reaching a goal state, completing a manipulation subtask, or minimizing task-completion time.
- **Human-factors-aware reward shaping**: incorporating penalty or shaping terms for undesirable properties from the human's perspective — e.g., penalizing high-jerk motion (supporting the legibility goals from Situational Awareness and Transparency) or excessive proximity/velocity near a human collaborator beyond what safety systems alone enforce.
- **Sparse versus dense reward tradeoffs**: sparse rewards (given only on task completion) are easier to specify correctly but harder to learn from; dense/shaped rewards accelerate learning but risk reward hacking if shaping terms are misaligned with the true task objective.
- **Safety as a constraint versus a penalty**: some approaches treat safety violations as hard constraints enforced outside the reward function entirely (constrained RL, safe RL formulations), rather than relying solely on a large negative reward, since a purely reward-based penalty can still be violated during exploration before the policy learns to avoid it.

### Practical Example: Safety-Constrained Reward Function (Pseudocode)

```python
def compute_reward(state: dict, action: dict, task_progress: float,
                    min_human_distance_m: float, jerk_magnitude: float) -> float:
    """
    Combines task-completion reward with human-factors-aware shaping terms,
    and applies a hard safety penalty for constraint violations, illustrating
    the constrained/shaped reward pattern discussed above.

    task_progress: normalized progress toward task completion [0.0-1.0]
    min_human_distance_m: closest measured distance to a human in the workspace
    jerk_magnitude: measure of motion smoothness (lower is smoother)
    """
    task_reward = task_progress * 10.0

    # Legibility/comfort shaping: penalize jerky motion
    smoothness_penalty = -0.5 * jerk_magnitude

    # Safety constraint: hard penalty if minimum safe distance is violated
    safety_penalty = 0.0
    if min_human_distance_m < 0.3:  # illustrative minimum separation threshold
        safety_penalty = -50.0  # large penalty, dominates other reward terms

    return task_reward + smoothness_penalty + safety_penalty


def is_episode_terminated_for_safety(min_human_distance_m: float,
                                      force_reading_n: float, force_limit_n: float) -> bool:
    """Hard safety termination, independent of the reward function's penalty terms."""
    return min_human_distance_m < 0.15 or force_reading_n > force_limit_n
```

`[Inference]` The specific reward weights, distance thresholds, and termination logic shown are illustrative parameters for demonstrating a safety-constrained reward-shaping pattern, not values derived from a validated system; actual thresholds must be calibrated against ISO/TS 15066-class biomechanical limits and validated through safety analysis for the specific deployment, not set from a generic template.

### Combining RL with Demonstration and Imitation

- **Learning from demonstration (LfD) initialization**: using human-provided demonstrations (e.g., via kinesthetic teaching, per User Experience Design for Cobot Interfaces) to initialize a policy's behavior before RL-based refinement, reducing the amount of unconstrained exploration required.
- **Reward learning from demonstration (inverse RL)**: inferring a reward function consistent with observed human demonstrations, used when specifying an explicit reward function directly is difficult or error-prone.
- **Residual RL**: learning a small corrective policy on top of a fixed, human-engineered or demonstration-derived base controller, constraining the RL component's authority and limiting the scope of unconstrained exploration relative to learning a policy entirely from scratch.

`[Unverified]` Residual RL and related hybrid approaches are actively discussed in recent robotics research as a way to bound RL's exploration risk in physical settings; adoption maturity in commercial cobot deployments (as opposed to research settings) varies and should be checked against current literature and vendor claims.

### Evaluation Considerations

| Metric | Measures |
| --- | --- |
| Task success rate | Fraction of episodes achieving the task goal |
| Sample efficiency | Environment interactions required to reach a performance threshold |
| Sim-to-real gap | Performance degradation from simulated to physical deployment |
| Safety constraint violation rate | Frequency of exceeding force/distance/velocity limits during training or deployment |
| Policy robustness | Performance stability under environmental perturbation or novel conditions |
| Human-perceived legibility/comfort | Subjective or behavioral ratings of the learned policy's motion characteristics (per Cognitive Ergonomics in Shared Workspaces) |

### Common Pitfalls

- Specifying a reward function that technically maximizes task completion while producing motion that violates legibility or comfort expectations, since RL will readily exploit any gap between the specified reward and the true intended objective (reward hacking).
- Relying solely on reward-based penalties for safety rather than hard, independently-enforced safety constraints, allowing unsafe actions to occur during the exploration phase before the policy has learned to avoid them.
- Training exclusively in simulation without validating the sim-to-real gap on the physical system before deployment, risking policies that perform well in simulation but fail or behave unsafely on real hardware.
- Treating RL as a drop-in replacement for all robot programming needs regardless of task, when simpler classical control or imitation-learning approaches may achieve comparable performance with substantially less training cost and safety exposure for well-structured tasks.
- Ignoring sample-inefficiency constraints and attempting extensive unconstrained physical-hardware training without simulation pretraining, incurring excessive wear, time cost, and safety exposure.

**Related Topics**

- Imitation Learning and Learning from Demonstration
- Vision-Language-Action Foundation Models for Robotics
- Sim-to-Real Transfer and Domain Randomization Techniques
- Safe Reinforcement Learning and Constrained Policy Optimization
- ISO/TS 15066 Biomechanical Limits and Force/Pressure Thresholds
- Physical Human-Robot Interaction Control (Impedance/Admittance)
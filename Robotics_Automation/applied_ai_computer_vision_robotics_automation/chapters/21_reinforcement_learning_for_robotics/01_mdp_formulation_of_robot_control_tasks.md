## MDP Formulation of Robot Control Tasks


### Overview

The Markov Decision Process (MDP) is the foundational mathematical formalism underlying reinforcement learning applied to robot control: it specifies how a robot's control problem is cast as a sequential decision-making problem under a Markovian state transition assumption, defining what "state," "action," "reward," and "policy" mean in this context. Every reinforcement learning algorithm subsequently covered in this chapter — value-based, policy-gradient, actor-critic, model-based — operates on top of this formulation, making a precise and well-posed MDP formulation the prerequisite for effective robot RL, in the same way that an accurate motion/observation model is prerequisite to effective state estimation (as established in probabilistic robotics fundamentals).

### MDP Definition

A Markov Decision Process is formally the tuple $(S, A, P, R, \gamma)$:

- $S$: the **state space**, the set of all possible robot/environment configurations.
- $A$: the **action space**, the set of all possible control commands.
- $P(s' \mid s, a)$: the **transition function**, giving the probability of transitioning to state $s'$ given current state $s$ and action $a$ — this encodes the robot's dynamics and, in stochastic environments, disturbance/noise effects.
- $R(s, a, s')$ (or simplified $R(s,a)$ or $R(s)$): the **reward function**, a scalar signal indicating the immediate desirability of a transition, which the agent seeks to maximize in expectation over time.
- $\gamma \in [0, 1)$: the **discount factor**, weighting the relative importance of immediate versus future rewards.

**Markov property**: the defining assumption is that $P(s_{t+1} \mid s_t, a_t)$ depends only on the current state and action, not on the full history $s_0, a_0, \ldots, s_{t-1}, a_{t-1}$ — i.e., the current state is a sufficient statistic for predicting the future. This is a modeling choice as much as a mathematical property: whether a robot control task can be well-approximated as Markovian depends critically on what is included in the state representation.

**Objective**: the agent seeks a **policy** $\pi(a \mid s)$ (a mapping from states to action distributions) maximizing the expected discounted return:

$$\pi^* = \arg\max_\pi \, \mathbb{E}_\pi \left[ \sum_{t=0}^{\infty} \gamma^t R(s_t, a_t, s_{t+1}) \right]$$

### State Space Design for Robot Control

Designing $S$ is one of the most consequential and robotics-specific aspects of MDP formulation, directly connecting to the state estimation topics covered under SLAM and state estimation.

- **Proprioceptive state**: joint angles/velocities, IMU readings, wheel odometry — directly measurable robot-internal quantities, generally straightforward to include.
- **Exteroceptive/environmental state**: object positions, obstacle locations, terrain features — often only partially observable, requiring either explicit state estimation (feeding filtered/fused estimates as the MDP state, per multi sensor fusion architectures) or raw high-dimensional sensor observations (images, point clouds) processed by the policy itself (e.g., via a learned convolutional/transformer encoder within the policy network).
- **Task-relevant history**: when the true underlying process is not fully Markovian given only instantaneous measurements (e.g., velocity is not directly observable from a single image, requiring stacked frames or an explicit velocity estimate), stacking recent observations or maintaining a learned recurrent state can approximately restore the Markov property — directly analogous to how a Kalman filter's belief state (see probabilistic robotics fundamentals) restores a Markovian sufficient statistic from a history of noisy observations.
- **State normalization/scaling**: RL algorithms are typically sensitive to the numerical scale of state features (e.g., joint angles in radians versus positions in meters versus large pixel values); normalizing state dimensions to comparable ranges is standard practice for stable learning, though not part of the formal MDP definition itself.

### Action Space Design for Robot Control

- **Continuous action spaces**: most robot control tasks (joint torques, velocity commands, end-effector position deltas) are naturally continuous, requiring RL algorithms designed for continuous control (policy-gradient/actor-critic methods, covered in subsequent chapter items) rather than the discrete-action algorithms (e.g., tabular Q-learning) more common in simpler benchmark domains.
- **Action representation choices**: direct low-level control (raw joint torques) offers maximum flexibility but a harder learning problem (high-dimensional, requires learning basic stability/coordination from scratch); higher-level action abstractions (target joint positions tracked by a lower-level PD controller, or even pre-defined motion primitives) trade some flexibility for a substantially easier learning problem by offloading low-level control to a conventional controller — a common practical design choice in applied robot RL.
- **Action bounds and safety**: physical actuator limits (torque, velocity, position bounds) must be respected; RL policies typically output actions through a bounded parameterization (e.g., tanh-squashed Gaussian policies in continuous-control algorithms) to naturally enforce these bounds during both training and deployment.

### Reward Function Design

Reward design is widely regarded as one of the most difficult and consequential aspects of applying RL to robotics, since it fully determines what behavior the agent is incentivized to learn.

- **Sparse rewards**: reward given only upon task completion (e.g., +1 for successfully grasping an object, 0 otherwise) — simple to specify and avoids inadvertently biasing behavior, but provides very little learning signal, making exploration and credit assignment extremely difficult for complex, long-horizon tasks.
- **Dense/shaped rewards**: reward given at every timestep based on progress toward the goal (e.g., negative distance to target, decreasing over time as the robot approaches) — provides much richer learning signal and generally accelerates learning substantially, but risks **reward hacking**, where the agent finds an unintended way to maximize the shaped reward that does not correspond to actually solving the intended task (a well-documented failure mode across RL applications generally, not unique to robotics).
- **Reward shaping theory**: potential-based reward shaping (adding a term of the form $\gamma \Phi(s') - \Phi(s)$ for some potential function $\Phi$) is a principled technique guaranteed not to change the optimal policy of the underlying MDP while still providing denser learning signal — a formal tool for safely adding shaping without altering the task's fundamental objective.
- **Multi-objective/composite rewards**: robot control tasks often require balancing multiple, potentially competing objectives (task success, energy efficiency, smoothness, safety margins); composite reward functions weighting these terms require careful tuning, since poorly balanced weights can cause the policy to over-prioritize an easily-optimized secondary term (e.g., minimizing energy by barely moving) at the expense of the primary task objective.

### Discount Factor and Horizon Considerations

The discount factor $\gamma$ has direct physical interpretation in robot control tasks: it implicitly defines an effective planning horizon $\approx 1/(1-\gamma)$. A $\gamma$ too close to 0 makes the agent myopic, potentially missing long-horizon strategies (e.g., taking a slightly longer but ultimately more efficient path); a $\gamma$ too close to 1 can make learning less stable (return estimates have higher variance, credit assignment across long horizons is harder) and, for continuing (non-episodic) tasks, requires care to ensure the discounted return remains finite. Task-appropriate horizon selection (matching $\gamma$ to the timescale over which meaningful robot behavior unfolds) is a practical design consideration alongside the formal mathematical requirement $\gamma < 1$ for convergence guarantees in the infinite-horizon case.

### Partial Observability: POMDPs in Robot Control

Strictly, most real robot control tasks are **not** fully Markovian given only raw sensor readings — the true underlying physical state (exact positions, velocities, unmodeled dynamics) is not directly and completely observable, technically making the problem a POMDP as introduced under motion planning under uncertainty, rather than a fully-observed MDP. Common practical resolutions:

- **State estimation as MDP state**: feed a filtered/fused state estimate (from an EKF, particle filter, or learned state estimator) as the MDP state, implicitly treating the estimation problem as solved separately from the control problem (a common and often effective simplification, though it discards potentially useful uncertainty information the raw belief would carry).
- **History-based/recurrent state**: rather than explicit filtering, provide a stack of recent raw observations or use a recurrent policy architecture (LSTM/GRU/transformer) that learns to implicitly maintain sufficient statistics from observation history — an increasingly common approach in modern deep RL for robotics, particularly for vision-based control.
- **Belief-state MDP**: formally treating the belief (probability distribution over true state) as the MDP state, connecting directly to the belief-space planning formulation introduced under motion planning under uncertainty — theoretically principled but computationally demanding, generally reserved for settings where explicit uncertainty reasoning is essential to the task.

### Comparative Table

| MDP Component | Key Robotics Design Consideration | Related Topic |
| --- | --- | --- |
| State space | Proprioceptive vs. exteroceptive, history/recurrence for partial observability | Probabilistic robotics fundamentals, uncertainty representation and propagation |
| Action space | Continuous, raw vs. abstracted control, bounded parameterization | Trajectory optimization methods (as an alternative/complementary control paradigm) |
| Transition function | Often unknown/learned implicitly (model-free) or explicitly modeled (model-based RL) | System dynamics modeling |
| Reward function | Sparse vs. dense, reward hacking risk, multi-objective balancing | Task specification and safety |
| Discount factor | Effective horizon matching task timescale | Return variance and learning stability |
| Full MDP vs. POMDP | Partial observability handling via filtering, history, or explicit belief state | Motion planning under uncertainty |

### Illustration: MDP Formulation of a Robot Control Task (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300">
\<style\>
.box { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.boxr { fill: #f7eeee; stroke: #9c4221; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #4a5568; stroke-width: 2; marker-end: url(#ahE); fill: none; }
\</style\>
<text x="220" y="20" class="title">Robot Control MDP Loop (svg_diagram)</text>
<rect x="60" y="120" width="180" height="60" class="box" />
<text x="75" y="145" class="txt">State s_t</text>
<text x="75" y="163" class="txt">(joint angles, sensor fusion)</text>
<rect x="360" y="120" width="180" height="60" class="box" />
<text x="375" y="145" class="txt">Policy π(a|s)</text>
<text x="375" y="163" class="txt">selects Action a_t</text>
<rect x="660" y="120" width="180" height="60" class="box" />
<text x="675" y="145" class="txt">Environment/Dynamics</text>
<text x="675" y="163" class="txt">P(s'|s,a)</text>
<rect x="360" y="220" width="180" height="55" class="boxr" />
<text x="375" y="245" class="txt">Reward R(s,a,s')</text>
<text x="375" y="260" class="txt">Task-defined signal</text>
<path d="M240 150 H360" class="arrow" />
<path d="M540 150 H660" class="arrow" />
<path d="M660 165 Q400 280 240 165" class="arrow" />
<path d="M700 180 V220 H540" class="arrow" />
</svg>

### Mermaid Diagram: MDP Formulation Decision Flow

```mermaid
flowchart TD
    A[Robot control task] --> B{Full state directly observable from sensors?}
    B -->|Yes, effectively| C[Treat as standard MDP with sensor-derived state]
    B -->|No, partial observability| D{Explicit state estimator available?}
    D -->|Yes| E[Use filtered/fused state estimate as MDP state]
    D -->|No| F{Recurrence or observation stacking sufficient?}
    F -->|Yes| G[History-based/recurrent policy architecture]
    F -->|No, uncertainty reasoning essential| H[Formal belief-state MDP/POMDP formulation]
    A --> I{Reward specification}
    I --> J{Task success easily defined but shaping needed for learnability?}
    J -->|Yes| K[Potential-based reward shaping]
    J -->|No, sparse reward acceptable| L[Sparse task-completion reward]
    A --> M[Select discount factor matching task's meaningful timescale]
```

### Practical Example: MDP Formulation for a Robotic Arm Reaching Task

**Scenario**: A robotic arm must learn to move its end-effector to a target position specified at the start of each episode.

1. **State space**: joint angles and velocities (proprioceptive, directly measurable), end-effector position (computed via forward kinematics from joint angles), and target position (task-specified) — concatenated into a single state vector; since all these quantities are directly computable/measurable, this task is reasonably well-approximated as a fully-observed MDP without requiring explicit recurrence or belief-state handling.
2. **Action space**: continuous joint torque commands (or, in a common simplification, target joint velocity/position commands tracked by a lower-level controller) — bounded to the arm's physical actuator limits.
3. **Reward function**: a dense shaped reward based on negative distance between end-effector and target (encouraging continuous progress), often combined with a small action-magnitude penalty (discouraging excessive/jerky motion) and a sparse bonus for reaching within a target tolerance — illustrating the multi-objective composite reward pattern, requiring careful weight tuning to avoid the arm learning to minimize the action penalty at the expense of actually reaching the target.
4. **Discount factor**: chosen to match the task's typical episode length (e.g., if a reach takes roughly 50-100 control steps, $\gamma \approx 0.95$-$0.99$ provides an effective horizon comparable to or somewhat longer than the episode length).
5. **Episode termination**: episode ends either on reaching the target (success) or after a maximum timestep budget (timeout), with the MDP formulation needing to correctly handle this termination (e.g., via appropriate handling of terminal states in the return calculation) to avoid subtly incorrect value estimates.

### Common Pitfalls

- **Violating the Markov assumption without compensation**: omitting velocity information (providing only position) from the state when velocity is dynamically relevant, without recurrence or explicit differentiation, breaks the Markov property and can severely degrade learning, since the same observed position can require different optimal actions depending on unobserved velocity. [Inference — the severity of this degradation depends on how strongly the omitted information affects optimal action selection in the specific task]
- **Reward hacking from poorly specified dense rewards**: a distance-based shaped reward without careful design can be exploited (e.g., the agent oscillates near the target to continuously collect small positive reward increments rather than definitively completing the task) unless combined with appropriate completion bonuses/termination conditions.
- **Mismatched action abstraction and task difficulty**: choosing raw low-level torque control for a task that doesn't require fine-grained dynamic control unnecessarily increases the learning problem's difficulty; conversely, an overly abstracted action space can prevent the policy from learning genuinely optimal fine-grained behavior when it's actually needed — this trade-off is task-specific and often requires empirical iteration.
- **Sim-to-real MDP mismatch**: an MDP formulated and trained in simulation (simplified/idealized dynamics, reward computed from privileged simulator state) may not transfer cleanly to the real robot if the real-world state is not equally observable or the simulated transition function diverges from real dynamics — a central concern connecting this topic to sim-to-real transfer challenges in applied robot RL.

### Related Topics

- Motion planning under uncertainty (the POMDP/belief-space formulation this topic's partial-observability discussion draws on)
- Probabilistic robotics fundamentals (state estimation providing the MDP state in many practical formulations)
- Value-based and policy-gradient reinforcement learning methods (algorithms that solve the MDP formulated here)
- Reward shaping theory and inverse reinforcement learning
- Sim-to-real transfer for learned robot control policies
- Trajectory optimization methods as an alternative, model-based control paradigm to model-free RL
## Markov decision processes and reinforcement learning fundamentals


### Overview

Reinforcement learning (RL) is a framework for learning sequential decision-making by trial and error: an agent interacts with an environment, takes actions, receives feedback in the form of rewards, and gradually improves its behavior to maximize cumulative reward over time. The mathematical foundation underlying nearly all of RL is the **Markov Decision Process (MDP)**, a formalism for modeling sequential decision problems under uncertainty. Understanding MDPs is a prerequisite for understanding why RL algorithms are structured the way they are, and it is the formal object that robot control policies, whether trained via classical RL or modern deep RL, are ultimately optimizing against.

### The Markov Decision Process Formalism

An MDP is formally defined by the tuple $(S, A, P, R, \gamma)$:

- **$S$ — State space**: the set of all possible states the environment can be in. In robotics, this might be joint angles and velocities, sensor readings, or a learned latent representation of the scene.
- **$A$ — Action space**: the set of actions available to the agent. This can be discrete (e.g., a fixed set of high-level commands) or continuous (e.g., joint torques or velocities in most robot control tasks).
- **$P$ — Transition function**: $P(s'|s,a)$, the probability of transitioning to state $s'$ given that action $a$ was taken in state $s$. In physical robotics this transition function is governed by the underlying dynamics — in simulation, by whatever physics engine is being used.
- **$R$ — Reward function**: $R(s,a,s')$ or often simplified to $R(s,a)$, a scalar signal indicating the immediate desirability of a transition. Reward design is one of the most consequential and error-prone parts of applying RL to a real task.
- **$\gamma$ — Discount factor**: a value in $[0,1)$ that determines how much future rewards are weighted relative to immediate rewards. A $\gamma$ close to 1 makes the agent far-sighted; a $\gamma$ close to 0 makes it myopic.

### The Markov Property

The defining assumption of an MDP is the **Markov property**: the probability of transitioning to the next state depends only on the current state and action, not on the full history of states and actions that preceded it. Formally:

$$P(s_{t+1}|s_t, a_t, s_{t-1}, a_{t-1}, \ldots, s_0, a_0) = P(s_{t+1}|s_t, a_t)$$

**Key Points**

- The Markov property does not mean the world is memoryless — it means the *state representation* has been designed to capture everything relevant from history. If a robot's true dynamics genuinely depend on something not captured in the current state (e.g., an object's velocity when only position is observed), the process is not truly Markovian with respect to that state representation, and performance will suffer until the state is augmented (e.g., by including velocity, or by stacking recent observations).
- This is precisely why robot state representations for RL commonly include not just positions but velocities, and why partially observable settings (see below) require additional machinery.

### The RL Interaction Loop

```mermaid
flowchart TD
    A[Environment: state s_t] --> B[Agent observes s_t]
    B --> C[Agent selects action a_t via policy pi]
    C --> D[Environment applies transition P s_t+1 given s_t, a_t]
    D --> E[Environment emits reward r_t = R s_t, a_t]
    E --> F[Agent receives s_t+1, r_t]
    F --> G[Agent updates policy / value estimates]
    G --> A
```

At each timestep, the agent observes the current state, selects an action according to its **policy** $\pi$ (a mapping from states to actions, or to a distribution over actions), the environment transitions according to $P$, and the agent receives a reward according to $R$. This loop repeats, generating a trajectory $(s_0, a_0, r_0, s_1, a_1, r_1, \ldots)$.

### Policies, Value Functions, and Returns

- **Policy ($\pi$)** — the agent's decision-making rule. A **deterministic policy** maps each state to a single action: $\pi(s) = a$. A **stochastic policy** maps each state to a probability distribution over actions: $\pi(a|s)$. Most modern deep RL algorithms for continuous robot control use stochastic policies, at least during training, to support exploration.
- **Return ($G_t$)** — the total discounted future reward from timestep $t$ onward:



  $$G_t = r_t + \gamma r_{t+1} + \gamma^2 r_{t+2} + \cdots = \sum_{k=0}^{\infty} \gamma^k r_{t+k}$$
- **State-value function ($V^\pi(s)$)** — the expected return starting from state $s$ and following policy $\pi$ thereafter:



  $$V^\pi(s) = \mathbb{E}_\pi[G_t \mid s_t = s]$$
- **Action-value function ($Q^\pi(s,a)$)** — the expected return starting from state $s$, taking action $a$, and following policy $\pi$ thereafter:



  $$Q^\pi(s,a) = \mathbb{E}_\pi[G_t \mid s_t = s, a_t = a]$$

The agent's objective is, informally, to find a policy $\pi^*$ that maximizes expected return from every state — the **optimal policy**, associated with the **optimal value functions** $V^*$ and $Q^*$.

### The Bellman Equation

The **Bellman equation** expresses value functions recursively, decomposing the value of a state into the immediate reward plus the discounted value of the next state:

$$V^\pi(s) = \sum_{a} \pi(a|s) \sum_{s'} P(s'|s,a) \left[ R(s,a,s') + \gamma V^\pi(s') \right]$$

The corresponding **Bellman optimality equation** for the optimal value function replaces the policy-weighted sum over actions with a maximization:

$$V^*(s) = \max_a \sum_{s'} P(s'|s,a) \left[ R(s,a,s') + \gamma V^*(s') \right]$$

This recursive structure is the mathematical backbone of nearly every RL algorithm: dynamic programming methods (value iteration, policy iteration) solve these equations directly when $P$ and $R$ are known; most practical RL methods instead *estimate* these quantities from sampled experience, because $P$ and $R$ are unknown in most real and simulated robotics settings.

### Model-Based vs. Model-Free RL

| Aspect | Model-based RL | Model-free RL |
| --- | --- | --- |
| Requires learning/knowing $P$ and $R$ | Yes | No |
| Sample efficiency | Generally higher — can plan using the learned model | Generally lower — requires more environment interaction |
| Robustness to model error | Sensitive to inaccuracies in the learned dynamics model | Not exposed to this failure mode directly |
| Common robotics use | Trajectory optimization, model-predictive control combined with learning | Most deep RL algorithms for locomotion/manipulation policy training (PPO, SAC, TD3) |

### Exploration vs. Exploitation

A central tension in RL is the **exploration-exploitation trade-off**: the agent must balance exploiting actions currently believed to be good (to maximize immediate expected reward) against exploring less-tried actions (to discover potentially better strategies or to reduce uncertainty in value estimates). Common exploration strategies include:

- **$\epsilon$-greedy** — take the currently best-known action with probability $1-\epsilon$, and a random action with probability $\epsilon$.
- **Entropy regularization** — add a bonus to the objective encouraging the policy to remain stochastic (used prominently in algorithms like Soft Actor-Critic).
- **Intrinsic motivation / curiosity-driven exploration** — augment the reward signal with a bonus for visiting novel or poorly-predicted states, useful in sparse-reward robotics tasks.

### Episodic vs. Continuing Tasks, and Partial Observability

- **Episodic tasks** have a well-defined terminal state (e.g., a manipulation task ending in success or failure, a locomotion episode ending in a fall or timeout); returns are naturally finite sums.
- **Continuing tasks** have no natural termination, requiring the discount factor $\gamma < 1$ to keep the infinite sum in the return well-defined.
- **Partially Observable MDPs (POMDPs)** generalize MDPs to settings where the agent does not directly observe the true state, only an observation that is a (possibly noisy, possibly incomplete) function of it. Most real robotics problems are technically POMDPs — a camera image or a set of joint encoders rarely captures the complete true state — and are often approximated as MDPs by using sufficiently rich state representations (e.g., stacking recent observations, or using a learned recurrent state estimate) to approximately restore the Markov property.

### Example: Formalizing a Simple Robot Task as an MDP

**Example**

- A robotic arm reaching task can be formalized as: **state** = joint angles and velocities plus the target position; **action** = joint torque or velocity commands; **transition** = governed by the robot's rigid-body dynamics (simulated via a physics engine); **reward** = a shaped signal such as negative distance to target, with a bonus for reaching within a tolerance; **discount factor** = typically close to 1 (e.g., 0.99) so the agent values completing the reach even several steps in the future rather than optimizing only for immediate distance reduction.
- This same formal structure — state, action, transition, reward, discount — underlies the environment definitions used across essentially every robotics RL framework covered elsewhere in this curriculum (MuJoCo Playground, PyBullet Gym environments, Isaac Lab task suites), even though their implementations differ substantially in physics fidelity and parallelism.

### Common Pitfalls

- **Confusing the Markov property with a claim about the physical world** — the Markov property is a property of the *chosen state representation*, not an inherent fact about physics; a poorly chosen state representation (missing velocity, missing relevant object properties) breaks the Markov assumption even in a fully deterministic physical system.
- **Treating reward design as an afterthought** — because the reward function $R$ directly defines what "optimal" means, poorly designed or overly sparse rewards are a leading cause of RL training failure in robotics, independent of algorithm choice; this is why reward shaping is treated as a first-class design problem rather than an implementation detail.
- **Ignoring the discount factor's practical effect** — a discount factor chosen without considering task horizon (too low for tasks requiring long-term planning, or unnecessarily high for short-horizon tasks) can materially affect both learning stability and the quality of the resulting policy.
- **Assuming model-free methods are always the right default** — model-free RL's higher sample-efficiency cost matters enormously in real-hardware settings where environment interaction is expensive or risky; model-based approaches or extensive simulation-based training (see synthetic data generation and domain randomization) are often preferred specifically to offset this cost.
- **Neglecting partial observability in real deployments** — a policy trained assuming a fully observed MDP state (common in simulation, where privileged state is easily available) may fail when deployed with only realistic sensor observations at test time; explicitly accounting for POMDP structure (or training with matched observation modalities) reduces this sim-to-real gap.

**Related Topics**

- Policy gradient methods and actor-critic architectures (PPO, SAC, TD3)
- Value-based methods: Q-learning and deep Q-networks
- Reward shaping and sparse-reward robotics tasks
- Sim-to-real transfer and the role of domain randomization in RL training
- MuJoCo and MuJoCo Playground for research-grade physics (RL training environments)
- Model-based RL and model-predictive control for robotics
## Reinforcement learning for control


### Overview

Reinforcement learning (RL) is a machine learning paradigm in which an agent learns a control policy by interacting with an environment, receiving scalar reward signals, and adjusting its behavior to maximize cumulative expected reward over time. In robotics and automation, RL offers an alternative to hand-engineered control laws for tasks where an explicit dynamics model is difficult to derive or where optimal control strategies are not easily specified analytically.

### Core RL Framework

**Key Points**

- [Confirmed] The standard formalism for RL is the Markov Decision Process (MDP), defined by a state space $S$, action space $A$, transition dynamics $P(s'|s,a)$, reward function $R(s,a)$, and discount factor $\gamma$.
- At each timestep, the agent observes a state $s_t$, selects an action $a_t$ according to its policy $\pi(a|s)$, receives a reward $r_t$, and transitions to a new state $s_{t+1}$ according to the environment's dynamics.
- The agent's objective is to learn a policy $\pi$ that maximizes the expected discounted return $\mathbb{E}\left[\sum_{t=0}^{\infty} \gamma^t r_t\right]$.

#### RL Interaction Loop

```mermaid
flowchart LR
    Agent[Agent / Policy] -->|Action a_t| Env[Environment]
    Env -->|State s_t+1| Agent
    Env -->|Reward r_t| Agent
```

### Value Functions and the Bellman Equation

The state-value function $V^\pi(s)$ represents the expected return starting from state $s$ and following policy $\pi$ thereafter:

$$V^\pi(s) = \mathbb{E}_\pi\left[\sum_{k=0}^{\infty} \gamma^k r_{t+k} \,\Big|\, s_t = s\right]$$

The action-value function (Q-function) additionally conditions on the initial action taken:

$$Q^\pi(s,a) = \mathbb{E}_\pi\left[\sum_{k=0}^{\infty} \gamma^k r_{t+k} \,\Big|\, s_t = s, a_t = a\right]$$

[Confirmed] Both value functions satisfy the Bellman equation, which expresses the value of a state (or state-action pair) recursively in terms of immediate reward plus the discounted value of the successor state:

$$Q^\pi(s,a) = R(s,a) + \gamma \, \mathbb{E}_{s' \sim P}\left[V^\pi(s')\right]$$

This recursive structure underlies most RL algorithms, which iteratively estimate or approximate these value functions to derive an improved policy.

### Categories of RL Algorithms

| Category | Approach | Example Algorithms |
| --- | --- | --- |
| Value-based | Learn a value function, derive policy by acting greedily w.r.t. it | Q-learning, Deep Q-Network (DQN) |
| Policy-based | Directly parameterize and optimize the policy | REINFORCE, Vanilla Policy Gradient |
| Actor-Critic | Combine a learned value function (critic) with a directly optimized policy (actor) | A3C, PPO, SAC, DDPG, TD3 |
| Model-based | Learn or use a model of environment dynamics to plan or generate synthetic experience | MBPO, PILCO, MPC-based RL |

#### Model-Free vs Model-Based RL



```
Model-Free RL:                          Model-Based RL:
  Learns policy/value directly            Learns dynamics model P(s'|s,a)
  from environment interaction            Uses model for planning or
  No explicit dynamics model              simulated rollouts (sample efficient)
  Often more sample-hungry                Often more sample-efficient, but
                                           sensitive to model inaccuracy
```

[Confirmed] Model-based RL methods generally require fewer real-world environment interactions to learn an effective policy compared to model-free methods, since a learned (or known) dynamics model allows the agent to generate additional simulated experience or perform planning without needing new physical interaction—a property particularly valuable in robotics, where real-world interaction is comparatively slow and can incur mechanical wear or safety risk. [Inference] This sample-efficiency advantage is traded against sensitivity to model inaccuracy, since a policy optimized against an imperfect learned model can exploit model errors in ways that do not transfer to the true environment—the severity of this issue depends on the fidelity of the learned model relative to the true system dynamics.

### Common Algorithms Used in Robotic Control

| Algorithm | Type | Notable Characteristics |
| --- | --- | --- |
| DDPG (Deep Deterministic Policy Gradient) | Off-policy actor-critic | Suited to continuous action spaces common in robotic control |
| TD3 (Twin Delayed DDPG) | Off-policy actor-critic | Addresses DDPG's overestimation bias via twin critics and delayed updates |
| SAC (Soft Actor-Critic) | Off-policy actor-critic, maximum entropy | Encourages exploration via entropy regularization; commonly used for robotic manipulation and locomotion |
| PPO (Proximal Policy Optimization) | On-policy actor-critic | Widely used for its relative training stability and simpler hyperparameter tuning compared to earlier policy gradient methods |

[Confirmed] Continuous action space algorithms (DDPG, TD3, SAC) are generally preferred over discrete-action algorithms (such as standard DQN) for robotic control tasks, since most robotic actuation (joint torques, velocities, positions) is inherently continuous rather than discrete, and discretizing a continuous action space introduces resolution trade-offs that continuous-action algorithms avoid.

### Reward Function Design

**Key Points**

- The reward function directly shapes the behavior the agent learns to exhibit, making reward design a critical and often difficult aspect of applying RL to a robotic control task.
- **Sparse rewards** (e.g., a single reward only upon task completion) are simple to specify but can make learning very slow or infeasible for complex tasks, since the agent receives little guidance during most of its exploration.
- **Dense/shaped rewards** provide intermediate feedback (e.g., a reward proportional to progress toward a goal), accelerating learning, but [Inference] poorly designed shaped rewards can lead to unintended behavior where the agent maximizes the shaped reward signal without accomplishing the actual intended task—a phenomenon commonly referred to as reward hacking or specification gaming, which is a widely documented failure mode in RL literature.

**Example**

A robotic arm reaching task might use a dense reward of $r = -\|x_{end\text{-}effector} - x_{target}\|$ (negative distance to target, encouraging movement toward the goal at every timestep) rather than a sparse reward of $+1$ only when the end-effector reaches within a tolerance of the target, since the dense formulation provides a continuous gradient of feedback that substantially accelerates learning for continuous control tasks.

### Sim-to-Real Transfer

**Key Points**

- [Confirmed] Training RL policies directly on physical robots is often impractical due to the large number of interactions typically required by RL algorithms, the risk of physical damage during early (poorly-performing) policy exploration, and the wall-clock time cost of real-world rollouts; consequently, policies are commonly trained in simulation and then transferred to the physical robot.
- **The reality gap** refers to the discrepancy between simulated and real-world dynamics (friction, contact physics, sensor noise, actuator delays) that can cause a policy trained purely in simulation to perform poorly when deployed on the physical system.
- **Domain randomization** is a common mitigation technique that randomizes simulation parameters (friction coefficients, mass, sensor noise, visual textures/lighting) during training, encouraging the learned policy to be robust to a range of dynamics rather than overfitting to one specific (and inevitably imperfect) simulated model.

#### Sim-to-Real Pipeline

```mermaid
flowchart TD
    A[Build simulation environment] --> B[Apply domain randomization<br/>vary physics/visual parameters]
    B --> C[Train RL policy in simulation<br/>many parallel rollouts]
    C --> D[Evaluate policy in simulation]
    D --> E{Sim performance acceptable?}
    E -->|No| B
    E -->|Yes| F[Deploy policy to physical robot]
    F --> G[Evaluate real-world performance]
    G --> H{Reality gap acceptable?}
    H -->|No| I[Refine simulation model / add real-world fine-tuning]
    I --> C
    H -->|Yes| J[Policy deployed]
```

[Inference] Domain randomization is often combined with a smaller amount of real-world fine-tuning (sometimes called "sim-to-real transfer with real-world adaptation") to close residual gaps that randomization alone does not resolve, since even extensive randomization may not capture every real-world physical effect (e.g., specific mechanical wear characteristics of a particular robot unit)—the extent of fine-tuning needed varies by task complexity and how well the randomization ranges were chosen relative to the true system.

### RL vs Traditional Control Methods

| Attribute | Traditional Control (PID, MPC) | Reinforcement Learning |
| --- | --- | --- |
| Requires explicit dynamics model | Often yes (especially MPC) | No (model-free) or learned (model-based) |
| Interpretability/predictability | Generally high | Generally lower (learned policy, often a neural network) |
| Guarantees (stability, safety) | Often provable analytically | Difficult to guarantee formally without additional constraints |
| Development effort for well-understood systems | Lower (established design methods) | Can be higher (reward design, training infrastructure) |
| Suitability for complex/high-dimensional or poorly-modeled tasks | Can struggle without accurate dynamics model | Can learn effective policies without an explicit model |

[Inference] RL is generally considered most advantageous relative to traditional control for tasks with complex, high-dimensional dynamics that are difficult to model analytically (e.g., legged locomotion over varied terrain, dexterous in-hand manipulation), whereas traditional control methods remain preferred for well-characterized systems where stability and safety guarantees are required and an accurate dynamics model is available—this reflects a general industry and research trend rather than a strict rule, and hybrid approaches combining both are an active area of development.

### Safety Considerations in RL for Physical Systems

- [Confirmed] Because RL policies are typically learned through trial-and-error exploration, applying RL directly on physical hardware carries risk of unsafe actions (excessive joint torques, collisions) during training, particularly in early training stages before the policy has converged.
- **Constrained RL** approaches incorporate explicit safety constraints into the optimization problem (e.g., limiting the probability of constraint violation) rather than relying solely on the reward function to discourage unsafe behavior.
- **Safety layers/shielding**: A supervisory safety layer (sometimes rule-based or itself learned) can override or filter RL policy actions that would violate hard safety constraints (e.g., joint limits, collision avoidance), regardless of what the learned policy outputs.

### Notable Application Areas in Robotics

| Application | Description |
| --- | --- |
| Legged locomotion | Learning gait control policies for bipedal/quadrupedal robots over varied terrain |
| Dexterous manipulation | Learning complex grasping/in-hand manipulation policies difficult to hand-engineer |
| Autonomous navigation | Learning obstacle avoidance and path-following policies, sometimes combined with classical planning |
| Process parameter optimization | Using RL to tune process parameters (e.g., in injection molding or chemical processes) to optimize a defined objective |

[Unverified] Claims of RL outperforming traditional control or classical planning approaches in specific published robotics results are often demonstrated under particular experimental conditions (specific robot platforms, task definitions, simulation environments), and the degree to which such results generalize to different hardware, tasks, or real-world deployment conditions should be evaluated on a case-by-case basis rather than assumed universally.

**Related Topics**

- Process control and statistical process control (traditional control methods RL is often compared against)
- Vision-guided robotics for assembly (perception inputs commonly used in RL-based robotic control)
- Digital manufacturing and Industry 4.0 (digital twin/simulation infrastructure supporting sim-to-real RL pipelines)
- Deep learning architectures for perception and control (neural network function approximators used in modern RL)
- Model Predictive Control (MPC) as a traditional control alternative/complement to RL
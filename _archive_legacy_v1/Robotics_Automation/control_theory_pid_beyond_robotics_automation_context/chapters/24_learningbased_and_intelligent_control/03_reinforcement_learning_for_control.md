## Reinforcement Learning for Control


### Overview

Reinforcement learning (RL) frames control as a sequential decision-making problem: an agent interacts with an environment, observes states, takes actions, and receives reward signals, learning a policy that maximizes cumulative reward over time. Applied to control systems, RL offers a model-free (or model-based) alternative to classical control design, particularly valuable for complex, high-dimensional, or poorly-modeled systems where deriving a controller analytically is impractical.

### The Markov Decision Process (MDP) Framework

RL problems are formally structured as Markov Decision Processes, defined by:

- **State space** $S$: The set of possible system states (e.g., joint angles and velocities for a robotic arm)
- **Action space** $A$: The set of possible control actions (e.g., motor torques)
- **Transition dynamics** $P(s'|s,a)$: Probability of transitioning to state $s'$ given current state $s$ and action $a$
- **Reward function** $R(s,a,s')$: Scalar feedback signal reflecting the desirability of a transition
- **Discount factor** $\gamma \in [0,1]$: Weights the importance of future rewards relative to immediate rewards

```mermaid
flowchart LR
    A[Agent observes state s_t] --> B[Agent selects action a_t via policy]
    B --> C[Environment transitions to s_t+1]
    C --> D[Environment returns reward r_t]
    D --> E[Agent updates policy/value estimates]
    E --> A
```

**Key Points:**

- The **Markov property** assumes the next state depends only on the current state and action, not on the full history — a simplifying assumption that may require careful state representation design (e.g., including velocity, not just position, for a system where velocity affects dynamics) to hold reasonably well in practice
- The goal of RL is to find a policy $\pi(a|s)$ (a mapping from states to actions, possibly stochastic) that maximizes the expected discounted cumulative reward: $\mathbb{E}\left[\sum_{t=0}^{\infty} \gamma^t r_t\right]$

### Value Functions and the Bellman Equation

**State-Value Function**

$$V^\pi(s) = \mathbb{E}_\pi\left[\sum_{t=0}^{\infty}\gamma^t r_t \,\middle|\, s_0 = s\right]$$

Represents the expected cumulative reward starting from state $s$ and following policy $\pi$ thereafter.

**Action-Value Function (Q-function)**

$$Q^\pi(s,a) = \mathbb{E}_\pi\left[\sum_{t=0}^{\infty}\gamma^t r_t \,\middle|\, s_0=s, a_0=a\right]$$

Represents expected cumulative reward starting from state $s$, taking action $a$, and following $\pi$ thereafter.

**Bellman Equation**

$$Q^\pi(s,a) = \mathbb{E}\left[R(s,a,s') + \gamma \mathbb{E}_{a' \sim \pi}[Q^\pi(s',a')]\right]$$

This recursive relationship — expressing a value in terms of immediate reward plus discounted future value — underlies most RL algorithms, whether solved exactly (in small, known-model problems) or approximated (in the large, model-free problems typical of control applications).

### Model-Free vs. Model-Based RL

| Aspect | Model-Free RL | Model-Based RL |
| --- | --- | --- |
| Requires environment model | No — learns directly from experience | Yes — learns or is given a model of transition dynamics |
| Sample efficiency | Generally lower (more interaction needed) | Generally higher (model enables planning without real interaction) |
| Computational approach | Direct policy/value learning from rollouts | Planning (e.g., via model predictive-style rollouts) using the learned model |
| Common use in control | Complex/unmodeled systems, simulation-heavy training | Systems where a reasonably accurate model can be learned or is partially known |

[Unverified] The sample efficiency advantage of model-based approaches is a general tendency rather than a strict rule; performance depends heavily on how accurately the learned model captures the true dynamics, since a poor learned model can misdirect planning.

### Value-Based Methods

**Q-Learning**

A foundational model-free, off-policy algorithm that learns the optimal action-value function through iterative updates:

$$Q(s,a) \leftarrow Q(s,a) + \alpha\left[r + \gamma \max_{a'}Q(s',a') - Q(s,a)\right]$$

Where $\alpha$ is the learning rate. The $\max_{a'}$ term makes this "off-policy": it learns about the optimal policy regardless of the (possibly exploratory) policy actually used to generate experience.

**Deep Q-Networks (DQN)**

Extends Q-learning to high-dimensional/continuous state spaces by approximating $Q(s,a)$ with a neural network rather than a lookup table.

**Key Points:**

- Standard Q-learning/DQN is designed for discrete action spaces; continuous control (typical of most physical control problems — continuous torques, voltages, forces) requires either action discretization (often impractical for fine control) or alternative algorithm families (policy gradient/actor-critic methods, below)
- [Unverified] Extensions of value-based methods to continuous action spaces exist, but policy gradient and actor-critic approaches are more commonly associated with continuous control problems in the RL-for-control literature.

### Policy Gradient Methods

Rather than learning a value function and deriving a policy from it, policy gradient methods directly parameterize the policy (e.g., as a neural network) and adjust its parameters to increase expected reward, via gradient ascent on the expected return with respect to policy parameters $\theta$:

$$\nabla_\theta J(\theta) = \mathbb{E}_\pi\left[\nabla_\theta \log \pi_\theta(a|s) \cdot Q^\pi(s,a)\right]$$

**Key Points:**

- Naturally handles continuous action spaces, since the policy can directly output continuous-valued actions (e.g., a Gaussian distribution's mean and variance, or a deterministic continuous value)
- Basic policy gradient (e.g., REINFORCE) tends to exhibit high variance in gradient estimates, motivating variance-reduction techniques such as baseline subtraction

### Actor-Critic Methods

Combine value-based and policy-based approaches: an "actor" network represents the policy, while a "critic" network estimates the value function, used to reduce variance in the actor's policy gradient updates.

```mermaid
flowchart TD
    A[State s] --> B[Actor Network - Policy]
    A --> C[Critic Network - Value Estimate]
    B --> D[Action a]
    D --> E[Environment]
    E --> F[Reward + Next State]
    F --> C
    C -->|Value Estimate reduces variance| G[Policy Gradient Update]
    G --> B
```

**Key Points:**

- Widely used for continuous control problems in robotics due to combining the continuous-action capability of policy gradient methods with the improved sample efficiency/stability that value-function-based variance reduction provides
- Common algorithm families in this category (as broadly known in the RL literature up to general training knowledge) include deterministic policy gradient variants and stochastic actor-critic variants with additional stability mechanisms (e.g., trust-region or clipped objective techniques); [Unverified] the current state-of-the-art and most widely adopted specific algorithms may have evolved since training data was compiled, so current practitioner recommendations should be checked against up-to-date sources.

### Reward Function Design

**Key Points:**

- Reward function design is often the most critical and challenging aspect of applying RL to a control problem — poorly designed rewards can lead to unintended emergent behavior ("reward hacking") where the agent maximizes the literal reward signal in ways that do not match the designer's true intent
- Common control-relevant reward components include tracking error penalties (e.g., negative squared error from a reference), control effort penalties (discouraging excessive/aggressive actions), and terminal penalties for constraint violations (e.g., large penalty for exceeding safe operating limits)
- Sparse rewards (given only rarely, e.g., only upon task completion) are generally harder to learn from than shaped/dense rewards (providing more frequent feedback), though reward shaping introduces its own risk of unintentionally biasing the learned behavior

### Sim-to-Real Transfer

**Key Points:**

- Training RL policies directly on physical hardware is often impractical due to the large number of interaction episodes typically required, motivating training primarily in simulation before transferring to real hardware
- The "sim-to-real gap" — discrepancies between simulated and real dynamics, sensor noise characteristics, and unmodeled effects (e.g., friction, backlash) — often causes simulation-trained policies to underperform or behave unexpectedly upon real-world deployment
- Common mitigation techniques include domain randomization (training across a randomized range of simulated dynamics parameters to encourage robustness) and fine-tuning on limited real-world data after initial simulation training

### RL vs. Classical Control Approaches

| Aspect | Classical Control (e.g., PID, LQR) | Reinforcement Learning |
| --- | --- | --- |
| Requires plant model | Sometimes (LQR does; PID tuning often empirical) | No (model-free) or partially (model-based RL) |
| Formal stability guarantees | Well-established | Generally weak/empirical; an active research area |
| Handles high-dimensional/complex dynamics | Difficult without significant model simplification | Can scale to high-dimensional problems given sufficient training |
| Data/training requirements | Low (analytical design or moderate tuning effort) | Often high (many interaction episodes/simulation rollouts) |
| Interpretability | High | Generally lower, especially for deep neural network policies |

### Practical Example: Simplified RL Control Loop Structure

**Example:**

```python
# Simplified conceptual RL training loop for a control task
def train_rl_controller(env, policy, num_episodes):
    for episode in range(num_episodes):
        state = env.reset()
        episode_reward = 0
        
        while not env.done:
            action = policy.select_action(state)
            next_state, reward, done = env.step(action)
            
            # Store experience for learning (specifics depend on algorithm)
            policy.store_experience(state, action, reward, next_state, done)
            
            state = next_state
            episode_reward += reward
        
        # Update policy parameters based on collected experience
        policy.update()
    
    return policy
```

[Unverified] This pseudocode illustrates the conceptual structure of an RL training loop only; the specific update mechanism (`policy.update()`) varies substantially by algorithm family (Q-learning, policy gradient, actor-critic), and a deployed control implementation requires careful reward function design, safety constraints during training/exploration, and typically extensive simulation-based training before any real-hardware deployment — none of which are captured in this simplified example.

### Common Pitfalls

- **Reward hacking / misspecified reward functions**: Agents can discover unintended ways to maximize a literal reward signal that do not reflect the designer's actual intent, sometimes producing behavior that "games" the reward in ways only apparent after training
- **Unsafe exploration during training**: Naive RL exploration strategies applied directly on physical hardware risk damaging the system or its environment before a good policy is learned; simulation-based pre-training and constrained/safe exploration techniques are standard mitigations
- **Underestimating sim-to-real gap**: Assuming simulation performance directly predicts real-world performance without accounting for unmodeled dynamics and sensor discrepancies
- **Insufficient training data/episodes**: RL, particularly model-free methods, often requires substantially more interaction data than classical control design requires system identification effort, which can be impractical for some real-world deployment timelines

### Related Topics

- Markov Decision Processes and dynamic programming foundations
- Policy gradient and actor-critic algorithm families for continuous control
- Model Predictive Control as a model-based alternative/complement to RL
- Domain randomization and sim-to-real transfer techniques
- Reward shaping and safe exploration in reinforcement learning
- Neural network control approaches (as the typical function approximator for RL policies)
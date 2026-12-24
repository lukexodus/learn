## Value-Based Methods and Q-Learning

### Overview

Value-based reinforcement learning methods estimate the expected return of states or state-action pairs, then derive a policy by acting greedily (or near-greedily) with respect to those estimates. This contrasts with policy-based methods, which parameterize and optimize a policy directly. In robotics, value-based methods underpin discrete-action controllers (gripper open/close decisions, discrete navigation actions, gait mode selection) and serve as the conceptual foundation for actor-critic architectures used in continuous control.

### Core Concepts

#### The Value Function Formalism

A Markov Decision Process (MDP) is defined by the tuple $(S, A, P, R, \gamma)$, where $S$ is the state space, $A$ is the action space, $P$ is the transition dynamics, $R$ is the reward function, and $\gamma \in [0, 1)$ is the discount factor.

The **state-value function** under policy $\pi$ is:

$$V^\pi(s) = \mathbb{E}_\pi\left[\sum_{t=0}^{\infty} \gamma^t R_{t+1} \mid S_0 = s\right]$$

The **action-value function** (Q-function) is:

$$Q^\pi(s, a) = \mathbb{E}_\pi\left[\sum_{t=0}^{\infty} \gamma^t R_{t+1} \mid S_0 = s, A_0 = a\right]$$

The optimal action-value function $Q^*(s, a)$ satisfies the **Bellman optimality equation**:

$$Q^*(s, a) = \mathbb{E}_{s'}\left[R(s, a, s') + \gamma \max_{a'} Q^*(s', a')\right]$$

Once $Q^*$ is known, the optimal policy is simply $\pi^*(s) = \arg\max_a Q^*(s, a)$.

#### Why Q-Learning Matters for Robotics

Q-learning is an **off-policy, model-free** temporal-difference (TD) control algorithm. "Model-free" means it requires no explicit transition model $P(s'|s,a)$ — critical in robotics where contact dynamics, friction, and actuator noise are difficult to model precisely. "Off-policy" means the behavior policy generating data (e.g., an $\epsilon$-greedy exploration policy) can differ from the target policy being learned (the greedy policy), enabling reuse of past experience via replay buffers.

### The Q-Learning Algorithm

#### Tabular Update Rule

For discrete, small state-action spaces, Q-learning maintains a table $Q(s,a)$ updated after each transition $(s, a, r, s')$:

$$Q(s, a) \leftarrow Q(s, a) + \alpha \left[r + \gamma \max_{a'} Q(s', a') - Q(s, a)\right]$$

Here $\alpha$ is the learning rate and the bracketed term is the **TD error** $\delta_t$. This update moves the current estimate toward a bootstrapped target that uses the current network's own estimate of the next state's value, which is what distinguishes TD methods from Monte Carlo methods that wait for full episode returns.

**Key Points**

- Convergence to $Q^*$ is guaranteed under tabular conditions given sufficient exploration (every state-action pair visited infinitely often) and a Robbins-Monro schedule on $\alpha$ (decaying learning rate).
- The max operator in the target makes Q-learning off-policy: it evaluates the greedy policy while following an exploratory behavior policy.
- Tabular Q-learning is impractical for robotics beyond toy grid-world or discretized low-dimensional tasks, since real robot state spaces (joint angles, velocities, camera images) are continuous and high-dimensional.

#### Pseudocode (Tabular)

```plaintext
Initialize Q(s, a) arbitrarily for all s, a; Q(terminal, ·) = 0
For each episode:
    Initialize state s
    For each step of episode:
        Choose a from s using policy derived from Q (e.g., ε-greedy)
        Take action a, observe r, s'
        Q(s, a) ← Q(s, a) + α[r + γ max_a' Q(s', a') − Q(s, a)]
        s ← s'
    until s is terminal
```

### Deep Q-Networks (DQN)

For robotics tasks with continuous or image-based state spaces, the Q-table is replaced by a function approximator $Q(s, a; \theta)$, typically a convolutional or fully connected neural network. Naively combining Q-learning with neural networks is unstable due to correlated sequential samples and a constantly shifting bootstrap target. DQN, introduced by Mnih et al., addresses this with two mechanisms.

#### Experience Replay

Transitions $(s, a, r, s')$ are stored in a replay buffer $D$. Mini-batches are sampled uniformly (or with prioritization) at training time, which breaks temporal correlation between consecutive samples and improves sample efficiency by reusing data multiple times.

#### Target Network

A second network $Q(s, a; \theta^-)$ with parameters frozen (or slowly updated) for a fixed number of steps provides stable regression targets:

$$y = r + \gamma \max_{a'} Q(s', a'; \theta^-)$$

The online network is trained by minimizing:

$$L(\theta) = \mathbb{E}_{(s,a,r,s') \sim D}\left[\left(y - Q(s, a; \theta)\right)^2\right]$$

$\theta^-$ is periodically synchronized with $\theta$ (hard update every $C$ steps) or blended continuously via Polyak averaging, $\theta^- \leftarrow \tau\theta + (1-\tau)\theta^-$.

#### DQN Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">DQN Training Loop (svg_diagram)</text>
<rect x="20" y="60" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="95" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">Robot / Env</text>
<text x="95" y="102" text-anchor="middle" font-size="11" fill="#555">state s_t, reward r_t</text>
<rect x="220" y="60" width="150" height="60" rx="6" fill="#fef7e0" stroke="#f9ab00" stroke-width="1.5" />
<text x="295" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">ε-greedy Policy</text>
<text x="295" y="102" text-anchor="middle" font-size="11" fill="#555">selects a_t</text>
<rect x="420" y="60" width="160" height="60" rx="6" fill="#e6f4ea" stroke="#34a853" stroke-width="1.5" />
<text x="500" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">Replay Buffer D</text>
<text x="500" y="102" text-anchor="middle" font-size="11" fill="#555">store (s,a,r,s')</text>
<rect x="420" y="180" width="160" height="60" rx="6" fill="#fce8e6" stroke="#ea4335" stroke-width="1.5" />
<text x="500" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Online Network</text>
<text x="500" y="222" text-anchor="middle" font-size="11" fill="#555">Q(s,a;θ)</text>
<rect x="220" y="180" width="160" height="60" rx="6" fill="#f3e8fd" stroke="#a142f4" stroke-width="1.5" />
<text x="300" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Target Network</text>
<text x="300" y="222" text-anchor="middle" font-size="11" fill="#555">Q(s,a;θ⁻)</text>
<rect x="20" y="180" width="160" height="60" rx="6" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="100" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">TD Loss</text>
<text x="100" y="222" text-anchor="middle" font-size="11" fill="#555">(y − Q(s,a;θ))²</text>
<line x1="170" y1="90" x2="220" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="370" y1="90" x2="420" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="500" y1="120" x2="500" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="420" y1="210" x2="380" y2="210" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="300" y1="180" x2="300" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="300" y1="150" x2="95" y2="150" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="95" y1="150" x2="95" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="500" y1="180" x2="180" y2="210" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="95" y1="180" x2="95" y2="130" stroke="#333" stroke-width="1" stroke-dasharray="3,3" />

<text x="655" y="205" font-size="10" fill="#666">periodic sync</text>

<line x1="500" y1="210" x2="640" y2="210" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />

<line x1="640" y1="210" x2="640" y2="240" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />

<line x1="640" y1="240" x2="380" y2="215" stroke="#999" stroke-width="1" stroke-dasharray="4,3" marker-end="url(#arrow2)" />

</svg>

### Extensions and Variants

#### Double DQN (DDQN)

Standard Q-learning's $\max$ operator uses the same network to both select and evaluate the best next action, causing systematic **overestimation bias** since noisy estimates are more likely to be selected when they are erroneously high. Double DQN decouples selection and evaluation:

$$y = r + \gamma Q\left(s', \arg\max_{a'} Q(s', a'; \theta); \theta^-\right)$$

The online network chooses the action; the target network evaluates it. This is a low-cost architectural change with measurable stability improvements in most benchmark tasks. [Inference: the magnitude of improvement is task-dependent and not guaranteed to be significant on every robotic control problem.]

#### Dueling DQN

Decomposes $Q(s,a)$ into a state-value stream $V(s)$ and an advantage stream $A(s,a)$:

$$Q(s, a) = V(s) + \left(A(s, a) - \frac{1}{|A|}\sum_{a'} A(s, a')\right)$$

This helps the network learn state values independent of action choice — useful in robotics states where most actions have similar consequences (e.g., far from any obstacle, the choice of which direction to nudge barely matters).

#### Prioritized Experience Replay (PER)

Rather than uniform sampling, transitions are sampled proportionally to their TD error magnitude, so the network trains more on surprising or high-error transitions. Importance-sampling weights correct for the resulting sampling bias in the loss.

#### Rainbow DQN

Combines Double DQN, Dueling architecture, PER, multi-step returns, distributional RL (C51), and Noisy Nets into a single agent, reported by DeepMind to outperform each individual component in Atari benchmarks. [Unverified: exact performance deltas are benchmark-specific and were measured on Atari 2600, not robotic manipulation or locomotion tasks.]

### Application to Robotics

#### Discretizing Continuous Action Spaces

Q-learning natively assumes discrete $A$. Robotic joints and end-effectors are continuous, so practitioners either:

1. **Discretize** each control dimension into bins (e.g., velocity commands in $\{-1, -0.5, 0, 0.5, 1\}$ m/s), which suffers combinatorial blowup with degrees of freedom (DOF) — a 7-DOF arm with 5 bins per joint yields $5^7 \approx 78{,}125$ discrete actions.
2. **Restrict** Q-learning to inherently discrete decision layers: gripper open/close, gait selection (walk/trot/stand), waypoint selection in a topological map, or task-level action selection in hierarchical RL, while a lower-level continuous controller (PID, MPC, or a policy-gradient method) executes the chosen discrete action.

For genuinely continuous control, actor-critic methods (DDPG, TD3, SAC) extend the Q-learning critic concept with a separate actor network, avoiding the discretization problem entirely.

#### Reward Shaping for Robotic Tasks

Sparse terminal rewards (task success = +1, else 0) make Q-learning slow to converge on physical robots due to expensive real-world sample collection. Common practice:

- Dense shaping rewards (negative distance-to-goal, energy penalties, smoothness penalties on joint jerk).
- Potential-based reward shaping to preserve optimal policy invariance: $F(s,a,s') = \gamma\Phi(s') - \Phi(s)$.
- Domain randomization combined with sim-to-real transfer, since tabular and even deep Q-learning typically require far more environment interactions than are feasible to collect on physical hardware.

#### Sample Efficiency Considerations

**Key Points**

- Q-learning is comparatively sample-inefficient versus model-based RL, which is a major constraint for physical robots where each rollout costs real time, wear, and safety risk.
- Simulation-first training (e.g., in Isaac Gym, MuJoCo, or PyBullet) followed by sim-to-real transfer is the dominant practical workflow for value-based robotic RL.
- Off-policy nature of Q-learning permits offline RL variants (e.g., Conservative Q-Learning, CQL) that learn entirely from logged robot demonstration data without further environment interaction, reducing physical trial risk.

### Worked Example: Grid-World Mobile Robot Navigation

Consider a differential-drive robot navigating a $5 \times 5$ discretized occupancy grid to reach a goal cell while avoiding obstacle cells, with actions $A = \{\text{up, down, left, right}\}$.

```mermaid
flowchart LR
    S0["Start (0,0)"] -->|action: right, r=-1| S1["(0,1)"]
    S1 -->|action: right, r=-1| S2["(0,2)"]
    S2 -->|action: down, r=-1| S3["(1,2)"]
    S3 -->|action: down, r=-1| S4["(2,2)"]
    S4 -->|action: right, r=+10| G["Goal (2,3)"]
    S1 -.->|obstacle penalty, r=-5| OB["Obstacle (0,3)"]
```

With $\alpha = 0.1$, $\gamma = 0.9$, and $\epsilon$-greedy exploration ($\epsilon$ decaying from 1.0 to 0.05), the update after taking action `right` from $(2,2)$ into the goal:

$$Q((2,2), \text{right}) \leftarrow Q((2,2), \text{right}) + 0.1\left[10 + 0.9 \cdot \max_{a'} Q(G, a') - Q((2,2), \text{right})\right]$$

Since $G$ is terminal, $\max_{a'} Q(G, a') = 0$, simplifying the update to propagate the terminal reward backward through the table across episodes until $Q$ converges toward $Q^*$.

### Minimal DQN Implementation Pattern (PyTorch-style)

```python
import torch
import torch.nn as nn
import random
from collections import deque

class QNetwork(nn.Module):
    def __init__(self, state_dim, action_dim):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(state_dim, 128), nn.ReLU(),
            nn.Linear(128, 128), nn.ReLU(),
            nn.Linear(128, action_dim)
        )
    def forward(self, x):
        return self.net(x)

class ReplayBuffer:
    def __init__(self, capacity=100_000):
        self.buffer = deque(maxlen=capacity)
    def push(self, s, a, r, s_next, done):
        self.buffer.append((s, a, r, s_next, done))
    def sample(self, batch_size):
        return random.sample(self.buffer, batch_size)

def td_target(reward, next_state, done, target_net, gamma=0.99):
    with torch.no_grad():
        max_q = target_net(next_state).max(dim=1, keepdim=True)[0]
        return reward + gamma * max_q * (1 - done)
```

**Key Points**

- The target network call is wrapped in `torch.no_grad()` since gradients should not flow through the bootstrap target — this is a common source of training instability bugs if omitted.
- Actual behavior of this pattern (convergence speed, stability) may vary depending on hyperparameters, network initialization, reward scale, and the specific robotic task's state distribution.

### Limitations of Value-Based Methods in Robotics

- **Continuous action spaces**: fundamentally awkward without discretization or extension to continuous variants (e.g., NAF — Normalized Advantage Functions).
- **Overestimation bias**: partially mitigated by Double DQN but not eliminated.
- **Non-stationarity under safety constraints**: standard Q-learning has no native mechanism to enforce hard safety constraints during exploration, which is critical when a physical robot can damage itself or its environment — safe RL variants (e.g., constrained MDPs, shielding) are typically layered on top.
- **Partial observability**: raw Q-learning assumes the Markov property holds on the observed state; robots with noisy or occluded sensors (partial observability) often require recurrent architectures (DRQN) or explicit belief-state estimation.

### Related Topics

- Deep Q-Networks (DQN) architecture and stabilization techniques
- Double DQN and Dueling DQN architectures
- Policy gradient methods (REINFORCE, PPO) as a contrasting paradigm
- Actor-critic methods (DDPG, TD3, SAC) for continuous robotic control
- Prioritized Experience Replay and distributional RL (C51, QR-DQN)
- Offline / batch reinforcement learning (Conservative Q-Learning) for learning from logged robot data
- Sim-to-real transfer and domain randomization
- Safe reinforcement learning and constrained MDPs for physical robot deployment
- Hierarchical reinforcement learning for combining discrete task selection with continuous low-level control
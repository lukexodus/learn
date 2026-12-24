## Markov Chains and Markov Decision Processes


### Overview

Markov chains and Markov Decision Processes (MDPs) provide the mathematical framework for modeling systems that evolve over discrete time steps under uncertainty, with the defining property that the future depends only on the present state, not on the full history that led there. Markov chains model passive state evolution with no external control; MDPs extend this by adding actions and rewards, forming the foundation for sequential decision-making under uncertainty — the basis of robot motion planning, task planning, and reinforcement learning. The Markov assumption introduced in Bayesian filtering is the same assumption underlying both frameworks here, formalized explicitly as a property of a stochastic process.

### Markov Chains

A Markov chain is a stochastic process $\{X_t\}$ over a state space $S$ satisfying the **Markov property**:

$$P(X_{t+1} = s' \mid X_t = s_t, X_{t-1} = s_{t-1}, \dots, X_0 = s_0) = P(X_{t+1} = s' \mid X_t = s_t)$$

This states that the probability of transitioning to any future state depends only on the current state, not on the sequence of states that preceded it.

**Transition model:** For a discrete state space, transitions are described by a transition probability matrix $T$, where $T_{ij} = P(X_{t+1} = j \mid X_t = i)$. Each row of $T$ sums to 1, since the process must transition to some state.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Idle: 0.7
    Idle --> Moving: 0.3
    Moving --> Moving: 0.6
    Moving --> Blocked: 0.2
    Moving --> Idle: 0.2
    Blocked --> Moving: 0.5
    Blocked --> Blocked: 0.5
```

*(Note: rendered here as state-diagram notation inside the required plaintext fence per this workflow's formatting rules; represents a 3-state robot behavior chain: Idle, Moving, Blocked.)*

**Example**

A simplified robot behavior model with states {Idle, Moving, Blocked} and transition matrix:

$$T = \begin{bmatrix} 0.7 & 0.3 & 0 \\ 0.2 & 0.6 & 0.2 \\ 0 & 0.5 & 0.5 \end{bmatrix}$$

If the robot starts Idle with certainty, $\pi_0 = [1, 0, 0]$, the state distribution after one step is $\pi_1 = \pi_0 T = [0.7, 0.3, 0]$, and after two steps $\pi_2 = \pi_1 T = [0.55, 0.39, 0.06]$ — the probability mass spreads across states as the chain evolves.

**Key Points**

- A **stationary distribution** $\pi$ satisfies $\pi = \pi T$ — a distribution that, once reached, is preserved by further transitions; many well-behaved (irreducible, aperiodic) Markov chains converge to a unique stationary distribution regardless of starting state
- Markov chains describe uncontrolled dynamics — there is no notion of an agent choosing actions to influence the transition; this is precisely what MDPs add
- Hidden Markov Models (HMMs) extend Markov chains by adding an observation layer where the true state is not directly visible, only a noisy observation of it — this is structurally the same setup as the Bayes filter's motion and measurement models, and HMM inference (the forward-backward algorithm, Viterbi algorithm) shares deep mathematical structure with Kalman/particle filtering

### Markov Decision Processes

An MDP extends a Markov chain by introducing **actions** (agent-controlled) and **rewards** (an objective signal), formalized as a tuple $(S, A, T, R, \gamma)$:

| Component | Meaning |
| --- | --- |
| $S$ | Set of states |
| $A$ | Set of actions available to the agent |
| $T(s' \mid s, a)$ | Transition probability of reaching $s'$ from $s$ under action $a$ |
| $R(s, a, s')$ | Reward received for that transition |
| $\gamma \in [0,1)$ | Discount factor, weighting future rewards relative to immediate ones |

The Markov property here extends to include the action: $P(s_{t+1} \mid s_t, a_t, s_{t-1}, a_{t-1}, \dots) = P(s_{t+1} \mid s_t, a_t)$ — the next state depends only on the current state and the action taken, not on history.

```mermaid
flowchart LR
    A["State s_t"] -->|"Agent chooses action a_t"| B["Environment transitions
    per T(s' | s_t, a_t)"]
    B --> C["New state s_t+1"]
    B --> D["Reward r_t = R(s_t, a_t, s_t+1)"]
    C -.->|next timestep| A
```

**Policy:** A policy $\pi(s)$ (deterministic) or $\pi(a \mid s)$ (stochastic) defines which action the agent takes in each state. The MDP objective is to find a policy maximizing expected cumulative discounted reward:

$$\mathbb{E}\left[\sum_{t=0}^{\infty} \gamma^t R(s_t, a_t, s_{t+1})\right]$$

### Value Functions and Bellman Equations

**State-value function** $V^\pi(s)$: expected cumulative reward starting from state $s$ and following policy $\pi$ thereafter.

$$V^\pi(s) = \mathbb{E}_\pi\left[\sum_{t=0}^{\infty} \gamma^t R(s_t, a_t, s_{t+1}) \,\middle|\, s_0 = s\right]$$

**Bellman expectation equation** (recursive decomposition of $V^\pi$):

$$V^\pi(s) = \sum_a \pi(a \mid s) \sum_{s'} T(s' \mid s, a)\left[R(s,a,s') + \gamma V^\pi(s')\right]$$

**Action-value function** $Q^\pi(s,a)$: expected cumulative reward from taking action $a$ in state $s$, then following $\pi$ thereafter.

$$Q^\pi(s,a) = \sum_{s'} T(s' \mid s,a)\left[R(s,a,s') + \gamma V^\pi(s')\right]$$

**Bellman optimality equation** (defines the optimal value function $V^*$, independent of any specific policy):

$$V^*(s) = \max_a \sum_{s'} T(s' \mid s,a)\left[R(s,a,s') + \gamma V^*(s')\right]$$

The optimal policy is then extracted greedily: $\pi^*(s) = \arg\max_a Q^*(s,a)$.

**Key Points**

- The Bellman equation's recursive structure — expressing the value of a state in terms of the values of successor states — is what enables dynamic-programming solution methods, since it avoids needing to enumerate every possible infinite trajectory explicitly
- The discount factor $\gamma$ serves two purposes: it makes infinite-horizon cumulative reward sums finite (mathematically necessary for convergence), and it encodes a preference for earlier rewards over later ones, appropriate for many robotics tasks where delayed completion has real cost
- $Q^*(s,a)$ is generally more directly useful for control than $V^*(s)$ alone, since $V^*(s)$ requires already knowing the transition model $T$ to extract a policy, whereas $Q^*(s,a)$ allows greedy action selection without needing $T$ at decision time

### Solving MDPs: Value Iteration

Value iteration computes $V^*$ by repeatedly applying the Bellman optimality update until convergence.

```python
import numpy as np

def value_iteration(states, actions, T, R, gamma=0.9, theta=1e-6):
    V = {s: 0.0 for s in states}
    while True:
        delta = 0
        for s in states:
            v_old = V[s]
            V[s] = max(
                sum(T[s][a][s_next] * (R[s][a][s_next] + gamma * V[s_next])
                    for s_next in states)
                for a in actions
            )
            delta = max(delta, abs(v_old - V[s]))
        if delta < theta:
            break

    # Extract optimal policy
    policy = {}
    for s in states:
        policy[s] = max(
            actions,
            key=lambda a: sum(T[s][a][s_next] * (R[s][a][s_next] + gamma * V[s_next])
                               for s_next in states)
        )
    return V, policy
```

**Output**

For a grid-world-style robot navigation MDP, value iteration converges to a value function where cells closer to a goal state hold higher values, and the extracted policy at each cell points along the direction of steepest value increase — effectively a "gradient" toward the goal induced by the reward structure.

Value iteration is guaranteed to converge to the unique optimal $V^*$ for a finite MDP with $\gamma < 1$, since the Bellman optimality operator is a contraction mapping under the max-norm.

### Solving MDPs: Policy Iteration

An alternative that alternates between full policy evaluation (solving $V^\pi$ exactly for the current policy) and policy improvement (acting greedily with respect to $V^\pi$), repeating until the policy stabilizes.

```mermaid
flowchart LR
    A[Initialize arbitrary policy pi] --> B["Policy Evaluation:
    solve V_pi exactly
    (linear system or iterative)"]
    B --> C["Policy Improvement:
    pi_new(s) = argmax_a Q_pi(s,a)"]
    C --> D{Policy
    changed?}
    D -->|Yes| B
    D -->|No| E[Optimal policy pi*]
```

[Inference] Policy iteration typically converges in fewer outer iterations than value iteration because each iteration fully solves the evaluation step exactly, though each such iteration is individually more expensive (solving a linear system of $|S|$ equations); the better choice between the two is generally problem-dependent, driven by state-space size and how expensive exact policy evaluation is relative to running additional value-iteration sweeps.

### Relevance to Robotics

**Key Points**

- Grid-based robot path planning under uncertain actuation (e.g., a mobile robot whose wheels may slip) is a canonical finite MDP: states are grid cells, actions are movement commands, and $T$ encodes the probability the robot actually ends up where commanded versus an adjacent cell
- MDPs assume the state is fully observable; when the true state is *not* directly observable (the robot only has noisy sensor readings, as in most real robotics), the appropriate generalization is a **Partially Observable MDP (POMDP)**, which folds in a belief-state representation similar to the Bayes filter's posterior — POMDPs are substantially harder to solve exactly, and approximate/point-based solvers are standard in practice
- Reinforcement learning methods (Q-learning, policy gradient methods, deep RL) solve MDPs where $T$ and/or $R$ are *unknown* and must be learned from interaction, in contrast to value/policy iteration above which assume the full MDP model is known in advance — this distinction (model-based planning vs. model-free learning) is a central organizing concept in sequential decision-making for robotics

### Common Pitfalls

- **Conflating $V(s)$ and $Q(s,a)$:** $V(s)$ evaluates a state under a fixed policy or optimally; $Q(s,a)$ evaluates a state-action pair — the distinction matters because policy extraction from $V$ alone requires the transition model, while $Q$ does not
- **Choosing $\gamma$ too close to 1 for problems with cyclic or infinite-horizon structure:** near-1 discount factors slow convergence of iterative solvers and can make the effective planning horizon impractically long for real-time robotics applications
- **Assuming full observability when the true problem is partially observable:** applying standard MDP solution methods directly to a robot with only noisy sensor data (a true POMDP) yields a policy that is optimal only under an incorrect full-observability assumption, and can perform poorly when deployed on the physically partially observable system
- **Ignoring that Bellman optimality convergence guarantees apply to finite, tabular state spaces:** continuous or very large state spaces require function approximation (as in deep reinforcement learning), which forfeits the exact convergence guarantees of tabular value/policy iteration

**Related Topics**

- Partially Observable Markov Decision Processes (POMDPs) and belief-space planning
- Reinforcement learning: Q-learning, policy gradients, and deep RL for robotics
- Hidden Markov Models and the forward-backward/Viterbi algorithms
- Dynamic programming foundations for sequential decision-making
- Motion planning algorithms (RRT, A*) as deterministic special cases of sequential decision problems
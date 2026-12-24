## Reinforcement Learning for Sequential Decisions


### Conceptual Foundation

Reinforcement Learning (RL) is a machine learning paradigm in which an agent learns to make **sequential decisions** by interacting with an environment, receiving feedback in the form of rewards, and iteratively improving its decision policy to maximize cumulative long-term reward. This distinguishes RL fundamentally from the supervised forecasting and risk-classification methods covered elsewhere: rather than learning a static mapping from features to a single prediction, RL learns a **policy** — a decision rule mapping observed states to actions — that accounts for how today's decision affects tomorrow's state and future reward opportunities.

This sequential, state-dependent structure makes RL a natural fit for core supply chain operational decisions that unfold repeatedly over time under uncertainty: inventory replenishment (how much to order each period, given current stock and demand uncertainty), dynamic pricing, vehicle routing and dispatch, and multi-echelon inventory coordination — problems where a myopic, single-period-optimal decision can be suboptimal once its downstream consequences (stockout risk, holding cost, bullwhip amplification) are accounted for.

### Key Points

- The standard RL problem is formalized as a **Markov Decision Process (MDP)**, defined by a tuple $(\mathcal{S}, \mathcal{A}, P, R, \gamma)$: a state space $\mathcal{S}$, action space $\mathcal{A}$, transition probability function $P(s'|s,a)$, reward function $R(s,a,s')$, and discount factor $\gamma \in [0,1)$ that weights future rewards relative to immediate ones.
- The agent seeks a **policy** $\pi(a|s)$ (a mapping, possibly stochastic, from states to actions) that maximizes the **expected discounted cumulative reward**:

$$V^{\pi}(s) = \mathbb{E}_{\pi}\left[\sum_{t=0}^{\infty} \gamma^t R(s_t, a_t, s_{t+1}) \,\Big|\, s_0 = s\right]$$

- The **Bellman equation** provides the recursive structure underlying most RL algorithms, expressing the value of a state in terms of immediate reward plus the discounted value of the resulting next state:

$$V^{\pi}(s) = \sum_{a} \pi(a|s) \sum_{s'} P(s'|s,a)\left[R(s,a,s') + \gamma V^{\pi}(s')\right]$$

- RL is distinguished from classical dynamic programming (which requires a fully known $P$ and $R$) by its ability to learn effective policies **directly from experience** (simulated or real interaction data) when the transition dynamics are unknown, complex, or analytically intractable — a common situation in realistic multi-echelon supply chain systems with nonlinear lead times, correlated demand, and capacity constraints.

### Formulating Supply Chain Problems as MDPs

**Inventory Replenishment as an MDP**

A canonical formulation for a single-echelon inventory replenishment problem:

- **State** $s_t$: current on-hand inventory, in-transit (pipeline) inventory, possibly recent demand history or forecast signals.
- **Action** $a_t$: order quantity for the current period.
- **Transition**: $s_{t+1}$ evolves based on the order arriving (after lead time), realized demand (typically stochastic, drawn from a demand distribution), and any backorder/lost-sale accounting.
- **Reward** $R(s_t, a_t)$: typically the negative of total cost incurred that period — holding cost + stockout/backorder penalty + ordering cost — so that maximizing cumulative reward is equivalent to minimizing cumulative cost.

This generalizes classical inventory theory (e.g., the $(s,S)$ policy, base-stock policies) which derive optimal ordering rules analytically under restrictive assumptions (e.g., stationary i.i.d. demand, linear costs); RL is particularly valuable when these assumptions break down — nonstationary demand, nonlinear or state-dependent costs, multiple correlated SKUs, or capacity/joint-replenishment constraints that defeat closed-form analytical solutions.

**Multi-Echelon Inventory Coordination**

Extending to a multi-echelon (multi-tier) network, the state space expands to include inventory positions at each echelon (retailer, distribution center, factory), and the action space becomes a vector of replenishment decisions across echelons. This directly connects to the **bullwhip effect** — the well-documented phenomenon where independently-optimized, locally-myopic ordering decisions at each echelon amplify demand variance upstream — and multi-agent or centrally-coordinated RL policies are an active area of application aimed at learning replenishment policies that dampen this amplification relative to naive local heuristics.

**Example — Simplified Single-Echelon MDP:**

A retailer's state is on-hand inventory $I_t \in \{0, 1, \dots, 50\}$. Each period, demand $D_t \sim \text{Poisson}(10)$ is realized. The action is order quantity $a_t \in \{0, 5, 10, 15, 20\}$, arriving after a 1-period lead time. Reward is $R_t = -[h \cdot \max(I_t - D_t, 0) + p \cdot \max(D_t - I_t, 0) + c \cdot a_t]$, where $h$ is unit holding cost, $p$ is unit stockout penalty, and $c$ is unit ordering cost. An RL agent trained on many simulated episodes of this system learns a policy $\pi(a|I_t)$ that approximates or potentially improves upon a classical base-stock policy, particularly once complications like a stochastic (rather than fixed) lead time or a correlated multi-SKU capacity constraint are introduced, which break the classical model's closed-form optimality guarantees.

### Core RL Algorithm Families

**Value-Based Methods**

- **Q-Learning**: learns the **action-value function** $Q(s,a)$ — the expected cumulative reward of taking action $a$ in state $s$ and following the optimal policy thereafter — via the update rule:

$$Q(s,a) \leftarrow Q(s,a) + \alpha\left[R + \gamma \max_{a'} Q(s',a') - Q(s,a)\right]$$

Q-Learning is **off-policy** (it learns the optimal policy's value regardless of the exploration policy actually being followed) and works directly with tabular $Q(s,a)$ values for small, discrete state-action spaces.

- **Deep Q-Networks (DQN)**: replace the tabular $Q$-table with a neural network function approximator $Q(s,a;\theta)$, enabling application to large or continuous state spaces (e.g., inventory states across many SKUs) that would be intractable to represent as an explicit table, using techniques such as **experience replay** and a **target network** to stabilize training (Mnih et al., 2015).

**Policy-Based and Actor-Critic Methods**

- **Policy Gradient methods (REINFORCE)**: directly parameterize and optimize the policy $\pi(a|s;\theta)$ via gradient ascent on expected reward, useful when the action space is continuous (e.g., a continuous order quantity or price) where value-based methods requiring a $\max_a$ operation become awkward.
- **Actor-Critic methods (A2C, A3C)**: combine a policy network (actor) with a value function estimator (critic) that reduces the variance of the policy gradient estimate, generally improving training stability and sample efficiency relative to pure policy gradient methods.
- **Proximal Policy Optimization (PPO)**: a widely-used, comparatively stable and sample-efficient policy-gradient variant that constrains the policy update step size to avoid destructively large updates, and has become a common default choice across many practical RL applications due to its relative robustness to hyperparameter choices. [Inference] Whether PPO or an alternative algorithm performs best for a specific supply chain MDP is empirically dependent on the problem's state/action space characteristics and should be validated rather than assumed.

**Multi-Agent Reinforcement Learning (MARL)**

Since multi-echelon supply chains involve multiple decision-making entities (each echelon or firm potentially optimizing its own local objective), **MARL** extends single-agent RL to settings with multiple simultaneously-learning agents, connecting directly to the non-cooperative game-theoretic concepts underlying bargaining and contract design: MARL can be used to study whether independently-learning echelon agents converge to a Nash equilibrium-like outcome, and whether that outcome is close to or far from the channel-coordinated optimum — providing a computational, learning-based complement to the analytical contract-design approach to studying decentralization inefficiency.

```mermaid
flowchart TD
    A[Formulate problem as MDP: define state, action, reward, transition] --> B{State/action space size?}
    B -->|Small, discrete| C[Tabular Q-Learning]
    B -->|Large or continuous| D{Continuous action space?}
    D -->|Yes| E[Policy gradient or Actor-Critic: PPO, A2C]
    D -->|No, discrete but large| F[Deep Q-Network with function approximation]
    C --> G[Train via simulated episodes: agent-environment interaction loop]
    E --> G
    F --> G
    G --> H[Evaluate learned policy against classical baseline: base-stock, s-S policy]
    H --> I{Multiple interacting decision-makers?}
    I -->|Yes| J[Extend to Multi-Agent RL: study convergence vs channel-optimal benchmark]
    I -->|No| K[Deploy single-agent policy with continued monitoring]
```

### Python Implementation Pattern (Simplified Q-Learning for Inventory Control)

```python
import numpy as np

class InventoryEnv:
    def __init__(self, max_inventory=50, demand_lambda=10, h=1, p=5, c=2):
        self.max_inventory = max_inventory
        self.demand_lambda = demand_lambda
        self.h, self.p, self.c = h, p, c
        self.reset()

    def reset(self):
        self.inventory = 20
        return self.inventory

    def step(self, order_qty):
        demand = np.random.poisson(self.demand_lambda)
        available = self.inventory + order_qty
        sold = min(available, demand)
        holding_cost = self.h * max(available - demand, 0)
        stockout_cost = self.p * max(demand - available, 0)
        order_cost = self.c * order_qty
        reward = -(holding_cost + stockout_cost + order_cost)
        self.inventory = min(max(available - demand, 0), self.max_inventory)
        return self.inventory, reward

actions = [0, 5, 10, 15, 20]
n_states = 51
Q = np.zeros((n_states, len(actions)))

alpha, gamma, epsilon = 0.1, 0.95, 0.1
env = InventoryEnv()

for episode in range(5000):
    state = env.reset()
    for t in range(50):
        if np.random.rand() < epsilon:
            action_idx = np.random.randint(len(actions))
        else:
            action_idx = np.argmax(Q[state])

        next_state, reward = env.step(actions[action_idx])
        Q[state, action_idx] += alpha * (
            reward + gamma * np.max(Q[next_state]) - Q[state, action_idx]
        )
        state = next_state

learned_policy = [actions[np.argmax(Q[s])] for s in range(n_states)]
print("Learned order quantity by inventory level (sample):", learned_policy[:10])
```

For production-scale problems, dedicated RL libraries (e.g., `Stable-Baselines3`, `RLlib`) implementing DQN, PPO, and other algorithms with proper vectorized environments and hyperparameter tuning infrastructure are standard rather than hand-rolled tabular Q-learning; specific library APIs and defaults should be verified against current documentation, as this remains an actively developed software area.

### Comparison to Related Techniques

| Aspect | Reinforcement Learning | Classical Inventory Theory (base-stock, (s,S)) | Supervised ML Forecasting |
| --- | --- | --- | --- |
| Handles sequential decision consequences | Yes, explicitly | Yes, but under restrictive analytical assumptions | No (single-period prediction only) |
| Requires known transition dynamics | No (learns from experience/simulation) | Yes (assumes specific demand distribution) | Not applicable |
| Handles nonstationary/complex dynamics | Yes, in principle | Limited (breaks closed-form optimality) | Depends on retraining cadence |
| Interpretability of resulting policy | Generally low (especially deep RL) | High (explicit threshold rule) | Moderate (with SHAP-type tooling) |
| Sample efficiency | Often requires large volumes of simulated experience | Not applicable (analytical solution) | Depends on data volume |

### Practical Considerations and Limitations

- **Simulation-reality gap**: RL agents are typically trained in a simulated environment (since real-world trial-and-error on live inventory/pricing decisions is costly and risky); if the simulator's assumed demand distribution, lead time behavior, or cost structure diverges materially from real-world dynamics, the learned policy may transfer poorly to production — a well-documented **sim-to-real gap** challenge that is not unique to supply chain applications but is particularly consequential given the financial cost of poor inventory decisions.
- **Sample efficiency and training cost**: many RL algorithms, particularly deep RL variants, require large numbers of simulated episodes to converge to a good policy; this is generally feasible for supply chain problems (where simulation is cheap relative to, say, robotics) but hyperparameter tuning and training infrastructure still represent a nontrivial implementation investment relative to deploying a classical analytical policy.
- **Interpretability and stakeholder trust**: a learned deep RL policy is generally a black-box neural network mapping states to actions, which can face practical adoption resistance from supply chain planners accustomed to interpretable threshold-based rules (e.g., "reorder when inventory drops below X"); techniques for extracting interpretable approximations of learned RL policies, or constraining the policy class to remain interpretable (e.g., learning optimal thresholds for a parameterized $(s,S)$-style policy rather than an unconstrained neural network), are active practical mitigations.
- **Non-stationarity and continual learning**: real supply chain environments evolve (new products, shifting demand patterns, changing cost structures), meaning a policy trained and frozen at one point in time can become stale; this motivates either periodic retraining pipelines or online/continual learning approaches, though the latter introduces additional complexity in ensuring stable, safe policy updates in a live operational setting. [Unverified: the appropriate retraining or online-learning cadence is highly context-dependent and cannot be generalized into a single rule.]

### Related Topics

- Machine Learning for Forecasting and Risk Prediction (supervised learning foundation feeding RL state representations)
- Multi-Agent Reinforcement Learning and connections to non-cooperative game theory
- Classical inventory theory: $(s,S)$ policies, base-stock policies, and the newsvendor model
- Bullwhip effect analysis and multi-echelon inventory coordination
- Contract Design Models and Mechanism Design (analytical alternative to learned coordination)
- Simulation-based optimization and digital twin architectures for supply chain decision systems
- Dynamic pricing and revenue management via sequential decision models
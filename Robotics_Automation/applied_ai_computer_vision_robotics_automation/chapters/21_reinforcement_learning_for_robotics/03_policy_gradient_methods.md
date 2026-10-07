## Policy Gradient Methods


### Overview

Policy gradient methods directly parameterize a policy $\pi_\theta(a|s)$ and optimize its parameters $\theta$ via gradient ascent on expected return, rather than learning a value function and deriving a policy from it indirectly. Where an action-value method such as Q-learning requires discretizing continuous action spaces, policy gradient methods output continuous action distributions natively, which makes them the dominant family for robotic manipulation, locomotion, and other continuous-control tasks with high-dimensional actuator spaces.

### Core Formalism

#### The Policy Optimization Objective

Given a stochastic policy $\pi_\theta(a|s)$, the objective is to maximize expected discounted return:

$$J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_{t=0}^{T} \gamma^t r_t\right]$$

where $\tau = (s_0, a_0, s_1, a_1, \ldots)$ is a trajectory sampled by running $\pi_\theta$ in the environment.

#### The Policy Gradient Theorem

The central result underlying all policy gradient algorithms is that the gradient of $J(\theta)$ can be computed without differentiating through the (often unknown or non-differentiable) environment dynamics:

$$\nabla_\theta J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_{t=0}^{T} \nabla_\theta \log \pi_\theta(a_t|s_t) \, G_t\right]$$

where $G_t = \sum_{k=t}^{T} \gamma^{k-t} r_k$ is the return from timestep $t$. This is significant for robotics because contact dynamics, friction, and actuator response are frequently non-differentiable or unmodeled, yet the policy gradient theorem requires only the ability to sample trajectories and evaluate log-probabilities of chosen actions, not a differentiable simulator.

**Key Points**

- The $\nabla_\theta \log \pi_\theta(a_t|s_t)$ term is the "score function" — it points in the direction that increases the probability of the action taken.
- Multiplying by $G_t$ means actions from high-return trajectories get reinforced (probability increased) and actions from low-return trajectories get suppressed.
- This is fundamentally a Monte Carlo gradient estimator, which is unbiased but has high variance.

### REINFORCE: The Foundational Algorithm

REINFORCE (Williams, 1992) is the direct application of the policy gradient theorem using full-episode Monte Carlo returns.

```mermaid
flowchart TD
    A["Initialize policy parameters θ"] --> B["Roll out full episode using π_θ"]
    B --> C["Compute returns G_t for each timestep"]
    C --> D["Compute gradient estimate: sum ∇log π_θ(a_t|s_t) * G_t"]
    D --> E["Update θ via gradient ascent"]
    E --> B
```

#### Baseline Subtraction for Variance Reduction

Raw returns $G_t$ produce high-variance gradient estimates, since $G_t$'s scale depends on arbitrary reward normalization and episode length. Subtracting a state-dependent baseline $b(s_t)$ reduces variance without introducing bias, because $\mathbb{E}[\nabla_\theta \log \pi_\theta(a_t|s_t) \, b(s_t)] = 0$:

$$\nabla_\theta J(\theta) = \mathbb{E}_\tau\left[\sum_{t} \nabla_\theta \log \pi_\theta(a_t|s_t) \left(G_t - b(s_t)\right)\right]$$

The most common baseline choice is an estimate of the state-value function $V(s_t)$, giving the **advantage function** $A(s_t, a_t) = G_t - V(s_t)$, which measures how much better an action performed relative to the average action from that state.

**Key Points**

- REINFORCE requires complete episode rollouts before any update, which is sample-inefficient and problematic for long-horizon or continuing robotic tasks (e.g., a legged robot walking indefinitely).
- On-policy: data must be discarded after each policy update, since the gradient estimator is only valid for the policy that generated the data.

### Actor-Critic Methods

Actor-critic architectures replace the Monte Carlo return $G_t$ with a bootstrapped estimate from a learned value function (the "critic"), reducing variance at the cost of some bias, and enabling updates from partial trajectories rather than requiring full episodes.

#### Architecture

- **Actor**: the policy network $\pi_\theta(a|s)$, updated via the policy gradient using the critic's advantage estimate.
- **Critic**: a value network $V_\phi(s)$ (or $Q_\phi(s,a)$), trained via TD learning to predict returns.

$$\delta_t = r_t + \gamma V_\phi(s_{t+1}) - V_\phi(s_t)$$



$$\nabla_\theta J(\theta) \approx \nabla_\theta \log \pi_\theta(a_t|s_t) \, \delta_t$$

#### Actor-Critic Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Actor-Critic Architecture (svg_diagram)</text>
<rect x="40" y="70" width="170" height="70" rx="6" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="125" y="98" text-anchor="middle" font-size="13" fill="#1a1a1a">Robot Environment</text>
<text x="125" y="118" text-anchor="middle" font-size="11" fill="#555">s_t, r_t, s_t+1</text>
<rect x="270" y="30" width="170" height="70" rx="6" fill="#fef7e0" stroke="#f9ab00" stroke-width="1.5" />
<text x="355" y="58" text-anchor="middle" font-size="13" fill="#1a1a1a">Actor π_θ(a|s)</text>
<text x="355" y="78" text-anchor="middle" font-size="11" fill="#555">outputs action a_t</text>
<rect x="270" y="150" width="170" height="70" rx="6" fill="#e6f4ea" stroke="#34a853" stroke-width="1.5" />
<text x="355" y="178" text-anchor="middle" font-size="13" fill="#1a1a1a">Critic V_φ(s)</text>
<text x="355" y="198" text-anchor="middle" font-size="11" fill="#555">computes TD error δ_t</text>
<rect x="500" y="100" width="160" height="70" rx="6" fill="#fce8e6" stroke="#ea4335" stroke-width="1.5" />
<text x="580" y="128" text-anchor="middle" font-size="13" fill="#1a1a1a">Update Rules</text>
<text x="580" y="148" text-anchor="middle" font-size="11" fill="#555">θ ← θ + α·δ·∇logπ</text>
<text x="580" y="163" text-anchor="middle" font-size="11" fill="#555">φ ← φ + β·δ·∇V</text>
<line x1="210" y1="90" x2="270" y2="65" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="210" y1="120" x2="270" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="440" y1="65" x2="500" y2="125" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="440" y1="185" x2="500" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="355" y1="100" x2="355" y2="150" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
<line x1="355" y1="30" x2="355" y2="10" stroke="#333" stroke-width="0" />
</svg>

### Generalized Advantage Estimation (GAE)

GAE interpolates between the high-bias, low-variance one-step TD advantage and the low-bias, high-variance Monte Carlo advantage using a parameter $\lambda \in [0,1]$:

$$\hat{A}_t^{\text{GAE}(\gamma,\lambda)} = \sum_{l=0}^{\infty} (\gamma\lambda)^l \delta_{t+l}$$

$\lambda = 0$ recovers the one-step TD advantage (low variance, high bias); $\lambda = 1$ recovers the full Monte Carlo advantage (high variance, low bias). GAE is standard in modern policy gradient implementations, including PPO and TRPO, because it lets practitioners tune this bias-variance tradeoff directly.

### Trust Region and Proximal Methods

#### The Problem: Destructive Policy Updates

Naive policy gradient ascent can take steps too large in parameter space, causing catastrophic performance collapse — especially damaging in robotics where a bad policy update deployed on physical hardware can cause unsafe or destructive actions.

#### Trust Region Policy Optimization (TRPO)

TRPO constrains each update so the new policy does not diverge too far from the old policy, measured via KL divergence:

$$\max_\theta \, \mathbb{E}\left[\frac{\pi_\theta(a|s)}{\pi_{\theta_{\text{old}}}(a|s)} A^{\pi_{\theta_{\text{old}}}}(s,a)\right] \quad \text{subject to} \quad \mathbb{E}\left[D_{KL}(\pi_{\theta_{\text{old}}} \| \pi_\theta)\right] \leq \delta$$

This constrained optimization is solved via conjugate gradient and a line search, which is computationally expensive per update.

#### Proximal Policy Optimization (PPO)

PPO simplifies TRPO's hard constraint into a soft penalty via a clipped surrogate objective, avoiding the need for second-order optimization:

$$L^{\text{CLIP}}(\theta) = \mathbb{E}_t\left[\min\left(r_t(\theta) \hat{A}_t, \; \text{clip}(r_t(\theta), 1-\epsilon, 1+\epsilon)\hat{A}_t\right)\right]$$

where $r_t(\theta) = \dfrac{\pi_\theta(a_t|s_t)}{\pi_{\theta_{\text{old}}}(a_t|s_t)}$ is the probability ratio, and $\epsilon$ (typically 0.1–0.2) bounds how far the new policy's action probability can move relative to the old policy in a single update. PPO has become a de facto standard in robotics RL — including major sim-to-real locomotion and manipulation results — due to its stability, simplicity relative to TRPO, and compatibility with parallelized simulation.

**Key Points**

- The clipping removes the incentive to push $r_t(\theta)$ far outside $[1-\epsilon, 1+\epsilon]$, which bounds the effective step size implicitly.
- PPO is typically run with multiple epochs of minibatch gradient updates on the same batch of collected rollouts, improving sample efficiency over vanilla policy gradient while remaining on-policy overall.
- Actual stability and sample efficiency in a given robotic task may vary depending on reward scaling, network architecture, and hyperparameters such as $\epsilon$, batch size, and GAE's $\lambda$.

### Continuous Action Parameterization

For robotics, $\pi_\theta(a|s)$ is typically a Gaussian (or squashed Gaussian) distribution over continuous joint torques, velocities, or end-effector deltas:

$$\pi_\theta(a|s) = \mathcal{N}\big(\mu_\theta(s), \, \sigma_\theta(s)^2\big)$$

The network outputs the mean $\mu_\theta(s)$ (and often a state-independent or state-dependent log-standard-deviation), and actions are sampled then optionally passed through a $\tanh$ squashing function to bound them within actuator limits. Squashing requires a corresponding change-of-variables correction to the log-probability used in the gradient computation.

### Deterministic Policy Gradients

For continuous control where full stochastic exploration is unnecessary or computationally wasteful, **Deterministic Policy Gradient (DPG)** methods learn a deterministic policy $\mu_\theta(s)$ paired with a Q-critic, using the gradient:

$$\nabla_\theta J(\theta) = \mathbb{E}_s\left[\nabla_a Q_\phi(s, a)\big|_{a=\mu_\theta(s)} \, \nabla_\theta \mu_\theta(s)\right]$$

This underlies **DDPG (Deep Deterministic Policy Gradient)**, which combines DPG with DQN-style experience replay and target networks, and its refinement **TD3 (Twin Delayed DDPG)**, which addresses DDPG's overestimation bias via twin critic networks (taking the minimum of two Q-estimates), delayed policy updates, and target policy smoothing (adding noise to target actions to prevent exploitation of sharp Q-function errors).

### Maximum Entropy Policy Gradients: Soft Actor-Critic (SAC)

SAC augments the standard RL objective with an entropy bonus, encouraging exploration and preventing premature convergence to suboptimal deterministic behavior:

$$J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_t \gamma^t \big(r_t + \alpha_{\text{ent}} \mathcal{H}(\pi_\theta(\cdot|s_t))\big)\right]$$

where $\mathcal{H}$ is the policy's entropy and $\alpha_{\text{ent}}$ is a temperature coefficient (often learned automatically to match a target entropy). SAC is off-policy, uses twin Q-critics similar to TD3, and is widely used in robotic manipulation research due to strong sample efficiency and robustness to hyperparameter choices relative to on-policy alternatives. [Inference: relative sample-efficiency rankings between SAC, TD3, and PPO are task- and implementation-dependent, and published comparisons vary across benchmark suites.]

### Comparison of Major Algorithms

| Algorithm | On/Off-Policy | Action Space | Key Mechanism |
| --- | --- | --- | --- |
| REINFORCE | On-policy | Discrete/Continuous | Monte Carlo return, no critic |
| A2C/A3C | On-policy | Discrete/Continuous | Synchronous/async actor-critic |
| TRPO | On-policy | Discrete/Continuous | KL-constrained trust region |
| PPO | On-policy | Discrete/Continuous | Clipped surrogate objective |
| DDPG | Off-policy | Continuous only | Deterministic policy + Q-critic |
| TD3 | Off-policy | Continuous only | Twin critics, delayed updates |
| SAC | Off-policy | Continuous only | Maximum entropy objective |

### Application to Robotics

#### Simulation-to-Reality Pipeline

Policy gradient training for robotics is almost universally conducted in massively parallel simulation (e.g., Isaac Gym, MuJoCo with vectorized environments, Brax) before transfer to physical hardware, since PPO and SAC still require millions of environment steps to converge on realistic manipulation or locomotion tasks. Domain randomization — varying friction, mass, sensor noise, and visual appearance across parallel simulation instances during training — is commonly used to close the sim-to-real gap.

#### Reward Engineering for Continuous Control

Typical robotic reward terms combined into a single scalar:

- Task progress (e.g., negative distance to target pose)
- Action smoothness / energy penalty (negative squared torque or joint jerk)
- Survival bonus (per-timestep constant reward for legged robots remaining upright)
- Contact/collision penalties

**Key Points**

- Reward scale directly impacts gradient magnitude and training stability; practitioners commonly normalize returns or use reward scaling wrappers.
- Poorly shaped rewards can produce reward hacking, where the policy exploits unintended shortcuts in the reward function rather than solving the intended task.

#### Safety Considerations

Because policy gradient exploration involves sampling from a stochastic distribution, physical deployment during training risks unsafe actions. Common mitigations include training entirely in simulation before any physical rollout, action-space clipping to safe torque/velocity limits, and layering learned policies underneath a low-level safety controller or emergency-stop mechanism that can override network output.

### Worked Example: PPO Update Step (Pseudocode)

```python
# Given a batch of rollout data: states, actions, old_log_probs, advantages, returns
for epoch in range(num_epochs):
    for batch in minibatches(states, actions, old_log_probs, advantages, returns):
        s, a, old_logp, adv, ret = batch

        new_logp = policy.log_prob(a, s)
        ratio = torch.exp(new_logp - old_logp)

        clipped_ratio = torch.clamp(ratio, 1 - eps, 1 + eps)
        policy_loss = -torch.min(ratio * adv, clipped_ratio * adv).mean()

        value_pred = critic(s)
        value_loss = ((value_pred - ret) ** 2).mean()

        entropy_bonus = policy.entropy(s).mean()

        loss = policy_loss + c1 * value_loss - c2 * entropy_bonus
        loss.backward()
        optimizer.step()
```

**Key Points**

- The entropy bonus term ($c_2 \cdot \text{entropy}$) encourages continued exploration and is a standard regularizer in PPO implementations, distinct from SAC's entropy-augmented objective which is built directly into the reward.
- Actual convergence behavior of this loop depends on network architecture, advantage normalization, and environment reward structure, and may vary across robotic task implementations.

### Limitations

- **Sample inefficiency**: on-policy methods (REINFORCE, TRPO, PPO) discard data after each update, generally requiring more environment interactions than off-policy value-based or actor-critic alternatives.
- **Local optima and sensitivity to initialization**: gradient ascent on a non-convex objective offers no global optimality guarantee.
- **Hyperparameter sensitivity**: learning rates, clipping ranges, GAE $\lambda$, and entropy coefficients often require task-specific tuning.
- **High-variance gradients**: even with baselines and GAE, Monte Carlo-derived gradient estimates retain variance that can slow convergence, particularly on long-horizon robotic tasks with sparse rewards.

### Related Topics

- Value-based methods and Q-learning as the contrasting paradigm
- Deep Deterministic Policy Gradient (DDPG) and TD3 in depth
- Soft Actor-Critic (SAC) architecture and entropy regularization
- Trust Region Policy Optimization (TRPO) mathematical derivation
- Generalized Advantage Estimation (GAE) and bias-variance tradeoffs
- Domain randomization and sim-to-real transfer techniques
- Reward shaping and reward hacking mitigation strategies
- Massively parallel simulation platforms (Isaac Gym, MuJoCo, Brax) for RL training
- Safe reinforcement learning for physical robot deployment
- Hierarchical and multi-task policy gradient methods
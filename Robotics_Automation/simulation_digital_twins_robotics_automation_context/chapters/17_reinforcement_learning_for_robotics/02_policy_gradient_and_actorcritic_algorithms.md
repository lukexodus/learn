## Policy gradient and actor-critic algorithms


### Overview

Policy gradient methods are a family of reinforcement learning algorithms that directly optimize a parameterized policy $\pi_\theta(a|s)$ by following the gradient of expected return with respect to the policy's parameters $\theta$, rather than first learning a value function and deriving a policy from it (as value-based methods like Q-learning do). Actor-critic algorithms combine policy gradient methods (the "actor," which selects actions) with learned value functions (the "critic," which evaluates them), and this combination underlies nearly every modern deep RL algorithm used for continuous robot control — PPO, SAC, TD3, and DDPG among them.

### Why Policy Gradients for Robotics

Robot control problems typically involve **continuous action spaces** — joint torques, velocities, or positions — where value-based methods that require finding $\arg\max_a Q(s,a)$ over the action space are awkward or intractable, since that maximization has no closed form over a continuous domain. Policy gradient methods sidestep this entirely by directly parameterizing and optimizing the policy itself, making them the dominant approach for continuous-control robotics tasks.

### The Policy Gradient Theorem

The core mathematical result underlying this family of methods is the **policy gradient theorem**, which gives an expression for the gradient of the expected return $J(\theta)$ with respect to the policy parameters $\theta$:

$$\nabla_\theta J(\theta) = \mathbb{E}_{\pi_\theta}\left[ \nabla_\theta \log \pi_\theta(a_t|s_t) \, Q^{\pi_\theta}(s_t, a_t) \right]$$

This expression is significant because it avoids needing to differentiate through the (often unknown or non-differentiable) environment dynamics — the gradient can be estimated purely from sampled trajectories, using only the log-probability of actions actually taken and an estimate of their value.

**Key Points**

- The intuition: increase the probability of actions that led to higher-than-expected return, decrease the probability of actions that led to lower-than-expected return.
- $Q^{\pi_\theta}(s_t, a_t)$ can be estimated in several ways — the actual sampled return (as in the REINFORCE algorithm), a learned value function (as in actor-critic methods), or various combinations, each trading off bias and variance differently.

### REINFORCE: The Foundational Algorithm

The simplest policy gradient algorithm, **REINFORCE**, estimates $Q^{\pi_\theta}(s_t,a_t)$ directly using the observed Monte Carlo return $G_t$ from each sampled trajectory:

$$\nabla_\theta J(\theta) \approx \frac{1}{N} \sum_{i=1}^{N} \sum_{t=0}^{T} \nabla_\theta \log \pi_\theta(a_t^{(i)}|s_t^{(i)}) \, G_t^{(i)}$$

**Key Points**

- REINFORCE is unbiased but suffers from high variance, since it relies on full-trajectory Monte Carlo returns, which can vary substantially between rollouts even under the same policy.
- A common variance-reduction technique subtracts a **baseline** $b(s_t)$ (commonly an estimate of $V^\pi(s_t)$) from the return, yielding the **advantage** $A(s_t,a_t) = G_t - b(s_t)$, without introducing bias, since $\mathbb{E}[\nabla_\theta \log \pi_\theta(a_t|s_t)] = 0$ for any state-only baseline.

### The Actor-Critic Architecture

Actor-critic methods address REINFORCE's high variance by learning a **critic** — typically a value function $V_\phi(s)$ or $Q_\phi(s,a)$ — alongside the **actor** (the policy $\pi_\theta$), using the critic to provide lower-variance value estimates in place of raw Monte Carlo returns.

```mermaid
flowchart TD
    A[Environment: state s_t] --> B[Actor: pi_theta s_t]
    B --> C[Sample action a_t]
    C --> D[Environment: reward r_t, next state s_t+1]
    D --> E[Critic: estimate V_phi s_t or Q_phi s_t, a_t]
    E --> F[Compute Advantage A = r_t + gamma V s_t+1 - V s_t]
    F --> G[Actor Update: gradient ascent on log pi times Advantage]
    F --> H[Critic Update: minimize TD error / value loss]
    G --> B
    H --> E
```

- **Actor update**: adjusts $\theta$ using the policy gradient, with the critic's estimate substituted for (or combined with) the raw return, typically via the **advantage function** $A(s_t,a_t) = Q(s_t,a_t) - V(s_t)$, which measures how much better a specific action was than the policy's average behavior in that state.
- **Critic update**: trained via temporal-difference (TD) learning, minimizing the squared TD error between its current estimate and a bootstrapped target (e.g., $r_t + \gamma V_\phi(s_{t+1})$).

This bootstrapping — using the critic's own estimate of future value rather than waiting for a full trajectory's actual return — trades some bias (since the critic's estimate is imperfect, especially early in training) for substantially reduced variance, generally improving sample efficiency relative to pure REINFORCE.

### Key Actor-Critic Algorithm Families

| Algorithm | Action space | Key mechanism | Notable characteristic |
| --- | --- | --- | --- |
| **A2C / A3C** (Advantage Actor-Critic) | Discrete or continuous | Synchronous/asynchronous parallel actors collecting experience | Early scalable actor-critic baseline |
| **PPO** (Proximal Policy Optimization) | Discrete or continuous | Clipped surrogate objective limiting policy update size | On-policy; widely used default due to training stability and simplicity |
| **DDPG** (Deep Deterministic Policy Gradient) | Continuous | Deterministic actor + off-policy Q-learning critic | One of the first successful deep RL methods for continuous control; sensitive to hyperparameters |
| **TD3** (Twin Delayed DDPG) | Continuous | Twin critics (reduces overestimation bias) + delayed actor updates + target policy smoothing | Addresses several known DDPG instabilities |
| **SAC** (Soft Actor-Critic) | Continuous | Maximum-entropy RL objective (reward + policy entropy bonus) | Off-policy; strong sample efficiency and exploration via entropy regularization |

### PPO: The Stability-Focused Default

**Proximal Policy Optimization (PPO)** has become a widely used default in robotics RL, largely due to its relative training stability and implementation simplicity compared to earlier policy gradient methods. Its core innovation is a **clipped surrogate objective** that limits how far a policy update can move from the previous policy in a single step:

$$L^{CLIP}(\theta) = \mathbb{E}_t \left[ \min\left( r_t(\theta) A_t, \; \text{clip}(r_t(\theta), 1-\epsilon, 1+\epsilon) A_t \right) \right]$$

where $r_t(\theta) = \frac{\pi_\theta(a_t|s_t)}{\pi_{\theta_{old}}(a_t|s_t)}$ is the probability ratio between the new and old policy. By clipping this ratio, PPO discourages updates that would change the policy too aggressively based on a single batch of data, addressing a key instability that affected earlier on-policy methods (like vanilla policy gradient and TRPO's more complex trust-region approach) while remaining far simpler to implement than TRPO.

### SAC: Entropy-Regularized Off-Policy Learning

**Soft Actor-Critic (SAC)** modifies the standard RL objective to maximize both expected return *and* policy entropy:

$$J(\theta) = \mathbb{E}_{\pi_\theta}\left[ \sum_t r_t + \alpha \, \mathcal{H}(\pi_\theta(\cdot|s_t)) \right]$$

where $\mathcal{H}$ is the entropy of the policy's action distribution and $\alpha$ is a temperature parameter controlling the exploration-exploitation trade-off. This entropy bonus explicitly rewards the policy for remaining stochastic, which improves exploration and has been shown to improve robustness in many continuous-control robotics benchmarks. Being off-policy (it reuses past experience via a replay buffer, unlike PPO's on-policy requirement for fresh data), SAC is often more sample-efficient — valuable when environment interaction is expensive, as it can be with real or high-fidelity simulated robots.

### On-Policy vs. Off-Policy Trade-offs

| Aspect | On-policy (e.g., PPO, A2C) | Off-policy (e.g., SAC, TD3, DDPG) |
| --- | --- | --- |
| Data usage | Must discard data after policy updates; cannot reuse old experience | Reuses past experience via a replay buffer |
| Sample efficiency | Generally lower | Generally higher |
| Training stability | Often more stable, especially with clipping (PPO) | Can be less stable without careful design (target networks, delayed updates) |
| Parallelization fit | Naturally suited to large-batch parallel simulation (many environments collecting fresh on-policy data simultaneously) | Also parallelizable, but benefit from parallel *simulation* is less central to their core sample-efficiency advantage |
| Common robotics fit | GPU-vectorized massively parallel training (e.g., Isaac Lab, MuJoCo Playground environments running thousands of parallel instances) | Real or expensive-to-sample environments where every interaction counts |

### Example: Minimal Actor-Critic Training Loop (conceptual)

```python
# Conceptual PPO-style actor-critic loop
for iteration in range(num_iterations):
    # 1. Collect trajectories under current policy (on-policy rollout)
    trajectories = collect_rollouts(env, policy=actor, n_steps=n_steps)

    # 2. Compute value estimates and advantages
    values = critic(trajectories.states)
    advantages = compute_gae(trajectories.rewards, values, gamma=0.99, lam=0.95)

    # 3. Actor update: clipped surrogate objective
    ratio = torch.exp(actor.log_prob(trajectories.actions, trajectories.states)
                       - trajectories.old_log_probs)
    clipped = torch.clamp(ratio, 1 - epsilon, 1 + epsilon)
    actor_loss = -torch.mean(torch.min(ratio * advantages, clipped * advantages))
    actor_optimizer.step(actor_loss)

    # 4. Critic update: minimize value prediction error
    critic_loss = torch.mean((critic(trajectories.states) - trajectories.returns) ** 2)
    critic_optimizer.step(critic_loss)
```

**Example**

- A common robotics benchmark task is quadruped or humanoid locomotion, where PPO trained across thousands of GPU-parallelized environments (e.g., in MuJoCo Playground or Isaac Lab) is a standard baseline, chosen specifically because its on-policy nature pairs naturally with the massively parallel rollout collection these platforms enable.
- For manipulation tasks with expensive or limited real-robot interaction, SAC's off-policy sample efficiency is often preferred over PPO, since it can extract more learning signal per environment interaction.

### Common Pitfalls

- **Using vanilla REINFORCE without a baseline for anything beyond toy problems** — the resulting gradient variance is typically too high for stable learning on nontrivial robotics tasks; at minimum a learned value-function baseline (i.e., a basic actor-critic setup) is standard practice.
- **Mismatching algorithm choice to environment interaction cost** — choosing an on-policy method like PPO for a setting where real-hardware interaction is scarce and expensive wastes valuable data (since on-policy methods generally cannot reuse old experience), whereas an off-policy method like SAC would extract more value from limited interaction.
- **Underestimating PPO's clip-range and hyperparameter sensitivity** — despite its reputation for stability relative to earlier methods, PPO's performance is still sensitive to choices like the clip parameter $\epsilon$, learning rate, and advantage estimation method (e.g., GAE parameters); default hyperparameters tuned for one task/environment often transfer poorly to a substantially different one.
- **Ignoring the interaction between entropy regularization and task reward scale** — in SAC, the entropy temperature $\alpha$ interacts with the scale of the reward function; a poorly scaled reward can cause the entropy term to dominate or become negligible, distorting the intended exploration-exploitation balance.
- **Treating actor-critic as inherently more sample-efficient without qualification** — the sample-efficiency benefit of actor-critic methods relative to pure policy gradient comes specifically from variance reduction via bootstrapping, not a free improvement; a poorly trained critic (e.g., early in training, or with insufficient capacity) can itself introduce harmful bias into the actor's updates.

**Related Topics**

- Markov decision processes and reinforcement learning fundamentals (the formal basis these algorithms optimize against)
- Generalized Advantage Estimation (GAE) and variance-reduction techniques in policy gradient methods
- Sim-to-real transfer and domain randomization for RL-trained robot policies
- GPU-vectorized RL training environments (MuJoCo Playground, Isaac Lab) and their fit with on-policy algorithms
- Value-based methods: Q-learning and deep Q-networks
- Hyperparameter tuning and training stability diagnostics for deep RL
## Actor-Critic Algorithms


### Overview

Actor-critic algorithms combine two learned components: an **actor**, which parameterizes and updates the policy, and a **critic**, which estimates a value function used to evaluate the actor's action choices. This hybrid structure sits between pure value-based methods (which derive a policy indirectly from a value function, requiring discrete actions for the max operator) and pure policy gradient methods (which use raw Monte Carlo returns as a high-variance learning signal). In robotics, actor-critic architectures are the dominant paradigm for continuous control because they support continuous action spaces natively while achieving better sample efficiency than pure policy gradient methods through bootstrapped value estimation.

### Foundational Structure

#### Why Two Networks

A pure policy gradient update uses the full Monte Carlo return $G_t$ as the learning signal:

$$\nabla_\theta J(\theta) = \mathbb{E}\left[\nabla_\theta \log \pi_\theta(a_t|s_t) \, G_t\right]$$

This estimator is unbiased but has high variance because $G_t$ depends on an entire stochastic trajectory. The critic addresses this by learning a value function $V_\phi(s)$ or $Q_\phi(s,a)$ that provides a lower-variance, bootstrapped estimate of expected return, replacing $G_t$ with a quantity derived from the critic.

#### The Advantage Function

Actor-critic methods typically use the **advantage function** as the learning signal rather than raw return or raw Q-values:

$$A^\pi(s,a) = Q^\pi(s,a) - V^\pi(s)$$

The advantage measures how much better action $a$ is compared to the average action at state $s$. Using advantage rather than raw Q-value centers the learning signal around zero, which further reduces gradient variance since actions are reinforced or suppressed relative to a baseline rather than in absolute terms.

**Key Points**

- The actor is trained to increase the log-probability of actions with positive advantage and decrease it for actions with negative advantage.
- The critic is trained via standard TD learning (regression toward a bootstrapped target), independent of the actor's gradient.
- Because the critic's own estimate is used to compute the actor's gradient, critic estimation errors propagate into policy updates — a bias-variance tradeoff inherent to all bootstrapped methods.

### Core Update Equations

#### Critic Update (TD Learning)

The critic minimizes squared TD error against a bootstrapped target:

$$\delta_t = r_t + \gamma V_\phi(s_{t+1}) - V_\phi(s_t)$$



$$\phi \leftarrow \phi + \beta \, \delta_t \, \nabla_\phi V_\phi(s_t)$$

#### Actor Update (Policy Gradient with Critic Signal)

$$\theta \leftarrow \theta + \alpha \, \delta_t \, \nabla_\theta \log \pi_\theta(a_t|s_t)$$

Here $\delta_t$ serves as an unbiased single-sample estimate of the advantage $A^\pi(s_t, a_t)$, since $\mathbb{E}[\delta_t] = \mathbb{E}[r_t + \gamma V^\pi(s_{t+1}) - V^\pi(s_t)] = A^\pi(s_t, a_t)$ when $V_\phi \approx V^\pi$.

#### Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Generic Actor-Critic Loop (svg_diagram)</text>
<rect x="30" y="130" width="160" height="70" rx="6" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="110" y="158" text-anchor="middle" font-size="13" fill="#1a1a1a">Environment</text>
<text x="110" y="178" text-anchor="middle" font-size="11" fill="#555">s_t → a_t → r_t, s_t+1</text>
<rect x="270" y="50" width="170" height="70" rx="6" fill="#fef7e0" stroke="#f9ab00" stroke-width="1.5" />
<text x="355" y="78" text-anchor="middle" font-size="13" fill="#1a1a1a">Actor π_θ(a|s)</text>
<text x="355" y="98" text-anchor="middle" font-size="11" fill="#555">samples action a_t</text>
<rect x="270" y="210" width="170" height="70" rx="6" fill="#e6f4ea" stroke="#34a853" stroke-width="1.5" />
<text x="355" y="238" text-anchor="middle" font-size="13" fill="#1a1a1a">Critic V_φ(s)</text>
<text x="355" y="258" text-anchor="middle" font-size="11" fill="#555">TD error δ_t</text>
<rect x="530" y="130" width="160" height="70" rx="6" fill="#fce8e6" stroke="#ea4335" stroke-width="1.5" />
<text x="610" y="158" text-anchor="middle" font-size="13" fill="#1a1a1a">Parameter Update</text>
<text x="610" y="178" text-anchor="middle" font-size="11" fill="#555">θ, φ ← +α,β·δ_t·∇</text>
<line x1="190" y1="150" x2="270" y2="95" stroke="#333" stroke-width="1.5" marker-end="url(#ac1)" />
<line x1="190" y1="175" x2="270" y2="240" stroke="#333" stroke-width="1.5" marker-end="url(#ac1)" />
<line x1="440" y1="90" x2="530" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#ac1)" />
<line x1="440" y1="245" x2="530" y2="175" stroke="#333" stroke-width="1.5" marker-end="url(#ac1)" />
<line x1="355" y1="120" x2="355" y2="210" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
</svg>

### Synchronous vs. Asynchronous Variants

#### A3C (Asynchronous Advantage Actor-Critic)

A3C runs multiple worker agents in parallel, each with its own copy of the environment and its own local gradients, asynchronously updating a shared global network. This parallelism decorrelates the training data across workers, serving a similar variance-reduction purpose to experience replay in value-based methods, without requiring a replay buffer. Each worker computes an $n$-step advantage estimate before applying its gradient to the global parameters.

#### A2C (Advantage Actor-Critic)

A2C is the synchronous counterpart: multiple environment workers step in lockstep, and gradients are averaged in a single batched update to the shared network. A2C is generally preferred in practice over A3C on GPU-accelerated infrastructure, since synchronous batched updates make better use of GPU parallelism than asynchronous CPU-bound workers, despite A3C being introduced first historically. [Inference: which variant is preferable is infrastructure-dependent; A3C's original motivation was CPU-only parallelism before GPU-vectorized simulators were common.]

```mermaid
flowchart TD
    G["Global Shared Network θ, φ"] --> W1["Worker 1: local env"]
    G --> W2["Worker 2: local env"]
    G --> W3["Worker N: local env"]
    W1 -->|gradients| U["Async/Sync Update"]
    W2 -->|gradients| U
    W3 -->|gradients| U
    U --> G
```

### Generalized Advantage Estimation in Actor-Critic

Single-step TD error $\delta_t$ is low-variance but biased if $V_\phi$ is inaccurate. GAE generalizes the advantage estimate by exponentially weighting multi-step TD errors:

$$\hat{A}_t^{\text{GAE}(\gamma,\lambda)} = \sum_{l=0}^{\infty} (\gamma\lambda)^l \delta_{t+l}$$

This is standard in modern actor-critic implementations (A2C, PPO, TRPO) since it allows tuning the bias-variance tradeoff via a single scalar $\lambda$, rather than being locked into either pure one-step TD ($\lambda=0$) or full Monte Carlo ($\lambda=1$).

### On-Policy vs. Off-Policy Actor-Critic Families

Actor-critic is an architectural pattern, not a single algorithm, and splits into two major families with different sample-efficiency and stability characteristics.

| Family | Examples | Data Usage | Action Space | Notes |
| --- | --- | --- | --- | --- |
| On-policy | A2C, A3C, TRPO, PPO | Discards data after each update | Discrete/Continuous | Generally more stable, less sample-efficient |
| Off-policy | DDPG, TD3, SAC | Replay buffer, reused | Continuous (mostly) | More sample-efficient, more hyperparameter-sensitive |

#### Off-Policy Actor-Critic: DDPG

DDPG pairs a deterministic actor $\mu_\theta(s)$ with a Q-critic $Q_\phi(s,a)$, trained off-policy from a replay buffer with target networks — directly borrowing DQN's stabilization mechanisms (refer to Deep Q-Networks: a second, slowly-updated copy of each network provides stable bootstrap targets). The actor is updated using the deterministic policy gradient:

$$\nabla_\theta J(\theta) = \mathbb{E}_s\left[\nabla_a Q_\phi(s,a)\big|_{a=\mu_\theta(s)} \nabla_\theta \mu_\theta(s)\right]$$

DDPG is known to be sensitive to hyperparameters and prone to Q-value overestimation, motivating TD3.

#### TD3 (Twin Delayed DDPG)

TD3 introduces three corrections to DDPG:

1. **Twin critics**: two independent Q-networks $Q_{\phi_1}, Q_{\phi_2}$; the minimum of the two is used as the bootstrap target, mitigating overestimation bias analogous to Double DQN's decoupling of action selection and evaluation.
2. **Delayed policy updates**: the actor and target networks are updated less frequently than the critics, allowing the critic to stabilize before it influences the policy.
3. **Target policy smoothing**: small noise is added to the target action, preventing the policy from exploiting sharp, erroneous peaks in the Q-function.

#### SAC (Soft Actor-Critic)

SAC augments the actor-critic objective with an entropy term, training the actor to maximize expected return plus policy entropy:

$$J(\theta) = \mathbb{E}\left[\sum_t \gamma^t\left(r_t + \alpha_{\text{ent}} \mathcal{H}(\pi_\theta(\cdot|s_t))\right)\right]$$

SAC uses twin critics (as in TD3) and a stochastic actor, and the temperature $\alpha_{\text{ent}}$ can be learned automatically to match a target entropy. SAC is widely used in robotic manipulation research for its sample efficiency and relative robustness to hyperparameter choices.

### Application to Robotics

#### Choosing Between On-Policy and Off-Policy Actor-Critic for Robot Learning

**Key Points**

- On-policy methods (PPO, A2C) are generally preferred when massively parallel simulation is available (thousands of simulated robot instances stepping simultaneously on GPU), since wall-clock sample cost is cheap and on-policy stability is valuable.
- Off-policy methods (SAC, TD3) are generally preferred when environment interaction is expensive — real robot hardware, limited simulation parallelism — since replay buffer reuse extracts more learning signal per collected transition.
- Actual algorithm choice in practice also depends on action space dimensionality, reward sparsity, and available compute; these are general tendencies rather than fixed rules.

#### Critic Design for Robotic State Representations

Robotic states frequently combine proprioceptive signals (joint angles, velocities, torques) with exteroceptive signals (camera images, depth maps, LIDAR, force-torque sensor readings). Common critic architectures:

- **Multi-modal fusion**: separate encoder branches (CNN for images, MLP for proprioception) concatenated before the value head.
- **Recurrent critics**: LSTM or GRU layers when the task is partially observable (occluded objects, contact state not directly measurable), so the critic estimates value from a belief state rather than a single raw observation.
- **Asymmetric actor-critic**: a common sim-to-real technique where the critic has access to privileged simulation-only state (exact object pose, full contact forces) unavailable to the real robot, while the actor is restricted to sensor observations deployable on hardware. This can accelerate training without leaking privileged information into the deployed policy, since only the actor is deployed at inference time.

#### Reward and Advantage Normalization

Actor-critic training on robotic tasks is sensitive to reward and advantage scale, since both the actor's gradient step and the critic's TD target depend on reward magnitude. Common practices:

- Running mean/std normalization of observations and rewards.
- Advantage normalization (zero mean, unit variance) per minibatch before the actor update.
- Reward clipping or scaling to bound TD target magnitude and prevent critic loss spikes.

### Worked Example: One-Step Actor-Critic Update (Pseudocode)

```python
# Single-step online actor-critic update for a continuous-control robot task
state = env.reset()
for t in range(max_steps):
    action, log_prob = actor.sample(state)          # stochastic Gaussian policy
    next_state, reward, done, _ = env.step(action)

    value = critic(state)
    next_value = critic(next_state) if not done else torch.zeros(1)

    td_target = reward + gamma * next_value
    td_error = (td_target - value).detach()          # advantage estimate, no grad through target

    critic_loss = (value - td_target.detach()) ** 2
    critic_optimizer.zero_grad()
    critic_loss.backward()
    critic_optimizer.step()

    actor_loss = -log_prob * td_error
    actor_optimizer.zero_grad()
    actor_loss.backward()
    actor_optimizer.step()

    state = next_state
    if done:
        state = env.reset()
```

**Key Points**

- `td_error` is detached before use in the actor loss so that actor gradients do not flow back into the critic parameters through the advantage term.
- This pattern is a minimal illustrative single-transition update; production implementations typically batch multiple parallel environment steps and apply GAE rather than raw one-step TD error, and the exact convergence behavior may vary depending on network architecture, learning rates, and the specific robotic task's dynamics.

### Stability Techniques Common Across Actor-Critic Implementations

- **Gradient clipping**: bounding the norm of actor and critic gradients to prevent destabilizing updates from outlier transitions.
- **Separate learning rates**: the critic is often trained with a higher learning rate than the actor, since a slower-moving actor benefits from a more accurate critic signal at each step.
- **Entropy regularization**: even outside SAC's formal maximum-entropy objective, an entropy bonus term is commonly added to the actor loss in PPO/A2C to discourage premature convergence to deterministic behavior.
- **Target networks and Polyak averaging**: used in off-policy variants (DDPG, TD3, SAC) to stabilize the bootstrap target, following the same principle as target networks in Deep Q-Networks.

### Limitations

- **Critic bias propagation**: an inaccurate critic directly biases the actor's gradient, and early-training critic error can slow or destabilize policy learning.
- **Hyperparameter coupling**: actor and critic learning rates, network capacities, and update frequencies interact, making tuning nontrivial relative to single-network methods.
- **Off-policy instability**: off-policy actor-critic methods (DDPG in particular) are known to be sensitive to network initialization and hyperparameters, motivating the stabilization tricks introduced in TD3 and SAC.
- **Partial observability**: standard actor-critic assumes the Markov property on the input state; robots with noisy or occluded sensing typically require recurrent critics/actors or explicit state estimation to perform reliably.

### Related Topics

- Value-based methods and Q-learning as the value-function foundation actor-critic builds on
- Policy gradient methods and the policy gradient theorem underlying the actor update
- Deep Deterministic Policy Gradient (DDPG) and TD3 in depth
- Soft Actor-Critic (SAC) and maximum entropy reinforcement learning
- Generalized Advantage Estimation (GAE) bias-variance tradeoffs
- Asymmetric actor-critic and privileged information in sim-to-real transfer
- Massively parallel simulation for on-policy actor-critic training (Isaac Gym, MuJoCo, Brax)
- Recurrent policies and critics for partially observable robotic tasks
- Multi-modal state representation learning for robotic perception
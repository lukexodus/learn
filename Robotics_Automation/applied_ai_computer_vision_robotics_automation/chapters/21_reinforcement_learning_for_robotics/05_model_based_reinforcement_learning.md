## Model-Based Reinforcement Learning


### Overview

Model-based reinforcement learning (MBRL) learns or is given an explicit model of environment dynamics, $\hat{P}(s'|s,a)$ and often a reward model $\hat{R}(s,a)$, and uses that model to plan actions or to generate synthetic training data. This contrasts with model-free methods such as Q-learning and policy gradient methods, which learn a value function or policy directly from real environment interaction without ever representing the dynamics explicitly. In robotics, model-based methods are particularly attractive because physical rollouts are slow, expensive, and carry mechanical wear and safety risk, while a learned dynamics model can be queried cheaply and in parallel to generate large amounts of simulated experience.

### Core Formalism

#### The Dynamics Model

A dynamics model approximates the transition function of the underlying MDP:

$$\hat{s}_{t+1} = f_\psi(s_t, a_t) \quad \text{or} \quad \hat{P}_\psi(s_{t+1}|s_t, a_t)$$

parameterized by $\psi$ (a neural network, Gaussian process, or other function approximator). Two broad model types exist:

- **Deterministic models** predict a single next state, $\hat{s}_{t+1} = f_\psi(s_t, a_t)$, trained via regression (e.g., MSE loss against observed transitions).
- **Probabilistic (stochastic) models** predict a distribution over next states, $\hat{P}_\psi(s_{t+1}|s_t,a_t) = \mathcal{N}(\mu_\psi(s_t,a_t), \Sigma_\psi(s_t,a_t))$, capturing aleatoric uncertainty from stochastic dynamics (e.g., unmodeled contact friction, sensor noise) — important in robotics since real transition dynamics are rarely deterministic.

#### Why Model-Based Methods Matter for Robotics

**Key Points**

- Real robot interaction is orders of magnitude more expensive per sample than simulated interaction; a learned model amortizes this cost by allowing unlimited synthetic rollouts once trained.
- Model-based methods are generally more sample-efficient than model-free methods for a given task, since the model extracts a compact reusable representation of dynamics rather than a task-specific value/policy signal alone. [Inference: the magnitude of the sample-efficiency advantage is architecture- and task-dependent, and some model-free methods with strong inductive biases can be competitive on specific benchmark tasks.]
- A learned model enables explicit planning (e.g., trajectory optimization, model-predictive control) at decision time, which model-free policies cannot do without retraining.
- Model inaccuracy ("model bias") is the central risk: a policy or plan optimized against an imperfect model can exploit model errors, producing behavior that performs well in simulation but fails on the real robot — a manifestation of the sim-to-real gap when the "simulation" is itself a learned model.

### Taxonomy of Model-Based Approaches

```mermaid
flowchart TD
    A["Model-Based RL"] --> B["Learn model, then plan"]
    A --> C["Learn model, then train policy on model (Dyna-style)"]
    A --> D["Model-Predictive Control (MPC)"]
    B --> B1["Value/policy iteration on learned model"]
    C --> C1["Dyna-Q, MBPO"]
    D --> D1["Random Shooting / CEM"]
    D --> D2["Learned model + online replanning"]
```

### Dyna-Style Architectures

Dyna (Sutton, 1990) integrates model learning with model-free control: real experience is used both to directly update a model-free value function/policy and to train a dynamics model, which then generates additional synthetic transitions used to further train the same value function/policy — effectively giving the model-free learner extra "imagined" experience without additional real interaction.

```mermaid
flowchart LR
    Env["Real Environment"] -->|real transition| Direct["Direct RL update Q or π"]
    Env -->|real transition| Model["Learn dynamics model"]
    Model -->|simulated rollouts| Planning["Planning updates to Q or π"]
    Direct --> Policy["Policy / Value Function"]
    Planning --> Policy
    Policy -->|action| Env
```

#### MBPO (Model-Based Policy Optimization)

MBPO trains a short-horizon ensemble dynamics model and generates branched synthetic rollouts starting from real states visited during past interaction, using these short synthetic rollouts to augment training data for an off-policy actor-critic method (typically SAC). Restricting rollouts to short horizons limits the accumulation of model error (compounding error), since prediction error grows with rollout length as errors compound across each predicted step.

### Model Predictive Control (MPC) with Learned Models

MPC uses the learned dynamics model to plan a sequence of actions at every timestep, executes only the first action, then replans from the resulting new state — a receding-horizon strategy that is naturally robust to model inaccuracy since planning is continuously corrected against real observations.

#### Planning Algorithm: Random Shooting

At each control step:

1. Sample $N$ candidate action sequences of length $H$ (the planning horizon) from a proposal distribution.
2. Roll each sequence forward through the learned model $f_\psi$ to predict resulting states and rewards.
3. Select the sequence with highest predicted cumulative reward.
4. Execute only the first action of the selected sequence.
5. Observe the real resulting state, discard the rest of the plan, and replan from scratch.

#### Cross-Entropy Method (CEM)

CEM improves on random shooting by iteratively refining the sampling distribution: sample a batch of action sequences, evaluate them under the model, retain the top-performing fraction ("elites"), refit the sampling distribution (typically Gaussian) to the elite set's mean and variance, and repeat for several iterations before executing the first action of the best sequence. This concentrates sampling around promising regions of action space rather than sampling uniformly at every iteration.

#### MPC Control Loop Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Learned-Model MPC Loop (svg_diagram)</text>
<rect x="30" y="70" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="105" y="95" text-anchor="middle" font-size="12" fill="#1a1a1a">Current state s_t</text>
<text x="105" y="112" text-anchor="middle" font-size="11" fill="#555">from robot sensors</text>
<rect x="230" y="70" width="170" height="60" rx="6" fill="#fef7e0" stroke="#f9ab00" stroke-width="1.5" />
<text x="315" y="95" text-anchor="middle" font-size="12" fill="#1a1a1a">Sample N action</text>
<text x="315" y="112" text-anchor="middle" font-size="11" fill="#555">sequences (horizon H)</text>
<rect x="450" y="70" width="170" height="60" rx="6" fill="#e6f4ea" stroke="#34a853" stroke-width="1.5" />
<text x="535" y="95" text-anchor="middle" font-size="12" fill="#1a1a1a">Roll out via f_ψ(s,a)</text>
<text x="535" y="112" text-anchor="middle" font-size="11" fill="#555">predict rewards</text>
<rect x="450" y="180" width="170" height="60" rx="6" fill="#fce8e6" stroke="#ea4335" stroke-width="1.5" />
<text x="535" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Select best sequence</text>
<text x="535" y="222" text-anchor="middle" font-size="11" fill="#555">execute first action only</text>
<rect x="230" y="180" width="170" height="60" rx="6" fill="#f3e8fd" stroke="#a142f4" stroke-width="1.5" />
<text x="315" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Robot executes a_t</text>
<text x="315" y="222" text-anchor="middle" font-size="11" fill="#555">real environment step</text>
<line x1="180" y1="100" x2="230" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#m1)" />
<line x1="400" y1="100" x2="450" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#m1)" />
<line x1="535" y1="130" x2="535" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#m1)" />
<line x1="450" y1="210" x2="400" y2="210" stroke="#333" stroke-width="1.5" marker-end="url(#m1)" />
<line x1="230" y1="210" x2="105" y2="130" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#m1)" />
</svg>

**Key Points**

- MPC never commits to a full plan; replanning at every step corrects for both model error and unexpected disturbances (e.g., an unmodeled collision or slippage), which is valuable for robots operating in unpredictable physical environments.
- Planning horizon $H$ trades off computational cost against how far ahead the controller can anticipate consequences; longer horizons amplify compounding model error.
- Sampling-based planners (random shooting, CEM) are gradient-free and thus applicable even when the model or reward function is non-differentiable, but scale poorly to very high-dimensional action spaces without careful tuning.

### Uncertainty-Aware Modeling

Because policies or plans optimized against a learned model can exploit regions where the model is confidently wrong, quantifying model uncertainty is a central concern in MBRL for robotics.

#### Ensemble Models

Training an ensemble of $K$ independently initialized dynamics models on the same data (e.g., PETS — Probabilistic Ensembles with Trajectory Sampling) captures **epistemic uncertainty** (uncertainty from limited data) by measuring disagreement across ensemble members, distinct from the **aleatoric uncertainty** (inherent stochasticity) captured by each individual model's own predicted output distribution. During planning, trajectories are propagated through randomly sampled ensemble members, and candidate action sequences that lead to high ensemble disagreement can be penalized or avoided.

#### Model-Based Value Expansion and Uncertainty Penalization

Some approaches (e.g., MOPO — Model-Based Offline Policy Optimization) directly penalize the reward used during policy optimization by a term proportional to model uncertainty, discouraging the policy from visiting states where the model's predictions are unreliable — a technique particularly relevant to offline model-based RL, where no further real interaction is available to correct model errors.

### World Models and Latent-Space Planning

For robots with high-dimensional sensory input (camera images), planning directly in raw observation space is computationally prohibitive. **World models** learn a compact latent representation $z_t$ of the observation and a dynamics model operating in that latent space:

$$z_t = \text{Encoder}(o_t), \qquad \hat{z}_{t+1} = f_\psi(z_t, a_t)$$

Representative architectures include the original World Models approach (VAE encoder + RNN dynamics + evolved controller) and the Dreamer family (Dreamer, DreamerV2, DreamerV3), which learn a recurrent latent dynamics model and train an actor-critic entirely from imagined latent rollouts rather than from real environment steps. DreamerV3 in particular has been demonstrated across a broad range of domains including some robotic control benchmarks with a single fixed set of hyperparameters, which the original authors present as evidence of general applicability across domains. [Unverified: performance claims are benchmark-specific as published by the original authors; independent replication results and behavior on arbitrary novel robotic tasks are not universally guaranteed.]

```mermaid
flowchart TD
    O["Raw observation o_t (image)"] --> E["Encoder"]
    E --> Z["Latent state z_t"]
    Z --> D["Latent dynamics model"]
    D --> Z2["Predicted z_t+1"]
    Z --> AC["Actor-Critic trained on imagined latent rollouts"]
    Z2 --> AC
    AC -->|action| O
```

### Application to Robotics

#### Sample-Efficient Manipulation and Locomotion

Model-based methods are particularly valued in robotic manipulation research where real-world data collection is a hard bottleneck (a physical arm can execute far fewer episodes per hour than a simulator can generate). PETS-style ensemble MPC and MBPO-style Dyna approaches have been used to learn manipulation and locomotion behaviors with substantially fewer real environment interactions than pure model-free baselines on the same tasks. [Inference: specific efficiency multipliers reported in individual papers are benchmark-specific and should not be assumed to generalize to arbitrary robotic tasks without validation.]

#### Combining Model-Based Planning with Learned Low-Level Control

A common robotics pattern layers model-based planning at a higher decision-making level (e.g., selecting waypoints, grasp poses, or contact sequences using a learned or analytical dynamics model) on top of a lower-level model-free or classical controller (PID, impedance control) that handles fine-grained trajectory tracking — reducing the burden on the learned model to capture only the dynamics relevant to the planning decision, rather than every detail of low-level actuator response.

#### Known Robot Dynamics Priors

Unlike general RL domains, many robotic systems have partially known dynamics (rigid-body equations of motion, known kinematics from CAD models). **Physics-informed** or **residual** model-based approaches learn only a correction term on top of an analytical model:

$$\hat{s}_{t+1} = f_{\text{analytical}}(s_t, a_t) + f_\psi^{\text{residual}}(s_t, a_t)$$

This reduces the function approximator's burden to learning only unmodeled effects (friction, backlash, aerodynamic drag), which typically requires substantially less training data than learning full dynamics from scratch.

### Model-Based vs. Model-Free: Comparative Summary

| Property | Model-Based RL | Model-Free RL |
| --- | --- | --- |
| Sample efficiency | Generally higher | Generally lower |
| Computational cost per decision | Higher (planning at inference) | Lower (single forward pass) |
| Sensitivity to model error | High (compounding error, model exploitation) | N/A (no model to be wrong) |
| Adaptability to new tasks/rewards | Higher (replan with new reward, same model) | Lower (typically requires retraining) |
| Implementation complexity | Higher (model + planner/policy) | Lower (single component) |

### Worked Example: One-Step Ensemble Model Training and CEM Planning (Pseudocode)

```python
# Ensemble dynamics model training
class DynamicsEnsemble(nn.Module):
    def __init__(self, state_dim, action_dim, num_models=5):
        super().__init__()
        self.models = nn.ModuleList([
            nn.Sequential(
                nn.Linear(state_dim + action_dim, 200), nn.SiLU(),
                nn.Linear(200, 200), nn.SiLU(),
                nn.Linear(200, 2 * state_dim)  # predict mean and log-variance
            ) for _ in range(num_models)
        ])

    def forward(self, state, action, model_idx):
        x = torch.cat([state, action], dim=-1)
        out = self.models[model_idx](x)
        mean, log_var = out.chunk(2, dim=-1)
        return mean, log_var

# CEM planning step (simplified)
def cem_plan(model, state, horizon, num_samples, num_elites, num_iters, action_dim):
    mean = torch.zeros(horizon, action_dim)
    std = torch.ones(horizon, action_dim)
    for _ in range(num_iters):
        action_seqs = mean + std * torch.randn(num_samples, horizon, action_dim)
        action_seqs = action_seqs.clamp(-1, 1)
        returns = evaluate_sequences(model, state, action_seqs)   # rollout under model
        elite_idx = returns.topk(num_elites).indices
        elites = action_seqs[elite_idx]
        mean, std = elites.mean(dim=0), elites.std(dim=0)
    return mean[0]  # execute only the first planned action
```

**Key Points**

- Predicting mean and log-variance rather than a single point estimate allows the model to express aleatoric uncertainty per prediction, standard practice in PETS-style probabilistic ensembles.
- The CEM loop refits its sampling distribution to the elite action sequences at each iteration, concentrating search rather than sampling uniformly throughout planning.
- Behavior and convergence of this pattern in a specific robotic task may vary depending on model capacity, ensemble size, planning horizon, and the accuracy of the underlying dynamics being approximated.

### Limitations

- **Compounding model error**: prediction errors accumulate across multi-step rollouts, making long-horizon planning increasingly unreliable as horizon length grows.
- **Model exploitation**: policies or planners optimized against an imperfect model can find and exploit systematic model errors, producing behavior that appears optimal under the model but fails in reality.
- **Computational cost at inference**: MPC-style replanning at every control step requires running many forward passes through the model per decision, which can be a real-time constraint on robots with high control-frequency requirements.
- **Representation learning difficulty**: for image-based observations, learning an accurate and useful latent dynamics model (as in world-model approaches) is itself a nontrivial representation learning problem, and quality varies with encoder architecture and training data diversity.

### Related Topics

- Value-based methods and Q-learning as a contrasting model-free paradigm
- Policy gradient methods and actor-critic algorithms for model-free continuous control
- Sim-to-real transfer and domain randomization
- Dreamer-family world models and latent imagination
- Offline reinforcement learning and uncertainty penalization (MOPO, CQL)
- Model Predictive Control (classical, non-learned) as a baseline comparison
- Gaussian Processes for low-data-regime dynamics modeling
- Residual and physics-informed learning for robotic dynamics
- Trajectory optimization methods (iLQR, differential dynamic programming)
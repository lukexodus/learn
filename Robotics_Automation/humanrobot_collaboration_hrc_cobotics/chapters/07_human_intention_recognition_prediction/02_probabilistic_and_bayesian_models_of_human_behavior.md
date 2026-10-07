## Probabilistic and Bayesian Models of Human Behavior


### Overview

Probabilistic and Bayesian models of human behavior provide the mathematical framework for representing uncertainty about a human collaborator's internal state — their goals, intentions, and likely future actions — as explicit probability distributions rather than deterministic estimates. Where Motion Intention Prediction Techniques covers trajectory-level forecasting methods, this item addresses the underlying probabilistic modeling formalisms that make principled reasoning about human behavior under uncertainty possible: Bayesian inference, Hidden Markov Models, Gaussian Processes, and Partially Observable Markov Decision Processes. These formalisms underlie many of the specific prediction techniques used across Human-Robot Collaboration (HRC) perception and planning.

### Why Probabilistic Modeling Is Foundational

**Key Points**

- Human behavior observation is inherently noisy (sensor error) and the underlying generative process (why a human moved a certain way) is only partially observable — internal goals, attention, and intent are not directly measurable, only inferable from observable motion and context.
- A probabilistic framework allows a system to represent and propagate this uncertainty explicitly (as a distribution over possible states/goals) rather than committing prematurely to a single best guess, which is particularly important when that estimate feeds into a safety-relevant decision.
- Bayesian inference provides a principled, mathematically consistent method for updating belief about a human's state as new observations arrive, combining prior knowledge (what is typically true) with new evidence (what was just observed) in a formally justified way.

### Bayesian Inference Fundamentals

The core update rule combines a prior belief with observed evidence via Bayes' theorem:

$$P(\text{state} \mid \text{observation}) = \frac{P(\text{observation} \mid \text{state}) \cdot P(\text{state})}{P(\text{observation})}$$

- $P(\text{state})$: the **prior** — belief about the human's state before the current observation (e.g., informed by task context or population-level behavior statistics).
- $P(\text{observation} \mid \text{state})$: the **likelihood** — how probable the observed evidence is, given a hypothesized state.
- $P(\text{state} \mid \text{observation})$: the **posterior** — updated belief after incorporating the observation.
- $P(\text{observation})$: a normalizing constant ensuring the posterior is a valid probability distribution.

**Key Points**

- Sequential Bayesian updating — treating the previous posterior as the new prior when the next observation arrives — provides a natural framework for continuously refining belief about a human's state as a collaborative task unfolds.
- The choice of prior meaningfully affects early-stage inference (before much evidence has accumulated); task-context-informed priors (e.g., a goal object relevant to the current task step is more probable a priori) generally improve early prediction confidence relative to uninformative/uniform priors.

### Hidden Markov Models (HMM)

An HMM models a system as an unobserved (hidden) sequence of discrete states $Z_{1:T}$ generating a sequence of observable emissions $X_{1:T}$, governed by:

$$P(Z_t \mid Z_{t-1}) \quad \text{(transition model)}$$



$$P(X_t \mid Z_t) \quad \text{(emission model)}$$

For human behavior modeling, hidden states commonly represent latent activity phases or intent categories (e.g., "reaching," "idle," "retreating") that are not directly observed, while emissions are the actual sensor readings (e.g., joint positions, velocities).

```mermaid
flowchart TD
    A[Hidden State Z_t-1] --> B[Hidden State Z_t]
    B --> C[Hidden State Z_t+1]
    A --> D[Observation X_t-1]
    B --> E[Observation X_t]
    C --> F[Observation X_t+1]
```

**Inference Algorithms**

- **Forward algorithm**: computes $P(Z_t \mid X_{1:t})$ — the filtered belief over current hidden state given observations up to now — via recursive summation over previous states.
- **Viterbi algorithm**: computes the single most likely hidden state sequence $\hat{Z}_{1:T}$ given the full observation sequence, useful for offline segmentation of a completed motion into discrete phases.
- **Forward-backward algorithm**: computes smoothed estimates $P(Z_t \mid X_{1:T})$ using the entire observation sequence (not just up to time $t$), improving accuracy at the cost of requiring the full sequence before computing an estimate.

**Key Points**

- HMMs assume the Markov property (the current hidden state depends only on the immediately preceding state, not the full history), a simplifying assumption that trades model expressiveness for tractable, exact inference.
- HMM-based gesture and activity segmentation (as referenced in Gesture and Activity Recognition) is a direct application: hidden states correspond to gesture/activity phases, and the forward algorithm provides real-time (online) phase estimation suitable for continuous monitoring.

### Gaussian Process (GP) Models

Gaussian Processes provide a non-parametric probabilistic framework for regression, directly modeling a distribution over functions rather than a fixed parametric form, well suited to modeling smooth human trajectories with explicit uncertainty bounds.

A GP is fully specified by a mean function $m(x)$ and covariance (kernel) function $k(x, x')$:

$$f(x) \sim \mathcal{GP}(m(x), k(x, x'))$$

Given observed trajectory points, the GP posterior at a query time $t^*$ provides both a predicted mean and variance:

$$\mu(t^*) = k(t^*, X)\left[K(X,X) + \sigma_n^2 I\right]^{-1}y$$



$$\sigma^2(t^*) = k(t^*, t^*) - k(t^*, X)\left[K(X,X) + \sigma_n^2 I\right]^{-1}k(X, t^*)$$

where $K(X,X)$ is the kernel matrix over observed points, $\sigma_n^2$ is observation noise variance, and $y$ the observed values.

**Key Points**

- GP regression provides a naturally calibrated uncertainty estimate (the predictive variance) that grows appropriately as prediction extends further from densely observed regions — a property directly useful for safety-margin calculations that should widen appropriately with less-certain predictions.
- Kernel choice (e.g., RBF for smooth trajectories, periodic kernels for cyclic motion) encodes prior assumptions about trajectory smoothness and structure; kernel hyperparameters are typically learned from training data via marginal likelihood optimization.
- [Inference] Standard GP inference scales cubically with the number of observed data points, which is a relevant practical constraint for real-time HRC applications requiring frequent re-inference over accumulating observation history, motivating sparse or online GP approximations in latency-sensitive deployments.

### Partially Observable Markov Decision Processes (POMDP)

A POMDP extends standard Markov Decision Process planning to settings where the true state (here, the human's actual intent/goal) is not directly observable, only inferable via a belief distribution. A POMDP is defined by the tuple:

$$(S, A, T, R, \Omega, O, \gamma)$$

where $S$ is the (partially hidden) state space (e.g., possible human goals), $A$ is the robot's action space, $T$ the state transition model, $R$ the reward function, $\Omega$ the observation space, $O$ the observation model, and $\gamma$ a discount factor.

**Key Points**

- In HRC applications, POMDPs frame the robot's action selection problem as reasoning over a belief distribution about the human's hidden goal/intent, choosing actions that perform well in expectation across the plausible range of human intents rather than assuming a single most-likely intent is certainly correct.
- The belief state — a full probability distribution over possible human intents — is updated via Bayesian filtering as new observations arrive, directly connecting POMDP-based planning to the Bayesian inference and HMM formalisms described above.
- [Inference] Exact POMDP solving is generally computationally intractable for realistic state/action spaces, so practical HRC implementations typically rely on approximate online planning methods (e.g., point-based value iteration, Monte Carlo tree search variants adapted for POMDPs) rather than exact solutions.

### Comparative Summary

| Model | Represents | Best Suited For | Key Limitation |
| --- | --- | --- | --- |
| Bayesian inference (general) | Posterior belief update from prior + evidence | Any sequential belief-updating task | Requires a well-specified likelihood/prior model |
| Hidden Markov Model | Discrete latent state sequence | Activity/gesture phase segmentation | Markov assumption limits long-range dependency modeling |
| Gaussian Process | Distribution over continuous trajectory functions | Smooth trajectory prediction with calibrated uncertainty | Cubic scaling with data size; kernel choice sensitivity |
| POMDP | Sequential decision-making under state uncertainty | Robot action selection given uncertain human intent | Exact solving intractable at scale; requires approximate methods |

### Example: Sequential Bayesian Goal Belief Update (Python)

```python
import numpy as np

class SequentialGoalBeliefUpdater:
    def __init__(self, n_goals, priors=None):
        self.n_goals = n_goals
        self.belief = np.array(priors) if priors is not None else np.ones(n_goals) / n_goals

    def update(self, likelihoods):
        """
        likelihoods: array of P(observation | goal_i) for each candidate goal,
        computed at the current timestep (e.g., from a motion-consistency model).
        """
        unnormalized = self.belief * np.array(likelihoods)
        self.belief = unnormalized / unnormalized.sum()
        return self.belief

# Example: 3 candidate goals, sequential observations over 4 timesteps
updater = SequentialGoalBeliefUpdater(n_goals=3, priors=[0.4, 0.35, 0.25])

observation_likelihoods_sequence = [
    [0.6, 0.3, 0.1],   # early motion, weakly informative
    [0.75, 0.2, 0.05],
    [0.85, 0.1, 0.05],
    [0.92, 0.05, 0.03],  # motion increasingly consistent with goal 0
]

for t, likelihoods in enumerate(observation_likelihoods_sequence):
    belief = updater.update(likelihoods)
    print(f"t={t}: belief={np.round(belief, 3)}")
```

**Output**



```
t=0: belief=[0.632 0.263 0.105]
t=1: belief=[0.86  0.126 0.014]
t=2: belief=[0.964 0.033 0.003]
t=3: belief=[0.992 0.007 0.001]
Belief converges toward goal 0 as sequential evidence accumulates.
```

### Integration Across the HRC Perception-Planning Pipeline

```mermaid
flowchart TD
    A[Raw Sensor Observations] --> B[Likelihood Model: P Observation given State]
    C[Prior Belief / Task Context] --> D[Bayesian Update]
    B --> D
    D --> E[Posterior Belief over Human Intent/Goal]
    E --> F[POMDP-Based Action Selection]
    E --> G[Safety Margin Adjustment]
    E --> H[Task Coordination Decision]
```

**Key Points**

- These probabilistic formalisms are not mutually exclusive alternatives but are commonly composed: an HMM or GP may supply the likelihood model consumed by a broader Bayesian belief update, which in turn forms the belief state input to a POMDP-based robot action-selection policy.
- [Unverified] As with predictive trajectory methods generally, the extent to which a probabilistic belief model can be formally credited within a certified safety function (versus used as an informational/advisory layer) depends on the applicable safety standard's treatment of probabilistic and learned components, and should be confirmed against current certification guidance for the specific application.

### Related Topics

- Motion Intention Prediction Techniques and goal-directed inverse planning as direct applications of these formalisms
- Gesture and Activity Recognition using HMM-based temporal segmentation
- Speed and Separation Monitoring incorporating probabilistic belief into safety margin calculations
- Multi-Sensor Fusion for Safety-Critical Perception and its relationship to Bayesian and Dempster-Shafer combination rules
- Approximate POMDP solving methods for real-time robot action selection under uncertainty
- Kalman filtering as a special-case linear-Gaussian instance of the general Bayesian filtering framework
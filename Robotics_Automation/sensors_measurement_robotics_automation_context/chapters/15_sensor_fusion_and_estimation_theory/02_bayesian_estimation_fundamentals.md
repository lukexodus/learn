## Bayesian Estimation Fundamentals


### Overview

Bayesian estimation is a probabilistic framework for inferring an unknown quantity — a robot's state, a sensor's true measurement, a map feature's location — by combining a **prior belief** with **new evidence** (observations) via Bayes' rule, producing an updated (**posterior**) belief. It is the mathematical foundation underlying nearly all modern robotic state estimation and sensor fusion algorithms, including the Kalman filter, particle filter, and SLAM back-ends, all of which are specific implementations or approximations of the general Bayesian recursive estimation framework.

### Bayes' Rule

For a state (or parameter) $x$ and an observation $z$, Bayes' rule states:

$$p(x \mid z) = \frac{p(z \mid x)\, p(x)}{p(z)}$$

**Terminology**

- $p(x)$ — the **prior**: belief about $x$ before observing $z$.
- $p(z \mid x)$ — the **likelihood**: the probability of observing $z$ given a particular value of $x$, determined by the sensor/measurement model.
- $p(x \mid z)$ — the **posterior**: updated belief about $x$ after incorporating the observation $z$.
- $p(z)$ — the **evidence** (or marginal likelihood): $p(z) = \int p(z \mid x)\, p(x)\, dx$, a normalizing constant ensuring the posterior integrates to 1; it does not depend on $x$ and is often omitted during computation, using the proportionality:

$$p(x \mid z) \propto p(z \mid x)\, p(x)$$

**Key Points**

- The posterior is a full probability distribution over $x$, not a single point estimate — Bayesian estimation inherently quantifies uncertainty, in contrast to purely deterministic estimation methods that output only a point value.
- Bayes' rule is a direct, exact consequence of the definition of conditional probability ($p(x,z) = p(x\mid z)p(z) = p(z\mid x)p(x)$); it introduces no approximation on its own — approximation enters only when the resulting integrals/distributions are not tractable in closed form and must be approximated (as with most non-Gaussian, nonlinear robotic estimation problems).

### Recursive Bayesian Estimation

Robotic state estimation is typically framed as a *sequential* problem: at each time step, a new observation arrives, and the belief over the state must be updated. Recursive Bayesian estimation (the **Bayes filter**) formalizes this as a two-step cycle:

**Prediction (time update)**: Propagate the previous posterior belief forward through a motion/process model to obtain a prior for the current time step:

$$p(x_t \mid z_{1:t-1}) = \int p(x_t \mid x_{t-1})\, p(x_{t-1} \mid z_{1:t-1})\, dx_{t-1}$$

**Correction (measurement update)**: Incorporate the new observation via Bayes' rule to refine the predicted belief into the posterior:

$$p(x_t \mid z_{1:t}) \propto p(z_t \mid x_t)\, p(x_t \mid z_{1:t-1})$$

```mermaid
flowchart LR
    A[Posterior at t-1: p(x_t-1 | z_1:t-1)] --> B[Prediction Step - apply motion model p(x_t | x_t-1)]
    B --> C[Prior at t: p(x_t | z_1:t-1)]
    D[New Observation z_t] --> E[Correction Step - apply Bayes rule with likelihood p(z_t | x_t)]
    C --> E
    E --> F[Posterior at t: p(x_t | z_1:t)]
    F -.becomes prior for next cycle.-> A
```

**Key Points**

- This prediction-correction cycle is the general template instantiated by essentially every recursive robotic state estimator: the Kalman filter, extended/unscented Kalman filter, particle filter, and histogram (grid) filter are all specific parametric or numerical realizations of this same underlying recursive Bayes filter, differing primarily in *how* they represent and propagate the probability distributions involved.
- The **Markov assumption** — that the current state $x_t$ depends on the previous state $x_{t-1}$ but not on the full earlier history, and that the current observation depends only on the current state — is what makes the recursive formulation tractable, avoiding the need to retain and reprocess the entire observation history at each step.

### The Kalman Filter as a Special Case

**Key Points**

- When the process model and measurement model are both linear, and all noise terms (process and measurement) are zero-mean Gaussian, the Bayes filter's prediction and correction integrals have a closed-form Gaussian solution — this closed-form instantiation is precisely the (linear) **Kalman filter**.
- Because a Gaussian distribution is fully described by its mean and covariance, the Kalman filter represents the entire belief (prior, likelihood, posterior) with just these two parameters at every step, making it exceptionally computationally efficient relative to general (non-Gaussian) Bayesian filtering — this efficiency is the primary reason the Kalman filter (and its nonlinear extensions) is the dominant tool in real-time robotic state estimation.
- For nonlinear systems, the **Extended Kalman Filter (EKF)** linearizes the process/measurement models locally (via first-order Taylor expansion/Jacobians) to preserve the Gaussian-closed-form efficiency, while the **Unscented Kalman Filter (UKF)** instead propagates a deterministic set of sample points (sigma points) through the true nonlinear functions, generally providing better accuracy for moderately nonlinear systems without requiring analytic Jacobians. [Inference: relative UKF-vs-EKF accuracy is problem-dependent; this reflects a general and widely cited tendency rather than a universal guarantee.]

### The Particle Filter as a Special Case

**Key Points**

- When the underlying distributions are strongly non-Gaussian or multimodal (e.g., in global robot localization, where the robot's position could plausibly be at several distinct locations before enough evidence disambiguates them), the Gaussian assumption underlying the Kalman filter family breaks down.
- The **particle filter** (Sequential Monte Carlo) approximates the belief distribution non-parametrically using a set of weighted random samples ("particles"), each representing a hypothesis for the state; the prediction step propagates each particle through the (possibly highly nonlinear, non-Gaussian) motion model, and the correction step reweights particles according to how well each explains the observed measurement via the likelihood function.
- **Resampling** — probabilistically duplicating high-weight particles and discarding low-weight ones — is a standard step to prevent **particle depletion** (weight concentrating on very few particles, degrading the approximation's effective sample size over time); this is a well-known practical concern in particle filter implementation rather than a purely theoretical one.
- Particle filters can represent arbitrary (multimodal, non-Gaussian) distributions given enough particles, at the cost of computational expense that scales with the number of particles needed for adequate coverage of the state space — a tractability trade-off that generally worsens in higher-dimensional state spaces (the so-called curse of dimensionality affecting sample-based approximation).

### Maximum A Posteriori (MAP) vs. Maximum Likelihood (ML) Estimation

Two common point-estimate summaries can be extracted from a Bayesian formulation:

- **Maximum Likelihood (ML)**: $\hat{x}_{ML} = \arg\max_x p(z \mid x)$ — the value of $x$ that makes the observed data most probable, ignoring any prior.
- **Maximum A Posteriori (MAP)**: $\hat{x}_{MAP} = \arg\max_x p(z \mid x)\, p(x) = \arg\max_x p(x \mid z)$ — the value of $x$ maximizing the full posterior, incorporating both the likelihood and the prior.

**Key Points**

- MAP estimation reduces to ML estimation when the prior $p(x)$ is uniform (uninformative) over the relevant range, since a constant prior does not affect the location of the maximum.
- Many robotic SLAM back-ends are formulated as MAP estimation problems (e.g., "graph-based SLAM" solves for the most probable full trajectory and map given all odometry and observation constraints), distinguishing them from filtering approaches that maintain and propagate a full recursive belief only over the *current* state.

### Practical Example: One-Dimensional Bayesian Update (Discrete, Conceptual)

```python
import numpy as np

def bayesian_update(prior, likelihood):
    """
    prior: array representing p(x) over a discretized state space (sums to 1)
    likelihood: array representing p(z | x) for the observed z, same shape as prior
    returns: posterior p(x | z), normalized to sum to 1
    """
    unnormalized_posterior = prior * likelihood
    evidence = np.sum(unnormalized_posterior)  # p(z), the normalizing constant
    posterior = unnormalized_posterior / evidence
    return posterior

# Example: robot believes it's at one of 5 discrete positions
prior = np.array([0.2, 0.2, 0.2, 0.2, 0.2])  # uniform prior
# Likelihood of the observed sensor reading given each candidate position
likelihood = np.array([0.1, 0.1, 0.6, 0.1, 0.1])  # sensor strongly favors position 2

posterior = bayesian_update(prior, likelihood)
# posterior concentrates probability mass around position 2,
# but retains nonzero probability elsewhere given a uniform prior and finite likelihood contrast
```

**Key Points**

- This discrete/grid representation (a **histogram filter**) is conceptually the most transparent instantiation of the Bayes filter, directly computing the prior×likelihood product and renormalizing — but its memory and compute cost scale exponentially with state-space dimensionality, which is why continuous-parametric (Kalman) or sample-based (particle filter) representations are preferred for realistic-dimensional robotic state spaces.
- Repeated application of `bayesian_update` across successive independent observations of the same static quantity is mathematically equivalent to the redundant-sensor-fusion variance-reduction result: each additional consistent observation further sharpens (reduces the entropy/variance of) the posterior around the true value, in the absence of new process/motion uncertainty between observations.

### Related Topics

- Kalman Filter Derivation and the Innovation/Kalman Gain
- Extended and Unscented Kalman Filters for Nonlinear Systems
- Particle Filters and Sequential Monte Carlo Methods
- Graph-Based SLAM and Factor Graph Optimization
- Markov Assumption and Hidden Markov Models in State Estimation
- Rationale for Sensor Fusion: Redundancy and Complementarity
- Resampling Strategies and Particle Depletion Mitigation
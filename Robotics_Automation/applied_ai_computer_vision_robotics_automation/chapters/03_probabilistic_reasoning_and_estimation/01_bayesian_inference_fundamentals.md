## Bayesian Inference Fundamentals


### Overview

Bayesian inference provides the mathematical foundation for reasoning under uncertainty in robotics: fusing noisy sensor measurements, estimating robot state from partial observations, and updating beliefs as new data arrives. Nearly every state estimation technique used in robotics — Kalman filters, particle filters, SLAM (Simultaneous Localization and Mapping) — is a specific computational instance of the general Bayesian inference framework. Understanding the underlying probability theory is a prerequisite for understanding why those algorithms are structured the way they are, and where their assumptions break down.

### Foundational Probability Concepts

#### Random Variables and Probability Distributions

A random variable represents an uncertain quantity — a sensor reading, a robot's position — described by a probability distribution rather than a single value.

- **Discrete random variables**: described by a probability mass function (PMF), e.g., which grid cell a robot occupies
- **Continuous random variables**: described by a probability density function (PDF), e.g., a robot's continuous $(x, y, \theta)$ pose

The Gaussian (normal) distribution is the most common choice in robotics due to its analytical tractability:

$$p(x) = \frac{1}{\sqrt{2\pi\sigma^2}} \exp\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$

where $\mu$ is the mean and $\sigma^2$ is the variance.

#### Joint, Marginal, and Conditional Probability

- **Joint probability** $p(x, y)$: the probability of two events occurring together
- **Marginal probability** $p(x) = \int p(x, y)\, dy$: the probability of one variable, integrating out the other
- **Conditional probability** $p(x \mid y) = \dfrac{p(x, y)}{p(y)}$: the probability of $x$ given that $y$ is known

Conditional probability is the operational core of state estimation: "what is the probability of the robot's true position, given this sensor reading?"

### Bayes' Theorem

Bayes' theorem relates a conditional probability to its inverse:

$$p(x \mid z) = \frac{p(z \mid x)\, p(x)}{p(z)}$$

In estimation terms, with $x$ as the hidden state (e.g., robot pose) and $z$ as an observation (e.g., a sensor reading):

| Term | Name | Meaning |
| --- | --- | --- |
| $p(x)$ | Prior | Belief about $x$ before observing $z$ |
| $p(z \mid x)$ | Likelihood | Probability of observing $z$ given true state $x$ (the sensor/measurement model) |
| $p(x \mid z)$ | Posterior | Updated belief about $x$ after observing $z$ |
| $p(z)$ | Evidence / marginal likelihood | Normalizing constant, $p(z) = \int p(z\mid x)p(x)\,dx$ |

Since $p(z)$ does not depend on $x$, it is often absorbed into a normalization constant $\eta$:

$$p(x \mid z) = \eta \, p(z \mid x)\, p(x)$$

**Example**

A robot has a prior belief that it is in room A with probability 0.6 and room B with probability 0.4. A door sensor, known to be correct 90% of the time, reports "door detected" — and room A has a door while room B does not. Applying Bayes' theorem:

$$p(z=\text{door} \mid x=A) = 0.9, \quad p(z=\text{door} \mid x=B) = 0.1$$



$$p(A \mid z) = \frac{0.9 \times 0.6}{0.9 \times 0.6 + 0.1 \times 0.4} = \frac{0.54}{0.58} \approx 0.931$$

The posterior belief in room A rises from 0.6 to approximately 0.93 after incorporating the sensor observation — a direct illustration of how Bayesian updating combines prior knowledge with new evidence, weighted by how reliable that evidence is.

### Recursive Bayesian Estimation

Robotics problems are inherently sequential: a robot continuously receives new measurements over time and must update its belief accordingly rather than recomputing from scratch. Recursive Bayesian estimation formalizes this as a two-step cycle.

```mermaid
flowchart LR
    A["Prior belief bel(x_t-1)"] --> B["Prediction step:
    apply motion model p(x_t | u_t, x_t-1)"]
    B --> C["Predicted belief bel-bar(x_t)"]
    C --> D["Update step:
    incorporate measurement p(z_t | x_t)"]
    D --> E["Posterior belief bel(x_t)"]
    E -.->|next time step| A
```

**Prediction step** (using a motion/control input $u_t$):

$$\overline{bel}(x_t) = \int p(x_t \mid u_t, x_{t-1})\, bel(x_{t-1})\, dx_{t-1}$$

**Update/correction step** (incorporating a measurement $z_t$):

$$bel(x_t) = \eta\, p(z_t \mid x_t)\, \overline{bel}(x_t)$$

**Key Points**

- This prediction/update cycle is the Bayes filter, and it is the general algorithmic template that the Kalman filter, extended Kalman filter, and particle filter each implement with different assumptions about the underlying distributions
- The prediction step *increases* uncertainty (motion is noisy, so belief spreads out), while the update step *decreases* uncertainty (a measurement narrows belief) — this push-pull is what allows a Bayes filter to track a moving, partially-observed state indefinitely rather than either collapsing to overconfidence or diverging to unbounded uncertainty

### The Markov Assumption

Recursive Bayesian estimation as shown above relies critically on the Markov assumption: the current state $x_t$ depends only on the immediately preceding state $x_{t-1}$ and the current control $u_t$, not on the full history of prior states or measurements.

$$p(x_t \mid x_{0:t-1}, z_{1:t-1}, u_{1:t}) = p(x_t \mid x_{t-1}, u_t)$$

This assumption is what makes the recursive form tractable — without it, the update at time $t$ would require integrating over the entire measurement and state history, growing unboundedly with $t$. [Inference] In practice the Markov assumption is an approximation rather than a strict truth for most physical robotic systems, since unmodeled effects (wheel slip history, battery voltage drift) can introduce dependence on states further in the past; well-designed state vectors attempt to capture enough information that this violation stays small.

### Gaussian Bayesian Inference (Kalman Filter Foundations)

When the prior, likelihood, and motion model are all Gaussian and the motion/measurement models are linear, the Bayes filter integral has a closed-form solution — this is the basis of the Kalman filter.

**Prediction:**

$$\bar{\mu}_t = A\mu_{t-1} + Bu_t, \qquad \bar{\Sigma}_t = A\Sigma_{t-1}A^T + Q$$

**Update:**

$$K_t = \bar{\Sigma}_t H^T (H\bar{\Sigma}_t H^T + R)^{-1}$$



$$\mu_t = \bar{\mu}_t + K_t(z_t - H\bar{\mu}_t), \qquad \Sigma_t = (I - K_t H)\bar{\Sigma}_t$$

where $A$ is the state transition matrix, $H$ is the measurement matrix, $Q$ is process noise covariance, $R$ is measurement noise covariance, and $K_t$ is the Kalman gain.

**Key Points**

- The Kalman gain $K_t$ is derived directly from Bayes' theorem under Gaussian assumptions — it is not a heuristic weighting, but the exact analytical result of multiplying two Gaussian densities (prior and likelihood) together, which itself yields a Gaussian
- The product of two Gaussians is proportional to another Gaussian — this closure property under multiplication is precisely why Gaussian assumptions make Bayesian updating tractable in closed form; without it, the posterior would need numerical integration at every step

### Non-Gaussian and Nonlinear Inference

Real robotics sensor models and motion models are frequently nonlinear (e.g., a range-bearing sensor, differential-drive kinematics) or genuinely multi-modal (e.g., ambiguous localization in a symmetric environment), violating the assumptions above.

```mermaid
flowchart TD
    A[Bayesian Inference Problem] --> B{Linear + Gaussian?}
    B -->|Yes| C[Kalman Filter: exact closed-form]
    B -->|No, mildly nonlinear| D[Extended/Unscented Kalman Filter: local linearization or sigma points]
    B -->|No, multi-modal or highly nonlinear| E[Particle Filter: sequential Monte Carlo sampling]
```

- **Extended Kalman Filter (EKF)**: linearizes nonlinear models via a first-order Taylor expansion (Jacobian) around the current estimate, then applies standard Kalman filter equations
- **Unscented Kalman Filter (UKF)**: propagates a deterministic set of "sigma points" through the true nonlinear function rather than linearizing it, generally capturing mean and covariance more accurately for moderately nonlinear systems
- **Particle filter**: represents the posterior as a weighted set of discrete samples rather than a parametric distribution, allowing it to represent arbitrary, multi-modal beliefs at the cost of requiring many samples for accurate representation

[Inference] The choice among these is typically governed by a trade-off between computational cost and the degree of nonlinearity/non-Gaussianity present: EKF is cheapest but least robust to strong nonlinearity, particle filters are most general but scale poorly with state dimensionality — this is a general guideline rather than a fixed rule, and problem-specific behavior can vary.

### Maximum Likelihood and Maximum A Posteriori Estimation

Two related point estimates are commonly derived from Bayesian formulations:

**Maximum Likelihood Estimation (MLE)**: finds the state that makes the observed data most probable, ignoring any prior:

$$\hat{x}_{MLE} = \arg\max_x\, p(z \mid x)$$

**Maximum A Posteriori (MAP) estimation**: finds the state that maximizes the full posterior, incorporating the prior:

$$\hat{x}_{MAP} = \arg\max_x\, p(z \mid x)\, p(x)$$

MAP reduces to MLE when the prior $p(x)$ is uniform (uninformative) — this is why MLE can be viewed as a special case of MAP rather than an unrelated technique. In robotics, MAP estimation underlies batch optimization approaches like factor-graph-based SLAM, where the prior encodes motion constraints and the likelihood encodes sensor/landmark observations jointly optimized over an entire trajectory.

### Illustrative Diagram: Belief Evolution Over Time



```
Belief density over robot position x (svg_diagram)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Belief density over robot position x (svg_diagram)</text>
<line x1="40" y1="220" x2="600" y2="220" stroke="black" stroke-width="1.5" />
<text x="600" y="240" font-size="12" text-anchor="end">x (position)</text>

<path d="M 60 220 C 130 220, 150 80, 200 80 C 250 80, 270 220, 340 220" fill="none" stroke="#4C78A8" stroke-width="2.5" />
<text x="200" y="70" font-size="12" fill="#4C78A8" text-anchor="middle">Prior bel(x_t-1)</text>

<path d="M 120 220 C 190 220, 220 110, 270 110 C 320 110, 350 220, 420 220" fill="none" stroke="#F58518" stroke-width="2.5" stroke-dasharray="6,3" />
<text x="330" y="100" font-size="12" fill="#F58518" text-anchor="middle">Predicted bel-bar(x_t)</text>

<path d="M 260 220 C 300 220, 310 40, 340 40 C 370 40, 380 220, 420 220" fill="none" stroke="#54A24B" stroke-width="2.5" />
<text x="400" y="55" font-size="12" fill="#54A24B" text-anchor="middle">Posterior bel(x_t)</text>
</svg>

The diagram shows the qualitative shape change across one Bayes filter cycle: the prior (blue) is relatively peaked, the prediction step (orange, dashed) widens and shifts the distribution due to motion uncertainty, and the update step (green) narrows it again — sharper than the prediction — after incorporating a new measurement.

### Common Pitfalls

- **Confusing $p(x \mid z)$ with $p(z \mid x)$**: the posterior and likelihood are not interchangeable; conflating "probability of state given data" with "probability of data given state" is a frequent source of error (the base-rate fallacy)
- **Ignoring the normalization constant during implementation**: while $\eta$ can often be computed implicitly (e.g., via normalization of a discrete distribution or the Kalman gain derivation), naive implementations that skip proper normalization produce invalid (non-summing-to-one) posteriors
- **Applying Gaussian-based filters to genuinely multi-modal beliefs**: an EKF/UKF will collapse a multi-modal belief (e.g., ambiguous localization between two symmetric rooms) into a single Gaussian mode, silently discarding a real possibility rather than representing the ambiguity
- **Overconfident priors**: an overly narrow (low-variance) prior can dominate the posterior even against strong contradicting evidence, since Bayes' theorem weights prior and likelihood multiplicatively

**Related Topics**

- Kalman filters and Extended Kalman filters in depth
- Particle filters and sequential Monte Carlo methods
- Factor graphs and graph-based SLAM optimization
- Sensor fusion architectures combining multiple measurement models
- Markov Decision Processes and their relationship to the Markov assumption in state estimation
## Bayes Rule and Bayesian Inference


### Overview

Bayes' rule is the mathematical foundation for updating beliefs about an unknown quantity when new evidence arrives. In robotics and automation, the unknown quantity is typically a hidden state (robot pose, object location, fault status, map occupancy), and the evidence is sensor data. Nearly every probabilistic robotics algorithm (Kalman filters, particle filters, occupancy grid mapping, SLAM, Bayesian sensor fusion, fault detection) is a specialized implementation of Bayesian inference.

**Key Points**

- Bayes' rule converts a *forward model* (how sensors respond to states) into an *inverse inference* (what state likely produced this reading).
- Belief is represented as a probability distribution, not a single point estimate, so uncertainty is carried through the whole system.
- Recursive application of Bayes' rule yields the **Bayes filter**, the parent of most state estimators used in autonomy.

### Probability Prerequisites

**Conditional probability** is the probability of $A$ given that $B$ has occurred:

$$P(A \mid B) = \frac{P(A, B)}{P(B)}, \quad P(B) > 0$$

**Product rule** (chain rule):

$$P(A, B) = P(A \mid B)\,P(B) = P(B \mid A)\,P(A)$$

**Law of total probability** (marginalization) for a partition $\{A_i\}$:

$$P(B) = \sum_i P(B \mid A_i)\,P(A_i) \quad \text{or} \quad p(y) = \int p(y \mid x)\,p(x)\,dx$$

**Conditional independence**: $A \perp B \mid C$ means $P(A, B \mid C) = P(A \mid C)\,P(B \mid C)$. This assumption is what makes recursive estimation tractable.

### Bayes' Rule

Equating the two forms of the product rule and dividing by $P(B)$ gives:

$$P(A \mid B) = \frac{P(B \mid A)\,P(A)}{P(B)}$$

In the estimation setting with hidden state $x$ and measurement $z$:

$$p(x \mid z) = \frac{p(z \mid x)\,p(x)}{p(z)} = \eta \, p(z \mid x)\,p(x)$$

| Term | Name | Meaning in Robotics |
| --- | --- | --- |
| $p(x)$ | Prior | Belief about the state before the measurement |
| $p(z \mid x)$ | Likelihood | Sensor model: probability of the reading if the state were $x$ |
| $p(z)$ | Evidence / marginal likelihood | Normalizing constant, $\int p(z \mid x)p(x)\,dx$ |
| $p(x \mid z)$ | Posterior | Updated belief after incorporating the measurement |
| $\eta$ | Normalizer | $\eta = 1/p(z)$, ensures the posterior integrates to 1 |

Because $p(z)$ does not depend on $x$, it is often ignored during derivation and recovered at the end by normalization:

$$p(x \mid z) \propto p(z \mid x)\,p(x)$$

### Worked Example: Door Detection

A mobile robot in a corridor must decide whether a door is open. Prior: $P(\text{open}) = 0.5$. The sensor model:

- $P(z = \text{"open"} \mid \text{open}) = 0.6$
- $P(z = \text{"open"} \mid \text{closed}) = 0.2$

The robot receives the reading $z = \text{"open"}$.

$$P(z) = 0.6 \times 0.5 + 0.2 \times 0.5 = 0.4$$



$$P(\text{open} \mid z) = \frac{0.6 \times 0.5}{0.4} = 0.75$$

A second independent identical reading gives a new prior of 0.75:

$$P(z) = 0.6 \times 0.75 + 0.2 \times 0.25 = 0.5$$



$$P(\text{open} \mid z_1, z_2) = \frac{0.6 \times 0.75}{0.5} = 0.90$$

**Output**

Belief in "open" rises 0.50 → 0.75 → 0.90 as consistent evidence accumulates.

### Odds and Log-Odds Form

For a binary hypothesis $H$, the odds form of Bayes' rule is:

$$\frac{P(H \mid z)}{P(\neg H \mid z)} = \frac{P(z \mid H)}{P(z \mid \neg H)} \cdot \frac{P(H)}{P(\neg H)}$$

Posterior odds = Likelihood ratio (Bayes factor) × Prior odds. Taking logarithms turns multiplication into addition:

$$l(H \mid z_{1:t}) = l(H) + \sum_{k=1}^{t} \log \frac{P(z_k \mid H)}{P(z_k \mid \neg H)}$$

This is the basis of **occupancy grid mapping**, where each cell stores a log-odds value that is incremented or decremented per observation. It avoids numerical underflow and reduces the update to a single addition.

### Bayesian Inference Workflow

Bayesian inference is a general procedure:

1. **Define the model**: choose the parameterization of unknowns $\theta$ and the likelihood $p(D \mid \theta)$.
2. **Specify the prior** $p(\theta)$ encoding existing knowledge.
3. **Condition on data** $D$ to compute the posterior $p(\theta \mid D) \propto p(D \mid \theta)p(\theta)$.
4. **Summarize** the posterior: MAP estimate, posterior mean, credible intervals.
5. **Predict** using the posterior predictive distribution.
6. **Check** the model (residuals, calibration, sensitivity to prior).

**Point estimates from the posterior:**

$$\hat{\theta}_{\text{MAP}} = \arg\max_\theta \, p(\theta \mid D) = \arg\max_\theta \left[\log p(D \mid \theta) + \log p(\theta)\right]$$



$$\hat{\theta}_{\text{MMSE}} = \mathbb{E}[\theta \mid D] = \int \theta \, p(\theta \mid D)\,d\theta$$

**Posterior predictive distribution:**

$$p(D_{\text{new}} \mid D) = \int p(D_{\text{new}} \mid \theta)\,p(\theta \mid D)\,d\theta$$

**Relation to maximum likelihood (MLE):** MLE maximizes $p(D \mid \theta)$ alone. MAP with a uniform prior reduces to MLE. With a Gaussian prior, MAP is equivalent to L2-regularized least squares; with a Laplace prior, to L1 regularization.

### Conjugate Priors

A prior is **conjugate** to a likelihood if the posterior belongs to the same family, giving closed-form updates.

| Likelihood | Conjugate Prior | Posterior Update |
| --- | --- | --- |
| Bernoulli / Binomial | Beta$(\alpha, \beta)$ | $\alpha' = \alpha + k$, $\beta' = \beta + n - k$ |
| Categorical / Multinomial | Dirichlet$(\boldsymbol{\alpha})$ | $\alpha_i' = \alpha_i + n_i$ |
| Gaussian (known variance) | Gaussian | Precision-weighted mean |
| Poisson | Gamma | $\alpha' = \alpha + \sum x_i$, $\beta' = \beta + n$ |

#### Gaussian–Gaussian Update (Scalar)

Prior $x \sim \mathcal{N}(\mu_0, \sigma_0^2)$, measurement $z = x + v$, $v \sim \mathcal{N}(0, \sigma_z^2)$:

$$\mu_{\text{post}} = \frac{\sigma_z^2 \mu_0 + \sigma_0^2 z}{\sigma_0^2 + \sigma_z^2}, \qquad \sigma_{\text{post}}^2 = \frac{\sigma_0^2 \sigma_z^2}{\sigma_0^2 + \sigma_z^2}$$

Equivalently, in information (precision) form, $\lambda = 1/\sigma^2$:

$$\lambda_{\text{post}} = \lambda_0 + \lambda_z, \qquad \mu_{\text{post}} = \frac{\lambda_0 \mu_0 + \lambda_z z}{\lambda_{\text{post}}}$$

The posterior mean is a precision-weighted average, and the posterior variance is always smaller than both the prior and measurement variances. This is exactly the scalar Kalman filter update.

**Example**

A range sensor prior says the wall is at $\mu_0 = 5.0$ m with $\sigma_0 = 0.5$ m. A new laser reading gives $z = 4.8$ m with $\sigma_z = 0.2$ m.

$$\mu_{\text{post}} = \frac{0.04 \cdot 5.0 + 0.25 \cdot 4.8}{0.25 + 0.04} = \frac{1.4}{0.29} \approx 4.83 \text{ m}$$



$$\sigma_{\text{post}}^2 = \frac{0.25 \cdot 0.04}{0.29} \approx 0.0345 \Rightarrow \sigma_{\text{post}} \approx 0.186 \text{ m}$$

The posterior sits closer to the more precise sensor and is tighter than either source.

### The Bayes Filter

For a dynamic system with state $x_t$, control $u_t$, and measurement $z_t$, the belief is $bel(x_t) = p(x_t \mid z_{1:t}, u_{1:t})$. Under the **Markov assumption** (state completeness: $x_t$ depends only on $x_{t-1}$ and $u_t$; $z_t$ depends only on $x_t$), the recursion has two steps.

**Prediction (motion update):**

$$\overline{bel}(x_t) = \int p(x_t \mid u_t, x_{t-1})\,bel(x_{t-1})\,dx_{t-1}$$

**Correction (measurement update):**

$$bel(x_t) = \eta \, p(z_t \mid x_t)\,\overline{bel}(x_t)$$

```mermaid
flowchart LR
    A["bel(x_{t-1})"] --> B["Prediction<br/>motion model p(x_t | u_t, x_{t-1})"]
    B --> C["Predicted belief<br/>bel_bar(x_t)"]
    C --> D["Correction<br/>sensor model p(z_t | x_t)"]
    E["Measurement z_t"] --> D
    F["Control u_t"] --> B
    D --> G["bel(x_t)"]
    G -->|"next time step"| A
```

The prediction step generally **increases** uncertainty (motion is noisy); the correction step **decreases** it (measurements add information).

#### Bayes Filter Family

| Algorithm | Belief Representation | Assumptions | Typical Use |
| --- | --- | --- | --- |
| Histogram / Grid filter | Discretized state cells | Low-dimensional state | Coarse localization, discrete fault states |
| Kalman Filter | Gaussian $(\mu, \Sigma)$ | Linear dynamics, Gaussian noise | Sensor fusion, tracking |
| Extended / Unscented KF | Gaussian | Nonlinear, approximately Gaussian | IMU/GPS/odometry fusion |
| Particle Filter | Weighted samples | Arbitrary distributions | Monte Carlo Localization, multimodal beliefs |
| Information Filter | Gaussian in canonical form | Same as KF | Decentralized fusion, SLAM |

### Implementation Examples

#### Discrete Bayes Filter (1D Corridor Localization)

```python
import numpy as np

def normalize(p):
    return p / p.sum()

def predict(belief, move, p_exact=0.8, p_under=0.1, p_over=0.1):
    """Motion update on a cyclic 1D grid (convolution with a motion kernel)."""
    n = len(belief)
    new_belief = np.zeros(n)
    for i in range(n):
        new_belief[(i + move) % n]     += p_exact * belief[i]
        new_belief[(i + move - 1) % n] += p_under * belief[i]
        new_belief[(i + move + 1) % n] += p_over  * belief[i]
    return new_belief

def update(belief, world, measurement, p_hit=0.7, p_miss=0.3):
    """Measurement update: multiply by likelihood, then normalize."""
    likelihood = np.where(world == measurement, p_hit, p_miss)
    return normalize(belief * likelihood)

# Corridor: 0 = wall, 1 = door
world = np.array([1, 0, 0, 1, 0, 0, 0, 1, 0, 0])
belief = np.ones(len(world)) / len(world)   # uniform prior

# Sense door -> move 1 -> sense wall -> move 1 -> sense wall
for z, u in [(1, 1), (0, 1), (0, 0)]:
    belief = update(belief, world, z)
    belief = predict(belief, u)

print(np.round(belief, 3))
```

**Output**

A belief vector concentrated on cells consistent with the sequence "door, wall, wall" after moving. The exact values depend on the motion and sensor parameters.

#### Beta–Bernoulli Update (Estimating Grasp Success Rate)

```python
from scipy import stats

alpha, beta = 1, 1              # uniform Beta(1,1) prior
trials = [1, 1, 0, 1, 1, 1, 0, 1]   # 1 = success, 0 = failure

for outcome in trials:
    alpha += outcome
    beta  += 1 - outcome

posterior = stats.beta(alpha, beta)
print("Posterior mean:", posterior.mean())              # alpha / (alpha + beta)
print("95% credible interval:", posterior.interval(0.95))
```

Here the posterior is $\text{Beta}(7, 3)$ with mean 0.70. The credible interval quantifies remaining uncertainty due to only 8 trials, something a raw success ratio hides.

#### Log-Odds Occupancy Cell Update

```python
import numpy as np

L_OCC  = np.log(0.7 / 0.3)    # inverse sensor model: cell hit
L_FREE = np.log(0.3 / 0.7)    # cell traversed by the beam
L_PRIOR = 0.0                 # log-odds of p = 0.5

def update_cell(l_prev, hit):
    return l_prev + (L_OCC if hit else L_FREE) - L_PRIOR

def to_prob(l):
    return 1.0 - 1.0 / (1.0 + np.exp(l))

l = 0.0
for hit in [True, True, False, True]:
    l = update_cell(l, hit)
print(to_prob(l))
```

### Sequential Evidence Fusion

For conditionally independent measurements $z_1, \dots, z_n$ given state $x$:

$$p(x \mid z_{1:n}) \propto p(x) \prod_{i=1}^{n} p(z_i \mid x)$$

Processing measurements one at a time, with each posterior becoming the next prior, yields the same result as batch processing. This order-invariance holds only under the conditional independence assumption. If sensor errors are correlated (e.g., a shared bias, or repeated reads of the same slow-changing noise), treating them as independent produces **overconfident** posteriors.

### Practical Considerations in Robotics

**Prior selection**

- Use an informative prior when reliable knowledge exists (e.g., the last pose estimate propagated by odometry).
- Use a broad or uniform prior for global localization ("kidnapped robot").
- Avoid assigning exactly zero probability to any plausible state: Bayes' rule can never recover a state whose prior is 0 (Cromwell's rule). Particle filters and grid filters commonly add small floor values or inject random particles.

**Sensor model calibration**

- The likelihood $p(z \mid x)$ should be identified from data (e.g., fit noise variance from stationary recordings, confusion matrices for classifiers).
- Overly optimistic likelihoods cause filter divergence; a common remedy is inflating noise covariances, which trades efficiency for robustness.

**Numerical issues**

- Products of many small probabilities underflow; work in log-space (log-likelihoods, log-odds, log-sum-exp).
- Normalization can fail if all likelihoods are near zero (all hypotheses rejected), signaling model mismatch or outliers. Gating or robust likelihoods (e.g., Student-t mixtures) are typical mitigations.

**Computational tractability**

- The evidence integral $p(z)$ is generally intractable for high-dimensional or non-conjugate models. Approaches include:
  - Analytic approximation: Laplace approximation, variational inference
  - Sampling: Markov Chain Monte Carlo (MCMC), Sequential Monte Carlo (particle filters)
  - Restricting to conjugate or Gaussian families (Kalman-type filters)

**Base-rate awareness**

The classic diagnostic pitfall applies to automation: a fault detector with 99% sensitivity and 95% specificity, on a fault with a 0.1% base rate, yields

$$P(\text{fault} \mid \text{alarm}) = \frac{0.99 \times 0.001}{0.99 \times 0.001 + 0.05 \times 0.999} \approx 0.019$$

so roughly 98% of alarms are false. Ignoring the prior (base-rate neglect) leads to poor alarm thresholds and alert fatigue.

### Bayesian vs. Frequentist Perspective

| Aspect | Bayesian | Frequentist |
| --- | --- | --- |
| Unknown parameters | Random variables with distributions | Fixed but unknown constants |
| Output | Full posterior distribution | Point estimate + confidence interval |
| Prior knowledge | Explicit via prior | Not formally incorporated |
| Interval meaning | Credible interval: probability the parameter lies in the interval given the data | Confidence interval: long-run coverage of the procedure |
| Recursive online updating | Natural | Requires additional machinery |

### Architecture Pattern: Bayesian Estimation Module

```mermaid
flowchart TD
    S1["Sensor A (LiDAR)"] --> M1["Likelihood model A"]
    S2["Sensor B (IMU)"] --> M2["Likelihood model B"]
    S3["Sensor C (Wheel odometry)"] --> M3["Motion model"]
    M3 --> P["Prediction step"]
    P --> F["Fusion / Correction<br/>posterior ∝ prior × likelihoods"]
    M1 --> F
    M2 --> F
    F --> B["Belief store<br/>(mean, covariance or particles)"]
    B --> P
    B --> C["Consumers: planner, controller, fault monitor"]
    B --> D["Diagnostics: innovation, entropy, NEES"]
```

Design guidance:

- Keep sensor models, motion models, and the inference engine as separate, testable components.
- Timestamp all measurements and handle out-of-order or delayed data explicitly.
- Publish the uncertainty (covariance, entropy) with every estimate so downstream planners can act risk-aware.
- Monitor consistency metrics (innovation whiteness, normalized estimation error squared) to detect model misspecification. Thresholds and behavior vary by system.

### Common Pitfalls

- **Double counting evidence**: feeding the same information into the filter through multiple paths (e.g., loops in a decentralized network) inflates confidence.
- **Confusing $P(A \mid B)$ with $P(B \mid A)$**: the prosecutor's fallacy; sensor likelihood is not the posterior.
- **Overconfident independence assumptions**: correlated errors invalidate the product-of-likelihoods form.
- **Dead priors**: zero-probability hypotheses can never be revived.
- **Mismatched models**: a posterior is only as valid as its likelihood and motion models; perfectly normalized output can still be wrong.
- **Ignoring normalization drift**: in discrete filters, repeated floating-point operations should be followed by renormalization.

### Conclusion

Bayes' rule provides a principled, uniform way to combine prior knowledge with noisy evidence, and its recursive form (the Bayes filter) is the backbone of state estimation in autonomous systems. Mastery involves understanding the roles of prior, likelihood, and posterior; recognizing when closed-form solutions (conjugate and Gaussian updates) apply; and knowing which approximation (grid, Kalman-type, particle, variational, MCMC) suits a given system's dimensionality, nonlinearity, and real-time constraints. Actual performance and suitability depend on model quality and implementation details.

**Related Topics**

- Kalman Filter and Extended/Unscented Kalman Filter
- Particle Filter and Monte Carlo Localization
- Occupancy Grid Mapping
- Hidden Markov Models and Recursive State Estimation
- Bayesian Sensor Fusion and Covariance Intersection
- Maximum Likelihood and MAP Estimation
- Bayesian Networks and Factor Graphs
- Variational Inference and MCMC
- Bayesian Optimization for Controller and Hyperparameter Tuning
- Uncertainty Quantification and Calibration
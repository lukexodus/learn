## Information Theory Fundamentals


### Overview

Information theory quantifies uncertainty and the information content of random variables, providing a mathematical vocabulary used throughout probabilistic robotics: entropy as a measure of belief uncertainty, mutual information for sensor placement and active perception, and KL divergence for comparing probability distributions across filtering and learning algorithms. Where Bayesian inference specifies *how* to update belief given evidence, information theory provides the tools to quantify *how much* uncertainty a given belief holds and *how much* a given piece of evidence is expected to reduce it — directly informing decisions like where to look next, which sensor to trust, or how compressed a representation can be made.

### Entropy

Entropy $H(X)$ measures the average uncertainty (or "surprise") inherent in a random variable's distribution. For a discrete random variable $X$ with distribution $p(x)$:

$$H(X) = -\sum_{x} p(x) \log_2 p(x)$$

measured in bits when using $\log_2$ (nats when using natural log $\ln$).

For a continuous random variable, the analogous quantity is **differential entropy**:

$$h(X) = -\int p(x) \log p(x)\, dx$$

**Example**

A fair coin ($p(\text{heads}) = 0.5$) has entropy:

$$H = -(0.5 \log_2 0.5 + 0.5 \log_2 0.5) = 1 \text{ bit}$$

A biased coin with $p(\text{heads}) = 0.9$ has entropy:

$$H = -(0.9 \log_2 0.9 + 0.1 \log_2 0.1) \approx 0.469 \text{ bits}$$

The biased coin has lower entropy — its outcome is more predictable, so observing it resolves less uncertainty than observing the fair coin.

**Key Points**

- Entropy is maximized by the uniform distribution over a given support and is zero when the distribution places all probability on a single outcome (complete certainty) — entropy is a measure of *spread*, not of any particular outcome's likelihood
- For a Gaussian distribution with variance $\sigma^2$, differential entropy is $h(X) = \frac{1}{2}\log_2(2\pi e \sigma^2)$ — entropy grows with variance, formalizing the intuition that a wider (more uncertain) Gaussian belief carries more uncertainty than a narrow one
- In robotics, the covariance $\Sigma_t$ tracked by a Kalman filter is directly related to entropy: since Gaussian entropy depends only on $\log\det(\Sigma)$ (in the multivariate case), $\Sigma_t$'s trace or determinant is often used as a scalar proxy for the filter's current uncertainty, e.g., to trigger re-localization when uncertainty grows too large

### Joint and Conditional Entropy

**Joint entropy** of two random variables:

$$H(X, Y) = -\sum_{x,y} p(x,y) \log_2 p(x,y)$$

**Conditional entropy** — the remaining uncertainty in $Y$ once $X$ is known:

$$H(Y \mid X) = -\sum_{x,y} p(x,y) \log_2 p(y \mid x) = H(X,Y) - H(X)$$

**Key Points**

- Conditional entropy satisfies $H(Y \mid X) \le H(Y)$ — conditioning on additional information can never *increase* uncertainty about $Y$ on average, though it can leave it unchanged if $X$ and $Y$ are independent
- The chain rule $H(X,Y) = H(X) + H(Y \mid X)$ decomposes joint uncertainty into "uncertainty in $X$" plus "remaining uncertainty in $Y$ given $X$" — this decomposition underlies sequential estimation, where total uncertainty about a trajectory can be broken into per-timestep conditional contributions

### Mutual Information

Mutual information $I(X;Y)$ measures how much knowing one variable reduces uncertainty about the other — the reduction in entropy of $Y$ achieved by observing $X$:

$$I(X;Y) = H(Y) - H(Y \mid X) = H(X) + H(Y) - H(X,Y)$$

Equivalently, expressed directly in terms of the joint and marginal distributions:

$$I(X;Y) = \sum_{x,y} p(x,y) \log_2 \frac{p(x,y)}{p(x)p(y)}$$

```mermaid
flowchart TD
    A["H(X): total uncertainty in X"] --> C["I(X;Y): mutual information -
    reduction in uncertainty about X
    from observing Y"]
    B["H(Y): total uncertainty in Y"] --> C
    C --> D["H(X|Y): remaining uncertainty
    in X after observing Y"]
    C --> E["H(Y|X): remaining uncertainty
    in Y after observing X"]
```

**Key Points**

- $I(X;Y) = 0$ if and only if $X$ and $Y$ are statistically independent — mutual information is a general-purpose measure of statistical dependence, capturing nonlinear relationships that a linear correlation coefficient would miss
- $I(X;Y) = I(Y;X)$ — mutual information is symmetric, unlike conditional entropy, which is not ($H(Y\mid X) \ne H(X \mid Y)$ in general)
- In robotics, mutual information between a candidate sensor measurement and the current state estimate is the standard criterion for **active perception** and **next-best-view planning**: choosing the sensing action expected to most reduce uncertainty about the state, formalized as selecting the action maximizing $I(X_t ; Z_{t+1})$ over candidate future measurements $Z_{t+1}$

### Kullback-Leibler (KL) Divergence

KL divergence quantifies how different one probability distribution $q$ is from a reference distribution $p$:

$$D_{KL}(p \,\|\, q) = \sum_x p(x) \log_2 \frac{p(x)}{q(x)}$$

**Key Points**

- $D_{KL}(p \| q) \ge 0$, with equality if and only if $p = q$ almost everywhere — KL divergence is always non-negative, a property known as Gibbs' inequality
- KL divergence is **not symmetric**: $D_{KL}(p \| q) \ne D_{KL}(q \| p)$ in general, so it is not a true distance metric despite measuring "dissimilarity" between distributions
- Mutual information can be expressed as a KL divergence between the joint distribution and the product of marginals: $I(X;Y) = D_{KL}\big(p(x,y) \,\|\, p(x)p(y)\big)$ — this connects mutual information directly back to the KL divergence framework, since independence corresponds to the joint distribution exactly equaling the product of marginals (zero divergence)

**Robotics application — comparing filter estimates:** KL divergence between two Gaussian beliefs (e.g., predicted vs. corrected belief in a Kalman filter, or two candidate hypotheses in multi-hypothesis tracking) has a closed form:

$$D_{KL}(\mathcal{N}_1 \| \mathcal{N}_2) = \frac{1}{2}\left[\text{tr}(\Sigma_2^{-1}\Sigma_1) - k + (\mu_2-\mu_1)^T\Sigma_2^{-1}(\mu_2-\mu_1) + \ln\frac{\det\Sigma_2}{\det\Sigma_1}\right]$$

for $k$-dimensional Gaussians $\mathcal{N}_1 = \mathcal{N}(\mu_1,\Sigma_1)$, $\mathcal{N}_2 = \mathcal{N}(\mu_2,\Sigma_2)$. This is used, for example, to detect when a filter's predicted belief diverges significantly from its corrected belief after a measurement update — a large divergence can indicate either a highly informative measurement or a potential sensor fault/outlier worth flagging.

### Cross-Entropy

Cross-entropy measures the average number of bits needed to encode samples from $p$ using a code optimized for $q$:

$$H(p, q) = -\sum_x p(x) \log_2 q(x) = H(p) + D_{KL}(p \| q)$$

Cross-entropy is widely used as a loss function in machine learning classifiers (including perception models deployed on robots), where $p$ is the true label distribution and $q$ is the model's predicted distribution — minimizing cross-entropy is equivalent to minimizing $D_{KL}(p\|q)$ since $H(p)$ is fixed by the data and does not depend on the model.

### Implementation Example

```python
import numpy as np

def entropy(p, base=2):
    p = np.asarray(p)
    p = p[p > 0]  # avoid log(0)
    return -np.sum(p * np.log(p) / np.log(base))

def mutual_information(joint_p):
    joint_p = np.asarray(joint_p)
    px = joint_p.sum(axis=1)
    py = joint_p.sum(axis=0)
    mi = 0.0
    for i in range(joint_p.shape[0]):
        for j in range(joint_p.shape[1]):
            if joint_p[i, j] > 0:
                mi += joint_p[i, j] * np.log2(joint_p[i, j] / (px[i] * py[j]))
    return mi

def kl_divergence(p, q):
    p, q = np.asarray(p), np.asarray(q)
    mask = p > 0
    return np.sum(p[mask] * np.log2(p[mask] / q[mask]))

# Example: sensor observation informativeness for a 2-state occupancy grid cell
joint = np.array([[0.4, 0.1],
                   [0.1, 0.4]])  # P(true_state, sensor_reading)
print(f"H(X) = {entropy(joint.sum(axis=1)):.4f} bits")
print(f"I(X;Y) = {mutual_information(joint):.4f} bits")
```

**Output**



```
H(X) = 1.0000 bits
I(X;Y) = 0.2781 bits
```

The joint distribution above describes a sensor that is correlated but imperfect with the true occupancy state (probability mass concentrated on the diagonal, i.e., agreement between state and reading); the resulting mutual information of ~0.28 bits (out of a maximum possible 1 bit, matching $H(X)$) quantifies that observing this sensor substantially, but not completely, resolves the uncertainty in the true state.

### Information-Theoretic Criteria in Robotics Applications

| Application | Information-theoretic quantity used |
| --- | --- |
| Active SLAM / next-best-view planning | Mutual information between candidate viewpoint and map/pose uncertainty |
| Sensor placement optimization | Mutual information maximization across candidate sensor configurations |
| Occupancy grid mapping | Entropy per grid cell as an "unexplored/uncertain" indicator |
| Filter divergence / fault detection | KL divergence between predicted and corrected belief, or between redundant sensor estimates |
| Exploration frontier selection | Expected information gain (entropy reduction) at candidate frontier locations |
| Model compression / coding | Cross-entropy and entropy coding (e.g., for compressing sensor logs or map data) |

**Key Points**

- Entropy-based exploration strategies for autonomous mapping typically select the next viewpoint or action expected to maximize entropy reduction in the occupancy map — directly operationalizing the mutual-information framework as a planning objective rather than a purely descriptive statistic
- [Inference] In practice, exact mutual information computation over a full map or high-dimensional state is often computationally prohibitive, so many active-perception and exploration systems use tractable approximations (e.g., entropy of marginal cell occupancy rather than full joint entropy) rather than the exact information-theoretic quantity — this is a common engineering trade-off rather than a fundamental limitation of the theory itself

### Common Pitfalls

- **Confusing entropy with variance:** while related for Gaussians (entropy is a monotonic function of variance in that specific case), entropy and variance are not interchangeable in general — a bimodal distribution can have high variance but the entropy depends on the full distributional shape, not a single second-moment summary
- **Treating KL divergence as a symmetric distance:** using $D_{KL}(p\|q)$ interchangeably with $D_{KL}(q\|p)$ produces different numeric results and different qualitative behavior (e.g., $D_{KL}(p\|q)$ heavily penalizes $q$ assigning near-zero probability to outcomes $p$ considers likely, while $D_{KL}(q\|p)$ does not penalize this the same way) — the choice of argument order is a modeling decision, not arbitrary
- **Using base-$e$ and base-2 logarithms inconsistently:** mixing nats and bits across a computation without consistent unit tracking silently introduces a constant scaling error ($\ln 2 \approx 0.693$ factor) that can go unnoticed if only relative comparisons (not absolute magnitudes) are checked
- **Assuming maximum mutual information sensing actions are always optimal in practice:** an information-theoretically optimal next viewpoint may be operationally costly (far travel distance, unsafe terrain) — in real deployed systems, information gain is typically one term in a multi-objective cost function rather than the sole planning criterion

**Related Topics**

- Active SLAM and next-best-view planning algorithms
- Occupancy grid mapping and entropy-based exploration strategies
- Cross-entropy loss and its role in training perception models
- Rate-distortion theory and sensor data compression
- Multi-hypothesis tracking and divergence-based hypothesis pruning
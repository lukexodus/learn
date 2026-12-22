## Monte Carlo Methods and Importance Sampling


### Overview

**Monte Carlo (MC) methods** approximate quantities defined by integrals or expectations by drawing random samples and averaging. When an estimation problem has no closed-form solution (nonlinear dynamics, non-Gaussian noise, high-dimensional or multimodal posteriors), MC methods replace analytic integration with simulation. **Importance sampling (IS)** is the core variance-management technique: it draws samples from an easy *proposal* distribution and corrects for the mismatch with the *target* distribution using weights. In robotics and automation, these ideas underlie particle filters (Monte Carlo Localization), probabilistic motion planning, reliability and rare-event analysis, uncertainty propagation, Bayesian parameter inference, and stochastic model predictive control.

**Key Points**

- The MC estimator of $\mathbb{E}[f(X)]$ is unbiased, and its error decreases as $O(1/\sqrt{N})$ *independent of dimension*.
- Importance sampling rewrites an expectation under target $p$ as an expectation under proposal $q$, weighted by $p/q$.
- The quality of IS is governed by how well $q$ covers $p$, especially in the tails; a poor proposal produces enormous variance.
- The **effective sample size (ESS)** diagnoses weight degeneracy.
- Sequential importance sampling with resampling (SIS/SIR) yields the **particle filter**, the practical Bayes filter for nonlinear, non-Gaussian systems.

### Foundations: Basic Monte Carlo Estimation

Let $X \sim p(x)$ and $\mu = \mathbb{E}_p[f(X)] = \int f(x)\,p(x)\,dx$. Draw i.i.d. samples $x^{(i)} \sim p$ and form:

$$\hat{\mu}_N = \frac{1}{N}\sum_{i=1}^{N} f\left(x^{(i)}\right)$$

**Properties**

| Property | Statement |
| --- | --- |
| Unbiasedness | $\mathbb{E}[\hat{\mu}_N] = \mu$ |
| Strong law of large numbers | $\hat{\mu}_N \to \mu$ almost surely |
| Variance | $\text{Var}(\hat{\mu}_N) = \sigma_f^2 / N$, where $\sigma_f^2 = \text{Var}_p[f(X)]$ |
| Central limit theorem | $\sqrt{N}(\hat{\mu}_N - \mu) \to \mathcal{N}(0, \sigma_f^2)$ |
| Convergence rate | Root-mean-square error $\propto N^{-1/2}$ |

A practical confidence interval uses the sample variance $s^2$:

$$\hat{\mu}_N \pm z_{\alpha/2}\,\frac{s}{\sqrt{N}}$$

Halving the error requires roughly four times as many samples. Compared to grid-based quadrature, whose cost grows exponentially with dimension $d$, the MC rate does not depend on $d$ (although the *constant* $\sigma_f^2$ often does).

**Example: Estimating $\pi$**

Sample $(u, v)$ uniformly in $[0,1]^2$ and let $f = \mathbb{1}[u^2 + v^2 \le 1]$. Then $\mathbb{E}[f] = \pi/4$ and $\hat{\pi} = 4\hat{\mu}_N$.

**Example: Propagating Uncertainty Through a Nonlinear Map**

A robot's heading $\theta \sim \mathcal{N}(\theta_0, \sigma_\theta^2)$ and travel distance $d \sim \mathcal{N}(d_0, \sigma_d^2)$ produce position $(d\cos\theta,\, d\sin\theta)$. Sampling $(d, \theta)$, applying the nonlinear map to each sample, and computing sample mean and covariance gives an uncertainty estimate that captures the curved ("banana-shaped") distribution that first-order linearization misses.

### Generating Random Samples

| Method | Idea | Requirements / Limits |
| --- | --- | --- |
| Inverse transform | $X = F^{-1}(U)$, $U \sim \text{Uniform}(0,1)$ | Invertible CDF |
| Box–Muller / Ziggurat | Transform uniforms into Gaussians | Gaussian sampling |
| Rejection sampling | Propose from $q$ with $p(x) \le M\,q(x)$; accept with probability $p(x)/(M\,q(x))$ | Requires bound $M$; acceptance rate $1/M$ collapses in high dimensions |
| Multivariate Gaussian | $x = \mu + Lz$, $LL^\top = \Sigma$, $z \sim \mathcal{N}(0, I)$ | Cholesky factor of covariance |
| Markov Chain Monte Carlo | Build a chain whose stationary distribution is $p$ | Correlated samples; burn-in and mixing diagnostics |
| Quasi-Monte Carlo | Low-discrepancy sequences (Sobol, Halton) | Error can approach $O(\log^d N / N)$ for smooth integrands; not random |

**Rejection sampling** wastes samples and needs a tight envelope. **Importance sampling** avoids discarding samples by reweighting them instead.

### Importance Sampling

#### Core Identity

Let the target density be $p(x)$ and the proposal be $q(x)$, with $q(x) > 0$ wherever $p(x)f(x) \ne 0$ (support condition). Then:

$$\mu = \int f(x)\,p(x)\,dx = \int f(x)\,\frac{p(x)}{q(x)}\,q(x)\,dx = \mathbb{E}_q\left[f(X)\,w(X)\right], \qquad w(x) = \frac{p(x)}{q(x)}$$

With samples $x^{(i)} \sim q$, the **importance sampling estimator** is:

$$\hat{\mu}_{\text{IS}} = \frac{1}{N}\sum_{i=1}^{N} w\left(x^{(i)}\right) f\left(x^{(i)}\right)$$

It is unbiased provided $p$ and $q$ are both fully normalized.

#### Self-Normalized Importance Sampling

In Bayesian inference the target is usually known only up to a constant: $p(x) = \tilde{p}(x)/Z$. Using unnormalized weights $\tilde{w}^{(i)} = \tilde{p}(x^{(i)})/q(x^{(i)})$:

$$\hat{\mu}_{\text{SNIS}} = \frac{\sum_{i=1}^{N}\tilde{w}^{(i)}\,f\left(x^{(i)}\right)}{\sum_{i=1}^{N}\tilde{w}^{(i)}} = \sum_{i=1}^{N}\bar{w}^{(i)}\,f\left(x^{(i)}\right), \qquad \bar{w}^{(i)} = \frac{\tilde{w}^{(i)}}{\sum_j \tilde{w}^{(j)}}$$

The self-normalized estimator is **consistent but biased** for finite $N$ (the bias is $O(1/N)$). It also yields an estimate of the normalizing constant:

$$\hat{Z} = \frac{1}{N}\sum_{i=1}^{N}\tilde{w}^{(i)}$$

The weighted samples $\{x^{(i)}, \bar{w}^{(i)}\}$ form an empirical approximation of the target: $p(x) \approx \sum_i \bar{w}^{(i)}\,\delta(x - x^{(i)})$.

#### Variance and the Optimal Proposal

The variance of the (normalized) IS estimator is:

$$\text{Var}\left(\hat{\mu}_{\text{IS}}\right) = \frac{1}{N}\left(\mathbb{E}_q\left[f^2 w^2\right] - \mu^2\right)$$

For non-negative $f$, the variance-minimizing proposal is proportional to $|f(x)|\,p(x)$:

$$q^{*}(x) = \frac{|f(x)|\,p(x)}{\int |f(x')|\,p(x')\,dx'}$$

This is not usable directly (the denominator is the unknown integral), but it shows that a good proposal places mass where $|f|\,p$ is large. If $q$ has *lighter tails* than $p$ (so that $w$ is unbounded), the variance can be **infinite**, so proposals are usually chosen heavier-tailed than the target (e.g., a Student-t or a widened Gaussian).

**Example: Rare-Event (Failure Probability) Estimation**

Estimate $P(\text{failure}) = P(X > 4)$ for $X \sim \mathcal{N}(0,1)$, which is about $3.2\times10^{-5}$. Plain MC with $10^5$ samples sees only about 3 failures and yields a noisy estimate. Choosing the proposal $q = \mathcal{N}(4, 1)$ centers samples on the failure region; with $f(x) = \mathbb{1}[x > 4]$ and $w(x) = \exp(-4x + 8)$, the estimator achieves far lower variance for the same $N$. This *exponential tilting* idea is widely used for reliability and safety verification of autonomous systems.

#### Effective Sample Size

Weight imbalance (a few samples carrying nearly all weight) reduces the useful sample count. A standard diagnostic is:

$$N_{\text{eff}} = \frac{1}{\sum_{i=1}^{N}\left(\bar{w}^{(i)}\right)^2}, \qquad 1 \le N_{\text{eff}} \le N$$

$N_{\text{eff}} = N$ for uniform weights and $N_{\text{eff}} \approx 1$ when one sample dominates. This is an approximation derived from a delta-method argument and is a heuristic, not an exact measure of estimator variance for every $f$.

#### Variance Reduction Techniques

| Technique | Idea |
| --- | --- |
| Importance sampling | Sample where the integrand matters, reweight |
| Antithetic variates | Use negatively correlated pairs $(x, x')$ to cancel noise |
| Control variates | Subtract a correlated quantity with known expectation |
| Stratified sampling | Partition the domain, sample each stratum proportionally |
| Latin hypercube | Stratify each marginal dimension |
| Rao–Blackwellization | Marginalize analytically some variables, sample the rest |
| Adaptive IS (AMIS, cross-entropy method) | Iteratively adapt $q$ toward $p$ or $q^*$ |
| Multiple IS / defensive mixtures | Mix in a wide component to guarantee bounded weights |

```mermaid
flowchart TD
    A["Target p(x) known up to constant"] --> B["Choose proposal q(x)<br/>covering p, heavier tails"]
    B --> C["Draw x_i ~ q, i = 1..N"]
    C --> D["Compute unnormalized weights<br/>w_i = p_tilde(x_i) / q(x_i)"]
    D --> E["Normalize weights"]
    E --> F["Compute N_eff"]
    F --> G{"N_eff acceptable?"}
    G -->|"Yes"| H["Estimate: sum of w_i f(x_i)"]
    G -->|"No"| I["Adapt / widen proposal or increase N"]
    I --> B
```

### Sequential Importance Sampling and Particle Filters

#### Recursive Bayesian Estimation Setting

For a state-space model with transition $p(x_t \mid x_{t-1}, u_t)$ and likelihood $p(z_t \mid x_t)$, the filtering posterior $p(x_t \mid z_{1:t}, u_{1:t})$ generally has no closed form when the model is nonlinear or non-Gaussian. A **particle filter** represents it with weighted samples (particles).

#### Sequential Importance Sampling (SIS)

Choose a proposal that factorizes sequentially, $q(x_{0:t} \mid z_{1:t}) = q(x_t \mid x_{t-1}, z_t)\,q(x_{0:t-1} \mid z_{1:t-1})$. The weight update is:

$$w_t^{(i)} \propto w_{t-1}^{(i)}\,\frac{p\left(z_t \mid x_t^{(i)}\right)\,p\left(x_t^{(i)} \mid x_{t-1}^{(i)}\right)}{q\left(x_t^{(i)} \mid x_{t-1}^{(i)}, z_t\right)}$$

**Bootstrap filter** (the simplest choice) uses the motion model as the proposal, $q = p(x_t \mid x_{t-1}, u_t)$, so the weight simplifies to the likelihood:

$$w_t^{(i)} \propto w_{t-1}^{(i)}\,p\left(z_t \mid x_t^{(i)}\right)$$

The **optimal proposal** $p(x_t \mid x_{t-1}, z_t)$ minimizes the one-step weight variance but is tractable only in special cases (e.g., linear-Gaussian observation). A common practical alternative builds the proposal from an EKF or UKF update per particle.

#### Weight Degeneracy and Resampling

Without intervention, the variance of the weights increases over time until one particle carries almost all the weight. **Resampling** replaces the weighted set by an unweighted set drawn in proportion to weights, discarding low-weight particles and duplicating high-weight ones. Resample when $N_{\text{eff}}$ falls below a threshold (commonly $N/2$, a heuristic).

| Scheme | Description | Notes |
| --- | --- | --- |
| Multinomial | $N$ independent draws from the weight distribution | Highest added variance |
| Stratified | One draw per stratum $[(i-1)/N, i/N)$ | Lower variance |
| Systematic | Single uniform offset, evenly spaced pointers | Lowest cost, low variance; widely used |
| Residual | Deterministic copies $\lfloor N\bar{w}^{(i)}\rfloor$, then resample remainder | Reduces variance |

Resampling introduces **sample impoverishment** (loss of particle diversity), which is mitigated by resampling only when needed, injecting roulette noise (jitter), regularized particle filters, or Rao–Blackwellization.

#### Particle Filter Algorithm (SIR)

```mermaid
flowchart LR
    A["Particles {x_{t-1}, w_{t-1}}"] --> B["Propagate<br/>x_t ~ q(. | x_{t-1}, u_t, z_t)"]
    B --> C["Weight update<br/>w_t = w_{t-1} * p(z_t | x_t) p(x_t | x_{t-1}) / q"]
    C --> D["Normalize weights"]
    D --> E{"N_eff < threshold?"}
    E -->|"Yes"| F["Resample<br/>(systematic)"]
    E -->|"No"| G["Keep weighted set"]
    F --> H["Estimate: weighted mean / mode"]
    G --> H
    H --> A
```

#### Application: Monte Carlo Localization (MCL)

A mobile robot tracks its pose $x_t = (x, y, \theta)$ on a known map using particles.

1. **Initialize**: uniform particles for global localization, or a Gaussian cluster for tracking.
2. **Predict**: sample each particle's new pose from the odometry motion model with noise.
3. **Update**: weight each particle by the likelihood of the LiDAR scan given that pose and the map (e.g., a likelihood-field or ray-casting beam model).
4. **Resample** when $N_{\text{eff}}$ is low.
5. **Estimate**: report the weighted mean (with circular mean for $\theta$) or the highest-density cluster.

**Adaptive variants**: KLD-sampling adapts the number of particles to the belief complexity using a Kullback–Leibler bound, and augmented MCL injects random particles when the average likelihood drops, which supports recovery from the "kidnapped robot" problem.

### Markov Chain Monte Carlo (Overview)

When direct or importance sampling from $p$ is impractical (high-dimensional posteriors), MCMC builds a Markov chain with stationary distribution $p$.

**Metropolis–Hastings**: from the current $x$, propose $x' \sim g(x' \mid x)$ and accept with probability:

$$\alpha = \min\left(1,\; \frac{\tilde{p}(x')\,g(x \mid x')}{\tilde{p}(x)\,g(x' \mid x)}\right)$$

This preserves **detailed balance** with respect to $p$, and only the unnormalized density is needed. Variants include Gibbs sampling (sample each variable from its full conditional), Hamiltonian Monte Carlo (uses gradients to propose distant states), and slice sampling. Practical use requires burn-in, thinning or autocorrelation-aware error estimates, and convergence diagnostics (e.g., the $\hat{R}$ statistic, effective sample size for correlated chains). Samples are correlated, so the effective sample size is smaller than the number of iterations.

| Aspect | Importance Sampling | MCMC |
| --- | --- | --- |
| Samples | Independent, weighted | Correlated, unweighted |
| Needs a good proposal | Global proposal covering $p$ | Local proposal; mixing quality matters |
| Normalizing constant | Estimated directly | Not directly available |
| Online / sequential | Natural (particle filters) | Awkward |
| High dimensions | Weights degenerate rapidly | Often more robust (especially HMC) |
| Diagnostics | $N_{\text{eff}}$, weight statistics | Trace plots, $\hat{R}$, autocorrelation |

### Implementation Examples

#### Plain MC, IS, and ESS

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(0)
N = 100_000

# Plain Monte Carlo for P(X > 4), X ~ N(0,1)
x = rng.normal(0, 1, N)
p_mc = np.mean(x > 4)

# Importance sampling with proposal q = N(4, 1)
xq = rng.normal(4, 1, N)
w = stats.norm.pdf(xq, 0, 1) / stats.norm.pdf(xq, 4, 1)
p_is = np.mean(w * (xq > 4))
se_is = np.std(w * (xq > 4), ddof=1) / np.sqrt(N)

print("True value :", stats.norm.sf(4))
print("Plain MC   :", p_mc)
print(f"IS         : {p_is:.3e} +/- {se_is:.1e}")

# Effective sample size for self-normalized weights
wn = w / w.sum()
print("N_eff:", 1.0 / np.sum(wn**2))
```

#### Log-Domain Weight Normalization

```python
import numpy as np

def normalize_log_weights(logw):
    """Stable normalization: subtract max before exponentiating."""
    m = np.max(logw)
    w = np.exp(logw - m)
    return w / w.sum()

def effective_sample_size(w):
    return 1.0 / np.sum(w**2)
```

Products of many likelihood terms underflow quickly, so accumulate log-weights and normalize with the max-subtraction (log-sum-exp) trick.

#### Systematic Resampling

```python
import numpy as np

def systematic_resample(weights, rng):
    N = len(weights)
    positions = (rng.random() + np.arange(N)) / N
    cumsum = np.cumsum(weights)
    cumsum[-1] = 1.0                      # guard against round-off
    return np.searchsorted(cumsum, positions)

# usage: idx = systematic_resample(w, rng); particles = particles[idx]; w[:] = 1/N
```

#### Bootstrap Particle Filter for 1D Nonlinear Tracking

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(1)

def f(x):                     # nonlinear motion
    return 0.5 * x + 25 * x / (1 + x**2)

def h(x):                     # nonlinear measurement
    return x**2 / 20.0

T, N = 50, 2000
q_std, r_std = 1.0, 1.0

# Simulate ground truth and measurements
x_true = np.zeros(T)
z = np.zeros(T)
x_true[0] = rng.normal(0, 1)
for t in range(1, T):
    x_true[t] = f(x_true[t - 1]) + rng.normal(0, q_std)
z = h(x_true) + rng.normal(0, r_std, T)

# Particle filter
particles = rng.normal(0, 2, N)
weights = np.full(N, 1.0 / N)
est = np.zeros(T)

for t in range(T):
    if t > 0:
        particles = f(particles) + rng.normal(0, q_std, N)    # propose from motion model
    logw = np.log(weights + 1e-300) + stats.norm.logpdf(z[t], h(particles), r_std)
    logw -= logw.max()
    weights = np.exp(logw)
    weights /= weights.sum()

    est[t] = np.sum(weights * particles)

    if 1.0 / np.sum(weights**2) < N / 2:                      # adaptive resampling
        cs = np.cumsum(weights); cs[-1] = 1.0
        idx = np.searchsorted(cs, (rng.random() + np.arange(N)) / N)
        particles = particles[idx]
        weights = np.full(N, 1.0 / N)

print("RMSE:", np.sqrt(np.mean((est - x_true) ** 2)))
```

Because the measurement $h(x) = x^2/20$ is sign-ambiguous, the posterior can be bimodal. The weighted mean can then be a poor summary, and a mode or cluster-based estimator may be preferable.

### Architecture and Design Guidance

```mermaid
flowchart TD
    ODO["Odometry / control u_t"] --> MM["Motion sampler<br/>(noise model)"]
    MM --> PS["Particle set<br/>states + log-weights"]
    SENS["Sensor data z_t"] --> LK["Likelihood model<br/>p(z | x, map)"]
    LK --> PS
    PS --> DG["Diagnostics<br/>N_eff, weight entropy, avg likelihood"]
    DG -->|"Low N_eff"| RS["Resampler"]
    RS --> PS
    DG -->|"Likelihood collapse"| INJ["Random / recovery particle injection"]
    INJ --> PS
    PS --> SUM["Summarizer<br/>mean, covariance, modes"]
    SUM --> OUT["Pose estimate + uncertainty to planner"]
```

- **Separate concerns**: motion sampler, likelihood model, resampler, and summarizer should be independent, testable modules with a seeded random number generator for reproducibility.
- **Parallelism**: particle propagation and weighting are embarrassingly parallel (multi-core, SIMD, or GPU); resampling and normalization require a synchronization or reduction step.
- **Budgeting**: choose $N$ from the compute budget and required accuracy. Adaptive particle counts (KLD-sampling) reduce cost when the belief is concentrated.
- **Publish uncertainty**: expose the covariance, $N_{\text{eff}}$, and multimodality indicators, not just a point estimate.
- **Reproducibility and safety**: log random seeds and weights in test runs; real-time systems should bound worst-case runtime.

### Practical Considerations

**Choosing the proposal**

- Cover the target's support and tails. Defensive mixtures (e.g., $q = \varepsilon\,q_{\text{wide}} + (1-\varepsilon)\,q_{\text{narrow}}$) bound the weights.
- In particle filters, the motion-model proposal fails when the likelihood is very peaked relative to the prior (accurate sensors, inaccurate motion): most particles land in low-likelihood regions. Remedies include likelihood-informed proposals, more particles, or inflating the measurement noise.

**Curse of dimensionality in IS**

- IS weights degenerate rapidly as dimension grows; the number of samples needed for a usable $N_{\text{eff}}$ may grow exponentially with the effective dimension. This is why particle filters are typically applied to low-dimensional states (e.g., 3-DoF pose), and why high-dimensional problems (full SLAM maps) use Rao–Blackwellization (FastSLAM) or optimization-based back ends. The exact scaling depends on the model.

**Sample impoverishment and particle deprivation**

- After resampling, particles may collapse to a few ancestors. Increase $N$, resample less often, add small jitter, or use regularization kernels.

**Random number generation**

- Use well-tested generators (PCG64, Philox) and independent streams per thread. Poor seeding of parallel streams creates correlated samples and silently biased results.

**Convergence and error reporting**

- Report the standard error alongside every MC estimate. For IS, base it on the weighted sample variance; for MCMC, use autocorrelation-adjusted effective sample size. Heavy-tailed weights can make the sample variance itself unreliable, so inspect the largest weights.

**Bias from self-normalization and resampling**

- Self-normalized IS and finite-$N$ particle filters carry bias that vanishes as $N \to \infty$. Consistency results hold under regularity conditions and do not guarantee performance at any specific $N$.

**Deterministic alternatives**

- For smooth, low-dimensional problems, sigma-point methods (UKF), Gaussian quadrature, or quasi-Monte Carlo may achieve a given accuracy with far fewer evaluations. MC is preferred when the model is strongly nonlinear, non-Gaussian, multimodal, or a black-box simulator.

### Common Pitfalls

- **Proposal with lighter tails than the target**: produces infinite-variance estimators and occasional catastrophic weights.
- **Forgetting the support condition**: regions where $p > 0$ but $q = 0$ are never sampled, causing silent bias.
- **Using unnormalized weights in the plain (non-self-normalized) estimator**: the plain estimator requires fully normalized $p$ and $q$.
- **Underflow** from multiplying many small likelihoods instead of summing log-weights.
- **Resampling every step** without checking $N_{\text{eff}}$, which needlessly destroys diversity.
- **Averaging angles linearly**: the mean of circular quantities must use a circular mean.
- **Trusting the weighted mean of a multimodal posterior**: it may lie in a low-probability region between modes.
- **Ignoring particle-count adequacy**: a filter can look stable while being overconfident; compare against consistency checks and repeated runs with different seeds.
- **Treating MCMC samples as independent**: this understates the error.
- **Correlated random streams** in parallel code.
- **Assuming the $1/\sqrt{N}$ rate guarantees practical accuracy**: the constant $\sigma_f^2$ can be huge for rare events or heavy-tailed integrands.

### Conclusion

Monte Carlo methods turn intractable integrals and expectations into sample averages whose error shrinks as $O(1/\sqrt{N})$ regardless of dimension. Importance sampling extends this by sampling from a convenient proposal and reweighting, enabling estimation of rare-event probabilities, normalizing constants, and expectations under unnormalized posteriors, provided the proposal covers the target well. Sequential importance sampling with resampling yields the particle filter, which realizes the Bayes filter for nonlinear, non-Gaussian, and multimodal robotic systems (as in Monte Carlo Localization). Sound practice requires log-domain weights, ESS monitoring, low-variance resampling, heavy-tailed or adaptive proposals, and explicit reporting of statistical error. Performance is model- and implementation-dependent and should be validated empirically.

**Related Topics**

- Particle Filters and Monte Carlo Localization
- Markov Chain Monte Carlo (Metropolis–Hastings, Gibbs, Hamiltonian Monte Carlo)
- Rao–Blackwellized Particle Filters and FastSLAM
- Adaptive Importance Sampling and the Cross-Entropy Method
- Sequential Monte Carlo Samplers
- Variance Reduction and Quasi-Monte Carlo
- Rare-Event Simulation for Safety Verification
- Sampling-Based Motion Planning (RRT, PRM)
- Unscented Transform and Sigma-Point Methods
- Bayesian Inference and Bayes Filter
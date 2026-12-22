## Particle Filters


### Overview

A **particle filter (PF)**, also called **Sequential Monte Carlo (SMC)**, is a recursive Bayesian estimator that represents the state posterior with a set of weighted random samples called **particles**. Unlike the Kalman filter, Extended Kalman Filter (EKF), and Unscented Kalman Filter (UKF), which summarize the belief by a mean and covariance (a single Gaussian), a particle filter can represent multimodal, skewed, and heavy-tailed distributions. It handles arbitrary nonlinear dynamics and non-Gaussian noise, at the price of computational cost that grows with the number of particles and, in general, with the state dimension.

In Cyber-Physical Systems (CPS) and Industry 4.0, particle filters are used where Gaussian assumptions break down: global localization of mobile robots and AGVs, indoor positioning with multipath-corrupted UWB or RF ranges, fault detection with hybrid (discrete-mode and continuous-state) models, prognostics of degradation, and tracking with ambiguous data association.

### Prerequisite Refresher: Recursive Bayesian Estimation

The system is modeled as a hidden Markov model with a state transition density $p(x_k \mid x_{k-1}, u_k)$ and a measurement likelihood $p(z_k \mid x_k)$. The **Bayes filter** recursively computes the posterior $p(x_k \mid z_{1:k})$:

Prediction (Chapman-Kolmogorov):

$$p(x_k \mid z_{1:k-1}) = \int p(x_k \mid x_{k-1}, u_k)\, p(x_{k-1} \mid z_{1:k-1})\, dx_{k-1}$$

Update (Bayes' rule):

$$p(x_k \mid z_{1:k}) = \frac{p(z_k \mid x_k)\, p(x_k \mid z_{1:k-1})}{p(z_k \mid z_{1:k-1})}$$

For linear-Gaussian models these integrals have closed forms (the Kalman filter). In general they do not, and the particle filter approximates them by Monte Carlo sampling.

### Core Concepts

#### Particle Representation

The posterior is approximated by $N$ weighted samples:

$$p(x_k \mid z_{1:k}) \approx \sum_{i=1}^{N} w_k^{(i)}\, \delta\!\left(x_k - x_k^{(i)}\right), \qquad \sum_{i=1}^{N} w_k^{(i)} = 1$$

where $\delta$ is the Dirac delta. Expectations are estimated by weighted sums, for example the posterior mean:

$$\hat{x}_k = \sum_{i=1}^{N} w_k^{(i)} x_k^{(i)}$$

#### Importance Sampling

Sampling directly from the posterior is generally impossible. **Importance sampling** draws samples from a tractable **proposal** (importance) density $q(x)$ and corrects with weights:

$$w^{(i)} \propto \frac{p(x^{(i)})}{q(x^{(i)})}, \qquad x^{(i)} \sim q(x)$$

**Sequential Importance Sampling (SIS)** extends this to trajectories. With proposal $q(x_k \mid x_{k-1}, z_k)$, the weight recursion is

$$w_k^{(i)} \propto w_{k-1}^{(i)}\, \frac{p(z_k \mid x_k^{(i)})\, p(x_k^{(i)} \mid x_{k-1}^{(i)}, u_k)}{q(x_k^{(i)} \mid x_{k-1}^{(i)}, z_k)}$$

#### Weight Degeneracy and Resampling

In plain SIS, the variance of the weights increases over time. After a few steps, almost all weight sits on one particle (**degeneracy**), wasting computation on particles with negligible weight. Two remedies are used together:

1. **Resampling:** draw a new particle set from the current one with probability proportional to weight, then reset all weights to $1/N$. High-weight particles are duplicated and low-weight particles are dropped.
2. **A good proposal:** one that incorporates the latest measurement reduces weight variance.

The **effective sample size (ESS)** quantifies degeneracy:

$$N_{\text{eff}} = \frac{1}{\sum_{i=1}^{N}\left(w_k^{(i)}\right)^2}$$

$N_{\text{eff}} = N$ when all weights are equal, and $N_{\text{eff}} = 1$ when one particle holds all the weight. A common policy is to resample only when $N_{\text{eff}} < N/2$ (a typical threshold, which can be tuned).

Resampling introduces its own problem, **sample impoverishment**: repeated duplication reduces particle diversity, especially when process noise is small.

### Bootstrap Particle Filter (SIR)

The **bootstrap filter**, or Sampling Importance Resampling (SIR), uses the transition prior as the proposal: $q(x_k \mid x_{k-1}, z_k) = p(x_k \mid x_{k-1}, u_k)$. The weight update then simplifies to the likelihood:

$$w_k^{(i)} \propto w_{k-1}^{(i)}\, p(z_k \mid x_k^{(i)})$$

**Algorithm**

1. **Initialize:** draw $x_0^{(i)} \sim p(x_0)$, set $w_0^{(i)} = 1/N$.
2. **Predict (propagate):** $x_k^{(i)} \sim p(x_k \mid x_{k-1}^{(i)}, u_k)$, which means applying the dynamics $f$ and adding a sampled process-noise draw.
3. **Weight:** $w_k^{(i)} \propto w_{k-1}^{(i)}\, p(z_k \mid x_k^{(i)})$, then normalize.
4. **Estimate:** compute $\hat{x}_k$ and, if needed, the covariance from the weighted particles.
5. **Resample** if $N_{\text{eff}}$ falls below the threshold.
6. Repeat from step 2 for the next time step.

```mermaid
flowchart TD
    A["Initialize N particles from prior p(x0), weights 1/N"] --> B["Predict: propagate each particle through f with sampled process noise"]
    B --> C["Weight: w_i = w_i * p(z_k | x_i)"]
    C --> D["Normalize weights"]
    D --> E["Estimate: weighted mean / covariance"]
    E --> F{"N_eff < threshold?"}
    F -- "Yes" --> G["Resample, reset weights to 1/N"]
    F -- "No" --> H["Keep particles and weights"]
    G --> B
    H --> B
```

### Resampling Schemes

| Scheme | Idea | Properties |
| --- | --- | --- |
| Multinomial | Draw $N$ independent samples from the weight distribution | Simplest, highest resampling variance |
| Stratified | One random draw in each of $N$ equal strata of the cumulative weights | Lower variance than multinomial |
| Systematic | A single random offset, then $N$ evenly spaced points on the cumulative weights | Lowest cost, $O(N)$, widely used, low variance |
| Residual | Deterministically copy $\lfloor N w^{(i)} \rfloor$ of each particle, resample the remainder | Lower variance, slightly more bookkeeping |

Systematic resampling is a common default. In rare cases with periodic structure in the weights it can behave poorly, so stratified resampling is a safe alternative.

### Worked Example: Nonlinear Benchmark Model

**Example**

A widely used scalar benchmark for nonlinear filtering is

$$x_k = \frac{x_{k-1}}{2} + \frac{25\,x_{k-1}}{1 + x_{k-1}^2} + 8\cos(1.2\,k) + w_k, \qquad z_k = \frac{x_k^2}{20} + v_k$$

with $w_k \sim \mathcal{N}(0, Q)$ and $v_k \sim \mathcal{N}(0, R)$. The measurement depends on $x_k^2$, so a measurement cannot tell the sign of the state apart. The true posterior is therefore **bimodal** (peaks near $+x$ and $-x$), which an EKF or UKF cannot represent with a single Gaussian.

```python
import numpy as np

rng = np.random.default_rng(42)

def f(x, k):
    return x / 2.0 + 25.0 * x / (1.0 + x**2) + 8.0 * np.cos(1.2 * k)

def h(x):
    return x**2 / 20.0

def systematic_resample(w, rng):
    N = len(w)
    positions = (rng.random() + np.arange(N)) / N
    cumsum = np.cumsum(w)
    cumsum[-1] = 1.0                     # guard against rounding error
    return np.searchsorted(cumsum, positions)

def particle_filter(z_seq, N=1000, Q=10.0, R=1.0, P0=5.0, rng=rng):
    T = len(z_seq)
    x = rng.normal(0.0, np.sqrt(P0), N)  # initial particles
    w = np.full(N, 1.0 / N)
    est = np.zeros(T)
    for k in range(1, T + 1):
        # 1. propagate through the dynamics with sampled process noise
        x = f(x, k) + rng.normal(0.0, np.sqrt(Q), N)

        # 2. weight by the Gaussian likelihood (log domain for stability)
        resid = z_seq[k - 1] - h(x)
        logw = np.log(w + 1e-300) - 0.5 * resid**2 / R
        logw -= logw.max()
        w = np.exp(logw)
        w /= w.sum()

        # 3. estimate
        est[k - 1] = np.sum(w * x)

        # 4. resample when degenerate
        n_eff = 1.0 / np.sum(w**2)
        if n_eff < N / 2:
            idx = systematic_resample(w, rng)
            x = x[idx]
            w = np.full(N, 1.0 / N)
    return est
```

**Output**

Exact numbers depend on the random seed, noise levels, and particle count, so none are fixed here. In typical runs of this benchmark, the particle filter tracks the state through the sign ambiguity, and the weighted particle histogram shows two clusters when the sign is ambiguous. An EKF on the same data commonly diverges or locks onto the wrong branch. The posterior **mean** of a bimodal distribution lies between the modes and may not represent a likely state, so in such cases a mode or a cluster-based estimate is more informative than the mean.

### Worked Example: Robot Localization (Monte Carlo Localization)

**Monte Carlo Localization (MCL)** is the standard application of the bootstrap particle filter to mobile robots and AGVs. Each particle is a hypothesis of the pose $(p_x, p_y, \theta)$ on a known map.

- **Motion update:** apply the odometry model to each particle with sampled noise.
- **Measurement update:** compute the likelihood of the actual sensor scan (for example LiDAR) given the map and the particle's pose.
- **Global localization:** initialize particles uniformly over the free space, and the filter converges as the robot moves and observes distinguishing features. The "kidnapped robot" problem is handled by injecting a small fraction of random particles, which allows recovery from a wrong convergence.

```python
def mcl_step(particles, weights, u, dt, scan, likelihood_fn, rng,
             motion_std=(0.02, 0.02, 0.01)):
    """particles: (N,3) array of [x, y, theta]; u = (v, omega)."""
    N = len(particles)
    v, w_ang = u

    # Motion update with sampled noise
    noise = rng.normal(0.0, motion_std, size=(N, 3))
    th = particles[:, 2]
    particles[:, 0] += v * np.cos(th) * dt + noise[:, 0]
    particles[:, 1] += v * np.sin(th) * dt + noise[:, 1]
    particles[:, 2] = (th + w_ang * dt + noise[:, 2] + np.pi) % (2 * np.pi) - np.pi

    # Measurement update: user-supplied map-based scan likelihood
    weights = weights * np.array([likelihood_fn(scan, p) for p in particles])
    weights += 1e-300
    weights /= weights.sum()

    # Resample if needed
    if 1.0 / np.sum(weights**2) < N / 2:
        idx = systematic_resample(weights, rng)
        particles = particles[idx]
        weights = np.full(N, 1.0 / N)
    return particles, weights
```

**Key Points**

- Heading is an angle, so wrap it and use a circular mean when estimating $\theta$.
- Adaptive variants such as **KLD-sampling** adjust $N$ online using the Kullback-Leibler divergence between the particle approximation and the true posterior. They use few particles when the belief is concentrated and many when it is spread out.
- The likelihood function is often a "beam model" or "likelihood-field model" built from the occupancy map. Its design strongly affects robustness.

### Variants and Improvements

| Variant | Idea | Benefit |
| --- | --- | --- |
| Auxiliary Particle Filter (APF) | Pre-select particles using a look-ahead of the next measurement before propagating | Better when the likelihood is peaked relative to the prior |
| Optimal / locally optimal proposal | Sample from $p(x_k \mid x_{k-1}, z_k)$ when tractable | Minimizes weight variance given the previous state |
| Extended / Unscented Particle Filter | Use an EKF or UKF per particle to build the proposal | Proposal incorporates the current measurement, reducing degeneracy |
| Regularized Particle Filter | Resample from a kernel-smoothed density | Counters impoverishment |
| Rao-Blackwellized Particle Filter (RBPF) | Sample only the nonlinear part of the state and handle the conditionally linear-Gaussian part analytically with Kalman filters | Lower variance and dimension of the sampled space |
| Particle filters with MCMC move steps | Apply an MCMC kernel after resampling | Restores diversity |
| Parallel / distributed PFs | Split particles across threads, GPUs, or nodes | Real-time operation at high $N$ |

The **Rao-Blackwellized** approach is central in practice. For example, in FastSLAM the robot trajectory is sampled with particles, while each landmark position is estimated analytically with a small EKF conditioned on that trajectory.

### Parameter Estimation and Joint State-Parameter Filtering

Unknown parameters $\theta$ (for example a degradation rate or friction coefficient) can be appended to the state, $\tilde{x} = [x^\top, \theta^\top]^\top$, with a random-walk model $\theta_k = \theta_{k-1} + \eta_k$. Naive augmentation causes the parameter particles to collapse onto few values because parameters have no dynamics to re-diversify them. Standard remedies include artificial dynamics (a small $\eta_k$), kernel smoothing (Liu-West), and Rao-Blackwellization of conditionally linear parameters.

### Comparison with Kalman-Type Filters

| Aspect | EKF / UKF | Particle filter |
| --- | --- | --- |
| Belief representation | Single Gaussian (mean, covariance) | Weighted samples, arbitrary distributions |
| Multimodality | Not representable | Representable |
| Noise assumptions | Gaussian, additive (usually) | Arbitrary, provided the likelihood can be evaluated |
| Model requirement | Differentiable (EKF) or evaluable (UKF) | Only simulable transition and evaluable likelihood |
| Computational cost | Polynomial in $n$ ($O(n^3)$) | Linear in $N$, but $N$ needed can grow rapidly with state dimension |
| Accuracy for a given effort | Excellent when approximately linear-Gaussian | Better for strongly non-Gaussian problems |
| Output variability | Deterministic | Stochastic (different runs give different results) |
| Embedded footprint | Small | Larger, with memory proportional to $N \times n$ |

**Curse of dimensionality.** [Inference] The number of particles required for a given accuracy generally grows quickly with state dimension, because the likelihood concentrates in a small region of a large space, so most particles receive negligible weight. Particle filters are therefore most effective for low-to-moderate dimensional states or with Rao-Blackwellization, and behavior varies by problem.

### Practical Engineering Concerns

- **Log-domain weights:** accumulate log-likelihoods and subtract the maximum before exponentiating to avoid underflow, especially with many sensor readings per step.
- **Likelihood overconfidence:** if the measurement model is too narrow (an overly small $R$), a few particles dominate and the filter collapses. Inflate $R$ slightly or temper the likelihood (using $p(z\mid x)^{\gamma}$ with $\gamma<1$) to guard against model mismatch.
- **Process noise:** too little process noise worsens impoverishment, and too much wastes particles. Tune it using consistency checks on simulated or logged data.
- **Choosing $N$:** start from a few hundred to a few thousand for low-dimensional problems and increase until estimates stop changing noticeably. These counts are rules of thumb, and the right value depends on the problem.
- **Estimators from weighted particles:** use the weighted mean for unimodal posteriors, the maximum-weight particle or a cluster mode for multimodal ones, and a weighted covariance for uncertainty. For angles, use a circular mean.
- **Real-time determinism:** a fixed particle count gives a predictable computation budget. Adaptive $N$ makes timing variable, which matters in hard real-time CPS.
- **Parallelism:** propagation and weighting are embarrassingly parallel across particles. Resampling needs a global cumulative sum, but still parallelizes with prefix-sum techniques on GPUs.
- **Reproducibility and testing:** seed random generators in tests, and compare against a high-$N$ reference run or an exact solution on a linear-Gaussian problem, where the Kalman filter provides ground truth.
- **Out-of-sequence and multi-rate data:** apply weighting per sensor as measurements arrive, propagating particles to each measurement timestamp.

### Applications in CPS and Industry 4.0

| Domain | Use | Why a particle filter |
| --- | --- | --- |
| AGV and mobile robot localization | MCL on warehouse or factory floor maps | Multimodal belief during global localization |
| Indoor positioning (UWB, Wi-Fi, BLE) | Position from range or signal-strength measurements | Non-Gaussian multipath errors, map constraints such as walls |
| Object and target tracking | Multi-object tracking with clutter and occlusion | Non-Gaussian measurement models, ambiguous association |
| Fault detection and diagnosis | Hybrid estimation of discrete fault modes and continuous states | Naturally handles mixed discrete-continuous state |
| Prognostics and remaining useful life | Degradation state and parameter tracking with nonlinear or non-Gaussian growth models | Propagates uncertainty into future failure-time distributions |
| Digital twins | Synchronizing a nonlinear twin with sensor data | Flexible to arbitrary simulation models |
| Process monitoring | Nonlinear chemical or thermal processes with constraints | Constraints and non-Gaussian noise are handled by sampling |

### Common Pitfalls

- **Forgetting to normalize weights** or normalizing before applying the log-sum-exp shift, leading to NaNs.
- **Resampling at every step** without a threshold, which accelerates impoverishment.
- **Using the mean of a multimodal posterior** as a state estimate, which can lie in a low-probability region.
- **Too-small particle sets** in high dimensions, causing silent filter collapse that looks like confident but wrong estimates.
- **Ignoring angle wrapping** when computing means, residuals, or noise on orientation states.
- **Reusing a single random generator across particles incorrectly** in parallel code, which creates correlated noise. Use independent streams per thread.

**Conclusion**

Particle filters approximate the full Bayesian posterior with weighted samples, which lets them handle strong nonlinearity, non-Gaussian noise, and multimodal beliefs where Kalman-type filters fail. The core machinery is importance sampling plus resampling, with ESS monitoring to control degeneracy. Their main limitations are computational cost that grows with state dimension, sample impoverishment, and stochastic output. Rao-Blackwellization, good proposals, adaptive particle counts, and careful likelihood design make them practical in CPS applications such as AGV localization, indoor positioning, fault diagnosis, and prognostics.

**Related Topics**

- Sequential Importance Sampling theory and convergence results
- Auxiliary and Rao-Blackwellized Particle Filters (FastSLAM)
- KLD-sampling and adaptive Monte Carlo Localization
- Unscented and Extended Particle Filters
- Particle MCMC and smoothing (forward-backward, particle smoothers)
- Joint state-parameter estimation with Liu-West kernel smoothing
- Multi-target tracking (PHD filters, multi-Bernoulli filters)
- Moving Horizon Estimation as an optimization-based alternative
- GPU-accelerated and distributed particle filtering
- Prognostics and remaining-useful-life estimation with particle filters
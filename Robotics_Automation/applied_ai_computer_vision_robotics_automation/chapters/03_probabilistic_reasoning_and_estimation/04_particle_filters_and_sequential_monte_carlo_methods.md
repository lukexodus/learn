## Particle Filters and Sequential Monte Carlo Methods


### Overview

Particle filters implement recursive Bayesian estimation using a set of discrete, weighted samples ("particles") rather than a parametric distribution like a Gaussian. This nonparametric representation allows particle filters to approximate arbitrary probability distributions — multi-modal, non-Gaussian, or defined over nonlinear/discontinuous state spaces — where the Kalman filter, Extended Kalman filter (EKF), and Unscented Kalman filter (UKF) are all restricted to unimodal Gaussian approximations. This generality comes at the cost of computational expense and sampling-related approximation error, making particle filters best suited to problems where Gaussian assumptions genuinely fail, such as global localization and certain SLAM formulations. The underlying technique is a specific instance of the broader class of **Sequential Monte Carlo (SMC)** methods.

### Core Idea: Representing Belief as Weighted Samples

A particle filter approximates the posterior belief $bel(x_t)$ with a set of $M$ particles, each a hypothesized state, paired with an importance weight:

$$\mathcal{X}_t = \{x_t^{[1]}, x_t^{[2]}, \dots, x_t^{[M]}\}, \qquad \{w_t^{[1]}, w_t^{[2]}, \dots, w_t^{[M]}\}$$

The true posterior is approximated as a weighted sum of Dirac delta functions centered at each particle:

$$p(x_t \mid z_{1:t}) \approx \sum_{m=1}^{M} w_t^{[m]} \, \delta(x_t - x_t^{[m]})$$

**Key Points**

- As $M \to \infty$, this approximation converges to the true posterior distribution regardless of its shape — this is the theoretical justification for using particle filters on problems where Gaussian-based filters are known to fail
- In practice $M$ is finite (commonly hundreds to tens of thousands of particles in robotics applications), so the approximation quality is bounded by sampling density — regions of the state space with few particles are poorly represented regardless of their true probability mass
- Unlike the Kalman filter family, no closed-form mean/covariance parameterizes the belief; the "estimate" is typically extracted as a weighted mean, the highest-weighted particle, or a clustering of particles depending on the application

### The Particle Filter Algorithm (Sequential Importance Resampling)

```mermaid
flowchart TD
    A["Particle set at t-1:
    M weighted particles"] --> B["SAMPLE: draw each particle x_t[m]
    from motion model p(x_t | u_t, x_t-1[m])"]
    B --> C["WEIGHT: compute importance weight
    w_t[m] = p(z_t | x_t[m])"]
    C --> D["NORMALIZE weights
    so they sum to 1"]
    D --> E{Effective sample size
    too low?}
    E -->|Yes| F["RESAMPLE: draw M new particles
    with probability proportional to weight"]
    E -->|No| G["Keep current particle set"]
    F --> H["Particle set at t"]
    G --> H
    H -.->|next timestep| A
```

**1. Sampling (prediction) step:** For each particle $x_{t-1}^{[m]}$, sample a new particle from the motion model:

$$x_t^{[m]} \sim p(x_t \mid u_t, x_{t-1}^{[m]})$$

**2. Weighting (correction) step:** Assign an importance weight based on how well the particle explains the observed measurement:

$$w_t^{[m]} = p(z_t \mid x_t^{[m]})$$

**3. Normalization:** Normalize weights to sum to 1:

$$w_t^{[m]} \leftarrow \frac{w_t^{[m]}}{\sum_{k=1}^{M} w_t^{[k]}}$$

**4. Resampling:** Draw $M$ new particles from the current set with replacement, with probability proportional to weight, and reset all weights to $1/M$.

**Key Points**

- The sampling step propagates particles through the same (possibly highly nonlinear) motion model used elsewhere, but does so by direct simulation rather than linearization — this is why particle filters handle nonlinearity without any Jacobian or sigma-point machinery
- The weighting step is where the actual measurement data enters — a particle whose hypothesized state poorly matches the observed measurement receives a low weight and is effectively "voted out" during resampling
- Resampling concentrates particles in high-probability regions of the state space and discards particles in low-probability regions — this is what prevents the particle set from spreading indefinitely toward states that no longer explain the data

### Resampling and Particle Degeneracy

Without resampling, particle weights tend to become increasingly skewed over time — after enough timesteps, nearly all probability mass concentrates on a single particle while the rest carry near-zero weight, a failure mode called **particle degeneracy** or **weight collapse**. This wastes computation on particles that contribute negligibly to the estimate.

**Effective sample size** is a common diagnostic for when resampling is needed:

$$N_{eff} = \frac{1}{\sum_{m=1}^{M} (w_t^{[m]})^2}$$

$N_{eff}$ ranges from 1 (total degeneracy, all weight on one particle) to $M$ (uniform weights). Resampling is commonly triggered only when $N_{eff}$ drops below a threshold (e.g., $M/2$), rather than at every timestep, since resampling itself introduces its own approximation error.

**Common resampling schemes:**

| Method | Description |
| --- | --- |
| Multinomial resampling | Draw $M$ independent samples from the categorical distribution defined by particle weights |
| Systematic resampling | Deterministic spacing with a single random offset; lower variance than multinomial, commonly preferred in practice |
| Stratified resampling | Divides weight range into $M$ equal strata, one sample per stratum |
| Residual resampling | Deterministically keeps particles proportional to the integer part of $Mw^{[m]}$, resamples the remainder |

[Inference] Systematic resampling is widely used in robotics particle filter implementations specifically because it produces lower-variance resampled sets than naive multinomial resampling at comparable computational cost, though the practical difference is most pronounced with smaller particle counts.

**Sample impoverishment:** A related failure mode where resampling repeatedly duplicates a small number of high-weight particles, causing the particle set to lose diversity — after many resample cycles, all particles may trace back to very few original ancestors, degrading the filter's ability to represent genuine uncertainty. Adding small random jitter (roughening) after resampling is a common mitigation.

### Implementation Example: Particle Filter for Robot Localization

```python
import numpy as np

def motion_model_sample(particles, u, dt, noise_std):
    v, omega = u
    n = len(particles)
    noisy_v = v + np.random.normal(0, noise_std[0], n)
    noisy_omega = omega + np.random.normal(0, noise_std[1], n)

    particles[:, 0] += noisy_v * dt * np.cos(particles[:, 2])
    particles[:, 1] += noisy_v * dt * np.sin(particles[:, 2])
    particles[:, 2] += noisy_omega * dt
    return particles

def measurement_weight(particles, z, landmark, sensor_std):
    dx = landmark[0] - particles[:, 0]
    dy = landmark[1] - particles[:, 1]
    expected_range = np.sqrt(dx**2 + dy**2)
    # Gaussian likelihood of observed range given each particle's hypothesis
    weights = np.exp(-0.5 * ((z - expected_range) / sensor_std) ** 2)
    return weights / (np.sum(weights) + 1e-300)

def effective_sample_size(weights):
    return 1.0 / np.sum(weights ** 2)

def systematic_resample(particles, weights):
    M = len(weights)
    positions = (np.arange(M) + np.random.uniform()) / M
    cumulative_sum = np.cumsum(weights)
    indices = np.searchsorted(cumulative_sum, positions)
    return particles[indices]

# Particle filter step
def particle_filter_step(particles, weights, u, z, landmark, dt,
                          motion_noise, sensor_std):
    particles = motion_model_sample(particles, u, dt, motion_noise)
    weights = measurement_weight(particles, z, landmark, sensor_std)

    if effective_sample_size(weights) < len(particles) / 2:
        particles = systematic_resample(particles, weights)
        weights = np.full(len(particles), 1.0 / len(particles))

    return particles, weights
```

**Output**

Running this over successive timesteps produces a particle cloud that initially spreads (reflecting motion uncertainty), then concentrates around the true robot pose as range measurements to the landmark are incorporated — visually, the cloud narrows from a diffuse scatter to a tight cluster as evidence accumulates.

### Monte Carlo Localization (MCL)

Particle filters applied specifically to robot localization are known as **Monte Carlo Localization**, one of the most widely deployed particle filter applications in mobile robotics, including as the default localization approach in ROS's `amcl` package.

```mermaid
flowchart LR
    A[Initial particle set:
    uniform over map, or
    known start pose] --> B[Motion update
    from odometry]
    B --> C[Weight update
    from laser scan match
    against occupancy grid map]
    C --> D[Resample]
    D --> E{Converged to
    single mode?}
    E -->|No, multi-modal| B
    E -->|Yes| F[Pose estimate = 
    weighted particle mean]
```

**Key Points**

- MCL's ability to represent multi-modal beliefs is essential for the **global localization** problem — where a robot has no prior pose estimate and must determine its location from scratch, potentially amid several ambiguous, geometrically similar candidate locations (e.g., symmetric corridors) — a scenario where EKF/UKF-based localization (unimodal by construction) cannot represent the ambiguity correctly
- **Adaptive Monte Carlo Localization (AMCL)** dynamically varies the particle count: using more particles when uncertainty is high (e.g., during global localization or after a "kidnapped robot" event) and fewer once the filter has converged to a single mode, balancing accuracy against computational cost
- The **kidnapped robot problem** — where a well-localized robot is abruptly moved to an unknown location — is addressed in practice by periodically injecting a small fraction of randomly distributed particles, giving the filter a mechanism to recover from a scenario the deterministic motion/measurement update alone cannot escape

### Particle Filters vs. Kalman Filter Family

| Property | KF / EKF / UKF | Particle Filter |
| --- | --- | --- |
| Belief representation | Single Gaussian (mean, covariance) | Set of weighted samples |
| Multi-modal beliefs | Not representable | Natively representable |
| Nonlinear models | Requires linearization (EKF) or sigma points (UKF) | Direct simulation, no approximation of the model itself |
| Computational cost | Low (closed-form matrix operations) | Scales with particle count $M$, often much higher |
| Convergence guarantee | Optimal under linear-Gaussian assumptions | Asymptotically exact as $M \to \infty$ |
| Curse of dimensionality | Scales polynomially with state dimension | Required particle count grows rapidly with state dimension |

[Inference] Particle filters are generally considered impractical for very high-dimensional state spaces (e.g., full SLAM maps with many landmarks) because the number of particles needed to adequately cover the space grows sharply with dimensionality; this motivates hybrid approaches like FastSLAM, which factors the problem so only a lower-dimensional component (robot pose) is represented by particles while landmark estimates are tracked with per-particle EKFs.

### Common Pitfalls

- **Insufficient particle count for the true state space:** too few particles fail to adequately cover a multi-modal or high-dimensional posterior, causing the filter to silently converge to an incorrect mode
- **Resampling too aggressively:** resampling at every single timestep (rather than only when $N_{eff}$ drops) accelerates sample impoverishment without a corresponding benefit, and is a common implementation default that degrades long-run filter diversity
- **Zero-weight collapse from overly peaked likelihood functions:** an overly confident (narrow) sensor model can assign essentially zero weight to every particle if none happens to precisely match the measurement, especially with small particle counts — this can be mitigated by widening the effective sensor noise model or increasing particle density near expected regions
- **Ignoring the kidnapped robot / recovery scenario:** a particle filter that has fully converged (low particle diversity) has limited ability to recover from a sudden, large discrepancy between belief and true state unless explicit particle injection or diversity-preservation mechanisms are included

**Related Topics**

- FastSLAM and Rao-Blackwellized particle filters for SLAM
- Monte Carlo Localization (`amcl`) implementation details in ROS
- Importance sampling and proposal distribution design
- Occupancy grid mapping and laser scan matching
- Comparison of filtering vs. smoothing (batch optimization) approaches to state estimation
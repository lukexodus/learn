## Particle Filters


### Overview

Particle filters (also called Sequential Monte Carlo methods) are non-parametric implementations of the recursive Bayes filter that represent a probability distribution using a finite set of weighted random samples ("particles") rather than a closed-form parametric distribution (such as the Gaussian assumed by the Kalman filter family). This makes particle filters uniquely suited to robotic estimation problems involving strongly non-Gaussian, multimodal, or discontinuous belief distributions — most notably global robot localization, where a robot's position may plausibly correspond to several distinct hypotheses before sufficient evidence disambiguates them.

### Motivation: Beyond the Gaussian Assumption

**Key Points**

- The Kalman filter family (KF, EKF, UKF) all represent the belief state as a single Gaussian distribution, fully described by a mean and covariance — this is computationally efficient but fundamentally incapable of representing multiple simultaneously plausible hypotheses (multimodality) or arbitrarily shaped, skewed, or discontinuous distributions.
- Many real robotic estimation problems are genuinely multimodal: a robot placed in a symmetric or repetitive environment (e.g., a long featureless corridor with repeated doorways) may have several equally likely position hypotheses that a Gaussian filter cannot represent, but a particle filter can, simply by maintaining particles clustered at each hypothesis.
- Particle filters make no assumption about the noise distribution shape or the linearity of the process/measurement models — they can operate with arbitrary, non-Gaussian noise and highly nonlinear models, at the cost of requiring enough particles to adequately sample the relevant regions of the state space.

### Core Algorithm: Sequential Importance Resampling (SIR)

The most common particle filter variant, often called the **bootstrap filter** or **SIR filter**, maintains a set of $N$ particles $\{x_k^{(i)}\}_{i=1}^{N}$, each with an associated weight $w_k^{(i)}$, approximating the posterior as:

$$p(x_k \mid z_{1:k}) \approx \sum_{i=1}^{N} w_k^{(i)} \, \delta(x_k - x_k^{(i)})$$

where $\delta(\cdot)$ is the Dirac delta function, and weights sum to 1.

```mermaid
flowchart TD
    A["Particle Set at k-1: {x(i), w(i)}"] --> B[Prediction: propagate each particle through motion model, adding process noise]
    B --> C[Predicted particles - unweighted]
    D[Measurement z_k] --> E[Weight Update: reweight each particle by likelihood p(z_k | x(i))]
    C --> E
    E --> F[Normalize weights]
    F --> G{Effective Sample Size low?}
    G -->|Yes| H[Resample - duplicate high-weight, discard low-weight particles]
    G -->|No| I[Keep current weighted particle set]
    H --> J["Particle Set at k: {x(i), w(i)}"]
    I --> J
    J -.next cycle.-> A
```

#### Step 1: Prediction (Sampling)

Each particle is propagated through the process model, with process noise sampled and added individually per particle:

$$x_k^{(i)} \sim p(x_k \mid x_{k-1}^{(i)}, u_k)$$

**Key Points**

- Because each particle is propagated independently through the (possibly highly nonlinear) true process model with individually sampled noise, this step requires no linearization whatsoever — a key structural advantage over the EKF/UKF for strongly nonlinear or discontinuous dynamics.

#### Step 2: Weight Update (Correction)

Each particle's weight is updated proportionally to how well it explains the observed measurement, via the likelihood function:

$$w_k^{(i)} = w_{k-1}^{(i)} \cdot p(z_k \mid x_k^{(i)})$$

followed by normalization: $w_k^{(i)} \leftarrow w_k^{(i)} / \sum_j w_k^{(j)}$.

**Key Points**

- Particles whose predicted state is highly consistent with the actual measurement receive high weight; particles inconsistent with the measurement are down-weighted — over successive steps, weight naturally concentrates on particles tracking the true state well.

#### Step 3: Resampling

**Key Points**

- Without resampling, after several iterations nearly all probability weight tends to concentrate on very few particles (often just one), while the rest carry negligible weight — a phenomenon called **particle depletion** or **weight degeneracy**, which wastes computation on particles that no longer meaningfully contribute to the estimate.
- **Resampling** addresses this by drawing a new set of $N$ particles from the current weighted set with probability proportional to their weights (probabilistically duplicating high-weight particles and discarding low-weight ones), then resetting all weights to $1/N$.
- A common trigger criterion for resampling is the **Effective Sample Size (ESS)**:

$$N_{eff} = \frac{1}{\sum_{i=1}^{N} (w^{(i)})^2}$$

Resampling only when $N_{eff}$ falls below a threshold (e.g., $N/2$) avoids unnecessary resampling, which itself introduces additional sampling variance (a phenomenon sometimes called **sample impoverishment**, where repeated resampling without sufficient process noise causes particle diversity to collapse toward very few distinct values).

- **Systematic resampling** and **stratified resampling** are commonly preferred over simple multinomial resampling because they reduce the additional variance introduced by the resampling step itself, generally improving overall filter performance for the same particle count. [Inference: specific relative performance depends on the problem and implementation.]

### Practical Example: Particle Filter for 1D Robot Localization (Python, conceptual)

```python
import numpy as np

def particle_filter_step(particles, weights, control, measurement,
                          motion_noise_std, measurement_fn, likelihood_std):
    N = len(particles)

    # Prediction: propagate each particle with the motion model + noise
    particles = particles + control + np.random.normal(0, motion_noise_std, N)

    # Weight update: likelihood of the measurement given each particle's predicted state
    predicted_measurements = measurement_fn(particles)
    errors = measurement - predicted_measurements
    likelihoods = np.exp(-0.5 * (errors / likelihood_std) ** 2)
    weights = weights * likelihoods
    weights += 1e-300  # avoid total weight collapse to zero
    weights /= np.sum(weights)

    # Effective sample size
    n_eff = 1.0 / np.sum(weights ** 2)

    if n_eff < N / 2:
        # Systematic resampling
        positions = (np.arange(N) + np.random.uniform()) / N
        cumulative_sum = np.cumsum(weights)
        indices = np.searchsorted(cumulative_sum, positions)
        particles = particles[indices]
        weights = np.full(N, 1.0 / N)

    estimate = np.sum(particles * weights)
    return particles, weights, estimate
```

**Key Points**

- The small additive constant (`1e-300`) before normalization is a common defensive-programming practice preventing division-by-zero if all particle likelihoods underflow to exactly zero — a real numerical risk when likelihoods are computed as products of many small probabilities or when particles are all far from consistent with the measurement (e.g., after a sensor jump or kidnapped-robot scenario).
- The estimate returned here is the weighted mean of the particle set — a common point-estimate summary, though for genuinely multimodal distributions the weighted mean may fall in a low-probability region *between* modes, making mode-seeking summaries (e.g., taking the highest-weight particle, or clustering particles first) sometimes more appropriate depending on the application. [Inference]

### The Particle Filter and the Kidnapped Robot Problem

**Key Points**

- The **kidnapped robot problem** — where a robot is suddenly and unknowingly moved to a new location — is a canonical stress test for localization algorithms, since a Gaussian filter tracking a single hypothesis near the old (now incorrect) location cannot recover without an explicit re-initialization mechanism.
- Particle filters can handle this more gracefully by maintaining some probability mass distributed across the state space; techniques such as periodically injecting a small fraction of randomly distributed particles (sometimes called "particle injection" or used in the **Augmented MCL** algorithm) improve recovery from localization failure by ensuring some particles are always available near the new true location even after apparent convergence elsewhere. [Inference: specific algorithmic variant and injection strategy differ across implementations and literature.]

### Monte Carlo Localization (MCL): The Canonical Robotics Application

**Key Points**

- **Monte Carlo Localization** is the direct, widely used application of the particle filter to mobile robot localization: particles represent hypothesized robot poses (position and orientation), the motion model propagates particles according to odometry (with added noise to reflect actuation uncertainty), and the measurement model (commonly based on range sensors like LiDAR compared against a known map) reweights particles by how well their hypothesized pose is consistent with the observed sensor scan.
- MCL is standard in the ROS ecosystem (e.g., the `amcl` package) for localizing a robot within a pre-built occupancy grid map, and remains one of the most cited canonical use cases motivating the practical development and adoption of particle filters in mobile robotics generally. [Unverified: specific current package names/status should be checked against current ROS documentation, as package ecosystems evolve over time.]

### Limitations and the Curse of Dimensionality

**Key Points**

- The number of particles required to adequately represent a distribution grows rapidly (often described qualitatively as exponentially in the worst case) with state-space dimensionality — this **curse of dimensionality** is the primary practical limitation restricting particle filters to relatively low-dimensional state spaces (e.g., 2D/3D pose estimation) rather than high-dimensional states (e.g., full-body robot joint configurations or large SLAM state vectors), where Kalman-family or optimization-based (graph SLAM) methods are generally preferred instead. [Inference: exact scaling behavior depends on the specific distribution structure and is not a universal fixed exponent.]
- Particle filters are computationally more expensive per time step than Kalman-family filters for a given accuracy level in low-dimensional, mildly nonlinear problems, since Kalman-family methods can achieve adequate accuracy with a compact parametric (mean/covariance) representation in such cases — the particle filter's advantage is specifically in problems where that parametric assumption is inadequate, not as a general-purpose replacement.
- Particle diversity management (avoiding both depletion/degeneracy and excessive resampling-induced impoverishment) is an ongoing practical tuning concern, distinct from Kalman-family filters, which have no equivalent resampling step or associated diversity-management burden.

### Related Topics

- Bayesian Estimation Fundamentals and the Recursive Bayes Filter
- Monte Carlo Localization and the ROS `amcl` Package
- Kalman, Extended Kalman, and Unscented Kalman Filters
- The Kidnapped Robot Problem and Global Localization Recovery
- Resampling Strategies: Systematic, Stratified, and Multinomial
- FastSLAM and Particle Filter-Based Simultaneous Localization and Mapping
- Effective Sample Size and Particle Depletion Diagnostics
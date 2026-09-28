## Particle Filters for Nonlinear/Non-Gaussian Estimation


### Overview

The particle filter (also called Sequential Monte Carlo, SMC) is a simulation-based approximation to the general Bayesian recursive estimation framework that represents the state's posterior probability distribution using a set of discrete weighted samples ("particles") rather than a parametric form (such as the Gaussian assumed by the Kalman filter family). This makes particle filters applicable to problems with severe nonlinearity, multimodal distributions, or non-Gaussian noise — regimes where the Kalman filter and its extended/unscented variants (which retain a unimodal Gaussian approximation regardless of the true posterior's shape) can perform poorly or fail outright.

### Key Points

- **Representation, not just algorithm**: The defining idea is representing $p(x_k \mid z_{1:k})$ as a weighted set of $N$ point samples $\{x_k^{(i)}, w_k^{(i)}\}_{i=1}^N$, such that $p(x_k \mid z_{1:k}) \approx \sum_i w_k^{(i)}\delta(x_k - x_k^{(i)})$ — as $N \to \infty$, this approximation converges to the true posterior for arbitrary (including multimodal, non-Gaussian) distributions.
- **No linearization or Gaussian assumption required**: Unlike the Extended Kalman Filter (which linearizes nonlinear models) or Unscented Kalman Filter (which propagates sigma points through the true nonlinearity but still fits a Gaussian to the result), particle filters can represent and propagate arbitrarily shaped, including multimodal, distributions without approximation error from these sources.
- **Resampling is the central practical challenge**: Without resampling, most particles' weights collapse toward zero after a few iterations (particle degeneracy), wasting computation on samples that contribute negligibly to the estimate — resampling strategies are therefore not an optional add-on but a core, necessary component of any practical particle filter.

### The Sequential Importance Sampling Algorithm

**Initialization**: Draw $N$ particles from a prior distribution $p(x_0)$, typically with uniform initial weights $w_0^{(i)} = 1/N$.

**Prediction (propagate particles)**: For each particle, sample a new state from the process model:

$$x_k^{(i)} \sim p(x_k \mid x_{k-1}^{(i)})$$

**Update (reweight based on measurement likelihood)**:

$$w_k^{(i)} \propto w_{k-1}^{(i)} \, p(z_k \mid x_k^{(i)})$$

followed by weight normalization so $\sum_i w_k^{(i)} = 1$.

**State estimate extraction**: The point estimate is typically the weighted mean, $\hat x_k = \sum_i w_k^{(i)} x_k^{(i)}$, though for multimodal posteriors the full weighted particle set (or its mode) may be more informative than a single mean value.

**Resampling**: Draw a new set of $N$ particles from the current weighted set with replacement, with probability proportional to each particle's weight, then reset all weights to $1/N$ — this concentrates computational effort on high-likelihood regions of the state space and is what prevents weight degeneracy over successive iterations.

### Resampling Strategies

**Multinomial resampling**: The simplest approach, drawing $N$ independent samples from the categorical distribution defined by particle weights — straightforward but introduces more sampling variance than the alternatives below.

**Systematic resampling**: Draws samples using a single random offset applied to $N$ evenly spaced points along the cumulative weight distribution, reducing sampling variance relative to multinomial resampling while remaining computationally simple — widely regarded as a strong default choice for general particle filter implementations.

**Stratified resampling**: Divides the cumulative weight range into $N$ equal strata and draws one sample per stratum, providing variance reduction properties similar to systematic resampling with a slightly different structure.

**Key characteristics:**

- **[Inference]** Resampling too frequently (every iteration, regardless of actual degeneracy level) can itself introduce unnecessary sampling variance and reduce particle diversity prematurely ("sample impoverishment," where many particles become exact duplicates); many practical implementations instead resample only when a degeneracy measure (below) indicates it is actually needed.
- **Effective sample size (ESS)** is the standard degeneracy metric, computed as $\text{ESS} = 1/\sum_i (w^{(i)})^2$; a common practical strategy triggers resampling only when ESS falls below some fraction (e.g., $N/2$) of the total particle count, balancing the benefit of resampling (combating degeneracy) against its cost (reduced particle diversity).

### The Particle Degeneracy and Impoverishment Problem

**Degeneracy**: Without any correction, after enough prediction/update cycles, all but one particle's weight typically converges toward zero (a well-known theoretical property of sequential importance sampling), meaning almost all computational effort is spent updating particles that contribute essentially nothing to the estimate.

**Impoverishment**: Resampling combats degeneracy but introduces its own problem — because resampling duplicates high-weight particles and discards low-weight ones, repeated resampling without sufficient process noise to re-diversify the duplicated particles can collapse particle diversity, particularly damaging for estimating slowly-evolving or static parameters where the process model provides little re-diversifying "spread."

**Key characteristics:**

- **[Inference]** Common mitigations for impoverishment include: ensuring adequate process noise in the prediction step (providing genuine diversity rather than exact duplicates after resampling), using **roughening** (adding small artificial jitter to resampled particles), or employing more sophisticated variants such as the **regularized particle filter**, which samples from a continuous kernel density estimate of the posterior rather than resampling discrete particles directly.
- The number of particles $N$ required for adequate performance grows, often substantially, with state dimensionality — a well-known practical limitation (sometimes informally called the "curse of dimensionality" for particle filters) that makes naive particle filtering computationally prohibitive for high-dimensional state spaces without dimension-reduction or more sophisticated proposal-distribution techniques.

### The Proposal Distribution: Beyond the Basic Bootstrap Filter

The simplest particle filter variant (the "bootstrap filter," described above) uses the process model itself, $p(x_k \mid x_{k-1}^{(i)})$, as the proposal distribution for sampling new particles — simple to implement but potentially inefficient if the process model is a poor predictor of where the measurement likelihood is actually concentrated (i.e., particles get propagated to regions the subsequent measurement update will assign low weight, wasting computation).

**Key characteristics:**

- More sophisticated proposal distributions incorporate the current measurement when generating new particle positions (rather than only using it afterward to reweight), which can substantially improve sample efficiency — for example, approximating the optimal proposal via a local linearization (an Extended-Kalman-Filter-style update applied per particle) to bias sampling toward measurement-consistent regions, an approach sometimes termed the "Extended Kalman Particle Filter" or related hybrid formulations.
- **[Unverified]** The magnitude of practical benefit from a more sophisticated proposal distribution versus the simple bootstrap approach depends substantially on how informative and how nonlinear the measurement model is relative to the process model's own predictive spread — for measurement models with narrow (highly informative) likelihood functions relative to process noise, proposal distribution choice tends to matter considerably more than for weakly informative measurements.

### Canonical Robotics Application: Monte Carlo Localization (MCL)

Particle filters are the standard technique for **Monte Carlo Localization**, where a mobile robot estimates its pose within a known map using range/bearing sensor data (e.g., LIDAR), a problem that is fundamentally multimodal during the **global localization** phase (the robot's initial pose is unknown, and multiple map locations may be consistent with a partial set of sensor readings, such as identical-looking corridors).

**Key characteristics:**

- Particles are typically initialized either uniformly across the entire known map (global localization) or tightly clustered around a known/assumed initial pose (pose tracking), with the same underlying particle filter machinery handling both cases — a key practical advantage over Kalman-filter-based localization, which cannot naturally represent the multiple simultaneous pose hypotheses required during global localization with ambiguous initial sensor data.
- As the robot moves and gathers more sensor data, particles consistent with the true pose accumulate higher weight and survive resampling, while particles at incorrect but initially plausible locations are gradually eliminated — the multimodal particle distribution naturally collapses toward the correct unimodal estimate as ambiguity is resolved by accumulating evidence.

### Comparative Summary: Particle Filter vs. Kalman Filter Family

| Aspect | Particle Filter | Kalman Filter / EKF / UKF |
| --- | --- | --- |
| Distribution representation | Arbitrary (via weighted samples) | Gaussian (exact for KF, approximate for EKF/UKF) |
| Handles multimodality | Yes, natively | No — collapses to unimodal estimate |
| Computational cost | Scales with particle count $N$, grows with state dimension | Scales with state dimension (matrix operations), independent of any "sample count" |
| Nonlinearity handling | Exact (no linearization needed) | Approximate (EKF: linearization error; UKF: sigma-point approximation error) |
| Convergence guarantee | Asymptotic as $N\to\infty$ | Optimal for linear-Gaussian (KF); no general optimality guarantee for EKF/UKF |
| Typical robotics use | Global localization (MCL), SLAM (FastSLAM), highly nonlinear/multimodal tracking | General state estimation, IMU/GPS/vision fusion, most control-loop state feedback |

### Worked Example: Effective Sample Size Calculation

Given a particle filter with $N=5$ particles and normalized weights $[0.6, 0.2, 0.1, 0.05, 0.05]$:

$$\text{ESS} = \frac{1}{\sum_i w_i^2} = \frac{1}{0.36+0.04+0.01+0.0025+0.0025} = \frac{1}{0.415} \approx 2.41$$

With a common resampling threshold of $N/2 = 2.5$, this ESS value ($\approx 2.41$) falls just below the threshold, indicating the particle set has become sufficiently concentrated in a few high-weight particles that resampling should be triggered — illustrating how ESS quantitatively captures the intuition that a weight distribution dominated by one or two particles represents an effectively much smaller sample than the nominal particle count of 5 suggests.

### Diagram: Particle Filter Cycle

```mermaid
flowchart TD
    A["Weighted particle set: x_k-1^i, w_k-1^i"] --> B[Predict: sample each particle through process model]
    B --> C["Propagated particles x_k^i"]
    D[New measurement z_k] --> E[Reweight: w_k^i proportional to w_k-1^i times likelihood]
    C --> E
    E --> F[Normalize weights]
    F --> G[Compute effective sample size ESS]
    G --> H{ESS below threshold?}
    H -->|Yes| I[Resample: draw N particles proportional to weight, reset weights to 1/N]
    H -->|No| J[Keep current particle set and weights]
    I --> K["Updated particle set for next cycle"]
    J --> K
    K -.next cycle.-> B
```

### Diagram: Multimodal Distribution Representation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
<text x="300" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Particle Filter Representing Multimodal Belief (svg_diagram)</text>
<line x1="50" y1="250" x2="550" y2="250" stroke="#333" stroke-width="1.5" />
<text x="300" y="280" font-size="12" text-anchor="middle" fill="#333">state space (e.g., robot pose along corridor)</text>
<g fill="#3b5fc0">
<circle cx="140" cy="240" r="4" /><circle cx="150" cy="235" r="4" /><circle cx="160" cy="242" r="4" />
<circle cx="130" cy="238" r="4" /><circle cx="155" cy="230" r="4" /><circle cx="145" cy="245" r="4" />
</g>
<text x="145" y="200" font-size="11" text-anchor="middle" fill="#3b5fc0">particle cluster 1</text>
<text x="145" y="218" font-size="10" text-anchor="middle" fill="#3b5fc0">(identical-looking corridor A)</text>
<g fill="#c0453b">
<circle cx="400" cy="240" r="4" /><circle cx="410" cy="235" r="4" /><circle cx="420" cy="242" r="4" />
<circle cx="390" cy="238" r="4" /><circle cx="415" cy="230" r="4" /><circle cx="405" cy="245" r="4" />
</g>
<text x="405" y="200" font-size="11" text-anchor="middle" fill="#c0453b">particle cluster 2</text>
<text x="405" y="218" font-size="10" text-anchor="middle" fill="#c0453b">(identical-looking corridor B)</text>

<text x="60" y="70" font-size="12" fill="`#1a1a1a`">A Gaussian-based filter (Kalman/EKF/UKF) cannot represent</text>

<text x="60" y="88" font-size="12" fill="`#1a1a1a`">this two-hypothesis belief; it would collapse to one</text>

<text x="60" y="106" font-size="12" fill="`#1a1a1a`">incorrect unimodal estimate, e.g. their midpoint.</text>

</svg>

### Common Pitfalls

- **Omitting or under-implementing resampling**: Without adequate resampling, particle weights degenerate rapidly, and the filter's effective sample size collapses even though the nominal particle count remains unchanged — a filter that appears to have "enough particles" on paper can still perform poorly if resampling is neglected or poorly triggered.
- **Resampling every single iteration regardless of need**: Unconditional resampling at every step introduces unnecessary sampling variance and accelerates particle impoverishment; using an ESS-based (or similar) threshold to resample only when genuinely needed is standard practical guidance.
- **Using too few particles for the state dimension**: Because required particle count tends to grow sharply with state dimensionality, a particle count adequate for a low-dimensional problem (e.g., 2D robot localization) can be grossly insufficient if naively applied to a higher-dimensional state without adjustment or more sophisticated sampling techniques.
- **Relying on the basic bootstrap proposal for highly informative, narrow-likelihood measurement models**: When the measurement model is much more informative (narrower likelihood) than the process model's predictive spread, the bootstrap filter can waste the vast majority of particles in regions the measurement update will heavily discount — a more sophisticated, measurement-aware proposal distribution is often warranted in this regime.

**Next Steps**

- Monte Carlo Localization implementation details and initialization strategies
- FastSLAM and particle-filter-based simultaneous localization and mapping
- Rao-Blackwellized particle filters for partially linear-Gaussian state structures
- Kalman filter implementation fundamentals for comparison and hybrid approaches
- Regularized and auxiliary particle filter variants for impoverishment mitigation
- Proposal distribution design for measurement-aware particle sampling
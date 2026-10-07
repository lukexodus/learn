## Particle Filter Methods


### Overview

A particle filter is a non-parametric, sample-based recursive state estimation algorithm capable of representing arbitrary, potentially multi-modal probability distributions — a fundamental capability that Gaussian-based estimators like the Kalman filter, Extended Kalman Filter (EKF), and Unscented Kalman Filter (UKF) lack, since those methods represent uncertainty as a single Gaussian distribution. Instead of maintaining a mean and covariance, a particle filter represents the belief over the robot's state as a set of discrete, weighted samples ("particles"), each representing a hypothesis about the true state. This makes particle filters particularly well suited to problems involving significant ambiguity or non-linearity, most notably global localization, where the robot's initial position may be genuinely uncertain among multiple distinct possibilities.

### Core Concept: Representing Belief as Samples

**Key Points**

- Each particle represents one complete hypothesis of the robot's state (e.g., a candidate pose $(x, y, \theta)$), along with an associated importance weight reflecting how consistent that hypothesis is with observed sensor data.
- The collective set of weighted particles approximates the full probability distribution over the robot's state — dense clusters of particles represent regions of high probability, while sparse regions represent low-probability areas.
- Unlike a Gaussian representation, a particle-based belief can naturally represent multiple disconnected regions of high probability simultaneously (multi-modality), which is essential for problems like initial global localization where the robot might plausibly be in several different rooms that look identical.
- As the number of particles increases, the approximation of the true underlying distribution generally improves, at the direct cost of increased computational and memory requirements.

### The Particle Filter Algorithm (Sequential Importance Resampling)

The most common particle filter variant, Sequential Importance Resampling (SIR), operates through a repeating three-step cycle:

```mermaid
flowchart TD
    A["Particle Set at time k-1<br/>weighted state hypotheses"] --> B["Prediction:<br/>Propagate each particle<br/>through motion model + noise"]
    B --> C["Predicted Particle Set"]
    D["New Sensor<br/>Measurement"] --> E["Weight Update:<br/>Score each particle by<br/>measurement likelihood"]
    C --> E
    E --> F["Weighted Particle Set"]
    F --> G{"Effective sample size<br/>too low?"}
    G -->|Yes| H["Resample:<br/>Duplicate high-weight particles,<br/>discard low-weight ones"]
    G -->|No| I["Continue without<br/>resampling this step"]
    H --> J["New Particle Set"]
    I --> J
    J -.next iteration.-> A
```

#### 1. Prediction (Sampling)

Each particle is propagated forward using the robot's motion model, with random noise added to reflect motion uncertainty:

$$x_k^{(i)} = f(x_{k-1}^{(i)}, u_{k-1}) + w^{(i)}, \quad w^{(i)} \sim \text{noise distribution}$$

Critically, since each particle is propagated independently through the *exact* (potentially non-linear) motion model with independently sampled noise, no linearization is required at all — a key advantage particle filters share with the UKF, though achieved through a fundamentally different mechanism.

#### 2. Weight Update (Measurement Correction)

Each particle's weight is updated based on how well its hypothesized state agrees with the new sensor measurement, using a measurement likelihood function $p(z_k | x_k^{(i)})$:

$$w_k^{(i)} = w_{k-1}^{(i)} \cdot p(z_k \mid x_k^{(i)})$$

Weights are then normalized so they sum to 1 across all particles. Particles whose hypothesized state is highly consistent with the observed measurement receive higher weights; particles inconsistent with the measurement receive lower weights.

#### 3. Resampling

Over successive iterations, weight update alone tends to concentrate most of the probability mass onto a small number of particles, while many others carry negligible weight — a phenomenon known as particle degeneracy, which wastes computation on particles that no longer meaningfully contribute to the state estimate. Resampling addresses this by drawing a new set of particles from the current weighted set, with particles selected proportionally to their weight (high-weight particles are likely to be duplicated, low-weight particles are likely to be discarded), after which all particle weights are reset to be uniform.

**Key Points**

- Resampling is typically triggered adaptively rather than at every timestep, commonly using a metric called effective sample size (ESS) to detect when particle degeneracy has become significant enough to warrant resampling.
- Excessive resampling can introduce a different problem called particle deprivation (or sample impoverishment): repeatedly duplicating a small number of high-weight particles reduces the diversity of the particle set, potentially causing the filter to lose track of legitimate alternative hypotheses.
- Common resampling algorithms include multinomial resampling, stratified resampling, and systematic resampling, which differ in their statistical properties and computational efficiency, with systematic resampling generally preferred in practice for its lower variance.

### Monte Carlo Localization (MCL)

Monte Carlo Localization is the most widely deployed application of particle filters in AMR navigation: estimating a robot's pose within a known, pre-built map using particle filtering, most commonly paired with LiDAR range measurements as the sensor input.

#### MCL-Specific Considerations

- **Initialization**: for global localization (no prior knowledge of position), particles are initially distributed uniformly across the entire known map; for pose tracking (approximate position already known, e.g., from a previous run), particles are initialized in a tighter distribution around the known approximate pose.
- **Measurement model**: LiDAR-based MCL typically uses a beam-based or likelihood-field measurement model, comparing each particle's hypothesized LiDAR scan (computed via ray-casting against the known map from that particle's hypothesized pose) against the robot's actual observed scan.
- **Kidnapped robot problem**: a specific challenge where the robot is unexpectedly moved to an unknown location (e.g., manually relocated, or after a significant slip/collision) while the filter's particles remain concentrated around the previous, now-incorrect pose estimate; techniques such as periodically injecting a small number of randomly distributed particles help the filter recover from this situation, which pure resampling alone cannot address since resampling only duplicates existing hypotheses rather than introducing new ones.

Adaptive Monte Carlo Localization (AMCL) — implemented, for example, as the widely used `amcl` package in ROS — extends basic MCL by dynamically adjusting the number of particles based on estimated localization uncertainty, using fewer particles when the pose estimate is confident and more particles when uncertainty is high (such as immediately after global initialization).

### Comparison: Particle Filter vs. Kalman-Family Filters

| Property | Kalman Filter / EKF / UKF | Particle Filter |
| --- | --- | --- |
| Distribution representation | Single Gaussian (mean + covariance) | Arbitrary, sample-based (can be multi-modal) |
| Handles multi-modal uncertainty | No | Yes |
| Linearization required | Yes (EKF) / No (UKF, via sigma points) | No |
| Computational cost | Low to moderate, fixed per timestep | Scales with particle count; can be high |
| Convergence guarantee | Optimal under linear-Gaussian assumptions | Converges to true posterior as particle count approaches infinity |
| Common AMR use | Continuous pose/velocity fusion (IMU, odometry, GNSS) | Global localization (MCL/AMCL), some SLAM formulations |

### Particle Count and Computational Tradeoffs

**Key Points**

- Too few particles risk failing to adequately represent the true underlying distribution, particularly its tails or secondary modes, potentially causing the filter to converge to an incorrect hypothesis.
- Too many particles increase per-timestep computational cost roughly linearly (each particle must be independently propagated and weighted), which can challenge real-time performance on resource-constrained embedded AMR compute platforms.
- Adaptive particle count strategies (as in AMCL) attempt to balance this tradeoff dynamically, using fewer particles once the filter has converged to a confident, unimodal estimate and more particles during periods of high uncertainty.
- [Inference] The specific particle count required for adequate performance is highly dependent on state dimensionality, environment complexity, and sensor characteristics, so it is typically tuned empirically for a given deployment rather than derived analytically.

### Rao-Blackwellized Particle Filters

For certain structured problems — most notably FastSLAM-style approaches to Simultaneous Localization and Mapping — a Rao-Blackwellized particle filter improves efficiency by using particles only to represent the genuinely non-linear, multi-modal part of the state (typically robot pose), while representing other parts of the state (e.g., individual landmark positions, conditioned on the particle's pose hypothesis) analytically via a Kalman filter per particle. This hybrid approach reduces the effective dimensionality that must be represented by particles alone, improving computational efficiency for high-dimensional SLAM problems compared to representing the entire joint state (pose plus all landmarks) with particles directly.

### Common Failure Modes

- **Particle deprivation**: excessive or overly aggressive resampling collapses particle diversity, causing the filter to lose the ability to represent legitimate alternative hypotheses, and potentially converge prematurely to an incorrect state.
- **Insufficient particle count for problem dimensionality**: as state dimensionality increases, the number of particles required to adequately cover the state space grows substantially (a manifestation of the general "curse of dimensionality"), making naive particle filters impractical for very high-dimensional state estimation without structural techniques like Rao-Blackwellization.
- **Poorly modeled measurement likelihood**: an inaccurate or overly peaked measurement likelihood function can cause almost all particles to receive near-zero weight simultaneously, leading to numerical issues and effectively random resampling.
- **Kidnapped robot scenario without recovery mechanism**: a basic MCL implementation lacking random particle injection or similar recovery techniques can become permanently stuck on an incorrect pose hypothesis following an unexpected relocation, since resampling alone cannot introduce entirely new hypotheses outside the existing particle set's support.
- **Slow convergence during global localization**: with a very large or ambiguous environment (e.g., long repetitive corridors), the particle filter may take considerable time and particle diversity to disambiguate between visually/geometrically similar candidate locations.

**Related Topics**

- Monte Carlo Localization (MCL) and Adaptive MCL (AMCL)
- Kalman filter fundamentals and the Extended/Unscented Kalman Filter
- FastSLAM and Rao-Blackwellized particle filters
- LiDAR-based measurement models and ray-casting
- SLAM (Simultaneous Localization and Mapping)
- Sensor fusion principles
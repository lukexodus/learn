## AMCL Probabilistic Localization


### Overview

AMCL (Adaptive Monte Carlo Localization) is Nav2's standard localization algorithm, estimating a robot's pose on a pre-built, known map by maintaining and updating a probability distribution over possible poses rather than tracking a single deterministic estimate. AMCL is a particle filter implementation: it represents the robot's pose belief as a set of weighted samples ("particles"), each a hypothesis of where the robot might be, refined over time as odometry and sensor data arrive. This is distinct from SLAM (covered separately), which simultaneously builds the map; AMCL assumes the map is already known and fixed.

### The Particle Filter Concept

A particle filter represents an arbitrary probability distribution as a finite set of weighted samples rather than a closed-form mathematical expression (such as the single Gaussian used by an EKF). Each particle is a full pose hypothesis $(x, y, \theta)$, and the collection of particles collectively approximates the robot's true pose belief:

$$p(x_t \mid z_{1:t}, u_{1:t}) \approx \sum_{i=1}^{N} w^{(i)} \, \delta(x_t - x_t^{(i)})$$

where $x_t^{(i)}$ is the $i$-th particle's pose hypothesis, $w^{(i)}$ its weight, and $N$ the particle count.

```mermaid
flowchart TD
    A[Particle Set:<br/>N pose hypotheses] --> B["Prediction Step:<br/>propagate each particle<br/>using odometry motion model"]
    B --> C["Update Step:<br/>weight each particle by how well<br/>its pose predicts observed sensor data"]
    C --> D["Resampling:<br/>discard low-weight particles,<br/>duplicate high-weight ones"]
    D --> A
    D --> E["Estimated Pose:<br/>weighted mean/mode of particle set"]
```

**Key Points**

- Unlike a Kalman-filter-based approach (as used for IMU sensor fusion), a particle filter makes no assumption that the pose belief is unimodal or Gaussian-shaped — this is essential for localization specifically because a robot can be genuinely uncertain between multiple discrete hypotheses (e.g., in a symmetric or repetitive environment where several locations look sensor-identical), a situation a single-Gaussian EKF cannot represent but a multi-cluster particle set can.
- Particle count is a direct tradeoff between localization robustness/accuracy and computational cost: more particles better approximate the true underlying distribution, particularly for multimodal or high-uncertainty situations, but proportionally increase the per-cycle computation of the prediction and update steps.

### The Prediction Step: Motion Model

On receiving new odometry, each particle is propagated forward using a probabilistic motion model that adds noise proportional to the commanded motion, reflecting the reality that real wheel odometry has some error, rather than moving every particle by an identical, noise-free displacement:

$$x_t^{(i)} = f(x_{t-1}^{(i)}, u_t) + \epsilon^{(i)}$$

where $u_t$ is the odometry-reported motion and $\epsilon^{(i)}$ is per-particle sampled noise.

**Key Points**

- This intentional noise injection during prediction is what allows the particle set to represent growing positional uncertainty between sensor updates — without it, all particles would move in perfect lockstep and the filter would incorrectly report high confidence even as accumulated odometry drift (discussed under IMU integration and dead reckoning generally) grows unaddressed.

### The Update Step: Sensor Model

Each particle is reweighted according to how well its hypothesized pose explains the actual sensor observation (typically `LaserScan` data) given the known map — a particle whose pose would predict a very different scan than what was actually observed receives a low weight, while a particle whose pose closely predicts the actual observed scan receives a high weight:

$$w^{(i)} \propto p(z_t \mid x_t^{(i)}, m)$$

where $z_t$ is the current sensor observation and $m$ is the known map.

**Key Points**

- The sensor model's quality directly determines localization accuracy: a poorly-tuned sensor model (e.g., one that doesn't correctly account for the lidar's actual noise characteristics) either over-trusts noisy readings (causing erratic weight assignment) or under-trusts genuinely informative readings (causing slow convergence), making sensor model tuning a meaningful part of AMCL configuration rather than a fixed, universal default.

### Resampling and Particle Depletion

After weighting, particles are resampled — low-weight particles are discarded and high-weight particles are duplicated (with some added noise to maintain diversity) — concentrating the particle set progressively around the poses best supported by evidence over successive cycles.

**Key Points**

- Resampling too aggressively (too frequently, or too sharply favoring the highest-weight particles) risks **particle depletion**: the particle set collapses prematurely around a single hypothesis before genuinely resolving ambiguity, which is particularly problematic in symmetric environments where the true pose is one of several plausible candidates that could otherwise have been represented by distinct particle clusters — the "Adaptive" in AMCL refers specifically to mechanisms adjusting particle count and resampling behavior to help mitigate this risk.

### Adaptive Particle Count (KLD Sampling)

Rather than using a fixed particle count throughout, AMCL adapts the number of particles based on the current uncertainty of the estimate (via KLD-sampling, bounding the statistical error of the particle-based approximation), using more particles when uncertainty is high (e.g., immediately after a global pose reset) and fewer once the estimate has converged and confidence is high:

```yaml
amcl:
  ros__parameters:
    min_particles: 500
    max_particles: 2000
    kld_err: 0.05
    kld_z: 0.99
```

**Key Points**

- This adaptivity is a direct efficiency optimization: maintaining thousands of particles indefinitely once the robot's pose is well-converged and confidently tracked wastes computation relative to what's needed to maintain that already-tight estimate, while a fixed small particle count would be insufficient during the high-uncertainty period immediately following initialization or a kidnapped-robot event.

### Global Localization and the Kidnapped Robot Problem

AMCL supports **global localization**, initializing particles uniformly across the entire known map when the robot's initial pose is completely unknown, versus a targeted initialization when an approximate starting pose is provided (e.g., via RViz's "2D Pose Estimate" tool or a saved prior pose):

```bash
ros2 service call /reinitialize_global_localization std_srvs/srv/Empty
```

**Key Points**

- Global localization is computationally more demanding and slower to converge than pose-seeded initialization, since the particle set must initially explore the entire map's pose space before evidence progressively narrows it — providing even an approximate initial pose estimate when available substantially accelerates convergence relative to full global localization.
- The **kidnapped robot problem** — a robot's pose belief being suddenly and severely wrong (e.g., manually relocated without odometry registering the move) — is a known weakness of standard particle-filter localization, since resampling has already concentrated particles around the (now incorrect) previously-converged pose; recovery typically requires either detecting the mismatch (e.g., via persistently poor sensor-model likelihood) and triggering a re-global-localization, or explicit external re-initialization.

### AMCL's Role in the Nav2 Architecture

As introduced under the Nav2 architecture overview, AMCL's output is the `map` → `odom` transform, published into the standard `tf2` tree and consumed by the `controller_server` and costmaps via ordinary transform lookups — AMCL does not directly interface with the planner or controller through any bespoke API, but through the same transform mechanism used throughout the rest of the stack.

```mermaid
flowchart LR
    A["/scan"] --> B[amcl]
    C["/map"] --> B
    D["odom -> base_link<br/>(from wheel odometry)"] --> B
    B -->|broadcasts| E["map -> odom transform"]
    E --> F[tf2 Buffer]
    F --> G[controller_server /<br/>costmaps]
```

**Key Points**

- Because AMCL's output is just another `tf2` broadcast, the same debugging techniques covered under debugging transform tree issues apply directly to localization failures — a stale, absent, or `use_sim_time`-mismatched `map` → `odom` transform manifests identically to any other transform tree problem, and should be diagnosed with the same tools (`tf2_echo`, checking broadcaster rate) before assuming a deeper AMCL-specific algorithmic issue.

**Related Topics**

- Nav2 Architecture Overview
- IMU Integration and Sensor Fusion
- Broadcasting and Listening to Transforms
- Debugging Transform Tree Issues
- SLAM Fundamentals and slam_toolbox
## Markov Localization

### Overview

Markov localization is a probabilistic framework for estimating a robot's pose within a known map by maintaining and recursively updating a full probability distribution over all possible poses, rather than tracking a single best-guess estimate alone. Grounded in the Markov assumption — that the current state depends only on the immediately preceding state and the most recent action/observation, not on the full history before that — Markov localization provides the general theoretical foundation from which both grid-based (histogram) localization and particle filter-based approaches such as Monte Carlo Localization (MCL) are derived as specific implementations.

### The Markov Assumption

**Key Points**

- The Markov assumption states that the current state $x_t$ is conditionally independent of all earlier states and observations, given only the immediately preceding state $x_{t-1}$ and the most recent control input $u_t$: $p(x_t \mid x_{t-1}, u_t, x_{t-2}, \ldots) = p(x_t \mid x_{t-1}, u_t)$.
- Similarly, the current observation $z_t$ is assumed to depend only on the current state $x_t$, not on the history of prior states or observations.
- This assumption is what makes Markov localization computationally tractable: rather than needing to consider an ever-growing history of past states and observations, the belief update at each timestep depends only on the belief from the immediately preceding timestep, the most recent control input, and the most recent observation.
- In practice, the Markov assumption is an approximation — real-world state transitions and measurements can have dependencies that violate strict conditional independence — but it is generally accurate enough to be highly useful for robot localization, provided the state representation captures the relevant aspects of the system.

### Belief Representation

Markov localization represents the robot's belief about its current pose as a full probability distribution, denoted $bel(x_t)$, over the space of all possible poses in the known map:

$$bel(x_t) = p(x_t \mid z_{1:t}, u_{1:t})$$

This is a fundamentally different representation from a single point estimate (such as the mean pose returned by a Kalman filter): $bel(x_t)$ assigns a probability (or probability density) to *every* possible pose the robot could occupy, allowing the representation to capture genuine ambiguity — for example, assigning similar probability to two symmetric or visually identical locations when the robot's actual sensor data cannot yet distinguish between them.

### The Recursive Bayes Filter Update

Markov localization updates its belief through the general recursive Bayes filter structure, alternating between a prediction (motion) step and a correction (measurement) step — the same two-step structure underlying the Kalman filter, Extended Kalman Filter (EKF), and particle filter, all of which are specific implementations of this same general Bayes filter framework applied under different representational assumptions.

```mermaid
flowchart TD
    A["Belief at time t-1:<br/>bel(x_t-1)"] --> B["Prediction (Motion Update):<br/>Apply motion model p(x_t | x_t-1, u_t)<br/>across the full distribution"]
    B --> C["Predicted Belief:<br/>bel-bar(x_t)"]
    D["New Sensor<br/>Observation z_t"] --> E["Correction (Measurement Update):<br/>Reweight by measurement<br/>likelihood p(z_t | x_t)"]
    C --> E
    E --> F["Corrected Belief:<br/>bel(x_t)"]
    F -.next iteration.-> A
```

#### Prediction (Motion Update)

Given the previous belief $bel(x_{t-1})$ and the most recent control input $u_t$ (e.g., commanded or measured motion), the predicted belief is computed by integrating over all possible previous states, weighted by the probability of transitioning from each to the current candidate state:

$$\overline{bel}(x_t) = \int p(x_t \mid x_{t-1}, u_t) \, bel(x_{t-1}) \, dx_{t-1}$$

This integral (or, in discrete implementations, a sum) captures how motion uncertainty spreads the belief distribution: even starting from a sharply peaked belief, the motion model's inherent uncertainty (as discussed under odometry-based pose estimation and error propagation in dead reckoning) causes the predicted belief to become more spread out (less certain) than the belief before motion was applied.

#### Correction (Measurement Update)

Given the predicted belief $\overline{bel}(x_t)$ and a new sensor observation $z_t$, the belief is corrected using Bayes' rule, reweighting each candidate pose by how consistent it is with the observed measurement:

$$bel(x_t) = \eta \, p(z_t \mid x_t) \, \overline{bel}(x_t)$$

Where $p(z_t \mid x_t)$ is the measurement likelihood (how probable the observed measurement would be if the robot were truly at pose $x_t$), and $\eta$ is a normalization constant ensuring the resulting belief remains a valid probability distribution (integrating/summing to 1).

**Key Points**

- This correction step increases the relative probability of poses consistent with the observed measurement and decreases the relative probability of poses inconsistent with it — poses where the map's expected sensor reading closely matches what was actually observed become more probable, while poses where the expected and actual readings diverge become less probable.
- The measurement likelihood function $p(z_t \mid x_t)$ plays the same conceptual role as the inverse sensor model discussed under occupancy grid mapping, but here it describes how likely a given sensor reading is *given* an assumed robot pose, rather than how a reading updates a map cell's occupancy.

### Grid-Based (Histogram) Localization

The most direct practical implementation of Markov localization discretizes the space of possible poses into a fine grid (a histogram over pose space), maintaining an explicit probability value for each discrete pose cell and directly applying the prediction and correction steps described above across every cell in the grid.

**Key Points**

- This approach can represent arbitrary, multi-modal belief distributions exactly (up to the resolution of the discretization), making it capable of representing genuine positional ambiguity in a way that a single-Gaussian representation (as used in the Kalman filter/EKF) cannot.
- Computational cost scales directly with the number of discrete pose cells maintained, which grows rapidly as the pose space dimensionality increases (2D position plus orientation) and as the discretization resolution is refined — making dense grid-based localization computationally expensive for high-resolution, large-area, or higher-dimensional pose spaces.
- This computational scaling limitation is the primary motivation for particle filter-based approaches (Monte Carlo Localization): rather than maintaining an explicit probability value for every possible discretized pose (most of which will have negligible probability at any given time), a particle filter concentrates computational effort only on a finite sample of plausible pose hypotheses, achieving similar representational flexibility (multi-modality) with generally lower computational cost for a comparable level of localization accuracy.

### Relationship to Other Estimation Frameworks

| Framework | Relationship to Markov Localization |
| --- | --- |
| Kalman Filter / EKF / UKF | A specific instance of the general Bayes filter (which Markov localization implements) under the additional assumption that the belief distribution is (or can be well approximated as) a single Gaussian |
| Particle Filter (Monte Carlo Localization) | A specific instance of the general Bayes filter that approximates the belief distribution using a finite set of weighted samples rather than an explicit grid or closed-form distribution |
| Grid-based (histogram) localization | A specific instance of Markov localization that explicitly discretizes the pose space into a fine grid and directly maintains a probability value per cell |

**Key Points**

- All of these approaches share the same fundamental recursive Bayes filter structure described above (predict, then correct); they differ primarily in *how* the belief distribution itself is represented and computationally manipulated.
- Markov localization, in its general (non-parametric, arbitrary-distribution) form, is the most representationally flexible of these approaches (able to represent any distribution shape, given sufficient discretization or sample density), but this flexibility comes at generally higher computational cost compared to the more restrictive but computationally efficient Gaussian assumption underlying the Kalman filter family.

### Handling the Kidnapped Robot Problem

Because Markov localization maintains a full distribution over pose space rather than a single point estimate, it is naturally well suited to representing and recovering from situations of significant positional ambiguity — including the kidnapped robot problem (where the robot is unexpectedly relocated to an unknown position), provided the implementation retains some non-zero probability mass across a sufficiently broad region of the pose space rather than allowing the belief to collapse entirely onto a single, potentially now-incorrect, hypothesis. As discussed under particle filter methods, practical implementations often need explicit mechanisms (such as periodic random particle injection) to maintain this recovery capability, since a belief that has become too sharply concentrated around an incorrect pose may not naturally recover through the standard prediction/correction cycle alone.

### Common Failure Modes

- **Computational intractability from naive dense discretization**: attempting fine-grained grid-based localization across a large environment and full 3-DOF (or higher) pose space can require an impractically large number of grid cells, motivating the shift toward sample-based (particle filter) approaches for most practical AMR deployments.
- **Belief collapse without recovery mechanism**: if a system's implementation allows the belief distribution to become overly concentrated (effectively losing all probability mass on the true pose, due to an error or the kidnapped robot problem), the standard recursive update alone may not be able to recover without an explicit mechanism to reintroduce probability mass across a broader region of pose space.
- **Poorly calibrated measurement likelihood models**: an inaccurate or overly peaked $p(z_t \mid x_t)$ model can cause the correction step to overconfidently favor incorrect poses or underweight genuinely correct ones, degrading overall localization accuracy regardless of how well the underlying belief representation itself is implemented.
- **Violated Markov assumption in practice**: while generally a reasonable approximation, situations where past states or observations carry information not captured by the current state representation (e.g., unmodeled systematic sensor drift) can degrade the theoretical validity of the Markov assumption underlying the entire framework. [Inference] The practical significance of this violation depends on how well the chosen state representation and motion/measurement models capture the actual relevant dynamics of the specific system.

**Related Topics**

- Particle filter methods and Monte Carlo Localization (MCL)
- Kalman filter fundamentals
- Occupancy grid mapping
- Sensor fusion principles
- Odometry-based pose estimation
- Error propagation in dead reckoning
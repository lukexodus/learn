## Kalman Filter and Particle Filter SLAM


### Overview

Simultaneous Localization and Mapping (SLAM) requires jointly estimating the robot's trajectory and the map of the environment from noisy sensor data, with neither known in advance — a circular dependency, since accurate mapping needs known pose and accurate localization needs a known map. Kalman filter SLAM (EKF-SLAM) and particle filter SLAM (FastSLAM) are the two classical probabilistic-robotics approaches to this joint estimation problem, extending the Bayes filter machinery covered in probabilistic robotics fundamentals to the full pose-plus-map state.

### The SLAM State and Correlation Structure

The full SLAM posterior is:

$$p(x_{1:t}, m \mid z_{1:t}, u_{1:t})$$

where $x_{1:t}$ is the robot trajectory and $m$ is the map (landmark positions or occupancy structure). A defining challenge is that robot pose errors and landmark position errors become correlated over time: an error in estimated robot pose propagates into every landmark observed from that pose, and revisiting a previously-mapped landmark (loop closure) can retroactively correct the entire trajectory and map. Any consistent SLAM solution must represent or account for these cross-correlations.

### EKF-SLAM

**State vector**: augments robot pose with all landmark positions into a single joint state:

$$x = [x_r, y_r, \theta_r, x_{l_1}, y_{l_1}, \ldots, x_{l_n}, y_{l_n}]^T$$

with joint covariance $\Sigma$ of size $(3+2n) \times (3+2n)$, whose off-diagonal blocks explicitly capture robot-landmark and landmark-landmark correlations.

**Prediction step**: only the robot pose block of the state and covariance changes (landmarks are assumed static), so the Jacobian $G_t$ is identity except in the pose sub-block, and the process noise $R_t$ is only added to the pose-pose covariance block.

**Correction step (landmark observation)**:

- If the landmark is previously observed, its predicted measurement is computed from the current joint state, and the standard EKF correction equations update the *entire* joint state — including other landmarks — via the shared covariance correlations.
- If the landmark is new, the state vector is augmented with an initial estimate (typically derived by inverting the observation model from the current pose estimate) and the covariance matrix is extended accordingly.

**Loop closure**: when the robot re-observes a landmark after a long excursion, the correction step propagates the resulting correction through the correlated covariance structure, adjusting the entire trajectory and map estimate consistently — this cross-correlation is precisely what allows loop closure to correct accumulated drift throughout the whole map.

**Computational complexity**: each update is $O(n^2)$ due to the dense joint covariance matrix (full landmark-landmark correlation block), making EKF-SLAM computationally prohibitive for maps beyond roughly hundreds to low thousands of landmarks. [Inference — practical landmark ceiling is implementation- and hardware-dependent] This scaling limitation is the primary motivation for both FastSLAM and modern graph-based SLAM back-ends.

### FastSLAM (Particle Filter SLAM)

FastSLAM exploits **Rao-Blackwellization**: conditioned on a known robot trajectory, landmark estimates become conditionally independent of each other (since correlations between landmarks are induced entirely through shared pose uncertainty). This allows the joint SLAM posterior to be factored:

$$p(x_{1:t}, m \mid z_{1:t}, u_{1:t}) = p(x_{1:t} \mid z_{1:t}, u_{1:t}) \prod_{i=1}^{n} p(m_i \mid x_{1:t}, z_{1:t})$$

**Architecture**:

- The trajectory posterior $p(x_{1:t} \mid \cdot)$ is represented by a particle filter — each particle carries one hypothesized robot trajectory.
- Each particle maintains its **own independent set of small EKFs**, one per landmark, conditioned on that particle's trajectory hypothesis — since landmarks are conditionally independent given the trajectory, each landmark EKF is low-dimensional ($2\times2$ for 2D position) rather than one large joint EKF.

**Algorithm per timestep**:

1. **Sample** each particle's new pose from the motion model.
2. **Update landmark EKFs**: for each particle, update the relevant landmark's small EKF using the standard EKF correction given that particle's pose hypothesis.
3. **Weight** each particle by the likelihood of the observation given its trajectory and landmark estimates.
4. **Resample** particles proportional to weight.

**Computational complexity**: with an efficient tree-based data structure for the per-particle landmark maps (as in FastSLAM 2.0), updates scale as $O(M \log n)$ for $M$ particles and $n$ landmarks — substantially better than EKF-SLAM's $O(n^2)$, enabling larger maps at the cost of requiring enough particles to adequately represent trajectory uncertainty (particle depletion risk over long trajectories without loop closure, as in the general particle filter limitations covered under probabilistic robotics fundamentals).

**FastSLAM 1.0 vs. 2.0**: FastSLAM 1.0 samples particle poses purely from the motion model (ignoring the current observation when proposing new poses), which is simple but inefficient since many particles get low weight when the motion model is imprecise. FastSLAM 2.0 improves the proposal distribution by incorporating the current observation into the pose sampling step, concentrating particles in higher-likelihood regions and reducing the particle count needed for equivalent accuracy.

### Comparative Table

| Aspect | EKF-SLAM | FastSLAM |
| --- | --- | --- |
| State representation | Single joint Gaussian (pose + all landmarks) | Particles, each with pose + independent per-landmark EKFs |
| Landmark correlation handling | Explicit, in joint covariance | Implicit, via shared particle trajectory |
| Complexity per update | $O(n^2)$ | $O(M \log n)$ (tree-structured) |
| Data association | Single hypothesis per step (or multi-hypothesis extensions) | Per-particle, naturally supports multiple association hypotheses across particles |
| Map size scalability | Limited (hundreds–low thousands of landmarks) | Better (thousands+), particle-count dependent |
| Loop closure handling | Direct via covariance propagation | Requires sufficient particle diversity/resampling to retain correct hypothesis |
| Nonlinearity handling | Single linearization point per update | Per-particle linearization (implicitly handles more nonlinearity) |

### Illustration: EKF-SLAM vs. FastSLAM State Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.box { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.box2 { fill: #eef7ee; stroke: #276749; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
\</style\>
<text x="250" y="20" class="title">EKF-SLAM vs FastSLAM Structure (svg_diagram)</text>

<text x="40" y="50" class="txt" font-weight="bold">EKF-SLAM: One Joint Covariance Matrix</text>

<rect x="40" y="60" width="360" height="120" class="box" />

<text x="55" y="80" class="txt">[ pose-pose | pose-lm1 | pose-lm2 | ... ]</text>

<text x="55" y="100" class="txt">[ lm1-pose | lm1-lm1 | lm1-lm2 | ... ]</text>

<text x="55" y="120" class="txt">[ lm2-pose | lm2-lm1 | lm2-lm2 | ... ]</text>

<text x="55" y="140" class="txt">[ ... | ... | ... | ... ]</text>

<text x="55" y="165" class="txt">Dense — every block correlated, O(n²) update</text>

<text x="480" y="50" class="txt" font-weight="bold">FastSLAM: Per-Particle Independent EKFs</text>

<rect x="480" y="60" width="380" height="230" class="box2" />

<text x="495" y="80" class="txt">Particle 1: pose hyp. 1</text>

<text x="510" y="98" class="txt">→ EKF(lm1) EKF(lm2) EKF(lm3) ...</text>

<text x="495" y="125" class="txt">Particle 2: pose hyp. 2</text>

<text x="510" y="143" class="txt">→ EKF(lm1) EKF(lm2) EKF(lm3) ...</text>

<text x="495" y="170" class="txt">Particle 3: pose hyp. 3</text>

<text x="510" y="188" class="txt">→ EKF(lm1) EKF(lm2) EKF(lm3) ...</text>

<text x="495" y="230" class="txt">Each landmark EKF is small (2×2),</text>

<text x="495" y="248" class="txt">independent given that particle's trajectory</text>

<text x="495" y="270" class="txt">Resampling weights particles by observation likelihood</text>

</svg>

### Mermaid Diagram: SLAM Method Selection

```mermaid
flowchart TD
    A[Landmark-based SLAM problem] --> B{Map size / landmark count}
    B -->|Small, hundreds of landmarks| C{Data association mostly unambiguous?}
    C -->|Yes| D[EKF-SLAM]
    C -->|No, ambiguous associations| E[FastSLAM - per-particle hypotheses]
    B -->|Large, thousands+ landmarks| F[FastSLAM with tree-structured maps]
    F --> G{Motion model imprecise relative to sensor?}
    G -->|Yes| H[FastSLAM 2.0 - observation-informed proposal]
    G -->|No| I[FastSLAM 1.0 sufficient]
```

### Practical Example: FastSLAM Update for a Single Particle

**Scenario**: Indoor robot with range-bearing sensor, particle $i$ currently hypothesizes pose $x_r^{[i]}$, has previously mapped landmarks $l_1, l_2$ each with their own small EKF.

1. **Pose sampling**: sample new pose $x_r^{[i]}{}'$ from the motion model given odometry (FastSLAM 1.0) or incorporating the current observation likelihood into the proposal (FastSLAM 2.0).
2. **Data association**: for the new observation $z_t$, determine (per particle) whether it corresponds to landmark $l_1$, $l_2$, or a new landmark — nearest-neighbor or maximum-likelihood association is typical.
3. **Landmark EKF update**: if matched to $l_1$, run a standard small-scale EKF correction on $l_1$'s $2\times2$ mean/covariance using $x_r^{[i]}{}'$ as the (fixed, for this particle) observing pose — other landmarks' EKFs are untouched.
4. **Weight computation**: compute importance weight $w^{[i]}$ from the observation likelihood under this particle's pose and landmark estimate.
5. **Resample** across all particles once all have been updated, discarding low-weight trajectory hypotheses and duplicating high-weight ones.

This per-particle, per-landmark independence is what allows FastSLAM to avoid EKF-SLAM's dense joint covariance matrix while still implicitly capturing pose-landmark correlation through the particle population itself.

### Common Pitfalls

- **EKF-SLAM linearization error compounding**: because all landmarks share one linearization point per update, systematic linearization errors can accumulate inconsistently across the whole map, particularly under large heading uncertainty — a known limitation motivating alternative parameterizations (e.g., relative/local frame formulations) or moving to smoothing-based SLAM. [Inference — severity depends on trajectory curvature and sensor noise magnitude]
- **Particle depletion in FastSLAM**: insufficient particle count or poor proposal distribution can lose the correct trajectory hypothesis entirely, especially over long loops before closure — FastSLAM 2.0 and adequate particle counts mitigate but don't eliminate this risk.
- **Data association errors**: both methods are sensitive to incorrect landmark matching (perceptual aliasing); EKF-SLAM commits to a single association per step while FastSLAM's per-particle association naturally hedges across multiple hypotheses, which is often cited as a practical robustness advantage for FastSLAM in ambiguous environments.
- **Static-world assumption**: both classical formulations assume a static map; dynamic objects in the environment violate this assumption and require separate detection/filtering (dynamic object removal or explicit dynamic SLAM formulations) to avoid corrupting the estimated map.

### Related Topics

- Probabilistic robotics fundamentals (Bayes filter, EKF, particle filter foundations)
- Graph-based SLAM and pose-graph optimization (modern alternative to filtering-based SLAM)
- Loop closure detection and place recognition
- Data association and the perceptual aliasing problem
- Occupancy grid mapping versus landmark-based mapping representations
- Visual and LiDAR odometry as front-end motion estimation for SLAM systems
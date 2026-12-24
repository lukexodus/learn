## Learned Versus Classical Sensor Fusion Architectures


### Overview

Sensor fusion architectures fall broadly into two paradigms: classical model-based fusion, which combines sensor measurements using explicit, mathematically-derived probabilistic models (Kalman filters, factor graphs, Bayesian estimators) with hand-specified process and measurement models; and learned fusion, which trains a neural network to combine multi-sensor data by discovering the fusion mapping directly from data. Neither paradigm strictly dominates the other — they carry different assumptions, different failure characteristics, and different practical tradeoffs — and an increasing share of modern robotic perception systems adopt hybrid architectures that combine elements of both.

Understanding this comparison is essential for making informed architecture decisions: choosing model-based fusion, learned fusion, or a hybrid is a design decision with real consequences for interpretability, data requirements, robustness, and formal guarantees, not merely an implementation preference.

### Key Points

- **Classical fusion is grounded in explicit probabilistic models**: Kalman filters, particle filters, and factor graphs combine sensor data using process and measurement models derived from physics/geometry, with well-understood mathematical properties (optimality under stated assumptions, interpretable uncertainty via covariance).
- **Learned fusion discovers the combination rule from data**: Rather than hand-specifying how sensors should be weighted and combined, a learned fusion model's combination behavior emerges from training on data, potentially capturing complex, non-linear, or hard-to-model relationships between sensor modalities that classical models would need to be explicitly engineered to represent.
- **Interpretability and formal guarantees favor classical approaches**: A Kalman filter's covariance directly and interpretably represents estimated uncertainty, and under its stated linear-Gaussian assumptions it is provably optimal; a learned fusion model's internal combination logic is generally not interpretable in this way, and formal guarantees about its behavior outside its training distribution are typically unavailable.
- **Data efficiency and hand-engineering effort trade off**: Classical models require the designer to correctly specify process/measurement models and noise characteristics (often via careful, sensor-specific engineering and calibration); learned models shift this burden to requiring substantial labeled or otherwise supervisory training data, but can adapt to complex relationships that would be difficult to hand-model.
- **Hybrid architectures are increasingly common in practice**: Learned perception components (object detectors, feature extractors) feeding into classical estimation/fusion stages (trackers, Kalman filters) combine learned representational power with classical interpretability and formal tracking guarantees — a pragmatic middle ground rather than a purely academic compromise.

### Classical Model-Based Fusion Architecture

```mermaid
flowchart TD
    S1["Sensor 1 Measurement"] --> MM1["Hand-Specified Measurement Model<br/>h1(x), R1 (noise covariance)"]
    S2["Sensor 2 Measurement"] --> MM2["Hand-Specified Measurement Model<br/>h2(x), R2 (noise covariance)"]
    PM["Hand-Specified Process Model<br/>f(x, dt), Q (process noise)"] --> FILTER["Kalman Filter / Factor Graph<br/>(explicit probabilistic combination rule)"]
    MM1 --> FILTER
    MM2 --> FILTER
    FILTER --> STATE["State Estimate + Covariance<br/>(interpretable uncertainty)"]
```

**Defining characteristics:**

- Each sensor's contribution is governed by an explicit measurement model $h(x)$ relating the true state to expected sensor output, and an explicit noise covariance $R$ characterizing that sensor's uncertainty.
- The combination rule (e.g., the Kalman gain computation) is mathematically derived, not learned — under the model's stated assumptions (typically linear or linearizable models, Gaussian noise), it provides a provably optimal (minimum mean-squared-error) estimate.
- The designer must correctly specify all of: the process model (how the state evolves over time), each sensor's measurement model, and realistic noise covariances — errors in any of these directly and predictably degrade fusion quality in ways that can often be diagnosed by inspecting the model against known sensor physics.

### Learned Fusion Architecture

```mermaid
flowchart TD
    S1L["Sensor 1 Raw/Preprocessed Data"] --> ENC1["Learned Encoder 1"]
    S2L["Sensor 2 Raw/Preprocessed Data"] --> ENC2["Learned Encoder 2"]
    ENC1 --> FUSE["Learned Fusion Module<br/>(e.g., cross-attention, concatenation + MLP)"]
    ENC2 --> FUSE
    FUSE --> OUT["Task Output<br/>(no explicit uncertainty unless separately trained for it)"]
```

**Defining characteristics:**

- The combination rule (how much to trust/weight each sensor, under what conditions) is discovered during training rather than hand-specified — potentially capturing relationships (e.g., "trust camera less in low light, trust LiDAR less in heavy rain") that would require substantial explicit engineering effort in a classical model.
- No inherent, calibrated uncertainty output unless the architecture is specifically designed to produce one (see the discussion of uncertainty estimation for learned perception) — a standard learned fusion network's output is a point estimate without a principled confidence measure by default.
- Fusion quality depends substantially on training data coverage: a learned model's combination behavior is only as good as the range of sensor conditions and failure modes represented in its training data, with degraded and difficult-to-predict behavior on out-of-distribution conditions.

### Side-by-Side Comparison

| Property | Classical (Model-Based) Fusion | Learned Fusion |
| --- | --- | --- |
| **Combination rule origin** | Hand-derived from probabilistic/geometric models | Learned from training data |
| **Uncertainty representation** | Explicit, interpretable (covariance) under stated model assumptions | Not inherent; requires dedicated architecture/training for calibrated uncertainty |
| **Formal guarantees** | Provable optimality under stated (often linear-Gaussian) assumptions | Generally none; empirical performance on validation data is the primary evidence |
| **Handling of complex/non-linear sensor relationships** | Requires explicit model engineering (e.g., EKF linearization, or a more complex model) | Can potentially discover complex relationships from data without explicit specification |
| **Data requirements** | Can operate effectively with well-characterized noise models and no training data per se | Requires substantial representative training data spanning the conditions of interest |
| **Debuggability** | Failure modes often traceable to a specific mis-specified model or covariance | Failure modes can be opaque; may require probing/interpretability techniques to diagnose |
| **Behavior on out-of-distribution conditions** | Degrades according to how well the model's assumptions still hold (often gracefully if assumptions are approximately valid) | Can degrade unpredictably and with unwarranted confidence, absent explicit OOD detection |
| **Typical robotics role** | State estimation, localization, tracking, control-loop-adjacent fusion | Perception front-ends (detection, segmentation) increasingly feeding classical fusion stages |

### Hybrid Architectures: Combining Both Paradigms

Most deployed robotic systems today do not choose purely one paradigm but combine them, typically using learned components for perception (where complex, hard-to-model relationships between raw sensor data and semantic content are most valuable) and classical methods for temporal state estimation and tracking (where formal guarantees and interpretable uncertainty are most valuable):

```mermaid
flowchart TD
    CAM["Camera"] --> DET["Learned Object Detector<br/>(CNN-based)"]
    LID["LiDAR"] --> DET
    DET -->|"Detections + (optionally) learned confidence scores"| ASSOC["Data Association<br/>(classical: e.g., Hungarian algorithm on IoU/distance)"]
    ASSOC --> TRACK["Kalman Filter / Multi-Hypothesis Tracker<br/>(classical state estimation)"]
    TRACK --> OUT["Tracked Object States<br/>with interpretable covariance"]
```

**Why this hybrid pattern is common**: The perception stage (raw sensor data to object detections) benefits enormously from learned representations that would be extremely difficult to hand-engineer (recognizing arbitrary object categories and appearances); the tracking/fusion stage benefits from classical methods' interpretable uncertainty and well-understood temporal consistency properties, which remain valuable for downstream planning and control that often require some formal notion of estimate confidence. Using a learned model for both perception and tracking is architecturally possible (and an active area of research, e.g., learned tracking/association networks) but sacrifices the classical tracker's interpretability and formal guarantees without a settled consensus that the resulting tracking quality improvement justifies that tradeoff in all applications. [Inference] The specific balance point (how much of the pipeline to make learned versus classical) is application-dependent and an area of active research rather than a settled architectural consensus.

### Example: Classical Model Explicitly Encoding Domain Knowledge

A classical fusion model's measurement equation directly encodes known sensor physics, which is both its strength (interpretability, principled behavior) and its burden (requiring that physics be correctly known and specified):

```python
import numpy as np

def gps_measurement_model(state):
    """
    Classical measurement model: GPS directly measures position (x, y),
    a simple, explicitly known relationship derived from sensor physics.
    """
    x, y, vx, vy = state
    return np.array([x, y])  # h(x): GPS observes position directly

def gps_measurement_jacobian(state):
    """Jacobian H of h(x) with respect to the state, needed for EKF update."""
    return np.array([
        [1, 0, 0, 0],
        [0, 1, 0, 0],
    ])

# Noise covariance R reflects GPS's known accuracy characteristics
# (e.g., from datasheet specification or empirical characterization)
R_gps = np.diag([2.0, 2.0])  # (meters^2), illustrative GPS position variance
```

**Contrast with a learned equivalent**: A learned fusion model given the same GPS input would not be given this explicit `h(x) = [x, y]` relationship or the covariance `R_gps` — it would instead need to discover, from training examples, both that GPS relates to position and roughly how much to trust it under various conditions (open sky vs. urban canyon, for instance) — a capability that is powerful when training data adequately covers those conditions, but provides no explicit guarantee it has correctly learned the relationship outside that coverage.

### Decision Framework: When to Favor Each Paradigm

```mermaid
flowchart TD
    Q1{"Is the sensor-to-state relationship<br/>well-understood and mathematically tractable?"}
    Q1 -->|Yes| Q2{"Is calibrated, interpretable<br/>uncertainty required downstream?"}
    Q1 -->|No / highly complex<br/>e.g. raw pixels to semantics| LEARNED["Favor Learned Approach<br/>(or learned front-end feeding classical back-end)"]
    Q2 -->|Yes| CLASSICAL["Favor Classical Model-Based Approach"]
    Q2 -->|No, point estimate<br/>sufficient| EITHER["Either approach viable;<br/>consider data availability and engineering effort"]
```

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Classical fusion consistently biased or diverging | Mis-specified process/measurement model, or noise covariance not reflecting actual sensor characteristics |
| Learned fusion model performs well in testing, fails unpredictably in deployment | Domain shift — deployment conditions not adequately represented in training data, with no explicit uncertainty signal to flag the mismatch |
| Hybrid system's tracker loses track despite good underlying detections | Data association logic (classical stage) not robust to detection noise/false positives from the learned perception stage |
| Team cannot diagnose why a learned fusion model made a specific fusion decision | Lack of interpretability tooling for the learned component; a known and expected limitation relative to classical models' explicit, inspectable equations |
| System behaves correctly on average but users cannot trust its confidence estimates | Learned model lacking a calibrated uncertainty output, being used in a context that assumes Kalman-filter-like interpretable covariance |

**Related Topics**

- Extended and Unscented Kalman Filter Fundamentals
- Factor Graph and Smoothing-Based State Estimation (e.g., iSAM2, GTSAM)
- Learned Object Detection Feeding Classical Multi-Object Tracking
- Bayesian Deep Learning and Calibrated Uncertainty for Learned Fusion
- Data Association Algorithms: Hungarian Algorithm and JPDA
- Interpretability and Explainability Techniques for Learned Perception Models
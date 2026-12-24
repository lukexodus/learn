## Multi Sensor Fusion Architectures


### Overview

Multi sensor fusion combines measurements from heterogeneous sensors — cameras, LiDAR, radar, IMU, wheel encoders, GPS — into a single, more accurate and robust state estimate than any sensor could provide alone. Different sensors have complementary strengths and failure modes (cameras: rich texture, degrade in low light; LiDAR: precise geometry, sparse semantics; radar: robust to weather, low resolution; IMU: high-rate motion, drifts without correction), so fusion architectures are designed around which sensors combine well and at what stage in the pipeline they are merged. This topic generalizes the two-sensor fusion patterns already covered in visual inertial odometry and LiDAR-inertial odometry to the broader multi-sensor case.

### Fusion Levels

Sensor fusion can occur at different stages of processing, with trade-offs in information preservation versus computational/bandwidth cost.

#### Low-Level (Raw/Signal-Level) Fusion

Combines raw or minimally processed sensor data before feature extraction — e.g., projecting raw LiDAR points onto a camera image to create a colorized point cloud, or combining raw radar returns with camera pixels. Preserves maximum information but requires precise spatiotemporal calibration and is computationally heavier, since no dimensionality reduction has occurred yet.

#### Feature-Level (Mid-Level) Fusion

Combines features extracted independently from each sensor — e.g., visual keypoints and LiDAR edge/planar features feeding a joint estimator, as in tightly-coupled VIO/LIO systems. This is the dominant paradigm in tightly-coupled state estimation, balancing information retention against tractability.

#### Decision-Level (High-Level) Fusion

Combines independent outputs (e.g., separate object detections from a camera-based detector and a LiDAR-based detector, or independent pose estimates from separate odometry pipelines), typically via voting, weighted averaging, or a fusion filter operating on already-processed outputs. Computationally cheapest and most modular (sensors can be added/removed with minimal architectural change), but discards cross-sensor correlations that could improve estimates if fused earlier, and can be more brittle when individual sensor outputs are wrong but confidently reported.

### Loose vs. Tight Coupling (Recap and Generalization)

As introduced for VIO/LIO: **loosely-coupled** fusion estimates each sensor's contribution independently (e.g., separate visual odometry and LiDAR odometry pipelines) then merges the outputs post hoc; **tightly-coupled** fusion jointly optimizes a shared state using raw or feature-level measurements from all sensors within one estimator (filter or factor graph). Tight coupling generally yields better accuracy and robustness by exploiting cross-sensor correlations and compensating for individual sensor degeneracies, at the cost of tighter calibration requirements and higher implementation/computational complexity.

### Filter-Based Fusion Architectures

#### Extended/Unscented Kalman Filter Fusion

A single EKF/UKF state vector incorporates measurements from multiple sensors as separate correction steps applied sequentially or in a batched update, each using its own observation model and noise covariance. This is architecturally simple to extend (add another correction step per new sensor) but scales the state vector and computational cost, and inherits the general EKF/UKF characteristics from probabilistic robotics fundamentals (single Gaussian belief, sensitivity to strong nonlinearity/linearization error).

#### Multi-Sensor MSCKF-Style Filters

Extending the MSCKF pattern (introduced under VIO), a sliding-window filter can incorporate constraints from multiple sensor types (e.g., camera features, LiDAR planes, GPS position fixes) as measurement updates against a shared sliding-window state, without necessarily adding full 3D landmark positions from every modality into the filter state — preserving MSCKF's computational efficiency advantage while extending sensor coverage.

### Factor Graph-Based Fusion Architectures

Generalizing the factor graph structure from graph based SLAM and pose graph optimization and tightly-coupled VIO/LIO, a unified factor graph can incorporate arbitrary factor types from heterogeneous sensors within one optimization:

- **IMU preintegration factors** (high-rate motion constraint between keyframes)
- **Visual reprojection factors** (camera-landmark constraints)
- **LiDAR point-to-plane/edge factors** (geometric constraints)
- **GPS/GNSS position factors** (absolute position anchors, when available, resolving the drift that pure relative-motion sensors accumulate)
- **Wheel odometry factors** (relative motion constraints, useful when visual/LiDAR features are temporarily unavailable)
- **Prior factors** (e.g., known start pose, or marginalized information from earlier states)

This factor-graph generalization (as implemented in libraries like GTSAM) is the dominant modern architecture for research and production multi-sensor systems, since it cleanly accommodates asynchronous, multi-rate sensor streams within a single consistent optimization framework, and new sensor modalities can be added as new factor types without restructuring the core estimator.

### Sensor Complementarity and Failure-Mode Coverage

A key design principle is selecting sensor combinations whose failure modes don't overlap:

| Sensor | Strength | Weakness | Common Complement |
| --- | --- | --- | --- |
| Camera | Rich texture, low cost, semantic content | Poor in low light, scale-ambiguous (mono), motion blur | IMU (motion, scale), LiDAR (depth) |
| LiDAR | Accurate direct geometry, lighting-invariant | Sparse, degenerate in geometrically repetitive spaces, costly | Camera (semantics), IMU (degeneracy bridging) |
| Radar | Robust to weather/dust, direct velocity (Doppler) | Low angular resolution, sparse | Camera (resolution), LiDAR (geometry detail) |
| IMU | High-rate, always available, no external dependency | Drifts without correction, biases | Any exteroceptive sensor (camera/LiDAR/GPS) |
| GPS/GNSS | Absolute, bounded-error position (outdoors) | Unavailable/degraded indoors, urban canyons, multipath | IMU + odometry (bridges outages) |
| Wheel odometry | Simple, always available on ground robots | Drifts (wheel slip), no rotation-independent scale info alone | IMU, exteroceptive sensors |

### Calibration Requirements

Multi-sensor fusion accuracy depends heavily on accurate **extrinsic calibration** (relative pose between sensors) and **temporal calibration** (time synchronization/offset between sensor streams, especially for high-rate IMU versus lower-rate camera/LiDAR). Poor calibration introduces systematic bias that no amount of filtering/optimization sophistication fully corrects; online calibration refinement (treating extrinsics/time-offset as additional optimizable states within the factor graph) is common in production systems to compensate for calibration drift over time or imperfect initial calibration. [Inference — the achievable correction from online calibration depends on how observable the miscalibration is given the platform's motion]

### Comparative Table

| Architecture | Fusion Level | Coupling | Computational Cost | Modularity | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Decision-level voting/averaging | High-level | Loose | Low | High | Redundant perception systems, quick integration |
| EKF/UKF sequential updates | Feature/raw | Tight | Moderate | Moderate | Real-time single-estimator systems |
| MSCKF-style multi-sensor filter | Feature-level | Tight | Moderate | Moderate | Resource-constrained real-time VIO/LIO+ extensions |
| Factor graph (GTSAM-style) | Feature/raw, mixed | Tight | Higher (windowed/incremental mitigates) | High (new factor types) | Modern research/production multi-modal systems |
| Raw/signal-level fusion | Low-level | Tight | Highest | Low | Specialized perception (e.g., colorized point clouds) |

### Illustration: Factor Graph Multi-Sensor Fusion Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.pose { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.f1 { stroke: #276749; stroke-width: 2.5; fill: none; }
.f2 { stroke: #9c4221; stroke-width: 2.5; fill: none; }
.f3 { stroke: #553c9a; stroke-width: 2.5; fill: none; }
.f4 { stroke: #c53030; stroke-width: 2.5; fill: none; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
\</style\>
<text x="200" y="20" class="title">Multi-Sensor Factor Graph Architecture (svg_diagram)</text>
<circle cx="150" cy="150" r="26" class="pose" />
<text x="130" y="155" class="txt">x_k</text>
<circle cx="400" cy="150" r="26" class="pose" />
<text x="378" y="155" class="txt">x_k+1</text>
<circle cx="650" cy="150" r="26" class="pose" />
<text x="628" y="155" class="txt">x_k+2</text>
<path d="M176 150 H374" class="f1" />
<text x="200" y="140" class="txt" fill="#276749">IMU preint.</text>
<path d="M426 150 H624" class="f1" />
<text x="450" y="140" class="txt" fill="#276749">IMU preint.</text>
<path d="M150 176 V240" class="f2" />
<text x="60" y="255" class="txt" fill="#9c4221">Visual reprojection</text>
<path d="M400 176 V240" class="f3" />
<text x="330" y="255" class="txt" fill="#553c9a">LiDAR plane factor</text>
<path d="M650 176 V240" class="f4" />
<text x="600" y="255" class="txt" fill="#c53030">GPS position factor</text>

<text x="60" y="290" class="txt">Green=IMU, Orange=Camera, Purple=LiDAR, Red=GPS — heterogeneous factors on a shared pose chain.</text>

</svg>

### Mermaid Diagram: Fusion Architecture Selection

```mermaid
flowchart TD
    A[Available sensor suite] --> B{Modularity / easy sensor swap priority?}
    B -->|Yes| C[Decision-level fusion - independent pipelines + voting/averaging]
    B -->|No, accuracy priority| D{Real-time resource-constrained?}
    D -->|Yes, tight compute budget| E[Filter-based tight coupling - EKF/UKF or MSCKF-style]
    D -->|No, moderate compute available| F[Factor graph fusion - GTSAM-style]
    F --> G[Add IMU preintegration factors]
    F --> H[Add visual/LiDAR feature factors]
    F --> I{GPS/GNSS available outdoors?}
    I -->|Yes| J[Add GPS position factors for drift-free anchoring]
    I -->|No, indoor/GPS-denied| K[Rely on relative sensor fusion only]
    F --> L{Calibration well characterized offline?}
    L -->|No| M[Add online extrinsic/time-offset calibration states]
    L -->|Yes| N[Use fixed calibration parameters]
```

### Practical Example: Camera-LiDAR-IMU-GPS Fusion for an Outdoor Ground Vehicle

**Scenario**: An autonomous ground vehicle operates both in open outdoor areas (GPS available) and under tree cover/tunnels (GPS degraded or absent), equipped with camera, LiDAR, IMU, and GPS.

1. **Base estimator**: a factor graph maintains a sliding window of poses, with IMU preintegration factors connecting consecutive keyframes (as in tightly-coupled VIO/LIO).
2. **Visual and LiDAR factors**: camera feature reprojection factors and LiDAR point-to-plane/edge factors are added per keyframe from their respective front-ends, providing complementary geometric constraints (camera: rich texture regions; LiDAR: structured planar/edge regions, robust in low light).
3. **GPS factors when available**: when GPS signal quality is sufficient (open sky), position factors are added, anchoring the graph to a global reference frame and bounding long-term drift that would otherwise accumulate from relative-motion sensors alone.
4. **Graceful degradation under tree cover**: as the vehicle enters GPS-degraded regions, GPS factors are down-weighted or omitted (based on reported signal quality/covariance), and the estimator relies more heavily on the camera/LiDAR/IMU factors — the joint optimization naturally reallocates trust based on each factor's reported uncertainty rather than requiring an explicit mode switch.
5. **Re-acquisition**: upon re-entering open sky, new GPS factors are reintroduced, and the optimization corrects any accumulated drift from the GPS-denied segment, again propagated appropriately through the sparse graph structure (as in loop closure detection and map management's global correction behavior).

### Common Pitfalls

- **Calibration error masquerading as sensor noise**: unmodeled extrinsic/temporal miscalibration produces systematic (not random) errors that standard noise-covariance tuning cannot fix; online calibration estimation or careful offline calibration is required to avoid persistent bias. [Inference — detectability of miscalibration depends on the platform's motion diversity]
- **Overconfident sensor fusion**: if individual sensor uncertainty is underestimated (especially in decision-level or loosely-coupled fusion), the fused estimate can become overconfident and fail to appropriately down-weight a temporarily degraded sensor (e.g., GPS multipath in urban canyons reported with unrealistically tight covariance).
- **Asynchronous/multi-rate handling errors**: naively treating multi-rate sensor streams (e.g., 1000 Hz IMU vs 10 Hz GPS vs 30 Hz camera) without proper interpolation/preintegration can introduce timing-alignment errors; factor-graph architectures with explicit preintegration and per-factor timestamps are the standard mitigation.
- **Silent single-point-of-failure dependency**: an architecture that becomes effectively single-sensor-dependent during certain conditions (e.g., relying primarily on GPS with only weak fallback fusion) can fail catastrophically rather than gracefully when that sensor degrades — robust architectures are explicitly designed and tested for graceful degradation across all expected operating conditions.

### Related Topics

- Visual SLAM and visual inertial odometry, LiDAR based SLAM (two-sensor fusion instances generalized here)
- Graph based SLAM and pose graph optimization (shared factor-graph optimization foundation)
- Sensor calibration: extrinsic and temporal calibration methods
- GPS-denied navigation and drift-bounding strategies
- Object-level sensor fusion for perception (camera-LiDAR-radar detection fusion)
- Fault detection and graceful degradation in multi-sensor autonomous systems
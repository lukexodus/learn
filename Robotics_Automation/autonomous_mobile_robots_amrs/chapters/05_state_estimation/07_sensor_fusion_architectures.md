## Sensor Fusion Architectures


### Overview

Sensor fusion architecture refers to the system-level design decisions governing *how* multiple sensor fusion algorithms, estimators, and data flows are organized within an Autonomous Mobile Robot (AMR)'s software stack — as distinct from the underlying mathematical fusion frameworks (Kalman filter, particle filter, factor graphs) themselves. While earlier content in this chapter addressed the mathematical mechanisms of individual estimators, sensor fusion architecture addresses the broader structural questions: which sensors feed which estimators, how multiple estimators relate to one another, how data flows and is synchronized across the system, and how the overall pipeline degrades gracefully under sensor failure or degraded conditions.

### Architectural Dimensions

**Key Points**

- **Centralization**: whether all sensor data converges into a single unified estimator, or is processed through multiple independent/coupled local estimators.
- **Coupling**: whether different sensing modalities (e.g., LiDAR and visual) are combined tightly within a single joint estimation process, or loosely combined after each modality produces an independent estimate.
- **Layering**: how low-level fusion (raw sensor combination for pose estimation) relates to higher-level fusion (e.g., combining independent object detections from multiple perception pipelines).
- **Timing model**: whether the architecture is synchronous (all sensors sampled and processed on a fixed schedule) or asynchronous (each sensor's data is incorporated as it arrives, at its own native rate).

### Centralized vs. Decentralized Fusion

#### Centralized Architecture

All raw or near-raw sensor measurements are routed into a single, unified state estimator (commonly an EKF or UKF) that maintains one comprehensive state vector and covariance matrix.

```mermaid
flowchart TB
    A[IMU] --> E["Central Estimator<br/>(single EKF/UKF)"]
    B[Wheel Odometry] --> E
    C[GNSS] --> E
    D[Visual Odometry] --> E
    E --> F["Unified State Estimate<br/>Pose, Velocity, Biases"]
```

**Advantages**: fully exploits cross-correlations between all sensor sources within a single, mathematically consistent covariance matrix; conceptually simpler to reason about as a single source of truth for robot state.

**Disadvantages**: creates a single point of failure — an error or fault in the central estimator affects every downstream consumer; can become computationally expensive as more sensors and state dimensions are added; tightly couples all sensor processing, making it harder to add, remove, or modify individual sensor pipelines independently.

#### Decentralized (Distributed) Architecture

Each sensor or sensor subsystem maintains its own local estimate (e.g., a local visual-inertial odometry estimator combining only camera and IMU data), and these local estimates are subsequently combined at a higher level, rather than fusing all raw measurements in one place.

```mermaid
flowchart TB
    subgraph Local1["Local Estimator 1"]
        A[IMU] --> LA[Visual-Inertial<br/>Odometry]
        B[Camera] --> LA
    end
    subgraph Local2["Local Estimator 2"]
        C[Wheel Encoders] --> LB[Wheel Odometry<br/>Estimator]
    end
    subgraph Local3["Local Estimator 3"]
        D[GNSS] --> LC[GNSS Position<br/>Estimate]
    end
    LA --> F["Higher-Level<br/>Fusion / Arbitration"]
    LB --> F
    LC --> F
    F --> G["Combined Global<br/>State Estimate"]
```

**Advantages**: modular — individual sensor pipelines can be developed, tested, upgraded, or disabled independently; more fault-tolerant, since a failure in one local estimator does not necessarily corrupt others; often better suited to systems built from heterogeneous, independently developed subsystems (e.g., combining a third-party visual-inertial odometry module with a separately developed wheel odometry pipeline).

**Disadvantages**: risks "double-counting" correlated information if care is not taken (e.g., if two local estimators both indirectly depend on the same underlying IMU data, naively combining their outputs as if independent overstates confidence); generally cannot exploit cross-correlations between sensor sources as fully as a centralized approach.

### Tight vs. Loose Coupling

A related but distinct architectural axis concerns how two specific sensing modalities are combined, most commonly discussed in the context of visual-inertial or LiDAR-inertial systems:

| Coupling Type | Description | Example |
| --- | --- | --- |
| Loosely coupled | Each sensor modality independently produces a full pose/motion estimate; these independent estimates are then fused (e.g., via a secondary EKF) | Visual odometry computes a full 6-DOF pose independently; IMU-based dead reckoning computes another independent pose; both fused afterward |
| Tightly coupled | Raw or minimally processed measurements from each modality are fused within a single joint optimization or filter, rather than as independent pre-computed estimates | Raw IMU pre-integration terms and raw visual feature reprojection errors jointly optimized within a single factor graph |

Tightly coupled architectures generally achieve higher accuracy since they avoid discarding information during the process of computing independent intermediate estimates, but require more complex, tightly integrated implementation and are more sensitive to inter-sensor calibration and timing accuracy. Loosely coupled architectures are simpler to implement, test, and reason about, and allow more modular development, at some cost to overall fusion accuracy compared to a well-implemented tightly coupled system.

### Hierarchical / Layered Fusion Architectures

Many practical AMR systems combine multiple fusion stages in a layered structure, where lower layers provide continuous, high-frequency pose estimation, while higher layers provide periodic, more computationally expensive corrections:

```mermaid
flowchart TD
    A["Layer 1: High-Frequency<br/>IMU + Wheel Odometry EKF<br/>(100+ Hz)"] --> D["Continuous Pose Estimate"]
    B["Layer 2: Medium-Frequency<br/>GNSS Correction<br/>(1-10 Hz)"] --> A
    C["Layer 3: Low-Frequency<br/>SLAM Loop Closure /<br/>Map-Based Correction<br/>(sporadic)"] --> A
    D --> E["Navigation Stack:<br/>Planning & Control"]
```

This layered pattern is common in practice (e.g., in ROS-based stacks combining `robot_localization`'s continuous EKF with periodic corrections from a SLAM system) because it allows the high-frequency control loop to always have a continuously available pose estimate, while still benefiting from more accurate but less frequent absolute corrections when available.

### Handling Asynchronous, Multi-Rate Sensors

Real AMR sensor suites rarely sample at a single, common rate — an IMU might report at 200 Hz, wheel odometry at 50 Hz, GNSS at 5–10 Hz, and a SLAM correction sporadically. A robust fusion architecture must handle:

- **Out-of-order or delayed measurements**: a sensor measurement may arrive after some processing delay (e.g., a camera-based detection taking several frames to process), requiring the estimator to incorporate a measurement that is timestamped *earlier* than the estimator's current state; this typically requires maintaining a short history buffer of past states so the filter can retroactively apply the delayed measurement and then re-propagate forward.
- **Rate mismatch**: simply running the prediction step at the fastest sensor's rate, and applying the update step for each sensor only when its own data actually arrives, is the standard approach (as opposed to trying to force all sensors onto a single synchronized clock).
- **Timestamp synchronization**: all incoming sensor data must be accurately timestamped (ideally using a shared, hardware-synchronized clock source) so that measurements are correctly ordered and correctly associated with the corresponding predicted state.

### Fault Detection and Graceful Degradation

**Key Points**

- A well-designed fusion architecture should detect and appropriately respond to sensor faults (a stuck GNSS fix, a disconnected encoder, a saturated IMU) rather than blindly incorporating faulty data.
- Common fault-detection techniques include innovation-based gating (rejecting or down-weighting measurements whose deviation from the predicted state exceeds a statistical threshold) and cross-sensor consistency checks (flagging significant, persistent disagreement between redundant sensors as a possible fault).
- Graceful degradation typically involves dynamically adjusting sensor trust — increasing a sensor's effective measurement noise covariance, or excluding it entirely from fusion — when a fault is detected, allowing the system to continue operating (at reduced accuracy) on the remaining healthy sensors rather than failing outright.
- [Inference] The appropriate fault-detection thresholds and degradation behavior are generally application- and safety-requirement-specific, so they are typically tuned and validated for the specific operational context and risk tolerance of a given AMR deployment.

### Common Architectural Patterns in Practice

| Pattern | Description | Typical Use |
| --- | --- | --- |
| Single centralized EKF | All sensors fused into one `robot_localization`-style EKF/UKF | Common baseline for indoor/outdoor AMRs with moderate sensor counts |
| Visual/LiDAR-inertial odometry + global EKF | A dedicated tightly coupled VIO/LIO front-end feeds pose estimates into a broader EKF alongside GNSS/wheel odometry | Systems requiring high-accuracy local motion estimation alongside global positioning |
| Factor graph / smoothing back-end | Full trajectory and landmark states jointly optimized in a sliding window or full-batch optimization | Modern SLAM systems requiring loop closure and global consistency |
| Multi-layer hierarchical fusion | High-frequency local EKF corrected periodically by lower-frequency global/map-based corrections | Systems balancing real-time control loop requirements with intermittent high-accuracy corrections |

### Common Pitfalls

- **Double-counting correlated information**: naively fusing outputs from multiple local estimators that share an underlying sensor input (e.g., two pipelines both consuming the same IMU) as if statistically independent, artificially inflating confidence in the combined estimate.
- **Inadequate timestamp handling**: failing to properly account for sensor latency and out-of-order arrival, causing measurements to be incorrectly associated with the wrong point in the state history.
- **Single point of failure in centralized designs**: a bug or fault in a single centralized estimator can silently corrupt every downstream consumer of the fused state, with no independent fallback available.
- **Poorly defined degradation behavior**: an architecture with no explicit fault-detection or degradation strategy may either propagate corrupted sensor data directly into the state estimate, or fail outright rather than continuing with reduced accuracy on remaining healthy sensors.
- **Over-engineering for the deployment context**: adopting a highly complex, tightly coupled, multi-layer architecture for a simple, well-controlled indoor deployment can introduce unnecessary implementation and maintenance burden relative to the accuracy actually required.

**Related Topics**

- Kalman filter fundamentals and the EKF/UKF
- Particle filter methods
- Factor graph-based SLAM back-ends
- Sensor noise characterization
- ROS `robot_localization` package architecture
- Fault detection and robust estimation techniques
- Time synchronization in multi-sensor systems
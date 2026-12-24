## Multi-Sensor Fusion for Safety-Critical Perception


### Overview

Multi-sensor fusion combines observations from heterogeneous sensors—LiDAR, cameras, safety-rated laser scanners, capacitive skins, force/torque sensors, wearables—into a unified, more reliable perception estimate than any single sensor could provide alone. In safety-critical Human-Robot Collaboration (HRC), fusion is not merely an accuracy-improvement technique; it is frequently a structural requirement of the safety architecture itself, since diverse, redundant sensing is a common means of satisfying fault-tolerance requirements in functional safety standards (IEC 61508, ISO 13849, ISO 10218, ISO/TS 15066).

### Why Fusion Is Safety-Relevant, Not Just Accuracy-Relevant

**Key Points**

- A single sensor has failure modes specific to its physical principle (e.g., a camera fails under poor lighting; a LiDAR fails under fog/dust/specular reflection; a capacitive sensor fails under humidity or metallic interference).
- Combining sensors with **diverse, uncorrelated failure modes** reduces the probability that a common-cause failure defeats the entire safety function — a foundational concept behind Category 3/4 architectures in ISO 13849, which require that a single fault does not lead to loss of the safety function.
- Fusion at the *architectural* level (independent redundant channels feeding a voting/comparison logic) is distinct from fusion at the *estimation* level (combining sensor data to produce a single best estimate). Safety-rated systems typically require the former for the certified safety function itself, while the latter is used for informational, performance-enhancing, or non-safety-rated advisory layers.

### Fusion Architectures

```mermaid
flowchart TD
    A[Sensor Suite] --> B[Low-Level / Raw Data Fusion]
    A --> C[Feature-Level Fusion]
    A --> D[Decision-Level Fusion]
    B --> E[e.g. Point Cloud + Pixel Colorization]
    C --> F[e.g. Concatenated Feature Vectors to Classifier]
    D --> G[e.g. Independent Detections Combined by Voting]
    D --> H[Safety Architecture: Redundant Channel Voting]
    H --> I[1oo2, 2oo3 Voting Logic]
```

**Low-Level (Raw Data) Fusion**

- Combines raw or minimally processed sensor data before feature extraction — e.g., projecting LiDAR points onto a camera image for colorized point clouds, or combining depth and RGB in early CNN layers.
- Preserves maximum information but requires precise spatial and temporal calibration between sensors.

**Feature-Level Fusion**

- Each sensor's data is independently processed into a feature representation (e.g., a bounding box, a keypoint set, an occupancy grid cell) before being combined, typically via concatenation into a joint classifier/estimator.
- Balances information richness against computational and calibration burden.

**Decision-Level Fusion**

- Each sensor pipeline independently produces a full decision (e.g., "human detected at position X" or "zone intrusion: yes/no"), and a fusion layer combines these decisions via voting, weighted averaging, or logical AND/OR rules.
- Most directly maps onto safety architecture voting schemes (e.g., 1002 — one-out-of-two, 2003 — two-out-of-three) where independent channels must agree, or where any one channel triggering a stop is sufficient (fail-safe OR logic).

### Probabilistic Fusion Methods

**Kalman Filter (Linear Gaussian Fusion)**

For fusing sequential estimates of a tracked human's position from multiple sensors, the Kalman filter recursively combines a prediction with a new measurement weighted by relative uncertainty:

$$K_t = P_t^- H^T (H P_t^- H^T + R)^{-1}$$



$$\hat{x}_t = \hat{x}_t^- + K_t(z_t - H\hat{x}_t^-)$$

where $K_t$ is the Kalman gain, $P_t^-$ is the predicted covariance, $R$ is the measurement noise covariance, and $z_t$ is the new sensor measurement. When measurements from multiple sensors arrive, each can be incorporated sequentially, with more confident sensors (smaller $R$) contributing proportionally more to the update.

**Extended/Unscented Kalman Filter**

- Used when sensor models are nonlinear (e.g., converting a camera's pixel-space detection with an assumed ground-plane constraint into world coordinates), linearizing the relationship (EKF) or using deterministic sampling (UKF) to propagate uncertainty.

**Bayesian Occupancy Grid Fusion**

For volumetric safety-zone monitoring, each sensor updates a shared occupancy probability grid. For grid cell $c$, sensors independently estimate occupancy probability $P(c|z_i)$, combined via a log-odds update:

$$l(c) = l_0(c) + \sum_{i} \left[\log\frac{P(c|z_i)}{1-P(c|z_i)} - \log\frac{P(c)}{1-P(c)}\right]$$

This allows sequential incorporation of asynchronous sensor updates (e.g., LiDAR at 10Hz, camera-based detection at 30Hz) into one consistent occupancy representation.

**Key Points**

- Occupancy grid fusion is well-suited to combining sensors with fundamentally different data structures (sparse point clouds, dense image detections) into a common spatial representation for zone-intrusion logic.
- Track-level (rather than raw measurement-level) fusion is common when sensors have very different native coordinate frames or update rates, fusing each sensor's independently-generated human track rather than raw data.

### Dempster-Shafer Evidence Theory (Alternative to Bayesian Fusion)

For scenarios with significant sensor uncertainty or conflicting evidence, Dempster-Shafer theory combines belief masses $m_1, m_2$ from two sources over hypothesis sets:

$$m_{1,2}(A) = \frac{1}{1-K}\sum_{B \cap C = A} m_1(B)m_2(C)$$

where $K = \sum_{B \cap C = \emptyset} m_1(B)m_2(C)$ represents the conflict mass between sources. This framework explicitly represents "unknown"/ignorance separately from "not present," which [Inference] can be advantageous in safety contexts where distinguishing "sensor confirms no human present" from "sensor cannot determine" is operationally important — the latter should generally not be treated as equivalent to a confirmed-clear signal.

### Example: Decision-Level Fusion with Safety Voting Logic (Python)

```python
from enum import Enum
from dataclasses import dataclass

class DetectionState(Enum):
    CLEAR = "clear"
    HUMAN_DETECTED = "human_detected"
    UNKNOWN = "unknown"  # sensor fault, occlusion, or low confidence

@dataclass
class SensorReading:
    sensor_id: str
    state: DetectionState
    confidence: float

def fused_safety_decision(readings: list[SensorReading],
                            voting_scheme: str = "any_trigger"):
    """
    Fail-safe fusion: any sensor reporting HUMAN_DETECTED or UNKNOWN
    is sufficient to trigger a protective response, consistent with
    a fail-safe (rather than fail-operational) design philosophy.
    """
    states = [r.state for r in readings]

    if voting_scheme == "any_trigger":
        if DetectionState.HUMAN_DETECTED in states:
            return "PROTECTIVE_STOP", "human_detected"
        if DetectionState.UNKNOWN in states:
            return "REDUCED_SPEED", "sensor_uncertainty"
        return "NOMINAL", "all_clear"

    elif voting_scheme == "2oo3":
        detected_count = states.count(DetectionState.HUMAN_DETECTED)
        if detected_count >= 2:
            return "PROTECTIVE_STOP", "quorum_reached"
        elif detected_count == 1:
            return "REDUCED_SPEED", "single_channel_flag"
        return "NOMINAL", "all_clear"

# Example: LiDAR reports human, camera occluded/uncertain, capacitive skin clear
readings = [
    SensorReading("lidar_1", DetectionState.HUMAN_DETECTED, 0.91),
    SensorReading("camera_1", DetectionState.UNKNOWN, 0.0),
    SensorReading("cap_skin_1", DetectionState.CLEAR, 0.85),
]

decision, reason = fused_safety_decision(readings, voting_scheme="any_trigger")
```

**Output**



```
Decision: PROTECTIVE_STOP
Reason: human_detected
```

### Temporal and Spatial Calibration Requirements

**Key Points**

- **Extrinsic calibration**: Determines the rigid-body transform between each sensor's coordinate frame and a common reference frame, typically via targets (checkerboards for cameras, retroreflective markers for LiDAR) observed jointly by all sensors during a calibration procedure.
- **Temporal synchronization**: Sensors with different native sampling rates and processing latencies must have their outputs aligned to a common timestamp base — via hardware triggering where available, or software timestamp interpolation/extrapolation otherwise. Poor synchronization introduces apparent position error proportional to target velocity and the timestamp offset.
- **Calibration drift**: Mechanical vibration, thermal expansion, or accidental sensor displacement in an industrial environment can invalidate a prior calibration; periodic recalibration verification is a standard maintenance consideration.

### Fusion Architecture for a Representative HRC Cell

```mermaid
flowchart TD
    A[3D LiDAR: Zone Occupancy] --> F[Decision Fusion Layer]
    B[RGB-D Camera: Skeleton Tracking] --> F
    C[Safety-Rated 2D Laser Scanner] --> G[Certified Safety PLC]
    D[Capacitive Robot Skin] --> G
    E[Force/Torque Sensor at End Effector] --> G
    F --> H[Informational Layer: Speed Scaling, Intent Prediction]
    G --> I[Certified Safety Function: Category 3/4 Stop]
    H -.advisory input.-> G
```

**Key Points**

- A common architectural pattern separates an **informational/advisory fusion layer** (LiDAR + vision, producing rich but non-certified perception for proactive speed scaling and intent prediction) from a **certified safety layer** (safety-rated scanners, capacitive skins, and force sensors feeding a certified safety PLC for the final stop/limit function).
- The informational layer can command conservative behavior (slow down, reroute) proactively, but the certified layer provides the guaranteed protective response independent of the informational layer's correctness, so that a failure or error in the advisory fusion pipeline cannot compromise the certified safety function.
- [Unverified] The precise division of responsibility between advisory and certified layers, and which specific sensors are eligible for use in the certified safety function, depends on each device's certification status and the applicable regional standard; this should be verified against current certification documentation for the specific components used.

### Failure Modes in Fusion Systems

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Common-cause failure | Sensors share a vulnerability (e.g., all vision-based, all affected by same lighting change) | Select sensors with diverse physical principles |
| Calibration drift | Vibration, thermal cycling, accidental displacement | Scheduled recalibration checks, calibration-health monitoring |
| Time misalignment | Unsynchronized sensor clocks/latencies | Hardware triggering, timestamp interpolation |
| Fusion logic masking a fault | Averaging-based fusion dilutes a single sensor's correct "human detected" signal | Fail-safe OR logic for safety-critical triggers rather than averaging |
| Overconfidence in fused estimate | Fusion algorithm assumes independence between correlated sensor errors | Explicit correlation modeling, conservative uncertainty bounds |

### Related Topics

- LiDAR for Human Detection in Shared Workspaces as a primary fusion input
- Human Pose Estimation and Skeleton Tracking as a vision-based fusion input
- ISO 13849 Category 3/4 and Performance Level architectures for safety-rated redundancy
- ISO/TS 15066 Speed and Separation Monitoring and Power and Force Limiting as downstream consumers of fused perception
- Extrinsic multi-sensor calibration techniques and calibration-health monitoring
- Certified safety PLC architectures and voting logic (1oo2, 2oo3) implementation
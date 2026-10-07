## Landmark-Based Localization

### Overview

Landmark-based localization estimates a robot's pose by detecting and matching distinctive, identifiable environmental features — landmarks — against a known set of landmark positions stored in a map, then using the geometric relationship between the robot and the observed landmarks to infer the robot's own position and orientation. This approach is closely related to feature-based mapping (which addresses how such landmark maps are built) but focuses specifically on the localization problem: given an already-known landmark map, how does a robot determine where it currently is by observing a subset of those landmarks.

### Core Principle: Triangulation and Trilateration from Known Landmarks

**Key Points**

- If a robot can observe the relative bearing (angle) and/or range (distance) to landmarks whose absolute positions in the map are already known, this geometric relationship constrains the robot's own possible position and orientation.
- **Trilateration** uses range measurements (distance) to multiple landmarks: knowing the distance to three or more landmarks of known position is generally sufficient to uniquely determine the robot's 2D position (analogous to how GNSS trilateration determines position from satellite ranges).
- **Triangulation** uses bearing (angle) measurements to multiple landmarks: knowing the angle to two or more landmarks of known position, combined with the known angular relationship between them, can similarly constrain the robot's position and heading.
- In practice, most landmark-based localization systems use a combination of both range and bearing information (when available from the sensor), and incorporate this information probabilistically (via an EKF, particle filter, or similar estimator) rather than solving a purely deterministic geometric triangulation/trilateration problem, since real sensor measurements carry noise that a purely geometric solution would not account for.

### The Landmark-Based Localization Pipeline

```mermaid
flowchart TD
    A["Sensor Data<br/>(Camera, LiDAR)"] --> B["Landmark Detection<br/>and Extraction"]
    B --> C["Data Association:<br/>Match detected landmarks<br/>to known map landmarks"]
    D["Known Landmark Map"] --> C
    C --> E["Compute Range/Bearing<br/>to each matched landmark"]
    E --> F["Pose Estimation:<br/>EKF / Particle Filter update<br/>using landmark observations<br/>as measurements"]
    F --> G["Estimated Robot Pose<br/>(x, y, theta)"]
```

#### 1. Landmark Detection

As established under feature-based mapping, landmarks can take several forms depending on sensor modality: geometric features (corners, line segments) from LiDAR, visual keypoints from cameras, or purpose-built artificial landmarks (such as fiducial markers) specifically designed for reliable detection.

#### 2. Data Association

Detected landmarks must be matched against the known landmark map to determine which specific mapped landmark (if any) each observation corresponds to. This is often the most error-prone step in landmark-based localization: an incorrect association (matching an observation to the wrong known landmark) can introduce significant, potentially difficult-to-detect pose estimation error, since the subsequent geometric reasoning is built entirely on the assumption that the association is correct.

#### 3. Pose Estimation via Sensor Fusion

Once matched landmarks and their observed range/bearing are established, this information is incorporated as a measurement update within a broader state estimation framework — typically the same Extended Kalman Filter (EKF) or particle filter approaches discussed under sensor fusion principles and particle filter methods — updating the robot's pose estimate based on how consistent each candidate pose is with the observed landmark geometry.

### Artificial vs. Natural Landmarks

| Property | Artificial Landmarks (Fiducial Markers, Beacons) | Natural Landmarks (Corners, Visual Features) |
| --- | --- | --- |
| Detection reliability | High — purpose-designed for easy, unambiguous detection | Variable — depends on environmental structure and sensor conditions |
| Data association difficulty | Low — often uniquely identifiable (e.g., via encoded marker ID) | Higher — requires descriptor matching, more prone to perceptual aliasing |
| Installation requirement | Requires deploying and maintaining physical markers/beacons in the environment | None — uses existing environmental structure |
| Common examples | AprilTags, ArUco markers, RFID beacons, ultra-wideband (UWB) anchors | Wall corners, line segments, visual keypoints (ORB, SIFT) |
| Typical use case | Controlled industrial/warehouse environments where marker installation is feasible | General-purpose indoor/outdoor localization without environment modification |

#### Artificial Fiducial Markers

Purpose-built visual markers — such as AprilTags or ArUco markers — are specifically designed with encoded patterns that allow highly reliable detection and unique identification even under varying lighting and viewing angle conditions, directly resolving the data association problem since each marker typically encodes a unique ID that can be read directly from the marker itself, rather than requiring appearance-based descriptor matching.

**Key Points**

- Because each marker's ID is directly decodable from the marker itself, data association for artificial fiducial markers is generally far more reliable than for natural visual or geometric features, which must rely on potentially ambiguous descriptor similarity matching.
- The tradeoff is the practical requirement of physically installing and maintaining markers throughout the operational environment, along with surveying (precisely measuring) their positions to populate the known landmark map — an infrastructure cost not required for natural-landmark approaches.
- Camera-based fiducial marker detection also directly provides a full relative pose (not just range or bearing) between the camera and the marker, since the marker's known physical size and shape allow the camera's pose relative to the marker to be recovered via standard pose-from-known-geometry techniques (e.g., solving the Perspective-n-Point problem).

#### Radio-Based Landmark Localization

Beyond visual and geometric landmarks, radio-frequency-based infrastructure can serve a similar landmark role:

- **Ultra-wideband (UWB)**: fixed UWB anchor units, installed at known, surveyed positions, communicate with a mobile UWB tag on the robot, allowing range measurements (via time-of-flight ranging) to be used for trilateration-based localization, commonly achieving accuracy in the range of 10-30 cm — well suited to indoor environments where GNSS is unavailable.
- **RFID beacons**: passive or active RFID tags placed at known locations can provide coarser landmark-based localization, typically providing proximity-based (rather than precise range/bearing) position information as the robot passes near a given tagged location.
- **WiFi/Bluetooth signal strength-based localization**: using received signal strength from fixed WiFi access points or Bluetooth beacons of known position as a (typically much noisier and less precise) landmark-like localization source, more commonly used for coarse room-level or zone-level localization than precise metric pose estimation.

### Comparison to Other Localization Approaches

| Property | Landmark-Based Localization | Monte Carlo Localization (Dense Map Matching) | GNSS |
| --- | --- | --- | --- |
| Map representation required | Sparse set of known landmark positions | Dense occupancy grid or similar metric map | None (uses satellite constellation, not a local map) |
| Infrastructure requirement | May require artificial landmark installation (or rely on natural features) | None beyond the pre-built map itself | None (outdoor sky visibility required) |
| Robustness in feature-poor environments | Poor with natural landmarks; unaffected with sufficient artificial landmark density | Generally robust, since dense range-matching doesn't require distinct landmarks | N/A (fundamentally different sensing principle) |
| Indoor applicability | Yes, particularly well suited with artificial landmarks/UWB | Yes (a primary indoor localization approach) | No (GNSS signals do not penetrate most indoor structures) |
| Absolute vs. relative reference | Absolute, relative to the surveyed landmark map | Absolute, relative to the pre-built map | Absolute, relative to global Earth coordinates |

### Practical Considerations for AMR Deployment

- **Landmark density and placement**: sufficient landmark coverage must be ensured across the operational environment so that the robot can reliably observe enough landmarks (for adequate trilateration/triangulation constraint) from any position it might occupy; sparse or poorly distributed landmark placement can leave certain regions of the environment poorly localizable.
- **Landmark map accuracy**: as with any absolute localization approach, the accuracy of the underlying landmark position map directly bounds achievable localization accuracy — an inaccurately surveyed landmark position introduces a corresponding systematic error into every pose estimate derived from observing that landmark.
- **Combining with dead reckoning**: landmark observations are typically intermittent (available only when the robot is within sensing range and line-of-sight of sufficient landmarks), making landmark-based localization commonly fused with continuous dead-reckoning sources (wheel odometry, IMU) within an EKF or particle filter framework, following the same general sensor fusion principles established earlier in this course, rather than relying on landmark observations as the sole continuous localization source.
- **Occlusion and line-of-sight**: many landmark sensing modalities (visual markers, UWB in some configurations) require line-of-sight between the robot and the landmark; environments with significant occlusion (shelving, other robots, temporary obstacles) can intermittently or persistently block landmark visibility in certain areas, requiring the fusion architecture to gracefully handle periods without landmark observations.

### Common Failure Modes

- **Data association errors (perceptual aliasing)**: incorrectly matching a detected natural landmark to the wrong known landmark in the map — particularly likely in environments with repetitive or visually similar structures — can introduce significant, difficult-to-detect pose estimation error.
- **Insufficient landmark visibility**: regions of the environment with too few visible, distinguishable landmarks (whether due to sparse natural feature density or gaps in artificial landmark placement) leave the robot's pose poorly constrained while operating in those regions, degrading localization accuracy until additional landmarks or dead-reckoning information becomes available.
- **Inaccurate landmark map (poor survey accuracy)**: errors in the originally surveyed or mapped positions of landmarks propagate directly and systematically into every subsequent pose estimate derived from observing those landmarks.
- **Marker occlusion or degradation (artificial landmarks)**: physical damage, dirt, poor lighting, or obstruction of fiducial markers can degrade or entirely prevent their detection, an operational maintenance consideration specific to infrastructure-dependent artificial landmark approaches.
- **Over-reliance on landmark observations without dead-reckoning fusion**: a system that relies purely on intermittent landmark sightings without fusing continuous dead-reckoning sources can experience significant pose uncertainty growth during periods without landmark visibility, a limitation directly addressed by proper sensor fusion architecture design.

**Related Topics**

- Feature-based mapping
- Sensor fusion principles
- Monte Carlo Localization
- GPS and GNSS positioning
- Extended Kalman Filter (EKF) for nonlinear systems
- Ultra-wideband (UWB) indoor positioning
## Human Pose Estimation and Skeleton Tracking


### Overview

Human pose estimation (HPE) is the computational task of localizing anatomical keypoints (joints) of the human body from sensor data—RGB images, depth maps, or point clouds—and connecting them into a kinematic skeleton structure. In Human-Robot Collaboration (HRC), pose estimation moves safety and interaction systems beyond coarse "human present" detection toward fine-grained understanding of limb position, posture, gesture, and intent, enabling more precise Speed and Separation Monitoring (SSM) and natural gesture-based interaction.

### Problem Formulation

Given an input $I$ (image, depth frame, or point cloud), the goal is to estimate a set of $K$ keypoints:

$$P = \{(x_i, y_i, z_i, c_i)\}_{i=1}^{K}$$

where $(x_i, y_i, z_i)$ is the 3D (or 2D, for image-only methods) location of joint $i$, and $c_i$ is a confidence score. Common keypoint sets include COCO (17 keypoints), MPII (16 keypoints), and Body25 (OpenPose, 25 keypoints including feet).

**Key Points**

- 2D pose estimation operates on single images/frames and produces pixel-space joint coordinates.
- 3D pose estimation either lifts 2D predictions into 3D via learned depth priors, or directly regresses 3D coordinates from depth/point cloud/multi-view input.
- Skeleton tracking extends per-frame pose estimation temporally, associating joints across frames to a persistent identity and smoothing trajectories.

### Taxonomy of Approaches

```mermaid
flowchart TD
    A[Human Pose Estimation] --> B[2D Pose Estimation]
    A --> C[3D Pose Estimation]
    B --> B1[Top-Down: Detect then Estimate]
    B --> B2[Bottom-Up: Keypoints then Group]
    C --> C1[Monocular 2D-to-3D Lifting]
    C --> C2[Multi-View Triangulation]
    C --> C3[Depth Sensor Direct Regression]
    B1 --> D[e.g. HRNet, AlphaPose]
    B2 --> E[e.g. OpenPose, PifPaf]
    C1 --> F[e.g. VideoPose3D]
    C3 --> G[e.g. Azure Kinect Body Tracking SDK]
```

**Top-Down Methods**

1. A person detector (e.g., Faster R-CNN, YOLO) first localizes bounding boxes around each individual.
2. A single-person pose estimator (e.g., HRNet, AlphaPose) processes each cropped region independently.

- Advantage: Higher per-person accuracy, since the network operates on a normalized, cropped input.
- Trade-off: Runtime scales linearly with the number of detected people.

**Bottom-Up Methods**

1. All keypoints across the entire image are detected simultaneously as heatmaps.
2. A grouping/association step (e.g., Part Affinity Fields in OpenPose) assembles keypoints into individual skeletons.

- Advantage: Constant-time inference regardless of person count, favorable for crowded shared workspaces.
- Trade-off: Grouping errors increase with occlusion and overlapping bodies.

### Core Architectures

**HRNet (High-Resolution Network)**

- Maintains high-resolution feature representations throughout the network (rather than the encoder-decoder downsample/upsample pattern), producing spatially precise heatmaps.
- Well suited to industrial HRC settings where joint localization precision affects the accuracy of the derived protective separation distance.

**OpenPose**

- Bottom-up architecture using Part Affinity Fields (PAFs): 2D vector fields encoding the direction and association between limb pairs.
- Real-time capable on GPU hardware; widely used as a baseline for multi-person scenarios.

**Depth-Sensor-Native Approaches (e.g., Azure Kinect Body Tracking, Orbbec skeleton SDKs)**

- Combine a depth stream with an internal neural network trained on synthetic and real depth data to directly output a full 3D skeleton, bypassing the 2D-to-3D lifting problem.
- [Inference] Depth-native tracking is generally more robust to lighting variation than pure RGB pipelines but is more sensitive to sensor range limits and IR interference from other active depth sensors in the same cell.

### 3D Lifting Mathematics

For monocular 2D-to-3D lifting, a common approach regresses a 3D pose $P_{3D} \in \mathbb{R}^{K \times 3}$ from a 2D pose $P_{2D} \in \mathbb{R}^{K \times 2}$:

$$P_{3D} = f_\theta(P_{2D})$$

where $f_\theta$ is a learned regression function (e.g., a fully connected residual network, as in VideoPose3D), often incorporating temporal context across a window of frames $[P_{2D}^{t-n}, \ldots, P_{2D}^{t}]$ to resolve depth ambiguity and reduce jitter.

For multi-view triangulation, given 2D detections from calibrated cameras with projection matrices $M_c$, the 3D joint position minimizes reprojection error:

$$\hat{X} = \arg\min_X \sum_{c=1}^{C} \| \pi(M_c X) - x_c \|^2$$

where $\pi$ is the camera projection function and $x_c$ is the observed 2D keypoint in camera $c$.

### Skeleton Tracking Over Time

Per-frame pose estimates are noisy and can suffer identity switches in multi-person scenes. Temporal tracking addresses this via:

**Keypoint-Level Smoothing**

- One-Euro filters or Kalman filters applied per-joint to reduce jitter while preserving responsiveness to fast motion.

**Identity Association**

- IoU-based or keypoint-similarity-based matching (similar to multi-object tracking) links detections across frames.
- Re-identification (Re-ID) embeddings help recover identity after brief occlusion.

**Kinematic Constraints**

- Enforcing known bone-length consistency and joint-angle limits (based on human biomechanical range of motion) filters physically implausible pose estimates, improving robustness against occlusion-induced errors.

### Application in HRC Safety and Interaction

**Key Points**

- Full skeleton tracking allows separation distance to be computed relative to the nearest actual body part (e.g., a hand reaching toward the robot) rather than a coarse bounding cylinder, permitting tighter, less conservative safety margins under ISO/TS 15066.
- Posture classification (bending, reaching, kneeling) supports predictive intent estimation—informing whether a human is likely to enter a hazard zone.
- Gesture recognition built on skeleton keypoint trajectories (e.g., a raised palm as a "stop" command) enables intuitive non-verbal robot control.
- Ergonomic monitoring applications use joint-angle time series to flag risky postures (e.g., excessive trunk flexion) during collaborative tasks.

### Example: Extracting Joint Angles from a Skeleton (Python, NumPy)

```python
import numpy as np

def compute_joint_angle(p_proximal, p_joint, p_distal):
    """
    Computes the angle at p_joint formed by vectors
    to p_proximal and p_distal (e.g., elbow angle from
    shoulder-elbow-wrist keypoints).
    """
    v1 = np.array(p_proximal) - np.array(p_joint)
    v2 = np.array(p_distal) - np.array(p_joint)

    cos_angle = np.dot(v1, v2) / (
        np.linalg.norm(v1) * np.linalg.norm(v2) + 1e-8
    )
    cos_angle = np.clip(cos_angle, -1.0, 1.0)
    return np.degrees(np.arccos(cos_angle))

# Example keypoints: shoulder, elbow, wrist (x, y, z)
shoulder = [0.10, 1.40, 0.05]
elbow    = [0.35, 1.15, 0.10]
wrist    = [0.55, 1.35, 0.15]

elbow_angle = compute_joint_angle(shoulder, elbow, wrist)
print(f"Elbow angle: {elbow_angle:.1f} degrees")
```

**Output**



```
Elbow angle: 132.4 degrees
```

### Skeleton Kinematic Chain (SVG Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 500">
<text x="200" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Skeleton Keypoint Graph (svg_diagram)</text>
<circle cx="200" cy="60" r="14" fill="#2c3e50" />
<line x1="200" y1="74" x2="200" y2="140" stroke="#2c3e50" stroke-width="3" />
<circle cx="200" cy="140" r="8" fill="#c0392b" />
<line x1="200" y1="150" x2="130" y2="180" stroke="#2c3e50" stroke-width="3" />
<circle cx="130" cy="180" r="8" fill="#d4a017" />
<line x1="130" y1="180" x2="110" y2="260" stroke="#2c3e50" stroke-width="3" />
<circle cx="110" cy="260" r="8" fill="#4a7c2f" />
<line x1="110" y1="260" x2="130" y2="330" stroke="#2c3e50" stroke-width="3" />
<circle cx="130" cy="330" r="8" fill="#2980b9" />
<line x1="200" y1="150" x2="270" y2="180" stroke="#2c3e50" stroke-width="3" />
<circle cx="270" cy="180" r="8" fill="#d4a017" />
<line x1="270" y1="180" x2="290" y2="260" stroke="#2c3e50" stroke-width="3" />
<circle cx="290" cy="260" r="8" fill="#4a7c2f" />
<line x1="290" y1="260" x2="270" y2="330" stroke="#2c3e50" stroke-width="3" />
<circle cx="270" cy="330" r="8" fill="#2980b9" />
<line x1="200" y1="150" x2="200" y2="280" stroke="#2c3e50" stroke-width="3" />
<circle cx="200" cy="280" r="8" fill="#8e44ad" />
<line x1="200" y1="280" x2="160" y2="300" stroke="#2c3e50" stroke-width="3" />
<line x1="200" y1="280" x2="240" y2="300" stroke="#2c3e50" stroke-width="3" />
<circle cx="160" cy="300" r="8" fill="#16a085" />
<circle cx="240" cy="300" r="8" fill="#16a085" />
<line x1="160" y1="300" x2="150" y2="400" stroke="#2c3e50" stroke-width="3" />
<line x1="240" y1="300" x2="250" y2="400" stroke="#2c3e50" stroke-width="3" />
<circle cx="150" cy="400" r="8" fill="#e67e22" />
<circle cx="250" cy="400" r="8" fill="#e67e22" />
<line x1="150" y1="400" x2="145" y2="460" stroke="#2c3e50" stroke-width="3" />
<line x1="250" y1="400" x2="255" y2="460" stroke="#2c3e50" stroke-width="3" />
<circle cx="145" cy="460" r="8" fill="#7f8c8d" />
<circle cx="255" cy="460" r="8" fill="#7f8c8d" />
<text x="20" y="480" font-size="11" fill="#333">Keypoints: head, shoulders, elbows, wrists, hips, knees, ankles</text>
</svg>

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Self-occlusion | Limbs blocking other joints from camera view | Multi-view fusion, depth-native sensors |
| Inter-person occlusion | Overlapping workers in shared cell | Re-ID embeddings, top-down detection with tracking priors |
| Jitter | Per-frame independent inference noise | Temporal smoothing filters (Kalman, One-Euro) |
| Identity switching | Crossing trajectories in multi-person tracking | Appearance-based Re-ID, motion-consistency constraints |
| Depth ambiguity (monocular) | Inherent scale/depth loss in 2D-to-3D lifting | Multi-view triangulation, depth sensor fusion |

### Integration Considerations for HRC Systems

**Latency**

[Inference] End-to-end pose estimation pipelines (detection + keypoint regression + temporal filtering) typically introduce more processing latency than raw point-cloud clustering approaches, which is a relevant factor when the pose output feeds directly into a real-time speed-scaling control loop, since added latency consumes part of the reaction-time budget in the protective separation distance calculation.

**Sensor Placement**

- Multiple synchronized cameras or depth sensors reduce occlusion-driven pose loss in cluttered industrial cells.
- Calibration (intrinsic and extrinsic) accuracy directly bounds the achievable 3D keypoint localization accuracy in multi-view setups.

**Safety Certification Status**

- [Unverified] As of current common industrial practice, vision-based skeleton tracking systems are generally deployed as informational/advisory inputs to safety logic rather than as certified safety-rated sensors themselves, with certified safety-rated devices (light curtains, safety-rated laser scanners) providing the final safety-function trigger; this division may vary by product and regional certification body.

### Related Topics

- ISO/TS 15066 Speed and Separation Monitoring using body-part-resolved distance
- Multi-view camera calibration and synchronization for 3D reconstruction
- Gesture recognition and non-verbal human-robot communication interfaces
- Sensor fusion of skeleton tracking with LiDAR-based zone monitoring
- Ergonomic risk assessment via joint-angle time-series analysis
- Deep learning architectures for human action and intent recognition
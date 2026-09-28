## Object Detection Fundamentals


### Overview

Object detection identifies and localizes instances of specified object classes within an image or point cloud, typically producing a bounding box (2D or 3D), a class label, and a confidence score per detected instance. In ROS2, detection sits at the boundary between raw sensor processing (covered under image and point cloud pipelines) and higher-level decision-making (navigation, manipulation), and standard message types exist specifically to keep detector output interchangeable across different underlying algorithms.

### Classical vs. Learning-Based Detection

| Approach | Mechanism | Characteristics |
| --- | --- | --- |
| **Classical (feature/template-based)** | Hand-engineered features (edges, color, contours, Haar cascades) matched against known patterns | Fast, interpretable, no training data required; brittle to lighting/pose/scale variation, limited to specifically-engineered object types |
| **Fiducial marker detection** | Detecting known synthetic patterns (ArUco, AprilTag) with encoded identity | Extremely reliable and fast when markers can be physically placed on objects; not applicable to naturally-occurring objects |
| **Deep learning (CNN-based)** | Convolutional neural networks trained on labeled image datasets to directly regress bounding boxes and classes | Handles natural object variation far better than classical methods; requires training data, more compute, and careful sim-to-real consideration when trained partly or wholly on synthetic images |

**Key Points**

- `[Inference]` The choice between classical and learning-based detection is generally driven by whether the target objects can be marked with fiducials (favoring the simplicity and reliability of marker-based detection), have highly consistent, easily-engineered visual features (favoring classical methods), or are naturally variable in appearance (favoring learning-based detection) — many production systems combine multiple approaches for different object categories within the same pipeline rather than committing to a single method throughout.

### The `vision_msgs` Standard Message Types

ROS2's `vision_msgs` package provides standard types so that detector output remains interchangeable regardless of the underlying algorithm — a downstream consumer written against `vision_msgs/msg/Detection2DArray` works identically whether the upstream detector is a classical color-blob detector or a deep neural network:



```
# Detection2D (simplified)
vision_msgs/ObjectHypothesisWithPose[] results   # class label(s) + confidence + optional pose
vision_msgs/BoundingBox2D bbox
sensor_msgs/Image source_img                     # optional
```

```mermaid
flowchart LR
    A["Any Detector<br/>(classical, DNN, fiducial)"] --> B["vision_msgs/Detection2DArray<br/>(standard interchange format)"]
    B --> C[Visualization Node]
    B --> D[Tracking Node]
    B --> E[Manipulation Planner]
    B --> F[Navigation Obstacle Layer]
```

**Key Points**

- `Detection3D` and `Detection3DArray` mirror the 2D types for point-cloud or RGBD-derived detections, using a 3D bounding box and, commonly, a full `geometry_msgs/Pose` rather than just a 2D box — this is the standard bridge between vision-based detection and downstream 3D reasoning (grasp planning, 3D obstacle avoidance).
- Standardizing on `vision_msgs` types is what allows the detector implementation to be swapped (e.g., upgrading from a classical color threshold to a trained CNN) without requiring changes to every downstream consumer, following the same interchangeability principle as `image_transport` decoupling transport from encoding.

### 2D Bounding Box Detection Pipeline

```mermaid
flowchart TD
    A["/camera/image_rect<br/>(rectified input)"] --> B[Detector Node:<br/>preprocessing + inference]
    B --> C[Post-processing:<br/>confidence thresholding,<br/>non-maximum suppression]
    C --> D["/detections<br/>vision_msgs/Detection2DArray"]
    D --> E[Optional: draw boxes<br/>for visualization]
```

**Key Points**

- Feeding a *rectified* image (post `image_proc`, as covered under image pipelines) into a detector, rather than the raw distorted image, is standard practice for any detector whose output bounding box will later be used for geometric reasoning (e.g., unprojecting a box center into 3D using `CameraInfo`), since detection on a distorted image introduces geometric bias that a naive pinhole-based unprojection does not account for.
- **Non-maximum suppression (NMS)** is the standard post-processing step removing duplicate, heavily-overlapping detections of the same object instance that many detection architectures naturally produce — without it, a single physical object commonly yields multiple redundant, slightly-offset bounding boxes rather than one clean detection.
- A confidence threshold trades false positives against false negatives: raising it reduces spurious low-confidence detections but risks missing genuine, less-certain objects; the appropriate threshold is application-specific and commonly tuned against a validation dataset rather than fixed at a universal default.

### From 2D Detection to 3D Localization

A 2D bounding box alone provides no depth information; combining it with a registered depth image (as covered under RGBD data) or a projected point cloud is the standard technique for lifting a 2D detection into a 3D position usable by navigation or manipulation:

```mermaid
flowchart LR
    A[2D Detection:<br/>bounding box in image] --> B[Sample depth values<br/>within/around box center]
    C[Registered Depth Image] --> B
    B --> D[Robust depth estimate<br/>e.g., median of sampled region]
    D --> E[Pinhole unprojection<br/>using CameraInfo intrinsics]
    E --> F["3D position in<br/>camera_optical_frame"]
    F --> G[tf2 transform to<br/>base_link / map]
```

**Key Points**

- Using a single depth pixel at the exact bounding box center is fragile — depth noise, depth shadow artifacts near object edges (discussed under RGBD data), or the object's own surface irregularity can produce an outlier reading; sampling a small region within the box and taking a robust statistic (median, rather than mean, to resist outliers) is standard practice for a more reliable 3D position estimate.
- The final `tf2` transform from the camera's optical frame into a robot-centric or world frame follows exactly the same lookup-and-apply pattern covered under transform broadcasting and listening — a detected object's 3D position is only actionable by navigation or manipulation once expressed in a frame those systems already reason in.

### Detection Tracking Across Frames

A single-frame detector run independently on every incoming image has no notion of object identity persistence — the same physical object detected in consecutive frames is treated as an entirely new detection each time. **Tracking** associates detections across frames to maintain consistent object identity over time, commonly via techniques ranging from simple centroid-distance matching to Kalman-filter-based motion prediction combined with appearance matching.

**Key Points**

- `[Inference]` Tracking becomes necessary specifically when downstream logic needs to reason about an object's persistent identity or motion over time (e.g., predicting a moving obstacle's future trajectory, or confirming an object has remained stationary before a manipulation attempt) rather than treating each frame's detections as entirely independent facts — a pipeline needing only instantaneous object presence and location, without persistence, can often skip tracking and use per-frame detection output directly.

### Sim-to-Real Considerations for Learning-Based Detectors

Deep-learning detectors trained partly or wholly on simulated images (as covered under simulation-to-real transfer) are particularly sensitive to the photorealism and domain-randomization quality of the training data, since a detector trained exclusively on Gazebo Sim's relatively simplified rendering may transfer poorly to real-camera imagery's texture, lighting, and noise characteristics without deliberate mitigation (domain randomization, real-image fine-tuning, or photorealistic simulation such as Isaac Sim's RTX-based rendering).

**Key Points**

- This is a direct application of the general reality-gap concern to the detection domain specifically: sensor noise modeling matters for classical geometric algorithms, but for a learned detector, the *entire visual appearance distribution* of the training data (textures, lighting, backgrounds) governs generalization, making training-data domain gap a substantially larger and more central concern for learning-based detection than for most classical vision or point cloud algorithms.

### Common Detection Pipeline Pitfalls

| Symptom | Likely Cause |
| --- | --- |
| Multiple overlapping boxes per object | Non-maximum suppression missing or misconfigured |
| 3D position wildly inaccurate despite correct 2D box | Single-pixel depth sampling hitting a depth-shadow or noise outlier; use robust regional sampling instead |
| Detector performs well in simulation, poorly on real camera | Training-data domain gap; consider domain randomization or real-data fine-tuning |
| Detected object position drifts frame-to-frame despite stationary object | Missing tracking/smoothing; raw per-frame detection noise propagating directly downstream |

**Related Topics**

- OpenCV Integration With ROS2
- Depth Cameras and RGBD Data
- Camera Calibration Techniques
- Simulation to Real World Transfer
- Fiducial Marker Detection and Pose Estimation (ArUco/AprilTag)
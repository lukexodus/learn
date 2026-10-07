## Object Detection for Robotics


### Overview

**Object detection** is the task of localizing and classifying objects in sensor data. For image-based detection, the output is a set of tuples $(b, c, s)$: a bounding region $b$ (typically an axis-aligned box), a class label $c$, and a confidence score $s \in [0,1]$. In 3D detection, $b$ becomes an oriented 3D box $(x, y, z, l, w, h, \theta)$.

For Autonomous Mobile Robots (AMRs), detection supplies the semantic layer above geometric perception. A LiDAR-based costmap knows something occupies a cell, while a detector can say it is a person, a forklift, a pallet, or a closed door. That distinction drives behavior: yield to people, keep wider clearance from forklifts, approach pallets for pickup, and treat glass or reflective surfaces correctly.

Model architectures, accuracy figures, and runtime performance vary by framework version, hardware, and dataset, so all numbers here are illustrative and must be measured on the target system.

### Detection Tasks Relevant to AMRs

| Task | Output | Typical AMR use |
| --- | --- | --- |
| **2D object detection** | Boxes, classes, scores | People, forklifts, pallets, signs, docking markers |
| **Instance segmentation** | Per-object pixel masks | Precise free-space and obstacle boundaries |
| **Semantic segmentation** | Per-pixel class labels | Floor versus non-floor, drivable area |
| **3D object detection** | Oriented 3D boxes | Pallet pose, vehicle and pedestrian localization from LiDAR or depth |
| **Keypoint / pose estimation** | Landmarks per object | Human pose for intent, pallet corner estimation |
| **Object tracking** | Persistent track IDs and velocities | Predicting motion of people and vehicles |
| **Open-vocabulary detection** | Boxes for arbitrary text-prompted classes | Flexible target specification without retraining |
| **Fiducial detection** | Marker ID and 6-DoF pose | Docking stations, localization landmarks (for example, AprilTag) |

### Perception Pipeline in an AMR

```mermaid
flowchart LR
    CAM["Camera / depth / LiDAR"] --> PRE["Preprocessing: rectify, resize, normalize"]
    PRE --> DET["Detector inference"]
    DET --> POST["Post-processing: NMS, thresholding"]
    POST --> PROJ["Projection to 3D using depth or LiDAR"]
    PROJ --> TRK["Tracking and motion estimation"]
    TRK --> FUSE["Fusion with costmap and semantic layers"]
    FUSE --> NAV["Navigation and behavior logic"]
    TS["Timestamps and TF transforms"] --> PROJ
    TS --> FUSE
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="13">
<text x="20" y="28" font-size="15" font-weight="bold">Detection Output Anatomy (svg_diagram)</text>
<rect x="60" y="60" width="300" height="170" fill="#f7f7f7" stroke="#999" />
<text x="70" y="78" font-size="11" fill="#666">image frame</text>
<rect x="140" y="100" width="130" height="110" fill="none" stroke="#d33" stroke-width="2" />
<circle cx="205" cy="155" r="4" fill="#d33" />
<rect x="140" y="82" width="130" height="18" fill="#d33" />
<text x="205" y="95" text-anchor="middle" fill="#fff" font-size="11">person 0.92</text>
<line x1="270" y1="155" x2="420" y2="120" stroke="#333" marker-end="url(#od_arrow)" />
<text x="430" y="100" font-size="12">Box: (x_min, y_min, x_max, y_max)</text>
<text x="430" y="120" font-size="12">Class: person</text>
<text x="430" y="140" font-size="12">Score: 0.92</text>
<text x="430" y="160" font-size="12">Center pixel: (u, v)</text>
<text x="430" y="180" font-size="12">Depth at center: z meters</text>
<text x="430" y="200" font-size="12">Camera-frame 3D point: (X, Y, Z)</text>
</svg>

### Detector Architecture Families

| Family | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Two-stage (R-CNN, Faster R-CNN, Mask R-CNN)** | Region proposals, then classification and box refinement | High accuracy, good for segmentation | Slower, more complex |
| **One-stage anchor-based (SSD, RetinaNet, YOLO v2 to v5 style)** | Dense predictions from anchor boxes in a single pass | Fast, embedded friendly | Anchor tuning, class imbalance |
| **Anchor-free (FCOS, CenterNet, recent YOLO variants)** | Predict centers or per-pixel distances directly | Simpler design, fewer hyperparameters | Ambiguity with overlapping objects |
| **Transformer-based (DETR, RT-DETR, Deformable DETR)** | Set prediction with attention, no NMS in original formulation | End-to-end, strong accuracy | Training cost, latency varies by variant |
| **Open-vocabulary (Grounding DINO, OWL-ViT, YOLO-World style)** | Align image features with text embeddings | Detect novel classes from prompts | Heavier, less precise on specialized classes |
| **Lightweight mobile (MobileNet-SSD, EfficientDet-Lite, NanoDet)** | Efficient backbones | Runs on CPU or small accelerators | Lower accuracy |

**Typical structure of a modern detector**

- **Backbone:** extracts features (ResNet, CSPDarknet, EfficientNet, MobileNet, ViT-based).
- **Neck:** fuses multi-scale features (FPN, PAN, BiFPN).
- **Head:** predicts class scores and box coordinates.

Choose per deployment constraint: accelerator type, latency budget, power, and required accuracy. Model family rankings change rapidly, so verify against current benchmarks [Unverified for your hardware].

### Core Mathematics

**Intersection over Union (IoU)** between predicted box $B_p$ and ground-truth box $B_g$:

$$\text{IoU} = \frac{|B_p \cap B_g|}{|B_p \cup B_g|}$$

**Box parameterization (anchor-based).** For anchor $(x_a, y_a, w_a, h_a)$ and predicted offsets $(t_x, t_y, t_w, t_h)$:

$$x = x_a + t_x w_a,\quad y = y_a + t_y h_a,\quad w = w_a e^{t_w},\quad h = h_a e^{t_h}$$

**Training loss** is typically a weighted sum:

$$\mathcal{L} = \lambda_{cls}\mathcal{L}_{cls} + \lambda_{box}\mathcal{L}_{box} + \lambda_{obj}\mathcal{L}_{obj}$$

where $\mathcal{L}_{cls}$ is a classification loss (cross-entropy or focal loss), $\mathcal{L}_{box}$ is a box regression loss (smooth L1, GIoU, CIoU), and $\mathcal{L}_{obj}$ is an objectness loss (in models that use one).

**Focal loss** down-weights easy examples to address foreground-background imbalance:

$$\text{FL}(p_t) = -\alpha_t (1 - p_t)^{\gamma} \log(p_t)$$

**Generalized IoU loss:**

$$\mathcal{L}_{GIoU} = 1 - \text{IoU} + \frac{|C \setminus (B_p \cup B_g)|}{|C|}$$

where $C$ is the smallest box enclosing both boxes.

### Post-Processing: Non-Maximum Suppression

Dense detectors output many overlapping boxes per object. **Non-Maximum Suppression (NMS)** keeps the highest-scoring box and removes others whose IoU with it exceeds a threshold.

**Example**

```python
import numpy as np

def iou(box, boxes):
    x1 = np.maximum(box[0], boxes[:, 0])
    y1 = np.maximum(box[1], boxes[:, 1])
    x2 = np.minimum(box[2], boxes[:, 2])
    y2 = np.minimum(box[3], boxes[:, 3])
    inter = np.clip(x2 - x1, 0, None) * np.clip(y2 - y1, 0, None)
    area_a = (box[2] - box[0]) * (box[3] - box[1])
    area_b = (boxes[:, 2] - boxes[:, 0]) * (boxes[:, 3] - boxes[:, 1])
    return inter / (area_a + area_b - inter + 1e-9)

def nms(boxes, scores, iou_thr=0.5, score_thr=0.25):
    keep = []
    idx = np.where(scores >= score_thr)[0]
    idx = idx[np.argsort(-scores[idx])]
    while idx.size > 0:
        i = idx[0]
        keep.append(i)
        if idx.size == 1:
            break
        overlaps = iou(boxes[i], boxes[idx[1:]])
        idx = idx[1:][overlaps < iou_thr]
    return keep
```

Class-wise NMS runs suppression per class. Crowded scenes (people in a group) may need a higher IoU threshold or Soft-NMS, which decays scores instead of deleting boxes. Transformer detectors with set-based matching may not need NMS.

### Evaluation Metrics

| Metric | Definition |
| --- | --- |
| **Precision** | $P = \frac{TP}{TP + FP}$ |
| **Recall** | $R = \frac{TP}{TP + FN}$ |
| **Average Precision (AP)** | Area under the precision-recall curve for one class |
| **mAP@0.5** | Mean AP over classes with IoU threshold 0.5 |
| **mAP@[0.5:0.95]** | Mean AP averaged over IoU thresholds 0.5 to 0.95 in steps of 0.05 (COCO-style) |
| **F1** | $F_1 = \frac{2PR}{P + R}$ |
| **Latency / FPS** | Inference time per frame and throughput on target hardware |
| **Miss rate at false positives per image** | Common in pedestrian detection |

A detection is a true positive if its class matches and its IoU with an unmatched ground-truth box exceeds the threshold.

**Robotics-specific metrics.** Benchmark mAP does not capture what matters to navigation. Also evaluate:

- **Recall of safety-relevant classes at range** (for example, people out to the stopping-distance boundary).
- **False-positive rate per hour of operation**, since phantom obstacles cause stops and throughput loss.
- **End-to-end latency** from exposure to detection message.
- **Temporal consistency** (flicker rate of detections across frames).
- **Localization error in 3D** after projection, not only 2D box IoU.
- **Performance by condition:** lighting, glare, motion blur, occlusion, distance, and camera height.

### Datasets and Annotation

**Data strategy is usually more decisive than architecture choice.**

- **Public datasets** (COCO, Open Images, Objects365, LVIS, and others) provide pretraining and general classes. Domain-specific classes (pallets, cages, AMR-specific signage) usually require custom data.
- **Collect on the deployment platform:** same camera model, mounting height, lens, and lighting, since viewpoint and sensor characteristics strongly affect performance.
- **Cover the long tail:** occlusions, partial views, unusual pallet loads, reflective wrap, people in high-visibility clothing, sitting or crouching people, mirrored surfaces, and night or dim conditions.
- **Hard-negative mining:** include background scenes that resemble targets (posters of people, printed pallets, reflections).
- **Annotation quality:** written labeling guidelines, consistent handling of truncation and occlusion, review sampling, and inter-annotator agreement checks.
- **Splits by scene or site, not by frame,** to avoid leakage from near-duplicate consecutive frames.
- **Privacy and regulation:** images of people may fall under data protection rules that vary by jurisdiction, so consult legal guidance on capture, storage, retention, and anonymization (for example, face blurring) [Unverified: applicable rules depend on location and use].

**Labeling formats**

| Format | Structure |
| --- | --- |
| COCO JSON | Single JSON with images, annotations, categories, boxes as `[x, y, w, h]` |
| YOLO TXT | One file per image, lines of `class cx cy w h` normalized to 0 to 1 |
| Pascal VOC XML | One XML per image with absolute pixel `xmin, ymin, xmax, ymax` |

Confusing box conventions (corner versus center, normalized versus pixel) is a frequent source of silent training bugs.

### Training and Fine-Tuning

**Recommended workflow**

1. Start from a model pretrained on a large dataset and fine-tune on the robot's own data (transfer learning).
2. Define classes as narrowly as decisions require. Merge classes that trigger identical robot behavior.
3. Apply augmentation that matches deployment variation: brightness and contrast, blur, noise, color jitter, scale, horizontal flip (only if semantics allow), mosaic and mixup for robustness.
4. Track validation metrics by scenario slice and keep a frozen, never-trained-on test set from a different site or date.
5. Calibrate confidence scores (temperature scaling or isotonic regression) so that thresholds have consistent meaning.
6. Iterate with an active-learning loop: mine low-confidence, disagreement, and field-failure frames for labeling.

**Example: fine-tuning with a YOLO-style API (illustrative)**

```python
from ultralytics import YOLO

model = YOLO("yolov8n.pt")          # pretrained checkpoint (name varies by release)
model.train(
    data="amr_dataset.yaml",        # paths and class names
    epochs=100,
    imgsz=640,
    batch=16,
    patience=20,
    degrees=0.0,                    # rotation augmentation disabled for fixed-mount camera
    fliplr=0.5,
    hsv_v=0.4,                      # strong brightness variation for warehouse lighting
)
metrics = model.val()
model.export(format="onnx", imgsz=640, dynamic=False)
```

**Dataset configuration example**

```yaml
path: /data/amr_detection
train: images/train
val: images/val
test: images/test
names:
  0: person
  1: forklift
  2: pallet
  3: amr
  4: cart
```

Library names, arguments, and licensing terms vary by package and version, and some popular detector implementations use licenses (for example, copyleft) that may restrict commercial use, so review licenses before adopting one [Unverified for your chosen implementation].

### Deployment and Optimization on Robots

Inference must meet a latency budget on constrained hardware.

| Technique | Effect | Trade-off |
| --- | --- | --- |
| **Smaller model / lower resolution** | Lower latency and memory | Reduced accuracy on small or distant objects |
| **FP16 precision** | Roughly halves memory traffic, faster on GPUs | Minor accuracy risk |
| **INT8 quantization (post-training or quantization-aware)** | Large speedups on supported accelerators | Needs calibration data, accuracy validation |
| **Pruning and distillation** | Smaller, faster models | Extra training effort |
| **Graph compilers (TensorRT, ONNX Runtime, OpenVINO, TFLite, vendor NPU toolchains)** | Kernel fusion, hardware-specific optimization | Vendor lock-in, conversion issues with custom ops |
| **Batching / multi-camera batching** | Better accelerator utilization | Added latency per frame |
| **Region-of-interest cropping / tiling** | Higher effective resolution where needed | More complexity |
| **Frame skipping with tracking** | Lower compute | Reduced reactivity to new objects |

**Latency budget.** End-to-end detection latency is

$$L_{det} = L_{exposure} + L_{transfer} + L_{pre} + L_{infer} + L_{post} + L_{publish}$$

and should be measured from the camera exposure timestamp, not from frame arrival.

**Range limit from pixel resolution.** For a camera with horizontal field of view $\text{FOV}$ and image width $W$ pixels, the focal length in pixels is

$$f_x = \frac{W}{2\tan(\text{FOV}/2)}$$

An object of real width $B$ at distance $Z$ occupies approximately

$$w_{px} = \frac{f_x B}{Z}$$

pixels. For $W = 1280$, $\text{FOV} = 90^\circ$ ($f_x = 640$ px), and a person's width $B = 0.5$ m at $Z = 10$ m:

$$w_{px} = \frac{640 \cdot 0.5}{10} = 32\ \text{pixels}$$

If the detector needs roughly 20 to 30 pixels of width for reliable detection [Inference: depends on model and training], the practical range is limited, and wider images, narrower field of view, or a dedicated long-range camera are needed.

**Distance moved during latency.** With robot speed $v$ and detection latency $L$, the robot travels $vL$ before the detection is available, so the safety distance budget must include it:

$$d_{stop} = v\,(L_{det} + L_{rest}) + \frac{v^2}{2a}$$

For $v = 1.0$ m/s, $L_{det} = 0.12$ s, $L_{rest} = 0.08$ s, $a = 1.0$ m/s²:

$$d_{stop} = 1.0 \cdot 0.20 + 0.5 = 0.70\ \text{m}$$

**Example: exporting and running with ONNX Runtime**

```python
import numpy as np
import onnxruntime as ort
import cv2

sess = ort.InferenceSession(
    "detector.onnx",
    providers=["CUDAExecutionProvider", "CPUExecutionProvider"],
)
input_name = sess.get_inputs()[0].name

def preprocess(bgr, size=640):
    img = cv2.resize(bgr, (size, size))
    img = cv2.cvtColor(img, cv2.COLOR_BGR2RGB).astype(np.float32) / 255.0
    return np.transpose(img, (2, 0, 1))[None]          # NCHW

def infer(bgr):
    out = sess.run(None, [input_name][0:0] or None) if False else \
          sess.run(None, {input_name: preprocess(bgr)})
    return out   # decode according to the model's output format
```

Output tensor layout differs across exported models, so decoding (box format, score handling, whether NMS is embedded) must follow the specific model's export.

### Integration with ROS 2

A detector node subscribes to images, runs inference, and publishes detections in a standard message type.

**Example: detector node publishing `vision_msgs/Detection2DArray` (Python)**

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import Image
from vision_msgs.msg import (Detection2DArray, Detection2D,
                             ObjectHypothesisWithPose)
from cv_bridge import CvBridge


class DetectorNode(Node):
    def __init__(self):
        super().__init__('object_detector')
        self.declare_parameter('score_threshold', 0.4)
        self.bridge = CvBridge()
        self.sub = self.create_subscription(
            Image, 'image_raw', self.on_image, qos_profile_sensor_data)
        self.pub = self.create_publisher(Detection2DArray, 'detections', 10)
        self.busy = False

    def on_image(self, msg: Image):
        if self.busy:                      # drop frames rather than queue stale ones
            return
        self.busy = True
        try:
            frame = self.bridge.imgmsg_to_cv2(msg, 'bgr8')
            results = self.run_model(frame)      # placeholder: list of (x1,y1,x2,y2,score,cls)
            out = Detection2DArray()
            out.header = msg.header              # preserve acquisition stamp and frame_id
            thr = self.get_parameter('score_threshold').value
            for x1, y1, x2, y2, score, cls in results:
                if score < thr:
                    continue
                det = Detection2D()
                det.header = msg.header
                det.bbox.center.position.x = (x1 + x2) / 2.0
                det.bbox.center.position.y = (y1 + y2) / 2.0
                det.bbox.size_x = float(x2 - x1)
                det.bbox.size_y = float(y2 - y1)
                hyp = ObjectHypothesisWithPose()
                hyp.hypothesis.class_id = str(cls)
                hyp.hypothesis.score = float(score)
                det.results.append(hyp)
                out.detections.append(det)
            self.pub.publish(out)
        finally:
            self.busy = False

    def run_model(self, frame):
        return []      # replace with actual inference


def main():
    rclpy.init()
    rclpy.spin(DetectorNode())
    rclpy.shutdown()
```

**Key integration rules**

- Copy the **input image header** into the output so downstream fusion uses the acquisition time and correct frame.
- Use **best-effort, shallow-queue QoS** for image streams, and drop frames when inference falls behind rather than building latency.
- Run inference in a **separate thread or process** (or a composed node with a dedicated executor) so it does not block other callbacks.
- Publish **class, score, and stamp** consistently, and expose thresholds as parameters.
- Field names in `vision_msgs` have changed across releases, so verify against your distribution.

### From 2D Detections to 3D Positions

Navigation needs positions in metric space. Common approaches:

**1. Depth camera projection.** For pixel $(u, v)$ with depth $Z$ and intrinsics $(f_x, f_y, c_x, c_y)$:

$$X = \frac{(u - c_x)Z}{f_x},\qquad Y = \frac{(v - c_y)Z}{f_y}$$

Use a robust depth statistic (median over the central region of the box, or over mask pixels) rather than a single center pixel, because box centers can land on background.

**2. LiDAR-camera fusion.** Project LiDAR points into the image using extrinsics $T_{cam}^{lidar}$ and intrinsics $K$:

$$\tilde{p}_{img} = K\,[R\,|\,t]\,P_{lidar}$$

Points falling inside a detection box vote for its range. Requires accurate extrinsic calibration and time synchronization, since motion causes misalignment.

**3. Ground-plane assumption.** For a monocular camera at known height $h$ and pitch, a box's bottom-center pixel is intersected with the floor plane to estimate distance. This fails on slopes and for floating or elevated objects.

**4. Native 3D detectors.** Point-cloud detectors (PointPillars, CenterPoint, VoxelNet-style) predict 3D boxes directly from LiDAR, and give better range and orientation accuracy at higher compute cost.

**Example: back-projecting a detection to the robot frame with TF (schematic)**

```python
import numpy as np

def pixel_to_camera(u, v, z, fx, fy, cx, cy):
    return np.array([(u - cx) * z / fx, (v - cy) * z / fy, z])

def robust_depth(depth_img, box, shrink=0.5):
    x1, y1, x2, y2 = box
    w, h = x2 - x1, y2 - y1
    cx, cy = (x1 + x2) / 2, (y1 + y2) / 2
    xs, xe = int(cx - shrink * w / 2), int(cx + shrink * w / 2)
    ys, ye = int(cy - shrink * h / 2), int(cy + shrink * h / 2)
    patch = depth_img[ys:ye, xs:xe]
    valid = patch[np.isfinite(patch) & (patch > 0.1)]
    return float(np.median(valid)) if valid.size else None
```

The resulting camera-frame point is transformed into `base_link` or `map` using the TF tree at the image acquisition timestamp, not the current time.

**Depth error grows with range.** For a stereo camera with baseline $b$, focal length $f$ (pixels), and disparity error $\sigma_d$, depth uncertainty is approximately

$$\sigma_Z \approx \frac{Z^2}{f\,b}\,\sigma_d$$

so depth error grows quadratically with distance. Detections at long range should carry larger position uncertainty in downstream fusion.

### Tracking Detections Over Time

Per-frame detections are noisy and have no identity. **Tracking** associates detections across frames to provide stable IDs, filtered positions, and velocity estimates.

Typical approach (tracking-by-detection):

1. **Predict** each track's state with a motion model (constant velocity Kalman filter).
2. **Associate** detections to tracks using a cost matrix (IoU or Mahalanobis distance, optionally appearance embeddings), solved with the Hungarian algorithm.
3. **Update** matched tracks, **create** tracks for unmatched detections, **delete** tracks unmatched for several frames.

Constant-velocity state and prediction in the ground plane, with state $\mathbf{x} = [x, y, v_x, v_y]^T$:

$$\mathbf{x}_{k+1} = \begin{bmatrix}1&0&\Delta t&0\\0&1&0&\Delta t\\0&0&1&0\\0&0&0&1\end{bmatrix}\mathbf{x}_k + \mathbf{w}_k$$

Well-known trackers include SORT, DeepSORT, ByteTrack, and their variants. Tracking benefits AMRs by:

- Suppressing single-frame false positives (require confirmation over $N$ frames).
- Bridging short occlusions and missed detections.
- Enabling velocity estimation so the planner can predict where a person will be.

**Confirmation logic** trades reaction time against false positives. Requiring $N$ consecutive hits adds roughly $N/f$ seconds of delay at frame rate $f$, so for safety-relevant classes the confirmation policy must be included in the latency budget.

### Semantic Integration with Navigation

```mermaid
flowchart TD
    DET["Tracked detections with class, position, velocity"] --> LAYER["Semantic costmap layer"]
    LIDAR["LiDAR obstacle layer"] --> COST["Costmap"]
    LAYER --> COST
    DET --> BT["Behavior tree conditions"]
    COST --> PLAN["Planner and controller"]
    BT -->|"yield, slow, reroute"| PLAN
    DET --> SAFE["Speed and separation logic"]
    SAFE --> GATE["Velocity limiter"]
    GATE --> BASE["Drive"]
```

Common uses:

- **Class-dependent inflation:** larger inflation radius around people and forklifts than around static boxes.
- **Predicted-motion footprints:** inflate along the estimated velocity direction for moving agents.
- **Behavior conditions:** `PersonAhead`, `ForkliftApproaching`, `DoorClosed` as behavior tree condition nodes.
- **Task targets:** pallet or dock detections provide goals for docking and pickup routines.
- **Speed limits by zone or class:** reduce maximum speed when people are within a defined distance.

**Design rule:** treat detector output as an advisory, probabilistic input. A missed detection must never be the sole barrier between the robot and a collision. Geometric obstacle sensing (LiDAR, depth, bumpers) and independent safety-rated sensors remain the primary protection.

### Uncertainty and Confidence Handling

- **Calibrated scores.** Raw softmax or sigmoid scores are often overconfident. Calibrate on a held-out set and check reliability diagrams.
- **Class-specific thresholds.** Use lower thresholds (higher recall) for safety-relevant classes and higher thresholds for classes where false positives are costly.
- **Temporal filtering.** Combine evidence across frames, for example a log-odds update per track:

$$\ell_{k} = \ell_{k-1} + \log\frac{p_k}{1 - p_k}$$

where $p_k$ is the detection confidence at frame $k$ (assuming independent observations, which is an approximation).

- **Out-of-distribution awareness.** Detectors can produce confident wrong outputs on unfamiliar inputs. Monitor input statistics and score distributions, and degrade to conservative behavior when they drift.
- **Ensembles or Monte Carlo methods** can estimate epistemic uncertainty at higher compute cost.

### Robustness and Failure Modes

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| **Missed people in unusual poses** | Training data lacks crouching, lying, or partially visible people | Targeted data collection, pose-diverse augmentation |
| **Phantom detections** | Posters, screens, reflections, textures | Hard negatives, depth or LiDAR consistency checks, tracker confirmation |
| **Low light and glare** | Sensor exposure limits | HDR or global-shutter cameras, exposure control, IR illumination, sensor fusion |
| **Motion blur** | Robot speed, long exposure | Short exposure, global shutter, higher light levels |
| **Small or distant objects** | Insufficient pixels | Higher resolution, tiling, narrower lens, range-specific cameras |
| **Domain shift** | New site, different lighting, new pallet types | Continual data collection, site-specific fine-tuning, monitoring |
| **Occlusion** | Racking, other robots, loads | Multi-camera coverage, tracking with occlusion handling |
| **Sensor faults** | Dirty lens, misalignment, dropped frames | Image quality checks, health diagnostics, fallback behavior |
| **Adversarial or unusual patterns** | High-visibility patterns or printed images | Multi-modal cross-checking |
| **Calibration drift** | Vibration, bumps changing extrinsics | Periodic recalibration checks, consistency monitoring between sensors |
| **Latency spikes** | Thermal throttling, contention | Monitor inference time, frame dropping, fail-safe when detections go stale |

**Staleness handling.** If no detection message arrives within its deadline, downstream logic should treat the semantic layer as unavailable and revert to conservative behavior (for example, lower speed), not assume the scene is empty.

### Multi-Sensor Fusion Considerations

| Approach | Description | Notes |
| --- | --- | --- |
| **Early fusion** | Combine raw data (for example, RGB plus projected depth channels) before detection | Needs tight calibration, can be strong for small objects |
| **Feature-level fusion** | Fuse intermediate features from each modality | Best accuracy potential, complex training |
| **Late (decision-level) fusion** | Fuse detections from independent detectors | Simple, modular, robust to single-sensor failure |

Late fusion suits many AMR stacks because each modality can be validated, replaced, and monitored independently, and one modality's failure does not corrupt the other's features. Association between camera detections and LiDAR clusters uses gating by projected overlap or by Mahalanobis distance in the ground plane.

### Fiducial and Classical Detection

Not every task needs a learned detector. Classical and fiducial methods are deterministic, cheap, and often more reliable for structured targets.

- **Fiducial markers (AprilTag, ArUco):** provide ID and full 6-DoF pose, commonly used for docking and calibration. Accuracy degrades with distance, viewing angle, and blur.
- **Reflective landmark detection:** intensity thresholds in LiDAR returns for retroreflective markers, used for localization in some industrial systems.
- **Geometric detection in point clouds:** plane and cluster extraction (RANSAC, Euclidean clustering) for pallet faces, walls, and racking.
- **Color or template matching:** narrow use cases with controlled lighting.

Use learned detection where appearance varies widely and classical methods where the target is engineered for detectability. A hybrid approach (learned coarse detection, fiducial or geometric fine alignment) is common for docking and pallet engagement.

### Testing and Validation

1. **Offline evaluation** on held-out, site-diverse data with per-slice metrics (distance bands, lighting, occlusion level, class).
2. **Replay testing:** run the detector on recorded rosbag data and compare detections against labeled ground truth or against a previous model version to detect regressions.
3. **Latency profiling** on target hardware under full system load, including thermal soak, with worst-case and 99.9th percentile figures.
4. **Simulation testing** with synthetic scenes for rare situations (people stepping out from behind racking), acknowledging the sim-to-real gap for appearance.
5. **Shadow mode deployment:** run the new model alongside the production model without acting on its outputs, and compare.
6. **Field metrics:** log false-stop events, near misses, and operator overrides, and feed them into the data engine.
7. **Regression suite:** a fixed set of hard cases that every new model must pass.

**Example: replay-based regression check (schematic)**

```python
def evaluate_on_bag(detector, labeled_frames, iou_thr=0.5):
    tp = fp = fn = 0
    for frame in labeled_frames:
        preds = detector(frame.image)
        matched = set()
        for p in preds:
            best, best_iou = None, 0.0
            for j, g in enumerate(frame.gt):
                if j in matched or g.cls != p.cls:
                    continue
                v = box_iou(p.box, g.box)
                if v > best_iou:
                    best, best_iou = j, v
            if best is not None and best_iou >= iou_thr:
                tp += 1
                matched.add(best)
            else:
                fp += 1
        fn += len(frame.gt) - len(matched)
    precision = tp / max(tp + fp, 1)
    recall = tp / max(tp + fn, 1)
    return precision, recall
```

`box_iou` and the frame structure are project-specific placeholders. Gate model releases on recall of safety-relevant classes within each distance band, not on aggregate mAP.

### Safety, Privacy, and Governance

- **Not a safety function by itself.** Learned detectors lack the deterministic, verifiable behavior that functional safety standards (ISO 13849, IEC 61508, ISO 3691-4) generally require for safety-rated functions. Personnel detection used for protective stops is normally implemented with certified safety sensors (safety LiDAR scanners, safety-rated cameras), with the learned detector providing non-safety semantic enrichment [Unverified: confirm requirements with the applicable standard and certification body].
- **Data governance:** define retention, access control, and anonymization for images that contain people.
- **Model versioning:** track model weights, training data snapshot, preprocessing, and thresholds together, so any field behavior can be traced to an exact model configuration.
- **Bias and coverage:** evaluate performance across diverse appearances, clothing, mobility aids, and postures, since gaps in training data become gaps in safety behavior.
- **Update control:** roll out new models gradually, with rollback capability and validation gates.

### Common Pitfalls

1. **Optimizing benchmark mAP** while ignoring recall at range for safety-relevant classes and false-stop rate.
2. **Training and validating on frames from the same scenes**, inflating results through near-duplicate leakage.
3. **Mismatch between training and deployment cameras** (mounting height, lens, resolution, color pipeline).
4. **Wrong box format or normalization** between annotation, training, and inference code.
5. **Using arrival time instead of acquisition time** when projecting detections into the map, causing position errors that grow with robot speed.
6. **Sampling depth at the box center only**, hitting background or holes.
7. **Queueing frames when inference is slow**, so the robot acts on stale detections. Drop frames instead.
8. **Uncalibrated confidence scores** compared against arbitrary thresholds.
9. **No handling of missing detections**, treating silence as an empty scene.
10. **Skipping tracking**, so single-frame flicker propagates into the costmap and behavior logic.
11. **Quantizing without re-validation**, losing accuracy on small objects.
12. **Assuming stable extrinsic calibration** after vibration and impacts.
13. **Relying on the detector as the only protection** for people or equipment.
14. **Ignoring license terms** of model code and pretrained weights in commercial products.
15. **No feedback loop** from field failures into training data.

**Key Points**

- Object detection adds semantic understanding (class, confidence, and position) on top of geometric obstacle sensing, enabling class-dependent behavior in AMRs.
- Model family selection (two-stage, one-stage, anchor-free, transformer, open-vocabulary) depends on accuracy needs, latency budget, and accelerator hardware, and should be validated on the target platform.
- Data quality and coverage of the deployment domain matter more than architecture, and splits must be by scene or site to avoid leakage.
- Robotics evaluation extends beyond mAP to recall by distance band, false-positive rate per hour, 3D localization error, temporal consistency, and end-to-end latency.
- 2D detections must be converted to metric 3D positions using depth, LiDAR fusion, ground-plane geometry, or native 3D detectors, using acquisition-time transforms and range-dependent uncertainty.
- Tracking, calibrated confidence, class-specific thresholds, and staleness handling turn noisy per-frame detections into reliable inputs for planning and behavior logic.
- Deployment optimization (FP16, INT8, graph compilers, resolution choices) must be verified for accuracy and worst-case latency on target hardware.
- Learned detectors are advisory inputs, and safety-rated protective functions require independent, certified sensing and logic.

**Conclusion**

Object detection turns raw sensor streams into the semantic understanding that lets AMRs behave appropriately around people, vehicles, and cargo. Reliable deployment depends on domain-matched data, evaluation tied to operational metrics, careful 2D-to-3D geometry with correct timestamps, tracking and calibrated confidence for temporal stability, and an architecture in which the detector is one input among several with explicit failure handling. Model performance, latency, and behavior depend on the network, hardware, sensors, and environment, so they must be measured and monitored on the deployed system rather than assumed from benchmarks.

**Related Topics**

- Instance and semantic segmentation for drivable-area estimation
- 3D detection from LiDAR (PointPillars, CenterPoint) and bird's-eye-view methods
- Multi-object tracking (SORT, DeepSORT, ByteTrack) and motion prediction
- Camera calibration, intrinsics, extrinsics, and LiDAR-camera calibration
- Sensor fusion and time synchronization
- Open-vocabulary detection and vision-language models for robotics
- Model quantization and deployment with TensorRT, ONNX Runtime, and OpenVINO
- Active learning, data engines, and continual learning for fielded fleets
- Uncertainty estimation and out-of-distribution detection
- Human detection, pose estimation, and intent prediction
- Fiducial markers (AprilTag) and docking pipelines
- Safety-rated sensing and functional safety integration (ISO 13849, ISO 3691-4)
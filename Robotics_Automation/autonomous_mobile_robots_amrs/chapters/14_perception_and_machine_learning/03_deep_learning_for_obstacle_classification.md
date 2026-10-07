## Deep Learning for Obstacle Classification


Obstacle classification assigns a semantic category (person, forklift, pallet, cable, door, glass panel, unknown object) to something an Autonomous Mobile Robot (AMR) has detected in its environment. Detection answers "something is there"; classification answers "what is it, and how should I behave around it?" Deep learning provides the dominant approach because learned features generalize across appearance, viewpoint, and lighting far better than hand-crafted rules. The resulting class labels drive speed limits, clearance margins, yielding behavior, and re-planning decisions.

### Problem Definition

Given an observation $x$ (an image crop, an RGB-D patch, a LiDAR cluster, or a fused multimodal representation) associated with a candidate obstacle, a classifier estimates a distribution over $K$ classes:

$$p(y = k \mid x) = \text{softmax}(f_\theta(x))_k = \frac{e^{z_k}}{\sum_{j=1}^{K} e^{z_j}}$$

where $f_\theta$ is a neural network with parameters $\theta$ and $z$ are the output logits.

**Key Points**

- **Classification** labels a candidate region or cluster as a whole, whereas semantic segmentation labels every pixel or point.
- **Detection plus classification** (e.g., YOLO-style detectors) localizes and classifies in one pass and is the most common AMR approach.
- **Two-stage pipelines** first extract obstacle candidates geometrically (from LiDAR clustering or depth-based free-space analysis), then classify each candidate with a CNN or point-based network.
- Classification is an input to behavior selection, not a replacement for geometric collision avoidance.

### Role in the AMR Stack

```mermaid
flowchart LR
    CAM[RGB / RGB-D Camera] --> DET[Detector / Candidate Extractor]
    LID[2D / 3D LiDAR] --> CLU[Geometric Clustering<br/>Euclidean / DBSCAN]
    DET --> CLS[Obstacle Classifier]
    CLU --> CLS
    CLS --> TRK[Multi-Object Tracker<br/>class-aware]
    TRK --> POL[Class-to-Behavior Policy]
    POL --> COST[Costmap Inflation<br/>and Speed Limits]
    POL --> BEH[Behavior Tree<br/>yield / wait / reroute]
    COST --> NAV[Local Planner / Controller]
    BEH --> NAV
    LID --> SAFE[Certified Safety Scanner<br/>independent of ML]
    SAFE --> STOP[Protective Stop]
```

The safety scanner path is intentionally independent of the learned classifier. Learned classification is treated as a navigation-quality layer.

### Taxonomy of Obstacle Classes

| Category | Examples | Typical Robot Response |
| --- | --- | --- |
| Humans | standing, crouching, seated, wheelchair user | Large clearance, reduced speed, yield |
| Powered vehicles | forklift, tugger, other AMR, AGV | Large keep-out zone, priority negotiation |
| Static infrastructure | rack, pillar, wall, door | Standard inflation |
| Movable static | pallet, cart, box, cone | Standard avoidance, possible re-plan |
| Low or thin hazards | cable, hose, strap, debris | Height-aware cost; avoid or stop |
| Surface hazards | spill, drop-off, ramp, threshold | Speed reduction or keep-out |
| Optical hazards | glass, mirror, transparent film | Lethal obstacle regardless of LiDAR return |
| Animals | dog, cat (context dependent) | Slow, yield |
| Unknown | out-of-distribution object | Conservative avoidance |

An explicit **unknown / other** class is essential for safe behavior.

### Input Modalities and Model Choices

#### Camera-Based Classification

- **Image classification CNNs** (ResNet, MobileNetV3, EfficientNet, ConvNeXt) applied to cropped regions of interest.
- **Vision Transformers** (ViT, DeiT, Swin, MobileViT) offer strong accuracy; smaller variants suit edge devices.
- **Object detectors** combine localization and classification: YOLO family, RT-DETR, SSD, Faster R-CNN, CenterNet, EfficientDet. Single-stage detectors are the usual AMR choice due to latency.

#### Depth and RGB-D

Depth channels help distinguish a real obstacle from a floor texture or shadow. Fusion options are early fusion (extra channel), mid-level fusion (two-stream encoders), and late fusion (score averaging). Depth can be encoded as a normalized map, colorized depth, or HHA (horizontal disparity, height above ground, angle of surface normal).

#### LiDAR-Based Classification

| Representation | Networks | Notes |
| --- | --- | --- |
| Raw points per cluster | PointNet, PointNet++, DGCNN | Small clusters; permutation-invariant |
| Voxel / sparse conv | VoxelNet, SECOND, PointPillars, CenterPoint | 3D detection with classes |
| Range image | RangeDet, LaserNet | Efficient 2D CNN processing |
| 2D scan features | 1D CNNs or hand-crafted plus MLP | Suits planar 2D LiDAR for people or leg detection |

Leg-detection with 2D LiDAR (learned classifiers on scan segments) remains common on low-cost AMRs where 3D sensing is unavailable.

#### Thermal and Event Cameras

Thermal cameras improve person classification in darkness or smoke. Event cameras provide low-latency response to fast motion but require specialized networks and tooling.

#### Multimodal Fusion

```mermaid
flowchart TD
    subgraph Early[Early Fusion]
        A1[RGB + Depth channels] --> A2[Single Network] --> A3[Class]
    end
    subgraph Mid[Feature-level Fusion]
        B1[Image Encoder] --> B3[Fusion Block<br/>concat / cross-attention]
        B2[LiDAR Encoder] --> B3
        B3 --> B4[Class Head]
    end
    subgraph Late[Late Fusion]
        C1[Camera Classifier] --> C3[Score Combination<br/>Bayesian / learned]
        C2[LiDAR Classifier] --> C3
        C3 --> C4[Class]
    end
```

Late fusion is easier to validate and degrade gracefully when one sensor fails; feature-level fusion typically achieves higher accuracy [Inference: relative accuracy gains depend on dataset and sensor calibration quality].

### Architecture Patterns

#### Candidate-Then-Classify Pipeline

1. Geometric segmentation removes ground and clusters non-ground points.
2. Each cluster is projected into the camera image to obtain a region of interest.
3. A lightweight CNN classifies the crop; optionally, cluster features (height, width, intensity statistics) are concatenated to the CNN embedding.
4. Class and confidence are attached to the cluster and passed to the tracker.

This pattern reuses reliable geometry, keeps classifier input small, and is straightforward to fall back on when the classifier is uncertain.

#### End-to-End Detector Pattern

A single network outputs boxes (2D or 3D), class probabilities, and confidence. It reduces pipeline complexity but couples localization quality to the classifier training data.

#### Classification Head With Auxiliary Outputs

Useful auxiliary heads include:

- Orientation or heading (for people and vehicles)
- Motion state (moving or stationary)
- Attributes (carrying load, forks raised, door open)
- Uncertainty (predicted variance)

### Loss Functions and Training Objectives

**Cross-entropy**

$$\mathcal{L}_{CE} = -\sum_{k=1}^{K} y_k \log p_k$$

**Focal loss** for class imbalance, where $\gamma$ down-weights easy examples and $\alpha_k$ balances classes:

$$\mathcal{L}_{focal} = -\alpha_k (1 - p_k)^{\gamma} \log p_k$$

**Label smoothing** with smoothing factor $\epsilon$ reduces overconfidence:

$$y_k' = (1 - \epsilon)\,y_k + \frac{\epsilon}{K}$$

**Class-weighted or cost-sensitive loss** penalizes misclassifying a person as a pallet far more than the reverse. Define a cost matrix $C_{ij}$ (cost of predicting $j$ when the true class is $i$) and either weight the loss or apply it at decision time:

$$\hat{y} = \arg\min_{j} \sum_{i} C_{ij}\, p(y=i \mid x)$$

**Metric learning** (triplet or ArcFace-style losses) produces embeddings that support open-set recognition and nearest-neighbor "unknown" rejection.

### Data Strategy

#### Collection

- Record on the deployed robot sensor suite, at real mounting height and field of view.
- Cover lighting changes, shift patterns, floor reflectivity, seasonal layout changes, and clutter states.
- Deliberately capture hard cases: crouching or partially occluded people, high-visibility vests against racks, shrink-wrapped pallets, forklifts with raised forks, dangling cables, transparent doors.

#### Annotation

- Tools: CVAT, Label Studio, Supervisely, Labelbox.
- Create a written **labeling guideline** defining each class, minimum object size, occlusion policy, and ambiguous-object rules.
- Use model-assisted pre-labeling with human review.
- Measure inter-annotator agreement (Cohen's kappa) on a validation subset.

#### Augmentation

| Type | Examples |
| --- | --- |
| Photometric | brightness, contrast, gamma, color jitter, noise, blur |
| Geometric | scale, crop, small rotation, horizontal flip |
| Occlusion | random erasing, cutout, synthetic occluders |
| Sensor-specific | depth dropout, LiDAR point dropout, intensity noise |
| Mixing | Mixup, CutMix, Mosaic (for detectors) |
| Synthetic | Isaac Sim, Gazebo, Unity renders with domain randomization |

#### Splitting

Split by **session, site, or date** rather than randomly by frame. Consecutive frames are near-duplicates, and random splitting leaks information and inflates accuracy.

#### Handling Imbalance

Common strategies: class-balanced sampling, focal loss, copy-paste of rare objects into varied scenes, and targeted data collection for underrepresented classes.

### Practical Example: Fine-Tuning a Classifier in PyTorch

**Example**

The following code fine-tunes a pretrained MobileNetV3 on cropped obstacle images organized in `ImageFolder` layout (`train/<class>/*.jpg`, `val/<class>/*.jpg`). It uses cost-sensitive class weights and reports per-class recall. Paths, class names, and weights are illustrative.

```python
import torch
import torch.nn as nn
from torch.utils.data import DataLoader
from torchvision import datasets, transforms, models

CLASSES = ["person", "forklift", "pallet", "cable", "glass", "cart", "other"]
NUM_CLASSES = len(CLASSES)

train_tf = transforms.Compose([
    transforms.RandomResizedCrop(160, scale=(0.6, 1.0)),
    transforms.RandomHorizontalFlip(),
    transforms.ColorJitter(0.3, 0.3, 0.3, 0.05),
    transforms.ToTensor(),
    transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225]),
    transforms.RandomErasing(p=0.25),
])
val_tf = transforms.Compose([
    transforms.Resize((160, 160)),
    transforms.ToTensor(),
    transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225]),
])

def build_model():
    m = models.mobilenet_v3_small(weights=models.MobileNet_V3_Small_Weights.DEFAULT)
    in_f = m.classifier[-1].in_features
    m.classifier[-1] = nn.Linear(in_f, NUM_CLASSES)
    return m

@torch.no_grad()
def evaluate(model, loader, device):
    model.eval()
    conf = torch.zeros(NUM_CLASSES, NUM_CLASSES, dtype=torch.long)
    for x, y in loader:
        pred = model(x.to(device)).argmax(1).cpu()
        for t, p in zip(y, pred):
            conf[t, p] += 1
    recall = conf.diag().float() / conf.sum(1).clamp(min=1)
    acc = conf.diag().sum().item() / conf.sum().item()
    return acc, recall

def train(root, epochs=20, bs=64, lr=1e-3):
    device = "cuda" if torch.cuda.is_available() else "cpu"
    train_ds = datasets.ImageFolder(f"{root}/train", train_tf)
    val_ds = datasets.ImageFolder(f"{root}/val", val_tf)
    assert train_ds.classes == sorted(CLASSES), "Class folders must match CLASSES"

    train_dl = DataLoader(train_ds, bs, shuffle=True, num_workers=4, drop_last=True)
    val_dl = DataLoader(val_ds, bs, num_workers=4)

    model = build_model().to(device)
    # Missing a person costs more than missing a pallet (weights are illustrative)
    class_w = torch.tensor([4.0, 3.0, 1.0, 2.0, 3.0, 1.0, 1.0], device=device)
    # ImageFolder sorts class names alphabetically; reorder weights to match
    order = [CLASSES.index(c) for c in train_ds.classes]
    class_w = class_w[order]

    criterion = nn.CrossEntropyLoss(weight=class_w, label_smoothing=0.05)
    optim = torch.optim.AdamW(model.parameters(), lr=lr, weight_decay=1e-4)
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(optim, T_max=epochs)

    for ep in range(epochs):
        model.train()
        for x, y in train_dl:
            x, y = x.to(device), y.to(device)
            loss = criterion(model(x), y)
            optim.zero_grad(set_to_none=True)
            loss.backward()
            optim.step()
        sched.step()
        acc, recall = evaluate(model, val_dl, device)
        print(f"epoch {ep+1:02d} loss {loss.item():.3f} acc {acc:.3f}")
        for c, r in zip(train_ds.classes, recall):
            print(f"   recall[{c}] = {r:.3f}")

    torch.save(model.state_dict(), "obstacle_cls.pt")

if __name__ == "__main__":
    train("/data/obstacles")
```

**Output**

Representative console output (values illustrative; actual results depend on data and hardware):

```text
epoch 20 loss 0.214 acc 0.931
   recall[cable] = 0.842
   recall[cart] = 0.925
   recall[forklift] = 0.961
   recall[glass] = 0.803
   recall[other] = 0.887
   recall[pallet] = 0.958
   recall[person] = 0.974
```

Note the alphabetical class ordering produced by `ImageFolder`, and the weight reordering step that keeps weights aligned with class indices.

### Unknown and Out-of-Distribution Handling

A closed-set classifier forces every input into one of the trained classes, which is dangerous when an unfamiliar object (a novel cargo type, a person in a full-body costume, a tarp) appears. Mitigation techniques:

| Method | Idea | Cost |
| --- | --- | --- |
| Max softmax probability threshold | Reject if $\max_k p_k < \tau$ | Free, but softmax is often overconfident |
| Energy score | Reject if $E(x) = -T\log\sum_k e^{z_k/T}$ is above a threshold | Free |
| Mahalanobis distance | Distance to class-conditional feature Gaussians | Small |
| Deep ensembles | Disagreement indicates uncertainty | N times inference |
| MC Dropout | Sampling variance | Multiple passes |
| Outlier exposure | Train with auxiliary "other" data | Training only |
| Embedding + kNN | Distance to known prototypes | Small |

Softmax thresholds are a weak baseline; energy-based and distance-based methods often perform better [Inference: relative performance depends on data and architecture].

**Conservative policy.** If a candidate is rejected as unknown, treat it as a generic non-traversable obstacle with standard avoidance, rather than ignoring it.

### Confidence Calibration

Raw softmax probabilities frequently overstate confidence. Temperature scaling divides logits by a scalar $T$ fitted on a held-out validation set by minimizing negative log-likelihood:

$$p_k = \frac{e^{z_k/T}}{\sum_j e^{z_j/T}}$$

Expected Calibration Error partitions predictions into $M$ confidence bins:

$$\text{ECE} = \sum_{m=1}^{M} \frac{|B_m|}{n}\,\left|\text{acc}(B_m) - \text{conf}(B_m)\right|$$

Calibrated confidences matter because downstream logic (tracker gating, speed policy, fallback triggers) uses these values as quantities with meaning.

### Evaluation Metrics

Let $TP_k$, $FP_k$, $FN_k$ be counts for class $k$.

$$\text{Precision}_k = \frac{TP_k}{TP_k + FP_k}, \quad \text{Recall}_k = \frac{TP_k}{TP_k + FN_k}, \quad F1_k = \frac{2\,P_k R_k}{P_k + R_k}$$

For detectors, use mean Average Precision (mAP) at specified IoU thresholds.

**AMR-oriented evaluation**

- Report the **confusion matrix**, especially safety-critical off-diagonals such as person predicted as pallet.
- Stratify by **distance band**, **lighting condition**, **occlusion level**, and **sensor**.
- Track **false negative rate on humans** as a primary safety metric, and false positive rate as an efficiency metric (excess stops reduce throughput).
- Evaluate **tracking-level** stability: label flicker across frames can be as harmful as a single misclassification.
- Include a **robustness suite** with blur, noise, exposure shifts, and lens contamination.

```mermaid
flowchart LR
    M[Model Version] --> T1[Held-out Site Test]
    M --> T2[Stratified Slices<br/>distance / light / occlusion]
    M --> T3[Robustness Suite<br/>noise / blur / dirt]
    M --> T4[OOD Suite<br/>unknown objects]
    T1 --> R[Release Gate]
    T2 --> R
    T3 --> R
    T4 --> R
    R -->|meets thresholds| D[Deploy: shadow then staged]
    R -->|fails| X[Back to Data / Training]
```

### Temporal Reasoning and Tracking

Single-frame predictions are noisy. Associating detections into tracks lets the system aggregate evidence over time.

**Recursive Bayesian class fusion** for a track, given per-frame class probabilities $p_t(c)$:

$$P(c \mid z_{1:t}) \propto P(z_t \mid c)\, P(c \mid z_{1:t-1})$$

A practical log-domain form with a forgetting factor $\lambda \in (0, 1]$ adapts to changing evidence:

$$\ell_t(c) = \lambda\,\ell_{t-1}(c) + \log p_t(c)$$

**Example**

```python
import numpy as np

class TrackClassBelief:
    """Fuses per-frame class probabilities over a tracked object."""
    def __init__(self, num_classes, forget=0.9, eps=1e-6):
        self.log_belief = np.zeros(num_classes)
        self.forget = forget
        self.eps = eps

    def update(self, probs):
        probs = np.clip(probs, self.eps, 1.0)
        self.log_belief = self.forget * self.log_belief + np.log(probs)
        self.log_belief -= self.log_belief.max()   # numerical stability
        return self.posterior()

    def posterior(self):
        p = np.exp(self.log_belief)
        return p / p.sum()

belief = TrackClassBelief(num_classes=3)   # person, pallet, other
for frame_probs in ([0.5, 0.4, 0.1], [0.7, 0.2, 0.1], [0.6, 0.3, 0.1]):
    post = belief.update(np.array(frame_probs))
print(post)   # posterior concentrates on class 0 as evidence accumulates
```

Additional temporal cues: motion (velocity distinguishes a moving person from a static mannequin), and hysteresis on class switching to prevent flicker.

### Integration With Navigation

#### Class-to-Behavior Policy

| Class | Costmap Treatment | Speed Policy | Behavior |
| --- | --- | --- | --- |
| Person | Lethal core, wide inflation | Strongly reduced within radius | Yield, wait, or pass at large margin |
| Forklift / vehicle | Lethal, very wide inflation | Reduced | Priority negotiation, wait at intersection |
| Pallet / rack | Lethal, standard inflation | Normal | Re-route |
| Cable / debris | Height-dependent cost | Reduced | Avoid; report to operator |
| Glass | Lethal | Normal | Add to persistent map |
| Unknown | Lethal, conservative inflation | Reduced | Avoid; log for labeling |

#### Nav2 Integration Concept

In ROS 2 with Nav2, classified obstacles typically enter navigation through one of two paths:

1. **Class-filtered observation sources**: only points from obstacle-classified clusters feed the obstacle or voxel layer.
2. **Custom costmap layer plugin**: subscribes to a classified-object message array (for example `vision_msgs/Detection3DArray`) and writes class-specific footprints and inflation into the costmap.

Nav2's Speed Filter (via costmap filters) and behavior trees can apply class-dependent speed limits and reactions.

**Example**

```python
import rclpy
from rclpy.node import Node
from vision_msgs.msg import Detection2DArray
from std_msgs.msg import Float32

CLASS_SPEED_LIMIT = {"person": 0.3, "forklift": 0.2, "unknown": 0.4}   # m/s, illustrative
DEFAULT_SPEED = 1.0

class ClassSpeedGovernor(Node):
    def __init__(self):
        super().__init__("class_speed_governor")
        self.sub = self.create_subscription(
            Detection2DArray, "/obstacles/classified", self.cb, 10)
        self.pub = self.create_publisher(Float32, "/speed_limit", 10)

    def cb(self, msg):
        limit = DEFAULT_SPEED
        for det in msg.detections:
            if not det.results:
                continue
            hyp = det.results[0].hypothesis
            if hyp.score < 0.4:
                cls = "unknown"                      # low confidence -> conservative
            else:
                cls = hyp.class_id
            limit = min(limit, CLASS_SPEED_LIMIT.get(cls, DEFAULT_SPEED))
        self.pub.publish(Float32(data=limit))

def main():
    rclpy.init()
    rclpy.spin(ClassSpeedGovernor())

if __name__ == "__main__":
    main()
```

Message field names (such as `hypothesis.class_id`) vary between `vision_msgs` versions; verify against the installed distribution.

### Deployment and Optimization

#### Export

```python
import torch
model = build_model()
model.load_state_dict(torch.load("obstacle_cls.pt", map_location="cpu"))
model.eval()
dummy = torch.randn(1, 3, 160, 160)
torch.onnx.export(model, dummy, "obstacle_cls.onnx",
                  input_names=["image"], output_names=["logits"],
                  opset_version=17,
                  dynamic_axes={"image": {0: "batch"}, "logits": {0: "batch"}})
```

```bash
trtexec --onnx=obstacle_cls.onnx --saveEngine=obstacle_cls_fp16.engine --fp16
```

Command flags and supported operators vary by TensorRT version.

#### Optimization Techniques

- **Reduced precision** (FP16, INT8 with representative calibration data)
- **Quantization-aware training** when INT8 hurts rare-class accuracy
- **Pruning and knowledge distillation** from larger teachers
- **Batching multiple crops** in a single inference call
- **Cropping only regions of interest** instead of processing full frames
- **Asynchronous pipelines** to decouple sensor rate from inference rate

Typical AMR compute targets: NVIDIA Jetson Orin family, Intel iGPU/NPU via OpenVINO, Qualcomm robotics platforms, Hailo, and Coral accelerators.

#### Latency and Stopping Distance

$$t_{react} = t_{sensor} + t_{inference} + t_{tracking} + t_{planning} + t_{actuation}$$



$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2a}$$

Where the classifier output influences a speed decision, its latency contributes to $t_{react}$ and should be budgeted explicitly.

### Safety Architecture Considerations

- Deep learning classifiers are generally **not safety-rated**. Personnel-protection functions in industrial AMRs are typically provided by certified safety laser scanners and safety-rated controllers conforming to relevant standards (for example ISO 3691-4 and ISO 13849, with ML-specific guidance emerging such as ISO/PAS 8800 for road-vehicle AI) [Inference: applicability of specific standards depends on jurisdiction and application].
- Use the classifier to **increase caution** (slow down, widen margin) and to improve efficiency, while the geometric safety layer retains authority to stop.
- Design **fail-safe defaults**: on classifier timeout, low confidence, or sensor degradation, revert to conservative behavior.
- Add **runtime monitors**: latency watchdogs, input distribution checks, confidence drift monitoring.
- Maintain **traceability**: model version, dataset version, and evaluation report tied to each release.

### Domain Shift and Continuous Improvement

Performance degrades when lighting, camera pose, floor coverings, or cargo types change.

```mermaid
flowchart TD
    A[Fleet Robots] --> B[Log Hard Cases<br/>low confidence / disagreement / operator override]
    B --> C[Data Lake]
    C --> D[Active Learning Selection]
    D --> E[Annotation + Review]
    E --> F[Retrain / Fine-tune]
    F --> G[Regression + Slice Evaluation]
    G -->|pass| H[Shadow Mode on Robots]
    H --> I[Staged Rollout]
    I --> A
    G -->|fail| E
```

Techniques include test-time normalization updates, unsupervised domain adaptation, pseudo-label self-training, and simulation-based domain randomization. Shadow-mode deployment (running a new model without acting on its outputs) allows comparison against production before release.

### Failure Modes and Mitigations

| Failure Mode | Likely Cause | Mitigation |
| --- | --- | --- |
| Person classified as static object | Unusual pose, occlusion, vest camouflage | Targeted data; cost-sensitive loss; tracker motion cues |
| Glass or transparent obstacle missed | Camera and LiDAR both see through | Dedicated class; polarization or ultrasonic sensing; persistent map |
| Label flicker | Frame-level noise | Track-level fusion, hysteresis |
| Overconfident wrong predictions | Uncalibrated softmax, OOD input | Temperature scaling, OOD scores, unknown class |
| Sensor misalignment | Poor extrinsic calibration | Recalibration procedure, online consistency checks |
| Lens contamination | Dust, condensation | Self-diagnosis on image statistics, cleaning schedule |
| Latency spikes | Thermal throttling, shared GPU | Power-mode tuning, priority scheduling, monitoring |
| Dataset leakage in evaluation | Random frame split | Session or site-based splits |
| Adversarial or unusual patterns | Printed patterns, reflective clothing | Multimodal cross-checks, robustness testing |

The effectiveness of mitigations varies by sensor suite, environment, and model.

### Design Checklist

1. Define the class ontology and the behavior attached to each class.
2. Include an explicit unknown class and a conservative policy for it.
3. Collect data with the deployed sensors; split by session or site.
4. Choose a model that meets latency on target hardware (measure end-to-end).
5. Use cost-sensitive training and evaluate safety-critical recall per slice.
6. Calibrate confidence; add OOD detection.
7. Fuse over time with a tracker.
8. Keep an independent safety layer that does not depend on the learned model.
9. Monitor in production and close the fleet data loop.

### Conclusion

**Conclusion**

Deep learning for obstacle classification lets an AMR respond to obstacles according to their semantics rather than treating every object as an identical block. A reliable system combines an appropriate model (detector or candidate-then-classify), multimodal sensing, cost-sensitive and calibrated training, explicit handling of unknown objects, temporal fusion, and carefully designed class-to-behavior policies. Because classifiers can fail silently, they should augment, not replace, geometric and safety-rated sensing, and they should be supported by rigorous slice-based evaluation and a continuous data feedback loop.

**Related Topics**

- Semantic segmentation for dense scene understanding
- 2D and 3D object detection (YOLO, PointPillars, CenterPoint)
- Multi-object tracking and data association
- Human detection and pose/intent prediction
- Out-of-distribution detection and uncertainty estimation
- Camera-LiDAR sensor fusion
- Model quantization and edge deployment
- Nav2 custom costmap layers and behavior trees
- Safety standards for AMRs and machine learning assurance
- Synthetic data generation and sim-to-real transfer
- Active learning and fleet data engines
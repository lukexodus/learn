## Semantic Segmentation


Semantic segmentation is the dense perception task of assigning a class label to every pixel (or every 3D point) in a sensor observation. For Autonomous Mobile Robots (AMRs), it converts raw camera images, depth images, or LiDAR scans into a structured understanding of the scene: which regions are floor, wall, pallet, person, forklift, door, or obstacle. This representation feeds traversability estimation, costmap generation, semantic mapping, and safety logic.

### Problem Definition

Given an input $I \in \mathbb{R}^{H \times W \times C}$, a segmentation model produces a label map $\hat{Y} \in \{1, \dots, K\}^{H \times W}$, where $K$ is the number of semantic classes. Internally, the network outputs per-pixel class logits $Z \in \mathbb{R}^{H \times W \times K}$, and the label is:

$$\hat{y}_{i,j} = \arg\max_{k} \; \text{softmax}(z_{i,j})_k$$

**Key Points**

- **Semantic segmentation** labels every pixel by class but does not separate individual instances of the same class (two adjacent pallets share one label).
- **Instance segmentation** separates individual objects of "countable" classes (things), such as each person or pallet.
- **Panoptic segmentation** unifies both: "stuff" classes (floor, wall, sky) receive semantic labels, and "thing" classes (person, forklift) receive semantic and instance labels.
- Compared with object detection (bounding boxes), segmentation gives precise free-space and boundary geometry, which matters for navigation in tight aisles.

### Role in the AMR Perception Stack

```mermaid
flowchart LR
    A[RGB / RGB-D Camera] --> B[Preprocessing<br/>resize, normalize, undistort]
    L[3D LiDAR] --> B2[Range image / voxel / point input]
    B --> C[Segmentation Network]
    B2 --> C2[LiDAR Segmentation Network]
    C --> D[Per-pixel Class Map + Confidence]
    C2 --> D2[Per-point Class Labels]
    D --> E[Depth Projection<br/>pixel to 3D point]
    D2 --> E
    E --> F[Semantic Point Cloud]
    F --> G[Semantic Costmap Layer]
    F --> H[Semantic Map / Voxel Grid]
    G --> I[Local & Global Planner]
    H --> J[Localization / Relocalization]
    D --> K[Safety Monitor<br/>person / forklift zones]
```

Typical downstream consumers:

- **Costmap layers**: floor is free, person is high-cost or a keep-out zone, glass or reflective surfaces are lethal.
- **Traversability analysis**: distinguish ramps, carpet, gravel, curbs, and wet floor.
- **Semantic mapping**: persistent labeled maps that support task-level queries ("go to the charging station").
- **Behavior selection**: reduced speed near humans, different behavior at doors or elevators.

### Task Taxonomy and Common Class Sets

| Environment | Typical Classes |
| --- | --- |
| Warehouse / factory | floor, wall, rack, pallet, box, person, forklift, AMR, door, marking line, cable |
| Hospital / office | floor, wall, door, elevator, person, bed, chair, table, glass |
| Outdoor delivery | road, sidewalk, crosswalk, curb, grass, vehicle, pedestrian, bicycle, vegetation |
| Agriculture | crop, weed, soil, row, obstacle, sky |

Well-known public datasets that AMR practitioners use for pretraining or benchmarking include Cityscapes, ADE20K, COCO-Stuff, NYU Depth v2, ScanNet, SUN RGB-D (indoor RGB-D), SemanticKITTI, nuScenes-lidarseg, and RELLIS-3D / RUGD (off-road). Indoor industrial classes are seldom covered, so custom data is usually required.

### Core Architectural Concepts

**Encoder-decoder design.** An encoder (backbone) progressively downsamples the input to extract increasingly abstract features; a decoder recovers spatial resolution to produce dense predictions.

**Receptive field and context.** Pixel-level decisions need global context (a gray region is "floor" or "wall" depending on surroundings). Techniques to enlarge context include dilated (atrous) convolutions, pyramid pooling, and self-attention.

**Skip connections.** Feature maps from early encoder layers are fused into the decoder to preserve fine spatial detail such as object boundaries.

**Upsampling methods.** Bilinear interpolation, transposed convolution, and pixel shuffle (sub-pixel convolution) are the most common.

```mermaid
flowchart TD
    IN[Input Image H x W x 3] --> E1[Encoder Stage 1<br/>H/2]
    E1 --> E2[Encoder Stage 2<br/>H/4]
    E2 --> E3[Encoder Stage 3<br/>H/8]
    E3 --> E4[Encoder Stage 4<br/>H/16]
    E4 --> CTX[Context Module<br/>ASPP / PPM / Attention]
    CTX --> D3[Decoder Stage<br/>upsample + fuse]
    E3 -.skip.-> D3
    D3 --> D2[Decoder Stage<br/>upsample + fuse]
    E2 -.skip.-> D2
    D2 --> D1[Decoder Stage<br/>upsample + fuse]
    E1 -.skip.-> D1
    D1 --> OUT[Logits H x W x K]
    OUT --> ARG[Argmax to Label Map]
```

### Major Model Families

#### Fully Convolutional Networks (FCN)

FCN replaced fully connected classification heads with convolutions, enabling arbitrary input sizes and dense output. It established the encoder + upsampling + skip-fusion paradigm. Coarse outputs are a limitation.

#### U-Net and Variants

U-Net uses a symmetric encoder-decoder with concatenating skip connections at every scale. It trains well on small datasets, which suits custom AMR site data. Variants include U-Net++ and Attention U-Net.

#### DeepLab Family (v1 to v3+)

Uses atrous convolution and **Atrous Spatial Pyramid Pooling (ASPP)** to capture multi-scale context without losing resolution. DeepLabv3+ adds a light decoder for improved boundaries. It is accurate but relatively heavy for low-power embedded compute.

#### Real-Time Networks

For AMRs, latency is often more important than peak accuracy. Representative real-time architectures:

- **ENet**: early efficient design using asymmetric and dilated bottlenecks.
- **BiSeNet / BiSeNetV2**: two-path design with a spatial path for detail and a context path for semantics.
- **Fast-SCNN**: shared early downsampling with separate global and detail branches.
- **DDRNet, PIDNet, STDC**: efficient dual-resolution and detail-guided real-time models.
- **SegFormer (MiT-B0 to B5)**: hierarchical transformer encoder with a lightweight all-MLP decoder; smaller variants are viable on edge accelerators.
- **MobileNet / EfficientNet backbones with LR-ASPP or DeepLab heads**: common trade-off for embedded use.

#### Transformer and Foundation Models

- **SETR, Segmenter, Mask2Former, OneFormer**: transformer-based approaches; Mask2Former and OneFormer handle semantic, instance, and panoptic tasks with a unified architecture.
- **Segment Anything (SAM) and successors**: promptable, class-agnostic mask generators. They are typically too heavy for onboard real-time use, but are useful for **offline auto-labeling** of AMR datasets (often paired with an open-vocabulary detector or classifier to assign classes).
- **Open-vocabulary segmentation** (CLIP-based methods such as LSeg, OpenSeg, and similar) allows text-defined classes without retraining, at higher compute cost and typically lower accuracy on specialized classes [Inference: accuracy on niche industrial classes varies widely by model and site].

#### RGB-D and Multimodal Segmentation

Depth provides geometric cues that resolve appearance ambiguities (a painted floor line versus a real step). Common fusion strategies:

- **Early fusion**: stack depth (or HHA encoding) as extra input channels.
- **Mid-level fusion**: separate encoders per modality with feature fusion (e.g., ESANet, SA-Gate, CMX).
- **Late fusion**: merge per-modality predictions.

#### LiDAR and Point Cloud Segmentation

| Representation | Example Methods | Notes |
| --- | --- | --- |
| Point-based | PointNet, PointNet++, KPConv | Operates directly on points; costly on large scans |
| Range image (spherical projection) | RangeNet++, SalsaNext, CENet | Fast; 2D CNNs; suffers from projection artifacts |
| Voxel / sparse convolution | MinkUNet, SPVNAS, Cylinder3D | Strong accuracy; needs sparse conv libraries |
| Bird's-eye view | PolarNet | Good for planar navigation contexts |

LiDAR segmentation gives direct metric positions and works in lighting conditions where cameras fail, but has sparser semantic texture cues.

### Loss Functions

**Pixel-wise cross-entropy**

$$\mathcal{L}_{CE} = -\frac{1}{N}\sum_{i=1}^{N}\sum_{k=1}^{K} y_{i,k}\log p_{i,k}$$

where $N$ is the number of pixels, $y_{i,k}$ is the one-hot ground truth, and $p_{i,k}$ is the predicted probability.

**Weighted cross-entropy** compensates for class imbalance (floor pixels vastly outnumber cable or person pixels) by scaling each class with a weight $w_k$.

**Focal loss** down-weights easy examples:

$$\mathcal{L}_{focal} = -\alpha_k (1-p_k)^{\gamma}\log p_k$$

**Dice loss** optimizes region overlap directly:

$$\mathcal{L}_{Dice} = 1 - \frac{2\sum_i p_i g_i}{\sum_i p_i + \sum_i g_i}$$

**Lovász-Softmax** is a surrogate for optimizing IoU directly.

**OHEM (Online Hard Example Mining)** backpropagates only through the hardest pixels, which often improves thin-structure performance.

In practice, a combination such as cross-entropy plus Dice, or cross-entropy with class weights, is common.

### Evaluation Metrics

Let $TP_k$, $FP_k$, and $FN_k$ denote true positives, false positives, and false negatives for class $k$.

$$\text{IoU}_k = \frac{TP_k}{TP_k + FP_k + FN_k}$$



$$\text{mIoU} = \frac{1}{K}\sum_{k=1}^{K}\text{IoU}_k$$

Other metrics:

- **Pixel accuracy**: fraction of correctly labeled pixels (dominated by large classes; can be misleading).
- **Mean class accuracy**: average per-class recall.
- **Frequency-weighted IoU**.
- **Boundary metrics** (Boundary IoU, F-score at a tolerance): important for tight-clearance navigation.
- **Expected Calibration Error (ECE)**: measures whether confidence matches accuracy.

**AMR-specific evaluation guidance.** Aggregate mIoU can hide critical failures. Report per-class IoU and recall for safety-critical classes (person, forklift, drop-off/cliff, glass), and evaluate per-distance-band performance, since a missed person at 2 m matters more than at 20 m.

### Data Pipeline for AMRs

#### Data Collection

- Capture on the actual robot sensors at the mounting height and field of view used in deployment.
- Cover lighting variation (skylights, night shifts, reflections), floor types, clutter states, and seasonal changes in the layout.
- Include rare but critical events (people crouching, partially occluded pallets, wrapped objects, spilled liquids).

#### Annotation

- Tools: CVAT, Label Studio, Supervisely, LabelMe, or commercial platforms.
- Use model-assisted labeling: a foundation model proposes masks and annotators correct them.
- Define a clear **labeling guideline** (ontology, ambiguous-region policy, an explicit "ignore" label such as index 255).
- Maintain inter-annotator agreement checks.

#### Augmentation

- Geometric: random scaling, cropping, horizontal flip (careful if left/right semantics matter), small rotations.
- Photometric: brightness, contrast, gamma, color jitter, noise, blur, motion blur.
- Sensor-specific: simulated lens flare, rolling-shutter effects, depth dropout, and LiDAR intensity noise.
- Copy-paste augmentation of rare classes.
- Synthetic data from simulators (Isaac Sim, Gazebo, Unity, CARLA) with domain randomization.

#### Dataset Splitting

Split by **site, session, or time** rather than randomly by frame, because consecutive video frames are nearly identical and random splits leak information and inflate metrics.

### Practical Example: Training a Real-Time Model in PyTorch

**Example**

The following minimal example trains a lightweight DeepLabV3 model with a MobileNetV3 backbone (from `torchvision`) on a custom warehouse dataset. Directory names and class counts are illustrative.

```python
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import Dataset, DataLoader
from torchvision.models.segmentation import lraspp_mobilenet_v3_large
import torchvision.transforms.functional as TF
from PIL import Image
import numpy as np
import os

NUM_CLASSES = 8          # e.g. floor, wall, rack, pallet, person, forklift, door, other
IGNORE_INDEX = 255

class WarehouseSegDataset(Dataset):
    def __init__(self, root, split="train", size=(384, 640)):
        self.img_dir = os.path.join(root, split, "images")
        self.msk_dir = os.path.join(root, split, "masks")
        self.files = sorted(os.listdir(self.img_dir))
        self.size = size
        self.train = split == "train"

    def __len__(self):
        return len(self.files)

    def __getitem__(self, idx):
        name = self.files[idx]
        img = Image.open(os.path.join(self.img_dir, name)).convert("RGB")
        msk = Image.open(os.path.join(self.msk_dir, name.replace(".jpg", ".png")))

        img = TF.resize(img, self.size, interpolation=TF.InterpolationMode.BILINEAR)
        msk = TF.resize(msk, self.size, interpolation=TF.InterpolationMode.NEAREST)

        if self.train:
            if torch.rand(1) < 0.5:
                img, msk = TF.hflip(img), TF.hflip(msk)
            img = TF.adjust_brightness(img, 0.7 + 0.6 * torch.rand(1).item())
            img = TF.adjust_contrast(img, 0.7 + 0.6 * torch.rand(1).item())

        img = TF.to_tensor(img)
        img = TF.normalize(img, mean=[0.485, 0.456, 0.406],
                                std=[0.229, 0.224, 0.225])
        msk = torch.from_numpy(np.array(msk, dtype=np.int64))
        return img, msk

def build_model():
    model = lraspp_mobilenet_v3_large(weights=None, weights_backbone="DEFAULT",
                                      num_classes=NUM_CLASSES)
    return model

@torch.no_grad()
def evaluate(model, loader, device):
    model.eval()
    conf = torch.zeros(NUM_CLASSES, NUM_CLASSES, dtype=torch.long, device=device)
    for img, msk in loader:
        img, msk = img.to(device), msk.to(device)
        pred = model(img)["out"].argmax(1)
        valid = msk != IGNORE_INDEX
        idx = msk[valid] * NUM_CLASSES + pred[valid]
        conf += torch.bincount(idx, minlength=NUM_CLASSES**2).view(NUM_CLASSES, NUM_CLASSES)
    tp = conf.diag().float()
    fp = conf.sum(0).float() - tp
    fn = conf.sum(1).float() - tp
    iou = tp / (tp + fp + fn).clamp(min=1)
    return iou.cpu().numpy(), iou.mean().item()

def train(root, epochs=30, bs=8, lr=1e-3):
    device = "cuda" if torch.cuda.is_available() else "cpu"
    train_ds = WarehouseSegDataset(root, "train")
    val_ds = WarehouseSegDataset(root, "val")
    train_dl = DataLoader(train_ds, bs, shuffle=True, num_workers=4, drop_last=True)
    val_dl = DataLoader(val_ds, bs, num_workers=4)

    model = build_model().to(device)
    # Optional class weights to counter imbalance (values are illustrative)
    weights = torch.tensor([1, 1, 1.5, 2, 4, 4, 2, 1], dtype=torch.float, device=device)
    criterion = nn.CrossEntropyLoss(weight=weights, ignore_index=IGNORE_INDEX)
    optim = torch.optim.AdamW(model.parameters(), lr=lr, weight_decay=1e-4)
    sched = torch.optim.lr_scheduler.OneCycleLR(
        optim, max_lr=lr, total_steps=epochs * len(train_dl))
    scaler = torch.cuda.amp.GradScaler(enabled=(device == "cuda"))

    for ep in range(epochs):
        model.train()
        for img, msk in train_dl:
            img, msk = img.to(device), msk.to(device)
            with torch.autocast(device_type=device, enabled=(device == "cuda")):
                out = model(img)["out"]
                loss = criterion(out, msk)
            optim.zero_grad(set_to_none=True)
            scaler.scale(loss).backward()
            scaler.step(optim)
            scaler.update()
            sched.step()
        per_class, miou = evaluate(model, val_dl, device)
        print(f"epoch {ep+1:02d}  loss {loss.item():.3f}  mIoU {miou:.3f}")
    torch.save(model.state_dict(), "amr_seg.pt")

if __name__ == "__main__":
    train("/data/warehouse_seg")
```

**Output**

Representative console output (values illustrative; actual results depend on data and hardware):

```text
epoch 01  loss 0.912  mIoU 0.412
epoch 10  loss 0.401  mIoU 0.655
epoch 30  loss 0.228  mIoU 0.742
```

### Deployment on AMR Hardware

#### Export and Optimization

```python
import torch
model = build_model()
model.load_state_dict(torch.load("amr_seg.pt", map_location="cpu"))
model.eval()

class Wrapper(torch.nn.Module):
    def __init__(self, m): super().__init__(); self.m = m
    def forward(self, x): return self.m(x)["out"]

dummy = torch.randn(1, 3, 384, 640)
torch.onnx.export(Wrapper(model), dummy, "amr_seg.onnx",
                  input_names=["image"], output_names=["logits"],
                  opset_version=17,
                  dynamic_axes=None)
```

Then build an optimized engine (command availability and flags vary by TensorRT version):

```bash
trtexec --onnx=amr_seg.onnx --saveEngine=amr_seg_fp16.engine --fp16
```

**Optimization techniques**

- **Reduced precision**: FP16 and INT8 (INT8 requires calibration data representative of deployment scenes).
- **Quantization-aware training** when post-training quantization degrades small-class accuracy.
- **Pruning and knowledge distillation** from a larger teacher.
- **Input resolution reduction** or region-of-interest cropping (e.g., ignore the sky or ceiling).
- **Frame skipping with temporal propagation** (optical flow or feature warping) for high frame rates.

Common AMR compute platforms include NVIDIA Jetson (Orin family), Qualcomm robotics platforms, Intel iGPU/NPU with OpenVINO, Google Coral (Edge TPU), and Hailo accelerators. Supported operators differ per runtime; validate that all layers (e.g., specific interpolation modes) are supported before committing to an architecture [Inference: operator coverage changes across runtime versions].

#### Latency Budget

A rough design relationship for reactive obstacle avoidance:

$$t_{stop} = t_{sensor} + t_{inference} + t_{planning} + t_{actuation}$$

The stopping distance at speed $v$ with deceleration $a$ is:

$$d_{stop} = v \cdot t_{stop} + \frac{v^2}{2a}$$

Reducing $t_{inference}$ directly reduces the reaction distance. Semantic segmentation is generally used for **navigation-quality perception**, not as the sole safety-rated obstacle detector; certified safety scanners (safety LiDAR) remain the primary protective layer in industrial AMRs.

### ROS 2 Integration

A typical node subscribes to an image (and optionally depth and camera info), runs inference, and publishes a label image plus a colorized overlay.

**Example**

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Image
from cv_bridge import CvBridge
import numpy as np
import onnxruntime as ort
import cv2

class SegmentationNode(Node):
    def __init__(self):
        super().__init__("semantic_segmentation")
        self.bridge = CvBridge()
        self.sess = ort.InferenceSession(
            "amr_seg.onnx",
            providers=["CUDAExecutionProvider", "CPUExecutionProvider"])
        self.mean = np.array([0.485, 0.456, 0.406], np.float32)
        self.std = np.array([0.229, 0.224, 0.225], np.float32)
        self.palette = np.random.RandomState(0).randint(0, 255, (256, 3), np.uint8)

        self.sub = self.create_subscription(Image, "/camera/color/image_raw",
                                            self.cb, 1)
        self.pub_label = self.create_publisher(Image, "/segmentation/label", 1)
        self.pub_vis = self.create_publisher(Image, "/segmentation/overlay", 1)

    def cb(self, msg):
        bgr = self.bridge.imgmsg_to_cv2(msg, "bgr8")
        h0, w0 = bgr.shape[:2]
        rgb = cv2.cvtColor(cv2.resize(bgr, (640, 384)), cv2.COLOR_BGR2RGB)
        x = (rgb.astype(np.float32) / 255.0 - self.mean) / self.std
        x = x.transpose(2, 0, 1)[None]

        logits = self.sess.run(None, {"image": x})[0]        # 1 x K x 384 x 640
        label = logits.argmax(1)[0].astype(np.uint8)
        label = cv2.resize(label, (w0, h0), interpolation=cv2.INTER_NEAREST)

        out = self.bridge.cv2_to_imgmsg(label, "mono8")
        out.header = msg.header                               # preserve timestamp + frame
        self.pub_label.publish(out)

        vis = cv2.addWeighted(bgr, 0.6, self.palette[label], 0.4, 0)
        vis_msg = self.bridge.cv2_to_imgmsg(vis, "bgr8")
        vis_msg.header = msg.header
        self.pub_vis.publish(vis_msg)

def main():
    rclpy.init()
    rclpy.spin(SegmentationNode())

if __name__ == "__main__":
    main()
```

**Key Points**

- Always copy the input `header` (stamp and `frame_id`) to the output so TF lookups and time synchronization remain correct.
- Use `INTER_NEAREST` when resizing label maps; interpolating class indices produces invalid labels.
- Use `qos_profile_sensor_data` (best-effort QoS) for camera topics when matching driver QoS settings.
- Consider running inference in a separate thread or composable node to avoid blocking the executor.

### Lifting 2D Segmentation into 3D

To use segmentation for navigation, pixel labels must be projected into metric space using depth and calibration.

For a pixel $(u, v)$ with depth $d$ and intrinsics $K$:

$$\mathbf{p}_{cam} = d \cdot K^{-1}\begin{bmatrix}u \\ v \\ 1\end{bmatrix}$$



$$\mathbf{p}_{base} = {}^{base}T_{cam}\,\mathbf{p}_{cam}$$

**Example**

```python
import numpy as np

def label_to_semantic_points(label, depth, K, T_base_cam, depth_scale=1e-3,
                             min_z=0.2, max_z=8.0):
    """Return Nx4 array [x, y, z, class_id] in the robot base frame."""
    h, w = depth.shape
    v, u = np.mgrid[0:h, 0:w]
    z = depth.astype(np.float32) * depth_scale
    valid = (z > min_z) & (z < max_z)

    x = (u - K[0, 2]) * z / K[0, 0]
    y = (v - K[1, 2]) * z / K[1, 1]
    pts_cam = np.stack([x, y, z, np.ones_like(z)], axis=-1)[valid]   # N x 4

    pts_base = (T_base_cam @ pts_cam.T).T[:, :3]
    cls = label[valid].astype(np.float32)[:, None]
    return np.hstack([pts_base, cls])
```

Requirements for correct projection:

- **Depth-to-label alignment**: if the depth and color cameras differ, register depth to the color frame first.
- **Accurate extrinsics** (camera-to-base calibration); a small rotation error causes large lateral errors at range.
- **Time synchronization** between image, depth, and robot pose, especially at higher speeds.

### Integrating Semantics into Navigation

#### Semantic Costmap Layer

Map each class to a traversal cost or a lethal/keep-out designation:

| Class | Cost Policy |
| --- | --- |
| Floor (dry, marked lane) | Free / low cost |
| Floor (wet / spill) | High cost or inflate |
| Person | Lethal + large inflation radius, speed limit |
| Forklift | Lethal + very large inflation radius |
| Glass / mirror | Lethal (LiDAR may miss it) |
| Pallet, rack | Lethal |
| Cable / small debris | Class-dependent height and cost |
| Door | Special behavior (wait, request open) |

With Nav2, this is typically implemented as a custom costmap layer plugin (or a pointcloud/observation source that already contains only obstacle-classified points), with per-class inflation policies.

```mermaid
flowchart LR
    SEG[Segmentation Node] --> PROJ[3D Projection<br/>label + depth]
    PROJ --> FILT[Class Filter<br/>drivable vs obstacle]
    FILT --> OBS[Obstacle Points<br/>PointCloud2]
    FILT --> POLICY[Class-to-Cost Policy]
    OBS --> LCM[Local Costmap<br/>Obstacle/Voxel Layer]
    POLICY --> SEMLAYER[Semantic Layer Plugin]
    SEMLAYER --> LCM
    LCM --> CTRL[Controller<br/>e.g. DWB / MPPI]
    SEMLAYER --> GCM[Global Costmap]
    GCM --> PLAN[Global Planner]
```

#### Probabilistic Semantic Fusion

Single-frame predictions are noisy. Fuse them over time in a voxel or grid map using a Bayesian update for each cell's class distribution:

$$P(c \mid z_{1:t}) \propto P(z_t \mid c)\,P(c \mid z_{1:t-1})$$

A common practical form accumulates log-probabilities:

$$\ell_t(c) = \ell_{t-1}(c) + \log p_t(c)$$

with clamping and normalization to avoid overconfidence. Class-specific decay is useful: static classes (walls, racks) persist, whereas dynamic classes (people, AMRs) should decay rapidly.

#### Semantic Localization and Mapping

Segmentation improves SLAM and localization by:

- **Masking dynamic objects** (people, vehicles) before feature extraction so they do not corrupt visual odometry or map building.
- **Semantic landmarks** (doors, pillars, signage) for data association.
- **Semantic loop closure** consistency checks.
- **Semantic map layers** stored with the occupancy map for task-level goals.

### Uncertainty, Calibration, and Reliability

Segmentation models can be confidently wrong, particularly on out-of-distribution (OOD) objects such as unfamiliar cargo or protective covers.

- **Softmax confidence / entropy**: per-pixel entropy $H = -\sum_k p_k \log p_k$ highlights uncertain regions.
- **Monte Carlo Dropout** and **deep ensembles**: approximate epistemic uncertainty at higher compute cost.
- **Temperature scaling**: simple post-hoc calibration of logits.
- **OOD / anomaly segmentation**: detecting "unknown obstacle" pixels (e.g., using energy scores or reconstruction-based methods) is important for navigation safety.
- **Conservative fallback policy**: treat low-confidence pixels as non-traversable, or fall back to geometry-only obstacle detection (LiDAR or depth-based).

**Key Points**

- Never rely on segmentation as the single source of truth for collision avoidance; combine with geometric sensing.
- Define behavior for "unknown" class explicitly.
- Log low-confidence frames for later labeling (active learning).

### Domain Shift and Continual Improvement

AMRs operate in changing environments, so performance degrades when lighting, layout, or camera position changes.

| Technique | Purpose |
| --- | --- |
| Domain randomization (simulation) | Robustness to appearance variation |
| Unsupervised domain adaptation | Adapt to new site without labels |
| Test-time adaptation | Update normalization statistics online |
| Self-training with pseudo-labels | Leverage unlabeled fleet data |
| Active learning | Select the most informative frames to label |
| Fleet data loop | Collect hard cases from robots, retrain, redeploy |

```mermaid
flowchart TD
    A[Fleet Deployment] --> B[On-robot Logging<br/>low-confidence & disagreement frames]
    B --> C[Upload to Data Lake]
    C --> D[Auto-label with Large Model<br/>+ Human Review]
    D --> E[Retrain / Fine-tune]
    E --> F[Offline Evaluation<br/>per-class + regression suite]
    F -->|Pass| G[Staged Rollout / Shadow Mode]
    F -->|Fail| D
    G --> A
```

### Temporal Consistency

Frame-by-frame prediction can flicker. Options:

- **Exponential moving average** of per-pixel probabilities after motion compensation.
- **Optical-flow-based label propagation**.
- **Video segmentation networks** with temporal memory.
- **Map-level fusion** (as described in Probabilistic Semantic Fusion) using robot odometry to associate observations.

### Common Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Floor vs. floor marking confusion | Painted lines resemble walls or obstacles | Include depth channel; add marking-line class |
| Reflective floor errors | Specular highlights, mirrored objects | Photometric augmentation; polarization filters; depth cross-check |
| Missed thin objects | Cables, poles, forks | Higher input resolution; boundary-aware loss; OHEM; LiDAR fusion |
| Person misclassified when crouching or partially occluded | Data bias to upright poses | Targeted data collection; copy-paste augmentation |
| Night or low-light degradation | Sensor noise | Infrared or thermal camera; exposure control; LiDAR fusion |
| Latency spikes | Thermal throttling, shared GPU | Power-mode tuning; priority scheduling; monitoring |
| Label noise at boundaries | Annotation inconsistency | Ignore-index band around boundaries; label refinement |
| Class imbalance | Rare classes underrepresented | Weighted loss; resampling; focal loss |

Behavior of these failure modes and mitigation effectiveness may vary by sensor, environment, and model.

### Benchmarking and Selection Guidance

When choosing a model for an AMR, evaluate on target hardware with representative data:

1. Measure end-to-end latency (preprocessing + inference + postprocessing), not only network forward time.
2. Report memory footprint and sustained (thermal-throttled) frame rate.
3. Compare per-class IoU on safety-critical classes.
4. Test robustness with corrupted inputs (noise, blur, exposure changes, lens dirt).
5. Verify quantized model accuracy against the FP32 baseline.

A general heuristic: start with a pretrained real-time backbone (MobileNet, EfficientNet, or SegFormer-B0/B1), fine-tune on site data, and only move to larger models if class-level metrics justify the compute [Inference: the optimal trade-off depends on hardware and requirements].

### Tooling Reference

| Category | Tools |
| --- | --- |
| Frameworks | PyTorch, TensorFlow, MMSegmentation, Detectron2, Hugging Face Transformers, segmentation_models.pytorch |
| Annotation | CVAT, Label Studio, Supervisely, Labelbox |
| Export / Runtime | ONNX, ONNX Runtime, TensorRT, OpenVINO, TFLite |
| Simulation | NVIDIA Isaac Sim, Gazebo, Unity, CARLA |
| ROS integration | `cv_bridge`, `image_transport`, Nav2 costmap plugins, `vision_msgs` |
| Experiment tracking | Weights & Biases, MLflow, TensorBoard |

### Conclusion

**Conclusion**

Semantic segmentation gives AMRs dense, class-aware scene understanding that geometry alone cannot provide. Effective deployment requires more than a good model: it demands representative data, appropriate loss and metric choices, optimization for embedded hardware, correct 2D-to-3D projection, careful integration into costmaps and maps, calibrated uncertainty, and a safety architecture that does not depend on segmentation alone. A continuous fleet data loop keeps the system reliable as environments evolve.

**Related Topics**

- Instance and panoptic segmentation
- Open-vocabulary and foundation-model-based segmentation
- 3D LiDAR semantic segmentation (SemanticKITTI-style pipelines)
- Semantic SLAM and semantic mapping
- Traversability estimation
- Uncertainty estimation and out-of-distribution detection
- Model quantization and edge deployment (TensorRT, ONNX Runtime)
- Sensor fusion for camera-LiDAR perception
- Active learning and fleet data engines
- Sim-to-real transfer with synthetic data
- Nav2 custom costmap layers
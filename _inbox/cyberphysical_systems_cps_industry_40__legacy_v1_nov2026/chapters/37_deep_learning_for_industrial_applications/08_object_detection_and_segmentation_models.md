## Object Detection and Segmentation Models


In Cyber-Physical Systems (CPS) and Industry 4.0, cameras are among the richest sensors. They turn physical state (part presence, surface condition, pose, worker position, material flow) into pixels that feed digital decisions. **Object detection** models predict *what* is in an image and *where* (usually as bounding boxes). **Segmentation** models predict *which pixels* belong to which class or object instance. Together they underpin automated optical inspection (AOI), robotic bin picking, safety monitoring, logistics, and digital-twin synchronization.

**Key Points**

- **Detection** returns boxes, class labels and confidence scores. **Semantic segmentation** labels every pixel by class. **Instance segmentation** separates individual objects with per-object masks. **Panoptic segmentation** unifies both.
- Boxes suit countable, compact objects (parts, pallets, helmets). Masks suit thin, elongated, irregular or measurement-critical targets (cracks, scratches, weld seams, spills), because a box around a diagonal crack is mostly background.
- Architecture families: two-stage (Faster/Mask R-CNN), one-stage (SSD, RetinaNet, YOLO), anchor-free (FCOS, CenterNet), transformer-based (DETR family), encoder-decoder segmenters (U-Net, DeepLab, SegFormer), universal segmenters (Mask2Former) and promptable foundation models (Segment Anything).
- Industrial success depends at least as much on **optics and lighting, data strategy, evaluation protocol and deployment latency** as on the model choice.
- Defect examples are scarce, so unsupervised **anomaly segmentation** (for example PatchCore) often complements supervised detectors.
- Camera-based detection is **decision support** unless validated as part of a certified safety function.

---

### Task Taxonomy

| Task | Output | Granularity | Typical Industrial Use |
| --- | --- | --- | --- |
| Image classification | One label per image | Image | Pass/fail on a cropped part |
| Object detection | Boxes, classes, scores | Object (coarse) | Part counting, PPE detection, pallet detection |
| Oriented detection (OBB) | Rotated boxes | Object (angle-aware) | Parts at arbitrary rotation, shipping containers |
| Semantic segmentation | Class per pixel | Pixel | Weld seam, coating coverage, corrosion area |
| Instance segmentation | Mask per object | Pixel and object | Bin picking, overlapping parts, individual defect measurement |
| Panoptic segmentation | Stuff classes plus instance masks | Pixel and object | Scene understanding for mobile robots |
| Keypoint / pose estimation | Landmarks per object | Point | Worker ergonomics, part alignment |
| Anomaly detection / segmentation | Anomaly score map | Pixel | Defects with few or no labeled examples |
| 3D detection / 6D pose | 3D boxes or pose | Object in 3D | Robot grasping from RGB-D or point clouds |
| Tracking | Identity over time | Object across frames | Conveyor counting, flow analysis |

---

### Representations and Core Quantities

**Bounding box formats**

- `xyxy`: $(x_1, y_1, x_2, y_2)$ corners, in pixels.
- `xywh`: top-left corner plus width and height (COCO convention).
- `cxcywh` normalized: center and size divided by image width and height (YOLO label convention).
- Image coordinates have the origin at the top-left, with $y$ increasing downward.

**Mask formats**: dense binary arrays $M \in \{0,1\}^{H \times W}$, polygons (lists of vertices, compact for annotation), and run-length encoding (RLE, compact for storage in COCO-style files).

**Intersection over Union (IoU)** measures overlap between a predicted region $A$ and a ground-truth region $B$:

$$\text{IoU}(A, B) = \frac{|A \cap B|}{|A \cup B|}$$

Variants add geometric terms so the loss gives a gradient even for non-overlapping boxes. Let $C$ be the smallest box enclosing both boxes, $\rho$ the distance between box centers, and $c$ the diagonal length of $C$:

$$\text{GIoU} = \text{IoU} - \frac{|C \setminus (A \cup B)|}{|C|}, \qquad \text{DIoU} = \text{IoU} - \frac{\rho^2(b, b^{gt})}{c^2}$$



$$\text{CIoU} = \text{IoU} - \frac{\rho^2(b, b^{gt})}{c^2} - \alpha v, \quad v = \frac{4}{\pi^2}\left(\arctan\frac{w^{gt}}{h^{gt}} - \arctan\frac{w}{h}\right)^2, \quad \alpha = \frac{v}{(1 - \text{IoU}) + v}$$

**Small-object sensitivity.** IoU is harsh on tiny targets. A $6 \times 6$ px box shifted by only 2 px horizontally has overlap $4 \times 6 = 24$ and union $36 + 36 - 24 = 48$, so $\text{IoU} = 0.5$. For small-defect inspection, a strict IoU threshold can therefore penalize predictions that are operationally fine.

---

### Anatomy of a Detector or Segmenter

Most modern models share four stages:

1. **Backbone**: a convolutional or transformer network (ResNet, ConvNeXt, EfficientNet, MobileNet, CSP-style networks, Swin, ViT) that extracts hierarchical feature maps.
2. **Neck**: fuses multi-scale features. A **Feature Pyramid Network (FPN)** combines deep semantic features with shallow high-resolution features (outputs commonly labeled P3/P4/P5 at strides 8/16/32). PANet and BiFPN add bottom-up or weighted fusion paths.
3. **Head**: task-specific predictors for class scores, box regression and, for segmentation, mask logits or mask coefficients.
4. **Post-processing**: confidence thresholding and duplicate suppression (Non-Maximum Suppression, NMS), or none in end-to-end set-prediction models.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 280" width="800" height="280" role="img" aria-label="Detector and segmenter anatomy (svg_diagram)">
<title>Detector and Segmenter Anatomy (svg_diagram)</title>
<rect width="800" height="280" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="30" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Detector and Segmenter Anatomy (svg_diagram)</text>
<rect x="20" y="90" width="110" height="90" rx="8" fill="#e8e8e8" stroke="#666666" stroke-width="2" />
<text x="75" y="130" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Input image</text>
<text x="75" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">H x W x 3</text>
<rect x="170" y="90" width="120" height="90" rx="8" fill="#cfe8ff" stroke="#2a6fb0" stroke-width="2" />
<text x="230" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Backbone</text>
<text x="230" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Feature extraction</text>
<text x="230" y="161" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(CNN or ViT)</text>
<rect x="330" y="90" width="140" height="90" rx="8" fill="#d8f5d0" stroke="#3a8a2a" stroke-width="2" />
<text x="400" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Neck</text>
<text x="400" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Multi-scale fusion (FPN)</text>
<text x="400" y="161" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P3 / P4 / P5</text>
<rect x="510" y="90" width="130" height="90" rx="8" fill="#ffe6b3" stroke="#b07a1a" stroke-width="2" />
<text x="575" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Head</text>
<text x="575" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Class + box</text>
<text x="575" y="161" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(+ mask)</text>
<rect x="680" y="90" width="100" height="90" rx="8" fill="#ffd1d1" stroke="#b03a3a" stroke-width="2" />
<text x="730" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Post-process</text>
<text x="730" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Threshold</text>
<text x="730" y="161" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">NMS</text>
<line x1="130" y1="135" x2="168" y2="135" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="290" y1="135" x2="328" y2="135" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="470" y1="135" x2="508" y2="135" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="640" y1="135" x2="678" y2="135" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="400" y="235" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Output: boxes, class scores, instance masks or per-pixel class maps</text>
<text x="400" y="257" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Transformer detectors replace the NMS stage with set prediction and bipartite matching.</text>
</svg>

---

### Detection Architectures

#### Two-Stage Detectors (R-CNN Family)

- **Faster R-CNN**: a Region Proposal Network (RPN) scores anchor boxes for objectness and proposes regions. **RoIAlign** (or the older RoIPool) crops fixed-size features per proposal, and a second head classifies and refines each box.
- **Cascade R-CNN**: chains several heads trained at increasing IoU thresholds, which improves localization quality at strict IoU.
- Strengths: high accuracy, good small-object handling with FPN, mature tooling. Weakness: higher latency than single-stage models.

#### One-Stage Detectors

- **SSD**: predicts class and box offsets from default boxes at multiple feature-map scales.
- **RetinaNet**: dense prediction over an FPN, trained with **focal loss** to handle the extreme foreground/background imbalance that dense detectors face.
- **YOLO family**: single-pass detectors optimized for speed. Later versions use CSP-style backbones, PAN-style necks, anchor-free decoupled heads and modern label assignment (for example Task-Aligned Assignment). Newer releases explore gradient-information design, NMS-free training and attention-centric blocks. Naming and capability claims differ across maintainers, so verify against each project's documentation and licensing [Unverified for specific version comparisons].

#### Anchor-Free Detectors

- **FCOS**: every feature-map location regresses distances to the four box sides, with a *centerness* branch that down-weights low-quality predictions.
- **CenterNet**: models objects as center points with a heatmap plus size regression.
- Anchor-free designs remove anchor-shape hyperparameters. Anchor-based designs need anchors tuned (for example by k-means over ground-truth sizes), which matters for elongated defects such as scratches.

#### Transformer Detectors (DETR Family)

- **DETR** treats detection as **set prediction**: a fixed set of learned *object queries* attends to image features through a transformer decoder, and **Hungarian matching** assigns predictions to ground truth one-to-one:

$$\hat{\sigma} = \arg\min_{\sigma \in \mathfrak{S}_N} \sum_{i=1}^{N} \mathcal{L}_{match}\left(y_i, \hat{y}_{\sigma(i)}\right)$$

- Because assignment is one-to-one, no NMS is needed. Original DETR converges slowly and handles small objects poorly. **Deformable DETR** (sparse sampling attention) and **DINO** (denoising training) address this. **RT-DETR** and its successors target real-time speed with an efficient hybrid encoder.

#### Open-Vocabulary and Foundation-Model Detectors

- **Grounding DINO**, **OWL-ViT/OWLv2** and **YOLO-World** detect objects from text prompts without retraining on a closed label set.
- Useful for bootstrapping labels and for flexible logistics tasks. Zero-shot accuracy on subtle, domain-specific defects is typically weaker than a fine-tuned model [Inference], so validate on plant data before relying on it.

**Detector comparison**

| Family | Example Models | Speed | Small Objects | NMS Needed | Industrial Fit |
| --- | --- | --- | --- | --- | --- |
| Two-stage | Faster R-CNN, Cascade R-CNN | Moderate | Strong with FPN | Yes | Offline high-accuracy inspection |
| One-stage anchor-based | SSD, RetinaNet | Fast | Moderate | Yes | Embedded baselines |
| One-stage anchor-free | FCOS, CenterNet, YOLO (recent) | Fast | Good with high-res heads | Usually | Inline real-time inspection |
| Transformer | DETR, Deformable DETR, RT-DETR | Varies | Improved in deformable variants | No | End-to-end pipelines, crowded scenes |
| Open-vocabulary | Grounding DINO, YOLO-World | Slower | Varies | Varies | Auto-labeling, flexible logistics |

---

### Segmentation Architectures

#### Semantic Segmentation

- **FCN**: replaces fully connected layers with convolutions to produce dense per-pixel predictions.
- **U-Net**: a symmetric encoder-decoder with **skip connections** that concatenate high-resolution encoder features into the decoder. It was introduced for biomedical images and is a standard choice for small industrial datasets, because it localizes well with limited data.
- **DeepLab family**: uses **atrous (dilated) convolution** and Atrous Spatial Pyramid Pooling (ASPP) to enlarge the receptive field without losing resolution. A 1D atrous convolution with rate $r$ is:

$$y[i] = \sum_{k} x[i + r \cdot k] \, w[k]$$

- **PSPNet**: pyramid pooling for global context.
- **SegFormer**: a hierarchical transformer encoder with a lightweight all-MLP decoder.
- Output: logits of shape $(C, H, W)$, converted by softmax and argmax (or sigmoid with a threshold for binary and multi-label masks).

#### Instance Segmentation

- **Mask R-CNN**: Faster R-CNN plus a parallel mask branch that predicts a binary mask per class for each RoI, using RoIAlign to preserve pixel alignment.
- **YOLACT and prototype-mask YOLO variants**: predict a small set of shared *prototype masks* $P \in \mathbb{R}^{h \times w \times k}$ and per-instance coefficient vectors $C \in \mathbb{R}^{n \times k}$, then assemble masks:

$$M = \sigma\left(P C^\top\right)$$

- **SOLO/SOLOv2**: assign instances by location and size, avoiding boxes.
- **Mask2Former**: a *universal* architecture using masked attention for semantic, instance and panoptic segmentation with the same model structure.

#### Panoptic Segmentation

Assigns every pixel a class and, for countable "thing" classes, an instance ID. The **Panoptic Quality** metric combines segmentation and recognition quality:

$$\text{PQ} = \frac{\sum_{(p,g) \in TP} \text{IoU}(p, g)}{|TP| + \tfrac{1}{2}|FP| + \tfrac{1}{2}|FN|}$$

#### Promptable Segmentation (Foundation Models)

- **Segment Anything Model (SAM)**: an image encoder (large ViT) computes embeddings once, and a lightweight prompt encoder plus mask decoder converts prompts (points, boxes, text via companion models) into masks quickly. **SAM 2** extends this to video with a streaming memory. Lightweight derivatives (for example MobileSAM, EdgeSAM, FastSAM) target constrained hardware.
- Industrial uses: **semi-automatic annotation** (click or box, receive a mask), generating pseudo-labels, and distilling into a small task-specific model for deployment. Direct deployment of large encoders on edge hardware is often too heavy [Unverified for specific devices].

**Segmentation comparison**

| Model | Type | Strength | Typical Industrial Fit |
| --- | --- | --- | --- |
| U-Net | Semantic | Works with small datasets, precise boundaries | Surface defects, weld seams, coating |
| DeepLabV3+ | Semantic | Multi-scale context | Larger scenes, material regions |
| SegFormer | Semantic | Strong accuracy-efficiency balance | General-purpose semantic tasks |
| Mask R-CNN | Instance | Mature, accurate masks | Bin picking, overlapping parts |
| YOLO-seg variants | Instance | Real-time | Inline instance masks |
| Mask2Former | Panoptic/Instance/Semantic | One architecture, high accuracy | Complex scenes with larger compute |
| SAM / SAM 2 | Promptable | Zero-shot masks, labeling speedup | Annotation, pseudo-labels |

---

### Loss Functions and Label Assignment

**Classification and objectness**

- **Binary cross-entropy (BCE)** per class (multi-label friendly).
- **Focal loss** down-weights easy examples:

$$\text{FL}(p_t) = -\alpha_t (1 - p_t)^{\gamma} \log(p_t), \qquad p_t = \begin{cases} p & y = 1 \\ 1-p & \text{otherwise} \end{cases}$$

Typical values are $\gamma = 2$ and $\alpha = 0.25$ (tune per dataset).

**Box regression**: L1 or smooth-L1 on offsets, plus IoU-based losses (GIoU/DIoU/CIoU). Some YOLO-style heads add **Distribution Focal Loss (DFL)**, which models each box side offset as a discrete distribution over bins.

**Segmentation losses**

- Weighted cross-entropy (class weights for imbalance).
- **Dice loss**, which directly optimizes overlap and tolerates the heavy foreground/background imbalance of defect masks (a defect may cover well under 1% of pixels):

$$\mathcal{L}_{Dice} = 1 - \frac{2 \sum_i p_i g_i + \epsilon}{\sum_i p_i + \sum_i g_i + \epsilon}$$

- Tversky and Focal-Tversky losses (separate weights for false positives and false negatives), Lovasz-Softmax (IoU surrogate), and boundary losses.
- A common choice is $\mathcal{L} = \mathcal{L}_{BCE} + \mathcal{L}_{Dice}$.

**Label assignment** decides which predictions are trained as positives. Options include IoU-threshold anchors, center-based assignment, SimOTA/dynamic assignment, and **Task-Aligned Assignment**, which ranks candidates by an alignment metric combining classification score $s$ and IoU $u$:

$$t = s^{\alpha} \cdot u^{\beta}$$



---

### Post-Processing

- **Confidence thresholding** removes low-score predictions. The operating threshold is a business decision (see Evaluation Practice).
- **NMS**: sort by score, keep the top box, remove boxes with $\text{IoU} > \tau$ against it, repeat. **Soft-NMS** decays rather than removes scores, for example $s_i \leftarrow s_i \, e^{-\text{IoU}^2 / \sigma}$.
- **Weighted Box Fusion (WBF)** averages overlapping boxes, mainly for ensembles.
- **Mask cleanup**: thresholding, morphological opening/closing, connected-component filtering, and minimum-area rules to remove speckle.
- **Geometry**: undistortion, homography and pixel-to-millimeter scaling convert pixel results into physical measurements.

---

### Evaluation Metrics

**Precision and recall** at a given threshold:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$

**Average Precision (AP)** is the area under the precision-recall curve, $\text{AP} = \int_0^1 p(r)\,dr$. **mAP** averages AP over classes. COCO-style **mAP@[0.5:0.95]** also averages over ten IoU thresholds (0.50 to 0.95 in steps of 0.05) using 101-point interpolation. AP50 is lenient on localization, AP75 is strict, and COCO's size buckets (small below $32^2$ px area, medium up to $96^2$, large above) show small-object performance separately.

**Segmentation**: mean IoU (mIoU), Dice/F1, pixel accuracy (misleading under imbalance), boundary IoU, and Panoptic Quality.

| Metric | Level | Use |
| --- | --- | --- |
| mAP@[.5:.95], AP50, AP75 | Detection / instance | Model comparison |
| mIoU, Dice | Semantic | Mask quality |
| PQ | Panoptic | Unified quality |
| FPPI (false positives per image) | Detection | Operational false-alarm budget |
| **Escape rate** | Part level | Fraction of defective parts passed as good |
| **Overkill rate** | Part level | Fraction of good parts rejected |
| Measurement error (mm) | Segmentation + calibration | Gauging and dimensional tolerances |

Model-level metrics such as mAP do not directly equal plant-level performance. A part-level escape/overkill analysis on held-out production data is the decision-relevant measure.

---

### Example: IoU and NMS From Scratch

**Example**

```python
import numpy as np

def iou_xyxy(box, boxes):
    """IoU between one box (4,) and many boxes (N, 4), all in [x1, y1, x2, y2]."""
    x1 = np.maximum(box[0], boxes[:, 0])
    y1 = np.maximum(box[1], boxes[:, 1])
    x2 = np.minimum(box[2], boxes[:, 2])
    y2 = np.minimum(box[3], boxes[:, 3])
    inter = np.clip(x2 - x1, 0, None) * np.clip(y2 - y1, 0, None)
    area_a = (box[2] - box[0]) * (box[3] - box[1])
    area_b = (boxes[:, 2] - boxes[:, 0]) * (boxes[:, 3] - boxes[:, 1])
    return inter / (area_a + area_b - inter + 1e-9)

def nms(boxes, scores, iou_thr=0.5):
    """Greedy NMS. Returns indices of kept boxes, highest score first."""
    order = scores.argsort()[::-1]
    keep = []
    while order.size > 0:
        i = order[0]
        keep.append(int(i))
        if order.size == 1:
            break
        ious = iou_xyxy(boxes[i], boxes[order[1:]])
        order = order[1:][ious <= iou_thr]
    return keep

boxes = np.array([[10, 10, 50, 50],
                  [12, 12, 52, 52],      # near-duplicate of box 0
                  [100, 100, 140, 140]], dtype=float)
scores = np.array([0.90, 0.80, 0.70])

print("IoU(0,1) =", round(float(iou_xyxy(boxes[0], boxes[1:2])[0]), 3))
print("kept:", nms(boxes, scores, iou_thr=0.5))
```

**Output**

```plaintext
IoU(0,1) = 0.822
kept: [0, 2]
```

Boxes 0 and 1 overlap with IoU of about 0.82, so the lower-scoring duplicate is suppressed. Box 2 is disjoint and kept. Class-aware NMS should run per class, or use `torchvision.ops.batched_nms`.

---

### Example: Fine-Tuning a YOLO-Style Detector or Segmenter

This example uses the Ultralytics API, which is widely used for industrial prototyping. **Licensing note**: Ultralytics models are distributed under AGPL-3.0 with a separate commercial license option, so verify licensing terms before embedding them in a commercial product. API arguments and defaults can differ between versions.

**Dataset layout and configuration**

```yaml
# defects.yaml
path: datasets/steel_defects
train: images/train
val: images/val
test: images/test
names:
  0: crazing
  1: inclusion
  2: scratch
```

Each image has a matching `labels/*.txt` file. Detection labels have one line per object: `class x_center y_center width height`, normalized to $[0, 1]$. Segmentation labels use `class x1 y1 x2 y2 ...` with normalized polygon vertices. Oriented-box labels use four normalized corner points.

**Example**

```python
from ultralytics import YOLO

# Detection (use a "-seg" weights file for instance segmentation, "-obb" for oriented boxes)
model = YOLO("yolo11n.pt")          # COCO-pretrained starting point (transfer learning)

model.train(
    data="defects.yaml",
    imgsz=1024,                      # multiple of 32; keep high enough for the smallest defect
    epochs=100,
    batch=16,
    device=0,
    # Domain-aware augmentation: fixed cameras mean stable scale and color
    fliplr=0.5, flipud=0.5,          # only if defects are orientation-invariant
    degrees=0.0,                     # parts are fixtured; avoid unrealistic rotation
    scale=0.2,                       # modest scale jitter for a fixed mm-per-pixel setup
    hsv_h=0.0,                       # hue shift off if color is a defect cue
    mosaic=1.0, close_mosaic=15,     # disable mosaic for the final epochs
)

metrics = model.val(data="defects.yaml", split="val")
print("mAP50-95:", metrics.box.map, " mAP50:", metrics.box.map50)

results = model.predict("sample.png", imgsz=1024, conf=0.25, iou=0.5)
for r in results:
    print(r.boxes.xyxy, r.boxes.conf, r.boxes.cls)   # (N,4), (N,), (N,)

model.export(format="onnx", imgsz=1024, opset=17)    # portable deployment artifact
```

**Output**

Training logs show per-epoch box, classification and DFL losses decreasing, followed by a validation table of precision, recall, mAP50 and mAP50-95 per class. Exact values depend on the dataset, seed, hardware and library version.

**Augmentation guidance for industrial scenes**

| Augmentation | Guidance |
| --- | --- |
| Horizontal/vertical flip | Use only if the defect class and part orientation are invariant |
| Rotation | Avoid large rotations when parts are fixtured; use for random-orientation bins |
| Hue/saturation jitter | Disable if color encodes the defect (discoloration, rust) |
| Brightness/contrast, blur, noise | Helpful: simulates lamp aging, focus drift and sensor noise |
| Scale jitter | Keep modest in fixed-geometry setups where scale is nearly constant |
| Mosaic | Helps context diversity. Turn off near the end of training |
| Copy-paste of defect patches | Strong for rare defects. Check that pasted textures look realistic |

---

### Example: Instance Segmentation With Mask R-CNN

The torchvision implementation is a stable, widely used reference. The snippet replaces the pretrained heads for a custom number of classes (background counts as class 0) and trains on a small synthetic dataset so the example is self-contained.

**Example**

```python
import torch
from torchvision.models.detection import maskrcnn_resnet50_fpn_v2
from torchvision.models.detection.faster_rcnn import FastRCNNPredictor
from torchvision.models.detection.mask_rcnn import MaskRCNNPredictor

def build_model(num_classes, size=256):
    model = maskrcnn_resnet50_fpn_v2(weights="DEFAULT", min_size=size, max_size=size)
    in_feat = model.roi_heads.box_predictor.cls_score.in_features
    model.roi_heads.box_predictor = FastRCNNPredictor(in_feat, num_classes)
    in_feat_mask = model.roi_heads.mask_predictor.conv5_mask.in_channels
    model.roi_heads.mask_predictor = MaskRCNNPredictor(in_feat_mask, 256, num_classes)
    return model

class SyntheticDefects(torch.utils.data.Dataset):
    """Noisy gray images with 1-3 bright rectangular 'defects' and exact masks."""
    def __init__(self, n=32, size=256):
        self.n, self.S = n, size
    def __len__(self):
        return self.n
    def __getitem__(self, i):
        S, g = self.S, torch.Generator().manual_seed(i)
        img = 0.4 + 0.05 * torch.randn(3, S, S, generator=g)
        boxes, masks, labels = [], [], []
        for _ in range(int(torch.randint(1, 4, (1,), generator=g))):
            w, h = torch.randint(20, 60, (2,), generator=g).tolist()
            x = int(torch.randint(0, S - w, (1,), generator=g))
            y = int(torch.randint(0, S - h, (1,), generator=g))
            img[:, y:y + h, x:x + w] += 0.3
            m = torch.zeros(S, S, dtype=torch.uint8)
            m[y:y + h, x:x + w] = 1
            boxes.append([x, y, x + w, y + h]); masks.append(m); labels.append(1)
        target = {"boxes": torch.tensor(boxes, dtype=torch.float32),
                  "labels": torch.tensor(labels, dtype=torch.int64),
                  "masks": torch.stack(masks)}
        return img.clamp(0, 1), target

device = "cuda" if torch.cuda.is_available() else "cpu"
ds = SyntheticDefects()
loader = torch.utils.data.DataLoader(ds, batch_size=4, shuffle=True,
                                     collate_fn=lambda b: tuple(zip(*b)))

model = build_model(num_classes=2).to(device)
params = [p for p in model.parameters() if p.requires_grad]
opt = torch.optim.SGD(params, lr=0.005, momentum=0.9, weight_decay=5e-4)

for epoch in range(2):
    model.train()
    for imgs, targets in loader:
        imgs = [im.to(device) for im in imgs]
        targets = [{k: v.to(device) for k, v in t.items()} for t in targets]
        loss_dict = model(imgs, targets)          # train mode returns a dict of losses
        loss = sum(loss_dict.values())
        opt.zero_grad(); loss.backward(); opt.step()
    print(f"epoch {epoch + 1}: loss={loss.item():.3f}")

model.eval()
with torch.no_grad():
    out = model([ds[0][0].to(device)])[0]         # eval mode returns boxes, labels, scores, masks
keep = out["scores"] > 0.5
print(out["boxes"][keep].shape, out["masks"][keep].shape)   # masks: (K, 1, H, W) probabilities
binary_masks = (out["masks"][keep, 0] > 0.5)                 # threshold to binary masks
```

**Notes**

- Pretrained weights are downloaded on first use, so network access is required. A GPU is strongly recommended.
- Targets require `boxes` in `xyxy` float format, `labels` as int64 (with 0 reserved for background), and `masks` as `(N, H, W)` uint8 tensors.
- Mask outputs are soft probabilities and need a threshold, typically 0.5.

---

### Example: U-Net With a Combined BCE and Dice Loss

**Example**

```python
import torch
import torch.nn as nn
import torch.nn.functional as F

def block(i, o):
    return nn.Sequential(
        nn.Conv2d(i, o, 3, padding=1, bias=False), nn.BatchNorm2d(o), nn.ReLU(inplace=True),
        nn.Conv2d(o, o, 3, padding=1, bias=False), nn.BatchNorm2d(o), nn.ReLU(inplace=True))

class UNet(nn.Module):
    """Three-level U-Net. Input height/width must be divisible by 8."""
    def __init__(self, in_ch=1, n_cls=1, base=16):
        super().__init__()
        b = base
        self.e1, self.e2, self.e3 = block(in_ch, b), block(b, 2 * b), block(2 * b, 4 * b)
        self.mid = block(4 * b, 8 * b)
        self.u3, self.d3 = nn.ConvTranspose2d(8 * b, 4 * b, 2, 2), block(8 * b, 4 * b)
        self.u2, self.d2 = nn.ConvTranspose2d(4 * b, 2 * b, 2, 2), block(4 * b, 2 * b)
        self.u1, self.d1 = nn.ConvTranspose2d(2 * b, b, 2, 2), block(2 * b, b)
        self.head = nn.Conv2d(b, n_cls, 1)

    def forward(self, x):
        e1 = self.e1(x)
        e2 = self.e2(F.max_pool2d(e1, 2))
        e3 = self.e3(F.max_pool2d(e2, 2))
        m = self.mid(F.max_pool2d(e3, 2))
        d3 = self.d3(torch.cat([self.u3(m), e3], dim=1))   # skip connection
        d2 = self.d2(torch.cat([self.u2(d3), e2], dim=1))
        d1 = self.d1(torch.cat([self.u1(d2), e1], dim=1))
        return self.head(d1)                                # logits, shape (B, n_cls, H, W)

def dice_loss(logits, target, eps=1e-6):
    p = torch.sigmoid(logits)
    inter = (p * target).sum(dim=(1, 2, 3))
    denom = p.sum(dim=(1, 2, 3)) + target.sum(dim=(1, 2, 3))
    return 1 - ((2 * inter + eps) / (denom + eps)).mean()

def seg_loss(logits, target):
    return F.binary_cross_entropy_with_logits(logits, target) + dice_loss(logits, target)

model = UNet()
x = torch.randn(2, 1, 128, 128)
y = (torch.rand(2, 1, 128, 128) > 0.98).float()    # sparse "defect" pixels (about 2%)
logits = model(x)
loss = seg_loss(logits, y)
loss.backward()
print(logits.shape, bool(loss.item() > 0))
```

**Output**

```plaintext
torch.Size([2, 1, 128, 128]) True
```

For extremely sparse masks, consider a `pos_weight` in the BCE term or a Focal-Tversky loss, and evaluate with Dice or IoU on the defect class instead of pixel accuracy.

---

### Detecting Small Defects With Tiling

Defects covering a few pixels in a multi-megapixel image vanish when the image is downscaled to the network's input size. Two remedies are higher input resolution (with a higher-resolution P2-style head) and **sliced inference** (tiling), where overlapping crops are processed at native resolution and results are merged.

**Example**

```python
import numpy as np
import torch
from torchvision.ops import batched_nms

def tile_origins(size, tile, stride):
    if size <= tile:
        return [0]
    origins = list(range(0, size - tile + 1, stride))
    if origins[-1] != size - tile:
        origins.append(size - tile)               # ensure the last tile reaches the border
    return origins

def detect_tiled(image, detect_fn, tile=640, overlap=0.2, iou_thr=0.5):
    """detect_fn(crop) -> (boxes (n,4) xyxy, scores (n,), labels (n,)) as numpy arrays."""
    H, W = image.shape[:2]
    stride = max(1, int(tile * (1 - overlap)))
    all_b, all_s, all_l = [], [], []
    for y in tile_origins(H, tile, stride):
        for x in tile_origins(W, tile, stride):
            b, s, l = detect_fn(image[y:y + tile, x:x + tile])
            if len(b) == 0:
                continue
            all_b.append(b + np.array([x, y, x, y]))   # shift to full-image coordinates
            all_s.append(s); all_l.append(l)
    if not all_b:
        return np.zeros((0, 4)), np.zeros(0), np.zeros(0, dtype=int)
    B = torch.tensor(np.concatenate(all_b), dtype=torch.float32)
    S = torch.tensor(np.concatenate(all_s), dtype=torch.float32)
    L = torch.tensor(np.concatenate(all_l), dtype=torch.int64)
    keep = batched_nms(B, S, L, iou_thr)               # class-aware merge across overlapping tiles
    return B[keep].numpy(), S[keep].numpy(), L[keep].numpy()
```

Objects cut by a tile edge produce truncated boxes, so choose an overlap larger than the largest expected object (or merge with a method that handles partial boxes). Tiling multiplies inference cost by the number of tiles.

---

### Turning Masks Into Measurements

Segmentation becomes a gauging tool once pixels are mapped to physical units. With a calibrated pixel size $p$ (mm per pixel), an area of $A_{px}$ pixels corresponds to $A_{mm^2} = A_{px} \cdot p^2$.

**Example**

```python
import cv2
import numpy as np

def defect_stats(mask, px_mm):
    """mask: binary array (H, W). px_mm: calibrated millimeters per pixel."""
    n, labels, stats, centroids = cv2.connectedComponentsWithStats(
        mask.astype(np.uint8), connectivity=8)
    out = []
    for i in range(1, n):                              # label 0 is the background
        area_px = int(stats[i, cv2.CC_STAT_AREA])
        out.append({"area_mm2": area_px * px_mm ** 2,
                    "bbox_xywh_px": stats[i, :4].tolist(),
                    "centroid_px": centroids[i].tolist()})
    return out
```

Accurate metrology also needs lens distortion correction, a planar calibration target (or homography for planar scenes), and stable working distance. For non-planar parts, depth data or telecentric optics are used. Pixel-level measurement error is bounded by calibration quality, not just model accuracy.

---

### Anomaly Segmentation Without Defect Labels

Production lines make mostly good parts, so labeled defects are scarce and new defect types appear unpredictably. **Anomaly detection** models learn the distribution of *normal* appearance and flag deviations, producing an **anomaly map** that can be thresholded into a segmentation-like mask.

- **PaDiM**: fits a Gaussian per patch position over pretrained CNN features and scores by Mahalanobis distance.
- **PatchCore**: stores a memory bank of (coreset-subsampled) mid-level patch features from normal images and scores test patches by nearest-neighbor distance.
- **Flow-based and student-teacher methods** (FastFlow, STFPM, EfficientAD): learn feature likelihood or compare student and teacher feature maps, with some designed for low latency.
- Libraries such as **anomalib** package these methods with benchmark tooling.

Trade-offs: they need little or no defect data and generalize to unseen defect types, but they provide no defect class names, can be sensitive to lighting and positional variation, and are prone to false alarms if "normal" training data does not cover legitimate variation. A common design runs anomaly detection as a first-stage screen and a supervised classifier or segmenter for defect typing.

---

### Industrial Application Domains

| Domain | Task Formulation | Notes |
| --- | --- | --- |
| Surface inspection (steel, glass, textiles, castings) | Detection or semantic segmentation; anomaly segmentation | Elongated defects favor masks. Line-scan cameras at speed |
| PCB and electronics AOI | Small-object detection, anomaly segmentation | Tiny components and solder defects need high resolution and tiling |
| Weld and seam inspection | Semantic segmentation | Mask geometry feeds width and continuity rules |
| Assembly verification | Detection and counting, keypoints | Checks presence, orientation and completeness |
| Robotic bin picking | Instance segmentation plus depth, 6D pose | Overlap, occlusion and texture-less parts are hard cases |
| Mobile robots and AGVs | Panoptic/semantic segmentation, detection | Obstacle and floor-marking understanding |
| Worker safety and PPE | Detection, pose estimation, tracking | Decision support unless inside a validated safety function |
| Logistics and warehousing | Detection, OBB, OCR, tracking | Pallet and package detection, damage detection |
| Predictive maintenance via imaging | Segmentation on thermal or visual images | Corrosion area, insulation hot spots, wear |
| Packaging and food | Detection, anomaly segmentation | Fill level, seal integrity, foreign matter |
| Digital-twin synchronization | Detection and pose, tracking | Keeps virtual state aligned with physical objects |

**Counting and flow**: pair a detector with a multi-object tracker (for example SORT-style or ByteTrack-style algorithms that associate detections across frames by motion and appearance) and count line crossings to measure throughput.

**3D perception**: RGB-D cameras and point-cloud networks (PointNet++, PointPillars, VoxelNet-style models) handle depth-aware detection and 6D pose estimation for grasping. Texture-less metallic parts are a known difficult case, with benchmarks such as T-LESS and the BOP challenge.

---

### Imaging System Design

Model accuracy is bounded by the information captured by the optics. Lighting, lens and sensor choices usually decide whether a defect is visible at all. Engineering contrast at the optical level frequently pays off more than scaling the model [Inference].

**Lighting techniques**: bright-field, dark-field (low-angle light to reveal scratches and surface relief), coaxial, dome (diffuse, for shiny curved parts), backlight (silhouette and edge gauging), structured light (3D shape), and polarization (glare control).

**Resolution sizing.** To resolve a defect of size $d_{min}$ with at least $k$ pixels across it (commonly 3 to 5), the pixel size is $p = d_{min}/k$ and the pixel count across the field of view (FOV) is:

$$N_{px} = k \cdot \frac{\text{FOV}}{d_{min}}$$

For FOV = 200 mm, $d_{min}$ = 0.2 mm and $k$ = 3: $N_{px} = 3 \cdot 200 / 0.2 = 3000$ pixels across.

**Line-scan rate.** For a part moving at speed $v$ with pixel size $p$ along the motion axis, the required line rate is $f_{line} = v / p$. At $v$ = 1000 mm/s and $p$ = 0.1 mm, $f_{line}$ = 10,000 lines/s.

**Motion blur.** To keep blur below one pixel, exposure time must satisfy $t_{exp} \le p / v$. At $v$ = 500 mm/s and $p$ = 0.1 mm, $t_{exp} \le 0.2$ ms, which usually calls for strobed LED lighting.

---

### Data Strategy

**Annotation**

- Common formats: COCO JSON (boxes, polygons/RLE), YOLO text files, Pascal VOC XML. Tools include CVAT, Label Studio and commercial platforms.
- Write explicit **annotation guidelines**, because defect boundaries are often ambiguous (where does a scratch end?). Measure inter-annotator agreement (for example mask IoU between annotators) and keep a curated "golden" evaluation set.
- Use model-assisted labeling: SAM-style tools turn clicks or boxes into masks, and a first-pass model pre-labels for human correction.

**Splitting and leakage**

- Split by **part, lot, batch, shift or day**, never by random frame. Consecutive frames of the same part are near-duplicates, so random splits inflate scores.
- Keep a time-forward test set to estimate performance under drift.

**Rare classes and imbalance**: oversample rare defects, use copy-paste augmentation, class-weighted or focal losses, and track per-class recall rather than only mean metrics.

**Synthetic data**: render parts and defects with simulation tools (for example Blender-based pipelines or robotics simulators), using domain randomization of lighting, texture and pose. Generative models can synthesize defect textures. Both approaches carry a sim-to-real gap, so validate on real held-out images and mix real data into training [Inference on expected gains].

**Active learning**: prioritize labeling for low-confidence or disagreeing predictions and for images from new operating conditions.

**Public benchmarks (verify licensing before use)**

| Dataset | Domain |
| --- | --- |
| NEU-DET | Hot-rolled steel surface defects (six classes) |
| Severstal steel | Steel defect segmentation |
| MVTec AD, VisA | Anomaly detection and segmentation across industrial objects and textures |
| KolektorSDD / SDD2, DAGM 2007 | Surface defect detection |
| COCO, Pascal VOC | General-purpose detection and segmentation pretraining and benchmarking |
| T-LESS, BOP datasets | 6D pose of texture-less industrial parts |

---

### Inspection Pipeline Architecture

```mermaid
flowchart LR
    T["Trigger (encoder / PLC / proximity sensor)"] --> C["Camera + strobed lighting"]
    C --> P["Preprocess (undistort, normalize, ROI crop, tiling)"]
    P --> M["Detection / segmentation model"]
    M --> Q["Post-process (NMS, thresholds, connected components)"]
    Q --> R["Measurement and rules (area, length, position in mm)"]
    R --> D{"Decision"}
    D -- "Pass" --> OK["Accept"]
    D -- "Fail" --> RJ["Reject or rework"]
    D -- "Uncertain" --> HR["Human review"]
    D --> PLC["Result to PLC via OPC UA / MQTT"]
    R --> L["Log images, scores, model version"]
    L --> RT["Data engine: relabel, retrain, validate"]
    RT -.-> M
```

**Model selection flow**

```mermaid
flowchart TD
    A["Inspection requirement"] --> B{"Only pass/fail per part?"}
    B -- "Yes" --> C{"Plenty of defect examples?"}
    C -- "No" --> D["Anomaly detection (PatchCore, PaDiM, EfficientAD)"]
    C -- "Yes" --> E["Image classifier"]
    B -- "No" --> F{"Location only?"}
    F -- "Yes" --> G{"Rotated or elongated targets?"}
    G -- "Yes" --> H["Oriented-box detector or segmentation"]
    G -- "No" --> I["Box detector (YOLO-style, RT-DETR, Faster R-CNN)"]
    F -- "No" --> J{"Need shape, area or separate instances?"}
    J -- "Separate instances" --> K["Instance segmentation (Mask R-CNN, YOLO-seg, Mask2Former)"]
    J -- "Region extent only" --> L["Semantic segmentation (U-Net, DeepLabV3+, SegFormer)"]
```

---

### Deployment and Integration

**Latency budget.** For inline inspection, the end-to-end time must fit the line's cycle (takt) time:

$$t_{total} = t_{capture} + t_{transfer} + t_{pre} + t_{infer} + t_{post} + t_{comm} \le t_{budget}$$

When a reject gate sits a distance $d$ downstream of the camera on a conveyor moving at speed $v$, the time available for a decision is:

$$t_{avail} = \frac{d}{v} - t_{actuation}$$

Pipelining and batching raise **throughput** but do not reduce the **latency** of an individual part.

**Model export and optimization**

- Export to **ONNX** (an open neural network interchange format) and run with ONNX Runtime, or compile with **TensorRT** (NVIDIA GPUs), **OpenVINO** (Intel CPUs/GPUs/NPUs), or TFLite and vendor toolchains for other accelerators.
- Reduced precision (FP16, INT8 with calibration data from real production images) can cut latency and memory. Always re-validate accuracy after quantization, because small-defect recall can degrade.
- Example TensorRT engine build (requires TensorRT on the target device):

```bash
trtexec --onnx=model.onnx --saveEngine=model_fp16.engine --fp16
```

- Operator support differs across runtimes, so check that custom layers, deformable attention or NMS operators export correctly. End-to-end NMS-free models can simplify this.
- Latency on specific embedded devices should be measured on the target hardware [Unverified for generic claims].

**Integration with automation systems**

- Publish results to PLCs and MES through **OPC UA** (a platform-independent industrial communication standard with a typed information model) or **MQTT** (lightweight publish/subscribe messaging). Include part ID, timestamp, model version, defect list and a decision.

```json
{
  "part_id": "A-10432",
  "timestamp": "2026-10-06T09:15:02.481Z",
  "model_version": "defect-seg-1.4.2",
  "decision": "FAIL",
  "defects": [
    {"class": "scratch", "score": 0.93, "area_mm2": 1.8, "centroid_mm": [42.1, 17.6]}
  ]
}
```

- Synchronize image capture with part position using hardware triggers and timestamps. Software triggers add jitter.
- Use streaming frameworks (for example GStreamer-based pipelines) for multi-camera setups, and keep image storage policies for traceability.

**Monitoring and lifecycle**

- Track input statistics (brightness, sharpness), score distributions and per-class rates, and alert on drift from lamp aging, lens contamination, new materials or product variants.
- Version datasets, models and thresholds together. Re-validate on a golden set after any change in optics, lighting or product design.
- Keep a **human-in-the-loop** path for uncertain predictions and feed reviewed cases back into training.

**Safety.** Vision-based detection of people near machinery is not by itself a certified safety function. Safety-rated functions follow machinery-safety standards (for example the ISO 13849 and IEC 62061 families, and ISO 10218 and ISO/TS 15066 for robots) and rely on safety-rated sensors such as light curtains and safety laser scanners. Use learned vision as an additional layer and verify applicable requirements with a safety engineer.

---

### Evaluation Practice

- **Choose the operating point by cost.** With $c_{FN}$ the cost of an escaped defect and $c_{FP}$ the cost of a false reject, select the threshold that minimizes expected cost:

$$C = c_{FN} \cdot FN + c_{FP} \cdot FP$$

- Report **part-level escape and overkill rates** at the chosen threshold in addition to mAP or mIoU.
- Report recall at a fixed false-positive budget (for example at 0.1 FPPI), and per-defect-class results.
- Use a **time-forward and lot-held-out** test set, and include hard conditions (edge-of-spec lighting, dirty lenses, new product variants).
- **Confidence calibration** (temperature scaling, or conformal prediction for coverage guarantees) makes scores comparable to thresholds and supports an "uncertain" routing band.
- Compare against simple baselines (classical thresholding, template matching, a small classifier). A heavy model must justify its cost.
- Check measurement accuracy against reference gauges when masks drive dimensional decisions.
- Behavior and accuracy can vary across library versions, hardware and preprocessing differences (resize interpolation, color order, normalization), so lock the entire preprocessing chain between training and deployment.

---

### Challenges and Limitations

- **Data scarcity and label noise**: rare defects, ambiguous boundaries and inconsistent annotators cap achievable accuracy.
- **Small and low-contrast targets**: need appropriate optics, resolution and tiling or high-resolution feature levels.
- **Domain shift**: lighting aging, new materials, camera replacement and seasonal conditions change the input distribution.
- **Class imbalance**: defect pixels or objects are a tiny fraction of the data.
- **Occlusion and clutter**: heavy overlap in bins degrades instance separation.
- **Thin structures**: boxes and low-resolution masks represent cracks and wires poorly. Use high-resolution masks or skeleton-based post-processing.
- **Explainability**: operators and quality engineers need visual evidence (overlays, anomaly maps, saliency) for each decision.
- **Real-time and resource limits**: large transformers and foundation models may exceed edge budgets.
- **Adversarial and spoofing risks**: physical-world perturbations and tampered camera feeds are realistic threats in connected plants, so secure the capture and transport chain.
- **Regulatory and traceability needs**: regulated industries require documented validation and reproducible model and data lineage.

---

### Tooling Landscape

| Tool | Purpose |
| --- | --- |
| **PyTorch / torchvision** | Reference detection and segmentation models (Faster/Mask R-CNN, RetinaNet, DeepLab, FCN) and ops such as NMS |
| **Detectron2** | Research-grade detection, instance and panoptic segmentation toolkit |
| **MMDetection / MMSegmentation** | Modular model zoos with many architectures and configs |
| **Ultralytics** | Training, export and deployment of YOLO-family models (check AGPL/commercial licensing) |
| **Hugging Face Transformers** | DETR-family, SegFormer, Mask2Former and many pretrained checkpoints |
| **segmentation_models_pytorch** | Encoder-decoder segmenters (U-Net variants) with pretrained encoders |
| **anomalib** | Anomaly detection and segmentation methods and benchmarks |
| **Albumentations** | Fast image augmentation with box and mask support |
| **pycocotools / torchmetrics** | COCO-style mAP evaluation |
| **CVAT, Label Studio** | Annotation and review platforms |
| **OpenCV** | Image processing, calibration, morphology, connected components |
| **ONNX Runtime, TensorRT, OpenVINO** | Optimized inference runtimes |
| **NVIDIA DeepStream / GStreamer** | Multi-stream video analytics pipelines |
| **DVC / MLflow** | Dataset and experiment versioning |

---

### Practical Best-Practice Checklist

1. Start with **optics and lighting**: confirm the defect is visible to a human at the chosen resolution before training anything.
2. Size resolution from the smallest defect ($k \ge 3$ pixels across) and set exposure to avoid motion blur.
3. Pick the **formulation** (classification, detection, segmentation, anomaly) from the decision the line must make.
4. Begin with a pretrained model and a strong simple baseline, then add complexity only if metrics justify it.
5. Split data by **lot, part and time**. Never split random consecutive frames.
6. Tune augmentation to the fixed-camera reality (limited scale and color jitter, realistic noise and brightness variation).
7. Use imbalance-aware losses (focal, Dice, Tversky) and monitor per-class recall.
8. Choose thresholds from **cost of escapes versus false rejects**, and report part-level metrics.
9. Validate after export and quantization on real production images, and lock preprocessing across training and deployment.
10. Budget end-to-end latency, including capture, transfer and actuation.
11. Log images, scores and model versions for traceability, and route uncertain cases to humans.
12. Monitor drift and plan retraining, with a golden set for regression testing.
13. Keep vision as decision support unless validated within a certified safety function.

---

**Conclusion**

Object detection and segmentation models give Industry 4.0 systems the ability to read the physical world from images: locating parts, measuring defects, guiding robots and monitoring safety conditions. Two-stage, one-stage and transformer detectors trade accuracy, speed and complexity, while U-Net, DeepLab, Mask R-CNN, Mask2Former and promptable models cover semantic, instance and panoptic needs. In practice, results depend on well-designed imaging, representative and leakage-free data, loss functions suited to sparse targets, metrics tied to plant-level cost, and a deployment stack that meets cycle-time and integration constraints. Behavior varies across datasets, libraries, hardware and versions, so each claim should be validated empirically on the target line.

**Related Topics**

- Automated optical inspection system design: lighting, lenses, line-scan and telecentric optics
- Unsupervised and self-supervised anomaly detection for surface inspection
- Small-object detection techniques: high-resolution heads, tiling and super-resolution
- Oriented object detection and keypoint/pose estimation for fixtured and free-pose parts
- 3D perception: point-cloud networks, RGB-D segmentation and 6D pose estimation for robotic grasping
- Multi-object tracking for conveyor counting and flow analysis
- Foundation models in manufacturing vision: SAM-based labeling, open-vocabulary detection and distillation
- Edge AI deployment: quantization, TensorRT/OpenVINO optimization and latency profiling
- Synthetic data generation and domain randomization for industrial vision
- Uncertainty estimation, calibration and drift monitoring for production vision models
- Integration of vision results with PLC, MES and OPC UA information models
- Vision-based safety monitoring and applicable machinery-safety standards
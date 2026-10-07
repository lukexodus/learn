## Single-Stage and NMS-Free Detectors


### Overview

Single-stage detectors predict object classes and bounding boxes directly in a single forward pass, without a separate proposal-generation stage, trading some historical accuracy for substantially lower inference latency — a critical property for real-time robotics applications with hard control-loop timing constraints. This topic covers the classical single-stage lineage (YOLO, SSD, RetinaNet) and its more recent evolution toward NMS-free, fully end-to-end architectures.

### The Single-Stage Formulation

Rather than proposing candidate regions and then classifying them (as in two-stage detectors), single-stage detectors divide the image into a dense grid (or a dense set of anchor positions) and directly predict, for every grid cell or anchor, the class probabilities and bounding box coordinates in one unified network pass:

```mermaid
flowchart TD
    A[Input image] --> B[CNN backbone + neck, e.g. FPN]
    B --> C[Dense grid of predictions across feature map]
    C --> D[Per-location: class scores + box coordinates, single forward pass]
    D --> E[Non-Maximum Suppression: remove duplicate overlapping detections]
    E --> F[Final detections]
```

**[Confirmed]** This single-pass design is what gives single-stage detectors their characteristic speed advantage over two-stage detectors, since there is no sequential dependency between a proposal stage and a separate per-proposal classification stage — all predictions are computed in parallel across the dense grid within one network evaluation.

### YOLO (You Only Look Once): Core Lineage

**[Confirmed]** YOLOv1 (Redmon et al., 2016) framed detection as a single regression problem: dividing the image into an $S \times S$ grid, with each grid cell directly predicting bounding boxes, confidence scores, and class probabilities for objects whose center falls within that cell — this direct grid-cell-to-prediction framing, treating detection as regression rather than classification-over-proposals, was the specific conceptual departure from the R-CNN lineage that gave the architecture its name and its early speed advantage.

Successive YOLO versions introduced incremental but significant changes: anchor boxes (YOLOv2, borrowing the anchor concept from Faster R-CNN's RPN to improve localization of objects with varied aspect ratios), a deeper backbone and multi-scale prediction via feature pyramid-style fusion (YOLOv3), and a progression of training and architectural refinements (data augmentation strategies, decoupled classification/regression heads, anchor-free grid assignment) across YOLOv4 through YOLO11. **[Confirmed]** A documented architectural trend across the more recent YOLO generations has been a shift from anchor-based to anchor-free prediction and the introduction of decoupled detection heads (separating classification and localization into distinct sub-networks rather than a single shared head), reflecting broader trends also seen in other detector families over the same period.

### SSD (Single Shot MultiBox Detector)

**[Confirmed]** SSD's core contribution was making predictions from **multiple feature map layers at different resolutions** within a single forward pass, each layer's predictions handling a different range of object scales (shallower, higher-resolution layers for smaller objects; deeper, lower-resolution layers for larger objects) — this multi-scale prediction-from-multiple-layers approach directly influenced later architectures' use of feature pyramids, though SSD predates and does not include FPN's top-down semantic-fusion pathway, instead using each backbone layer's features directly without cross-scale feature fusion.

### RetinaNet and Focal Loss

**[Confirmed]** RetinaNet's principal contribution was identifying and directly addressing **extreme foreground-background class imbalance** as the primary reason single-stage detectors historically lagged two-stage detectors in accuracy: because single-stage detectors evaluate a dense set of candidate locations across the entire image (unlike two-stage detectors, which only classify a filtered set of proposals already likely to contain objects), the vast majority of candidate locations are easy background examples that dominate the loss and provide little useful learning signal. **Focal Loss**, introduced alongside RetinaNet, down-weights well-classified (typically easy background) examples via a modulating factor:

$$\mathcal{L}_{FL} = -\alpha_t(1-\hat{y}_t)^\gamma \log(\hat{y}_t)$$

**[Confirmed]** This directly addressed the dense-prediction class imbalance problem and was documented to close much of the accuracy gap between single-stage and two-stage detectors at the time of RetinaNet's introduction, without requiring the two-stage architecture's proposal-filtering mechanism.

### The Role of Non-Maximum Suppression (NMS)

Because dense grid/anchor-based single-stage detectors typically produce multiple overlapping predictions for the same underlying object (neighboring grid cells or anchors near an object center all tend to predict similar boxes), a post-processing step is needed to collapse these into a single detection per object:

```mermaid
flowchart TD
    A[Raw predictions: many overlapping boxes per object] --> B[Sort boxes by confidence score, descending]
    B --> C[Select highest-confidence box, add to final output]
    C --> D[Remove remaining boxes with IoU above threshold vs selected box]
    D --> E{Boxes remaining?}
    E -->|Yes| B
    E -->|No| F[Final NMS-filtered detections]
```

**[Confirmed]** Standard (hard) NMS's fixed IoU threshold can incorrectly suppress genuinely separate, closely-spaced objects (e.g., people in a crowd) whose boxes happen to overlap above the threshold, a documented limitation motivating **Soft-NMS**, which decays a nearby box's confidence score continuously as a function of overlap rather than eliminating it outright, retaining a diminished-confidence prediction rather than discarding it entirely.

**[Confirmed]** NMS itself has several documented drawbacks beyond the crowded-scene suppression issue: it is a non-differentiable, hand-designed heuristic external to the learned network (introducing a hyperparameter — the IoU threshold — that must be tuned rather than learned), it prevents fully end-to-end differentiable training and deployment, and it introduces additional inference latency, particularly variable latency dependent on the number of raw candidate detections in a given image — all of which motivated the NMS-free research direction.

### NMS-Free Detection: One-to-One Label Assignment

**[Confirmed]** The core insight enabling NMS-free detection, established in research including the "Object Detection Made Simpler by Eliminating Heuristic NMS" line of work and subsequently adopted in YOLOv10, is that NMS is only necessary because standard training assigns *multiple* nearby anchors/grid-cells as positive training targets for a single ground-truth object (a **one-to-many** assignment) — if instead the network is trained so that only a **single** prediction location is responsible for each ground-truth object (**one-to-one** assignment), the network naturally learns to suppress duplicate predictions during training itself, making post-hoc NMS unnecessary at inference.

**[Confirmed]** YOLOv10 (2024) implemented this via **Consistent Dual Assignments**: the model is trained with two parallel prediction heads simultaneously — a one-to-many head (as in traditional YOLO training, providing a richer supervisory signal during training) and a one-to-one head (providing NMS-free-compatible predictions) — with a consistency constraint between them, and only the one-to-one head's output is used at inference, eliminating the NMS step while retaining much of the training benefit of the richer one-to-many supervisory signal.

```mermaid
flowchart TD
    A[Training: shared backbone + neck features] --> B[One-to-Many Head: rich supervisory signal, multiple positives per object]
    A --> C[One-to-One Head: single positive assignment per object]
    B -.consistency constraint.-> C
    C --> D[Inference: use only One-to-One Head output]
    D --> E[Final detections, NO NMS post-processing needed]
```

**[Confirmed]** Subsequent YOLO generations (YOLO11 through YOLOv13) largely retained NMS at inference for deployment-pipeline compatibility reasons even while further architectural refinements continued, before YOLO26 (2025/2026) established NMS-free, end-to-end inference as the default output mode across its detection, segmentation, pose, and oriented-bounding-box task variants — reflecting the broader trajectory of the anchor-based-to-anchor-free-to-NMS-free progression across the YOLO lineage. **[Unverified]** The specific accuracy trade-off of NMS-free versus traditional NMS-based inference varies across benchmarks and model scales reported in current literature, and given the rapid pace of publication in this specific area as of early 2026, the most current comparative figures should be verified directly against the latest released documentation and benchmark reports rather than assumed fixed.

**[Inference]** A practical deployment consideration is that NMS-free export/inference support is not uniform across all target hardware and inference runtime formats — some edge deployment formats and toolchains automatically fall back to a traditional one-to-many-plus-NMS pipeline where native NMS-free execution is not supported by that runtime, meaning the choice of deployment target can determine whether the NMS-free training benefit is actually realized as reduced inference latency in the final deployed system, rather than this being guaranteed automatically by using an NMS-free-trained model.

### Anchor-Based vs. Anchor-Free Single-Stage Detection

Independent of the NMS-free question, single-stage detectors also vary in whether they use predefined anchor boxes (as in SSD, RetinaNet, and earlier YOLO versions) or predict boxes directly relative to each grid location without predefined reference shapes (anchor-free, as in FCOS and later YOLO generations). **[Confirmed]** Anchor-free approaches eliminate the anchor-related hyperparameters (number of scales, aspect ratios, and matching IoU thresholds) that require dataset-specific tuning in anchor-based designs, at the cost of needing alternative mechanisms (e.g., FCOS's per-pixel regression to box edges, combined with a "centerness" branch down-weighting low-quality predictions far from object centers) to handle ambiguity when multiple objects' regions overlap at the same spatial location.

### Detector Selection Guide

```mermaid
flowchart TD
    A[Single-Stage Detector Selection] --> B{Hard real-time / variable-latency-sensitive deployment?}
    B -->|Yes| C[Prioritize NMS-free architecture if target runtime supports it]
    B -->|No, some latency variance acceptable| D[Traditional NMS-based single-stage: RetinaNet, standard YOLO]
    A --> E{Target deployment runtime/hardware}
    E -->|Confirmed NMS-free export support| F[Use NMS-free model directly]
    E -->|Uncertain or known fallback to NMS| G[Budget for NMS post-processing latency in system design regardless]
    A --> H{Dataset has densely packed/crowded objects of same class?}
    H -->|Yes| I[If using NMS, consider Soft-NMS over hard NMS]
```

### Relevance to Robotics Applications

**[Inference]** Single-stage, and increasingly NMS-free, detectors are particularly well suited to robotics control loops with strict and predictable timing requirements (visual servoing, real-time obstacle detection, high-frame-rate tracking for manipulation), since eliminating NMS removes a source of input-dependent variable latency (the time NMS takes depends on the number of raw candidate detections, which varies per frame based on scene content) — a property specifically valuable for real-time systems where worst-case latency bounds matter as much as average-case throughput. Given the active and rapid development in this specific area, **[Unverified]** teams evaluating NMS-free architectures for a production robotics deployment should validate current benchmark results and hardware/runtime export support directly against the latest documentation for their specific target framework and deployment hardware, rather than relying on any fixed snapshot of comparative performance.

**Related Topics**

- Two-stage detectors and Region Proposal Networks
- Focal Loss and addressing class imbalance in dense prediction
- Anchor-free detection methods (FCOS, CenterNet)
- Feature Pyramid Networks for multi-scale single-stage detection
- Real-time inference optimization for embedded robotics deployment
- Soft-NMS and learned NMS alternatives
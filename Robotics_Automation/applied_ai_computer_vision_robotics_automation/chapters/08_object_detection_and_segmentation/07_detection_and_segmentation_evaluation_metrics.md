## Detection and Segmentation Evaluation Metrics


### Overview

Rigorous evaluation of detection and segmentation models requires metrics that account for localization accuracy, classification correctness, and, for detection, the trade-off between precision and recall across varying confidence thresholds. Choosing and correctly interpreting these metrics is essential for comparing models, setting deployment thresholds, and understanding failure modes — particularly in robotics applications where a false negative (missed obstacle) and a false positive (phantom obstacle) carry very different operational consequences.

### Intersection over Union (IoU): The Foundational Localization Metric

IoU quantifies spatial overlap between a predicted region (box or mask) and its ground-truth counterpart:

$$IoU = \frac{|A \cap B|}{|A \cup B|}$$

where $A$ is the predicted region and $B$ is the ground truth. IoU ranges from 0 (no overlap) to 1 (perfect overlap) and underlies both detection and segmentation evaluation, though applied differently in each: in detection, IoU determines whether a predicted box counts as a correct match to a ground-truth box (via an IoU threshold); in segmentation, IoU (or its per-class average, mean IoU) directly measures mask quality.

#### Diagram: IoU Calculation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 220">
<text x="250" y="24" font-size="16" text-anchor="middle" font-weight="bold">Intersection over Union (svg_diagram)</text>
<rect x="80" y="60" width="160" height="120" fill="#4A90D9" opacity="0.5" stroke="#4A90D9" stroke-width="2" />
<rect x="180" y="90" width="160" height="120" fill="#E27D60" opacity="0.5" stroke="#E27D60" stroke-width="2" />

<text x="130" y="55" font-size="11" fill="`#4A90D9`">Ground Truth (B)</text>

<text x="330" y="225" font-size="11" fill="`#E27D60`" text-anchor="end">Prediction (A)</text>

<text x="210" y="150" font-size="10" text-anchor="middle" font-weight="bold">Intersection</text>

<text x="250" y="200" font-size="12" text-anchor="middle" font-family="monospace">IoU = Intersection Area / Union Area</text>

</svg>

### Precision, Recall, and the Confidence Threshold Trade-off

For a fixed IoU threshold defining a "correct" detection, predictions are classified as True Positive (TP), False Positive (FP), or False Negative (FN):

$$\text{Precision} = \frac{TP}{TP+FP}, \qquad \text{Recall} = \frac{TP}{TP+FN}$$

**[Confirmed]** Precision and recall trade off against each other as the confidence threshold used to accept a detection is varied: raising the threshold reduces false positives (improving precision) but also discards some true detections with lower confidence (reducing recall), and vice versa — this is why a single precision or recall value at one arbitrary threshold is an incomplete characterization of detector performance, motivating threshold-independent summary metrics.

### Average Precision (AP) and the Precision-Recall Curve

**[Confirmed]** Average Precision summarizes detector performance across all confidence thresholds by computing the area under the precision-recall curve, obtained by ranking all detections by confidence score (across an entire evaluation dataset, for one object class) and computing precision and recall at each threshold as detections are added in decreasing confidence order:

$$AP = \int_0^1 p(r)\, dr$$

where $p(r)$ is precision as a function of recall $r$. In practice, most standard benchmarks (COCO, Pascal VOC) compute AP via numerical interpolation over a discrete set of recall levels rather than exact integration.

```mermaid
flowchart TD
    A[Rank all detections by confidence, descending] --> B[Walk down ranked list: at each detection, mark TP or FP via IoU threshold match]
    B --> C[Compute cumulative precision and recall at each point]
    C --> D[Plot precision-recall curve]
    D --> E[Compute area under curve, typically via interpolation]
    E --> F[Average Precision for this class]
```

**[Confirmed]** A detection is typically only counted as a True Positive if it exceeds a specified IoU threshold with a ground-truth box *and* that ground-truth box has not already been matched to a higher-confidence prediction (each ground-truth object can be matched at most once) — unmatched lower-confidence duplicate detections of an already-matched object are counted as false positives, which is the formal mechanism preventing multiple redundant detections of the same object from artificially inflating the true-positive count.

### Mean Average Precision (mAP) and IoU Threshold Conventions

**Mean Average Precision (mAP)** averages AP across all object classes in the dataset:

$$mAP = \frac{1}{N}\sum_{i=1}^{N} AP_i$$

**[Confirmed]** The specific IoU threshold(s) used to define a correct match vary meaningfully by benchmark convention: Pascal VOC's standard convention uses a single fixed IoU threshold of 0.5, while the COCO benchmark's primary metric, commonly denoted **mAP@[0.5:0.95]**, averages AP across ten IoU thresholds from 0.5 to 0.95 in increments of 0.05 — this stricter, multi-threshold COCO convention was specifically designed to reward more precise localization than a single lenient 0.5 threshold would, since a detector could achieve a high VOC-style mAP@0.5 while still producing boxes that are only loosely, rather than tightly, aligned with ground truth. **[Confirmed]** Because these conventions differ, mAP figures reported under different benchmark protocols are not directly numerically comparable without knowing which specific IoU threshold convention was used — a common and documented source of confusion when comparing reported results across papers using different benchmark protocols.

### COCO's Size-Stratified Metrics

**[Confirmed]** The COCO benchmark additionally reports AP separately for small, medium, and large objects (by pixel area, using specific fixed thresholds: small <32² pixels, medium 32²–96² pixels, large >96² pixels), reflecting the documented observation that detector accuracy varies substantially by object scale and that a single aggregate mAP figure can mask poor performance specifically on small objects — a distinction of direct practical relevance to robotics applications where the size distribution of objects of interest (e.g., distant obstacles, small parts) may differ substantially from COCO's own object-size distribution.

### Segmentation Metrics

#### Pixel Accuracy

The simplest segmentation metric: the fraction of correctly classified pixels overall. **[Confirmed]** Pixel accuracy is documented as a poor standalone metric for imbalanced-class segmentation tasks, since a trivial classifier predicting only the majority class (e.g., background) can achieve high pixel accuracy on a dataset where the class of interest occupies a small fraction of total pixels — this specific limitation is why mean IoU is generally preferred as the primary segmentation metric.

#### Mean Intersection over Union (mIoU)

Computes IoU per class between predicted and ground-truth segmentation masks, then averages across classes:

$$mIoU = \frac{1}{N}\sum_{i=1}^{N} \frac{|P_i \cap G_i|}{|P_i \cup G_i|}$$

**[Confirmed]** By averaging per-class IoU (rather than a single pixel-level accuracy across all pixels combined), mIoU gives equal weight to each class regardless of its pixel frequency in the dataset, directly addressing pixel accuracy's majority-class bias — this is the standard primary metric reported for semantic segmentation benchmarks (Cityscapes, Pascal VOC segmentation, ADE20K).

#### Dice Coefficient (F1 Score for Segmentation)

$$\text{Dice} = \frac{2|P \cap G|}{|P| + |G|}$$

**[Confirmed]** The Dice coefficient is mathematically equivalent to the F1 score applied at the pixel level, and is related to IoU by a monotonic transformation ($\text{Dice} = \frac{2 \cdot IoU}{1 + IoU}$); it is particularly commonly reported in medical and industrial inspection segmentation contexts, often alongside or instead of IoU, reflecting field-specific convention rather than a fundamental difference in what the two metrics measure.

### Panoptic Quality (PQ)

As established under instance and panoptic segmentation, Panoptic Quality decomposes into segmentation quality and recognition quality:

$$PQ = \underbrace{\frac{\sum_{(p,g)\in TP} IoU(p,g)}{|TP|}}_{SQ} \times \underbrace{\frac{|TP|}{|TP|+\frac{1}{2}|FP|+\frac{1}{2}|FN|}}_{RQ}$$

**[Confirmed]** This decomposition was specifically designed to jointly capture both whether an instance was correctly recognized at all (RQ, an F1-like detection completeness term) and how accurately its mask was delineated given that it was recognized (SQ, average IoU restricted to matched true positives) — addressing the specific difficulty of combining detection-style and segmentation-style evaluation into one coherent metric for the unified panoptic task.

### Metric Selection Guide

```mermaid
flowchart TD
    A[Evaluation Task] --> B{Object detection, box or instance level?}
    B -->|Yes| C{Need strict localization precision assessment?}
    C -->|Yes| D[COCO-style mAP@0.5:0.95]
    C -->|No, lenient localization sufficient| E[VOC-style mAP@0.5]
    B -->|No| F{Semantic segmentation, per-pixel class only?}
    F -->|Yes| G[Mean IoU as primary metric]
    F -->|No, instance-level segmentation?}
    G --> H{Class imbalance a specific concern?}
    H -->|Yes| I[Report per-class IoU explicitly, not only mean]
    A --> J{Panoptic segmentation, both things and stuff?}
    J -->|Yes| K[Panoptic Quality PQ]
```

### Practical Considerations for Robotics Deployment Evaluation

**[Confirmed]** Standard benchmark metrics (mAP, mIoU) treat all classes and all error types with generally equal weighting in their aggregate computation, which does not necessarily reflect the actual operational cost structure of a deployed robotics system — for example, a missed pedestrian detection (false negative) in an autonomous navigation context typically carries a far more severe practical consequence than a spurious phantom detection (false positive) causing an unnecessary stop, an asymmetry that aggregate mAP does not directly capture. **[Inference]** For safety- or cost-sensitive robotics deployment, it is common practice to supplement standard aggregate metrics with application-specific analysis — examining precision and recall separately at an operationally chosen confidence threshold (rather than only the threshold-independent AP), analyzing per-class performance for safety-critical categories specifically rather than relying on the aggregate mAP alone, and stratifying performance by object size/distance given the documented size-dependent accuracy variation — since the aggregate benchmark-style metric alone does not surface these safety-relevant distinctions.

**[Confirmed]** IoU-threshold choice also directly affects what "acceptable" performance means for a specific downstream task: a manipulation task requiring precise mask boundaries for grasp planning has a materially different practical tolerance for localization error than a coarse obstacle-avoidance task only requiring approximate object location — meaning the appropriate IoU threshold (or whether COCO's strict multi-threshold averaging or VOC's more lenient single threshold is more representative of deployment requirements) should be considered relative to the specific downstream task's actual precision needs, not adopted purely by benchmark convention.

**Related Topics**

- Precision-recall trade-offs and confidence threshold selection for deployment
- COCO and Pascal VOC benchmark protocols and dataset characteristics
- Non-Maximum Suppression and its effect on true/false positive counting
- Class imbalance handling in segmentation loss functions and evaluation
- Panoptic Quality and unified detection-segmentation evaluation
- Safety-critical evaluation practices for deployed robotics perception systems